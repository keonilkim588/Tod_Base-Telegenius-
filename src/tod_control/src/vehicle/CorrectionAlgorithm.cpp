#include "CorrectionAlgorithm.hpp"

#include <algorithm>
#include <cmath>
#include <iomanip>
#include <numeric>
#include <sstream>
#include <vector>

namespace {

/// 신규 이름을 우선하고, 없으면 구 이름(외부 PC 작업본)을 읽는다.
void paramCompat(ros::NodeHandle& pnh, const std::string& new_name,
                 const std::string& old_name, double& value) {
    double tmp = value;
    pnh.param(old_name, tmp, tmp);   // 구 이름이 있으면 채택
    pnh.param(new_name, tmp, tmp);   // 신규 이름이 있으면 덮어씀
    value = tmp;
}

double percentile(std::vector<double>& sorted, double q) {
    if (sorted.empty()) return 0.0;
    const double pos = q * static_cast<double>(sorted.size() - 1);
    const size_t lo  = static_cast<size_t>(std::floor(pos));
    const size_t hi  = static_cast<size_t>(std::ceil(pos));
    if (lo == hi) return sorted[lo];
    const double f = pos - static_cast<double>(lo);
    return sorted[lo] * (1.0 - f) + sorted[hi] * f;
}

} // namespace

CorrectionAlgorithm::~CorrectionAlgorithm() {
    if (csv_.is_open()) csv_.close();
}

// ── 초기화 ──────────────────────────────────────────────────────────────────

