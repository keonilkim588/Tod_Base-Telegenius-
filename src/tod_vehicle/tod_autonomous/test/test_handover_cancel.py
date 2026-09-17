#!/usr/bin/env python3
"""인계 취소 — 감속 중에만 되돌릴 수 있어야 한다.

주행 중 [ToD 요청] 을 잘못 눌렀을 때 주행을 이어갈 수 있게 하는 경로.
취소가 허용되는 구간(감속 중)과 거부되는 구간(정차 후 인계 대기)이
정확히 갈리는지, 그리고 취소 후 주행이 실제로 재개되는지 본다.
"""
import os, sys, rospy
from std_msgs.msg import Bool, String
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from handover_sim import Sim, RATE

def main():
    rospy.init_node('test_handover_cancel', anonymous=True, disable_signals=True)
    sim = Sim(); dt = 1.0 / RATE
    can = {'v': None}
    rospy.Subscriber('/autonomous/handover_cancelable', Bool,
                     lambda m: can.__setitem__('v', bool(m.data)))
    pub_cancel = rospy.Publisher('/autonomous/handover_cancel', Bool, queue_size=1)

    fails, oks = [], []
    def ck(c, m):
        (oks if c else fails).append(m); print(('  ✅ ' if c else '  ❌ ') + m)
    def spin(sec, tod=None):
        for _ in range(int(sec * RATE)):
            sim.step(dt)
            if tod is not None: sim.tod_cmd(tod)
            rospy.sleep(dt)

    print('\n[A] 감속 중 취소 → 주행 재개')
    spin(2.0); sim.pub_en.publish(Bool(data=True)); spin(10.0)
    ck(sim.states[-1] == 'TRACKING', f'TRACKING (현재 {sim.states[-1]})')
    ck(can['v'] is not True, f'주행 중에는 취소 대상 아님 (cancelable={can["v"]})')

    sim.pub_ho.publish(Bool(data=True)); spin(0.4)
    ck(sim.states[-1] == 'HANDOVER', f'HANDOVER 진입 (현재 {sim.states[-1]})')
    ck(can['v'] is True, f'감속 중 → 취소 가능 (cancelable={can["v"]})')
    v_mid = sim.v
    ck(v_mid > 0.3, f'아직 감속 중 v={v_mid:.2f}')

    pub_cancel.publish(Bool(data=True)); spin(0.5)
    ck(sim.states[-1] == 'TRACKING', f'취소 → TRACKING 복귀 (현재 {sim.states[-1]})')
    ck(can['v'] is False, f'복귀 후 취소 대상 아님 (cancelable={can["v"]})')
    with sim.lock:
        ck(sim.remote and sim.gear_cmd == 5,
           f'체결·기어 D 유지 (remote={sim.remote}, gear={sim.gear_cmd})')
    spin(4.0)
    ck(sim.v > v_mid, f'주행 재개 — 속도 회복 {v_mid:.2f} → {sim.v:.2f} m/s')

    print('\n[B] 정차 후 취소 → 거부')
    sim.pub_ho.publish(Bool(data=True)); spin(0.4)
    ck(sim.states[-1] == 'HANDOVER', f'다시 HANDOVER (현재 {sim.states[-1]})')
    spin(6.0)                                   # 정차 + 제동 유지까지
    ck(sim.v < 0.2, f'정차 완료 v={sim.v:.2f}')
    ck(can['v'] is False, f'정차 후 → 취소 불가 (cancelable={can["v"]})')

    pub_cancel.publish(Bool(data=True)); spin(1.0)
    ck(sim.states[-1] == 'HANDOVER', f'취소 거부 — HANDOVER 유지 (현재 {sim.states[-1]})')
    with sim.lock:
        ck(sim.accel_cmd < -1.0, f'거부 후에도 제동 유지 {sim.accel_cmd:+.2f}')

    print('\n[C] 거부된 뒤에도 정상 인계는 된다')
    spin(2.0, tod=0.5)
    ck(sim.states[-1] == 'IDLE', f'TOD 가속 → 인계 완료 (현재 {sim.states[-1]})')
    ck(any(not v for _, v in sim.enable_msgs), 'enable=false 발행')

    print('\n[D] 인계 전 구간에서 주행 중 P 요청이 나가지 않는다')
    # 시뮬레이터는 control_cmd_final 을 따라가므로 follower 가 낸 기어를 본다.
    gears_while_moving = []
    sim.pub_en.publish(Bool(data=True)); spin(9.0)
    ck(sim.states[-1] == 'TRACKING', f'재주행 (현재 {sim.states[-1]})')
    sim.pub_ho.publish(Bool(data=True))
    for _ in range(30):                       # 감속~정차~인계 전 구간
        spin(0.2, tod=0.5)
        if sim.v > 0.2:
            with sim.lock:
                gears_while_moving.append(sim.gear_cmd)
        if sim.states[-1] == 'IDLE':
            break
    ck(bool(gears_while_moving), f'주행 중 표본 {len(gears_while_moving)}개 확보')
    # probe 가드는 2026-09-02 원복됨. 여기서 보는 것은 follower 가 애초에
    # P 를 요청하지 않는가 하나뿐이다.
    ck(all(g != 0 for g in gears_while_moving),
       f'★ follower 가 주행 중 P(0) 를 요청하지 않는다 (관측된 기어 {sorted(set(gears_while_moving))})')

    print('\n' + '=' * 60)
    print(f'통과 {len(oks)} / 실패 {len(fails)}')
    for f in fails: print('  실패: ' + f)
    return 1 if fails else 0

if __name__ == '__main__':
    sys.exit(main())
