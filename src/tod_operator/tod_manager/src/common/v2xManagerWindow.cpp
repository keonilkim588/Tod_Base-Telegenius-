#include "tod_manager/v2xManagerWindow.h"
#include "ui_v2xManagerWindow.h"
#include "tod_manager/v2xHeaderDeserializer.h"

#include <algorithm>
#include <cmath>
#include <cstring>

// POSIX
#include <sys/types.h>
#include <ifaddrs.h>
#include <netinet/in.h>
#include <arpa/inet.h>
#include <unistd.h>

#include <QWindow>
#include <QtWebEngineWidgets/QWebEngineView>
#include <QUrl>
#include <QDateTime>
#include <QFileDialog>
#include <QSharedPointer>
#include <QVBoxLayout>
#include <QFile>
#include <QDir>
#include <QRegExp>


// ----- 우선 정렬 우선순위 -----
static const char* PRIO_LOOPBACK = "127.0.0.";
static const char* PRIO_LAN      = "192.168.";

// ----- V2X DB 고정값(예시) -----
#define DeviceId 0x00000001
#define DbVer    0x0001
#define HwVer    0x0001
#define SwVer    0x0001

// YAML 키
static const std::string IpAddressKey       = "IpAddress";
static const std::string PortKey            = "Port";
static const std::string DeviceTypeKey      = "DeviceType";
static const std::string ServiceIDKey       = "ServiceID";
static const std::string TelecomTypeKey     = "TelecomType";
static const std::string RegionIDKey        = "RegionID";
static const std::string ActionTypeKey      = "ActionType";
static const std::string CommunicationIDKey = "CommunicationID";
static const std::string PayloadTypeKey     = "PayloadType";
static const std::string PsidKey            = "PSID";

// 색상
static const QString backgroundGreen("background-color:rgb(154,205,50)");
static const QString backgroundRed  ("background-color:rgb(205,92,92)");

// 우선순위 리스트
static std::vector<std::string> g_listWithPriorities;

// 정렬 비교자
bool sortIpAddresses(const std::string& a, const std::string& b) {
  for (const auto& prio : g_listWithPriorities) {
    const bool a_has = a.find(prio) != std::string::npos;
    const bool b_has = b.find(prio) != std::string::npos;
    if (a_has && !b_has) return true;
    if (!a_has && b_has) return false;
  }
  return a < b;
}

template <typename MapT>
static QString firstValueOrEmpty(const MapT& m) {
  if (m.empty()) return {};
  return QString::fromStdString(std::begin(m)->second);
}

static QStringList toQStringList(const std::vector<std::string>& v) {
  QStringList out;
  out.reserve(static_cast<int>(v.size()));
  for (const auto& s : v) out << QString::fromStdString(s);
  return out;
}

static QStringList toQStringListPorts(const std::vector<std::string>& v) {
  auto list = toQStringList(v);
  if (list.isEmpty()) list << "47347";
  return list;
}

// ---------- ctor ----------
v2xManagerWindow::v2xManagerWindow(const std::string& pathToYamlFile,
                                   const std::string& searchedKey,
                                   QObject* /*operatorManager*/,
                                   QWidget *parent)
  : QMainWindow(parent),
    ui(new Ui::v2xManagerWindow),
    _pathToYamlFile(pathToYamlFile)
{
  ui->setupUi(this);

  init_plot();
  init_gui_status();
  register_control_mode_buttons();
  register_video_mode_buttons();
  register_authority_buttons();

  // YAML 로드
  const auto configNodes = v2xHeaderDeserializer::vectorLoad(_pathToYamlFile, searchedKey);
  fillComboBox(configNodes);
  fill_list_widget("PSID");

  // IP 콤보
  readAndStoreOwnIpAddresses();
  addIpAddressesToComboBox();

  // 초기 GUI
  ui->BrowseAndOkBtn->setEnabled(false);
  // ui->radioButton_Operator->setChecked(true);
  // on_radioButton_Operator_clicked();

  ui->radioButton_Vehicle->setChecked(true);
  on_radioButton_Vehicle_clicked();

  ui->verticalSlider_MaxVelocity->setValue(20);
  ui->verticalSlider_ControlDecel->setValue(50);
  ui->verticalSlider_ControlLateral->setValue(50);
  ui->verticalSlider_Deadzone->setValue(50);
  ui->lineEdit_MaxVelocity->setText(QString::number(ui->verticalSlider_MaxVelocity->value()));
  ui->lineEdit_ControlAccel->setText(QString::number(ui->verticalSlider_ControlAccel->value()));
  ui->lineEdit_ControlDecel->setText(QString::number(ui->verticalSlider_ControlDecel->value()));
  ui->lineEdit_ControlLateral->setText(QString::number(ui->verticalSlider_ControlLateral->value()));
  ui->lineEdit_Deadzone->setText(QString::number(ui->verticalSlider_Deadzone->value()));

  ui->Label_EmergencyBreakReleased->setStyleSheet(backgroundRed);
  ui->Label_ACCReleased->setStyleSheet(backgroundRed);
  ui->Label_EPSReleased->setStyleSheet(backgroundRed);

  bind_slider_and_lineEdit(ui->verticalSlider_MaxVelocity, ui->lineEdit_MaxVelocity, "MaxVelocity");
  bind_slider_and_lineEdit(ui->verticalSlider_ControlAccel, ui->lineEdit_ControlAccel, "ControlAccel");
  bind_slider_and_lineEdit(ui->verticalSlider_ControlDecel, ui->lineEdit_ControlDecel, "ControlDecel");
  bind_slider_and_lineEdit(ui->verticalSlider_ControlLateral, ui->lineEdit_ControlLateral, "ControlLateral");
  bind_slider_and_lineEdit(ui->verticalSlider_Deadzone, ui->lineEdit_Deadzone, "Daedzone");

  // 기존 WebEngine 지도 (OSM/웹용 – 그대로 유지)
  init_map();

  // ★ Lanelet2 전용 페이지 추가(스택에 새 위젯 삽입)
  setup_lanelet2_page();

  // 메트릭 콤보
  if (ui->ComboBox_Metric) {
    if (ui->ComboBox_Metric->findText("car_speed") < 0)
      ui->ComboBox_Metric->addItems({"car_speed","steering","latency","PDR"});
    connect(ui->ComboBox_Metric, &QComboBox::currentTextChanged, this,
      [this](const QString& k){
        for (auto& kv : metrics_) kv.second.graph->setVisible(false);
        current_metric_ = k;
        auto &s = metrics_[k];
        s.graph->setVisible(true);
        ui->StatsPlot->yAxis->setLabel(s.yLabel);
      });
  }
}

v2xManagerWindow::~v2xManagerWindow() {
  if (ros::isStarted()) ros::shutdown();
  delete ui;
  system("rosnode kill -a");
  system("killall -9 rosmaster && killall -9 rosout");
  exit(0);
}

