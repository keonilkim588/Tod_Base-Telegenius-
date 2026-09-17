# 부지 프로파일 분리 · TOD 제어권 인수인계 — 2026-08-14

두 갈래 작업을 했다. 서로 독립적이다.

| | 주제 | 상태 |
|---|---|---|
| **I** | 좌표계 원점의 부지 종속성 제거 (다른 지역에서 스택을 돌릴 수 있게) | 완료 |
| **II** | TOD 제어권 인수인계 (자율주행 → 원격운전 전환) | 부분 완료 |
| **III** | GNSS 공분산 계측 | **미완 — 방법론 결함 발견 지점에서 중단** |

---

## 0. 재기동·빌드 요약

| 대상 | 필요 조치 |
|---|---|
| `waypoint_*_node.py`, `localization_node.py` | **프로세스 재기동** (catkin 릴레이 스텁이 소스를 직접 exec 하므로 빌드는 불필요) |
| `tod_manager` (C++) | **`catkin_make --pkg tod_manager` + 노드 재기동** ← 이번 세션에서 수행함 |
| 경로 파일 | `routes/` → `routes/ochang/` 로 **이동됨**. 기존 경로 3개는 그대로 로드됨(검증 완료) |

> `build/` · `devel/` 이 git 에 추적되고 있어 C++ 빌드로 무관한 파일이 다수 dirty 해졌다. 커밋 시 참고.

---

# I. 부지 프로파일 분리

## I-1. 문제

wp 기반 자율주행 스택을 다른 지역에서 실행하지 못하는 이유는 다섯 가지였다.

1. **경로가 지도가 아니라 실측 녹화물** — follower 는 `routes/<name>.csv` 만 재생한다. 새 지역에는 실행할 대상 자체가 없다
2. **녹화가 RTK Fixed 없이는 시작조차 안 됨** — recorder 가 `fix_quality != 4` 면 거부. RTCM 은 수신기 내부 링크라 Jetson 에서 볼 수 없으므로 이동 전 커버리지 확인이 필수
3. **좌표계 원점이 오창 좌표로 하드코딩** — 6개 파일 12곳
4. 파라미터가 현 부지 코스 형상에 맞춰 실측 튜닝됨
5. (레인렛 스택은 별개 — waypoint 스택은 lanelet2 맵을 쓰지 않는다)

이 중 **코드로 해결 가능한 것은 3번 하나**다. 이번에 그것을 처리했다.

### 좌표계 원점이란

GPS 의 위경도는 각도라 미터 계산을 할 수 없다. `+proj=tmerc` 로 로컬 평면에 투영하는데, `lat_0`/`lon_0` 가 그 평면의 (0, 0) 이다.

- **원점의 절대 정확도는 무관하다.** 틀려도 전 좌표가 평행이동할 뿐이라 추종 기하는 동일하다
- **`lon_0` 만 축척에 영향**을 준다 (`k=1`). 오차율 ≈ `E²/2R²` — 10 km 에서 1 km 당 1.2 mm, 100 km 에서 12 cm. `lat_0` 는 y=0 위치만 정한다
- **녹화와 주행이 같은 문자열을 써야 한다.** 어긋나면 증상이 에러가 아니라 조용한 수십~수백 m 오프셋

## I-2. 변경

### 신규

| 파일 | 내용 |
|---|---|
| `config/sites/ochang.yaml` | **원점의 단일 진실 소스.** `proj_string` + 표시용 `origin_lat/lon` |
| `config/sites/README.md` | 새 부지 추가 절차, 원점 선정 기준 3가지, 부지 이동 시 남는 일 |

### 단일 진실 소스화

- `config/waypoint.yaml` 에서 `proj_string` **제거** → 부지 무관 값만 남김
- `launch/waypoint_autonomous.launch` 에 `site:=` 인자 추가 (기본 `ochang`)
  - 4개 노드 모두 `config` **뒤에** `site_file` 로드 (rosparam 은 나중 로드가 이기므로 순서가 뒤집히면 덮인다 — 주석으로 못박음)
  - `route_dir` = `routes/$(arg site)`
- 경로를 `routes/ochang/` 으로 이동. `site:=` 하나가 원점 파일과 경로 디렉터리를 함께 고른다

### Fail-fast (하드코딩 기본값 제거)

`localization_node.py` · `waypoint_recorder_node.py` · `waypoint_follower_node.py` — `proj_string` 이 없으면 `logfatal` + `exit(1)`.

