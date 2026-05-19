# generated from genmsg/cmake/pkg-genmsg.cmake.em

message(STATUS "h26x_encoder: 2 messages, 0 services")

set(MSG_I_FLAGS "-Ih26x_encoder:/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg;-Istd_msgs:/opt/ros/noetic/share/std_msgs/cmake/../msg")

# Find all generators
find_package(gencpp REQUIRED)
find_package(geneus REQUIRED)
find_package(genlisp REQUIRED)
find_package(gennodejs REQUIRED)
find_package(genpy REQUIRED)

add_custom_target(h26x_encoder_generate_messages ALL)

# verify that message/service dependencies have not changed since configure



get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncodedFrame.msg" NAME_WE)
add_custom_target(_h26x_encoder_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "h26x_encoder" "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncodedFrame.msg" "std_msgs/Header"
)

get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncoderStats.msg" NAME_WE)
add_custom_target(_h26x_encoder_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "h26x_encoder" "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncoderStats.msg" "std_msgs/Header"
)

#
#  langs = gencpp;geneus;genlisp;gennodejs;genpy
#

### Section generating for lang: gencpp
### Generating Messages
_generate_msg_cpp(h26x_encoder
  "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncodedFrame.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/h26x_encoder
)
_generate_msg_cpp(h26x_encoder
  "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncoderStats.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/h26x_encoder
)

### Generating Services

### Generating Module File
_generate_module_cpp(h26x_encoder
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/h26x_encoder
  "${ALL_GEN_OUTPUT_FILES_cpp}"
)

