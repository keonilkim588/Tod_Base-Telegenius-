#!/usr/bin/env python3
"""HANDOVER 나머지 경로 — 인계 중 [정지], TOD 미도래 타임아웃 종단."""
import os, sys, rospy
from std_msgs.msg import Bool
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from handover_sim import Sim, RATE

def main():
    rospy.init_node('test_handover2', anonymous=True, disable_signals=True)
    sim = Sim(); dt = 1.0 / RATE
    fails, oks = [], []
    def ck(c, m):
        (oks if c else fails).append(m); print(('  ✅ ' if c else '  ❌ ') + m)
    def spin(sec, tod=None):
        for _ in range(int(sec * RATE)):
            sim.step(dt)
            if tod is not None: sim.tod_cmd(tod)
            rospy.sleep(dt)

    print('\n[A] 주행 → TOD 복귀 → 인계 중 [정지] (즉시 경로)')
    spin(2.0); sim.pub_en.publish(Bool(data=True)); spin(10.0)
    ck(sim.states[-1] == 'TRACKING', f'TRACKING (현재 {sim.states[-1]})')
    sim.pub_ho.publish(Bool(data=True)); spin(1.0)
    ck(sim.states[-1] == 'HANDOVER', f'HANDOVER 진입 (현재 {sim.states[-1]})')
    sim.pub_stop.publish(Bool(data=True)); spin(1.0)
    ck('ABORT' in sim.states, f'[정지] → ABORT 로 빠짐 (경로 {"→".join(sim.states[-4:])})')
    spin(6.0)
    ck(sim.states[-1] == 'IDLE', f'정차 후 IDLE (현재 {sim.states[-1]})')
    with sim.lock:
        ck(not sim.remote, 'IDLE 에서 체결 해제 (remote_flag=false)')

    print('\n[B] TOD 가 끝내 오지 않으면 파킹으로 종단')
    n_en = len(sim.enable_msgs)
    sim.pub_en.publish(Bool(data=True)); spin(10.0)
    ck(sim.states[-1] == 'TRACKING', f'재주행 TRACKING (현재 {sim.states[-1]})')
    sim.pub_ho.publish(Bool(data=True)); spin(1.0)
    ck(sim.states[-1] == 'HANDOVER', f'HANDOVER 진입 (현재 {sim.states[-1]})')
    spin(12.0)   # handover_timeout_s = 3.0 으로 낮춰서 실행한다
    ck('PARKING' in sim.states[-4:] or 'PARKED' in sim.states[-4:],
       f'타임아웃 → 파킹 종단 (경로 {"→".join(sim.states[-4:])})')
    ck(sim.states[-1] == 'PARKED', f'PARKED 안착 (현재 {sim.states[-1]})')
    with sim.lock:
        ck(not sim.remote, 'PARKED 에서 체결 해제 (EPS/ACC 물린 채 방치 안 함)')
    ck(any(not v for _, v in sim.enable_msgs[n_en:]),
       '종단 후 제어권 반환 (enable=false)')

    print('\n' + '=' * 60)
    print(f'통과 {len(oks)} / 실패 {len(fails)}')
    for f in fails: print('  실패: ' + f)
    return 1 if fails else 0

if __name__ == '__main__':
    sys.exit(main())
