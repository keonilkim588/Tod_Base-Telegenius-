#pragma once

#include <deque>
#include <fstream>
#include <memory>
#include <string>
#include <vector>
#include <mutex>
#include <atomic>
#include <cstdint>

#include "ros/ros.h"
#include "std_msgs/UInt16.h"
#include "std_msgs/Bool.h"
#include "std_msgs/Float64.h"
#include "std_srvs/SetBool.h"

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
    // pnh 는 파라미터와 두절 주입 서비스에 쓴다.
    void start(ros::NodeHandle& nh, ros::NodeHandle& pnh);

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

    // ── 명령 두절 주입 (시험 전용) ──────────────────────────────────────
    /// 워치독 시험을 위해 수신한 명령을 일정 시간 버린다. 물리적으로 랜선을
    /// 뽑는 것과 하류가 보는 조건이 같다 — mode_manager 는 콜백에서만
    /// 발행하므로 여기서 멈추면 control_cmd_final 이 즉시 멈춘다.
    ///
    /// ★ 제어 경로에서 명령을 버리는 코드다. allow_dropout_injection 을
    ///   명시하지 않으면 서비스도 타이머도 만들지 않는다. 기본 동작은
    ///   이 기능이 없을 때와 바이트 단위로 같다.
    bool on_inject_dropout(std_srvs::SetBool::Request&  req,
                           std_srvs::SetBool::Response& res);
    void on_dropout_timer(const ros::TimerEvent&);
    void end_dropout(const char* reason);

    // ── 지연 주입 (시험 전용) ───────────────────────────────────────────
    /// 수신한 명령을 FIFO 큐에 담았다가 늦춰 내보낸다.
    ///
    /// 메시지마다 독립적으로 지연을 주면 순서가 뒤집힌다 — 300 ms 걸린
    /// 명령이 50 ms 걸린 명령보다 늦게 도착한다. 실제 혼잡은 버퍼에
    /// 쌓이는 것이라 순서가 보존되므로, 방출 시각을 단조증가로 강제한다
    /// (release = max(recv + d, 직전 release)). 물리적 기전과도 맞다.
    ///
    /// 일정 지연은 공백을 만들지 않는다 (100 Hz 그대로, 시간만 밀린다).
    /// 다만 시작·종료 전이와 트레이스의 큰 값은 공백을 만들 수 있으므로
    /// 상한을 워치독 임계(0.6 s)보다 충분히 낮은 0.4 s 로 묶는다.
    bool on_inject_delay(std_srvs::SetBool::Request&  req,
                         std_srvs::SetBool::Response& res);
    void on_delay_timer(const ros::TimerEvent&);
    /// 다음 메시지에 적용할 지연 [ms]. 트레이스가 있으면 순환 재생한다.
    double next_delay_ms();
    bool load_trace(const std::string& path);
    /// 서비스 호출 시점에 지연값을 다시 읽는다.
    void pnh_param_refresh();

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

    // --- 명령 두절 주입 (시험 전용. 기본 비활성) ---
    ros::ServiceServer dropout_srv_;
    ros::Publisher     dropout_pub_;       // ~dropout_active (Bool). 기록에 창을 남긴다
    ros::Timer         dropout_timer_;
    /// MQTT 수신 스레드가 읽고 ROS 스레드가 쓴다. 그래서 atomic 이다.
    std::atomic<bool>  drop_active_{false};
    /// 만료 시각. 서비스·타이머 콜백 모두 ROS 스레드라 직렬화된다.
    ros::Time          drop_until_;
    bool               p_allow_injection_{false};
    double             p_dropout_sec_{3.0};

    // --- 지연 주입 (시험 전용. 기본 비활성) ---
    ros::ServiceServer delay_srv_;
    ros::Publisher     delay_pub_;        // ~delay_inject_ms (Float64). 꺼져 있으면 0
    ros::Timer         delay_timer_;
    std::atomic<bool>  delay_active_{false};
    std::mutex         q_mutex_;          // MQTT 스레드가 넣고 ROS 스레드가 뺀다
    std::deque<std::pair<ros::Time, tod_msgs::ControlCmd>> q_;
    ros::Time          last_release_;     // 순서 역전 방지용 단조증가 기준
    bool               p_allow_delay_inject_{false};
    double             p_delay_inject_ms_{100.0};
    std::string        p_delay_trace_path_{""};
    std::vector<double> trace_;
    size_t             trace_idx_{0};
    double             cur_delay_ms_{0.0};

    // --- GPS 상태 (운용자/차량) ---
    float  oper_lat{0.0f};
    float  oper_long{0.0f};
    double veh_lat{0.0};
    double veh_long{0.0};
};
