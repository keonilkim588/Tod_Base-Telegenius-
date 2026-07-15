# generated from genmsg/cmake/pkg-genmsg.cmake.em

message(STATUS "tod_yolo: 4 messages, 0 services")

set(MSG_I_FLAGS "-Itod_yolo:/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg;-Istd_msgs:/opt/ros/noetic/share/std_msgs/cmake/../msg")

# Find all generators
find_package(gencpp REQUIRED)
find_package(geneus REQUIRED)
find_package(genlisp REQUIRED)
find_package(gennodejs REQUIRED)
find_package(genpy REQUIRED)

add_custom_target(tod_yolo_generate_messages ALL)

# verify that message/service dependencies have not changed since configure



get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBox.msg" NAME_WE)
add_custom_target(_tod_yolo_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tod_yolo" "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBox.msg" ""
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBoxes.msg" NAME_WE)
add_custom_target(_tod_yolo_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tod_yolo" "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBoxes.msg" "tod_yolo/BoundingBox:std_msgs/Header"
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionGPS.msg" NAME_WE)
add_custom_target(_tod_yolo_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tod_yolo" "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionGPS.msg" ""
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionsGPS.msg" NAME_WE)
add_custom_target(_tod_yolo_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "tod_yolo" "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionsGPS.msg" "tod_yolo/DetectionGPS:std_msgs/Header"
)

#
#  langs = gencpp;geneus;genlisp;gennodejs;genpy
#

### Section generating for lang: gencpp
### Generating Messages
_generate_msg_cpp(tod_yolo
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBox.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tod_yolo
)
_generate_msg_cpp(tod_yolo
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBoxes.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBox.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tod_yolo
)
_generate_msg_cpp(tod_yolo
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionGPS.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tod_yolo
)
_generate_msg_cpp(tod_yolo
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionsGPS.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionGPS.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tod_yolo
)

### Generating Services

### Generating Module File
_generate_module_cpp(tod_yolo
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tod_yolo
  "${ALL_GEN_OUTPUT_FILES_cpp}"
)

add_custom_target(tod_yolo_generate_messages_cpp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_cpp}
)
add_dependencies(tod_yolo_generate_messages tod_yolo_generate_messages_cpp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBox.msg" NAME_WE)
add_dependencies(tod_yolo_generate_messages_cpp _tod_yolo_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBoxes.msg" NAME_WE)
add_dependencies(tod_yolo_generate_messages_cpp _tod_yolo_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionGPS.msg" NAME_WE)
add_dependencies(tod_yolo_generate_messages_cpp _tod_yolo_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionsGPS.msg" NAME_WE)
add_dependencies(tod_yolo_generate_messages_cpp _tod_yolo_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(tod_yolo_gencpp)
add_dependencies(tod_yolo_gencpp tod_yolo_generate_messages_cpp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS tod_yolo_generate_messages_cpp)

### Section generating for lang: geneus
### Generating Messages
_generate_msg_eus(tod_yolo
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBox.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tod_yolo
)
_generate_msg_eus(tod_yolo
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBoxes.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBox.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tod_yolo
)
_generate_msg_eus(tod_yolo
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionGPS.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tod_yolo
)
_generate_msg_eus(tod_yolo
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionsGPS.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionGPS.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tod_yolo
)

### Generating Services

### Generating Module File
_generate_module_eus(tod_yolo
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tod_yolo
  "${ALL_GEN_OUTPUT_FILES_eus}"
)

add_custom_target(tod_yolo_generate_messages_eus
  DEPENDS ${ALL_GEN_OUTPUT_FILES_eus}
)
add_dependencies(tod_yolo_generate_messages tod_yolo_generate_messages_eus)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBox.msg" NAME_WE)
add_dependencies(tod_yolo_generate_messages_eus _tod_yolo_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBoxes.msg" NAME_WE)
add_dependencies(tod_yolo_generate_messages_eus _tod_yolo_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionGPS.msg" NAME_WE)
add_dependencies(tod_yolo_generate_messages_eus _tod_yolo_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionsGPS.msg" NAME_WE)
add_dependencies(tod_yolo_generate_messages_eus _tod_yolo_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(tod_yolo_geneus)
add_dependencies(tod_yolo_geneus tod_yolo_generate_messages_eus)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS tod_yolo_generate_messages_eus)

### Section generating for lang: genlisp
### Generating Messages
_generate_msg_lisp(tod_yolo
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBox.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tod_yolo
)
_generate_msg_lisp(tod_yolo
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBoxes.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBox.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tod_yolo
)
_generate_msg_lisp(tod_yolo
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionGPS.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tod_yolo
)
_generate_msg_lisp(tod_yolo
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionsGPS.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionGPS.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tod_yolo
)

### Generating Services

### Generating Module File
_generate_module_lisp(tod_yolo
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tod_yolo
  "${ALL_GEN_OUTPUT_FILES_lisp}"
)

add_custom_target(tod_yolo_generate_messages_lisp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_lisp}
)
add_dependencies(tod_yolo_generate_messages tod_yolo_generate_messages_lisp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBox.msg" NAME_WE)
add_dependencies(tod_yolo_generate_messages_lisp _tod_yolo_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBoxes.msg" NAME_WE)
add_dependencies(tod_yolo_generate_messages_lisp _tod_yolo_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionGPS.msg" NAME_WE)
add_dependencies(tod_yolo_generate_messages_lisp _tod_yolo_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionsGPS.msg" NAME_WE)
add_dependencies(tod_yolo_generate_messages_lisp _tod_yolo_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(tod_yolo_genlisp)
add_dependencies(tod_yolo_genlisp tod_yolo_generate_messages_lisp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS tod_yolo_generate_messages_lisp)

### Section generating for lang: gennodejs
### Generating Messages
_generate_msg_nodejs(tod_yolo
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBox.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tod_yolo
)
_generate_msg_nodejs(tod_yolo
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBoxes.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBox.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tod_yolo
)
_generate_msg_nodejs(tod_yolo
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionGPS.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tod_yolo
)
_generate_msg_nodejs(tod_yolo
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionsGPS.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionGPS.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tod_yolo
)

### Generating Services

### Generating Module File
_generate_module_nodejs(tod_yolo
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tod_yolo
  "${ALL_GEN_OUTPUT_FILES_nodejs}"
)

add_custom_target(tod_yolo_generate_messages_nodejs
  DEPENDS ${ALL_GEN_OUTPUT_FILES_nodejs}
)
add_dependencies(tod_yolo_generate_messages tod_yolo_generate_messages_nodejs)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBox.msg" NAME_WE)
add_dependencies(tod_yolo_generate_messages_nodejs _tod_yolo_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBoxes.msg" NAME_WE)
add_dependencies(tod_yolo_generate_messages_nodejs _tod_yolo_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionGPS.msg" NAME_WE)
add_dependencies(tod_yolo_generate_messages_nodejs _tod_yolo_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionsGPS.msg" NAME_WE)
add_dependencies(tod_yolo_generate_messages_nodejs _tod_yolo_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(tod_yolo_gennodejs)
add_dependencies(tod_yolo_gennodejs tod_yolo_generate_messages_nodejs)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS tod_yolo_generate_messages_nodejs)

### Section generating for lang: genpy
### Generating Messages
_generate_msg_py(tod_yolo
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBox.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tod_yolo
)
_generate_msg_py(tod_yolo
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBoxes.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBox.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tod_yolo
)
_generate_msg_py(tod_yolo
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionGPS.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tod_yolo
)
_generate_msg_py(tod_yolo
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionsGPS.msg"
  "${MSG_I_FLAGS}"
  "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionGPS.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tod_yolo
)

### Generating Services

### Generating Module File
_generate_module_py(tod_yolo
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tod_yolo
  "${ALL_GEN_OUTPUT_FILES_py}"
)

add_custom_target(tod_yolo_generate_messages_py
  DEPENDS ${ALL_GEN_OUTPUT_FILES_py}
)
add_dependencies(tod_yolo_generate_messages tod_yolo_generate_messages_py)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBox.msg" NAME_WE)
add_dependencies(tod_yolo_generate_messages_py _tod_yolo_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/BoundingBoxes.msg" NAME_WE)
add_dependencies(tod_yolo_generate_messages_py _tod_yolo_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionGPS.msg" NAME_WE)
add_dependencies(tod_yolo_generate_messages_py _tod_yolo_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/tod_common/tod_yolo/msg/DetectionsGPS.msg" NAME_WE)
add_dependencies(tod_yolo_generate_messages_py _tod_yolo_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(tod_yolo_genpy)
add_dependencies(tod_yolo_genpy tod_yolo_generate_messages_py)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS tod_yolo_generate_messages_py)



if(gencpp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tod_yolo)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/tod_yolo
    DESTINATION ${gencpp_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_cpp)
  add_dependencies(tod_yolo_generate_messages_cpp std_msgs_generate_messages_cpp)
endif()

if(geneus_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tod_yolo)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/tod_yolo
    DESTINATION ${geneus_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_eus)
  add_dependencies(tod_yolo_generate_messages_eus std_msgs_generate_messages_eus)
endif()

if(genlisp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tod_yolo)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/tod_yolo
    DESTINATION ${genlisp_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_lisp)
  add_dependencies(tod_yolo_generate_messages_lisp std_msgs_generate_messages_lisp)
endif()

if(gennodejs_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tod_yolo)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/tod_yolo
    DESTINATION ${gennodejs_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_nodejs)
  add_dependencies(tod_yolo_generate_messages_nodejs std_msgs_generate_messages_nodejs)
endif()

if(genpy_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tod_yolo)
  install(CODE "execute_process(COMMAND \"/usr/bin/python3\" -m compileall \"${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tod_yolo\")")
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/tod_yolo
    DESTINATION ${genpy_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_py)
  add_dependencies(tod_yolo_generate_messages_py std_msgs_generate_messages_py)
endif()