add_custom_target(h26x_encoder_generate_messages_cpp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_cpp}
)
add_dependencies(h26x_encoder_generate_messages h26x_encoder_generate_messages_cpp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncodedFrame.msg" NAME_WE)
add_dependencies(h26x_encoder_generate_messages_cpp _h26x_encoder_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncoderStats.msg" NAME_WE)
add_dependencies(h26x_encoder_generate_messages_cpp _h26x_encoder_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(h26x_encoder_gencpp)
add_dependencies(h26x_encoder_gencpp h26x_encoder_generate_messages_cpp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS h26x_encoder_generate_messages_cpp)

### Section generating for lang: geneus
### Generating Messages
_generate_msg_eus(h26x_encoder
  "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncodedFrame.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/h26x_encoder
)
_generate_msg_eus(h26x_encoder
  "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncoderStats.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/h26x_encoder
)

### Generating Services

### Generating Module File
_generate_module_eus(h26x_encoder
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/h26x_encoder
  "${ALL_GEN_OUTPUT_FILES_eus}"
)

add_custom_target(h26x_encoder_generate_messages_eus
  DEPENDS ${ALL_GEN_OUTPUT_FILES_eus}
)
add_dependencies(h26x_encoder_generate_messages h26x_encoder_generate_messages_eus)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncodedFrame.msg" NAME_WE)
add_dependencies(h26x_encoder_generate_messages_eus _h26x_encoder_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncoderStats.msg" NAME_WE)
add_dependencies(h26x_encoder_generate_messages_eus _h26x_encoder_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(h26x_encoder_geneus)
add_dependencies(h26x_encoder_geneus h26x_encoder_generate_messages_eus)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS h26x_encoder_generate_messages_eus)

### Section generating for lang: genlisp
### Generating Messages
_generate_msg_lisp(h26x_encoder
  "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncodedFrame.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/h26x_encoder
)
_generate_msg_lisp(h26x_encoder
  "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncoderStats.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/h26x_encoder
)

### Generating Services

### Generating Module File
_generate_module_lisp(h26x_encoder
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/h26x_encoder
  "${ALL_GEN_OUTPUT_FILES_lisp}"
)

add_custom_target(h26x_encoder_generate_messages_lisp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_lisp}
)
add_dependencies(h26x_encoder_generate_messages h26x_encoder_generate_messages_lisp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncodedFrame.msg" NAME_WE)
add_dependencies(h26x_encoder_generate_messages_lisp _h26x_encoder_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncoderStats.msg" NAME_WE)
add_dependencies(h26x_encoder_generate_messages_lisp _h26x_encoder_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(h26x_encoder_genlisp)
add_dependencies(h26x_encoder_genlisp h26x_encoder_generate_messages_lisp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS h26x_encoder_generate_messages_lisp)

### Section generating for lang: gennodejs
### Generating Messages
_generate_msg_nodejs(h26x_encoder
  "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncodedFrame.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/h26x_encoder
)
_generate_msg_nodejs(h26x_encoder
  "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncoderStats.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/h26x_encoder
)

### Generating Services

### Generating Module File
_generate_module_nodejs(h26x_encoder
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/h26x_encoder
  "${ALL_GEN_OUTPUT_FILES_nodejs}"
)

add_custom_target(h26x_encoder_generate_messages_nodejs
  DEPENDS ${ALL_GEN_OUTPUT_FILES_nodejs}
)
add_dependencies(h26x_encoder_generate_messages h26x_encoder_generate_messages_nodejs)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncodedFrame.msg" NAME_WE)
add_dependencies(h26x_encoder_generate_messages_nodejs _h26x_encoder_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncoderStats.msg" NAME_WE)
add_dependencies(h26x_encoder_generate_messages_nodejs _h26x_encoder_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(h26x_encoder_gennodejs)
add_dependencies(h26x_encoder_gennodejs h26x_encoder_generate_messages_nodejs)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS h26x_encoder_generate_messages_nodejs)

### Section generating for lang: genpy
### Generating Messages
_generate_msg_py(h26x_encoder
  "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncodedFrame.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/h26x_encoder
)
_generate_msg_py(h26x_encoder
  "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncoderStats.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/h26x_encoder
)

### Generating Services

### Generating Module File
_generate_module_py(h26x_encoder
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/h26x_encoder
  "${ALL_GEN_OUTPUT_FILES_py}"
)

add_custom_target(h26x_encoder_generate_messages_py
  DEPENDS ${ALL_GEN_OUTPUT_FILES_py}
)
add_dependencies(h26x_encoder_generate_messages h26x_encoder_generate_messages_py)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncodedFrame.msg" NAME_WE)
add_dependencies(h26x_encoder_generate_messages_py _h26x_encoder_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/nvidia/tod_kona_ws/src/nr_v2x/h26x_encoder/msg/EncoderStats.msg" NAME_WE)
add_dependencies(h26x_encoder_generate_messages_py _h26x_encoder_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(h26x_encoder_genpy)
add_dependencies(h26x_encoder_genpy h26x_encoder_generate_messages_py)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS h26x_encoder_generate_messages_py)



if(gencpp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/h26x_encoder)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/h26x_encoder
    DESTINATION ${gencpp_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_cpp)
  add_dependencies(h26x_encoder_generate_messages_cpp std_msgs_generate_messages_cpp)
endif()

if(geneus_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/h26x_encoder)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/h26x_encoder
    DESTINATION ${geneus_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_eus)
  add_dependencies(h26x_encoder_generate_messages_eus std_msgs_generate_messages_eus)
endif()

if(genlisp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/h26x_encoder)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/h26x_encoder
    DESTINATION ${genlisp_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_lisp)
  add_dependencies(h26x_encoder_generate_messages_lisp std_msgs_generate_messages_lisp)
endif()

if(gennodejs_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/h26x_encoder)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/h26x_encoder
    DESTINATION ${gennodejs_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_nodejs)
  add_dependencies(h26x_encoder_generate_messages_nodejs std_msgs_generate_messages_nodejs)
endif()

if(genpy_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/h26x_encoder)
  install(CODE "execute_process(COMMAND \"/usr/bin/python3\" -m compileall \"${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/h26x_encoder\")")
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/h26x_encoder
    DESTINATION ${genpy_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_py)
  add_dependencies(h26x_encoder_generate_messages_py std_msgs_generate_messages_py)
endif()
