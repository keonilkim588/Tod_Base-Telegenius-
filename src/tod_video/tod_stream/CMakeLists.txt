cmake_minimum_required(VERSION 3.0.2)
project(tod_stream)

## =========================
## Dependencies
## =========================
find_package(catkin REQUIRED COMPONENTS
  roscpp
  sensor_msgs
  cv_bridge
  image_transport
  tod_msgs
)

find_package(OpenCV 4 REQUIRED)
# Boost.Filesystem을 쓰고 있으므로 링크 필요
find_package(Boost REQUIRED COMPONENTS filesystem)

## =========================
## Catkin package
## =========================
catkin_package(
  CATKIN_DEPENDS roscpp sensor_msgs cv_bridge image_transport tod_msgs
)

## =========================
## Build options
## =========================
set(CMAKE_CXX_STANDARD 14)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

## 포함 경로
include_directories(
  include
  ${catkin_INCLUDE_DIRS}
  ${OpenCV_INCLUDE_DIRS}
  ${Boost_INCLUDE_DIRS}
)

## =========================
## Executables
## =========================
# stream_client
add_executable(stream_client
  src/stream_client_node.cpp
  src/stream_client.cpp
)

add_dependencies(stream_client
  ${${PROJECT_NAME}_EXPORTED_TARGETS}
  ${catkin_EXPORTED_TARGETS}
)

target_link_libraries(stream_client
  ${catkin_LIBRARIES}
  ${OpenCV_LIBRARIES}
  ${Boost_FILESYSTEM_LIBRARY}
)

## =========================
## Install
## =========================
install(TARGETS stream_client
  RUNTIME DESTINATION ${CATKIN_PACKAGE_BIN_DESTINATION}
)

install(DIRECTORY include/${PROJECT_NAME}/
  DESTINATION ${CATKIN_PACKAGE_INCLUDE_DESTINATION}
)
