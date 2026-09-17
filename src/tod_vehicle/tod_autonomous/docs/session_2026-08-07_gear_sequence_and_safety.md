# 2026-08-07 — CAN 명령 계층 규명 및 waypoint 자율주행 안전 시퀀스

기어 변속·정차·파킹 시퀀스를 CAN 계층에서 규명하고, 그것을 waypoint 자율주행
스택에 이식한 작업 기록. 실차(현대 코나) 주행 3회로 검증했다.

---

## 0. 요약

| 구분 | 내용 |
|---|---|
| **규명** | 0x156/0x157 `byte[7]` 은 체크섬이 아니라 **롤링 alive 카운터** |
| **규명** | `kona_can_node` 에 **워치독 없음** — 퍼블리셔가 죽어도 마지막 명령 영구 재전송 |
| **신규** | `kona_drive_sequence.py` — 제동 유지 기어 시퀀서 (513줄) |
| **확장** | follower 상태머신 5 → 10개 (ARMING/SHIFTING/PARKING/PARKED/E-STOP 추가) |
| **수정** | 정차·파킹·ABORT·LOST 를 감속(-1.5/-0.5) → **제동(-3.0)** |
| **수정** | 경로 꼬리 오염 3단계 트림 (시간간격 → 속도 → **역행**) |
| **수정** | 종점 가상연장 방향을 마지막 점 yaw → **구간 현(chord)** |
| **수정** | RTK 저하 시 **회복 대기 → 재개**, 미회복 시 **E-STOP → 파킹** |
| **안전** | PARKING 중 조작자 개입 잠김 해제 (실차에서 정지 3회 무시됨) |
| **검증** | `waypoint_lib` selftest 59/59, replay Gate 3 전 항목 통과 |

---

## 1. CAN 명령 프로토콜 규명

### 1-1. 문제 상황

`kona_can_bridge` 를 띄웠는데 RX 는 흐르지만 TX 가 전혀 나가지 않았다.

```
ip -s link show can0
TX: packets 527339      ← 3초 샘플링, 증가 0
can state ERROR-ACTIVE (berr-counter tx 0 rx 0), bus-off 0
```

원인: `kona_can_node` 는 명령 토픽을 받아야만 TX 한다.

```python
# kona_can_node.cpp:146
if (!primary && !second) return;    # 명령이 한 번도 안 오면 아무것도 안 보냄
```

`rosnode info` 에서 `/primary_command`, `/second_command` 가 `unknown type` —
발행자가 0개였다. 명령 생산자(`kona_control_probe`)를 안 띄운 상태였다.

### 1-2. ★ byte[7] 은 체크섬이 아니라 alive 카운터

메시지 필드명이 `checksum_156`/`checksum_157` 이고 `commands_encode.hpp` 에
`checksum_sum8_first7()` 함수까지 있어 체크섬처럼 보이지만, 실제로 동작하는
경로(`kona_control_probe.cpp:209`)는 매 주기 `+1` 만 한다.

**결정적 실측** — byte7 과 sum8 이 전혀 다른데 ECU 가 수용했다:

```
0x157: 00 00 00 FF 03 00 00 FA   byte7=FA   sum8_first7=02   ← 불일치
0x156: 00 96 00 00 00 00 00 FA   byte7=FA   sum8_first7=96   ← 불일치
```

**카운터가 고정되면 ECU 가 `AccReport.acc_user_can_err = 1` 로 거부하고
체결·변속·조향이 전부 안 된다.** 프레임은 도달해서 파싱까지 되므로
(기어 명령이 0x720 으로 에코백됨) 배선/ID 문제로 오진하기 쉽다.

→ **`rostopic pub -r` 로는 이 시스템을 구동할 수 없다.** 같은 메시지를
반복하니 카운터가 변하지 않는다. 명령 발행자는 반드시 상태를 가져야 한다.

### 1-3. 프레임 정의 (실측 검증 완료)

둘 다 100 Hz (`tx_rate_hz`), DLC 8, standard ID.
`enc.reset()` 이 매 프레임 8바이트를 0으로 채우므로 **미사용 바이트는 항상 0**.

#### 0x157 — PrimaryCommand

```
byte:   0     1     2     3     4     5     6     7
      ┌───────────┬─────┬───────────┬─────┬─────┬─────┐
      │ steer_angle│  0  │ accel_dec │  0  │  0  │ CNT │
      │ signed16 LE│     │ uint16 LE │     │     │     │
      └───────────┴─────┴───────────┴─────┴─────┴─────┘
```

