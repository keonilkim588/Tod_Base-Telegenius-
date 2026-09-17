#!/usr/bin/env python3
"""
can_direct_test — kona_can_node 에 명령을 직접 주입해 조향 CAN 제어를 검증

kona_control_probe 를 건너뛰므로 eps_en · gear_cmd · eps_speed · 체크섬을
하나씩 바꿔가며 ECU 반응을 A/B 할 수 있다. "왜 TOD 는 되는데 이건 안 되는가"를
바이트 단위로 좁히는 도구다.

전제
  roslaunch tod_autonomous bench_can_only.launch
  (kona_control_probe 가 살아 있으면 primary/second 발행자가 둘이 되어 무효)

두 가지 주입 경로
  --level msg (기본)  PrimaryCommand/SecondCommand → kona_can_node 가 인코딩
                      체크섬 값만 바꿀 수 있다 (인코딩은 C++ 코드 그대로)
  --level raw         can_msgs/Frame 을 can/tx 에 직접 발행
                      전 바이트를 직접 만든다. 체크섬 알고리즘까지 바꿀 수 있다

사용 예
  # 관찰만 (미체결) — 리포트 확인
  rosrun tod_autonomous can_direct_test.py --steer 30 --eps-en 0 --seconds 3

  # 체결 + 기어 D + 조향 30°   ★ 바퀴가 돈다
  rosrun tod_autonomous can_direct_test.py --steer 30 --eps-en 1 --gear 5 --seconds 5

  # 체크섬 알고리즘 A/B (raw 경로)
  rosrun tod_autonomous can_direct_test.py --level raw --checksum sum8  --eps-en 1 --gear 5
  rosrun tod_autonomous can_direct_test.py --level raw --checksum count --eps-en 1 --gear 5

  # 스윕: 조향을 단계별로
  rosrun tod_autonomous can_direct_test.py --sweep 0,30,0,-30,0 --eps-en 1 --gear 5
"""
import argparse
import atexit
import signal
import sys
import time

import rospy
from can_msgs.msg import Frame
from kona_driver_msgs.msg import (AccReport, GearReport, PrimaryCommand,
                                  SecondCommand, SteerReport)

NS = '/Vehicle/kona/interface'
ID_PRIMARY, ID_SECOND = 0x157, 0x156
RATE_HZ = 50.0
GEAR_NAME = {0: 'P', 5: 'D', 6: 'N', 7: 'R'}


# ── 인코딩 (commands_encode.hpp 와 동일) ────────────────────────────
def enc_primary(steer_deg, accel, chk):
    d = [0] * 8
    raw = max(-3600, min(3600, int(round(max(-360.0, min(360.0, steer_deg)) * 10))))
    if raw < 0:
        raw += 0x10000
    d[0], d[1] = raw & 0xFF, (raw >> 8) & 0xFF
    a = max(-3.00, min(1.00, float(accel)))
    q = int(a * 100) / 100.0
    ar = max(0, min(65535, int(round((q + 10.23) * 100))))
    d[3], d[4] = ar & 0xFF, (ar >> 8) & 0xFF
    d[7] = chk & 0xFF
    return d


def enc_second(eps_en, acc_en, eps_speed, gear, indicator, aeb, ovr_ign, chk):
    d = [0] * 8
    d[0] = (1 if eps_en else 0) | ((1 if ovr_ign else 0) << 2)
    d[1] = eps_speed & 0xFF
    d[2] = (1 if acc_en else 0) | ((1 if aeb else 0) << 6)
    d[5] = (gear & 0x0F) << 4
    if indicator == 1:
        d[5] |= 1 << 1
    elif indicator == 2:
        d[5] |= 1 << 2
    elif indicator == 3:
        d[5] |= 1 << 0
    d[7] = chk & 0xFF
    return d


def sum8_first7(d):
    return sum(d[:7]) & 0xFF