// ---------- 내부 상태 ----------
void v2xManagerWindow::init_gui_status() {
  gui_status.operator_control_mode = tod_msgs::Status::CONTROL_MODE_DIRECT;
  gui_status.operator_video_mode   = tod_msgs::Status::VIDEO_CONTROL_MODE_SINGLE;
  gui_status.tod_status            = tod_msgs::Status::TOD_STATUS_IDLE;

  gui_status.vehicle_emergency_stop_released = 0;
  gui_status.vehicle_lat_control_status      = 0;
  gui_status.vehicle_lon_control_status      = 0;

  mode_status = 0; // Vehicle
}

// ---------- Plot ----------
void v2xManagerWindow::init_plot()
{
  auto* plot = ui->StatsPlot;
  if (!plot) { qWarning() << "StatsPlot not found in UI"; return; }

  plot->plotLayout()->insertRow(0);
  plot->plotLayout()->addElement(0, 0, new QCPTextElement(plot, "Real-Time Plot", QFont("sans", 12, QFont::Bold)));

  auto dt = QSharedPointer<QCPAxisTickerDateTime>::create();
  dt->setDateTimeFormat("hh:mm:ss");
  plot->xAxis->setTicker(dt);
  plot->xAxis->setLabel("Time");

  plot->setNoAntialiasingOnDrag(true);
  plot->setPlottingHint(QCP::phFastPolylines, true);

  auto makeSeries = [&](const QString& key, const QString& yLabel) {
    QCPGraph* g = plot->addGraph();
    g->setAntialiased(false);
    g->setVisible(false);
    MetricSeries s; s.graph = g; s.yLabel = yLabel;
    metrics_[key] = s;
  };

  makeSeries("car_speed", "Velocity (m/s)");
  makeSeries("steering",  "Steering (deg)");
  makeSeries("latency",   "Latency (ms)");
  makeSeries("PDR",       "PDR (%)");

  current_metric_ = "latency";
  if (metrics_[current_metric_].graph) metrics_[current_metric_].graph->setVisible(true);
  plot->yAxis->setLabel(metrics_[current_metric_].yLabel);

  start_time_ms_ = QDateTime::currentMSecsSinceEpoch();
  if (!graph_timer_) graph_timer_ = new QTimer(this);
  connect(graph_timer_, &QTimer::timeout, this, &v2xManagerWindow::refresh_graph, Qt::UniqueConnection);
  graph_timer_->start(100); // 10 Hz
}

void v2xManagerWindow::setup_lanelet2_page() {
  // 1) mapWidget가 있는지 확인
  QWidget* host = ui->mapWidget;
  if (!host) {
    qWarning("setup_lanelet2_page: ui->mapWidget is null");
    return;
  }

  // 2) 기존 내용/레이아웃 정리
  //    (레이아웃이 없으면 새로 만들고, 있으면 자식 위젯 비움)
  QVBoxLayout* lay = qobject_cast<QVBoxLayout*>(host->layout());
  if (!lay) {
    lay = new QVBoxLayout(host);
    lay->setContentsMargins(0,0,0,0);
    lay->setSpacing(0);
    host->setLayout(lay);
  } else {
    while (QLayoutItem* it = lay->takeAt(0)) {
      if (auto* w = it->widget()) w->deleteLater();
      delete it;
    }
  }

  // 3) Lanelet2 캔버스 생성하여 mapWidget 안에 부착
  lanelet_canvas_ = new MapCanvasGL(host);
  lay->addWidget(lanelet_canvas_);

  // 4) 차량 아이콘/풋프린트 설정 (Autoware 스타일)
  lanelet_canvas_->setFootprintMode(MapCanvasGL::FootprintMode::Rect);
  lanelet_canvas_->setVehicleRect(4.73, 1.89, 1.0); // L, W, RearOverhang (m)

  // 5) 기본 맵 로드 (패키지 내부 maps/lanelet2_map.osm 가정)
  const QString osm = QString::fromStdString(
      ros::package::getPath("tod_manager") + "/maps/lanelet2_map.osm");

  // proj4가 없으면 UTM+Origin 사용 (초기 기준점: 36.7278803, 127.4430473)
  lanelet::Origin origin(lanelet::GPSPoint{36.7278803, 127.4430473, 0.0});
  lanelet_canvas_->loadLanelet2(osm, /*geoRef*/"", origin);

  // 6) 초기 차량 위치/뷰 정렬
  lanelet_canvas_->setVehiclePoseGeo(36.7278803, 127.4430473, 0.0);
  lanelet_canvas_->centerOnVehicle();
}


void v2xManagerWindow::add_point(QCPGraph* g, double t, double v)
{
  if (!g) return;
  g->addData(t, v);
  g->data()->removeBefore(t - seconds_show_on_graph);
}

void v2xManagerWindow::refresh_graph()
{
  if (!ui || !ui->StatsPlot) return;

  auto it = metrics_.find(current_metric_);
  if (it == metrics_.end() || !it->second.graph) return;

  QCPGraph* g = it->second.graph;
  if (g->dataCount() == 0) return;

  const double tmax = g->data()->constEnd()[-1].key;
  const double tmin = std::max(0.0, tmax - seconds_show_on_graph);

  ui->StatsPlot->xAxis->setRange(tmin, tmax);

  static qint64 lastScaleMs = 0;
  const qint64 nowMs = QDateTime::currentMSecsSinceEpoch();
  if (nowMs - lastScaleMs > 500) {
    ui->StatsPlot->yAxis->rescale(true);
    auto r = ui->StatsPlot->yAxis->range();
    ui->StatsPlot->yAxis->setRange(r.lower - 0.1*r.size(), r.upper + 0.1*r.size());
    lastScaleMs = nowMs;
  }
  ui->StatsPlot->replot(QCustomPlot::rpQueuedReplot);
}

// ---------- WebEngine (기존 웹 지도) ----------
void v2xManagerWindow::init_map() {
  web_channel_ = new QWebChannel(this);
  map_bridge_  = new MapBridge(this);
  web_channel_->registerObject(QStringLiteral("Bridge"), map_bridge_);
  ui->mapView->page()->setWebChannel(web_channel_);
  ui->mapView->load(QUrl(QStringLiteral("qrc:/web/map.html")));
  connect(ui->mapView, &QWebEngineView::loadFinished, this, [this](bool ok){
    if (ok && map_bridge_) emit map_bridge_->panTo(128.3985328, 35.6481281, 16.0);
  });
}

// ---------- 버튼 그룹 등록 ----------
void v2xManagerWindow::register_control_mode_buttons() {
  control_buttons.addWidget(ui->PushButton_DirectControl);
  control_buttons.addWidget(ui->PushButton_IndirectControl);
}
void v2xManagerWindow::register_video_mode_buttons() {
  video_mode_buttons.addWidget(ui->PushButton_VideoMode_Single);
  video_mode_buttons.addWidget(ui->PushButton_VideoMode_Multiple);
}

