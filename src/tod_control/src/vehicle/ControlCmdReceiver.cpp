#include "ControlCmdReceiver.hpp"

#include <ros/serialization.h>
#include <ros/time.h>
#include <chrono>
#include <algorithm>
#include <cmath>
#include <limits>
#include <iostream>

namespace {
// 워치독 임계 0.6 s 보다 충분히 낮아야 한다. 주입 시작·종료 전이와
// 트레이스의 큰 값이 만드는 공백이 이 값을 넘지 않는다.
constexpr double kMaxInjectMs = 400.0;
}  // namespace

// ---------------- ctor ----------------
ControlCmdReceiver::ControlCmdReceiver()
: ip_addr_checker(new IPv4ValidityChecker)
{
    init_rosthread_msg_data();
}

// --------------- public API ---------------
void ControlCmdReceiver::start(ros::NodeHandle& nh, ros::NodeHandle& pnh)
{
    // 퍼블리셔 (필요시 pnh.param으로 파라미터화 가능)
    control_cmd_pub_ = nh.advertise<tod_msgs::ControlCmd>("control_cmd_data", 10);
    distance_pub_    = nh.advertise<std_msgs::UInt16>     ("distance",        10);

    // /Vehicle/Manager/status_msg 구독
    status_sub_ = nh.subscribe("/Vehicle/Manager/status_msg", 1,
                               &ControlCmdReceiver::on_status_msg, this);

    ROS_INFO("[ControlCmdReceiver] Started. Subscribed to /Vehicle/Manager/status_msg");

    // ── 명령 두절 주입 (시험 전용) ──────────────────────────────────────
    // 인자를 명시하지 않으면 서비스도 타이머도 만들지 않는다. 호출할 수단
    // 자체가 없으므로 평상시 기동은 이 기능이 없을 때와 완전히 같다.
    // ── 지연 주입 (시험 전용) ──────────────────────────────────────────
    // 두절 주입과 같은 원칙이다. 인자를 주지 않으면 서비스도 타이머도
    // 만들지 않는다. 다만 두절과 달리 자동 만료가 없다 — 지연은 주행
    // 전체에 걸어두는 조건이라 중간에 풀리면 실험이 깨진다.
    pnh.param("allow_delay_injection", p_allow_delay_inject_, p_allow_delay_inject_);
    pnh.param("delay_inject_ms",       p_delay_inject_ms_,    p_delay_inject_ms_);
    pnh.param("delay_inject_trace",    p_delay_trace_path_,   p_delay_trace_path_);
    if (p_allow_delay_inject_) {
        delay_srv_   = pnh.advertiseService("inject_delay",
                                            &ControlCmdReceiver::on_inject_delay, this);
        delay_pub_   = pnh.advertise<std_msgs::Float64>("delay_inject_ms", 10);
        delay_timer_ = nh.createTimer(ros::Duration(0.005),
                                      &ControlCmdReceiver::on_delay_timer, this);
        if (!p_delay_trace_path_.empty() && !load_trace(p_delay_trace_path_)) {
            ROS_ERROR("[ControlCmdReceiver] 트레이스를 읽지 못했다: %s "
                      "— 일정 지연으로 동작한다.", p_delay_trace_path_.c_str());
        }
        ROS_WARN("[ControlCmdReceiver] ★ 지연 주입이 **무장**되었다 (시험 전용).\n"
                 "    모드: %s | 상한 %.0f ms (워치독 임계 0.60 s 아래로 제한)\n"
                 "    시작: rosservice call %s/inject_delay \"data: true\"\n"
                 "    정지: rosservice call %s/inject_delay \"data: false\"",
                 trace_.empty() ? "일정 지연" : "트레이스 재생",
                 kMaxInjectMs, pnh.getNamespace().c_str(), pnh.getNamespace().c_str());
    }

    pnh.param("allow_dropout_injection", p_allow_injection_, p_allow_injection_);
    pnh.param("dropout_sec",             p_dropout_sec_,     p_dropout_sec_);
    if (!p_allow_injection_) return;

    // 상한을 두는 이유: 이 기능이 켜진 동안은 원격 조작이 끊긴 상태다.
    // 취소를 못 하는 상황이 와도 묶이는 시간이 정해져 있어야 한다.
    constexpr double kMaxDropoutSec = 10.0;
    constexpr double kMinDropoutSec = 0.2;
    if (p_dropout_sec_ > kMaxDropoutSec || p_dropout_sec_ < kMinDropoutSec) {
        ROS_WARN("[ControlCmdReceiver] dropout_sec=%.2f 는 범위 밖이다 — [%.1f, %.1f] 로 제한한다.",
                 p_dropout_sec_, kMinDropoutSec, kMaxDropoutSec);
        p_dropout_sec_ = std::min(std::max(p_dropout_sec_, kMinDropoutSec), kMaxDropoutSec);
    }

    dropout_srv_   = pnh.advertiseService("inject_dropout",
                                          &ControlCmdReceiver::on_inject_dropout, this);
    dropout_pub_   = pnh.advertise<std_msgs::Bool>("dropout_active", 10);
    dropout_timer_ = nh.createTimer(ros::Duration(0.1),
                                    &ControlCmdReceiver::on_dropout_timer, this);

    ROS_WARN("[ControlCmdReceiver] ★ 명령 두절 주입이 **무장**되었다 (시험 전용, %.2f s).\n"
             "    시작: rosservice call %s/inject_dropout \"data: true\"\n"
             "    취소: rosservice call %s/inject_dropout \"data: false\"\n"
             "    주입 중에는 수신한 명령을 버린다 — 원격 조작이 끊긴다.",
             p_dropout_sec_, pnh.getNamespace().c_str(), pnh.getNamespace().c_str());
}