class Direct:
    def __init__(self, args):
        rospy.init_node('can_direct_test', anonymous=True, disable_signals=True)
        self.a = args
        self.level = args.level
        self.steer_rep = None
        self.acc_rep = None
        self.gear_rep = None
        self.tx_seen = {}
        self.cnt157 = 0
        self.cnt156 = 0

        if self.level == 'msg':
            self.pub_p = rospy.Publisher(f'{NS}/primary_command',
                                         PrimaryCommand, queue_size=1)
            self.pub_s = rospy.Publisher(f'{NS}/second_command',
                                         SecondCommand, queue_size=1)
        else:
            self.pub_tx = rospy.Publisher(f'{NS}/can/tx', Frame, queue_size=10)

        rospy.Subscriber(f'{NS}/steer_report', SteerReport,
                         lambda m: setattr(self, 'steer_rep', m), queue_size=1)
        rospy.Subscriber(f'{NS}/acc_report', AccReport,
                         lambda m: setattr(self, 'acc_rep', m), queue_size=1)
        rospy.Subscriber(f'{NS}/gear_report', GearReport,
                         lambda m: setattr(self, 'gear_rep', m), queue_size=1)
        rospy.Subscriber(f'{NS}/can/tx', Frame, self._on_tx, queue_size=50)

        atexit.register(self.disarm)
        signal.signal(signal.SIGINT, lambda *_: (self.disarm(), sys.exit(130)))

    def _on_tx(self, m):
        if m.id in (ID_PRIMARY, ID_SECOND):
            self.tx_seen[m.id] = list(m.data)[:8]

    # ── 체크섬 선택 ────────────────────────────────────────────────
    def _chk(self, payload, which):
        mode = self.a.checksum
        if mode == 'sum8':
            return sum8_first7(payload)
        if mode == 'zero':
            return 0
        if which == 157:
            self.cnt157 = (self.cnt157 + 1) & 0xFF
            return self.cnt157
        self.cnt156 = (self.cnt156 + 1) & 0xFF
        return self.cnt156

    # ── 송신 ───────────────────────────────────────────────────────
    def _send(self, steer, eps_en, acc_en, gear):
        a = self.a
        if self.level == 'msg':
            p = PrimaryCommand()
            p.header.stamp = rospy.Time.now()
            p.steer_angle_target = int(round(steer))
            p.accel_dec_cmd = float(a.accel)
            body = enc_primary(steer, a.accel, 0)
            p.checksum_157 = self._chk(body, 157)
            self.pub_p.publish(p)

            s = SecondCommand()
            s.header.stamp = rospy.Time.now()
            s.eps_en = int(eps_en)
            s.acc_en = int(acc_en)
            s.aeb_en = 0
            s.override_ignore = int(a.override_ignore)
            s.eps_speed = int(a.eps_speed)
            s.indicator = 0
            s.gear_cmd = int(gear) & 0x0F
            body = enc_second(eps_en, acc_en, a.eps_speed, gear, 0, 0,
                              a.override_ignore, 0)
            s.checksum_156 = self._chk(body, 156)
            self.pub_s.publish(s)
        else:
            d = enc_primary(steer, a.accel, 0)
            d[7] = self._chk(d, 157)
            self.pub_tx.publish(self._frame(ID_PRIMARY, d))
            d = enc_second(eps_en, acc_en, a.eps_speed, gear, 0, 0,
                           a.override_ignore, 0)
            d[7] = self._chk(d, 156)
            self.pub_tx.publish(self._frame(ID_SECOND, d))

    @staticmethod
    def _frame(fid, data):
        f = Frame()
        f.header.stamp = rospy.Time.now()
        f.id = fid
        f.is_rtr = f.is_extended = f.is_error = False
        f.dlc = 8
        f.data = bytes(bytearray(data))
        return f

    def disarm(self):
        try:
            r = rospy.Rate(RATE_HZ)
            for _ in range(int(RATE_HZ)):
                self._send(0.0, 0, 0, 0)
                r.sleep()
        except Exception:              # noqa: BLE001
            pass

    def hold(self, steer, seconds, tag=''):
        a = self.a
        r = rospy.Rate(RATE_HZ)
        n = int(seconds * RATE_HZ)
        for i in range(n):
            if self.acc_rep and self.acc_rep.vehicle_speed > 0:
                print(f'\n★ 차량 이동 감지 (v={self.acc_rep.vehicle_speed}) — 해제')
                self.disarm()
                return False
            self._send(steer, a.eps_en, a.acc_en, a.gear)
            if i % 10 == 0:
                print('  ' + self.status(tag, steer), end='\r')
            r.sleep()
        print('  ' + self.status(tag, steer))
        return True

    def status(self, tag, cmd=None):
        s, ac, g = self.steer_rep, self.acc_rep, self.gear_rep
        out = [f'{tag:<8s}']
        if cmd is not None:
            out.append(f'명령{cmd:+7.1f}°')
        if s:
            out.append(f'실측{s.steering_angle:+7.1f}°')
            out.append(f'eps_en={s.eps_en_status} ovr={s.override_status} '
                       f'ctl={s.eps_control_status}')
        if ac:
            out.append(f'acc_en={ac.acc_en_status} ctl={ac.acc_control_status} '
                       f'err={ac.acc_err}{ac.acc_veh_err}{ac.acc_user_can_err}')
        if g:
            out.append(f'gear={GEAR_NAME.get(g.gear_current, g.gear_current)} '
                       f'cs={g.gear_control_status}')
        return '  '.join(out)


