# GNSS/RTK Waypoint 자율주행 스택 — 설계 및 TODO Plan

작성일: 2026-08-05
상태: 설계 확정, 구현 착수 전
대체 대상: Lanelet2 기반 스택 (map_server / goal_manager / lane_follower / path_tracker)

---

## 0. 범위와 전제

| 항목 | 결정 |
|---|---|
| 주행 코스 | **직선 구간** (곡선·순환로·분기 없음) |
| 속도 | 1~3 m/s (저속) |
| 경로 출처 | **실주행 GNSS 녹화** (Lanelet2/OpenDRIVE 폐기) |
| 경로 관리 | 다중 경로 저장, **UI에서 선택** |
| 경로 생성 | **UI 녹화 모드** → 후처리 자동 → 즉시 사용 가능 |
| 좌표계 | 기존 TM 유지, **정합 보정(회전/오프셋) 전면 폐기** |
| 패널 위치 | **차량측(Jetson)** — 1단계. 오퍼레이터 확장은 별건 |
| 안전요원 | 차내 탑승 전제 |

### 왜 waypoint로 전환하는가

현재 레인렛 스택의 오차 대부분이 "지도 ↔ GNSS 정합" 문제였음:

- `rtk_fixquality_analysis_2026-08-03.md`: RTK Fixed 상태에서 **최대 47.4 m 잔차**. 원인은 GPS가 아니라 맵 커버리지 공백/좌표 왜곡
- `lane_jitter_investigation_2026-08-03.md`: 10~30 m짜리 짧은 레인렛 조각들의 이음매 결함, 잔차 0.3~9.6 m 진동
- launch에 박힌 ICP 보정값 `map_rotation_deg=-1.450`, `map_offset_x=-11.344`, `map_offset_y=9.612` — 이 이상 튜닝 여지 없음(회귀분석상 최적), 그래도 잔차 2.1 m

녹화 waypoint는 **녹화와 주행이 동일 GNSS·동일 투영을 통과**하므로 정합 오차가 구조적으로 0.

---

## 1. 검증 완료 사실 (2026-08-05 실측)

```
/dev/ttyUSB0 @ 115200, 10초 측정
$GNHDT  201개  20.08 Hz   265.427°T   ← 듀얼안테나 헤딩, 정차 중에도 유효
$GNGGA  200개  19.98 Hz   quality=4   ← RTK Fixed, HDOP 0.64, 위성 12
$GNRMC  200개  19.98 Hz   true_course=nan (정차)
```

- `parse_nmea_sentence('$GNHDT,...')` → `{'HDT': {'heading': 265.427}}` — GN talker 정상 처리
- `libnmea_navsat_driver/driver.py:324` HDT 분기 도달 확인 (elif 체인 통과)
- `localization_node.py:112` 의 `-yaw + π/2` 변환 검산 완료 (265.427° CW-N → -175.4° ENU)
- **HDT 장착 방위 정상** (사용자 확인)
- `$GNRMC.true_course`는 정차 시 nan → **heading 폴백 불가. HDT가 유일 소스**
- GPS 출력이 20 Hz → localization은 fix 콜백만으로 20 Hz 확보

### 코드에서 발견된 기존 결함

| # | 위치 | 문제 | 위험도 |
|---|---|---|---|
| A | `kona_control_probe.cpp` `onTimer` | **명령 워치독 없음.** `control_` 캐시를 50 Hz로 CAN 송신 → 명령 소스가 죽어도 마지막 조향·가속 무한 유지. `tod_control`/`tod_network` 어디에도 타임아웃 없음 → **TOD 원격운전에도 동일한 구멍** | 치명 |
| B | `path_tracker_node.py:128-130` | 경로 끝에서 마지막 점 반환 + `velocity=target_spd` 고정 → **종점에서 안 멈춤** | 치명 |
| C | `path_tracker` `_pvd_cb` | 속도가 `ProbeVehicleData.velocity` (uint8 km/h) → 분해능 0.28 m/s. 저속 제어에 거칢 | 높음 |
| D | `localization_node.py:83-89` | `status.status < 0`만 거름 → Float/DGPS에서도 자율주행 진행. `/fix_quality` 미사용 | 치명 |
| E | `localization_node` | GNSS 콜백에서만 발행, stale 감지 없음 | 높음 |
| F | `mode_manager` | 범프리스 전환 없음, 페일세이프 경로 없음 | 높음 |

---

## 2. 전체 구조

