# GNSS/RTK 장비 조사 — 2026-08-14

**목적**: 현재 차량에 실장된 GNSS-RTK 수신기의 하드웨어 정보, 출력 구성, 그리고
위성 개수·위성 배치(스카이플롯) 확인 가능 여부를 파악한다.

**작업 범위**: 전부 **읽기 전용**. 수신기에 설정을 쓰거나 명령을 보낸 적 없고,
워크스페이스 파일도 수정하지 않았다. 이 문서만 새로 추가했다.

**작업 시점**: 2026-08-14 오전 10시대 (KST). 조사 전 구간에서 `roscore`는 내려가
있었고(`rosnode list` → `Unable to communicate with master!`), 따라서 `/dev/ttyUSB0`를
점유한 드라이버가 없어 시리얼 직접 읽기가 안전했다.

> 참고: 드라이버 가동 중에는 `/dev/ttyUSB0`가 사실상 단독 점유라 시리얼을 직접 tap 하면
> 양쪽 다 깨진다 (2026-08-10 checksum 오류 6건 유발 전례). 이번엔 스택이 내려가 있음을
> 먼저 확인한 뒤 진행했다.

---

## 1. 결론 요약

| 질문 | 답 |
|---|---|
| 하드웨어 식별 | FTDI FT232 USB-Serial 경유, `/dev/ttyUSB0` @ 115200. **듀얼 안테나** 구성 |
| **모델명** | **확정 불가.** 벤더 독자 문장이 전혀 없어 스트림만으로는 판별 안 됨 |
| 위성 **개수** | 확인 가능 — GGA numSV = **12** (단, 신뢰도 문제 있음, §5 참조) |
| 위성 **위치**(방위·앙각) | **현재 구성으로는 불가능.** `GSV` 문장이 꺼져 있음 |
| RTK 상태 | RTK **Fixed(4)** 100%, 보정 age 1.5 s, 기준국 ID 1127 |
| 특이사항 | 수신기 UTC 시각이 시스템 시각과 **약 2일 20시간 어긋남**. 조사 종료 시점에 **USB 장치가 사라짐** (§6) |

---

## 2. 하드웨어 식별

### USB / 시리얼

```bash
lsusb
# Bus 001 Device 003: ID 0403:6001 Future Technology Devices International, Ltd
#                                   FT232 Serial (UART) IC

udevadm info -a -n /dev/ttyUSB0 | grep -E 'ATTRS\{(idVendor|idProduct|manufacturer|product|serial)\}'
# ATTRS{manufacturer}=="FTDI"
# ATTRS{idVendor}=="0403"
# ATTRS{idProduct}=="6001"
# ATTRS{product}=="USB Serial Converter"
# ATTRS{serial}=="FTC85I9G"
```

| 항목 | 값 |
|---|---|
| 인터페이스 칩 | FTDI FT232 (`0403:6001`), S/N `FTC85I9G` |
| 디바이스 노드 | `/dev/ttyUSB0` (`crw-rw---- root:dialout`) |
| 통신 | 115200 8N1 |
| 전용 udev 규칙 | **없음** — `/etc/udev/rules.d/`에 GNSS용 심볼릭 링크 규칙 미등록 |

**주의**: FT232는 범용 USB-시리얼 변환 칩이라 **수신기의 정체를 담고 있지 않다.**
USB 디스크립터로 알 수 있는 건 "FTDI 칩을 통해 시리얼로 붙어 있다"까지다.

**개선 여지**: udev 규칙이 없어 `/dev/ttyUSB0`는 **열거 순서에 의존**한다. 다른 USB
시리얼 장치(현재 ASIX `0b95:6802` 존재)가 붙는 순서에 따라 번호가 바뀔 수 있다.
S/N `FTC85I9G`로 `/dev/gnss` 심볼릭 링크를 고정하는 규칙을 넣으면 해소된다.

---

## 3. NMEA 출력 실측

### 문장 구성 및 주기 (4초 샘플)

```
$GNHDT  20.25 Hz   $GNHDT,89.447,T*1D
$GNRMC  20.00 Hz   $GNRMC,050408.15,A,3643.6750822,N,12726.5962709,E,0.004,,110826,8.65,W,R,V*48
$GNGGA  20.00 Hz   $GNGGA,050408.15,3643.6750822,N,12726.5962709,E,4,12,0.68,69.555,M,19.926,M,1.5,1127*5F
```

**출력되는 문장은 GGA / RMC / HDT 3종뿐이며, 전부 20 Hz다.**

5초 재측정에서도 동일: `{'$GNRMC': 101, '$GNGGA': 100, '$GNHDT': 100}`.
`GSA`, `GSV`, `GST`는 **전부 없음**을 명시적으로 확인했다.

### GGA 필드 해석

