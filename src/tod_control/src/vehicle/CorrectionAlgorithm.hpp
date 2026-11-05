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
    /// dt_sec 는 직전 명령과의 실제 간격. 샘플률이 변해도 같은 시정수를 유지하려면
    /// alpha 를 고정값이 아니라 dt 로부터 계산해야 한다.
    tod_msgs::ControlCmd applySmoothing(const tod_msgs::ControlCmd& raw,
                                        double delay_ms, double dt_sec);

    /// 조향 변화율 거버너 (delay-adaptive steering rate governor).
    /// 지연에 따라 조향 변화율 상한을 조인다. 기전은 slew-rate limiting 이다.
    ///
    /// 2026-11-05 실측에서 평활(저역통과)이 급조작 완화에 부적합함이 드러났다.
    /// 분위수 중간은 2~3% 줄이면서 **한 프레임 최대 변화는 오히려 키웠다**
    /// (지연 280 ms 에서 887 → 1,426 deg/s, +60.7%). 뒤처진 상태를 들고 있다가
    /// alpha 가 0 에 수렴하면 한 프레임에 입력으로 점프하기 때문이다.
    /// 거버너는 출력이 상한보다 빠르게 움직이는 것 자체가 불가능하므로
    /// 그 계단이 구조적으로 생기지 않는다.
    ///
    /// 평상 조작은 건드리지 않는다 — 상한을 입력 분포의 p99 근처에 두면
    /// 상위 1% 의 급조작만 깎인다 (실측 입력 p95 ~100, p99 ~180 deg/s).
    tod_msgs::ControlCmd applyRateGovernor(const tod_msgs::ControlCmd& raw,
                                           double delay_ms, double dt_sec);

    /// 지연에 대응하는 조향 변화율 상한 [deg/s]. 임계에서 base 로 시작해
    /// delay_full_ms 에서 full 까지 선형으로 조인다. base 는 실측 최대값보다
    /// 크게 두어 임계 부근에서 사실상 무개입이 되게 한다.
    double rateLimitDegps(double delay_ms) const;

    /// 지연에 대응하는 평활화 시정수 [ms]. 임계에서 0 으로 시작해 선형으로 올라간다
    /// (계단 없이 들어가므로 임계를 낮게 잡아도 경계에서 튀지 않는다).
    double smoothingTauMs(double delay_ms) const;

    /// tau 를 구동할 지연값. tau_window_sec > 0 이면 최근 구간의 백분위수를,
    /// 0 이면 순시값을 돌려준다.
    ///
    /// 2026-10-22 실측: 50 ms 초과 구간의 87~90% 가 단일 샘플이다 (지속 p50 = 0 ms).
    /// 순시 지연으로 tau 를 만들면 시정수가 쌓일 시간이 없어 필터가 사실상
    /// 동작하지 않는다 (실차 녹화 재생에서 입출력 차이 평균 0.000 deg).
    /// 구간 p95 는 "최근에 늦은 패킷이 얼마나 있었나" 를 나타내 링크 상태를
    /// 반영하므로, 단일 패킷 스파이크에는 반응하지 않고 지속 열화에만 개입한다.
    double regimeDelayMs(double instant_ms) const;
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

    // Filter 1 — 동작 모드
    //   "smooth" 시정수 기반 평활 (기존 동작. 기본값)
    //   "rate"   조향 변화율 거버너 (2026-11-05 신규)
    //   "off"    통과
    std::string p_filter1_mode_{"smooth"};

    // Filter 1 — 조향 변화율 거버너
    double p_rate_base_degps_{1500.0};   // [deg/s] 임계에서의 상한. 실측 max 887 보다 크다
    double p_rate_full_degps_{300.0};    // [deg/s] delay_full_ms 에서의 상한
    /// 상한을 적용할 때 쓸 dt 의 상한 [s]. probe 가 CAN 에 쓰는 주기다.
    /// 공백 뒤에 dt 가 크면 rate*dt 가 커져 한 프레임에 큰 계단이 허용된다 —
    /// 막으려던 바로 그 현상이다. dt 를 CAN 주기로 묶어 프레임당 변화량을
    /// 직접 구속한다.
    double p_rate_dt_cap_sec_{0.02};
    ros::Publisher rate_limit_pub_;      // ~rate_limit_degps (Float64). 기록용

    // Filter 1 — 시정수 기반 (기존)
    double p_delay_full_ms_{300.0};       // [ms] 이 지연에서 시정수가 최대
    double p_smooth_tau_full_ms_{80.0};   // [ms] 최대 시정수
    double p_tau_window_sec_{1.0};        // [s] tau 산출 구간. 0 이면 순시 지연 사용
    double p_tau_percentile_{0.95};       // 그 구간에서 쓸 백분위수

    /// dt 를 header.stamp 차이로 잴지(true), 수신 시각 차이로 잴지(false).
    ///
    /// 2026-10-22 실차 실측: 명령 도착 간격은 p05 0.01 / p50 0.11 / p95 34.7 ms 로
    /// 비율이 2600 배다 — 메시지가 뭉쳐 도착했다 공백이 생기는 버스트 패턴.
    /// alpha = exp(-dt/tau) 이므로 같은 tau 에서 alpha 가 0~1 을 오가고,
    /// "붙잡았다 확 따라잡는" 동작이 생겨 조향 변화율이 오히려 증가했다
    /// (실측 p95 33→69, 183→282 deg/s).
    /// header.stamp 간격은 9.50 / 10.00 / 10.52 ms 로 비율 1.1 배다 —
    /// Operator 가 100 Hz 로 균일 발행하기 때문이다. 상수 클럭 오프셋은
    /// 차분에 영향을 주지 않으므로 클럭 오차에도 강건하다.
    bool   p_use_stamp_dt_{true};
    ros::Time prev_stamp_;                // stamp 기준 dt 계산용
    ros::Time prev_recv_;                 // dt 계산용 직전 수신 시각

    // Filter 1 — 구 alpha 방식 (하위호환). yaml 에 smooth_tau_full_ms 가 없고
    // alpha_base 가 있으면 이 경로를 쓴다. 고정 alpha 라 샘플률에 의존하며
    // 임계 경계에서 alpha_base 만큼 계단이 생긴다.
    bool   p_use_legacy_alpha_{false};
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
