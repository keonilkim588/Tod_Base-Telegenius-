#!/usr/bin/env python3
"""인계 후 재자율화 — 원격으로 벗어나면 어디까지 돌아올 수 있는가.

주행 중 인계의 완결은 "TOD 가 이어받아 주행 → 다시 자율" 이다. 재자율화
시점에 engage 게이트(정차·경로 5 m·방향 45°·RTK)를 다시 통과해야 하므로,
조작자가 경로를 벗어나면 돌아오지 못한다. 그 경계가 engage_ready 로
제대로 보고되는지, 복귀하면 실제로 재engage 되는지 본다.

실제 여유값은 실차에서만 나온다 (M0). 여기서는 상한 동작만 고정한다.
"""
import os, sys, rospy
from std_msgs.msg import Bool, String
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from handover_sim import Sim, RATE

def main():
    rospy.init_node('test_reengage', anonymous=True, disable_signals=True)
    sim = Sim(); dt = 1.0 / RATE
    ready = {'v': None}
    rospy.Subscriber('/autonomous/engage_ready', String,
                     lambda m: ready.__setitem__('v', m.data))

    fails, oks = [], []
    def ck(c, m):
        (oks if c else fails).append(m); print(('  ✅ ' if c else '  ❌ ') + m)
    def spin(sec, tod=None):
        for _ in range(int(sec * RATE)):
            sim.step(dt)
            if tod is not None: sim.tod_cmd(tod)
            rospy.sleep(dt)

    print('\n[1] 주행 → 인계 완료')
    spin(2.0); sim.pub_en.publish(Bool(data=True)); spin(10.0)
    ck(sim.states[-1] == 'TRACKING', f'TRACKING (현재 {sim.states[-1]})')
    sim.pub_ho.publish(Bool(data=True))
    for _ in range(40):
        spin(0.5, tod=0.5)
        if sim.states[-1] == 'IDLE':
            break
    ck(sim.states[-1] == 'IDLE', f'인계 완료 (현재 {sim.states[-1]})')

    print('\n[2] 조작자가 정차 — 경로 위라면 재자율화 가능')
    for _ in range(60):
        spin(0.2, tod=-3.0)
        if sim.v < 0.1: break
    spin(2.0)
    ck(ready['v'] == '', f'경로 위·정차 → 재engage 가능 (값={ready["v"]!r})')

    print('\n[3] 원격으로 경로를 벗어나면 못 돌아온다')
    sim.y_off = 6.0                      # 상한(경로 5 m / CTE 2 m)을 넘긴다
    spin(2.0)
    ck(bool(ready['v']), f'차단 사유 보고 (값={ready["v"]!r})')
    sim.pub_en.publish(Bool(data=True)); spin(4.0)
    ck(sim.states[-1] == 'IDLE',
       f'벗어난 채로는 engage 안 됨 (현재 {sim.states[-1]})')
    # 켠 채로 두면 경로에 돌아오는 순간 자동으로 engage 된다(설계대로).
    # 여기서는 engage_ready 값을 따로 보려고 일단 끈다.
    sim.pub_en.publish(Bool(data=False)); spin(1.0)

    print('\n[4] 경로로 복귀하면 재자율화된다')
    sim.y_off = 0.0
    spin(2.0)
    ck(ready['v'] == '', f'복귀 → 재engage 가능 (값={ready["v"]!r})')
    sim.pub_en.publish(Bool(data=True)); spin(8.0)
    ck(sim.states[-1] in ('TRACKING', 'APPROACH'),
       f'재자율화 성공 (현재 {sim.states[-1]})')
    ck(sim.v > 0.3, f'주행 재개 v={sim.v:.2f} m/s')

    print('\n' + '=' * 60)
    print(f'통과 {len(oks)} / 실패 {len(fails)}')
    for f in fails: print('  실패: ' + f)
    return 1 if fails else 0

if __name__ == '__main__':
    sys.exit(main())
