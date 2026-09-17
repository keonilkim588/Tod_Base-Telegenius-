#pragma once

#include <ros/ros.h>
#include <std_msgs/Bool.h>
#include <std_msgs/Float64.h>
#include <std_msgs/Float64MultiArray.h>
#include <std_msgs/Header.h>
#include <tod_msgs/ControlCmd.h>
#include <tod_msgs/ProbeVehicleData.h>

#include <cstdint>
#include <deque>
#include <fstream>
#include <string>

/**
 * 통신 지연 계측 + (선택적) 명령 보정 모듈
 *
 * ── 이 노드의 1차 목적은 "계측"이다 ────────────────────────────────────────
 *   Operator 가 control_cmd 에 찍은 header.stamp 와 차량 수신 시각의 차이로
 *   Operator→차량 **단방향 지연**을 재고, 통계·CSV·진단 토픽으로 노출한다.
 *   NTP(chrony) 로 양측 클럭이 맞아 있어야 의미가 있으므로, 클럭 스큐를
 *   드러내는 지표(음수 지연 비율·stamp 누락)를 함께 발행한다.
 *
 *   ※ 이름은 관례상 RTT 를 쓰지만 실제로 재는 값은 왕복이 아니라 단방향이다.
 *      임계 100 ms 는 왕복 약 200 ms 에 해당한다. 파라미터도 delay_* 로 쓴다
 *      (구 rtt_* 이름은 하위호환으로 계속 읽는다).
 *
 * ── 제어 개입은 기본적으로 하지 않는다 ─────────────────────────────────────
 *   enable_correction=false (기본) 이면 ControlCmd 를 일절 발행하지 않는다.
 *   발행하더라도 대상은 control_cmd_corrected 이며 control_cmd_final 이 아니다.
 *   control_cmd_final 은 mode_manager_node 가 발행하는 토픽이다. 여기에 두 번째
 *   발행자가 붙으면 (1) TOD 모드에서 원본과 보정본이 번갈아 나가 보정이 반쯤
 *   무효가 되고 (2) 자율주행 모드에서 mode_manager 의 중재를 우회해 TOD 명령이
 *   차량에 도달한다. 직렬로 끼우려면 mode_manager 의 tod_cmd_topic 을 이 노드의
 *   출력으로 바꿔야 한다 (launch 주석 참조).
 *
 * Filter 1 — 지연 대응형 평활화 (Smoothing)
 * Filter 2 — 동적 Safety Envelope (Clamping)
 *
 * ── 차량 인터페이스 주의 ───────────────────────────────────────────────────
 *   kona_control_probe 가 실제로 읽는 필드는
 *     · control.steering_angle : 스티어링 휠 각도 [deg], Kona ±450 (7.8538 rad)
 *     · acceleration           : 종방향 가감속 [m/s^2], Kona [-3, +1] 로 클램프
 *   control.throttle / control.brake 는 차량측 소비자가 없다. 따라서 종방향
 *   보상은 acceleration 에 적용해야 효과가 있다.
 */
class CorrectionAlgorithm {
public:
    CorrectionAlgorithm() = default;
    ~CorrectionAlgorithm();

    void start(ros::NodeHandle& nh, ros::NodeHandle& pnh);

private:
    // ── 콜백 ────────────────────────────────────────────────────────────────
    void onControlCmd(const tod_msgs::ControlCmd::ConstPtr& msg);
    void onProbeVehicleData(const tod_msgs::ProbeVehicleData::ConstPtr& msg);
    void onTimeoutCheck(const ros::TimerEvent&);
    void onStatsTick(const ros::TimerEvent&);

    // ── 계측 ────────────────────────────────────────────────────────────────
    /// Operator stamp → 수신 시각 단방향 지연 [ms]. 클램프하지 않은 원값
    /// (음수 = 차량 클럭이 Operator 보다 뒤 → 클럭 스큐 신호).
    /// stamp 가 0 이면 stamp_missing=true 로 알리고 0 을 돌려준다.
    double measureDelayMs(const std_msgs::Header& header, bool& stamp_missing) const;

    /// 제어 경로에 쓰는 값. 원값을 [0, delay_clamp_max_ms] 로 제한한다.
    double clampForControl(double raw_delay_ms) const;

