#!/usr/bin/env python3
"""RTK 열화 계측 로거 (ROS 토픽 구독 버전) — 풀스택 가동 중 사용.

rtk_survey_serial.py 의 짝. 시리얼을 건드리지 않고 `/fix_diag` 를 구독하므로
**자율주행 스택이 떠 있는 상태에서 안전하게 돌릴 수 있다.** 시리얼 직접 tap 은
GPS 드라이버와 바이트를 경쟁해서 양쪽 다 깨진다 (2026-08-10 14:25 실제 발생).

출력 CSV 는 rtk_survey_serial.py 와 **컬럼이 완전히 동일**해서 같은 분석기를 쓴다.
→ 스택 없이 잰 2026-08-10 데이터와 직접 비교 가능.

  python3 rtk_survey_analyze.py <csv>

전제: `/fix_diag` 를 발행하는 nmea_fix_quality_driver.py 가 떠 있어야 한다.
      (구버전 드라이버가 실행 중이면 이 토픽이 없다 → 노드 재시작 필요)

sog 는 `/vel`(NMEA RMC 유래)을 우선 쓰고, 정차 중에는 RMC true_course 가 nan 이라
드라이버가 /vel 을 발행하지 않으므로 `probe_vehicle_data`(차량 CAN 속도)로 대체한다.
"""
import csv
import math
import os
import sys
import time

import rospy
from geometry_msgs.msg import QuaternionStamped, TwistStamped
from sensor_msgs.msg import NavSatFix
from std_msgs.msg import Float32MultiArray

QN = {0: 'invalid', 1: '단독GPS', 2: 'DGPS', 4: 'RTK-Fixed',
      5: 'RTK-Float', 6: '추정', 9: 'WAAS'}
HDR = ['wall', 'utc', 'q', 'sats', 'hdop', 'alt', 'age', 'baseid',
       'lat', 'lon', 'hdg', 'sog']
NS = '/Vehicle/kona/interface'


