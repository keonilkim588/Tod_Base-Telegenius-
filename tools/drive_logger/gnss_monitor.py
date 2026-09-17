#!/usr/bin/env python3
"""
drive_logger/gnss_monitor — 장거리 주행용 GNSS·RTK·토픽 상태 기록기

풀스택과 **나란히** 띄우는 관측 전용 노드다. 아무것도 발행하지 않고,
어떤 시리얼 포트도 열지 않는다 (수신기는 드라이버가 단독 점유한다).

남기는 파일 (모두 --out 디렉터리 안):

  gnss.csv     GNSS·RTK 표본. 기본 5 Hz 로 솎아 기록한다.
               bag 에 원본 21 Hz 가 그대로 들어가므로 이쪽은 사람이 읽고
               바로 플롯하는 용도다.

  topics.csv   토픽 건전성 스냅샷. 10 s 마다 토픽별 누적 수신·구간 Hz·
               마지막 수신 후 경과를 한 줄씩 남긴다.

  events.log   변화만 남긴다. fix 품질 전이, 보정 노후화, 토픽 두절/복귀,
               자율주행 상태 전이, 제어권 전환. 주행 후 여기부터 본다.

  session.txt  시작 시점 메타 — 노드 목록, 토픽 목록, 디스크, git rev.

토픽 건전성은 AnyMsg 로 구독한다. 역직렬화를 하지 않으므로 메시지 정의를
몰라도 되고 CPU 도 거의 쓰지 않는다.
"""

import argparse
import csv
import os
import subprocess
import sys
import time
from collections import defaultdict

import rospy
from rospy import AnyMsg

# GNSS 계열만 실제 타입으로 받는다 — 값을 꺼내 써야 하므로.
from sensor_msgs.msg import NavSatFix
from std_msgs.msg import Bool, Float32MultiArray, String, UInt8
from geometry_msgs.msg import QuaternionStamped

# NMEA GGA quality indicator
FIX_QUALITY = {
    0: 'invalid',
    1: 'SPS',
    2: 'DGPS',
    3: 'PPS',
    4: 'RTK-fixed',
    5: 'RTK-float',
    6: 'dead-reckoning',
}

# 이 토픽들은 기록하지 않는다 (대역폭이 다른 전부를 합친 것의 수백 배다).
DEFAULT_EXCLUDE = ('/v4l/camera/image_raw',)


def qmsg_to_yaw_deg(q):
    """쿼터니언 → 방위각 [deg, 0~360). tf 의존을 피하려고 직접 푼다."""
    import math
    siny = 2.0 * (q.w * q.z + q.x * q.y)
    cosy = 1.0 - 2.0 * (q.y * q.y + q.z * q.z)
    deg = math.degrees(math.atan2(siny, cosy))
    return deg % 360.0