**설정 누락이 조용히 옛 부지 원점으로 대체되는 것이 침묵 오작동 그 자체이기 때문이다.**

> **부수적으로 실제 구멍 하나를 막았다.** follower 의 경로 로드 검사가
> `if self.proj_string and r.proj_string != self.proj_string` 이었다. 즉
> **`proj_string` 이 비면 일치 검사를 통째로 건너뛰었다** — 설정 누락이
> "검사 없이 아무 경로나 로드"로 이어지는 최악의 조합. 이제 빈 값이면 노드가
> 뜨지 않으므로 조건에서 제거했다.

### 방어 4겹

| 겹 | 막는 것 |
|---|---|
| 사이트 파일 1곳에만 정의 | 복붙된 값이 서로 어긋나는 것 |
| 노드 기본값 없음 → 기동 거부 | 설정 누락 시 조용히 옛 원점으로 되돌아가는 것 |
| 경로 로드 시 `proj_string` 완전 일치 검사 | 다른 부지 경로를 실수로 로드하는 것 |
| 패널 설정 탭의 사전 검사 | 로드를 눌러보기 전에 어긋난 경로를 발견하는 것 |

### 부수

- `route_inspect.py` 에 `--site` 추가
- `routes/README.md`, `docs/field_commands.md` 경로 표기 갱신

## I-3. 설정 탭 (패널 3번째 탭)

`waypoint_panel_node.py` 에 추가. **값을 "적용"하지 않는다** — 원점은 노드가 기동 시 한 번 읽어 `Transformer` 를 만들면 끝이라 런타임 변경이 구조적으로 불가능하다.

| 구성 | 내용 |
|---|---|
| 현재 부지 | 이름 · 원점 위경도 · 경로 폴더 · `proj_string` 전문 (선택 복사 가능) |
| 표시값 어긋남 감지 | `origin_lat/lon` 과 `proj_string` 내부 `lat_0/lon_0` 대조 → 다르면 빨간 경고 |
| 경로 일치 검사 | 폴더 전체를 훑어 `✔ 3개 모두 일치` / `✖ 2/2 로드 거부` + 사유별 목록 |
| 부지 전환 | 목록 콤보 + 원점 미리보기 + **재기동 명령 생성** (고르는 것만으로는 안 바뀜을 명시) |
| ＋ 새 부지 | 이름·위경도 입력, `현재 GPS 위치로 채우기`, 저장 시 `config/sites/<name>.yaml` + `routes/<name>/raw/` 생성 |

### 설계상 지킨 것

- **기존 부지 편집 불가.** 원점 변경은 그 부지 경로 전체를 무효로 만드는 일이라 화면에서 두 번 클릭으로 되면 안 된다
- **`proj_string` 과 표시값을 같은 입력에서 포맷.** 손으로 두 번 적는 구조면 언젠가 어긋난다 — 템플릿 하나에서 `{lat}` 을 두 번 쓰는 식으로 구조적으로 막음
- 주행·녹화 중 `＋ 새 부지` 잠금 (콤보는 미리보기라 열어둠)
- 일치 검사는 주기 갱신하지 않음 (디렉터리 전체 YAML 읽기라 ↻ 버튼과 경로 목록 갱신 시에만)

## I-4. 검증

| 항목 | 결과 |
|---|---|
| 기존 경로 3개의 `proj_string` 이 사이트 파일과 완전 일치 | 3/3 |
| launch 해석값 == 사이트 파일 == 경로 YAML (문자열 단위) | 4개 노드 전부 |
| 전체 기동 `mode:=drive route:=VILS_01` | `경로 로드: VILS_01 108점 / 53.10 m` |
| `proj_string` 없이 단독 기동 | 3개 노드 전부 FATAL + exit 1 |
| 없는 site (`site:=nonexistent`) | launch 단계에서 파일 없음 에러 |
| 패널이 만든 사이트 파일로 `roslaunch site:=_tmptest` | 원점·route_dir 정상 해석 |
| 설정 탭 오프스크린 기능 테스트 | **29/29** |
| `waypoint_lib` 셀프테스트 | **59/59** |
| `route_inspect VILS_01` (새 레이아웃) | 정상 |

> 오프스크린 렌더라 **좁은 화면에서의 레이아웃은 검증하지 못했다.** 실차에서 `use_panel:=true` 로 확인 필요.

## I-5. 손대지 않은 것