| 필드 | 위치 | 인코딩 |
|---|---|---|
| `steer_angle_target` | byte0-1 signed16 LE | factor 0.1, clamp ±360° → raw ±3600 |
| `accel_dec_cmd` | byte3-4 uint16 LE | `raw = (a + 10.23) × 100`, clamp [-3.00, +1.00] |
| alive 카운터 | byte7 | 매 프레임 +1 |

```
steer 0, accel  0.0 →  00 00 00 FF 03 00 00 xx   0x03FF=1023 →  0.00 ✓
steer 0, accel −3.0 →  00 00 00 D3 02 00 00 xx   0x02D3= 723 → −3.00 ✓
```

#### 0x156 — SecondCommand

| 필드 | 위치 | 값 |
|---|---|---|
| `eps_en` | byte0 bit0 | 1 = 조향 체결 |
| `override_ignore` | byte0 bit2 | 0 유지 |
| `eps_speed` | byte1 (8bit) | 관례 150 |
| `acc_en` | byte2 bit0 | 1 = 종방향 체결 |
| `aeb_en` | byte2 bit6 | **미검증** (코드에 "가정" 명시) |
| `gear_cmd` | byte5 상위니블 | **0=P, 5=D, 6=N, 7=R** |
| `indicator` | byte5 bit2-0 | 1→bit1, 2→bit2, 3→bit0 — **미검증** |
| alive 카운터 | byte7 | 매 프레임 +1 |

```
eps_en 1, eps_speed 150, acc_en 1, gear D(5) → 01 96 01 00 00 50 00 xx ✓
```

### 1-4. 종방향은 "가속도 요청" 인터페이스다

브레이크 압력을 명령하는 게 아니다. `accel_dec_cmd` 하나로 원하는 종가속도를
요청하고 개조 제어보드가 달성 방법(회생/마찰제동/모터토크)을 고른다.
ACC(Adaptive Cruise Control) 방식이며 `acc_en` 이 게이트다.

`-3.00` 은 CAN 필드 한계가 아니라 `commands_encode.hpp:46` 의 **소프트웨어
클램프**다. 인코딩 자체는 -10.23 까지 표현 가능하다.

### 1-5. ★ kona_can_node 에 워치독이 없다

**실측**: 퍼블리셔가 0개인데 TX 204 fps.

```
can0  157  [8]  00 00 00 FF 03 00 00 34
can0  156  [8]  00 96 00 00 00 00 00 34
                                     ↑ byte7 고정
```

`last_primary_`/`last_second_` 를 latch 하고 타임아웃이 없어 퍼블리셔가 죽어도
마지막 명령을 100 Hz 로 영구히 재전송한다.

**지금 이게 무해한 유일한 이유는 카운터가 얼어 ECU 가 거부하기 때문이다 —
우연한 failsafe.** 카운터 증가를 노드 안으로 옮기는 리팩터링을 하면 latch 가
폭주 명령이 된다. **워치독을 먼저 넣어야 한다.**

### 1-6. TX 인코딩 감사 결과

| # | 항목 | 성격 |
|---|---|---|
| 1 | `steer_angle_target` 이 `int32`(정수 도) — CAN 은 0.1° 해상도인데 **10배 버림** | 폐루프 제어 품질 |
| 2 | `can_direct_test.py` 의 `--level raw` 와 `msg` 가 음수 가속을 다르게 인코딩 (`int()` 절삭 vs `std::floor`) | 테스트 도구 결함 |
| 3 | 가속을 16비트로 쓰는데 리포트(`long_accel`)는 같은 offset 1023 으로 **11비트** → `byte4 bit7-3` 을 매 프레임 0으로 밈 | 규격 의심 (미확인) |
| 4 | alive 카운터가 매 값마다 2회 전송 (소스 50 Hz vs 노드 100 Hz) | ECU 수용 확인됨 |
| 5 | `aeb_en` 비트 위치, `indicator` 매핑 미검증 | 잠재 |

**이상 없음 (확인됨)**: 프레임 구성, 부호 처리(2의 보수), 비트 쓰기 순서,
버스 계층(에러 0, bus-off 0).

---

## 2. 신규 — `scripts/kona_drive_sequence.py` (513줄)

`can_direct_test.py` 는 명령 한 세트만 유지해 "제동 → 변속 → D확인 → 가속"
같은 단계를 만들 수 없다. 단계별 시퀀서를 새로 작성했다.