// ---------- 차량 측 제어권 중재 ----------
// .ui 파일을 수정하지 않고 Direct/Indirect 버튼이 들어 있는 레이아웃에
// 두 개를 덧붙인다. 스타일은 옆 버튼에서 그대로 가져와 이질감을 없앤다.
void v2xManagerWindow::register_authority_buttons() {
  QWidget* host = ui->PushButton_DirectControl->parentWidget();
  if (!host || !host->layout()) {
    ROS_WARN("[v2xManagerWindow] 제어권 버튼을 넣을 레이아웃을 찾지 못했다");
    return;
  }
  const QString style = ui->PushButton_DirectControl->styleSheet();

  btn_authority_auto_ = new QPushButton(QStringLiteral("자율주행"), host);
  // 여기는 모드 선택 라벨이다 (자율주행 / TOD). 누르는 즉시 넘어가지는 않고
  // 차량 패널의 [ToD 요청]과 같은 인계 시퀀스를 탄다 — 툴팁에 명시한다.
  btn_authority_tod_  = new QPushButton(QStringLiteral("TOD"), host);
  for (QPushButton* b : {btn_authority_auto_, btn_authority_tod_}) {
    b->setStyleSheet(style);
    b->setMinimumHeight(ui->PushButton_DirectControl->minimumHeight());
    host->layout()->addWidget(b);
  }
  authority_buttons.addWidget(btn_authority_auto_);
  authority_buttons.addWidget(btn_authority_tod_);

  // ★ 수동 연결이다. setupUi 의 connectSlotsByName 은 이 버튼들이 생기기
  //   전에 이미 돌았으므로 on_<objectName>_clicked 규칙이 통하지 않는다.
  connect(btn_authority_auto_, &QPushButton::clicked, this, [this]() {
    emit signal_authority_changed(true);
  });
  connect(btn_authority_tod_, &QPushButton::clicked, this, [this]() {
    emit signal_authority_changed(false);
  });

  refresh_authority_buttons();
}

// 버튼 활성 여부의 판단 주체는 follower 다 (engage_ready). 여기서 조건을
// 다시 구현하면 follower 와 어긋나 "버튼은 눌리는데 아무 일도 안 일어나는"
// 상태가 된다 — 차량 측 패널에서 실제로 겪은 문제다.
void v2xManagerWindow::refresh_authority_buttons() {
  if (!btn_authority_auto_ || !btn_authority_tod_) return;

  const bool is_auto = (authority_mode_ == QStringLiteral("AUTONOMOUS"));
  const bool ready   = engage_ready_.isEmpty();

  btn_authority_auto_->setEnabled(!is_auto && ready);
  btn_authority_tod_->setEnabled(is_auto);

  btn_authority_auto_->setToolTip(
      ready ? QStringLiteral("자율주행으로 제어권을 넘깁니다")
            : QStringLiteral("지금은 불가: %1").arg(engage_ready_));
  btn_authority_tod_->setToolTip(QStringLiteral(
      "제동으로 세운 뒤 TOD 로 제어권을 넘깁니다.\n"
      "정차 후 조작자의 가속 명령이 오면 넘어갑니다."));

  if (!authority_mode_.isEmpty()) {
    authority_buttons.switchFocusTo(
        is_auto ? btn_authority_auto_ : btn_authority_tod_, backgroundGreen);
  }
}

void v2xManagerWindow::set_engage_ready(QString reason) {
  engage_ready_ = reason.trimmed();
  refresh_authority_buttons();
}

void v2xManagerWindow::set_authority_mode(QString mode) {
  authority_mode_ = mode.trimmed();
  refresh_authority_buttons();
}

// 자율주행이 끝나거나 실패했을 때 TOD 세션을 START 로 올리는 경로.
// 기존 버튼 슬롯을 그대로 부른다 — 버튼 문구(Start/Stop)와 내부 상태가
// 어긋나지 않게 하려면 상태 전이를 한 곳에 모아야 한다.
void v2xManagerWindow::request_session(QString action) {
  const QString a = action.trimmed().toUpper();
  if (!ui->StartAndStopBtn->isEnabled()) {
    ROS_WARN("[v2xManagerWindow] 세션 요청 '%s' 무시 — 아직 연결되지 않았다",
             a.toStdString().c_str());
    return;
  }
  const bool started = (ui->StartAndStopBtn->text() != QStringLiteral("Start"));
  if (a == QStringLiteral("START") && !started) {
    ROS_WARN("[v2xManagerWindow] 세션 START (자율주행 스택 요청)");
    on_StartAndStopBtn_clicked();
  } else if (a == QStringLiteral("STOP") && started) {
    ROS_WARN("[v2xManagerWindow] 세션 STOP (자율주행 스택 요청)");
    on_StartAndStopBtn_clicked();
  }
}

// ---------- 콤보/리스트 ----------
void v2xManagerWindow::fillComboBox(std::vector<std::string> configNodes)
{
  for (const auto& node : configNodes) {
    if (node == "IpAddress") {
      auto ips = v2xHeaderDeserializer::vectorLoad(_pathToYamlFile, node);
      for (const auto& s : toQStringList(ips)) ui->ComboBox_IpAddress->addItem(s);

    } else if (node == "Port") {
      auto ports = v2xHeaderDeserializer::vectorLoad(_pathToYamlFile, node);
      for (const auto& s : toQStringListPorts(ports)) ui->ComboBox_Port->addItem(s);

    } else if (node == "DeviceType") {
      deviceTypes = v2xHeaderDeserializer::mapLoad(_pathToYamlFile, node);
      for (const auto& kv : deviceTypes) ui->ComboBox_DeviceType->addItem(QString::fromStdString(kv.second));

    } else if (node == "ServiceID") {
      serviceIDs = v2xHeaderDeserializer::mapLoad(_pathToYamlFile, node);
      for (const auto& kv : serviceIDs) ui->ComboBox_ServiceID->addItem(QString::fromStdString(kv.second));

    } else if (node == "TelecomType") {
      telecomTypes = v2xHeaderDeserializer::mapLoad(_pathToYamlFile, node);
      for (const auto& kv : telecomTypes) ui->ComboBox_TelecomType->addItem(QString::fromStdString(kv.second));

    } else if (node == "RegionID") {
      regionIDs = v2xHeaderDeserializer::mapLoad(_pathToYamlFile, node);
      for (const auto& kv : regionIDs) ui->ComboBox_RegionID->addItem(QString::fromStdString(kv.second));

    } else if (node == "ActionType") {
      actionTypes = v2xHeaderDeserializer::mapLoad(_pathToYamlFile, node);
      for (const auto& kv : actionTypes) ui->ComboBox_ActionType->addItem(QString::fromStdString(kv.second));

    } else if (node == "CommunicationID") {
      comIDs = v2xHeaderDeserializer::mapLoad(_pathToYamlFile, node);
      for (const auto& kv : comIDs) ui->ComboBox_ComID->addItem(QString::fromStdString(kv.second));

    } else if (node == "PayloadType") {
      payloadTypes = v2xHeaderDeserializer::mapLoad(_pathToYamlFile, node);
      for (const auto& kv : payloadTypes) ui->ComboBox_PayloadType->addItem(QString::fromStdString(kv.second));
    }
  }

  if (ui->ComboBox_IpAddress->count() == 0) ui->ComboBox_IpAddress->addItem("127.0.0.1");
  if (ui->ComboBox_Port->count() == 0)      ui->ComboBox_Port->addItem("47347");
}

void v2xManagerWindow::fill_list_widget(std::string configNode)
{
  psids = v2xHeaderDeserializer::mapLoad(_pathToYamlFile, configNode);
  ui->listWidget_PSID_Left->clear();
  if (psids.empty()) return;

  for (const auto& kv : psids)
    ui->listWidget_PSID_Left->addItem(QString::fromStdString(kv.second));
}

