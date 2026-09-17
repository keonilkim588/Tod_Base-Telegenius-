#!/usr/bin/env python3
"""
waypoint_follower_node — 녹화 waypoint 경로 추종 (Pure Pursuit)

MVP 에서는 경로 로드(L2) · 계획(L3) · 제어(L4)를 한 노드에 통합한다.
직선 단일 경로에서 planner 가 할 일은 인덱스 슬라이싱뿐이라 노드를 나눌
실익이 없다. 곡선·분기 도입 시 planner 를 분리하되 CSV 스키마와 토픽 이름은
그대로 쓸 수 있게 설계되어 있다.

구독
  /autonomous/pose                             PoseStamped   위치·방향
  ~fix_quality_topic                           UInt8         RTK 품질
  ~pvd_topic                                   ProbeVehicleData  현재 속도
  /autonomous/route_select                     String        경로 선택
  /autonomous/enable                           Bool          자율주행 on/off

발행
  /autonomous/control_cmd        tod_msgs/ControlCmd   제어 명령   @control_rate
  /autonomous/cross_track_error  Float32               횡오차(+ = 좌측)
  /autonomous/planned_path       nav_msgs/Path         RViz (latched)
  /autonomous/follower_state     String                상태 (latched)
  /autonomous/progress           Float32               진행률 0~1
  /autonomous/lookahead_vis      Marker                조향 목표점
  /autonomous/enable             Bool                  PARKED 안착 시 false 1회
                                                       (제어권 반환 — 아래 참조)
                                                       HANDOVER 인계 시에도 발행
  /autonomous/handover_request   Bool  (구독)          [ToD 요청] 요청
  /autonomous/handover_cancel    Bool  (구독)          [인계 취소] 요청
  /autonomous/handover_cancelable Bool                 취소 가능 여부 (latched)
  /autonomous/engage_ready       String                지금 engage 되는가 (latched)

상태머신
  IDLE ─engage─▶ ARMING ─체결확인─▶ SHIFTING ─D확인+진정─▶ TRACKING
    ▲              │  기어 P         │  기어 D                  │ 종점 taper
    │              │  제동           │  제동                    ▼
    │              └── 타임아웃 ─────┘                      APPROACH
    │                                                           │ 정지
    │                                                           ▼
    │                                                        STOPPED  기어 D, 제동
    │                                                           │ v==0 + 진정
    │                                                           ▼
    │                                                        PARKING  기어 P, 제동
    │                                                           │ P확인 + 진정
    │                                                           ▼
    │              LOST ◀── 가드 위반 (RTK 저하 / pose 지연)   PARKED   체결 해제
    │               │  제동 정차 후 회복 대기
    │               ├─ 회복 지속(recover_confirm_s) ──▶ TRACKING 재개
    │               └─ 미회복(recover_timeout_s) 또는 복구불가 사유
    │                                  │
    │                                  ▼
    │                              E-STOP  제동, 기어 유지 ──정차──▶ PARKING
    └── ABORT ◀── 사용자 정지 요청 ──정차──▶ IDLE

  HANDOVER ◀── [ToD 요청] 요청 (체결 상태에서)
       │  제동 정차 + 체결·기어 유지
       ├─ [인계 취소] ──▶ TRACKING 복귀   ※ 정차 전까지만 (아래 참조)
       ├─ TOD 가속 명령 확인 ──▶ enable=false 발행(제어권 이전) ──▶ IDLE
       ├─ handover_timeout_s 초과 ──▶ PARKING (조작자가 끝내 안 옴)
       └─ [정지] ──▶ ABORT (즉시 경로)

  RTK 가 DGPS(2)/RTK Float(5) 로 떨어지면 LOST 에서 체결과 기어를 유지한 채
  제동으로 세우고 회복을 기다린다. 회복되면 재개하고, 끝내 회복되지 않으면
  E-STOP 으로 표기한 뒤 파킹까지 진행한다. E-STOP 사유는
  /autonomous/estop_reason 으로 발행한다 — 상태명만으로는 왜 세웠는지 모른다.

  기어 변속은 반드시 제동을 유지한 채로 한다. 변속기는 P-R-N-D 물리 순서를
  통과하므로 D 명령 중 R 을 스쳐 지나간다. 그 구간에 가속 명령이 살아 있으면
  차가 뒤로 튈 수 있다. 그래서 ARMING·SHIFTING·STOPPED·PARKING 전 구간에서
  accel = -stop_brake 를 계속 내보내고, TRACKING 진입 후에야 제동을 푼다.

  변속 완료 판정은 gear_status 연속 유지(디바운스) + 진정 시간이다. 리포트가
  목표 기어로 바뀐 시점과 실제로 물린 시점이 다르므로 한 샘플로 믿지 않는다.

안전
  · 미engage(IDLE) · PARKED 에서는 remote_flag=false → EPS/ACC 미체결
  · shift.data 를 상태별로 명시 (미설정 시 0 = PARK 가 CAN 으로 나감)
  · 조향 슬루레이트 제한. ARMING 은 실측 조향각으로 물려 핸들 튐을 막는다
  · 정차 상태에서만 engage (간이 arming — 정식 시퀀스는 설계문서 §12-5)
  · 정차·파킹·ABORT·LOST·HANDOVER 는 감속이 아니라 제동(stop_brake_mps2)을 쓴다
  · [ToD 요청]는 즉시 손을 떼지 않는다. HANDOVER 로 제동해 세우고, 그 명령이
    CAN 까지 나간 뒤에 제어권을 넘긴다. 즉시 놓아야 하는 긴급 상황용으로는
    [정지](/autonomous/stop)를 그대로 남겨 두었다 (HANDOVER 중에도 받는다).
  · 잘못 눌렀을 때를 위해 [인계 취소](/autonomous/handover_cancel)를 둔다.
    **감속 중에만** 받는다 — 그 구간은 체결·기어가 유지되어 상태만 되돌리면
    주행이 이어지지만, 정차 후에는 조작자가 가속을 넣으려는 시점이라 자율이
    갑자기 재출발하면 위험하다. 가능 여부는 /autonomous/handover_cancelable
    로 알린다 (판단 주체는 follower — UI 가 다시 구현하면 어긋난다).
  · E-STOP 진입 시 비상 깜빡이(indicator=3) 점등, 이후 PARKING·PARKED 까지
    유지한다. 상태 집합이 아니라 래치이므로 정상 도착 파킹은 켜지지 않는다.
    ~hazard_on_estop:=false 로 끌 수 있다 (상세: 아래 hazard 정책 주석)

  ★ require_vehicle_ack=false 면 차량 응답 대기(체결·변속 확인)를 생략한다.
    replay 검증용이다 — 녹화 bag 의 vehicle_mode_status 는 수동 주행이라
    항상 0 이고 ARMING 을 통과할 수 없다. 실차(drive)에서는 반드시 true.
"""

import math
import os
import sys

import numpy as np
import rosnode
import rospkg
import rospy
from geometry_msgs.msg import Point, PoseStamped, Quaternion
from nav_msgs.msg import Path
from std_msgs.msg import (Bool, ColorRGBA, Float32, Float32MultiArray,
                          String, UInt8)
from visualization_msgs.msg import Marker

from tod_msgs.msg import ControlCmd, ProbeVehicleData, TurnSignal

_SCRIPTS = os.path.join(rospkg.RosPack().get_path('tod_autonomous'), 'scripts')
if _SCRIPTS not in sys.path:
    sys.path.insert(0, _SCRIPTS)
import waypoint_lib as wl  # noqa: E402


TOD_CONTROL_VEL = 2      # ControlCmd.control_type
GEAR_PARK       = 0      # tod_msgs/Shift.PARKING
GEAR_DRIVE      = 5      # tod_msgs/Shift.DRIVE  (0 = PARKING 이므로 반드시 명시)

IDLE, TRACKING, APPROACH, STOPPED, LOST = \
    'IDLE', 'TRACKING', 'APPROACH', 'STOPPED', 'LOST'

# 주행 전 체결·변속 단계. 둘 다 기어 명령 + 제동만 내보내고 가속은 0 이다.
#   ARMING   기어 P 유지, EPS/ACC 체결 요청 → vehicle_mode_status==2 대기
#   SHIFTING 기어 D 명령       → gear_status==DRIVE 연속 확인 + 진정 시간
ARMING, SHIFTING = 'ARMING', 'SHIFTING'

# 도착 후 파킹 단계.
#   PARKING  기어 P 명령, 제동 유지 → gear_status==PARK 연속 확인 + 진정
#   PARKED   체결 해제 (remote_flag=false). 종단 상태.
PARKING, PARKED = 'PARKING', 'PARKED'

# 회복 불가로 판정된 비상 정지. 제동으로 세운 뒤 PARKING 으로 넘긴다.
# LOST(회복 대기)와 반드시 구분해야 한다 — 로그·rosbag 에서 "기다리는 중" 과
# "포기하고 세운 것" 이 같은 이름이면 사후 분석이 불가능하다.
ESTOP = 'E-STOP'

# NMEA GGA fix quality. 크기 순서가 품질 순서가 아니다 —
# 4(RTK Fixed, 2cm)가 최상이고 5(RTK Float, 30cm~)·2(DGPS)는 그보다 나쁘다.
FIXQ_NAME = {0: 'invalid', 1: 'GPS 단독', 2: 'DGPS', 4: 'RTK Fixed',
             5: 'RTK Float', 6: 'estimated', 9: 'WAAS'}

# 사용자가 주행 중 정지를 요청한 상태. a_dec 로 감속해 멈춘 뒤 IDLE 로 간다.
#
# enable=false 와는 다르다. enable=false 는 가감속 명령을 0 으로 두고 손을 떼는
# (= TOD 운전자에게 넘기는) 동작이라 차가 타력주행한다. 정지시키려면 감속 명령을
# 계속 내보내야 하므로 별도 상태가 필요하다.
ABORT = 'ABORT'

# 조작자가 [ToD 요청]를 눌러 원격운전으로 제어권을 넘기는 중인 상태.
#
# ABORT 와 다른 점은 종단이다. ABORT 는 세운 뒤 IDLE 로 가서 체결을 풀지만,
# HANDOVER 는 제동·체결·기어를 유지한 채 TOD 의 가속 명령을 기다렸다가 그때
# 제어권을 넘긴다 — 조작자가 곧바로 이어서 운전할 수 있게 하기 위한 것이다.
#
# ★ 왜 별도 상태가 필요한가 — 예전에는 패널이 [ToD 요청]에서 enable=false 를
#   즉시 발행했다. 그러면 세 가지가 한꺼번에 일어난다.
#     (1) 제동 명령이 없어 차가 타력주행한다.
#     (2) mode_manager 가 그 순간부터 자율 명령을 버리므로, 뒤이어 나가는
#         정리 명령(체결 해제 등)이 CAN 까지 도달하지 못한다.
#     (3) kona_control_probe 에 명령 워치독이 없다 — 래치된 control_ 을 30 Hz
#         로 계속 재전송하므로(onTimer), TOD 가 명령을 보내기 전까지 마지막
#         주행 명령(remote_flag=true + 그때의 가속·조향)이 무한히 나간다.
#   그래서 "제동이 실제로 CAN 에 도달한 뒤에" 권한을 넘겨야 한다. 순서를 뒤집는
#   같은 유형의 함정이 _release_control 주석에도 기록돼 있다.
#
# 긴급 시 즉시 손을 떼는 경로는 [정지](/autonomous/stop)로 남겨 두었다.
# HANDOVER 중에도 정지는 언제나 받는다 (_cb_stop).
HANDOVER = 'HANDOVER'

