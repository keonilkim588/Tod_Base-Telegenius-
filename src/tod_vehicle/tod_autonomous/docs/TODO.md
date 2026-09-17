# Waypoint 자율주행 스택 — 기본 구현 TODO

| # | 작업 | 파일 | 완료 |
|---|---|---|---|
| 1 | 라이브러리: CSV I/O, 리샘플(ds), yaw 계산, 속도(상수+종점taper), closest_index, lookahead, CTE, PurePursuit | `scripts/waypoint_lib.py` | ✅ selftest 46/46 |
| 2 | 녹화 노드 (+ `rebuild` 명령, 정차구간 자동 트림) | `scripts/waypoint_recorder_node.py` | ✅ |
| 3 | localization: `heading_offset_deg` 추가, 회전/오프셋 0 | `scripts/localization_node.py` | ✅ |
| 4 | launch + config | `launch/waypoint_autonomous.launch`, `config/waypoint.yaml` | ✅ |
| 5 | **직선 구간 녹화** + rosbag | `routes/straight_a.*`, `~/tod_kona_ws/straight_a.bag` | ✅ Gate 2 통과 |
| 6 | 추종 노드 (상태머신 + 가드 + 충돌감지) | `scripts/waypoint_follower_node.py` | ✅ 빌드 완료 |
| 7 | **자기재생 검증** (격리 마스터 11312) | `scripts/replay_test.sh` | ✅ **Gate 3 통과 (2026-08-06)** |
| 8 | ~~워치독: 명령 0.3s 끊기면 감속정지~~ | `kona_control_probe.cpp` | **⏸ 보류** (사용자 결정 2026-08-06) |
| 9 | 실차 정차 테스트 → 자율 1 m/s → `heading_offset_deg` 튜닝 | — | ☐ **← 다음** |
| 10 | 기어 시퀀스: ARMING/SHIFTING/PARKING/PARKED 상태 + 제동 정차 | `waypoint_follower_node.py` | ✅ 2026-08-07 |
| 11 | 워치독 E-STOP 상태 표기 + 경고 표시 | `waypoint_follower_node.py`, `waypoint_panel_node.py` | ☐ **보류** |
| 12 | 🐞 버그: 완주 후 출발지점 복귀 + 경로 재로드 시 자율주행이 자동으로 시작됨 | `waypoint_follower_node.py` | ✅ **수정+격리마스터 검증 완료 (2026-08-11) — 실차 검증 대기** |
| 13 | 🐞 버그: 1회 완주 후 자율주행 시작 버튼을 눌러도 무반응 | `waypoint_follower_node.py` | ✅ **수정+격리마스터 검증 완료 (2026-08-11) — 실차 검증 대기** |

## ✅ #12, #13 완주 후 재시작 문제 — 원인 및 수정 (2026-08-10 진단, 2026-08-11 수정)

**공통 근본 원인**: `STOPPED → PARKING → PARKED` 어떤 전이도 `_enabled`
플래그를 리셋하지 않는다 (리셋되는 곳은 `_cb_stop`의 ABORT/IDLE 경로뿐,
`waypoint_follower_node.py:476,483,496`). 완주해도 `_enabled=True`가 계속
남아있어서 follower가 "재시작 의사가 있었는지"를 구분하지 못한다.

- **#13 (무반응)**: `PARKED`는 종단 상태이고(`:172-175`), 유일한 탈출 규칙인
  `_cb_control`의 `if not self._enabled and self._state not in (IDLE, ABORT):
  self._set_state(IDLE)` (`:696-698`)는 **enabled가 False로 "바뀌는 순간"만**
  반응한다. `_enabled`가 이미 True인 채 버튼을 다시 눌러 같은 값을 publish해도
  edge가 아니라서 아무 일도 안 일어난다.
- **#12 (자동 시작)**: `PARKED`는 `BUSY_STATES`(`:141-142`)에 없어서
  `_load_route()`의 가드를 통과하고, 로드 성공 시 `_set_state(IDLE)`(`:418`)가
  무조건 호출된다. 이때 `_enabled`가 여전히 True로 남아있으면 바로 다음 틱에서
  `_engage_block()`이 통과해 자동으로 `ARMING`까지 진입해 버린다.

**수정 (파일 하나, `waypoint_follower_node.py` 세 지점만 — 경로 로드 쪽은
건드리지 않았다. 같은 경로를 반복 주행할 땐 재로드가 필요 없으므로, 리셋
지점을 `_load_route()`가 아니라 `PARKED` 진입 시점으로 뒀다):**

1. 파킹 완료 판정 블록(`self._set_state(PARKED)` 직전)에서
   `self._enabled = False`를 같이 설정 — 완주 = 세션 종료를 명시적으로 반영.
