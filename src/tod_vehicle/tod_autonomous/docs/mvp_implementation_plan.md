# Waypoint 자율주행 스택 — MVP 구현 계획서

작성일: 2026-08-05
대상: 직선 구간 / 저속(1~3 m/s) / GNSS+RTK 녹화 waypoint 추종
상위 설계: `waypoint_stack_design.md` · 진행 체크리스트: `TODO.md`

---

## 0. 범위

| | 포함 | 제외 (후속) |
|---|---|---|
| 경로 | 녹화 CSV 로드, 다중 경로 토픽 선택 | 분기·순환로, route graph |
| 계획 | 인덱스 슬라이싱, 상수속도+종점taper | 곡률 속도프로파일, 재계획 |
| 제어 | Pure Pursuit, 종점 정차 상태머신 | CTE 적분항, MPC/Stanley |
| 안전 | fix_quality 게이팅, CTE 가드, pose stale, 명령 워치독 | arming 상태머신, override 연동 |
| UI | 기존 control_panel(자율 ON/TOD) + `rostopic pub` | 녹화/경로선택 탭 |
| 인터페이스 | 토픽만 | `.srv` / `.msg` 정의 |
| 좌표 | WGS84→TM 투영, proj_string 일치 검사 | lever-arm 보정 |

**설계 원칙**: 기존 파일을 하나도 지우지 않는다. 새 파일 4개 + 새 launch 1개로 병렬 구성하고,
레인렛 스택은 그대로 둔다 → 롤백 리스크 0.

---

## 1. 레이어 구조 (MVP 실제 구현 기준)

```
┌──────────────────────────────────────────────────────────────────────┐
│ L5  HMI                                                              │
│     control_panel_node (기존, 자율 ON / TOD 복귀)                      │
│     rostopic pub  /autonomous/record_cmd · /autonomous/route_select   │
│     RViz (경로·차량·lookahead·녹화궤적)                                │
├──────────────────────────────────────────────────────────────────────┤
│ L4  ARBITRATION + FAILSAFE                                           │
│     mode_manager_node (기존+타임아웃)                                  │
│     kona_control_probe 워치독 (C++)                                    │
├──────────────────────────────────────────────────────────────────────┤
│ L3  ROUTE + PLAN + CONTROL   ← MVP에서는 한 노드로 통합                 │
│     waypoint_follower_node   @20 Hz                                   │
│       · 경로 로드(CSV) + proj 검증                                     │
│       · closest index (이력 기반) → lookahead → Pure Pursuit           │
│       · v_target 추종 + 종점 taper + 정차 상태머신                      │
│       · 가드: pose stale / fix_quality / CTE 초과                      │
├──────────────────────────────────────────────────────────────────────┤
│ L2  ROUTE DATA                                                       │
│     waypoint_recorder_node → routes/*.csv + *.yaml                    │
│     waypoint_lib (후처리: 리샘플·스무딩·yaw·속도)                       │
├──────────────────────────────────────────────────────────────────────┤
│ L1  LOCALIZATION                                                     │
│     localization_node  @20 Hz   WGS84→TM · heading_offset · TF        │
├──────────────────────────────────────────────────────────────────────┤
│ L0  SENSOR / VEHICLE INTERFACE                                       │
│     nmea_fix_quality_driver (fix/heading/fix_quality @20 Hz)          │
│     kona_can_bridge · kona_control_probe                              │
└──────────────────────────────────────────────────────────────────────┘
```

**L3 통합의 근거**: 직선 단일 경로에서 planner의 역할은 인덱스 슬라이싱뿐이라
노드를 나눌 실익이 없다. 곡선·분기 도입 시 `waypoint_planner_node`로 분리하되,
CSV 스키마와 토픽 이름을 처음부터 완성형으로 가서 그때 데이터·인터페이스 재작업이 없게 한다.

---

## 2. 스택 구조 — 노드와 데이터 흐름

```
   [L0]  /dev/ttyUSB0  NMEA 20 Hz (GGA/HDT/RMC)
            │
   nmea_fix_quality_driver
            │
            ├── /Vehicle/kona/interface/fix           NavSatFix   20 Hz
            ├── /Vehicle/kona/interface/heading       QuatStamped 20 Hz  (HDT)
            └── /Vehicle/kona/interface/fix_quality   UInt8       20 Hz
                     │                     │
        ┌────────────┘                     └──────────────┐
        ▼                                                 ▼
  [L1] localization_node                        [L2] waypoint_recorder_node
        │  proj: WGS84→TM                             │  0.2 m마다 1점
        │  heading_offset_deg                         │  ◀── /autonomous/record_cmd (String)
        │                                             │      "start:name" / "stop" / "cancel"
        ├─▶ /autonomous/pose        PoseStamped 20 Hz │
        ├─▶ /autonomous/pose_marker Marker            ├─▶ /autonomous/recording_status (String)
        └─▶ TF  map → base_footprint                  ├─▶ /autonomous/record_vis (MarkerArray)
                     │                                └─▶ routes/<name>.csv + .yaml
                     │                                            │
                     │        ◀───────────────────────────────────┘  (파일)
                     ▼
  [L3] waypoint_follower_node  @20 Hz
        IN   /autonomous/pose
             /Vehicle/kona/interface/fix_quality
             /Vehicle/kona/interface/probe_vehicle_data   (속도)
             /autonomous/route_select  (String)
             /autonomous/enable        (Bool)
        OUT  /autonomous/control_cmd        ControlCmd
             /autonomous/cross_track_error  Float32   ★튜닝 근거
             /autonomous/planned_path       Path      (RViz)
             /autonomous/follower_state     String
             /autonomous/progress           Float32
             /autonomous/lookahead_vis      Marker
                     │
                     ▼
  [L4] mode_manager_node ◀── /Vehicle/Control/control_cmd_data (TOD, MQTT)
        │  자율/TOD 중재 + 자율명령 타임아웃 0.2 s
        └─▶ /Vehicle/Control/control_cmd_final
                     │
             kona_control_probe  ★워치독 (명령 0.3 s 끊김 → 감속정지)
                     │
             primary_command / second_command → kona_can_node → CAN 0x157 / 0x156
```

