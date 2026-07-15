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
    scripts/localization_node.py
    scripts/map_server_node.py
    scripts/lane_follower_node.py
    scripts/path_tracker_node.py
    scripts/mode_manager_node.py
    scripts/goal_manager_node.py
    scripts/control_panel_node.py
  DESTINATION ${CATKIN_PACKAGE_BIN_DESTINATION}
)

install(DIRECTORY rviz/
  DESTINATION ${CATKIN_PACKAGE_SHARE_DESTINATION}/rviz
)
