#!/usr/bin/env python3
"""
replay_monitor — 자기재생 검증 모니터 (Gate 3 판정)

replay_test.sh 가 자동으로 띄운다. 단독 실행도 가능:
    python3 replay_monitor.py [최대측정시간_초]

루프 제어에 ROS 시각을 쓰면 안 된다: use_sim_time 하에서 /clock 이 도착하기 전
now()=0 으로 t0 를 잡았다가 bag 의 절대시각(1.78e9)으로 점프하는 순간 경과시간이
폭발해 즉시 종료된다. 벽시계로 돌리고, 명령이 끊기면 재생 종료로 간주한다.

판정은 engage(remote_flag=True) & 주행(실측속도>0.5 m/s) 구간에서만 한다.
정차 구간의 조향/CTE 는 추종 성능과 무관하다.
"""
import sys
import time

import numpy as np
import rospy
from geometry_msgs.msg import PoseStamped
from std_msgs.msg import Float32, String
from tod_msgs.msg import ControlCmd, ProbeVehicleData

MAX_WALL = float(sys.argv[1]) if len(sys.argv) > 1 else 180.0
STALL_S = 4.0            # 이 시간 동안 명령이 없으면 재생 종료로 간주
STEER_RATIO = 15.0       # 조향휠 → 로드휠 환산

rospy.init_node('replay_monitor', anonymous=True, disable_signals=True)

# 상태별 기어·가속 규약을 검사하려면 샘플마다 그 시점 상태를 알아야 한다.
# rec 는 float 배열이라 문자열을 담을 수 없어 병렬 리스트로 둔다.
GEAR_D_STATES = ('TRACKING', 'APPROACH', 'STOPPED')   # 기어 D 구간
GEAR_P_STATES = ('ARMING', 'PARKING', 'PARKED')       # 기어 P 구간
NO_ACCEL_STATES = ('ARMING', 'SHIFTING', 'PARKING')   # 가속 명령이 없어야 하는 구간

S = {'cmd_t': 0.0, 'started': False}
rec = []
rec_state = []
states = []
cur_state = ['IDLE']
cte_last, v_meas, pose_n = [0.0], [0.0], [0]

rospy.Subscriber('/autonomous/cross_track_error', Float32,
                 lambda m: cte_last.__setitem__(0, m.data))
rospy.Subscriber('/Vehicle/kona/interface/probe_vehicle_data', ProbeVehicleData,
                 lambda m: v_meas.__setitem__(0, m.velocity / 3.6))
rospy.Subscriber('/autonomous/pose', PoseStamped,
                 lambda m: pose_n.__setitem__(0, pose_n[0] + 1))


def on_state(m):
    cur_state[0] = m.data
    if not states or states[-1][1] != m.data:
        states.append((time.time(), m.data))


def on_cmd(m):
    S['cmd_t'] = time.time()
    S['started'] = True
    rec.append((time.time(), cte_last[0], m.control.steering_angle,
                m.acceleration, m.velocity, float(bool(m.remote_flag)),
                float(int(m.shift.data)), v_meas[0]))
    rec_state.append(cur_state[0])


rospy.Subscriber('/autonomous/follower_state', String, on_state)
rospy.Subscriber('/autonomous/control_cmd', ControlCmd, on_cmd)

t_wall = time.time()
moved = False
while time.time() - t_wall < MAX_WALL:
    time.sleep(0.25)
    if v_meas[0] > 0.5:
        moved = True
    if moved and S['started'] and (time.time() - S['cmd_t']) > STALL_S:
        break

a = np.array(rec) if rec else np.zeros((0, 8))

print('\n' + '=' * 72)
print(' 자기재생 검증 결과')
print('=' * 72)
print(f'  pose 수신 {pose_n[0]}    control_cmd {len(rec)}    '
      f'측정 {time.time() - t_wall:.0f}s(wall)')

print('\n  상태 전이')
t_ref = states[0][0] if states else t_wall
for t, s in states:
    print(f'    +{t - t_ref:6.1f}s  {s}')

