#pragma once

// ===== C++ / STL =====
#include <memory>
#include <mutex>
#include <deque>
#include <vector>
#include <map>
#include <thread>
#include <atomic>
#include <fstream>
#include <cstdint>

// ===== POSIX =====
#include <unistd.h>   // usleep

// ===== Qt =====
#include <QObject>
#include <QTime>
#include <QTimer>
#include <QApplication>

// ===== ROS =====
#include <ros/ros.h>
#include <ros/serialization.h>

// ===== Boost =====
#include <boost/asio/ip/address.hpp>
#include <boost/filesystem.hpp>

// ===== ROS msgs =====
#include <std_msgs/String.h>
#include <std_msgs/Bool.h>
#include "tod_msgs/Status.h"
#include "tod_msgs/ControlCmd.h"
#include "tod_msgs/ProbeVehicleData.h"
#include "tod_msgs/InputDevice.h"
#include "tod_msgs/inputDevice.h"

#include "nr_v2x_msgs/V2XDataConfig.h"
#include "nr_v2x_msgs/V2XConfig.h"
#include "nr_v2x_msgs/V2XStat.h"
#include "nr_v2x_msgs/ModemRxStatus.h"
#include "nr_v2x_msgs/ModemTxStatus.h"
#include "nr_v2x_msgs/CommUnitStatus.h"

#include "kona_driver_msgs/SteerReport.h"
#include "kona_driver_msgs/AccReport.h"

#include <tcpip_msgs/start_tcp_client.h>
#include <tcpip_msgs/stop_tcp_client.h>
#include <tcpip_msgs/start_tcp_server.h>
#include <tcpip_msgs/stop_tcp_server.h>
#include <tcpip_msgs/close_socket.h>
#include <tcpip_msgs/status.h>

// ===== App: utils / UI / ROS thread =====
#include "IpAddrValidityChecker.h"
#include "IPv4ValidityChecker.h"
#include "rosthread.h"
#include "v2xManagerWindow.h"

// ===== MQTT (Paho) & Wrapper =====
#include <mqtt/async_client.h>
#include "tod_network/mqtt_client_templated.h"

// 프로젝트 기본 포트(필요 시)
#define DEST_PORT 47347

class Manager : public QObject {
  Q_OBJECT

public:
  // ===== ctor / dtor =====
  Manager(const std::string& pathToYamlFile, const std::string& searchedKey);
  ~Manager();

  // ===== UI / Thread =====
  void show_window();
  void create_and_run_ros_thread();
  void wait_for_ros_thread_to_join();
  void create_close_qt_thread();
  void shutdown_qt_window();
  void wait_to_shut_down_qt_loop();

  // ===== 서비스/핸들러 (UI 신호에서 호출) =====
  void call_input_device_change_service(const std::string& input_device);
  void handle_signal_on_save_directory_path(const std::string cur_directory);

  void handle_signal_on_connect_clicked(const std::string& ip_addr_broker,
                                        const int port,
                                        const std::string& ip_addr_device);
  void handle_signal_on_disconnect_clicked();