// ---------- 기본 콤보 세트 ----------
void v2xManagerWindow::setVehicleComboBox()
{
  if (!deviceTypes.empty()) ui->ComboBox_DeviceType->setCurrentText(firstValueOrEmpty(deviceTypes));
  if (!serviceIDs.empty())  ui->ComboBox_ServiceID->setCurrentText(firstValueOrEmpty(serviceIDs));
  if (!telecomTypes.empty()) ui->ComboBox_TelecomType->setCurrentText(firstValueOrEmpty(telecomTypes));
  if (!actionTypes.empty())  ui->ComboBox_ActionType->setCurrentText(firstValueOrEmpty(actionTypes));
  if (!regionIDs.empty())    ui->ComboBox_RegionID->setCurrentText(firstValueOrEmpty(regionIDs));
  if (!comIDs.empty())       ui->ComboBox_ComID->setCurrentText(firstValueOrEmpty(comIDs));
  if (!payloadTypes.empty()) ui->ComboBox_PayloadType->setCurrentText(firstValueOrEmpty(payloadTypes));
}
void v2xManagerWindow::setOperatorComboBox() { setVehicleComboBox(); }

// ---------- 헤더 구성 ----------
void v2xManagerWindow::update_header() {
  for (const auto& kv : deviceTypes)
    if (kv.second == ui->ComboBox_DeviceType->currentText().toStdString()) gui_v2x_db.eDeviceType = kv.first;
  for (const auto& kv : telecomTypes)
    if (kv.second == ui->ComboBox_TelecomType->currentText().toStdString()) gui_v2x_db.eTeleCommType = kv.first;

  gui_v2x_db.unDeviceId = DeviceId;

  for (const auto& kv : serviceIDs)
    if (kv.second == ui->ComboBox_ServiceID->currentText().toStdString()) gui_v2x_db.eServiceId = kv.first;
  for (const auto& kv : actionTypes)
    if (kv.second == ui->ComboBox_ActionType->currentText().toStdString()) gui_v2x_db.eActionType = kv.first;
  for (const auto& kv : regionIDs)
    if (kv.second == ui->ComboBox_RegionID->currentText().toStdString()) gui_v2x_db.eRegionId = kv.first;
  for (const auto& kv : payloadTypes)
    if (kv.second == ui->ComboBox_PayloadType->currentText().toStdString()) gui_v2x_db.ePayloadType = kv.first;
  for (const auto& kv : comIDs)
    if (kv.second == ui->ComboBox_ComID->currentText().toStdString()) gui_v2x_db.eCommId = kv.first;

  gui_v2x_db.usDbVer = DbVer;
  gui_v2x_db.usHwVer = HwVer;
  gui_v2x_db.usSwVer = SwVer;
}

// ---------- IP ----------
void v2xManagerWindow::readAndStoreOwnIpAddresses() {
  struct ifaddrs* ifAddrStruct = nullptr;
  if (getifaddrs(&ifAddrStruct) == -1) return;

  for (auto* ifa = ifAddrStruct; ifa != nullptr; ifa = ifa->ifa_next) {
    if (!ifa->ifa_addr) continue;
    if (ifa->ifa_addr->sa_family == AF_INET) {
      auto* sa = (struct sockaddr_in*)(ifa->ifa_addr);
      char addr[INET_ADDRSTRLEN] = {0};
      inet_ntop(AF_INET, &(sa->sin_addr), addr, INET_ADDRSTRLEN);
      _listOfIpAddressesPC.emplace_back(addr);
    }
  }
  if (ifAddrStruct) freeifaddrs(ifAddrStruct);

  g_listWithPriorities = { std::string(PRIO_LAN), std::string(PRIO_LOOPBACK) };
  std::sort(_listOfIpAddressesPC.begin(), _listOfIpAddressesPC.end(), sortIpAddresses);
}
void v2xManagerWindow::addIpAddressesToComboBox() {
  for (const auto& ip : _listOfIpAddressesPC)
    ui->ComboBox_IpAddressDevice->addItem(QString::fromLocal8Bit(ip.c_str()));
}

// ---------- UI enable ----------
void v2xManagerWindow::change_button_status_after_clicked_on_connect(bool conFlag) {
  ui->ComboBox_IpAddress->setEnabled(!conFlag);
  ui->ComboBox_Port->setEnabled(!conFlag);
  ui->ComboBox_DeviceType->setEnabled(!conFlag);
  ui->ComboBox_ServiceID->setEnabled(!conFlag);
  ui->ComboBox_TelecomType->setEnabled(!conFlag);
  ui->ComboBox_RegionID->setEnabled(!conFlag);
  ui->ComboBox_ActionType->setEnabled(!conFlag);
  ui->ComboBox_ComID->setEnabled(!conFlag);
  ui->ComboBox_PayloadType->setEnabled(!conFlag);

  ui->radioButton_Operator->setEnabled(!conFlag);
  ui->radioButton_Vehicle->setEnabled(!conFlag);
  ui->StartAndStopBtn->setEnabled(conFlag);
  control_buttons.enableButtons(conFlag);
  video_mode_buttons.enableButtons(conFlag);
}

void v2xManagerWindow::change_ui_status_after_clicked_mode(bool mode_flag) {
  if (mode_flag) {
    mode_status = 1; // Operator
    setOperatorComboBox();
  } else {
    mode_status = 0; // Vehicle
    setVehicleComboBox();
    control_buttons.initialButtons();
    video_mode_buttons.initialButtons();
  }

  ui->BrowseAndOkBtn->setEnabled(mode_flag);
  ui->LineEdit_PathToInputDevice->setEnabled(mode_flag);
  ui->ComboBox_Port->setEnabled(mode_flag);
  control_buttons.enableButtons(mode_flag);
  video_mode_buttons.enableButtons(mode_flag);
  ui->pushButton_ServerDel->setEnabled(mode_flag);

  emit signal_on_radioBtn_Select_clicked(mode_status);
}

// ---------- 라벨 ----------
void v2xManagerWindow::update_safety_driver_status_labels() {
  ui->Label_EmergencyBreakReleased->setStyleSheet(
      gui_status.vehicle_emergency_stop_released ? backgroundGreen : backgroundRed);
  ui->Label_EPSReleased->setStyleSheet(
      gui_status.vehicle_lat_control_status ? backgroundGreen : backgroundRed);
  ui->Label_ACCReleased->setStyleSheet(
      gui_status.vehicle_lon_control_status ? backgroundGreen : backgroundRed);
}

// ---------- 좌측 메뉴 ----------
void v2xManagerWindow::on_statusBtn_clicked()    { ui->stackedWidget->setCurrentIndex(0); ui->menuLabel->setText("Status"); }

// ★ map 버튼: Lanelet2 파일 열기 → 로드 → 페이지 전환
void v2xManagerWindow::on_mapBtn_clicked() { ui->stackedWidget->setCurrentIndex(1);
  ui->menuLabel->setText("Lanelet2 Map");
  // open_lanelet2_map();
}

