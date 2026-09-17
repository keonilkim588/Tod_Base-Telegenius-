#ifndef V2XMANAGERWINDOW_H
#define V2XMANAGERWINDOW_H

#include <QMainWindow>
#include <QTimer>
#include <QVector>
#include <QString>
#include <QtWebChannel/QWebChannel>
#include <map>
#include <vector>
#include <string>
#include <cstdint>
#include <optional>

#include <ros/ros.h>
#include <ros/package.h>

#include "QtWidgetGroup.h"
#include "map_bridge.hpp"
#include "qcustomplot.h"
#include "tod_manager/MapCanvasGL.h"

// ROS/msgs
#include "tod_msgs/Status.h"
#include "tod_msgs/ControlCmd.h"
#include "tod_msgs/ProbeVehicleData.h"
#include "tod_msgs/VehicleEnums.h"

#include "nr_v2x_msgs/V2XDataBase.h"
#include "nr_v2x_msgs/V2XDataConfig.h"
#include "nr_v2x_msgs/V2XStat.h"
#include "nr_v2x_msgs/CommUnitStatus.h"
#include "nr_v2x_msgs/ModemRxStatus.h"
#include "nr_v2x_msgs/ModemTxStatus.h"

#include <tcpip_msgs/status.h>

class QCPGraph;
class QWebEngineView;
class QCustomPlot;
class MapCanvasGL;

QT_BEGIN_NAMESPACE
namespace Ui { class v2xManagerWindow; }
QT_END_NAMESPACE

bool sortIpAddresses(const std::string& a, const std::string& b);

class v2xManagerWindow : public QMainWindow {
  Q_OBJECT
public:
  explicit v2xManagerWindow(const std::string& pathToYamlFile,
                            const std::string& searchedKey,
                            QObject* operatorManager,
                            QWidget* parent = nullptr);
  ~v2xManagerWindow();

  tod_msgs::Status   get_gui_status()     { return gui_status; }
  tcpip_msgs::status get_network_status() { return gui_network_msg; }
  void set_gui_connection_status_to(uint8_t s) { gui_status.tod_status = s; }
  void set_gui_status_control_mode(uint8_t m)  { gui_status.operator_control_mode = m; }

signals:
  void signal_on_connectBtn_Connect_clicked(const std::string& ip_addr, int port, const std::string& ip_addr_dev);
  void signal_on_connectBtn_Disconnect_clicked();
  void signal_on_closeSocketBtn_clicked(uint32_t socket_id);
  void signal_on_StartAndStopBtn_Start_clicked();
  void signal_on_StartAndStopBtn_Stop_clicked();
  void signal_on_pushButton_PSID_Add_Delete_clicked(uint32_t psid, int action);
  void signal_control_mode_changed(uint8_t control_mode);
  void signal_input_device_changed(const std::string& input_device);
  void signal_video_mode_changed(uint8_t video_mode);
  void signal_on_pushButton_DBconfigSave_clicked(const nr_v2x_msgs::V2XDataConfig V2XConfig);
  void signal_save_directory_path_changed(const std::string cur_directory);
  void signal_on_radioBtn_Select_clicked(uint8_t mode_status);
  // 차량 측 제어권 중재 — true = 자율주행 요청, false = TOD 인계 요청
  void signal_authority_changed(bool autonomous);
  void control_value_changed(const std::string &name, int value); 
  
public slots:
  void quitAll();

  // 다른 프로세스(차량측 waypoint 패널)의 요청으로 이 창을 앞으로 가져온다.
  // ROS 콜백은 AsyncSpinner 의 별도 스레드에서 도므로 반드시 시그널을 거쳐
  // 이 슬롯으로 들어와야 한다 (Qt 위젯을 다른 스레드에서 만지면 안 됨).
  void bring_to_front(const QString& reason);

  // ── 차량 측 제어권 중재 ────────────────────────────────────────────
  // 위와 같은 이유로 전부 슬롯이다 (ROS 콜백 스레드 → 큐 연결 → GUI 스레드).
  void set_engage_ready(QString reason);     // "" = 지금 자율주행 가능
  void set_authority_mode(QString mode);     // "TOD" / "AUTONOMOUS"
  void request_session(QString action);      // "START" / "STOP"

  // 좌측 메뉴
  void on_statusBtn_clicked();
  void on_mapBtn_clicked();
  void on_statusV2XBtn_clicked();
  void on_dataBtn_clicked();
  void on_reportBtn_clicked();
  void on_settingBtn_clicked();
  void on_infoBtn_clicked();

  // 라디오
  void on_radioButton_Vehicle_clicked();
  void on_radioButton_Operator_clicked();

  // 연결/제어
  void on_connectBtn_clicked();
  void on_StartAndStopBtn_clicked();

  // 리스트/PSID
  void on_pushButton_ServerDel_clicked();
  void on_pushButton_ClientDel_clicked();
  void on_pushButton_PSID_Add_clicked();
  void on_pushButton_PSID_Delete_clicked();

  //map 파일
  void on_BrowseAndOkBtn_map_clicked();