class DriveLogger:
    def __init__(self, args):
        self.args = args
        self.out = args.out
        os.makedirs(self.out, exist_ok=True)

        self.t0 = time.time()
        self.ev = open(os.path.join(self.out, 'events.log'), 'a', buffering=1)

        # ── GNSS 최신값 ──────────────────────────────────────────────
        self.fix = None            # NavSatFix
        self.fix_t = None
        self.diag = None           # [quality, sats, hdop, age_s, base_id]
        self.quality = None
        self.heading_deg = None
        self.speed_mps = None

        # 전이 감지용 이전값
        self._prev_quality = None
        self._prev_age_bad = False
        self._prev_auto_state = None
        self._prev_auth = None
        self._prev_link = None

        # ── 토픽 건전성 ──────────────────────────────────────────────
        self.count = defaultdict(int)       # 누적
        self.count_win = defaultdict(int)   # 구간
        self.last_rx = {}                   # 마지막 수신 시각 (wall)
        self.peak_hz = defaultdict(float)   # 지금까지 관측한 최대 구간 Hz
        self.dead = set()                   # 현재 두절로 판정된 토픽
        self.subs = []

        self._open_csvs()
        self._write_session()
        self._subscribe_gnss()
        self._subscribe_all()

        self.event('logger', '기록 시작 — out=%s' % self.out)

        rospy.Timer(rospy.Duration(1.0 / max(args.gnss_hz, 0.1)), self._tick_gnss)
        rospy.Timer(rospy.Duration(args.health_period), self._tick_health)
        rospy.Timer(rospy.Duration(30.0), self._tick_disk)

    # ══════════════════════════════════════════════════════════════════
    def event(self, tag, msg):
        line = '%s  %8.1fs  [%s] %s' % (
            time.strftime('%Y-%m-%d %H:%M:%S'), time.time() - self.t0, tag, msg)
        self.ev.write(line + '\n')
        rospy.loginfo('[drive_logger] %s', msg)

    def _open_csvs(self):
        self.f_gnss = open(os.path.join(self.out, 'gnss.csv'), 'a',
                           newline='', buffering=1)
        self.w_gnss = csv.writer(self.f_gnss)
        if self.f_gnss.tell() == 0:
            self.w_gnss.writerow([
                'wall_time', 'elapsed_s', 'ros_time',
                'lat', 'lon', 'alt',
                'quality', 'quality_name', 'sats', 'hdop',
                'corr_age_s', 'base_id',
                'heading_deg', 'speed_mps',
                'cov_xx', 'cov_yy', 'cov_type', 'fix_age_s',
            ])

        self.f_top = open(os.path.join(self.out, 'topics.csv'), 'a',
                          newline='', buffering=1)
        self.w_top = csv.writer(self.f_top)
        if self.f_top.tell() == 0:
            self.w_top.writerow(['wall_time', 'elapsed_s', 'topic', 'total',
                                 'hz_window', 'hz_peak', 'age_s', 'state'])

    def _write_session(self):
        def run(cmd):
            try:
                return subprocess.check_output(cmd, shell=True,
                                               stderr=subprocess.STDOUT,
                                               timeout=20).decode('utf-8', 'replace')
            except Exception as e:
                return '(실패: %s)\n' % e

        p = os.path.join(self.out, 'session.txt')
        with open(p, 'w') as f:
            f.write('시작       : %s\n' % time.strftime('%Y-%m-%d %H:%M:%S'))
            f.write('ROS_MASTER : %s\n' % os.environ.get('ROS_MASTER_URI', '?'))
            f.write('출력       : %s\n' % self.out)
            f.write('GNSS 샘플  : %.1f Hz\n' % self.args.gnss_hz)
            f.write('건전성 주기: %.0f s\n\n' % self.args.health_period)
            f.write('── git ──────────────────────────────\n')
            f.write(run('cd /home/nvidia/tod_kona_ws && git rev-parse --short HEAD '
                        '&& git status --porcelain | head -40'))
            f.write('\n── 디스크 ───────────────────────────\n')
            f.write(run('df -h /home/nvidia'))
            f.write('\n── 노드 ─────────────────────────────\n')
            f.write(run('rosnode list'))
            f.write('\n── 토픽 ─────────────────────────────\n')
            f.write(run('rostopic list'))

    # ══════════════════════════════════════════════════════════════════
    def _subscribe_gnss(self):
        ns = self.args.gnss_ns
        rospy.Subscriber(ns + '/fix', NavSatFix, self._cb_fix, queue_size=5)
        rospy.Subscriber(ns + '/fix_diag', Float32MultiArray,
                         self._cb_diag, queue_size=5)
        rospy.Subscriber(ns + '/fix_quality', UInt8, self._cb_quality, queue_size=5)
        rospy.Subscriber(ns + '/heading', QuaternionStamped,
                         self._cb_heading, queue_size=5)

        # 값이 아니라 "상태가 바뀌었다" 를 남기려고 구독하는 것들
        rospy.Subscriber('/autonomous/follower_state', String,
                         self._cb_auto_state, queue_size=5)
        rospy.Subscriber('/autonomous/status', String,
                         self._cb_authority, queue_size=5)
        rospy.Subscriber('/tod/operator_link_ok', Bool,
                         self._cb_link, queue_size=5)

        # 속도는 probe 에서 — tod_msgs 가 없으면 조용히 건너뛴다
        try:
            from tod_msgs.msg import ProbeVehicleData
            rospy.Subscriber(ns + '/probe_vehicle_data', ProbeVehicleData,
                             self._cb_probe, queue_size=5)
        except Exception as e:
            rospy.logwarn('[drive_logger] probe 구독 생략: %s', e)

    def _cb_fix(self, m):
        self.fix = m
        self.fix_t = time.time()

    def _cb_diag(self, m):
        if len(m.data) >= 5:
            self.diag = list(m.data)
            self._check_corr_age(float(m.data[3]))

    def _cb_quality(self, m):
        q = int(m.data)
        self.quality = q
        if q != self._prev_quality:
            self.event('fix', 'fix 품질 %s → %s (%d)' % (
                FIX_QUALITY.get(self._prev_quality, self._prev_quality),
                FIX_QUALITY.get(q, '?'), q))
            self._prev_quality = q

    def _cb_heading(self, m):
        self.heading_deg = qmsg_to_yaw_deg(m.quaternion)

    def _cb_probe(self, m):
        v = getattr(m, 'velocity', None)
        if v is not None:
            self.speed_mps = float(v) / 3.6   # ProbeVehicleData.velocity 는 km/h

    def _cb_auto_state(self, m):
        if m.data != self._prev_auto_state:
            self.event('follower', '상태 %s → %s'
                       % (self._prev_auto_state, m.data))
            self._prev_auto_state = m.data

    def _cb_authority(self, m):
        if m.data != self._prev_auth:
            self.event('authority', '제어권 %s → %s' % (self._prev_auth, m.data))
            self._prev_auth = m.data

    def _cb_link(self, m):
        if m.data != self._prev_link:
            self.event('link', '오퍼레이터 링크 %s'
                       % ('연결' if m.data else '두절'))
            self._prev_link = m.data

    def _check_corr_age(self, age):
        """RTK 보정 노후화. 보정 자체는 수신기 링크로 들어오므로 ROS 에서
        볼 수 있는 유일한 건강 지표가 이 age 다."""
        bad = age > self.args.corr_age_warn
        if bad and not self._prev_age_bad:
            self.event('rtk', '보정 노후 — age=%.1fs (임계 %.1f)'
                       % (age, self.args.corr_age_warn))
        elif self._prev_age_bad and not bad:
            self.event('rtk', '보정 복구 — age=%.1fs' % age)
        self._prev_age_bad = bad

    # ══════════════════════════════════════════════════════════════════
    def _subscribe_all(self):
        """모든 토픽을 AnyMsg 로 구독해 수신만 센다 (역직렬화 없음)."""
        exclude = set(DEFAULT_EXCLUDE) | set(self.args.exclude or [])
        try:
            topics = [t for t, _ in rospy.get_published_topics()]
        except Exception as e:
            rospy.logerr('[drive_logger] 토픽 목록 조회 실패: %s', e)
            topics = []

        n = 0
        for t in sorted(topics):
            if t in exclude or t.startswith('/rosout'):
                continue
            try:
                self.subs.append(rospy.Subscriber(
                    t, AnyMsg, self._cb_any, callback_args=t, queue_size=1))
                self.last_rx[t] = None
                n += 1
            except Exception as e:
                rospy.logwarn('[drive_logger] %s 구독 실패: %s', t, e)
        self.event('logger', '건전성 감시 %d 토픽 (제외 %s)'
                   % (n, ', '.join(sorted(exclude)) or '없음'))

    def _cb_any(self, _msg, topic):
        self.count[topic] += 1
        self.count_win[topic] += 1
        self.last_rx[topic] = time.time()

    # ══════════════════════════════════════════════════════════════════
    def _tick_gnss(self, _e):
        if self.fix is None:
            return
        now = time.time()
        d = self.diag or [float('nan')] * 5
        cov = self.fix.position_covariance
        self.w_gnss.writerow([
            time.strftime('%Y-%m-%d %H:%M:%S'),
            round(now - self.t0, 2),
            '%.3f' % self.fix.header.stamp.to_sec(),
            '%.8f' % self.fix.latitude,
            '%.8f' % self.fix.longitude,
            '%.3f' % self.fix.altitude,
            '' if self.quality is None else self.quality,
            FIX_QUALITY.get(self.quality, '?'),
            '' if len(d) < 2 else int(d[1]),
            '' if len(d) < 3 else round(d[2], 3),
            '' if len(d) < 4 else round(d[3], 2),
            '' if len(d) < 5 else int(d[4]),
            '' if self.heading_deg is None else round(self.heading_deg, 3),
            '' if self.speed_mps is None else round(self.speed_mps, 3),
            round(cov[0], 5), round(cov[4], 5),
            self.fix.position_covariance_type,
            round(now - self.fix_t, 2) if self.fix_t else '',
        ])

    def _tick_health(self, _e):
        now = time.time()
        el = round(now - self.t0, 1)
        ts = time.strftime('%Y-%m-%d %H:%M:%S')
        period = max(self.args.health_period, 1e-6)

        for t in sorted(self.last_rx.keys()):
            last = self.last_rx[t]
            age = (now - last) if last else float('inf')
            hz = self.count_win[t] / period
            self.peak_hz[t] = max(self.peak_hz[t], hz)

            # ★ 주기 발행 토픽에만 두절을 판정한다. 래치·이벤트 토픽
            #   (engage_ready, handover_cancelable, status …)은 구독 직후
            #   한 번 오고 값이 바뀔 때만 오므로, 시간만 보면 전부 두절로
            #   잡힌다 — 실측에서 정상 상태의 engage_block/engage_ready 가
            #   그렇게 걸렸다. 한 번이라도 stream_min_hz 를 넘긴 적이 있는
            #   토픽만 "끊겼다" 고 말할 자격이 있다.
            streaming = self.peak_hz[t] >= self.args.stream_min_hz
            if age == float('inf'):
                state = 'never'
            elif not streaming:
                state = 'event'
            elif age > self.args.dead_after:
                state = 'dead'
            else:
                state = 'ok'

            # 두절/복귀는 events 로도 남긴다
            if state == 'dead' and t not in self.dead:
                self.dead.add(t)
                self.event('topic', '두절 %s (마지막 수신 %.1fs 전)' % (t, age))
            elif state == 'ok' and t in self.dead:
                self.dead.discard(t)
                self.event('topic', '복귀 %s' % t)

            self.w_top.writerow([ts, el, t, self.count[t],
                                 round(hz, 2), round(self.peak_hz[t], 2),
                                 '' if age == float('inf') else round(age, 2),
                                 state])
        self.count_win.clear()

    def _tick_disk(self, _e):
        try:
            st = os.statvfs(self.out)
            free_gb = st.f_bavail * st.f_frsize / 1e9
        except Exception:
            return
        if free_gb < self.args.min_free_gb:
            self.event('disk', '★ 여유 공간 %.1f GB — 임계 %.1f GB 미만. '
                               '기록을 중단할 것' % (free_gb, self.args.min_free_gb))

    def close(self):
        self.event('logger', '기록 종료 — 총 %.1f분, GNSS 표본 파일 %s'
                   % ((time.time() - self.t0) / 60.0,
                      os.path.join(self.out, 'gnss.csv')))
        for f in (self.f_gnss, self.f_top, self.ev):
            try:
                f.close()
            except Exception:
                pass


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--out', required=True, help='기록 디렉터리')
    ap.add_argument('--gnss-ns', default='/Vehicle/kona/interface')
    ap.add_argument('--gnss-hz', type=float, default=5.0,
                    help='gnss.csv 표본 주기 [Hz] (bag 에는 원본 전체가 들어간다)')
    ap.add_argument('--health-period', type=float, default=10.0,
                    help='topics.csv 스냅샷 주기 [s]')
    ap.add_argument('--dead-after', type=float, default=3.0,
                    help='이 시간 미수신이면 두절 판정 [s] (주기 발행 토픽만)')
    ap.add_argument('--stream-min-hz', type=float, default=1.0,
                    help='이 Hz 를 한 번이라도 넘긴 토픽만 두절 판정 대상 [Hz]')
    ap.add_argument('--corr-age-warn', type=float, default=5.0,
                    help='RTK 보정 age 경고 임계 [s]')
    ap.add_argument('--min-free-gb', type=float, default=20.0)
    ap.add_argument('--exclude', nargs='*', default=[])
    args, _ = ap.parse_known_args(rospy.myargv()[1:])

    rospy.init_node('drive_logger', anonymous=True, disable_signals=False)
    lg = DriveLogger(args)
    try:
        rospy.spin()
    finally:
        lg.close()


if __name__ == '__main__':
    sys.exit(main())
