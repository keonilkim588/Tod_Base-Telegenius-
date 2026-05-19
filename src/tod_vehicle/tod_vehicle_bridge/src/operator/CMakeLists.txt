set(OPERATOR_NODE VehicleDataReceiverNode.cpp)
set(OPERATOR_CPP VehicleDataReceiver.cpp
                ../common/IPv4ValidityChecker.cpp)
set(TARGET_OPERATOR_NAME VehicleDataReceiver)

add_executable(${TARGET_OPERATOR_NAME}
    ${OPERATOR_NODE}
    ${OPERATOR_CPP}
)

add_dependencies(${TARGET_OPERATOR_NAME}
  ${${PROJECT_NAME}_EXPORTED_TARGETS}
  ${catkin_EXPORTED_TARGETS}
)

target_include_directories(${TARGET_OPERATOR_NAME} PRIVATE
  ${catkin_INCLUDE_DIRS}
  ${CMAKE_CURRENT_SOURCE_DIR}
  ../common
  /usr/local/include     # paho 헤더 기본 설치 경로
)
target_compile_features(${TARGET_OPERATOR_NAME} PUBLIC cxx_std_17)

target_link_libraries(${TARGET_OPERATOR_NAME}
  PRIVATE
  ${catkin_LIBRARIES}
  ${PAHO_CPP_LIB}     # e.g. /usr/local/lib/libpaho-mqttpp3.so
  ${PAHO_C_LIB}       # e.g. /usr/local/lib/libpaho-mqtt3as.so (or 3a)
  Threads::Threads
)

install(TARGETS ${TARGET_OPERATOR_NAME}
   ARCHIVE DESTINATION ${CATKIN_PACKAGE_LIB_DESTINATION}
   LIBRARY DESTINATION ${CATKIN_PACKAGE_LIB_DESTINATION}
   RUNTIME DESTINATION ${CATKIN_PACKAGE_BIN_DESTINATION}
)