2. `_cb_control` 상단 범용 규칙에서 `PARKED`를 제외:
   `self._state not in (IDLE, ABORT, PARKED)` — 1번에서 자동으로 False가 된
   것 때문에 곧장 IDLE로 튕겨나가지 않게 한다 (E-STOP 경유 파킹의 비상 깜빡이
   래치 유지 요구사항과도 그대로 맞음).
3. PARKED 처리 블록 맨 앞에 분기 추가: `_enabled`가 다시 True가 되면(=
   조작자가 "자율주행 실행"을 다시 누름) `IDLE`로 전이시켜 기존
   `_engage_block()` 안전검사를 새로 거치게 한다.

이 세 지점만으로 #12·#13이 모두 닫혔다 — 재로드 여부와 무관하게 완주
시점 하나에서 처리되고, 패널(`waypoint_panel_node.py`)은 수정하지 않았다
(버튼이 완주 후에도 활성 상태로 보이는 게 이제는 정확한 표시가 됨 — 실제로
한 번에 재시작되므로).

**진행 상태 (2026-08-11)**: 코드 수정 완료, `python3 -m py_compile` 통과.
격리 마스터(11312)에서 `straight_a.bag`으로 검증 완료:
- Gate 3 회귀 테스트 재통과 (정상 1회 완주 — 이번 수정이 기존 동작을 깨지
  않음을 확인)
- **#13**: `PARKED` 도달 후 재로드 없이 `/autonomous/enable=true`만 재발행 →
  `PARKED → IDLE` 즉시 전이 확인 (로그: `[follower] enable → True` 직후 상태
  토픽이 `IDLE`로 바뀜)
