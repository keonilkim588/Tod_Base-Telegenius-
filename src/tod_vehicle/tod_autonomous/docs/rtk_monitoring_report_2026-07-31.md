# RTK/GPS Fix 상태 모니터링 결과 (2026-07-31)

## 개요

- **목적**: 레인렛 맵 위 차량 위치 오정합 문제(`map_rotation_deg` 캘리브레이션 잔차 6.17m) 원인 진단 — GPS 입력 품질(RTK 안정성)이 원인인지, 소프트웨어 좌표계/캘리브레이션 문제인지 구분하기 위한 사전 점검.
- **대상 토픽**: `/Vehicle/kona/interface/fix/status/status` (`sensor_msgs/NavSatFix` → `NavSatStatus.status`)
- **모니터링 방식**: 주행 중 ROS 토픽을 실시간 구독하여 상태값 변화를 기록. **주행 중 시스템에 영향을 주지 않기 위해 raw NMEA 시리얼 포트는 별도로 tap하지 않았음.**
- **모니터링 구간**: 15:57:03 ~ 16:21:xx (약 **24분**)
- **누적 수신 샘플**: 약 **28,600개 이상**

## ⚠️ 중요한 한계 (해석 시 반드시 고려)

1. **RTK Fixed(4)/Float(5) 구분 불가**: `nmea_navsat_driver`가 GGA fix quality 4(Fixed)와 5(Float)를 모두 `NavSatStatus.STATUS_GBAS_FIX(=2)`로 매핑하기 때문에, 이번 모니터링에서 말하는 "GBAS_FIX 비율"은 **"RTK 보정이 걸려있는 비율"**이지 **"cm급 RTK Fixed 비율"이 아닙니다.** Float 상태가 섞여 있어도 아래 통계에는 전부 "정상(2)"으로 잡힙니다.
2. **상태값 정의**: `2`=GBAS_FIX(RTK 보정, Fixed/Float 혼재), `1`=SBAS_FIX(약한 보정), `0`=FIX(단독 GPS), `-1`=NO_FIX(신호 없음)
3. **로그 파일 미보존**: 모니터링 스크립트가 실시간 스트림(Monitor 도구)으로만 관측되었고, 계획했던 로그 파일(`rtk_monitor.log`) 기록은 실패하여 남지 않았습니다. 아래 통계와 이벤트 목록은 **대화 세션에 실시간 전달된 알림 기록을 근거로 재구성한 것**이며, 알림 주기(약 10초 간격 진행상황 + 상태 변화 시점) 사이에 있었을 수 있는 아주 짧은(샘플 1~2개, 0.1초 미만) 순간적 변화는 누락됐을 수 있습니다.

## 종합 결과

| 항목 | 값 |
|---|---|
| 모니터링 시간 | 약 24분 |
| 누적 수신 샘플 | 약 28,600개 |
| 최종 GBAS_FIX(RTK 보정) 유지율 | **99%** |
| 구간 중 최저 유지율 | 97% (주행 초반 15:59경) |
| 완전 신호 유실(NO_FIX) 발생 횟수 | 2회 |
| SBAS_FIX(약한 보정)로 하락한 횟수 | 4회 |

## 열화(Degradation) 이벤트 상세

| # | 발생 시각 | 전이 | 지속 시간(추정) | 비고 |
|---|---|---|---|---|
| 1 | 15:57:53 → 15:57:54 | GBAS(2) → SBAS(1) → GBAS(2) | ~1초 | 순간적 |
| 2 | 15:59:18 → 15:59:19 | GBAS(2) → SBAS(1) → GBAS(2) | ~1초 | 순간적 |
| 3 | 16:02:53 → 16:03:00 | GBAS(2) → **NO_FIX(-1)** → SBAS(1) → GBAS(2) | **~7초** (NO_FIX ~1초 + SBAS ~6초) | **가장 길게 열화된 구간** — 터널/고가/가로수 등 하늘 시야 차폐 구간 통과 추정 |
| 4 | 16:06:26 | GBAS(2) → SBAS(1) → GBAS(2) | <1초 | 연속 두 번(4,5) 발생 |
| 5 | 16:06:27 | GBAS(2) → SBAS(1) → GBAS(2) | <1초 | 4번 직후 재발 — 특정 구간에서 반복 열화 |
| 6 | 16:07:42 | GBAS(2) → NO_FIX(-1) → GBAS(2) | <1초(샘플 1개) | 순간적 |

**복구 시간 요약**: 6건 중 5건은 **1초 이내**로 즉시 복구되었고, 1건(#3)만 **약 7초**간 저하 상태(NO_FIX+SBAS)가 지속되었습니다. 그 외 나머지 약 23분 이상은 GBAS_FIX(RTK 보정) 상태가 안정적으로 유지되었습니다.

## 해석 및 map_rotation_deg 이슈와의 연결

- 전체적으로 RTK 보정 신호는 **드물게(6회/24분), 대부분 1초 이내로 짧게** 흔들렸을 뿐 전반적으로 안정적(97~99%)이었습니다.
- 다만 이번 지표로는 **GBAS_FIX 상태 안에서 Fixed였는지 Float였는지 구분이 안 되므로**, "GPS 자체는 문제없다"고 100% 단정할 수는 없습니다. 특히 이전 논의에서 `map_calibrator.py`가 계산한 **평균 잔차 6.17m**는 GNSS 트랙 전체(3분, 3698 fix)에 걸친 **지속적/체계적인** 오차인데, 이번 모니터링에서 관측된 열화는 **짧고 국소적인 이벤트(총 24분 중 수 초)** 뿐이었습니다.
- → 즉, **6m대의 지속적 잔차를 이번에 관측된 짧은 RTK 열화만으로는 설명하기 어렵습니다.** 이는 앞서 코드 분석에서 지적한 소프트웨어 쪽 원인(① `map_calibrator.py`가 회전만 탐색하고 평행이동 오프셋은 탐색하지 않음, ② `localization_node.py`에 `map_offset_x/y`가 전달되지 않음)이 6.17m 잔차의 **더 유력한 원인**이라는 기존 판단을 강화합니다.
- 다음 단계로 우선순위를 둘 만한 것: **① `map_calibrator.py`에 평행이동(x,y offset) 탐색 로직 추가, ② `localization_node.py`에도 `map_offset_x/y` 파라미터 전달** — 이 두 가지를 먼저 고치고 나서 재캘리브레이션하면 잔차가 유의미하게 줄어들 가능성이 높습니다.
- Fixed/Float 정밀 구분이 필요하면, 정차 중(주행 없이) raw NMEA GGA를 별도로 tap해서 fix quality 필드(4 vs 5)를 직접 확인하는 후속 점검을 권장합니다.

## 참고: 관련 코드 위치

- 상태 매핑: `libnmea_navsat_driver/driver.py:131-146` (RTK Fixed/Float → GBAS_FIX 통합)
- fix 수신/캐싱: `tod_vehicle_bridge/src/vehicle/kona_control_probe.cpp:128-143` (`onFix`)
- 맵 회전 보정: `tod_autonomous/launch/tod_autonomous.launch:22-24` (`map_rotation_deg`, 현재 -3.3°)
- 회전 계산 로직: `tod_autonomous/scripts/map_calibrator.py`
- 위치 발행(오프셋 미반영): `tod_autonomous/scripts/localization_node.py:39-56, 68-75(launch)`