if len(a) == 0:
    print('\n  샘플 없음 — 판정 불가')
    sys.exit(1)

_, cte, steer, accel, vref, remote, shift, vm = [a[:, i] for i in range(8)]
eng = remote > 0.5
sel = eng & (vm > 0.5)
st = np.array(rec_state[:len(a)])

print(f'\n  구간: 전체 {len(a)}  engage {int(eng.sum())}  engage&주행 {int(sel.sum())}')
print('\n  CTE [m]')
for nm, v in (('전체', cte), ('engage&주행', cte[sel])):
    if len(v):
        print(f'    {nm:14s} RMS {np.sqrt((v**2).mean()):7.4f}  '
              f'평균 {v.mean():+7.4f}  |최대| {np.abs(v).max():7.4f}')

if sel.any():
    rw = steer[sel] / STEER_RATIO
    d = np.abs(np.diff(steer[sel])) if sel.sum() > 1 else np.array([0.0])
    print('\n  조향 [deg]')
    print(f'    조향휠   |최대| {np.abs(steer[sel]).max():7.3f}   '
          f'평균 {steer[sel].mean():+7.3f}   표준편차 {steer[sel].std():.3f}')
    print(f'    로드휠   |최대| {np.abs(rw).max():7.3f}   평균 {rw.mean():+7.3f}')
    print(f'    주기간 변화 |최대| {d.max():.3f}°  평균 {d.mean():.3f}°')

print('\n  기타')
print(f'    remote_flag True {100.0 * eng.mean():.1f}%')
u, c = np.unique(shift.astype(int), return_counts=True)
print(f'    shift 분포 {dict(zip(u.tolist(), c.tolist()))}  (5=DRIVE 0=PARK)')
print(f'    v_ref 최대 {vref.max():.3f}  실측속도 최대 {vm.max():.3f} m/s')
print(f'    accel {accel.min():+.3f} ~ {accel.max():+.3f} m/s^2')

print('\n' + '=' * 72)
print(' Gate 3 판정  (engage & 주행 구간 기준)')
print('=' * 72)
ok = [True]


def gate(label, cond, detail):
    ok[0] &= bool(cond)
    print(f'  [{"PASS" if cond else "FAIL"}] {label:26s} {detail}')


if sel.any():
    c_ = cte[sel]
    rms, mx = float(np.sqrt((c_**2).mean())), float(np.abs(c_).max())
    gate('CTE RMS < 5 cm', rms < 0.05, f'{rms * 100:.2f} cm')
    gate('CTE 최대 < 15 cm', mx < 0.15, f'{mx * 100:.2f} cm')
    rwmax = float(np.abs(steer[sel] / STEER_RATIO).max())
    # 직선 경로에서 최대 CTE 10 cm 를 보정하는 데 필요한 로드휠은 3° 내외.
    # 5° 는 여유를 두되 종점 특이점 같은 발산(24°, 90°)은 확실히 잡는 값이다.
    gate('로드휠 |최대| < 5°', rwmax < 5.0, f'{rwmax:.2f}°')
    dmax = float(np.abs(np.diff(steer[sel])).max()) if sel.sum() > 1 else 0.0
    gate('조향 진동 없음(Δ<20°/주기)', dmax < 20.0, f'{dmax:.2f}°')
else:
    gate('engage&주행 표본', False, '없음')