---

## 3. 디렉토리 구조

### 3-1. MVP 최종 형태

```
src/tod_vehicle/tod_autonomous/
├── CMakeLists.txt                       [수정] 신규 스크립트 3개 등록, routes/ config/ install
├── package.xml                          [유지]
│
├── scripts/
│   ├── waypoint_lib.py                  ★신규  순수 파이썬 (ROS 무관) — 자료구조·후처리·추종수학
│   ├── waypoint_recorder_node.py        ★신규  녹화
│   ├── waypoint_follower_node.py        ★신규  추종 (L2+L3+L4 통합)
│   ├── localization_node.py             [수정] heading_offset_deg 추가
│   ├── mode_manager_node.py             [수정] 자율명령 타임아웃
│   ├── control_panel_node.py            [유지]
│   │
│   ├── lanelet2_parser.py               [유지, 미사용]  ─┐
│   ├── xodr_parser.py                   [유지, 미사용]   │ 새 launch에서
│   ├── map_server_node.py               [유지, 미사용]   │ 안 띄우면 끝.
│   ├── goal_manager_node.py             [유지, 미사용]   │ 삭제/이동은
│   ├── lane_follower_node.py            [유지, 미사용]   │ MVP 검증 후.
│   ├── path_tracker_node.py             [유지, 미사용]   │
│   └── map_calibrator.py                [유지, 미사용]  ─┘
│
├── routes/                              ★신규
│   ├── raw/
│   │   └── straight_a_20260806_143022_raw.csv
│   ├── straight_a.csv
│   ├── straight_a.yaml
│   └── README.md                        녹화 절차·명명 규칙
│
├── config/
│   ├── autonomous_params.yaml           [유지, 레인렛용]
│   └── waypoint.yaml                    ★신규
│
├── launch/
│   ├── tod_autonomous.launch            [유지, 레인렛용 — 손대지 않음]
│   └── waypoint_autonomous.launch       ★신규  (record / drive / replay 모드)
│
├── rviz/
│   ├── tod_autonomous.rviz              [유지]
│   └── waypoint.rviz                    ★신규
│
├── map/lanelet2_map.osm                 [유지, 미사용]
│
└── docs/
    ├── waypoint_stack_design.md         상위 설계 (레이어·오차예산·arming조사·보류이슈)
    ├── mvp_implementation_plan.md       ← 이 문서
    ├── TODO.md                          체크리스트
    └── (기존 레인렛 조사 문서 6종)
```

### 3-2. 왜 디렉토리를 재구성하지 않는가

상위 설계에는 `src/tod_autonomous/` 라이브러리 패키지 + `setup.py` + `nodes/` 분리가 있으나
MVP에서는 하지 않는다:

- `waypoint_lib.py`의 소비자가 `recorder`·`follower` 둘뿐이고, 둘 다 같은 `scripts/` 안에 있다
- 후처리 CLI(`route_builder.py`)를 만들지 않으므로 "온라인/오프라인 코드 공유" 문제가 없다
- `catkin_python_setup()` 도입은 빌드 구조 변경이라 MVP 검증 중 리스크를 추가한다

임포트는 이 저장소에 이미 있는 패턴을 그대로 쓴다 (`map_server_node.py:23-27`와 동일):

```python
import os, sys, rospkg
_scripts = os.path.join(rospkg.RosPack().get_path('tod_autonomous'), 'scripts')
if _scripts not in sys.path:
    sys.path.insert(0, _scripts)
from waypoint_lib import Route, closest_index, lookahead_point   # noqa: E402
```

곡선·분기 확장 시점에 `setup.py` 방식으로 승격한다.

---

## 4. 모듈 상세 명세

### 4-1. `scripts/waypoint_lib.py` (순수 파이썬, ROS 임포트 금지)

ROS를 임포트하지 않으므로 `python3 waypoint_lib.py --selftest`로 단독 단위테스트가 가능하다.

