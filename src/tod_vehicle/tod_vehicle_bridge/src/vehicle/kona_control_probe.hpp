#pragma once

#include <ros/ros.h>
#include <std_msgs/Header.h>
#include <std_msgs/String.h>
#include <std_msgs/Bool.h>
#include <sensor_msgs/NavSatFix.h>
#include <geometry_msgs/QuaternionStamped.h>
#include <tf/transform_datatypes.h>

#include <mutex>
#include <string>
#include <cstdint>
#include <cmath>

// tod_msgs
#include "tod_msgs/Status.h"
#include "tod_msgs/ControlCmd.h"
#include "tod_msgs/ProbeVehicleData.h"
#include "tod_msgs/VehicleEnums.h"   // eGearPosition (전역 enum)

// Vehicle reports (decoded by your CAN bridge)
#include "kona_driver_msgs/SteerReport.h"
#include "kona_driver_msgs/AccReport.h"
#include "kona_driver_msgs/BrakeReport.h"
#include "kona_driver_msgs/WheelSpeedReport.h"
#include "kona_driver_msgs/GearReport.h"

// Outputs toward CAN encoders
#include "kona_driver_msgs/PrimaryCommand.h"
#include "kona_driver_msgs/SecondCommand.h"


#include <tod_helper/vehicle/speed_governor.hpp>
#include <tod_helper/vehicle/Model.h>

namespace tod_kona_bridge {
namespace VH = tod_helper::Vehicle;
// -----------------------------
// Data structures
// -----------------------------
struct DirectControlOutput {
  int   target_steer_angle{0};     // deg
  uint8_t   steering_angle_velocity{0};     // deg/s
  float target_acceleration{0.0f}; // m/s^2, clamp [-3.00, +1.00] floored(0.01)
  std::uint8_t target_indicator{0}; // 0:none,1:left,2:right,3:hazard
  std::uint8_t target_gear{0};      // 0..15
  bool remote_flag{false};
  bool aeb_flag{false};
};

struct ProbeVehicleDataCache {
  // identity
  std::string vehicle_name;
  std::string vehicle_id;
  std::uint16_t vehicle_type{0};

  // last seen reports
  kona_driver_msgs::SteerReport      steer{};
  kona_driver_msgs::AccReport        acc{};
  kona_driver_msgs::BrakeReport      brake{};
  kona_driver_msgs::WheelSpeedReport wheel{};
  kona_driver_msgs::GearReport       gear{};

  // gnss/heading
  double lat{0.0};
  double lon{0.0};
  float  alt{0.0f};
  float  heading_deg{0.0f}; // 0..360
  std::uint8_t gnss_status{0}; // 0: no-fix/unknown, 1: fix, 2: dgps/rtk 등 필요시 세분화

  // 제어권이 자율인가 (mode_manager 판단). vehicle_mode_status 를 만들 때 쓴다.
  // ★ 별도 멤버가 아니라 캐시에 둔다 — onTimer 가 락 안에서 캐시를 통째로
  //   복사하므로, 여기 있으면 buildProbeVehicle 이 락 밖에서 읽어도 안전하다.
  bool autonomous_authority{false};

  // 기어 리포트를 한 번이라도 받았는가. 받기 전의 기본값(0=P)을 기준으로
  // 쓰면 주행 중 D 요청을 P 로 강제해 버린다.
  bool gear_seen{false};


  // misc
  std::uint16_t vehicle_mile{0};     // optional
  std::uint8_t  vehicle_mode_status{0};

  // std::uint8_t acc_control_status{0};
  // std::uint8_t eps_control_status{0};

};

// ---------------------------------
// Main node combining both pipelines
// ---------------------------------
class KonaControlProbeNode {
public:
  KonaControlProbeNode(ros::NodeHandle& nh, ros::NodeHandle& pnh);

private:
  // Callbacks
  void onControlCmd(const tod_msgs::ControlCmd::ConstPtr& m);
  // 제어권이 자율인지 원격인지. 명령은 control_cmd_final 로 합류한 뒤라
  // probe 만으로는 구분할 수 없어 mode_manager 의 판단을 받아쓴다.
  void onAuthorityMode(const std_msgs::String::ConstPtr& m);

  void onSteer(const kona_driver_msgs::SteerReport::ConstPtr& m);
  void onAcc(const kona_driver_msgs::AccReport::ConstPtr& m);
  void onBrake(const kona_driver_msgs::BrakeReport::ConstPtr& m);
  void onWheel(const kona_driver_msgs::WheelSpeedReport::ConstPtr& m);
  void onGear(const kona_driver_msgs::GearReport::ConstPtr& m);

  void onFix(const sensor_msgs::NavSatFix::ConstPtr& m);
  void onHeading(const geometry_msgs::QuaternionStamped::ConstPtr& m);

  void onTodStatus(const tod_msgs::Status::ConstPtr& m);


