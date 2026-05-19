# generated from genmsg/cmake/pkg-genmsg.cmake.em

message(STATUS "nr_v2x_msgs: 7 messages, 2 services")

set(MSG_I_FLAGS "-Inr_v2x_msgs:/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg;-Istd_msgs:/opt/ros/noetic/share/std_msgs/cmake/../msg")

# Find all generators
find_package(gencpp REQUIRED)
find_package(geneus REQUIRED)
find_package(genlisp REQUIRED)
find_package(gennodejs REQUIRED)
find_package(genpy REQUIRED)

add_custom_target(nr_v2x_msgs_generate_messages ALL)

# verify that message/service dependencies have not changed since configure



get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ControlUnitStatus.msg" NAME_WE)
add_custom_target(_nr_v2x_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "nr_v2x_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ControlUnitStatus.msg" "std_msgs/Header"
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/CommUnitStatus.msg" NAME_WE)
add_custom_target(_nr_v2x_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "nr_v2x_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/CommUnitStatus.msg" "std_msgs/Header"
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemRxStatus.msg" NAME_WE)
add_custom_target(_nr_v2x_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "nr_v2x_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemRxStatus.msg" "std_msgs/Header"
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemTxStatus.msg" NAME_WE)
add_custom_target(_nr_v2x_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "nr_v2x_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemTxStatus.msg" "std_msgs/Header"
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataBase.msg" NAME_WE)
add_custom_target(_nr_v2x_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "nr_v2x_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataBase.msg" ""
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XStat.msg" NAME_WE)
add_custom_target(_nr_v2x_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "nr_v2x_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XStat.msg" "std_msgs/Header"
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataConfig.msg" NAME_WE)
add_custom_target(_nr_v2x_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "nr_v2x_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataConfig.msg" ""
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/Wsr.srv" NAME_WE)
add_custom_target(_nr_v2x_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "nr_v2x_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/Wsr.srv" ""
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/V2XConfig.srv" NAME_WE)
add_custom_target(_nr_v2x_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "nr_v2x_msgs" "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/V2XConfig.srv" ""
)

#
#  langs = gencpp;geneus;genlisp;gennodejs;genpy
#

### Section generating for lang: gencpp
### Generating Messages
_generate_msg_cpp(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ControlUnitStatus.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_cpp(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/CommUnitStatus.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_cpp(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemRxStatus.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_cpp(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemTxStatus.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_cpp(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataBase.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_cpp(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XStat.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_cpp(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataConfig.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/nr_v2x_msgs
)

### Generating Services
_generate_srv_cpp(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/Wsr.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/nr_v2x_msgs
)
_generate_srv_cpp(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/V2XConfig.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/nr_v2x_msgs
)

### Generating Module File
_generate_module_cpp(nr_v2x_msgs
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/nr_v2x_msgs
  "${ALL_GEN_OUTPUT_FILES_cpp}"
)

add_custom_target(nr_v2x_msgs_generate_messages_cpp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_cpp}
)
add_dependencies(nr_v2x_msgs_generate_messages nr_v2x_msgs_generate_messages_cpp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ControlUnitStatus.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_cpp _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/CommUnitStatus.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_cpp _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemRxStatus.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_cpp _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemTxStatus.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_cpp _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataBase.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_cpp _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XStat.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_cpp _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataConfig.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_cpp _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/Wsr.srv" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_cpp _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/V2XConfig.srv" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_cpp _nr_v2x_msgs_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(nr_v2x_msgs_gencpp)
add_dependencies(nr_v2x_msgs_gencpp nr_v2x_msgs_generate_messages_cpp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS nr_v2x_msgs_generate_messages_cpp)

### Section generating for lang: geneus
### Generating Messages
_generate_msg_eus(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ControlUnitStatus.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_eus(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/CommUnitStatus.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_eus(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemRxStatus.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_eus(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemTxStatus.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_eus(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataBase.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_eus(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XStat.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_eus(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataConfig.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/nr_v2x_msgs
)

### Generating Services
_generate_srv_eus(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/Wsr.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/nr_v2x_msgs
)
_generate_srv_eus(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/V2XConfig.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/nr_v2x_msgs
)

### Generating Module File
_generate_module_eus(nr_v2x_msgs
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/nr_v2x_msgs
  "${ALL_GEN_OUTPUT_FILES_eus}"
)

add_custom_target(nr_v2x_msgs_generate_messages_eus
  DEPENDS ${ALL_GEN_OUTPUT_FILES_eus}
)
add_dependencies(nr_v2x_msgs_generate_messages nr_v2x_msgs_generate_messages_eus)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ControlUnitStatus.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_eus _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/CommUnitStatus.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_eus _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemRxStatus.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_eus _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemTxStatus.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_eus _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataBase.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_eus _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XStat.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_eus _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataConfig.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_eus _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/Wsr.srv" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_eus _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/V2XConfig.srv" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_eus _nr_v2x_msgs_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(nr_v2x_msgs_geneus)
add_dependencies(nr_v2x_msgs_geneus nr_v2x_msgs_generate_messages_eus)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS nr_v2x_msgs_generate_messages_eus)

### Section generating for lang: genlisp
### Generating Messages
_generate_msg_lisp(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ControlUnitStatus.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_lisp(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/CommUnitStatus.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_lisp(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemRxStatus.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_lisp(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemTxStatus.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_lisp(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataBase.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_lisp(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XStat.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_lisp(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataConfig.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/nr_v2x_msgs
)

### Generating Services
_generate_srv_lisp(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/Wsr.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/nr_v2x_msgs
)
_generate_srv_lisp(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/V2XConfig.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/nr_v2x_msgs
)

### Generating Module File
_generate_module_lisp(nr_v2x_msgs
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/nr_v2x_msgs
  "${ALL_GEN_OUTPUT_FILES_lisp}"
)

add_custom_target(nr_v2x_msgs_generate_messages_lisp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_lisp}
)
add_dependencies(nr_v2x_msgs_generate_messages nr_v2x_msgs_generate_messages_lisp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ControlUnitStatus.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_lisp _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/CommUnitStatus.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_lisp _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemRxStatus.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_lisp _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemTxStatus.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_lisp _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataBase.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_lisp _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XStat.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_lisp _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataConfig.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_lisp _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/Wsr.srv" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_lisp _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/V2XConfig.srv" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_lisp _nr_v2x_msgs_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(nr_v2x_msgs_genlisp)
add_dependencies(nr_v2x_msgs_genlisp nr_v2x_msgs_generate_messages_lisp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS nr_v2x_msgs_generate_messages_lisp)

### Section generating for lang: gennodejs
### Generating Messages
_generate_msg_nodejs(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ControlUnitStatus.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_nodejs(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/CommUnitStatus.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_nodejs(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemRxStatus.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_nodejs(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemTxStatus.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_nodejs(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataBase.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_nodejs(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XStat.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_nodejs(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataConfig.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/nr_v2x_msgs
)

### Generating Services
_generate_srv_nodejs(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/Wsr.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/nr_v2x_msgs
)
_generate_srv_nodejs(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/V2XConfig.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/nr_v2x_msgs
)

### Generating Module File
_generate_module_nodejs(nr_v2x_msgs
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/nr_v2x_msgs
  "${ALL_GEN_OUTPUT_FILES_nodejs}"
)

add_custom_target(nr_v2x_msgs_generate_messages_nodejs
  DEPENDS ${ALL_GEN_OUTPUT_FILES_nodejs}
)
add_dependencies(nr_v2x_msgs_generate_messages nr_v2x_msgs_generate_messages_nodejs)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ControlUnitStatus.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_nodejs _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/CommUnitStatus.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_nodejs _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemRxStatus.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_nodejs _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemTxStatus.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_nodejs _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataBase.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_nodejs _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XStat.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_nodejs _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataConfig.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_nodejs _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/Wsr.srv" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_nodejs _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/V2XConfig.srv" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_nodejs _nr_v2x_msgs_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(nr_v2x_msgs_gennodejs)
add_dependencies(nr_v2x_msgs_gennodejs nr_v2x_msgs_generate_messages_nodejs)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS nr_v2x_msgs_generate_messages_nodejs)

### Section generating for lang: genpy
### Generating Messages
_generate_msg_py(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ControlUnitStatus.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_py(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/CommUnitStatus.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_py(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemRxStatus.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_py(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemTxStatus.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_py(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataBase.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_py(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XStat.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/nr_v2x_msgs
)
_generate_msg_py(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataConfig.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/nr_v2x_msgs
)

### Generating Services
_generate_srv_py(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/Wsr.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/nr_v2x_msgs
)
_generate_srv_py(nr_v2x_msgs
  "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/V2XConfig.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/nr_v2x_msgs
)

### Generating Module File
_generate_module_py(nr_v2x_msgs
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/nr_v2x_msgs
  "${ALL_GEN_OUTPUT_FILES_py}"
)

add_custom_target(nr_v2x_msgs_generate_messages_py
  DEPENDS ${ALL_GEN_OUTPUT_FILES_py}
)
add_dependencies(nr_v2x_msgs_generate_messages nr_v2x_msgs_generate_messages_py)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ControlUnitStatus.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_py _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/CommUnitStatus.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_py _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemRxStatus.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_py _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/ModemTxStatus.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_py _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataBase.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_py _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XStat.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_py _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/msg/V2XDataConfig.msg" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_py _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/Wsr.srv" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_py _nr_v2x_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/nr_v2x_msgs/srv/V2XConfig.srv" NAME_WE)
add_dependencies(nr_v2x_msgs_generate_messages_py _nr_v2x_msgs_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(nr_v2x_msgs_genpy)
add_dependencies(nr_v2x_msgs_genpy nr_v2x_msgs_generate_messages_py)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS nr_v2x_msgs_generate_messages_py)



if(gencpp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/nr_v2x_msgs)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/nr_v2x_msgs
    DESTINATION ${gencpp_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_cpp)
  add_dependencies(nr_v2x_msgs_generate_messages_cpp std_msgs_generate_messages_cpp)
endif()

if(geneus_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/nr_v2x_msgs)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/nr_v2x_msgs
    DESTINATION ${geneus_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_eus)
  add_dependencies(nr_v2x_msgs_generate_messages_eus std_msgs_generate_messages_eus)
endif()

if(genlisp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/nr_v2x_msgs)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/nr_v2x_msgs
    DESTINATION ${genlisp_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_lisp)
  add_dependencies(nr_v2x_msgs_generate_messages_lisp std_msgs_generate_messages_lisp)
endif()

if(gennodejs_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/nr_v2x_msgs)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/nr_v2x_msgs
    DESTINATION ${gennodejs_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_nodejs)
  add_dependencies(nr_v2x_msgs_generate_messages_nodejs std_msgs_generate_messages_nodejs)
endif()

if(genpy_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/nr_v2x_msgs)
  install(CODE "execute_process(COMMAND \"/usr/bin/python3\" -m compileall \"${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/nr_v2x_msgs\")")
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/nr_v2x_msgs
    DESTINATION ${genpy_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_py)
  add_dependencies(nr_v2x_msgs_generate_messages_py std_msgs_generate_messages_py)
endif()
