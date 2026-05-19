#pragma once

#include <memory>
#include <string>
#include <mutex>
#include <atomic>
#include <cstdint>

#include "ros/ros.h"
#include "std_msgs/UInt16.h"

#include "IpAddrValidityChecker.h"
#include "IPv4ValidityChecker.h"

// Paho C++ 헤더를 *헤더에서* 직접 include 해서 타입 충돌을 방지
#include <mqtt/async_client.h>

#include "tod_network/mqtt_client_templated.h"
#include "tod_msgs/ControlCmd.h"
#include "tod_msgs/Status.h"

/**
 * @brief MQTT에서 수신한 ControlCmd를 즉시 ROS 토픽으로 publish하고,
 *        운용자-차량 간 거리(m)를 UInt16으로 별도 publish하는 수신기.
 */
class ControlCmdReceiver {
public:
    ControlCmdReceiver();
    ~ControlCmdReceiver() = default;

    ControlCmdReceiver(const ControlCmdReceiver&) = delete;
    ControlCmdReceiver& operator=(const ControlCmdReceiver&) = delete;
    ControlCmdReceiver(ControlCmdReceiver&&) = delete;
    ControlCmdReceiver& operator=(ControlCmdReceiver&&) = delete;

    // /Vehicle/Manager/status_msg 구독 등록 + 퍼블리셔 초기화
    void start(ros::NodeHandle& nh);

    // (호환용) 브로커 제어 API
    bool check_ip_addr_validity(const std::string& ip_addr);
    bool create_mqtt_client(const std::string& client_id, const std::string& ip_addr_broker);
    bool disconnect_mqtt_client();

    void set_mqtt_callback_to_topic(const std::string& mqtt_topic_name);

    // MQTT payload 수신 콜백 (MqttClientTemplated에서 바인딩)
    void callback_tod_network_client(mqtt::const_message_ptr msg);

    // Status에서 받은 운용자/차량 GPS 반영
    void get_oper_gps(float oper_longitude, float oper_latitude);

private:
    // /Vehicle/Manager/status_msg 핸들러
    void on_status_msg(const tod_msgs::Status::ConstPtr& status_msg);

    // 내부 초기화/타임스탬프 갱신
    void init_rosthread_msg_data();
    void update_vehicle_time_stamp();

    // 거리/시간 유틸
    uint16_t calculate_distance(const double latitude1, const double longitude1,
                                const double latitude2, const double longitude2);
    uint64_t sys_timer();

    void set_rosthread_msg_operator_part(const tod_msgs::ControlCmd& msg);
    void change_tod_status_msg_if_disconnected(bool disconnection_detected);

private:
    // --- ROS ---
    ros::Subscriber status_sub_;           // /Vehicle/Manager/status_msg
    ros::Publisher  control_cmd_pub_;      // /vehicle/control_cmd_data (tod_msgs::ControlCmd)
    ros::Publisher  distance_pub_;         // /vehicle/distance (std_msgs::UInt16, meters)

    // --- 검증기 & MQTT ---
    std::unique_ptr<IpAddrValidityChecker> ip_addr_checker;
    std::unique_ptr<tod_network::MqttClientTemplated<ControlCmdReceiver>> its_client;

    // --- 상태/동시성 ---
    std::mutex        its_mutex;
    std::atomic<bool> connected_{false};
    std::string       broker_ip_{"127.0.0.1"};
    int               number_received_packages{0};

    // --- 최근 수신 ControlCmd (타임스탬프 업데이트용)
    tod_msgs::ControlCmd its_control_cmd_msg;

    // --- GPS 상태 (운용자/차량) ---
    float  oper_lat{0.0f};
    float  oper_long{0.0f};
    double veh_lat{0.0};
    double veh_long{0.0};
};