```python
# ── 상수 ─────────────────────────────────────────────────────────────
FLAG_STOP_POINT  = 1
FLAG_SLOW_ZONE   = 2
FLAG_GOAL        = 4
FLAG_CROSSING    = 8
FLAG_TURN_LEFT   = 16
FLAG_TURN_RIGHT  = 32
FLAG_LOW_QUALITY = 64

CSV_COLUMNS = ['seq','lat','lon','alt','x','y','yaw','s','curvature','v_target','flags']
RAW_COLUMNS = ['t','lat','lon','alt','x','y','heading_deg','speed_mps','fix_quality']

# ── 기하 유틸 ────────────────────────────────────────────────────────
def normalize_angle(a: float) -> float                     # (-pi, pi]
def yaw_to_quat(yaw: float) -> (x, y, z, w)
def quat_to_yaw(x, y, z, w) -> float

# ── 자료구조 ────────────────────────────────────────────────────────
@dataclass
class Waypoint:
    seq: int; lat: float; lon: float; alt: float
    x: float; y: float; yaw: float; s: float
    curvature: float; v_target: float; flags: int

class Route:
    name: str
    is_loop: bool
    proj_string: str
    meta: dict                       # yaml 전체
    wps: List[Waypoint]

    @classmethod
    def load(cls, csv_path: str) -> 'Route'          # 동명 .yaml 동시 로드
    def save(self, csv_path: str) -> None            # CSV + YAML 동시 저장

    def xy(self) -> np.ndarray        # (N,2)
    def yaws(self) -> np.ndarray      # (N,)
    def vs(self) -> np.ndarray        # (N,)
    def ss(self) -> np.ndarray        # (N,)
    def length(self) -> float
    def validate(self) -> List[str]   # 경고 문자열 목록 (빈 리스트 = 정상)

# ── 후처리 (녹화 → 경로) ─────────────────────────────────────────────
def resample_by_arclength(arr: np.ndarray, ds: float) -> np.ndarray
    """arr (N,K), col0=x col1=y. 누적거리 s를 만들고 ds 간격으로 전 컬럼 선형보간."""

def smooth_xy(x, y, window: int) -> (np.ndarray, np.ndarray)
    """이동평균. 양 끝 window//2 점은 원본 유지 (끝점 수축 방지)."""

def fit_straight(x, y) -> (np.ndarray, np.ndarray)
    """PCA 주축에 전 점을 직교 투영 → 완전 직선. 직선 구간 전용 옵션."""

def recompute_yaw(x, y) -> np.ndarray
    """경로 접선. 내부는 중앙차분, 양 끝은 전/후방 차분. 녹화 heading은 쓰지 않음."""

def compute_curvature(x, y) -> np.ndarray
    """3점 외접원. 직선이면 ~0."""

def speed_profile_const_with_taper(s, v_target, a_dec, v_min=0.0) -> np.ndarray
    """v_i = min(v_target, sqrt(2·a_dec·(S - s_i))), 마지막 점 = 0."""

def build_route(raw: np.ndarray, *, name, proj_string, ds, mode,
                smooth_window, v_target, a_dec, is_loop=False) -> Route
    """raw(RAW_COLUMNS 순) → 리샘플 → (smooth|straight) → yaw → κ → v → GOAL 플래그 → Route
       mode: 'smooth'(기본) | 'straight'(PCA 직선 투영) | 'raw'(가공 없음)"""

# ── 추종 계산 ────────────────────────────────────────────────────────
def closest_index(xy: np.ndarray, px, py, hint=None,
                  back=5, fwd=60) -> int
    """hint가 있으면 [hint-back, hint+fwd] 국소 탐색 → O(W), 역행/반대편 스냅 방지.
       hint가 None이면 전역 argmin."""

def cross_track_error(xy, yaws, idx, px, py) -> float
    """부호 규약: + = 차량이 경로 진행방향 기준 '좌측'.
       t = (cos yaw, sin yaw), d = (px-wx, py-wy), cte = t.x·d.y - t.y·d.x"""

def lookahead_point(xy, idx, px, py, ld) -> (float, float, bool)
    """idx부터 전방 선분을 훑으며 반지름 ld 원과의 교점을 해석적으로 계산.
       반환 (lx, ly, found). 경로 끝까지 못 찾으면 마지막 점 + found=False."""

def pure_pursuit_steer(px, py, yaw, lx, ly, wheelbase) -> float
    """road wheel 조향각 [rad]. δ = atan2(2·L·sin(α), ld)"""

def slew_limit(cur, target, max_rate, dt) -> float
    """조향 슬루레이트 제한."""
```

**검증 규칙 `Route.validate()`**

| 검사 | 경고 조건 |
|---|---|
| 점 개수 | N < 2 |
| s 단조성 | Δs ≤ 0 인 구간 존재 |
| 간격 균일성 | \|Δs − ds\| > 0.2·ds 인 점이 5% 초과 |
| yaw 연속성 | \|Δyaw\| > 30° 인 구간 존재 |
| NaN | 어떤 컬럼이든 NaN 포함 |
| 종점 속도 | 마지막 `v_target` ≠ 0 |
| 품질 | `FLAG_LOW_QUALITY` 점 비율 > 5% |

### 4-2. `scripts/waypoint_recorder_node.py`