void v2xManagerWindow::on_statusV2XBtn_clicked() { ui->stackedWidget->setCurrentIndex(2); ui->menuLabel->setText("V2X Status"); }
void v2xManagerWindow::on_dataBtn_clicked()      { ui->stackedWidget->setCurrentIndex(3); ui->menuLabel->setText("Data Analysis"); }
void v2xManagerWindow::on_reportBtn_clicked()    { ui->stackedWidget->setCurrentIndex(4); ui->menuLabel->setText("Reports"); }
void v2xManagerWindow::on_settingBtn_clicked()   { ui->stackedWidget->setCurrentIndex(5); ui->menuLabel->setText("Setting"); }
void v2xManagerWindow::on_infoBtn_clicked()      { ui->stackedWidget->setCurrentIndex(6); ui->menuLabel->setText("Information"); }

// ---------- 라디오 ----------
void v2xManagerWindow::on_radioButton_Vehicle_clicked()  { change_ui_status_after_clicked_mode(false); }
void v2xManagerWindow::on_radioButton_Operator_clicked() { change_ui_status_after_clicked_mode(true); }

// ---------- Connect ----------
void v2xManagerWindow::on_connectBtn_clicked()
{
  if (ui->connectBtn->text() == "Connect") {
    ui->connectBtn->setText("Disconnect");
    change_button_status_after_clicked_on_connect(true);
    ui->Label_connectState->setText("Uplink...");

    set_gui_connection_status_to(tod_msgs::Status::TOD_STATUS_UPLINK_ONLY);
    emit signal_on_connectBtn_Connect_clicked(
        ui->ComboBox_IpAddress->currentText().toStdString(),
        ui->ComboBox_Port->currentText().toInt(),
        ui->ComboBox_IpAddressDevice->currentText().toStdString()
    );
  } else {
    ui->connectBtn->setText("Connect");
    change_button_status_after_clicked_on_connect(false);
    ui->StartAndStopBtn->setText("Start");
    set_gui_connection_status_to(tod_msgs::Status::TOD_STATUS_IDLE);
    emit signal_on_connectBtn_Disconnect_clicked();
  }
}

// ---------- Start/Stop ----------
void v2xManagerWindow::on_StartAndStopBtn_clicked() {
  if (ui->StartAndStopBtn->text() == "Start") {
    ui->StartAndStopBtn->setText("Stop");
    ui->Label_connectState->setText("Teleoperation");
    control_buttons.enableButtons(false);

    set_gui_connection_status_to(tod_msgs::Status::TOD_STATUS_TELEOPERATION);
    emit signal_on_StartAndStopBtn_Start_clicked();
  } else {
    ui->StartAndStopBtn->setText("Start");
    ui->Label_connectState->setText("Uplink...");
    control_buttons.enableButtons(true);

    set_gui_connection_status_to(tod_msgs::Status::TOD_STATUS_UPLINK_ONLY);
    emit signal_on_StartAndStopBtn_Stop_clicked();
  }
}

// ---------- Disconnect(개별 소켓) ----------
static int extractIdFromItemText(const QString& text) {
  const QString idStr = text.split(" - ").value(0);
  bool ok = false; int id = idStr.toInt(&ok);
  return ok ? id : -1;
}
void v2xManagerWindow::on_pushButton_ServerDel_clicked() {
  if (auto* item = ui->listWidget_Server->currentItem()) {
    const int id = extractIdFromItemText(item->text());
    if (id >= 0) {
      emit signal_on_closeSocketBtn_clicked(static_cast<uint32_t>(id));
      delete ui->listWidget_Server->takeItem(ui->listWidget_Server->currentRow());
    }
  }
}
void v2xManagerWindow::on_pushButton_ClientDel_clicked() {
  if (auto* item = ui->listWidget_Client->currentItem()) {
    const int id = extractIdFromItemText(item->text());
    if (id >= 0) {
      emit signal_on_closeSocketBtn_clicked(static_cast<uint32_t>(id));
      delete ui->listWidget_Client->takeItem(ui->listWidget_Client->currentRow());
    }
  }
}

// ---------- PSID ----------
void v2xManagerWindow::on_pushButton_PSID_Add_clicked() {
  if (ui->listWidget_PSID_Left->currentItem()) {
    const QString name = ui->listWidget_PSID_Left->currentItem()->text();
    for (const auto& kv : psids) if (QString::fromStdString(kv.second) == name) {
      emit signal_on_pushButton_PSID_Add_Delete_clicked(kv.first, 0);
      break;
    }
  }
}
void v2xManagerWindow::on_pushButton_PSID_Delete_clicked() {
  if (ui->listWidget_PSID_Right->currentItem()) {
    const QString name = ui->listWidget_PSID_Right->currentItem()->text();
    for (const auto& kv : psids) if (QString::fromStdString(kv.second) == name) {
      emit signal_on_pushButton_PSID_Add_Delete_clicked(kv.first, 1);
      break;
    }
  }
}
void v2xManagerWindow::set_ListWidget_PSID(bool success, int action) {
  if (!success) { ui->Label_connectState->setText("No registration!!"); return; }
  if (action == 0) {
    if (ui->listWidget_PSID_Left->currentItem()) {
      ui->listWidget_PSID_Right->addItem(ui->listWidget_PSID_Left->currentItem()->text());
      delete ui->listWidget_PSID_Left->takeItem(ui->listWidget_PSID_Left->currentRow());
    }
  } else {
    if (ui->listWidget_PSID_Right->currentItem()) {
      ui->listWidget_PSID_Left->addItem(ui->listWidget_PSID_Right->currentItem()->text());
      delete ui->listWidget_PSID_Right->takeItem(ui->listWidget_PSID_Right->currentRow());
    }
  }
}
// ---------- map load ----------
void v2xManagerWindow::on_BrowseAndOkBtn_map_clicked() {
  const QString file = QFileDialog::getOpenFileName(
      this, tr("Open Autoware Lanelet2 Map (.osm)"),
      QDir::homePath(),
      tr("OSM Files (*.osm *.xml)"));
  if (file.isEmpty()) return;
  ui->LineEdit_PathToMap->setText(file);
  if (!loadLanelet2IntoCanvas(file)) {
    QMessageBox::warning(this, "Error", "Failed to load Lanelet2 map");
  }
}

// ---------- DB 저장 ----------
void v2xManagerWindow::on_pushButton_DBconfigSave_clicked() {
  update_header();
  emit signal_on_pushButton_DBconfigSave_clicked(gui_v2x_db);
}

// ---------- 파일 ----------
void v2xManagerWindow::on_BrowseAndOkBtn_clicked() {
  std::string expectedPath = ros::package::getPath("tod_input_devices") + std::string("/config");
  QString fileName = QFileDialog::getOpenFileName(
      this, tr("Open Input Device Config Files"),
      QString::fromStdString(expectedPath),
      tr("Config Files (*.yaml)"));
  if (!fileName.isEmpty()) {
    ui->LineEdit_PathToInputDevice->setText(fileName);
    emit signal_input_device_changed(fileName.toStdString());
  }
}
void v2xManagerWindow::on_SaveDirectoryBtn_clicked() {
  QString directoryName = QFileDialog::getExistingDirectory(
      this, "Directory Select", QStringLiteral("/home"),
      QFileDialog::ShowDirsOnly);
  if (!directoryName.isEmpty()) {
    ui->LineEdit_PathSaveDirectory->setText(directoryName);
    emit signal_save_directory_path_changed(directoryName.toStdString());
  }
}

