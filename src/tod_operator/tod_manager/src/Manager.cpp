#include "tod_manager/Manager.h"

#include <QDate>
#include <QDateTime>
#include <cstring>    // memcpy

// ===== 생성/소멸 =====
Manager::Manager(const std::string& pathToYamlFile,
                 const std::string& searchedKey)
  : ip_addr_checker(new IPv4ValidityChecker)
{
  // ★ 역할을 가장 먼저 확정한다. init_its_status_msg_data() 가 isVehicle_ 로
  //   mode_status_(MQTT 토픽을 결정하는 값)를 정하는데, 예전에는 파라미터를
  //   그보다 한참 뒤에 읽어서 언제나 기본값 false → mode_status_=1(Operator)
  //   로 굳었다. 그 결과 차량이 자기 상태를 "Operator/Manager/status_msg" 에
  //   올리고 "Vehicle/Manager/status_msg" 를 구독해, 양방향 상태 교환이
  //   통째로 죽어 있었다 (실측: Vehicle/Manager/status_msg 0 Hz).
  //
  //   창 생성보다도 앞이어야 한다 — 창 생성자가 radioButton_Vehicle 을 눌러
  //   신호를 보내지만 아직 connect 전이라 그 신호는 버려진다.
  {
    ros::NodeHandle pnh("~");
    if (!pnh.param<bool>("isVehicle", isVehicle_, false))
      nh_.param<bool>("isVehicle", isVehicle_, false);
  }
  ROS_WARN("[Manager] 역할: %s (isVehicle=%s)",
           isVehicle_ ? "차량" : "오퍼레이터", isVehicle_ ? "true" : "false");

  init_its_status_msg_data();   // 여기서 mode_status_ 가 isVehicle_ 로 정해진다

  // 창 생성
  its_v2xManagerWindow = new v2xManagerWindow(pathToYamlFile, searchedKey, this);

  // 윈도우 ←→ 매니저 연결
  connect(its_v2xManagerWindow, &v2xManagerWindow::signal_on_pushButton_DBconfigSave_clicked,
          this, &Manager::handle_signal_on_db_save_clicked);
  connect(its_v2xManagerWindow, &v2xManagerWindow::signal_on_connectBtn_Connect_clicked,
          this, &Manager::handle_signal_on_connect_clicked);
  connect(its_v2xManagerWindow, &v2xManagerWindow::signal_on_connectBtn_Disconnect_clicked,
          this, &Manager::handle_signal_on_disconnect_clicked);
  connect(its_v2xManagerWindow, &v2xManagerWindow::signal_on_StartAndStopBtn_Start_clicked,
          this, &Manager::handle_signal_on_start_clicked);
  connect(its_v2xManagerWindow, &v2xManagerWindow::signal_on_StartAndStopBtn_Stop_clicked,
          this, &Manager::handle_signal_on_stop_clicked);
  connect(its_v2xManagerWindow, &v2xManagerWindow::signal_on_pushButton_PSID_Add_Delete_clicked,
          this, &Manager::handle_signal_on_psid_add_delete_clicked);
  connect(its_v2xManagerWindow, &v2xManagerWindow::signal_input_device_changed,
          this, &Manager::call_input_device_change_service);
  connect(its_v2xManagerWindow, &v2xManagerWindow::signal_save_directory_path_changed,
          this, &Manager::handle_signal_on_save_directory_path);
  connect(its_v2xManagerWindow, &v2xManagerWindow::signal_on_radioBtn_Select_clicked,
          this, &Manager::on_mode_changed);
  connect(its_v2xManagerWindow, &v2xManagerWindow::control_value_changed,
          this, &Manager::handle_signal_control_sens_value);

  connect(this, &Manager::signal_control_command_data,
          its_v2xManagerWindow, &v2xManagerWindow::get_control_command_data);
  connect(this, &Manager::signal_probe_vehicle_data,
          its_v2xManagerWindow, &v2xManagerWindow::get_probe_vehicle_data);
  connect(this, &Manager::signal_v2x_stats_info,
          its_v2xManagerWindow, &v2xManagerWindow::get_v2x_stats);
  connect(this, &Manager::signal_modem_status,
          its_v2xManagerWindow, &v2xManagerWindow::get_modem_status);
  connect(this, &Manager::signal_com_status,
          its_v2xManagerWindow, &v2xManagerWindow::get_com_status);
  connect(this, &Manager::signal_network_status,
          its_v2xManagerWindow, &v2xManagerWindow::change_network_status);
  connect(this, &Manager::signal_socket_id,
          its_v2xManagerWindow, &v2xManagerWindow::get_socket_id);

  // 차량측 waypoint 패널의 [TOD 복귀] → 이 창을 앞으로.
  // ROS 콜백은 AsyncSpinner 스레드에서 오므로 시그널(큐 연결)을 반드시 거친다.
  connect(this, &Manager::signal_focus_request,
          its_v2xManagerWindow, &v2xManagerWindow::bring_to_front);

  // 차량 측 제어권 중재. ROS 콜백은 AsyncSpinner 스레드에서 오므로
  // focus_request 와 마찬가지로 반드시 시그널(큐 연결)을 거친다.
  connect(this, &Manager::signal_engage_ready,
          its_v2xManagerWindow, &v2xManagerWindow::set_engage_ready);
  connect(this, &Manager::signal_authority_mode,
          its_v2xManagerWindow, &v2xManagerWindow::set_authority_mode);
  connect(this, &Manager::signal_session_request,
          its_v2xManagerWindow, &v2xManagerWindow::request_session);
  connect(its_v2xManagerWindow, &v2xManagerWindow::signal_authority_changed,
          this, &Manager::handle_signal_authority_changed);

  connect(this, &Manager::signal_vehicle_emergency_stop_released,
          its_v2xManagerWindow, &v2xManagerWindow::change_emergency_stop_released);
  connect(this, &Manager::signal_vehicle_lat_approved,
          its_v2xManagerWindow, &v2xManagerWindow::lat_approved);
  connect(this, &Manager::signal_vehicle_lon_approved,
          its_v2xManagerWindow, &v2xManagerWindow::lon_approved);

  // 역할은 생성자 맨 앞에서 이미 읽었다 (mode_status_ 가 그 값에 의존한다).
  // ROS 구독 설정
  sub_ctrl_cmd_    = nh_.subscribe<tod_msgs::ControlCmd>("/tod/control_cmd", 10, &Manager::callback_control_command_data, this);
  sub_pvd_         = nh_.subscribe<tod_msgs::ProbeVehicleData>("/tod/probe_vehicle_data", 10, &Manager::callback_probe_vehicle_data, this);
  sub_v2xstat_     = nh_.subscribe<nr_v2x_msgs::V2XStat>("/nr_v2x/stat", 10, &Manager::callback_v2x_stats, this);
  sub_modem_rx_    = nh_.subscribe<nr_v2x_msgs::ModemRxStatus>("/nr_v2x/modem_rx", 10, &Manager::callback_modem_rx, this);
  sub_modem_tx_    = nh_.subscribe<nr_v2x_msgs::ModemTxStatus>("/nr_v2x/modem_tx", 10, &Manager::callback_modem_tx, this);
  sub_com_status_  = nh_.subscribe<nr_v2x_msgs::CommUnitStatus>("/nr_v2x/comm_status", 10, &Manager::callback_com_status, this);
  sub_network_     = nh_.subscribe<tcpip_msgs::status>("/tcpip/status", 10, &Manager::callback_network_status, this);
  // 창을 앞으로 요청 (차량측 waypoint 패널이 제어권을 넘길 때 보낸다).
  // 오퍼레이터 국과 차량은 마스터가 서로 다르므로 이름이 겹칠 일은 없다.
  sub_ui_focus_    = nh_.subscribe<std_msgs::String>("/tod/ui/focus_request", 5, &Manager::callback_ui_focus, this);

  if (isVehicle_) {
    sub_acc_status_   = nh_.subscribe<kona_driver_msgs::AccReport>("acc_report", 10, &Manager::callback_lon_status, this);
    sub_steer_status_ = nh_.subscribe<kona_driver_msgs::SteerReport>("steer_report", 10, &Manager::callback_lat_status, this);

    // ── 차량 측 제어권 중재 ────────────────────────────────────────
    // 차량 측에서만 배선한다. 판단 재료(engage 가능 여부, follower 상태)가
    // 전부 차량 측에 있고, 오퍼레이터 국은 ROS 마스터가 달라 이 토픽들이
    // 건너가지 않는다.
    sub_engage_ready_   = nh_.subscribe<std_msgs::String>(
        "/autonomous/engage_ready", 5, &Manager::callback_engage_ready, this);
    sub_authority_mode_ = nh_.subscribe<std_msgs::String>(
        "/autonomous/status", 5, &Manager::callback_authority_mode, this);
    // 자율주행이 끝나거나 실패했을 때 TOD 세션을 START 로 올리는 경로.
    sub_session_req_    = nh_.subscribe<std_msgs::String>(
        "/tod/ui/session_request", 5, &Manager::callback_session_request, this);

    pub_autonomous_enable_ = nh_.advertise<std_msgs::Bool>(
        "/autonomous/enable", 1);
    // 자율 → TOD 는 즉시 해제가 아니라 HANDOVER 시퀀스를 태운다
    // (제동·정차 후 TOD 가속을 확인하고 넘긴다).
    pub_handover_request_  = nh_.advertise<std_msgs::Bool>(
        "/autonomous/handover_request", 1);

    // 조작자 상태 수신이 살아 있는가. 패널이 인터락 판정에 쓴다 —
    // 이게 없으면 링크가 죽었는데 EPS/ACC 가 물린 채 남아 [자율주행 실행]
    // 이 영구히 잠긴다.
    // 사설 네임스페이스에서 읽는다 (isVehicle 과 같은 함정을 반복하지 않는다).
    ros::NodeHandle pnh("~");
    pnh.param<double>("operator_link_timeout_s", operator_link_timeout_,
                      operator_link_timeout_);
    pub_operator_link_ = nh_.advertise<std_msgs::Bool>(
        "/tod/operator_link_ok", 1);
  }

  // GUI 타이머
  check_timer_100 = new QTimer(this);
  check_timer_10  = new QTimer(this);
  connect(check_timer_10,  &QTimer::timeout, this, &Manager::update_gui_if_different_from_its_tod_status);
  connect(check_timer_100, &QTimer::timeout, this, &Manager::update_gui_v2x_stats_info);
  connect(check_timer_100, &QTimer::timeout, this, &Manager::publish_operator_link_status);
  connect(check_timer_10,  &QTimer::timeout, this, &Manager::update_gui_status_from_its_data);
  connect(check_timer_10,  &QTimer::timeout, this, &Manager::close_application_if_needed);

  check_timer_10->start(10);
  check_timer_100->start(100);
  create_and_run_ros_thread();
}