void CorrectionAlgorithm::start(ros::NodeHandle& nh, ros::NodeHandle& pnh)
{
    // 계측
    paramCompat(pnh, "delay_threshold_ms",  "rtt_threshold_ms",  p_delay_threshold_ms_);
    paramCompat(pnh, "delay_clamp_max_ms",  "rtt_clamp_max_ms",  p_delay_clamp_max_ms_);
    pnh.param("stats_window_sec",   p_stats_window_sec_, p_stats_window_sec_);
    pnh.param("stats_period_sec",   p_stats_period_sec_, p_stats_period_sec_);
    pnh.param("neg_delay_warn_ratio", p_neg_warn_ratio_, p_neg_warn_ratio_);
    pnh.param("log_csv_path",       p_log_csv_path_,     p_log_csv_path_);

    // 제어 개입
    pnh.param("enable_correction",        p_enable_correction_,       p_enable_correction_);
    pnh.param("enable_timeout_brake",     p_enable_timeout_brake_,    p_enable_timeout_brake_);
    pnh.param("timeout_sec",              p_timeout_sec_,             p_timeout_sec_);
    pnh.param("emergency_decel_mps2",     p_emergency_decel_,         p_emergency_decel_);
    pnh.param("emergency_hold_steering",  p_emergency_hold_steering_, p_emergency_hold_steering_);

    // Filter 1 — 시정수 방식이 기본. 구 alpha 파라미터만 있는 설정도 그대로 돈다.
    pnh.param("delay_full_ms",       p_delay_full_ms_,       p_delay_full_ms_);
    pnh.param("smooth_tau_full_ms",  p_smooth_tau_full_ms_,  p_smooth_tau_full_ms_);
    pnh.param("tau_window_sec",      p_tau_window_sec_,      p_tau_window_sec_);
    pnh.param("tau_percentile",      p_tau_percentile_,      p_tau_percentile_);

    // Filter 1 동작 모드. 기본은 기존 동작(평활)이라 인자를 주지 않으면 바뀌지 않는다.
    pnh.param("filter1_mode",        p_filter1_mode_,        p_filter1_mode_);
    pnh.param("rate_base_degps",     p_rate_base_degps_,     p_rate_base_degps_);
    pnh.param("rate_full_degps",     p_rate_full_degps_,     p_rate_full_degps_);
    pnh.param("rate_dt_cap_sec",     p_rate_dt_cap_sec_,     p_rate_dt_cap_sec_);
    if (p_filter1_mode_ != "smooth" && p_filter1_mode_ != "rate" && p_filter1_mode_ != "off") {
        ROS_WARN("[CorrectionAlgorithm] filter1_mode='%s' 는 알 수 없다 — 'smooth' 로 되돌린다.",
                 p_filter1_mode_.c_str());
        p_filter1_mode_ = "smooth";
    }
    if (p_rate_full_degps_ > p_rate_base_degps_) {
        ROS_WARN("[CorrectionAlgorithm] rate_full(%.0f) 이 rate_base(%.0f) 보다 크다 — 뒤바꾼다.",
                 p_rate_full_degps_, p_rate_base_degps_);
        std::swap(p_rate_full_degps_, p_rate_base_degps_);
    }
    pnh.param("use_stamp_dt",        p_use_stamp_dt_,        p_use_stamp_dt_);
    p_tau_percentile_ = std::clamp(p_tau_percentile_, 0.0, 1.0);
    pnh.param("alpha_base", p_alpha_base_, p_alpha_base_);
    paramCompat(pnh, "alpha_delay_scale", "alpha_rtt_scale", p_alpha_delay_scale_);
    pnh.param("alpha_max",  p_alpha_max_,  p_alpha_max_);
    p_use_legacy_alpha_ = (!pnh.hasParam("smooth_tau_full_ms")) && pnh.hasParam("alpha_base");

    // Filter 2 — 조향
    pnh.param("max_swa_deg",         p_max_swa_deg_,         p_max_swa_deg_);
    pnh.param("max_steer_base_deg",  p_max_steer_base_deg_,  p_max_steer_base_deg_);
    pnh.param("min_steer_deg",       p_min_steer_deg_,       p_min_steer_deg_);
    pnh.param("speed_steer_scale",   p_speed_steer_scale_,   p_speed_steer_scale_);
    paramCompat(pnh, "delay_steer_scale", "rtt_steer_scale", p_delay_steer_scale_);

    // Filter 2 — 종방향
    pnh.param("max_accel_base_mps2",   p_max_accel_base_,   p_max_accel_base_);
    pnh.param("min_accel_limit_mps2",  p_min_accel_limit_,  p_min_accel_limit_);
    paramCompat(pnh, "delay_accel_scale", "rtt_accel_scale", p_delay_accel_scale_);

    // 구독
    cmd_sub_   = nh.subscribe("control_cmd_data",  10,
                    &CorrectionAlgorithm::onControlCmd, this);
    probe_sub_ = nh.subscribe("probe_vehicle_data", 1,
                    &CorrectionAlgorithm::onProbeVehicleData, this);

    // 진단 발행 (private ns — 항상 켜짐. 이게 이 노드의 본업이다)
    delay_pub_   = pnh.advertise<std_msgs::Float64>         ("delay_ms",    10);
    rate_limit_pub_ = pnh.advertise<std_msgs::Float64>("rate_limit_degps", 10);
    stats_pub_   = pnh.advertise<std_msgs::Float64MultiArray>("delay_stats", 10, true);
    sync_ok_pub_ = pnh.advertise<std_msgs::Bool>            ("sync_ok",      1, true);
    comm_ok_pub_ = pnh.advertise<std_msgs::Bool>            ("comm_ok",      1, true);

    // 제어 발행 — 필요할 때만 advertise 한다. 기본은 아예 만들지 않는다.
    if (p_enable_correction_ || p_enable_timeout_brake_) {
        corrected_pub_ = nh.advertise<tod_msgs::ControlCmd>("control_cmd_corrected", 10);
    }

    timeout_timer_ = nh.createTimer(ros::Duration(0.05),
                        &CorrectionAlgorithm::onTimeoutCheck, this);
    stats_timer_   = nh.createTimer(ros::Duration(std::max(0.1, p_stats_period_sec_)),
                        &CorrectionAlgorithm::onStatsTick, this);

    sanitizeParams();
    openCsv();

    ROS_INFO("[CorrectionAlgorithm] 계측 시작 | delay_threshold=%.0f ms, window=%.0f s, csv=%s",
             p_delay_threshold_ms_, p_stats_window_sec_,
             p_log_csv_path_.empty() ? "off" : p_log_csv_path_.c_str());

    if (p_filter1_mode_ == "rate") {
        ROS_WARN("[CorrectionAlgorithm] Filter1 = 조향 변화율 거버너 | "
                 "상한 %.0f deg/s @ %.0f ms  →  %.0f deg/s @ %.0f ms | "
                 "프레임 %.0f ms 기준 | 구동값 = 최근 %.1f s 의 p%.0f",
                 p_rate_base_degps_, p_delay_threshold_ms_,
                 p_rate_full_degps_, p_delay_full_ms_,
                 p_rate_dt_cap_sec_ * 1000.0,
                 p_tau_window_sec_, p_tau_percentile_ * 100.0);
    } else if (p_filter1_mode_ == "off") {
        ROS_WARN("[CorrectionAlgorithm] Filter1 = 통과 (filter1_mode=off)");
    } else if (p_use_legacy_alpha_) {
        ROS_WARN("[CorrectionAlgorithm] Filter1 = 구 alpha 방식 "
                 "(base=%.2f, scale=%.4f, max=%.2f). 샘플률에 의존하고 임계에서 계단이 생긴다. "
                 "yaml 에 smooth_tau_full_ms 를 넣으면 시정수 방식으로 바뀐다.",
                 p_alpha_base_, p_alpha_delay_scale_, p_alpha_max_);
    } else {
        if (p_tau_window_sec_ > 0.0) {
            ROS_INFO("[CorrectionAlgorithm] Filter1 = 시정수 방식 | "
                     "tau 0 ms @ %.0f ms  →  %.0f ms @ %.0f ms | "
                     "구동값 = 최근 %.1f s 의 p%.0f | dt 기준 = %s",
                     p_delay_threshold_ms_, p_smooth_tau_full_ms_, p_delay_full_ms_,
                     p_tau_window_sec_, p_tau_percentile_ * 100.0,
                     p_use_stamp_dt_ ? "header.stamp" : "수신 시각");
        } else {
            ROS_WARN("[CorrectionAlgorithm] Filter1 = 시정수 방식 | 구동값 = **순시 지연**. "
                     "지연 스파이크의 대부분이 단일 샘플이라 필터가 거의 동작하지 않는다. "
                     "tau_window_sec > 0 을 권장.");
        }
    }

    if (p_enable_timeout_brake_) {
        // probe 워치독(kona_control_probe 의 cmd_watchdog_*)이 이 기능의
        // 상위 집합이다 — 이 노드 자신이 죽는 경우까지 덮는다. 둘 다 켜면
        // 제동 권한이 두 군데가 되어 거동을 예측하기 어려워진다.
        ROS_WARN("[CorrectionAlgorithm] enable_timeout_brake 가 켜져 있다. "
                 "probe 워치독(cmd_watchdog_enabled)과 중복이며 그쪽이 상위 집합이다 "
                 "(이 노드가 죽는 경우까지 덮는다). 둘 중 하나만 쓸 것.");
    }

    if (p_enable_correction_ || p_enable_timeout_brake_) {
        ROS_WARN("[CorrectionAlgorithm] 제어 개입 활성 "
                 "(correction=%s, timeout_brake=%s) → %s 로 발행. "
                 "mode_manager 의 tod_cmd_topic 이 이 토픽을 보도록 배선되어 있는지 확인할 것 "
                 "— control_cmd_final 에 직접 발행하면 모드 중재가 우회된다.",
                 p_enable_correction_    ? "on" : "off",
                 p_enable_timeout_brake_ ? "on" : "off",
                 nh.resolveName("control_cmd_corrected").c_str());
    } else {
        ROS_INFO("[CorrectionAlgorithm] 관측 전용 모드 — ControlCmd 를 발행하지 않는다. "
                 "제어 경로에 영향 없음.");
    }

    // 조향 파라미터 타당성 검사: steering_angle 은 스티어링 휠 각도(deg, Kona ±450).
    // 노면각(±40) 이나 정규화값 기준으로 적힌 값이면 조향 권한이 거의 사라진다.
    if (p_max_steer_base_deg_ < 0.25 * p_max_swa_deg_) {
        ROS_WARN("[CorrectionAlgorithm] max_steer_base_deg=%.1f deg 는 차량 상한 %.1f deg 의 "
                 "%.0f%% 에 불과하다. control.steering_angle 은 스티어링 휠 각도(deg)이므로 "
                 "노면각 기준 값이 잘못 들어간 것은 아닌지 확인할 것.",
                 p_max_steer_base_deg_, p_max_swa_deg_,
                 100.0 * p_max_steer_base_deg_ / std::max(1.0, p_max_swa_deg_));
    }
}

