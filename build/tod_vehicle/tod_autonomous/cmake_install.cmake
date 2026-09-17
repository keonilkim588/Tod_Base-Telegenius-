# Install script for directory: /home/nvidia/tod_kona_ws/src/tod_vehicle/tod_autonomous

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "/home/nvidia/tod_kona_ws/install")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "")
  endif()
  message(STATUS "Install configuration: \"${CMAKE_INSTALL_CONFIG_NAME}\"")
endif()

# Set the component getting installed.
if(NOT CMAKE_INSTALL_COMPONENT)
  if(COMPONENT)
    message(STATUS "Install component: \"${COMPONENT}\"")
    set(CMAKE_INSTALL_COMPONENT "${COMPONENT}")
  else()
    set(CMAKE_INSTALL_COMPONENT)
  endif()
endif()

# Install shared libraries without execute permission?
if(NOT DEFINED CMAKE_INSTALL_SO_NO_EXE)
  set(CMAKE_INSTALL_SO_NO_EXE "1")
endif()

# Is this installation the result of a crosscompile?
if(NOT DEFINED CMAKE_CROSSCOMPILING)
  set(CMAKE_CROSSCOMPILING "FALSE")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/pkgconfig" TYPE FILE FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_autonomous/catkin_generated/installspace/tod_autonomous.pc")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/tod_autonomous/cmake" TYPE FILE FILES
    "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_autonomous/catkin_generated/installspace/tod_autonomousConfig.cmake"
    "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_autonomous/catkin_generated/installspace/tod_autonomousConfig-version.cmake"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/tod_autonomous" TYPE FILE FILES "/home/nvidia/tod_kona_ws/src/tod_vehicle/tod_autonomous/package.xml")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/tod_autonomous" TYPE PROGRAM FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_autonomous/catkin_generated/installspace/waypoint_lib.py")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/tod_autonomous" TYPE PROGRAM FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_autonomous/catkin_generated/installspace/waypoint_recorder_node.py")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/tod_autonomous" TYPE PROGRAM FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_autonomous/catkin_generated/installspace/waypoint_follower_node.py")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/tod_autonomous" TYPE PROGRAM FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_autonomous/catkin_generated/installspace/replay_monitor.py")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/tod_autonomous" TYPE PROGRAM FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_autonomous/catkin_generated/installspace/route_inspect.py")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/tod_autonomous" TYPE PROGRAM FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_autonomous/catkin_generated/installspace/bench_stationary_test.py")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/tod_autonomous" TYPE PROGRAM FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_autonomous/catkin_generated/installspace/can_command_probe.py")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/tod_autonomous" TYPE PROGRAM FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_autonomous/catkin_generated/installspace/can_direct_test.py")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/tod_autonomous" TYPE PROGRAM FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_autonomous/catkin_generated/installspace/waypoint_panel_node.py")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/tod_autonomous" TYPE PROGRAM FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_autonomous/catkin_generated/installspace/localization_node.py")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/tod_autonomous" TYPE PROGRAM FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_autonomous/catkin_generated/installspace/mode_manager_node.py")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/tod_autonomous" TYPE PROGRAM FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_autonomous/catkin_generated/installspace/control_panel_node.py")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/tod_autonomous" TYPE PROGRAM FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_autonomous/catkin_generated/installspace/map_server_node.py")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/tod_autonomous" TYPE PROGRAM FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_autonomous/catkin_generated/installspace/lane_follower_node.py")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/tod_autonomous" TYPE PROGRAM FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_autonomous/catkin_generated/installspace/path_tracker_node.py")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/tod_autonomous" TYPE PROGRAM FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_autonomous/catkin_generated/installspace/goal_manager_node.py")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/tod_autonomous/rviz" TYPE DIRECTORY FILES "/home/nvidia/tod_kona_ws/src/tod_vehicle/tod_autonomous/rviz/")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/tod_autonomous/launch" TYPE DIRECTORY FILES "/home/nvidia/tod_kona_ws/src/tod_vehicle/tod_autonomous/launch/")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/tod_autonomous/config" TYPE DIRECTORY FILES "/home/nvidia/tod_kona_ws/src/tod_vehicle/tod_autonomous/config/")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/tod_autonomous/routes" TYPE DIRECTORY FILES "/home/nvidia/tod_kona_ws/src/tod_vehicle/tod_autonomous/routes/")
endif()

