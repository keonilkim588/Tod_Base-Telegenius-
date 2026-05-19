#include "VehicleDataReceiver.hpp"

#include <ros/serialization.h>
#include <ros/time.h>
#include <chrono>
#include <cmath>
#include <limits>
#include <iostream>

// ---------------- ctor ----------------
VehicleDataReceiver::VehicleDataReceiver()
: ip_addr_checker(new IPv4ValidityChecker)
{
    init_rosthread_msg_data();
}

// --------------- public API ---------------
void VehicleDataReceiver::start(ros::NodeHandle& nh)
{
    // 퍼블리셔 (필요시 pnh.param으로 파라미터화 가능)
    pvd_pub_ = nh.advertise<tod_msgs::ProbeVehicleData>("/Operator/kona/probe_vehicle_data", 10);
    distance_pub_    = nh.advertise<std_msgs::UInt16>     ("/operator/distance",        10);

    // /Vehicle/Manager/status_msg 구독
    status_sub_ = nh.subscribe("/Operator/Manager/status_msg", 1,
                               &VehicleDataReceiver::on_status_msg, this);

    ROS_INFO("[VehicleDataReceiver] Started. Subscribed to /Operator/Manager/status_msg");
}

// --------------- MQTT connect/disconnect ---------------
bool VehicleDataReceiver::check_ip_addr_validity(const std::string& ip_addr) {
    return ip_addr_checker ? ip_addr_checker->validate(ip_addr) : false;
}

bool VehicleDataReceiver::create_mqtt_client(const std::string& client_id,
                                            const std::string& ip_addr_broker)
{
    if (!check_ip_addr_validity(ip_addr_broker)) {
        std::cerr << "[VehicleDataReceiver] Broker IPv4 format invalid: " << ip_addr_broker << std::endl;
        return false;
    }

    try {
        its_client.reset(new tod_network::MqttClientTemplated<VehicleDataReceiver>(ip_addr_broker, client_id));
    } catch (const std::exception& e) {
        std::cerr << "[VehicleDataReceiver] MQTT client create error: " << e.what() << std::endl;
        return false;
    }

    if (its_client && its_client->is_connected()) {
        return true;
    } else {
        std::cerr << "[VehicleDataReceiver] Could not connect to broker: " << ip_addr_broker << std::endl;
        its_client.reset();
        return false;
    }
}

bool VehicleDataReceiver::disconnect_mqtt_client() {
    if (!its_client) { connected_.store(false); return true; }
    const int rc = its_client->disconnect();
    if (rc == 0) {
        its_client.reset();
        connected_.store(false);
        return true;
    }
    std::cerr << "[VehicleDataReceiver] MQTT disconnect failed (rc=" << rc << ")\n";
    return false;
}

// --------------- MQTT subscribe & callback ---------------
void VehicleDataReceiver::set_mqtt_callback_to_topic(const std::string& mqtt_topic_name) {
    if (!its_client) return;
    its_client->subscribe(mqtt_topic_name, 1,
                          &VehicleDataReceiver::callback_tod_network_client, this);
}

void VehicleDataReceiver::callback_tod_network_client(mqtt::const_message_ptr msg) {
    if (!msg) return;

    // MQTT payload -> ROS msg (ControlCmd) 역직렬화
    const auto& payload = msg->get_payload();
    ros::serialization::IStream stream(
        reinterpret_cast<uint8_t*>(const_cast<char*>(payload.data())),
        static_cast<uint32_t>(payload.size()));

    tod_msgs::ProbeVehicleData tmp_pvd;

    try {
        ros::serialization::Serializer<tod_msgs::ProbeVehicleData>::read(stream, tmp_pvd);
    } catch (const std::exception& e) {
        std::cerr << "[VehicleDataReceiver] Deserialization error: " << e.what() << std::endl;
        return;
    }

    // 운용자-차량 거리(m) 계산 → UInt16로 퍼블리시
    double cur_oper_lat, cur_oper_long, cur_veh_lat, cur_veh_long;
    {
        std::lock_guard<std::mutex> lk(its_mutex);
        cur_oper_lat  = static_cast<double>(oper_lat);
        cur_oper_long = static_cast<double>(oper_long);
        cur_veh_lat   = tmp_pvd.latitude;
        cur_veh_long  = tmp_pvd.longitude;
    }
    const uint16_t dist_m = calculate_distance(
        cur_oper_lat, cur_oper_long, cur_veh_lat, cur_veh_long
    );

    // 내부 버퍼 갱신(필요 시 유지)
    set_rosthread_msg_operator_part(tmp_pvd);

    // 즉시 publish
    if (pvd_pub_) pvd_pub_.publish(tmp_pvd);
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
void VehicleDataReceiver::on_status_msg(const tod_msgs::Status::ConstPtr& status_msg)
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
            ROS_INFO("[VehicleDataReceiver] TOD_STATUS_IDLE: Disconnect MQTT (broker=%s)", broker_ip_.c_str());
            const bool ok = disconnect_mqtt_client();
            connected_.store(!ok ? true : false); // disconnect 성공 시 false
        }
        return;
    }

    // IDLE 외 상태: 연결 보장
    if (!new_ip.empty() && new_ip != broker_ip_ && connected_.load())
    {
        ROS_INFO("[VehicleDataReceiver] Broker IP changed: %s -> %s (reconnect)", broker_ip_.c_str(), new_ip.c_str());
        if (disconnect_mqtt_client())
            connected_.store(false);
    }

    if (!connected_.load() && !new_ip.empty())
    {
        const bool ok = create_mqtt_client("operator_client2", new_ip);
        if (ok) {
            broker_ip_ = new_ip;
            connected_.store(true);
            ROS_INFO("[VehicleDataReceiver] MQTT connected to broker: %s", broker_ip_.c_str());
        } else {
            ROS_ERROR("[VehicleDataReceiver] MQTT connect failed to broker: %s", new_ip.c_str());
        }
    }

    if (connected_.load())
        set_mqtt_callback_to_topic("Operator/kona/probe_vehicle_data");
}