# 같은 마스터에 살아 있으면 /autonomous/control_cmd 를 함께 발행하거나
# /autonomous/pose 를 이중 발행해 예측 불가능한 거동을 만드는 노드들.
# (레인렛 스택 tod_autonomous.launch 가 띄우는 것들)
CONFLICT_NODES = ('/path_tracker_node', '/lane_follower_node',
                  '/map_server_node', '/goal_manager_node')

# remote_flag=true (EPS/ACC 체결) 를 내보내는 상태. PARKED 와 IDLE 만 빠진다.
ENGAGED_STATES = (ARMING, SHIFTING, TRACKING, APPROACH, STOPPED, PARKING,
                  LOST, ABORT, ESTOP, HANDOVER)

# 이 상태에서는 경로 교체를 거부한다 (체결·주행·파킹 진행 중).
BUSY_STATES = (ARMING, SHIFTING, TRACKING, APPROACH, STOPPED, PARKING,
               LOST, ESTOP, HANDOVER)

# ══ 비상 깜빡이(hazard, indicator=3) 정책 ═════════════════════════════
#
# **상태 집합이 아니라 래치(latch)로 구현한다.** PARKING·PARKED 는 정상 도착
# 경로(STOPPED→PARKING→PARKED)와 비상 경로(ESTOP→PARKING→PARKED)가 **같은
# 상태를 공유**하므로, 상태 이름만으로는 "비상 파킹"과 "정상 파킹"을 구분할 수
# 없다. 그래서 E-STOP 진입 시점에 래치를 세우고, 그 뒤로는 상태와 무관하게
# 깜빡이를 유지한다.
#
#   set    _to_estop() — ESTOP 진입의 단일 관문
#   clear  _set_state(IDLE) — IDLE 로 돌아가는 모든 경로의 단일 관문
#
# 따라서 점등 구간은 E-STOP → PARKING → PARKED (종단까지 유지) 이고,
# 조작자가 파킹 중 정지를 눌러 ABORT 로 빠지는 경로도 여전히 비상이므로 유지된다
# (_cb_stop: PARKING/ESTOP → ABORT). ABORT 가 정차를 끝내고 IDLE 로 가면 꺼진다.
#
# 점등하지 않는 것:
#   LOST     RTK 저하 회복 대기. 여기서는 켜지 않는다 — 회복되면 그대로 주행을
#            재개하므로(실측 중앙값 13.4 s) 깜빡임이 잦아진다. 30 s 내 미회복이면
#            _to_estop 으로 넘어가 그때 켜진다.
#   ABORT    사용자 정지 요청. 조작자가 의도한 정지이므로 비상이 아니다.
#            (단 E-STOP 을 거쳐 온 ABORT 는 래치가 이미 서 있어 유지된다)
#   STOPPED  정상 도착 후 정차. 이후 정상 PARKING·PARKED 도 래치가 없어 꺼진 상태.
#
# ★ PARKED 는 remote_flag=false(EPS/ACC 해제)지만 kona_control_probe 는 indicator 를
# remote_flag 로 게이팅하지 않으므로(buildSecondCommand: out.indicator =
# in.target_indicator) 체결이 풀린 뒤에도 깜빡이 명령은 계속 CAN 으로 나간다.
# PARKED 는 종단이고 _emit 이 control_rate 로 계속 호출되므로 점등이 유지된다.
#
# ★ PARKED 에서 IDLE 로 가는 경로는 없다(_cb_stop 이 PARKED 를 무시). 즉 E-STOP
# 파킹 후 깜빡이는 켜진 채 남는다 — 의도된 동작이다.
#
# 단, PARKED 안착 후 release_delay_s 가 지나면 _release_control 이 제어권을
# mode_manager 에 돌려준다(enable=false 1회). 그 시점부터 이 노드의 명령은
# 버려지므로, control_cmd_final 에는 마지막으로 전달된 PARKED 명령(체결 해제 +
# 깜빡이 점등)이 그대로 남는다. 조작자가 TOD 로 접속해 명령을 보내기 시작하면
# 그 indicator 가 이 노드의 명령을 대체하면서 깜빡이가 꺼진다.


