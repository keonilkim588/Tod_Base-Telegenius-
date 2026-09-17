# 맵-차량 위치 매칭 문제 조사/수정 기록 (2026-07-31)

## 배경 (왜 시작했는가)

"차량 위치가 맵에 제대로 표현되지 않는다"는 제보로 조사 시작. 처음에는 오퍼레이터 GUI(`tod_manager`)의 지도 위젯 회전 표시 문제로 추정했으나, 실제로 사용자가 겪는 증상은 **`vehicle.launch`의 회전 값** — 즉 `tod_autonomous` 자율주행 스택에서 GPS로 계산한 차량 위치가 레인렛(Lanelet2) 맵 위에 제대로 투영되지 않는 문제였음.

---

## 1. 조사만 하고 아직 수정 안 한 것 (오퍼레이터 GUI 쪽, 별개 서브시스템)

`tod_manager` (오퍼레이터 Qt5 GUI)의 지도 표시는 `tod_autonomous`(차량 쪽 자율주행)와 **완전히 별개의 코드/데이터 경로**. 오늘은 여기까지는 손대지 않고 진단만 함:

| 파일 | 문제 | 상태 |
|---|---|---|
| `tod_operator/tod_manager/src/common/v2xManagerWindow.cpp:774` | `setVehiclePoseGeo(lat, lon, p.heading)` 호출 시 `p.heading`이 degree인데 `deg2rad()` 변환 없이 그대로 넘김 → 차량 아이콘 회전이 라디안값 취급되어 엉뚱하게 튐 | **미수정** |
| `tod_operator/tod_manager/src/common/MapCanvasGL.cpp:171-192` | proj4(geoReference)가 있는 `.osm`을 열 때 `origin.isDefault`면 `setENUOrigin()`을 호출 안 해서 `lat0/lon0`이 0,0(Null Island)에 고정 | **미수정** |
| `tod_operator/tod_manager/resources/web/map.html:319` | 차량 heading(ENU, 0°=동쪽 반시계) 을 MapLibre `icon-rotate`(0°=북쪽 시계)에 보정 없이 그대로 전달 | **미수정** |

→ **TODO**: 이 세 가지는 오퍼레이터 GUI에서 차량 아이콘 표시가 필요할 때 별도로 처리해야 함.

---

## 2. RTK/GPS 신호 품질 점검 (수정 아님, 진단)

세 번의 실주행 동안 `/Vehicle/kona/interface/fix` 상태를 실시간 모니터링:

- 1차 주행(~24분): GBAS_FIX(RTK 보정) 유지율 **99%**, 완전 신호유실(NO_FIX) 2회(≤1초), SBAS 하락 4회(대부분 1초 이내, 1건 7초)
- 2차/3차 주행: 유사하게 대체로 96~98% 안정적, 간헐적 SBAS/NO_FIX 블립

**결론**: RTK 신호 자체는 짧고 드문 순간만 흔들릴 뿐 전반적으로 안정적 → 아래에서 발견되는 수 미터급 지속적 오차는 GPS 순간 열화만으로는 설명 안 됨 (별도 원인).

**한계**: ROS 표준 `NavSatStatus`는 RTK **Fixed(4)/Float(5)를 구분 못 함** (`nmea_navsat_driver`가 둘 다 `GBAS_FIX=2`로 매핑). Float 비율이 얼마나 섞여있는지는 이번 조사로 알 수 없음.

관련 기록: `rtk_monitoring_report_2026-07-31.md` (1차 주행 상세)

---

## 3. "잔차 6.17m" 주석의 신뢰성 문제 (중요, 검증 과정에서 발견)

`tod_autonomous.launch`에 있던 주석("2026-07-30 GNSS 실주행 3분(3698 fix) 기반 재계산: -4.5 -> -3.3, 평균잔차 6.74m -> 6.17m")을 `git blame`으로 확인한 결과:

- 해당 두 줄은 **"Not Committed Yet"** (미커밋 상태), 타임스탬프도 조사 당일
- git에 남은 원래 커밋값은 `map_rotation_deg default="0.0"` — 주석이 말하는 "-4.5"라는 이전값은 이 저장소에 존재한 적이 없음
- 이 계산을 뒷받침하는 GNSS CSV, 로그, 플롯 등 어떤 근거 파일도 워크스페이스에 없음

→ **이 주석의 스토리(3분 주행, 3698 fix)는 출처 불명이며 검증 불가.** 다만 우연히도 오늘 실측 데이터로 독립적으로 회전각을 다시 구했을 때 **-3.3°가 실제로 최적값 중 하나로 재현됨** (아래 4번 참고) — 숫자 자체는 신뢰 가능하나 그 배경 서술은 신뢰할 수 없음.

---