```
① ARM     eps_en/acc_en=1, 기어 P, 제동  → en_status=1 대기
② BRAKE   제동 유지                     → brk_cylinder 최대값 출력
③ SHIFT   기어 D 명령, 제동 유지         → gear_status==D 연속확인 + 진정
④ DRIVE   기어 D, 가속                  → 지정 시간
⑤ BRAKE   제동 -3.0                     → vehicle_speed==0 대기
⑥ PARK    기어 P 명령, 제동 유지         → gear_status==P 확인 + 진정
⑦ DISARM  전 명령 0, 체결 해제
```

**중단 조건 (매 주기)**: `override_status`, `acc_err`/`acc_veh_err`,
`acc_user_can_err` 연속, 리포트 정지, 속도 상한, Ctrl+C.
중단 시 **기어를 유지한 채**(주행 중 변속 금지) 제동을 걸고 조향만 놓는다.

**`can_direct_test.py` 와의 차이**
- alive 카운터를 매 프레임 증가 (필수 요구사항)
- 해제 프레임이 진짜로 무해 — `can_direct_test` 는 해제 경로에서도
  `accel_dec_cmd = a.accel` 을 실어 보내고 `acc_en=0` 하나에만 의존했다
- `aeb_en`/`indicator` 를 0 고정 (비트 위치 미검증이므로 건드리지 않음)
- 변속 완료를 디바운스 + 진정 시간으로 판정

### 실차 실측값

| 항목 | 값 |
|---|---|
| 체결(ARM) 소요 | 1차 타임아웃(10초), 2차 **4.3초** |
| 변속(P→D) 정착 | **3.7초** |
| 정차 정밀도 | 잔여 **0.13 m** |

---

## 3. waypoint_follower_node 상태머신 확장

### 3-1. 변경 전 문제

```python
# 변경 전 — IDLE→TRACKING 순간 같은 프레임에 셋 다 나감
cmd.shift.data  = GEAR_DRIVE if engaged else 0     # P 에서 D 명령
cmd.remote_flag = engaged                          # 체결
cmd.acceleration = kp*(v_ref-0) → clamp 1.0        # 최대 가속
```

**P 상태에서 D 명령과 최대 가속을 동시에 발행.** 변속기가 P-R-N-D 를
통과하는 동안 가속 명령이 살아 있어 차가 뒤로 튈 수 있다.

도착 후에는 `STOPPED` 가 `engaged` 집합에 포함되어 **D 기어에 -0.5 m/s² 로
영원히 붙잡고 있었다.** P 로 넣지 않고 체결도 풀지 않았다.

### 3-2. 변경 후

```
IDLE ─engage─▶ ARMING ─체결확인─▶ SHIFTING ─D확인+진정─▶ TRACKING
 ▲              │ 기어P·제동      │ 기어D·제동            │ 종점 taper
 │              └── 타임아웃 ─────┘                       ▼
 │                                                    APPROACH
 │                                                       │ 정지
 │                                                       ▼
 │   LOST ◀── 가드 위반                              STOPPED  기어D·제동
 │    │ 제동 정차 + 회복 대기                             │ v==0 지속확인
 │    ├─ 회복 지속 ──▶ TRACKING 재개                      ▼
 │    └─ 미회복/복구불가 ──▶ E-STOP ──정차──▶        PARKING  기어P·제동
 │                                                       │ P확인 + 진정
 └── ABORT ◀── 사용자 정지 ──정차──▶ IDLE            PARKED  체결 해제
```

**ARMING·SHIFTING·STOPPED·PARKING 전 구간에서 `accel = -3.0` 을 계속
내보내고, TRACKING 진입 후에야 제동을 푼다.**

`ARMING` 은 조향을 **실측값**(`PVD.steering_wheel`)으로 물린다 — EPS 체결
순간 목표각이 현재값과 다르면 핸들이 튄다 (설계문서 §12-5).

### 3-3. 필요한 피드백은 이미 있었다

follower 가 **이미 구독 중인** `ProbeVehicleData` 에 전부 들어 있어
새 토픽 구독이 필요 없었다.

| 필드 | 출처 | 용도 |
|---|---|---|
| `gear_status` | `GearReport.gear_current` (0x720) | 변속 확인 |
| `vehicle_mode_status` | `(acc_en_status==1 && eps_en_status==1) ? 2 : 0` | 체결 확인 |
| `velocity` | `AccReport.vehicle_speed` | 정차 판정 |
| `steering_wheel` | `SteerReport.steering_angle` | ARMING 조향 |

### 3-4. 제동 정차 (감속 아님)

| 상태 | 변경 전 | 변경 후 |
|---|---|---|
| ABORT (사용자 정지) | `-a_dec` = -1.5 | **`stop_brake` = -3.0** |
| LOST (가드 위반) | `-a_dec` = -1.5 | **-3.0** |
| STOPPED (도착 유지) | `-hold_decel` = -0.5 | **-3.0** |

