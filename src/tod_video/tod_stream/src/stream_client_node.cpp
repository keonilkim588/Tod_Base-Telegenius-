#include "tod_stream/stream_client.hpp"
#include <ros/ros.h>

int main(int argc, char** argv){
  ros::init(argc, argv, "stream_client");
  ros::NodeHandle nh("~");
  StreamClient client(nh);
  client.run();
  return 0;
}
