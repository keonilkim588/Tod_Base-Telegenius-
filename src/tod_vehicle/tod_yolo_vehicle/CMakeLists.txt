cmake_minimum_required(VERSION 3.0.2)
project(tod_yolo_vehicle)

find_package(catkin REQUIRED COMPONENTS
  rospy
  std_msgs
  sensor_msgs
  tod_msgs
  tod_yolo
)

catkin_package(
  CATKIN_DEPENDS
    rospy
    std_msgs
    sensor_msgs
    tod_msgs
    tod_yolo
)

catkin_install_python(
  PROGRAMS
    scripts/vehicle_yolo_node.py
    scripts/yolo_receiver_node.py
    scripts/sub_operator_forwarder.py
  DESTINATION ${CATKIN_PACKAGE_BIN_DESTINATION}
)

install(DIRECTORY config launch
  DESTINATION ${CATKIN_PACKAGE_SHARE_DESTINATION}
)
