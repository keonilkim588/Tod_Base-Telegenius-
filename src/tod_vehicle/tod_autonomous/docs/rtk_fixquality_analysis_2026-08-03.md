# RTK Fixed/Float 구분 및 맵 잔차 상관 분석 (2026-08-03)

## 목적

이전 세션(2026-07-31)에서 발견한 맵-차량 위치 불일치 잔차 중 일부 구간에서 47m/164m급 이상치가 나타난 원인이 **RTK Fixed/Float 저하 때문인지** 확인. 기존 `nmea_navsat_driver`는 GGA fix quality(4=Fixed, 5=Float)를 둘 다 `NavSatStatus.GBAS_FIX(2)`로 뭉뚱그려 발행해서 구분이 불가능했음.

## 작업 내용

1. `nmea_serial_driver`(표준 ROS 패키지)를 상속한 `nmea_fix_quality_driver.py`를 `tod_vehicle_bridge`에 신규 작성 — 기존 `/fix`,`/vel`,`/heading` 등 발행 동작은 완전히 동일하게 유지하면서, GGA raw fix quality를 `/fix_quality`(std_msgs/UInt8)로 추가 발행하도록 함.
2. `catkin_install_python()`으로 CMakeLists.txt 등록, `catkin_make --pkg tod_vehicle_bridge`로 빌드.
3. `nmea_navsat_driver.launch`의 노드를 이 스크립트로 교체 (노드 이름 동일 유지, 파라미터 동일 유지 → 배관/네임스페이스 영향 없음).
4. 정차 상태에서 1차 검증: `/fix`가 기존과 동일하게 나오는지, `/fix_quality`가 정상 발행되는지 확인 (`data: 4` = RTK Fixed 확인됨).
5. 약 9.1분 실주행 동안 `/fix` + `/fix_quality`를 시각 동기화해서 CSV로 동시 녹화 (`gnss_fixq_recorder.py`, NavSatFix 콜백마다 최근 수신된 fix_quality를 붙여서 기록).
6. 녹화 데이터(10,945점)를 `map_calibrator.py`가 구한 최신 보정값(회전 -1.450°, offset -11.344/+9.612, 2026-07-31 trim=80% 결과)으로 좌표 변환 후, 레인렛 맵 중심선까지 최근접 거리(잔차)를 계산하고 `fix_quality`별로 통계 분석.

## 결과 1: fix_quality 분포

| 상태 | 개수 | 비율 |
|---|---|---|
| RTK-Fixed | 9,878 | **90.25%** |
| RTK-Float | 746 | 6.82% |
| DGPS | 176 | 1.61% |
| estimated(추정/NO_FIX급) | 144 | 1.32% |

기존 `NavSatStatus.status` 분포(2=97.10%, 1=1.59%, -1=1.31%)와 대조하면 `GBAS_FIX(2)` = `RTK-Fixed(90.25%) + RTK-Float(6.82%) ≈ 97.07%`로 거의 정확히 일치 — **새 드라이버의 fix_quality 값이 정확하고 신뢰할 수 있음을 교차검증함.**

즉, 이번 주행에서 GPS 자체는 **90%가 cm급 RTK Fixed**로 상당히 양호했음.

## 결과 2: fix_quality별 맵 잔차 (핵심 발견)

| quality | n | 비율 | 평균잔차 | 중앙값 | **최대잔차** |
|---|---|---|---|---|---|
| DGPS | 176 | 1.61% | 3.515m | 3.050m | 11.545m |
| **RTK-Fixed** | 9,878 | 90.25% | 2.754m | 1.888m | **47.355m** |
| RTK-Float | 746 | 6.82% | 2.928m | 2.370m | 7.946m |
| estimated | 144 | 1.32% | 2.066m | 1.892m | 4.613m |

**놀랍게도 RTK-Float보다 RTK-Fixed 쪽에서 훨씬 큰 최대 오차(47m)가 나왔고, 중앙값 기준으로는 Fixed/Float 차이가 거의 없습니다(1.9m vs 2.4m).**

## 결과 3: 이상치 상세 위치 (결정적 증거)

잔차 10m 초과 지점 총 288개(전체의 2.6%)를 시간순으로 묶으면 **연속된 7개 구간**으로 나뉘고, 그 중 가장 심각한 구간:

```
idx[4120:4269]  t=206.0s~213.4s (약 7.4초간 지속)  최대잔차 47.36m
전 구간 quality = RTK-Fixed (예외 없음)
위치: 위도 36.7288536~36.7288967, 경도 127.4434718~127.4435280 부근
```

이 구간의 좌표를 순서대로 보면 위도/경도가 **부드럽게, 일정한 방향으로 연속 변화**합니다(GPS 튐 특유의 들쭉날쭉한 점프가 아님) — 즉 **차량이 실제로 그 경로를 매끄럽게 주행했는데, 그 위치가 레인렛 맵에서 44~47m나 떨어진 곳으로 계산되는 것**입니다. 나머지 6개 구간(12~18m대)도 전부 RTK-Fixed 상태에서 발생했습니다.

## 결론

**"RTK Fixed/Float 구분" 가설은 기각됩니다.** GPS 품질 저하(Float)는 이번 주행에서 맵 매칭 오차의 원인이 아니었습니다 — 오히려 최악의 이상치들은 전부 GPS가 가장 좋은 상태(RTK Fixed)일 때 발생했습니다.

이 패턴(부드러운 궤적, 지속 시간 수 초, 항상 Fixed 상태)은 **GPS 노이즈가 아니라 다음 중 하나를 강하게 시사합니다**:
1. **맵 커버리지 공백** — 그 위치에서 차량이 실제로는 레인렛 맵에 없는 도로/구간(주차장, 회차로, 지도 제작 시 누락된 구간 등)을 지나가서 "가장 가까운 중심선"이 실제로 멀리 있음
2. **그 구간 맵 자체의 국지적 좌표 왜곡** (지도 제작/서베이 오류)

## TODO 갱신

1. ~~RTK Fixed/Float 구분해서 확인~~ → **완료. 원인 아님으로 결론.**
2. **[최우선, 구체화됨]** 위 좌표(36.72885~36.72890, 127.44347~127.44353 부근)를 실제 레인렛 맵(`lanelet2_map.osm`)이나 위성지도에 띄워서, 그 위치에 도로가 있는지/맵에 반영돼 있는지 직접 확인 — 나머지 6개 이상치 구간 좌표도 함께 확인 권장
3. 위 확인 결과에 따라:
   - 맵 자체에 그 구간이 없다면 → 해당 구간 재측량/맵 보완 필요 (소프트웨어로 해결 불가)
   - 맵에는 있는데 좌표가 틀렸다면 → 그 구간만 국지적으로 보정하는 방법 검토 (전역 rigid transform으로는 원천적으로 해결 불가한 문제)

## 관련 코드/파일
- `tod_vehicle_bridge/scripts/nmea_fix_quality_driver.py` (신규)
- `tod_vehicle_bridge/CMakeLists.txt` (catkin_install_python 추가)
- `tod_vehicle_bridge/launch/nmea_navsat_driver.launch` (노드 교체)
- 원본 GNSS+fix_quality 녹화: `gnss_calib_raw_20260803_105156.csv` (세션 스크래치 디렉토리, 영구 저장 아님 — 필요시 리포지토리 내 별도 위치로 이전 권장)