// ---------- 모드/비디오 ----------
void v2xManagerWindow::on_PushButton_DirectControl_clicked() {
  emit signal_control_mode_changed(tod_msgs::Status::CONTROL_MODE_DIRECT);
  control_buttons.switchFocusTo(ui->PushButton_DirectControl, backgroundGreen);
  set_gui_status_control_mode(tod_msgs::Status::CONTROL_MODE_DIRECT);
}
void v2xManagerWindow::on_PushButton_IndirectControl_clicked() {
  emit signal_control_mode_changed(tod_msgs::Status::CONTROL_MODE_INDIRECT);
  control_buttons.switchFocusTo(ui->PushButton_IndirectControl, backgroundGreen);
  set_gui_status_control_mode(tod_msgs::Status::CONTROL_MODE_INDIRECT);
}
void v2xManagerWindow::on_PushButton_VideoMode_Single_clicked()  { /* 필요 시 */ }
void v2xManagerWindow::on_PushButton_VideoMode_Multiple_clicked(){ /* 필요 시 */ }

void v2xManagerWindow::bind_slider_and_lineEdit(QSlider *slider, QLineEdit *lineEdit, const std::string &name)
{
    connect(slider, &QSlider::valueChanged, this, [this, lineEdit, name](int value) {
        lineEdit->setText(QString::number(value));
        emit control_value_changed(name, value); // 슬라이더에서 값 변경 시 emit
    });

    connect(lineEdit, &QLineEdit::editingFinished, this, [this, slider, lineEdit, name]() {
        bool ok = false;
        int value = lineEdit->text().toInt(&ok);
        if(name == "MaxVelocity"){
          if(value < 10) value = 10;
          else if(value > 50) value = 50;
        }
        if (ok) {
            slider->setValue(value);
            emit control_value_changed(name, value); // 라인에디트에서 값 변경 시 emit
        }
    });
}

// ---------- 종료 ----------
void v2xManagerWindow::quitAll() { QApplication::quit(); }

// ---------- 창 앞으로 ----------
// 차량측 waypoint 패널이 [TOD 복귀] 로 제어권을 넘긴 직후 호출된다.
// 제어권은 넘어갔는데 조작 화면이 패널 뒤에 가려져 있으면 안전요원이 그걸
// 찾느라 시간을 버린다 — 넘긴 즉시 조작 가능한 화면을 띄운다.
//
// ★ 요청해도 안 올라올 수 있다. GNOME 계열 데스크톱은 포커스 탈취 방지 때문에
//   다른 앱이 보낸 활성화 요청을 거절하고 작업표시줄만 깜빡이게 만든다. 거절
//   여부는 비동기라 즉시 알 수 없어서, 잠시 뒤에 확인하고 단계적으로 물러선다.
//
//   1단계  showNormal + raise + activateWindow + requestActivate (표준 경로)
//   2단계  거절됐고 force_on_top 이 켜져 있으면 항상-위 힌트를 짧게 켰다 끈다
//   3단계  그래도 안 되면 alert() — 작업표시줄 깜빡임으로라도 알린다
//
//   2단계를 기본값으로 두지 않는 이유: 윈도우 플래그를 바꾸면 네이티브 윈도우가
//   재생성되는데, 이 창에는 QWebEngineView(지도)가 들어 있어 재초기화 부작용이
//   있을 수 있다. 실기에서 1단계로 부족하다고 확인되면 파라미터로 켠다.
//     rosparam set /tod_manager_node/focus_force_on_top true
void v2xManagerWindow::bring_to_front(const QString& reason) {
  ROS_INFO_STREAM("[tod_manager] 창 앞으로 요청 수신 — " << reason.toStdString());

  setWindowState((windowState() & ~Qt::WindowMinimized) | Qt::WindowActive);
  showNormal();
  raise();
  activateWindow();
  if (QWindow* wh = windowHandle())
    wh->requestActivate();

  // 창 관리자가 받아들였는지 확인한 뒤에 물러선다 (즉시 검사하면 항상 false).
  QTimer::singleShot(250, this, [this]() {
    if (isActiveWindow()) {
      ROS_INFO("[tod_manager] 창이 앞으로 올라왔다");
      return;
    }
    bool force = false;
    ros::NodeHandle pnh("~");
    pnh.param<bool>("focus_force_on_top", force, false);
    if (!force) {
      ROS_WARN("[tod_manager] 창 관리자가 활성화 요청을 거절했다 "
               "(포커스 탈취 방지). 작업표시줄 알림으로 대체한다. "
               "강제로 올리려면: rosparam set "
               "/tod_manager_node/focus_force_on_top true");
      QApplication::alert(this, 3000);
      return;
    }
    ROS_WARN("[tod_manager] 활성화 거절 — 항상-위 힌트로 강제 (창 재생성됨)");
    const Qt::WindowFlags saved = windowFlags();
    setWindowFlags(saved | Qt::WindowStaysOnTopHint);
    show();
    raise();
    activateWindow();
    // 힌트를 남겨두면 다른 창을 영영 가린다. 곧바로 되돌린다.
    QTimer::singleShot(500, this, [this, saved]() {
      setWindowFlags(saved);
      show();
    });
  });
}

// ---------- 상태 라벨 ----------
void v2xManagerWindow::change_emergency_stop_released(uint8_t released) {
  gui_status.vehicle_emergency_stop_released = released;
  update_safety_driver_status_labels();
}
void v2xManagerWindow::lat_approved(uint8_t approved) {
  gui_status.vehicle_lat_control_status = approved;
  update_safety_driver_status_labels();
}
void v2xManagerWindow::lon_approved(uint8_t approved) {
  gui_status.vehicle_lon_control_status = approved;
  update_safety_driver_status_labels();
}

// ---------- 소켓 ID ----------
void v2xManagerWindow::get_socket_id(bool success, uint32_t socket_id) {
  if (!success) {
    ui->Label_connectState->setText(mode_status == 0 ? "Client ip error!!" : "Server ip error!!");
    return;
  }
  const QString socket_info = ui->ComboBox_IpAddress->currentText() + ":" + ui->ComboBox_Port->currentText();
  const QString itemText = QString::number(socket_id) + " - " + socket_info;

  if (mode_status == 0) ui->listWidget_Client->addItem(itemText);
  else                  ui->listWidget_Server->addItem(itemText);
  last_added_socket_id_ = socket_id;
}