```
IN   ~fix_topic          /Vehicle/kona/interface/fix           NavSatFix
     ~heading_topic      /Vehicle/kona/interface/heading       QuaternionStamped
     ~fix_quality_topic  /Vehicle/kona/interface/fix_quality   UInt8
     ~pvd_topic          /Vehicle/kona/interface/probe_vehicle_data  ProbeVehicleData
     /autonomous/record_cmd  std_msgs/String

OUT  /autonomous/recording_status  std_msgs/String (JSON, 1 Hz)
     /autonomous/record_vis        MarkerArray (LINE_STRIP, 1 Hz)

명령 문법
     "start:<name>"   녹화 시작
     "stop"           정지 + 후처리 + 저장
     "cancel"         정지 + 버림
     "mark:<flags>"   현재 지점에 플래그 (정수 비트)
```

**동작**

1. `start` — 전제 검사 → 실패 시 `logerr` + status에 사유
   - `/fix` 수신 중인가 (age < 1 s)
   - `fix_quality == require_fix_quality (4)` 인가
   - `<name>` 중복 아닌가 (`overwrite:=true`면 허용)
2. fix 콜백 — `Transformer`로 x/y 계산, 직전 점과 거리 ≥ `record_min_ds(0.2 m)`면 버퍼 append
   `fix_quality != 4`면 그 점에 `FLAG_LOW_QUALITY` 표시 + 경고 카운트
3. 1 Hz — status JSON 발행
   `{"state":"RECORDING","name":"straight_a","n":287,"dist":143.6,
     "fixq":4,"low_q":0,"elapsed":103.2}`
4. `stop` — 저장 시퀀스
   ```
   routes/raw/<name>_<YYYYMMDD_HHMMSS>_raw.csv      원본 그대로 (가공 금지)
        ↓ waypoint_lib.build_route(mode, ds, v_target, a_dec)
   routes/<name>.csv  +  routes/<name>.yaml
        ↓ Route.validate()
   loginfo 요약: 점수 / 거리 / 간격평균 / 경고목록
   ```

**파라미터**

| 이름 | 기본 | 설명 |
|---|---|---|
| `proj_string` | tmerc(36.7293749, 127.442852) | localization과 반드시 동일 |
| `route_dir` | `$(find tod_autonomous)/routes` | |
| `record_min_ds` | 0.2 | 기록 최소 이동거리 (m) |
| `sample_ds` | 0.5 | 후처리 리샘플 간격 (m) |
| `require_fix_quality` | 4 | RTK Fixed |
| `postprocess_mode` | `smooth` | `smooth` / `straight` / `raw` |
| `smooth_window` | 11 | 이동평균 창 (점) |
| `v_target` | 1.5 | 경로 목표속도 (m/s) |
| `a_dec` | 1.0 | 종점 taper 감속도 (m/s²) |
| `overwrite` | false | 동명 경로 덮어쓰기 |

### 4-3. `scripts/waypoint_follower_node.py`

```
IN   /autonomous/pose                                  PoseStamped
     /Vehicle/kona/interface/fix_quality               UInt8
     /Vehicle/kona/interface/probe_vehicle_data        ProbeVehicleData  (속도)
     /autonomous/route_select                          String
     /autonomous/enable                                Bool

OUT  /autonomous/control_cmd        tod_msgs/ControlCmd   20 Hz
     /autonomous/cross_track_error  Float32               20 Hz
     /autonomous/planned_path       nav_msgs/Path         경로 로드 시 latched
     /autonomous/follower_state     String                변화 시 latched
     /autonomous/progress           Float32               1 Hz
     /autonomous/lookahead_vis      Marker                20 Hz
```

**상태머신**

```
        경로 로드 + enable + v < engage_max_speed
  IDLE ─────────────────────────────────────────▶ TRACKING
   ▲                                                 │
   │                              s ≥ S − end_taper_m│
   │                                                 ▼
   │                                            APPROACH
   │                                                 │ v < 0.2
   │                                                 ▼
   │◀──── enable=false ─────────────────────────  STOPPED
   │                                                 
   │      pose age > 0.3 s │ fix_quality ≠ 4 │ |CTE| > lost_cte_m │ 경로 소실
   │◀──────────────────── LOST ◀──────────────────────────────────┘
              v < 0.2 에서 IDLE 복귀
```

| 상태 | `remote_flag` | 조향 | 가속 | 비고 |
|---|---|---|---|---|
| IDLE | **false** | 0 | 0 | 액추에이터 미체결 |
| TRACKING | true | Pure Pursuit (슬루제한) | P제어 | `shift = DRIVE(5)` |
| APPROACH | true | Pure Pursuit | taper 속도 추종 | |
| STOPPED | true | 마지막값 유지 | −0.5 (제동 유지) | TOD 복귀로 해제 |
| LOST | true | **마지막값 유지** | −`a_dec` | 정지 후 IDLE |

**제어 사이클 (20 Hz)**

