# Install script for directory: /home/nvidia/tod_kona_ws/src/tod_vehicle/tod_yolo_vehicle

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
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/pkgconfig" TYPE FILE FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_yolo_vehicle/catkin_generated/installspace/tod_yolo_vehicle.pc")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/tod_yolo_vehicle/cmake" TYPE FILE FILES
    "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_yolo_vehicle/catkin_generated/installspace/tod_yolo_vehicleConfig.cmake"
    "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_yolo_vehicle/catkin_generated/installspace/tod_yolo_vehicleConfig-version.cmake"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/tod_yolo_vehicle" TYPE FILE FILES "/home/nvidia/tod_kona_ws/src/tod_vehicle/tod_yolo_vehicle/package.xml")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/tod_yolo_vehicle" TYPE PROGRAM FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_yolo_vehicle/catkin_generated/installspace/vehicle_yolo_node.py")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/tod_yolo_vehicle" TYPE PROGRAM FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_yolo_vehicle/catkin_generated/installspace/yolo_receiver_node.py")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/tod_yolo_vehicle" TYPE PROGRAM FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_yolo_vehicle/catkin_generated/installspace/sub_operator_forwarder.py")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/tod_yolo_vehicle" TYPE DIRECTORY FILES
    "/home/nvidia/tod_kona_ws/src/tod_vehicle/tod_yolo_vehicle/config"
    "/home/nvidia/tod_kona_ws/src/tod_vehicle/tod_yolo_vehicle/launch"
    )
endif()