  // Periodic publish
  void onTimer(const ros::TimerEvent&);

  // Builders
  void buildPrimaryCommand(const DirectControlOutput& in, kona_driver_msgs::PrimaryCommand& out);
  void buildSecondCommand (const DirectControlOutput& in, const ProbeVehicleDataCache& c,
                           kona_driver_msgs::SecondCommand& out);
  void buildProbeVehicle  (const ProbeVehicleDataCache& cache, tod_msgs::ProbeVehicleData& out);

  static inline float clampAccelFloor2(float a);

private:
  ros::NodeHandle nh_, pnh_;

  // pubs
  ros::Publisher pub_primary_;
  ros::Publisher pub_second_;
  ros::Publisher pub_pvd_;

  // subs
  ros::Subscriber sub_tod_status_;
  ros::Subscriber sub_cmd_;
  ros::Subscriber sub_authority_;

  // ── 주행 중 변속 금지 가드 ────────────────────────────────────────
  // CAN 직전은 자율·TOD·레거시가 모두 합류하는 유일한 관문이다. 소스마다
  // 막으면 새 소스가 생길 때 또 뚫린다.
  //
  // ★ 임계값을 올리는 대신 연속 샘플로 확인한다. vehicle_speed 는 uint8
  //   km/h 라 최소 눈금이 0.278 m/s 다 — 임계값 0.3 은 한 눈금 차이라
  //   정차 중 노이즈 한 번에 걸린다. 그러면 last_safe_gear_ 가 P 로 굳어
  //   SHIFTING(P→D)이 거부되고 자율주행이 시작조차 못 한다.
  //   이 코드베이스는 정차(stop_confirm)·변속(shift_confirm_ticks)·
  //   RTK(fixq_debounce) 판정에 모두 "한 샘플로 믿지 않는다" 를 쓴다.
  double gear_lock_speed_{0.3};      // 주행 판정 임계 [m/s]
  int    gear_lock_confirm_{5};      // 연속 확인 주기 수 (30 Hz 에서 약 167 ms)
  int    moving_streak_{0};

  // ── 명령 두절 워치독 ────────────────────────────────────────────────
  // 기어 가드와 같은 이유로 여기에 둔다: CAN 직전은 자율·TOD·레거시가 모두
  // 합류하는 유일한 관문이라, 상류 어느 노드가 죽든 한 자리에서 막힌다.
  // 상류에 두면 그 노드 자신이 죽는 경우를 못 막는다.
  //
  // 이것이 없으면 명령이 끊겨도 control_ 에 남은 마지막 조향·가감속을
  // 50 Hz 로 영원히 계속 내보낸다. 2026-10-15 실측: 보정 노드를 죽였을 때
  // respawn 까지 0.9 초, 그 동안 마지막 명령이 CAN 으로 약 45 회 전송됐다.
  bool      wd_enabled_{false};      // 기본 꺼짐 — 벤치 검증 후 켠다
  double    wd_timeout_sec_{0.3};    // [s] 미수신 허용 시간
  double    wd_decel_{-3.0};         // [m/s^2] 두절 시 종방향 지령 (clamp 하한)
  ros::Time last_cmd_time_;          // 마지막 ControlCmd 수신 시각 (mtx_ 보호)
  bool      wd_tripped_{false};      // 상태 전이 로깅용
  ros::Publisher pub_wd_;            // ~cmd_watchdog_tripped (Bool, latched)

  ros::Subscriber sub_steer_;
  ros::Subscriber sub_acc_;
  ros::Subscriber sub_brake_;
  ros::Subscriber sub_wheel_;
  ros::Subscriber sub_gear_;
  ros::Subscriber sub_fix_;
  ros::Subscriber sub_heading_;

  // timer
  ros::Timer timer_;

  // params
  double loop_rate_hz_{100.0};
  bool speed_is_kmh_{true};

  // topics
  std::string topic_cmd_;
  std::string topic_primary_;
  std::string topic_second_;
  std::string topic_steer_;
  std::string topic_acc_;
  std::string topic_brake_;
  std::string topic_wheel_;
  std::string topic_gear_;
  std::string topic_fix_;
  std::string topic_heading_;
  std::string topic_pvd_;

  // ids
  std::string  vehicle_name_;
  std::string  vehicle_id_;
  std::uint16_t vehicle_type_{0};

  uint8_t tod_status_{0};

  // states
  std::mutex mtx_;
  DirectControlOutput control_;
  ProbeVehicleDataCache cache_;

  // checksums (rolling)
  std::uint8_t checksum_157_{0};
  std::uint8_t checksum_156_{0};

  // speed governor (2차 보호막)
  VH::Governor::SpeedGovernor       governor_;
  VH::Governor::SpeedGovernorParams gov_param_;

  uint8_t eps_speed_{150};

  // once log
  bool printed_first_data_{false};
};

} // namespace tod_kona_bridge
