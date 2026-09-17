#!/usr/bin/env python3
"""패널 인터락 — [자율주행 실행] 이 사실에 근거해 잠기는가.

예전에는 조작자 점유를 명령 흐름으로 추정했고(remote_flag 신선도 또는
EPS/ACC 체결), engage 조건은 아예 보지 않았다. 둘 다 실제 사고 경로다:

  · 조작자가 접속·START 만 하고 조이스틱을 안 잡으면 → 안 잠김 →
    합의 없이 제어권을 뺏고, 조작자는 그 사실을 알 수 없다
  · 링크가 죽었는데 EPS/ACC 가 물린 채 남으면 → 영구히 잠김
  · 방향이 180° 틀어져 있어도 버튼은 눌렸다 (engage_block 검사가
    켜기 전에는 항상 빈 값이라 성립하지 않았다)

이제 제어권·세션·링크 생존·engage_ready 를 직접 본다.
"""
import os, sys, time

os.environ.setdefault('QT_QPA_PLATFORM', 'offscreen')
SCRIPTS = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'scripts')
sys.path.insert(0, os.path.abspath(SCRIPTS))

import rospy                                    # noqa: E402
from std_msgs.msg import Bool, String, UInt8     # noqa: E402
from PyQt5.QtWidgets import QApplication         # noqa: E402
import waypoint_panel_node as wp                 # noqa: E402

try:
    from tod_msgs.msg import Status, ProbeVehicleData
except ImportError:
    Status = ProbeVehicleData = None