## 4. 근본 원인 진단: 회전(rotation)만으로는 못 고치는 문제

### 4-1. 코드 구조상 원인
- `map_calibrator.py`: 회전각(θ)만 그리드서치, 평행이동(tx,ty)은 탐색 대상에 없었음
- `localization_node.py`: `map_offset_x/y` 파라미터를 아예 안 받음 (회전만 반영)
- `map_server_node.py`/`goal_manager_node.py`: `map_offset_x/y`는 받아서 반영함 → **세 노드가 서로 다른 좌표 기준을 씀**
- `lane_follower_node.py`: offset 반영된 경로(`/autonomous/lane_path`, `/autonomous/planned_path`)와 offset 미반영된 pose(`/autonomous/pose`)를 **섞어서 Pure Pursuit 조향 입력으로 사용** → offset을 0이 아닌 값으로만 바꿔도 실제 조향이 틀어지는 안전 문제였음 (지금까지는 offset 기본값이 0이라 드러나지 않았을 뿐)

### 4-2. 실측 검증 (오늘 2차 주행, GNSS 26355점 녹화 후 분석)
`map_calibrator.py`(기존, 회전만) 실행 결과:
```
최적 회전각: -3.300°   평균 잔차: 7.395m
```
→ 회전만 조정해도 잔차가 거의 안 줄어드는 게 실측으로 확인됨 (시각화 플롯에서도 회전 전/후 GNSS 트랙이 거의 그대로 맵과 떨어져 있는 게 보임).

---

## 5. 수정 1: `map_calibrator.py`에 ICP(회전+평행이동 동시추정) 추가

**왜**: 두 좌표계의 어긋남은 회전+평행이동의 조합인데, 평행이동을 탐색 안 하면 옵티마이저가 회전각을 억지로 왜곡시켜 평행이동 오차를 부분적으로 흉내내려 함(그래서 -3.3°가 나온 것). 평행이동을 같이 풀어야 진짜 원인이 드러남.

**무엇을 추가했는가**:
- `_kabsch_2d()`: SVD 기반 2D 회전+평행이동 closed-form 해 (Kabsch/Procrustes)
- `_nearest_matches()`: 최근접 대응점 탐색
- `_icp_align()`: 위 둘을 반복(ICP)해서 회전+평행이동을 동시에 정밀 추정
- 1단계(회전 그리드서치, 기존 로직 유지, 초기값 용도)  → 2단계(ICP 정밀보정)로 파이프라인 구성
- `_plot()`에 3번째 패널(회전+평행이동 보정 후) 추가

**결과**:
```
회전각: -0.896°  offset_x: -12.307m  offset_y: +9.811m
평균 잔차: 7.395m -> 4.700m (-36.4%)
```
플롯으로 시각 확인: 회전만 적용한 패널은 보정 전과 거의 동일해 보였고, ICP 적용 패널은 GNSS 트랙이 맵 루프를 거의 그대로 따라감 — 회전이 아니라 평행이동이 진짜 원인이었음을 육안으로도 확인.

---

## 6. 수정 2: `localization_node.py` / `tod_autonomous.launch`에 offset 배관 연결

**왜**: ICP로 좋은 (θ,tx,ty)를 구해도, 그 값을 실제 차량 위치 발행 노드가 받을 수 있는 경로가 없었음.

**무엇을 고쳤는가**:
- `localization_node.py`: `~map_offset_x`, `~map_offset_y` 파라미터 읽어서, 회전 적용 후 `x += offset_x; y += offset_y` (map_calibrator의 ICP와 동일한 `p' = R·p + offset` 순서로 통일)
- `tod_autonomous.launch`: `localization_node` 노드 블록에 `map_offset_x`/`map_offset_y` 파라미터 전달 추가 (이미 있던 launch arg 재사용)

**검증**: 문법 확인(`py_compile`, XML parse) 통과. catkin은 파이썬 스크립트를 devel space에 **소스를 매번 다시 읽어 실행하는 relay**로 배치하고, launch 파일도 `$(find pkg)`가 소스 디렉토리를 직접 참조하므로 **빌드(`catkin_make`) 불필요** — 확인 후 안내함.

---

## 7. 수정 3: launch 기본값을 ICP 결과로 변경 + 실주행 검증

**적용값** (3차 주행 시점):
```
map_rotation_deg: -3.3 -> -0.896
map_offset_x:      0.0 -> -12.307
map_offset_y:      0.0 -> 9.811
```

