#!/usr/bin/env python3
"""
bench_stationary_test — Phase 5 ① 정차 실차 벤치 테스트

★ 워치독(Phase 4)이 미구현인 상태이므로 `rostopic pub` 으로 직접 명령하면 안 된다.
  Ctrl+C 로 발행을 끊으면 kona_control_probe 가 마지막 명령을 50 Hz 로 CAN 에
  무한히 계속 내보낸다. 이 스크립트는 어떤 경로로 종료되든(정상/Ctrl+C/예외)
  반드시 해제 명령(remote_flag=false, steer=0, accel=0)을 1초간 보내고 끝난다.

전제
  · 차량 시동 ON, 기어 P, 주차 브레이크
  · 바퀴 주변 인원·장애물 없음 (EPS 가 살아있으면 정차 중에도 조향이 돈다)
  · 안전요원 운전석 착석, 시동 차단 가능
  · vehicle.launch 는 내려둘 것 (control_cmd_final 발행자 중복 방지)

사용
  roslaunch tod_autonomous bench_stationary.launch
  rosrun tod_autonomous bench_stationary_test.py --mode report     # 관찰만
  rosrun tod_autonomous bench_stationary_test.py --mode steer      # 조향 추종
  rosrun tod_autonomous bench_stationary_test.py --mode override   # 핸들 개입
  rosrun tod_autonomous bench_stationary_test.py --mode gear       # 기어 D 명령
  rosrun tod_autonomous bench_stationary_test.py --mode hold       # 워치독 부재 시연
"""
import argparse
import atexit
import math
import signal
import sys
import time

import rospy
from kona_driver_msgs.msg import AccReport, GearReport, SteerReport
from tod_msgs.msg import ControlCmd

CMD_TOPIC = '/Vehicle/Control/control_cmd_final'
NS = '/Vehicle/kona/interface'
RATE_HZ = 20.0

TOD_CONTROL_VEL = 2
GEAR_PARK, GEAR_DRIVE = 0, 5

GEAR_NAME = {0: 'P', 5: 'D', 6: 'N', 7: 'R'}


