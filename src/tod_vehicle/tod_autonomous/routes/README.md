# routes/ — 녹화 waypoint 경로 저장소

```
routes/
└── <site>/                                    부지별로 분리 (기본 ochang)
    ├── raw/<name>_<YYYYmmdd_HHMMSS>_raw.csv   녹화 원본. 절대 수정·삭제 금지
    ├── <name>.csv                             후처리 완성 경로 (주행에 사용)
    └── <name>.yaml                            메타 (proj_string·길이·품질통계·경고)
```

`raw/`가 원본이고 `<name>.csv`는 파생물이다. 후처리 파라미터(`sample_ds`,
`postprocess_mode`, `smooth_window`, `v_target`)를 바꿔 다시 만들려면 원본이
있어야 한다. **원본을 지우면 그 경로는 다시 만들 수 없다.**

## 왜 부지별로 나누나

경로의 `x/y` 는 그 부지의 좌표계 원점(`proj_string`)에 종속된 값이다. 원점이
다른 경로를 로드하면 조용히 수십~수백 m 틀어진다. follower 가 로드 시
`proj_string` 완전 일치를 검사해 거부하지만, 디렉터리를 나눠두면 애초에
다른 부지 경로가 **목록에 뜨지 않아** 그 검사까지 갈 일이 없다.

`launch` 의 `site:=` 인자 하나가 원점 파일(`config/sites/<site>.yaml`)과
이 디렉터리를 함께 고른다. 새 부지 추가는 `config/sites/README.md` 참조.

## 명명 규칙

영문/숫자/`_`/`-` 만, 1~64자. 공백·한글·경로구분자 불가.

```
straight_a        기본
yard_line_01      번호 구분
straight_a_rev    역방향
```

## 녹화 절차

```bash
# 1) 녹화 모드 기동
roslaunch tod_autonomous waypoint_autonomous.launch mode:=record standalone:=true

# 2) 상태 확인 — fixq 가 4(RTK Fixed)인지 먼저 본다
rostopic echo /autonomous/recording_status

# 3) 시작
rostopic pub -1 /autonomous/record_cmd std_msgs/String "data: 'start:straight_a'"

# 4) 주행 — 실제로 자율주행시키고 싶은 정확한 라인을 1~2 m/s 로 부드럽게

# 5) 정지 + 저장 (후처리까지 자동)
rostopic pub -1 /autonomous/record_cmd std_msgs/String "data: 'stop'"

#    버리려면
rostopic pub -1 /autonomous/record_cmd std_msgs/String "data: 'cancel'"
```

### 후처리 재실행 (다시 주행하지 않고)

원본이 `raw/` 에 보존되므로 파라미터만 바꿔 재생성할 수 있다.

```bash
rosparam set /waypoint_recorder_node/postprocess_mode straight
rostopic pub -1 /autonomous/record_cmd std_msgs/String "data: 'rebuild:straight_a,straight_a_st'"
```

### flags 컬럼

CSV 의 `flags` 는 후처리에서 **자동으로** 부여된다.

| 값 | 플래그 | 부여 |
|---|---|---|
| 4 | GOAL | 종점 (자동) |
| 64 | LOW_QUALITY | RTK Fixed 아니었던 구간 (자동) |

수동 이벤트 마킹(정지점·감속·방향지시등)은 소비하는 쪽이 없어 제거했다 —
직선 주행은 좌표 + 속도 프로파일만으로 완결된다. 교차로 일시정지처럼
좌표로 표현할 수 없는 정보가 필요해지면 다시 넣되, 예약 비트값
(1=STOP_POINT 2=SLOW_ZONE 8=CROSSING 16=TURN_LEFT 32=TURN_RIGHT)을 그대로 쓸 것.

## 녹화 요령

- **RTK Fixed(4) 상태에서 시작한다.** 미달이면 recorder가 시작을 거부한다
- 자율주행시키고 싶은 라인을 그대로 밟는다 — 녹화 궤적이 곧 주행 궤적이다
- 차선 변경·정차·후진 없이 한 번에
- 시작 전 5초, 종료 후 5초는 정지 상태를 유지한다 (버퍼 구간)
- 진짜 직선이면 `postprocess_mode:=straight`, 완만한 곡률이 있으면 `smooth`
- rosbag을 동시에 기록해두면 차량 없이 follower를 검증할 수 있다
  (`mvp_implementation_plan.md` §7 참조)

## 저장 후 확인

`stop` 직후 로그에 요약이 나온다.

```
[recorder] ■ 저장 완료: .../routes/straight_a.csv
[recorder]   점 412개 · 거리 205.30 m · 평균간격 0.499 m · 143.2초
[recorder]   fix_quality 분포: {4: 1027}
[recorder]   검증 경고 없음
```

| 확인 | 통과 기준 |
|---|---|
| `fix_quality` 분포 | `4`(Fixed) 비율 ≥ 95%. 미달이면 **재녹화** |
| 거리 | 실제 구간 길이와 ±2% |
| 평균간격 | `sample_ds` ±0.05 m |
| 검증 경고 | 0건 |
| `<name>.yaml`의 `proj_string` | localization 설정과 문자열 완전 일치 |
