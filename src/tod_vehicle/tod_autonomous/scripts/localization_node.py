#!/usr/bin/env python3
"""
localization_node — GNSS + Heading → map frame PoseStamped + TF

/fix (NavSatFix) + /heading (QuaternionStamped)
→ /autonomous/pose (PoseStamped, frame=map)
→ TF: map → base_footprint

── 섀도우 DR (~dr_shadow, 기본 꺼짐) ────────────────────────────────
RTK 열화 시 추측항법(DR)으로 주행을 이어갈 수 있는지 판단할 데이터를 모은다.
**제어에 전혀 쓰지 않는다** — pose/TF 출력은 이 기능이 켜져 있든 꺼져 있든
바이트 단위로 동일하다. 계산은 전부 별도 상태에서 이뤄지고, 예외가 나면
스스로 비활성화한다 (localization 을 절대 죽이지 않는다).

원리: Fixed(4) 구간이 참값이다. "Δ초 전 Fixed 위치에서 출발해 휠 오도메트리와
GNSS 헤딩만으로 왔다면 지금 어디일까" 를 계산해 현재 Fixed 위치와 비교한다.
→ 오차 vs 경과시간 곡선을 **평소 주행(수동 포함)에서 저절로** 얻는다.
   전용 캘리브레이션 주행이 필요 없다.

★ 헤딩을 적분하지 않는다. $GNHDT 듀얼안테나 헤딩은 열화 중에도 유효율
  99.6~100%, 샘플간 지터 0.09° 로 살아 있다(실측). 고전 DR 의 발산항인
  헤딩 누적이 없으므로 자전거 모델·조향각·조향비·축거가 전부 불필요하다.

설계 근거: docs/dr_fallback_design.md
"""

import collections
import math
import threading
import sys, os
import time
import rospy
import tf2_ros
from pyproj import Transformer
from sensor_msgs.msg import NavSatFix
from geometry_msgs.msg import (PoseStamped, Pose, Point, Quaternion,
                                QuaternionStamped, TransformStamped)
from std_msgs.msg import (Header, ColorRGBA, Float32MultiArray,
                          MultiArrayDimension, UInt8)
from visualization_msgs.msg import Marker

# DR 순수 계산은 waypoint_lib 에 있다 (ROS 무관 · --selftest 로 검증).
_SCRIPTS = os.path.dirname(os.path.abspath(__file__))
if _SCRIPTS not in sys.path:
    sys.path.insert(0, _SCRIPTS)
import waypoint_lib as wl  # noqa: E402

GEAR_DRIVE   = 5        # tod_msgs/Shift.DRIVE
GEAR_REVERSE = 7        # tod_msgs/Shift.REVERSE
SHADOW_CSV_COLS = ('wall,lookback_s,elapsed_s,err_total_m,err_cross_m,err_along_m,'
                   'odo_m,gnss_m,scale,mean_speed_mps,dpsi_deg,gnss_gap')


def _yaw_to_quat(yaw_rad):
    """yaw → geometry_msgs/Quaternion (roll=0, pitch=0)"""
    cy, sy = math.cos(yaw_rad * 0.5), math.sin(yaw_rad * 0.5)
    return Quaternion(x=0.0, y=0.0, z=sy, w=cy)


def _quat_to_yaw(q):
    """geometry_msgs/Quaternion → yaw (rad)"""
    siny = 2.0 * (q.w * q.z + q.x * q.y)
    cosy = 1.0 - 2.0 * (q.y * q.y + q.z * q.z)
    return math.atan2(siny, cosy)


_Rec = collections.namedtuple(
    '_Rec', 't cx cy cs_odo cs_gnss c_dpsi n_bad_gear n_gnss_gap x y q psi')