// ---------- 컨트롤 ----------
void v2xManagerWindow::get_control_command_data(const tod_msgs::ControlCmd& c) {
  ui->label_OperID_Value->setText(QString::fromStdString(c.operator_id));

  if      (c.control_type == tod_msgs::ControlCmd::TOD_CONTROL_RAW) ui->label_ControlType_Value->setText("RAW");
  else if (c.control_type == tod_msgs::ControlCmd::TOD_CONTROL_ACC) ui->label_ControlType_Value->setText("ACC");
  else                                                              ui->label_ControlType_Value->setText("VEL");

  ui->label_SteeringAng_Value->setText(QString::number(static_cast<int>(c.control.steering_angle)));
  switch (c.shift.data) {
    case eGearPosition::GEARPOSITION_PARK:    ui->label_OperGear_Value->setText("P"); break;
    case eGearPosition::GEARPOSITION_REVERSE: ui->label_OperGear_Value->setText("R"); break;
    case eGearPosition::GEARPOSITION_NEUTRAL: ui->label_OperGear_Value->setText("N"); break;
    case eGearPosition::GEARPOSITION_DRIVE:   ui->label_OperGear_Value->setText("D"); break;
  }

  ui->label_OperAcc_Value->setText(QString::number(c.acceleration));
  ui->label_OperThrottle_Value->setText(QString::number(c.control.throttle));
  ui->label_OperBrake_Value->setText(QString::number(c.control.brake));
  ui->label_RemoteSignal_Value->setText(c.remote_flag ? "ON" : "OFF");
  ui->label_StreamSignal_Value->setText(c.stream_flag ? "ON" : "OFF");

  switch (c.indicator.data) {
    case 3:                           ui->label_OperIndicator_Value->setText("Emergency"); break;
    case eIndicator::INDICATOR_LEFT:  ui->label_OperIndicator_Value->setText("Left"); break;
    case eIndicator::INDICATOR_RIGHT: ui->label_OperIndicator_Value->setText("Right"); break;
    default:                          ui->label_OperIndicator_Value->setText("OFF"); break;
  }
}

// ---------- 차량 데이터 ----------
void v2xManagerWindow::get_probe_vehicle_data(const tod_msgs::ProbeVehicleData& p) {
  ui->label_VehicleName_Value->setText(QString::fromStdString(p.vehicle_name));
  ui->label_VehicleID_Value->setText(QString::fromStdString(p.vehicle_id));
  ui->label_VehicleType_Value->setText(QString::number(p.vehicle_type));
  ui->label_VehicleSteering_Value->setText(QString::number(p.steering_wheel));
  ui->label_VehicleACC_Value->setText(QString::number(p.acceleration, 'f', 2));
  ui->label_VehicleSpeed_Value->setText(QString::number(p.velocity));
  ui->label_long_Value->setText(QString::number(p.longitude, 'f', 5));
  ui->label_lat_Value->setText(QString::number(p.latitude, 'f', 5));
  ui->label_Elevation_Value->setText(QString::number(p.altitude, 'f', 5));
  ui->label_Heading_Value->setText(QString::number(p.heading, 'f', 2));

  switch (p.gear_status) {
    case eGearPosition::GEARPOSITION_PARK:    ui->label_VehicleGear_Value->setText("P"); break;
    case eGearPosition::GEARPOSITION_REVERSE: ui->label_VehicleGear_Value->setText("R"); break;
    case eGearPosition::GEARPOSITION_NEUTRAL: ui->label_VehicleGear_Value->setText("N"); break;
    case eGearPosition::GEARPOSITION_DRIVE:   ui->label_VehicleGear_Value->setText("D"); break;
  }

  if      (p.vehicle_mode_status == 0) ui->label_RemoteStatus_Value->setText("Manual");
  else if (p.vehicle_mode_status == 1) ui->label_RemoteStatus_Value->setText("Auto");
  else if (p.vehicle_mode_status == 2) ui->label_RemoteStatus_Value->setText("Remote");

  if (map_bridge_ && std::isfinite(p.longitude) && std::isfinite(p.latitude)) {
    emit map_bridge_->setCarPosition(p.longitude, p.latitude, p.heading, QString::fromStdString(p.vehicle_id));
  }

  if (lanelet_canvas_) {
    lanelet_canvas_->setVehiclePoseGeo(p.latitude, p.longitude, p.heading);
  }

  const double t = QDateTime::currentMSecsSinceEpoch()/1000.0;
  QMetaObject::invokeMethod(this, [=](){
    add_point(metrics_.at("car_speed").graph, t, static_cast<double>(p.velocity));
    add_point(metrics_.at("steering").graph,  t, static_cast<double>(p.steering_wheel));
  }, Qt::QueuedConnection);
}

// ---------- V2X 통계 ----------
void v2xManagerWindow::get_v2x_stats(const nr_v2x_msgs::V2XStat& s) {
  ui->lineEdit_Latency->setText(QString::number(s.e2e_latency));
  ui->label_LatencyTotal_Value->setText(QString::number(s.e2e_latency));
  ui->label_LatencyMtoM_Value->setText(QString::number(s.modem_latency / 100));
  ui->lineEdit_Distance->setText(QString::number(s.distance));

  const double t = QDateTime::currentMSecsSinceEpoch()/1000.0;
  QMetaObject::invokeMethod(this, [=](){
    add_point(metrics_.at("latency").graph, t, static_cast<double>(s.e2e_latency));
    add_point(metrics_.at("PDR").graph, t, static_cast<double>(s.ssov_pdr));
  }, Qt::QueuedConnection);
}

// ---------- 모뎀 ----------
void v2xManagerWindow::get_modem_status(const nr_v2x_msgs::ModemRxStatus& rx,
                                        const nr_v2x_msgs::ModemTxStatus& tx) {
  if (ui->comboBox_v2xStatus->currentText().toStdString() != "Modem") return;

  ui->label_TX_Device_Value->setText(QString::number(tx.dev_id));
  ui->label_TX_HW_Value->setText(QString::number(tx.hw_ver));
  ui->label_TX_SW_Value->setText(QString::number(tx.sw_ver));
  ui->label_TX_Time_Value->setText(QString::number(tx.device_timestamp));
  ui->label_TX_Power_Value->setText(QString::number(tx.tx_power));
  ui->label_TX_freq_Value->setText(QString::number(tx.freq));
  ui->label_TX_bandwidth_Value->setText(QString::number(tx.bandwidth));
  ui->label_TX_SCS_Value->setText(QString::number(tx.scs));
  ui->label_TX_MCS_Value->setText(QString::number(tx.mcs));
  ui->label_TX_lat_Value->setText(QString::number(tx.latitude, 'f', 6));
  ui->label_TX_long_Value->setText(QString::number(tx.longitude, 'f', 6));

  ui->label_RX_Device_Value->setText(QString::number(rx.dev_id));
  ui->label_RX_HW_Value->setText(QString::number(rx.hw_ver));
  ui->label_RX_SW_Value->setText(QString::number(rx.sw_ver));
  ui->label_RX_Time_Value->setText(QString::number(rx.device_timestamp));
  ui->label_RX_RSSI_Value->setText(QString::number(rx.rssi));
  ui->label_RX_RCPI_Value->setText(QString::number(rx.rcpi));
  ui->label_RX_lat_Value->setText(QString::number(rx.latitude, 'f', 6));
  ui->label_RX_long_Value->setText(QString::number(rx.longitude, 'f', 6));
}

