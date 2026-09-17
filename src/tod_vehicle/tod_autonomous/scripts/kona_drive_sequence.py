#!/usr/bin/env python3
"""
kona_drive_sequence — P→D 변속 및 종방향 주행 단계별 시퀀서

can_direct_test.py 는 명령 한 세트만 유지하므로 "제동 → 변속 → D 확인 → 가속"
같은 단계가 있는 동작을 만들 수 없다. 이 스크립트는 각 단계를 상태로 나누고
단계마다 진입 조건 · 타임아웃 · 중단 조건을 둔다.

단계
  ① ARM     eps_en/acc_en=1, 기어 P, 제동 유지  → eps_en_status·acc_en_status=1 대기
  ② BRAKE   제동 유지                          → brk_cylinder 상승 여부 기록
  ③ SHIFT   기어 D 명령, 제동 유지              → D 가 연속 유지되어야 완료로 본다
            + SETTLE 제동을 --shift-settle 초 더 유지 (실제로 물릴 시간)
  ④ DRIVE   기어 D 유지, 가속                   → 지정 시간
  ⑤ BRAKE   제동(--brake)으로 정차              → vehicle_speed==0 대기
  ⑥ PARK    기어 P 명령, 제동 유지              → P 연속 유지 + SETTLE 제동 유지
  ⑦ DISARM  eps_en/acc_en=0, 기어 P, 가속 0, 조향 0

중단 조건 (매 주기 검사)
  · override_status=1        운전자 조향 개입
  · acc_err / acc_veh_err=1  ACC 고장
  · acc_user_can_err=1 연속  ECU 가 CAN 명령 거부
  · 리포트 정지              CAN 수신 끊김
  · vehicle_speed 초과       속도 상한
  · Ctrl+C / 예외

중단 시: 제동 유지(acc_en=1) + 조향 해제(eps_en=0) → 정차 후 DISARM.

★ 종료 경로가 무엇이든 마지막 프레임은 eps_en=0, acc_en=0, 기어 P, 가속 0,
  조향 0 이다. kona_can_node 는 워치독이 없어 마지막 명령을 100 Hz 로 영구히
  재전송하므로, 마지막 프레임 자체가 무해해야 한다.

전제
  roslaunch tod_autonomous bench_can_only.launch
  차량 시동 ON, 안전요원 운전석 착석(시동 차단 가능), 전후방 공간 확보
  ★ 변속기는 P-R-N-D 물리 순서를 통과한다. 후방도 비워야 한다.

사용 예
  # ①②만 — 체결 + 제동 권한 확인 (기어 P, 차 안 움직임)
  rosrun tod_autonomous kona_drive_sequence.py --stop-after brake

  # ③까지 — 변속 확인 (정착 시간 측정)
  rosrun tod_autonomous kona_drive_sequence.py --stop-after shift

  # 전체 — 주행 ★ 차가 전진한다
  rosrun tod_autonomous kona_drive_sequence.py --accel 0.5 --drive-secs 3
"""
import argparse
import atexit
import signal
import sys
import time

import rospy
from kona_driver_msgs.msg import (AccReport, BrakeReport, GearReport,
                                  PrimaryCommand, SecondCommand, SteerReport)

NS = '/Vehicle/kona/interface'

# 기어 enum — 명령(0x156 byte5 상위니블)과 리포트(0x720 byte0 하위니블)가 동일.
# 물리 전이 순서는 P-R-N-D 이므로 P→D 는 R(7), N(6) 을 통과한다.
GEAR_P, GEAR_D, GEAR_N, GEAR_R = 0, 5, 6, 7
GEAR_NAME = {0: 'P', 5: 'D', 6: 'N', 7: 'R'}

PHASES = ['arm', 'brake', 'shift', 'drive', 'all']


