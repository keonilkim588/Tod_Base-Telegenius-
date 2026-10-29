#include "kona_control_probe.hpp"

namespace tod_kona_bridge {

static inline double rad2deg(double rad) { return rad * 180.0 / M_PI; }

KonaControlProbeNode::KonaControlProbeNode(ros::NodeHandle& nh, ros::NodeHandle& pnh)
: nh_(nh), pnh_(pnh)
{
  // -------- parameters --------
  loop_rate_hz_  = pnh_.param("loop_rate_hz", 30.0);
  speed_is_kmh_  = pnh_.param("speed_is_kmh", true);

  topic_cmd_     = pnh_.param<std::string>("control_cmd_topic", "/Vehicle/Control/control_cmd_data");

  topic_primary_ = pnh_.param<std::string>("primary_command_topic", "primary_command");
  topic_second_  = pnh_.param<std::string>("second_command_topic",  "second_command");

  topic_steer_   = pnh_.param<std::string>("steer_report_topic", "/Vehicle/kona/interface/steer_report");
  topic_acc_     = pnh_.param<std::string>("acc_report_topic",   "/Vehicle/kona/interface/acc_report");
  topic_brake_   = pnh_.param<std::string>("brake_report_topic", "/Vehicle/kona/interface/brake_report");
  topic_wheel_   = pnh_.param<std::string>("wheel_report_topic", "/Vehicle/kona/interface/wheel_report");
  topic_gear_    = pnh_.param<std::string>("gear_report_topic",  "/Vehicle/kona/interface/gear_report");

  topic_fix_     = pnh_.param<std::string>("fix_topic",     "/fix");
  topic_heading_ = pnh_.param<std::string>("heading_topic", "/heading");

  topic_pvd_     = pnh_.param<std::string>("pvd_topic", "probe_vehicle_data");

  vehicle_name_  = pnh_.param<std::string>("vehicleName", "");
  vehicle_id_    = pnh_.param<std::string>("vehicleNum", "");
  vehicle_type_  = static_cast<std::uint16_t>(pnh_.param("vehicleType", 0));

  cache_.vehicle_name = vehicle_name_;
  cache_.vehicle_id   = vehicle_id_;
  cache_.vehicle_type = vehicle_type_;

  // 명령 두절 워치독 params
  wd_enabled_     = pnh_.param("cmd_watchdog_enabled", false);
  wd_timeout_sec_ = pnh_.param("cmd_watchdog_timeout_sec", 0.3);
  wd_decel_       = pnh_.param("cmd_watchdog_decel_mps2", -3.0);
  if (wd_decel_ > 0.0) {
    ROS_WARN("%s: cmd_watchdog_decel_mps2(%.2f) 가 양수다 — 감속이 아니라 가속 지령이 된다. "
             "0 으로 바꾼다.", ros::this_node::getName().c_str(), wd_decel_);
    wd_decel_ = 0.0;
  }

  // Speed governor params
  gov_param_.enabled   = pnh_.param("gov_enabled", true);
  gov_param_.v_max_mps = pnh_.param("gov_vmax_mps", 16.7);
  gov_param_.hyst_mps  = pnh_.param("gov_hyst_mps", 0.7);
  gov_param_.Kp        = pnh_.param("gov_Kp", 1.5);
  gov_param_.a_min     = pnh_.param("gov_a_min", -3.0);
  gov_param_.a_max     = pnh_.param("gov_a_max", +1.0);
  governor_.setParams(gov_param_);

  eps_speed_    = pnh_.param("eps_speed", +1.0);
  gear_lock_speed_   = pnh_.param("gear_lock_speed_mps", 0.3);
  gear_lock_confirm_ = pnh_.param("gear_lock_confirm_ticks", 5);


  // -------- publishers --------
  pub_primary_ = nh_.advertise<kona_driver_msgs::PrimaryCommand>(topic_primary_, 1);
  pub_second_  = nh_.advertise<kona_driver_msgs::SecondCommand>(topic_second_, 1);
  pub_pvd_     = nh_.advertise<tod_msgs::ProbeVehicleData>(topic_pvd_, 1);

  // -------- subscribers --------
  sub_cmd_   = nh_.subscribe(topic_cmd_, 1, &KonaControlProbeNode::onControlCmd, this);
  // 제어권 표시용. mode_manager 가 latched 로 발행한다.
  sub_authority_ = nh_.subscribe("/autonomous/status", 1,
                                 &KonaControlProbeNode::onAuthorityMode, this);

  sub_steer_ = nh_.subscribe(topic_steer_, 1, &KonaControlProbeNode::onSteer, this);
  sub_acc_   = nh_.subscribe(topic_acc_,   1, &KonaControlProbeNode::onAcc, this);
  sub_brake_ = nh_.subscribe(topic_brake_, 1, &KonaControlProbeNode::onBrake, this);
  sub_wheel_ = nh_.subscribe(topic_wheel_, 1, &KonaControlProbeNode::onWheel, this);
  sub_gear_  = nh_.subscribe(topic_gear_,  1, &KonaControlProbeNode::onGear, this);

  sub_fix_     = nh_.subscribe(topic_fix_,     1, &KonaControlProbeNode::onFix, this);
  sub_heading_ = nh_.subscribe(topic_heading_, 1, &KonaControlProbeNode::onHeading, this);

  // -------- timer --------
  const double period = 1.0 / std::max(1.0, loop_rate_hz_);
  pub_wd_ = pnh_.advertise<std_msgs::Bool>("cmd_watchdog_tripped", 1, true);
  { std_msgs::Bool b; b.data = false; pub_wd_.publish(b); }   // 구독자가 정의된 값을 보게

  if (wd_enabled_) {
    ROS_WARN("%s: 명령 두절 워치독 활성 — 임계 %.2f s, 두절 시 %.2f m/s^2 지령 (조향은 유지)",
             ros::this_node::getName().c_str(), wd_timeout_sec_, wd_decel_);
  } else {
    ROS_WARN("%s: 명령 두절 워치독 **비활성** — 명령이 끊겨도 마지막 값을 계속 CAN 으로 보낸다. "
             "cmd_watchdog_enabled:=true 로 켤 것.", ros::this_node::getName().c_str());
  }

  timer_ = nh_.createTimer(ros::Duration(period), &KonaControlProbeNode::onTimer, this);

  ROS_INFO_STREAM("kona_control_probe_node up"
    << " | cmd=" << topic_cmd_
    << " | primary=" << topic_primary_
    << " | second=" << topic_second_
    << " | pvd=" << topic_pvd_
    << " | rate=" << loop_rate_hz_ << "Hz");
}

// ---------- Callbacks ----------
void KonaControlProbeNode::onControlCmd(const tod_msgs::ControlCmd::ConstPtr& m) {
  if (!m) return;
  std::lock_guard<std::mutex> lk(mtx_);
  last_cmd_time_ = ros::Time::now();   // 워치독 기준. 메시지 stamp 가 아니라 수신 시각이다
                                       // (상류 클럭이 틀려도 두절 판정은 영향받지 않아야 한다)
  control_.target_steer_angle = static_cast<int>(m->control.steering_angle);
  control_.steering_angle_velocity = static_cast<int>(m->control.steering_angle_velocity);
  control_.target_indicator   = m->indicator.data;
  control_.target_gear        = m->shift.data;
  control_.remote_flag        = m->remote_flag;
  control_.aeb_flag           = m->aeb_flag;

  // [-3, +1], floor to 0.01
  control_.target_acceleration = clampAccelFloor2(static_cast<float>(m->acceleration));
}

void KonaControlProbeNode::onAuthorityMode(const std_msgs::String::ConstPtr& m) {
  if (!m) return;
  std::lock_guard<std::mutex> lk(mtx_);
  cache_.autonomous_authority = (m->data == "AUTONOMOUS");
}

void KonaControlProbeNode::onSteer(const kona_driver_msgs::SteerReport::ConstPtr& m) {
  if (!m) return;
  std::lock_guard<std::mutex> lk(mtx_);
  cache_.steer = *m;
  if (!printed_first_data_) {
    printed_first_data_ = true;
    ROS_INFO("%s: Received first kona data from can interface!", ros::this_node::getName().c_str());
  }
}

void KonaControlProbeNode::onAcc(const kona_driver_msgs::AccReport::ConstPtr& m)   { 
  if (!m) return; 
  std::lock_guard<std::mutex> lk(mtx_); 
  cache_.acc = *m; 
}

void KonaControlProbeNode::onBrake(const kona_driver_msgs::BrakeReport::ConstPtr& m){ 
  if (!m) return; 
  std::lock_guard<std::mutex> lk(mtx_); 
  cache_.brake = *m; 
}

void KonaControlProbeNode::onWheel(const kona_driver_msgs::WheelSpeedReport::ConstPtr& m){
  if (!m) return; 
  std::lock_guard<std::mutex> lk(mtx_); 
  cache_.wheel = *m; 
}

void KonaControlProbeNode::onGear(const kona_driver_msgs::GearReport::ConstPtr& m) { 
  if (!m) return; 
  std::lock_guard<std::mutex> lk(mtx_); 
  cache_.gear = *m;
  cache_.gear_seen = true;
}

void KonaControlProbeNode::onFix(const sensor_msgs::NavSatFix::ConstPtr& m) {
  if (!m) return;
  std::lock_guard<std::mutex> lk(mtx_);
  cache_.lat = m->latitude;
  cache_.lon = m->longitude;
  cache_.alt = static_cast<float>(m->altitude);

  // GNSS status 매핑 (간단 규칙):
  // NavSatStatus::STATUS_NO_FIX(-1) → 0
  // STATUS_FIX(0) → 1
  // STATUS_SBAS_FIX(1), STATUS_GBAS_FIX(2) → 2
  int8_t st = m->status.status;
  if (st < 0) cache_.gnss_status = 0;
  else if (st == 0) cache_.gnss_status = 1;
  else cache_.gnss_status = 2;
}

void KonaControlProbeNode::onTodStatus(const tod_msgs::Status::ConstPtr& m) {
  if (!m) return;
  tod_status_ = m->tod_status;
  // mode_ = m->mode;
}

void KonaControlProbeNode::onHeading(const geometry_msgs::QuaternionStamped::ConstPtr& m) {
  if (!m) return;
  std::lock_guard<std::mutex> lk(mtx_);
  tf::Quaternion q(m->quaternion.x, m->quaternion.y, m->quaternion.z, m->quaternion.w);
  tf::Matrix3x3 R(q);
  double r,p,y; 
  R.getRPY(r,p,y);
  float hdg = static_cast<float>(rad2deg(y));
  while (hdg < 0.0f)   hdg += 360.0f;
  while (hdg >= 360.0f) hdg -= 360.0f;
  cache_.heading_deg = hdg;
}

// ---------- Periodic ----------
void KonaControlProbeNode::onTimer(const ros::TimerEvent&) {
  DirectControlOutput ctrl;
  ProbeVehicleDataCache c;
  ros::Time last_cmd;
  {
    std::lock_guard<std::mutex> lk(mtx_);
    ctrl     = control_;
    c        = cache_;
    last_cmd = last_cmd_time_;
  }

  // CAN 진입 직전: 2차 속도 상한 거버너 적용
  double v_meas = static_cast<double>(c.acc.vehicle_speed); // 원래 메시지가 uint8 raw
  if (speed_is_kmh_) v_meas = VH::Model::kph2mps(v_meas);

  const double a_in    = static_cast<double>(ctrl.target_acceleration);
  const double a_safe  = governor_.apply(a_in, v_meas);
  ctrl.target_acceleration = static_cast<float>(a_safe);

  // ── 명령 두절 워치독 ────────────────────────────────────────────
  // 거버너 뒤에 둔다. 거버너가 감속 지령을 다시 깎으면 안 되기 때문이다.
  // 기어 가드 앞에 둬서, 두절 중에도 주행 중 변속 금지가 그대로 적용되게 한다.
  //
  // 조향은 손대지 않는다 — 주행 중 조향을 0 으로 꺾으면 급직진이 되어
  // 오히려 위험하다. 마지막 조향을 유지한 채 감속시킨다.
  // 기준 시각은 메시지 stamp 가 아니라 수신 시각이다. 상류 클럭이 틀려도
  // 두절 판정은 영향받으면 안 된다.
  {
    const double cmd_age = last_cmd.isZero()
                             ? 0.0 : (ros::Time::now() - last_cmd).toSec();
    // 한 번도 못 받았으면 발동하지 않는다 (기동 직후 TOD 연결 전 오동작 방지)
    const bool stale = wd_enabled_ && !last_cmd.isZero() && cmd_age > wd_timeout_sec_;

    if (stale) {
      ctrl.target_acceleration = static_cast<float>(wd_decel_);
      if (!wd_tripped_) {
        wd_tripped_ = true;
        ROS_ERROR("%s: 명령 두절 %.2f s (임계 %.2f s) — %.2f m/s^2 감속 지령. 조향 %d deg 유지.",
                  ros::this_node::getName().c_str(), cmd_age, wd_timeout_sec_,
                  wd_decel_, ctrl.target_steer_angle);
        std_msgs::Bool b; b.data = true; pub_wd_.publish(b);
      }
      ROS_WARN_THROTTLE(1.0, "%s: 명령 두절 지속 %.2f s — 감속 지령 중",
                        ros::this_node::getName().c_str(), cmd_age);
    } else if (wd_tripped_) {
      wd_tripped_ = false;
      ROS_WARN("%s: 명령 수신 복구 (공백 %.2f s) — 워치독 해제",
               ros::this_node::getName().c_str(), cmd_age);
      std_msgs::Bool b; b.data = false; pub_wd_.publish(b);
    }
  }

  // ── 주행 중 변속 금지 ───────────────────────────────────────────
  // ★ 기준은 "차량이 실제로 물고 있는 기어"(gear_report.gear_current) 다.
  //   처음에는 정차 중 마지막으로 통과시킨 명령을 기억해 비교했는데, TOD 가
  //   기본 기어 P 를 **계속** 보내는 경우를 못 막았다 — 기동 시 정차 상태에서
  //   기억한 값도 P 라 "변화 없음" 으로 통과했다. 실측: 26 km/h 주행 중
  //   final 기어 명령이 457건 전부 0(P) 인데 거부 로그 0건.
  //   실제 기어와 비교하면 명령 P vs 실제 D 는 명백한 변속 요청이라 걸린다.
  //
  //   왜 probe 인가 — CAN 직전은 자율·TOD·레거시가 모두 합류하는 유일한
  //   관문이다. 소스마다 막으면 새 소스가 생길 때 또 뚫린다.
  //   TOD 의 기본 기어가 P 인 것(command_creator::initControlMsg)이 근본
  //   원인이지만 그쪽은 오퍼레이터 패키지라 함께 배포해야 한다.
  //
  //   연속 확인을 쓰는 이유는 헤더 주석 참조 (vehicle_speed 는 uint8 km/h 라
  //   최소 눈금이 0.278 m/s — 한 샘플로 판단하면 정차 중 노이즈에 걸려
  //   SHIFTING(P→D)이 거부되고 자율주행이 시작조차 못 한다).
  if (v_meas > gear_lock_speed_) ++moving_streak_;
  else                            moving_streak_ = 0;

  if (moving_streak_ >= gear_lock_confirm_ && c.gear_seen) {
    const int cur = static_cast<int>(c.gear.gear_current);
    if (ctrl.target_gear != cur) {
      if (cur == GEARPOSITION_PARK ||
          cur == GEARPOSITION_REVERSE) {
        // 실제 기어가 P·R 로 보고되는데 차가 움직인다 — 리포트를 신뢰할 수
        // 없는 상태다. 그 값으로 강제하면 오히려 위험하므로 손대지 않는다.
        ROS_WARN_THROTTLE(1.0,
          "%s: 주행 중(v=%.2f)인데 기어 리포트가 %d 다 — 변속 가드 미적용",
          ros::this_node::getName().c_str(), v_meas, cur);
      } else {
        ROS_WARN_THROTTLE(1.0,
          "%s: 주행 중 변속 요청 거부 (%d -> %d, v=%.2f m/s). 실제 기어 %d 유지",
          ros::this_node::getName().c_str(),
          cur, ctrl.target_gear, v_meas, cur);
        ctrl.target_gear = cur;
      }
    }
  }

  // PrimaryCommand publish
  kona_driver_msgs::PrimaryCommand primary;
  buildPrimaryCommand(ctrl, primary);
  pub_primary_.publish(primary);

  // SecondCommand publish (eps_speed 포함)
  kona_driver_msgs::SecondCommand second;
  buildSecondCommand(ctrl, c, second);
  pub_second_.publish(second);

  // ProbeVehicleData publish (새 규격에 맞게 작성)
  tod_msgs::ProbeVehicleData pvd;
  buildProbeVehicle(c, pvd);
  pub_pvd_.publish(pvd);
}

// ---------- Builders ----------
void KonaControlProbeNode::buildPrimaryCommand(const DirectControlOutput& in,
                                               kona_driver_msgs::PrimaryCommand& out)
{
  // if(tod_status_ != tod_msgs::Status::TOD_STATUS_TELEOPERATION /*|| mode_ != tod_msgs::Status::MODE_REMOTE */) return;
  
  static int seq{0};
  out.header.seq   = ++seq;
  out.header.stamp = ros::Time::now();
  out.steer_angle_target = in.target_steer_angle;
  out.accel_dec_cmd      = in.target_acceleration;
  checksum_157_ = static_cast<std::uint8_t>(checksum_157_ + 1u);
  out.checksum_157 = checksum_157_;
}

void KonaControlProbeNode::buildSecondCommand(const DirectControlOutput& in,
                                              const ProbeVehicleDataCache& c,
                                              kona_driver_msgs::SecondCommand& out)
{
  // if(tod_status_ != tod_msgs::Status::TOD_STATUS_TELEOPERATION) return;

  static int seq{0};
  out.header.seq   = ++seq;
  out.header.stamp = ros::Time::now();

  // enable flags
  if (in.remote_flag) { out.acc_en = 1; out.eps_en = 1; }
  else                { out.acc_en = 0; out.eps_en = 0; }

  out.aeb_en    = in.aeb_flag ? 1 : 0;
  out.override_ignore = 0;
  out.indicator = in.target_indicator;
  out.gear_cmd  = in.target_gear;


  out.eps_speed = 150;
  // out.eps_speed = in.steering_angle_velocity;

  checksum_156_ = static_cast<std::uint8_t>(checksum_156_ + 1u);
  out.checksum_156 = checksum_156_;
}

void KonaControlProbeNode::buildProbeVehicle(const ProbeVehicleDataCache& t, tod_msgs::ProbeVehicleData& out)
{
  static int seq{0};
  out.header.seq      = ++seq;
  out.header.stamp    = ros::Time::now();
  out.header.frame_id = "probe_vehicle_data";

  // identity
  out.vehicle_name = t.vehicle_name;
  out.vehicle_id   = t.vehicle_id;
  out.vehicle_type = t.vehicle_type;

  // pose / status
  out.longitude = t.lon;
  out.latitude  = t.lat;
  out.altitude  = t.alt;
  out.heading   = t.heading_deg;

  // vehicle dynamics (새 메시지 필드 매핑)
  out.steering_wheel = t.steer.steering_angle; 
  out.acceleration   = static_cast<float>(t.acc.long_accel);                         // m/s^2 (측정치)
  out.velocity       = static_cast<uint8_t>(t.acc.vehicle_speed);                    // raw/kmh 가정
  out.gear_status    = static_cast<uint8_t>(t.gear.gear_current);

  out.vehicle_mile   = t.vehicle_mile;

  // mode — 계약: 0 = 미체결(Manual) / 1 = 체결·자율(Auto) / 2 = 체결·원격(Remote)
  //
  // ★ "체결됐는가" 를 묻는 소비자는 in (1, 2) 로 검사해야 한다. == 2 로 쓰면
  //   자율주행 중에는 1 이 나와 오판한다 — waypoint_follower._armed() 가 그래서
  //   ARMING 을 통과하지 못해 자율주행이 시작조차 안 된 일이 있다(2026-09-02).
  //   이 값의 의미를 바꿀 때는 소비자를 전수 확인할 것.
  //   현재 소비자: follower._armed(), 패널 체결 표시, 오퍼레이터 화면(0/1/2).
  //
  //   명령이 control_cmd_final 로 합류한 뒤라 probe 만으로는 출처를 알 수 없어
  //   mode_manager 의 판단(/autonomous/status)을 받아쓴다. 오퍼레이터 화면은
  //   이미 1 을 Auto 로 해석하므로 여기만 고치면 원격 화면까지 맞는다.
  const bool engaged = (t.acc.acc_en_status == 1 && t.steer.eps_en_status == 1);
  out.vehicle_mode_status = !engaged ? 0 : (t.autonomous_authority ? 1 : 2);

  // subsystems status
  // out.steer_status = static_cast<uint8_t>(t.steer.eps_control_status);  // EPS 상태 코드
  // out.acc_status = static_cast<uint8_t>(t.acc.acc_control_status);    // ACC 상태 코드

  // sensors
  out.gnss_status = t.gnss_status;
  out.camera_status.clear(); // 카메라 상태가 따로 들어오면 여기에 push_back 하세요.
}

// ---------- Helpers ----------
inline float KonaControlProbeNode::clampAccelFloor2(float a) {
  if (a < -3.0f) a = -3.0f;
  else if (a >  1.0f) a = 1.0f;
  // floor to 0.01
  return std::floor(a * 100.0f) / 100.0f;
}

} // namespace tod_kona_bridge
