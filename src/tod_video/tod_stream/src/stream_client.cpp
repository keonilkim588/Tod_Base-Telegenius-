#include "tod_stream/stream_client.hpp"
#include <opencv2/highgui.hpp>
#include <opencv2/imgproc.hpp>
#include <cstdio>

using namespace cv;
using std::string;

#define LOGLN(msg) std::cout << msg << std::endl

StreamClient::StreamClient(ros::NodeHandle& nodeHandle) : nh_(nodeHandle)
{
  sub_ctrl_   = nh_.subscribe("/Vehicle/Control/control_cmd_data", 1, &StreamClient::callback_control_cmd, this);
  sub_status_ = nh_.subscribe("/Vehicle/Manager/status_msg",      1, &StreamClient::callback_status,     this);

  nh_.param(ros::this_node::getName() + "/cam_index",   cam_index,   cam_index);
  nh_.param(ros::this_node::getName() + "/HostIP",      host_ip,     host_ip);
  nh_.param(ros::this_node::getName() + "/HostPort",    port,        port);
  nh_.param(ros::this_node::getName() + "/Resolution",  resolution,  resolution);
  nh_.param(ros::this_node::getName() + "/BitRate",     bitrate,     bitrate);
  nh_.param(ros::this_node::getName() + "/show_image",  show_image,  show_image);
  nh_.param(ros::this_node::getName() + "/logging",     logging,     logging);

  if (cam_index == 0) {
    string back_cam_pipe = format(
      "nvv4l2camerasrc device=/dev/video%d ! "
      "video/x-raw(memory:NVMM), width=1280, height=720, format=(string)UYVY, framerate=30/1 ! "
      "nvvidconv flip-method=0 ! video/x-raw, format=(string)BGRx ! videoconvert ! appsink", cam_index+3);
    cam_name = "center";
    back_cap.open(back_cam_pipe, CAP_GSTREAMER);
    port += cam_index;

    // center 카메라 프레임을 ROS 토픽으로 발행 (YOLO 등 로컬 노드 연동)
    ros::NodeHandle gnh;
    img_pub_ = gnh.advertise<sensor_msgs::Image>("/v4l/camera/image_raw", 1);
    ROS_INFO("[StreamClient] Publishing center camera to /v4l/camera/image_raw");
  } else if (cam_index == 1) {
    cam_name = "left";  port += cam_index;
  } else if (cam_index == 2) {
    cam_name = "right"; port += cam_index;
  } else {
    cam_name = "cam" + std::to_string(cam_index);
    port += cam_index;
  }

  if      (resolution=="HD")  { width=1280; height=720; }
  else if (resolution=="FHD") { width=1920; height=1080; }
  else                        { width=640;  height=480; }

  std::string cam_pipe = cv::format(
    "nvv4l2camerasrc device=/dev/video%d ! "
      "video/x-raw(memory:NVMM), width=1280, height=720, format=(string)UYVY, framerate=30/1 ! "
      "nvvidconv flip-method=0 ! video/x-raw, format=(string)BGRx ! videoconvert ! appsink", cam_index);
  if (!cap.open(cam_pipe, cv::CAP_GSTREAMER)) {
    ROS_ERROR("[StreamClient] cap.open failed");
  } else {
    cv::Mat first;
    if (!cap.read(first) || first.empty()) {
      ROS_ERROR("[StreamClient] cap.read first frame failed (pipeline ok but no frames)");
    } else {
      ROS_INFO("[StreamClient] camera opened: %dx%d", first.cols, first.rows);
    }
  }
  {
    std::lock_guard<std::mutex> lk(mtx_);
    current_host_ip_ = host_ip; // 초기값
    udp_pipe = build_udp_pipe_(current_host_ip_, port, bitrate);
    need_reopen_sender_ = true; // 최초 오픈
  }

  LOGLN("### Cam Position : " << cam_name << " ###");
  LOGLN("Init Host(IP): " << host_ip << ", port: " << port);
  LOGLN("Send bitrate : " << bitrate);
  LOGLN("####################################");

  reopen_sender_if_needed_();

  if (show_image) cv::namedWindow(cam_name);
}

StreamClient::~StreamClient() {
  if (cap.isOpened()) cap.release();
  if (back_cap.isOpened()) back_cap.release();
  if (send.isOpened()) send.release();
  if (show_image) cv::destroyWindow(cam_name);
}

std::string StreamClient::build_udp_pipe_(const std::string& host, int port, int bitrate) const {
  return cv::format(
    "appsrc is-live=true do-timestamp=true ! "
    "video/x-raw,format=BGR,width=%d,height=%d,framerate=30/1 ! "
    "queue max-size-buffers=4 leaky=downstream ! "
    "videoconvert ! video/x-raw,format=BGRx ! "
    "nvvidconv ! "
    "nvv4l2h264enc insert-sps-pps=true bitrate=%d maxperf-enable=true preset-level=1 ! "
    "video/x-h264,stream-format=byte-stream,profile=high ! "
    "h264parse config-interval=1 ! "
    "rtph264pay pt=96 mtu=1400 ! "
    "udpsink host=%s port=%d sync=false async=false",
    width, height, bitrate, host.c_str(), port
  );
}