`accel_dec_cmd` 하한이 -3.00 이므로 그것이 이 인터페이스의 최대 제동이다.

---

## 4. 경로 데이터 결함 — 3단계 트림

### 4-1. 증상

실차 주행에서 **직선 구간인데 조향이 크게 튀었다.**

로드 시점에 이미 경고가 떠 있었다:
```
[follower] 경로 경고: yaw 불연속 1개 구간 (최대 177.1°)
```

`VILS_01` 마지막 점:
```
idx   x        y        yaw       Δyaw    ds
107  91.37  -160.82    0.59°     0.33°   0.09
108  91.58  -160.81    4.40°     3.80°   0.21
109  91.46  -160.81 -178.50°   177.10°   0.13   ← 12cm 후퇴
```

마지막 점이 **뒤로 갔다**. 그래서 yaw 가 -178.5°, 즉 왔던 방향을 가리켰다.

### 4-2. 왜 조향이 튀는가

```python
lx, ly, found = wl.lookahead_point(..., extend_yaw=float(self._yaws[-1]))
```

`lookahead_point` 는 실제 경로에서 교점을 못 찾으면 종점 이후를 `extend_yaw`
방향으로 가상 연장한다 (없으면 조향 발산 — 코드 주석: "실측 로드휠 90°").
그 방향을 **오염된 마지막 yaw** 에서 가져왔다.

```python
gx = ex + 2.0*ld*cos(-178.5°)   # ≈ -1 → 진행 반대로 뻗음
```

APPROACH 구간에서 목표점이 차 뒤쪽에 생기고 Pure Pursuit 이 그걸 쫓아
조향을 크게 꺾었다. `cross_track_error` 도 `yaws[idx]` 를 기준으로 쓰므로
idx 가 마지막에 닿으면 **CTE 부호가 반전**된다.

### 4-3. 트림 3단계

| 단계 | 판정 | 놓치는 경우 |
|---|---|---|
| ① 시간간격 (`trim_stationary_s`) | 점 간 시간이 벌어짐 | 지터가 `record_min_ds` 를 계속 넘으면 정상 간격으로 기록되어 실패 |
| ② 속도 (`trim_speed_mps`) | `speed_mps <= 0.1` | **GPS 속도가 1 km/h 단위로 양자화** |
| ③ **역행** (`trim_backtrack_span_m`) | 진행 방향 투영 최대점 이후 절단 | — |

**②가 실패하는 이유** (`City_Centor_Zone_01` 실측):

```
GPS 기록 속도: 0.0, 0.278(1km/h), 0.556(2km/h), 0.833(3km/h), ...

318  y 51.089  spd 0.556
319  y 50.805  spd 0.556   ← 28cm 후퇴
322  y 51.531  spd 0.278
323  y 50.859  spd 0.278   ← 67cm 후퇴 → yaw 179.1° 뒤집힘
```

제자리에서 튀는 중에도 GPS 는 1~3 km/h 를 보고한다. `spd 0.278 > 0.1` 이라
트림이 멈췄다.

**임계값을 올려도 해결되지 않는다:**

| 임계 | tail | 마지막 yaw | 경고 |
|---|---|---|---|
| 0.1 | 3 | -81.6° | yaw 불연속 179.1° |
| 0.3 | 6 | 132.0° | yaw 불연속 31.6° |
| 0.6 | 9 | 98.7° ✓ | 간격 불균일만 |
| **0.9** | 12 | -164.1° | yaw 불연속 **170.1°** ← **더 나빠짐** |
| 1.2 | 16 | 99.4° ✓ | 없음 |

**비단조다.** 지터가 흩어져 있어 몇 점을 자르느냐에 따라 다른 지터 점에
착지한다. 그리고 1.2 m/s(4.3 km/h)를 "정차" 로 보는 건 다른 경로에서 진짜
주행 구간을 잘라먹는다.

→ 판정 기준을 **"속도가 낮은가" 에서 "진행 방향으로 전진하는가" 로** 바꿨다.
꼬리 구간의 진행 방향을 (오염되지 않은 더 뒤 구간의 현으로) 추정하고, 그
방향 투영이 최대인 점까지만 남긴다. GPS 속도 양자화와 무관하게 동작한다.

### 4-4. 종점 연장 방향 견고화 — `terminal_yaw()`