```
                        ┌──────────────────────────────────────┐
                        │  control_panel_node  (PyQt5, 차량측)  │
                        │  [주행 탭]        [녹화 탭]            │
                        └───┬──────────────────────┬───────────┘
              srv: load_route│ list_routes          │srv: start/stop/mark
                topic: enable│                      │
                             ▼                      ▼
  /fix ─┐              ┌───────────────┐    ┌──────────────────┐
/heading├─▶localization│waypoint_      │    │waypoint_recorder │◀─/fix,/heading
/fix_q ─┘    _node     │  follower_node│    │      _node       │  /fix_quality
                │      │               │    └────────┬─────────┘
                │pose  │ ① 경로 로드    │             │ route_ops (공유 라이브러리)
                ├─────▶│ ② closest idx │             ▼
                │      │ ③ lookahead   │      routes/*.csv + *.yaml
                │      │ ④ PurePursuit │             │
                │      │ ⑤ 속도/종점정차 │◀────────────┘
                │      │ ⑥ CTE·페일세이프│
                │      └───────┬───────┘
                │              │ /autonomous/control_cmd
                │              ▼
                │      ┌───────────────┐   /Vehicle/Control/control_cmd_data (TOD)
                │      │mode_manager   │◀──────────────────────────
                │      │ 중재+타임아웃  │
                │      └───────┬───────┘
                │              │ /Vehicle/Control/control_cmd_final
                │              ▼
                │      ┌───────────────────────────┐
                └─────▶│ kona_control_probe  ★워치독│──▶ CAN
                       └───────────────────────────┘
```

### 설계 원칙

1. **노드는 얇게, 로직은 라이브러리에** — recorder(온라인)와 route_builder(오프라인 CLI)가 같은 후처리 함수를 호출해야 결과가 일치한다.
2. **planner와 follower를 지금은 합친다** — 직선 단일 경로에서 planner가 할 일은 인덱스 슬라이싱뿐. 곡선/분기 도입 시 분리하되, **CSV 스키마와 토픽 이름은 처음부터 완성형**이라 분리 시 재작업 없음.
3. **UI 검사는 노드에 중복 구현** — UI만 믿으면 `rosservice call`로 우회된다.
4. **투영은 정확히 두 곳에서만** — localization(실시간)과 route_ops(녹화). 같은 proj_string 강제.

---

## 3. 파일 구성

```
src/tod_vehicle/tod_autonomous/
├── package.xml                    (+ message_generation/runtime)
├── CMakeLists.txt                 (+ add_service_files, catkin_python_setup)
├── setup.py                       ★신규
│
├── src/tod_autonomous/            ★신규 — 순수 파이썬 라이브러리 (ROS 무관)
│   ├── __init__.py
│   ├── geometry.py                yaw↔quat, 각도정규화, 선분-원 교차
│   ├── waypoint.py                Waypoint/Route 자료구조 + CSV·YAML I/O + validate()
│   ├── route_ops.py               리샘플·스무딩·yaw재계산·속도프로파일·직선피팅
│   └── tracking.py                closest index, lookahead, CTE, Pure Pursuit
│
├── srv/                           ★신규
│   ├── ListRoutes.srv   LoadRoute.srv
│   ├── StartRecord.srv  StopRecord.srv  MarkFlag.srv
│
├── nodes/                         ★신규 위치 (기존 scripts/ 에서 이동)
│   ├── localization_node.py       (수정)
│   ├── waypoint_recorder_node.py  ★신규
│   ├── waypoint_follower_node.py  ★신규 (loader+planner+follower 통합)
│   ├── mode_manager_node.py       (수정)
│   └── control_panel_node.py      (수정 — 탭 2개)
│
├── scripts/
│   ├── route_builder.py           ★신규 — 오프라인 재가공 CLI
│   └── route_inspect.py           ★신규 — 간격/속도/품질 리포트
│
├── routes/                        ★신규
│   ├── raw/<name>_<timestamp>_raw.csv
│   ├── <name>.csv
│   ├── <name>.yaml
│   └── README.md                  녹화 절차·명명 규칙
│
├── config/autonomous.yaml         (전면 재작성)
├── launch/
│   ├── tod_autonomous.launch      (재작성)
│   └── replay_test.launch         ★신규 — rosbag 재생 무구동 검증
├── rviz/tod_autonomous.rviz
│
├── legacy_lanelet/                ★이동 (빌드 제외, 롤백용 보관)
│   ├── lanelet2_parser.py  xodr_parser.py  map_calibrator.py
│   ├── map_server_node.py  goal_manager_node.py
│   ├── lane_follower_node.py  path_tracker_node.py
│   └── map/lanelet2_map.osm
└── docs/
```

**msg는 만들지 않는다.** planner/follower가 한 노드라 waypoint 배열을 토픽으로 주고받을 필요가 없다.
시각화용 `nav_msgs/Path`만 발행. 노드 분리 시 `Waypoint.msg`/`WaypointArray.msg` 도입.

### 왜 `src/tod_autonomous/` 라이브러리를 분리하는가

현재는 노드끼리 `sys.path.insert()` 해킹으로 임포트한다 (`map_server_node.py:23-27`, `goal_manager_node.py:27-31`).
`setup.py` + `catkin_python_setup()`을 쓰면 정상 임포트가 되고, **오프라인 CLI와 온라인 노드가 동일한 후처리 코드를 공유**한다.
녹화 시 계산한 속도와 주행 중 값이 달라지면 원인 추적이 불가능해지므로 이게 중요하다.

```python
# setup.py
from distutils.core import setup
from catkin_pkg.python_setup import generate_distutils_setup
setup(**generate_distutils_setup(
    packages=['tod_autonomous'], package_dir={'': 'src'}))
```

---

## 4. 데이터 포맷

