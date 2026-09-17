# 현장 명령어 정리 — Waypoint 녹화

Phase 1 완료 시점 기준. follower(Phase 3) 미구현이므로 **`mode:=record` 만 사용 가능**.

---

## 0. 사전 확인 (기동 전)

```bash
# GPS 포트 확인
ls -l /dev/ttyUSB0

# 워크스페이스 환경
source /opt/ros/noetic/setup.bash
source ~/tod_kona_ws/devel/setup.bash
```

---

## 1. 기동

```bash
# ── 차량 통합 실행 중이 아닐 때 (GPS 드라이버 동반) ──
roslaunch tod_autonomous waypoint_autonomous.launch mode:=record standalone:=true

# ── vehicle.launch 가 이미 떠 있을 때 (GPS 중복 기동 방지) ──
roslaunch tod_autonomous waypoint_autonomous.launch mode:=record

# ── RViz 같이 띄우기 ──
roslaunch tod_autonomous waypoint_autonomous.launch mode:=record standalone:=true use_rviz:=true
```

`standalone:=true` 는 GPS 드라이버만 띄운다. CAN 은 건드리지 않는다.

`site:=<이름>` 은 부지 프로파일을 고른다 (기본 `ochang`). 좌표계 원점
(`config/sites/<site>.yaml`)과 경로 디렉터리(`routes/<site>/`)가 함께 바뀐다.
**오창에서는 생략해도 된다.** 다른 부지로 옮길 때만 쓴다 →
`config/sites/README.md`

---

## 2. 상태 확인 (별도 터미널)

```bash
# ★ 녹화 시작 전 반드시 fixq 가 4 인지 확인
rostopic echo /autonomous/recording_status

# 원시 GPS 확인
rostopic hz  /Vehicle/kona/interface/fix          # 20 Hz 기대
rostopic echo /Vehicle/kona/interface/fix_quality  # 4 = RTK Fixed
rostopic echo -n1 /Vehicle/kona/interface/heading  # HDT 수신 확인

# 노드/토픽 목록
rosnode list
rostopic list | grep autonomous
```

**status JSON 필드**

```json
{"state":"RECORDING","name":"straight_a","n":287,"dist":143.6,
 "fixq":4,"low_q":0,"marks":1,"elapsed":103.2,"fix_age":0.05,"msg":""}
```

| 필드 | 의미 | 정상 |
|---|---|---|
| `state` | IDLE / RECORDING | |
| `n` | 기록된 점 개수 | 증가 중 |
| `dist` | 누적 거리 [m] | 증가 중 |
| `fixq` | 현재 RTK 품질 | **4** |
| `low_q` | Fixed 아니었던 점 수 | **0** |
| `fix_age` | GPS 최종 수신 경과 [s] | < 0.2 |
| `msg` | 마지막 결과/오류 | |

---

## 3. 녹화

```bash
# 시작
rostopic pub -1 /autonomous/record_cmd std_msgs/String "data: 'start:straight_a'"

#   … 주행 …

# 정지 + 저장 (후처리 자동)
rostopic pub -1 /autonomous/record_cmd std_msgs/String "data: 'stop'"

# 모드를 지정해서 정지
rostopic pub -1 /autonomous/record_cmd std_msgs/String "data: 'stop:straight'"

# 버리기
rostopic pub -1 /autonomous/record_cmd std_msgs/String "data: 'cancel'"
```

### flags 컬럼

후처리에서 자동 부여된다: `4`=GOAL(종점), `64`=LOW_QUALITY(RTK 저하 구간).
수동 이벤트 마킹은 소비하는 쪽이 없어 제거했다 (`routes/README.md` 참조).

### 시작이 거부되는 경우

| 로그 | 원인 |
|---|---|
| `GPS 수신 없음` | 드라이버 미기동 / 케이블 |
| `RTK 품질 미달: fix_quality=5` | Float 상태 — 기지국·차폐 확인 후 대기 |
| `같은 이름의 경로가 이미 있음` | 다른 이름 쓰거나 `overwrite:=true` 로 기동 |
| `경로 이름이 올바르지 않음` | 영문/숫자/`_`/`-` 만, 1~64자 |

---

## 4. 실차 녹화 (Phase 2) — rosbag 동시 기록

```bash
rosbag record -O straight_a.bag \
  /Vehicle/kona/interface/fix \
  /Vehicle/kona/interface/heading \
  /Vehicle/kona/interface/fix_quality \
  /Vehicle/kona/interface/probe_vehicle_data
```

이 bag 이 Phase 3 자기재생 검증의 핵심 자산이다.
`probe_vehicle_data` 를 빼면 replay 시 속도가 0 으로 고정되어 검증이 반쪽이 된다.

**순서**: rosbag 시작 → `start:` → 주행 → `stop` → rosbag `Ctrl+C`

---

## 5. 후처리 재실행 (rebuild) — 다시 주행하지 않고 비교

