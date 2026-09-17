# Install script for directory: /home/nvidia/tod_kona_ws/src/tod_vehicle/tod_vehicle_bridge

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
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/pkgconfig" TYPE FILE FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_vehicle_bridge/catkin_generated/installspace/tod_vehicle_bridge.pc")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/tod_vehicle_bridge/cmake" TYPE FILE FILES
    "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_vehicle_bridge/catkin_generated/installspace/tod_vehicle_bridgeConfig.cmake"
    "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_vehicle_bridge/catkin_generated/installspace/tod_vehicle_bridgeConfig-version.cmake"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/tod_vehicle_bridge" TYPE FILE FILES "/home/nvidia/tod_kona_ws/src/tod_vehicle/tod_vehicle_bridge/package.xml")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/tod_vehicle_bridge" TYPE PROGRAM FILES "/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_vehicle_bridge/catkin_generated/installspace/nmea_fix_quality_driver.py")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/tod_vehicle_bridge" TYPE DIRECTORY FILES
    "/home/nvidia/tod_kona_ws/src/tod_vehicle/tod_vehicle_bridge/include/tod_vehicle_bridge/"
    "/home/nvidia/tod_kona_ws/src/tod_vehicle/tod_vehicle_bridge/launch"
    )
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for each subdirectory.
  include("/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_vehicle_bridge/src/operator/cmake_install.cmake")
  include("/home/nvidia/tod_kona_ws/build/tod_vehicle/tod_vehicle_bridge/src/vehicle/cmake_install.cmake")

endif()

