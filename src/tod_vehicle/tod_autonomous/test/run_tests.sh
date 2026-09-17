#!/usr/bin/env bash
# ═══════════════════════════════════════════════════════════════════
#  HANDOVER · [정지] 시퀀스 회귀 검증 — 격리된 ROS 마스터에서 실행
#
#  차량 스택(11311)에 붙이면 가짜 pose·명령이 그대로 CAN 으로 나간다.
#  "특정 노드를 안 띄우는 것"은 격리가 아니다 — 마스터를 분리해야 한다
#  (scripts/replay_test.sh 와 같은 이유).
#
#  사용:  ./run_tests.sh [handover|edge|stop|parked|ready|cancel|reengage|dr|panel|interlock|all]
# ═══════════════════════════════════════════════════════════════════
set -u
HERE="$(cd "$(dirname "$0")" && pwd)"
PKG="$(cd "$HERE/.." && pwd)"
WS="$(cd "$PKG/../../.." && pwd)"
WHICH="${1:-all}"
PORT="${REPLAY_PORT:-11312}"

source /opt/ros/noetic/setup.bash
source "$WS/devel/setup.bash"
export ROS_MASTER_URI="http://localhost:${PORT}"
echo "격리 마스터: $ROS_MASTER_URI   (차량 스택 11311 과 분리됨)"

FAIL=0
run_case() {   # $1 = 테스트 파일, $2.. = 추가 rosparam (key=value)
  local TEST="$1"; shift
  local LOG; LOG="$(mktemp -d)"
  roscore -p "$PORT" >"$LOG/core.log" 2>&1 & local CORE=$!
  sleep 4
  rosparam load "$PKG/config/waypoint.yaml"     /waypoint_follower_node
  rosparam load "$PKG/config/sites/ochang.yaml" /waypoint_follower_node
  rosparam set  /waypoint_follower_node/route_dir "$PKG/routes/ochang"
  rosparam set  /waypoint_follower_node/default_route "test_1"
  rosparam set  /waypoint_follower_node/park_min_dwell_s 1.0
  local kv
  for kv in "$@"; do
    rosparam set "/waypoint_follower_node/${kv%%=*}" "${kv#*=}"
  done
  rosrun tod_autonomous waypoint_follower_node.py __name:=waypoint_follower_node \
      >"$LOG/follower.log" 2>&1 & local FOL=$!
  rosrun tod_autonomous mode_manager_node.py __name:=mode_manager_node \
      >"$LOG/mm.log" 2>&1 & local MM=$!
  sleep 5
  echo; echo "───── $(basename "$TEST") ─────"
  python3 "$TEST"; local RC=$?
  [[ $RC -ne 0 ]] && { FAIL=1; echo "  로그: $LOG"; }
  kill $FOL $MM $CORE 2>/dev/null; sleep 1
  kill -9 $FOL $MM $CORE 2>/dev/null; sleep 1
  return $RC
}

[[ "$WHICH" == "all" || "$WHICH" == "handover" ]] && run_case "$HERE/test_handover.py"
# 타임아웃 종단은 기본 60 s 를 기다릴 수 없으므로 낮춰서 확인한다.
[[ "$WHICH" == "all" || "$WHICH" == "edge" ]] && run_case "$HERE/test_handover_edge.py" handover_timeout_s=3.0
[[ "$WHICH" == "all" || "$WHICH" == "stop" ]] && run_case "$HERE/test_stop.py"
# 55 m 완주가 필요해 오래 걸린다 (약 60 s).
[[ "$WHICH" == "all" || "$WHICH" == "parked" ]] && run_case "$HERE/test_parked_to_tod.py"
[[ "$WHICH" == "all" || "$WHICH" == "ready" ]] && run_case "$HERE/test_engage_ready.py"
[[ "$WHICH" == "all" || "$WHICH" == "cancel" ]] && run_case "$HERE/test_handover_cancel.py"
[[ "$WHICH" == "all" || "$WHICH" == "reengage" ]] && run_case "$HERE/test_reengage_after_handover.py"
# DR 폴백. 예산을 줄여 [4] 예산 초과를 빨리 보고, 회복 대기도 짧게 잡는다.
[[ "$WHICH" == "all" || "$WHICH" == "dr" ]] && run_case "$HERE/test_dr_fallback.py" \
    dr_budget_s=6.0 recover_timeout_s=8.0

# 패널 테스트는 follower·mode_manager 없이 돈다 — 패널이 무엇을 발행하는지만
# 본다. 폴백을 빨리 보려고 대기 시간을 줄인다.
run_panel_case() {
  local LOG; LOG="$(mktemp -d)"
  roscore -p "$PORT" >"$LOG/core.log" 2>&1 & local CORE=$!
  sleep 4
  rosparam set /waypoint_panel_node/handover_fallback_s 1.0
  echo; echo "───── test_panel_handover.py ─────"
  QT_QPA_PLATFORM=offscreen python3 "$HERE/test_panel_handover.py"; local RC=$?
  [[ $RC -ne 0 ]] && { FAIL=1; echo "  로그: $LOG"; }
  kill $CORE 2>/dev/null; sleep 1; kill -9 $CORE 2>/dev/null; sleep 1
  return $RC
}
run_bare_case() {   # roscore 만 띄우고 패널만 검증
  local TEST="$1"; shift
  local LOG; LOG="$(mktemp -d)"
  roscore -p "$PORT" >"$LOG/core.log" 2>&1 & local CORE=$!
  sleep 4
  rosparam set /waypoint_panel_node/handover_fallback_s 1.0
  echo; echo "───── $(basename "$TEST") ─────"
  QT_QPA_PLATFORM=offscreen python3 "$TEST"; local RC=$?
  [[ $RC -ne 0 ]] && { FAIL=1; echo "  로그: $LOG"; }
  kill $CORE 2>/dev/null; sleep 1; kill -9 $CORE 2>/dev/null; sleep 1
  return $RC
}
[[ "$WHICH" == "all" || "$WHICH" == "interlock" ]] && run_bare_case "$HERE/test_panel_interlock.py"
[[ "$WHICH" == "all" || "$WHICH" == "panel" ]] && run_panel_case

echo; echo "═══════════════════════════════════════"
[[ $FAIL -eq 0 ]] && echo "전체 통과" || echo "실패 있음"
exit $FAIL