| 필드 | 값 | 의미 |
|---|---|---|
| 시각 | `052629.00` | UTC (⚠ §6 참조) |
| 위도/경도 | 36°43.6750′N, 127°26.5962′E | 청주 일대 |
| fix quality | **4** | **RTK Fixed** |
| numSV | **12** | 해에 사용된 위성 수 |
| HDOP | 0.68 ~ 0.78 | |
| 고도 | 69.555 m | MSL |
| 지오이드 분리 | 19.926 m | |
| 보정 age | **1.5 s** | RTCM 수신 지연 |
| 기준국 ID | **1127** | |

### 부가 정보

- **토커 ID가 `$GN`** → 멀티 GNSS(GPS + GLONASS 이상) 혼합 해
- `$GNHDT` 존재 → **듀얼 안테나 헤딩** 지원. 정차 중(속도 0.004 kn)에도 유효값 출력
- RMC 자기편차 8.65°W
- RMC 모드 지시자 `R` = RTK

---

## 4. 모델명 식별 시도 — 실패

### 시도한 것

1. **NMEA 스트림 분석** → 표준 문장 3종뿐. `$P...` 계열 **독자 문장이 하나도 없음**.
   제조사 판별 불가.
2. **USB 디스크립터** → FTDI 범용 칩. 수신기 정보 없음.
3. **워크스페이스 전체 grep** (주요 GNSS 벤더명) → 현재 워크스페이스에는 언급 없음.
4. **홈 디렉토리 백업 탐색** → 단서 발견 (아래).
5. **설치된 ROS 패키지 확인** → `/opt/ros/noetic/share`에 `nmea_msgs`,
   `nmea_navsat_driver`만 존재. 벤더 전용 드라이버 **미설치**.

### 발견된 단서 — NovAtel OEM7 (미확정)

```
~/backup/(tod_ws)/src/tod_vehicle/tod_kona_bridge/launch/novatel_driver.launch
~/backup/(tod_ws)/src/tod_vehicle/tod_kona_bridge/launch/nmea_navsat_driver.launch
```

예전 워크스페이스 백업에 `novatel_oem7_driver`를 `/dev/ttyUSB0`에 물리는 런치 파일이
남아 있다. 같은 디렉토리에 NMEA 런치도 함께 있어 **OEM7 드라이버를 쓰려다 NMEA 방식으로
전환한 흔적**으로 보인다.

**그러나 확정 근거로 쓸 수 없다:**

| 반증 | 내용 |
|---|---|
| baud 불일치 | 백업 런치는 **9600**, 실장비는 **115200** |
| 빌드된 적 없음 | `~/backup/build/CMakeCache.txt` → `novatel_oem7_msgs_DIR-NOTFOUND` |
| 현재 미설치 | 시스템에 novatel 관련 ROS 패키지 없음 |

즉 "시도했다가 접은 설정"일 가능성이 크고, 그 사이 하드웨어가 교체됐을 가능성도
배제할 수 없다.

### 확정하는 방법

1. **실물 라벨 확인** — 가장 확실하고 빠름. **권장.**
2. **수신기 버전 질의** — 소프트웨어로 확정하는 유일한 길이나 **포트에 바이트를 써야 한다.**
   모델을 모르니 벤더별 명령을 순차로 찔러봐야 하는데(NovAtel `LOG VERSION ONCE`,
   u-blox `UBX-MON-VER` 등), 실차 수신기에 쓰기를 하는 작업이라 **승인 전까지 보류**.
3. 수신기 설정 툴/웹UI 접속 — 모델명, NTRIP 마운트포인트, GSV 활성화를 한 번에 처리 가능.

---

## 5. 위성 개수 / 위성 위치 확인 가능성

### 개수 — 확인 가능, 단 신뢰도 주의

12초 연속 샘플 (239 에폭):

```
fix quality 분포 : {'4': 239}          → RTK Fixed 100%
numSV      분포 : {12: 239}           → 239/239 전부 12
HDOP            : min 0.78  max 0.78  → 변동 0
```

**두 가지 한계가 있다:**

1. **"추적 중" 위성이 아니라 "해에 사용된(used in fix)" 위성 수다.** 실제 락온 위성은
   이보다 많다.
2. **12에 완전히 고정돼 있다.** GGA의 numSV 필드는 2자리라 다수 수신기가 멀티 GNSS여도
   **12로 클리핑**해서 내보낸다. HDOP까지 소수점 아래 변동이 0인 점을 함께 보면,
   **이 값을 신호 품질 지표로 쓰기엔 신뢰도가 낮다.** 위성이 20~30개여도 12로 보일 수
   있고, 반대로 상황이 나빠져도 12에서 안 떨어질 수 있다.