Manager::~Manager() {
  if (its_v2xManagerWindow) delete its_v2xManagerWindow;
  if (check_timer_10)  { check_timer_10->stop();  delete check_timer_10;  }
  if (check_timer_100) { check_timer_100->stop(); delete check_timer_100; }
}

void Manager::show_window() {
  if (its_v2xManagerWindow) its_v2xManagerWindow->show();
}

// ===== ROS Thread =====
void Manager::create_and_run_ros_thread() {
  its_thread = std::thread([this](){
    its_ros_vehicle_loop
      .ros_run_spin_loop<tod_msgs::Status>(
        "ManagerNode",
        "tod_status",           // 구독 토픽과 통일
        &its_status_msg,
        &ros_terminated,
        &its_mutex,
        20.0
      );
  });
}

void Manager::wait_for_ros_thread_to_join() {
  if (its_thread.joinable()) its_thread.join();
  printf("ros thread joined\n");
}
void Manager::create_close_qt_thread() {
  its_close_qt_thread = std::thread(&Manager::wait_to_shut_down_qt_loop, this);
}
void Manager::wait_to_shut_down_qt_loop() {
  while (ros::ok()) {}
  wait_for_ros_thread_to_join();
  its_v2xManagerWindow->quitAll();
}
void Manager::shutdown_qt_window() { its_v2xManagerWindow->quitAll(); }