### routes/<name>.csv

```csv
seq,lat,lon,alt,x,y,yaw,s,curvature,v_target,flags
0,36.7279402,127.4435562,69.327,62.81,-159.42,1.5533,0.000,0.0000,0.0,0
1,36.7279447,127.4435562,69.331,62.81,-158.92,1.5533,0.500,0.0000,1.5,0
...
411,36.7288231,127.4435560,69.402,62.80,-61.42,1.5533,205.30,0.0000,0.0,4
```

| 필드 | 의미 |
|---|---|
| `lat/lon/alt` | **원본, 불변.** 원점이 바뀌어도 x/y를 재생성할 수 있는 유일한 근거 |
| `x/y` | TM 파생값 (proj_string 적용 결과) |
| `yaw` | 경로 접선 (ENU rad). 녹화 heading이 아니라 **후처리에서 재계산** |
| `s` | 시점부터 누적거리 (m) |
| `curvature` | κ (1/m). 직선이면 0 |
| `v_target` | 목표속도 (m/s) |
| `flags` | 비트: 1=STOP_POINT 2=SLOW_ZONE 4=GOAL 8=CROSSING 16=TURN_L 32=TURN_R 64=LOW_QUALITY |

### routes/<name>.yaml

```yaml
name: straight_a
created: "2026-08-05T14:30:22"
recorded_by: "safety_driver_01"
proj_string: "+proj=tmerc +lat_0=36.7293749 +lon_0=127.442852 +k=1 +x_0=0 +y_0=0 +datum=WGS84 +units=m +no_defs"
is_loop: false
n_points: 412
length_m: 205.30
sample_ds: 0.5
v_max_mps: 3.0
raw_source: "raw/straight_a_20260805_143022_raw.csv"
fix_quality_stats: {fixed: 4102, float: 0, other: 0}
warnings: []
```

### 서비스

```
# ListRoutes.srv                    # LoadRoute.srv
---                                 string name
string[] names                      ---
float32[] length_m                  bool ok
int32[]   n_points                  string message   # 실패 사유
string[]  created                   int32 n_points
                                    float32 length_m

# StartRecord.srv    # StopRecord.srv           # MarkFlag.srv
string route_name    bool save                  uint32 flags
---                  ---                        ---
bool ok              bool ok                    bool ok
string message       string message             string message
                     string csv_path
                     int32 n_points
                     float32 length_m
                     string[] warnings
```

---

## 5. 좌표계 정책

| | 채택 |
|---|---|
| **필요** — WGS84 → TM 투영 | `pyproj.Transformer`, 기존 proj_string 유지 |
| **폐기** — 맵↔GNSS 정합 보정 | `map_rotation_deg`, `map_offset_x/y`, `map_calibrator.py` 삭제 |

```
+proj=tmerc +lat_0=36.7293749 +lon_0=127.442852 +k=1 +x_0=0 +y_0=0 +datum=WGS84 +units=m +no_defs
```

**불변 규칙**: 투영은 (1) localization_node 실시간, (2) route_ops 녹화 후처리 — 두 곳에서만, 같은 파라미터로.
경로 로드 시 proj_string 일치를 강제 검사하고 불일치면 거부한다. 없으면 조용히 수십~수백 미터 틀어진다.

```python
if route.proj_string != self.proj_string:
    return LoadRouteResponse(ok=False, message="proj_string 불일치 — 로드 거부")
```

### TF

```
map ── base_footprint (후륜축 중심) ── gps (안테나)
```

안테나 lever-arm 보정은 파라미터만 만들고 값 0으로 시작. 직선 주행에서는 종방향 오프셋만 만들고
횡오차에 기여하지 않으므로 곡선 도입 시 채운다.

---

## 6. 노드 명세

### 6-1. localization_node.py (수정)

```
IN   /Vehicle/kona/interface/fix           NavSatFix          20 Hz
     /Vehicle/kona/interface/heading       QuaternionStamped  20 Hz
     /Vehicle/kona/interface/fix_quality   UInt8              20 Hz
OUT  /autonomous/pose          PoseStamped (map)
     /autonomous/pose_quality  UInt8
     /autonomous/pose_marker   Marker
     TF map → base_footprint
PARAM proj_string · map_frame · base_frame
      heading_offset_deg  0.0   ★신규 — HDT 정렬 편의 보정
      antenna_offset_x/y  0.0   ★신규 — lever-arm (직선은 0)
      fix_timeout_s       0.3   ★신규
변경  · map_rotation_deg / map_offset_x / map_offset_y 삭제
      · fix_quality 구독 → pose_quality 발행
      · fix stale 감지 (0.3 s 초과 시 발행 중단 + 경고)
```

### 6-2. waypoint_recorder_node.py (신규, ~180줄)

