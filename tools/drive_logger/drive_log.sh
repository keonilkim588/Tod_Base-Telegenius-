#!/usr/bin/env bash
# drive_logger — 장거리 주행 기록 (rosbag + GNSS/RTK CSV + 토픽 건전성)
#
#   사용법:  tools/drive_logger/drive_log.sh [태그]
#   중단  :  Ctrl-C  (bag 을 정상 종료하고 요약을 남긴다)
#
# 풀스택이 이미 떠 있는 상태에서 나란히 실행한다. 관측 전용이라 어떤 토픽도
# 발행하지 않고, 시리얼 포트도 열지 않는다.
#
# ★ 카메라(/v4l/camera/image_raw)는 기록하지 않는다 — 1280x720 bgr8 이 29 Hz 라
#   초당 80 MB, 시간당 288 GB 다. 나머지 전부를 합친 것의 수백 배다.

set -u -o pipefail

TAG="${1:-drive}"
WS="/home/nvidia/tod_kona_ws"
ROOT="/home/nvidia/tod_logs"
OUT="${ROOT}/${TAG}_$(date +%Y%m%d_%H%M%S)"

BAG_SPLIT_MB="${BAG_SPLIT_MB:-2048}"   # bag 분할 크기
MIN_FREE_GB="${MIN_FREE_GB:-20}"       # 이 아래로 떨어지면 경고
EXCLUDE_RE="${EXCLUDE_RE:-/v4l/.*}"    # bag 제외 정규식

source /opt/ros/noetic/setup.bash 2>/dev/null
source "${WS}/devel/setup.bash"  2>/dev/null
export ROS_MASTER_URI="${ROS_MASTER_URI:-http://localhost:11311}"

# ── 사전 점검 ────────────────────────────────────────────────────────
if ! rostopic list >/dev/null 2>&1; then
  echo "✗ ROS 마스터에 붙지 못했습니다 (${ROS_MASTER_URI}). 풀스택을 먼저 띄우세요." >&2
  exit 1
fi

FREE_GB=$(df -BG --output=avail /home/nvidia | tail -1 | tr -dc '0-9')
if [ "${FREE_GB}" -lt "${MIN_FREE_GB}" ]; then
  echo "✗ 여유 공간 ${FREE_GB} GB — 임계 ${MIN_FREE_GB} GB 미만. 정리 후 다시 실행하세요." >&2
  exit 1
fi

mkdir -p "${OUT}/bag"

echo "════════════════════════════════════════════════════════"
echo "  기록 시작"
echo "  출력      ${OUT}"
echo "  마스터    ${ROS_MASTER_URI}"
echo "  여유      ${FREE_GB} GB"
echo "  제외      ${EXCLUDE_RE}  (카메라)"
echo "  중단      Ctrl-C"
echo "════════════════════════════════════════════════════════"

BAG_PID=""
MON_PID=""

cleanup() {
  echo ""
  echo "── 종료 중 (bag 을 닫는 중, 잠시 기다리세요) ──"
  [ -n "${MON_PID}" ] && kill -INT  "${MON_PID}" 2>/dev/null
  [ -n "${BAG_PID}" ] && kill -INT  "${BAG_PID}" 2>/dev/null
  # rosbag 은 SIGINT 후 인덱싱에 시간이 걸린다. 넉넉히 기다린다.
  for _ in $(seq 1 60); do
    kill -0 "${BAG_PID}" 2>/dev/null || break
    sleep 1
  done
  kill -0 "${BAG_PID}" 2>/dev/null && kill -TERM "${BAG_PID}" 2>/dev/null
  wait 2>/dev/null

  # .active 가 남았으면 복구를 시도한다
  for b in "${OUT}"/bag/*.bag.active; do
    [ -e "$b" ] || continue
    echo "  미완결 bag 복구: $(basename "$b")"
    rosbag reindex "$b" >/dev/null 2>&1 && mv "$b" "${b%.active}"
  done

  {
    echo ""
    echo "── 종료 요약 ────────────────────────────────"
    echo "종료 시각 : $(date '+%Y-%m-%d %H:%M:%S')"
    echo ""
    echo "[bag]"
    ls -lh "${OUT}/bag" 2>/dev/null | tail -n +2
    echo ""
    echo "[파일 크기]"
    du -sh "${OUT}"/* 2>/dev/null
    echo ""
    echo "[fix 품질 분포]"
    awk -F, 'NR>1 && $8!="" {c[$8]++} END {for (k in c) printf "  %-14s %8d\n", k, c[k]}' \
        "${OUT}/gnss.csv" 2>/dev/null
    echo ""
    echo "[두절 이력]"
    grep -c "두절" "${OUT}/events.log" 2>/dev/null | sed 's/^/  두절 이벤트 /'
  } | tee -a "${OUT}/session.txt"

  echo ""
  echo "✓ 기록 완료 → ${OUT}"
  exit 0
}
trap cleanup INT TERM

# ── rosbag ───────────────────────────────────────────────────────────
rosbag record -a -x "${EXCLUDE_RE}" \
  --lz4 --split --size="${BAG_SPLIT_MB}" \
  -O "${OUT}/bag/${TAG}" \
  __name:=drive_bag_recorder \
  > "${OUT}/rosbag.log" 2>&1 &
BAG_PID=$!

# ── GNSS/RTK/건전성 모니터 ───────────────────────────────────────────
python3 "${WS}/tools/drive_logger/gnss_monitor.py" \
  --out "${OUT}" --min-free-gb "${MIN_FREE_GB}" \
  > "${OUT}/monitor.log" 2>&1 &
MON_PID=$!

sleep 3
if ! kill -0 "${BAG_PID}" 2>/dev/null; then
  echo "✗ rosbag 이 곧바로 죽었습니다. ${OUT}/rosbag.log 를 보세요." >&2
  tail -20 "${OUT}/rosbag.log" >&2
fi
if ! kill -0 "${MON_PID}" 2>/dev/null; then
  echo "✗ 모니터가 곧바로 죽었습니다. ${OUT}/monitor.log 를 보세요." >&2
  tail -20 "${OUT}/monitor.log" >&2
fi

# ── 진행 표시 ────────────────────────────────────────────────────────
while true; do
  sleep 30
  SZ=$(du -sh "${OUT}" 2>/dev/null | cut -f1)
  FREE=$(df -BG --output=avail /home/nvidia | tail -1 | tr -d ' ')
  Q=$(tail -1 "${OUT}/gnss.csv" 2>/dev/null | awk -F, '{print $8" sats="$9" age="$11"s"}')
  DEAD=$(grep -c "두절" "${OUT}/events.log" 2>/dev/null || echo 0)
  printf "\r  %s | 기록 %s | 여유 %s | fix %s | 두절 %s건   " \
         "$(date +%H:%M:%S)" "${SZ:-0}" "${FREE}" "${Q:-대기}" "${DEAD}"
done