// ===== DB 저장 =====
void Manager::start_db_save(const int frequency_ms) {
  data_save_thread = std::thread(&Manager::db_save_loop, this, frequency_ms);
}
void Manager::stop_db_save() {
  stop_db_save_loop = true;
  if (file.is_open())  file.close();
  if (s_file.is_open()) s_file.close();
  if (data_save_thread.joinable()) data_save_thread.join();
  printf("db_save thread joined\n");
}
void Manager::db_save_loop(const int frequency_ms) {
  db_loop_is_running = true;
  QTime time; time.start();
  while (!stop_db_save_loop) {
    const int elapsed = time.elapsed();
    // recv_status / send_status 사용 시 여기서 파일에 쓰기
    if (elapsed > 60000) {
      if (file.is_open())  file.close();
      if (s_file.is_open()) s_file.close();
      create_csvfile(current_dir);
      time.restart();
    }
    usleep(static_cast<unsigned int>(frequency_ms) * 1000);
  }
  stop_db_save_loop = false;
  db_loop_is_running = false;
}

std::string Manager::create_directory(const std::string path) {
  QDate date_now = QDate::currentDate();
  std::string folder_path = path + "/" + date_now.toString(Qt::ISODate).toStdString();
  boost::filesystem::path p(folder_path);
  if (!boost::filesystem::exists(p)) boost::filesystem::create_directories(folder_path);

  boost::filesystem::create_directories(folder_path + "/sender");
  boost::filesystem::create_directories(folder_path + "/receive");
  return folder_path;
}
void Manager::create_csvfile(const std::string dirPath) {
  QDateTime time_now = QDateTime::currentDateTime();
  std::string r = dirPath + "/receive/" + time_now.toString("yyyy-MM-dd hh:mm").toStdString() + ".csv";
  std::string s = dirPath + "/sender/"  + time_now.toString("yyyy-MM-dd hh:mm").toStdString() + ".csv";
  if (!boost::filesystem::exists(r)) file.open(r);
  if (!boost::filesystem::exists(s)) s_file.open(s);
}

// ===== ROS Callbacks =====