// ── 지연 주입 ───────────────────────────────────────────────────────────
bool ControlCmdReceiver::load_trace(const std::string& path)
{
    std::ifstream f(path);
    if (!f) return false;
    trace_.clear();
    std::string line;
    while (std::getline(f, line)) {
        if (line.empty() || line[0] == '#') continue;
        try {
            const double v = std::stod(line);
            // 트레이스 값도 같은 상한을 받는다. 녹화 트레이스에는 초 단위
            // 값이 섞여 있을 수 있고(11/03 은 p50 1,743 ms) 그대로 쓰면
            // 워치독이 걸려 지연 실험이 워치독 실험이 된다.
            trace_.push_back(std::min(std::max(v, 0.0), kMaxInjectMs));
        } catch (const std::exception&) { continue; }
    }
    if (trace_.empty()) return false;
    ROS_WARN("[ControlCmdReceiver] 트레이스 %zu 표본 적재 (%s)",
             trace_.size(), path.c_str());
    return true;
}

double ControlCmdReceiver::next_delay_ms()
{
    if (trace_.empty())
        return std::min(std::max(p_delay_inject_ms_, 0.0), kMaxInjectMs);
    const double v = trace_[trace_idx_];
    trace_idx_ = (trace_idx_ + 1) % trace_.size();   // 순환 재생
    return v;
}