- `config/autonomous_params.yaml` + `tod_autonomous.launch` — 레인렛 스택. `vehicle.launch` 가 상시 물고 있는 경로라 원점이 그대로다
- `waypoint_lib.py:855` — 셀프테스트 픽스처의 합성 값 (부지 설정 아님)
- `rtk_track_viz.py`, `rtk_survey_analyze.py` — 과거 측정 데이터와 짝이라 값이 바뀌면 안 됨

---

# II. TOD 제어권 인수인계

## II-1. 발단 — E-STOP 후 TOD 가 먹지 않는 문제

**증상:** 주행 중 E-STOP → PARKED 진입 후, 조작자가 Connect·START 를 해도 차가 반응하지 않는다. 오류 표시도 없다.

**원인:** PARKED 진입 시 follower 는 **내부 플래그만** 내렸다.

```python
self._enabled = False      # ← 토픽 발행이 아니다
self._set_state(PARKED)
```

`mode_manager` 의 모드는 오직 `/autonomous/enable` 토픽으로만 바뀌고, 그 토픽을 발행하는 것은 **패널뿐**이었다. 따라서 PARKED 이후에도 `_auto_mode=True` 로 남아 `_tod_cb` 가 TOD 명령을 조용히 버렸다.

**실측 (격리 마스터, mode_manager 단독):**

| 단계 | `control_cmd_final` |
|---|---|
| 초기 (enable 미발행) | TOD |
| `enable=true` | AUTO |
| follower 가 PARKED 로 (토픽 변화 없음) | AUTO ← **TOD 차단** |
| 패널 `TOD 복귀` (`enable=false`) | TOD |

## II-2. 수정 — PARKED 안착 후 제어권 반환

`waypoint_follower_node.py` 에 `_release_control()` 추가. PARKED 블록에서 체결 해제 명령을 먼저 내보낸 뒤 `/autonomous/enable=false` 를 **1회** 발행한다.

신규 파라미터: `release_delay_s: 1.0` (`config/waypoint.yaml`)

### 구현 중 발견한 함정 둘

**① PARKED 진입 즉시 넘기면 안 된다.** 넘기는 순간부터 follower 명령은 mode_manager 에서 버려진다. 진입과 동시에 넘기면 **체결 해제 명령(`remote_flag=false`)이 CAN 까지 못 가고**, 마지막으로 전달된 PARKING 명령(`remote_flag=true` + 제동)이 남는다. 조작자가 접속하지 않으면 EPS/ACC 가 물린 채 방치된다. → 해제 명령을 1초(20 Hz × 약 20회) 내보낸 뒤 넘긴다.

**② latch 를 쓰면 안 된다.** latch 하면 나중에 조작자가 자율주행을 켠 상태에서 mode_manager 가 재기동될 때 낡은 `false` 가 배달되어 **주행 중 TOD 로 전환**된다.

**반복 발행도 안 된다.** PARKED 에 머무는 동안 반복하면 조작자가 `자율주행 실행` 을 눌러도 곧바로 덮어버린다. → `_released` 플래그로 1회만, `_set_state` 에서 리셋.

### 검증 (follower + mode_manager 실기동)

| 항목 | 결과 |
|---|---|
| 반환 **전** AUTO(해제 명령)가 final 에 도달 | `remote_flag=False gear=P ind=3` |
| 반환 전 미발행 | ✔ |
| `enable=false` 정확히 1회 | `[False]` |
| release_delay 만큼 지연 | 1.12 s |
| 마지막 AUTO = 체결 해제 + 깜빡이 | ✔ (함정 ① 방지 확인) |
| 반환 **후** TOD 가 final 에 도달 / AUTO 차단 | ✔ |
| PARKED 유지 중 재발행 없음 | ✔ |
| 재시작 시 PARKED 탈출 → IDLE, `false` 로 덮지 않음 | ✔ |

11/11 통과. 회귀: `waypoint_lib` 59/59, `route_inspect` 정상 (CTE RMS 2.03 cm).

**결과:** E-STOP → PARKED 후 `TOD 복귀` 를 누르지 않아도 Connect·START 가 바로 먹는다.

## II-3. `TOD 복귀` → tod_manager 창 앞으로

제어권은 넘어갔는데 조작 화면이 패널 뒤에 가려져 있으면 안전요원이 그걸 찾느라 시간을 버린다.

```
1. /autonomous/enable = false   → mode_manager 가 TOD 전달 시작
2. /tod/ui/focus_request        → tod_manager 창이 앞으로
```

**순서가 중요하다.** 반대로 하면 조작 화면이 먼저 떠서 손을 대기 시작했는데 명령은 아직 버려지는 구간이 생긴다.

