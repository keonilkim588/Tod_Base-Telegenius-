#include "ros/ros.h"
#include "VehicleDataReceiver.hpp"

int main(int argc, char** argv)
{
  ros::init(argc, argv, "vehicle_data_receiver");
  ros::NodeHandle nh;        // global namespace
  // ros::NodeHandle pnh("~"); // 필요 시 파라미터용

  VehicleDataReceiver receiver;
  receiver.start(nh);  // Status 구독 + 퍼블리셔 초기화

  ros::spin();
  return 0;
}