class WaypointFollowerNode:

    def __init__(self):
        rospy.init_node('waypoint_follower_node')

        # ── 파라미터 ────────────────────────────────────────────────
        g = rospy.get_param
        # ★ 기본값 없음 + 빈 값이면 기동 거부. 예전에는 빈 문자열이면 경로
        #   로드 시 proj_string 검사를 통째로 건너뛰었다 — 설정 누락이
        #   "검사 없이 아무 경로나 로드"로 이어지는 최악의 조합이었다.
        #   값은 config/sites/<site>.yaml 에서만 온다.
        self.proj_string = g('~proj_string', '')
        if not self.proj_string:
            rospy.logfatal(
                '[follower] proj_string 이 없다 — 기동 거부.\n'
                '  좌표계 원점은 config/sites/<site>.yaml 에서만 정의한다.\n'
                '  waypoint_autonomous.launch 로 띄우거나(site:= 인자),\n'
                '  단독 기동이라면 _proj_string:= 로 직접 넘겨라.')
            sys.exit(1)
        self.map_frame   = g('~map_frame', 'map')
        self.route_dir   = g('~route_dir', os.path.join(
            rospkg.RosPack().get_path('tod_autonomous'), 'routes'))
        default_route    = g('~default_route', '')

        self.wheelbase     = float(g('~wheelbase_m', 2.6))
        self.steer_ratio   = float(g('~steering_ratio', 15.0))
        self.max_steer_deg = float(g('~max_steer_wheel_deg', 450.0))
        self.max_steer_rate = float(g('~max_steer_rate_dps', 200.0))

        self.ld_min = float(g('~ld_min', 3.0))
        self.ld_k   = float(g('~ld_k', 0.5))
        self.ld_max = float(g('~ld_max', 12.0))

        self.speed_kp = float(g('~speed_kp', 1.2))
        self.a_acc    = float(g('~a_acc', 1.0))
        self.a_dec    = float(g('~a_dec', 1.5))

        self.end_taper_m     = float(g('~end_taper_m', 10.0))
        # 종점 가상연장 방향을 구할 구간 길이 [m]. 마지막 점 하나의 yaw 를
        # 쓰면 정차 지터 한 점에 방향이 통째로 뒤집힌다 (VILS_01 실측 -178.5°).
        self.end_yaw_span    = float(g('~end_yaw_span_m', 3.0))
        self.goal_stop_speed = float(g('~goal_stop_speed', 0.2))
        self.engage_max_v    = float(g('~engage_max_speed_mps', 1.0))
        self.engage_max_hdg  = math.radians(
            float(g('~engage_max_heading_err_deg', 45.0)))
        self.lost_cte_m      = float(g('~lost_cte_m', 2.0))
        # 최근접 경로점까지의 실거리 상한. CTE(횡방향)만으로는 종방향으로
        # 아무리 멀어도 통과하므로 따로 막는다.
        self.engage_max_dist = float(g('~engage_max_dist_m', 5.0))
        self.pose_timeout_s  = float(g('~pose_timeout_s', 0.3))
        self.require_fixq    = int(g('~require_fix_quality', 4))
        # 품질 저하가 이 시간만큼 연속되어야 가드 위반으로 본다 (0 = 즉시 판정).
        # ★ 기본값 0 인 이유: 2026-08-10 계측(24,906 샘플)에서 비-Fixed 28 개
        # 에피소드 중 0.5 s 미만은 2 개(누적 0.9 s / 전체 열화 544.7 s)뿐이었다.
        # 실제 열화는 중앙값 13.4 s 로 길어서 디바운스로 얻을 것이 거의 없고,
        # 반대로 저품질 pose 로 주행하는 시간만 늘린다. 짧은 blip 이 잦은 다른
        # 현장으로 옮길 때만 0.2~0.3 s 정도로 켠다.
        # 근거: tod_autonomous/docs/rtk_survey_2026-08-10.md §2-B
        self.fixq_debounce   = max(0.0, float(g('~fixq_debounce_s', 0.0)))
        # E-STOP 이후 비상 깜빡이를 켠다 (래치 방식, 위 hazard 정책 주석 참조).
        # 차량 ECU 가 eps_en=0/acc_en=0 상태의 등화 명령을 거부하거나 다른 문제가
        # 생기면 false 로 끈다 (CAN 경로는 그대로 두고 명령만 0 이 된다).
        self.hazard_enable   = bool(g('~hazard_on_estop', True))
        self.rate_hz         = float(g('~control_rate_hz', 20.0))
        # (hold_decel_mps2 는 stop_brake_mps2 로 대체됨 — 도착 후 유지도 제동으로 한다)

        # ── 제동 / 기어 시퀀스 ─────────────────────────────────────
        # 정차·파킹·ABORT·LOST 는 감속(a_dec)이 아니라 제동을 쓴다.
        # CAN accel_dec_cmd 의 하한이 -3.00 이므로 그것이 최대 제동이다
        # (commands_encode.hpp set_accel_dec_cmd 클램프).
        self.stop_brake   = -abs(float(g('~stop_brake_mps2', 3.0)))
        # 실차 실측: 1차 시도가 10초에 걸려 타임아웃, 2차가 4.3초에 성공.
        # 10초는 너무 빠듯하다.
        self.arm_timeout  = float(g('~arm_timeout_s', 15.0))
        self.shift_timeout = float(g('~shift_timeout_s', 12.0))
        # 목표 기어가 이 주기 수만큼 연속 유지되어야 변속 성립으로 본다.
        self.shift_confirm = int(g('~shift_confirm_ticks', 5))
        # 변속 성립 후에도 제동을 유지하는 시간. 리포트가 바뀐 시점과 실제로
        # 물린 시점의 차이를 덮는다.
        self.shift_settle  = float(g('~shift_settle_s', 1.0))
        # false 면 체결·변속의 차량 응답 대기를 생략한다 (replay 검증용).
        self.require_ack   = bool(g('~require_vehicle_ack', True))

        # ── 정차 / 파킹 확인 ───────────────────────────────────────
        # vehicle_speed 는 uint8 km/h 라 1 km/h(0.28 m/s) 아래를 전부 0 으로
        # 보고한다. 크립 중에도 0 이 나오므로 "한 샘플이 0" 은 정차의 증거가
        # 못 된다. 제동을 잡은 채 이 시간만큼 연속 0 이어야 정차로 인정한다.
        self.stop_confirm  = float(g('~stop_confirm_s', 2.0))
        # P 명령 후 최소 이 시간 동안 제동을 잡고 기다리며, 그 동안 gear_status
        # 가 내내 P 를 유지해야 체결로 인정한다.
        # ★ gear_status 는 명령에 즉시 반응한다 — 실차에서 D→P 가 0.35 s 만에
        #   "확인"됐는데 실제로는 안 물렸다 (P→D 실측 변속 시간은 3.7 s).
        #   그래서 한 샘플이 아니라 "물리적 변속 시간 이상 지속"을 요구한다.
        self.park_dwell    = float(g('~park_min_dwell_s', 4.0))
        # PARKED 안착 후 mode_manager 에 제어권을 넘기기까지의 대기 [s].
        # 체결 해제 명령이 CAN 까지 나갈 시간을 준다 (_release_control 참조).
        # 20 Hz 이므로 1.0 s = PARKED 명령 약 20 회.
        self.release_delay = float(g('~release_delay_s', 1.0))

        # ── ToD 요청 인계 (HANDOVER) ───────────────────────────────
        # 정차 후 제동을 유지하는 시간. uint8 km/h 속도는 크립 중에도 0 을
        # 보고하므로(stop_confirm 주석 참조) 한 샘플로는 정차를 못 믿는다.
        # 이 시간 동안 연속으로 낮아야 정차로 인정한다.
        self.handover_hold = float(g('~handover_hold_s', 1.0))
        # TOD 가속이 이 값을 넘으면 "출발 의사" 로 본다 [m/s^2].
        self.handover_go_accel = float(g('~handover_go_accel', 0.05))
        # TOD 명령 신선도 상한. 이보다 오래된 명령은 연결이 끊긴 것으로 본다.
        self.handover_fresh = float(g('~handover_tod_fresh_s', 0.5))
        # TOD 가 끝내 오지 않을 때 제동만 잡고 방치하지 않는다. 이 시간이
        # 지나면 PARKING 으로 넘겨 P 체결 + 체결 해제까지 마치고 종단한다.
        self.handover_timeout = float(g('~handover_timeout_s', 60.0))

        # ── RTK 저하 회복 대기 ─────────────────────────────────────
        # DGPS(2) / RTK Float(5) 로 떨어지면 즉시 제동으로 세우고 LOST 에서
        # 회복을 기다린다. 이전에는 곧바로 IDLE 로 체결을 풀어서, 조작자가
        # 매번 다시 실행을 눌러야 했고 실제로 재체결이 3회 연속 실패했다.
        # 회복이 이 시간만큼 지속되면 재개한다 (플래핑 방지).
        self.recover_confirm = float(g('~recover_confirm_s', 2.0))
        # 이 시간 안에 회복되지 않으면 포기하고 E-STOP → PARKING 으로 간다.
        self.recover_timeout = float(g('~recover_timeout_s', 30.0))

        # ── DR 폴백 ────────────────────────────────────────────────
        # localization_node 가 열화 구간에서 pose 를 추측항법으로 대체하면,
        # follower 는 그 사실을 pose_source 로 알고 **주행을 계속한다**.
        # 여기서 거는 것은 세 가지다 — 예산·속도상한·종점잠금.
        # (설계 docs/dr_fallback_design.md §4-2·4-5·4-7)
        # 이 값들이 없거나 pose_source 가 안 오면 기존 동작(즉시 제동 정차).
        self.dr_budget      = float(g('~dr_budget_s', 10.0))
        self.dr_budget_est  = float(g('~dr_budget_estimated_s', 5.0))
        self.dr_speed_max   = float(g('~dr_speed_max', 1.0))
        self.dr_goal_lock   = float(g('~dr_goal_lockout_m', 15.0))
        # pose_source 가 이 시간 이상 끊기면 DR 을 신뢰하지 않는다 —
        # localization 의 DR 이 예외로 자멸했을 때 조용히 계속 달리면 안 된다.
        self.dr_src_timeout = float(g('~dr_source_timeout_s', 0.5))

        fixq_topic = g('~fix_quality_topic', '/Vehicle/kona/interface/fix_quality')
        pvd_topic  = g('~pvd_topic', '/Vehicle/kona/interface/probe_vehicle_data')
        # 조작자의 원격 명령. 값을 제어에 쓰지는 않고 HANDOVER 에서 인계
        # 시점을 잡는 데만 본다 (mode_manager 가 AUTONOMOUS 인 동안 이 명령은
        # 어차피 버려지고 있다).
        tod_cmd_topic = g('~tod_cmd_topic', '/Vehicle/Control/control_cmd_data')

        # ── 상태 ────────────────────────────────────────────────────
        self.route      = None
        self._xy        = None
        self._yaws      = None
        self._vs        = None
        self._ss        = None
        self._last_idx  = None

        self._end_yaw   = 0.0
        self._pose      = None
        self._pose_t    = None
        self._fixq      = 0
        self._fixq_t    = None
        # 마지막으로 내보낸 indicator. 전환 시점만 로그로 남기기 위한 것.
        self._indicator_last = TurnSignal.NONE
        # 비상 깜빡이 래치. _to_estop 에서 세우고 _set_state(IDLE) 에서 지운다.
        self._hazard_latch   = False
        # 품질이 요구값에서 벗어난 순간의 시각. 회복되면 None 으로 되돌린다.
        self._fixq_bad_t = None
        self._v_meas    = 0.0
        self._enabled   = False

        # 차량 응답 (ProbeVehicleData — 이미 구독 중인 토픽에서 읽는다)
        self._gear_cur    = None    # gear_status  = GearReport.gear_current
        self._mode_status = 0       # 0 미체결 / 1 체결·자율 / 2 체결·원격
        self._steer_meas  = 0.0     # steering_wheel = 실측 조향휠 각 [deg]

        self._state     = IDLE
        self._state_t0  = rospy.Time.now()
        self._gear_cmd_last = GEAR_PARK   # 마지막으로 내보낸 기어 명령
        self._gear_streak = 0       # 목표 기어 연속 유지 주기 수
        self._zero_streak = 0       # 속도 0 연속 유지 주기 수
        self._ok_streak   = 0       # 가드 위반 없음 연속 유지 주기 수
        self._lost_fatal  = False   # LOST 사유가 복구불가인가
        self._released    = False   # 이번 세션에서 제어권을 이미 넘겼는가
        # HANDOVER 인계 판정용 TOD 명령 감시 (_cb_tod_cmd)
        self._tod_cmd_t   = None    # 마지막 TOD 명령 수신 시각
        self._tod_accel   = 0.0     # 그 명령의 가속 값
        self._tod_remote  = False   # 그 명령의 remote_flag
        self._handover_stop_t = None  # HANDOVER 에서 정차가 시작된 시각
        self._handover_req = False    # [ToD 요청] 요청 (제어 루프에서 처리)
        self._stop_req = False        # [정지] 요청 (제어 루프에서 처리)
        self._handover_cancel_req = False   # [인계 취소] 요청 (제어 루프에서 처리)
        self._settle_t0 = None      # 변속 진정 시작 시각 (None = 아직 미성립)
        self._steer_cmd = 0.0
        self._cte       = 0.0
        self._tick      = 0
        self._last_reason = ''
        # DR 상태. None = pose_source 를 한 번도 못 받았다 = DR 스택 없음
        # → 기존 동작 그대로 (열화 시 즉시 제동 정차).
        self._dr_src     = None
        self._dr_src_t   = None
        self._dr_elapsed = 0.0
        self._dr_dist    = 0.0
        self._dr_jump    = 0.0
        self._dr_gate_ok = True
        self._dr_logged  = False

        # ── 통신 ────────────────────────────────────────────────────
        self._pub_cmd   = rospy.Publisher('/autonomous/control_cmd',
                                          ControlCmd, queue_size=1)
        self._pub_cte   = rospy.Publisher('/autonomous/cross_track_error',
                                          Float32, queue_size=1)
        self._pub_path  = rospy.Publisher('/autonomous/planned_path',
                                          Path, queue_size=1, latch=True)
        self._pub_state = rospy.Publisher('/autonomous/follower_state',
                                          String, queue_size=1, latch=True)
        self._pub_prog  = rospy.Publisher('/autonomous/progress',
                                          Float32, queue_size=1)
        self._pub_la    = rospy.Publisher('/autonomous/lookahead_vis',
                                          Marker, queue_size=1)
        # engage 가 막힌 사유. 판단 주체가 follower 이므로 여기서 발행하고
        # 패널은 받아쓰기만 한다 — 패널이 게이트 조건을 따로 구현하면
        # follower 와 어긋난다 (실제로 어긋나서 "버튼은 눌리는데 아무 일도
        # 안 일어나는" 상태가 됐다). 통과 시에는 빈 문자열.
        self._pub_block = rospy.Publisher('/autonomous/engage_block',
                                          String, queue_size=1, latch=True)
        self._last_block = None
        # "지금 자율주행을 켜면 engage 될 수 있는가". 빈 문자열이면 준비됨.
        #
        # ★ engage_block 과 다르다. engage_block 은 조작자가 이미 켠 뒤에만
        #   사유를 싣는다(안 켠 상태의 'enable=false' 는 사유가 아니라 정상이라
        #   빈 문자열로 둔다). 그래서 "켜기 전에 켤 수 있는지" 를 물을 수단이
        #   없었다. 차량 측 모드 매니저가 [자율주행] 버튼을 열어줄지 판단하려면
        #   이 정보가 필요하다 — UI 가 조건을 자체 구현하면 follower 와 어긋난다
        #   (실제로 어긋나 "버튼은 눌리는데 아무 일도 안 일어나는" 상태가 됐다).
        self._pub_ready = rospy.Publisher('/autonomous/engage_ready',
                                          String, queue_size=1, latch=True)
        self._last_ready = None
        # 지금 인계를 취소할 수 있는가. 감속 중 true, 정차 후 false.
        #
        # ★ 판단 주체는 follower 다. 패널이 속도를 보고 스스로 판정하면 곧
        #   어긋난다 — engage 게이트를 패널이 자체 구현했다가 "버튼은 눌리는데
        #   아무 일도 안 일어나는" 상태가 됐던 것과 같은 실수가 된다.
        self._pub_cancelable = rospy.Publisher('/autonomous/handover_cancelable',
                                               Bool, queue_size=1, latch=True)
        self._last_cancelable = None
        # E-STOP 사유. 상태(follower_state)만으로는 왜 세웠는지 알 수 없다.
        self._pub_estop = rospy.Publisher('/autonomous/estop_reason',
                                          String, queue_size=1, latch=True)
        # PARKED 진입 = 자율주행 세션 종료 선언. 그 사실을 mode_manager 에
        # 알리는 유일한 수단이 이 토픽이다 (_release_control 주석 참조).
        #
        # ★ latch 를 쓰지 않는다. latch 하면 그 뒤 조작자가 다시 자율주행을
        #   켠 상태에서 mode_manager 가 재기동될 때 이 낡은 false 가 배달되어,
        #   주행 중인데 TOD 로 전환돼 버린다. 전이 시점에 한 번만 알린다.
        self._pub_enable = rospy.Publisher('/autonomous/enable',
                                           Bool, queue_size=1)

        rospy.Subscriber('/autonomous/pose', PoseStamped, self._cb_pose, queue_size=5)
        rospy.Subscriber(fixq_topic, UInt8, self._cb_fixq, queue_size=5)
        rospy.Subscriber('/autonomous/pose_source', UInt8, self._cb_pose_src,
                         queue_size=5)
        rospy.Subscriber('/autonomous/dr_status', Float32MultiArray,
                         self._cb_dr_status, queue_size=5)
        rospy.Subscriber(pvd_topic, ProbeVehicleData, self._cb_pvd, queue_size=5)
        rospy.Subscriber('/autonomous/enable', Bool, self._cb_enable, queue_size=5)
        rospy.Subscriber('/autonomous/stop', Bool, self._cb_stop, queue_size=5)
        rospy.Subscriber('/autonomous/handover_request', Bool,
                         self._cb_handover, queue_size=5)
        rospy.Subscriber('/autonomous/handover_cancel', Bool,
                         self._cb_handover_cancel, queue_size=5)
        rospy.Subscriber(tod_cmd_topic, ControlCmd, self._cb_tod_cmd,
                         queue_size=5)
        rospy.Subscriber('/autonomous/route_select', String,
                         self._cb_route_select, queue_size=5)

        self._pub_state.publish(String(data=self._state))

        # 레인렛 스택과의 공존은 명령 이중 발행을 만든다 — 시작 시 1회 확인하고
        # 이후 5초마다 재확인한다 (나중에 다른 런치가 뜨는 경우까지 잡는다).
        self._conflicts = self._check_conflicts()
        if self._conflicts:
            rospy.logerr('[follower] ★ 충돌 노드 감지: %s',
                         ', '.join(self._conflicts))
            rospy.logerr('[follower] ★ 레인렛 스택과 동시 실행 중입니다. '
                         'engage 를 차단합니다.')
            rospy.logerr('[follower] ★ 해당 런치를 내리거나, 별도 ROS 마스터'
                         '(scripts/replay_test.sh)에서 실행하세요.')

        rospy.loginfo('[follower] 준비 완료  route_dir=%s', self.route_dir)
        avail = self._list_routes()
        rospy.loginfo('[follower] 사용 가능 경로: %s', avail or '(없음)')
        if default_route:
            ok, msg = self._load_route(default_route)
            (rospy.loginfo if ok else rospy.logerr)('[follower] %s', msg)

        rospy.Timer(rospy.Duration(1.0 / max(self.rate_hz, 1.0)), self._cb_control)

    # ══ 경로 ═════════════════════════════════════════════════════════
    def _list_routes(self):
        try:
            return sorted(f[:-4] for f in os.listdir(self.route_dir)
                          if f.endswith('.csv'))
        except OSError:
            return []

    def _load_route(self, name):
        if self._state in BUSY_STATES:
            return False, f'주행 중({self._state})에는 경로 교체 불가'
        if self._v_meas > 0.3:
            return False, f'주행 중(v={self._v_meas:.2f} m/s)에는 경로 교체 불가'

        path = os.path.join(self.route_dir, f'{name}.csv')
        if not os.path.isfile(path):
            return False, f'경로 파일 없음: {path}'

        try:
            r = wl.Route.load(path)
        except Exception as e:      # noqa: BLE001
            return False, f'경로 로드 실패: {e}'

        # ★ proj_string 불일치는 조용히 수십~수백 m 틀어지므로 반드시 거부.
        #   self.proj_string 은 기동 시 비어 있지 않음이 보장되므로
        #   (없으면 노드가 안 뜬다) 검사를 건너뛸 경로가 없다.
        if r.proj_string != self.proj_string:
            return False, ('proj_string 불일치 — 로드 거부\n'
                           f'  경로 : {r.proj_string}\n'
                           f'  설정 : {self.proj_string}')
        if len(r) < 2:
            return False, f'점 개수 부족: {len(r)}'

        warns = r.validate()
        for w in warns:
            rospy.logwarn('[follower] 경로 경고: %s', w)

        self.route     = r
        self._xy       = r.xy()
        self._yaws     = r.yaws()
        self._vs       = r.vs()
        self._ss       = r.ss()
        # 종점 가상연장 방향은 로드 시 한 번만 구한다 (경로가 안 바뀌므로).
        self._end_yaw  = wl.terminal_yaw(self._xy, self._ss, self.end_yaw_span)
        d = math.degrees(wl.normalize_angle(self._end_yaw - self._yaws[-1]))
        if abs(d) > 15.0:
            rospy.logwarn('[follower] 종점 방향 보정: 마지막점 yaw %.1f° → '
                          '구간(%.1fm) 방향 %.1f°  (차이 %.1f°) — 종점 부근이 '
                          '오염됐을 수 있다',
                          math.degrees(self._yaws[-1]), self.end_yaw_span,
                          math.degrees(self._end_yaw), d)
        self._last_idx = None
        self._set_state(IDLE)
        self._publish_path()
        return True, (f'경로 로드: {name}  {len(r)}점 / {r.length():.2f} m '
                      f'/ v_max {self._vs.max():.2f} m/s'
                      + (f'  (경고 {len(warns)}건)' if warns else ''))

    def _publish_path(self):
        msg = Path()
        msg.header.stamp = rospy.Time.now()
        msg.header.frame_id = self.map_frame
        for w in self.route.wps:
            ps = PoseStamped()
            ps.header = msg.header
            ps.pose.position = Point(x=w.x, y=w.y, z=0.0)
            qx, qy, qz, qw = wl.yaw_to_quat(w.yaw)
            ps.pose.orientation = Quaternion(x=qx, y=qy, z=qz, w=qw)
            msg.poses.append(ps)
        self._pub_path.publish(msg)

    # ══ 콜백 ═════════════════════════════════════════════════════════
    def _cb_pose(self, msg):
        self._pose = msg
        self._pose_t = rospy.Time.now()

    def _cb_fixq(self, msg):
        self._fixq = int(msg.data)
        self._fixq_t = rospy.Time.now()
        if self.require_fixq > 0 and self._fixq != self.require_fixq:
            if self._fixq_bad_t is None:
                self._fixq_bad_t = self._fixq_t
        else:
            self._fixq_bad_t = None

    def _cb_pose_src(self, msg):
        self._dr_src = int(msg.data)
        self._dr_src_t = rospy.Time.now()

    def _cb_dr_status(self, msg):
        d = list(msg.data)
        if len(d) >= 4:
            self._dr_elapsed, self._dr_dist, self._dr_jump = d[0], d[1], d[2]
            self._dr_gate_ok = (d[3] != 0.0)

    def _dr_fresh(self):
        """pose_source 가 살아 있는가. 없으면 DR 스택이 없는 것으로 본다."""
        if self._dr_src is None or self._dr_src_t is None:
            return False
        return (rospy.Time.now() - self._dr_src_t).to_sec() <= self.dr_src_timeout

    def _dr_driving(self):
        """지금 발행되는 pose 가 추측항법 위치인가 (속도 상한 판단용)."""
        return self._dr_fresh() and self._dr_src == wl.SRC_DR

    def _dr_carry(self):
        """열화 구간을 DR 로 계속 통과해도 되는가. (가능, 불가사유) 반환.

        사유 None + False 는 "DR 이 애초에 관여하지 않는다"는 뜻이다
        (DR 스택 없음 / 아직 GNSS Fixed). 그 경우 호출자는 기존 사유를 쓴다.
        """
        # ★ 주행 중에만 DR 이 관여한다. 체결·변속·정차 대기(LOST)에서는
        #   실측 Fixed 를 요구한다 — DR 은 '움직이는 차를 계속 움직이게'
        #   하려는 것이지, 멈춘 차를 불확실한 위치에서 출발시키는 수단이
        #   아니다. LOST 에서 경과가 계속 쌓이므로 예산으로도 자연히 막힌다.
        if self._state not in (TRACKING, APPROACH):
            return False, None
        if not self._dr_fresh():
            return False, None
        if self._dr_src != wl.SRC_DR:
            return False, None
        if not self._dr_gate_ok:
            return False, 'DR 헤딩 게이트 실패'
        # quality 6(수신기 자체 추정)은 헤딩마저 수신기 DR 일 수 있어
        # 독립 증거가 아니다 — 예산을 따로, 짧게 준다 (설계 §12-2 ①).
        budget = self.dr_budget_est if self._fixq == 6 else self.dr_budget
        if self._dr_elapsed > budget:
            return False, (f'DR 예산 초과 {self._dr_elapsed:.1f}/{budget:.0f}s')
        # 종점 근처는 DR 로 들어가지 않는다. 종방향 오차가 파킹 위치를
        # 틀어뜨리는데, 정차 시퀀스는 그것을 되돌릴 수단이 없다 (§4-7).
        if self._ss is not None and self._last_idx is not None:
            rem = float(self._ss[-1] - self._ss[self._last_idx])
            if rem <= self.dr_goal_lock:
                return False, f'종점 {rem:.1f} m 전 — DR 금지'
        return True, None

    def _cb_pvd(self, msg):
        self._v_meas = float(msg.velocity) / 3.6      # uint8 km/h → m/s
        # 기어·체결 응답도 여기서 온다. kona_control_probe 가
        # GearReport.gear_current 와 (acc_en && eps_en) 을 실어 보낸다.
        self._gear_cur    = int(msg.gear_status)
        self._mode_status = int(msg.vehicle_mode_status)
        self._steer_meas  = float(msg.steering_wheel)

    def _cb_enable(self, msg):
        want = bool(msg.data)
        if want != self._enabled:
            rospy.loginfo('[follower] enable → %s', want)
        self._enabled = want

    def _cb_stop(self, msg):
        """[정지] 요청. 플래그만 세우고 전이는 제어 루프에 맡긴다.

        ★ 콜백에서 상태를 직접 바꾸면 안 된다 — _cb_handover 주석의 경합과
          똑같은 문제가 여기에도 있었다. `_enabled = False` 와
          `_set_state(ABORT)` 사이에 제어 루프가 끼어들면, 두 스레드가 모두
          옛 상태를 읽고 나중에 쓰는 쪽이 이긴다. 루프가 이기면 ABORT 가
          IDLE 로 덮여 **제동 없이 굴러간다** — 정지를 눌렀는데 안 서는
          가장 나쁜 실패다. 전이를 제어 루프 한 스레드로 모아 없앤다."""
        if bool(msg.data):
            self._stop_req = True

    def _begin_stop(self):
        """[정지] 요청 처리. 제어 루프에서만 호출한다.

        enable=false 는 명령을 0 으로 두고 손을 떼는 것이라 차가 굴러간다.
        여기서는 ABORT 로 보내 a_dec 감속을 계속 내보낸다."""
        if self._state in (TRACKING, APPROACH, LOST, HANDOVER):
            # HANDOVER 도 여기서 받는다. 인계를 기다리는 중이라도 조작자가
            # 세우겠다고 하면 ABORT 로 보내 체결까지 풀어야 한다 — [정지]는
            # 순차 인계를 우회하는 즉시 경로로 일부러 남겨둔 수단이다.
            rospy.logwarn('[follower] ■ 사용자 정지 요청 — %s 에서 제동 시작',
                          self._state)
            self._last_reason = '사용자 정지 요청'
            self._enabled = False       # 멈춘 뒤 곧바로 재engage 되지 않게
            self._set_state(ABORT)
        elif self._state in (ARMING, SHIFTING):
            # 아직 정차 상태다. 감속할 게 없으니 곧바로 체결을 푼다.
            rospy.logwarn('[follower] ■ 사용자 정지 요청 — %s 에서 체결 해제',
                          self._state)
            self._last_reason = '사용자 정지 요청'
            self._enabled = False
            self._set_state(IDLE)
        elif self._state in (PARKING, ESTOP):
            # ★ 파킹 중에도 반드시 개입할 수 있어야 한다.
            #   P 가 안 물리면 PARKING 에 무한히 머무는데(설계대로), 기어가
            #   D 인 채 제동만으로 붙잡혀 있을 수 있다. 그 상태에서 조작자가
            #   세울 수단이 없으면 갇힌다 — 실차에서 정지를 3회 눌렀는데
            #   전부 무시된 일이 있었다.
            #   ABORT 로 보내 제동으로 확실히 세우고 제어권을 넘긴다.
            rospy.logwarn('[follower] ■ 사용자 정지 요청 — %s 중단 '
                          '(gear_status=%s). 제동 후 제어권을 넘긴다',
                          self._state, self._gear_cur)
            self._last_reason = '사용자 정지 요청 (파킹 중단)'
            self._enabled = False
            self._set_state(ABORT)
        else:
            rospy.loginfo('[follower] 정지 요청 무시 (상태 %s)', self._state)

    def _cb_tod_cmd(self, msg):
        """TOD 명령 감시. 제어에는 쓰지 않는다 — HANDOVER 에서 조작자가
        실제로 차를 잡고 출발시키려는지 판정하는 데만 쓴다."""
        self._tod_cmd_t  = rospy.Time.now()
        self._tod_accel  = float(msg.acceleration)
        self._tod_remote = bool(msg.remote_flag)

    def _tod_ready(self):
        """TOD 가 이어받아 출발할 준비가 됐는가. 셋을 모두 요구한다.

        · 명령이 신선한가      — 연결이 살아 있는가
        · remote_flag 가 섰는가 — 조작자가 제어를 잡았는가
        · 가속이 올라왔는가     — 실제로 출발하려 하는가

        신선도만 보면 안 된다. TOD 측에 남아 있던 낡은 가속값이 그대로
        통과해 인계 순간 차가 튀어나간다."""
        if self._tod_cmd_t is None:
            return False
        if (rospy.Time.now() - self._tod_cmd_t).to_sec() > self.handover_fresh:
            return False
        return self._tod_remote and self._tod_accel > self.handover_go_accel

    def _hand_to_tod(self, why):
        """mode_manager 에 제어권을 넘긴다 (enable=false).

        ★ 넘기려는 명령이 CAN 까지 나간 뒤에만 호출할 것. 넘기는 순간부터 이
          노드의 명령은 mode_manager 에서 버려지고, kona_control_probe 는
          워치독이 없어 마지막으로 전달된 명령을 계속 재전송한다.

        ★ _enabled 를 여기서 내린다. 발행한 enable=false 는 마스터를 한 바퀴
          돌아 _cb_enable 로 돌아오므로 몇 틱이 걸린다. 그동안 _enabled 가
          True 로 남아 있으면 곧이어 IDLE 로 간 순간 _engage_block 을 통과해
          그대로 재체결(ARMING)된다 — 방금 넘긴 차를 도로 잡는 셈이다."""
        self._enabled = False
        self._released = True
        self._pub_enable.publish(Bool(data=False))
        rospy.loginfo('[follower] 제어권 이전 → TOD (%s)', why)

    def _cb_handover_cancel(self, msg):
        """[인계 취소] 요청. 플래그만 세우고 전이는 제어 루프에 맡긴다
        (_cb_handover 와 같은 이유 — 콜백에서 상태를 바꾸면 경합한다)."""
        if bool(msg.data):
            self._handover_cancel_req = True

    def _cancel_handover(self):
        """인계를 취소하고 주행을 재개한다. 제어 루프에서만 호출한다.

        ★ 감속 중에만 허용한다. 두 구간의 성격이 다르다.

          감속 중 — 되돌려도 안전하다. _begin_handover 가 _enabled 를 건드리지
            않았고 기어 D·체결(remote_flag)도 유지 중이라, 상태만 되돌리면
            그대로 주행이 이어진다. 재체결도 재변속도 engage 재검사도 없다.
            직진 제동이라 CTE 도 거의 그대로다.

          정차 후 — 거부한다. 이 시점에 조작자는 이미 화면과 세션을 잡고
            가속을 넣으려 하고 있다(그 가속이 인계 조건이다). 여기서 자율이
            갑자기 재출발하면 조작자에게는 예고 없이 차가 움직이는 것이 된다.
            자율로 돌아가려면 [정지] → IDLE → 재engage 를 쓴다.

        가드는 따로 보지 않는다. TRACKING 으로 돌아가면 다음 틱에 통상
        _guard_violation() 을 다시 지나므로, 감속 중 RTK 가 떨어졌다면
        그때 LOST 로 간다 — 자기 교정된다."""
        if self._state != HANDOVER:
            return                      # 인계 중이 아니면 조용히 무시
        if self._handover_stop_t is not None:
            rospy.logwarn('[follower] 인계 취소 불가 — 이미 정차해 인계 대기 중. '
                          '자율로 돌아가려면 [정지] 후 다시 실행하라')
            return
        rospy.logwarn('[follower] ◆ 인계 취소 — 감속 중단하고 주행을 재개한다 '
                      '(v=%.2f m/s)', self._v_meas)
        self._last_reason = '인계 취소'
        self._handover_stop_t = None
        self._set_state(TRACKING)

    def _cb_handover(self, msg):
        """[ToD 요청] 요청. 플래그만 세우고 전이는 제어 루프에 맡긴다.

        ★ 콜백에서 상태를 직접 바꾸면 안 된다. _enabled=False 와
          _set_state(HANDOVER) 는 별개의 문장이라 그 사이에 제어 루프가
          끼어들 수 있고, 그러면 루프가 "enable=false → IDLE" 규칙을 적용해
          HANDOVER 진입 직후 IDLE 로 튕겨 나간다 (통합 테스트에서 진입 6 ms
          뒤 이탈로 재현됨). 결과는 제동 없는 타력주행 — 고치려던 바로 그
          증상이다. 전이를 한 스레드(제어 루프)로 모아 경합을 없앤다."""
        if bool(msg.data):
            self._handover_req = True

    def _begin_handover(self):
        """[ToD 요청] 요청 처리. 제어 루프에서만 호출한다.

        패널이 enable=false 를 직접 쏘던 예전 방식의 문제는 HANDOVER 상수
        주석 참조. 즉시 손을 떼야 하는 긴급 상황에는 [정지]를 쓴다."""
        if self._state == HANDOVER:
            rospy.loginfo('[follower] ToD 요청 무시 — 이미 인계 중')
            return

        if self._state in (PARKING, ESTOP):
            # 비상 파킹이 우선이다. 여기서 넘기면 P 체결을 확인하지 못한 채
            # 손을 떼게 된다. 세워야 하면 [정지]를 쓴다 (PARKING/ESTOP →
            # ABORT 경로가 _cb_stop 에 있다).
            rospy.logwarn('[follower] ToD 요청 무시 (%s 진행 중) — '
                          '세우려면 [정지]를 쓰라', self._state)
            return

        if self._state in (IDLE, PARKED):
            # 이미 체결이 풀린 상태(remote_flag=false)라 CAN 에 남아 있는
            # 명령도 해제 명령이다. 제동할 것도 정리할 것도 없으므로 곧바로
            # 넘긴다.
            rospy.loginfo('[follower] ToD 요청 — %s (미체결) 즉시 인계',
                          self._state)
            self._enabled = False
            self._hand_to_tod(f'{self._state} 에서 즉시 인계')
            return

        # 주행 중(TRACKING/APPROACH/LOST)이든 정차 체결 중(ARMING/SHIFTING/
        # STOPPED)이든 체결이 걸려 있다. 제동을 걸어 세우고, 그 명령이 CAN
        # 까지 나간 뒤에 넘긴다.
        rospy.logwarn('[follower] ◆ ToD 요청 — %s 에서 제동 시작. '
                      '정차 후 TOD 가속 명령을 기다린다', self._state)
        self._last_reason = 'ToD 요청'
        # ★ _enabled 는 건드리지 않는다 (_to_estop 과 같은 이유).
        #   여기서 내리면 조작자의 개입과 구분되지 않을 뿐 아니라, 인계 대기가
        #   시간 초과되어 PARKING 으로 넘어가는 순간 "enable=false → IDLE"
        #   규칙에 걸려 파킹이 곧바로 취소된다 (실측: PARKING 진입 42 ms 뒤
        #   IDLE 로 이탈해 체결이 풀린 채 종단하지 못했다).
        #   재engage 차단은 실제로 제어권을 넘기는 시점(_hand_to_tod)에서 한다.
        #   HANDOVER 에 머무는 동안은 어차피 재engage 경로가 없다 — 이 상태의
        #   제어 블록이 매 틱 조기 반환하므로 IDLE 의 engage 검사에 닿지 않는다.
        self._handover_stop_t = None
        self._set_state(HANDOVER)

    def _cb_route_select(self, msg):
        ok, m = self._load_route((msg.data or '').strip())
        (rospy.loginfo if ok else rospy.logerr)('[follower] %s', m)

    # ══ 가드 ═════════════════════════════════════════════════════════
    def _guard_violation(self):
        """(사유, 복구불가) 를 돌려준다. 사유가 None 이면 정상.

        복구불가 = 제자리에서 기다려도 해결되지 않는 것.
          · RTK 품질 저하(DGPS / RTK Float), pose 지연 → 기다리면 돌아온다.
            제동으로 세우고 회복을 기다린 뒤 재개한다.
          · 경로 이탈 → 차를 옮겨야 하므로 대기가 무의미하다. 바로 E-STOP.
        """
        if self.route is None:
            return '경로 없음', True
        if self._pose is None or self._pose_t is None:
            return 'pose 미수신', False
        age = (rospy.Time.now() - self._pose_t).to_sec()
        if age > self.pose_timeout_s:
            return f'pose 지연 {age:.2f}s', False
        if self.require_fixq > 0 and self._fixq != self.require_fixq:
            # 디바운스가 꺼져 있으면(기본) 즉시 위반. 켜져 있으면 저하가
            # fixq_debounce 초 이상 지속된 뒤에야 위반으로 올린다.
            held = (rospy.Time.now() - self._fixq_bad_t).to_sec() \
                if self._fixq_bad_t is not None else 0.0
            if self.fixq_debounce <= 0.0 or held >= self.fixq_debounce:
                carry, why = self._dr_carry()
                if carry:
                    # ★ 여기가 이 기능의 전부다 — 열화가 위반이 아니게 된다.
                    #   pose 는 이미 localization 이 DR 로 대체해 두었고,
                    #   속도 상한은 아래 제어부에서 건다.
                    if not self._dr_logged:
                        rospy.logwarn(
                            '[follower] ★ DR 주행 — fix_quality=%d(%s), '
                            '경과 %.1f s, 속도 상한 %.1f m/s',
                            self._fixq, FIXQ_NAME.get(self._fixq, '?'),
                            self._dr_elapsed, self.dr_speed_max)
                        self._dr_logged = True
                else:
                    base = (f'RTK 품질 저하 fix_quality={self._fixq}'
                            f'({FIXQ_NAME.get(self._fixq, "?")})')
                    return (f'{base} · {why}' if why else base), False
        else:
            self._dr_logged = False
        # DR 이 스스로 중단을 선언했다 (헤딩 게이트 실패 / 복귀 점프 과대).
        # 품질이 Fixed 로 돌아왔더라도 방금까지 쓰던 위치가 틀렸다는 뜻이라
        # 일단 세우고 회복을 확인한다.
        if self._dr_fresh() and self._dr_src == wl.SRC_INVALID \
                and self._fixq == self.require_fixq:
            return ('DR 중단 — 위치 신뢰 불가 '
                    f'(마지막 점프 {self._dr_jump:.2f} m)'), False
        if abs(self._cte) > self.lost_cte_m:
            return f'횡오차 초과 {self._cte:+.2f} m', True
        return None, False

    def _check_conflicts(self):
        """레인렛 스택이 같은 마스터에 살아 있는지 확인.

        둘이 함께 돌면 /autonomous/control_cmd 를 두 노드가 발행하고
        /autonomous/pose 도 이중 발행되어 어느 명령이 CAN 으로 나가는지
        예측할 수 없다. 발견되면 engage 를 차단한다."""
        try:
            names = set(rosnode.get_node_names())
        except Exception:       # noqa: BLE001 — 마스터 조회 실패 시 통과시키지 않음
            return ['노드 목록 조회 실패']
        return [n for n in CONFLICT_NODES if n in names]

    def _engage_block(self, idx, ignore_enable=False):
        """engage 를 막는 사유. 없으면 None. (간이 arming)

        ignore_enable=True 면 "지금 켜면 걸릴까" 를 묻는 것이다 (engage_ready).
        조작 주체가 아직 켜지 않은 상태에서 버튼을 열어줄지 판단할 때 쓴다."""
        if self._conflicts:
            return f'충돌 노드 실행 중: {", ".join(self._conflicts)}'
        # 추측항법 위치로 새 주행을 시작하지 않는다. DR 은 이미 달리고 있는
        # 차를 계속 달리게 하는 수단이고, 출발점은 실측이어야 한다.
        if self._dr_fresh() and self._dr_src != wl.SRC_GNSS_FIXED:
            return ('위치 출처가 실측 RTK Fixed 가 아니다 '
                    f'(pose_source={self._dr_src})')
        if not ignore_enable and not self._enabled:
            return 'enable=false'
        if self._v_meas > self.engage_max_v:
            return f'속도 초과 {self._v_meas:.2f} > {self.engage_max_v:.2f} m/s'
        if abs(self._cte) > self.lost_cte_m:
            return f'경로 횡방향 이탈 {self._cte:+.2f} m (상한 {self.lost_cte_m:.1f})'

        # CTE 는 접선에 수직인 성분만 본다 — 외적이라 종방향 성분이 상쇄된다.
        # 따라서 경로 "선상"에 있기만 하면 시작점보다 30 m 앞이든 종점보다
        # 50 m 뒤든 CTE 는 0 이고 그대로 engage 된다. 그 상태로 물리면
        # lookahead 반경 안에 경로 구간이 없어 종점을 향해 조향하므로,
        # 차가 경로를 향해 스스로 달려간다. 실거리로 따로 막는다.
        px = self._pose.pose.position.x
        py = self._pose.pose.position.y
        dist = math.hypot(px - float(self._xy[idx, 0]),
                          py - float(self._xy[idx, 1]))
        if dist > self.engage_max_dist:
            return (f'경로에서 {dist:.2f} m 떨어짐 '
                    f'(상한 {self.engage_max_dist:.1f} m)')

        yaw = wl.quat_to_yaw(*self._quat(self._pose))
        err = wl.normalize_angle(self._yaws[idx] - yaw)
        if abs(err) > self.engage_max_hdg:
            return f'방향 불일치 {math.degrees(err):+.1f}°'
        return None

    @staticmethod
    def _quat(pose_msg):
        q = pose_msg.pose.orientation
        return q.x, q.y, q.z, q.w

    def _set_state(self, s):
        # IDLE·PARKED 가 아니면 이미 자율주행이 진행 중이라 새로 켤 여지가 없다.
        # 전이의 단일 관문이라 여기 한 줄이면 모든 경로가 덮인다.
        if s not in (IDLE, PARKED):
            self._set_ready(f'{s} 진행 중')
        # HANDOVER 를 벗어나면 취소할 대상이 없다. 전이의 단일 관문이라
        # 여기 한 줄이면 모든 출구(인계 완료·타임아웃·ABORT·취소)가 덮인다.
        if s != HANDOVER:
            self._set_cancelable(False)
        if s != self._state:
            rospy.loginfo('[follower] %s → %s%s', self._state, s,
                          f'  ({self._last_reason})' if self._last_reason else '')
            self._state = s
            # IDLE 을 벗어나면 차단 사유는 더 이상 유효하지 않다
            if s != IDLE:
                self._set_block('')
            else:
                # IDLE 복귀 = 비상 상황 종료. 깜빡이 래치를 여기서만 지운다
                # (IDLE 로 가는 모든 경로가 이 함수를 지난다).
                self._hazard_latch = False
            self._state_t0 = rospy.Time.now()
            self._gear_streak = 0
            self._zero_streak = 0
            self._ok_streak = 0
            self._settle_t0 = None
            self._released = False      # PARKED 재진입 시 다시 알릴 수 있게
            self._pub_state.publish(String(data=s))

    def _state_age(self):
        return (rospy.Time.now() - self._state_t0).to_sec()

    def _to_estop(self, reason):
        """회복 불가 판정 → E-STOP. 사유를 반드시 남긴다."""
        rospy.logerr('[follower] ★★ E-STOP — %s', reason)
        self._pub_estop.publish(String(data=reason))
        # _enabled 는 건드리지 않는다. ESTOP → PARKING → PARKED 가 종단이라
        # 자동 재engage 경로가 없고, enable=false 는 조작자 개입 수단으로
        # 남겨두어야 한다 (내부에서 내려버리면 개입과 구분되지 않는다).
        self._last_reason = reason
        # 비상 깜빡이 래치. 이후 PARKING·PARKED 까지 유지된다 (_set_state(IDLE)
        # 에서만 해제). _set_state 보다 먼저 세워야 같은 주기의 _emit 부터 점등된다.
        self._hazard_latch = True
        self._set_state(ESTOP)

    def _release_control(self):
        """PARKED 안착 후 mode_manager 에 제어권을 돌려준다.

        ★ 왜 필요한가 — 내부 self._enabled 만 내리면 mode_manager 는 모른다.
          mode_manager 의 모드는 오직 /autonomous/enable 토픽으로만 바뀌고, 그
          토픽을 발행하는 것은 패널뿐이기 때문이다. 그대로 두면 PARKED 이후에도
          mode_manager 가 AUTONOMOUS 에 남아 TOD 명령을 조용히 버린다 —
          조작자가 Connect·START 를 해도 차가 반응하지 않는데 화면에는 아무
          오류도 안 나온다 (실측: PARKED 후 control_cmd_final 에 계속 AUTO 만
          나갔다).

        ★ 왜 PARKED 진입 즉시가 아니라 release_delay_s 뒤인가 — 넘기는 순간부터
          이 노드의 명령은 mode_manager 에서 버려진다. 진입과 동시에 넘기면
          체결 해제 명령(PARKED = remote_flag false)이 CAN 까지 못 가고, 마지막
          으로 전달된 PARKING 명령(remote_flag true + 제동)이 그대로 남는다.
          조작자가 접속하지 않으면 EPS/ACC 가 물린 채 방치된다. 해제 명령을
          충분히 내보낸 뒤에 넘긴다.

        ★ 왜 한 번만인가 — PARKED 에 있는 동안 반복 발행하면 조작자가
          [자율주행 실행]을 눌러도 곧바로 false 로 덮어버린다.

        자기 자신도 이 토픽을 구독하지만 _enabled 가 이미 False 라
        _cb_enable 의 변화 검사에 걸려 로그도 남지 않는다 (루프 없음)."""
        self._released = True
        self._pub_enable.publish(Bool(data=False))
        rospy.loginfo('[follower] 자율주행 세션 종료 — 제어권 반환 '
                      '(enable=false). TOD 는 Connect·START 로 바로 '
                      '이어서 쓸 수 있다')

    def _set_cancelable(self, ok):
        """인계 취소 가능 여부를 발행한다. 바뀔 때만 보낸다 (latched)."""
        ok = bool(ok)
        if ok != self._last_cancelable:
            self._last_cancelable = ok
            self._pub_cancelable.publish(Bool(data=ok))

    def _set_ready(self, reason):
        """engage 준비 상태를 발행한다. 바뀔 때만 보낸다 (latched)."""
        reason = reason or ''
        if reason != self._last_ready:
            self._last_ready = reason
            self._pub_ready.publish(String(data=reason))

    def _set_block(self, reason):
        """engage 차단 사유를 발행한다. 바뀔 때만 보낸다 (latched)."""
        reason = reason or ''
        if reason != self._last_block:
            self._last_block = reason
            self._pub_block.publish(String(data=reason))

    # ══ 체결 / 변속 판정 ══════════════════════════════════════════════
    def _armed(self):
        """EPS·ACC 가 체결됐는지.

        vehicle_mode_status 계약 (kona_control_probe 가 생산):
            0 = 미체결          1 = 체결·자율주행       2 = 체결·원격운전

        ★ "체결됐는가" 는 in (1, 2) 다. == 2 로 쓰면 자율주행 중에는 1 이
          나오므로 ARMING 이 영영 통과하지 못한다 — 실차에서 자율주행이
          시작조차 안 됐다(2026-09-02). 이 값의 의미를 바꿀 때는 소비자를
          전수 확인할 것."""
        if not self.require_ack:
            return True
        return self._mode_status in (1, 2)

    def _gear_reached(self, target, need=None):
        """목표 기어가 need 주기만큼 연속 유지되면 True.

        변속기는 P-R-N-D 물리 순서를 통과하므로 전이 중 중간 기어(R, N)가
        리포트에 스쳐 지나간다. 첫 샘플로 완료를 선언하면 아직 물리지 않은
        상태에서 제동을 풀어버린다."""
        if need is None:
            need = self.shift_confirm
        if not self.require_ack:
            return True
        if self._gear_cur == target:
            self._gear_streak += 1
        else:
            self._gear_streak = 0
        return self._gear_streak >= need

    def _shift_phase(self, target, settle_msg):
        """변속 진행 상태를 한 주기 평가한다.

        반환  'wait'  아직 진행 중
              'done'  연속 확인 + 진정 완료
              'lost'  진정 중 목표 기어를 벗어남
              'timeout'
        호출자가 매 주기 제동 명령을 계속 내보내야 한다."""
        if self._settle_t0 is None:
            if self._gear_reached(target):
                self._settle_t0 = rospy.Time.now()
                rospy.loginfo('[follower] %s — 진정 %.1fs (제동 유지)',
                              settle_msg, self.shift_settle)
                return 'wait'
            return 'wait' if self._state_age() <= self.shift_timeout else 'timeout'

        if (rospy.Time.now() - self._settle_t0).to_sec() < self.shift_settle:
            return 'wait'
        if self.require_ack and self._gear_cur != target:
            return 'lost'
        return 'done'

    # ══ 제어 루프 ════════════════════════════════════════════════════
    def _cb_control(self, _evt):
        dt = 1.0 / max(self.rate_hz, 1.0)
        self._tick += 1

        # 5초마다 충돌 노드 재확인 (나중에 다른 런치가 떠도 잡는다)
        if self._tick % max(int(self.rate_hz) * 5, 1) == 0:
            was = bool(self._conflicts)
            self._conflicts = self._check_conflicts()
            if self._conflicts and not was:
                rospy.logerr('[follower] ★ 충돌 노드 감지: %s — engage 차단',
                             ', '.join(self._conflicts))
            if self._conflicts and self._state in (TRACKING, APPROACH):
                self._last_reason = '충돌 노드 감지'
                self._set_state(LOST)
            if self._conflicts and self._state in (ARMING, SHIFTING):
                self._last_reason = '충돌 노드 감지'
                self._set_state(IDLE)

        # enable 해제 → 즉시 IDLE (TOD 가 mode_manager 에서 명령을 가져감)
        # ABORT 만 제외한다. 정지 요청은 _enabled 를 내리므로, 여기서 걸러내지
        # 않으면 감속을 시작하기도 전에 IDLE 로 튕겨 타력주행이 된다.
        #
        # PARKING 은 제외하지 않는다. 처음엔 "파킹 도중 끊으면 P 확인을 못 한
        # 채 손을 떼게 된다"는 이유로 제외했는데, P 가 아예 안 물리는 경우를
        # 고려하지 않은 판단이었다. 그러면 조작자가 PARKING 에 갇혀 차를
        # 세울 수단이 없어진다 (실차에서 정지 3회가 모두 무시됐다).
        # 개입 가능성이 P 확인보다 우선한다.
        # PARKED 는 제외한다 — 완주 시 자동으로 False 가 되므로(아래 참조) 이
        # 규칙이 그대로 적용되면 조작자 개입 없이 곧장 IDLE 로 튕겨나가 종단
        # 상태(비상 깜빡이 유지 포함)가 무의미해진다. PARKED 탈출은 아래
        # PARKED 처리 블록에서 별도로 다룬다.
        # ── [정지] 요청 처리 ────────────────────────────────────────
        # 인계 요청보다 먼저 본다. 같은 틱에 둘 다 들어오면 긴급 정지가
        # 이긴다. 콜백이 아니라 여기서 전이하는 이유는 _cb_stop 주석 참조.
        if self._stop_req:
            self._stop_req = False
            self._begin_stop()

        # ── [인계 취소] 요청 처리 ────────────────────────────────────
        # [정지] 다음, 인계 요청 앞. 같은 틱에 정지와 취소가 겹치면 정지가
        # 이기고, 취소와 인계 요청이 겹치면 취소가 이긴다(이미 인계 중이므로
        # 새 인계 요청은 어차피 "이미 인계 중" 으로 무시된다).
        if self._handover_cancel_req:
            self._handover_cancel_req = False
            self._cancel_handover()

        # ── [ToD 요청] 요청 처리 ─────────────────────────────────────
        # ★ 반드시 아래 enable 검사보다 먼저, 그리고 콜백이 아니라 여기서
        #   전이한다. 콜백에서 _enabled=False 와 _set_state(HANDOVER) 를 따로
        #   쓰면 그 사이에 이 루프가 끼어들어 "enable=false → IDLE" 규칙을
        #   적용해 버린다 (_cb_handover 주석의 실측 참조). 같은 틱 안에서
        #   전이를 끝내야 그 창이 사라진다.
        if self._handover_req:
            self._handover_req = False
            self._begin_handover()

        # HANDOVER 도 제외한다. 인계는 _enabled 를 내린 채 진행하는데(재engage
        # 방지), 여기서 걸러내지 않으면 제동을 시작하기도 전에 IDLE 로 튕겨
        # ABORT 와 똑같은 타력주행이 된다.
        if not self._enabled and self._state not in (IDLE, ABORT, PARKED,
                                                     HANDOVER):
            self._last_reason = 'enable=false'
            self._set_state(IDLE)

        if self._state == ABORT:
            # 기어 명령은 바꾸지 않는다 — 굴러가는 중일 수 있으므로 변속하지
            # 않고 제동만 건다. PARKING 에서 중단해 들어온 경우 P 를 유지한다.
            self._emit(ABORT, self._steer_cmd, self.stop_brake, 0.0,
                       gear=self._gear_cmd_last)
            if self._v_meas < self.goal_stop_speed:
                self._last_reason = '정지 완료 (사용자 요청)'
                self._set_state(IDLE)
            return

        # ── ToD 요청 인계 ────────────────────────────────────────────
        # pose·경로가 없어도 진행해야 한다 (ABORT·PARKING 과 같은 이유).
        # 제동은 측위와 무관하게 계속 나가야 한다.
        if self._state == HANDOVER:
            # 기어·조향은 마지막 명령을 유지한다 — 굴러가는 중일 수 있으므로
            # 변속하지 않고 제동만 건다 (ABORT 와 같은 이유). 체결
            # (remote_flag)은 반드시 유지한다. 풀면 제동이 차에 먹지 않는다.
            self._emit(HANDOVER, self._steer_cmd, self.stop_brake, 0.0,
                       gear=self._gear_cmd_last)

            # 취소는 정차 전까지만 가능하다 (_cancel_handover 참조).
            self._set_cancelable(self._handover_stop_t is None)

            # 정차 판정. vehicle_speed 는 uint8 km/h 라 크립 중에도 0 을
            # 보고하므로 한 샘플로는 못 믿는다 — handover_hold 동안 연속으로
            # 낮아야 정차로 인정한다 (stop_confirm 주석과 같은 이유).
            if self._v_meas >= self.goal_stop_speed:
                self._handover_stop_t = None
            elif self._handover_stop_t is None:
                self._handover_stop_t = rospy.Time.now()
                rospy.loginfo('[follower] ToD 요청 — 정차. %.1fs 제동 유지 후 '
                              'TOD 가속 명령을 기다린다', self.handover_hold)

            held = (self._handover_stop_t is not None
                    and (rospy.Time.now() - self._handover_stop_t).to_sec()
                    >= self.handover_hold)

            if held and self._tod_ready():
                # 제동 명령이 이미 충분히 CAN 으로 나갔다. 이제 넘긴다.
                self._hand_to_tod(
                    f'TOD 가속 {self._tod_accel:+.2f} m/s^2 확인')
                self._last_reason = 'ToD 요청 완료'
                self._set_state(IDLE)
            elif self._state_age() > self.handover_timeout:
                # TOD 가 끝내 오지 않았다. 제동만 잡은 채 EPS/ACC 를 물려
                # 방치하지 않는다. P 체결 + 체결 해제까지 마치고 종단한다.
                #
                # ★ 단 정차한 뒤에만 넘긴다. PARKING 은 기어 P 를 명시적으로
                #   내보내는데, 아직 굴러가는 중이면 주행 중 P 요청이 된다.
                #   제동이 안 듣는 상황이라면 그때야말로 P 를 넣으면 안 된다.
                if not held:
                    rospy.logerr_throttle(
                        2.0, '[follower] ★★ 인계 대기 %.0fs 초과인데 아직 정차하지 '
                             '못했다 (v=%.2f). 제동을 유지한다 — 안전요원 개입 필요',
                        self.handover_timeout, self._v_meas)
                else:
                    rospy.logwarn('[follower] ★ TOD 인계 대기 %.0fs 초과 — 조작자 '
                                  '명령이 없다. 파킹으로 종단한다',
                                  self.handover_timeout)
                    self._last_reason = 'TOD 인계 대기 시간 초과'
                    self._set_state(PARKING)
            elif held:
                rospy.loginfo_throttle(
                    5.0, '[follower] TOD 인계 대기 — 가속 명령을 기다린다 '
                         '(remote_flag=%s, accel=%+.2f, 신선도 %s)',
                    self._tod_remote, self._tod_accel,
                    '없음' if self._tod_cmd_t is None else
                    f'{(rospy.Time.now() - self._tod_cmd_t).to_sec():.1f}s')
            return

        # ── 파킹 단계 ─────────────────────────────────────────────────
        # pose·경로가 없어도 진행해야 한다. 이미 정차했고 기어를 P 로
        # 넣는 일만 남았으므로 측위 상실이 중단 사유가 될 수 없다.
        if self._state == PARKING:
            self._emit(PARKING, 0.0, self.stop_brake, 0.0, gear=GEAR_PARK)

            # P 체결은 "gear_status 가 park_min_dwell 동안 끊김 없이 P" 여야
            # 인정한다. gear_status 는 명령에 즉시 반응하므로 짧은 확인으로는
            # 안 물린 것을 물렸다고 판정한다 (실차: 0.35 s 만에 통과했으나
            # 실제로는 P 가 안 들어갔다).
            need = max(1, int(self.park_dwell * self.rate_hz))
            held = self._gear_reached(GEAR_PARK, need)

            if held and self._state_age() >= self.park_dwell:
                if self._settle_t0 is None:
                    self._settle_t0 = rospy.Time.now()
                    rospy.loginfo('[follower] P 확인 (%.1fs 연속 유지) — '
                                  '진정 %.1fs (제동 유지)',
                                  self.park_dwell, self.shift_settle)
                elif (rospy.Time.now() - self._settle_t0).to_sec() \
                        >= self.shift_settle:
                    self._last_reason = '파킹 완료'
                    # 완주 = 세션 종료. 재시작은 조작자의 새 조작(재 enable)
                    # 이어야 한다 — 리셋 안 하면 값이 이미 True라서 다시
                    # 눌러도 edge 가 안 생기거나(#13), 다른 지점에서 경로를
                    # 재로드했을 때 자동으로 재출발해 버린다(#12).
                    self._enabled = False
                    self._set_state(PARKED)
            else:
                # 지속 조건이 깨지면 진정 타이머도 무효다
                self._settle_t0 = None
                # ★ 확인 못 하면 PARKED 를 선언하지 않는다. 제동과 체결을
                #   유지한 채 여기 머문다 — 틀린 "파킹 완료"보다 안전하다.
                if self._state_age() > self.shift_timeout:
                    rospy.logwarn_throttle(
                        3.0, '[follower] ★ P 체결 미확인 (gear_status=%s, '
                             '%.0fs 경과) — 제동 유지 중. 안전요원이 기어를 '
                             '직접 확인하고 필요하면 수동으로 P 에 넣으라',
                        self._gear_cur, self._state_age())
            return

        if self._state == PARKED:
            if self._enabled:
                # 진입 시 False 로 리셋해뒀다(위 참조). 다시 True 라는 것은
                # 조작자가 "자율주행 실행"을 다시 눌렀다는 뜻 — IDLE 로
                # 돌아가 통상적인 engage 검사(_engage_block)를 새로 거치게
                # 한다. 경로 재로드 없이도, 재로드 후에도 동일하게 동작한다.
                self._last_reason = '재시작 요청'
                self._set_state(IDLE)
                return
            # 종단 상태 — 체결 해제. 기어 P, 가속 0, 조향 0.
            # PARKED 에서 다시 [자율주행] 을 누르면 IDLE 로 돌아가 통상 검사를
            # 새로 거치므로, 여기서는 준비된 것으로 본다.
            self._set_ready('')
            self._emit(PARKED, 0.0, 0.0, 0.0, gear=GEAR_PARK)
            # 해제 명령이 CAN 까지 나간 뒤에 mode_manager 에 제어권을 넘긴다.
            # 넘긴 뒤에는 이 _emit 이 계속 돌아도 mode_manager 가 버리므로
            # 마지막으로 전달된 명령(= 위 PARKED 해제 명령)이 그대로 유지된다.
            if not self._released and self._state_age() >= self.release_delay:
                self._release_control()
            return

        if self.route is None or self._pose is None:
            missing = '경로 미로드' if self.route is None else 'pose 미수신'
            self._set_ready(missing)
            if self._enabled:
                self._set_block(missing)
            else:
                self._set_block('')
            self._emit(IDLE, 0.0, 0.0, 0.0)
            return

        px = self._pose.pose.position.x
        py = self._pose.pose.position.y
        yaw = wl.quat_to_yaw(*self._quat(self._pose))

        # ① 최근접 인덱스 (이력 기반 국소 탐색 — 역행/반대편 스냅 방지)
        idx = wl.closest_index(self._xy, px, py, hint=self._last_idx)
        self._last_idx = idx

        # ② 횡오차
        self._cte = wl.cross_track_error(self._xy, self._yaws, idx, px, py)
        self._pub_cte.publish(Float32(data=self._cte))

        if self._tick % max(int(self.rate_hz), 1) == 0:
            self._pub_prog.publish(Float32(
                data=float(self._ss[idx] / max(self._ss[-1], 1e-9))))

        # ③ 상태 전이
        viol, viol_fatal = self._guard_violation()
        if self._state in (TRACKING, APPROACH) and viol:
            self._last_reason = viol
            self._lost_fatal = viol_fatal
            self._set_state(LOST)

        # 체결·변속 중 가드 위반 → 차는 정차 상태이므로 LOST(감속)가 아니라
        # 곧바로 체결을 풀고 IDLE 로 돌아간다.
        if self._state in (ARMING, SHIFTING) and viol:
            self._last_reason = viol
            self._set_state(IDLE)
            self._emit(IDLE, 0.0, 0.0, 0.0)
            return

        if self._state == IDLE:
            # "지금 켜면 되는가" 는 enable 여부를 빼고 본다 (engage_ready).
            self._set_ready(self._engage_block(idx, ignore_enable=True) or viol or '')
            block = self._engage_block(idx)
            # enable 을 누르지 않은 상태의 'enable=false' 는 사유가 아니라
            # 정상이다. 사용자가 실행을 요청했을 때만 사유를 띄운다.
            self._set_block((block or viol) if self._enabled else '')
            if block is None and viol is None:
                self._last_reason = ''
                # 새 자율주행 세션의 시작. 리셋하지 않으면 이전 세션에서 선
                # _released 가 남아 이번 세션의 PARKED 에서 제어권 반환
                # (_release_control)이 영영 실행되지 않는다.
                self._released = False
                self._set_state(ARMING)
            else:
                if self._tick % (int(self.rate_hz) * 5) == 0 and self._enabled:
                    rospy.loginfo_throttle(5.0, '[follower] 대기: %s',
                                           block or viol)
                self._emit(IDLE, 0.0, 0.0, 0.0)
                return

        # ── 체결: 기어 P 유지, 제동, 가속 0 ──────────────────────────
        # 조향은 실측값으로 물린다. EPS 체결 순간 목표각이 현재값과 다르면
        # 핸들이 튄다 (설계문서 §12-5). TRACKING 진입 후 슬루레이트 제한이
        # 목표까지 램프한다.
        if self._state == ARMING:
            self._steer_cmd = self._steer_meas
            self._emit(ARMING, self._steer_meas, self.stop_brake, 0.0,
                       gear=GEAR_PARK)
            if self._armed():
                self._last_reason = '체결 확인'
                self._set_state(SHIFTING)
            elif self._state_age() > self.arm_timeout:
                self._last_reason = ('체결 타임아웃 '
                                     f'(vehicle_mode_status={self._mode_status})')
                self._set_state(IDLE)
            return

        # ── 변속: 기어 D 명령, 제동 유지 ─────────────────────────────
        if self._state == SHIFTING:
            self._steer_cmd = self._steer_meas
            self._emit(SHIFTING, self._steer_meas, self.stop_brake, 0.0,
                       gear=GEAR_DRIVE)
            r = self._shift_phase(GEAR_DRIVE, 'D 확인')
            if r == 'done':
                self._last_reason = '변속 완료'
                self._set_state(TRACKING)
            elif r == 'timeout':
                self._last_reason = f'변속 타임아웃 (gear={self._gear_cur})'
                self._set_state(IDLE)
            elif r == 'lost':
                self._last_reason = f'진정 중 기어 이탈 (gear={self._gear_cur})'
                self._set_state(IDLE)
            return

        # ── 가드 위반: 제동 정차 + 회복 대기 ─────────────────────────
        # RTK 가 DGPS/Float 로 떨어지면 여기서 세우고 기다린다. 이전에는
        # 정차하면 곧바로 IDLE 로 체결을 풀어서, 조작자가 매번 다시 실행을
        # 눌러야 했고 실차에서 재체결이 3회 연속 실패했다.
        # 체결(remote_flag)과 기어를 유지한 채 기다리므로 회복되면 곧바로
        # 주행을 재개할 수 있다.
        if self._state == LOST:
            self._emit(LOST, self._steer_cmd, self.stop_brake, 0.0,
                       gear=self._gear_cmd_last)
            stopped = self._v_meas < self.goal_stop_speed

            if viol is None:
                self._ok_streak += 1
            else:
                self._ok_streak = 0
                # 대기 중에 복구불가 사유가 새로 뜨면 승격시킨다
                if viol_fatal:
                    self._lost_fatal = True
                    self._last_reason = viol

            # 복구불가 사유(경로 이탈 등)는 기다릴 이유가 없다
            if self._lost_fatal and stopped:
                self._to_estop(self._last_reason or '복구 불가')
                return

            need = max(1, int(self.recover_confirm * self.rate_hz))
            if stopped and self._ok_streak >= need:
                rospy.loginfo('[follower] 회복 확인 (%.1fs 연속) — 주행 재개',
                              self.recover_confirm)
                self._last_reason = '회복 후 재개'
                self._set_state(TRACKING)
                return

            if self._state_age() > self.recover_timeout:
                self._to_estop(f'{self.recover_timeout:.0f}s 내 미회복: '
                               f'{self._last_reason}')
                return

            if self._tick % max(int(self.rate_hz) * 2, 1) == 0:
                rospy.logwarn_throttle(
                    2.0, '[follower] 회복 대기 %.0f/%.0fs — %s',
                    self._state_age(), self.recover_timeout,
                    viol or '조건 충족, 정차 대기')
            return

        # ── E-STOP: 회복 불가로 판정. 제동으로 세운 뒤 파킹으로 넘긴다 ──
        if self._state == ESTOP:
            # 기어는 바꾸지 않는다 — 굴러가는 중일 수 있다.
            self._emit(ESTOP, self._steer_cmd, self.stop_brake, 0.0,
                       gear=self._gear_cmd_last)
            if self._v_meas <= 0.0:
                self._zero_streak += 1
            else:
                self._zero_streak = 0
            if self._zero_streak >= max(1, int(self.stop_confirm * self.rate_hz)):
                self._last_reason = 'E-STOP 정차 확인 — 파킹'
                self._set_state(PARKING)
            return

        # ── 도착 정차: 기어 D 유지, 제동 ─────────────────────────────
        # 완전히 멈추고 진정 시간이 지나야 파킹으로 넘어간다. 움직이는
        # 상태에서 P 를 넣지 않는다.
        if self._state == STOPPED:
            self._emit(STOPPED, self._steer_cmd, self.stop_brake, 0.0)
            # vehicle_speed 는 uint8 km/h — 1 km/h(0.28 m/s) 아래가 전부 0 이라
            # 크립 중에도 0 이 나온다. 제동을 잡은 채 연속 0 이 stop_confirm_s
            # 만큼 이어져야 정차로 인정한다. 움직이는 상태에서 P 를 넣으면
            # 변속기가 거부한다 (실차에서 실제로 안 물렸다).
            if self._v_meas <= 0.0:
                self._zero_streak += 1
            else:
                self._zero_streak = 0
            if self._zero_streak >= max(1, int(self.stop_confirm * self.rate_hz)):
                self._last_reason = f'완전 정차 확인 ({self.stop_confirm:.1f}s 연속)'
                self._set_state(PARKING)
            return

        remaining = float(self._ss[-1] - self._ss[idx])
        if self._state == TRACKING and remaining <= self.end_taper_m:
            self._last_reason = f'종점 {remaining:.1f} m 전'
            self._set_state(APPROACH)

        if self._state == APPROACH and self._v_meas < self.goal_stop_speed \
                and remaining < 1.0:
            self._last_reason = f'도착 (잔여 {remaining:.2f} m)'
            self._set_state(STOPPED)
            self._emit(STOPPED, self._steer_cmd, self.stop_brake, 0.0)
            return

        # ④ lookahead
        #    종점 이후는 마지막 접선 방향으로 가상 연장한다. 연장이 없으면
        #    차량이 마지막 점에 도달했을 때 그 점까지의 벡터 방향이 불안정해져
        #    조향이 발산한다 (실측 재현: 로드휠 90°).
        ld = min(max(self.ld_min + self.ld_k * self._v_meas, self.ld_min),
                 self.ld_max)
        lx, ly, found = wl.lookahead_point(self._xy, idx, px, py, ld,
                                           extend_yaw=self._end_yaw)

        # ⑤ Pure Pursuit → 조향휠 각
        delta = wl.pure_pursuit_steer(px, py, yaw, lx, ly, self.wheelbase)
        steer = math.degrees(delta) * self.steer_ratio
        steer = max(-self.max_steer_deg, min(self.max_steer_deg, steer))
        steer = wl.slew_limit(self._steer_cmd, steer, self.max_steer_rate, dt)
        self._steer_cmd = steer

        # ⑥ 속도 (경로에 담긴 프로파일 추종 — 고정 target_speed 아님)
        v_ref = float(self._vs[idx])
        # DR 주행 중에는 상한을 건다. 오차가 v·t 로 자라므로 속도를 낮추면
        # 같은 예산에서 오차가 그만큼 작아지고, 워치독이 없는 동안의 노출도
        # 줄어든다 (설계 §11-2).
        if self._dr_driving():
            v_ref = min(v_ref, self.dr_speed_max)
        accel = self.speed_kp * (v_ref - self._v_meas)
        accel = max(-self.a_dec, min(self.a_acc, accel))

        self._emit(self._state, steer, accel, v_ref)
        self._publish_la(lx, ly, found)

    # ══ 출력 ═════════════════════════════════════════════════════════
    def _emit(self, state, steer_deg, accel, v_ref, gear=None, indicator=None):
        """gear 를 주지 않으면 engage 여부로 정한다 (기존 거동).
        ARMING·PARKING·PARKED 는 P, SHIFTING 이후 주행 구간은 D 로 명시한다.

        indicator 를 주지 않으면 비상 깜빡이 래치(_hazard_latch)로 정한다 —
        E-STOP 진입 후 PARKING·PARKED 까지 점등을 유지해 주변 차량에 알린다.
        명시적으로 주면 그 값을 그대로 쓴다 (0=NONE 1=LEFT 2=RIGHT 3=HAZARD).
        """
        engaged = state in ENGAGED_STATES
        if gear is None:
            # ★ 미설정 시 0 = PARKING 이 CAN 으로 나간다
            gear = GEAR_DRIVE if engaged else GEAR_PARK
            # 미체결(IDLE/PARKED)의 기본값은 P 다. 그런데 아직 굴러가는 중이면
            # P 를 내보내면 안 된다 — 인계 직후 IDLE 로 돌아간 순간이 그렇다.
            # probe 에도 가드를 뒀지만, 애초에 요청하지 않는 것이 맞다.
            if gear == GEAR_PARK and self._v_meas > self.goal_stop_speed:
                gear = self._gear_cmd_last
        if indicator is None:
            indicator = (TurnSignal.HAZARD
                         if (self.hazard_enable and self._hazard_latch)
                         else TurnSignal.NONE)

        cmd = ControlCmd()
        cmd.header.stamp = rospy.Time.now()
        cmd.control_type = TOD_CONTROL_VEL
        cmd.velocity     = float(v_ref)
        cmd.acceleration = float(accel)
        cmd.control.steering_angle = float(steer_deg)
        cmd.control.steering_angle_velocity = 150.0
        cmd.shift.data     = int(gear)
        cmd.indicator.data = int(indicator)
        cmd.remote_flag    = engaged
        self._pub_cmd.publish(cmd)
        self._gear_cmd_last = int(gear)

        if int(indicator) != self._indicator_last:
            rospy.loginfo('[follower] 비상 깜빡이 %s (상태 %s)',
                          'ON' if indicator == TurnSignal.HAZARD else 'OFF',
                          state)
            self._indicator_last = int(indicator)

        if not engaged:
            self._steer_cmd = 0.0

    def _publish_la(self, lx, ly, found):
        m = Marker()
        m.header.stamp = rospy.Time.now()
        m.header.frame_id = self.map_frame
        m.ns, m.id = 'lookahead', 0
        m.type, m.action = Marker.SPHERE, Marker.ADD
        m.pose.position = Point(x=lx, y=ly, z=0.2)
        m.pose.orientation = Quaternion(w=1.0)
        m.scale.x = m.scale.y = m.scale.z = 0.7
        m.color = ColorRGBA(0.0, 0.8, 1.0, 1.0) if found \
            else ColorRGBA(1.0, 0.3, 0.0, 1.0)
        m.lifetime = rospy.Duration(0.5)
        self._pub_la.publish(m)


if __name__ == '__main__':
    try:
        WaypointFollowerNode()
        rospy.spin()
    except rospy.ROSInterruptException:
        pass