| 파일 | 변경 |
|---|---|
| `waypoint_panel_node.py` | `_on_tod_btn()` 분리 + `/tod/ui/focus_request` (`std_msgs/String`, 사유 포함) 발행 |
| `v2xManagerWindow.h/.cpp` | `bring_to_front(QString reason)` 슬롯 |
| `Manager.h/.cpp` | 구독자 + `signal_focus_request` 시그널 + 연결 |

**스레드 경계를 반드시 거쳐야 한다.** `ManagerNode.cpp` 가 `ros::AsyncSpinner spinner(2)` 를 쓰므로 ROS 콜백이 Qt 스레드가 아닌 별도 스레드에서 돈다. 기존 `signal_probe_vehicle_data` 등과 같은 패턴으로 시그널(큐 연결)을 거쳐 슬롯으로 넘긴다.

### 창 올리기 3단계 (실기에서 안 올라온다는 보고를 받고 보강)

1. `showNormal` + `raise` + `activateWindow` + **`QWindow::requestActivate()`**
2. 250 ms 뒤 확인해서 여전히 안 올라왔으면 → 작업표시줄 알림 `QApplication::alert`
3. `focus_force_on_top` 파라미터가 켜져 있으면 → 항상-위 힌트를 0.5 초 켰다 끔

**3단계를 기본값으로 두지 않은 이유:** 윈도우 플래그를 바꾸면 네이티브 윈도우가 재생성되는데 이 창에 `QWebEngineView`(지도)가 들어 있어 재초기화 부작용 가능성이 있다.

```bash
rosparam set /tod_manager_node/focus_force_on_top true
```

### 진단 절차 (안 올라올 때)

```bash
rostopic info /tod/ui/focus_request   # Subscribers 에 /tod_manager_node 가 있나 → 없으면 tod_manager 가 옛 바이너리
rostopic echo /tod/ui/focus_request   # 버튼 누를 때 메시지가 뜨나 → 안 뜨면 패널이 옛 코드
```

둘 다 정상인데 안 오면 → 로그에 `[tod_manager] 창 앞으로 요청 수신` 이 찍히는지 확인. 찍히는데 창이 안 오면 창 관리자가 거절한 것(포커스 탈취 방지).

**미검증:** 오프스크린 Qt 가 이 Jetson 에서 GPU 초기화에 실패(`NvRmMemInit failed`, QWebEngineView)해 헤드리스로 띄울 수 없다. 실기 확인 필요.

## II-4. 제어권 게이트 — `자율주행 실행` 버튼

### 발단

사용자 관측: "`TOD 복귀` 를 누르면 자율주행 버튼이 비활성화된다. 그런데 경로 로드 후 다시 누르면 활성화되어 있다 — 버그인가?"

### 진단: 버그가 아니라 **설계 공백**. 그리고 관측 자체에 오해가 있었다

`TOD 복귀` 는 자율주행 버튼을 **잠그지 않는다.** 버튼을 막는 사유는 넷뿐이었다.

```python
if self.recording:        r_auto.append('녹화 중')
if not self.route_loaded: r_auto.append('경로 미로드')
if not rtk_ok:            r_auto.append(rtk_txt)
if self.engage_block:     r_auto.append(self.engage_block)
```

- 첫 관측 — 경로 미로드 상태였을 뿐. TOD 복귀와 무관
- 둘째 관측 — 경로를 올리니 그 사유가 사라져 활성화

`engage_block` 이 안 걸리는 것도 의도된 것이다 (`waypoint_follower_node.py`: `_enabled=False` 일 때는 빈 문자열을 낸다 — 안 그러면 "enable 을 켜는 버튼이 enable=false 라서 잠기는" 순환).

**즉 인터락에 "제어권이 TOD 에 있다"는 개념이 아예 없었다.** 조작자가 원격 주행 중에도 차량 옆 안전요원이 아무 합의 없이 제어권을 가져올 수 있었다. `TOD 복귀가 버튼을 잠근다`고 믿고 있던 것이 더 위험했다 — 인터락이 지켜주지 않는데 지켜준다고 믿게 되므로.

### 적용 (정책 A — 조작자가 잡고 있으면 차단)

`waypoint_panel_node.py` 에 `_tod_holding()` 추가. 두 신호를 **OR** 로 본다.

| 신호 | 뜻 | 잡아내는 상황 |
|---|---|---|
| 신선한(≤ 1 s) TOD 명령 + `remote_flag=true` | 조작자의 **의도** | 정상적인 원격 주행 중 |
| `vehicle_mode_status == 2` | EPS·ACC 체결이라는 **물리적 사실** | **링크가 끊겼는데 차는 물려 있는 경우** |