class Bench:
    def __init__(self):
        rospy.init_node('bench_stationary_test', anonymous=True,
                        disable_signals=True)
        self.pub = rospy.Publisher(CMD_TOPIC, ControlCmd, queue_size=1)
        self.steer = None
        self.acc = None
        self.gear = None
        self._armed = False
        self._aborted = ''

        rospy.Subscriber(f'{NS}/steer_report', SteerReport,
                         lambda m: setattr(self, 'steer', m), queue_size=1)
        rospy.Subscriber(f'{NS}/acc_report', AccReport,
                         lambda m: setattr(self, 'acc', m), queue_size=1)
        rospy.Subscriber(f'{NS}/gear_report', GearReport,
                         lambda m: setattr(self, 'gear', m), queue_size=1)

        # 어떤 경로로 끝나든 반드시 해제한다
        atexit.register(self.disarm)
        signal.signal(signal.SIGINT, self._on_sigint)
        signal.signal(signal.SIGTERM, self._on_sigint)

    # ── 안전 ────────────────────────────────────────────────────────
    def _on_sigint(self, *_):
        print('\n[중단] 해제 명령 송신 중...')
        self.disarm()
        sys.exit(130)

    def disarm(self):
        """해제 명령을 1초간 반복 송신. 여러 번 불려도 안전."""
        try:
            r = rospy.Rate(RATE_HZ)
            for _ in range(int(RATE_HZ)):
                self.pub.publish(self._cmd(0.0, 0.0, GEAR_PARK, armed=False))
                r.sleep()
        except Exception:                                   # noqa: BLE001
            pass
        self._armed = False

    @staticmethod
    def _cmd(steer_deg, accel, gear, armed):
        c = ControlCmd()
        c.header.stamp = rospy.Time.now()
        c.control_type = TOD_CONTROL_VEL
        c.velocity = 0.0
        c.acceleration = float(accel)
        c.control.steering_angle = float(steer_deg)
        c.control.steering_angle_velocity = 150.0
        c.shift.data = int(gear)
        c.indicator.data = 0
        c.remote_flag = bool(armed)
        c.aeb_flag = False
        return c

    def guard(self):
        """중단해야 할 사유. 없으면 None."""
        if self.acc is None or self.steer is None:
            return 'CAN 리포트 미수신 (차량 전원/CAN 확인)'
        if self.acc.vehicle_speed > 0:
            return f'차량이 움직임 (speed={self.acc.vehicle_speed} km/h)'
        if self.acc.acc_err or self.acc.acc_veh_err or self.acc.acc_user_can_err:
            return (f'ACC 고장 플래그 err={self.acc.acc_err} '
                    f'veh={self.acc.acc_veh_err} can={self.acc.acc_user_can_err}')
        return None

    def wait_reports(self, timeout=5.0):
        t0 = time.time()
        while time.time() - t0 < timeout:
            if self.steer is not None and self.acc is not None:
                return True
            time.sleep(0.1)
        return False

    # ── 표시 ────────────────────────────────────────────────────────
    def line(self, tag='', cmd_steer=None):
        s, a, g = self.steer, self.acc, self.gear
        parts = [f'{tag:<10s}']
        if cmd_steer is not None:
            parts.append(f'명령 {cmd_steer:+7.1f}°')
        if s:
            parts.append(f'실측 {s.steering_angle:+7.1f}°')
            parts.append(f'eps_en={s.eps_en_status} ovr={s.override_status} '
                         f'st={s.eps_control_status}')
            parts.append(f'trq drv={s.str_drv_tq:+5.1f} out={s.str_out_tq:+5.1f}')
        if a:
            parts.append(f'acc_en={a.acc_en_status} v={a.vehicle_speed}km/h')
        if g:
            parts.append(f'gear={GEAR_NAME.get(g.gear_current, g.gear_current)}'
                         f'({g.gear_current}) cs={g.gear_control_status}')
        return '  '.join(parts)

    # ── 명령 유지 루프 ──────────────────────────────────────────────
    def hold(self, steer_deg, accel, gear, seconds, tag='', armed=True,
             check=True):
        """지정 명령을 seconds 동안 20 Hz 로 유지. 가드 위반 시 즉시 해제."""
        r = rospy.Rate(RATE_HZ)
        n = max(1, int(seconds * RATE_HZ))
        for i in range(n):
            if check:
                g = self.guard()
                if g:
                    self._aborted = g
                    print(f'\n★ 중단: {g}')
                    self.disarm()
                    return False
            if armed and self.steer and self.steer.override_status:
                self._aborted = '운전자 핸들 개입(override) 감지'
                print(f'\n★ override 감지 — 해제')
                self.disarm()
                return False
            self.pub.publish(self._cmd(steer_deg, accel, gear, armed))
            if i % int(RATE_HZ / 2) == 0:
                print('  ' + self.line(tag, steer_deg), end='\r')
            r.sleep()
        print('  ' + self.line(tag, steer_deg))
        return True


# ══ 테스트 모드 ═══════════════════════════════════════════════════════

def mode_report(b, _args):
    """명령 없이 CAN 리포트만 관찰 — 차량 전원/CAN/초기 상태 확인."""
    print('\n[report] 10초간 CAN 리포트 관찰 (명령 송신 없음)\n')
    t0 = time.time()
    r = rospy.Rate(2)
    while time.time() - t0 < 10.0 and not rospy.is_shutdown():
        print('  ' + b.line('관찰'))
        r.sleep()
    print('\n확인 항목')
    print('  · steer/acc 리포트가 갱신되는가       → 차량 전원·CAN 정상')
    print('  · eps_en=0, acc_en=0 인가             → 액추에이터 미체결(정상)')
    print('  · gear 가 P 인가')
    print('  · acc 고장 플래그가 0 인가')


