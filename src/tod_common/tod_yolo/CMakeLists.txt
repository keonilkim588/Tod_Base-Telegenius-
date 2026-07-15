cmake_minimum_required(VERSION 3.0.2)
project(tod_yolo)

find_package(catkin REQUIRED COMPONENTS
  message_generation
  std_msgs
)

add_message_files(
  FILES
    BoundingBox.msg
    BoundingBoxes.msg
    DetectionGPS.msg
    DetectionsGPS.msg
)

generate_messages(
  DEPENDENCIES
    std_msgs
)

catkin_package(
  CATKIN_DEPENDS
    message_runtime
    std_msgs
)