void CorrectionAlgorithm::sanitizeParams()
{
    // applySafetyEnvelope 의 std::clamp(v, lo, hi) 는 lo > hi 이면 정의되지 않은
    // 동작이다. 설정 실수로 그런 값이 들어오면 여기서 잡아 고친다.
    if (p_min_accel_limit_ > p_max_accel_base_) {
        ROS_WARN("[CorrectionAlgorithm] min_accel_limit_mps2(%.2f) > max_accel_base_mps2(%.2f) "
                 "— min 을 max 로 낮춘다.", p_min_accel_limit_, p_max_accel_base_);
        p_min_accel_limit_ = p_max_accel_base_;
    }
    if (p_min_steer_deg_ > p_max_steer_base_deg_) {
        ROS_WARN("[CorrectionAlgorithm] min_steer_deg(%.1f) > max_steer_base_deg(%.1f) "
                 "— envelope 이 항상 min 으로 고정된다. min 을 max 로 낮춘다.",
                 p_min_steer_deg_, p_max_steer_base_deg_);
        p_min_steer_deg_ = p_max_steer_base_deg_;
    }
    if (p_delay_clamp_max_ms_ <= 0.0) {
        ROS_WARN("[CorrectionAlgorithm] delay_clamp_max_ms(%.1f) 가 0 이하다 — 2000 으로 되돌린다.",
                 p_delay_clamp_max_ms_);
        p_delay_clamp_max_ms_ = 2000.0;
    }
    if (p_emergency_decel_ > 0.0) {
        ROS_WARN("[CorrectionAlgorithm] emergency_decel_mps2(%.2f) 가 양수다 — 감속이 아니라 "
                 "가속 명령이 된다. 부호를 확인할 것.", p_emergency_decel_);
    }
}