void Manager::callback_control_command_data(const tod_msgs::ControlCmdConstPtr& msg) {
  if (!msg) return;
  if (msg->aeb_flag && isVehicle_)
    its_status_msg.vehicle_emergency_stop_released = 1;
  else
    its_status_msg.vehicle_emergency_stop_released = 0;

  set_its_controlCmd_msg(*msg);
  send_status = true;
}
void Manager::callback_probe_vehicle_data(const tod_msgs::ProbeVehicleDataConstPtr& msg) {
  if (!msg) return;
  set_its_pvd_msg(*msg);
}
void Manager::callback_v2x_stats(const nr_v2x_msgs::V2XStatConstPtr& msg) {
  if (!msg) return;
  its_v2x_stat_ = *msg;
}
void Manager::callback_modem_rx(const nr_v2x_msgs::ModemRxStatusConstPtr& msg) {
  if (!msg) return;
  last_modem_rx_ = *msg; have_rx_ = true;
  if (have_rx_ && have_tx_) emit signal_modem_status(last_modem_rx_, last_modem_tx_);
}
void Manager::callback_modem_tx(const nr_v2x_msgs::ModemTxStatusConstPtr& msg) {
  if (!msg) return;
  last_modem_tx_ = *msg; have_tx_ = true;
  if (have_rx_ && have_tx_) emit signal_modem_status(last_modem_rx_, last_modem_tx_);
}
void Manager::callback_com_status(const nr_v2x_msgs::CommUnitStatusConstPtr& msg) {
  if (!msg) return;
  emit signal_com_status(*msg);
}
void Manager::callback_network_status(const tcpip_msgs::statusConstPtr& msg) {
  if (!msg) return;
  set_its_network_msg(*msg);
}
// ★ its_mutex 를 잡는다. 이 두 콜백은 isVehicle 버그 때문에 지금까지 한 번도
//   돌지 않아 드러나지 않았지만, its_status_msg 는 20 Hz 발행 루프가 같은
//   락으로 읽는다. 되살리면서 경합을 남겨두지 않는다.
void Manager::callback_lat_status(const kona_driver_msgs::SteerReportConstPtr& msg) {
  if (!msg) return;
  std::lock_guard<std::mutex> lk(its_mutex);
  its_status_msg.vehicle_lat_control_status = msg->eps_control_status;
}
void Manager::callback_lon_status(const kona_driver_msgs::AccReportConstPtr& msg) {
  if (!msg) return;
  std::lock_guard<std::mutex> lk(its_mutex);
  its_status_msg.vehicle_lon_control_status = msg->acc_control_status;
}

// 창을 앞으로 — 여기서 위젯을 직접 만지면 안 된다 (AsyncSpinner 스레드).
// 시그널로 Qt 스레드에 넘긴다.
void Manager::callback_ui_focus(const std_msgs::StringConstPtr& msg) {
  if (!msg) return;
  emit signal_focus_request(QString::fromStdString(msg->data));
}

void Manager::callback_engage_ready(const std_msgs::StringConstPtr& msg) {
  if (!msg) return;
  emit signal_engage_ready(QString::fromStdString(msg->data));
}

void Manager::callback_authority_mode(const std_msgs::StringConstPtr& msg) {
  if (!msg) return;
  const std::string mode = msg->data;
  emit signal_authority_mode(QString::fromStdString(mode));

  // ★ 자율 → TOD 로 넘어오는 순간 세션을 START 로 올린다.
  //   인계·완주·E-STOP·수동 전환이 전부 이 전이를 지나므로, 여기 한 곳이면
  //   모든 경로가 덮인다. follower 에 UI 관심사를 넣지 않으려는 것이기도 하다.
  //
  //   전이에서만 동작해야 한다. mode_manager 는 기동 시에도 "TOD" 를 한 번
  //   발행하는데(초기 모드), 그때까지 START 를 눌러버리면 조작자가 아직
  //   준비되지 않은 세션이 열린다.
  if (mode == "TOD" && last_authority_mode_ == "AUTONOMOUS") {
    ROS_WARN("[Manager] 자율주행 → TOD 전이 — 세션 START 요청");
    emit signal_session_request(QStringLiteral("START"));
  }
  last_authority_mode_ = mode;
}

void Manager::callback_session_request(const std_msgs::StringConstPtr& msg) {
  if (!msg) return;
  emit signal_session_request(QString::fromStdString(msg->data));
}

void Manager::publish_operator_link_status() {
  // ★ 차량 역할에서만. 오퍼레이터 국에서는 퍼블리셔를 만들지 않았으므로
  //   가드가 없으면 미초기화 퍼블리셔를 건드린다.
  if (!isVehicle_ || !pub_operator_link_) return;

  const double last = last_status_rx_sec_.load();
  // 한 번도 못 받았으면 두절로 본다 (조작자가 아직 접속하지 않은 상태).
  const bool ok = (last > 0.0) &&
                  ((ros::Time::now().toSec() - last) < operator_link_timeout_);

  std_msgs::Bool m; m.data = ok;
  pub_operator_link_.publish(m);
}