- **#12**: `PARKED` 도달 후 `enable`은 건드리지 않고 같은 경로를 재로드 →
  `IDLE`에 그대로 머물고 `ARMING`으로 넘어가지 않음 확인 (내부적으로
  `_engage_block()`이 `'enable=false'`로 계속 막고 있음 — 표시용
  `/autonomous/engage_block` 토픽이 빈 문자열인 것은 "enable 자체를 안 누른
  정상 상태"를 사유로 안 띄우는 기존 의도된 동작이라 문제 아님)
- 테스트 방법 메모: `mode:=replay`는 `/use_sim_time=true`를 강제하는데,
  `rosbag play --clock`이 끝나면 `/clock` 발행이 멈춰 sim time이 그대로
  멈춘다 (`_cb_control`의 `rospy.Timer`가 안 돎). 완주 후 재시작 로직처럼
  bag 재생 종료 뒤의 거동을 확인하려면 `/clock`을 별도로 계속 흘려줘야
  한다(파이썬 `Clock` publisher로 대체). 다음에 비슷한 사후 테스트할 때 참고.

**남은 것**: 안전요원 대기 + 물리 E-Stop 접근 가능 상태에서 실차 최종 확인
(1 m/s 이하, 직선 코스). E-STOP 경유 파킹 시 비상 깜빡이가 PARKED에서
유지되다가 재시작 시에만 꺼지는지도 실차에서 같이 확인.

## ☐ #11 워치독 E-STOP 상태 — 기능 테스트 후 진행

#8(워치독) 구현 시 **제동 → 파킹까지 자동 진행**하고, 그 경로를 일반 정차와
구분해 상태머신에 `E-STOP` 으로 표기한다. 패널에 별도 경고를 띄운다.

```
(명령 두절 감지)
  → E-STOP   제동 stop_brake, 조향 유지, 기어 유지
  → v==0     정차 확인
  → PARKING  기어 P + 제동 유지 (기존 로직 재사용)
  → PARKED   체결 해제
```

| 항목 | 내용 |
|---|---|
| 상태명 | `E-STOP` — `STOPPED`(정상 도착 정차)와 반드시 구분. 로그·rosbag 에서 "왜 멈췄나"가 한 눈에 보여야 한다 |
| 패널 | `STATE_COLOR['E-STOP'] = RED` + 상단 경고 배너에 사유 표시 (명령 두절 / 가드 위반 / ECU 거부) |
| 사유 토픽 | `/autonomous/estop_reason` (String) 신규 — 패널이 배너에 그대로 출력 |
| 구현 위치 | `waypoint_follower_node` 는 자기 명령원만 안다. **명령 두절 자체는 `kona_control_probe`(§6-5)가 감지**하므로 두 계층이 필요하다 |
| 선행 | #8 워치독. 그것 없이는 두절을 감지할 주체가 없다 |

**지금 왜 안 하는가**: #10 기어 시퀀스의 기능 테스트가 먼저다. E-STOP 경로는
정상 경로가 검증된 뒤에 얹어야 무엇이 깨졌는지 구분할 수 있다.

**현재 잔여 위험**: 워치독이 없으므로 ARMING/SHIFTING/STOPPED/PARKING 중
follower 가 죽으면 그 시점 명령이 latch된다. 다만 그 상태들의 명령 내용은
**기어 명령 + 제동 + 가속 0** 이라 비교적 안전하다. 최악은 TRACKING 중 사망
(마지막 조향·가속 유지)이고 이건 기존과 동일하다.

## Gate 3 결과 (2026-08-06)

```bash
./src/tod_vehicle/tod_autonomous/scripts/replay_test.sh \
    straight_a src/tod_vehicle/tod_autonomous/bags/straight_a.bag 180
```

| 항목 | 기준 | 결과 |
|---|---|---|
| CTE RMS | < 5 cm | **2.69 cm** |
| CTE 최대 | < 15 cm | **9.46 cm** |
| 로드휠 \|최대\| | < 5° | **2.41°** (수정 전 6.87°) |
| 조향 진동 | Δ < 20°/주기 | 10.00° (슬루 제한값) |
| engage 시 shift | DRIVE(5) | all 5 |
| 상태 전이 | 4단계 도달 | IDLE→TRACKING(8.9s)→APPROACH(95.8s)→STOPPED(100.3s) |
| LOST 오발동 | 0회 | 0회 |

표본: pose 2102, control_cmd 2101, engage&주행 355.
로드휠 2.405°는 오프라인 재현 예측치 2.406°와 일치 — 종점 가상연장 수정이
실제 파이프라인에서 그대로 작동함을 교차검증.

## ⏸ 보류 — Phase 4 (워치독)  · 2026-08-06 사용자 결정으로 생략

설계는 완료되어 있다 (`waypoint_stack_design.md` §6-5, §10 — 상태 4단계,
파라미터, 코드 변경 지점, 검증 V1~V9). 구현만 안 했다.

```
kona_control_probe.cpp  명령 0.3s 끊김 → SOFT_STOP(감속+조향유지+비상등, enable 유지)
                        정차 또는 5s → RELEASE(enable 해제)
mode_manager_node.py    자율명령 타임아웃 0.2s + estop
불변  publish 는 계속하고 내용만 바꾼다 (checksum 롤링 카운터 유지)
```

### ★ 이 결정이 만드는 잔여 위험

`kona_control_probe.cpp` 의 `onTimer` 는 명령 나이를 보지 않고 마지막 값을
**50 Hz 로 CAN 에 계속** 내보낸다. 따라서 **Phase 5 실차 주행 중**:

| 상황 | 결과 |
|---|---|
| `waypoint_follower_node` 가 예외로 죽음 | 마지막 조향·가속이 무한 유지 |
| Jetson 부하로 제어 루프 정지 | 동일 |
| (TOD 모드) 5G/MQTT 두절 | 동일 — `tod_control`/`tod_network` 에도 타임아웃 없음 |

**Phase 5 진행 시 반드시 지킬 보완 조건:**
1. 안전요원이 **핸들에 손을 얹고** 대기 (`override_ignore=0` 이라 핸들 개입 시
   EPS 가 제어를 놓는다 — 다만 실차 거동 미확인)
2. 첫 주행은 **1 m/s 이하**, 코스는 69 m 직선
3. 브레이크 즉시 개입 가능한 자세 유지
4. 주행 전 `rostopic hz /autonomous/control_cmd` 로 20 Hz 정상 발행 확인
5. 물리 E-Stop / 시동 차단 수단을 손 닿는 곳에

### 알려진 상태
- 차량 스택(11311)의 `/localization_node`가 죽어 있음 → 필요 시 `vehicle.launch` 재기동
- `heading_offset_deg` 실측값 **+0.41°** (미보정 시 횡오차 4.3 cm) — Phase 5에서 반영
- Phase 5 참고: 정차 상태 engage 시 조향휠 36° 명령이 나간다 (CTE 9.5 cm 보정,
  로드휠 2.4°). 정상 동작이나 마른 노면 제자리 조향이므로 실차에서 거동 확인 필요

## 반드시 지킬 것

- `shift.data = 5 (DRIVE)` 명시 — 안 채우면 0 = **PARK**가 CAN으로 나감
- `proj_string` 일치 검사 — 경로 YAML vs localization. 불일치 시 로드 거부
- `fix_quality != 4` → 자율주행 진입 차단 / 주행 중이면 감속정지
- 종점 정차 상태머신 — 없으면 경로 끝에서 안 멈춤
- 미engage 시 `remote_flag = false` (액추에이터 안 물림)
- CSV에 `lat/lon` 원본 보존

## 이번에 안 하는 것

srv/msg 정의 · UI 탭 · route_builder CLI · arming 상태머신 · 곡률 속도프로파일 ·
CTE 적분항 · lever-arm 보정 · legacy 파일 삭제

상세 설계는 `waypoint_stack_design.md` 참조.