마지막 점 yaw 대신 **`end_yaw_span_m`(3 m) 뒤 점에서 종점까지의 현**을 쓴다.
한 점이 δ 만큼 튀어도 방향 오차가 `atan(δ/span)` 로 억제된다 (12 cm/3 m = 2.3°).

**손상된 경로에서도 방어된다** (백업본으로 검증):

| 경로 | 마지막 점 yaw | terminal_yaw |
|---|---|---|
| VILS_01 수정 전 | **-178.50°** | **+1.07°** ✓ |
| VILS_01 수정 후 | -0.11° | +0.89° ✓ |
| straight_a | 98.41° | 98.41° (동일) |

**트림 수정이 없었어도 조향 발산은 막혔을 것이다.** 데이터 계층(트림)과
제어 계층(연장 방향) 두 방어가 독립적으로 작동한다.

경로 로드 시 마지막 점 yaw 와 15° 이상 차이나면 경고를 띄운다 — 자동으로
고치되 조용히 넘어가지는 않는다.

### 4-5. 보정 결과

| 경로 | trimmed_tail | 마지막 yaw | 경고 |
|---|---|---|---|
| VILS_01 | 0 → **4** | -178.50° → **-0.11°** | yaw 불연속 → **없음** |
| City_Centor_Zone_01 | 3 → **4** | -81.6° → **98.64°** | yaw 불연속 → 간격 불균일만 |

`City_Centor_Zone_01` 의 `간격 불균일` 은 곡선 경로에서 `smooth`(창 11)
후처리가 점을 당기며 생기는 것으로 보인다. 위험 경고(`yaw 불연속`)는 해소.

원본 백업은 스크래치패드에 보관.

---

## 5. 안전 결함 수정

### 5-1. ★ PARKING 중 조작자 개입 잠김 (실차에서 발생)

실차 로그:
```
14:53:24  STOPPED → PARKING  (완전 정차 확인 2.0s 연속)
14:53:27  정지 요청 무시 (상태 PARKING)     ← 정지 버튼 3회
14:53:29  정지 요청 무시 (상태 PARKING)
14:53:29  정지 요청 무시 (상태 PARKING)
14:53:36  ★ P 체결 미확인 (gear_status=5, 12s 경과) — 제동 유지 중
```

**`gear_status=5` = D.** P 가 안 물렸고, 차는 D 기어에 제동 명령만으로
붙잡혀 있었다. 그 상태에서 **정지를 3번 눌렀는데 전부 무시됐다.**

원인 — 두 곳을 막아놨다:
```python
# _cb_stop — PARKING 이 어느 분기에도 없어 else 로 떨어짐
# _cb_control — PARKING 을 예외 목록에 넣어 enable=false 도 안 통함
if not self._enabled and self._state not in (IDLE, ABORT, PARKING):
```

"파킹 도중 끊으면 P 확인을 못 한 채 손을 떼게 된다" 는 이유로 제외했는데,
**P 가 아예 안 물리는 경우를 고려하지 않은 판단이었다.**

수정: `_cb_stop` 에 `PARKING, ESTOP` 분기 신설(→ ABORT), 예외 목록에서
PARKING 제거. **"P 확인" 보다 "개입 가능성" 이 우선한다.**

부수적으로 ABORT 가 기어 명령을 바꾸지 않게 했다 (`_gear_cmd_last` 유지).
굴러가는 중에 변속하면 안 되므로 제동만 건다.

### 5-2. P 체결 확인 강화

지난 주행에서 **D→P 가 0.35초 만에 "확인"** 됐는데 실제로는 안 물렸다.
P→D 실측 변속 시간이 3.7초이므로 물리적으로 불가능한 값이다.
`gear_status` 는 명령에 즉시 반응하는 값이라 짧은 확인으로는 증거가 안 된다.

```
STOPPED: velocity==0 이 stop_confirm_s(2.0s) 연속되어야 PARKING 진입
PARKING: gear_status 가 park_min_dwell_s(4.0s) 내내 끊김 없이 P
         + shift_settle_s(1.0s) 진정
         → 그때만 PARKED
확인 실패 시: PARKED 를 선언하지 않고 PARKING 에 머물며 제동·체결 유지,
             3초마다 경고 반복
```

`vehicle_speed` 는 uint8 km/h 라 1 km/h(0.28 m/s) 아래를 전부 0 으로
보고한다 — 크립 중에도 0 이 나오므로 한 샘플로는 정차 판정이 불가능하다.

### 5-3. engage 게이트