bool ControlCmdReceiver::on_inject_delay(std_srvs::SetBool::Request&  req,
                                         std_srvs::SetBool::Response& res)
{
    if (!req.data) {
        if (!delay_active_.load(std::memory_order_relaxed)) {
            res.success = true;
            res.message = "지연 주입 중이 아니다.";
            return true;
        }
        delay_active_.store(false, std::memory_order_relaxed);
        // 큐에 남은 것은 전부 낡은 명령이다. 한꺼번에 내보내면 버스트가
        // 되어 "붙잡았다 확 따라잡는" 거동이 생긴다. 가장 새것 하나만
        // 내보내고 나머지는 버린다. 생기는 공백은 상한(0.4 s) 이하다.
        size_t dropped = 0;
        {
            std::lock_guard<std::mutex> lk(q_mutex_);
            while (q_.size() > 1) { q_.pop_front(); ++dropped; }
            if (!q_.empty()) q_.front().first = ros::Time::now();
        }
        cur_delay_ms_ = 0.0;
        ROS_WARN("[ControlCmdReceiver] 지연 주입 정지 — 낡은 명령 %zu 건 버림.", dropped);
        res.success = true;
        res.message = "지연 주입을 정지했다.";
        return true;
    }

    if (delay_active_.load(std::memory_order_relaxed)) {
        res.success = false;
        res.message = "이미 주입 중이다. 먼저 정지할 것.";
        return true;
    }
    // 서비스 호출 시점에 다시 읽는다 — rosparam set 으로 값을 바꾼 뒤
    // 호출하면 그대로 반영된다 (조용히 틀릴 여지를 없앤다).
    pnh_param_refresh();
    trace_idx_   = 0;
    last_release_ = ros::Time(0);
    // 시작 시점에 적용값을 채워둔다. 메시지가 올 때만 갱신하면 명령이
    // 흐르기 전에는 0 으로 보여 "안 먹었다" 고 오판하게 되고, 기록에서도
    // 명령 공백마다 0 이 찍혀 구간 분할이 깨진다.
    cur_delay_ms_ = trace_.empty()
                      ? std::min(std::max(p_delay_inject_ms_, 0.0), kMaxInjectMs)
                      : trace_.front();
    delay_active_.store(true, std::memory_order_relaxed);
    if (trace_.empty()) {
        ROS_WARN("[ControlCmdReceiver] ★ 지연 주입 시작 — 일정 %.0f ms",
                 std::min(std::max(p_delay_inject_ms_, 0.0), kMaxInjectMs));
        res.message = "일정 지연 주입을 시작했다.";
    } else {
        ROS_WARN("[ControlCmdReceiver] ★ 지연 주입 시작 — 트레이스 %zu 표본 순환 재생",
                 trace_.size());
        res.message = "트레이스 지연 주입을 시작했다.";
    }
    res.success = true;
    return true;
}

void ControlCmdReceiver::on_delay_timer(const ros::TimerEvent&)
{
    const ros::Time now = ros::Time::now();
    std::vector<tod_msgs::ControlCmd> out;
    {
        std::lock_guard<std::mutex> lk(q_mutex_);
        while (!q_.empty() && q_.front().first <= now) {
            out.push_back(q_.front().second);
            q_.pop_front();
        }
    }
    for (const auto& m : out) if (control_cmd_pub_) control_cmd_pub_.publish(m);

    std_msgs::Float64 d;
    d.data = delay_active_.load(std::memory_order_relaxed) ? cur_delay_ms_ : 0.0;
    if (delay_pub_) delay_pub_.publish(d);
    if (d.data > 0.0) {
        ROS_WARN_THROTTLE(2.0, "[ControlCmdReceiver] 지연 주입 중 — %.0f ms (큐 %zu)",
                          d.data, q_.size());
    }
}

// ── 명령 두절 주입 ──────────────────────────────────────────────────────
bool ControlCmdReceiver::on_inject_dropout(std_srvs::SetBool::Request&  req,
                                           std_srvs::SetBool::Response& res)
{
    if (!req.data) {
        if (drop_active_.load(std::memory_order_relaxed)) {
            end_dropout("취소 요청");
            res.message = "두절 주입을 취소했다.";
        } else {
            res.message = "주입 중이 아니다.";
        }
        res.success = true;
        return true;
    }

    if (drop_active_.load(std::memory_order_relaxed)) {
        res.success = false;
        res.message = "이미 주입 중이다. 먼저 취소할 것.";
        return true;
    }

    const ros::Time now = ros::Time::now();
    drop_until_ = now + ros::Duration(p_dropout_sec_);
    drop_active_.store(true, std::memory_order_relaxed);
    ROS_WARN("[ControlCmdReceiver] ★ 명령 두절 주입 시작 — %.2f s 동안 수신 명령을 버린다 "
             "(만료 %.3f). 하류는 상류가 끊긴 것과 같은 조건을 본다.",
             p_dropout_sec_, drop_until_.toSec());
    res.success = true;
    res.message = "두절 주입을 시작했다.";
    return true;
}

void ControlCmdReceiver::pnh_param_refresh()
{
    ros::NodeHandle pnh("~");
    pnh.param("delay_inject_ms", p_delay_inject_ms_, p_delay_inject_ms_);
}

