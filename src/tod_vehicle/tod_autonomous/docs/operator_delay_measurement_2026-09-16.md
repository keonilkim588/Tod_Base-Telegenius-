# [인계] 조작자 PC 측 상행 지연 계측 — 작업 지시서

> 대상 독자: **조작자(Operator) PC 담당 엔지니어**
>
> 작성 근거: 2026-09-16 차량 실차 시험 및 코드 조사.
> 배경 전체는 `tod_link_investigation_2026-09-16.md` 참조 (읽지 않아도 이 문서만으로 작업 가능).

---

## 1. 무엇을, 왜

**차량 → 조작자 방향(상행)의 단방향 지연을 재야 한다.**

현재 계측 현황:

| 방향 | 실려 있는 것 | 재는 곳 | 상태 |
|---|---|---|---|
| 조작자 → 차량 (하행) | 제어 명령 100 Hz | 차량 | **`CorrectionAlgorithm`이 재는 중** |
| 차량 → 조작자 (상행) | ProbeVehicleData 30 Hz, Status 100 Hz, 영상 | **조작자** | **아무도 안 잼** ← 이번 작업 |

### 왜 필요한가

1. **업링크가 하행보다 나쁠 가능성이 크다.** 차량 업링크에는 카메라 3대 영상이
   **4.2~4.5 Mbps, 무적응 UDP(`sync=false async=false`)** 로 흐른다. 반면 하행은
   200 msg/s MQTT뿐이다. 즉 혼잡 조건이 비대칭이다.
2. **상행 지연은 조작자가 낡은 차량 정보로 조향하게 만든다.** 하행 지연만큼 위험하다.
3. 9/16 시험에서 확인된 5G 음영구간(4~6초 두절)이 **상행에도 같은 크기로 오는지**
   아직 모른다.

---

## 2. 결론 — 무엇을 어디서 재면 되는가

**메시지 변경도 재빌드도 필요 없다.** 이미 차량이 찍어 보낸 타임스탬프가
조작자 PC의 ROS 토픽까지 **원본 그대로 도착**하고 있다.

```
ROS 토픽 : /Operator/kona/probe_vehicle_data   (tod_msgs/ProbeVehicleData, 30 Hz)
계산     : 상행 지연 = ros::Time::now() − msg.header.stamp
```

### 근거 (코드 검증 완료)

| 단계 | 위치 | 결과 |
|---|---|---|
| 차량이 stamp 를 찍는다 | `kona_control_probe.cpp:295` `out.header.stamp = ros::Time::now()` | ✅ |
| MQTT 로 보낸다 | `VehicleProbeSender` → `Operator/kona/probe_vehicle_data` | ✅ |
| 조작자가 역직렬화 | `VehicleDataReceiver.cpp:91` `Serializer<ProbeVehicleData>::read()` | ✅ |
| **원본 그대로 ROS 발행** | `VehicleDataReceiver.cpp:114` `pvd_pub_.publish(tmp_pvd)` | ✅ **스탬프 보존** |

차량 쪽 `CorrectionAlgorithm`이 `/Vehicle/Control/control_cmd_data`를 쓰는 것과
**정확히 대칭**인 구조다.

---

## 3. ★ 함정 — Status 로는 못 잰다

`tod_msgs/Status` 에는 `vehicle_header` 필드가 있어서 이걸 쓰고 싶어진다.
**쓰면 안 된다. 값이 덮어써진다.**

`rosthread.h:38-45` 가 ROS 토픽으로 재발행하기 직전에 **양쪽 헤더를 로컬 시각으로
덮어쓴다**:

```cpp
msg->operator_header.seq   = ++seq_op;
msg->operator_header.stamp = now;     // ← 로컬 now() 로 덮어씀

msg->vehicle_header.seq    = ++seq_veh;
msg->vehicle_header.stamp  = now;     // ← 차량이 보낸 원본이 여기서 파괴됨
```

