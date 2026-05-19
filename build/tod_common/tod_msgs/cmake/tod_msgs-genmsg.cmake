# generated from genmsg/cmake/pkg-genmsg.cmake.em

message(STATUS "tod_msgs: 8 messages, 1 services")

set(MSG_I_FLAGS "-Itod_msgs:/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg;-Igeometry_msgs:/opt/ros/noetic/share/geometry_msgs/cmake/../msg;-Isensor_msgs:/opt/ros/noetic/share/sensor_msgs/cmake/../msg;-Istd_msgs:/opt/ros/noetic/share/std_msgs/cmake/../msg")

# Find all generators
find_package(gencpp REQUIRED)
find_package(geneus REQUIRED)
find_package(genlisp REQUIRED)
find_package(gennodejs REQUIRED)
find_package(genpy REQUIRED)

add_custom_target(tod_msgs_generate_messages ALL)

# verify that message/service dependencies have not changed since configure



get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ControlCmd.msg" NAME_WE)
add_custom_target(_tod_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tod_msgs" "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ControlCmd.msg" "tod_msgs/RawControlCommand:std_msgs/Header:tod_msgs/TurnSignal:tod_msgs/Shift"
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Status.msg" NAME_WE)
add_custom_target(_tod_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tod_msgs" "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Status.msg" "std_msgs/Header"
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ProbeVehicleData.msg" NAME_WE)
add_custom_target(_tod_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tod_msgs" "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ProbeVehicleData.msg" "std_msgs/Header"
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/SafetyDriverStatus.msg" NAME_WE)
add_custom_target(_tod_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tod_msgs" "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/SafetyDriverStatus.msg" ""
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/RawControlCommand.msg" NAME_WE)
add_custom_target(_tod_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tod_msgs" "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/RawControlCommand.msg" ""
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Shift.msg" NAME_WE)
add_custom_target(_tod_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tod_msgs" "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Shift.msg" ""
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/TurnSignal.msg" NAME_WE)
add_custom_target(_tod_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tod_msgs" "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/TurnSignal.msg" ""
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Weather.msg" NAME_WE)
add_custom_target(_tod_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tod_msgs" "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Weather.msg" ""
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/srv/InputDevice.srv" NAME_WE)
add_custom_target(_tod_msgs_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tod_msgs" "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/srv/InputDevice.srv" ""
)

#
#  langs = gencpp;geneus;genlisp;gennodejs;genpy
#

### Section generating for lang: gencpp
### Generating Messages
_generate_msg_cpp(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ControlCmd.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/RawControlCommand.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/TurnSignal.msg;/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Shift.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tod_msgs
)
_generate_msg_cpp(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Status.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tod_msgs
)
_generate_msg_cpp(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ProbeVehicleData.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tod_msgs
)
_generate_msg_cpp(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/SafetyDriverStatus.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tod_msgs
)
_generate_msg_cpp(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/RawControlCommand.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tod_msgs
)
_generate_msg_cpp(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Shift.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tod_msgs
)
_generate_msg_cpp(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/TurnSignal.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tod_msgs
)
_generate_msg_cpp(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Weather.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tod_msgs
)

### Generating Services
_generate_srv_cpp(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/srv/InputDevice.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tod_msgs
)

### Generating Module File
_generate_module_cpp(tod_msgs
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tod_msgs
  "${ALL_GEN_OUTPUT_FILES_cpp}"
)

add_custom_target(tod_msgs_generate_messages_cpp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_cpp}
)
add_dependencies(tod_msgs_generate_messages tod_msgs_generate_messages_cpp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ControlCmd.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_cpp _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Status.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_cpp _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ProbeVehicleData.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_cpp _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/SafetyDriverStatus.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_cpp _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/RawControlCommand.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_cpp _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Shift.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_cpp _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/TurnSignal.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_cpp _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Weather.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_cpp _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/srv/InputDevice.srv" NAME_WE)
add_dependencies(tod_msgs_generate_messages_cpp _tod_msgs_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(tod_msgs_gencpp)
add_dependencies(tod_msgs_gencpp tod_msgs_generate_messages_cpp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS tod_msgs_generate_messages_cpp)

### Section generating for lang: geneus
### Generating Messages
_generate_msg_eus(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ControlCmd.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/RawControlCommand.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/TurnSignal.msg;/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Shift.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tod_msgs
)
_generate_msg_eus(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Status.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tod_msgs
)
_generate_msg_eus(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ProbeVehicleData.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tod_msgs
)
_generate_msg_eus(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/SafetyDriverStatus.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tod_msgs
)
_generate_msg_eus(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/RawControlCommand.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tod_msgs
)
_generate_msg_eus(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Shift.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tod_msgs
)
_generate_msg_eus(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/TurnSignal.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tod_msgs
)
_generate_msg_eus(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Weather.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tod_msgs
)

### Generating Services
_generate_srv_eus(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/srv/InputDevice.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tod_msgs
)

### Generating Module File
_generate_module_eus(tod_msgs
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tod_msgs
  "${ALL_GEN_OUTPUT_FILES_eus}"
)

add_custom_target(tod_msgs_generate_messages_eus
  DEPENDS ${ALL_GEN_OUTPUT_FILES_eus}
)
add_dependencies(tod_msgs_generate_messages tod_msgs_generate_messages_eus)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ControlCmd.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_eus _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Status.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_eus _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ProbeVehicleData.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_eus _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/SafetyDriverStatus.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_eus _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/RawControlCommand.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_eus _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Shift.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_eus _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/TurnSignal.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_eus _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Weather.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_eus _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/srv/InputDevice.srv" NAME_WE)
add_dependencies(tod_msgs_generate_messages_eus _tod_msgs_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(tod_msgs_geneus)
add_dependencies(tod_msgs_geneus tod_msgs_generate_messages_eus)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS tod_msgs_generate_messages_eus)

### Section generating for lang: genlisp
### Generating Messages
_generate_msg_lisp(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ControlCmd.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/RawControlCommand.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/TurnSignal.msg;/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Shift.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tod_msgs
)
_generate_msg_lisp(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Status.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tod_msgs
)
_generate_msg_lisp(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ProbeVehicleData.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tod_msgs
)
_generate_msg_lisp(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/SafetyDriverStatus.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tod_msgs
)
_generate_msg_lisp(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/RawControlCommand.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tod_msgs
)
_generate_msg_lisp(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Shift.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tod_msgs
)
_generate_msg_lisp(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/TurnSignal.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tod_msgs
)
_generate_msg_lisp(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Weather.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tod_msgs
)

### Generating Services
_generate_srv_lisp(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/srv/InputDevice.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tod_msgs
)

### Generating Module File
_generate_module_lisp(tod_msgs
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tod_msgs
  "${ALL_GEN_OUTPUT_FILES_lisp}"
)

add_custom_target(tod_msgs_generate_messages_lisp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_lisp}
)
add_dependencies(tod_msgs_generate_messages tod_msgs_generate_messages_lisp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ControlCmd.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_lisp _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Status.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_lisp _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ProbeVehicleData.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_lisp _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/SafetyDriverStatus.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_lisp _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/RawControlCommand.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_lisp _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Shift.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_lisp _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/TurnSignal.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_lisp _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Weather.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_lisp _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/srv/InputDevice.srv" NAME_WE)
add_dependencies(tod_msgs_generate_messages_lisp _tod_msgs_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(tod_msgs_genlisp)
add_dependencies(tod_msgs_genlisp tod_msgs_generate_messages_lisp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS tod_msgs_generate_messages_lisp)

### Section generating for lang: gennodejs
### Generating Messages
_generate_msg_nodejs(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ControlCmd.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/RawControlCommand.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/TurnSignal.msg;/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Shift.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tod_msgs
)
_generate_msg_nodejs(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Status.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tod_msgs
)
_generate_msg_nodejs(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ProbeVehicleData.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tod_msgs
)
_generate_msg_nodejs(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/SafetyDriverStatus.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tod_msgs
)
_generate_msg_nodejs(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/RawControlCommand.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tod_msgs
)
_generate_msg_nodejs(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Shift.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tod_msgs
)
_generate_msg_nodejs(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/TurnSignal.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tod_msgs
)
_generate_msg_nodejs(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Weather.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tod_msgs
)

### Generating Services
_generate_srv_nodejs(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/srv/InputDevice.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tod_msgs
)

### Generating Module File
_generate_module_nodejs(tod_msgs
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tod_msgs
  "${ALL_GEN_OUTPUT_FILES_nodejs}"
)

add_custom_target(tod_msgs_generate_messages_nodejs
  DEPENDS ${ALL_GEN_OUTPUT_FILES_nodejs}
)
add_dependencies(tod_msgs_generate_messages tod_msgs_generate_messages_nodejs)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ControlCmd.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_nodejs _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Status.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_nodejs _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ProbeVehicleData.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_nodejs _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/SafetyDriverStatus.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_nodejs _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/RawControlCommand.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_nodejs _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Shift.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_nodejs _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/TurnSignal.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_nodejs _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Weather.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_nodejs _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/srv/InputDevice.srv" NAME_WE)
add_dependencies(tod_msgs_generate_messages_nodejs _tod_msgs_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(tod_msgs_gennodejs)
add_dependencies(tod_msgs_gennodejs tod_msgs_generate_messages_nodejs)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS tod_msgs_generate_messages_nodejs)

### Section generating for lang: genpy
### Generating Messages
_generate_msg_py(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ControlCmd.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/RawControlCommand.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/TurnSignal.msg;/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Shift.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tod_msgs
)
_generate_msg_py(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Status.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tod_msgs
)
_generate_msg_py(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ProbeVehicleData.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tod_msgs
)
_generate_msg_py(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/SafetyDriverStatus.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tod_msgs
)
_generate_msg_py(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/RawControlCommand.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tod_msgs
)
_generate_msg_py(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Shift.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tod_msgs
)
_generate_msg_py(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/TurnSignal.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tod_msgs
)
_generate_msg_py(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Weather.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tod_msgs
)

### Generating Services
_generate_srv_py(tod_msgs
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/srv/InputDevice.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tod_msgs
)

### Generating Module File
_generate_module_py(tod_msgs
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tod_msgs
  "${ALL_GEN_OUTPUT_FILES_py}"
)

add_custom_target(tod_msgs_generate_messages_py
  DEPENDS ${ALL_GEN_OUTPUT_FILES_py}
)
add_dependencies(tod_msgs_generate_messages tod_msgs_generate_messages_py)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ControlCmd.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_py _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Status.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_py _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/ProbeVehicleData.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_py _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/SafetyDriverStatus.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_py _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/RawControlCommand.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_py _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Shift.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_py _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/TurnSignal.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_py _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/msg/Weather.msg" NAME_WE)
add_dependencies(tod_msgs_generate_messages_py _tod_msgs_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_msgs/srv/InputDevice.srv" NAME_WE)
add_dependencies(tod_msgs_generate_messages_py _tod_msgs_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(tod_msgs_genpy)
add_dependencies(tod_msgs_genpy tod_msgs_generate_messages_py)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS tod_msgs_generate_messages_py)



if(gencpp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tod_msgs)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tod_msgs
    DESTINATION ${gencpp_INSTALL_DIR}
  )
endif()
if(TARGET geometry_msgs_generate_messages_cpp)
  add_dependencies(tod_msgs_generate_messages_cpp geometry_msgs_generate_messages_cpp)
endif()
if(TARGET sensor_msgs_generate_messages_cpp)
  add_dependencies(tod_msgs_generate_messages_cpp sensor_msgs_generate_messages_cpp)
endif()
if(TARGET std_msgs_generate_messages_cpp)
  add_dependencies(tod_msgs_generate_messages_cpp std_msgs_generate_messages_cpp)
endif()

if(geneus_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tod_msgs)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tod_msgs
    DESTINATION ${geneus_INSTALL_DIR}
  )
endif()
if(TARGET geometry_msgs_generate_messages_eus)
  add_dependencies(tod_msgs_generate_messages_eus geometry_msgs_generate_messages_eus)
endif()
if(TARGET sensor_msgs_generate_messages_eus)
  add_dependencies(tod_msgs_generate_messages_eus sensor_msgs_generate_messages_eus)
endif()
if(TARGET std_msgs_generate_messages_eus)
  add_dependencies(tod_msgs_generate_messages_eus std_msgs_generate_messages_eus)
endif()

if(genlisp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tod_msgs)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tod_msgs
    DESTINATION ${genlisp_INSTALL_DIR}
  )
endif()
if(TARGET geometry_msgs_generate_messages_lisp)
  add_dependencies(tod_msgs_generate_messages_lisp geometry_msgs_generate_messages_lisp)
endif()
if(TARGET sensor_msgs_generate_messages_lisp)
  add_dependencies(tod_msgs_generate_messages_lisp sensor_msgs_generate_messages_lisp)
endif()
if(TARGET std_msgs_generate_messages_lisp)
  add_dependencies(tod_msgs_generate_messages_lisp std_msgs_generate_messages_lisp)
endif()

if(gennodejs_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tod_msgs)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tod_msgs
    DESTINATION ${gennodejs_INSTALL_DIR}
  )
endif()
if(TARGET geometry_msgs_generate_messages_nodejs)
  add_dependencies(tod_msgs_generate_messages_nodejs geometry_msgs_generate_messages_nodejs)
endif()
if(TARGET sensor_msgs_generate_messages_nodejs)
  add_dependencies(tod_msgs_generate_messages_nodejs sensor_msgs_generate_messages_nodejs)
endif()
if(TARGET std_msgs_generate_messages_nodejs)
  add_dependencies(tod_msgs_generate_messages_nodejs std_msgs_generate_messages_nodejs)
endif()

if(genpy_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tod_msgs)
  install(CODE "execute_process(COMMAND \"/usr/bin/python3\" -m compileall \"${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tod_msgs\")")
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tod_msgs
    DESTINATION ${genpy_INSTALL_DIR}
  )
endif()
if(TARGET geometry_msgs_generate_messages_py)
  add_dependencies(tod_msgs_generate_messages_py geometry_msgs_generate_messages_py)
endif()
if(TARGET sensor_msgs_generate_messages_py)
  add_dependencies(tod_msgs_generate_messages_py sensor_msgs_generate_messages_py)
endif()
if(TARGET std_msgs_generate_messages_py)
  add_dependencies(tod_msgs_generate_messages_py std_msgs_generate_messages_py)
endif()