// ── 콜백 ────────────────────────────────────────────────────────────────────

void CorrectionAlgorithm::onControlCmd(const tod_msgs::ControlCmd::ConstPtr& msg)
{
    const ros::Time now = ros::Time::now();
    const bool first = !have_last_cmd_;
    // 평활화용 dt. 첫 명령이거나 두절 뒤 복귀면 0 을 넘겨 필터를 건너뛴다.
    // 기본은 header.stamp 차이다 — 수신 시각은 네트워크 버스트 때문에
    // 간격 비율이 2600 배까지 벌어져 alpha 가 0~1 을 오간다 (헤더 주석 참조).
    const ros::Time stamp = msg->header.stamp;
    double dt_sec = 0.0;
    if (p_use_stamp_dt_ && !stamp.isZero() && !prev_stamp_.isZero()) {
        dt_sec = (stamp - prev_stamp_).toSec();
        if (dt_sec <= 0.0) dt_sec = 0.0;   // 순서 역전·중복이면 통과시킨다
    } else if (!p_use_stamp_dt_ && !first && !prev_recv_.isZero()) {
        dt_sec = (now - prev_recv_).toSec();
    }
    if (!stamp.isZero()) prev_stamp_ = stamp;
    prev_recv_    = now;
    last_recv_    = now;
    last_cmd_     = *msg;
    have_last_cmd_ = true;

    if (first) {
        // 구독자가 정의된 값을 보게 첫 수신 시점에 한 번 알린다 (latched).
        std_msgs::Bool b; b.data = true; comm_ok_pub_.publish(b);
        ROS_INFO("[CorrectionAlgorithm] 첫 명령 수신 — 계측 시작");
    } else if (comm_lost_) {
        comm_lost_ = false;
        std_msgs::Bool b; b.data = true; comm_ok_pub_.publish(b);
        ROS_INFO("[CorrectionAlgorithm] 명령 수신 복구");
    }

    bool stamp_missing = false;
    const double raw_ms  = measureDelayMs(msg->header, stamp_missing);
    const double ctrl_ms = clampForControl(raw_ms);

    pushSample(raw_ms, stamp_missing);
    trimWindow(now);
    writeCsv(msg->header.stamp, now, raw_ms, ctrl_ms, stamp_missing);

    // 원값을 그대로 노출한다 — 클램프된 값만 보면 클럭 스큐가 보이지 않는다.
    std_msgs::Float64 d; d.data = raw_ms;
    delay_pub_.publish(d);

    if (!p_enable_correction_) return;   // 관측 전용: 여기서 끝

    const tod_msgs::ControlCmd smoothed  =
        (p_filter1_mode_ == "rate") ? applyRateGovernor(*msg, ctrl_ms, dt_sec)
      : (p_filter1_mode_ == "off")  ? *msg
                                    : applySmoothing(*msg, ctrl_ms, dt_sec);
    const tod_msgs::ControlCmd corrected = applySafetyEnvelope(smoothed, ctrl_ms);
    corrected_pub_.publish(corrected);

    ROS_DEBUG("[CorrectionAlgorithm] delay=%.1f ms | steer %.1f→%.1f deg | accel %.2f→%.2f m/s^2",
              raw_ms,
              msg->control.steering_angle, corrected.control.steering_angle,
              msg->acceleration,           corrected.acceleration);
}

void CorrectionAlgorithm::onProbeVehicleData(const tod_msgs::ProbeVehicleData::ConstPtr& msg)
{
    // ProbeVehicleData.velocity 는 uint8 [km/h] → m/s. 정수 km/h 라 0.28 m/s 계단.
    speed_mps_  = static_cast<double>(msg->velocity) / 3.6;
    have_probe_ = true;
}