void StreamClient::reopen_sender_if_needed_() {
  std::lock_guard<std::mutex> lk(mtx_);
  if (!need_reopen_sender_) return;

  if (send.isOpened()) send.release();

  ROS_INFO("[StreamClient] Opening VideoWriter with pipe: %s", udp_pipe.c_str());
  if (!send.open(udp_pipe, cv::CAP_GSTREAMER, 30.0, cv::Size(width, height), true)) {
    ROS_ERROR("[StreamClient] Failed to open VideoWriter (GStreamer). Will retry...");

  } else {
    ROS_INFO("[StreamClient] VideoWriter opened successfully.");
    need_reopen_sender_ = false;
  }
}

void StreamClient::callback_control_cmd(const tod_msgs::ControlCmd::ConstPtr &msg)
{
  if (!msg) return;
  gear_status    = msg->shift.data;
  streaming_flag = msg->stream_flag;
}

void StreamClient::callback_status(const tod_msgs::Status::ConstPtr &st)
{
  if (!st) return;
  const std::string new_host = st->operator_broker_ip_address;
  if (new_host.empty()) return;

  std::lock_guard<std::mutex> lk(mtx_);
  if (new_host != current_host_ip_) {
    ROS_INFO("[StreamClient] operator_broker_ip_address changed: %s -> %s",
             current_host_ip_.c_str(), new_host.c_str());
    current_host_ip_ = new_host;
    udp_pipe = build_udp_pipe_(current_host_ip_, port, bitrate);
    need_reopen_sender_ = true;
  }
}

void StreamClient::run() {
  if (!cap.isOpened()){
    LOGLN(cam_name << " : VideoCapture not opened !!!");
    return;
  }

  cv::Mat send_frame, dst, back_flip;

  auto safe_overlay = [](cv::Mat& bg, const cv::Mat& small, int cx){
    if (bg.empty() || small.empty()) return;
    int x0 = bg.cols/2 - small.cols/2;
    int y0 = 0;
    if (x0 < 0) return;
    if (y0 < 0) return;
    int w = std::min(small.cols, bg.cols - x0);
    int h = std::min(small.rows, bg.rows - y0);
    if (w <= 0 || h <= 0) return;
    small(cv::Rect(0,0,w,h)).copyTo(bg(cv::Rect(x0, y0, w, h)));
  };

  while (nh_.ok()) {
    ros::spinOnce();
    reopen_sender_if_needed_();

    if (!cap.read(frame) || frame.empty()) {
      ROS_WARN_THROTTLE(2.0, "[StreamClient] cap.read() failed/empty");
      continue;
    }

    // center 카메라 원본 프레임 ROS 토픽 발행
    if (img_pub_ && img_pub_.getNumSubscribers() > 0) {
      std_msgs::Header hdr;
      hdr.stamp    = ros::Time::now();
      hdr.frame_id = "camera_front";
      sensor_msgs::ImagePtr ros_img =
          cv_bridge::CvImage(hdr, "bgr8", frame).toImageMsg();
      img_pub_.publish(ros_img);
    }

    if (cam_name=="center" && back_cap.isOpened()) {
      if (gear_status == 7) { // 예: R 기어
        if (!back_cap.read(back_frame) || back_frame.empty()) {
          // 백 프레임이 비면 그냥 전면만 송출
          cv::resize(frame, send_frame, cv::Size(width, height), 0, 0, cv::INTER_AREA);
        } else {
          cv::flip(back_frame, back_flip, 1);
          cv::resize(frame, dst, cv::Size(), 0.5, 0.2, cv::INTER_AREA);
          safe_overlay(back_flip, dst, back_flip.cols/2);
          cv::resize(back_flip, send_frame, cv::Size(width, height), 0, 0, cv::INTER_AREA);
        }
      } else {
        if (!back_cap.read(back_frame) || back_frame.empty()) {
          cv::resize(frame, send_frame, cv::Size(width, height), 0, 0, cv::INTER_AREA);
        } else {
          cv::resize(back_frame, dst, cv::Size(), 0.5, 0.2, cv::INTER_AREA);
          safe_overlay(frame, dst, frame.cols/2);
          cv::resize(frame, send_frame, cv::Size(width, height), 0, 0, cv::INTER_AREA);
        }
      }
    } else {
      cv::resize(frame, send_frame, cv::Size(width, height), 0, 0, cv::INTER_AREA);
    }

    if (show_image) cv::imshow(cam_name, send_frame);

    if (streaming_flag) {
      if (send.isOpened()) {
        send.write(send_frame);
      } else {
        // 아직 VideoWriter 못 열었으면 다시 시도하도록
        std::lock_guard<std::mutex> lk(mtx_);
        need_reopen_sender_ = true;
      }
    } else {
      // 원하면 여기서 send.release() 하도록 옵션화
    }

    if (cv::waitKey(1) == 27) break;
  }
}


std::string StreamClient::sys_timer(){
  FILE *r_fp = popen("date +%Y-%m-%d/%H:%M:%S.%3N", "r");
  if(!r_fp) return "time_err";
  char buf[64] = {0};
  fread(buf, 1, sizeof(buf)-1, r_fp);
  pclose(r_fp);
  return std::string(buf);
}
