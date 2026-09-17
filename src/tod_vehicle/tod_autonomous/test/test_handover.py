#!/usr/bin/env python3
"""HANDOVER 인계 시퀀스 — 제동·정차·TOD 대기·인계 전 구간."""
import os, sys, math, rospy
from std_msgs.msg import Bool
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from handover_sim import Sim, RATE, X0

def main():
    rospy.init_node('test_handover', anonymous=True, disable_signals=True)
    sim = Sim()
    dt = 1.0 / RATE
    fails, oks = [], []
    def ck(cond, msg):
        (oks if cond else fails).append(msg)
        print(('  ✅ ' if cond else '  ❌ ') + msg)

    def spin(sec, tod_accel=None):
        n = int(sec * RATE)
        for _ in range(n):
            sim.step(dt)
            if tod_accel is not None:
                sim.tod_cmd(tod_accel)
            rospy.sleep(dt)

    print('\n[1] 기동 대기 · engage')
    spin(2.0)
    sim.pub_en.publish(Bool(data=True))
    spin(8.0)
    ck('TRACKING' in sim.states, f'TRACKING 진입 (경로: {"→".join(sim.states)})')
    spin(4.0)
    v0 = sim.v
    ck(v0 > 0.8, f'주행 중 속도 {v0:.2f} m/s')

    print('\n[2] [TOD 복귀] — 제동 시작')
    n_en = len(sim.enable_msgs)
    sim.pub_ho.publish(Bool(data=True))
    spin(1.0)
    ck(sim.states[-1] == 'HANDOVER', f'HANDOVER 진입 (현재 {sim.states[-1]})')
    with sim.lock:
        a, rem = sim.accel_cmd, sim.remote
    ck(a < -1.0, f'제동 명령 {a:+.2f} m/s^2')
    ck(rem, 'remote_flag 유지 (체결 유지 — 풀면 제동이 안 먹는다)')

    print('\n[3] 정차 후 TOD 대기 (인계하면 안 됨)')
    spin(8.0)
    ck(sim.v < 0.2, f'정차 완료 v={sim.v:.2f}')
    ck(sim.states[-1] == 'HANDOVER', f'TOD 없으면 계속 대기 (현재 {sim.states[-1]})')
    ck(len(sim.enable_msgs) == n_en, 'TOD 미수신 중에는 제어권을 넘기지 않는다')
    with sim.lock:
        ck(sim.accel_cmd < -1.0, f'대기 중에도 제동 유지 {sim.accel_cmd:+.2f}')

    print('\n[4] TOD 명령 — 가속 0 이면 아직 인계 안 함')
    spin(2.0, tod_accel=0.0)
    ck(sim.states[-1] == 'HANDOVER', '신선하지만 가속 0 → 인계 보류')
    ck(len(sim.enable_msgs) == n_en, '가속 0 에서는 enable=false 미발행')

    print('\n[5] TOD 가속 인가 → 인계')
    spin(2.0, tod_accel=0.5)
    got_false = [t for t, v in sim.enable_msgs[n_en:] if not v]
    ck(bool(got_false), 'enable=false 발행 (제어권 이전)')
    ck(sim.states[-1] == 'IDLE', f'인계 후 IDLE (현재 {sim.states[-1]})')
    tail = [c for c in sim.final_cmds[-10:]]
    ck(bool(tail) and abs(tail[-1][1] - 0.5) < 1e-3,
       f'control_cmd_final 이 TOD 명령을 싣는다 (accel={tail[-1][1] if tail else None})')

    print('\n' + '=' * 60)
    print(f'통과 {len(oks)} / 실패 {len(fails)}')
    for f in fails:
        print('  실패: ' + f)
    return 1 if fails else 0

if __name__ == '__main__':
    sys.exit(main())