  void handle_signal_on_start_clicked();
  void handle_signal_on_stop_clicked();
  void handle_signal_on_psid_add_delete_clicked(uint32_t psid, int action);
  void handle_signal_on_db_save_clicked(const nr_v2x_msgs::V2XDataConfig v2x_db);
  void handle_signal_control_sens_value(const std::string& name, int value);
  // 차량 측 제어권 중재 — 창의 [자율주행]/[TOD] 버튼이 부른다.
  void handle_signal_authority_changed(bool autonomous);
  // ===== DB 저장 쓰레드 =====
  void start_db_save(const int frequency_ms);
  void stop_db_save();

signals:
  void signal_psid_register_result(bool success, int action);
  void signal_vehicle_emergency_stop_released(uint8_t released);
  void signal_vehicle_lat_approved(uint8_t approved);
  void signal_vehicle_lon_approved(uint8_t approved);
  void signal_control_command_data(tod_msgs::ControlCmd);
  void signal_probe_vehicle_data(tod_msgs::ProbeVehicleData);
  void signal_v2x_stats_info(nr_v2x_msgs::V2XStat);
  void signal_modem_status(nr_v2x_msgs::ModemRxStatus, nr_v2x_msgs::ModemTxStatus);
  void signal_com_status(nr_v2x_msgs::CommUnitStatus);
  void signal_network_status(tcpip_msgs::status, std::string, bool);
  void signal_socket_id(bool success, uint32_t socket_id);
  void signal_Disconnect();  // 연결 실패/종료 시 UI 업데이트용
  // 차량측 waypoint 패널이 제어권을 넘겼을 때 창을 앞으로 (스레드 경계 통과용)
  void signal_focus_request(QString reason);
  // 차량 측 제어권 중재용 (isVehicle 일 때만 배선된다)
  void signal_engage_ready(QString reason);    // "" = 지금 자율주행 가능
  void signal_authority_mode(QString mode);    // "TOD" / "AUTONOMOUS"
  void signal_session_request(QString action); // "START" / "STOP"

private:
  // ===== ROS 콜백 =====
  void callback_control_command_data(const tod_msgs::ControlCmdConstPtr& msg);
  void callback_probe_vehicle_data(const tod_msgs::ProbeVehicleDataConstPtr& msg);
  void callback_v2x_stats(const nr_v2x_msgs::V2XStatConstPtr& msg);
  void callback_modem_rx(const nr_v2x_msgs::ModemRxStatusConstPtr& msg);
  void callback_modem_tx(const nr_v2x_msgs::ModemTxStatusConstPtr& msg);
  void callback_com_status(const nr_v2x_msgs::CommUnitStatusConstPtr& msg);
  void callback_network_status(const tcpip_msgs::statusConstPtr& msg);
  void callback_lat_status(const kona_driver_msgs::SteerReportConstPtr& msg);
  void callback_lon_status(const kona_driver_msgs::AccReportConstPtr& msg);
  void callback_ui_focus(const std_msgs::StringConstPtr& msg);
  void callback_engage_ready(const std_msgs::StringConstPtr& msg);
  void callback_authority_mode(const std_msgs::StringConstPtr& msg);
  void callback_session_request(const std_msgs::StringConstPtr& msg);
  // 조작자 상태 수신이 끊겼는지 주기적으로 알린다 (차량 역할에서만).
  void publish_operator_link_status();

  // ===== 내부 상태 갱신 =====
  void on_mode_changed(uint8_t mode);  // 0: Vehicle, 1: Operator (UI에서 라디오 버튼)
  void set_tod_status_of_its_status_msg(uint8_t connection_status);
  void set_v2x_db_of_its_status_msg(const nr_v2x_msgs::V2XDataConfig& cfg);
  void set_its_status_msg(const tod_msgs::Status& msg);
  void set_its_controlCmd_msg(const tod_msgs::ControlCmd& msg);
  void set_its_pvd_msg(const tod_msgs::ProbeVehicleData& msg);
  void set_its_network_msg(const tcpip_msgs::status& msg);
  void set_control_mode_to_its_status_msg(uint8_t control_mode);
  void set_video_rate_control_mode_to_its_status_msg(uint8_t operator_video_mode);
  void update_time_stamp();

  // ===== 주기적 GUI 갱신 =====
  void close_application_if_needed();
  void update_gui_if_different_from_its_tod_status();
  void update_gui_status_from_its_data();
  void update_gui_v2x_stats_info();
  void update_gui_socket_id(bool success, uint32_t socket_id);

  // ===== DB 처리 =====
  void db_save_loop(const int frequency_ms);
  std::string create_directory(const std::string path);
  void create_csvfile(const std::string dirPath);

  // ===== MQTT: 모드/토픽/클라이언트 관리 =====
  void make_topics_for_mode();               // 모드에 따른 토픽/클라ID 구성
  tod_msgs::Status make_status_for_publish();// 모드에 맞게 필드 정리된 스냅샷 생성

  // MQTT 클라이언트 제어
  bool create_mqtt_client(const std::string& client_id,
                          const std::string& ip_addr_broker);
  void set_mqtt_pub_topic_to(const std::string& topic);
  void set_mqtt_callback_to_topic(const std::string& topic_name);

  // MQTT pub loop 제어
  void start_frequent_mqtt_pub(const int frequency_ms);
  void stop_frequent_mqtt_pub();
  void mqtt_pub_loop(const int frequency_ms);
  void pub_its_status_msg_to_broker();

  // MQTT 수신 콜백 (Paho)
  void callback_await_response(const mqtt::const_message_ptr msg);