class RtkSurveyRos:
    def __init__(self, out_path, duration):
        self.duration = duration
        self.t0 = time.time()
        self.fp = open(out_path, 'w', buffering=1)
        self.w = csv.writer(self.fp)
        self.w.writerow(HDR)

        self.fix = None
        self.hdg = ''
        self.vel = None          # (시각, m/s)  /vel 유래
        self.pvd = None          # (시각, m/s)  차량 CAN 유래
        self.n = 0
        self.prev_q = None
        self.counts = {}
        self.max_age = 0.0
        self.baseids = set()

        rospy.Subscriber(rospy.get_param('~fix_topic', NS + '/fix'),
                         NavSatFix, self._cb_fix, queue_size=1)
        rospy.Subscriber(rospy.get_param('~heading_topic', NS + '/heading'),
                         QuaternionStamped, self._cb_hdg, queue_size=1)
        rospy.Subscriber(rospy.get_param('~vel_topic', NS + '/vel'),
                         TwistStamped, self._cb_vel, queue_size=1)
        try:
            from tod_msgs.msg import ProbeVehicleData
            rospy.Subscriber(rospy.get_param('~pvd_topic',
                                             NS + '/probe_vehicle_data'),
                             ProbeVehicleData, self._cb_pvd, queue_size=1)
        except ImportError:
            rospy.logwarn('[survey] tod_msgs 없음 — 차량속도 대체 소스 비활성')
        # diag 는 마지막에 붙인다 — 다른 값이 채워진 뒤 기록을 시작하도록
        rospy.Subscriber(rospy.get_param('~diag_topic', NS + '/fix_diag'),
                         Float32MultiArray, self._cb_diag, queue_size=1)

        self.out_path = out_path
        rospy.loginfo('[survey] ▶ 계측 시작 → %s', out_path)
        rospy.Timer(rospy.Duration(30.0), self._progress)

    # ── 콜백 ─────────────────────────────────────────────────────────
    def _cb_fix(self, msg):
        self.fix = msg

    def _cb_hdg(self, msg):
        q = msg.quaternion
        yaw = math.atan2(2.0 * (q.w * q.z + q.x * q.y),
                         1.0 - 2.0 * (q.y * q.y + q.z * q.z))
        self.hdg = '%.3f' % (math.degrees(yaw) % 360.0)

    def _cb_vel(self, msg):
        v = msg.twist.linear
        s = math.hypot(v.x, v.y)
        # ★ 정차 중에는 RMC true_course 가 nan 이라 드라이버가
        # speed*sin(nan) = nan 을 실어 발행한다. nan 을 그대로 쓰면 분석기의
        # 주행/정차 분리(sog > 0.5)가 전부 False 가 되어 "전 구간 정차"로 잡힌다.
        if not math.isnan(s):
            self.vel = (time.time(), s)

    def _cb_pvd(self, msg):
        self.pvd = (time.time(), float(msg.velocity) / 3.6)

    def _speed(self):
        now = time.time()
        if self.vel and now - self.vel[0] < 0.5:
            return '%.2f' % self.vel[1]
        if self.pvd and now - self.pvd[0] < 1.0:
            return '%.2f' % self.pvd[1]
        return ''

    def _cb_diag(self, msg):
        if len(msg.data) < 4:
            return
        q = int(msg.data[0])
        sats = int(msg.data[1])
        hdop = msg.data[2]
        age = msg.data[3]
        base = int(msg.data[4]) if len(msg.data) > 4 else -1

        el = time.time() - self.t0
        f = self.fix
        lat = '%.9f' % f.latitude if f else ''
        lon = '%.9f' % f.longitude if f else ''
        alt = '%.3f' % f.altitude if f else ''
        utc = time.strftime('%H%M%S', time.localtime()) + \
            ('%.2f' % (time.time() % 1))[1:]
        self.w.writerow(['%.2f' % el, utc, q, sats, '%.2f' % hdop,
                         alt, '' if age < 0 else '%.1f' % age,
                         '' if base < 0 else base, lat, lon,
                         self.hdg, self._speed()])

        self.n += 1
        self.counts[q] = self.counts.get(q, 0) + 1
        self.max_age = max(self.max_age, age)
        if base >= 0:
            self.baseids.add(base)
        if self.prev_q is not None and q != self.prev_q:
            rospy.logwarn('[survey] [%7.1fs] %-9s → %-9s  age=%s sats=%d '
                          'hdop=%.2f base=%s  %s,%s',
                          el, QN.get(self.prev_q, self.prev_q), QN.get(q, q),
                          '없음' if age < 0 else '%.1f' % age, sats, hdop,
                          '없음' if base < 0 else base, lat[:11], lon[:12])
        self.prev_q = q
        if self.duration and el > self.duration:
            rospy.signal_shutdown('지정 시간 경과')

    def _progress(self, _):
        if not self.n:
            rospy.logwarn('[survey] /fix_diag 수신 없음 — 구버전 드라이버가 '
                          '떠 있지 않은지 확인하십시오')
            return
        rospy.loginfo('[survey] %d 샘플 / %.0fs / Fixed %.1f%% / age최대 %.1fs '
                      '/ 기준국 %s', self.n, time.time() - self.t0,
                      100.0 * self.counts.get(4, 0) / self.n, self.max_age,
                      sorted(self.baseids))

    def report(self):
        self.fp.close()
        dur = time.time() - self.t0
        print('\n■ 계측 종료 — %d 샘플 / %.1f s' % (self.n, dur))
        print('  파일: %s' % self.out_path)
        if not self.n:
            print('  ★ /fix_diag 를 한 건도 받지 못했습니다.')
            return
        for k in sorted(self.counts):
            print('    %-10s %6d  (%5.2f%%)'
                  % (QN.get(k, k), self.counts[k],
                     100.0 * self.counts[k] / self.n))
        print('  보정 age 최대 %.1f s   기준국 %s' % (self.max_age,
                                                sorted(self.baseids)))
        print('  분석: python3 rtk_survey_analyze.py %s' % self.out_path)


def main():
    rospy.init_node('rtk_survey_ros')
    out_dir = rospy.get_param('~out_dir', os.path.expanduser('~'))
    out = rospy.get_param('~out', os.path.join(
        out_dir, 'rtk_survey_ros_%s.csv' % time.strftime('%Y%m%d_%H%M%S')))
    duration = float(rospy.get_param('~duration_s', 0))   # 0 = 무한
    node = RtkSurveyRos(out, duration)
    rospy.spin()
    node.report()
    return 0


if __name__ == '__main__':
    sys.exit(main())
