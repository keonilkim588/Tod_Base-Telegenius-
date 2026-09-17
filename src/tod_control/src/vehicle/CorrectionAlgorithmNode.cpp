#include "ros/ros.h"
#include "CorrectionAlgorithm.hpp"

int main(int argc, char** argv)
{
    ros::init(argc, argv, "correction_algorithm");
    ros::NodeHandle nh;
    ros::NodeHandle pnh("~");

    CorrectionAlgorithm node;
    node.start(nh, pnh);

    ros::spin();
    return 0;
}