**종방향 거리 누락**: `cross_track_error` 는 외적이라 접선 방향 성분이
상쇄된다. 경로 "선상" 에만 있으면 시작점보다 30 m 앞이든 종점보다 50 m
뒤든 CTE 는 0 이고 그대로 engage 됐다. 그 상태로 물리면 lookahead 반경 안에
경로 구간이 없어 종점을 향해 조향하므로 **차가 경로를 향해 스스로 달려간다.**

→ `engage_max_dist_m`(5.0 m) 실거리 검사 추가.

**차단 사유 미표시**: 패널의 자율주행 버튼 활성 조건이 녹화/경로로드/RTK
셋뿐이라 CTE·방향·속도 검사가 없었다. 버튼은 멀쩡히 눌리는데 follower 가
조용히 거부해서 **"눌러도 아무 일이 안 일어나는"** 상태가 됐다 (실제 발생:
`경로에서 too far -4.49 m`).

→ `/autonomous/engage_block` (String, latched) 신규 발행. **패널에 게이트
조건을 복제하지 않는다** — follower 가 판단 주체이고 패널은 받아쓰기만 한다.
앞으로 조건이 추가돼도 패널이 자동으로 따라간다.

---

## 6. RTK 저하 회복 대기 / E-STOP

### 6-1. 변경 전

RTK 가 Float(5)/DGPS(2) 로 떨어지면 `LOST` → 제동 정차 → **즉시 IDLE 로
체결 해제**. 실차 로그에서 재체결이 3회 연속 실패하며 주행이 끊겼다:

```
13:39:40  TRACKING → LOST  (RTK 품질 저하 fix_quality=5)
13:39:41  LOST → IDLE
13:39:42  ARMING → SHIFTING → IDLE  (RTK 5)
13:39:44  ARMING → SHIFTING → IDLE  (RTK 5)
13:39:45  ARMING → SHIFTING → TRACKING   ← 4번째에 성공
```

### 6-2. 변경 후

```
LOST ── 제동 -3.0, 기어·체결 유지, 정차 후 회복 대기
  │      2초마다 경고: "회복 대기 12/30s — RTK 품질 저하 fix_quality=5(RTK Float)"
  ├─ 회복이 recover_confirm_s(2.0s) 연속 + 정차 ──▶ TRACKING 재개
  ├─ recover_timeout_s(30s) 내 미회복 ───────────▶ E-STOP
  └─ 복구불가 사유 ──────────────────────────────▶ E-STOP

E-STOP ── 제동 -3.0, 기어 유지, logerr + /autonomous/estop_reason 발행
  │ 완전 정차 확인
  ▼
PARKING ─▶ PARKED
```

**핵심은 체결과 기어를 유지한 채 기다린다는 것.** 회복되면 즉시 재개한다.

### 6-3. 회복 가능/불가 구분

`_guard_violation` 을 `(사유, 복구불가)` 튜플로 리팩터링했다.

| 사유 | 판정 | 동작 |
|---|---|---|
| RTK 품질 저하 (DGPS/Float) | 회복 가능 | 대기 → 재개 또는 30초 후 E-STOP |
| pose 지연 | 회복 가능 | 동일 |
| **경로 이탈** (CTE 초과) | **복구 불가** | 정차 즉시 E-STOP — 차를 옮겨야 해결됨 |

대기 중에 복구불가 사유가 새로 뜨면 승격시켜 바로 E-STOP 으로 보낸다.

### 6-4. E-STOP 표기

- 상태명 `E-STOP` — `LOST`(대기 중)와 구분. 로그·rosbag 에서 "기다리는 중"
  과 "포기하고 세운 것" 이 같은 이름이면 사후 분석이 불가능하다.
- `/autonomous/estop_reason` (String, latched) 신규 발행
- 패널: `STATE_COLOR['E-STOP'] = RED`, `DRIVING_STATES` 포함(정지 버튼 활성)

**E-STOP 이 `enable` 을 내리지 않는다.** `E-STOP → PARKING → PARKED` 가
종단이라 자동 재engage 경로가 없고, `enable=false` 는 조작자 개입 수단으로
남겨둬야 한다 — 내부에서 내려버리면 시스템이 내린 것과 사람이 내린 것이
구분되지 않고, `enable=false → IDLE` 규칙이 E-STOP 의 제동을 즉시 푼다.

---

## 7. 변경 파일

