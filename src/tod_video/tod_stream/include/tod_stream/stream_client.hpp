#pragma once
#include <ros/ros.h>
#include <opencv2/opencv.hpp>
#include <tod_msgs/ControlCmd.h>
#include <tod_msgs/Status.h>
#include <sensor_msgs/Image.h>
#include <cv_bridge/cv_bridge.h>
#include <mutex>
#include <string>

class StreamClient {
public:
  explicit StreamClient(ros::NodeHandle& nodeHandle);
  ~StreamClient();

  void run();

private:
  // ROS
  ros::NodeHandle nh_;
  ros::Subscriber sub_ctrl_;
  ros::Subscriber sub_status_;
  ros::Publisher  img_pub_;   // /v4l/camera/image_raw (center only)

  // 상태
  bool show_image{false};
  bool logging{false};
  int  width{640}, height{480};
  int  cam_index{0};
  std::string resolution{"SD"};
  std::string host_ip{"127.0.0.1"};
  int  port{5000};
  int  bitrate{1000000};
  std::string cam_name{"center"};

  // 캡처/전송
  cv::VideoCapture cap, back_cap;
  cv::VideoWriter  send;
  cv::Mat frame, back_frame;

  // UDP 동적 변경
  std::mutex mtx_;
  std::string current_host_ip_{"127.0.0.1"};
  std::string udp_pipe;
  bool need_reopen_sender_{false};

  // ControlCmd에서 쓰는 값
  uint8_t gear_status{0};
  uint8_t streaming_flag{false};

  // 헬퍼
  void callback_control_cmd(const tod_msgs::ControlCmd::ConstPtr &msg);
  void callback_status(const tod_msgs::Status::ConstPtr &st);

  std::string build_udp_pipe_(const std::string& host, int port, int bitrate) const;
  void reopen_sender_if_needed_();
  std::string sys_timer();
};