    void pushSample(double raw_delay_ms, bool stamp_missing);
    void trimWindow(const ros::Time& now);
    /// 설정값 상호 모순을 시작 시 바로잡는다. std::clamp 는 lo > hi 이면 UB 다.
    void sanitizeParams();
    void openCsv();
    void writeCsv(const ros::Time& stamp, const ros::Time& recv,
                  double raw_ms, double ctrl_ms, bool stamp_missing);

    // ── 필터 ────────────────────────────────────────────────────────────────
    tod_msgs::ControlCmd applySmoothing(const tod_msgs::ControlCmd& raw, double delay_ms);
    tod_msgs::ControlCmd applySafetyEnvelope(tod_msgs::ControlCmd cmd, double delay_ms);

    // ── ROS ─────────────────────────────────────────────────────────────────
    ros::Subscriber cmd_sub_;
    ros::Subscriber probe_sub_;
    ros::Publisher  corrected_pub_;     // enable 시에만 advertise
    ros::Publisher  delay_pub_;         // ~delay_ms        (Float64, 원값)
    ros::Publisher  stats_pub_;         // ~delay_stats     (Float64MultiArray)
    ros::Publisher  sync_ok_pub_;       // ~sync_ok         (Bool)
    ros::Publisher  comm_ok_pub_;       // ~comm_ok         (Bool)
    ros::Timer      timeout_timer_;
    ros::Timer      stats_timer_;

    // ── 상태 ────────────────────────────────────────────────────────────────
    struct SmoothedState {
        float  steering_angle{0.0f};
        float  throttle{0.0f};
        float  brake{0.0f};
        double acceleration{0.0};
        bool   initialized{false};
    } smoothed_;

    struct Sample {
        ros::Time recv;
        double    raw_ms{0.0};
    };
    std::deque<Sample> window_;
    /// stamp 미설정 발생 시각. sync_ok 를 창 기준으로 판정하기 위해 따로 둔다
    /// (누적 카운터로 판정하면 한 번 걸린 뒤 영구히 false 로 굳어 회복되지 않는다).
    std::deque<ros::Time> missing_window_;

    uint64_t n_total_{0};
    uint64_t n_negative_{0};
    uint64_t n_missing_stamp_{0};
    uint64_t n_over_clamp_{0};

    double        speed_mps_{0.0};
    bool          have_probe_{false};
    ros::Time     last_recv_;
    tod_msgs::ControlCmd last_cmd_;
    bool          have_last_cmd_{false};
    bool          comm_lost_{false};
    std::ofstream csv_;

    // ── 파라미터 (config/correction_params.yaml) ────────────────────────────
    // 계측
    double p_delay_threshold_ms_{100.0};   // [ms] 초과 시 Filter 1 개입
    double p_delay_clamp_max_ms_{2000.0};  // [ms] 제어 경로 상한
    double p_stats_window_sec_{10.0};      // [s]  통계 창
    double p_stats_period_sec_{1.0};       // [s]  통계 발행 주기
    double p_neg_warn_ratio_{0.02};        // 음수 지연 비율 경고 임계
    std::string p_log_csv_path_{""};       // 빈 문자열 = 기록 안 함

    // 제어 개입 (기본 전부 비활성)
    bool   p_enable_correction_{false};
    bool   p_enable_timeout_brake_{false};
    double p_timeout_sec_{0.5};
    double p_emergency_decel_{-3.0};       // [m/s^2] Kona 하한
    bool   p_emergency_hold_steering_{true};

    // Filter 1
    double p_alpha_base_{0.4};
    double p_alpha_delay_scale_{0.001};
    double p_alpha_max_{0.85};

    // Filter 2 — 조향 (스티어링 휠 deg)
    double p_max_swa_deg_{450.0};          // 차량 물리 상한. 타당성 검사용
    double p_max_steer_base_deg_{450.0};
    double p_min_steer_deg_{45.0};
    double p_speed_steer_scale_{0.0};      // [deg/(m/s)]
    double p_delay_steer_scale_{0.0};      // [deg/ms]

    // Filter 2 — 종방향 (acceleration m/s^2)
    double p_max_accel_base_{1.0};         // [m/s^2] Kona 상한
    double p_min_accel_limit_{0.1};        // [m/s^2] 가속 상한의 하한
    double p_delay_accel_scale_{0.0};      // [m/s^2 per ms]
};