void Manager::handle_signal_authority_changed(bool autonomous) {
  if (autonomous) {
    // 켜는 것은 요청일 뿐이다 — follower 의 engage 게이트(정차·방향·경로
    // 거리·RTK)가 그대로 살아 있어 조건이 안 맞으면 차는 움직이지 않는다.
    std_msgs::Bool m; m.data = true;
    pub_autonomous_enable_.publish(m);
    ROS_WARN("[Manager] 제어권 → 자율주행 (enable=true)");
  } else {
    // ★ enable=false 를 직접 쏘지 않는다. 그러면 제동 없이 손을 놓게 되고
    //   뒤이은 정리 명령이 mode_manager 에서 버려진다. follower 가 제동으로
    //   세운 뒤 스스로 넘기게 한다.
    std_msgs::Bool m; m.data = true;
    pub_handover_request_.publish(m);
    ROS_WARN("[Manager] 제어권 → TOD (인계 요청 — 제동 후 넘어간다)");
  }
}

// ===== 서비스/핸들러 =====
void Manager::handle_signal_on_db_save_clicked(const nr_v2x_msgs::V2XDataConfig v2x_db){
  set_v2x_db_of_its_status_msg(v2x_db);
}

void Manager::make_topics_for_mode()
{
  const bool isOperator = (mode_status_ == 1); // 1 = Operator
  if (isOperator) {
    its_mqtt_status_msg_topic = "Operator/Manager/status_msg";
    its_mqtt_sub_topic        = "Vehicle/Manager/status_msg";
    its_client_id             = "operator_client1";
  } else {
    its_mqtt_status_msg_topic = "Vehicle/Manager/status_msg";
    its_mqtt_sub_topic        = "Operator/Manager/status_msg";
    its_client_id             = "kona_client1";
  }
  // ★ 해석된 토픽을 남긴다. 역할이 뒤집혀도 조용히 동작해서(명령·영상은 별도
  //   클라이언트라 멀쩡하다) 상태 교환만 죽는데, 그걸 알아채기가 어려웠다.
  ROS_WARN("[Manager] MQTT 역할=%s  pub=%s  sub=%s  id=%s",
           isOperator ? "Operator" : "Vehicle",
           its_mqtt_status_msg_topic.c_str(), its_mqtt_sub_topic.c_str(),
           its_client_id.c_str());
}

void Manager::handle_signal_on_connect_clicked(const std::string& ip_addr_broker,
                                               const int /*port*/,
                                               const std::string& ip_addr_device)
{
  if (!ip_addr_checker->validate(ip_addr_broker)) {
    std::cerr << "Manager: Broker IP address format is not valid\n";
    return;
  }

  make_topics_for_mode();

  bool ok = create_mqtt_client(its_client_id, ip_addr_broker);
  if (ok) {
    set_mqtt_pub_topic_to(its_mqtt_status_msg_topic);
    set_mqtt_callback_to_topic(its_mqtt_sub_topic);
    start_frequent_mqtt_pub(10);
    set_ip_addr_of_its_status_msg(ip_addr_broker, ip_addr_device);
    set_tod_status_of_its_status_msg(tod_msgs::Status::TOD_STATUS_UPLINK_ONLY);
  } else {
    set_tod_status_of_its_status_msg(tod_msgs::Status::TOD_STATUS_IDLE);
    emit signal_Disconnect();
  }
}

bool Manager::check_ip_addr_validity(const std::string& ip_addr) {
  return ip_addr_checker->validate(ip_addr);
}

bool Manager::create_mqtt_client(const std::string& client_id,
                                 const std::string& ip_addr_broker) {
  if (!check_ip_addr_validity(ip_addr_broker)) {
    std::cerr << "Manager: Broker IP address format is not valid\n";
    return false;
  }
  its_client.reset(new tod_network::MqttClientTemplated<Manager>(ip_addr_broker, client_id));
  if (its_client->is_connected()) {
    return true;
  } else {
    std::cerr << "Manager: Could not reach provided broker\n";
    return false;
  }
}

void Manager::set_mqtt_pub_topic_to(const std::string& topic) {
  its_mqtt_status_msg_topic = topic;
}

void Manager::set_mqtt_callback_to_topic(const std::string& topic_name) {
  its_client->subscribe(topic_name, 1, &Manager::callback_await_response, this);
}

void Manager::callback_await_response(const mqtt::const_message_ptr msg) {
  const auto& payload = msg->get_payload(); // std::string
  ros::serialization::IStream stream(
      reinterpret_cast<uint8_t*>(const_cast<char*>(payload.data())),
      static_cast<uint32_t>(payload.size()));

  tod_msgs::Status tmp;
  try {
    ros::serialization::Serializer<tod_msgs::Status>::read(stream, tmp);
  } catch (const std::exception& e) {
    ROS_ERROR("Manager: MQTT deserialization failed: %s", e.what());
    return;
  }

  set_its_status_msg(tmp);
  // 상대측 상태를 받은 시각. 신선도 판정의 유일한 근거다 (Manager.h 참조).
  last_status_rx_sec_.store(ros::Time::now().toSec());

  if (number_received_packages >= std::numeric_limits<uint64_t>::max())
    number_received_packages = 0;
  ++number_received_packages;
}