class Sequencer:
    def __init__(self, a):
        self.a = a
        rospy.init_node('kona_drive_sequence', anonymous=True,
                        disable_signals=True)

        self.pub_p = rospy.Publisher(f'{NS}/primary_command',
                                     PrimaryCommand, queue_size=1)
        self.pub_s = rospy.Publisher(f'{NS}/second_command',
                                     SecondCommand, queue_size=1)

        # 리포트: name -> [msg, 수신시각]
        self.rep = {'steer': [None, None], 'acc': [None, None],
                    'gear': [None, None], 'brake': [None, None]}
        rospy.Subscriber(f'{NS}/steer_report', SteerReport,
                         lambda m: self._rx('steer', m), queue_size=1)
        rospy.Subscriber(f'{NS}/acc_report', AccReport,
                         lambda m: self._rx('acc', m), queue_size=1)
        rospy.Subscriber(f'{NS}/gear_report', GearReport,
                         lambda m: self._rx('gear', m), queue_size=1)
        rospy.Subscriber(f'{NS}/brake_report', BrakeReport,
                         lambda m: self._rx('brake', m), queue_size=1)

        self.cnt157 = 0
        self.cnt156 = 0
        self.can_err_cnt = 0
        self.last_gear = GEAR_P
        self.brk_peak = 0.0
        self._gear_streak = 0
        self._disarmed = False
        self._aborted = ''

        atexit.register(self.disarm)
        signal.signal(signal.SIGINT, self._on_sigint)

    def _on_sigint(self, *_):
        print('\n★ Ctrl+C — 비상 정지')
        self.emergency('사용자 중단(Ctrl+C)')
        sys.exit(130)

    def _rx(self, name, m):
        self.rep[name][0] = m
        self.rep[name][1] = rospy.Time.now()
        if name == 'brake':
            self.brk_peak = max(self.brk_peak, float(m.brk_cylinder))

    # ── 송신: 매 프레임 alive 카운터를 증가시킨다 (byte7) ──────────────
    def _send(self, steer, eps_en, acc_en, gear, accel):
        p = PrimaryCommand()
        p.header.stamp = rospy.Time.now()
        p.steer_angle_target = int(round(steer))
        p.accel_dec_cmd = float(accel)
        self.cnt157 = (self.cnt157 + 1) & 0xFF
        p.checksum_157 = self.cnt157
        self.pub_p.publish(p)

        s = SecondCommand()
        s.header.stamp = rospy.Time.now()
        s.eps_en = int(eps_en)
        s.override_ignore = 0
        s.eps_speed = int(self.a.eps_speed)
        s.acc_en = int(acc_en)
        s.aeb_en = 0            # 비트 위치 미검증 — 건드리지 않는다
        s.indicator = 0         # 매핑 미검증 — 건드리지 않는다
        s.gear_cmd = int(gear) & 0x0F
        self.cnt156 = (self.cnt156 + 1) & 0xFF
        s.checksum_156 = self.cnt156
        self.pub_s.publish(s)

    # ── 상태 조회 ────────────────────────────────────────────────────
    def gear_cur(self):
        g = self.rep['gear'][0]
        return None if g is None else g.gear_current

    def speed(self):
        ac = self.rep['acc'][0]
        return None if ac is None else ac.vehicle_speed

    def gear_reached(self, target, need):
        """gear_current 가 target 으로 need 주기 연속 유지되면 True.

        변속기는 P-R-N-D 물리 순서를 통과하므로 전이 중 중간 기어가 리포트에
        스쳐 지나간다. 첫 리포트 하나로 완료를 선언하면 아직 물리지 않은
        상태에서 제동을 풀어버리게 되므로, 연속 유지를 요구한다."""
        if self.gear_cur() == target:
            self._gear_streak += 1
        else:
            self._gear_streak = 0
        return self._gear_streak >= need

    def armed(self):
        s, ac = self.rep['steer'][0], self.rep['acc'][0]
        if s is None or ac is None:
            return False
        return s.eps_en_status == 1 and ac.acc_en_status == 1

    def line(self):
        s, ac, g, b = (self.rep['steer'][0], self.rep['acc'][0],
                       self.rep['gear'][0], self.rep['brake'][0])
        out = []
        if s:
            out.append(f'str={s.steering_angle:+6.1f}° eps={s.eps_en_status} '
                       f'ovr={s.override_status} ctl={s.eps_control_status}')
        if ac:
            out.append(f'acc={ac.acc_en_status} v={ac.vehicle_speed} '
                       f'a={ac.long_accel:+5.2f} '
                       f'err={ac.acc_err}{ac.acc_veh_err}{ac.acc_user_can_err}')
        if g:
            out.append(f'gear={GEAR_NAME.get(g.gear_current, g.gear_current)}'
                       f'({g.gear_current}) cs={g.gear_control_status}')
        if b:
            out.append(f'brk={b.brk_cylinder:6.1f}kPa')
        return '  '.join(out)

    # ── 중단 조건 ────────────────────────────────────────────────────
    def guard(self):
        now = rospy.Time.now()
        for name, (msg, stamp) in self.rep.items():
            if msg is None:
                return f'{name} 리포트 없음'
            dt = (now - stamp).to_sec()
            if dt > self.a.stale:
                return f'{name} 리포트 정지 ({dt:.2f}s > {self.a.stale}s)'

        s, ac = self.rep['steer'][0], self.rep['acc'][0]
        if s.override_status:
            return '운전자 조향 개입(override_status=1)'
        if ac.acc_err or ac.acc_veh_err:
            return f'ACC 고장 (acc_err={ac.acc_err} veh_err={ac.acc_veh_err})'

        # 연속 거부만 중단 — 기동 직후에는 이전 latch 의 얼어붙은 카운터 때문에
        # 일시적으로 1 이 뜬다. 우리 발행이 latch 를 덮으면 곧 0 이 된다.
        if ac.acc_user_can_err:
            self.can_err_cnt += 1
            if self.can_err_cnt > self.a.rate * self.a.can_err_secs:
                return (f'ECU 가 CAN 명령 거부 (acc_user_can_err=1 '
                        f'{self.a.can_err_secs}s 연속)')
        else:
            self.can_err_cnt = 0

        if ac.vehicle_speed > self.a.max_speed:
            return f'속도 상한 초과 ({ac.vehicle_speed} > {self.a.max_speed})'
        return None

    # ── 단계 유지 ────────────────────────────────────────────────────
    def hold(self, tag, seconds, eps_en, acc_en, gear, accel,
             steer=None, until=None):
        """지정 명령을 유지. until 이 참이 되면 'ok', 시간 소진 시
        until 이 있으면 'timeout', 없으면 'ok'. 가드 위반 시 그 이유."""
        if steer is None:
            steer = self.a.steer
        self.last_gear = gear
        r = rospy.Rate(self.a.rate)
        n = max(1, int(seconds * self.a.rate))
        every = max(1, int(self.a.rate / 5))
        t0 = time.time()

        for i in range(n):
            if rospy.is_shutdown():
                return 'rospy shutdown'
            bad = self.guard()
            if bad:
                return bad

            self._send(steer, eps_en, acc_en, gear, accel)

            if until is not None and until():
                el = time.time() - t0
                print(f'\r  [{tag:5s}] {el:5.2f}s  {self.line()}')
                print(f'         → 조건 충족 ({el:.2f}s)')
                return 'ok'
            if i % every == 0:
                print(f'\r  [{tag:5s}] {time.time()-t0:5.2f}s  {self.line()}',
                      end='')
            r.sleep()

        print(f'\r  [{tag:5s}] {time.time()-t0:5.2f}s  {self.line()}')
        return 'ok' if until is None else 'timeout'

    # ── 해제 / 비상 ──────────────────────────────────────────────────
    def disarm(self):
        """마지막 프레임을 무해하게 만든다. accel 도 명시적으로 0."""
        if self._disarmed:
            return
        self._disarmed = True
        try:
            r = rospy.Rate(self.a.rate)
            for _ in range(max(1, int(self.a.rate * self.a.disarm_secs))):
                self._send(0.0, 0, 0, GEAR_P, 0.0)
                r.sleep()
        except Exception:                                    # noqa: BLE001
            pass

    def emergency(self, reason):
        self._aborted = reason
        print(f'\n★ 중단: {reason}')
        print('  제동 유지 + 조향 해제 …')
        try:
            r = rospy.Rate(self.a.rate)
            for _ in range(max(1, int(self.a.rate * self.a.estop_secs))):
                # 기어는 그대로(주행 중 변속 금지), 제동만 걸고 조향은 놓는다
                self._send(0.0, 0, 1, self.last_gear, self.a.brake)
                r.sleep()
        except Exception:                                    # noqa: BLE001
            pass
        self.disarm()
        if 'CAN 명령 거부' in reason:
            print('  ⚠ ECU 가 명령을 거부하는 상태이므로 CAN 제동도 듣지 않는다.')
            print('  ⚠ 안전요원이 즉시 브레이크로 개입해야 한다.')

    # ── 본체 ─────────────────────────────────────────────────────────
    def wait_reports(self, timeout=3.0):
        t0 = time.time()
        while time.time() - t0 < timeout and not rospy.is_shutdown():
            if all(v[0] is not None for v in self.rep.values()):
                return True
            time.sleep(0.05)
        return False

    def run(self):
        a = self.a
        stop = PHASES.index(a.stop_after)

        print('=' * 84)
        print(f' kona_drive_sequence   rate={a.rate}Hz  stop-after={a.stop_after}')
        print(f' 제동={a.brake} (유지·변속·정차 공통)  주행가속={a.accel}  '
              f'조향={a.steer}°  eps_speed={a.eps_speed}')
        print('=' * 84)

        if not self.wait_reports():
            missing = [k for k, v in self.rep.items() if v[0] is None]
            print(f'✗ 리포트 수신 실패: {missing}')
            print('  bench_can_only.launch 가 떠 있는지, 네임스페이스가'
                  f' {NS} 인지 확인하라.')
            return 1
        print(f'  초기: {self.line()}\n')

        # ① ARM ─────────────────────────────────────────────────────
        print('① ARM — eps_en/acc_en=1, 기어 P, 제동 유지')
        res = self.hold('ARM', a.arm_timeout, eps_en=1, acc_en=1,
                        gear=GEAR_P, accel=a.brake, steer=0.0,
                        until=self.armed)
        if res == 'timeout':
            print('✗ 체결 실패 — eps_en_status/acc_en_status 가 1 이 되지 않았다.')
            print('  control_board_status 와 acc_user_can_err 를 확인하라.')
            self.emergency('ARM 타임아웃')
            return 1
        if res != 'ok':
            self.emergency(res)
            return 1
        print('  ✓ 체결 완료\n')
        if stop < PHASES.index('brake'):
            self.disarm()
            print('— arm 단계까지 완료 —')
            return 0

        # ② BRAKE ───────────────────────────────────────────────────
        print(f'② BRAKE — 제동 {a.brake} 유지 {a.brake_hold}s (기어 P, 차 안 움직임)')
        self.brk_peak = 0.0
        res = self.hold('BRAKE', a.brake_hold, eps_en=1, acc_en=1,
                        gear=GEAR_P, accel=a.brake, steer=0.0)
        if res != 'ok':
            self.emergency(res)
            return 1
        print(f'  brk_cylinder 최대 {self.brk_peak:.1f} kPa')
        if self.brk_peak <= a.brk_min:
            print(f'  ⚠ 제동 유압이 오르지 않았다 (기준 {a.brk_min} kPa).')
            print('  ⚠ CAN 으로 제동이 걸리지 않는다. 변속과 주행 중 안전요원이')
            print('  ⚠ 브레이크 페달을 물리적으로 밟아야 한다.')
        else:
            print('  ✓ CAN 제동 확인')
        print()
        if stop < PHASES.index('shift'):
            self.disarm()
            print('— brake 단계까지 완료 —')
            return 0

        # ③ SHIFT → D ───────────────────────────────────────────────
        print(f'③ SHIFT — 기어 D({GEAR_D}) 명령, 제동 유지 '
              f'(타임아웃 {a.shift_timeout}s)')
        print('   ★ P-R-N-D 순서로 통과한다. 중간에 R(7), N(6) 이 보이는 것은 정상.')
        print(f'   완료 판정: D 가 {a.shift_confirm}주기 연속 유지 '
              f'({a.shift_confirm / a.rate:.2f}s)')
        t0 = time.time()
        self._gear_streak = 0
        res = self.hold('SHIFT', a.shift_timeout, eps_en=1, acc_en=1,
                        gear=GEAR_D, accel=a.brake, steer=0.0,
                        until=lambda: self.gear_reached(GEAR_D, a.shift_confirm))
        if res == 'timeout':
            cur = self.gear_cur()
            print(f'✗ 변속 실패 — gear_current={cur}'
                  f'({GEAR_NAME.get(cur, cur)}), D(5) 도달 못함')
            print('  gear_control_status 값과 브레이크 인터록을 확인하라.')
            self.emergency('SHIFT 타임아웃')
            return 1
        if res != 'ok':
            self.emergency(res)
            return 1
        shift_secs = time.time() - t0
        g = self.rep['gear'][0]
        print(f'  ✓ D 도달 — 정착 {shift_secs:.2f}s, '
              f'gear_control_status={g.gear_control_status}')

        # 변속 진정 — 리포트가 D 로 바뀐 시점과 실제로 물린 시점이 다르므로
        # 제동을 풀지 않고 여기서 더 붙잡는다. 이 구간이 끝나야 가속으로 넘어간다.
        print(f'   변속 진정 — 제동 {a.brake} 유지 {a.shift_settle}s')
        res = self.hold('SETTLE', a.shift_settle, eps_en=1, acc_en=1,
                        gear=GEAR_D, accel=a.brake, steer=0.0)
        if res != 'ok':
            self.emergency(res)
            return 1
        if self.gear_cur() != GEAR_D:
            cur = self.gear_cur()
            print(f'✗ 진정 중 기어 이탈 — gear_current={cur}'
                  f'({GEAR_NAME.get(cur, cur)})')
            self.emergency('변속 진정 중 기어 이탈')
            return 1
        print('  ✓ D 유지 확인\n')

        if stop < PHASES.index('drive'):
            print('④ PARK 복귀 — 기어 P, 제동 유지')
            self._gear_streak = 0
            self.hold('PARK', a.shift_timeout, eps_en=1, acc_en=1,
                      gear=GEAR_P, accel=a.brake, steer=0.0,
                      until=lambda: self.gear_reached(GEAR_P, a.shift_confirm))
            self.hold('SETTLE', a.shift_settle, eps_en=1, acc_en=1,
                      gear=GEAR_P, accel=a.brake, steer=0.0)
            self.disarm()
            print(f'\n— shift 단계까지 완료 — 변속 정착 {shift_secs:.2f}s')
            return 0

        # ④ DRIVE ───────────────────────────────────────────────────
        print(f'④ DRIVE — 기어 D 유지, 가속 {a.accel} 을 {a.drive_secs}s')
        print('   ★★★ 차가 전진합니다.')
        res = self.hold('DRIVE', a.drive_secs, eps_en=1, acc_en=1,
                        gear=GEAR_D, accel=a.accel)
        if res != 'ok':
            self.emergency(res)
            return 1
        print()

        # ⑤ BRAKE (정차) ────────────────────────────────────────────
        print(f'⑤ BRAKE — 제동 {a.brake} 로 정차 (타임아웃 {a.decel_timeout}s)')
        res = self.hold('BRAKE', a.decel_timeout, eps_en=1, acc_en=1,
                        gear=GEAR_D, accel=a.brake, steer=0.0,
                        until=lambda: self.speed() == 0)
        if res == 'timeout':
            print('✗ 정차 실패 — 제동을 계속 유지한다.')
            self.emergency('정차(BRAKE) 타임아웃')
            return 1
        if res != 'ok':
            self.emergency(res)
            return 1
        print('  ✓ 정차\n')

        # ⑥ PARK ────────────────────────────────────────────────────
        print(f'⑥ PARK — 기어 P 명령, 제동 유지')
        self._gear_streak = 0
        res = self.hold('PARK', a.shift_timeout, eps_en=1, acc_en=1,
                        gear=GEAR_P, accel=a.brake, steer=0.0,
                        until=lambda: self.gear_reached(GEAR_P, a.shift_confirm))
        if res == 'ok':
            # P 도 물릴 시간을 준다 — 제동을 유지한 채로
            print(f'   변속 진정 — 제동 {a.brake} 유지 {a.shift_settle}s')
            self.hold('SETTLE', a.shift_settle, eps_en=1, acc_en=1,
                      gear=GEAR_P, accel=a.brake, steer=0.0)
        if res == 'timeout':
            cur = self.gear_cur()
            print(f'⚠ P 복귀 확인 실패 — gear_current={cur}'
                  f'({GEAR_NAME.get(cur, cur)}). 안전요원이 기어를 확인하라.')
        elif res != 'ok':
            print(f'⚠ PARK 중 중단 조건: {res}')
            self._aborted = res
        print()

        # ⑦ DISARM ──────────────────────────────────────────────────
        print('⑦ DISARM')
        self.disarm()
        print(f'  최종: {self.line()}')
        print(f'\n— 전체 완료 — 변속 정착 {shift_secs:.2f}s, '
              f'제동 최대 {self.brk_peak:.1f} kPa')
        return 0


