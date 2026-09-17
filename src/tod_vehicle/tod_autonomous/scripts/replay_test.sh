#!/usr/bin/env bash
# ═══════════════════════════════════════════════════════════════════
#  자기재생 검증 — 격리된 ROS 마스터에서 실행
#
#  차량 스택(vehicle.launch)이 떠 있는 마스터(11311)에 붙으면
#    · localization_node 이름 충돌로 기존 노드가 교체·종료된다
#    · 이미 실행 중인 mode_manager 가 control_cmd 를 CAN 으로 넘긴다
#    · /use_sim_time 전역 파라미터가 기존 스택을 오염시킨다
#  "특정 노드를 안 띄우는 것"은 격리가 아니다. 마스터를 분리해야 한다.
#
#  사용:  ./replay_test.sh <route_name> <bag_path> [duration_s]
#  예:    ./replay_test.sh straight_a ~/tod_kona_ws/straight_a.bag
# ═══════════════════════════════════════════════════════════════════
set -u

ROUTE="${1:-straight_a}"
BAG="${2:-$HOME/tod_kona_ws/straight_a.bag}"
DUR="${3:-0}"                      # 0 = bag 길이 + 15초 자동
PORT="${REPLAY_PORT:-11312}"       # 차량 스택(11311)과 분리

if [[ ! -f "$BAG" ]]; then echo "bag 없음: $BAG" >&2; exit 1; fi

source /opt/ros/noetic/setup.bash
source "$HOME/tod_kona_ws/devel/setup.bash"

export ROS_MASTER_URI="http://localhost:${PORT}"
echo "격리 마스터: $ROS_MASTER_URI   (차량 스택 11311 과 분리됨)"

if [[ "$DUR" == "0" ]]; then
  BAGDUR=$(rosbag info -y -k duration "$BAG" 2>/dev/null || echo 120)
  DUR=$(python3 -c "print(int(float('$BAGDUR'))+15)")
fi
echo "경로: $ROUTE   bag: $BAG   측정: ${DUR}s"

cleanup() {
  echo; echo "정리 중..."
  kill ${LAUNCH_PID:-} ${MON_PID:-} ${PLAY_PID:-} 2>/dev/null
  sleep 1
  kill ${CORE_PID:-} 2>/dev/null
  sleep 1
  echo "완료"
}
trap cleanup EXIT INT TERM

roscore -p "$PORT" >/tmp/replay_roscore.log 2>&1 &
CORE_PID=$!
for _ in $(seq 1 30); do rostopic list >/dev/null 2>&1 && break; sleep 0.5; done
rostopic list >/dev/null 2>&1 || { echo "roscore 기동 실패" >&2; exit 1; }

roslaunch tod_autonomous waypoint_autonomous.launch \
    mode:=replay route:="$ROUTE" use_rviz:=false use_panel:=false \
    >/tmp/replay_launch.log 2>&1 &
LAUNCH_PID=$!
sleep 6

MONITOR="${REPLAY_MONITOR:-$(dirname "$0")/replay_monitor.py}"
if [[ -f "$MONITOR" ]]; then
  python3 "$MONITOR" "$DUR" &
  MON_PID=$!
else
  echo "(모니터 스크립트 없음 — 토픽만 재생)"
  MON_PID=""
fi
sleep 2

rostopic pub -1 /autonomous/enable std_msgs/Bool "data: true" >/dev/null 2>&1
sleep 1

echo "재생 시작..."
rosbag play --clock "$BAG" >/tmp/replay_play.log 2>&1 &
PLAY_PID=$!

[[ -n "${MON_PID:-}" ]] && wait $MON_PID
kill $PLAY_PID 2>/dev/null