def main():
    ap = argparse.ArgumentParser(description='kona_can_node 직접 주입 조향 테스트')
    ap.add_argument('--level', choices=['msg', 'raw'], default='msg')
    ap.add_argument('--checksum', choices=['count', 'sum8', 'zero'],
                    default='count', help='byte7 생성 방식')
    ap.add_argument('--steer', type=float, default=30.0)
    ap.add_argument('--sweep', default='', help='예: 0,30,0,-30,0')
    ap.add_argument('--eps-en', type=int, default=0)
    ap.add_argument('--acc-en', type=int, default=0)
    ap.add_argument('--gear', type=int, default=0, help='0=P 5=D 6=N 7=R')
    ap.add_argument('--eps-speed', type=int, default=150)
    ap.add_argument('--override-ignore', type=int, default=0)
    ap.add_argument('--accel', type=float, default=0.0)
    ap.add_argument('--seconds', type=float, default=4.0)
    args = ap.parse_args()

    d = Direct(args)
    time.sleep(1.0)

    print('=' * 84)
    print(f' CAN 직접 주입 테스트   level={args.level}  checksum={args.checksum}')
    print('=' * 84)
    print(f'  eps_en={args.eps_en}  acc_en={args.acc_en}  '
          f'gear={GEAR_NAME.get(args.gear, args.gear)}({args.gear})  '
          f'eps_speed={args.eps_speed}  override_ignore={args.override_ignore}')
    if args.level == 'msg':
        print(f'  주입: {NS}/primary_command, second_command → kona_can_node 가 인코딩')
    else:
        print(f'  주입: {NS}/can/tx 에 Frame 직접 발행 (kona_can_node 우회)')

    if d.steer_rep is None:
        print('\n★ steer_report 미수신 — 차량 전원 / can0 / bench_can_only.launch 확인')
        return 1
    print('\n  초기: ' + d.status('before'))

    if args.eps_en or args.acc_en:
        print('\n★ eps_en/acc_en 을 1 로 보냅니다. 바퀴가 실제로 돕니다.')
        try:
            if input('  바퀴 주변 안전 확인됐습니까? [y/N] ').strip().lower() != 'y':
                return 1
        except (EOFError, KeyboardInterrupt):
            return 1

    print()
    seq = [float(x) for x in args.sweep.split(',')] if args.sweep else [args.steer]
    for s in seq:
        if not d.hold(s, args.seconds, tag=f'{s:+.0f}°'):
            break

    if ID_PRIMARY in d.tx_seen:
        p = d.tx_seen[ID_PRIMARY]
        print(f'\n  실제 송신 0x157: {" ".join(f"{b:02X}" for b in p)}'
              f'   byte7={p[7]:02X}  sum8_first7={sum8_first7(p):02X}')
    if ID_SECOND in d.tx_seen:
        s = d.tx_seen[ID_SECOND]
        print(f'  실제 송신 0x156: {" ".join(f"{b:02X}" for b in s)}'
              f'   byte7={s[7]:02X}  sum8_first7={sum8_first7(s):02X}')

    d.disarm()
    print('\n해제 완료')
    print('  최종: ' + d.status('after'))
    return 0


if __name__ == '__main__':
    sys.exit(main())