class DRShadow:
    """섀도우 DR — ROS 무관 순수 계산. `--selftest` 로 검증한다.

    시각은 float 초로 받는다 (rospy 의존 없음).

    누적합 기법: 변위를 매 스텝 누적해 두면 임의 구간 [i, j] 의 DR 변위가
    차분 하나로 나온다. lookback 이 6개든 60개든 매 평가가 O(1) 이다.
    """

    def __init__(self, lookbacks, k_wheel=1.0, min_speed=0.5,
                 horizon_margin=5.0, max_int_gap=0.5, max_fix_jump=2.0,
                 window_tol_frac=0.25, window_tol_abs=0.2, min_chord=0.5):
        self.lookbacks = sorted(float(x) for x in lookbacks if float(x) > 0.0)
        if not self.lookbacks:
            raise ValueError('lookbacks 가 비었다')
        self.k_wheel = float(k_wheel)
        self.min_speed = float(min_speed)
        self.horizon = self.lookbacks[-1] + float(horizon_margin)
        self.max_int_gap = float(max_int_gap)
        self.max_fix_jump = float(max_fix_jump)
        self.window_tol_frac = float(window_tol_frac)
        self.window_tol_abs = float(window_tol_abs)
        self.min_chord = float(min_chord)

        self._cx = 0.0          # DR 누적 변위 x
        self._cy = 0.0          # DR 누적 변위 y
        self._cs_odo = 0.0      # 휠 오도메트리 누적 경로장
        self._c_dpsi = 0.0      # |Δψ| 누적 (곡률 노출 지표 — lever arm 신호)
        self._n_bad_gear = 0    # DRIVE 아닌 샘플 누적 개수
        # GNSS 경로장 누적이 끊긴 횟수. 창 안에 이게 섞이면 gnss 거리가
        # 과소계상되어 scale(휠 스케일) 추정이 망가진다 — 2026-08-20 실측에서
        # lookback 20 s 표본의 54.5% 가 오염됐다. 오차 자체는 양 끝 위치만
        # 쓰므로 영향이 없다. 그래서 표본을 버리지 않고 scale 만 무효화한다.
        self._n_gnss_gap = 0
        self._last_int_t = None
        self._last_psi = None
        self._last_eval_t = None   # 마지막으로 평가한 '현재' 레코드 시각
        self._buf = collections.deque()

    # ── 입력 ─────────────────────────────────────────────────────────
    def integrate(self, t, v_mps, psi_map):
        """휠 속도 콜백에서 호출 (50 Hz). 헤딩은 적분하지 않고 그대로 쓴다."""
        if self._last_int_t is None:
            self._last_int_t, self._last_psi = t, psi_map
            return
        dt = t - self._last_int_t
        self._last_int_t = t
        if not (0.0 < dt <= self.max_int_gap):
            self._last_psi = psi_map      # 공백 구간은 적분에서 제외
            return
        if self._last_psi is not None:
            self._c_dpsi += abs(_wrap(psi_map - self._last_psi))
        self._last_psi = psi_map
        d = v_mps * dt * self.k_wheel
        self._cx += d * math.cos(psi_map)
        self._cy += d * math.sin(psi_map)
        self._cs_odo += abs(d)

    def push_fix(self, t, x, y, q, gear_ok, psi_map):
        """fix 콜백에서 호출 (20 Hz). 참값 스냅샷을 버퍼에 넣는다."""
        prev = self._buf[-1] if self._buf else None
        cs_gnss = 0.0 if prev is None else prev.cs_gnss
        if prev is not None:
            step = math.hypot(x - prev.x, y - prev.y)
            if prev.q == 4 and q == 4 and step < self.max_fix_jump:
                cs_gnss += step
            else:
                self._n_gnss_gap += 1      # 이 구간의 이동거리를 셀 수 없었다
        if not gear_ok:
            self._n_bad_gear += 1
        self._buf.append(_Rec(t, self._cx, self._cy, self._cs_odo, cs_gnss,
                              self._c_dpsi, self._n_bad_gear, self._n_gnss_gap,
                              x, y, q, psi_map))
        while self._buf and (t - self._buf[0].t) > self.horizon:
            self._buf.popleft()

    # ── 평가 ─────────────────────────────────────────────────────────
    def evaluate(self):
        """현재 시점 기준 각 lookback 의 DR 오차. dict 리스트 반환.

        조건: 양 끝이 Fixed(4), 구간 전체가 DRIVE, 실제로 움직였을 때만.
        중간 구간의 품질은 보지 않는다 — DR 은 위치를 쓰지 않으므로 무관하다.
        """
        out = []
        if len(self._buf) < 3:
            return out
        cur = self._buf[-1]
        # ★ 새 fix 가 들어오지 않았으면 표본을 만들지 않는다.
        #   입력이 끊기면 버퍼가 얼어붙는데, 그 상태로 평가를 반복하면 같은
        #   표본이 평가 주기마다 CSV 에 쌓여 통계를 조용히 오염시킨다.
        #   (합성 통합테스트에서 실제로 5 s 구간 중위값이 2.00% → 2.41% 로
        #    밀렸다. 실차에서 GPS 두절 시 그대로 재현되는 문제다.)
        if self._last_eval_t is not None and cur.t <= self._last_eval_t:
            return out
        self._last_eval_t = cur.t
        if cur.q != 4:
            return out
        for lb in self.lookbacks:
            rec = self._nearest(cur.t - lb)
            if rec is None or rec is cur:
                continue
            el = cur.t - rec.t
            if abs(el - lb) > self.window_tol_frac * lb + self.window_tol_abs:
                continue                       # 창 길이가 안 맞으면 버린다
            if rec.q != 4:
                continue
            if cur.n_bad_gear != rec.n_bad_gear:
                continue                       # 구간에 비-DRIVE 가 섞였다
            odo = cur.cs_odo - rec.cs_odo
            if odo < self.min_speed * el:
                continue                       # 사실상 정차 — 정보가 없다
            chord_x, chord_y = cur.x - rec.x, cur.y - rec.y
            chord = math.hypot(chord_x, chord_y)
            if chord < self.min_chord:
                continue
            # DR 예측 위치 = 시작 참값 + 누적 변위 차분
            ex = (rec.x + (cur.cx - rec.cx)) - cur.x
            ey = (rec.y + (cur.cy - rec.cy)) - cur.y
            ux, uy = chord_x / chord, chord_y / chord      # 진행 방향
            gnss_gap = (cur.n_gnss_gap != rec.n_gnss_gap)
            gnss = cur.cs_gnss - rec.cs_gnss
            out.append({
                'lookback': lb,
                'elapsed': el,
                'err_total': math.hypot(ex, ey),
                'err_along': ex * ux + ey * uy,
                'err_cross': ex * (-uy) + ey * ux,         # 좌 +
                'odo': odo,
                'gnss': gnss,
                # 창 안에 GNSS 경로장 공백이 있으면 gnss 가 과소계상되므로
                # scale 을 내지 않는다. 오차(err_*)는 양 끝 위치만 쓰므로 유효하다.
                'scale': (gnss / odo) if (odo > 0 and not gnss_gap) else float('nan'),
                'gnss_gap': 1 if gnss_gap else 0,
                'mean_speed': odo / el if el > 0 else 0.0,
                'dpsi_deg': math.degrees(cur.c_dpsi - rec.c_dpsi),
            })
        return out

    def _nearest(self, t_target):
        best, bestd = None, None
        for r in self._buf:
            d = abs(r.t - t_target)
            if bestd is None or d < bestd:
                best, bestd = r, d
        return best


def _wrap(a):
    """각도를 (-π, π] 로."""
    while a > math.pi:
        a -= 2.0 * math.pi
    while a <= -math.pi:
        a += 2.0 * math.pi
    return a