```
IN   /fix /heading /fix_quality /vel  probe_vehicle_data
OUT  /autonomous/recording_status  String(JSON: n, dist, fixq, warn, elapsed) @1 Hz
     /autonomous/record_vis        MarkerArray (RViz 실시간 궤적)
SRV  ~start(route_name) ~stop(save) ~mark(flags)
PARAM record_min_ds 0.2 · require_fix_quality 4 · route_dir · sample_ds 0.5
책임  ① 원본 그대로 raw/ 에 기록 (가공 금지)
      ② stop 시 route_ops 호출 → 완성 CSV+YAML 생성
      ③ validate() 경고를 응답에 반환
거부  자율주행 중 · RTK≠Fixed 시작 · 중복 경로명
```

### 6-3. waypoint_follower_node.py (신규, ~280줄) — 핵심

```
IN   /autonomous/pose  /autonomous/pose_quality  probe_vehicle_data
     /autonomous/route_select (String)  /autonomous/enable (Bool)
OUT  /autonomous/control_cmd        ControlCmd @20 Hz
     /autonomous/planned_path       nav_msgs/Path (RViz)
     /autonomous/cross_track_error  Float32     ★튜닝의 근거
     /autonomous/progress           Float32 (0~1)
     /autonomous/follower_state     String
     /autonomous/lookahead_vis      Marker
SRV  ~list_routes  ~load_route
PARAM wheelbase_m 2.6 · steering_ratio 15.0 · max_steer_wheel_deg 450
      ld_min 3.0 · ld_k 0.5 · ld_max 12.0
      v_default 1.5 · speed_kp 1.2 · a_acc 1.0 · a_dec 2.0
      cte_ki 0.0 (초기 0, 튜닝 후 활성) · cte_i_max 0.3
      goal_stop_dist_m 0.5 · end_taper_m 10.0 · lost_cte_m 2.0
```

상태머신:

```
IDLE ──경로 로드+enable──▶ TRACKING ──s > (S-taper)──▶ APPROACH ──v<0.2──▶ STOPPED
  ▲                            │                                            │
  └──── CTE>lost / pose stale / 품질저하 ──▶ LOST ──감속정지──────────────────┘
```

제어 사이클 (20 Hz):

```
1. idx = closest_index(route, pose, hint=last_idx)   # 직전 인덱스 ±윈도우, 역행 금지
2. cte = signed_cross_track_error(route, idx, pose)
3. ld  = clamp(ld_min + ld_k·v, ld_min, ld_max)
4. (lx,ly) = lookahead_point(route, idx, pose, ld)   # 선분-원 교차 보간
5. steer = pure_pursuit(pose, lx, ly, wheelbase) · steering_ratio  (+ Ki·∫cte)
6. v_ref = route[idx].v_target                       # ★고정 target_speed 폐기
7. accel = clamp(kp·(v_ref - v_meas), -a_dec, +a_acc)
8. 상태머신 반영 → ControlCmd 발행
```

### 6-4. mode_manager_node.py (수정)

```
추가  · 자율 명령 타임아웃 0.2 s → 자동 감속정지 명령 생성
      · /autonomous/estop (Bool) 구독 → 즉시 TOD 강제 복귀
      · 모드 전환 시 조향 슬루레이트 제한 (범프리스, 200 deg/s)
```

별도 `safety_monitor_node`는 만들지 않는다. 감시 항목(pose stale, 품질 저하, CTE 초과)이
전부 follower 내부 정보라 follower에 넣는 게 단순하다. 장애물 인식 등이 붙으면 그때 분리.

### 6-5. kona_control_probe.cpp (수정) — 최우선

```
PARAM cmd_timeout_s     0.3    이후 SOFT_STOP
      cmd_release_s     5.0    또는 정차 시 RELEASE
      fail_decel_mps2  -1.5
      release_speed_mps 0.3
동작  NO_CMD    : 전 출력 중립, acc_en/eps_en = 0
      SOFT_STOP : 조향 유지 + 감속 + 비상등, enable 유지
      RELEASE   : 정차 확인 후 enable 해제
      + 상태 로그(throttled) · ~cmd_watchdog 토픽 발행
불변  워치독 상태에서도 publish는 계속하고 내용만 바꾼다.
      publish를 멈추면 차량 ECU가 통신 두절로 판단해 다른 거동을 할 수 있다.
      checksum_157/156은 계속 증가해야 한다.
```

### 6-6. control_panel_node.py (수정, ~+220줄)

```
┌─ Autonomous Control Panel ──────────┐   ┌─ Autonomous Control Panel ──────────┐
│ [ 주행 ]  [ 녹화 ]                   │   │ [ 주행 ]  [ 녹화 ]                   │
├─────────────────────────────────────┤   ├─────────────────────────────────────┤
│           A U T O N O M O U S       │   │  경로 이름 [ straight_a______ ]      │
├─────────────────────────────────────┤   │  ┌───────────────────────────────┐  │
│ 경로  [ straight_a        ▼ ] [새로고침]│   │  │      ● R E C  00:01:43        │  │
│       straight_a   412 wp / 205 m   │   │  └───────────────────────────────┘  │
│       straight_b   380 wp / 190 m   │   │   RTK      ● Fixed (4)              │
│                                     │   │   기록점    287 개                   │
│ [ 자율주행 ON ]   [ TOD 복귀 ]        │   │   거리      143.6 m                  │
├─ 차량 상태 ─────────────────────────┤   │   간격      0.50 m (평균)            │
│ RTK    ● Fixed (4)                  │   │   품질경고  0 구간                    │
│ 속도   1.8 m/s                       │   │                                     │
│ 조향   -2.3 °                        │   │  [ ● 녹화 시작 ]  [ ■ 정지 & 저장 ]   │
│ 위치   (63.2, -159.4) m              │   │  [ 정지점 ] [ 좌 ] [ 우 ]             │
│ CTE    +0.08 m  ▏▎▍█▍▎▏             │   │  [ 취소(버림) ]                       │
│ 진행   ████████░░░░  62%             │   │                                     │
│ 상태   TRACKING                      │   │  자율주행 중에는 녹화 불가            │
└─────────────────────────────────────┘   └─────────────────────────────────────┘
```