ROS에서는 드라이버가 발행하는 `/fix_diag` (`[quality, sats, hdop, age_s]`)의 두 번째
원소로 구독 가능하다. **주행 중 계측은 시리얼 tap 대신 반드시 이 토픽을 쓸 것.**

### 위치(방위각·앙각) — 현재 불가능

위성별 방위각/앙각/C/N0는 **`GSV` 문장**에 들어 있는데 **꺼져 있다.**
`GSA`조차 없어서 **어떤 PRN이 해에 사용됐는지 목록도 안 나온다.**

이는 [rtk_survey_2026-08-10.md](rtk_survey_2026-08-10.md)에서 이미 **최우선 권고**로
올라가 있던 항목이다 — 주행 중 RTK Fixed가 깨지는 원인이 **하늘(위성 기하)**인지
**안테나 RF 체인**인지, 위성별 C/N0 없이는 갈리지 않는다.
RF 체인 문제면 전 위성 C/N0가 함께 낮고, 하늘 문제면 특정 앙각/방위 위성만 낮다.

### 확인 경로

| 방법 | 얻는 것 | 필요 조건 / 제약 |
|---|---|---|
| **수신기 설정 툴로 GSV+GSA+GST 활성화** | 실제 추적 위성의 PRN·앙각·방위각·C/N0. **근본 해결** | 설정 툴 접근 필요. 대역폭 주의 — GSV는 문장이 길어 115200에서 20 Hz는 부담. **GSV만 1 Hz로 낮추는 것이 정석** |
| **알마낙 기반 오프라인 계산** | 현재 시각·위치에서 지평선 위에 **있어야 할** 위성 배치 | `skyfield` 설치 + 인터넷 필요 (현재 `skyfield`/`ephem`/`georinex` **모두 미설치**). "보여야 할" 위성이지 **실제 추적 중이 아님** — 차폐·멀티패스는 안 보임 |

알마낙 방식은 실제 추적 상태를 대체하지 못하지만, "지금 이 위치에서 어느 방향 하늘이
비어 있는가"는 알 수 있어 **안테나 차폐 판단 보조**로는 쓸모가 있다.

---

## 6. 미해결 이상 징후 ⚠

조사 과정에서 설명되지 않은 관측 두 가지가 나왔다. **진단이 아니라 관측 기록이며,
후속 확인이 필요하다.**

### 6-1. 수신기 UTC 시각이 시스템 시각과 불일치

| 출처 | 값 |
|---|---|
| NMEA (GGA/RMC) | `052629.00` UTC, 날짜 `110826` → **2026-08-11 05:26 UTC** |
| 시스템 (NTP 동기) | **2026-08-14 01:44 UTC** |
| 차이 | 수신기가 약 **2일 20시간 이전**을 가리킴 |

시스템 시계는 신뢰할 수 있다 — `timedatectl` 확인 결과 `System clock synchronized: yes`,
`NTP service: active`, RTC도 일치.

GPS 주 롤오버(1024주 ≈ 19.6년)의 전형적 패턴이 아니라서 원인이 불명확하다.
**함께 관찰된 정황**: numSV가 239/239 전부 12, HDOP가 0.78에서 변동 0.
"라이브 하늘 데이터가 맞는지"를 포함해 확인이 필요하다.

> 판단 보류. 실제 라이브 관측일 가능성도 충분하다(정지 상태 + 위 필드 클리핑으로 설명
> 가능). 다만 시각 불일치는 별도로 설명되지 않는다.

### 6-2. 조사 종료 시점에 USB 장치 소실

조사 마지막에 재측정을 시도하자 포트가 사라져 있었다.

```
serial.serialutil.SerialException: [Errno 2] could not open port /dev/ttyUSB0:
    No such file or directory

$ ls -l /dev/ttyUSB*
ls: cannot access '/dev/ttyUSB*': No such file or directory

$ lsusb
# FTDI 0403:6001 항목이 사라짐 (Bus 001 Device 003 자리는 ASIX가 차지)
```

조사 시작 시점에는 정상 열거돼 있었다. **장치 자체가 USB 버스에서 빠졌다** —
물리적 분리, 전원 차단, 또는 USB 드롭아웃. 시스템 uptime은 1시간 12분으로 조사 도중
재부팅은 없었다.

**의도적으로 분리한 것이 아니라면 배선/전원 점검이 필요하다.**
주행 중 이런 드롭아웃이 발생하면 측위가 통째로 끊긴다.

---

## 7. ROS 연동 구조 (참고)

| 구성요소 | 경로 |
|---|---|
| 드라이버 | [nmea_fix_quality_driver.py](../../tod_vehicle_bridge/scripts/nmea_fix_quality_driver.py) |
| 런치 | [nmea_navsat_driver.launch](../../tod_vehicle_bridge/launch/nmea_navsat_driver.launch) |
| 측위 | [localization_node.py](../scripts/localization_node.py) |

