# generated from genmsg/cmake/pkg-genmsg.cmake.em

message(STATUS "tcpip_msgs: 9 messages, 8 services")

set(MSG_I_FLAGS "-Itcpip_msgs:/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg")

# Find all generators
find_package(gencpp REQUIRED)
find_package(geneus REQUIRED)
find_package(genlisp REQUIRED)
find_package(gennodejs REQUIRED)
find_package(genpy REQUIRED)

add_custom_target(tcpip_msgs_generate_messages ALL)

# verify that message/service dependencies have not changed since configure



get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg" NAME_WE)
add_custom_target(_tcpip_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tcpip_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg" ""
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/status.msg" NAME_WE)
add_custom_target(_tcpip_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tcpip_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/status.msg" "tcpip_msgs/tcp_server:tcpip_msgs/udp_socket:tcpip_msgs/tcp_client:tcpip_msgs/LinkMetrics:tcpip_msgs/tcp_socket:tcpip_msgs/endpoint"
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_client.msg" NAME_WE)
add_custom_target(_tcpip_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tcpip_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_client.msg" "tcpip_msgs/endpoint"
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_packet.msg" NAME_WE)
add_custom_target(_tcpip_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tcpip_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_packet.msg" ""
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_server.msg" NAME_WE)
add_custom_target(_tcpip_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tcpip_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_server.msg" "tcpip_msgs/endpoint"
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_socket.msg" NAME_WE)
add_custom_target(_tcpip_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tcpip_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_socket.msg" "tcpip_msgs/endpoint"
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_packet.msg" NAME_WE)
add_custom_target(_tcpip_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tcpip_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_packet.msg" "tcpip_msgs/endpoint"
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_socket.msg" NAME_WE)
add_custom_target(_tcpip_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tcpip_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_socket.msg" "tcpip_msgs/endpoint"
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/LinkMetrics.msg" NAME_WE)
add_custom_target(_tcpip_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tcpip_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/LinkMetrics.msg" ""
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/close_socket.srv" NAME_WE)
add_custom_target(_tcpip_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tcpip_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/close_socket.srv" ""
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/open_udp_socket.srv" NAME_WE)
add_custom_target(_tcpip_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tcpip_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/open_udp_socket.srv" "tcpip_msgs/endpoint"
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/resolve_ip.srv" NAME_WE)
add_custom_target(_tcpip_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tcpip_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/resolve_ip.srv" ""
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/send_tcp.srv" NAME_WE)
add_custom_target(_tcpip_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tcpip_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/send_tcp.srv" "tcpip_msgs/tcp_packet"
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_client.srv" NAME_WE)
add_custom_target(_tcpip_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tcpip_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_client.srv" "tcpip_msgs/endpoint"
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_server.srv" NAME_WE)
add_custom_target(_tcpip_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tcpip_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_server.srv" "tcpip_msgs/endpoint"
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_client.srv" NAME_WE)
add_custom_target(_tcpip_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tcpip_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_client.srv" ""
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_server.srv" NAME_WE)
add_custom_target(_tcpip_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tcpip_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_server.srv" ""
)

#
#  langs = gencpp;geneus;genlisp;gennodejs;genpy
#

### Section generating for lang: gencpp
### Generating Messages
_generate_msg_cpp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_cpp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/status.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_server.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_socket.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_client.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/LinkMetrics.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_socket.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_cpp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_client.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_cpp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_packet.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_cpp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_server.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_cpp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_socket.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_cpp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_packet.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_cpp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_socket.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_cpp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/LinkMetrics.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tcpip_msgs
)

### Generating Services
_generate_srv_cpp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/close_socket.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_cpp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/open_udp_socket.srv"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_cpp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/resolve_ip.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_cpp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/send_tcp.srv"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_packet.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_cpp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_client.srv"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_cpp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_server.srv"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_cpp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_client.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_cpp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_server.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tcpip_msgs
)

### Generating Module File
_generate_module_cpp(tcpip_msgs
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tcpip_msgs
  "${ALL_GEN_OUTPUT_FILES_cpp}"
)

add_custom_target(tcpip_msgs_generate_messages_cpp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_cpp}
)
add_dependencies(tcpip_msgs_generate_messages tcpip_msgs_generate_messages_cpp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_cpp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/status.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_cpp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_client.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_cpp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_packet.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_cpp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_server.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_cpp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_socket.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_cpp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_packet.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_cpp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_socket.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_cpp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/LinkMetrics.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_cpp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/close_socket.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_cpp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/open_udp_socket.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_cpp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/resolve_ip.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_cpp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/send_tcp.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_cpp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_client.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_cpp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_server.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_cpp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_client.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_cpp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_server.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_cpp _tcpip_msgs_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(tcpip_msgs_gencpp)
add_dependencies(tcpip_msgs_gencpp tcpip_msgs_generate_messages_cpp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS tcpip_msgs_generate_messages_cpp)

### Section generating for lang: geneus
### Generating Messages
_generate_msg_eus(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_eus(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/status.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_server.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_socket.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_client.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/LinkMetrics.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_socket.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_eus(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_client.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_eus(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_packet.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_eus(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_server.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_eus(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_socket.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_eus(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_packet.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_eus(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_socket.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_eus(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/LinkMetrics.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tcpip_msgs
)

### Generating Services
_generate_srv_eus(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/close_socket.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_eus(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/open_udp_socket.srv"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_eus(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/resolve_ip.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_eus(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/send_tcp.srv"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_packet.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_eus(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_client.srv"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_eus(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_server.srv"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_eus(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_client.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_eus(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_server.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tcpip_msgs
)

### Generating Module File
_generate_module_eus(tcpip_msgs
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tcpip_msgs
  "${ALL_GEN_OUTPUT_FILES_eus}"
)

add_custom_target(tcpip_msgs_generate_messages_eus
  DEPENDS ${ALL_GEN_OUTPUT_FILES_eus}
)
add_dependencies(tcpip_msgs_generate_messages tcpip_msgs_generate_messages_eus)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_eus _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/status.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_eus _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_client.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_eus _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_packet.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_eus _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_server.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_eus _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_socket.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_eus _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_packet.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_eus _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_socket.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_eus _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/LinkMetrics.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_eus _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/close_socket.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_eus _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/open_udp_socket.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_eus _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/resolve_ip.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_eus _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/send_tcp.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_eus _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_client.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_eus _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_server.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_eus _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_client.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_eus _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_server.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_eus _tcpip_msgs_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(tcpip_msgs_geneus)
add_dependencies(tcpip_msgs_geneus tcpip_msgs_generate_messages_eus)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS tcpip_msgs_generate_messages_eus)

### Section generating for lang: genlisp
### Generating Messages
_generate_msg_lisp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_lisp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/status.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_server.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_socket.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_client.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/LinkMetrics.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_socket.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_lisp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_client.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_lisp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_packet.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_lisp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_server.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_lisp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_socket.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_lisp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_packet.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_lisp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_socket.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_lisp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/LinkMetrics.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tcpip_msgs
)

### Generating Services
_generate_srv_lisp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/close_socket.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_lisp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/open_udp_socket.srv"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_lisp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/resolve_ip.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_lisp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/send_tcp.srv"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_packet.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_lisp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_client.srv"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_lisp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_server.srv"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_lisp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_client.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_lisp(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_server.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tcpip_msgs
)

### Generating Module File
_generate_module_lisp(tcpip_msgs
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tcpip_msgs
  "${ALL_GEN_OUTPUT_FILES_lisp}"
)

add_custom_target(tcpip_msgs_generate_messages_lisp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_lisp}
)
add_dependencies(tcpip_msgs_generate_messages tcpip_msgs_generate_messages_lisp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_lisp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/status.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_lisp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_client.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_lisp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_packet.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_lisp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_server.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_lisp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_socket.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_lisp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_packet.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_lisp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_socket.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_lisp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/LinkMetrics.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_lisp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/close_socket.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_lisp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/open_udp_socket.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_lisp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/resolve_ip.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_lisp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/send_tcp.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_lisp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_client.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_lisp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_server.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_lisp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_client.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_lisp _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_server.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_lisp _tcpip_msgs_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(tcpip_msgs_genlisp)
add_dependencies(tcpip_msgs_genlisp tcpip_msgs_generate_messages_lisp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS tcpip_msgs_generate_messages_lisp)

### Section generating for lang: gennodejs
### Generating Messages
_generate_msg_nodejs(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_nodejs(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/status.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_server.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_socket.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_client.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/LinkMetrics.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_socket.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_nodejs(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_client.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_nodejs(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_packet.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_nodejs(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_server.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_nodejs(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_socket.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_nodejs(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_packet.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_nodejs(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_socket.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_nodejs(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/LinkMetrics.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tcpip_msgs
)

### Generating Services
_generate_srv_nodejs(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/close_socket.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_nodejs(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/open_udp_socket.srv"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_nodejs(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/resolve_ip.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_nodejs(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/send_tcp.srv"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_packet.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_nodejs(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_client.srv"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_nodejs(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_server.srv"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_nodejs(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_client.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_nodejs(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_server.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tcpip_msgs
)

### Generating Module File
_generate_module_nodejs(tcpip_msgs
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tcpip_msgs
  "${ALL_GEN_OUTPUT_FILES_nodejs}"
)

add_custom_target(tcpip_msgs_generate_messages_nodejs
  DEPENDS ${ALL_GEN_OUTPUT_FILES_nodejs}
)
add_dependencies(tcpip_msgs_generate_messages tcpip_msgs_generate_messages_nodejs)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_nodejs _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/status.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_nodejs _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_client.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_nodejs _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_packet.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_nodejs _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_server.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_nodejs _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_socket.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_nodejs _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_packet.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_nodejs _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_socket.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_nodejs _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/LinkMetrics.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_nodejs _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/close_socket.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_nodejs _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/open_udp_socket.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_nodejs _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/resolve_ip.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_nodejs _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/send_tcp.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_nodejs _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_client.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_nodejs _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_server.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_nodejs _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_client.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_nodejs _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_server.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_nodejs _tcpip_msgs_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(tcpip_msgs_gennodejs)
add_dependencies(tcpip_msgs_gennodejs tcpip_msgs_generate_messages_nodejs)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS tcpip_msgs_generate_messages_nodejs)

### Section generating for lang: genpy
### Generating Messages
_generate_msg_py(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_py(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/status.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_server.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_socket.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_client.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/LinkMetrics.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_socket.msg;/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_py(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_client.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_py(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_packet.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_py(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_server.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_py(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_socket.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_py(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_packet.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_py(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_socket.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tcpip_msgs
)
_generate_msg_py(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/LinkMetrics.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tcpip_msgs
)

### Generating Services
_generate_srv_py(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/close_socket.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_py(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/open_udp_socket.srv"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_py(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/resolve_ip.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_py(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/send_tcp.srv"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_packet.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_py(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_client.srv"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_py(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_server.srv"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_py(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_client.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tcpip_msgs
)
_generate_srv_py(tcpip_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_server.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tcpip_msgs
)

### Generating Module File
_generate_module_py(tcpip_msgs
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tcpip_msgs
  "${ALL_GEN_OUTPUT_FILES_py}"
)

add_custom_target(tcpip_msgs_generate_messages_py
  DEPENDS ${ALL_GEN_OUTPUT_FILES_py}
)
add_dependencies(tcpip_msgs_generate_messages tcpip_msgs_generate_messages_py)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/endpoint.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_py _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/status.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_py _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_client.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_py _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_packet.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_py _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_server.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_py _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/tcp_socket.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_py _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_packet.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_py _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/udp_socket.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_py _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/msg/LinkMetrics.msg" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_py _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/close_socket.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_py _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/open_udp_socket.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_py _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/resolve_ip.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_py _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/send_tcp.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_py _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_client.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_py _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/start_tcp_server.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_py _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_client.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_py _tcpip_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/tcpip_msgs/srv/stop_tcp_server.srv" NAME_WE)
add_dependencies(tcpip_msgs_generate_messages_py _tcpip_msgs_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(tcpip_msgs_genpy)
add_dependencies(tcpip_msgs_genpy tcpip_msgs_generate_messages_py)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS tcpip_msgs_generate_messages_py)



if(gencpp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tcpip_msgs)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tcpip_msgs
    DESTINATION ${gencpp_INSTALL_DIR}
  )
endif()

if(geneus_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tcpip_msgs)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tcpip_msgs
    DESTINATION ${geneus_INSTALL_DIR}
  )
endif()

if(genlisp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tcpip_msgs)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tcpip_msgs
    DESTINATION ${genlisp_INSTALL_DIR}
  )
endif()

if(gennodejs_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tcpip_msgs)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tcpip_msgs
    DESTINATION ${gennodejs_INSTALL_DIR}
  )
endif()

if(genpy_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tcpip_msgs)
  install(CODE "execute_process(COMMAND \"/usr/bin/python3\" -m compileall \"${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tcpip_msgs\")")
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tcpip_msgs
    DESTINATION ${genpy_INSTALL_DIR}
  )
endif()
