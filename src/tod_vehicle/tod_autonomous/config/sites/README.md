# config/sites/ — 부지 프로파일

부지(site)마다 하나씩. **좌표계 원점의 유일한 정의 위치**다.

```
config/sites/<site>.yaml     원점(proj_string) + 표시용 메타
routes/<site>/               그 부지에서 녹화한 경로만
```

`waypoint_autonomous.launch` 의 `site:=` 인자가 둘을 동시에 고른다.

```bash
roslaunch tod_autonomous waypoint_autonomous.launch mode:=drive site:=ochang route:=VILS_01
```

`site` 를 생략하면 `ochang` 이 기본값이다.

## 왜 파일로 분리했나

원점이 어긋나면 증상이 에러가 아니라 **조용한 수십~수백 m 오프셋**이다.
그래서 세 겹으로 막는다.

| 겹 | 막는 것 |
|---|---|
| 사이트 파일 1곳에만 정의 | 여러 곳에 복붙된 값이 서로 어긋나는 것 |
| 노드 기본값 없음 → 기동 거부 | 설정 누락 시 조용히 옛 원점으로 되돌아가는 것 |
| 경로 로드 시 `proj_string` 완전 일치 검사 | 다른 부지 경로를 실수로 로드하는 것 |
| 패널 설정 탭의 사전 검사 | 로드를 눌러보기 전에 어긋난 경로를 발견하는 것 |

`routes/<site>/` 분리는 그 위의 예방책이다 — 다른 부지 경로는 목록에 뜨지도 않아
세 번째 겹(로드 거부)까지 갈 일이 없다.

## 새 부지 추가

패널 **설정 탭**의 `＋ 새 부지` 가 아래 1~3 단계를 대신 해준다 (`use_panel:=true`).
현재 GPS 위치로 원점을 채울 수 있고, `proj_string` 과 표시값을 같은 입력에서
포맷하므로 둘이 어긋날 수 없다. 손으로 만들려면 아래를 따른다.

> 설정 탭에서 **기존 부지의 원점은 바꿀 수 없다.** 원점 변경은 그 부지 경로
> 전체를 무효로 만드는 일이라 화면에서 두 번 클릭으로 되어서는 안 된다.
> 정말 바꿔야 하면 파일을 직접 고치고 모든 경로를 rebuild 해야 한다.

### 1. 원점을 정한다

정확할 필요 **없다**. 원점이 틀려도 모든 좌표가 똑같이 평행이동할 뿐이라
경로 추종에는 영향이 없다. 기준은 세 가지뿐이다.

| 기준 | 내용 |
|---|---|
| **가까울 것** | 부지에서 10 km 이내면 축척 왜곡은 mm 급. 동서 이격만 문제되고 남북은 무관 |
| **읽기 편할 것** | 부지 남서쪽 모서리에 두면 x·y 가 전부 양수, 0~수백 m. 중앙에 두면 부호가 섞이는 대신 절댓값이 작다 |
| **안 바뀔 것** | 사라질 수 있는 지물(임시 마커, 주차선)에 묶지 말 것. 숫자를 확정해서 파일에 박는다 |

지도에서 부지 근처를 찍어 소수점 7자리로 자르면 충분하다. 현장 실측을 쓸 거라면

```bash
rostopic echo -n 50 /Vehicle/kona/interface/fix | grep -E "latitude|longitude"
```

### 2. 파일을 만든다

`ochang.yaml` 을 복사해 `lat_0` / `lon_0` / `site_name` / `origin_lat` / `origin_lon`
다섯 곳을 바꾼다. **`proj_string` 안의 값과 `origin_lat/lon` 이 서로 달라지지 않게 할 것** —
전자가 실제로 쓰이고 후자는 표시용이라, 어긋나면 화면이 거짓말을 한다.

나머지(`+k=1`, `+x_0=0`, `+y_0=0`, `+datum=WGS84`, `+units=m`, `+no_defs`)는 건드리지 않는다.

### 3. 경로 디렉터리를 만든다

```bash
mkdir -p routes/<site>/raw
```

### 4. 녹화한다

```bash
roslaunch tod_autonomous waypoint_autonomous.launch mode:=record standalone:=true site:=<site>
```

RTK Fixed(4) 가 아니면 recorder 가 시작을 거부한다. 절차는 `routes/README.md` 참조.

## 부지를 옮길 때 남는 일

원점 분리가 해결하는 것은 좌표계 하나뿐이다. 아래는 그대로 남는다.

- **경로 녹화** — 이 스택은 지도를 읽지 않는다. 그 부지에서 직접 밟은 궤적만 따라간다
- **RTK 보정 커버리지** — RTCM 은 수신기 내부 링크로 들어와 Jetson 에서 볼 수 없다.
  이동 전에 수신기 설정 툴에서 마운트포인트·기선장을 확인할 것
  (`docs/rtk_survey_2026-08-10.md` 참조)
- **파라미터 재튜닝** — `config/waypoint.yaml` 의 `ld_*`, `lost_cte_m`,
  `engage_max_dist_m`, `end_taper_m` 등은 현 부지 코스 형상에 맞춰 실측 튜닝된 값이다