```
1. 가드 검사 → 위반 시 LOST
2. idx  = closest_index(xy, px, py, hint=self._last_idx)
   self._last_idx = idx                       # 역행 금지
3. cte  = cross_track_error(xy, yaws, idx, px, py)   → 발행
4. ld   = clamp(ld_min + ld_k·v_meas, ld_min, ld_max)
5. lx,ly,found = lookahead_point(xy, idx, px, py, ld)
6. δ    = pure_pursuit_steer(px, py, yaw, lx, ly, wheelbase)
   steer_deg = clamp(deg(δ)·steering_ratio, ±max_steer_wheel_deg)
   steer_deg = slew_limit(prev, steer_deg, max_steer_rate_dps, dt)
7. v_ref = wps[idx].v_target        (APPROACH는 taper 값이 이미 반영됨)
   accel = clamp(speed_kp·(v_ref − v_meas), −a_dec, +a_acc)
8. 상태머신 적용 → ControlCmd 발행
```

**ControlCmd 채우기 (필수)**

```python
cmd.control_type = 2                       # TOD_CONTROL_VEL
cmd.velocity     = v_ref
cmd.acceleration = accel
cmd.control.steering_angle          = steer_deg
cmd.control.steering_angle_velocity = 150.0
cmd.shift.data   = 5                       # ★ DRIVE. 안 채우면 0 = PARK
cmd.indicator.data = 0
cmd.remote_flag  = (상태표 참조)
```

**파라미터**

| 이름 | 기본 | 설명 |
|---|---|---|
| `route_dir` / `default_route` | routes / `""` | 기동 시 자동 로드할 경로 |
| `proj_string` | localization과 동일 | **일치 검사용** |
| `wheelbase_m` | 2.6 | |
| `steering_ratio` | 15.0 | 미실측 — Phase 5에서 검증 |
| `max_steer_wheel_deg` | 450.0 | |
| `max_steer_rate_dps` | 200.0 | 슬루레이트 제한 |
| `ld_min` / `ld_k` / `ld_max` | 3.0 / 0.5 / 12.0 | lookahead = min + k·v |
| `speed_kp` | 1.2 | |
| `a_acc` / `a_dec` | 1.0 / 1.5 | |
| `end_taper_m` | 10.0 | APPROACH 진입 거리 |
| `goal_stop_speed` | 0.2 | STOPPED 판정 속도 |
| `engage_max_speed_mps` | 1.0 | 이 속도 이하에서만 IDLE→TRACKING (간이 arming) |
| `lost_cte_m` | 2.0 | |
| `pose_timeout_s` | 0.3 | |
| `require_fix_quality` | 4 | 0이면 검사 안 함 (replay용) |
| `control_rate_hz` | 20.0 | |
| `cte_ki` | 0.0 | 파라미터만 준비, MVP 미사용 |

**경로 로드 절차** (`/autonomous/route_select` 또는 `default_route`)

```
① 상태가 IDLE 또는 STOPPED 인가            아니면 거부
② v_meas < 0.3 m/s 인가                    아니면 거부
③ routes/<name>.csv 존재하는가
④ yaml.proj_string == self.proj_string     아니면 거부 (로그: 불일치 값 양쪽 출력)
⑤ Route.validate() 경고 → logwarn (거부는 아님)
⑥ planned_path 발행, last_idx 리셋, 상태 IDLE
```

### 4-4. `scripts/localization_node.py` (수정, +약 10줄)

```python
self._hdg_off = math.radians(rospy.get_param("~heading_offset_deg", 0.0))
...
quat = _yaw_to_quat(-(self._yaw + self._hdg_off) + math.pi / 2.0)
```

`map_rotation_deg` / `map_offset_x` / `map_offset_y`는 **코드를 건드리지 않는다** —
기본값이 이미 0이므로 새 launch에서 인자를 넘기지 않으면 그대로 0이 된다.

### 4-5. `scripts/mode_manager_node.py` (수정, Phase 4)

```
추가 파라미터: ~auto_cmd_timeout_s 0.2
추가 동작:
  · 20 Hz 타이머 신설
  · 자율모드인데 마지막 auto 명령이 0.2 s 초과 → 감속정지 ControlCmd 자체 생성 발행
  · /autonomous/estop (Bool) 구독 → 즉시 TOD 복귀 + status 발행
```

### 4-6. `scripts/kona_control_probe.cpp` (수정, Phase 4)

`waypoint_stack_design.md` §6-5, §10 참조. 요약:

```
PARAM cmd_timeout_s 0.3 · cmd_release_s 5.0 · fail_decel_mps2 -1.5 · release_speed_mps 0.3
상태  NO_CMD / OK / SOFT_STOP / RELEASE
불변  publish는 계속하고 내용만 바꾼다 (checksum 롤링 유지)
```

---

## 5. 설정 파일

### `config/waypoint.yaml`

