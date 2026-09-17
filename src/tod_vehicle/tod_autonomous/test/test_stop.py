#!/usr/bin/env python3
"""[정지] 경로 회귀 — 주행 중 정지가 제동(ABORT)으로 처리되는가.

_cb_stop 이 콜백에서 상태를 직접 바꾸던 시절에는 제어 루프의
"enable=false → IDLE" 규칙과 경합해 ABORT 가 IDLE 로 덮일 수 있었다.
그러면 제동 없이 굴러간다 — 정지를 눌렀는데 안 서는 실패다.
"""
import os, sys, rospy
from std_msgs.msg import Bool, String
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from handover_sim import Sim, RATE, X0

def main():
    rospy.init_node('test_stop', anonymous=True, disable_signals=True)
    sim = Sim(); dt = 1.0 / RATE
    # 실패했을 때 왜 engage 가 안 됐는지 바로 알 수 있게 사유를 같이 찍는다.
    diag = {'ready': None}
    rospy.Subscriber('/autonomous/engage_ready', String,
                     lambda m: diag.__setitem__('ready', m.data))
    fails, oks = [], []
    def ck(c, m):
        (oks if c else fails).append(m); print(('  ✅ ' if c else '  ❌ ') + m)
    def spin(sec):
        for _ in range(int(sec * RATE)):
            sim.step(dt); rospy.sleep(dt)

    # 여러 번 반복해 경합이 남아 있으면 드러나게 한다
    N = 5
    print(f'\n[정지] 주행 중 정지 {N}회 반복 — 매번 ABORT 로 제동해야 한다')
    for i in range(N):
        sim.x = X0            # 매 회차 경로 시작으로 되돌린다 (55 m 직선)
        spin(1.0)
        sim.pub_en.publish(Bool(data=True))
        spin(9.0)
        if sim.states[-1] != 'TRACKING':
            ck(False, f'{i+1}회차: TRACKING 진입 실패 (현재 {sim.states[-1]}, '
                      f'engage_ready={diag["ready"]!r}, v={sim.v:.2f}, '
                      f'x={sim.x:.1f}, gear={sim.gear_cur})')
            continue
        v_before = sim.v
        mark = len(sim.states)
        cmark = len(sim.auto_cmds)
        sim.pub_stop.publish(Bool(data=True))
        spin(0.6)
        seen = sim.states[mark:]
        # 명령 이력을 본다 — ABORT 는 0.5s 만에 끝나므로 마지막 한 샘플만
        # 보면 IDLE 의 0 을 잡는다.
        brakes = [a for _, a, _ in sim.auto_cmds[cmark:] if a < -1.0]
        ok = ('ABORT' in seen) and len(brakes) >= 3
        ck(ok, f'{i+1}회차: v={v_before:.2f} → ABORT 제동 명령 {len(brakes)}회 '
               f'(최저 {min(brakes) if brakes else 0:+.2f}) '
               f'전이 {"→".join(seen) or "없음"}')
        spin(6.0)
        ck(sim.states[-1] == 'IDLE' and sim.v < 0.2,
           f'{i+1}회차: 정차 후 IDLE (현재 {sim.states[-1]}, v={sim.v:.2f})')

    print('\n' + '=' * 60)
    print(f'통과 {len(oks)} / 실패 {len(fails)}')
    for f in fails: print('  실패: ' + f)
    return 1 if fails else 0

if __name__ == '__main__':
    sys.exit(main())