인터락 (동일 검사를 노드에도 중복 구현):

| 상황 | 차단 |
|---|---|
| AUTONOMOUS 중 | 녹화 시작, 경로 교체 |
| 녹화 중 | 자율주행 ON |
| 속도 > 0.3 m/s | 경로 교체 |
| RTK ≠ Fixed | 녹화 시작, 자율주행 ON |
| 녹화 중 RTK 저하 | 차단 안 함 — 경고 + FLAG_LOW_QUALITY 마킹 |

`ServiceProxy`를 UI 스레드에서 직접 호출하면 창이 얼음 → timeout 1 s 또는 QThread 워커 사용.

---

## 7. 삭제·보관

| 대상 | 조치 |
|---|---|
| `lanelet2_parser.py` `xodr_parser.py` `map_calibrator.py` | `legacy_lanelet/` 이동, 빌드 제외 |
| `map_server_node.py` `goal_manager_node.py` `lane_follower_node.py` `path_tracker_node.py` | 위와 동일 (기능은 follower가 흡수) |
| `map/lanelet2_map.osm` | 위와 동일 |
| launch의 `osm_path` `map_offset_x/y` `map_rotation_deg` | 삭제 |
| `MapCanvasGL.cpp` (오퍼레이터 lanelet 렌더링) | **당분간 유지** — C++/lanelet2 의존 제거는 별건 |

---

## 8. 예상 성능

### 횡방향 오차(CTE) 예산 — 직선, 1~3 m/s, RTK Fixed

| # | 오차원 | 크기 (1σ) | 성격 |
|---|---|---|---|
| 1 | RTK Fixed 측위 (녹화·주행 상대오차) | 1~3 cm | 랜덤 |
| 2 | GNSS 지연 (30~60 ms) | ~0 cm (직진) | 종방향만 |
| 3 | **HDT 장착 정렬 오차** | **5~15 cm** | **상수 편의** |
| 4 | HDT 측정 노이즈 (베이스라인 1 m 가정) | 2~4 cm | 랜덤 |
| 5 | 안테나 lever-arm 미보정 | ~0 cm (직진) | — |
| 6 | 경로 품질 | 1~3 cm | 랜덤 |
| 7 | **노면 캔트 + 조향 데드밴드** | **5~20 cm** | **상수 편의** |
| 8 | EPS 응답 지연·조향비 오차 | 2~5 cm | — |
| 9 | 제어 주기 20 Hz | 1~2 cm | — |

**3번이 지배항인 이유**: Pure Pursuit에서 heading 편의 ψb가 있으면 차량은 경로에 평행하게
일정 거리 어긋난 채 안정 주행한다. 정상상태 편차는 `e_ss = L_d · ψ_b`.
lookahead 6 m에서 편의 1° → **10.5 cm**. 랜덤이 아니라 상수라 반드시 한쪽으로 치우친다.

### 종합

| 시나리오 | CTE RMS | CTE 최대 |
|---|---|---|
| 튜닝 전 | 15~30 cm | 40~60 cm |
| 튜닝 후 | 5~10 cm | 15~25 cm |
| RTK Float 저하 시 | 30 cm~1 m | 1 m+ ← 게이팅으로 배제 |
| 종점 정차 정밀도 | — | 20~50 cm (제동 지연 지배) |

현재 레인렛 맵 잔차(평균 2.75 m / 중앙값 1.89 m / 최대 47.4 m) 대비 **10~20배 개선**.

**위 숫자는 오차 예산 계산 기반 추정치이며 이 차량 실측이 아니다.**
첫 주행에서 `/autonomous/cross_track_error`로 확정한다.
- 평균이 0에서 치우침 → 상수 편의(3 또는 7) → 파라미터로 해결
- 표준편차가 큼 → 랜덤 → lookahead·게인 튜닝

### 지배항 저감 방법

| 항목 | 조치 | 공수 |
|---|---|---|
| 3. HDT 정렬 편의 | 직선 저속 주행 → CTE 평균 0이 되도록 `heading_offset_deg` 튜닝 (1회, 10분) | 소 |
| 7. 캔트/데드밴드 | CTE 약한 적분항 (Ki 작게, anti-windup 필수) | 중 |
| 8. steering_ratio | 정차 조향 실측 (조향휠 각 vs 실제 바퀴각) | 소 |
| 4. HDT 노이즈 | 안테나 베이스라인 연장 (개선폭 = 베이스라인에 반비례) | HW |
| 9. 제어 주기 | follower 20 → 50 Hz (GNSS 20 Hz라 pose 보간 필요) | 소 |