class LocalizationNode:
    def __init__(self):
        rospy.init_node("localization_node")

        # ★ 기본값을 두지 않는다. 원점이 틀리면 증상이 에러가 아니라 조용한
        #   수십~수백 m 오프셋이라, 설정 누락 시 옛 부지 원점으로 대체되는
        #   것이 침묵 오작동 그 자체다. 없으면 기동을 거부한다.
        #   값은 config/sites/<site>.yaml 에서만 온다.
        proj_str   = rospy.get_param("~proj_string", "")
        if not proj_str:
            rospy.logfatal(
                "[localization] proj_string 이 없다 — 기동 거부.\n"
                "  좌표계 원점은 config/sites/<site>.yaml 에서만 정의한다.\n"
                "  waypoint_autonomous.launch 로 띄우거나(site:= 인자),\n"
                "  단독 기동이라면 _proj_string:= 로 직접 넘겨라.")
            sys.exit(1)
        self.map_frame  = rospy.get_param("~map_frame",  "map")
        self.base_frame = rospy.get_param("~base_frame", "base_footprint")
        fix_topic     = rospy.get_param("~fix_topic",     "/fix")
        heading_topic = rospy.get_param("~heading_topic", "/heading")

        # WGS84 → local TM 변환기
        self._transformer = Transformer.from_crs(
            "EPSG:4326",  # WGS84
            proj_str,
            always_xy=False  # input order: lat, lon
        )

        # HDT 안테나 베이스라인이 차체 종축과 틀어진 각도 보정 (deg, CW 양수).
        # Pure Pursuit에서 heading 편의는 e_ss = lookahead × 편의 만큼의
        # 상수 횡오차로 나타난다 (6 m lookahead, 1° → 10.5 cm).
        # Phase 5에서 CTE 평균이 0이 되도록 튜닝한다.
        self._hdg_offset = math.radians(
            rospy.get_param("~heading_offset_deg", 0.0))
        if self._hdg_offset != 0.0:
            rospy.loginfo(f"[localization] heading 보정: "
                          f"{math.degrees(self._hdg_offset):.3f}°")

        rot_deg = rospy.get_param("~map_rotation_deg", 0.0)
        self._cos_r = math.cos(math.radians(rot_deg))
        self._sin_r = math.sin(math.radians(rot_deg))
        self._apply_rot = (rot_deg != 0.0)
        if self._apply_rot:
            rospy.loginfo(f"[localization] 맵 회전 보정: {rot_deg:.3f}°")

        # map_calibrator.py의 ICP 출력과 동일한 순서로 적용: p' = R·p + offset
        # map_server_node/goal_manager_node의 Lanelet2Parser offset_x/y와 반드시 같은 값을 써야
        # 위치·경로·조향이 같은 프레임을 공유함 (map_offset_x/y 없이 회전만 적용하면 안 됨)
        self._offset_x = rospy.get_param("~map_offset_x", 0.0)
        self._offset_y = rospy.get_param("~map_offset_y", 0.0)
        if self._offset_x != 0.0 or self._offset_y != 0.0:
            rospy.loginfo(f"[localization] 맵 평행이동 보정: ({self._offset_x:.3f}, {self._offset_y:.3f}) m")

        self._lat = self._lon = None
        self._yaw = 0.0
        self._hdg_t = None      # 마지막으로 '유한한' 헤딩이 들어온 시각
        self._has_fix = False

        self._tf_broadcaster = tf2_ros.TransformBroadcaster()
        self._pub        = rospy.Publisher("/autonomous/pose",        PoseStamped, queue_size=5)
        self._pub_marker = rospy.Publisher("/autonomous/pose_marker", Marker,      queue_size=5)

        rospy.Subscriber(fix_topic,     NavSatFix,         self._fix_cb)
        rospy.Subscriber(heading_topic, QuaternionStamped, self._heading_cb)

        rospy.loginfo(f"[localization] fix={fix_topic}  heading={heading_topic}")
        rospy.loginfo(f"[localization] proj={proj_str[:60]}...")

        self._setup_shadow(fix_topic)
        self._setup_dr(fix_topic)

    # ══ 섀도우 DR (관측 전용) ═══════════════════════════════════════
    def _setup_shadow(self, fix_topic):
        self._shadow = None
        self._shadow_fail = 0
        self._sh_v = 0.0            # 최신 후륜 평균 속도 [m/s]
        self._sh_gear_ok = False
        self._sh_q = 0
        self._sh_lock = threading.Lock()
        self._sh_acc = collections.defaultdict(list)
        self._sh_csv = None

        if not rospy.get_param("~dr_shadow", False):
            return

        # 맵 회전이 걸려 있으면 거부한다. 위치는 회전하는데 pose 의 quaternion 은
        # 회전하지 않는 기존 구현이라(레인렛 스택 전용 경로), 두 프레임이 어긋난
        # 상태에서 DR 을 적분하면 조용히 틀린 데이터를 쌓는다. waypoint 스택은
        # 회전을 쓰지 않으므로 실제로 걸릴 일이 없다.
        if self._apply_rot:
            rospy.logwarn("[dr_shadow] map_rotation_deg != 0 → 섀도우 DR 비활성. "
                          "프레임 정합이 보장되지 않는다")
            return

        try:
            from kona_driver_msgs.msg import WheelSpeedReport
            from tod_msgs.msg import ProbeVehicleData
            from std_msgs.msg import UInt8
        except ImportError as e:
            rospy.logwarn(f"[dr_shadow] 메시지 임포트 실패 → 비활성: {e}")
            return

        lookbacks = rospy.get_param("~dr_shadow_lookbacks",
                                   [1.0, 2.0, 5.0, 10.0, 15.0, 20.0, 30.0])
        try:
            self._shadow = DRShadow(
                lookbacks,
                k_wheel=float(rospy.get_param("~k_wheel", 1.0)),
                min_speed=float(rospy.get_param("~dr_shadow_min_speed", 0.5)))
        except ValueError as e:
            rospy.logwarn(f"[dr_shadow] 파라미터 오류 → 비활성: {e}")
            return

        ns = fix_topic.rsplit('/', 1)[0] if '/' in fix_topic else ''
        wheel_topic = rospy.get_param("~wheel_topic", f"{ns}/wheel_report")
        pvd_topic   = rospy.get_param("~pvd_topic",   f"{ns}/probe_vehicle_data")
        fixq_topic  = rospy.get_param("~fix_quality_topic", f"{ns}/fix_quality")

        rospy.Subscriber(wheel_topic, WheelSpeedReport, self._sh_wheel_cb, queue_size=5)
        rospy.Subscriber(pvd_topic,   ProbeVehicleData, self._sh_pvd_cb,   queue_size=5)
        rospy.Subscriber(fixq_topic,  UInt8,            self._sh_fixq_cb,  queue_size=5)
        self._pub_shadow = rospy.Publisher("/autonomous/dr_shadow",
                                           Float32MultiArray, queue_size=5)

        path = rospy.get_param("~dr_shadow_csv", "")
        if not path:
            path = os.path.expanduser(
                time.strftime("~/dr_shadow_%Y%m%d_%H%M%S.csv"))
        try:
            self._sh_csv = open(path, 'w')
            self._sh_csv.write(SHADOW_CSV_COLS + '\n')
            self._sh_csv.flush()
        except OSError as e:
            rospy.logwarn(f"[dr_shadow] CSV 열기 실패(계속 진행): {e}")
            self._sh_csv = None

        hz = float(rospy.get_param("~dr_shadow_eval_hz", 2.0))
        self._sh_report_s = float(rospy.get_param("~dr_shadow_report_s", 60.0))
        self._sh_last_report = time.time()
        rospy.Timer(rospy.Duration(1.0 / max(0.1, hz)), self._sh_eval_cb)

        rospy.loginfo(
            "[dr_shadow] 활성 — 관측 전용, 제어 미개입.\n"
            f"  lookback {self._shadow.lookbacks} s   평가 {hz:g} Hz\n"
            f"  wheel={wheel_topic}\n  pvd={pvd_topic}\n  fixq={fixq_topic}\n"
            f"  CSV={path if self._sh_csv else '(없음)'}\n"
            f"  k_wheel={self._shadow.k_wheel:g}  (오프라인 분석에서 실측값으로 교체)")

    # ══ DR 폴백 (제어에 개입한다) ═══════════════════════════════════
    #   섀도우 DR 과 계산 원리는 같지만 목적이 다르다 — 이쪽은 열화 구간에서
    #   **발행되는 pose 를 실제로 대체**한다. 그래서 구현을 여기 둔다:
    #   pose 의 *의미*가 바뀌는 지점이 여기 하나뿐이고, follower 는 이미
    #   pose 소비자라 변경이 최소화된다 (설계 §4-8).
    def _setup_dr(self, fix_topic):
        self._dr = None
        self._dr_fail = 0
        self._dr_lock = threading.Lock()
        self._dr_v = 0.0            # 후륜 평균 속도 [m/s]
        self._dr_sign = 0           # +1=D, −1=R, 0=그 외
        self._dr_steer = None       # 조향휠 각 [deg] — 게이트 ② 교차검증용
        self._dr_q = 0              # 최신 fix_quality
        self._dr_src_last = None
        self._dr_mode_last = None
        self._pub_src = self._pub_drst = None

        if not rospy.get_param("~dr_enabled", False):
            rospy.loginfo("[dr] dr_enabled=false — 추측항법 비활성. "
                          "열화 시 기존 동작(제동 정차)")
            return

        # 섀도우와 같은 이유로 회전 보정이 걸려 있으면 거부한다 —
        # 위치는 회전하는데 quaternion 은 회전하지 않는 기존 구현이라
        # 프레임이 어긋난 채로 적분하게 된다.
        if self._apply_rot:
            rospy.logerr("[dr] map_rotation_deg != 0 → 추측항법 비활성. "
                         "프레임 정합이 보장되지 않는다")
            return

        try:
            from kona_driver_msgs.msg import WheelSpeedReport
            from tod_msgs.msg import ProbeVehicleData
            from std_msgs.msg import UInt8
        except ImportError as e:
            rospy.logerr(f"[dr] 메시지 임포트 실패 → 비활성: {e}")
            return

        g = rospy.get_param
        try:
            self._dr = wl.DeadReckoner(
                k_wheel=float(g("~k_wheel", 1.0)),
                lever_arm=(float(g("~lever_arm_x", 0.0)),
                           float(g("~lever_arm_y", 0.0))),
                wheelbase=float(g("~wheelbase_m", 2.6)),
                steering_ratio=float(g("~steering_ratio", 15.0)),
                allow_quality=tuple(g("~dr_allow_quality", [5, 2])),
                yaw_rate_max_deg=float(g("~dr_yaw_rate_max", 40.0)),
                yaw_jump_deg=float(g("~dr_yaw_jump_deg", 45.0)),
                yaw_tol_deg=float(g("~dr_yaw_tol", 15.0)),
                gate_fail_ticks=int(g("~dr_gate_fail_ticks", 5)),
                gate_hold_s=float(g("~dr_gate_hold_s", 1.0)),
                rejoin_snap_m=float(g("~dr_rejoin_snap_m", 0.30)),
                rejoin_rate_mps=float(g("~dr_rejoin_rate_mps", 0.50)),
                rejoin_abort_m=float(g("~dr_rejoin_abort_m", 2.0)),
                fail_hold_s=float(g("~dr_fail_hold_s", 2.0)),
                divergence_max_m=float(g("~dr_divergence_max_m", 3.0)))
            # 헤딩이 이 시간 이상 갱신되지 않으면 DR 을 중단한다.
            # DR 의 전제가 "헤딩은 열화 중에도 살아 있다" 이므로, 그 전제가
            # 깨진 것을 감지하지 못하면 얼어붙은 방향으로 전파한다.
            self._dr_hdg_timeout = float(g("~dr_heading_timeout_s", 0.5))
        except (ValueError, TypeError) as e:
            rospy.logerr(f"[dr] 파라미터 오류 → 비활성: {e}")
            return

        ns = fix_topic.rsplit('/', 1)[0] if '/' in fix_topic else ''
        wheel_topic = g("~wheel_topic", f"{ns}/wheel_report")
        pvd_topic   = g("~pvd_topic",   f"{ns}/probe_vehicle_data")
        fixq_topic  = g("~fix_quality_topic", f"{ns}/fix_quality")

        # ★ 발행자를 구독자보다 **먼저** 만든다. /fix 구독은 이 함수보다
        #   앞에서 이미 걸려 있어서, self._dr 가 대입된 뒤 발행자가 생기기
        #   전에 fix 콜백이 들어오면 _dr_apply 가 None.publish 로 죽는다
        #   (실차 기동 로그에 실제로 찍혔다).
        self._pub_src  = rospy.Publisher("/autonomous/pose_source",
                                         UInt8, queue_size=5)
        self._pub_drst = rospy.Publisher("/autonomous/dr_status",
                                         Float32MultiArray, queue_size=5)

        rospy.Subscriber(wheel_topic, WheelSpeedReport, self._dr_wheel_cb,
                         queue_size=5)
        rospy.Subscriber(pvd_topic, ProbeVehicleData, self._dr_pvd_cb,
                         queue_size=5)
        rospy.Subscriber(fixq_topic, UInt8, self._dr_fixq_cb, queue_size=5)
        # ★ 위 발행자는 latch 하지 않는다 — 소비자는 '최근에 왔는가'로
        #   유효성을 판단해야 하고, 이 노드가 죽었을 때 마지막 값이 남아
        #   있으면 안 된다.
        rospy.logwarn(
            "[dr] ★ 추측항법 활성 — 열화 구간에서 pose 를 DR 로 대체한다.\n"
            f"  허용 품질 {self._dr.allow_q} (+6 은 별도 예산)  "
            f"k_wheel={self._dr.k_wheel:g}\n"
            f"  lever_arm=({self._dr.lever[0]:g}, {self._dr.lever[1]:g}) m  "
            f"게이트 ①계단≤{math.degrees(self._dr.yaw_jump):g}° "
            f"②모델오차≤{math.degrees(self._dr.yaw_tol):g}°/s "
            f"③슬루≤{math.degrees(self._dr.yaw_rate_max):g}°/s\n"
            f"  복귀 스냅 {self._dr.snap_m:g} m · 슬루 {self._dr.rejoin_rate:g} m/s "
            f"· 중단 {self._dr.abort_m:g} m\n"
            f"  발산 감시 {self._dr.diverge_max:g} m (열화 GNSS 대조 — "
            f"DR 중 유일한 독립 검증)\n"
            "  ★ 예산·속도상한·종점잠금은 follower 가 건다 "
            "(dr_budget_s / dr_speed_max / dr_goal_lockout_m)")

    def _dr_guard(self, where, exc):
        self._dr_fail += 1
        rospy.logwarn_throttle(5.0, f"[dr] {where} 예외: {exc}")
        if self._dr_fail >= 20:
            rospy.logerr("[dr] ★ 예외 20회 — 추측항법을 영구 비활성화한다. "
                         "pose 는 원시 GNSS 로 돌아간다 (= 기존 동작)")
            self._dr = None

    def _dr_wheel_cb(self, msg):
        if self._dr is None:
            return
        try:
            # 후륜만 쓴다 — 전륜은 조향되어 차체 종방향 속도와 다르다.
            v = 0.5 * (msg.wheel_spd_rl + msg.wheel_spd_rr) / 3.6
            self._dr_v = v
            with self._dr_lock:
                self._dr.integrate(rospy.Time.now().to_sec(), v,
                                   self._psi_map(), sign=self._dr_sign,
                                   steer_deg=self._dr_steer)
        except Exception as e:
            self._dr_guard('wheel_cb', e)

    def _dr_pvd_cb(self, msg):
        if self._dr is None:
            return
        try:
            g = int(msg.gear_status)
            # 휠 속도는 부호가 없다 — 전후진은 기어로만 안다.
            self._dr_sign = 1 if g == GEAR_DRIVE else (-1 if g == GEAR_REVERSE
                                                       else 0)
            self._dr_steer = float(msg.steering_wheel)
        except Exception as e:
            self._dr_guard('pvd_cb', e)

    def _dr_fixq_cb(self, msg):
        self._dr_q = int(msg.data)

    def _dr_apply(self, x, y):
        """fix 콜백에서 호출. 발행할 (x, y) 를 돌려준다.

        DR 이 꺼져 있거나 실패하면 원시 GNSS 좌표를 그대로 돌려준다 —
        그 경우 발행 내용은 이 기능 도입 전과 완전히 동일하다.
        """
        if self._dr is None:
            return x, y
        # 헤딩 두절 검사는 DR 바깥에서 한다 — DeadReckoner 는 psi 를 인자로
        # 받으므로 '값이 안 바뀐 것'과 '입력이 끊긴 것'을 구분할 수 없다.
        now = rospy.Time.now()
        if self._hdg_t is None or \
                (now - self._hdg_t).to_sec() > self._dr_hdg_timeout:
            age = -1.0 if self._hdg_t is None else (now - self._hdg_t).to_sec()
            try:
                with self._dr_lock:
                    if self._dr.mode in (wl.DR_ACTIVE, wl.DR_REJOIN):
                        rospy.logerr('[dr] ★ 헤딩 두절 %.2f s — DR 중단', age)
                    self._dr.invalidate(now.to_sec(), f'헤딩 두절 {age:.2f}s')
            except Exception as e:
                self._dr_guard('invalidate', e)
        try:
            with self._dr_lock:
                px, py, src = self._dr.update_fix(
                    rospy.Time.now().to_sec(), x, y, self._dr_q)
                el, dist, jump, gate, div = self._dr.status()
                mode = self._dr.mode
                why = self._dr.fail_reason
        except Exception as e:
            self._dr_guard('update_fix', e)
            return x, y

        try:
            self._pub_src.publish(UInt8(data=int(src)))
            m = Float32MultiArray()
            m.layout.dim = [MultiArrayDimension(
                label='elapsed_s,dist_m,jump_m,gate_ok,diverge_m',
                size=5, stride=5)]
            m.data = [float(el), float(dist), float(jump), float(gate),
                      float(div)]
            self._pub_drst.publish(m)
        except Exception as e:
            self._dr_guard('publish', e)

        if mode != self._dr_mode_last:
            if mode == wl.DR_ACTIVE:
                rospy.logwarn('[dr] ★ 추측항법 진입 (fix_quality=%d) — '
                              '위치를 휠 오도메트리로 전파한다', self._dr_q)
            elif mode == wl.DR_REJOIN:
                rospy.logwarn('[dr] Fixed 복귀 — 점프 %.2f m 를 %.2f m/s 로 '
                              '수렴시킨다 (DR %.1f s / %.1f m)',
                              jump, self._dr.rejoin_rate, el, dist)
            elif mode == wl.DR_FAILED:
                rospy.logerr('[dr] ★ 추측항법 중단 — %s '
                             '(gate_ok=%d 점프 %.2f m · DR %.1f s / %.1f m). '
                             '소비자는 제동해야 한다',
                             why or '복귀 점프 과대', int(gate), jump, el, dist)
            elif mode == wl.DR_GNSS and self._dr_mode_last is not None:
                rospy.loginfo('[dr] 정상 복귀 (마지막 점프 %.2f m, 누적 진입 %d회)',
                              jump, self._dr.n_enter)
            self._dr_mode_last = mode
        self._dr_src_last = src
        return px, py

    def _psi_map(self):
        """pose quaternion 과 동일한 map 프레임 yaw (ENU, CCW from East)."""
        return -(self._yaw + self._hdg_offset) + math.pi / 2.0

    def _sh_guard(self, where, exc):
        self._shadow_fail += 1
        rospy.logwarn_throttle(10.0, f"[dr_shadow] {where} 예외: {exc}")
        if self._shadow_fail >= 20:
            rospy.logerr("[dr_shadow] 예외 20회 — 섀도우 DR 을 영구 비활성화한다 "
                         "(pose 출력은 영향 없음)")
            self._shadow = None

    def _sh_wheel_cb(self, msg):
        if self._shadow is None:
            return
        try:
            # 후륜만 쓴다 — 전륜은 조향되어 차체 종방향 속도와 다르다.
            v = 0.5 * (msg.wheel_spd_rl + msg.wheel_spd_rr) / 3.6   # km/h → m/s
            with self._sh_lock:
                self._sh_v = v
                self._shadow.integrate(time.time(), v, self._psi_map())
        except Exception as e:
            self._sh_guard('wheel_cb', e)

    def _sh_pvd_cb(self, msg):
        if self._shadow is None:
            return
        try:
            self._sh_gear_ok = (int(msg.gear_status) == GEAR_DRIVE)
        except Exception as e:
            self._sh_guard('pvd_cb', e)

    def _sh_fixq_cb(self, msg):
        self._sh_q = int(msg.data)

    def _sh_push(self, x, y):
        """_fix_cb 에서 호출. pose 발행 뒤에, 예외 격리해서."""
        if self._shadow is None:
            return
        try:
            with self._sh_lock:
                self._shadow.push_fix(time.time(), x, y, self._sh_q,
                                      self._sh_gear_ok, self._psi_map())
        except Exception as e:
            self._sh_guard('push_fix', e)

    def _sh_eval_cb(self, _evt):
        if self._shadow is None:
            return
        try:
            with self._sh_lock:
                rows = self._shadow.evaluate()
            now = time.time()
            for r in rows:
                self._sh_acc[r['lookback']].append((r['err_cross'], r['err_along'],
                                                    r['scale'], r['dpsi_deg']))
                if self._sh_csv:
                    self._sh_csv.write(
                        f"{now:.3f},{r['lookback']:g},{r['elapsed']:.3f},"
                        f"{r['err_total']:.4f},{r['err_cross']:+.4f},{r['err_along']:+.4f},"
                        f"{r['odo']:.3f},{r['gnss']:.3f},{r['scale']:.5f},"
                        f"{r['mean_speed']:.3f},{r['dpsi_deg']:.2f},"
                        f"{r['gnss_gap']}\n")
            if rows and self._sh_csv:
                self._sh_csv.flush()
            if rows:
                pr = rows[len(rows) // 2]
                m = Float32MultiArray()
                m.layout.dim = [MultiArrayDimension(
                    label='lookback_s,elapsed_s,err_total,err_cross,err_along,scale',
                    size=6, stride=6)]
                m.data = [pr['lookback'], pr['elapsed'], pr['err_total'],
                          pr['err_cross'], pr['err_along'], pr['scale']]
                self._pub_shadow.publish(m)
            if now - self._sh_last_report >= self._sh_report_s:
                self._sh_last_report = now
                self._sh_report()
        except Exception as e:
            self._sh_guard('eval', e)

    def _sh_report(self):
        if not self._sh_acc:
            rospy.loginfo("[dr_shadow] 아직 유효 표본이 없다 "
                          "(양 끝 Fixed + DRIVE + 이동 중 조건)")
            return
        def pct(v, q):
            if not v:
                return float('nan')
            v = sorted(v)
            return v[min(len(v) - 1, int(q * len(v)))]
        lines = ["[dr_shadow] 누적 요약  (횡=CTE 상당, 종=거리 상당)",
                 "  lookback     n   |횡|중앙   |횡|95%   |종|중앙   |종|95%   scale중앙   Δψ중앙"]
        for lb in sorted(self._sh_acc):
            a = self._sh_acc[lb]
            cx = [abs(r[0]) for r in a]; al = [abs(r[1]) for r in a]
            sc = [r[2] for r in a if r[2] == r[2]]   # NaN(오염) 제외
            dp = [r[3] for r in a]
            lines.append(
                f"  {lb:6.1f}s {len(a):6d}  {pct(cx,0.5)*100:7.1f}cm {pct(cx,0.95)*100:7.1f}cm"
                f"  {pct(al,0.5)*100:7.1f}cm {pct(al,0.95)*100:7.1f}cm"
                f"   {pct(sc,0.5):8.4f}  {pct(dp,0.5):6.1f}°")
        rospy.loginfo('\n'.join(lines))

    def _fix_cb(self, msg: NavSatFix):
        if msg.status.status < 0:
            return
        self._lat = msg.latitude
        self._lon = msg.longitude
        self._has_fix = True
        xy = self._publish(msg.header.stamp)
        # ★ pose 발행이 끝난 뒤에만, 예외를 격리해서 호출한다.
        #   섀도우 DR 은 어떤 경우에도 pose 출력에 영향을 줄 수 없다.
        if xy is not None:
            self._sh_push(xy[0], xy[1])

    def _heading_cb(self, msg: QuaternionStamped):
        yaw = _quat_to_yaw(msg.quaternion)
        if math.isfinite(yaw):
            self._yaw = yaw
            # ★ 유한한 값이 실제로 들어온 시각만 기록한다. 2026-08-24 에
            #   $GNHDT 필드가 비어 NaN 이 들어온 사고가 있었는데, 위 검사가
            #   그것을 걸러내는 대신 self._yaw 를 마지막 값에 얼어붙게
            #   만든다. DR 은 그 차이를 알 수 없으므로 여기서 알려준다.
            self._hdg_t = rospy.Time.now()

    def _publish(self, stamp):
        """pose·TF·마커를 발행하고 **원시 GNSS** (x, y) 를 돌려준다.

        ★ 반환값은 섀도우 DR 이 채점 기준으로 쓰는 참값이므로, DR 이 pose 를
          대체하는 중에도 반드시 원시 GNSS 좌표여야 한다. DR 위치를 되돌리면
          섀도우가 자기 예측을 자기 참값과 비교하게 되어 오차가 0 으로
          찌그러진다.
        ★ dr_enabled=false 이면 발행 내용은 이 기능 도입 전과 완전히 동일하다."""
        if not self._has_fix:
            return None

        # GPS(WGS84) → 로컬 TM 좌표 (meters)
        # Transformer with EPSG:4326: input = (lat, lon)
        x, y = self._transformer.transform(self._lat, self._lon)

        if self._apply_rot:
            x, y = (x * self._cos_r - y * self._sin_r,
                    x * self._sin_r + y * self._cos_r)

        x += self._offset_x
        y += self._offset_y

        # ★ RTK 열화 구간에서는 여기서 위치가 추측항법 값으로 대체된다.
        #   pose 의 '의미'가 바뀌는 유일한 지점이라 판정을 여기 모았다.
        #   헤딩은 대체하지 않는다 — 열화 중에도 듀얼안테나 헤딩은 유효하다.
        xp, yp = self._dr_apply(x, y)

        # GPS 헤딩(CW from North) → ROS ENU yaw(CCW from East)
        quat = _yaw_to_quat(-(self._yaw + self._hdg_offset) + math.pi / 2.0)

        # PoseStamped
        ps = PoseStamped()
        ps.header.stamp    = stamp
        ps.header.frame_id = self.map_frame
        ps.pose.position   = Point(x=xp, y=yp, z=0.0)
        ps.pose.orientation = quat
        self._pub.publish(ps)

        # TF: map → base_footprint
        tf_msg = TransformStamped()
        tf_msg.header.stamp    = stamp
        tf_msg.header.frame_id = self.map_frame
        tf_msg.child_frame_id  = self.base_frame
        tf_msg.transform.translation.x = xp
        tf_msg.transform.translation.y = yp
        tf_msg.transform.translation.z = 0.0
        tf_msg.transform.rotation = quat
        self._tf_broadcaster.sendTransform(tf_msg)

        # 차량 헤딩 화살표 마커 (굵고 짧게)
        m = Marker()
        m.header.stamp    = stamp
        m.header.frame_id = self.map_frame
        m.ns     = 'vehicle_heading'
        m.id     = 0
        m.type   = Marker.ARROW
        m.action = Marker.ADD
        m.pose.position    = Point(x=xp, y=yp, z=0.3)
        m.pose.orientation = quat
        m.scale.x = 2.0   # 화살표 길이 (m)
        m.scale.y = 1.5   # 화살표 두께 (m)
        m.scale.z = 1.5   # 화살촉 높이 (m)
        m.color   = ColorRGBA(0.1, 0.9, 0.3, 0.95)
        m.lifetime = rospy.Duration(0.5)
        self._pub_marker.publish(m)

        return (x, y)


# ══════════════════════════════════════════════════════════════════════
#  셀프테스트 — DRShadow 는 ROS 무관이라 roscore 없이 검증할 수 있다.
#    python3 localization_node.py --selftest
# ══════════════════════════════════════════════════════════════════════

def _sim(sh, dur, v_true=1.0, scale_err=1.0, psi_bias_deg=0.0, omega=0.0,
         dt_int=0.02, fix_every=2, gear_bad_window=None, q_fn=None):
    """합성 주행. 참 궤적을 push_fix 로, 계측치를 integrate 로 넣는다.

    scale_err   : 휠속 계측이 참값의 몇 배인가 (1.02 = 2% 과대)
    psi_bias_deg: 헤딩 계측 편의
    omega       : 참 yaw rate [rad/s]
    """
    t = 1000.0
    x = y = 0.0
    psi = 0.0
    n = int(dur / dt_int)
    bias = math.radians(psi_bias_deg)
    for i in range(n + 1):
        # 계측치 주입 (DR 이 보는 값)
        sh.integrate(t, v_true * scale_err, psi + bias)
        # 참 궤적 적분
        if i > 0:
            x += v_true * math.cos(psi) * dt_int
            y += v_true * math.sin(psi) * dt_int
            psi = _wrap(psi + omega * dt_int)
        if i % fix_every == 0:
            gear_ok = True
            if gear_bad_window and gear_bad_window[0] <= (t - 1000.0) <= gear_bad_window[1]:
                gear_ok = False
            q = 4 if q_fn is None else q_fn(t - 1000.0)
            sh.push_fix(t, x, y, q, gear_ok, psi + bias)
        t += dt_int
    return sh.evaluate()


def _selftest():
    ok = fail = 0

    def chk(name, cond, detail=''):
        nonlocal ok, fail
        if cond:
            ok += 1
            print(f"  ✔ {name}")
        else:
            fail += 1
            print(f"  ✘ {name}   {detail}")

    def pick(rows, lb):
        for r in rows:
            if abs(r['lookback'] - lb) < 1e-9:
                return r
        return None

    print("── DRShadow 셀프테스트 ──────────────────────────────────────")

    # 1. 완벽한 계측 → 오차 ~0
    rows = _sim(DRShadow([5.0, 10.0]), 15.0)
    r = pick(rows, 10.0)
    chk('완벽 계측 10 s 오차 < 1 cm', r is not None and r['err_total'] < 0.01,
        f"{r and r['err_total']}")
    chk('완벽 계측 scale ≈ 1', r is not None and abs(r['scale'] - 1.0) < 0.01,
        f"{r and r['scale']}")

    # 2. 휠 스케일 2% 과대 → 종방향 +2%, 횡 ~0
    rows = _sim(DRShadow([10.0]), 15.0, scale_err=1.02)
    r = pick(rows, 10.0)
    exp = 0.02 * 10.0 * 1.0                      # 10 s × 1 m/s × 2%
    chk('스케일 2% → 종방향 오차 ≈ +20 cm',
        r is not None and abs(r['err_along'] - exp) < 0.02, f"{r and r['err_along']}")
    chk('스케일 2% → 횡오차 ≈ 0',
        r is not None and abs(r['err_cross']) < 0.01, f"{r and r['err_cross']}")
    chk('스케일 추정 ≈ 1/1.02 = 0.9804',
        r is not None and abs(r['scale'] - 1.0 / 1.02) < 0.005, f"{r and r['scale']}")

    # 3. 헤딩 편의 1° → 횡오차 = 거리 × sin(1°), 좌(+)
    rows = _sim(DRShadow([10.0]), 15.0, psi_bias_deg=1.0)
    r = pick(rows, 10.0)
    exp = 10.0 * math.sin(math.radians(1.0))     # ≈ 17.5 cm
    chk('헤딩 +1° → 횡오차 ≈ +17.5 cm',
        r is not None and abs(r['err_cross'] - exp) < 0.03, f"{r and r['err_cross']}")
    chk('헤딩 편의는 종방향에 거의 영향 없음',
        r is not None and abs(r['err_along']) < 0.02, f"{r and r['err_along']}")

    # 4. 헤딩 오차가 시간에 비례해 커진다 (유계가 아님을 확인)
    rows = _sim(DRShadow([5.0, 10.0, 20.0]), 25.0, psi_bias_deg=1.0)
    a, b, c = pick(rows, 5.0), pick(rows, 10.0), pick(rows, 20.0)
    chk('횡오차가 경과시간에 비례',
        None not in (a, b, c) and a['err_cross'] < b['err_cross'] < c['err_cross'],
        f"{a and a['err_cross']}, {b and b['err_cross']}, {c and c['err_cross']}")

    # 5. 기어 게이트 — 구간에 비-DRIVE 가 섞이면 배제
    rows = _sim(DRShadow([10.0]), 15.0, gear_bad_window=(6.0, 7.0))
    chk('구간에 비-DRIVE 섞이면 표본 배제', pick(rows, 10.0) is None,
        f"{len(rows)} rows")

    # 6. 품질 게이트 — 시작점이 Fixed 아니면 배제
    rows = _sim(DRShadow([10.0]), 15.0,
                q_fn=lambda el: 5 if 4.5 < el < 5.5 else 4)
    chk('시작점 비-Fixed 면 배제', pick(rows, 10.0) is None, f"{len(rows)} rows")

    # 7. 정차 → 정보 없음, 배제
    rows = _sim(DRShadow([10.0], min_speed=0.5), 15.0, v_true=0.0)
    chk('정차 구간 배제', len(rows) == 0, f"{len(rows)} rows")

    # 8. 창 길이 불일치 → 배제 (데이터가 3 s 뿐인데 20 s 요구)
    rows = _sim(DRShadow([20.0]), 3.0)
    chk('창 길이 부족 시 배제', len(rows) == 0, f"{len(rows)} rows")

    # 9. 선회 → Δψ 누적이 잡힌다
    om = math.radians(10.0)                       # 10 °/s
    rows = _sim(DRShadow([10.0]), 15.0, omega=om)
    r = pick(rows, 10.0)
    chk('선회 시 Δψ ≈ 100° 누적',
        r is not None and abs(r['dpsi_deg'] - 100.0) < 8.0, f"{r and r['dpsi_deg']}")

    # 10. 선회 + 완벽 계측 → 오차 여전히 작다 (헤딩을 적분하지 않으므로)
    chk('선회에서도 완벽 계측이면 오차 < 5 cm',
        r is not None and r['err_total'] < 0.05, f"{r and r['err_total']}")

    # 11. k_wheel 로 스케일을 보정하면 오차가 사라진다
    rows = _sim(DRShadow([10.0], k_wheel=1.0 / 1.02), 15.0, scale_err=1.02)
    r = pick(rows, 10.0)
    chk('k_wheel 보정 시 종방향 오차 < 2 cm',
        r is not None and abs(r['err_along']) < 0.02, f"{r and r['err_along']}")

    # 12. 버퍼가 horizon 밖을 버린다
    sh = DRShadow([5.0])
    _sim(sh, 60.0)
    chk('버퍼가 horizon(10 s) 내로 유지',
        len(sh._buf) > 0 and (sh._buf[-1].t - sh._buf[0].t) <= sh.horizon + 0.2,
        f"span={sh._buf[-1].t - sh._buf[0].t:.1f}s horizon={sh.horizon}")

    # 13. 창 중간의 열화 → 표본은 살리고 scale 만 무효화한다
    #     (오차는 양 끝 위치만 쓰므로 유효하다. 2026-08-20 실측에서 이 구분이
    #      없어 lookback 20 s 표본의 54.5% 가 오염됐다)
    rows = _sim(DRShadow([10.0]), 15.0, scale_err=1.02,
                q_fn=lambda el: 5 if 8.0 < el < 9.0 else 4)
    r = pick(rows, 10.0)
    chk('창 중간 열화 → 표본은 살아남는다', r is not None, f"{len(rows)} rows")
    chk('창 중간 열화 → gnss_gap = 1', r is not None and r['gnss_gap'] == 1,
        f"{r and r.get('gnss_gap')}")
    chk('창 중간 열화 → scale 은 NaN (오염 방지)',
        r is not None and r['scale'] != r['scale'], f"{r and r['scale']}")
    chk('창 중간 열화에도 종방향 오차는 유효 (+2%)',
        r is not None and abs(r['err_along'] - 0.02 * 10.0) < 0.03,
        f"{r and r['err_along']}")

    # 깨끗한 창은 gnss_gap = 0 이고 scale 이 나온다
    r2 = pick(_sim(DRShadow([10.0]), 15.0, scale_err=1.02), 10.0)
    chk('깨끗한 창 → gnss_gap = 0 이고 scale 유효',
        r2 is not None and r2['gnss_gap'] == 0 and r2['scale'] == r2['scale'],
        f"{r2 and (r2.get('gnss_gap'), r2['scale'])}")

    # 14. 중복 방지 — 새 fix 없이 재평가하면 표본이 안 나온다
    sh = DRShadow([5.0])
    r1 = _sim(sh, 10.0)
    r2 = sh.evaluate()
    r3 = sh.evaluate()
    chk('첫 평가는 표본을 낸다', len(r1) > 0, f"{len(r1)}")
    chk('새 fix 없이 재평가 → 표본 0 (중복 방지)',
        len(r2) == 0 and len(r3) == 0, f"{len(r2)}, {len(r3)}")
    # 새 fix 가 들어오면 다시 표본이 나온다
    last = sh._buf[-1]
    sh.integrate(last.t + 0.02, 1.0, 0.0)
    sh.push_fix(last.t + 0.04, last.x + 0.04, last.y, 4, True, 0.0)
    chk('새 fix 후에는 다시 표본이 나온다', len(sh.evaluate()) > 0)

    # 15. 각도 wrap
    chk('_wrap(370°) == 10°', abs(math.degrees(_wrap(math.radians(370))) - 10) < 1e-6)
    chk('_wrap(-190°) == 170°', abs(math.degrees(_wrap(math.radians(-190))) - 170) < 1e-6)

    print(f"\n  결과: {ok}/{ok + fail} 통과")
    return 0 if fail == 0 else 1


if __name__ == "__main__":
    if '--selftest' in sys.argv:
        sys.exit(_selftest())
    try:
        LocalizationNode()
        rospy.spin()
    except rospy.ROSInterruptException:
        pass