void Manager::start_frequent_mqtt_pub(const int frequency_ms) {
  if (mqtt_pub_loop_is_running) return;
  stop_mqtt_pub_loop = false;
  its_mqtt_thread = std::thread(&Manager::mqtt_pub_loop, this, frequency_ms);
}

void Manager::stop_frequent_mqtt_pub() {
  if (!mqtt_pub_loop_is_running) return;
  stop_mqtt_pub_loop = true;
  if (its_mqtt_thread.joinable()) its_mqtt_thread.join();
}

void Manager::mqtt_pub_loop(const int frequency_ms) {
  mqtt_pub_loop_is_running = true;
  while (!stop_mqtt_pub_loop) {
    pub_its_status_msg_to_broker();
    usleep(static_cast<unsigned int>(frequency_ms) * 1000);
  }
  mqtt_pub_loop_is_running = false;
}

tod_msgs::Status Manager::make_status_for_publish() {
  std::lock_guard<std::mutex> lk(its_mutex);
  tod_msgs::Status out = its_status_msg;

  const bool isOperator = (mode_status_ == 1);
  if (isOperator) {
    out.operator_header.stamp = ros::Time::now();

    // vehicle 쪽 최소화
    out.vehicle_emergency_stop_released = 0;
    out.vehicle_lat_control_status = 0;
    out.vehicle_lon_control_status = 0;
    out.vehicle_ip_address.clear();
    out.vehicle_header.stamp = ros::Time(0);
  } else {
    out.vehicle_header.stamp = ros::Time::now();

    // operator 쪽 최소화
    out.operator_ip_address.clear();
    out.operator_broker_ip_address.clear();
    out.operator_header.stamp = ros::Time(0);
  }
  // 현재 모드도 싱크(선택)
  out.mode_status = mode_status_;
  return out;
}

void Manager::pub_its_status_msg_to_broker() {
  const tod_msgs::Status local = make_status_for_publish();

  const ros::SerializedMessage ser =
      ros::serialization::serializeMessage<tod_msgs::Status>(local);

  try {
    its_client->publish(its_mqtt_status_msg_topic, 1,
                        reinterpret_cast<char*>(ser.message_start),
                        ser.num_bytes);
  } catch (const std::exception& e) {
    ROS_ERROR("Manager: MQTT publish failed: %s", e.what());
  }
}

void Manager::handle_signal_on_disconnect_clicked() {
  set_tod_status_of_its_status_msg(tod_msgs::Status::TOD_STATUS_IDLE);

  if (mqtt_pub_loop_is_running) {
    // 끊기 전 상태 통지
    pub_its_status_msg_to_broker();
    stop_frequent_mqtt_pub();
  }
}

void Manager::handle_signal_on_start_clicked() {
  set_tod_status_of_its_status_msg(tod_msgs::Status::TOD_STATUS_TELEOPERATION);
  if (!current_dir.empty()) { create_csvfile(current_dir); start_db_save(20); }
}
void Manager::handle_signal_on_stop_clicked() {
  set_tod_status_of_its_status_msg(tod_msgs::Status::TOD_STATUS_UPLINK_ONLY);
  if (db_loop_is_running) stop_db_save();
}
void Manager::handle_signal_on_psid_add_delete_clicked(uint32_t /*psid*/, int /*action*/) {
  // 필요 시 서비스 호출 구현
}
void Manager::call_input_device_change_service(const std::string& input_device) {
  tod_msgs::InputDevice input_device_request;
  input_device_request.request.input_device_directory = input_device;
  bool success =  ros::service::call("change_input_device", input_device_request);
  if (!success) {
    ROS_ERROR("Could not reach service server for input device change at %s",
              ros::this_node::getName().c_str());
  }
}
void Manager::handle_signal_on_save_directory_path(const std::string cur_directory) {
  current_dir = create_directory(cur_directory);
}


// ===== 내부 상태 갱신 =====
void Manager::on_mode_changed(uint8_t mode) {
  mode_status_ = mode; // 0: Vehicle, 1: Operator
  // MQTT가 이미 연결돼 있으면 구독 토픽만 재설정
  if (its_client && its_client->is_connected()) {
    make_topics_for_mode();
    set_mqtt_pub_topic_to(its_mqtt_status_msg_topic);
    set_mqtt_callback_to_topic(its_mqtt_sub_topic);
  }
}

