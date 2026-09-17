#!/usr/bin/env python3
"""waypoint 패널의 [ToD 요청] 버튼 — 오프스크린으로 실제 패널을 띄워 검증한다.

★ 이 테스트가 왜 필요한가 — 나머지 테스트는 /autonomous/handover_request 를
  직접 쏘기 때문에 패널 코드를 한 줄도 실행하지 않는다. 버튼이 무엇을
  발행하는지, 5초 폴백이 언제 울리는지는 그동안 전혀 검증되지 않았다.

패널은 순수 PyQt5 위젯만 쓰므로(GL·WebEngine 없음) offscreen 으로 뜬다.
tod_manager 창은 QOpenGLWidget·QWebEngineView 때문에 이 방법이 통하지 않는다.
"""
import os, sys, time

os.environ.setdefault('QT_QPA_PLATFORM', 'offscreen')
SCRIPTS = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'scripts')
sys.path.insert(0, os.path.abspath(SCRIPTS))

import rospy                                    # noqa: E402
from std_msgs.msg import Bool, String           # noqa: E402
from PyQt5.QtWidgets import QApplication        # noqa: E402

import waypoint_panel_node as wp                # noqa: E402


class Watch:
    """패널이 무엇을 발행했는지 모은다."""
    def __init__(self):
        self.handover, self.enable, self.session, self.focus = [], [], [], []
        self.cancel = []
        rospy.Subscriber('/autonomous/handover_cancel', Bool,
                         lambda m: self.cancel.append(bool(m.data)))
        rospy.Subscriber('/autonomous/handover_request', Bool,
                         lambda m: self.handover.append(bool(m.data)))
        rospy.Subscriber('/autonomous/enable', Bool,
                         lambda m: self.enable.append(bool(m.data)))
        rospy.Subscriber('/tod/ui/session_request', String,
                         lambda m: self.session.append(m.data))
        rospy.Subscriber('/tod/ui/focus_request', String,
                         lambda m: self.focus.append(m.data))
    def clear(self):
        self.handover.clear(); self.enable.clear()
        self.session.clear(); self.focus.clear(); self.cancel.clear()