def mode_steer(b, args):
    """조향 명령 추종 — 데드밴드·오프셋·지연 확인."""
    seq = [0, 30, 60, 90, 60, 30, 0, -30, -60, -90, -60, -30, 0]
    seq = [s for s in seq if abs(s) <= args.max_steer]
    print(f'\n[steer] 조향휠 명령 시퀀스 {seq}  (각 {args.dwell}s 유지)')
    print('★ 바퀴가 실제로 돕니다. 주변 인원 확인.\n')
    if not confirm():
        return
    log = []
    for tgt in seq:
        if not b.hold(tgt, 0.0, GEAR_PARK, args.dwell, tag=f'steer{tgt:+d}'):
            return
        if b.steer:
            log.append((tgt, b.steer.steering_angle))
    b.disarm()

    print('\n  명령[°]   실측[°]   오차[°]')
    for c, m in log:
        print(f'  {c:+7.1f}  {m:+8.2f}  {m - c:+7.2f}')
    if log:
        err = [m - c for c, m in log]
        print(f'\n  평균오차 {sum(err)/len(err):+.2f}°   '
              f'최대 |오차| {max(abs(e) for e in err):.2f}°')
    print('\n확인 항목')
    print('  · 명령대로 조향휠이 도는가 (추종 오차, 데드밴드)')
    print('  · eps_en 이 1 로 바뀌는가')
    print('  · 부호 방향이 맞는가 (+ = 좌회전인지 육안 확인)')
    print('\n※ steering_ratio(조향휠:로드휠=15:1 가정)는 CAN 만으로 측정 불가하다.')
    print('  실제 바퀴각을 각도기/턴플레이트로 재거나, Phase 5 ②에서 정상선회')
    print('  반경 R 을 GNSS 로 측정해 delta=atan(L/R) 로 역산해야 한다.')


def mode_override(b, args):
    """운전자 핸들 개입 시 EPS 가 제어를 놓는지 — 유일한 즉시 개입 수단."""
    print(f'\n[override] 조향 {args.override_angle:+.0f}° 를 {args.dwell*4:.0f}초간 유지합니다.')
    print('★ 유지되는 동안 안전요원이 핸들을 손으로 잡고 반대로 돌려주세요.')
    print('  override_status 가 1 이 되고 eps_en 이 0 으로 떨어지면 정상입니다.\n')
    if not confirm():
        return
    ok = b.hold(args.override_angle, 0.0, GEAR_PARK, args.dwell * 4,
                tag='override')
    b.disarm()
    print('\n확인 항목')
    print('  · override_status 가 1 로 바뀌었는가')
    print('  · eps_en_status 가 0 으로 떨어졌는가')
    print('  · 핸들이 사람 힘으로 돌아갔는가 (저항 크기)')
    if not ok and 'override' in b._aborted:
        print('\n  → override 감지되어 자동 해제됨 (정상)')
    else:
        print('\n  → override 미감지. override_ignore=0 인데도 반응이 없다면')
        print('     이 차량에서는 핸들 개입이 즉시 개입 수단이 못 된다는 뜻이다.')
        print('     Phase 5 ② 진행 전 다른 개입 수단(브레이크·시동)을 확보할 것.')


def mode_gear(b, args):
    """기어 D 명령이 실제로 들어가는지 — shift.data=0 이 PARK 임을 확인."""
    print('\n[gear] 기어 D 명령 → 3초 유지 → P 복귀')
    print('★★ 차량이 크리프로 움직일 수 있습니다.')
    print('   반드시 브레이크를 밟은 상태에서 진행하세요.\n')
    if not confirm('브레이크를 밟고 있습니까?'):
        return
    print('\n  P 명령 (기준)')
    if not b.hold(0.0, 0.0, GEAR_PARK, 2.0, tag='gear-P'):
        return
    before = b.gear.gear_current if b.gear else None
    print('\n  D 명령')
    b.hold(0.0, 0.0, GEAR_DRIVE, 3.0, tag='gear-D')
    after = b.gear.gear_current if b.gear else None
    print('\n  P 복귀')
    b.hold(0.0, 0.0, GEAR_PARK, 2.0, tag='gear-P')
    b.disarm()
    print(f'\n  D 명령 전 gear={GEAR_NAME.get(before, before)}  '
          f'→ 명령 후 gear={GEAR_NAME.get(after, after)}')
    if after == GEAR_DRIVE:
        print('  → 기어 명령이 반영된다. follower 의 shift.data=5 가 유효하다.')
    else:
        print('  → 기어 명령이 반영되지 않는다. 수동 변속 전제로 운용해야 하며,')
        print('     동시에 shift.data=0(PARK) 이 주행 중 나가도 무해하다는 뜻이다.')