OR 로 묶은 이유: 잘못 막으면 불편할 뿐이지만, 잘못 열면 주행 중 제어권을 뺏는다. 두 번째 신호가 특히 중요한데, 통신이 끊긴 채 차가 체결된 상태가 가장 위험한데 첫 신호만으로는 "조작자가 손 뗌"으로 보인다.

신선도 판정이 성립하는 근거: `tod_input_devices/RosInterface.cpp:48` 이 `ros::Rate r(1000)` 로 **무조건** 발행하므로 접속 중이면 명령이 끊임없이 흐른다.

조작자가 조이스틱 remote 버튼을 놓으면 1 초 안에 풀린다. 우회 경로가 이미 있으므로 확인창은 넣지 않았다.

**부수:** launch 에 `tod_cmd_topic` arg 를 만들어 mode_manager 와 패널이 같은 토픽을 보도록 묶었다 — 중재 대상과 판정 대상이 갈라지면 게이트가 무의미해진다.

### 검증 (9/9)

| 케이스 | 결과 |
|---|---|
| 기준 (경로 로드 + RTK Fixed) | 활성 |
| ① TOD 접속만, 미체결 | 허용 |
| ② TOD 체결 | **차단** — "조작자가 차량을 제어 중 (원격 체결됨)" |
| ③ 체결이었으나 명령 1.5 s 끊김 | 허용 |
| ④ 명령 끊김 + 차량 체결 상태 | **차단** — "EPS·ACC" |
| ④-b 체결 풀림 | 허용 |
| ⑤ 자율주행 중 `■ 정지` 버튼 | **항상 활성** (세울 수단을 막지 않음) |
| ⑥ 실제 토픽 경유 배선 / PVD `mode_status` 수신 | 확인 |

> ⑥이 한 번 실패했는데 코드가 아니라 하네스 문제였다 — ROS 콜백 → Qt 슬롯이 큐 연결이라 이벤트 루프를 돌려야 배달된다. `processEvents()` 로 펌프하니 통과. 실제 실행에서는 `exec_()` 가 돌므로 해당 없음.

---

# II-5. 인수인계 설계 논의 (미구현 — 합의된 방향)

## 지금 있는 것 / 없는 것

**있는 것**

- 명령 소스 이원화 (AUTO ↔ TOD 배타 스위치) — `mode_manager_node.py`
- "회복 가능(LOST)" vs "회복 불가(E-STOP)" 구분이 이미 상태머신에 있음
- 차량→조작자 반환 채널 — `tod_msgs/Status` 의 `vehicle_*` 섹션
- 사람 개입의 물리적 관문 — 조이스틱 remote 버튼 → `remote_flag`
- 경로에 이벤트를 심을 예약 비트 — `routes/*.csv` 의 `flags` (128 미사용)

**없는 것**

- **(a) 조작자가 눈이 멀어 있다.** `ProbeVehicleData` 에 자율주행 상태 필드가 없고 `follower_state`·`estop_reason` 을 넘기는 코드도 없다. 차량 패널엔 빨간 E-STOP 과 사유가 뜨는데 오퍼레이터 화면엔 아무것도 안 뜬다
- **(b) 인수인계가 단방향·암묵적.** 조작자가 "내가 잡겠다"고 말할 방법도, 차량이 "받아주세요"라고 요청할 방법도 없다
- **(c) 제어권이 `Bool` 하나.** "요청 중", "인수 대기", "아무도 안 잡음" 을 표현할 수 없다 — 근본 한계
- **(d) 워치독이 없다.** `kona_control_probe` 에도 mode_manager 에도 명령 신선도 검사가 없다. AUTO 에서 follower 가 죽으면 TOD 가 영구 잠기고, TOD 에서 링크가 끊기면 마지막 명령이 유지된다
- **(e) LOST 30초를 못 쓴다.** RTK 가 떨어지면 30 초 기다렸다 E-STOP → PARKED 로 **포기**한다. 그 30 초야말로 TOD 가 존재하는 이유인 구간이다

## 핵심 — 제어권을 상태로 승격