```yaml
# ── 공통 ─────────────────────────────────────────────────────────────
proj_string: "+proj=tmerc +lat_0=36.7293749 +lon_0=127.442852 +k=1 +x_0=0 +y_0=0 +datum=WGS84 +units=m +no_defs"
map_frame:   "map"
base_frame:  "base_footprint"

# ── Localization ────────────────────────────────────────────────────
heading_offset_deg: 0.0        # Phase 5에서 CTE 평균 0이 되도록 튜닝

# ── Recorder ────────────────────────────────────────────────────────
record_min_ds:       0.2
sample_ds:           0.5
require_fix_quality: 4
postprocess_mode:    "smooth"  # smooth | straight | raw
smooth_window:       11

# ── 차량 제원 ────────────────────────────────────────────────────────
wheelbase_m:         2.6
steering_ratio:      15.0      # 미실측
max_steer_wheel_deg: 450.0
max_steer_rate_dps:  200.0

# ── Pure Pursuit ────────────────────────────────────────────────────
ld_min: 3.0
ld_k:   0.5
ld_max: 12.0

# ── 속도 ─────────────────────────────────────────────────────────────
v_target:  1.5
speed_kp:  1.2
a_acc:     1.0
a_dec:     1.5

# ── 상태/안전 ────────────────────────────────────────────────────────
end_taper_m:          10.0
goal_stop_speed:      0.2
engage_max_speed_mps: 1.0
lost_cte_m:           2.0
pose_timeout_s:       0.3
control_rate_hz:      20.0
cte_ki:               0.0
```

### `launch/waypoint_autonomous.launch`

```xml
<arg name="mode"          default="drive"/>   <!-- record | drive | replay -->
<arg name="route"         default=""/>
<arg name="use_rviz"      default="true"/>
<arg name="use_panel"     default="true"/>
<arg name="standalone"    default="false"/>   <!-- true면 GPS/CAN 드라이버 동반 -->

<!-- replay: bag 시간 사용. rosbag play --clock 과 반드시 짝 -->
<param name="/use_sim_time" value="true" if="$(eval mode=='replay')"/>

localization_node                       항상
waypoint_recorder_node                  mode != replay
waypoint_follower_node                  mode != record
mode_manager_node                       mode == drive          ← replay에서 CAN 격리
control_panel_node                      use_panel
rviz (waypoint.rviz)                    use_rviz
```

`mode==replay`에서 `mode_manager`를 띄우지 않는 것이 **CAN 격리의 핵심**이다.
follower가 `/autonomous/control_cmd`를 발행해도 `control_cmd_final`로 넘어가지 않는다.

---

## 6. Phase 1 — 녹화 (1.0일)

**산출물**: `waypoint_lib.py`, `waypoint_recorder_node.py`, `config/waypoint.yaml`,
`launch/waypoint_autonomous.launch`, `routes/` , CMakeLists 등록

```
1-1  waypoint_lib.py  자료구조 + CSV/YAML I/O            (2h)
1-2  waypoint_lib.py  후처리 5종                          (3h)
1-3  waypoint_lib.py  추종수학 4종 + --selftest           (2h)
1-4  waypoint_recorder_node.py                            (3h)
1-5  launch / config / CMakeLists / routes/README.md      (1h)
```

**단위테스트 (`python3 waypoint_lib.py --selftest`, roscore 불필요)**

| 케이스 | 기대 |
|---|---|
| 합성 직선 100 m, ds=0.5 | 201점, Δs 균일, yaw 일정, κ≈0 |
| 합성 원호 R=20 m | κ ≈ 0.05 (±5%) |
| 경로 좌측 1 m 오프셋 점 | `cross_track_error` = **+1.0** |
| 경로 우측 1 m | −1.0 |
| ld=5 m, 직선 | lookahead가 정확히 5 m 앞 |
| 경로 끝 근처 | `found=False`, 마지막 점 반환 |
| `closest_index` hint | 반대편 인접 구간으로 점프하지 않음 |
| CSV 저장→로드 | 왕복 후 전 필드 일치 |

### Gate 1

```bash
roslaunch tod_autonomous waypoint_autonomous.launch mode:=record standalone:=true
rostopic pub -1 /autonomous/record_cmd std_msgs/String "data: 'start:test'"
#  … GPS 안테나를 들고 20~30 m 걷거나 차량을 천천히 이동 …
rostopic echo /autonomous/recording_status
rostopic pub -1 /autonomous/record_cmd std_msgs/String "data: 'stop'"
```

| 확인 | 통과 기준 |
|---|---|
| `routes/test.csv` 생성 | 11개 컬럼 전부 존재 |
| 점 간격 | Δs 평균 0.5 ± 0.05 m |
| `routes/test.yaml` | `proj_string`이 localization과 문자열 완전 일치 |
| `lat/lon` 원본 | 저장되어 있음 |
| `validate()` | 경고 0 |
| `raw/` | 원본 CSV 별도 저장 |

---

## 7. Phase 2 — 실제 경로 녹화 (0.5일, 수동주행)

안전요원이 대상 직선 구간을 **1~2 m/s로 부드럽게** 수동 주행하며 녹화.
동시에 rosbag을 기록한다 — 이 bag이 Phase 3 검증의 핵심 자산이다.

```bash
rosbag record -O straight_a.bag \
  /Vehicle/kona/interface/fix \
  /Vehicle/kona/interface/heading \
  /Vehicle/kona/interface/fix_quality \
  /Vehicle/kona/interface/probe_vehicle_data
```

> `probe_vehicle_data`를 빼면 replay 시 속도가 항상 0이 되어
> lookahead가 `ld_min`에 고정되고 속도 P제어를 검증할 수 없다.

**녹화 요령**