// ---------- 통신장치(OBU/RSU) ----------
void v2xManagerWindow::get_com_status(const nr_v2x_msgs::CommUnitStatus& cs) {
  if (ui->comboBox_v2xStatus->currentText().toStdString() == "Modem") return;

  if (cs.dev_type == 11) {
    ui->groupBox_TX_status->setTitle("TX-OBU Comm Status");
    ui->groupBox_RX_status->setTitle("RX-OBU Comm Status");
  } else if (cs.dev_type == 21) {
    ui->groupBox_TX_status->setTitle("TX-RSU Comm Status");
    ui->groupBox_RX_status->setTitle("RX-RSU Comm Status");
  } else {
    ui->groupBox_TX_status->setTitle("TX- Comm Status");
    ui->groupBox_RX_status->setTitle("RX- Comm Status");
  }

  if (cs.tx_rx == 0) {
    ui->label_TX_Device_Value->setText(QString::number(cs.dev_id));
    ui->label_TX_HW_Value->setText(QString::number(cs.hw_ver));
    ui->label_TX_SW_Value->setText(QString::number(cs.sw_ver));
    ui->label_TX_Time_Value->setText(QString::number(cs.device_timestamp));
    ui->label_TX_Power_Value->setText("NULL");
    ui->label_TX_freq_Value->setText("NULL");
    ui->label_TX_bandwidth_Value->setText("NULL");
    ui->label_TX_SCS_Value->setText("NULL");
    ui->label_TX_MCS_Value->setText("NULL");
    ui->label_TX_lat_Value->setText("NULL");
    ui->label_TX_long_Value->setText("NULL");
  } else {
    ui->label_RX_Device_Value->setText(QString::number(cs.dev_id));
    ui->label_RX_HW_Value->setText(QString::number(cs.hw_ver));
    ui->label_RX_SW_Value->setText(QString::number(cs.sw_ver));
    ui->label_RX_Time_Value->setText(QString::number(cs.device_timestamp));
    ui->label_RX_RSSI_Value->setText("NULL");
    ui->label_RX_RCPI_Value->setText("NULL");
    ui->label_RX_lat_Value->setText("NULL");
    ui->label_RX_long_Value->setText("NULL");
  }
}

// ---------- 네트워크 ----------
const tcpip_msgs::LinkMetrics*
v2xManagerWindow::findMetricsBySocketId(const tcpip_msgs::status& st, uint32_t socketId) const {
  for (const auto& m : st.socket_metrics) {
    if (m.socket_id == socketId) return &m;
  }
  return nullptr;
}

void v2xManagerWindow::change_network_status(const tcpip_msgs::status& st,
                                             const std::string& remote_info,
                                             bool socket_add_flag)
{
  gui_network_msg = st;

  if (socket_add_flag) {
    const QString item = QString::number(st.tcp_sockets.back().id) + " - " + QString::fromStdString(remote_info);
    if (mode_status == 0) ui->listWidget_Server->addItem(item);
    else                  ui->listWidget_Client->addItem(item);
  }

  uint32_t sid = 0;
  if (!st.tcp_sockets.empty()) sid = st.tcp_sockets.back().id;

  if (auto met = findMetricsBySocketId(st, sid)) {
    const double txMbps = met->tx_bps / 1e6;
    const double rxMbps = met->rx_bps / 1e6;
    ui->label_SendBytesPer_Value->setText(QString::number(txMbps));
    ui->label_RecvBytesPer_Value->setText(QString::number(rxMbps));

    const double pdrPct = met->pdr_rx * 100.0;
    const double t = QDateTime::currentMSecsSinceEpoch()/1000.0;
    const double pdrForChart = std::clamp(pdrPct, 0.0, 100.0);
    QMetaObject::invokeMethod(this, [=](){
      add_point(metrics_.at("PDR").graph, t, pdrForChart);
    }, Qt::QueuedConnection);
  }
}

// ---------- Lanelet2: 파일 열기/로드 ----------
static std::string tryExtractProj4(const QString& osmPath) {
  QFile f(osmPath);
  if (!f.open(QIODevice::ReadOnly | QIODevice::Text)) return {};
  const QString xml = QString::fromUtf8(f.readAll());
  f.close();
  // 1) <tag k="geoReference" v="+proj=...">  2) <geoReference>+proj=...</geoReference>
  QRegExp rx1("k\\s*=\\s*\"geo(reference|Reference)\"\\s+v\\s*=\\s*\"([^\"]+)\"");
  QRegExp rx2("<geoReference>([^<]+)</geoReference>");
  if (rx1.indexIn(xml) >= 0) return rx1.cap(2).toStdString();
  if (rx2.indexIn(xml) >= 0) return rx2.cap(1).toStdString();
  return {};
}

void v2xManagerWindow::open_lanelet2_map() {
  const QString file = QFileDialog::getOpenFileName(
      this, tr("Open Autoware Lanelet2 Map (.osm)"),
      QDir::homePath(),
      tr("OSM Files (*.osm *.xml)"));
  if (file.isEmpty()) return;

  ui->stackedWidget->setCurrentIndex(1);
  ui->menuLabel->setText("Lanelet2 Map");

  if (!lanelet_canvas_) {
    QMessageBox::warning(this, "Error", "Lanelet canvas not ready");
    return;
  }

  // proj4 추출(있으면 우선 사용) — 사용 중인 함수가 이미 있으시면 그대로 쓰세요.
  const std::string proj4 = tryExtractProj4(file);

  bool ok = false;
  if (!proj4.empty()) {
    lanelet::Origin dummy; // isDefault=true
    ok = lanelet_canvas_->loadLanelet2(file, proj4, dummy);
  } else {
    lanelet::Origin origin(lanelet::GPSPoint{36.7278803, 127.4430473, 0.0});
    ok = lanelet_canvas_->loadLanelet2(file, /*geoRef*/"", origin);
  }

  if (!ok) {
    QMessageBox::warning(this, "Error", "Failed to load Lanelet2 map");
    return;
  }

  lanelet_canvas_->setVehiclePoseGeo(36.7278803, 127.4430473, 0.0);
  lanelet_canvas_->centerOnVehicle();
}

bool v2xManagerWindow::loadLanelet2IntoCanvas(const QString& file) {
  if (file.isEmpty()) return false;

  // mapWidget가 담긴 페이지로 전환
  int pageIdx = ui->stackedWidget->indexOf(ui->mapWidget->parentWidget());
  if (pageIdx >= 0) {
    ui->stackedWidget->setCurrentIndex(pageIdx);
    ui->menuLabel->setText("Lanelet2 Map");
  }

  if (!lanelet_canvas_) {
    QMessageBox::warning(this, "Error", "Lanelet canvas not ready");
    return false;
  }

  // proj4 우선, 없으면 UTM+origin
  const std::string proj4 = tryExtractProj4(file);   // 이미 쓰시던 함수 그대로 활용
  bool ok = false;
  if (!proj4.empty()) {
    lanelet::Origin dummy; // default
    ok = lanelet_canvas_->loadLanelet2(file, proj4, dummy);
  } else {
    lanelet::Origin origin(lanelet::GPSPoint{36.7278803, 127.4430473, 0.0});
    ok = lanelet_canvas_->loadLanelet2(file, /*geoRef*/"", origin);
  }

  if (!ok) return false;

  // 초기 차량 위치/뷰
  lanelet_canvas_->setVehiclePoseGeo(36.7278803, 127.4430473, 0.0);
  lanelet_canvas_->centerOnVehicle();
  return true;
}