---

## 9. TODO Plan — 구현 순서와 검증 게이트

**게이트 규칙: #2 워치독이 검증되기 전에는 어떤 자율 명령도 CAN에 내보내지 않는다.**

| # | 작업 | 검증 | 주행 |
|---|---|---|---|
| 1 | HDT heading 확인 | **완료** — 20 Hz, Fixed, 방위 정상 | 불필요 |
| **2** | `kona_control_probe` 워치독 | CAN 미연결 상태에서 명령 중단 → 0.3 s 내 감속·enable 해제. 상세는 §10 | 불필요 |
| 3 | `setup.py` + 라이브러리 4종 + srv 5종 | `catkin_make` 통과, 단위테스트(리샘플/CTE/lookahead) | 불필요 |
| 4 | `waypoint_recorder_node` | 정차 상태 서비스 호출 → raw CSV 생성 | 불필요 |
| 5 | **직선 구간 1회 녹화** (안전요원 수동 운전) | `route_inspect.py` — 간격 균일, 경고 0 | **수동주행** |
| 6 | `waypoint_follower_node` | `replay_test.launch` — rosbag 재생으로 조향 부호·CTE 검증 (CAN 미연결) | 불필요 |
| 7 | `control_panel` 탭 확장 | 경로 목록/선택/녹화 UI, 인터락 전부 발동 확인 | 불필요 |
| 8 | `mode_manager` 타임아웃·범프리스 | 노드 kill → 자동 TOD 복귀 | 불필요 |
| 9 | **정차 실차 테스트** (기어 P, CAN 연결) | 조향 명령이 EPS에 반영되는지, 워치독 동작 | 정차 |
| 10 | **실주행 1 m/s** | CTE 로깅 → `heading_offset_deg`·`steering_ratio` 튜닝 | 자율주행 |
| 11 | 3 m/s 상향 | CTE 유지 확인 | 자율주행 |

### 이후 확장 (범위 밖, 필요해지면)

- 곡선·순환로 → planner/follower 분리, `Waypoint.msg` 도입, 곡률 속도 프로파일 활성
- 분기 경로 → route graph (routes + 접속점)
- 오퍼레이터측 녹화/선택 UI → 서비스 MQTT 터널링 (`tod_network` 확장)
- 안테나 lever-arm 보정 (곡선 도입 시)
- 장애물 인식 연동 → `safety_monitor_node` 분리
- `MapCanvasGL` lanelet2 의존 제거

---

## 10. #2 워치독 — 검증 항목 상세

CAN 명령 메시지 필드:

```
PrimaryCommand:  int32 steer_angle_target · float32 accel_dec_cmd · uint8 checksum_157
SecondCommand:   uint8 eps_en · override_ignore · eps_speed · acc_en · aeb_en
                 · indicator · gear_cmd · checksum_156
```

| ID | 검증 항목 | 기대 결과 |
|---|---|---|
| V1 | **정상 통과 (회귀)** | 명령 20 Hz 발행 중 primary/second가 명령을 그대로 반영, `eps_en=acc_en=1`. 워치독 추가로 기존 TOD 거동이 변하지 않을 것 |
| V2 | **타임아웃 발동 시점** | 마지막 명령 후 `cmd_timeout_s`(0.3 s) ± 1 주기(20 ms) 내 SOFT_STOP 진입 |
| V3 | **SOFT_STOP 출력 내용** | `accel_dec_cmd = -1.5` / `steer_angle_target` = 마지막 값 유지(0으로 급변 금지) / `eps_en=acc_en=1` 유지 / `indicator=3`(비상등) |
| V4 | **RELEASE 전이** | 속도 < 0.3 m/s 또는 5 s 경과 → `eps_en=acc_en=0`, `steer_angle_target=0` |
| V5 | **부팅 직후 NO_CMD** | 명령 수신 전 `eps_en=acc_en=0`, accel=0, steer=0. **enable이 켜지면 절대 안 됨** |
| V6 | **복구 (non-latching)** | 명령 재개 → 즉시 정상 통과 복귀. 워치독 상태가 래치되지 않을 것 |
| V7 | **publish 연속성** | 워치독 상태에서도 primary/second publish 지속, `checksum_157/156`이 계속 증가. **멈추면 ECU가 통신 두절로 판단해 다른 거동을 할 수 있음** |
| V8 | **거버너 상호작용** | SOFT_STOP의 -1.5가 `SpeedGovernor::apply()`를 통과 (a_min=-3.0, 감속은 캡핑 대상 아님) |
| V9 | **TOD 경로 동일 보호** | 자율 노드가 아니라 TOD 명령원(MQTT)이 끊겨도 동일 동작. 워치독은 `control_cmd_final` 하나만 보므로 모드 무관 |

검증 범위 밖(나중): 실차 제동 거리, EPS 실제 반응 시간 — #9, #10에서 확인.