**실주행 검증(3차)**:
- `rosparam get`/`ps` 로 새 값이 실제 로드되어 실행 중임을 확인 (재시작 누락 아님)
- `/autonomous/pose` vs `/autonomous/lane_path` 최근접점 거리를 직접 계산 → **실측 4.641m**, ICP 예측치(4.700m)와 거의 일치 → **보정 로직 자체는 계산대로 정확히 작동함**을 확인
- 다만 4.6m는 차선 폭보다 훨씬 커서 사용자가 "육안상 증상이 똑같다"고 느낀 것은 정상적인 관찰이었음 (계산이 틀린 게 아니라, 이 정도 개선으로는 눈에 안 보임)

---

## 8. 심화 진단: 오차가 경로 전체에 불균일하게 분포

같은 GNSS 26355점 전체로 구간별(10분할) 잔차 분석:

| 구간 | 평균 | 최대 |
|---|---|---|
| 구간1 | 1.7m | 12.5m |
| 구간4 | 6.5m | **164.5m** (이상치) |
| 구간2,3,7,8,9,10 | 3.7~4.2m | **~47.5m** (여러 구간에서 반복) |
| 구간5,6 | 1.9~2.0m | 12.6~12.7m |

전체 평균 3.587m인데 **중앙값은 1.452m** — 소수의 극단적 이상치(반복되는 ~47m, 단발 164m)가 평균을 크게 끌어올리고 있었음. 균일한 GPS 노이즈였다면 이런 패턴이 안 나옴 → 특정 구간의 GPS 스파이크 / 미매핑 구간 / 맵 국지적 왜곡 중 하나로 추정.

---

## 9. 수정 4: `map_calibrator.py`에 이상치 제외(trimmed ICP) 옵션 추가

**왜**: 평균/Kabsch는 이상치에 매우 민감. 소수의 나쁜 점이 전체 정렬을 나쁜 쪽으로 끌고 갈 수 있음. 이상치를 제외하고 다시 맞추면 "정상 구간"의 진짜 정확도를 볼 수 있음.

**무엇을 추가했는가**:
- `_icp_align()`에 `trim_pct` 파라미터: 매 반복마다 잔차 상위 (100-trim_pct)%를 이상치로 보고 Kabsch 피팅에서 제외
- 최종 반환값에 전체평균/중앙값/이상치제외평균을 모두 포함
- CLI에 `--trim` 옵션 추가

**결과 (trim 75/80/85% 비교, 안정적으로 일관됨)**:

| trim | 회전각 | offset_x | offset_y | 이상치제외 잔차 |
|---|---|---|---|---|
| 75% | -1.519° | -11.314 | +9.352 | 1.865m |
| **80%** | **-1.450°** | **-11.344** | **+9.612** | **2.113m** |
| 85% | -1.370° | -11.490 | +9.897 | 2.411m |

세 trim 레벨의 회전각/offset이 서로 비슷하게 나와서 신뢰할 수 있는 신호로 판단. **80%를 균형점으로 권장.**

→ **아직 launch 기본값에 미적용 (사용자 결정 대기 중)**

---

## TODO (우선순위 순)

1. **[결정 대기]** trim=80% 결과(`-1.450° / -11.344 / +9.612`)를 launch 기본값에 적용할지 결정
2. **[조사 필요]** 이상치(~47m/164m) 발생 위치를 지도에 찍어서 원인 규명 — GPS 스파이크인지, 미매핑 구간(주차장/회차로 등)인지, 맵 자체의 국지적 왜곡인지 확인 후 대응 방법 결정
3. **[조사 필요]** RTK Fixed/Float 구분이 안 되는 문제 — Fixed만 필터링해서 재캘리브레이션하면 남은 오차가 더 줄어드는지 확인 (raw NMEA GGA 필요, 정차 중 tap 권장)
4. **[미착수]** 오퍼레이터 GUI(`tod_manager`) 쪽 3가지 버그 (섹션 1) — heading deg/rad 미변환, MapCanvasGL ENU 원점 미설정, map.html 방위각 미보정
5. **[검토]** `map_calibrator.py`가 점대점 ICP라 도로가 여러 갈래로 겹치는 구간에서 잘못된 대응점에 스냅될 위험 있음 — 결과가 이상하면 초기값(현재 1단계 회전 그리드서치 결과)에 크게 의존하므로 주의

## 오늘 변경된 파일 (전부 미커밋 상태)
- `src/tod_vehicle/tod_autonomous/scripts/map_calibrator.py` (ICP + trimmed ICP 추가)
- `src/tod_vehicle/tod_autonomous/scripts/localization_node.py` (map_offset_x/y 반영)
- `src/tod_vehicle/tod_autonomous/launch/tod_autonomous.launch` (배관 연결 + 기본값 변경)
- `src/tod_vehicle/tod_autonomous/docs/rtk_monitoring_report_2026-07-31.md` (1차 주행 RTK 리포트, 신규)
- `src/tod_vehicle/tod_autonomous/docs/map_matching_fix_2026-07-31.md` (본 문서, 신규)