- 실제로 자율주행시키고 싶은 **정확한 라인**을 밟는다 (녹화 궤적 = 주행 궤적)
- 차선 변경·정차·후진 없이 한 번에
- 시작 전 5초, 종료 후 5초 정지 상태 유지 (버퍼 구간)
- `postprocess_mode`: 진짜 직선이면 `straight`, 완만한 곡률이 있으면 `smooth`

### Gate 2

| 확인 | 통과 기준 |
|---|---|
| RTK 품질 | `fix_quality==4` 비율 ≥ 95%. 미달 시 **재녹화** |
| 점 개수·거리 | 예상 구간 길이와 ±2% 이내 |
| `validate()` | 경고 0 (yaw 점프·간격 이상 없음) |
| RViz | `record_vis` 궤적이 실제 주행선과 일치 |

---

## 8. Phase 3 — 추종 + 자기재생 검증 (1.5일)

**산출물**: `waypoint_follower_node.py`, `localization_node.py` 수정, `rviz/waypoint.rviz`

```
3-1  follower 골격 + 경로 로드 + proj 검사 + planned_path 발행    (2h)
3-2  제어 사이클 (closest→lookahead→PP→속도)                     (3h)
3-3  상태머신 + 가드 + ControlCmd 채우기                          (3h)
3-4  localization heading_offset + rviz 설정                      (1h)
3-5  자기재생 검증 및 디버깅                                       (3h)
```

### 자기재생 테스트 — 차량 불필요, CAN 완전 격리

```bash
# 터미널 1
roslaunch tod_autonomous waypoint_autonomous.launch mode:=replay route:=straight_a

# 터미널 2
rostopic pub -1 /autonomous/enable std_msgs/Bool "data: true"
rosbag play --clock straight_a.bag

# 터미널 3
rostopic echo /autonomous/cross_track_error
rostopic echo /autonomous/follower_state
```

방금 녹화한 그 주행을 그대로 재생하면 차량은 **자기가 만든 경로 위를 정확히 지나간다.**
따라서 CTE는 0에 수렴해야 하고, 그렇지 않으면 파이프라인 어딘가가 틀렸다는 뜻이다.

| 관측 | 원인 판정 |
|---|---|
| CTE ≈ 0 (±5 cm), 조향 ≈ 0 | **파이프라인 정상** |
| CTE가 일정한 상수 오프셋 | yaw 규약 또는 CTE 부호 버그 |
| CTE가 수십~수백 m | **proj_string 불일치** 또는 좌표변환 버그 |
| 조향이 큰 값으로 진동 | closest index 역행 / lookahead 보간 버그 |
| 진행 도중 LOST | pose stale 판정 오류 (`--clock`/`use_sim_time` 누락 의심) |
| 종점에서 안 멈춤 | 상태머신 미동작 |
| 상태가 IDLE에서 안 변함 | `enable` 미발행 / `engage_max_speed` 초과 |

> **주의**: `rosbag play`에 `--clock`을 빼거나 `use_sim_time`을 안 켜면 헤더 시각이
> 과거로 찍혀 `pose_timeout_s` 검사에 매번 걸린다. 반드시 짝으로 쓴다.
> replay에서는 `require_fix_quality`를 0으로 낮춰 재생 데이터 품질 문제를 우회할 수 있다.

### Gate 3

| 항목 | 통과 기준 |
|---|---|
| CTE RMS | **< 5 cm** |
| CTE 최대 | < 15 cm |
| 조향 명령 최대 | **< 5°** (조향휠 기준) |
| 상태 전이 | IDLE → TRACKING → APPROACH → STOPPED 전부 관측 |
| 종점 위치 | 마지막 waypoint ±0.5 m |
| LOST 오발동 | 0회 |

**Gate 3 미통과 시 실차 진행 금지.**

---

## 9. Phase 4 — 안전 게이트 (0.5일)

여기서만 C++을 건드린다. 실차 주행 직전에 배치했다.

```
4-1  kona_control_probe.cpp 워치독 (NO_CMD/OK/SOFT_STOP/RELEASE)   (2h)
4-2  mode_manager_node.py 자율명령 타임아웃 + estop                 (1h)
4-3  검증 (V1~V9)                                                   (1h)
```

### 검증 절차 — CAN 미연결

```bash
# kona_can_bridge 미기동 / can0 down
rosrun tod_vehicle_bridge kona_control_probe_node _cmd_timeout_s:=0.3
rostopic echo -p /Vehicle/kona/interface/primary_command > /tmp/primary.csv
rostopic echo /Vehicle/kona/interface/second_command

rostopic pub -r 20 /Vehicle/Control/control_cmd_final tod_msgs/ControlCmd \
  '{control: {steering_angle: 100.0}, acceleration: 0.5, shift: {data: 5}, remote_flag: true}'
# → Ctrl+C 로 중단
```

### Gate 4

| ID | 항목 | 기준 |
|---|---|---|
| V1 | 정상 통과 (회귀) | 명령 그대로 반영, `eps_en=acc_en=1` |
| V2 | 발동 시점 | 마지막 명령 후 0.3 s ± 20 ms |
| V3 | SOFT_STOP | `accel=-1.5` / 조향 **유지** / enable 유지 / `indicator=3` |
| V4 | RELEASE | 정차 또는 5 s → `eps_en=acc_en=0` |
| V5 | 부팅 직후 | 명령 수신 전 `eps_en=acc_en=0` |
| V6 | 복구 | 명령 재개 시 즉시 정상, 래치 없음 |
| V7 | publish 연속성 | checksum 계속 증가, 발행 중단 없음 |
| V8 | 거버너 | −1.5가 그대로 통과 |
| V9 | TOD 경로 | 모드 무관 동일 동작 |