def mode_hold(b, args):
    """워치독 부재 시연 — 명령을 끊어도 마지막 값이 유지됨을 눈으로 확인."""
    print('\n[hold] ★ 워치독 부재를 확인하는 시연입니다.')
    print(f'  조향 {args.override_angle:+.0f}° 를 준 뒤 명령 송신을 {args.dwell:.0f}초간 멈춥니다.')
    print('  바퀴가 그 각도를 유지하면 = 워치독이 없다는 증거입니다.')
    print('  (시연 후 자동으로 해제 명령을 보냅니다)\n')
    if not confirm():
        return
    if not b.hold(args.override_angle, 0.0, GEAR_PARK, 2.0, tag='명령중'):
        return
    print(f'\n  ── 명령 송신 중단 ({args.dwell:.0f}초) ──')
    r = rospy.Rate(2)
    t0 = time.time()
    while time.time() - t0 < args.dwell and not rospy.is_shutdown():
        print('  ' + b.line('무명령'), end='\r')
        r.sleep()
    print('\n')
    b.disarm()
    print('확인 항목')
    print('  · 명령을 끊은 동안 eps_en 이 1 로 유지되었는가')
    print('  · 조향각이 마지막 명령값 그대로였는가')
    print('  → 둘 다 예이면 Phase 4 워치독 없이 자율주행 시,')
    print('    follower 가 죽으면 마지막 조향·가속이 무한 유지된다는 뜻이다.')


def confirm(msg='진행하시겠습니까?'):
    try:
        return input(f'{msg} [y/N] ').strip().lower() == 'y'
    except (EOFError, KeyboardInterrupt):
        print()
        return False


MODES = {'report': mode_report, 'steer': mode_steer, 'override': mode_override,
         'gear': mode_gear, 'hold': mode_hold}


def main():
    ap = argparse.ArgumentParser(description='정차 실차 벤치 테스트')
    ap.add_argument('--mode', required=True, choices=sorted(MODES))
    ap.add_argument('--dwell', type=float, default=3.0, help='단계별 유지시간 [s]')
    ap.add_argument('--max-steer', type=float, default=90.0,
                    help='조향휠 최대 명령 [deg]')
    ap.add_argument('--override-angle', type=float, default=45.0)
    args = ap.parse_args()

    b = Bench()
    print('=' * 66)
    print(f' 정차 벤치 테스트 — mode={args.mode}')
    print('=' * 66)
    print(f'  명령 토픽 {CMD_TOPIC}')
    print('  ★ 종료 시(Ctrl+C 포함) 자동으로 해제 명령을 보냅니다')

    if not b.wait_reports():
        print('\n★ CAN 리포트 미수신 — 차량 전원 / can0 / bench_stationary.launch 확인')
        print('   ip -br link show can0')
        print('   rostopic hz /Vehicle/kona/interface/steer_report')
        return 1
    print('\n  초기 상태: ' + b.line())

    g = b.guard()
    if g and args.mode != 'report':
        print(f'\n★ 전제조건 위반: {g}')
        return 1

    try:
        MODES[args.mode](b, args)
    finally:
        b.disarm()
        print('\n해제 완료 (remote_flag=false, eps_en/acc_en → 0)')
        print('  최종 상태: ' + b.line())
    return 0


if __name__ == '__main__':
    sys.exit(main())