원본(`routes/<site>/raw/`)이 보존되므로 파라미터만 바꿔 재생성할 수 있다.

```bash
# 현재 파라미터 확인
rosparam get /waypoint_recorder_node/postprocess_mode
rosparam get /waypoint_recorder_node/smooth_window
rosparam get /waypoint_recorder_node/sample_ds

# 직선투영으로 재생성 → straight_a_st.csv
rosparam set /waypoint_recorder_node/postprocess_mode straight
rostopic pub -1 /autonomous/record_cmd std_msgs/String "data: 'rebuild:straight_a,straight_a_st'"

# 평활 강하게 → straight_a_w21.csv
rosparam set /waypoint_recorder_node/postprocess_mode smooth
rosparam set /waypoint_recorder_node/smooth_window 21
rostopic pub -1 /autonomous/record_cmd std_msgs/String "data: 'rebuild:straight_a,straight_a_w21'"

# 간격 넓게 → straight_a_ds1.csv
rosparam set /waypoint_recorder_node/sample_ds 1.0
rostopic pub -1 /autonomous/record_cmd std_msgs/String "data: 'rebuild:straight_a,straight_a_ds1'"

# 같은 이름으로 덮어쓰기 (출력 이름 생략)
rostopic pub -1 /autonomous/record_cmd std_msgs/String "data: 'rebuild:straight_a'"
```

`rebuild:<원본>[,<출력>]` — 원본은 `routes/<site>/raw/<원본>_*_raw.csv` 중 **가장 최근** 파일을 쓴다.
녹화 중에는 거부된다.

---

## 6. 결과 확인

```bash
cd ~/tod_kona_ws/src/tod_vehicle/tod_autonomous/routes
ls -l
cat straight_a.yaml
head -3 straight_a.csv
tail -3 straight_a.csv
```

**YAML 점검 항목**

```yaml
proj_string: "+proj=tmerc +lat_0=36.7293749 ..."   ← config 와 문자열 완전 일치
n_points: 412
length_m: 205.30
mean_ds_m: 0.5
fix_quality_stats: {4: 1027}                       ← 4 만 있어야 이상적
postprocess_mode: smooth
warnings: []                                       ← ★ 비어 있어야 통과
```

**빠른 비교 스크립트**

```bash
python3 - <<'EOF'
import glob, yaml
for f in sorted(glob.glob('*.yaml')):
    m = yaml.safe_load(open(f))
    print('%-24s mode=%-9s ds=%-4s n=%-5s len=%7.2f  warn=%s' % (
        f, m['postprocess_mode'], m['sample_ds'],
        m['n_points'], m['length_m'], m['warnings'] or 'none'))
EOF
```

**경고 판정**

| 경고 | 원인 | 조치 |
|---|---|---|
| `간격 불균일` | GPS 끊김 구간 | 재녹화 |
| `yaw 불연속 (최대 N°)` | GPS 점프 또는 실제 급회전 | raw CSV 해당 구간 확인 |
| `저품질 X%` | Float/DGPS 구간 | 재녹화. 기지국·차폐 확인 |
| `종점 v_target ≠ 0` | 속도 프로파일 버그 | 코드 문제 — 보고 |
| `proj_string 이 비어 있음` | YAML 누락 | 저장 실패 — 로그 확인 |

---

## 7. RViz

```bash
rviz -d ~/tod_kona_ws/src/tod_vehicle/tod_autonomous/rviz/waypoint.rviz
```

| Display | 토픽 | 내용 |
|---|---|---|
| RecordTrack | `/autonomous/record_vis` | 녹화 중 실시간 궤적 (주황) |
| VehicleHeading | `/autonomous/pose_marker` | 차량 위치·방향 (초록 화살표) |
| TF | — | map → base_footprint |

Fixed Frame 은 `map`.

---

## 8. 문제 대응

```bash
# 노드가 안 뜰 때
rosnode list
rostopic list | grep kona
roscore &                       # 마스터 미기동 시

# GPS 원시 확인 (드라이버 없이 직접)
sudo chmod 666 /dev/ttyUSB0     # 권한 문제 시
python3 -c "
import serial
s=serial.Serial('/dev/ttyUSB0',115200,timeout=2)
for _ in range(20): print(s.readline().decode('ascii','replace').strip())
"

# 파라미터 전체 덤프
rosparam get /waypoint_recorder_node

# 로그
tail -f ~/.ros/log/latest/waypoint_recorder_node-*.log
```

---

## 9. Phase 5 ① — 정차 실차 벤치 테스트

★ **워치독(Phase 4)이 미구현이다.** `rostopic pub` 으로 직접 명령하지 말 것 —
`Ctrl+C` 로 끊으면 마지막 명령이 50 Hz 로 CAN 에 무한 유지된다.
반드시 `bench_stationary_test.py` 를 쓴다 (어떤 경로로 종료되든 자동 해제).

### 전제조건

