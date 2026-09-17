#!/usr/bin/env python3
"""
waypoint_recorder_node — GNSS/RTK 주행 궤적을 녹화해 waypoint 경로로 저장

구독
  ~fix_topic          (sensor_msgs/NavSatFix)          위경도
  ~heading_topic      (geometry_msgs/QuaternionStamped) HDT 듀얼안테나 헤딩
  ~fix_quality_topic  (std_msgs/UInt8)                  4=RTK Fixed
  ~pvd_topic          (tod_msgs/ProbeVehicleData)       차량 속도
  /autonomous/record_cmd (std_msgs/String)              제어 명령

발행
  /autonomous/recording_status (std_msgs/String)  JSON, 1 Hz
  /autonomous/record_vis       (MarkerArray)      실시간 궤적, 1 Hz

명령 문법
  "start:<name>"          녹화 시작
  "stop"                  정지 + 후처리 + 저장
  "stop:<mode>"           모드를 지정해서 정지 (smooth|straight|raw)
  "cancel"                정지 + 버림
  "rebuild:<src>[,<dst>]" 기존 원본으로 현재 파라미터를 적용해 재생성
                          (다시 주행하지 않고 smooth/straight·창크기 비교 가능)

저장물
  routes/raw/<name>_<YYYYmmdd_HHMMSS>_raw.csv   원본 그대로 (가공 금지)
  routes/<name>.csv + routes/<name>.yaml        후처리 완성 경로
"""

import glob
import json
import math
import os
import re
import sys
from datetime import datetime

import numpy as np
import rospkg
import rospy
from geometry_msgs.msg import Point, QuaternionStamped
from pyproj import Transformer
from sensor_msgs.msg import NavSatFix
from std_msgs.msg import ColorRGBA, String, UInt8
from visualization_msgs.msg import Marker, MarkerArray

# waypoint_lib 임포트 (map_server_node.py 와 동일한 기존 패턴)
_SCRIPTS = os.path.join(rospkg.RosPack().get_path('tod_autonomous'), 'scripts')
if _SCRIPTS not in sys.path:
    sys.path.insert(0, _SCRIPTS)
import waypoint_lib as wl  # noqa: E402


_NAME_RE = re.compile(r'^[A-Za-z0-9_\-]{1,64}$')
_VIS_MAX_POINTS = 2000