void Manager::handle_signal_control_sens_value(const std::string& name, int value) {
    
    if (name == "MaxVelocity") {
        its_status_msg.max_velocity = value;
    } 
    // if (name == "ControlAccel") {
    //     control_sens_msg_.lin_acc_pct = value;
    // } else if (name == "ControlDecel") {
    //     control_sens_msg_.lin_dec_pct = value;
    // } else if (name == "ControlLateral") {
    //     control_sens_msg_.ang_acc_pct = value;
    // } else if (name == "Daedzone") {
    //     control_sens_msg_.deadzone_pct = value;
    // }
    // control_sens_pub_->publish(control_sens_msg_);
}

void Manager::set_tod_status_of_its_status_msg(uint8_t s) {
  std::lock_guard<std::mutex> lk(its_mutex);
  its_status_msg.tod_status = s;
  update_time_stamp();
}

void Manager::set_v2x_db_of_its_status_msg(const nr_v2x_msgs::V2XDataConfig& cfg)
{
  const char* kSrvName = "/v2x_config";
  if (!ros::service::exists(kSrvName, /*print_failure=*/false)) {
    ROS_ERROR_STREAM("Manager: Service " << kSrvName << " is not available.");
    return;
  }

  nr_v2x_msgs::V2XConfig srv;
  srv.request.psid_ext   = cfg.psid_ext;
  srv.request.cast_mode  = cfg.cast_mode;
  srv.request.src_id     = cfg.src_id;
  srv.request.dst_id     = cfg.dst_id;

  srv.request.eDeviceType   = cfg.eDeviceType;
  srv.request.eTeleCommType = cfg.eTeleCommType;
  srv.request.unDeviceId    = cfg.unDeviceId;
  srv.request.eServiceId    = cfg.eServiceId;
  srv.request.eActionType   = cfg.eActionType;
  srv.request.eRegionId     = cfg.eRegionId;
  srv.request.ePayloadType  = cfg.ePayloadType;
  srv.request.eCommId       = cfg.eCommId;
  srv.request.usDbVer       = cfg.usDbVer;
  srv.request.usHwVer       = cfg.usHwVer;
  srv.request.usSwVer       = cfg.usSwVer;

  const bool ok = ros::service::call(kSrvName, srv);
  if (!ok) {
    ROS_ERROR_STREAM("Manager: Service call to " << kSrvName << " failed (transport error).");
    return;
  }

  if (srv.response.success) {
    ROS_INFO_STREAM("Manager: V2X config applied. msg=\"" << srv.response.message << "\"");
  } else {
    ROS_WARN_STREAM("Manager: V2X config rejected by server. msg=\"" << srv.response.message << "\"");
  }
}

void Manager::init_its_status_msg_data() {
  std::lock_guard<std::mutex> lk(its_mutex);

  its_status_msg.mode_status = 0; // Vehicle 기본

  its_status_msg.operator_input_device = InputDevice::G29;

  its_status_msg.operator_broker_ip_address = "127.0.0.1";
  its_status_msg.operator_ip_address        = "127.0.0.1";
  its_status_msg.vehicle_ip_address         = "127.0.0.1";

  its_status_msg.operator_control_mode = tod_msgs::Status::CONTROL_MODE_DIRECT;
  its_status_msg.operator_video_mode   = tod_msgs::Status::VIDEO_CONTROL_MODE_SINGLE;
  its_status_msg.tod_status            = tod_msgs::Status::TOD_STATUS_IDLE;

  its_status_msg.oper_lat = 0.0f;
  its_status_msg.oper_long = 0.0f;

  its_status_msg.vehicle_lat_control_status      = 0;
  its_status_msg.vehicle_lon_control_status      = 0;
  its_status_msg.vehicle_emergency_stop_released = 0;

  if(isVehicle_) mode_status_ = 0;
  else mode_status_ = 1;

  update_time_stamp();
}

void Manager::set_its_status_msg(const tod_msgs::Status& msg) {
  std::lock_guard<std::mutex> lk(its_mutex);
  // 수신 메시지의 mode에 따라 필요한 부분만 반영
  if (mode_status_ == 0) { // Vehicle 모드일 때, 원격(Operator) 필드를 수용
    its_status_msg.operator_broker_ip_address = msg.operator_broker_ip_address;
    its_status_msg.operator_ip_address        = msg.operator_ip_address;
    its_status_msg.operator_control_mode      = msg.operator_control_mode;
    its_status_msg.operator_video_mode        = msg.operator_video_mode;
    its_status_msg.tod_status                 = msg.tod_status;
    its_status_msg.oper_lat                   = msg.oper_lat;
    its_status_msg.oper_long                  = msg.oper_long;
    its_status_msg.max_velocity               = msg.max_velocity;
  } else { // Operator 모드일 때, 원격(Vehicle) 필드를 수용
    its_status_msg.vehicle_emergency_stop_released = msg.vehicle_emergency_stop_released;
    its_status_msg.vehicle_lat_control_status      = msg.vehicle_lat_control_status;
    its_status_msg.vehicle_lon_control_status      = msg.vehicle_lon_control_status;
    its_status_msg.vehicle_ip_address              = msg.vehicle_ip_address;
  }

}

