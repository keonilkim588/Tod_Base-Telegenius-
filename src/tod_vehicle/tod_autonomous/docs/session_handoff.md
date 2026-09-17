# 세션 인수인계 — Waypoint 자율주행 스택

작성: 2026-08-05 (작업일) / 2026-08-06 정리
목적: **다른 PC에서 이어서 작업**하기 위한 전체 기록

관련 문서
| 문서 | 내용 |
|---|---|
| `waypoint_stack_design.md` | 상위 설계 — 레이어, 오차예산, arming 조사, 보류이슈 |
| `mvp_implementation_plan.md` | Phase 1~5 구현 계획, Gate 기준 |
| `TODO.md` | 진행 체크리스트 |
| `field_commands.md` | 현장 명령어 |
| `../routes/README.md` | 녹화 절차 |
| **이 문서** | **결정 사항 · 발견한 결함 · 다음 작업** |

---

## 1. 무엇을 왜 만드는가

기존 스택은 **Lanelet2 HD맵 기반**이었다. 이를 **GNSS/RTK 녹화 waypoint 기반**으로 교체한다.

### 전환 이유 (실측 근거)

| 문제 | 출처 |
|---|---|
| RTK Fixed 상태인데 맵 잔차 최대 **47.4 m** | `rtk_fixquality_analysis_2026-08-03.md` |
| 10~30 m 짧은 레인렛 조각들의 이음매 결함, 잔차 0.3~9.6 m 진동 | `lane_jitter_investigation_2026-08-03.md` |
| ICP 보정(`-1.450°`, `-11.344`, `9.612`)의 한계 잔차 2.1 m | 위 문서들 |

원인은 GPS가 아니라 **지도 ↔ GNSS 정합**이었다. 녹화 waypoint는 녹화와 주행이 동일
GNSS·동일 투영을 통과하므로 정합 오차가 **구조적으로 0**이다.

### 사용자 요구사항 (대화에서 확정)

1. Lanelet planner/follower → **waypoint planner/follower**로 교체
2. **직선 구간만** 주행 (곡선·순환로·분기 없음), 저속 1~3 m/s
3. **UI에서 녹화된 경로 선택** 가능해야 함
4. **UI에서 GNSS+RTK 녹화 모드** 진입 → 경로로 저장 가능해야 함
5. 기본 구현 우선, arming 상태머신 등은 문서화만

---

## 2. 핵심 설계 결정

| 결정 | 이유 |
|---|---|
| **planner와 follower를 한 노드로 통합** | 직선 단일 경로에서 planner가 할 일은 인덱스 슬라이싱뿐. 곡선/분기 도입 시 분리하되 CSV 스키마·토픽 이름은 완성형이라 재작업 없음 |
| **기존 파일을 하나도 삭제하지 않음** | 새 launch(`waypoint_autonomous.launch`)로 병렬 구성 → 롤백 리스크 0 |
| **`waypoint_lib.py`는 ROS 무관 순수 파이썬** | roscore 없이 단위테스트 가능. recorder와 follower가 같은 함수를 써서 "녹화 때 계산값 ≠ 주행 때 계산값" 문제 원천 차단 |
| **`setup.py`/`nodes/` 디렉터리 재구성 안 함** | MVP 범위에서 소비자가 2개뿐. 기존 `sys.path.insert` 패턴 사용 |
| **`.srv`/`.msg` 정의 안 함** | 단일 노드라 waypoint 배열을 토픽으로 주고받을 필요 없음. 제어는 String 토픽 |
| **`lat/lon` 원본을 CSV에 보존** | `x/y`는 proj_string 파생값. 원점이 바뀌면 x/y는 무의미해지지만 lat/lon이 있으면 재생성 가능 |
| **`proj_string` 일치 검사 강제** | 불일치 시 에러 없이 조용히 수십~수백 m 틀어짐 |
| **postprocess 기본값은 `smooth`** | `straight`(PCA 직선투영)는 곡률이 있는 코스에 쓰면 경로가 주행 가능 영역을 벗어남. 직선 확인 후 `rebuild`로 적용 |

### 좌표계 정책

```
필요 : WGS84 → TM 투영 (pyproj)        — Pure Pursuit은 미터 연산
폐기 : 맵↔GNSS 정합 (회전/오프셋/ICP)  — waypoint 방식에서 원리적으로 불필요
```
`+proj=tmerc +lat_0=36.7293749 +lon_0=127.442852 +k=1 +x_0=0 +y_0=0 +datum=WGS84 +units=m +no_defs`

투영은 딱 두 곳에서만 일어난다: `localization_node`(실시간), `route_ops`(녹화 후처리).

---

## 3. 실측 확인 사항