class WaypointRecorderNode:

    def __init__(self):
        rospy.init_node('waypoint_recorder_node')

        # ── 파라미터 ────────────────────────────────────────────────
        # ★ 기본값 없음. 녹화한 경로의 x/y 는 이 문자열에 종속되고, 그대로
        #   YAML 에 박혀 주행 시 일치 검사를 받는다. 누락 시 옛 부지 원점으로
        #   대체되면 그 원점으로 굳은 경로가 만들어져 나중에 되돌릴 수 없다.
        #   값은 config/sites/<site>.yaml 에서만 온다.
        self.proj_string = rospy.get_param('~proj_string', '')
        if not self.proj_string:
            rospy.logfatal(
                '[recorder] proj_string 이 없다 — 기동 거부.\n'
                '  좌표계 원점은 config/sites/<site>.yaml 에서만 정의한다.\n'
                '  waypoint_autonomous.launch 로 띄우거나(site:= 인자),\n'
                '  단독 기동이라면 _proj_string:= 로 직접 넘겨라.')
            sys.exit(1)
        self.map_frame   = rospy.get_param('~map_frame', 'map')
        self.route_dir   = rospy.get_param(
            '~route_dir', os.path.join(
                rospkg.RosPack().get_path('tod_autonomous'), 'routes'))

        self.record_min_ds  = float(rospy.get_param('~record_min_ds', 0.2))
        self.sample_ds      = float(rospy.get_param('~sample_ds', 0.5))
        self.require_fixq   = int(rospy.get_param('~require_fix_quality', 4))
        self.mode           = rospy.get_param('~postprocess_mode', 'smooth')
        self.smooth_window  = int(rospy.get_param('~smooth_window', 11))
        self.v_target       = float(rospy.get_param('~v_target', 1.5))
        self.a_dec          = float(rospy.get_param('~a_dec', 1.0))
        self.trim_stat_s    = float(rospy.get_param('~trim_stationary_s', 2.0))
        # 시간간격 트림이 새는 경우(정차 중 GPS 지터가 record_min_ds 를 계속
        # 넘어 정상 간격으로 기록됨)를 잡는 속도 기반 트림. raw 의 speed_mps 사용.
        self.trim_speed     = float(rospy.get_param('~trim_speed_mps', 0.1))
        # 위 둘이 모두 새는 경우(GPS 속도가 1 km/h 단위로 양자화되어 제자리
        # 지터를 정상 주행으로 보고)를 잡는 역행 트림 구간 [m].
        self.trim_back      = float(rospy.get_param('~trim_backtrack_span_m', 5.0))
        self.overwrite      = bool(rospy.get_param('~overwrite', False))
        self.fix_timeout_s  = float(rospy.get_param('~fix_timeout_s', 1.0))

        fix_topic     = rospy.get_param('~fix_topic',
                                        '/Vehicle/kona/interface/fix')
        heading_topic = rospy.get_param('~heading_topic',
                                        '/Vehicle/kona/interface/heading')
        fixq_topic    = rospy.get_param('~fix_quality_topic',
                                        '/Vehicle/kona/interface/fix_quality')
        pvd_topic     = rospy.get_param('~pvd_topic',
                                        '/Vehicle/kona/interface/probe_vehicle_data')

        os.makedirs(os.path.join(self.route_dir, 'raw'), exist_ok=True)

        self._tf = Transformer.from_crs('EPSG:4326', self.proj_string,
                                        always_xy=False)   # 입력 순서 (lat, lon)

        # ── 상태 ────────────────────────────────────────────────────
        self._recording = False
        self._name      = ''
        self._rows      = []           # RAW_COLUMNS 순서
        self._t0        = None
        self._dist      = 0.0
        self._last_xy   = None
        self._low_q_cnt = 0
        self._last_msg  = ''
        self._msg_seq   = 0
        self._busy      = ''    # '' | 'saving' | 'correcting' — 진행 중 표시

        self._fixq       = 0
        self._speed_mps  = 0.0
        self._heading_deg = 0.0
        self._last_fix_t = None

        # ── 통신 ────────────────────────────────────────────────────
        self._pub_status = rospy.Publisher('/autonomous/recording_status',
                                           String, queue_size=1, latch=True)
        self._pub_vis    = rospy.Publisher('/autonomous/record_vis',
                                           MarkerArray, queue_size=1)

        rospy.Subscriber(fix_topic,     NavSatFix,         self._cb_fix,     queue_size=20)
        rospy.Subscriber(heading_topic, QuaternionStamped, self._cb_heading, queue_size=5)
        rospy.Subscriber(fixq_topic,    UInt8,             self._cb_fixq,    queue_size=5)
        rospy.Subscriber('/autonomous/record_cmd', String, self._cb_cmd,     queue_size=5)
        self._sub_pvd = None
        try:
            from tod_msgs.msg import ProbeVehicleData
            self._sub_pvd = rospy.Subscriber(pvd_topic, ProbeVehicleData,
                                             self._cb_pvd, queue_size=5)
        except ImportError:
            rospy.logwarn('[recorder] tod_msgs 없음 — 속도 기록 비활성')

        rospy.Timer(rospy.Duration(1.0), self._cb_timer)

        rospy.loginfo('[recorder] 준비 완료')
        rospy.loginfo('[recorder]   route_dir = %s', self.route_dir)
        rospy.loginfo('[recorder]   fix       = %s', fix_topic)
        rospy.loginfo("[recorder] 시작: rostopic pub -1 /autonomous/record_cmd "
                      "std_msgs/String \"data: 'start:<name>'\"")
        self._publish_status()

    # ── 센서 콜백 ───────────────────────────────────────────────────
    def _cb_fixq(self, msg):
        self._fixq = int(msg.data)

    def _cb_heading(self, msg):
        q = msg.quaternion
        yaw = wl.quat_to_yaw(q.x, q.y, q.z, q.w)
        hdg = math.degrees(yaw) % 360.0
        self._heading_deg = hdg

    def _cb_pvd(self, msg):
        self._speed_mps = float(msg.velocity) / 3.6   # uint8 km/h

    def _cb_fix(self, msg: NavSatFix):
        self._last_fix_t = rospy.Time.now()
        if not self._recording:
            return
        if not (math.isfinite(msg.latitude) and math.isfinite(msg.longitude)):
            return

        x, y = self._tf.transform(msg.latitude, msg.longitude)

        if self._last_xy is not None:
            d = math.hypot(x - self._last_xy[0], y - self._last_xy[1])
            if d < self.record_min_ds:
                return                      # 정차 중 중복점 방지
            self._dist += d
        self._last_xy = (x, y)

        if self.require_fixq > 0 and self._fixq != self.require_fixq:
            self._low_q_cnt += 1

        self._rows.append([
            rospy.Time.now().to_sec(),
            float(msg.latitude), float(msg.longitude), float(msg.altitude),
            float(x), float(y),
            float(self._heading_deg), float(self._speed_mps), float(self._fixq),
        ])

    # ── 명령 처리 ───────────────────────────────────────────────────
    def _cb_cmd(self, msg: String):
        raw = (msg.data or '').strip()
        if not raw:
            return
        head, _, arg = raw.partition(':')
        head = head.strip().lower()
        arg = arg.strip()

        if head == 'start':
            self._start(arg)
        elif head == 'stop':
            self._stop(save=True, mode_override=arg or None)
        elif head == 'cancel':
            self._stop(save=False)
        elif head == 'rebuild':
            self._rebuild(arg)
        else:
            self._warn(f'알 수 없는 명령: "{raw}"')

    def _start(self, name: str):
        if self._recording:
            self._warn(f'이미 녹화 중: {self._name}')
            return
        if not _NAME_RE.match(name):
            self._warn(f'경로 이름이 올바르지 않음: "{name}" '
                       '(영문/숫자/_/- 만, 1~64자)')
            return

        csv_path = os.path.join(self.route_dir, f'{name}.csv')
        if os.path.isfile(csv_path) and not self.overwrite:
            self._warn(f'같은 이름의 경로가 이미 있음: {csv_path} '
                       '(overwrite:=true 로 덮어쓰기 가능)')
            return

        age = self._fix_age()
        if age is None or age > self.fix_timeout_s:
            self._warn(f'GPS 수신 없음 (age={age})')
            return
        if self.require_fixq > 0 and self._fixq != self.require_fixq:
            self._warn(f'RTK 품질 미달: fix_quality={self._fixq} '
                       f'(요구 {self.require_fixq}=Fixed)')
            return

        self._recording = True
        self._name      = name
        self._rows      = []
        self._t0        = rospy.Time.now()
        self._dist      = 0.0
        self._last_xy   = None
        self._low_q_cnt = 0
        self._last_msg  = ''
        rospy.loginfo('[recorder] ▶ 녹화 시작: %s', name)
        self._publish_status()

    def _stop(self, save: bool, mode_override=None):
        if not self._recording:
            self._warn('녹화 중이 아님')
            return

        self._recording = False
        name = self._name
        rows = self._rows
        elapsed = (rospy.Time.now() - self._t0).to_sec() if self._t0 else 0.0
        self._name = ''

        if not save:
            rospy.loginfo('[recorder] ■ 취소 — %d점 버림', len(rows))
            self._publish_status()
            return

        if len(rows) < 2:
            self._warn(f'점이 너무 적어 저장하지 않음: {len(rows)}개')
            self._publish_status()
            return

        try:
            self._save(name, rows, elapsed, mode_override)
        except Exception as e:      # noqa: BLE001 — 저장 실패로 노드가 죽으면 안 됨
            rospy.logerr('[recorder] 저장 실패: %s', e)
            self._set_msg(f'저장 실패: {e}')
        self._publish_status()

    # ── 재생성 ──────────────────────────────────────────────────────
    def _rebuild(self, arg: str):
        """기존 원본으로 현재 파라미터를 적용해 경로를 다시 만든다 (= 보정).

        같은 주행 데이터로 smooth/straight, 창 크기, 리샘플 간격을 바꿔가며
        비교하려고 매번 다시 주행할 필요가 없게 한다.

        명령 이름은 프로토콜 호환 때문에 rebuild 로 두고,
        사용자에게 보이는 문구만 '보정' 으로 쓴다."""
        if self._recording:
            self._warn('녹화 중에는 보정 불가')
            return

        parts = [p.strip() for p in (arg or '').split(',') if p.strip()]
        if not parts:
            self._warn('보정 인자 없음 — "rebuild:<원본이름>[,<출력이름>]"')
            return
        src = parts[0]
        dst = parts[1] if len(parts) > 1 else src
        if not _NAME_RE.match(src) or not _NAME_RE.match(dst):
            self._warn(f'이름 규칙 위반: {parts}')
            return

        pattern = os.path.join(self.route_dir, 'raw', f'{src}_*_raw.csv')
        cands = sorted(glob.glob(pattern))
        if not cands:
            self._warn(f'원본 없음: {src} — 녹화한 적이 없는 경로입니다')
            return
        raw_path = cands[-1]        # 타임스탬프 문자열이므로 정렬 = 시간순

        # 진행 중임을 먼저 알린다. 연산은 수십 ms 지만, 실패했을 때
        # "눌렀는데 아무 반응 없음" 으로 보이지 않으려면 시작도 보여야 한다.
        self._busy = 'correcting'
        self._set_msg(f'보정 중… ({src})')

        try:
            arr = np.loadtxt(raw_path, delimiter=',', skiprows=1, ndmin=2)
            if arr.ndim != 2 or arr.shape[1] != len(wl.RAW_COLUMNS):
                raise ValueError(f'원본 컬럼 수 불일치: {arr.shape}')

            rospy.loginfo('[recorder] ↻ 보정: %s → %s.csv',
                          os.path.basename(raw_path), dst)
            self._build_and_save(dst, arr, None, raw_path)
        except Exception as e:      # noqa: BLE001
            rospy.logerr('[recorder] 보정 실패: %s', e)
            self._busy = ''
            self._set_msg(f'보정 실패: {e}')
            return
        self._busy = ''
        self._publish_status()

    # ── 저장 ────────────────────────────────────────────────────────
    def _reload_pp_params(self, mode_override=None):
        """후처리 파라미터를 저장 직전에 다시 읽는다.

        노드 재시작 없이 rosparam set 만으로 설정을 바꿔볼 수 있게 한다."""
        before = (self.mode, self.smooth_window, self.sample_ds,
                  self.v_target, self.a_dec, self.trim_stat_s, self.trim_speed,
                  self.trim_back)

        self.sample_ds     = float(rospy.get_param('~sample_ds', self.sample_ds))
        self.smooth_window = int(rospy.get_param('~smooth_window', self.smooth_window))
        self.v_target      = float(rospy.get_param('~v_target', self.v_target))
        self.a_dec         = float(rospy.get_param('~a_dec', self.a_dec))
        self.trim_stat_s   = float(rospy.get_param('~trim_stationary_s',
                                                   self.trim_stat_s))
        self.trim_speed    = float(rospy.get_param('~trim_speed_mps',
                                                   self.trim_speed))
        self.trim_back     = float(rospy.get_param('~trim_backtrack_span_m',
                                                   self.trim_back))

        mode = mode_override or rospy.get_param('~postprocess_mode', self.mode)
        if mode in ('smooth', 'straight', 'raw'):
            self.mode = mode
        else:
            rospy.logwarn('[recorder] 알 수 없는 postprocess_mode "%s" — "%s" 유지',
                          mode, self.mode)

        after = (self.mode, self.smooth_window, self.sample_ds,
                 self.v_target, self.a_dec, self.trim_stat_s, self.trim_speed,
                 self.trim_back)
        if after != before:
            rospy.loginfo('[recorder] 후처리 파라미터 갱신: mode=%s window=%d '
                          'ds=%.2f v_target=%.2f a_dec=%.2f trim=%.1fs/%.2fmps/%.1fm', *after)

    def _save(self, name, rows, elapsed, mode_override=None):
        arr = np.array(rows, dtype=np.float64)
        stamp = datetime.now().strftime('%Y%m%d_%H%M%S')

        # ① 원본 그대로 (가공 금지 — 후처리 파라미터 재조정의 유일한 근거)
        raw_path = os.path.join(self.route_dir, 'raw', f'{name}_{stamp}_raw.csv')
        with open(raw_path, 'w') as f:
            f.write(','.join(wl.RAW_COLUMNS) + '\n')
            for r in arr:
                f.write('{:.6f},{:.9f},{:.9f},{:.3f},{:.4f},{:.4f},'
                        '{:.3f},{:.3f},{:.0f}\n'.format(*r))
        rospy.loginfo('[recorder] 원본 저장: %s (%d점)', raw_path, len(arr))

        self._build_and_save(name, arr, elapsed, raw_path, mode_override)

    def _build_and_save(self, name, arr, elapsed, raw_path,
                        mode_override=None):
        self._reload_pp_params(mode_override)

        # ② 후처리
        fixq_arr = arr[:, wl.RAW_IDX['fix_quality']]
        stats = {int(q): int(np.sum(fixq_arr == q)) for q in np.unique(fixq_arr)}
        route = wl.build_route(
            arr,
            name=name,
            proj_string=self.proj_string,
            ds=self.sample_ds,
            mode=self.mode,
            smooth_window=self.smooth_window,
            v_target=self.v_target,
            a_dec=self.a_dec,
            require_fix_quality=self.require_fixq,
            trim_stationary_s=self.trim_stat_s,
            trim_speed_mps=self.trim_speed,
            trim_backtrack_span_m=self.trim_back,
            is_loop=False,
            meta={
                'created':           datetime.now().isoformat(timespec='seconds'),
                'raw_source':        os.path.relpath(raw_path, self.route_dir),
                'record_min_ds':     self.record_min_ds,
                'record_duration_s': round(elapsed, 1) if elapsed is not None else None,
                'rebuilt':           elapsed is None,
                'fix_quality_stats': stats,
            },
        )

        # ③ 저장 + 검증
        csv_path = os.path.join(self.route_dir, f'{name}.csv')
        warns = route.validate(self.sample_ds)
        route.meta['warnings'] = warns
        route.save(csv_path)

        rospy.loginfo('[recorder] ■ 저장 완료: %s', csv_path)
        rospy.loginfo('[recorder]   점 %d개 · 거리 %.2f m · 평균간격 %.3f m%s',
                      len(route), route.length(), route.mean_ds(),
                      f' · {elapsed:.1f}초' if elapsed is not None else ' · (rebuild)')
        rospy.loginfo('[recorder]   mode=%s window=%d ds=%.2f v_target=%.2f',
                      self.mode, self.smooth_window, self.sample_ds, self.v_target)
        rospy.loginfo('[recorder]   fix_quality 분포: %s', stats)
        if warns:
            for w in warns:
                rospy.logwarn('[recorder]   ⚠ %s', w)
        else:
            rospy.loginfo('[recorder]   검증 경고 없음')
        # rebuild 는 elapsed 가 None. 사용자에겐 '보정'으로 보여준다.
        head = '보정 완료' if elapsed is None else '저장 완료'
        self._set_msg(
            f'{head}: {name} — {len(route)}점 / {route.length():.1f} m'
            + (f' / ⚠ 경고 {len(warns)}건' if warns else ' / 경고 없음'))

    # ── 주기 발행 ───────────────────────────────────────────────────
    def _cb_timer(self, _evt):
        self._publish_status()
        if self._recording:
            self._publish_vis()

    def _fix_age(self):
        if self._last_fix_t is None:
            return None
        return (rospy.Time.now() - self._last_fix_t).to_sec()

    def _publish_status(self):
        age = self._fix_age()
        st = {
            'state':    'RECORDING' if self._recording else 'IDLE',
            'name':     self._name,
            'n':        len(self._rows) if self._recording else 0,
            'dist':     round(self._dist, 2) if self._recording else 0.0,
            'fixq':     self._fixq,
            'low_q':    self._low_q_cnt if self._recording else 0,
            'elapsed':  round((rospy.Time.now() - self._t0).to_sec(), 1)
                        if (self._recording and self._t0) else 0.0,
            'fix_age':  round(age, 2) if age is not None else None,
            'msg':      self._last_msg,
            'msg_seq':  self._msg_seq,
            'busy':     self._busy,
        }
        self._pub_status.publish(String(data=json.dumps(st, ensure_ascii=False)))

    def _publish_vis(self):
        if len(self._rows) < 2:
            return
        step = max(1, len(self._rows) // _VIS_MAX_POINTS)
        pts = [Point(x=r[wl.RAW_IDX['x']], y=r[wl.RAW_IDX['y']], z=0.1)
               for r in self._rows[::step]]

        m = Marker()
        m.header.stamp    = rospy.Time.now()
        m.header.frame_id = self.map_frame
        m.ns      = 'record'
        m.id      = 0
        m.type    = Marker.LINE_STRIP
        m.action  = Marker.ADD
        m.scale.x = 0.15
        m.color   = ColorRGBA(1.0, 0.35, 0.0, 0.9)
        m.pose.orientation.w = 1.0
        m.lifetime = rospy.Duration(0)
        m.points  = pts

        ma = MarkerArray()
        ma.markers.append(m)
        self._pub_vis.publish(ma)

    def _set_msg(self, text: str):
        """상태 메시지 갱신 + 즉시 발행.

        seq 를 같이 올려서 패널이 '같은 내용의 새 이벤트'(예: 같은 경로를
        연속 보정)를 구분할 수 있게 한다. 1 Hz 타이머를 기다리지 않고
        바로 발행해야 버튼 누른 뒤 반응이 즉시 보인다."""
        self._msg_seq += 1
        self._last_msg = text
        self._publish_status()

    def _warn(self, text: str):
        rospy.logwarn('[recorder] %s', text)
        self._set_msg(text)


if __name__ == '__main__':
    try:
        WaypointRecorderNode()
        rospy.spin()
    except rospy.ROSInterruptException:
        pass