**Gate 4 통과 전 CAN 연결 금지.**

---

## 10. Phase 5 — 실차 (0.5일)

```
① 정차 테스트 (기어 P, 시동 ON, CAN 연결)
     · 바퀴 주변 인원 확인 (EPS 살아있으면 정차 중에도 조향이 돈다)
     · 조향 명령 → SteerReport.steering_angle 추종 확인
     · steering_ratio 실측: 조향휠 명령 vs 실제 바퀴각
     · 워치독 실차 동작 확인
     · 기어 D 명령이 실제로 들어가는지 (gear_control_status)

② 자율 1 m/s 1회 주행
     · 안전요원 핸들에 손 얹고 대기
     · rosbag record /autonomous/cross_track_error /autonomous/pose
       /autonomous/control_cmd /autonomous/follower_state

③ 튜닝
     CTE 평균이 0에서 치우침  → heading_offset_deg 조정 (상수 편의)
     CTE 표준편차가 큼        → ld_min / ld_k 조정 (랜덤)
     종점 오버슈트            → end_taper_m 증가 또는 a_dec 증가
     속도 헌팅                → speed_kp 감소

④ 2 m/s → 3 m/s 단계 상향, 각 단계에서 CTE 재확인
```

### Gate 5

| 항목 | 기준 |
|---|---|
| CTE RMS (튜닝 후) | < 15 cm |
| CTE 최대 | < 40 cm |
| 종점 정차 | 목표 ±0.5 m |
| override 개입 | 0회 (안전요원 개입 없이 완주) |

---

## 11. 일정

| Phase | 내용 | 소요 | 차량 |
|---|---|---|---|
| 1 | 라이브러리 + 녹화 노드 | 1.0일 | — |
| 2 | 직선 녹화 + rosbag | 0.5일 | 수동주행 30분 |
| 3 | follower + 자기재생 검증 | 1.5일 | — |
| 4 | 워치독 + 타임아웃 | 0.5일 | — |
| 5 | 정차 → 실주행 → 튜닝 | 0.5일 | 자율주행 |
| | **합계** | **~4일** | |

Phase 1·3·4는 차량이 필요 없다. Phase 2의 30분만 확보되면 나머지는 책상에서 진행 가능하다.

---

## 12. 반드시 지킬 것

| # | 항목 | 안 지키면 |
|---|---|---|
| 1 | `shift.data = 5 (DRIVE)` 명시 | **0 = PARK**가 주행 명령과 함께 CAN으로 나감 (현재 `path_tracker`가 이 상태) |
| 2 | `proj_string` 일치 검사 | 조용히 수십~수백 m 틀어짐 |
| 3 | `fix_quality != 4` 게이팅 | Float 상태(오차 30 cm~1 m)로 자율주행 |
| 4 | 종점 정차 상태머신 | 경로 끝에서 안 멈추고 마지막 점 주위 배회 |
| 5 | 미engage 시 `remote_flag = false` | 의도치 않은 액추에이터 체결 |
| 6 | CSV에 `lat/lon` 원본 보존 | 원점 변경 시 경로 전량 폐기 |
| 7 | Gate 3 통과 전 실차 금지 | 검증 안 된 조향 로직이 CAN으로 |
| 8 | Gate 4 통과 전 CAN 연결 금지 | 명령 끊김 시 마지막 명령 무한 유지 |
| 9 | replay는 `--clock` + `use_sim_time` | 항상 LOST 판정되어 검증 불가 |
| 10 | 녹화 원본(`raw/`) 절대 덮어쓰기 금지 | 후처리 파라미터 재조정 불가 |

---

## 13. 알려진 리스크

| 리스크 | 영향 | 대응 |
|---|---|---|
| `steering_ratio=15.0`이 미실측 값 | 조향량이 비례해서 틀어짐 | Phase 5 ①에서 실측 |
| HDT 장착 정렬 편의 | `e_ss = L_d·ψ_b` — 1°면 lookahead 6 m에서 10.5 cm 상수 오프셋 | Phase 5 ③ `heading_offset_deg` 튜닝 |
| `ProbeVehicleData.velocity`가 uint8 km/h | 분해능 0.28 m/s → 저속 속도제어 거칢 | 실주행 후 판단 (PL-3) |
| 노면 캔트/조향 데드밴드 | Pure Pursuit은 P제어라 정상상태 편차 잔존 (5~20 cm) | `cte_ki` 활성화 검토 |
| arming 시퀀스 부재 | 자율 전환 순간 즉시 액추에이터 체결 | MVP는 간이(정차 조건+슬루제한). 정식은 설계문서 §12-5 |
| ECU의 gear 0 처리 미확인 | 주행 중 P 명령의 실제 거동 불명 | Phase 5 ①에서 `gear_control_status` 관찰 |
