// src/manager/ManagerNode.cpp
#include <QApplication>
#include <ros/ros.h>
#include <ros/package.h>
#include "tod_manager/Manager.h"

int main(int argc, char** argv)
{
  // ROS + Qt 초기화
  ros::init(argc, argv, "tod_manager_node");
  QApplication app(argc, argv);

  // 파라미터(없으면 기본값)
  ros::NodeHandle pnh("~");
  std::string yaml_path, searched_key;
  const std::string pkg_path = ros::package::getPath("tod_manager");
  yaml_path = pkg_path + "/config/V2X_Config.yaml";
  // pnh.param<std::string>("v2x_config_path", yaml_path, std::string("$(find tod_manager)/config/V2X_Config.yaml"));
  // pnh.param<std::string>("v2x_config_key",  searched_key, std::string("ConfigNodes"));

  // 매니저 생성 및 윈도우 show
  Manager manager(yaml_path, "ConfigNodes");
  manager.show_window();


  // ROS 스피너 (별도 스레드) + Qt 이벤트 루프
  ros::AsyncSpinner spinner(2);
  spinner.start();

  int rc = app.exec();

  spinner.stop();
  return rc;
}