따라서 `/Operator/Manager/status_msg` 의 `vehicle_header.stamp` 는 **항상 0에 가까운
지연**으로 나온다. 값이 그럴듯해 보여서 더 위험하다.

> 차량 쪽도 같은 이유로 `/Vehicle/Manager/status_msg` 대신 `ControlCmd.header` 를 쓴다.
> **반드시 `ProbeVehicleData` 를 쓸 것.**

---

## 4. 선결 조건 — 시계 동기 (이게 제일 중요)

단방향 지연은 **두 컴퓨터의 시계를 빼는 것**이다. 동기가 깨지면 측정값 전체가 무의미해진다.

### 실제로 당한 사례

2026-09-14 시연 당시 조작자 PC의 chrony가 **systemd 유닛 마스킹**으로 한 번도 뜨지 않아
시계가 **25.9초 앞서** 있었다. 측정된 지연이 `-25,900 ms` 로 나왔다.

원인: `/etc/systemd/system/chronyd.service` 가 `/dev/null` 심볼릭 링크
(`chrony.service` 의 별칭 이름)여서 `systemctl enable` 이 실패했다.

> **`enabled` 로 보여도 `Active: inactive (dead)` 면 별칭 마스킹을 의심할 것.**
> 해결: `sudo systemctl unmask chronyd && sudo systemctl start chronyd`

### 매 세션 시작 전 확인 (양쪽 PC 모두)

```bash
chronyc tracking
```

확인 항목:

```
Reference ID    : ...        ← 비어 있으면 동기 안 된 것
System time     : 0.00000xxx seconds fast of NTP time
RMS offset      : 0.0026 seconds     ← 수 ms 이내여야 함
Leap status     : Normal             ← Not synchronised 면 실패
```

**현재 상태(2026-09-15 측정)**: 조작자 RMS 2.62 ms / 차량 RMS 1.12 ms
→ **상대 오차 예산 약 ±4 ms**. 34 ms 수준을 재기엔 충분하다.

단, 양쪽 참조 서버가 다르다는 점은 유의:
- 조작자 = `time3.google.com`
- 차량 = `time.bora.net`, `pool.ntp.org` (`ntp.kornet.net` 은 무응답)

가능하면 **양쪽을 같은 NTP 서버로** 맞추는 것이 좋다.

---

## 5. 방법 A (권장) — 계측 스크립트

의존성 없음. 조작자 PC에서 그대로 실행하면 된다.

### 5-1. 스크립트

`~/tod_exec/uplink_delay.py` 로 저장:

