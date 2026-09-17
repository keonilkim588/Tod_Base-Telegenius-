cmake_minimum_required(VERSION 3.0.2)
project(tod_autonomous)

find_package(catkin REQUIRED COMPONENTS
  rospy
  std_msgs
  sensor_msgs
  geometry_msgs
  nav_msgs
  visualization_msgs
  tf2_ros
  tod_msgs
)

catkin_package(
  CATKIN_DEPENDS
    rospy
    std_msgs
    sensor_msgs
    geometry_msgs
    nav_msgs
    visualization_msgs
    tf2_ros
    tod_msgs
)

catkin_install_python(
  PROGRAMS
    # ── waypoint 스택 ──────────────────────────────────────────────
    scripts/waypoint_lib.py
    scripts/waypoint_recorder_node.py
    scripts/waypoint_follower_node.py
    scripts/replay_monitor.py
    scripts/route_inspect.py
    scripts/bench_stationary_test.py
    scripts/can_command_probe.py
    scripts/can_direct_test.py
    scripts/waypoint_panel_node.py
    scripts/localization_node.py
    scripts/mode_manager_node.py
    scripts/control_panel_node.py
    scripts/mileage_logger.py
    # ── 레인렛 스택 (유지, waypoint launch 에서는 미기동) ───────────
    scripts/map_server_node.py
    scripts/lane_follower_node.py
    scripts/path_tracker_node.py
    scripts/goal_manager_node.py
  DESTINATION ${CATKIN_PACKAGE_BIN_DESTINATION}
)

install(DIRECTORY rviz/
  DESTINATION ${CATKIN_PACKAGE_SHARE_DESTINATION}/rviz
)

install(DIRECTORY launch/
  DESTINATION ${CATKIN_PACKAGE_SHARE_DESTINATION}/launch
)

install(DIRECTORY config/
  DESTINATION ${CATKIN_PACKAGE_SHARE_DESTINATION}/config
)

install(DIRECTORY routes/
  DESTINATION ${CATKIN_PACKAGE_SHARE_DESTINATION}/routes
)