void ControlCmdReceiver::end_dropout(const char* reason)
{
    drop_active_.store(false, std::memory_order_relaxed);
    ROS_WARN("[ControlCmdReceiver] 명령 두절 주입 종료 (%s) — 명령 통과를 재개한다.", reason);
}

void ControlCmdReceiver::on_dropout_timer(const ros::TimerEvent&)
{
    const bool active = drop_active_.load(std::memory_order_relaxed);
    if (active && ros::Time::now() >= drop_until_) {
        end_dropout("시간 만료");
    }
    // 창을 기록에 남긴다. 10/29 시험에서는 명령 공백에서 역추정해야 했다.
    std_msgs::Bool m;
    m.data = drop_active_.load(std::memory_order_relaxed);
    if (dropout_pub_) dropout_pub_.publish(m);
    if (m.data) {
        ROS_WARN_THROTTLE(0.5, "[ControlCmdReceiver] 두절 주입 중 — 남은 %.2f s",
                          (drop_until_ - ros::Time::now()).toSec());
    }
}

// --------------- MQTT connect/disconnect ---------------
bool ControlCmdReceiver::check_ip_addr_validity(const std::string& ip_addr) {
    return ip_addr_checker ? ip_addr_checker->validate(ip_addr) : false;
}

bool ControlCmdReceiver::create_mqtt_client(const std::string& client_id,
                                            const std::string& ip_addr_broker)
{
    if (!check_ip_addr_validity(ip_addr_broker)) {
        std::cerr << "[ControlCmdReceiver] Broker IPv4 format invalid: " << ip_addr_broker << std::endl;
        return false;
    }

    try {
        its_client.reset(new tod_network::MqttClientTemplated<ControlCmdReceiver>(ip_addr_broker, client_id));
    } catch (const std::exception& e) {
        std::cerr << "[ControlCmdReceiver] MQTT client create error: " << e.what() << std::endl;
        return false;
    }

    if (its_client && its_client->is_connected()) {
        return true;
    } else {
        std::cerr << "[ControlCmdReceiver] Could not connect to broker: " << ip_addr_broker << std::endl;
        its_client.reset();
        return false;
    }
}

bool ControlCmdReceiver::disconnect_mqtt_client() {
    if (!its_client) { connected_.store(false); return true; }
    const int rc = its_client->disconnect();
    if (rc == 0) {
        its_client.reset();
        connected_.store(false);
        return true;
    }
    std::cerr << "[ControlCmdReceiver] MQTT disconnect failed (rc=" << rc << ")\n";
    return false;
}

// --------------- MQTT subscribe & callback ---------------
void ControlCmdReceiver::set_mqtt_callback_to_topic(const std::string& mqtt_topic_name) {
    if (!its_client) return;
    its_client->subscribe(mqtt_topic_name, 1,
                          &ControlCmdReceiver::callback_tod_network_client, this);
}