void Manager::set_its_controlCmd_msg(const tod_msgs::ControlCmd& msg) {
  std::lock_guard<std::mutex> lk(its_mutex);
  its_controlCmd_msg = msg;
  update_time_stamp();
}
void Manager::set_its_pvd_msg(const tod_msgs::ProbeVehicleData& msg) {
  std::lock_guard<std::mutex> lk(its_mutex);
  its_pvd_msg = msg;
  update_time_stamp();
}
void Manager::set_its_network_msg(const tcpip_msgs::status& msg) {
  std::lock_guard<std::mutex> lk(its_mutex);
  its_network_msg = msg;
}
void Manager::set_control_mode_to_its_status_msg(uint8_t control_mode) {
  std::lock_guard<std::mutex> lk(its_mutex);
  its_status_msg.operator_control_mode = control_mode;
  update_time_stamp();
}
void Manager::set_video_rate_control_mode_to_its_status_msg(uint8_t operator_video_mode) {
  std::lock_guard<std::mutex> lk(its_mutex);
  its_status_msg.operator_video_mode = operator_video_mode;
  update_time_stamp();
}
void Manager::update_time_stamp() {
  ros::Time::init();
  if (mode_status_ == 1) { // 1: Operator
    its_status_msg.operator_header.stamp = ros::Time::now();
  } else {
    its_status_msg.vehicle_header.stamp = ros::Time::now();
  }
}

// ===== 주기적 GUI 갱신 =====
void Manager::close_application_if_needed() {
  if (ros_terminated) {
    ros_terminated = false;
    printf("\nManager: STARTED TO SHUTDOWN THE APPLICATION - WAITING FOR THREADS TO JOIN\n");
    wait_for_ros_thread_to_join();
    QApplication::quit();
    printf("\n");
  }
}

void Manager::update_gui_if_different_from_its_tod_status() {
  gui_status  = its_v2xManagerWindow->get_gui_status();
  gui_network = its_v2xManagerWindow->get_network_status();

  if (gui_status.vehicle_emergency_stop_released != its_status_msg.vehicle_emergency_stop_released)
    emit signal_vehicle_emergency_stop_released(its_status_msg.vehicle_emergency_stop_released);
  if (gui_status.vehicle_lat_control_status != its_status_msg.vehicle_lat_control_status)
    emit signal_vehicle_lat_approved(its_status_msg.vehicle_lat_control_status);
  if (gui_status.vehicle_lon_control_status != its_status_msg.vehicle_lon_control_status)
    emit signal_vehicle_lon_approved(its_status_msg.vehicle_lon_control_status);

  bool socket_add_flag = false;
  if (gui_network.tcp_sockets.size() < its_network_msg.tcp_sockets.size()) {
    auto& last = its_network_msg.tcp_sockets.back();
    boost::asio::ip::address_v4::bytes_type b;
    std::memcpy(b.data(), last.remote_endpoint.ip.data(), 4);
    boost::asio::ip::address_v4 remote_addr(b);
    std::string remote_port = std::to_string(last.remote_endpoint.port);
    if (its_status_msg.operator_control_mode == tod_msgs::Status::CONTROL_MODE_INDIRECT)
      m_client.insert({last.id, remote_addr.to_string()+":"+remote_port});
    else
      m_server.insert({last.id, remote_addr.to_string()+":"+remote_port});
    socket_add_flag = true;
    emit signal_network_status(its_network_msg, remote_addr.to_string()+":"+remote_port, socket_add_flag);
  } else {
    emit signal_network_status(its_network_msg, "", false);
  }
}

void Manager::update_gui_status_from_its_data() {
  emit signal_probe_vehicle_data(its_pvd_msg);
  emit signal_control_command_data(its_controlCmd_msg);
}

void Manager::update_gui_v2x_stats_info() {
  emit signal_v2x_stats_info(its_v2x_stat_);
}

// ===== GUI 보조 =====
void Manager::update_gui_socket_id(bool success, uint32_t socket_id) {
  emit signal_socket_id(success, socket_id);
}

// ===== 유틸 =====
bool Manager::check_ip_addr_validity(const std::string& ip_addr);
void Manager::set_ip_addr_of_its_status_msg(const std::string& broker_ip,
                                            const std::string& device_ip) {
  std::lock_guard<std::mutex> lk(its_mutex);
  const bool isOperator = (mode_status_ == 1);
  if (isOperator) {
    its_status_msg.operator_broker_ip_address = broker_ip;
    its_status_msg.operator_ip_address        = device_ip;
  } else {
    // vehicle 측에 브로커/디바이스 필드가 별도로 있다면 여기에 설정
    its_status_msg.vehicle_ip_address         = device_ip;
    its_status_msg.operator_broker_ip_address = broker_ip;

    // 필요한 경우 vehicle_broker_ip_address 같은 커스텀 필드를 추가 가능
  }
}
