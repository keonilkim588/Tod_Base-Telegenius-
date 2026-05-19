cmake_minimum_required(VERSION 3.0.2)


set(TARGETS ${TARGETS} kona_control_probe_node)
add_executable(kona_control_probe_node kona_control_probe.cpp kona_control_probe_node.cpp)
add_dependencies(kona_control_probe_node ${${PROJECT_NAME}_EXPORTED_TARGETS} ${catkin_EXPORTED_TARGETS})
target_link_libraries(kona_control_probe_node ${catkin_LIBRARIES})
target_include_directories(kona_control_probe_node PRIVATE ${catkin_INCLUDE_DIRS})

set(TARGETS ${TARGETS} VehicleProbeSender)
add_executable(VehicleProbeSender VehicleProbeSender.cpp VehicleProbeSenderNode.cpp)
add_dependencies(VehicleProbeSender ${${PROJECT_NAME}_EXPORTED_TARGETS} ${catkin_EXPORTED_TARGETS})
target_compile_features(VehicleProbeSender PUBLIC cxx_std_17)

target_link_libraries(VehicleProbeSender ${catkin_LIBRARIES}   
    ${catkin_LIBRARIES}
    ${PAHO_CPP_LIB}     # e.g. /usr/local/lib/libpaho-mqttpp3.so
    ${PAHO_C_LIB}       # e.g. /usr/local/lib/libpaho-mqtt3as.so (or 3a)
    Threads::Threads
)
target_include_directories(VehicleProbeSender PRIVATE ${catkin_INCLUDE_DIRS}
    ../common
    /usr/local/include )

install(TARGETS ${TARGETS}
   ARCHIVE DESTINATION ${CATKIN_PACKAGE_LIB_DESTINATION}
   LIBRARY DESTINATION ${CATKIN_PACKAGE_LIB_DESTINATION}
   RUNTIME DESTINATION ${CATKIN_PACKAGE_BIN_DESTINATION}
)