| 파일 | 내용 |
|---|---|
| `scripts/kona_drive_sequence.py` | **신규** 513줄 — 제동 유지 기어 시퀀서 |
| `scripts/waypoint_follower_node.py` | 상태머신 확장, 제동 정차, engage 게이트, RTK 회복/E-STOP |
| `scripts/waypoint_lib.py` | `trim_backtracking_tail()`, `terminal_yaw()`, 속도 트림, selftest 13건 추가 |
| `scripts/waypoint_recorder_node.py` | `trim_speed_mps`, `trim_backtrack_span_m` 배선 (보정 기능 반영) |
| `scripts/waypoint_panel_node.py` | 신규 상태 색상, `DRIVING_STATES`, engage_block/estop 표시 |
| `scripts/replay_monitor.py` | 상태별 gate 재정의, 경계 ±1 제외, E-STOP gate |
| `config/waypoint.yaml` | 파라미터 13종 추가 |
| `launch/waypoint_autonomous.launch` | replay 에 `require_vehicle_ack:=false` |
| `docs/TODO.md` | #10 완료, #11 워치독 E-STOP 기록 |

### 신규 파라미터

```yaml
# 제동 / 기어 시퀀스
stop_brake_mps2:      3.0     # 정차·파킹·ABORT·LOST 공통 (부호 무관)
arm_timeout_s:       15.0     # 실측 근거: 1차 10초 타임아웃, 2차 4.3초
shift_timeout_s:     12.0
shift_confirm_ticks:    5     # 20 Hz → 0.25s
shift_settle_s:       1.0
require_vehicle_ack:  true    # replay 는 launch 가 false 로 덮음

# 정차 / 파킹 확인
stop_confirm_s:       2.0
park_min_dwell_s:     4.0

# RTK 회복 대기
recover_confirm_s:    2.0
recover_timeout_s:   30.0

# 경로 / engage
end_yaw_span_m:       3.0
engage_max_dist_m:    5.0
trim_speed_mps:       0.1
trim_backtrack_span_m: 5.0
```

---

## 8. 검증

### 8-1. `waypoint_lib` selftest — 59/59

신규 13건:
- 정차 구간 트림 4건 (시간간격 트림 한계, 속도 트림, 종점 yaw 보존)
- 역행 꼬리 트림 5건 (GPS 속도 양자화 대응, 회귀 재현)
- `terminal_yaw` 4건 (오염 꼬리 방어, 정상 경로 일치, 경계 안전)

### 8-2. replay Gate 3 — 전 항목 통과

```
+   0.0s  IDLE
+  11.1s  ARMING
+  11.1s  SHIFTING
+  12.2s  TRACKING
+  97.8s  APPROACH
+ 102.3s  STOPPED
+ 104.3s  PARKING
+ 109.3s  PARKED
```

| 항목 | 결과 | 비고 |
|---|---|---|
| CTE RMS < 5 cm | **2.69 cm** | 기존 기준선과 동일 (무회귀) |
| CTE 최대 < 15 cm | 9.46 cm | 동일 |
| 로드휠 \|최대\| < 5° | **2.41°** | 동일 |
| 조향 진동 | 10.00° | 동일 |
| 주행구간 shift=DRIVE | 1836샘플 all 5 | 신규 |
| 체결·파킹 shift=PARK | 229샘플 all 0 | 신규 |
| **변속 중 가속 없음** | **최대 -3.000 m/s²** | 신규 — 핵심 안전 속성 |
| PARKED 체결 해제 | remote_flag=0 | 신규 |
| 7개 상태 도달 | 전부 yes | 신규 |
| LOST / E-STOP 오발동 | none | |

**주행 로직 무회귀** — Pure Pursuit·속도 제어는 손대지 않았고 CTE·로드휠이
기존 결과와 소수점까지 동일하다.

### 8-3. replay_monitor 게이트 재정의

기존 `engage 시 shift=DRIVE` 불변식이 이번 설계로 의도적으로 깨졌다
(ARMING·PARKING 은 체결된 상태로 기어 P 를 명령한다). 상태별 gate 4종으로
교체하고, 샘플마다 상태명을 기록하도록 했다.

**상태 전이 경계 ±1 샘플 제외** — `control_cmd` 와 `follower_state` 는 별개
토픽이라 모니터가 처리하는 순서가 보장되지 않는다. ±0 으로 잡았더니 같은 bag
재실행에서 PASS/FAIL 이 갈렸다 (replay 에서 ARMING 이 1주기만 지속하기 때문).

### 8-4. 실차 검증 (3회)

| 회차 | 결과 |
|---|---|
| 1 (13:39) | 전 시퀀스 완주, PARKED 도달. RTK Float 로 중간 정지 후 재체결 3회 실패 |
| 2 (14:39) | 사용자 정지로 중단 (ABORT 정상 동작) |
| 3 (14:52) | 완주, **P 미체결 검출 성공**(`gear_status=5`), 정지 버튼 잠김 발견 |

---

## 9. 미해결

