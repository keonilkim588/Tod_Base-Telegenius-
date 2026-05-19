#include "ControlCmdReceiver.hpp"

#include <ros/serialization.h>
#include <ros/time.h>
#include <chrono>
#include <cmath>
#include <limits>
#include <iostream>

// ---------------- ctor ----------------
ControlCmdReceiver::ControlCmdReceiver()
: ip_addr_checker(new IPv4ValidityChecker)
{
    init_rosthread_msg_data();
}

// --------------- public API ---------------
void ControlCmdReceiver::start(ros::NodeHandle& nh)
{
    // 퍼블리셔 (필요시 pnh.param으로 파라미터화 가능)
    control_cmd_pub_ = nh.advertise<tod_msgs::ControlCmd>("control_cmd_data", 10);
    distance_pub_    = nh.advertise<std_msgs::UInt16>     ("distance",        10);

    // /Vehicle/Manager/status_msg 구독
    status_sub_ = nh.subscribe("/Vehicle/Manager/status_msg", 1,
                               &ControlCmdReceiver::on_status_msg, this);

    ROS_INFO("[ControlCmdReceiver] Started. Subscribed to /Vehicle/Manager/status_msg");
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

    // 즉시 publish
    if (control_cmd_pub_) control_cmd_pub_.publish(tmp_cmd);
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