- 드라이버는 순정 `nmea_serial_driver` **대체판**이다. `/fix`, `/heading` 외에
  RTK Fixed(4)/Float(5) 구분용 **`/fix_quality`(UInt8)** 와
  **`/fix_diag`(`[quality, sats, hdop, age_s]`)** 를 추가 발행한다.
- `localization_node`가 WGS84 → 로컬 TM(`lat_0=36.7293749`, `lon_0=127.442852`)으로 변환.
  HDT 헤딩은 `heading_offset_deg`로 **안테나 베이스라인–차체 종축 편의**를 보정해서 쓴다.
- 통합 네임스페이스: `/Vehicle/kona/interface/{fix, heading, fix_quality}`

### RTK 보정 경로 (재확인)

보정(RTCM)은 **수신기 자체 NTRIP/LTE 링크**로 들어온다. Jetson에는 NTRIP 클라이언트가
없고 드라이버는 시리얼을 읽기만 한다. **이번에도 `roscore`가 완전히 내려간 상태에서
fix quality가 4(Fixed)로 유지**되는 것을 재확인했다 — 보정이 Jetson을 경유하지 않는다는
직접 증거다. 따라서 **RTK 문제 조사 시 Jetson 쪽 네트워크/소프트웨어는 후보에서 제외**한다.

---

## 8. 다음 단계

우선순위 순:

1. **[확인 필요] §6-2 USB 장치 소실** — 의도적 분리였는지 확인. 아니라면 배선·전원 점검.
2. **[확인 필요] §6-1 수신기 시각 불일치** — 라이브 스트림이 맞는지 포함해 확인.
3. **[승인 대기] 모델명 확정** — 실물 라벨 확인이 가장 빠름. 소프트웨어 질의는 수신기에
   쓰기가 필요해 보류 중.
4. **[승인 대기] `GSV`(+`GSA`, `GST`) 출력 활성화** — 2026-08-10 조사부터 이어진 최우선
   권고. 위성별 C/N0가 나와야 RTK 품질 저하의 원인(하늘 vs RF 체인)이 갈린다.
   **GSV는 1 Hz로 제한**할 것. 모델명 확정이 선행돼야 명령 문법이 정해진다.
5. **[개선]** S/N `FTC85I9G` 기반 udev 규칙으로 `/dev/gnss` 고정 (§2).

---

## 부록: 사용한 명령

전부 읽기 전용이다.

```bash
# 하드웨어 식별
lsusb
ls -l /dev/ttyUSB*
udevadm info -a -n /dev/ttyUSB0 | grep -E 'ATTRS\{(idVendor|idProduct|manufacturer|product|serial)\}'

# 스택 가동 여부 (시리얼 tap 전 필수 확인)
source /opt/ros/noetic/setup.bash && rosnode list

# 시스템 시각 신뢰성
timedatectl
uptime -s

# NMEA 문장 구성·주기 (패시브 read-only)
python3 - <<'EOF'
import serial, collections, time
s = serial.Serial('/dev/ttyUSB0', 115200, timeout=1)
c = collections.Counter(); last = {}
t = time.time()
while time.time() - t < 5.0:
    l = s.readline().decode('ascii', errors='replace').strip()
    if not l.startswith('$'):
        continue
    tag = l.split(',')[0]; c[tag] += 1; last[tag] = l
s.close()
print("문장 종류:", dict(c))
for k in ('$GNGGA', '$GNGSA', '$GPGSV', '$GNGST'):
    print(k, "->", last.get(k, "(없음)"))
EOF

# numSV / fix quality / HDOP 분포
python3 - <<'EOF'
import serial, collections, time
s = serial.Serial('/dev/ttyUSB0', 115200, timeout=1)
nsv = collections.Counter(); q = collections.Counter(); hd = []
t = time.time()
while time.time() - t < 12.0:
    l = s.readline().decode('ascii', errors='replace').strip()
    if not l.startswith('$GNGGA'):
        continue
    f = l.split(',')
    try:
        q[f[6]] += 1; nsv[int(f[7])] += 1; hd.append(float(f[8]))
    except Exception:
        pass
s.close()
print("fix quality 분포:", dict(q))
print("numSV 분포:", dict(sorted(nsv.items())))
print(f"HDOP  min {min(hd):.2f}  max {max(hd):.2f}  n={len(hd)}")
EOF
```

**주행 중에는 위 시리얼 스크립트를 쓰지 말 것.** 드라이버가 포트를 단독 점유하므로
`/fix_diag` 토픽을 구독한다.

---

관련 문서: [rtk_survey_2026-08-10.md](rtk_survey_2026-08-10.md) ·
[rtk_survey_fullstack_2026-08-10.md](rtk_survey_fullstack_2026-08-10.md) ·
[session_handoff.md](session_handoff.md)