```
        ┌──────────────────────────────────────────┐
        │                                     반납 │
        ▼                                          │
    ┌────────┐  LOST / 종점 접근 / E-STOP 사유  ┌───┴────┐
    │  AUTO  │ ───────────────────────────────▶ │ 인수요청 │
    └────────┘                                  └───┬────┘
        ▲                                           │ 조작자 인수
        │                                    타임아웃 │  (remote_flag)
        │                                           ▼
        │                                       ┌───────┐
        └───────────────────────────────────────│  TOD  │
                                                └───────┘
                        아무도 안 잡음 ──▶ SAFE_STOP → PARKED
```

지금과의 결정적 차이는 **인수요청** 상태다. 여기서 차는 계속 굴러가면서(또는 감속하면서) 조작자를 기다린다.

## 변경 지점

| | 내용 | 파일 |
|---|---|---|
| **A** | mode_manager 를 릴레이 → **중재자(arbiter)**. 권한 상태 + 소스별 신선도 워치독. 출력 `control_cmd_final` + `/tod/authority` | `mode_manager_node.py` (사실상 재작성) |
| **B** | 차량→조작자 상태 전달. `tod_msgs/Status` 의 `vehicle_*` 에 `vehicle_autonomy_state` / `handover_request` / `reason` 추가 | `tod_msgs`, 차량측 `Manager.cpp` |
| **C** | 조작자 UI — 상태 표시 + 경보 + `Take Over` 버튼 | `v2xManagerWindow.cpp` |
| **D** | 조작자→차량 인수 신호. **주석 처리된 `TOD_STATUS_TELEOPERATION` 게이트가 여기서 되살아난다** | `Status`, `command_creator.cpp` |
| **E** | 라스트마일 — 경로 `flags` 에 `128 = HANDOVER` | `waypoint_follower/recorder` |

> ⚠ MQTT 페이로드가 ROS 직렬화(`ControlCmdReceiver.cpp:84`)라 **메시지를 바꾸면 오퍼레이터·차량 양단을 같이 재빌드**해야 한다.

## 권장 진행 순서

| | 내용 | 위험 |
|---|---|---|
| ~~0~~ | ~~PARKED 제어권 반환~~ | 완료 |
| **1** | **관측** — 조작자가 자율주행 상태를 본다 (B+C 표시만) | 제어 로직 무변경. 없음 |
| 2 | **안전** — mode_manager 워치독 | 중 |
| 3 | **인수 프로토콜** — 인수요청 상태 + Take Over | 높음 |
| 4 | **라스트마일** — 경로에 인수 지점 | 중 |

**1단계 권장.** 제어 흐름을 안 건드리면서 현장 체감이 가장 크게 바뀌고, 3단계를 설계하려면 어차피 이 채널이 먼저 있어야 한다.

## 미결 — 진행 전 정해야 할 것

1. **인수요청 중 차는 어떻게 하나?** 계속 자율주행 / 감속하며 서행 / 즉시 정차. 사유별로 다르게 가도 됨
2. **조작자 무응답 타임아웃?** `recover_timeout_s: 30.0` 재사용 여부
3. **TOD → AUTO 반납이 필요한가?** 편도면 설계가 훨씬 단순해짐
4. **인수 관문은 조이스틱 remote 버튼 그대로?** UI Take Over 를 추가로 요구할지

1·3번이 설계를 크게 가른다.

## Connect / START 자동화 검토 결과 — **권하지 않음**

- **START 는 지금 제어 흐름에 아무 영향이 없다.** `Manager::handle_signal_on_start_clicked` 는 상태 필드와 CSV 로깅 시작이 전부이고, 그 상태를 보는 게이트가 `command_creator.cpp:62` 등 **세 곳 모두 주석 처리**되어 있다. 자동화해도 얻는 게 없고 화면만 실제와 어긋난다. 게이트를 되살리면 그때는 "사람이 자리에 없는데 차가 입력을 받는" 상태가 되어 위험하다
- **Connect 는 닭과 달걀이다.** "차량이 E-STOP 하면 자동 접속"은 원리적으로 불가능하다 — 차량 상태를 들으려면 이미 접속돼 있어야 한다. 기동 시 자동 접속 / 끊기면 재접속 형태만 가능하며, E-STOP 과 무관한 별건이다
- **실제로 차를 움직이는 관문은 조이스틱 remote 버튼**이고, 여기는 자동화하면 안 된다

→ 버튼을 대신 눌러주는 것보다 **(a) 조작자가 상황을 아는 것**이 먼저다. 알면 Connect·START 는 두 번의 클릭이다.

---

# III. GNSS 공분산 계측 — **미완**

## III-1. 확인된 사실

**토픽에 공분산은 있다.** `/Vehicle/kona/interface/fix` (`sensor_msgs/NavSatFix`) 의 `position_covariance`.