// --------------- GPS from Status ---------------
void VehicleDataReceiver::get_oper_gps(float oper_longitude, float oper_latitude)
{
    // std::lock_guard<std::mutex> lk(its_mutex);
    oper_long = oper_longitude;
    oper_lat  = oper_latitude;
}

// --------------- internal helpers ---------------
void VehicleDataReceiver::init_rosthread_msg_data() {
    // std::lock_guard<std::mutex> lk(its_mutex);

    number_received_packages = 0;

    its_pvd_msg.vehicle_name            = "";
    its_pvd_msg.vehicle_id              = "";
    its_pvd_msg.vehicle_type            = 4;
    its_pvd_msg.longitude               = 0.0;
    its_pvd_msg.latitude                = 0.0;
    its_pvd_msg.altitude                = 0.0;
    its_pvd_msg.heading                 = 0.0;
    its_pvd_msg.steering_wheel          = 0.0;
    its_pvd_msg.acceleration            = 0.0;
    its_pvd_msg.velocity                = 0;
    its_pvd_msg.gear_status             = 0;
    its_pvd_msg.vehicle_mile            = 0;
    its_pvd_msg.vehicle_mode_status     = 0;
    its_pvd_msg.gnss_status             = 0;

    oper_lat = 0.0f; oper_long = 0.0f;
    veh_lat  = 0.0;  veh_long  = 0.0;

    update_vehicle_time_stamp();
}

void VehicleDataReceiver::set_rosthread_msg_operator_part(const tod_msgs::ProbeVehicleData& msg) {
    // std::lock_guard<std::mutex> lk(its_mutex);

    its_pvd_msg.header                 = msg.header;
    its_pvd_msg.vehicle_name           = msg.vehicle_name;
    its_pvd_msg.vehicle_id             = msg.vehicle_id;
    its_pvd_msg.vehicle_type           = msg.vehicle_type;

    its_pvd_msg.longitude              = msg.longitude;
    its_pvd_msg.latitude               = msg.latitude;
    its_pvd_msg.altitude               = msg.altitude;

    its_pvd_msg.heading                = msg.heading;
    its_pvd_msg.steering_wheel         = msg.steering_wheel;

    its_pvd_msg.acceleration           = msg.acceleration;
    its_pvd_msg.velocity               = msg.velocity;
    its_pvd_msg.gear_status            = msg.gear_status;
    its_pvd_msg.vehicle_mile           = msg.vehicle_mile;
    its_pvd_msg.vehicle_mode_status    = msg.vehicle_mode_status;
    its_pvd_msg.gnss_status            = msg.gnss_status;

    its_pvd_msg.header.stamp = ros::Time::now();
}

void VehicleDataReceiver::update_vehicle_time_stamp() {
    if (!ros::isInitialized()) ros::Time::init();
    std::lock_guard<std::mutex> lk(its_mutex);
    its_pvd_msg.header.stamp = ros::Time::now();
}

// --------------- Timing / Distance helpers ---------------
uint64_t VehicleDataReceiver::sys_timer() {
    using namespace std::chrono;
    return static_cast<uint64_t>(
        duration_cast<milliseconds>(steady_clock::now().time_since_epoch()).count()
    );
}

uint16_t VehicleDataReceiver::calculate_distance(const double latitude1, const double longitude1,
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

void VehicleDataReceiver::change_tod_status_msg_if_disconnected(bool) {
    // 필요 시 확장
}
