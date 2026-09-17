#!/bin/bash
# link_monitor.sh — TOD 통신 링크 계층별 계측
#
#   사용:  ./link_monitor.sh [지속시간_분]        기본 60분
#          ./link_monitor.sh 30
#          Ctrl+C 로 언제든 중단 (그때까지 수집분은 보존됨)
#
# 계층을 분리해서 동시에 잰다. 이게 핵심이다 —
# 전 구간 측정만으로는 랜케이블·5G·브로커 중 어디가 범인인지 못 가린다.
#
#   차량 ─[랜케이블]─ 5G라우터 ─(사설 5G)─ 브로커 ─ 조작자
#        └ 1홉 ping ┘ └────── 전구간 ping ──────┘
#        └ 링크속도/CRC ┘
#        제어 지연은 CorrectionAlgorithm 이 rosout 에 남긴다 (전 구간, 응용계층)
#
# ★ 세션 자동 탐지 (2026-09-17 에 이것 때문에 틀렸다)
#   `ls -dt ~/.ros/log/*/ | head -1` 로 고르면 안 된다.
#   테스트로 잠깐 띄운 노드도 세션 디렉터리를 만들기 때문에,
#   수정시각만 보면 3 KB 짜리 껍데기를 실제 스택으로 착각한다.
#   → rosout.log 가 가장 **큰** 세션을 고르고, 실제로 cpp:296 이
#     들어있는지 확인한다.

set -u
MIN="${1:-60}"
OUT="$(cd "$(dirname "$0")" && pwd)/data"
TS=$(date +%Y%m%d_%H%M%S)
mkdir -p "$OUT"

ROUTER="${ROUTER_IP:-192.168.225.1}"
BROKER="${BROKER_IP:-220.90.18.52}"

# ── 실제 스택 세션 찾기 ──────────────────────────────────────────────
pick_session() {
  local best="" bestsz=0 f sz
  for d in "$HOME"/.ros/log/*/; do
    f="$d/rosout.log"; [ -f "$f" ] || continue
    sz=$(stat -c %s "$f")
    [ "$sz" -gt "$bestsz" ] && { bestsz=$sz; best=$d; }
  done
  echo "$best"
}
SESS=$(pick_session)
RO="$SESS/rosout.log"

echo "════ TOD 링크 계측 시작  $(date +%H:%M:%S)  ${MIN}분 ════"
echo "  1홉    : $ROUTER"
echo "  전구간 : $BROKER"
if [ -n "$SESS" ] && grep -aq "cpp:296" "$RO" 2>/dev/null; then
  echo "  ROS 세션: $(basename "$SESS")  ($(stat -c %s "$RO") B, 지연통계 있음)"
else
  echo "  ROS 세션: $(basename "${SESS:-없음}")  ⚠ 지연통계 없음 — 조작자 미연결이거나 스택 미기동"
fi
echo "  저장   : $OUT/${TS}_*"
echo

ping -D -i 0.5 -W 2 "$BROKER" > "$OUT/${TS}_ping_broker.txt" 2>&1 & PB=$!
ping -D -i 0.5 -W 2 "$ROUTER" > "$OUT/${TS}_ping_router.txt" 2>&1 & PR=$!
echo "epoch,speed,crc,rx_bytes,tx_bytes" > "$OUT/${TS}_link.csv"

finish() {
  kill $PB $PR 2>/dev/null
  # 제어 지연을 CSV 로 추출해 보존 (rosout 은 rosout 재시작 시 truncate 된다)
  if [ -n "$SESS" ] && [ -f "$RO" ]; then
    gzip -c "$RO" > "$OUT/${TS}_rosout.log.gz"
    python3 - "$RO" "$OUT/${TS}" <<'PY' 2>/dev/null
import re,sys,datetime
ro,pre=sys.argv[1],sys.argv[2]
pat=re.compile(r'^(\d{10}\.\d+) INFO .*cpp:296.*n=(\d+) min=(-?[\d.]+) p50=(-?[\d.]+) p95=(-?[\d.]+) max=(-?[\d.]+) mean=(-?[\d.]+) \| ([\d.]+) Hz \| neg=([\d.]+)% missing_stamp=(\d+) \| speed=([\d.]+)')
cut=re.compile(r'^(\d{10}\.\d+) WARN .*cpp:214.*?([\d.]+) s ')
R=[];C=[]
for ln in open(ro,errors='replace'):
    m=pat.match(ln);  R.append(m.groups()) if m else None
    c=cut.match(ln);  C.append(c.groups()) if c else None
iso=lambda e: datetime.datetime.fromtimestamp(float(e)).isoformat(timespec='seconds')
with open(pre+"_delay_stats.csv","w") as f:
    f.write("epoch,iso,n,min_ms,p50_ms,p95_ms,max_ms,mean_ms,hz,neg_pct,missing_stamp,speed_mps\n")
    for g in R: f.write(f"{g[0]},{iso(g[0])},{','.join(g[1:])}\n")
with open(pre+"_outages.csv","w") as f:
    f.write("epoch,iso,outage_sec\n")
    for g in C: f.write(f"{g[0]},{iso(g[0])},{g[1]}\n")
print(f"  제어 지연 {len(R)}행 / 명령 두절 {len(C)}건 추출")
PY
  fi
  echo
  echo "════ 종료  $(date +%H:%M:%S) ════"
  "$(dirname "$0")/link_report.py" "$OUT/${TS}" 2>/dev/null
  exit 0
}
trap finish INT TERM

END=$(( $(date +%s) + MIN*60 ))
while [ "$(date +%s)" -lt "$END" ]; do
  echo "$(date +%s),$(cat /sys/class/net/eth0/speed 2>/dev/null),$(ethtool -S eth0 2>/dev/null | awk '/rx_crc_errors/{print $2}'),$(cat /sys/class/net/eth0/statistics/rx_bytes),$(cat /sys/class/net/eth0/statistics/tx_bytes)" >> "$OUT/${TS}_link.csv"
  sleep 2
done
finish
