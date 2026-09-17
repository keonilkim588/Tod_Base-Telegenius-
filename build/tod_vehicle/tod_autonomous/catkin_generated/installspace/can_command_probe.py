#!/usr/bin/env python3
"""
can_command_probe — ControlCmd 가 CAN 프레임으로 어떻게 인코딩되는지 확인

★ 기본은 remote_flag=false 로 보낸다. buildPrimaryCommand 는 remote_flag 를 보지
  않으므로 조향값은 0x157 에 실리지만 0x156 의 eps_en=0 이라 EPS 가 동작하지
  않는다. 즉 바퀴를 돌리지 않고 인코딩만 검증할 수 있다.

  --arm 을 주면 remote_flag=true 로 실제 체결한다 (바퀴가 돈다).

사용
  rosrun tod_autonomous can_command_probe.py                    # 안전 (미체결)
  rosrun tod_autonomous can_command_probe.py --steer 0,10,30,-30,90
  rosrun tod_autonomous can_command_probe.py --arm --steer 0,30 # 실제 체결
"""
import argparse
import atexit
import signal
import sys
import time

import rospy
from can_msgs.msg import Frame
from tod_msgs.msg import ControlCmd

CMD_TOPIC = '/Vehicle/Control/control_cmd_final'
TX_TOPIC = '/Vehicle/kona/interface/can/tx'
ID_PRIMARY, ID_SECOND = 0x157, 0x156
RATE_HZ = 20.0


def u16le(d, i):
    return d[i] | (d[i + 1] << 8)


def s16le(d, i):
    v = u16le(d, i)
    return v - 0x10000 if v & 0x8000 else v


def dec_primary(d):
    """0x157 — commands_encode.hpp PrimaryCommand157Encoder 역산"""
    return {
        'steer_raw': s16le(d, 0),
        'steer_deg': s16le(d, 0) * 0.1,          # factor 0.1, signed16 @ bit0..15
        'accel_raw': u16le(d, 3),
        'accel_mps2': u16le(d, 3) / 100.0 - 10.23,   # (a + 10.23) * 100 @ bit24..39
        'checksum': d[7],
    }


def dec_second(d):
    """0x156 — Secondcommand156Encoder 역산"""
    ind = 3 if (d[5] >> 0) & 1 else (1 if (d[5] >> 1) & 1 else (2 if (d[5] >> 2) & 1 else 0))
    return {
        'eps_en': d[0] & 1,
        'override_ignore': (d[0] >> 2) & 1,
        'eps_speed': d[1],
        'acc_en': d[2] & 1,
        'aeb_en': (d[2] >> 6) & 1,
        'gear_cmd': (d[5] >> 4) & 0x0F,
        'indicator': ind,
        'checksum': d[7],
    }


class Probe:
    def __init__(self, arm):
        rospy.init_node('can_command_probe', anonymous=True, disable_signals=True)
        self.arm = arm
        self.pub = rospy.Publisher(CMD_TOPIC, ControlCmd, queue_size=1)
        self.last = {}
        rospy.Subscriber(TX_TOPIC, Frame, self._on_frame, queue_size=50)
        atexit.register(self.disarm)
        signal.signal(signal.SIGINT, lambda *_: (self.disarm(), sys.exit(130)))

    def _on_frame(self, m):
        if m.id in (ID_PRIMARY, ID_SECOND):
            self.last[m.id] = list(m.data)[:8]

    def _cmd(self, steer, armed):
        c = ControlCmd()
        c.header.stamp = rospy.Time.now()
        c.control_type = 2
        c.velocity = 0.0
        c.acceleration = 0.0
        c.control.steering_angle = float(steer)
        c.control.steering_angle_velocity = 150.0
        c.shift.data = 0
        c.indicator.data = 0
        c.remote_flag = bool(armed)
        return c

    def disarm(self):
        try:
            r = rospy.Rate(RATE_HZ)
            for _ in range(int(RATE_HZ)):
                self.pub.publish(self._cmd(0.0, False))
                r.sleep()
        except Exception:          # noqa: BLE001
            pass

    def send(self, steer, seconds):
        r = rospy.Rate(RATE_HZ)
        for _ in range(int(seconds * RATE_HZ)):
            self.pub.publish(self._cmd(steer, self.arm))
            r.sleep()
        time.sleep(0.15)
        return self.last.get(ID_PRIMARY), self.last.get(ID_SECOND)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--steer', default='0,10,30,-30,90,-90,360,450')
    ap.add_argument('--dwell', type=float, default=1.0)
    ap.add_argument('--arm', action='store_true',
                    help='remote_flag=true — ★ 실제로 바퀴가 돈다')
    args = ap.parse_args()

    seq = [float(s) for s in args.steer.split(',')]
    p = Probe(args.arm)
    time.sleep(1.0)

    print('=' * 78)
    print(f' CAN 명령 인코딩 확인   arm={args.arm}  '
          f'({"★ 실제 체결 — 바퀴가 돈다" if args.arm else "미체결 — 바퀴 안 돔"})')
    print('=' * 78)
    print(f'  명령 토픽 {CMD_TOPIC}')
    print(f'  관측 토픽 {TX_TOPIC}   0x157=PrimaryCommand  0x156=SecondCommand\n')

    if args.arm:
        try:
            if input('바퀴 주변 안전 확인됐습니까? [y/N] ').strip().lower() != 'y':
                return 1
        except (EOFError, KeyboardInterrupt):
            return 1

    print(f'{"명령[°]":>9} | {"0x157 payload":<26} | {"steer_raw":>9} '
          f'{"→deg":>7} | {"accel":>7} | eps acc gear')
    print('-' * 78)
    for s in seq:
        pri, sec = p.send(s, args.dwell)
        if pri is None:
            print(f'{s:9.1f} | (0x157 미수신)')
            continue
        d = dec_primary(pri)
        e = dec_second(sec) if sec else {}
        hexs = ' '.join(f'{b:02X}' for b in pri)
        print(f'{s:9.1f} | {hexs:<26} | {d["steer_raw"]:9d} '
              f'{d["steer_deg"]:7.1f} | {d["accel_mps2"]:+7.2f} | '
              f'{e.get("eps_en","?")}   {e.get("acc_en","?")}   {e.get("gear_cmd","?")}')

    p.disarm()
    print('\n해제 완료 (remote_flag=false)')
    if p.last.get(ID_SECOND):
        e = dec_second(p.last[ID_SECOND])
        print(f'  최종 0x156: eps_en={e["eps_en"]} acc_en={e["acc_en"]} '
              f'override_ignore={e["override_ignore"]} eps_speed={e["eps_speed"]}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