`straight_a.bag` 2103 메시지 실측 — **전부 같은 값**:

```
cov      = [1.6384e-4, 0, 0,  0, 1.6384e-4, 0,  0, 0, 2.62144e-3]
cov_type = 1  (APPROXIMATED)
```

**측정값이 아니다.** `libnmea_navsat_driver/driver.py:238` 이 이렇게 만든다:

```python
cov[0] = (hdop * lon_std_dev) ** 2      # lon_std_dev = fix quality 별 고정 상수
cov[4] = (hdop * lat_std_dev) ** 2
cov[8] = (2 * hdop * alt_std_dev) ** 2
```

검산: `√1.6384e-4 = 0.0128 = 0.64(HDOP) × 0.02(RTK Fixed 상수)` ✔

## III-2. epe 상수가 우리 수신기에 맞춰진 값이 아니다

`nmea_navsat_driver.launch` 가 `epe_*` 를 안 넘기므로 라이브러리 기본값 그대로.

| fix quality | epe 기본값 | 실제 |
|---|---|---|
| 4 RTK Fixed | 0.02 m | ~2 cm ✔ |
| **5 RTK Float** | **4.0 m** | 30 cm ~ 1 m ✘ |
| 2 DGPS | 0.1 m | 30 cm ~ 1 m ✘ |
| 1 SPS | 4.0 m | ~수 m |

Float 가 Fixed 의 200 배로 잡히고, 품질 순서상 Float 가 DGPS 보다 나은데 값은 반대다.

**수신기 자체 추정치는 안 쓰이고 있다.** libnmea 는 **GST 문장**이 오면 `using_receiver_epe=True` 로 수신기 값을 쓴다(`driver.py:316`). 우리 데이터는 `cov[0] == cov[4]` 로 완전히 동일한데, GST 를 쓰면 보통 lat/lon 표준편차가 다르다 → **GST 미수신**으로 판단된다.

**quality 6(추정)은 테이블에 없어 `fix_type = -1` 로 떨어진다**(`driver.py:204`) → `epe = 1000000`, `cov_type = UNKNOWN`. 서베이 데이터의 **2.8%** 가 이 상태였다.

## III-3. 다운스트림에서 완전히 사라진다

| 단계 | 공분산 |
|---|---|
| `/fix` (NavSatFix) | 있음 (위 근사값) |
| `/autonomous/pose` (PoseStamped) | **없음** — 타입에 필드가 없음 |
| `routes/*.csv`, `raw/*.csv` | 없음 |
| `ProbeVehicleData` | 없음 |

`localization_node.py` 가 `PoseStamped` 로 발행하며 버린다. **제어단은 공분산을 전혀 보지 않는다.**

## III-4. CSV 기록 여부

`docs/data/*.csv` 4개 전부 동일한 12 컬럼이며 **공분산 컬럼 없음**:

```
wall, utc, q, sats, hdop, alt, age, baseid, lat, lon, hdg, sog
```

다만 `rtk_survey_ros.py:55` 가 `/fix` 를 `NavSatFix` 로 구독하므로 **공분산이 콜백까지 들어오는데 안 적고 있을 뿐**이다. (`rtk_survey_serial.py` 는 NMEA 직접 파싱이라 공분산 개념 자체가 없다.)

단, 지금 값은 `(HDOP × 상수)²` 라 기록해봐야 **기존 `hdop` 컬럼의 제곱에 상수를 곱한 값**이고 새 정보가 사실상 0이다.

## III-5. 계산 시도 결과 — **신뢰할 수 없음**

전체 4개 CSV, 65,635 샘플로 계산했다.

### A. 드라이버 모델값 (`/fix` 가 실제로 내보내는 값)

| 품질 | n | 비율 | HDOP 평균 | epe | σ_h [m] | cov_h [m²] |
|---|---:|---:|---:|---:|---:|---:|
| DGPS | 9,961 | 15.2% | 1.227 | 0.100 | 0.1227 | 4.702e-02 |
| RTK Fixed | 42,811 | 65.2% | 0.629 | 0.020 | 0.0126 | 1.597e-04 |
| RTK Float | 11,004 | 16.8% | 0.748 | 4.000 | 2.9923 | 1.399e+01 |
| 추정(6) | 1,859 | 2.8% | 99.99 | — | (UNKNOWN 처리) | — |

이 표는 신뢰할 수 있다 — 단순한 결정론적 계산이므로.

### B. 실측 표본 공분산 — ⚠ **결과를 쓰면 안 됨**