  // 파일/DB일
  void on_BrowseAndOkBtn_clicked();
  void on_SaveDirectoryBtn_clicked();
  void on_pushButton_DBconfigSave_clicked();

  // 모드/비디오
  void on_PushButton_DirectControl_clicked();
  void on_PushButton_IndirectControl_clicked();
  void on_PushButton_VideoMode_Single_clicked();
  void on_PushButton_VideoMode_Multiple_clicked();

  // 외부 입력
  void change_emergency_stop_released(uint8_t released);
  void lat_approved(uint8_t approved);
  void lon_approved(uint8_t approved);
  void set_ListWidget_PSID(bool success, int action);
  void get_socket_id(bool success, uint32_t socket_id);

  // 데이터 수신 → GUI
  void get_control_command_data(const tod_msgs::ControlCmd& control_data);
  void get_probe_vehicle_data(const tod_msgs::ProbeVehicleData& pvd_msg);
  void get_v2x_stats(const nr_v2x_msgs::V2XStat& v2x_stats_msg);
  void get_modem_status(const nr_v2x_msgs::ModemRxStatus& modem_rx,
                        const nr_v2x_msgs::ModemTxStatus& modem_tx);
  void get_com_status(const nr_v2x_msgs::CommUnitStatus& com_status);

  // 네트워크
  void change_network_status(const tcpip_msgs::status& network_msg,
                             const std::string& remote_info,
                             bool socket_add_flag);

  // 차트/맵
  void init_map();
  void refresh_graph();
  void add_point(QCPGraph* g, double t, double v);
  void open_lanelet2_map();      // ★ Lanelet2 파일 열기/로드

private:
  // 내부 초기화
  void init_gui_status();
  void init_plot();
  void register_control_mode_buttons();
  void register_video_mode_buttons();
  void register_authority_buttons();
  void refresh_authority_buttons();

  bool loadLanelet2IntoCanvas(const QString& file);

  // UI
  void fillComboBox(std::vector<std::string> configNodes);
  void fill_list_widget(std::string configNode);
  void setVehicleComboBox();
  void setOperatorComboBox();
  void update_header();

  // Lanelet2 전용 페이지 구성
  void setup_lanelet2_page();

  void bind_slider_and_lineEdit(QSlider *slider, QLineEdit *lineEdit, const std::string &name);

  // 네트워크 보조
  void readAndStoreOwnIpAddresses();
  void addIpAddressesToComboBox();
  void change_button_status_after_clicked_on_connect(bool conFlag);
  void change_ui_status_after_clicked_mode(bool mode_flag);
  void update_safety_driver_status_labels();
  const tcpip_msgs::LinkMetrics* findMetricsBySocketId(const tcpip_msgs::status& st, uint32_t socketId) const;

private:
  Ui::v2xManagerWindow* ui{nullptr};
  QCustomPlot* plot_ = nullptr;

  std::string _pathToYamlFile;
  uint8_t     mode_status{0};

  std::vector<std::string> _listOfIpAddressesPC;
  std::vector<std::string> ipAddresses;
  std::vector<std::string> portNumbers;

  std::map<uint16_t, std::string> deviceTypes;
  std::map<uint16_t, std::string> serviceIDs;
  std::map<uint16_t, std::string> telecomTypes;
  std::map<uint16_t, std::string> regionIDs;
  std::map<uint16_t, std::string> actionTypes;
  std::map<uint16_t, std::string> comIDs;
  std::map<uint16_t, std::string> payloadTypes;
  std::map<uint16_t, std::string> psids;

  nr_v2x_msgs::V2XDataConfig gui_v2x_db{};
  tod_msgs::Status           gui_status{};
  tcpip_msgs::status         gui_network_msg{};

  QtWidgetGroup control_buttons;
  QtWidgetGroup video_mode_buttons;
  // 차량 측 제어권 중재 버튼. .ui 를 건드리지 않고 코드로 만들어
  // Direct/Indirect 버튼과 같은 레이아웃에 끼워 넣는다.
  QtWidgetGroup authority_buttons;
  QPushButton* btn_authority_auto_{nullptr};
  QPushButton* btn_authority_tod_{nullptr};
  // follower 가 알려준 engage 준비 상태. 비어 있으면 지금 켤 수 있다.
  // 초기값은 "미수신" — 자율주행 스택이 안 떠 있으면 버튼을 열면 안 된다.
  QString engage_ready_{"자율주행 스택 미수신"};
  QString authority_mode_;

  struct MetricSeries { QCPGraph* graph{nullptr}; QString yLabel; };
  std::map<QString, MetricSeries> metrics_;
  QString   current_metric_;
  QTimer*   graph_timer_{nullptr};
  qint64    start_time_ms_{0};
  double    seconds_show_on_graph{120.0};

  // 웹/맵
  QWebChannel* web_channel_{nullptr};
  MapBridge*   map_bridge_{nullptr};
  MapCanvasGL* lanelet_canvas_{nullptr};

  uint32_t last_added_socket_id_ = 0;
};

#endif // V2XMANAGERWINDOW_H