  // ===== 유틸 =====
  bool check_ip_addr_validity(const std::string& ip_addr);
  void set_ip_addr_of_its_status_msg(const std::string& broker_ip,
                                     const std::string& device_ip);
  void init_its_status_msg_data();

private:
  // ===== 유틸/스레드 =====
  std::unique_ptr<IpAddrValidityChecker> ip_addr_checker;
  std::thread its_thread, its_close_qt_thread, data_save_thread;

  // 내부 ROS 스핀 루프 매니저
  rosloop_manager its_ros_operator_loop, its_ros_vehicle_loop;

  // 상태 보호
  std::mutex its_mutex;

  // ===== ROS 노드/구독자 =====
  ros::NodeHandle nh_;
  ros::Subscriber sub_ctrl_cmd_, sub_pvd_, sub_v2xstat_, sub_modem_rx_, sub_modem_tx_, sub_com_status_, sub_network_;
  ros::Subscriber sub_acc_status_, sub_steer_status_;
  ros::Subscriber sub_ui_focus_;
  // ── 차량 측 제어권 중재 (isVehicle 일 때만 생성) ──────────────────
  ros::Subscriber sub_engage_ready_;    // /autonomous/engage_ready
  ros::Subscriber sub_authority_mode_;  // /autonomous/status
  ros::Subscriber sub_session_req_;     // /tod/ui/session_request
  ros::Publisher  pub_autonomous_enable_;   // /autonomous/enable
  ros::Publisher  pub_handover_request_;    // /autonomous/handover_request
  // 직전 제어권 모드. AUTONOMOUS → TOD 전이를 잡아 세션을 START 로 올린다.
  std::string last_authority_mode_;

  // ── 조작자 링크 감시 (isVehicle 일 때만) ──────────────────────────
  // 상대측 status_msg 를 마지막으로 받은 시각. ROS 토픽으로 나가는
  // /Vehicle/Manager/status_msg 의 operator_header.stamp 는 rosthread 발행
  // 루프가 차량 로컬 시각으로 덮어쓰므로(rosthread.h) 신선도 판정에 쓸 수
  // 없다. 그래서 수신 시각을 여기서 따로 잡는다.
  //
  // ★ its_mutex 를 쓰지 않는다. 그 락은 its_status_msg 를 지키며 20 Hz 발행
  //   루프와 GUI 가 이미 경합하는데, MQTT 콜백까지 얹을 이유가 없다.
  std::atomic<double> last_status_rx_sec_{0.0};
  ros::Publisher pub_operator_link_;      // /tod/operator_link_ok
  double operator_link_timeout_{2.0};

  // ===== UI/데이터 =====
  v2xManagerWindow* its_v2xManagerWindow{nullptr};

  tod_msgs::Status its_status_msg{}, gui_status{};
  tod_msgs::ControlCmd its_controlCmd_msg{};
  tod_msgs::ProbeVehicleData its_pvd_msg{};

  nr_v2x_msgs::V2XStat       its_v2x_stat_{};
  nr_v2x_msgs::ModemRxStatus last_modem_rx_{};
  nr_v2x_msgs::ModemTxStatus last_modem_tx_{};
  bool have_rx_{false}, have_tx_{false};

  tcpip_msgs::status its_network_msg{}, gui_network{};

  bool isVehicle_{false};

  // ===== 타이머 =====
  QTimer* check_timer_100{nullptr};
  QTimer* check_timer_10{nullptr};

  // ===== 네트워크/저장 =====
  std::map<uint32_t, std::string> m_server;
  std::map<uint32_t, std::string> m_client;
  std::string current_dir;
  std::ofstream file, s_file;
  bool stop_db_save_loop{false}, db_loop_is_running{false};
  bool recv_status{false}, send_status{false};
  tcpip_msgs::close_socket its_close_socket;
  bool ros_terminated{false};

  // ===== 모드/캐시 =====
  uint8_t mode_status_{0}; // 0: Vehicle, 1: Operator (Status.msg의 mode_status와 일치)
  std::atomic<uint64_t> number_received_packages{0};

  // ===== MQTT 상태 =====
  std::unique_ptr<tod_network::MqttClientTemplated<Manager>> its_client;
  std::string its_mqtt_status_msg_topic;
  std::string its_mqtt_sub_topic;
  std::string its_client_id;

  std::atomic<bool> stop_mqtt_pub_loop{false};
  std::atomic<bool> mqtt_pub_loop_is_running{false};
  std::thread its_mqtt_thread;
};