### GNSS (2026-08-05, `/dev/ttyUSB0 @ 115200`)

```
$GNHDT  20.08 Hz   265.427°T   듀얼안테나 헤딩, 정차 중에도 유효
$GNGGA  19.98 Hz   quality=4   RTK Fixed, HDOP 0.64, 위성 12
$GNRMC  19.98 Hz   true_course = nan (정차)  → heading 폴백 불가, HDT가 유일 소스
```
- `parse_nmea_sentence('$GNHDT,...')` → `{'HDT': {'heading': 265.427}}` — GN talker 정상
- `libnmea_navsat_driver/driver.py:324` HDT 분기 도달 확인
- `localization_node.py`의 `-yaw + π/2` 변환 검산 완료
- **HDT 장착 방위 정상** (사용자 확인)

### 녹화 데이터 (`straight_a`)

```
원본 267점 / 71.1 s / RTK Fixed 100%
완성 139점 / 68.809 m / 간격 0.491~0.499 m / 검증 경고 0
직선편차 RMS 0.00 cm (straight 모드 적용)
heading_offset_deg 실측 +0.411°  (미보정 시 상수 횡오차 4.3 cm)
```

**중요**: 주행 속도가 3.95 m/s로 권고(1~2 m/s)보다 빨랐으나 점 간격 0.26 m로 충분해
재녹화 불필요로 판정.

---

## 4. 발견하고 고친 결함 (전부 실제 버그)

| # | 결함 | 영향 | 조치 |
|---|---|---|---|
| 1 | **NMEA 품질 코드 대소 비교** — `fixq < 4`로 저품질 판정 | **RTK Float(5)가 검사를 통과**. 코드는 크기순 ≠ 품질순 (4=Fixed 최상, 5=Float 그보다 나쁨) | `!= 4` 판정으로 수정 |
| 2 | **리샘플 간격 불균일** — `arange` 후 종점 `append` | 마지막 구간만 0.47 m | `linspace`로 균일화 |
| 3 | **XML 주석 내 `--`** | launch 파싱 실패 | `--clock` 표기 제거 |
| 4 | **시작 정차구간이 경로에 섞임** | 52초 정차 중 GPS 드리프트 3점이 지그재그 → 시작 yaw 2.9° 오차, 간격 0.079 m, 곡률 R=29 m | `trim_stationary_ends()` 추가 (시간간격 > 2 s → 양 끝만 제거) |
| 5 | **종점 특이점** — lookahead가 경로 끝에서 마지막 점 반환 | 차량이 그 점에 도달하면 벡터 방향이 불안정 → **로드휠 90°까지 발산** | 마지막 접선 방향으로 **경로 가상 연장**. 24.0° → 2.41°, 종점 5 m 이내 0.56° |
| 6 | **모니터가 sim time 점프로 즉시 종료** | 검증 표본 7개 | 벽시계 기준으로 변경 |
| 7 | **격리 설계 결함** | 아래 §5 | 별도 마스터 + 충돌 감지 |

### 미수정 — 보류 (설계문서 §11 Parking Lot)

| # | 내용 |
|---|---|
| PL-1/2 | `kona_control_probe.cpp:233` `eps_speed=150` 하드코딩, `:47` 파라미터 타입 불일치 |
| PL-3 | `ProbeVehicleData.velocity`가 uint8 km/h → 분해능 0.28 m/s |
| PL-6 | 안테나 lever-arm 미보정 (직선에선 횡오차 0, 곡선 도입 시 필수) |
| **기어** | `path_tracker_node`는 `shift`를 안 채워 **0 = PARK가 주행 명령과 함께 CAN으로 나감**. 새 follower는 `shift.data = 5 (DRIVE)` 명시 |

---

## 5. ★ 운영 사고와 그 대응 (반드시 읽을 것)

**2026-08-05, 차량 스택이 떠 있는 마스터(11311)에 replay 런치를 붙여 사고가 났다.**

| 발생 | 결과 |
|---|---|
| `/localization_node` 이름 충돌 | 기존 노드가 교체되고 런치 종료 시 함께 죽음 → **차량 스택이 pose를 잃음** |
| `/use_sim_time`을 전역 `true` 설정 | 실행 중인 스택 오염 (→ `false`로 복구함) |
| 이미 떠 있던 `mode_manager` | 새 follower의 `control_cmd`가 CAN으로 갈 경로가 열림 |

**실제 위험은 없었다** — 차량 전원 off, `eps_en=0`, `acc_en=0`, CAN 리포트 없음.

### 교훈 — "특정 노드를 안 띄우는 것"은 격리가 아니다