```python
#!/usr/bin/env python3
"""차량 → 조작자 상행 단방향 지연 계측.

사용: python3 uplink_delay.py [csv경로]
전제: 차량과 조작자 PC의 시계가 동기되어 있어야 한다 (chronyc tracking 확인).
"""
import sys, time, collections, statistics as st
import rospy
from tod_msgs.msg import ProbeVehicleData

WINDOW_SEC = 10.0      # 통계 창
PERIOD_SEC = 1.0       # 출력 주기
TIMEOUT_SEC = 0.5      # 이 시간 이상 미수신이면 두절로 판정

buf = collections.deque()      # (recv_time, delay_ms)
n_missing = 0                  # stamp 미설정 건수
n_neg = 0                      # 음수 지연 누적 (시계 어긋남 신호)
last_recv = [None]
csv = None

def on_pvd(msg):
    global n_missing, n_neg
    now = rospy.Time.now()
    last_recv[0] = now
    if msg.header.stamp.is_zero():
        n_missing += 1
        return
    d_ms = (now - msg.header.stamp).to_sec() * 1000.0
    if d_ms < 0:
        n_neg += 1
    buf.append((now.to_sec(), d_ms))
    if csv:
        csv.write(f"{now.to_sec():.6f},{msg.header.stamp.to_sec():.6f},{d_ms:.3f}\n")

def pct(v, p):
    if not v: return float('nan')
    s = sorted(v)
    return s[min(len(s) - 1, int(len(s) * p))]

def main():
    global csv
    if len(sys.argv) > 1:
        csv = open(sys.argv[1], "w")
        csv.write("recv_sec,stamp_sec,delay_ms\n")
    rospy.init_node("uplink_delay", anonymous=True)
    rospy.Subscriber("/Operator/kona/probe_vehicle_data", ProbeVehicleData, on_pvd)
    print("구독: /Operator/kona/probe_vehicle_data   (Ctrl+C 종료)", flush=True)
    rate = rospy.Rate(1.0 / PERIOD_SEC)
    while not rospy.is_shutdown():
        rate.sleep()
        now = rospy.Time.now().to_sec()
        while buf and now - buf[0][0] > WINDOW_SEC:
            buf.popleft()
        v = [d for _, d in buf]
        # 두절 판정
        if last_recv[0] is not None:
            gap = (rospy.Time.now() - last_recv[0]).to_sec()
            if gap > TIMEOUT_SEC:
                print(f"★ 상행 두절 {gap:.2f} s", flush=True)
                continue
        if not v:
            print("샘플 없음 — 차량이 PVD 를 보내고 있는지 확인", flush=True)
            continue
        hz = len(v) / WINDOW_SEC
        neg_ratio = 100.0 * sum(1 for x in v if x < 0) / len(v)
        print(f"n={len(v):4d}  min={min(v):7.1f}  p50={pct(v,0.50):7.1f}  "
              f"p95={pct(v,0.95):7.1f}  max={max(v):7.1f} ms   "
              f"{hz:5.1f} Hz   음수={neg_ratio:4.1f}%  stamp누락={n_missing}", flush=True)
        if neg_ratio > 2.0:
            print("  ⚠ 음수 지연 다수 — 시계 동기 확인 필요 (chronyc tracking)", flush=True)

if __name__ == "__main__":
    try: main()
    except rospy.ROSInterruptException: pass
```

### 5-2. 실행

```bash
source /opt/ros/noetic/setup.bash
source ~/<workspace>/devel/setup.bash          # tod_msgs 가 있는 워크스페이스

python3 ~/tod_exec/uplink_delay.py                          # 화면 출력만
python3 ~/tod_exec/uplink_delay.py ~/uplink_delay.csv        # CSV 동시 기록  ★권장
```

### 5-3. 정상 출력 예

```
n= 300  min=   18.2  p50=   35.4  p95=   58.1  max=   72.3 ms   30.0 Hz   음수= 0.0%  stamp누락=0
```

- `n` ≈ 300 (30 Hz × 10초). 250 이하면 **손실**이 있는 것
- `Hz` 가 30 아래로 떨어지면 지연이 아니라 손실 문제
- `음수` 가 2%를 넘으면 **시계 동기 실패** — 측정값 신뢰 불가

---

## 6. 방법 B — `CorrectionAlgorithm` 재사용

차량 쪽 계측 노드(`tod_control/CorrectionAlgorithm`)를 조작자에서 그대로 띄우는 방법.
통계·CSV·진단 토픽이 이미 구현돼 있어 스크립트보다 기능이 많다.

```xml
<node name="UplinkDelayMonitor" pkg="tod_control" type="CorrectionAlgorithm" output="screen">
  <rosparam file="$(find tod_control)/config/correction_params.yaml" command="load"/>
  <param name="log_csv_path" value="/home/<user>/uplink_delay.csv"/>
  <remap from="control_cmd_data" to="/Operator/kona/probe_vehicle_data"/>
</node>
```

> ⚠ **그대로는 안 된다.** 이 노드는 `tod_msgs/ControlCmd` 를 구독하도록 짜여 있어
> `ProbeVehicleData` 를 못 받는다. 메시지 타입만 바꾸는 소폭 수정이 필요하다
> (`CorrectionAlgorithm.hpp` 의 구독 타입, `onControlCmd` 시그니처).
>
> **`enable_correction` / `enable_timeout_brake` 는 반드시 false 로 둘 것.**
> 조작자 쪽에서 제어 메시지를 발행하면 안 된다.

