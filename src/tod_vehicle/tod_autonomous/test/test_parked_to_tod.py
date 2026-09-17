#!/usr/bin/env python3
"""완주(PARKED) 후 TOD 인수 — 제어권이 넘어가고 TOD 명령이 섀시까지 가는가.

goal 도착 → STOPPED → PARKING → PARKED 에서 follower 가 스스로 enable=false 를
발행한다(_release_control). 그 뒤 TOD 명령이 control_cmd_final 로 나가는지,
그리고 P 에 물린 차를 TOD 가 D 로 빼낼 수 있는지 확인한다.
"""
import os, sys, rospy
from std_msgs.msg import Bool
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from handover_sim import Sim, RATE

def main():
    rospy.init_node('test_parked_to_tod', anonymous=True, disable_signals=True)
    sim = Sim(); dt = 1.0 / RATE
    fails, oks = [], []
    def ck(c, m):
        (oks if c else fails).append(m); print(('  ✅ ' if c else '  ❌ ') + m)
    def spin(sec, tod=None, gear=5):
        for _ in range(int(sec * RATE)):
            sim.step(dt)
            if tod is not None: sim.tod_cmd(tod, gear=gear)
            rospy.sleep(dt)

    print('\n[1] 완주까지 주행 (55 m 직선)')
    spin(2.0); sim.pub_en.publish(Bool(data=True))
    for _ in range(70):
        spin(1.0)
        if sim.states[-1] == 'PARKED':
            break
    ck(sim.states[-1] == 'PARKED', f'PARKED 안착 (경로 {"→".join(sim.states[-5:])})')
    ck('STOPPED' in sim.states and 'PARKING' in sim.states, '정상 도착 경로를 거쳤다')

    print('\n[2] PARKED 에서 자동으로 제어권 반환')
    spin(2.0)
    ck(any(not v for _, v in sim.enable_msgs), 'follower 가 enable=false 를 발행했다')
    with sim.lock:
        ck(not sim.remote and sim.gear_cmd == 0,
           f'PARKED 명령 = 체결 해제 + P (remote={sim.remote}, gear={sim.gear_cmd})')

    print('\n[3] TOD 명령이 control_cmd_final 까지 가는가')
    mark = len(sim.final_cmds)
    spin(2.0, tod=0.0, gear=0)          # 조작자 접속, 아직 P
    got = sim.final_cmds[mark:]
    ck(bool(got), f'전환 후 control_cmd_final 이 흐른다 ({len(got)}건)')
    ck(bool(got) and all(r for _, _, r in got[-5:]),
       'TOD 의 remote_flag 가 그대로 전달된다 (EPS/ACC 재체결)')

    print('\n[4] TOD 가 P 에 물린 차를 D 로 빼낼 수 있는가')
    mark = len(sim.final_cmds)
    spin(4.0, tod=0.4, gear=5)          # 조작자가 D + 가속
    ck(sim.gear_cur == 5, f'기어가 D 로 바뀐다 (현재 {sim.gear_cur})')
    ck(sim.v > 0.3, f'차가 출발한다 v={sim.v:.2f} m/s')
    tail = sim.final_cmds[-3:]
    ck(bool(tail) and abs(tail[-1][1] - 0.4) < 1e-3,
       f'final 이 TOD 가속을 싣는다 (accel={tail[-1][1] if tail else None})')

    print('\n' + '=' * 60)
    print(f'통과 {len(oks)} / 실패 {len(fails)}')
    for f in fails: print('  실패: ' + f)
    return 1 if fails else 0

if __name__ == '__main__':
    sys.exit(main())