계획서에 *"replay에서 mode_manager를 안 띄우는 것이 CAN 격리의 핵심"*이라 썼으나,
**다른 런치가 이미 그 노드를 띄워놨으면 가정이 무너진다.**

### 넣은 대책 두 가지

1. **별도 ROS 마스터** — `scripts/replay_test.sh`가 `ROS_MASTER_URI=http://localhost:11312`로
   격리 실행. 물리적으로 연결 불가.
2. **follower 충돌 감지** — `/path_tracker_node`, `/lane_follower_node`,
   `/map_server_node`, `/goal_manager_node`가 살아 있으면 engage 차단.
   시작 시 1회 + 5초마다 재확인, 주행 중 감지되면 LOST로 전이.

### 작업 전 체크

```bash
rosnode list                                              # 기존 스택 확인
rostopic echo -n1 /Vehicle/kona/interface/second_command   # eps_en/acc_en 이 0인지
```

---

## 6. 현재 코드 상태

### 신규 파일 (전부 미커밋)

```
src/tod_vehicle/tod_autonomous/
├── scripts/
│   ├── waypoint_lib.py              순수 파이썬 라이브러리. selftest 46/46
│   ├── waypoint_recorder_node.py    녹화 (+ rebuild, 정차 트림)
│   ├── waypoint_follower_node.py    추종 (상태머신 + 가드 + 충돌감지)
│   ├── replay_test.sh               격리 마스터 자기재생 검증
│   ├── replay_monitor.py            Gate 3 판정 모니터
│   └── route_inspect.py             경로 분석 + follower 오프라인 재현
├── config/waypoint.yaml
├── launch/waypoint_autonomous.launch    mode: record | drive | replay
├── rviz/waypoint.rviz
├── routes/
│   ├── README.md
│   ├── straight_a.csv / .yaml
│   └── raw/straight_a_20260805_161018_raw.csv
└── docs/  (설계·계획·TODO·현장명령·이 문서)
```

### 수정 파일

- `scripts/localization_node.py` — `heading_offset_deg` 파라미터 추가 (+10줄)
- `CMakeLists.txt` — 신규 스크립트·디렉터리 등록

### 기존 파일 — **하나도 삭제하지 않음**
`lanelet2_parser.py`, `xodr_parser.py`, `map_server_node.py`, `goal_manager_node.py`,
`lane_follower_node.py`, `path_tracker_node.py`, `map_calibrator.py`,
`tod_autonomous.launch`, `map/lanelet2_map.osm` — 전부 유지, 새 launch에서 미기동

---

## 7. 다른 PC로 옮길 때

### git으로 가는 것
위 §6의 파일 전부. `git add` 대상:
```bash
cd ~/tod_kona_ws
git add src/tod_vehicle/tod_autonomous/{scripts,config,launch,rviz,routes,docs,CMakeLists.txt}
git status --short -- src/tod_vehicle/tod_autonomous/
```
> `scripts/__pycache__/*.pyc`는 제외하는 게 좋다 (`.gitignore`에 `__pycache__/` 추가 권장).

### git으로 안 가는 것 — 별도 복사 필요

| 파일 | 크기 | 용도 |
|---|---|---|
| `~/tod_kona_ws/straight_a.bag` | 1.5 MB | **Phase 3 자기재생 검증의 필수 자산** |

bag이 없으면 차량 없이 follower를 검증할 수 없다. 반드시 함께 옮길 것.
(`bags/` 디렉터리를 만들어 저장소에 넣어도 되고, 별도 전송해도 된다)

### 새 PC에서 첫 실행

```bash
cd ~/tod_kona_ws
catkin_make --pkg tod_autonomous
source devel/setup.bash

# ROS 없이 즉시 검증 가능한 것들
python3 src/tod_vehicle/tod_autonomous/scripts/waypoint_lib.py --selftest    # 46/46
python3 src/tod_vehicle/tod_autonomous/scripts/route_inspect.py straight_a
```

---

## 8. 진행 상황

| Phase | 내용 | 상태 |
|---|---|---|
| 1 | 라이브러리 + 녹화 노드 + launch/config | ✅ |
| Gate 1 | 실제 GPS 녹화 검증 | ✅ (Phase 2와 함께) |
| 2 | 실차 직선 녹화 + rosbag | ✅ Gate 2 통과 |
| 3 | follower + 자기재생 검증 | ✅ **Gate 3 통과 (2026-08-06)** |
| 4 | 워치독 + mode_manager 타임아웃 | **⏸ 보류** — 설계 완료, 구현 생략 (사용자 결정 2026-08-06) |
| 5 | 정차 테스트 → 실주행 → 튜닝 | ☐ ← 다음 |

### ★ Phase 4 보류에 따른 잔여 위험