void CorrectionAlgorithm::onTimeoutCheck(const ros::TimerEvent&)
{
    if (last_recv_.isZero()) return;   // 아직 한 번도 안 받았다

    const double elapsed = (ros::Time::now() - last_recv_).toSec();
    if (elapsed <= p_timeout_sec_) return;

    if (!comm_lost_) {
        comm_lost_ = true;
        std_msgs::Bool b; b.data = false; comm_ok_pub_.publish(b);
    }
    ROS_WARN_THROTTLE(1.0,
        "[CorrectionAlgorithm] 명령 두절 %.2f s (임계 %.2f s)%s",
        elapsed, p_timeout_sec_,
        p_enable_timeout_brake_ ? " — 비상 감속 발행" : " — 경고만 (제동 발행 비활성)");

    if (!p_enable_timeout_brake_) return;

    // 마지막 정상 명령을 토대로 만든다. 기본 생성 메시지를 쓰면 shift=P,
    // remote_flag=false 가 나가 주행 중 기어 P / 제어권 상실로 이어질 수 있다.
    tod_msgs::ControlCmd safe = have_last_cmd_ ? last_cmd_ : tod_msgs::ControlCmd();
    safe.header.stamp = ros::Time::now();

    // 종방향: 차량이 실제로 읽는 필드는 acceleration 이다.
    safe.acceleration    = static_cast<float>(p_emergency_decel_);
    safe.velocity        = 0.0f;
    safe.control.throttle = 0;
    safe.control.brake    = 100;   // 표시용. 차량측 소비자는 없다.

    // 두절 중 조향을 0 으로 꺾으면 주행 중 급직진이 된다. 기본은 유지.
    if (!p_emergency_hold_steering_) {
        safe.control.steering_angle          = 0.0f;
        safe.control.steering_angle_velocity = 0.0f;
    }

    corrected_pub_.publish(safe);
}

void CorrectionAlgorithm::onStatsTick(const ros::TimerEvent&)
{
    trimWindow(ros::Time::now());

    std::vector<double> v;
    v.reserve(window_.size());
    for (const auto& s : window_) v.push_back(s.raw_ms);

    double mn = 0.0, mx = 0.0, mean = 0.0, p50 = 0.0, p95 = 0.0, hz = 0.0;
    size_t n_neg_win = 0;
    if (!v.empty()) {
        for (double x : v) if (x < 0.0) ++n_neg_win;
        mean = std::accumulate(v.begin(), v.end(), 0.0) / static_cast<double>(v.size());
        std::sort(v.begin(), v.end());
        mn  = v.front();
        mx  = v.back();
        p50 = percentile(v, 0.50);
        p95 = percentile(v, 0.95);
        if (window_.size() >= 2) {
            const double span = (window_.back().recv - window_.front().recv).toSec();
            if (span > 1e-6) hz = static_cast<double>(window_.size() - 1) / span;
        }
    }

    std_msgs::Float64MultiArray m;
    m.layout.dim.resize(1);
    // 앞 7개와 hz 는 창(stats_window_sec) 기준, missing/over 는 창 기준이며
    // 누적값은 로그로만 보고한다.
    m.layout.dim[0].label  =
        "n,min,max,mean,p50,p95,neg,missing_stamp,over_clamp,hz (window-scoped)";
    m.layout.dim[0].size   = 10;
    m.layout.dim[0].stride = 10;
    size_t n_over_win = 0;
    for (const auto& s : window_) if (s.raw_ms > p_delay_clamp_max_ms_) ++n_over_win;

    m.data = { static_cast<double>(v.size()), mn, mx, mean, p50, p95,
               static_cast<double>(n_neg_win),
               static_cast<double>(missing_window_.size()),
               static_cast<double>(n_over_win), hz };
    stats_pub_.publish(m);

    // 시각 동기 건전성: 음수 지연이 유의미하게 나오거나 stamp 가 없으면 의심.
    const double neg_ratio = v.empty() ? 0.0
                           : static_cast<double>(n_neg_win) / static_cast<double>(v.size());
    const size_t n_missing_win = missing_window_.size();
    const bool sync_ok = !v.empty() && n_missing_win == 0 && neg_ratio <= p_neg_warn_ratio_;
    std_msgs::Bool ok; ok.data = sync_ok; sync_ok_pub_.publish(ok);

    if (v.empty()) return;

    std::ostringstream speed_str;
    if (have_probe_) speed_str << std::fixed << std::setprecision(1) << speed_mps_ << " m/s";
    else             speed_str << "n/a";
    const std::string speed_txt = speed_str.str();

    ROS_INFO_THROTTLE(5.0,
        "[CorrectionAlgorithm] delay[ms] n=%zu min=%.1f p50=%.1f p95=%.1f max=%.1f "
        "mean=%.1f | %.1f Hz | neg=%.1f%% missing_stamp=%zu | speed=%s",
        v.size(), mn, p50, p95, mx, mean, hz, 100.0 * neg_ratio,
        n_missing_win, speed_txt.c_str());

    if (n_missing_win > 0) {
        ROS_WARN_THROTTLE(10.0,
            "[CorrectionAlgorithm] header.stamp 미설정 %zu 건 (창 기준, 누적 %llu) — "
            "Operator 측 update_time_stamp() 가 동작하는지 확인할 것. 지연 계측이 불가하다.",
            n_missing_win, static_cast<unsigned long long>(n_missing_stamp_));
    }
    if (neg_ratio > p_neg_warn_ratio_) {
        ROS_WARN_THROTTLE(10.0,
            "[CorrectionAlgorithm] 음수 지연 %.1f%% (창 기준, min=%.1f ms, 누적 %llu 건) — "
            "차량 클럭이 Operator 보다 앞서 있다. 양측 chrony offset 을 대조할 것. "
            "제어 경로는 0 으로 클램프되어 실제 지연이 가려진다.",
            100.0 * neg_ratio, mn,
            static_cast<unsigned long long>(n_negative_));
    }
}