def main():
    panel = wp.WaypointPanel()          # QApplication + init_node 를 자체 수행
    app = QApplication.instance()
    w = Watch()
    pub_state = rospy.Publisher('/autonomous/follower_state', String,
                                queue_size=1, latch=True)
    pub_cancelable = rospy.Publisher('/autonomous/handover_cancelable', Bool,
                                     queue_size=1, latch=True)
    pub_auth = rospy.Publisher('/autonomous/status', String,
                               queue_size=1, latch=True)

    def pump(sec):
        """Qt 이벤트 루프를 돌린다 — 큐 연결 시그널과 QTimer 가 여기서 처리된다."""
        t0 = time.time()
        while time.time() - t0 < sec:
            app.processEvents()
            time.sleep(0.02)

    def setup(state, auth):
        pub_state.publish(String(data=state))
        pub_auth.publish(String(data=auth))
        pump(0.6)
        w.clear()

    fails, oks = [], []
    def ck(c, m):
        (oks if c else fails).append(m); print(('  ✅ ' if c else '  ❌ ') + m)

    fb = panel.handover_fallback_s
    print(f'\n패널 기동 완료 (폴백 {fb:.1f}s)')

    print('\n[A] 그냥 누름 — 제어권이 이미 TOD')
    setup('IDLE', 'TOD')
    panel._on_tod_btn()
    pump(0.3)
    ck(w.handover == [True], f'handover_request 발행 ({w.handover})')
    ck(w.session == ['START'], f'세션 START 요청 ({w.session})')
    ck(len(w.focus) == 1, f'조작 화면 호출 ({w.focus})')
    ck(not panel._handover_pending, '폴백 미무장 (넘길 것이 없다)')
    pump(fb + 0.8)
    ck(w.enable == [], f'폴백 오탐 없음 — enable 미발행 ({w.enable})')

    print('\n[B] 자율주행 중 누름 — follower 가 HANDOVER 로 응답')
    setup('TRACKING', 'AUTONOMOUS')
    panel._on_tod_btn()
    pump(0.3)
    ck(w.handover == [True], f'handover_request 발행 ({w.handover})')
    ck(w.session == ['START'], f'세션 START 요청 ({w.session})')
    ck(panel._handover_pending, '폴백 무장됨')
    pub_state.publish(String(data='HANDOVER')); pump(0.4)
    pump(fb + 0.8)
    ck(w.enable == [], f'HANDOVER 진행 중이면 폴백 침묵 ({w.enable})')

    print('\n[C] 인계 완료 — 제어권이 TOD 로 바뀌면 대기 해제')
    setup('TRACKING', 'AUTONOMOUS')
    panel._on_tod_btn()
    pump(0.3)
    pub_auth.publish(String(data='TOD')); pump(0.4)
    ck(not panel._handover_pending, '제어권 전환을 인계 완료로 인식')
    pump(fb + 0.8)
    ck(w.enable == [], f'완료 후 폴백 침묵 ({w.enable})')

    print('\n[D] follower 무응답 — 폴백이 실제로 울려야 한다')
    setup('TRACKING', 'AUTONOMOUS')
    panel._on_tod_btn()
    pump(0.3)
    ck(panel._handover_pending, '폴백 무장됨')
    pump(fb + 1.0)                       # 상태·모드 모두 그대로 = follower 죽음
    ck(w.enable == [False],
       f'폴백 발화 — enable=false 직접 발행 ({w.enable})')
    ck(not panel._handover_pending, '폴백 후 대기 해제')

    print('\n[E] 인계 취소 — 버튼이 [인계 취소] 로 바뀌고 폴백이 침묵한다')
    setup('TRACKING', 'AUTONOMOUS')
    panel._on_tod_btn()
    pump(0.3)
    ck(panel._handover_pending, '폴백 무장됨')

    # follower 가 HANDOVER 로 진입하고 감속 중이라고 알린다
    pub_state.publish(String(data='HANDOVER'))
    pub_cancelable.publish(Bool(data=True))
    pump(0.6)
    ck(panel.btn_tod.text() == '인계 취소',
       f'버튼 라벨 전환 ({panel.btn_tod.text()!r})')
    ck(panel.btn_tod.isEnabled(), '감속 중이므로 활성')

    w.clear()
    panel._on_tod_btn()                      # 같은 버튼 = 이제 취소
    pump(0.3)
    ck(w.cancel == [True], f'취소 요청 발행 ({w.cancel})')
    ck(w.handover == [], f'인계 요청은 다시 나가지 않는다 ({w.handover})')
    ck(not panel._handover_pending, '취소 시 폴백 해제')

    # 취소되어 주행이 재개된 상태
    pub_state.publish(String(data='TRACKING'))
    pub_cancelable.publish(Bool(data=False))
    pump(0.6)
    ck(panel.btn_tod.text() == 'ToD 요청',
       f'라벨 원복 ({panel.btn_tod.text()!r})')
    pump(fb + 0.8)
    ck(w.enable == [],
       f'★ 취소 후 폴백 침묵 — enable 미발행 ({w.enable})')

    print('\n[F] 정차 후에는 취소 버튼이 잠긴다')
    pub_state.publish(String(data='HANDOVER'))
    pub_cancelable.publish(Bool(data=False))
    pump(0.6)
    ck(panel.btn_tod.text() == '인계 취소', '라벨은 [인계 취소]')
    ck(not panel.btn_tod.isEnabled(), '정차 후이므로 비활성')

    print('\n' + '=' * 60)
    print(f'통과 {len(oks)} / 실패 {len(fails)}')
    for f in fails:
        print('  실패: ' + f)
    return 1 if fails else 0


if __name__ == '__main__':
    sys.exit(main())