정차 구간 5개(sog ≤ 0.2 m/s, ≥ 20 s), 잔차 10,083 샘플로 계산한 결과:

| 품질 | n | σ_E [m] | σ_N [m] | σ_U [m] | DRMS | CEP95 |
|---|---:|---:|---:|---:|---:|---:|
| DGPS | 1,256 | 0.0032 | 0.0003 | 0.0006 | 0.0032 | 0.0094 |
| RTK Fixed | 8,387 | 0.0007 | 0.0021 | 0.0028 | 0.0022 | 0.0046 |
| RTK Float | 440 | 0.0909 | 0.0053 | 0.0166 | 0.0910 | 0.1461 |

**DGPS σ 가 3 mm 로 나왔다. 물리적으로 불가능하다** (DGPS 는 30 cm~1 m 급).

### 결함 원인 (분석까지만 하고 중단)

각 정차 구간의 **공통 평균**을 빼고 품질별로 잔차를 나눴다. 그런데 DGPS·Float 는 대부분 Fixed 구간 중간에 **짧은 버스트**로만 나타난다. 그러면 그 품질의 샘플들은 시간적으로 뭉쳐 있어 **내부 산포는 작지만 참값에서 크게 치우쳐(bias) 있다.** 산포만 재고 치우침을 안 쟀으니 오차가 통째로 누락됐다.

**필요한 보정:** 구간 내 **Fixed 샘플의 평균을 기준(truth)** 으로 잡고, 품질별로 **평균 오프셋(bias) + 산포**를 함께 내야 한다. 오차는 `√(bias² + σ²)`.

## III-6. 남은 선택지

| | 방법 | 비고 |
|---|---|---|
| ① | **수신기 GST 출력 켜기** | 코드 변경 0줄. libnmea 가 자동으로 수신기 추정치를 쓴다. **주행 중 계측이면 사실상 유일한 길** (주행 중엔 참값을 모르므로 통계적 실측이 불가능) |
| ② | **정차 서베이로 표본 공분산 실측** | 기존 CSV 로 가능하나 **III-5 의 bias 보정 필수** |
| ③ | **`~epe_quality4/5/2` 를 실측값으로 교체** | ②의 결과를 반영. 근사라는 성격은 그대로지만 숫자는 맞아진다 |

②로 값을 구해 ③에 넣는 조합이 현실적이고, ①이 가능한지는 수신기 설정을 봐야 한다.

---

# 부록: 파일별 변경 요약

## 신규

```
config/sites/ochang.yaml
config/sites/README.md
docs/site_profile_and_tod_handover_2026-08-14.md   (이 문서)
routes/ochang/                                      (기존 routes/ 내용 이동)
```

## 수정

| 파일 | 변경 |
|---|---|
| `config/waypoint.yaml` | `proj_string` 제거, `release_delay_s` 추가 |
| `launch/waypoint_autonomous.launch` | `site` / `site_file` / `tod_cmd_topic` arg, 4개 노드에 `site_file` 로드, 패널에 `fix_topic`·`tod_cmd_topic` |
| `scripts/localization_node.py` | `proj_string` fail-fast |
| `scripts/waypoint_recorder_node.py` | `proj_string` fail-fast |
| `scripts/waypoint_follower_node.py` | `proj_string` fail-fast + 검사 건너뛰기 구멍 제거, `_release_control()`, `release_delay_s`, `_released` |
| `scripts/waypoint_panel_node.py` | 설정 탭 + `SiteCreateDialog`, `_on_tod_btn()` + focus 발행, `_tod_holding()` 게이트 |
| `scripts/route_inspect.py` | `--site` 옵션 |
| `routes/README.md`, `docs/field_commands.md` | 경로 표기 갱신 |
| `tod_manager/include/tod_manager/Manager.h` | 구독자 · 시그널 · 콜백 선언, `std_msgs/String` include |
| `tod_manager/src/Manager.cpp` | `/tod/ui/focus_request` 구독, 시그널 연결, `callback_ui_focus` |
| `tod_manager/include/tod_manager/v2xManagerWindow.h` | `bring_to_front` 슬롯 |
| `tod_manager/src/common/v2xManagerWindow.cpp` | `bring_to_front` 3단계 구현, `QWindow` include |

## 손대지 않음

`config/autonomous_params.yaml`, `launch/tod_autonomous.launch` (레인렛 스택),
`waypoint_lib.py` 셀프테스트 픽스처, `rtk_track_viz.py`, `rtk_survey_analyze.py`