// ── 계측 ────────────────────────────────────────────────────────────────────

double CorrectionAlgorithm::measureDelayMs(const std_msgs::Header& header,
                                           bool& stamp_missing) const
{
    if (header.stamp.isZero()) {
        stamp_missing = true;
        return 0.0;
    }
    stamp_missing = false;
    return (ros::Time::now() - header.stamp).toSec() * 1000.0;
}

double CorrectionAlgorithm::clampForControl(double raw_delay_ms) const
{
    return std::clamp(raw_delay_ms, 0.0, p_delay_clamp_max_ms_);
}

void CorrectionAlgorithm::pushSample(double raw_delay_ms, bool stamp_missing)
{
    ++n_total_;
    if (stamp_missing) {
        ++n_missing_stamp_;
        missing_window_.push_back(ros::Time::now());
        return;   // 지연값이 없으므로 통계 창에는 넣지 않는다
    }
    if (raw_delay_ms <  0.0)                    ++n_negative_;
    if (raw_delay_ms >  p_delay_clamp_max_ms_)  ++n_over_clamp_;

    Sample s;
    s.recv   = ros::Time::now();
    s.raw_ms = raw_delay_ms;
    window_.push_back(s);
}

void CorrectionAlgorithm::trimWindow(const ros::Time& now)
{
    const ros::Duration keep(std::max(0.5, p_stats_window_sec_));
    while (!window_.empty() && (now - window_.front().recv) > keep) {
        window_.pop_front();
    }
    while (!missing_window_.empty() && (now - missing_window_.front()) > keep) {
        missing_window_.pop_front();
    }
}

void CorrectionAlgorithm::openCsv()
{
    if (p_log_csv_path_.empty()) return;

    const bool fresh = !std::ifstream(p_log_csv_path_).good();
    csv_.open(p_log_csv_path_, std::ios::out | std::ios::app);
    if (!csv_.is_open()) {
        ROS_ERROR("[CorrectionAlgorithm] CSV 열기 실패: %s — 기록 없이 계속한다.",
                  p_log_csv_path_.c_str());
        return;
    }
    if (fresh) {
        csv_ << "recv_sec,stamp_sec,delay_ms_raw,delay_ms_ctrl,speed_mps,stamp_missing\n";
    }
    csv_ << std::fixed << std::setprecision(6);
    ROS_INFO("[CorrectionAlgorithm] CSV 기록: %s", p_log_csv_path_.c_str());
}

void CorrectionAlgorithm::writeCsv(const ros::Time& stamp, const ros::Time& recv,
                                   double raw_ms, double ctrl_ms, bool stamp_missing)
{
    if (!csv_.is_open()) return;
    csv_ << recv.toSec() << ',' << stamp.toSec() << ','
         << std::setprecision(3) << raw_ms << ',' << ctrl_ms << ',' << speed_mps_ << ','
         << (stamp_missing ? 1 : 0) << '\n'
         << std::setprecision(6);
    // 매 건 flush 한다. 20 Hz · 60 B/행 이라 비용은 무시할 수준이고, 노드가
    // 강제 종료되어도 진단 로그가 버퍼에 남아 사라지지 않는다.
    csv_.flush();
}

// ── Filter 1: 지연 대응형 평활화 ─────────────────────────────────────────────

double CorrectionAlgorithm::regimeDelayMs(double instant_ms) const
{
    if (p_tau_window_sec_ <= 0.0) return instant_ms;   // 순시값 (구 동작)
    if (window_.empty())          return instant_ms;

    const ros::Time now = ros::Time::now();
    std::vector<double> w;
    w.reserve(window_.size());
    for (auto it = window_.rbegin(); it != window_.rend(); ++it) {
        if ((now - it->recv).toSec() > p_tau_window_sec_) break;
        w.push_back(it->raw_ms);
    }
    if (w.empty()) return instant_ms;
    std::sort(w.begin(), w.end());
    const size_t idx = static_cast<size_t>(
        p_tau_percentile_ * static_cast<double>(w.size() - 1) + 0.5);
    return w[std::min(idx, w.size() - 1)];
}