| | |
|---|---|
| 차량 | 시동 ON, **기어 P**, 주차 브레이크 |
| 주변 | 바퀴 주변 인원·장애물 없음 (EPS 가 살아있으면 정차 중에도 조향이 돈다) |
| 인원 | 안전요원 운전석 착석, 시동 차단 가능 |
| ROS | **`vehicle.launch` 를 내려둘 것** — `control_cmd_final` 발행자 중복 방지 |

```bash
rosnode list | grep -E "mode_manager|path_tracker"   # 나오면 vehicle.launch 종료
```

### 기동

```bash
source /opt/ros/noetic/setup.bash && source ~/tod_kona_ws/devel/setup.bash
roslaunch tod_autonomous bench_stationary.launch
```

`kona_can_bridge` + `kona_control_probe` 만 띄운다. mode_manager·follower·
스트리밍·YOLO 는 일부러 제외한다.

### 순서 — 반드시 이 순서로

```bash
# ① 관찰만 (명령 송신 없음) — 차량 전원·CAN·초기 상태 확인
rosrun tod_autonomous bench_stationary_test.py --mode report

# ② 조향 추종 — 바퀴가 실제로 돈다
rosrun tod_autonomous bench_stationary_test.py --mode steer

# ③ 핸들 개입(override) — 유일한 즉시 개입 수단인지 확인
rosrun tod_autonomous bench_stationary_test.py --mode override

# ④ 기어 D 명령 — ★ 브레이크 밟은 상태로
rosrun tod_autonomous bench_stationary_test.py --mode gear

# ⑤ 워치독 부재 시연 (선택) — 명령 끊어도 조향 유지됨을 눈으로 확인
rosrun tod_autonomous bench_stationary_test.py --mode hold
```

옵션: `--dwell 3.0` 단계별 유지시간, `--max-steer 90` 조향 상한,
`--override-angle 45`

### 자동 중단 조건

스크립트가 스스로 해제하고 종료한다.

| 조건 | 의미 |
|---|---|
| `vehicle_speed > 0` | 차량이 움직임 — 즉시 해제 |
| `override_status == 1` | 운전자 핸들 개입 |
| `acc_err`/`acc_veh_err`/`acc_user_can_err` | ACC 고장 플래그 |
| CAN 리포트 미수신 | 전원/배선 |

### 확인할 것

| # | 항목 | 통과 기준 |
|---|---|---|
| 1 | 리포트 갱신 | `steer_report`/`acc_report` 수신 |
| 2 | 초기 상태 | `eps_en=0`, `acc_en=0`, gear P, 고장 플래그 0 |
| 3 | 명령 시 체결 | `eps_en=1`, `acc_en=1` 로 전환 |
| 4 | 조향 추종 | 명령 대비 실측 오차·데드밴드 (스크립트가 표로 출력) |
| 5 | **조향 부호** | `+` 명령에 좌회전인지 **육안 확인** |
| 6 | **override** | 핸들 잡으면 `override_status=1`, `eps_en=0` |
| 7 | **기어 D** | `gear_current` 가 5 로 바뀌는가 |
| 8 | 해제 | 종료 후 `eps_en=0`, `acc_en=0` |

> **`steering_ratio`(15.0 가정)는 CAN 만으로 측정할 수 없다.** `SteerReport.steering_angle`
> 은 조향휠 각이라 로드휠 각을 알 수 없기 때문이다. 각도기/턴플레이트로 실측하거나,
> Phase 5 ② 에서 정상선회 반경 R 을 GNSS 로 재서 `delta = atan(L/R)` 로 역산한다.

### ⑦ 기어 결과에 따른 분기

| 결과 | 의미 |
|---|---|
| `gear_current` 가 5 로 바뀜 | follower 의 `shift.data=5` 가 유효. **기존 `path_tracker` 의 `shift=0`(PARK) 은 실제 위험이었음** |
| 안 바뀜 | 기어는 수동 변속 전제. 동시에 `shift.data=0` 이 주행 중 나가도 무해하다는 뜻 |

### ⑥ override 결과에 따른 분기

| 결과 | 의미 |
|---|---|
| `override_status=1`, `eps_en=0` | 안전요원 핸들 개입이 유효한 즉시 개입 수단. Phase 5 ② 진행 가능 |
| 반응 없음 | **핸들 개입으로 못 뗀다.** 워치독 없이 자율주행하는 것은 권장하지 않음 — 브레이크·시동 차단 등 다른 수단을 먼저 확보할 것 |

---

## 10. 참고 — 아직 안 되는 것

| | 이유 |
|---|---|
| `mode:=drive` | `waypoint_follower_node.py` 미구현 (Phase 3) |
| `mode:=replay` | 동일 |
| 자율주행 | 동일 |
| CAN 명령 송출 | 동일. Phase 4 워치독 통과 전까지 금지 |

`mode:=record` 는 CAN 에 아무것도 내보내지 않으므로 차량이 움직일 수 없다.