빠르게 시작하려면 **방법 A**, 정식으로 남기려면 방법 B.

---

## 7. 방법 C — 에코 방식 (시계 동기가 불필요)

시계 동기를 신뢰할 수 없는 환경이라면 이쪽이 근본적으로 안전하다.

```
차량이  out.operator_header.stamp = ros::Time(0)   (Manager.cpp:500)
  대신  "마지막으로 받은 조작자 stamp" 를 되돌려 보낸다
            ↓
조작자는  now() − 되돌아온 stamp  =  진짜 왕복 지연(RTT)
            ↑ 자기 시계 하나만 씀 → 동기 불필요
```

| | 장점 | 단점 |
|---|---|---|
| A·B (단방향) | 코드 변경 0, **방향별 분리 가능** | 시계 동기 필수 |
| C (에코) | **시계 동기 불필요**, 가장 견고 | 코드 변경 필요, **상·하행 분리 불가** |

- 필드를 **추가**하는 게 아니라 들어가는 **값만** 바꾸므로 직렬화가 그대로다
  → **양단 재빌드 불필요**
- 다만 `operator_header` 를 "이 메시지의 조작자 시각"으로 읽는 소비자가 있으면 의미가
  바뀐다. 현재 소비자는 `Manager.cpp` 와 `rosthread.h` 둘뿐이나 **전수 확인 후 진행할 것**

**권장 순서: A 먼저 → 필요하면 C 추가.** 상행이 하행보다 나쁠 것으로 의심되는 상황이라
**방향 분리가 가능한 A가 우선**이다. 에코는 왕복 하나로 뭉쳐져 어느 쪽이 나쁜지 못 가린다.

---

## 8. ping 병행 — 유용하지만 한계가 있다

```bash
ping -D -i 0.5 220.90.18.52 > broker_rtt.txt      # 조작자 → 브로커
```

`ping` 은 **망 구간만** 본다. 브로커 처리·MQTT 직렬화·QoS 1 in-flight 조임·ROS 한 홉이
전부 빠진다. 차량 쪽 실측에서 그 차이가 드러났다:

```
ping 왕복 29.5 ms  →  편도 환산 약 15 ms
실제 단방향 p50    →  34 ms
──────────────────────────────────
차이 약 19 ms  =  브로커 + MQTT + ROS
```

**절반 이상이 망 밖에서 생긴다.** ping 만으로는 제어 품질을 대표하지 못한다.
대신 **계층 분리용으로는 필수**다 (§10).

---

## 9. 검증 절차

작업 후 아래 순서로 확인한다.

```bash
# ① 시계 동기 (양쪽 PC)
chronyc tracking | grep -E "Reference ID|RMS offset|Leap"

# ② 토픽이 오는지
rostopic hz /Operator/kona/probe_vehicle_data          # 30 Hz 근처여야 함

# ③ 스탬프가 살아 있는지 (이게 핵심)
rostopic echo -n1 /Operator/kona/probe_vehicle_data | head -6
#    header.stamp 가 0 이 아니고, 현재 시각과 수십 ms 차이여야 정상
#    0 이면 차량 쪽 PVD 발행 문제, 현재 시각과 같으면 어딘가에서 덮어쓴 것

# ④ 계측 시작
python3 ~/tod_exec/uplink_delay.py ~/uplink_delay.csv
```

**첫 출력에서 `음수=0.0%` 이고 `p50` 이 20~60 ms 범위면 정상.**
음수가 많거나 값이 초 단위면 시계 동기부터 다시 볼 것.

---

## 10. 판정 기준 — 어디가 범인인지 가리는 법

상행·하행·망을 동시에 띄워 놓고 **어디가 먼저 틀어지는지**를 본다.