double CorrectionAlgorithm::rateLimitDegps(double delay_ms) const
{
    if (delay_ms <= p_delay_threshold_ms_) return p_rate_base_degps_;
    const double span = p_delay_full_ms_ - p_delay_threshold_ms_;
    if (span <= 0.0) return p_rate_full_degps_;
    const double f = std::clamp((delay_ms - p_delay_threshold_ms_) / span, 0.0, 1.0);
    return p_rate_base_degps_ + (p_rate_full_degps_ - p_rate_base_degps_) * f;
}

tod_msgs::ControlCmd CorrectionAlgorithm::applyRateGovernor(
    const tod_msgs::ControlCmd& raw, double delay_ms, double dt_sec)
{
    const double limit = rateLimitDegps(regimeDelayMs(delay_ms));
    {
        std_msgs::Float64 m;
        m.data = limit;
        if (rate_limit_pub_) rate_limit_pub_.publish(m);
    }

    // 상태가 없을 때만 통과시킨다. dt <= 0 (중복 stamp·순서 역전) 일 때
    // 통과시키면 그 표본에서 상한이 풀려 계단이 생긴다 — 재생에서 출력
    // max 가 상한을 넘는 원인이었다. 중복 stamp 는 새 정보가 없고 역전은
    // 낡은 명령이므로, 움직이지 않는 것이 맞다 (아래 eff_dt 가 0 이 된다).
    if (!smoothed_.initialized) {
        smoothed_.steering_angle = raw.control.steering_angle;
        smoothed_.throttle       = static_cast<float>(raw.control.throttle);
        smoothed_.brake          = static_cast<float>(raw.control.brake);
        smoothed_.acceleration   = static_cast<double>(raw.acceleration);
        smoothed_.initialized    = true;
        return raw;
    }

    // 프레임당 허용 변화량. dt 를 CAN 주기로 묶는 이유는 헤더 주석 참조 —
    // 공백 뒤 큰 dt 를 그대로 쓰면 한 프레임에 큰 계단이 허용되어 막으려던
    // 현상이 그대로 돌아온다.
    const double eff_dt   = std::max(0.0, std::min(dt_sec, p_rate_dt_cap_sec_));
    const double max_step = limit * eff_dt;

    tod_msgs::ControlCmd out = raw;
    const double target = static_cast<double>(raw.control.steering_angle);
    const double state  = static_cast<double>(smoothed_.steering_angle);
    const double delta  = target - state;

    if (std::fabs(delta) > max_step) {
        smoothed_.steering_angle =
            static_cast<float>(state + std::copysign(max_step, delta));
    } else {
        smoothed_.steering_angle = static_cast<float>(target);
    }
    out.control.steering_angle = smoothed_.steering_angle;

    // 종방향과 나머지는 손대지 않는다. 주장하는 바가 조향 급조작 완화라
    // 개입 범위를 거기에 맞춘다. 평활 모드와 다른 점이므로 비교 시 유의.
    smoothed_.throttle     = static_cast<float>(raw.control.throttle);
    smoothed_.brake        = static_cast<float>(raw.control.brake);
    smoothed_.acceleration = static_cast<double>(raw.acceleration);

    ROS_DEBUG_THROTTLE(1.0,
        "[CorrectionAlgorithm] RateGovernor | 상한 %.0f deg/s | 허용 %.2f deg/frame | "
        "요구 %.2f deg | delay=%.1f ms",
        limit, max_step, delta, delay_ms);
    return out;
}

double CorrectionAlgorithm::smoothingTauMs(double delay_ms) const
{
    if (delay_ms <= p_delay_threshold_ms_) return 0.0;
    const double span = p_delay_full_ms_ - p_delay_threshold_ms_;
    if (span <= 0.0) return p_smooth_tau_full_ms_;      // 설정이 뒤집혀도 안전하게
    const double f = std::clamp((delay_ms - p_delay_threshold_ms_) / span, 0.0, 1.0);
    return p_smooth_tau_full_ms_ * f;
}