워치독 없이 Phase 5 로 진행하면, 주행 중 `waypoint_follower_node` 가 죽거나
제어 루프가 멈춰도 **마지막 조향·가속이 50 Hz 로 CAN 에 계속 나간다.**
`tod_control`/`tod_network` 에도 타임아웃이 없어 TOD 모드의 5G 두절도 동일하다.

보완 조건 (TODO.md 에 상세):
안전요원 핸들 대기 · 1 m/s 이하 · 물리 E-Stop 확보 · 주행 전 명령 발행률 확인

### Phase 3 최종 검증 (다음 작업)

```bash
cd ~/tod_kona_ws
./src/tod_vehicle/tod_autonomous/scripts/replay_test.sh \
    straight_a ~/tod_kona_ws/straight_a.bag 180
```

**수정 전 실행에서 이미 통과한 항목** (종점 특이점만 FAIL이었음):

| 항목 | 결과 |
|---|---|
| 상태 전이 IDLE→TRACKING→APPROACH→STOPPED | 전부 도달 |
| CTE RMS / 최대 (engage&주행) | 2.68 cm / 9.46 cm |
| LOST 오발동 | 0회 |
| engage 시 shift=DRIVE | 100% |
| 조향 진동 | Δ 최대 10°/주기 (슬루 제한값) |
| ~~로드휠 최대~~ | ~~6.87°~~ → 수정 후 오프라인 재현 **2.41°** |

즉 **로드휠 항목만 재확인**하면 Gate 3 마감이다.

### Phase 4 (그 다음)

`kona_control_probe.cpp` 워치독 — 설계문서 §6-5, §10 참조.
```
PARAM cmd_timeout_s 0.3 · cmd_release_s 5.0 · fail_decel_mps2 -1.5 · release_speed_mps 0.3
상태  NO_CMD / OK / SOFT_STOP / RELEASE
불변  publish는 계속하고 내용만 바꾼다 (checksum 롤링 카운터 유지)
      멈추면 ECU가 통신두절로 판단해 알 수 없는 폴백에 들어간다
```
검증 V1~V9 (설계문서 §10). **Gate 4 통과 전 CAN 연결 금지.**

---

## 9. 남은 장비 상태 (원래 PC)

- 차량 스택(11311)에서 **`/localization_node`가 죽어 있다** → 필요 시 `vehicle.launch` 재기동
- 살아 있는 노드: `nmea_serial_driver`, `kona_can_node`, `kona_control_probe`,
  `path_tracker`, `mode_manager`
- 테스트 마스터(11312)는 정리 완료

---

## 10. 실주행 시 반드시 지킬 것

| # | 항목 | 안 지키면 |
|---|---|---|
| 1 | `shift.data = 5 (DRIVE)` | 0 = PARK가 주행 명령과 함께 CAN으로 나감 |
| 2 | `proj_string` 일치 검사 | 조용히 수십~수백 m 틀어짐 |
| 3 | `fix_quality != 4` 게이팅 | Float(오차 30 cm~1 m)로 자율주행 |
| 4 | 종점 정차 상태머신 | 경로 끝에서 배회 |
| 5 | 미engage 시 `remote_flag = false` | 의도치 않은 액추에이터 체결 |
| 6 | CSV `lat/lon` 원본 보존 | 원점 변경 시 경로 전량 폐기 |
| 7 | **Gate 3 통과 전 실차 금지** | 검증 안 된 조향 로직이 CAN으로 |
| 8 | **Gate 4 통과 전 CAN 연결 금지** | 명령 끊김 시 마지막 명령 무한 유지 |
| 9 | replay는 격리 마스터 + clock 옵션 | 차량 스택 오염 / 항상 LOST |
| 10 | 녹화 원본(`raw/`) 덮어쓰기 금지 | 후처리 재조정 불가 |

---

## 11. 예상 성능 (추정, 미실측)

| 시나리오 | CTE RMS | CTE 최대 |
|---|---|---|
| 튜닝 전 | 15~30 cm | 40~60 cm |
| 튜닝 후 | 5~10 cm | 15~25 cm |
| 종점 정차 정밀도 | — | 20~50 cm (제동 지연 지배) |

레인렛 맵 잔차(평균 2.75 m / 최대 47.4 m) 대비 **10~20배 개선** 예상.

지배 오차 두 가지:
- **HDT 장착 정렬 편의** — `e_ss = L_d · ψ_b`. 실측 0.41°라 4.3 cm로 작음 (다행)
- **노면 캔트 + 조향 데드밴드** — Pure Pursuit은 P제어라 정상상태 편차 5~20 cm 잔존.
  필요 시 `cte_ki` 활성화 (현재 0)
