#!/usr/bin/env python3
"""/autonomous/engage_ready — 차량 측 모드 매니저의 [자율주행] 버튼 게이트.

engage_block 과 달리 "아직 켜지 않은 상태에서 지금 켜면 되는가" 를 답해야 한다.
UI 가 이 값을 받아쓰기만 하므로, 여기가 틀리면 버튼이 헛돌거나(눌러도 안 감)
반대로 못 갈 상황에 열려 조작자가 제어를 잃는다.
"""
import os, sys, rospy
from std_msgs.msg import Bool, String
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from handover_sim import Sim, RATE, X0, Y0

def main():
    rospy.init_node('test_engage_ready', anonymous=True, disable_signals=True)
    sim = Sim(); dt = 1.0 / RATE
    ready = {'v': None}
    rospy.Subscriber('/autonomous/engage_ready', String,
                     lambda m: ready.__setitem__('v', m.data))
    fails, oks = [], []
    def ck(c, m):
        (oks if c else fails).append(m); print(('  ✅ ' if c else '  ❌ ') + m)
    def spin(sec):
        for _ in range(int(sec * RATE)):
            sim.step(dt); rospy.sleep(dt)

    print('\n[1] 정상 조건 — 경로 시작점, 정차, RTK Fixed')
    spin(3.0)
    ck(ready['v'] == '', f'준비됨으로 발행 (값={ready["v"]!r})')
    ck(not sim.enable_msgs, '아직 자율주행을 켜지 않았다 (engage_block 과 다른 지점)')

    print('\n[2] 경로에서 멀리 떨어뜨리면 사유가 실린다')
    sim.x = X0 + 40.0; sim.y_off = 30.0     # 경로에서 30 m 옆
    spin(3.0)
    ck(bool(ready['v']) and ('떨어짐' in ready['v'] or '이탈' in ready['v']),
       f'차단 사유 발행 (값={ready["v"]!r})')

    print('\n[3] 되돌리면 다시 준비됨')
    sim.x = X0; sim.y_off = 0.0
    spin(3.0)
    ck(ready['v'] == '', f'준비됨 복귀 (값={ready["v"]!r})')

    print('\n[4] 주행 중에는 "진행 중" — 새로 켤 여지가 없다')
    sim.pub_en.publish(Bool(data=True))
    spin(9.0)
    ck(sim.states[-1] == 'TRACKING', f'TRACKING (현재 {sim.states[-1]})')
    ck(bool(ready['v']) and '진행 중' in ready['v'],
       f'진행 중으로 발행 (값={ready["v"]!r})')

    print('\n[5] 인계 후 — TOD 가 몰고 있는 동안은 다시 켤 수 없다')
    sim.pub_ho.publish(Bool(data=True))
    for _ in range(40):
        spin(0.5); sim.tod_cmd(0.5)
        if sim.states[-1] == 'IDLE':
            break
    spin(2.0)
    ck(sim.states[-1] == 'IDLE', f'인계 완료 IDLE (현재 {sim.states[-1]})')
    # 인계 직후 TOD 가 가속 중이므로 속도 게이트에 걸려야 한다.
    ck(bool(ready['v']) and '속도' in ready['v'],
       f'TOD 주행 중에는 차단 (값={ready["v"]!r})')

    print('\n[6] TOD 가 세우면 다시 준비됨')
    for _ in range(60):
        spin(0.2); sim.tod_cmd(-3.0)   # 조작자가 제동
        if sim.v < 0.1:
            break
    spin(2.0)
    ck(sim.v < 0.2, f'정차 v={sim.v:.2f}')
    ck(ready['v'] == '', f'준비됨 복귀 (값={ready["v"]!r})')

    print('\n' + '=' * 60)
    print(f'통과 {len(oks)} / 실패 {len(fails)}')
    for f in fails: print('  실패: ' + f)
    return 1 if fails else 0

if __name__ == '__main__':
    sys.exit(main())