void ControlCmdReceiver::callback_tod_network_client(mqtt::const_message_ptr msg) {
    if (!msg) return;

    // 두절 주입 중이면 역직렬화도 하지 않고 버린다. 메시지가 아예 도착하지
    // 않은 것과 같은 상태를 만든다 (내부 버퍼·거리 발행도 함께 멈춘다).
    if (drop_active_.load(std::memory_order_relaxed)) return;

    // MQTT payload -> ROS msg (ControlCmd) 역직렬화
    const auto& payload = msg->get_payload();
    ros::serialization::IStream stream(
        reinterpret_cast<uint8_t*>(const_cast<char*>(payload.data())),
        static_cast<uint32_t>(payload.size()));

    tod_msgs::ControlCmd tmp_cmd;

    try {
        ros::serialization::Serializer<tod_msgs::ControlCmd>::read(stream, tmp_cmd);
    } catch (const std::exception& e) {
        std::cerr << "[ControlCmdReceiver] Deserialization error: " << e.what() << std::endl;
        return;
    }

    // 운용자-차량 거리(m) 계산 → UInt16로 퍼블리시
    double cur_oper_lat, cur_oper_long, cur_veh_lat, cur_veh_long;
    {
        std::lock_guard<std::mutex> lk(its_mutex);
        cur_oper_lat  = static_cast<double>(oper_lat);
        cur_oper_long = static_cast<double>(oper_long);
        cur_veh_lat   = veh_lat;
        cur_veh_long  = veh_long;
    }
    const uint16_t dist_m = calculate_distance(
        cur_oper_lat, cur_oper_long, cur_veh_lat, cur_veh_long
    );

    // 내부 버퍼 갱신(필요 시 유지)
    set_rosthread_msg_operator_part(tmp_cmd);

    // 지연 주입 중이면 큐에 담아 늦춰 내보낸다. 거리(telemetry)는 제어
    // 경로가 아니므로 그대로 즉시 발행한다.
    if (delay_active_.load(std::memory_order_relaxed)) {
        const double d_ms = next_delay_ms();
        const ros::Time now = ros::Time::now();
        ros::Time release = now + ros::Duration(d_ms / 1000.0);
        {
            std::lock_guard<std::mutex> lk(q_mutex_);
            // 단조증가 강제 — 이것이 순서 역전을 막는다
            if (release < last_release_) release = last_release_;
            last_release_ = release;
            q_.emplace_back(release, tmp_cmd);
        }
        cur_delay_ms_ = d_ms;
    } else if (control_cmd_pub_) {
        control_cmd_pub_.publish(tmp_cmd);
    }
    if (distance_pub_) {
        std_msgs::UInt16 d; d.data = dist_m;
        distance_pub_.publish(d);
    }

    // 시퀀스 증가
    if (number_received_packages >= std::numeric_limits<uint16_t>::max())
        number_received_packages = 0;
    else
        ++number_received_packages;
}

// --------------- Status handler ---------------
void ControlCmdReceiver::on_status_msg(const tod_msgs::Status::ConstPtr& status_msg)
{
    if (!status_msg) return;

    // 1) 최신 운용자/차량 GPS 반영
    get_oper_gps(status_msg->oper_long, status_msg->oper_lat);

    // 2) 브로커 IP
    const std::string new_ip = status_msg->operator_broker_ip_address;

    // 3) TOD 상태별 연결 제어
    if (status_msg->tod_status == tod_msgs::Status::TOD_STATUS_IDLE)
    {
        if (connected_.load())
        {
            ROS_INFO("[ControlCmdReceiver] TOD_STATUS_IDLE: Disconnect MQTT (broker=%s)", broker_ip_.c_str());
            const bool ok = disconnect_mqtt_client();
            connected_.store(!ok ? true : false); // disconnect 성공 시 false
        }
        return;
    }

    // IDLE 외 상태: 연결 보장
    if (!new_ip.empty() && new_ip != broker_ip_ && connected_.load())
    {
        ROS_INFO("[ControlCmdReceiver] Broker IP changed: %s -> %s (reconnect)", broker_ip_.c_str(), new_ip.c_str());
        if (disconnect_mqtt_client())
            connected_.store(false);
    }

    if (!connected_.load() && !new_ip.empty())
    {
        const bool ok = create_mqtt_client("kona_client2", new_ip);
        if (ok) {
            broker_ip_ = new_ip;
            connected_.store(true);
            ROS_INFO("[ControlCmdReceiver] MQTT connected to broker: %s", broker_ip_.c_str());
        } else {
            ROS_ERROR("[ControlCmdReceiver] MQTT connect failed to broker: %s", new_ip.c_str());
        }
    }

    if (connected_.load())
        set_mqtt_callback_to_topic("Vehicle/Control/control_cmd_data");
}

// --------------- GPS from Status ---------------
void ControlCmdReceiver::get_oper_gps(float oper_longitude, float oper_latitude)
{
    // std::lock_guard<std::mutex> lk(its_mutex);
    oper_long = oper_longitude;
    oper_lat  = oper_latitude;

}

