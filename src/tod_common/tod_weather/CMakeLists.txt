cmake_minimum_required(VERSION 3.0.2)
project(tod_weather)

find_package(catkin REQUIRED COMPONENTS
  rospy roscpp std_msgs message_runtime tod_msgs
)

catkin_package()

catkin_install_python(
  PROGRAMS scripts/weather_kma.py
  DESTINATION ${CATKIN_PACKAGE_BIN_DESTINATION}
)