# ── 기어·제동 규약 (상태별) ──────────────────────────────────────────
# "engage 이면 DRIVE" 는 더 이상 불변식이 아니다. ARMING·PARKING 은 체결된
# 상태로 기어 P 를 명령한다 — 제동을 유지한 채 변속하는 것이 설계다.
# 상태 전이 경계 ±1 샘플은 귀속이 불확실하므로 제외한다.
#
# follower 는 한 주기에서 "현재 상태의 명령을 발행하고 그 다음 전이 판정"을
# 하는데, control_cmd 와 follower_state 는 별개 토픽이라 모니터가 처리하는
# 순서가 보장되지 않는다. 한쪽이 한 메시지 늦으면 전이 직전/직후 1샘플이
# 인접 상태로 잘못 붙는다. ±1 로 잡지 않으면 테스트가 flaky 해진다
# (실측: 같은 bag 재실행에서 PASS/FAIL 이 갈렸다).
#
# 계통적 결함이라면 경계가 아닌 샘플에서도 걸리므로 실제 버그는 가려지지 않는다.
# 다만 replay 는 require_vehicle_ack=false 라 ARMING 이 1주기만 지속하고,
# 그 1샘플이 통째로 경계라 ARMING 은 검사 표본이 없다. 실차(ack=true)에서는
# 체결 응답을 기다리므로 충분한 표본이 생긴다.
edge = np.zeros(len(st), dtype=bool)
edge[1:] = st[1:] != st[:-1]
unc = edge.copy()
unc[:-1] |= edge[1:]              # 전이 직전 샘플도 함께 제외
core = ~unc
print(f'    상태 전이 경계(±1) 제외 {int(unc.sum())}샘플')

mD = np.isin(st, GEAR_D_STATES) & core
if mD.any():
    okd = bool((shift[mD] == 5).all())
    bad = sorted(set(shift[mD].astype(int).tolist()) - {5})
    gate('주행구간 shift=DRIVE', okd, f'{int(mD.sum())}샘플 all 5'
         if okd else f'이상값 {bad}')
else:
    gate('주행구간 표본', False, '없음')

mP = np.isin(st, GEAR_P_STATES) & core
if mP.any():
    okp = bool((shift[mP] == 0).all())
    if okp:
        detail = f'{int(mP.sum())}샘플 all 0'
    else:
        # 어느 상태에서 몇 샘플이 틀렸는지 밝힌다. 상태별 표본 수까지 함께
        # 보여야 "1샘플 귀속 오차"와 "계통적 결함"을 구분할 수 있다.
        parts = []
        for s in GEAR_P_STATES:
            m = (st == s) & core
            if not m.any():
                continue
            nb = int((shift[m] != 0).sum())
            parts.append(f'{s} {nb}/{int(m.sum())}')
        detail = '이상 ' + ', '.join(parts)
    gate('체결·파킹 shift=PARK', okp, detail)
else:
    gate('체결·파킹 표본', False, '없음')

# 변속 중에는 가속 명령이 절대 나가면 안 된다. 변속기가 P-R-N-D 를 통과하므로
# 이 구간에 양(+) 가속이 실리면 R 을 지날 때 차가 뒤로 튈 수 있다.
mN = np.isin(st, NO_ACCEL_STATES)
if mN.any():
    amax = float(accel[mN].max())
    gate('변속 중 가속 없음', amax <= 0.0, f'최대 {amax:+.3f} m/s²')
else:
    gate('변속 구간 표본', False, '없음')

mPk = st == 'PARKED'
if mPk.any():
    okr = bool((remote[mPk] < 0.5).all())
    gate('PARKED 체결 해제', okr, 'remote_flag=0' if okr else '체결 유지됨')

seq = [s for _, s in states]
for w in ('ARMING', 'SHIFTING', 'TRACKING', 'APPROACH', 'STOPPED',
          'PARKING', 'PARKED'):
    gate(f'{w} 도달', w in seq, 'yes' if w in seq else 'no')
gate('LOST 오발동 없음', 'LOST' not in seq,
     'none' if 'LOST' not in seq else 'LOST 발생')
# 정상 재생에서 E-STOP 이 뜨면 가드가 오발동한 것이다 (RTK 저하 오판 등).
gate('E-STOP 없음', 'E-STOP' not in seq,
     'none' if 'E-STOP' not in seq else 'E-STOP 발생')

print('\n  ' + ('*** Gate 3 통과 ***' if ok[0] else '*** Gate 3 미통과 ***'))
sys.exit(0 if ok[0] else 1)