def main():
    panel = wp.WaypointPanel()
    app = QApplication.instance()

    pub_ready = rospy.Publisher('/autonomous/engage_ready', String,
                                queue_size=1, latch=True)
    pub_auth = rospy.Publisher('/autonomous/status', String,
                               queue_size=1, latch=True)
    pub_link = rospy.Publisher('/tod/operator_link_ok', Bool,
                               queue_size=1, latch=True)
    pub_state = rospy.Publisher('/autonomous/follower_state', String,
                                queue_size=1, latch=True)
    pub_fixq = rospy.Publisher('/Vehicle/kona/interface/fix_quality', UInt8,
                               queue_size=1, latch=True)
    pub_sess = rospy.Publisher('/Vehicle/Manager/status_msg', Status,
                               queue_size=1, latch=True) if Status else None
    pub_pvd = rospy.Publisher('/Vehicle/kona/interface/probe_vehicle_data',
                              ProbeVehicleData, queue_size=1,
                              latch=True) if ProbeVehicleData else None
    from tod_msgs.msg import ControlCmd
    pub_cmd = rospy.Publisher('/Vehicle/Control/control_cmd_data', ControlCmd,
                              queue_size=1)

    def pump(sec):
        t0 = time.time()
        while time.time() - t0 < sec:
            app.processEvents(); time.sleep(0.02)

    def scene(ready='', auth='TOD', link=True, session=0, engaged=False,
              cmd=None, accel=0.0, steer_sweep=False, autonomous=False):
        """cmd: None=명령 없음, True/False=그 remote_flag 로 명령을 흘린다
        accel: 가속 명령 값,  steer_sweep: 조향을 움직인다
        autonomous: 제어권이 자율인가 (vehicle_mode_status 1 vs 2)"""
        pub_ready.publish(String(data=ready))
        pub_auth.publish(String(data=auth))
        pub_link.publish(Bool(data=link))
        pub_state.publish(String(data='IDLE'))
        pub_fixq.publish(UInt8(data=4))
        if pub_sess:
            m = Status(); m.tod_status = session; pub_sess.publish(m)
        if pub_pvd:
            p = ProbeVehicleData()
            # 실물 probe 와 같은 규칙: 0 미체결 / 1 체결·자율 / 2 체결·원격
            p.vehicle_mode_status = (0 if not engaged
                                     else (1 if autonomous else 2))
            p.velocity = 0
            pub_pvd.publish(p)
        if cmd is not None:
            panel._tod_steer_hist.clear()
            c = ControlCmd(); c.remote_flag = bool(cmd)
            c.acceleration = accel
            for i in range(6):
                c.header.stamp = rospy.Time.now()
                c.control.steering_angle = (i * 10.0) if steer_sweep else 0.0
                pub_cmd.publish(c); pump(0.05)
        pump(0.7)

    fails, oks = [], []
    def ck(c, m):
        (oks if c else fails).append(m); print(('  ✅ ' if c else '  ❌ ') + m)

    # 경로를 실제로 하나 물려야 '경로 미로드' 로 잠기지 않는다
    panel.route_loaded = True
    print('\n[A] engage 조건이 게이트에 반영되는가')
    scene(ready='')
    ck(panel.btn_auto.isEnabled(), '조건 충족 → 활성')

    scene(ready='방향 불일치 -179.9°')
    ck(not panel.btn_auto.isEnabled(), '방향 불일치 → 잠김 (예전엔 눌렸다)')
    ck('179.9' in panel.btn_auto.toolTip(),
       f'툴팁에 사유 표시 ({panel.btn_auto.toolTip()!r})')

    print('\n[B] 조작자가 잡고 있어도 자율주행 복귀를 막지 않는다 (2026-09-02 정책)')
    scene(ready='', session=2)
    ck(panel.btn_auto.isEnabled(),
       '★ 잠그지 않는다 — 조건만 맞으면 차량 측이 복귀할 수 있다')
    ck('움직일 수 있는' in panel.btn_auto.toolTip(),
       f'다만 조작자가 있다는 사실은 알린다 ({panel.btn_auto.toolTip()[:40]!r}…)')
    label, _, hold = panel._remote_state()
    ck(label == '제어 중' and hold, f'표시는 제어 중 유지 ({label!r})')

    print('\n[C] 링크가 죽었으면 EPS/ACC 가 물려 있어도 잠그지 않는다')
    scene(ready='', session=2, engaged=True, link=False)
    ck(panel.btn_auto.isEnabled(),
       '링크 두절 → 활성 (예전엔 mode_status==2 로 영구히 잠겼다)')

    print('\n[D] 제어권이 이미 자율이면 뺏을 것이 없다')
    scene(ready='', auth='AUTONOMOUS', session=2, engaged=True)
    ck(panel.btn_auto.isEnabled(), '제어권 AUTONOMOUS → 활성')

    print('\n[E] 접속 + 체결이지만 가속이 없으면 대기 (차가 안 움직인다)')
    scene(ready='', session=1, engaged=True)
    label, _, moving = panel._remote_state()
    ck(label == '대기' and not moving,
       f'체결만으로는 제어 중이 아니다 ({label!r})')
    ck(panel.btn_auto.isEnabled(), '잠기지 않는다')

    scene(ready='', session=1, engaged=False)
    label, _, hold = panel._remote_state()
    ck(label == '대기' and not hold, f'접속만 → 대기 ({label!r})')

    print('\n[F] 상태 요약 줄 — 인터락과 같은 데이터를 보여주는가')
    scene(ready='', session=2)
    txt = panel.lbl_link.text()
    ck('제어 중' in txt, f'원격 제어 중 표시 ({txt!r})')
    ck('TOD' in txt, '제어권 TOD 표시')

    scene(ready='', session=2, engaged=True, link=False)
    txt = panel.lbl_link.text()
    ck('끊김' in txt, f'링크 끊김 표시 ({txt!r})')
    ck('EPS' in txt, '체결 상태 표시')
    ck(panel.btn_auto.isEnabled(),
       '표시와 판정이 일치 — 끊김이면 잠기지 않는다')

    scene(ready='', auth='AUTONOMOUS')
    ck('자율주행' in panel.lbl_link.text(),
       f'제어권 자율주행 표시 ({panel.lbl_link.text()!r})')

    print('\n[G] 상태 없음 + 명령 있음(가속 0) — 조작자가 Connect 미클릭')
    scene(ready='', link=False, cmd=True)
    label, _, hold = panel._remote_state()
    ck(label == '대기 ⚠', f'가속 없으면 대기 + 경고 ({label!r})')
    ck(panel.btn_auto.isEnabled(), '잠기지 않는다')

    print('\n[H] 상태 없음 + 명령의 remote_flag 꺼짐 → 대기')
    scene(ready='', link=False, cmd=False)
    label, _, hold = panel._remote_state()
    ck(label == '대기 ⚠', f'대기 + 경고 ({label!r})')
    ck(not hold and panel.btn_auto.isEnabled(), '자율주행 가능')

    print('\n[I] 세션 TELEOPERATION — 아직 안 잡았어도 제어 중')
    scene(ready='', session=2, cmd=False)
    label, _, hold = panel._remote_state()
    ck(label == '제어 중', f'운전 선언만으로 제어 중 ({label!r})')
    ck(hold, 'START 만 눌러도 제어 중으로 본다 (표시)')
    ck(panel.btn_auto.isEnabled(), '★ 그래도 복귀는 막지 않는다')

    print('\n[J] 정상 종료(IDLE 통지) → 없음, 래치된다')
    scene(ready='', session=0, link=True)
    ck(panel._remote_left_cleanly, 'IDLE 통지를 래치')
    pub_link.publish(Bool(data=False)); pump(0.7)     # 이후 발행 중단
    label, _, _ = panel._remote_state()
    ck(label == '없음', f'통지 후 신호 끊겨도 없음 유지 ({label!r})')

    print('\n[K] 통지 없이 사라지면 끊김')
    panel._remote_left_cleanly = False                # 처음부터 안 온 경우
    scene(ready='', link=False)
    label, _, _ = panel._remote_state()
    ck(label == '끊김', f'비정상 단절 ({label!r})')
    ck(panel.btn_auto.isEnabled(), '끊김이면 자율주행 가능')

    print('\n[L] 조향만 들어오면 대기 (차가 움직일 수 없다)')
    scene(ready='', link=False, cmd=True, accel=0.0, steer_sweep=True)
    label, _, moving = panel._remote_state()
    ck(label == '대기 ⚠', f'조향만 → 대기 ({label!r})')
    ck(not moving, '차가 움직일 수 있는 상태가 아니다')
    fresh, acc_a, str_a = panel._tod_activity()
    ck(fresh and str_a and not acc_a,
       f'활동 판정: 신선={fresh} 가속={acc_a} 조향={str_a}')
    ck('조향만' in panel.btn_auto.toolTip(),
       f'툴팁에 조향만 조작 중 안내 ({panel.btn_auto.toolTip()[:30]!r}…)')

    print('\n[M] 가속이 들어오면 제어 중')
    scene(ready='', link=False, cmd=True, accel=0.5, steer_sweep=True)
    label, _, moving = panel._remote_state()
    ck(label == '제어 중 ⚠', f'가속 있음 → 제어 중 ({label!r})')
    ck(moving, '차가 움직일 수 있다')
    ck('움직일 수 있는' in panel.btn_auto.toolTip(),
       f'툴팁 ({panel.btn_auto.toolTip()[:30]!r}…)')

    print('\n[N] 제동(음의 가속)도 제어로 본다')
    scene(ready='', link=False, cmd=True, accel=-1.5)
    label, _, moving = panel._remote_state()
    ck(label == '제어 중 ⚠' and moving, f'제동 중도 제어 중 ({label!r})')

    print('\n[O] remote_flag 가 꺼져 있으면 가속이 있어도 대기')
    scene(ready='', link=False, cmd=False, accel=0.5)
    label, _, moving = panel._remote_state()
    ck(label == '대기 ⚠' and not moving,
       f'미체결이면 차가 안 움직인다 ({label!r})')

    print('\n' + '=' * 60)
    print(f'통과 {len(oks)} / 실패 {len(fails)}')
    for f in fails: print('  실패: ' + f)
    return 1 if fails else 0


if __name__ == '__main__':
    sys.exit(main())