tod_msgs::ControlCmd CorrectionAlgorithm::applySmoothing(
    const tod_msgs::ControlCmd& raw, double delay_ms, double dt_sec)
{
    // 개입하지 않는 경우의 공통 처리: 상태만 최신 값으로 맞춰 다음 개입이 튀지 않게 한다.
    auto pass_through = [&]() -> tod_msgs::ControlCmd {
        smoothed_.steering_angle = raw.control.steering_angle;
        smoothed_.throttle       = static_cast<float>(raw.control.throttle);
        smoothed_.brake          = static_cast<float>(raw.control.brake);
        smoothed_.acceleration   = static_cast<double>(raw.acceleration);
        smoothed_.initialized    = true;
        return raw;
    };

    if (!smoothed_.initialized) return pass_through();

    double alpha = 0.0;

    if (p_use_legacy_alpha_) {
        // ── 구 방식: 고정 alpha. 샘플률에 의존하고 임계에서 계단이 생긴다 ──
        if (delay_ms < p_delay_threshold_ms_) return pass_through();
        const double excess = delay_ms - p_delay_threshold_ms_;
        alpha = std::min(p_alpha_max_, p_alpha_base_ + excess * p_alpha_delay_scale_);
    } else {
        // ── 기본: 시정수 방식 ───────────────────────────────────────────
        // tau 는 임계에서 0 으로 시작해 delay_full_ms 까지 선형으로 오른다.
        // alpha 를 dt 로부터 계산하므로 발행 주기가 바뀌어도 시정수가 유지된다
        // (100 Hz 와 20 Hz 에서 같은 alpha 는 시정수가 5 배 다르다).
        const double tau_ms = smoothingTauMs(regimeDelayMs(delay_ms));
        if (tau_ms <= 0.0 || dt_sec <= 0.0) return pass_through();

        alpha = std::exp(-(dt_sec * 1000.0) / tau_ms);
        // 공백이 길면 alpha 가 0 에 수렴해 자동으로 통과가 된다 — 낡은 상태를 붙들지 않는다.
        if (alpha <= 1e-6) return pass_through();
    }

    tod_msgs::ControlCmd out = raw;

    smoothed_.steering_angle = static_cast<float>(
        alpha * smoothed_.steering_angle + (1.0 - alpha) * raw.control.steering_angle);
    smoothed_.throttle = static_cast<float>(
        alpha * smoothed_.throttle + (1.0 - alpha) * raw.control.throttle);
    smoothed_.brake = static_cast<float>(
        alpha * smoothed_.brake + (1.0 - alpha) * raw.control.brake);
    smoothed_.acceleration =
        alpha * smoothed_.acceleration + (1.0 - alpha) * static_cast<double>(raw.acceleration);

    out.control.steering_angle = smoothed_.steering_angle;
    out.control.throttle       = static_cast<uint8_t>(std::lround(smoothed_.throttle));
    out.control.brake          = static_cast<uint8_t>(std::lround(smoothed_.brake));
    // 차량이 실제로 읽는 종방향 필드
    out.acceleration           = static_cast<float>(smoothed_.acceleration);

    ROS_DEBUG_THROTTLE(1.0,
        "[CorrectionAlgorithm] Smoothing | mode=%s alpha=%.3f tau=%.1f ms | delay=%.1f ms | dt=%.1f ms",
        p_use_legacy_alpha_ ? "alpha" : "tau", alpha,
        p_use_legacy_alpha_ ? 0.0 : smoothingTauMs(regimeDelayMs(delay_ms)),
        delay_ms, dt_sec * 1000.0);

    return out;
}

// ── Filter 2: 동적 Safety Envelope ───────────────────────────────────────────

tod_msgs::ControlCmd CorrectionAlgorithm::applySafetyEnvelope(
    tod_msgs::ControlCmd cmd, double delay_ms)
{
    // 조향 상한 [deg, 스티어링 휠]. 속도 정보가 없으면 속도항은 적용하지 않는다
    // (probe 미수신 시 speed_mps_=0 이라 자동으로 무해하지만 의도를 명시해 둔다).
    const double speed_term = have_probe_ ? speed_mps_ * p_speed_steer_scale_ : 0.0;
    const double max_steer  = std::max(
        p_min_steer_deg_,
        p_max_steer_base_deg_ - speed_term - delay_ms * p_delay_steer_scale_);

    cmd.control.steering_angle = static_cast<float>(
        std::clamp(static_cast<double>(cmd.control.steering_angle), -max_steer, max_steer));

    // 종방향 상한 [m/s^2]. 가속만 제한한다 — 감속(음수)은 건드리지 않는다.
    const double max_accel = std::clamp(
        p_max_accel_base_ - delay_ms * p_delay_accel_scale_,
        p_min_accel_limit_, p_max_accel_base_);

    if (cmd.acceleration > 0.0f) {
        cmd.acceleration = static_cast<float>(
            std::min(static_cast<double>(cmd.acceleration), max_accel));
    }

    ROS_DEBUG_THROTTLE(1.0,
        "[CorrectionAlgorithm] Envelope | max_steer=%.1f deg, max_accel=%.2f m/s^2 | "
        "speed=%.1f m/s, delay=%.1f ms",
        max_steer, max_accel, speed_mps_, delay_ms);

    return cmd;
}
