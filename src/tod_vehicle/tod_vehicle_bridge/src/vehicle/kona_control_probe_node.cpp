#include <ros/ros.h>
#include "kona_control_probe.hpp"

int main(int argc, char** argv) {
  ros::init(argc, argv, "kona_control_probe_node");
  ros::NodeHandle nh;
  ros::NodeHandle pnh("~");
  tod_kona_bridge::KonaControlProbeNode node(nh, pnh);
  ros::spin();
  return 0;
}