### 검증 절차

**① 메시지 레벨 (CAN 미연결, 차량 불필요)**

```bash
# kona_can_bridge 미기동 / can0 down 상태
rosrun tod_vehicle_bridge kona_control_probe_node _cmd_timeout_s:=0.3

# 터미널 2 — 관찰
rostopic echo -p /Vehicle/kona/interface/primary_command > /tmp/primary.csv
rostopic echo /Vehicle/kona/interface/second_command

# 터미널 3 — 명령 주입 후 Ctrl+C 로 중단
rostopic pub -r 20 /Vehicle/Control/control_cmd_final tod_msgs/ControlCmd \
  '{control: {steering_angle: 100.0}, acceleration: 0.5, remote_flag: true}'
```

`primary.csv`의 타임스탬프로 V2(발동 시점)를 정량 측정한다.
CAN에 아무것도 나가지 않으므로 완전히 안전.

**② CAN 연결 정차 테스트 (기어 P, 시동 ON)** — #9에서 수행
동일 절차. EPS가 살아 있으면 정차 중에도 조향이 실제로 돌 수 있으므로 바퀴 주변 인원 확인 필수.
차량은 움직이지 않는다.

---

## 11. 보류 이슈 (Parking Lot)

자율주행 스택 구현과 무관하므로 지금 건드리지 않는다. 나중에 별건으로 처리.

| # | 위치 | 내용 | 영향 | 우선순위 |
|---|---|---|---|---|
| PL-1 | `kona_control_probe.cpp:233` | `out.eps_speed = 150;` 하드코딩. 바로 위 `in.steering_angle_velocity`(상위 명령)와 launch의 `eps_speed` 파라미터가 **둘 다 무시**됨 | 조향 속도를 상위에서 제어 불가. 현재 150 deg/s 고정으로 동작 중이므로 기능상 문제는 없음 | 낮음 |
| PL-2 | `kona_control_probe.cpp:47` | `eps_speed_ = pnh_.param("eps_speed", +1.0);` — double 기본값으로 int 파라미터(launch에서 150)를 읽음. 타입 불일치로 서버 값을 못 읽고 기본값 1.0이 들어갈 수 있음 | PL-1의 하드코딩 때문에 현재는 무해. PL-1 수정 시 반드시 같이 고쳐야 함 | 낮음 (PL-1과 묶음) |
| PL-3 | `ProbeVehicleData.velocity` | `uint8` km/h → 분해능 0.28 m/s. 저속(1~3 m/s) 속도 제어에 거칢 | 속도 P제어가 계단식으로 떨림. `WheelSpeedReport`나 `AccReport.vehicle_speed` 원시값 활용 검토 | 중간 — 실주행 후 속도 추종 품질 보고 판단 |
| PL-4 | `MapCanvasGL.cpp` | 오퍼레이터 GUI의 lanelet2 렌더링·라이브러리 의존 | 차량측 자율주행과 무관. 경로 오버레이로 교체 시 별건 | 낮음 |
| PL-5 | `tod_control` / `tod_network` | 명령 타임아웃 전무 (grep 확인). TOD 원격운전 중 MQTT 끊김 시 마지막 명령 무한 유지 | **§6-5 워치독이 `control_cmd_final` 단에서 같이 막으므로 실질 해소.** 상위 단 자체 타임아웃은 다중화 차원에서 추후 검토 | 낮음 (워치독으로 커버) |
| PL-6 | 안테나 lever-arm | GNSS 안테나 위치를 그대로 `base_footprint`로 발행. Pure Pursuit은 후륜축 기준 | 직선 주행에서는 종방향 오프셋만, 횡오차 기여 0. **곡선 도입 시 필수** | 곡선 도입 시 |
| PL-7 | 제어 주기 | follower 20 Hz (GNSS와 동률) | 저속에선 충분. 50 Hz로 올리려면 pose 보간(CTRV 예측) 필요 | 실주행 후 판단 |

---

## 12. TOD 제어 활성화(arming) 경로 조사 — 2026-08-05

### 12-1. 현재 경로: arming 시퀀스가 사실상 없음

```
① 조이스틱 REMOTE 버튼 1회
   command_creator.cpp:328  setRemote()
     if (curV >= 0.01f) return;            ← 정차 시에만 토글 (유일한 인터락)
     out.remote_flag = !out.remote_flag;   ← 단순 토글
② MQTT → ControlCmdReceiver → /Vehicle/Control/control_cmd_data
③ mode_manager → /Vehicle/Control/control_cmd_final
④ kona_control_probe.cpp:224
     if (in.remote_flag) { acc_en = 1; eps_en = 1; } else { 0, 0 }
⑤ kona_can_node → CAN 0x156  bit0=eps_en, bit16=acc_en
```

버튼 한 번 → 다음 프레임에 EPS/ACC 물림. 핸드셰이크·응답 확인·단계 없음.

### 12-2. 비활성화된 검사들 (주석 처리 상태)