// --------------- internal helpers ---------------
void ControlCmdReceiver::init_rosthread_msg_data() {
    // std::lock_guard<std::mutex> lk(its_mutex);

    number_received_packages = 0;

    its_control_cmd_msg.control.steering_angle = 0.0;
    its_control_cmd_msg.control.throttle       = 0.0;
    its_control_cmd_msg.control.brake          = 0.0;
    its_control_cmd_msg.shift.data             = 0;
    its_control_cmd_msg.indicator.data         = 0;
    its_control_cmd_msg.velocity               = 0.0;
    its_control_cmd_msg.acceleration           = 0.0;
    its_control_cmd_msg.remote_flag            = false;
    its_control_cmd_msg.stream_flag            = false;
    its_control_cmd_msg.avm_flag               = false;
    its_control_cmd_msg.aeb_flag               = false;
    its_control_cmd_msg.parking_flag            = false;
    its_control_cmd_msg.object_flag            = false;
    its_control_cmd_msg.cruise_flag            = false;

    oper_lat = 0.0f; oper_long = 0.0f;
    veh_lat  = 0.0;  veh_long  = 0.0;

    update_vehicle_time_stamp();
}

void ControlCmdReceiver::set_rosthread_msg_operator_part(const tod_msgs::ControlCmd& msg) {
    // std::lock_guard<std::mutex> lk(its_mutex);

    its_control_cmd_msg.header                 = msg.header;
    its_control_cmd_msg.operator_id            = msg.operator_id;

    its_control_cmd_msg.control.steering_angle = msg.control.steering_angle;
    its_control_cmd_msg.control.throttle       = msg.control.throttle;
    its_control_cmd_msg.control.brake          = msg.control.brake;

    its_control_cmd_msg.shift.data             = msg.shift.data;
    its_control_cmd_msg.indicator.data         = msg.indicator.data;

    its_control_cmd_msg.velocity               = msg.velocity;
    its_control_cmd_msg.acceleration           = msg.acceleration;

    its_control_cmd_msg.remote_flag            = msg.remote_flag;
    its_control_cmd_msg.stream_flag            = msg.stream_flag;
    its_control_cmd_msg.avm_flag               = msg.avm_flag;
    its_control_cmd_msg.aeb_flag               = msg.aeb_flag;
    its_control_cmd_msg.parking_flag            = msg.parking_flag;
    its_control_cmd_msg.object_flag            = msg.object_flag;
    its_control_cmd_msg.cruise_flag            = msg.cruise_flag;

    its_control_cmd_msg.header.stamp = ros::Time::now();
}

void ControlCmdReceiver::update_vehicle_time_stamp() {
    if (!ros::isInitialized()) ros::Time::init();
    std::lock_guard<std::mutex> lk(its_mutex);
    its_control_cmd_msg.header.stamp = ros::Time::now();
}

// --------------- Timing / Distance helpers ---------------
uint64_t ControlCmdReceiver::sys_timer() {
    using namespace std::chrono;
    return static_cast<uint64_t>(
        duration_cast<milliseconds>(steady_clock::now().time_since_epoch()).count()
    );
}

uint16_t ControlCmdReceiver::calculate_distance(const double latitude1, const double longitude1,
                                                const double latitude2, const double longitude2)
{
    auto deg2rad = [](double d){ return d * M_PI / 180.0; };
    constexpr double R = 6371000.0; // m

    const double lat1 = deg2rad(latitude1);
    const double lon1 = deg2rad(longitude1);
    const double lat2 = deg2rad(latitude2);
    const double lon2 = deg2rad(longitude2);

    const double dlat = lat2 - lat1;
    const double dlon = lon2 - lon1;

    const double a = std::sin(dlat/2)*std::sin(dlat/2)
                   + std::cos(lat1) * std::cos(lat2) * std::sin(dlon/2)*std::sin(dlon/2);
    const double c = 2.0 * std::atan2(std::sqrt(a), std::sqrt(1.0 - a));
    const double dist = R * c;

    if (dist <= 0.0) return 0;
    if (dist >= static_cast<double>(std::numeric_limits<uint16_t>::max()))
        return std::numeric_limits<uint16_t>::max();
    return static_cast<uint16_t>(dist);
}

void ControlCmdReceiver::change_tod_status_msg_if_disconnected(bool) {
    // 필요 시 확장
}
