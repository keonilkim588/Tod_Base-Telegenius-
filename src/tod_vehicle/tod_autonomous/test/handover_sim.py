#!/usr/bin/env python3
"""간이 차량 시뮬레이터 — HANDOVER·정지 시퀀스 검증용 공용 모듈.

follower 의 명령을 받아 종방향만 적분하고 pose·ProbeVehicleData 를 되돌려
준다. 경로는 test_1 (ochang, y 고정 55 m 직선)을 전제로 한다.

★ 반드시 격리 마스터(11312)에서 쓸 것. 실차 스택(11311)에 붙이면 가짜 pose 와
  명령이 그대로 CAN 으로 나간다 (scripts/replay_test.sh 주석 참조).
"""
import math, sys, threading
import rospy
from std_msgs.msg import Bool, String, UInt8, Float32, Float32MultiArray
from geometry_msgs.msg import PoseStamped
from tod_msgs.msg import ControlCmd, ProbeVehicleData

RATE = 20.0
Y0 = -162.2856          # test_1 직선의 y
X0 = 35.5473            # 시작 x

class Sim:
    """차량 시뮬레이터 + 관측기."""
    def __init__(self):
        self.x, self.v = X0, 0.0
        self.y_off = 0.0      # 경로에서 옆으로 벗어난 거리 [m] (테스트용)
        # ── DR 폴백 주입 (기본값은 도입 전과 동일하게 동작한다) ──────
        self.fixq = 4         # RTK 품질. 4 아닌 값으로 열화를 주입한다
        # pose_source. None = 발행하지 않음 = DR 스택이 없는 상태
        # (localization 이 dr_enabled=false 로 떴을 때와 같다).
        self.pose_src = None
        # [경과s, 거리m, 점프m, gate_ok] — /autonomous/dr_status 로 내보낸다
        self.dr = [0.0, 0.0, 0.0, 1.0]
        self.gear_cmd, self.gear_cur = 0, 0
        # 제어권. kona_control_probe 가 vehicle_mode_status 를 만들 때 쓰는 값과
        # 같은 규칙을 여기서도 재현한다 (아래 step 참조).
        self.authority = 'TOD'
        self.remote = False
        self.accel_cmd = 0.0
        self.lock = threading.Lock()
        self.states = []
        self.enable_msgs = []
        self.final_cmds = []
        self.auto_cmds = []

        self.pub_pose = rospy.Publisher('/autonomous/pose', PoseStamped, queue_size=1)
        self.pub_fixq = rospy.Publisher('/Vehicle/kona/interface/fix_quality', UInt8, queue_size=1)
        self.pub_pvd  = rospy.Publisher('/Vehicle/kona/interface/probe_vehicle_data',
                                        ProbeVehicleData, queue_size=1)
        self.pub_en   = rospy.Publisher('/autonomous/enable', Bool, queue_size=1)
        self.pub_ho   = rospy.Publisher('/autonomous/handover_request', Bool, queue_size=1)
        self.pub_stop = rospy.Publisher('/autonomous/stop', Bool, queue_size=1)
        self.pub_tod  = rospy.Publisher('/Vehicle/Control/control_cmd_data', ControlCmd, queue_size=1)
        self.pub_src  = rospy.Publisher('/autonomous/pose_source', UInt8, queue_size=1)
        self.pub_drst = rospy.Publisher('/autonomous/dr_status',
                                        Float32MultiArray, queue_size=1)

        rospy.Subscriber('/autonomous/control_cmd', ControlCmd, self._cb_auto)
        rospy.Subscriber('/autonomous/follower_state', String, self._cb_state)
        rospy.Subscriber('/autonomous/enable', Bool, self._cb_en)
        rospy.Subscriber('/Vehicle/Control/control_cmd_final', ControlCmd, self._cb_final)
        rospy.Subscriber('/autonomous/status', String,
                         lambda m: setattr(self, 'authority', m.data))

        self.wait_ready()

    def wait_ready(self, timeout=25.0):
        """follower 가 올라와 상태를 발행할 때까지 기다린다.

        ★ 고정 sleep 으로는 부족하다. 러너가 노드를 띄운 뒤 5초만 기다리는데,
          부하가 걸리면 그 안에 follower 가 준비되지 않아 테스트가 "상태 경로
          비어 있음" 으로 실패한다 — 코드 결함이 아니라 하네스 결함이다.
          follower_state 는 latched 라 준비되면 즉시 온다."""
        t0 = rospy.Time.now()
        r = rospy.Rate(20)
        while not self.states:
            if (rospy.Time.now() - t0).to_sec() > timeout:
                raise RuntimeError(
                    f'follower 준비 대기 {timeout:.0f}s 초과 — '
                    '/autonomous/follower_state 를 받지 못했다')
            r.sleep()
        rospy.loginfo('[sim] follower 준비 완료 (%s), %.1fs 대기',
                      self.states[-1], (rospy.Time.now() - t0).to_sec())

    def _cb_auto(self, m):
        # 관측만 한다. 섀시 입력은 control_cmd_final 이다 (_cb_final).
        with self.lock:
            self.auto_cmds.append((rospy.Time.now().to_sec(),
                                   float(m.acceleration), bool(m.remote_flag)))
    def _cb_state(self, m):
        if not self.states or self.states[-1] != m.data:
            self.states.append(m.data)
            rospy.loginfo('  [상태] %s', m.data)
    def _cb_en(self, m):
        self.enable_msgs.append((rospy.Time.now().to_sec(), bool(m.data)))
    def _cb_final(self, m):
        """섀시가 실제로 받는 명령. kona_control_probe 가 이 토픽을 구독한다.

        ★ /autonomous/control_cmd 가 아니라 여기를 따라가야 한다. 인계 후에는
          둘이 갈라진다 — follower 는 PARKED(기어 P)를 계속 내보내지만
          mode_manager 가 그것을 버리고 TOD 명령을 넘긴다. AUTO 쪽을 보면
          TOD 가 D 로 빼내는 것을 시뮬레이터가 막아버린다.

        ★ 마지막 값을 계속 적용한다 = 실제 probe 의 래치 동작. final 이 끊겨도
          차는 마지막 명령대로 계속 간다 (워치독 없음)."""
        with self.lock:
            self.accel_cmd = float(m.acceleration)
            self.gear_cmd  = int(m.shift.data)
            self.remote    = bool(m.remote_flag)
            self.final_cmds.append((rospy.Time.now().to_sec(),
                                    self.accel_cmd, self.remote))

    def step(self, dt):
        with self.lock:
            a, g, rem = self.accel_cmd, self.gear_cmd, self.remote
        # 기어는 명령을 따라간다 (즉시)
        self.gear_cur = g
        # 종방향: 가속 명령 적분. 기어 D(5) 에서만 움직인다.
        if g == 5:
            self.v = max(0.0, self.v + a * dt)
        else:
            self.v = 0.0
        self.x += self.v * dt

        now = rospy.Time.now()
        ps = PoseStamped(); ps.header.stamp = now; ps.header.frame_id = 'map'
        ps.pose.position.x = self.x; ps.pose.position.y = Y0 + self.y_off
        ps.pose.orientation.z = 0.0021; ps.pose.orientation.w = 1.0
        self.pub_pose.publish(ps)
        self.pub_fixq.publish(UInt8(data=self.fixq))
        if self.pose_src is not None:
            self.pub_src.publish(UInt8(data=int(self.pose_src)))
            m = Float32MultiArray(); m.data = [float(v) for v in self.dr]
            self.pub_drst.publish(m)
        p = ProbeVehicleData(); p.header.stamp = now
        p.velocity = int(round(self.v * 3.6))
        p.gear_status = self.gear_cur
        # ★ 실물 kona_control_probe 와 같은 규칙이어야 한다.
        #   0 = 미체결 / 1 = 체결·자율 / 2 = 체결·원격
        #   예전에는 `2 if rem else 0` 으로 옛 계약을 모델링해서, 생산자를
        #   3상태로 바꿨을 때 회귀 111항목이 전부 통과했는데도 실차에서
        #   ARMING 이 막혔다. 시뮬레이터가 실물과 다르면 그 계약은 테스트가
        #   지켜주지 못한다.
        if not rem:
            p.vehicle_mode_status = 0
        else:
            p.vehicle_mode_status = 1 if self.authority == 'AUTONOMOUS' else 2
        p.steering_wheel = 0.0
        self.pub_pvd.publish(p)

    def tod_cmd(self, accel, remote=True, gear=5):
        c = ControlCmd(); c.header.stamp = rospy.Time.now()
        c.acceleration = accel; c.remote_flag = remote
        c.shift.data = gear; c.control_type = 2
        self.pub_tod.publish(c)


