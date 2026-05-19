# Install script for directory: /home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs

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
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/tcpip_msgs/msg" TYPE FILE FILES
    "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
    "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/status.msg"
    "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_client.msg"
    "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_packet.msg"
    "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_server.msg"
    "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_socket.msg"
    "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_packet.msg"
    "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_socket.msg"
    "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/LinkMetrics.msg"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/tcpip_msgs/srv" TYPE FILE FILES
    "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/close_socket.srv"
    "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/open_udp_socket.srv"
    "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/resolve_ip.srv"
    "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/send_tcp.srv"
    "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_client.srv"
    "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_server.srv"
    "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_client.srv"
    "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_server.srv"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/tcpip_msgs/cmake" TYPE FILE FILES "/home/nvidia/tod_kona_ws/build/nr_v2x/tcpip_msgs/catkin_generated/installspace/tcpip_msgs-msg-paths.cmake")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/include" TYPE DIRECTORY FILES "/home/nvidia/tod_kona_ws/devel/include/tcpip_msgs")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/roseus/ros" TYPE DIRECTORY FILES "/home/nvidia/tod_kona_ws/devel/share/roseus/ros/tcpip_msgs")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/common-lisp/ros" TYPE DIRECTORY FILES "/home/nvidia/tod_kona_ws/devel/share/common-lisp/ros/tcpip_msgs")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/gennodejs/ros" TYPE DIRECTORY FILES "/home/nvidia/tod_kona_ws/devel/share/gennodejs/ros/tcpip_msgs")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  execute_process(COMMAND "/usr/bin/python3" -m compileall "/home/nvidia/tod_kona_ws/devel/lib/python3/dist-packages/tcpip_msgs")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/python3/dist-packages" TYPE DIRECTORY FILES "/home/nvidia/tod_kona_ws/devel/lib/python3/dist-packages/tcpip_msgs")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/pkgconfig" TYPE FILE FILES "/home/nvidia/tod_kona_ws/build/nr_v2x/tcpip_msgs/catkin_generated/installspace/tcpip_msgs.pc")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/tcpip_msgs/cmake" TYPE FILE FILES "/home/nvidia/tod_kona_ws/build/nr_v2x/tcpip_msgs/catkin_generated/installspace/tcpip_msgs-msg-extras.cmake")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/tcpip_msgs/cmake" TYPE FILE FILES
    "/home/nvidia/tod_kona_ws/build/nr_v2x/tcpip_msgs/catkin_generated/installspace/tcpip_msgsConfig.cmake"
    "/home/nvidia/tod_kona_ws/build/nr_v2x/tcpip_msgs/catkin_generated/installspace/tcpip_msgsConfig-version.cmake"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/tcpip_msgs" TYPE FILE FILES "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/package.xml")
endif()