| # | 항목 | 영향 |
|---|---|---|
| **1** | **워치독 부재** (TODO #8 보류) | TRACKING 중 follower 사망 시 마지막 조향·가속 무한 유지 |
| **2** | **`gear_status` 의미 미확정** (DBC 부재) | P 체결 확인이 "즉시 반응값에 속지 않는다" 는 방어일 뿐 적극적 증거가 아님 |
| **3** | `gear_control_status`(8/6), `eps/acc_control_status`(0/10/2/1), `control_board_status` 코드표 미상 | 상태 판정 근거 부족 |
| **4** | **CAN 제동 실효 미측정** (`brk_cylinder`) | 제동이 실제 유압을 잡는지 한 번도 확인 못 함 |
| **5** | `steering_ratio: 15.0` 미실측 | 곡선 주행 시 추종 오차 |
| **6** | RTK 급변·false fix 미검출 | 아래 참조 |
| 7 | `steer_angle_target` 1° 양자화 | 폐루프 조향 품질 |
| 8 | 가속 필드 폭 (16bit vs 리포트 11bit) | `byte4 bit7-3` 을 매 프레임 0으로 밈 |
| 9 | `aeb_en`/`indicator` 비트 미검증 | 쓸 때 확인 필요 |

### #6 상세 — RTK 급변 검출

현재 `fix_quality != 4` 만 본다. 잡지 못하는 것:

| 상황 | 감지 |
|---|---|
| `fix_quality=4` 인데 위치가 튐 (false fix) | ❌ |
| 종방향 점프 | ❌ (CTE 는 접선 수직 성분만) |
| 2 m 미만 횡방향 점프 | ❌ 제어기가 유령 오차를 보정하려 조향 |
| **heading(yaw) 점프** | ❌ **전혀 검사 안 함** — `pure_pursuit_steer` 에 직접 들어가 15:1 로 증폭 |

**쓸 수 있는데 안 쓰는 신호**: `/fix` 의 `position_covariance` 가 채워져
있다 (`σx = σy = 7.6 cm`, `type: 1 APPROXIMATED`). 이산 플래그보다 훨씬
민감한 연속값인데 `localization_node` 가 `PoseStamped` 만 발행해 버려진다.

제안 (미구현):
- ① 위치 점프: `|Δpos|/Δt` 를 실측 차속과 비교
- ② heading 점프: yaw 변화율을 물리 한계(`v/L·tan δ_max`)와 비교
- ③ `position_covariance` 임계 (localization_node 수정 필요)

전부 **회복 가능** 으로 분류하는 것이 맞다 — 순간 점프는 RTK 저하와 성질이
같고, 한 번 튀었다고 E-STOP 을 걸면 오발동이 잦아 쓸 수 없게 된다.

임계값은 정차 상태에서 pose·heading 지터를 로깅해 **실측으로** 정해야 한다.

---

## 10. 운영 메모

### 재시작 필요 여부

`devel/lib/tod_autonomous/*.py` 는 소스를 런타임에 읽어 실행하는 **relay
stub**(586 바이트)이라 **재빌드는 불필요**하다. 다만 파이썬은 프로세스 시작
시점에 소스를 읽으므로 **노드 재시작은 필수**다.

### 실행

```bash
cd /home/nvidia/tod_kona_ws && source devel/setup.bash

# CAN 계층만 (기어 시퀀서 시험용)
roslaunch tod_autonomous bench_can_only.launch
rosrun tod_autonomous kona_drive_sequence.py --stop-after brake

# waypoint 자율주행
roslaunch tod_autonomous waypoint_autonomous.launch mode:=drive use_panel:=true

# 회귀 검증
python3 src/tod_vehicle/tod_autonomous/scripts/waypoint_lib.py --selftest
./src/tod_vehicle/tod_autonomous/scripts/replay_test.sh straight_a \
    src/tod_vehicle/tod_autonomous/bags/straight_a.bag 160
```

### engage 가 안 될 때

`/autonomous/engage_block` 에 사유가 발행된다. 패널 버튼 툴팁에도 표시된다.

```bash
rostopic echo /autonomous/engage_block
rostopic echo /autonomous/estop_reason
```

### 주의

- **`rostopic pub` 으로 차량을 구동하지 말 것** — alive 카운터가 고정되어
  ECU 가 거부하고, 워치독이 없어 마지막 명령이 영구히 재전송된다.
- 명령 발행자가 둘이 되면 안 된다 (`vehicle.launch`, `kona_control_probe`,
  `bench_*` 동시 실행 금지). `rosnode list` 로 확인할 것.
