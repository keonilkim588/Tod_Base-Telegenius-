#include <ros/ros.h>
#include "VehicleProbeSender.hpp"

int main(int argc, char** argv)
{
  ros::init(argc, argv, "VehicleProbeSender");
  ros::NodeHandle nh;
  ros::NodeHandle pnh("~");

  tod_vehicle::VehicleProbeSender node(nh, pnh);

  ros::AsyncSpinner spinner(2);
  spinner.start();
  ros::waitForShutdown();
  return 0;
}