| 관측 | 결론 |
|---|---|
| 상행만 나쁨, 하행 정상 | **업링크 혼잡** — 영상 4.2 Mbps 가 유력 |
| 상·하행 동시에 나쁨 | **무선 구간 공통** — 음영구간·핸드오버 |
| ping 정상인데 상행만 나쁨 | 브로커 또는 조작자 PC 처리 |
| `min`·`p50` 평탄한데 `p95`·`max` 만 자람 | **패킷 유실 + 재전송** |
| `min`·`p50` 도 같이 상승 | 큐 적체(bufferbloat) 또는 CPU 포화 |
| `Hz` 가 떨어짐 | 지연이 아니라 **손실** |

> `min` 이 평탄한지 보는 것이 핵심 판별법이다. 최선값이 그대로면 경로는 여전히
> 빠르게 배달할 능력이 있다는 뜻이고, 그러면 CPU·큐 문제가 아니다.

---

## 11. 비교용 — 차량 쪽(하행) 실측 기준선

2026-09-16, 케이블 교체 후, 풀스택 + 영상 송출 중.

```
정상 상태 (정차·주행 공통)
  하행 단방향   p50 34~41 ms,  p95 53~60 ms,  100.2 Hz
  1홉(랜)       avg 2.3 ms,  손실 0%
  5G 왕복       avg 29.5 ms, 손실 0%
  업링크 TX     4,200~4,500 kbps
  다운링크 RX     80~170 kbps

음영구간 통과 시 (93분 중 7% 구간)
  하행 단방향   p95 4,206~5,974 ms,  최악 6,129 ms
  수신율        42.7~54.8 Hz  (명령 최대 45% 손실)
  1홉(랜)       2~4 ms 로 정상 유지  ← 랜케이블 무관
  5G 왕복       563~768 ms 로 튐

음영구간 제외 시
  하행 단방향   p95 최악 215 ms,  최악 지연 461 ms,  수신율 99.5 Hz 이상
```

**상행도 같은 크기로 나오는지**가 이번 계측의 핵심 질문이다.

---

## 12. 함정 모음 (9/16에 실제로 겪은 것)

1. **`ping > file` 은 블록 버퍼링된다.**
   파일 크기로 "응답 정지"를 판정하면 약 30초까지 오탐이 난다.
   실제로는 378발 연속 수신·유실 0이었다. → 능동 probe(`ping -c 1`)로 판정할 것.

2. **테스트 종료를 두절로 오인하기 쉽다.**
   조작자가 발행을 멈추면 두절 타이머가 0.5 → 34.5초로 **단조 증가**한다.
   같은 시각 ping 손실 0·RTT 정상이면 네트워크 장애가 아니다.
   **단조 증가 = 발행 중단, 계단형 = 실제 두절.**

3. **`rostopic echo -p > file` 은 버퍼링으로 파일이 안 커진다.**
   `stdbuf -oL` 을 붙일 것.

4. **`rosout.log` 는 rosout 노드 재시작 시 truncate 된다.**
   분석 전 반드시 복사할 것. 9/14 사고 세션 3개가 이렇게 날아갔다
   (각각 1541 / 37 / 286 바이트만 남음).

5. **시계가 틀린 구간의 절대 지연값은 쓰지 말 것.**
   대신 창 안의 퍼짐(`max − min`, `p95 − p50`)을 쓴다. 상수 오프셋은 뺄셈에서 상쇄된다.

---

## 13. 결과 회신

측정 후 아래를 공유해 주면 차량 쪽 데이터와 합쳐 양방향 분석이 가능하다.

- `uplink_delay.csv` (권장 30분 이상, 주행 포함)
- 측정 구간의 `chronyc tracking` 출력 (시작·종료 시점)
- 조작자 → 브로커 `ping` 로그 (`-D` 타임스탬프 포함)
- 측정 중 매뉴얼/원격 전환이 있었다면 그 시각

차량 쪽은 같은 시간대의 하행 지연·링크 상태·제어권 전환을 이미 기록하고 있다.
**같은 시간축에 얹으면 방향별 비대칭이 바로 드러난다.**