def main():
    ap = argparse.ArgumentParser(
        description='P→D 변속 및 종방향 주행 단계별 시퀀서')
    ap.add_argument('--stop-after', choices=PHASES, default='brake',
                    help='어느 단계까지 진행할지 (기본 brake — 차 안 움직임)')
    ap.add_argument('--rate', type=float, default=50.0, help='발행 주기 Hz')
    ap.add_argument('--steer', type=float, default=0.0, help='조향 명령 [deg]')
    ap.add_argument('--eps-speed', type=int, default=150)

    ap.add_argument('--accel', type=float, default=0.5,
                    help='DRIVE 단계 가속 [m/s^2], 범위 -3.00..1.00')
    ap.add_argument('--brake', type=float, default=-3.0,
                    help='제동 명령 [m/s^2]. ARM/BRAKE/SHIFT/정차/PARK 전 단계가 '
                         '이 값을 공유한다. -3.00 이 CAN 필드 하한이자 최대 제동')

    ap.add_argument('--arm-timeout', type=float, default=10.0,
                    help='① ARM 체결 대기 [s] — eps_en_status·acc_en_status 가 '
                         '1 이 될 때까지')
    ap.add_argument('--brake-hold', type=float, default=2.0)
    ap.add_argument('--shift-timeout', type=float, default=12.0)
    ap.add_argument('--shift-confirm', type=int, default=5,
                    help='변속 완료 판정 — 목표 기어가 이 주기 수만큼 연속 '
                         '유지되어야 한다 (디바운스)')
    ap.add_argument('--shift-settle', type=float, default=1.0,
                    help='변속 완료 후 제동을 더 유지하는 시간 [s]. '
                         '리포트가 바뀐 시점과 실제로 물린 시점의 차이를 덮는다')
    ap.add_argument('--drive-secs', type=float, default=3.0)
    ap.add_argument('--decel-timeout', type=float, default=8.0)
    ap.add_argument('--disarm-secs', type=float, default=1.0)
    ap.add_argument('--estop-secs', type=float, default=2.0)

    ap.add_argument('--max-speed', type=float, default=15.0,
                    help='중단 임계 속도 (vehicle_speed raw, 단위 미확정)')
    ap.add_argument('--brk-min', type=float, default=1.0,
                    help='CAN 제동 성립 판정 기준 [kPa]')
    ap.add_argument('--stale', type=float, default=0.3,
                    help='리포트 정지 판정 [s]')
    ap.add_argument('--can-err-secs', type=float, default=1.0,
                    help='acc_user_can_err 연속 허용 시간 [s]')

    a = ap.parse_args(rospy.myargv(argv=sys.argv)[1:])

    if not -3.0 <= a.accel <= 1.0:
        ap.error('--accel 은 -3.00 .. 1.00 로 클램프된다 (commands_encode.hpp)')
    if a.brake < -3.0:
        print(f'⚠ --brake {a.brake} 는 commands_encode.hpp 의 '
              f'set_accel_dec_cmd 클램프에 걸려 -3.00 으로 잘려 나간다.')
        print('  더 강한 제동이 필요하면 그 클램프를 완화하고 재빌드해야 한다.')

    seq = Sequencer(a)
    try:
        return seq.run()
    except rospy.ROSInterruptException:
        seq.emergency('ROS 인터럽트')
        return 130
    except Exception as e:                                   # noqa: BLE001
        seq.emergency(f'예외: {e!r}')
        raise


if __name__ == '__main__':
    sys.exit(main())
