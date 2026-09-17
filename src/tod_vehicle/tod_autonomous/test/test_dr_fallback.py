#!/usr/bin/env python3
"""DR 폴백 — follower 측 게이트 검증 (설계 docs/dr_fallback_design.md §4·§10).

localization 이 열화 구간에서 pose 를 추측항법으로 대체하면, follower 는
그것을 pose_source 로 알고 **주행을 계속한다.** 그 대신 세 가지를 건다:
예산 · 속도 상한 · 종점 잠금. 여기서는 그 판정만 본다
(DR 전파·헤딩 게이트·복귀 처리 자체는 `waypoint_lib.py --selftest` 34항목).

★ 반드시 격리 마스터(11312)에서. run_tests.sh 가 띄운다.

핵심은 첫 두 케이스다 — 같은 열화에서 **DR 이 없으면 서고, 있으면 간다.**
"""
import os, sys, rospy
from std_msgs.msg import Bool
from tod_msgs.msg import ControlCmd
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from handover_sim import Sim, RATE, X0, Y0

SRC_FIXED, SRC_DR, SRC_INVALID = 0, 1, 2


def main():
    rospy.init_node('test_dr_fallback', anonymous=True, disable_signals=True)
    sim = Sim(); dt = 1.0 / RATE
    fails, oks = [], []
    # follower 가 명령한 목표속도. sim.auto_cmds 는 가속만 들고 있어서
    # 여기서 따로 받는다 (공용 구조를 건드리지 않는다).
    vrefs = []
    rospy.Subscriber('/autonomous/control_cmd', ControlCmd,
                     lambda m: vrefs.append(float(m.velocity)), queue_size=50)

    def ck(c, m):
        (oks if c else fails).append(m); print(('  ✅ ' if c else '  ❌ ') + m)

    def spin(sec):
        for _ in range(int(sec * RATE)):
            sim.step(dt); rospy.sleep(dt)

    def restart():
        """세션을 IDLE 로 되돌리고 정상 상태에서 다시 출발시킨다."""
        sim.pub_en.publish(Bool(data=False)); spin(1.5)
        sim.x, sim.v, sim.y_off = X0, 0.0, 0.0
        sim.fixq, sim.pose_src = 4, SRC_FIXED
        sim.dr = [0.0, 0.0, 0.0, 1.0]
        spin(1.5)
        sim.pub_en.publish(Bool(data=True))
        for _ in range(40):
            spin(0.5)
            if sim.states[-1] in ('TRACKING', 'APPROACH'):
                return True
        return False

    budget = rospy.get_param('/waypoint_follower_node/dr_budget_s', 10.0)
    vmax   = rospy.get_param('/waypoint_follower_node/dr_speed_max', 1.0)
    lock_m = rospy.get_param('/waypoint_follower_node/dr_goal_lockout_m', 15.0)
    print(f'\n파라미터: 예산 {budget:g}s · 속도상한 {vmax:g} m/s · 종점잠금 {lock_m:g} m')

    # ── [1] 대조군 — DR 이 없으면 열화에 선다 (= 기존 동작) ──────────
    print('\n[1] 대조군 · pose_source 미발행(DR 없음) → 열화에 제동 정차')
    ck(restart(), f'주행 시작 (상태 {sim.states[-1]})')
    sim.pose_src = None          # localization 이 dr_enabled=false 인 상태
    sim.fixq = 5                 # RTK Float 로 열화
    spin(3.0)
    ck(sim.states[-1] == 'LOST', f'LOST 로 전이 (현재 {sim.states[-1]})')

    # ── [2] 본 시나리오 — DR 이 같은 열화를 통과시킨다 ──────────────
    print('\n[2] pose_source=DR · 예산 내 → 주행 유지 (이 기능의 전부)')
    ck(restart(), f'주행 재개 (상태 {sim.states[-1]})')
    x0 = sim.x
    sim.fixq = 5
    sim.pose_src = SRC_DR
    sim.dr = [2.0, 2.0, 0.0, 1.0]        # 경과 2 s, 게이트 정상
    spin(4.0)
    ck(sim.states[-1] in ('TRACKING', 'APPROACH'),
       f'열화에도 주행 유지 (현재 {sim.states[-1]})')
    ck(sim.x > x0 + 0.5, f'실제로 전진했다 ({sim.x - x0:+.2f} m)')

    # ── [3] 속도 상한 ────────────────────────────────────────────────
    print('\n[3] DR 중 속도 상한')
    # 먼저 정상 주행에서 경로 목표속도가 상한보다 높은지 확인한다 —
    # 그렇지 않으면 이 검사는 아무것도 검증하지 못한다.
    sim.fixq, sim.pose_src = 4, SRC_FIXED
    spin(3.0); del vrefs[:]; spin(2.0)
    v_normal = max(vrefs) if vrefs else 0.0
    ck(v_normal > vmax + 1e-6,
       f'대조: 정상 주행의 목표속도 {v_normal:.2f} > 상한 {vmax:g} m/s')
    sim.fixq = 5
    sim.pose_src = SRC_DR
    sim.dr = [2.0, 2.0, 0.0, 1.0]
    spin(2.0); del vrefs[:]; spin(2.0)
    v_dr = max(vrefs) if vrefs else -1.0
    ck(v_dr <= vmax + 1e-6,
       f'DR 중 목표속도 {v_dr:.2f} ≤ 상한 {vmax:g} m/s')

    # ── [4] 예산 초과 → 제동 정차 ────────────────────────────────────
    print('\n[4] 예산 초과 → LOST')
    sim.dr = [budget + 1.0, 20.0, 0.0, 1.0]
    spin(3.0)
    ck(sim.states[-1] == 'LOST', f'LOST 로 전이 (현재 {sim.states[-1]})')

    # ── [5] 헤딩 게이트 실패 → 즉시 제동 ─────────────────────────────
    print('\n[5] 헤딩 게이트 실패(gate_ok=0) → LOST')
    ck(restart(), f'주행 재개 (상태 {sim.states[-1]})')
    sim.fixq = 5
    sim.pose_src = SRC_DR
    sim.dr = [1.0, 1.0, 0.0, 0.0]        # 예산은 남았지만 게이트 실패
    spin(3.0)
    ck(sim.states[-1] == 'LOST', f'LOST 로 전이 (현재 {sim.states[-1]})')

    # ── [6] DR 중단 선언(INVALID)은 Fixed 여도 세운다 ────────────────
    print('\n[6] pose_source=INVALID · fix_quality=4 → LOST')
    print('    (복귀 점프 과대 등으로 DR 이 스스로 중단한 경우. 품질이')
    print('     돌아왔어도 방금까지 쓰던 위치가 틀렸다는 뜻이다)')
    ck(restart(), f'주행 재개 (상태 {sim.states[-1]})')
    sim.fixq = 4
    sim.pose_src = SRC_INVALID
    sim.dr = [5.0, 5.0, 3.2, 1.0]
    spin(3.0)
    ck(sim.states[-1] == 'LOST', f'LOST 로 전이 (현재 {sim.states[-1]})')

    # ── [7] pose_source 두절 → DR 을 신뢰하지 않는다 ─────────────────
    print('\n[7] pose_source 두절(localization DR 자멸) → LOST')
    ck(restart(), f'주행 재개 (상태 {sim.states[-1]})')
    sim.fixq = 5
    sim.pose_src = SRC_DR
    sim.dr = [1.0, 1.0, 0.0, 1.0]
    spin(2.0)
    ck(sim.states[-1] in ('TRACKING', 'APPROACH'), 'DR 로 주행 중')
    sim.pose_src = None                  # 발행이 끊긴다
    spin(3.0)
    ck(sim.states[-1] == 'LOST',
       f'두절 후 LOST (현재 {sim.states[-1]})')

    # ── [8] 종점 잠금 ────────────────────────────────────────────────
    print(f'\n[8] 종점 {lock_m:g} m 안에서는 DR 로 진행하지 않는다')
    ck(restart(), f'주행 재개 (상태 {sim.states[-1]})')
    # test_1 은 55 m 직선. 종점 잠금 안쪽으로 옮긴다.
    sim.x = X0 + 55.0 - (lock_m - 3.0)
    spin(1.0)
    sim.fixq = 5
    sim.pose_src = SRC_DR
    sim.dr = [1.0, 1.0, 0.0, 1.0]        # 예산·게이트는 정상
    spin(3.0)
    ck(sim.states[-1] == 'LOST',
       f'종점 근처 열화 → LOST (현재 {sim.states[-1]})')

    # ── [9] DR 위치로는 새 주행을 시작하지 않는다 ────────────────────
    print('\n[9] engage 관문 — DR 위치에서는 출발 금지')
    sim.pub_en.publish(Bool(data=False)); spin(1.5)
    sim.x, sim.v, sim.y_off = X0, 0.0, 0.0
    sim.fixq = 5
    sim.pose_src = SRC_DR
    sim.dr = [1.0, 1.0, 0.0, 1.0]
    spin(1.5)
    sim.pub_en.publish(Bool(data=True))
    spin(4.0)
    ck(sim.states[-1] == 'IDLE',
       f'IDLE 유지 — 출발하지 않는다 (현재 {sim.states[-1]})')

    # ── [10] 정상 복귀 ───────────────────────────────────────────────
    print('\n[10] Fixed 복귀 후 정상 주행')
    ck(restart(), f'복귀 후 주행 (상태 {sim.states[-1]})')

    print(f'\n{"="*60}\n통과 {len(oks)} / 실패 {len(fails)}')
    for m in fails:
        print(f'  실패: {m}')
    return 1 if fails else 0


if __name__ == '__main__':
    try:
        sys.exit(main())
    except Exception as e:
        import traceback; traceback.print_exc()
        sys.exit(2)