| 위치 | 꺼져 있는 검사 |
|---|---|
| `command_creator.cpp:96-100` | `if (status_ != TOD_STATUS_TELEOPERATION) { init; return; }` |
| `command_creator.cpp:331-333` | `if (veh_eps_status_ == 0 \|\| veh_acc_status_ == 0) return;` |
| `kona_control_probe.cpp:202` | `if(tod_status_ != TOD_STATUS_TELEOPERATION) return;` (buildPrimaryCommand) |
| `kona_control_probe.cpp:217` | 동일 (buildSecondCommand) |

`Status.msg`에 `vehicle_emergency_stop_released`, `vehicle_lat_control_status`,
`vehicle_lon_control_status` 필드가 존재하는 것으로 보아 원래 arming 상태머신이 설계되어 있었으나
개발 편의를 위해 비활성화된 것으로 보인다.

### 12-3. 디코딩되지만 제어에 미사용인 차량 응답 신호

| 신호 | 출처 | 현재 사용처 |
|---|---|---|
| `eps_en_status` | SteerReport bit0 | `vehicle_mode_status` 표시용만 |
| `acc_en_status` | AccReport bit0 | 동일 |
| **`override_status`** | SteerReport bit13 | **미사용** — 운전자 핸들 개입 감지 |
| `eps_control_status` (4bit) | SteerReport | 미사용 |
| `acc_control_status` (4bit) | AccReport | 미사용 |
| `acc_err` / `acc_veh_err` / `acc_user_can_err` | AccReport bit7/6/4 | **미사용** — 고장 플래그 |

`kona_control_probe.cpp:267`에서 `(acc_en_status==1 && eps_en_status==1) ? 2 : 0` 으로
뭉쳐 표시용으로만 쓰고 제어 판단에 반영하지 않음 → **완전 개루프**.

`override_ignore`는 `kona_control_probe.cpp:228`에서 0 고정. 이는 적절한 기본값
(운전자 핸들 개입 시 EPS가 제어를 놓음). 실제 ECU 거동은 정차 테스트에서 확인 필요.

### 12-4. 자율주행에서의 문제

`path_tracker_node.py:141`이 `cmd.remote_flag = True`를 넣고 있어,
mode_manager가 자율 모드로 전환하는 순간 **별도 절차 없이 EPS/ACC가 물리고
Pure Pursuit 조향각이 그대로 들어간다.** 조이스틱 경로에 있던 정차 인터락
(`curV >= 0.01f`)도 자율 경로에는 없어 **주행 중에도 arming이 된다.**

### 12-5. 제안 arming 상태머신 (보류 — MVP 이후)

```
DISARMED  (remote_flag = false)
   │ 전제조건:
   │  ① 경로 로드됨 && proj_string 일치
   │  ② fix_quality == 4
   │  ③ pose age < 0.3 s, heading 유효
   │  ④ 차량 정차 (v < 0.3 m/s)
   │  ⑤ 기어 D
   │  ⑥ acc_err / acc_veh_err / acc_user_can_err == 0
   │  ⑦ 사용자 "자율주행 ON"
   ▼
ARMING    remote_flag = true
          steer = SteerReport.steering_angle 실측값 (0 아님)
          accel = 0 → 중립 명령 N 프레임(~0.5 s) 송신
   │  ⑧ acc_en_status==1 && eps_en_status==1 확인 (타임아웃 1 s, 실패 → DISARM)
   ▼
ENGAGED   조향/가속 명령 시작, 조향은 슬루레이트 제한으로 목표까지 램프
   │  ⑨ override_status == 1 → 즉시 DISARM (안전요원 개입 최우선)
   │  ⑩ acc_err 계열 발생 → 즉시 DISARM
   ▼
DISARMED
```

핵심 두 가지:
- **⑧ 응답 확인** — 명령 송신 *전에* 차량이 제어권 수락을 응답하는지 확인. 현재는 개루프.
- **ARMING 중립 명령** — EPS 체결 순간 목표 조향각이 현재값과 다르면 핸들이 튄다.
  실측 조향각으로 물린 뒤 램프로 목표까지 간다.

⑨ `override_status`는 현재 완전 미사용이나 **자율주행에서 안전요원의 유일한 즉시 개입
수단**이므로 반드시 연결해야 한다.

**MVP에서는 이 중 간이 버전만 반영한다** (자세한 내용은 `mvp_implementation_plan.md`):
- 정차(v < 1.0 m/s)에서만 engage
- 조향 슬루레이트 제한
- 미engage 시 `remote_flag = false` 유지

### 12-6. 기어 명령 결함 (MVP에서 수정)

`Shift.msg`: `PARKING=0, DRIVE=5, NEUTRAL=6, REVERSE=7`

`path_tracker_node.py`는 `cmd.shift`를 채우지 않아 기본값 0이 나간다.
→ `kona_control_probe`가 `control_.target_gear = 0` → `SecondCommand.gear_cmd = 0`
→ CAN 0x156 bit44-47 = 0 = **PARK**.

**주행 명령과 동시에 기어 P를 명령하고 있는 상태.** 실제 ECU가 이를 무시하는지
(주행 중 P 거부) 확인되지 않았다. MVP follower는 `shift.data = 5 (DRIVE)`를 명시적으로 채운다.
