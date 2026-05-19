/********************************************************************************
** Form generated from reading UI file 'v2xManagerWindow.ui'
**
** Created by: Qt User Interface Compiler version 5.12.8
**
** WARNING! All changes made in this file will be lost when recompiling UI file!
********************************************************************************/

#ifndef UI_V2XMANAGERWINDOW_H
#define UI_V2XMANAGERWINDOW_H

#include <QtCore/QVariant>
#include <QtGui/QIcon>
#include <QtWebEngineWidgets/QWebEngineView>
#include <QtWidgets/QApplication>
#include <QtWidgets/QComboBox>
#include <QtWidgets/QFrame>
#include <QtWidgets/QGridLayout>
#include <QtWidgets/QGroupBox>
#include <QtWidgets/QHBoxLayout>
#include <QtWidgets/QLabel>
#include <QtWidgets/QLineEdit>
#include <QtWidgets/QListWidget>
#include <QtWidgets/QMainWindow>
#include <QtWidgets/QPushButton>
#include <QtWidgets/QRadioButton>
#include <QtWidgets/QSlider>
#include <QtWidgets/QSpacerItem>
#include <QtWidgets/QStackedWidget>
#include <QtWidgets/QTabWidget>
#include <QtWidgets/QVBoxLayout>
#include <QtWidgets/QWidget>
#include "qcustomplot.h"

QT_BEGIN_NAMESPACE

class Ui_v2xManagerWindow
{
public:
    QWidget *centralwidget;
    QHBoxLayout *horizontalLayout;
    QWidget *leftMenuContainer;
    QVBoxLayout *verticalLayout;
    QFrame *logo_frame;
    QVBoxLayout *verticalLayout_6;
    QLabel *logoLabel;
    QFrame *frame;
    QVBoxLayout *verticalLayout_2;
    QPushButton *statusBtn;
    QPushButton *mapBtn;
    QPushButton *statusV2XBtn;
    QPushButton *dataBtn;
    QPushButton *reportBtn;
    QSpacerItem *verticalSpacer;
    QFrame *frame_2;
    QVBoxLayout *verticalLayout_5;
    QPushButton *settingBtn;
    QPushButton *infoBtn;
    QFrame *frame_3;
    QVBoxLayout *verticalLayout_4;
    QLabel *versionLabel;
    QWidget *mainBodyContainer;
    QVBoxLayout *verticalLayout_7;
    QFrame *frame_4;
    QHBoxLayout *horizontalLayout_4;
    QFrame *frame_6;
    QHBoxLayout *horizontalLayout_5;
    QLabel *menuLabel;
    QFrame *frame_8;
    QHBoxLayout *horizontalLayout_3;
    QLabel *ipLabel;
    QComboBox *ComboBox_IpAddress;
    QLabel *portLabel;
    QComboBox *ComboBox_Port;
    QPushButton *connectBtn;
    QFrame *shadaw_frame;
    QStackedWidget *stackedWidget;
    QWidget *page_status;
    QHBoxLayout *horizontalLayout_21;
    QFrame *frame_16;
    QVBoxLayout *verticalLayout_12;
    QWebEngineView *mapView;
    QFrame *frame_19;
    QHBoxLayout *horizontalLayout_27;
    QVBoxLayout *verticalLayout_11;
    QLabel *Label_ACCReleased;
    QLabel *Label_EPSReleased;
    QLabel *Label_EmergencyBreakReleased;
    QFrame *frame_20;
    QGridLayout *gridLayout_3;
    QLineEdit *lineEdit_Bitrate;
    QLabel *label_ms;
    QLabel *label_m;
    QLabel *label_Latency;
    QLineEdit *lineEdit_Latency;
    QLabel *label_kbps;
    QLabel *label_Latency_2;
    QLineEdit *lineEdit_Distance;
    QLabel *label_Distance;
    QFrame *frame_12;
    QVBoxLayout *verticalLayout_13;
    QGroupBox *groupBox_3;
    QHBoxLayout *horizontalLayout_24;
    QVBoxLayout *verticalLayout_21;
    QLabel *label_VehicleName;
    QLabel *label_VehicleID;
    QLabel *label_VehicleType;
    QLabel *label_RemoteStatus;
    QLabel *label_VehicleSpeed;
    QLabel *label_VehicleACC;
    QLabel *label_VehicleSteering;
    QLabel *label_VehicleGear;
    QLabel *label_lat;
    QLabel *label_long;
    QLabel *label_Elevation;
    QLabel *label_Heading;
    QVBoxLayout *verticalLayout_22;
    QLabel *label_VehicleName_Value;
    QLabel *label_VehicleID_Value;
    QLabel *label_VehicleType_Value;
    QLabel *label_RemoteStatus_Value;
    QLabel *label_VehicleSpeed_Value;
    QLabel *label_VehicleACC_Value;
    QLabel *label_VehicleSteering_Value;
    QLabel *label_VehicleGear_Value;
    QLabel *label_lat_Value;
    QLabel *label_long_Value;
    QLabel *label_Elevation_Value;
    QLabel *label_Heading_Value;
    QGroupBox *groupBox_4;
    QHBoxLayout *horizontalLayout_26;
    QVBoxLayout *verticalLayout_25;
    QLabel *label_OperID;
    QLabel *label_ControlType;
    QLabel *label_RemoteSignal;
    QLabel *label_StreamSignal;
    QLabel *label_OperIndicator;
    QLabel *label_OperThrottle;
    QLabel *label_OperBrake;
    QLabel *label_SteeringAng;
    QLabel *label_OperAcc;
    QLabel *label_OperGear;
    QVBoxLayout *verticalLayout_26;
    QLabel *label_OperID_Value;
    QLabel *label_ControlType_Value;
    QLabel *label_RemoteSignal_Value;
    QLabel *label_StreamSignal_Value;
    QLabel *label_OperIndicator_Value;
    QLabel *label_OperThrottle_Value;
    QLabel *label_OperBrake_Value;
    QLabel *label_SteeringAng_Value;
    QLabel *label_OperAcc_Value;
    QLabel *label_OperGear_Value;
    QWidget *page_map;
    QVBoxLayout *verticalLayout_31;
    QFrame *frame_25;
    QHBoxLayout *horizontalLayout_28;
    QLineEdit *LineEdit_PathToMap;
    QPushButton *BrowseAndOkBtn_map;
    QFrame *frame_24;
    QVBoxLayout *verticalLayout_29;
    QWidget *mapWidget;
    QWidget *page_v2xStatus;
    QVBoxLayout *verticalLayout_41;
    QTabWidget *tabWidget;
    QWidget *tab_server;
    QHBoxLayout *horizontalLayout_23;
    QFrame *frame_11;
    QVBoxLayout *verticalLayout_27;
    QLabel *label_ServerList;
    QListWidget *listWidget_Server;
    QPushButton *pushButton_ServerDel;
    QFrame *frame_29;
    QVBoxLayout *verticalLayout_36;
    QLabel *label_ClientList;
    QListWidget *listWidget_Client;
    QPushButton *pushButton_ClientDel;
    QWidget *tab_4;
    QHBoxLayout *horizontalLayout_31;
    QListWidget *listWidget_PSID_Left;
    QFrame *frame_30;
    QVBoxLayout *verticalLayout_37;
    QPushButton *pushButton_PSID_Add;
    QPushButton *pushButton_PSID_Delete;
    QListWidget *listWidget_PSID_Right;
    QWidget *tab_5;
    QVBoxLayout *verticalLayout_38;
    QFrame *frame_31;
    QHBoxLayout *horizontalLayout_32;
    QFrame *frame_32;
    QVBoxLayout *verticalLayout_39;
    QHBoxLayout *horizontalLayout_33;
    QLabel *label_DeviceType;
    QComboBox *ComboBox_DeviceType;
    QHBoxLayout *horizontalLayout_34;
    QLabel *label_TelecomType;
    QComboBox *ComboBox_TelecomType;
    QHBoxLayout *horizontalLayout_35;
    QLabel *label_ActionType;
    QComboBox *ComboBox_ActionType;
    QHBoxLayout *horizontalLayout_36;
    QLabel *label_PayloadType;
    QComboBox *ComboBox_PayloadType;
    QFrame *frame_33;
    QVBoxLayout *verticalLayout_40;
    QHBoxLayout *horizontalLayout_8;
    QLabel *label_ServiceID;
    QComboBox *ComboBox_ServiceID;
    QHBoxLayout *horizontalLayout_38;
    QLabel *label_RegionID;
    QComboBox *ComboBox_RegionID;
    QHBoxLayout *horizontalLayout_39;
    QLabel *label_ComID;
    QComboBox *ComboBox_ComID;
    QPushButton *pushButton_DBconfigSave;
    QFrame *frame_28;
    QHBoxLayout *horizontalLayout_22;
    QLabel *label_12;
    QComboBox *comboBox_v2xStatus;
    QFrame *frame_26;
    QHBoxLayout *horizontalLayout_40;
    QGroupBox *groupBox_TX_status;
    QHBoxLayout *horizontalLayout_29;
    QVBoxLayout *verticalLayout_30;
    QLabel *label_TX_Device;
    QLabel *label_TX_HW;
    QLabel *label_TX_SW;
    QLabel *label_TX_Time;
    QLabel *label_TX_Power;
    QLabel *label_TX_freq;
    QLabel *label_TX_bandwidth;
    QLabel *label_TX_SCS;
    QLabel *label_TX_MCS;
    QLabel *label_TX_lat;
    QLabel *label_TX_long;
    QVBoxLayout *verticalLayout_33;
    QLabel *label_TX_Device_Value;
    QLabel *label_TX_HW_Value;
    QLabel *label_TX_SW_Value;
    QLabel *label_TX_Time_Value;
    QLabel *label_TX_Power_Value;
    QLabel *label_TX_freq_Value;
    QLabel *label_TX_bandwidth_Value;
    QLabel *label_TX_SCS_Value;
    QLabel *label_TX_MCS_Value;
    QLabel *label_TX_lat_Value;
    QLabel *label_TX_long_Value;
    QGroupBox *groupBox_RX_status;
    QHBoxLayout *horizontalLayout_30;
    QVBoxLayout *verticalLayout_34;
    QLabel *label_RX_Device;
    QLabel *label_RX_HW;
    QLabel *label_RX_SW;
    QLabel *label_RX_Time;
    QLabel *label_RX_RSSI;
    QLabel *label_RX_RCPI;
    QLabel *label_RX_lat;
    QLabel *label_RX_long;
    QVBoxLayout *verticalLayout_35;
    QLabel *label_RX_Device_Value;
    QLabel *label_RX_HW_Value;
    QLabel *label_RX_SW_Value;
    QLabel *label_RX_Time_Value;
    QLabel *label_RX_RSSI_Value;
    QLabel *label_RX_RCPI_Value;
    QLabel *label_RX_lat_Value;
    QLabel *label_RX_long_Value;
    QFrame *frame_27;
    QVBoxLayout *verticalLayout_28;
    QGroupBox *groupBox_11;
    QGridLayout *gridLayout_6;
    QLabel *label_MCU_Device;
    QLineEdit *lineEdit_MCU_Device;
    QLabel *label_MCU_HW;
    QLineEdit *lineEdit_MCU_HW;
    QLabel *label_MCU_Time;
    QLineEdit *lineEdit_MCU_Time;
    QLabel *label_MCU_SW;
    QLineEdit *lineEdit_MCU_SW;
    QWidget *page_v2xStat;
    QFrame *frame_21;
    QHBoxLayout *horizontalLayout_25;
    QGroupBox *groupBox_8;
    QHBoxLayout *horizontalLayout_41;
    QVBoxLayout *verticalLayout_42;
    QLabel *label_SendBytesPer;
    QLabel *label_RecvBytesPer;
    QVBoxLayout *verticalLayout_43;
    QLabel *label_SendBytesPer_Value;
    QLabel *label_RecvBytesPer_Value;
    QGroupBox *groupBox_7;
    QHBoxLayout *horizontalLayout_42;
    QVBoxLayout *verticalLayout_44;
    QLabel *label_LatencyTotal;
    QLabel *label_LatencyMtoM;
    QLabel *label_LatencyOBU_RSU;
    QLabel *label_LatencyOBU_MCU;
    QVBoxLayout *verticalLayout_47;
    QLabel *label_LatencyTotal_Value;
    QLabel *label_LatencyMtoM_Value;
    QLabel *label_LatencyOBU_RSU_Value;
    QLabel *label_LatencyOBU_MCU_Value;
    QFrame *frame_34;
    QVBoxLayout *verticalLayout_20;
    QLabel *Label_SaveDirectory;
    QPushButton *SaveDirectoryBtn;
    QLineEdit *LineEdit_PathSaveDirectory;
    QWidget *page_chart;
    QVBoxLayout *verticalLayout_24;
    QFrame *frame_22;
    QVBoxLayout *verticalLayout_14;
    QComboBox *ComboBox_Metric;
    QFrame *frame_23;
    QVBoxLayout *verticalLayout_23;
    QCustomPlot *StatsPlot;
    QWidget *page_setting;
    QVBoxLayout *verticalLayout_3;
    QFrame *frame_18;
    QHBoxLayout *horizontalLayout_20;
    QLabel *label;
    QComboBox *ComboBox_IpAddressDevice;
    QFrame *frame_Mode;
    QVBoxLayout *verticalLayout_8;
    QGroupBox *groupBox_Mode;
    QHBoxLayout *horizontalLayout_7;
    QRadioButton *radioButton_Vehicle;
    QRadioButton *radioButton_Operator;
    QFrame *frame_7;
    QHBoxLayout *horizontalLayout_16;
    QGroupBox *groupBox;
    QHBoxLayout *horizontalLayout_17;
    QPushButton *PushButton_DirectControl;
    QPushButton *PushButton_IndirectControl;
    QGroupBox *groupBox_2;
    QHBoxLayout *horizontalLayout_18;
    QPushButton *PushButton_VideoMode_Single;
    QPushButton *PushButton_VideoMode_Multiple;
    QGroupBox *groupBox_ControlSense;
    QHBoxLayout *horizontalLayout_6;
    QFrame *frame_38;
    QVBoxLayout *verticalLayout_52;
    QLabel *label_MaxVelocity;
    QSlider *verticalSlider_MaxVelocity;
    QLineEdit *lineEdit_MaxVelocity;
    QFrame *frame_14;
    QVBoxLayout *verticalLayout_48;
    QLabel *label_ControlAccel;
    QSlider *verticalSlider_ControlAccel;
    QLineEdit *lineEdit_ControlAccel;
    QFrame *frame_35;
    QVBoxLayout *verticalLayout_49;
    QLabel *label_ControlDecel;
    QSlider *verticalSlider_ControlDecel;
    QLineEdit *lineEdit_ControlDecel;
    QFrame *frame_36;
    QVBoxLayout *verticalLayout_50;
    QLabel *label_ControlLateral;
    QSlider *verticalSlider_ControlLateral;
    QLineEdit *lineEdit_ControlLateral;
    QFrame *frame_37;
    QVBoxLayout *verticalLayout_51;
    QLabel *label_Deadzone;
    QSlider *verticalSlider_Deadzone;
    QLineEdit *lineEdit_Deadzone;
    QFrame *frame_inputDevice;
    QVBoxLayout *verticalLayout_10;
    QLabel *Label_InputDevice;
    QPushButton *BrowseAndOkBtn;
    QLineEdit *LineEdit_PathToInputDevice;
    QWidget *page_info;
    QLabel *label_5;
    QLabel *label_7;
    QFrame *frame_5;
    QHBoxLayout *horizontalLayout_2;
    QLabel *Label_connectState;
    QPushButton *StartAndStopBtn;

    void setupUi(QMainWindow *v2xManagerWindow)
    {
        if (v2xManagerWindow->objectName().isEmpty())
            v2xManagerWindow->setObjectName(QString::fromUtf8("v2xManagerWindow"));
        v2xManagerWindow->setEnabled(true);
        v2xManagerWindow->resize(1171, 850);
        QSizePolicy sizePolicy(QSizePolicy::Preferred, QSizePolicy::Preferred);
        sizePolicy.setHorizontalStretch(0);
        sizePolicy.setVerticalStretch(0);
        sizePolicy.setHeightForWidth(v2xManagerWindow->sizePolicy().hasHeightForWidth());
        v2xManagerWindow->setSizePolicy(sizePolicy);
        QIcon icon;
        icon.addFile(QString::fromUtf8(":/icon/avg_icon/icon100.png"), QSize(), QIcon::Normal, QIcon::Off);
        v2xManagerWindow->setWindowIcon(icon);
        v2xManagerWindow->setStyleSheet(QString::fromUtf8("*{\n"
"	background-color: transparent;\n"
"	background: none;\n"
"	padding:0;\n"
"	margin:0;\n"
"\n"
"}\n"
"\n"
"#centralwidget{\n"
"	background-color:#fff;\n"
"}\n"
"#leftMenuContainer{\n"
"	background-color:#144578;\n"
"	border:none;\n"
"}\n"
"\n"
"#leftMenuContainer QFrame{\n"
"	background-color:#144578;\n"
"	border:none;\n"
"}\n"
"\n"
"#leftMenuContainer QPushButton{\n"
"	border:none;\n"
"	text-align:left;\n"
"	padding:5px 10px;\n"
"	color:#fff;\n"
"}\n"
"#leftMenuContainer QPushButton:hover{  background-color: rgb(114, 159, 207); }\n"
"#leftMenuContainer QPushButton:focus{   background-color: rgb(114, 159, 207);}\n"
"\n"
"\n"
"#connectBtn{\n"
"	border:none;\n"
"	background-color:#144578;\n"
"	color:#fff;\n"
"	padding:2px 5px;\n"
"}\n"
"\n"
"#connectBtn:hover{\n"
"	background-color: rgb(114, 159, 207); \n"
"}\n"
"\n"
"#pushButton_DBconfigSave{\n"
"	border:none;\n"
"	background-color:#144578;\n"
"	color:#fff;\n"
"	padding:2px 5px;\n"
"}\n"
"\n"
"#pushButton_DBconfigSave:hover{\n"
"	background-color: rgb(114"
                        ", 159, 207); \n"
"}\n"
"\n"
"#BrowseAndOkBtn{\n"
"	border:none;\n"
"	background-color:#144578;\n"
"	color:#fff;\n"
"	padding:2px 5px;\n"
"}\n"
"\n"
"#BrowseAndOkBtn:hover{\n"
"	background-color: rgb(114, 159, 207); \n"
"}\n"
"\n"
"\n"
"#shadaw_frame{\n"
"	background-color:#144578;\n"
"}\n"
"#versionLabel{\n"
"	color:#fff;\n"
"}"));
        centralwidget = new QWidget(v2xManagerWindow);
        centralwidget->setObjectName(QString::fromUtf8("centralwidget"));
        centralwidget->setStyleSheet(QString::fromUtf8(""));
        horizontalLayout = new QHBoxLayout(centralwidget);
        horizontalLayout->setSpacing(0);
        horizontalLayout->setObjectName(QString::fromUtf8("horizontalLayout"));
        horizontalLayout->setContentsMargins(0, 0, 0, 0);
        leftMenuContainer = new QWidget(centralwidget);
        leftMenuContainer->setObjectName(QString::fromUtf8("leftMenuContainer"));
        verticalLayout = new QVBoxLayout(leftMenuContainer);
        verticalLayout->setSpacing(0);
        verticalLayout->setObjectName(QString::fromUtf8("verticalLayout"));
        verticalLayout->setContentsMargins(5, 0, 0, 0);
        logo_frame = new QFrame(leftMenuContainer);
        logo_frame->setObjectName(QString::fromUtf8("logo_frame"));
        logo_frame->setStyleSheet(QString::fromUtf8("background-color: rgb(20, 69, 120);"));
        logo_frame->setFrameShape(QFrame::NoFrame);
        logo_frame->setFrameShadow(QFrame::Raised);
        verticalLayout_6 = new QVBoxLayout(logo_frame);
        verticalLayout_6->setObjectName(QString::fromUtf8("verticalLayout_6"));
        verticalLayout_6->setContentsMargins(0, 10, 0, 5);
        logoLabel = new QLabel(logo_frame);
        logoLabel->setObjectName(QString::fromUtf8("logoLabel"));
        sizePolicy.setHeightForWidth(logoLabel->sizePolicy().hasHeightForWidth());
        logoLabel->setSizePolicy(sizePolicy);
        logoLabel->setMinimumSize(QSize(0, 40));
        logoLabel->setFrameShape(QFrame::StyledPanel);
        logoLabel->setPixmap(QPixmap(QString::fromUtf8(":/icon/avg_icon/avg_logo.png")));
        logoLabel->setScaledContents(true);

        verticalLayout_6->addWidget(logoLabel);


        verticalLayout->addWidget(logo_frame);

        frame = new QFrame(leftMenuContainer);
        frame->setObjectName(QString::fromUtf8("frame"));
        frame->setFrameShape(QFrame::StyledPanel);
        frame->setFrameShadow(QFrame::Raised);
        verticalLayout_2 = new QVBoxLayout(frame);
        verticalLayout_2->setObjectName(QString::fromUtf8("verticalLayout_2"));
        statusBtn = new QPushButton(frame);
        statusBtn->setObjectName(QString::fromUtf8("statusBtn"));
        QFont font;
        font.setPointSize(12);
        font.setBold(true);
        font.setWeight(75);
        statusBtn->setFont(font);
        statusBtn->setMouseTracking(true);
        statusBtn->setTabletTracking(false);
        QIcon icon1;
        icon1.addFile(QString::fromUtf8(":/icon/icons-white/monitor.svg"), QSize(), QIcon::Normal, QIcon::Off);
        statusBtn->setIcon(icon1);
        statusBtn->setIconSize(QSize(24, 24));

        verticalLayout_2->addWidget(statusBtn);

        mapBtn = new QPushButton(frame);
        mapBtn->setObjectName(QString::fromUtf8("mapBtn"));
        mapBtn->setFont(font);
        mapBtn->setMouseTracking(true);
        mapBtn->setTabletTracking(false);
        QIcon icon2;
        icon2.addFile(QString::fromUtf8(":/icon/icons-white/map.svg"), QSize(), QIcon::Normal, QIcon::Off);
        mapBtn->setIcon(icon2);
        mapBtn->setIconSize(QSize(24, 24));

        verticalLayout_2->addWidget(mapBtn);

        statusV2XBtn = new QPushButton(frame);
        statusV2XBtn->setObjectName(QString::fromUtf8("statusV2XBtn"));
        statusV2XBtn->setFont(font);
        statusV2XBtn->setMouseTracking(true);
        statusV2XBtn->setTabletTracking(false);
        QIcon icon3;
        icon3.addFile(QString::fromUtf8(":/icon/icons-white/command.svg"), QSize(), QIcon::Normal, QIcon::Off);
        statusV2XBtn->setIcon(icon3);
        statusV2XBtn->setIconSize(QSize(24, 24));

        verticalLayout_2->addWidget(statusV2XBtn);

        dataBtn = new QPushButton(frame);
        dataBtn->setObjectName(QString::fromUtf8("dataBtn"));
        dataBtn->setFont(font);
        QIcon icon4;
        icon4.addFile(QString::fromUtf8(":/icon/icons-white/database.svg"), QSize(), QIcon::Normal, QIcon::Off);
        dataBtn->setIcon(icon4);
        dataBtn->setIconSize(QSize(24, 24));

        verticalLayout_2->addWidget(dataBtn);

        reportBtn = new QPushButton(frame);
        reportBtn->setObjectName(QString::fromUtf8("reportBtn"));
        reportBtn->setFont(font);
        QIcon icon5;
        icon5.addFile(QString::fromUtf8(":/icon/icons-white/bar-chart.svg"), QSize(), QIcon::Normal, QIcon::Off);
        reportBtn->setIcon(icon5);
        reportBtn->setIconSize(QSize(24, 24));

        verticalLayout_2->addWidget(reportBtn);


        verticalLayout->addWidget(frame);

        verticalSpacer = new QSpacerItem(20, 228, QSizePolicy::Minimum, QSizePolicy::Expanding);

        verticalLayout->addItem(verticalSpacer);

        frame_2 = new QFrame(leftMenuContainer);
        frame_2->setObjectName(QString::fromUtf8("frame_2"));
        frame_2->setFrameShape(QFrame::StyledPanel);
        frame_2->setFrameShadow(QFrame::Raised);
        verticalLayout_5 = new QVBoxLayout(frame_2);
        verticalLayout_5->setObjectName(QString::fromUtf8("verticalLayout_5"));
        verticalLayout_5->setContentsMargins(0, 10, 0, 10);
        settingBtn = new QPushButton(frame_2);
        settingBtn->setObjectName(QString::fromUtf8("settingBtn"));
        settingBtn->setFont(font);
        QIcon icon6;
        icon6.addFile(QString::fromUtf8(":/icon/icons-white/settings.svg"), QSize(), QIcon::Normal, QIcon::Off);
        settingBtn->setIcon(icon6);
        settingBtn->setIconSize(QSize(24, 24));

        verticalLayout_5->addWidget(settingBtn);

        infoBtn = new QPushButton(frame_2);
        infoBtn->setObjectName(QString::fromUtf8("infoBtn"));
        infoBtn->setFont(font);
        QIcon icon7;
        icon7.addFile(QString::fromUtf8(":/icon/icons-white/info.svg"), QSize(), QIcon::Normal, QIcon::Off);
        infoBtn->setIcon(icon7);
        infoBtn->setIconSize(QSize(24, 24));

        verticalLayout_5->addWidget(infoBtn);


        verticalLayout->addWidget(frame_2);

        frame_3 = new QFrame(leftMenuContainer);
        frame_3->setObjectName(QString::fromUtf8("frame_3"));
        frame_3->setFrameShape(QFrame::StyledPanel);
        frame_3->setFrameShadow(QFrame::Raised);
        verticalLayout_4 = new QVBoxLayout(frame_3);
        verticalLayout_4->setObjectName(QString::fromUtf8("verticalLayout_4"));
        verticalLayout_4->setContentsMargins(0, -1, 0, 2);
        versionLabel = new QLabel(frame_3);
        versionLabel->setObjectName(QString::fromUtf8("versionLabel"));
        versionLabel->setAlignment(Qt::AlignCenter);

        verticalLayout_4->addWidget(versionLabel);


        verticalLayout->addWidget(frame_3);


        horizontalLayout->addWidget(leftMenuContainer, 0, Qt::AlignLeft);

        mainBodyContainer = new QWidget(centralwidget);
        mainBodyContainer->setObjectName(QString::fromUtf8("mainBodyContainer"));
        QSizePolicy sizePolicy1(QSizePolicy::Expanding, QSizePolicy::Preferred);
        sizePolicy1.setHorizontalStretch(0);
        sizePolicy1.setVerticalStretch(0);
        sizePolicy1.setHeightForWidth(mainBodyContainer->sizePolicy().hasHeightForWidth());
        mainBodyContainer->setSizePolicy(sizePolicy1);
        verticalLayout_7 = new QVBoxLayout(mainBodyContainer);
        verticalLayout_7->setSpacing(0);
        verticalLayout_7->setObjectName(QString::fromUtf8("verticalLayout_7"));
        verticalLayout_7->setContentsMargins(0, -1, 0, 0);
        frame_4 = new QFrame(mainBodyContainer);
        frame_4->setObjectName(QString::fromUtf8("frame_4"));
        frame_4->setFrameShape(QFrame::NoFrame);
        frame_4->setFrameShadow(QFrame::Raised);
        horizontalLayout_4 = new QHBoxLayout(frame_4);
        horizontalLayout_4->setObjectName(QString::fromUtf8("horizontalLayout_4"));
        frame_6 = new QFrame(frame_4);
        frame_6->setObjectName(QString::fromUtf8("frame_6"));
        frame_6->setFrameShape(QFrame::NoFrame);
        frame_6->setFrameShadow(QFrame::Raised);
        horizontalLayout_5 = new QHBoxLayout(frame_6);
        horizontalLayout_5->setObjectName(QString::fromUtf8("horizontalLayout_5"));
        horizontalLayout_5->setContentsMargins(-1, -1, -1, 5);
        menuLabel = new QLabel(frame_6);
        menuLabel->setObjectName(QString::fromUtf8("menuLabel"));
        QFont font1;
        font1.setPointSize(13);
        font1.setBold(true);
        font1.setWeight(75);
        menuLabel->setFont(font1);
        menuLabel->setStyleSheet(QString::fromUtf8("color: rgb(52, 101, 164);\n"
"color: rgb(14, 48, 83);"));

        horizontalLayout_5->addWidget(menuLabel);


        horizontalLayout_4->addWidget(frame_6);

        frame_8 = new QFrame(frame_4);
        frame_8->setObjectName(QString::fromUtf8("frame_8"));
        frame_8->setStyleSheet(QString::fromUtf8(""));
        frame_8->setFrameShape(QFrame::NoFrame);
        frame_8->setFrameShadow(QFrame::Raised);
        horizontalLayout_3 = new QHBoxLayout(frame_8);
        horizontalLayout_3->setSpacing(10);
        horizontalLayout_3->setObjectName(QString::fromUtf8("horizontalLayout_3"));
        horizontalLayout_3->setContentsMargins(10, 15, 5, 5);
        ipLabel = new QLabel(frame_8);
        ipLabel->setObjectName(QString::fromUtf8("ipLabel"));
        QFont font2;
        font2.setPointSize(12);
        ipLabel->setFont(font2);
        ipLabel->setAlignment(Qt::AlignCenter);

        horizontalLayout_3->addWidget(ipLabel);

        ComboBox_IpAddress = new QComboBox(frame_8);
        ComboBox_IpAddress->setObjectName(QString::fromUtf8("ComboBox_IpAddress"));
        QSizePolicy sizePolicy2(QSizePolicy::Preferred, QSizePolicy::Fixed);
        sizePolicy2.setHorizontalStretch(0);
        sizePolicy2.setVerticalStretch(0);
        sizePolicy2.setHeightForWidth(ComboBox_IpAddress->sizePolicy().hasHeightForWidth());
        ComboBox_IpAddress->setSizePolicy(sizePolicy2);
        ComboBox_IpAddress->setMinimumSize(QSize(150, 0));
        ComboBox_IpAddress->setEditable(true);

        horizontalLayout_3->addWidget(ComboBox_IpAddress);

        portLabel = new QLabel(frame_8);
        portLabel->setObjectName(QString::fromUtf8("portLabel"));
        portLabel->setFont(font2);
        portLabel->setAlignment(Qt::AlignCenter);

        horizontalLayout_3->addWidget(portLabel);

        ComboBox_Port = new QComboBox(frame_8);
        ComboBox_Port->setObjectName(QString::fromUtf8("ComboBox_Port"));
        sizePolicy2.setHeightForWidth(ComboBox_Port->sizePolicy().hasHeightForWidth());
        ComboBox_Port->setSizePolicy(sizePolicy2);
        ComboBox_Port->setMinimumSize(QSize(100, 0));
        ComboBox_Port->setEditable(true);

        horizontalLayout_3->addWidget(ComboBox_Port, 0, Qt::AlignLeft);

        connectBtn = new QPushButton(frame_8);
        connectBtn->setObjectName(QString::fromUtf8("connectBtn"));
        connectBtn->setEnabled(true);
        sizePolicy2.setHeightForWidth(connectBtn->sizePolicy().hasHeightForWidth());
        connectBtn->setSizePolicy(sizePolicy2);
        connectBtn->setMinimumSize(QSize(100, 25));
        connectBtn->setFont(font2);
        connectBtn->setStyleSheet(QString::fromUtf8(""));
        QIcon icon8;
        icon8.addFile(QString::fromUtf8(":/icon/icons-white/link-2.svg"), QSize(), QIcon::Normal, QIcon::Off);
        connectBtn->setIcon(icon8);
        connectBtn->setAutoDefault(false);
        connectBtn->setFlat(false);

        horizontalLayout_3->addWidget(connectBtn, 0, Qt::AlignRight);


        horizontalLayout_4->addWidget(frame_8);


        verticalLayout_7->addWidget(frame_4);

        shadaw_frame = new QFrame(mainBodyContainer);
        shadaw_frame->setObjectName(QString::fromUtf8("shadaw_frame"));
        QSizePolicy sizePolicy3(QSizePolicy::Expanding, QSizePolicy::Fixed);
        sizePolicy3.setHorizontalStretch(0);
        sizePolicy3.setVerticalStretch(0);
        sizePolicy3.setHeightForWidth(shadaw_frame->sizePolicy().hasHeightForWidth());
        shadaw_frame->setSizePolicy(sizePolicy3);
        shadaw_frame->setMinimumSize(QSize(0, 8));
        shadaw_frame->setFrameShape(QFrame::HLine);
        shadaw_frame->setFrameShadow(QFrame::Raised);

        verticalLayout_7->addWidget(shadaw_frame);

        stackedWidget = new QStackedWidget(mainBodyContainer);
        stackedWidget->setObjectName(QString::fromUtf8("stackedWidget"));
        stackedWidget->setMinimumSize(QSize(0, 40));
        page_status = new QWidget();
        page_status->setObjectName(QString::fromUtf8("page_status"));
        horizontalLayout_21 = new QHBoxLayout(page_status);
        horizontalLayout_21->setObjectName(QString::fromUtf8("horizontalLayout_21"));
        frame_16 = new QFrame(page_status);
        frame_16->setObjectName(QString::fromUtf8("frame_16"));
        frame_16->setFrameShape(QFrame::StyledPanel);
        frame_16->setFrameShadow(QFrame::Raised);
        verticalLayout_12 = new QVBoxLayout(frame_16);
        verticalLayout_12->setObjectName(QString::fromUtf8("verticalLayout_12"));
        verticalLayout_12->setContentsMargins(-1, -1, -1, 0);
        mapView = new QWebEngineView(frame_16);
        mapView->setObjectName(QString::fromUtf8("mapView"));
        QSizePolicy sizePolicy4(QSizePolicy::Expanding, QSizePolicy::Expanding);
        sizePolicy4.setHorizontalStretch(0);
        sizePolicy4.setVerticalStretch(0);
        sizePolicy4.setHeightForWidth(mapView->sizePolicy().hasHeightForWidth());
        mapView->setSizePolicy(sizePolicy4);

        verticalLayout_12->addWidget(mapView);

        frame_19 = new QFrame(frame_16);
        frame_19->setObjectName(QString::fromUtf8("frame_19"));
        frame_19->setFrameShape(QFrame::StyledPanel);
        frame_19->setFrameShadow(QFrame::Raised);
        horizontalLayout_27 = new QHBoxLayout(frame_19);
        horizontalLayout_27->setObjectName(QString::fromUtf8("horizontalLayout_27"));
        horizontalLayout_27->setContentsMargins(-1, 5, -1, 5);
        verticalLayout_11 = new QVBoxLayout();
        verticalLayout_11->setObjectName(QString::fromUtf8("verticalLayout_11"));
        Label_ACCReleased = new QLabel(frame_19);
        Label_ACCReleased->setObjectName(QString::fromUtf8("Label_ACCReleased"));
        sizePolicy.setHeightForWidth(Label_ACCReleased->sizePolicy().hasHeightForWidth());
        Label_ACCReleased->setSizePolicy(sizePolicy);

        verticalLayout_11->addWidget(Label_ACCReleased);

        Label_EPSReleased = new QLabel(frame_19);
        Label_EPSReleased->setObjectName(QString::fromUtf8("Label_EPSReleased"));
        sizePolicy.setHeightForWidth(Label_EPSReleased->sizePolicy().hasHeightForWidth());
        Label_EPSReleased->setSizePolicy(sizePolicy);

        verticalLayout_11->addWidget(Label_EPSReleased);

        Label_EmergencyBreakReleased = new QLabel(frame_19);
        Label_EmergencyBreakReleased->setObjectName(QString::fromUtf8("Label_EmergencyBreakReleased"));
        sizePolicy2.setHeightForWidth(Label_EmergencyBreakReleased->sizePolicy().hasHeightForWidth());
        Label_EmergencyBreakReleased->setSizePolicy(sizePolicy2);

        verticalLayout_11->addWidget(Label_EmergencyBreakReleased);


        horizontalLayout_27->addLayout(verticalLayout_11);

        frame_20 = new QFrame(frame_19);
        frame_20->setObjectName(QString::fromUtf8("frame_20"));
        frame_20->setFrameShape(QFrame::StyledPanel);
        frame_20->setFrameShadow(QFrame::Raised);
        gridLayout_3 = new QGridLayout(frame_20);
        gridLayout_3->setObjectName(QString::fromUtf8("gridLayout_3"));
        gridLayout_3->setVerticalSpacing(5);
        gridLayout_3->setContentsMargins(-1, 2, -1, 2);
        lineEdit_Bitrate = new QLineEdit(frame_20);
        lineEdit_Bitrate->setObjectName(QString::fromUtf8("lineEdit_Bitrate"));
        QSizePolicy sizePolicy5(QSizePolicy::Fixed, QSizePolicy::Fixed);
        sizePolicy5.setHorizontalStretch(0);
        sizePolicy5.setVerticalStretch(0);
        sizePolicy5.setHeightForWidth(lineEdit_Bitrate->sizePolicy().hasHeightForWidth());
        lineEdit_Bitrate->setSizePolicy(sizePolicy5);
        lineEdit_Bitrate->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        gridLayout_3->addWidget(lineEdit_Bitrate, 2, 1, 1, 1);

        label_ms = new QLabel(frame_20);
        label_ms->setObjectName(QString::fromUtf8("label_ms"));

        gridLayout_3->addWidget(label_ms, 1, 2, 1, 1);

        label_m = new QLabel(frame_20);
        label_m->setObjectName(QString::fromUtf8("label_m"));

        gridLayout_3->addWidget(label_m, 0, 2, 1, 1);

        label_Latency = new QLabel(frame_20);
        label_Latency->setObjectName(QString::fromUtf8("label_Latency"));

        gridLayout_3->addWidget(label_Latency, 1, 0, 1, 1);

        lineEdit_Latency = new QLineEdit(frame_20);
        lineEdit_Latency->setObjectName(QString::fromUtf8("lineEdit_Latency"));
        sizePolicy5.setHeightForWidth(lineEdit_Latency->sizePolicy().hasHeightForWidth());
        lineEdit_Latency->setSizePolicy(sizePolicy5);
        lineEdit_Latency->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        gridLayout_3->addWidget(lineEdit_Latency, 1, 1, 1, 1);

        label_kbps = new QLabel(frame_20);
        label_kbps->setObjectName(QString::fromUtf8("label_kbps"));

        gridLayout_3->addWidget(label_kbps, 2, 2, 1, 1);

        label_Latency_2 = new QLabel(frame_20);
        label_Latency_2->setObjectName(QString::fromUtf8("label_Latency_2"));

        gridLayout_3->addWidget(label_Latency_2, 2, 0, 1, 1);

        lineEdit_Distance = new QLineEdit(frame_20);
        lineEdit_Distance->setObjectName(QString::fromUtf8("lineEdit_Distance"));
        sizePolicy5.setHeightForWidth(lineEdit_Distance->sizePolicy().hasHeightForWidth());
        lineEdit_Distance->setSizePolicy(sizePolicy5);
        lineEdit_Distance->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        gridLayout_3->addWidget(lineEdit_Distance, 0, 1, 1, 1);

        label_Distance = new QLabel(frame_20);
        label_Distance->setObjectName(QString::fromUtf8("label_Distance"));

        gridLayout_3->addWidget(label_Distance, 0, 0, 1, 1);


        horizontalLayout_27->addWidget(frame_20);


        verticalLayout_12->addWidget(frame_19);


        horizontalLayout_21->addWidget(frame_16);

        frame_12 = new QFrame(page_status);
        frame_12->setObjectName(QString::fromUtf8("frame_12"));
        QFont font3;
        font3.setBold(true);
        font3.setWeight(75);
        frame_12->setFont(font3);
        frame_12->setFrameShape(QFrame::StyledPanel);
        frame_12->setFrameShadow(QFrame::Raised);
        verticalLayout_13 = new QVBoxLayout(frame_12);
        verticalLayout_13->setSpacing(10);
        verticalLayout_13->setObjectName(QString::fromUtf8("verticalLayout_13"));
        groupBox_3 = new QGroupBox(frame_12);
        groupBox_3->setObjectName(QString::fromUtf8("groupBox_3"));
        QSizePolicy sizePolicy6(QSizePolicy::Preferred, QSizePolicy::MinimumExpanding);
        sizePolicy6.setHorizontalStretch(0);
        sizePolicy6.setVerticalStretch(0);
        sizePolicy6.setHeightForWidth(groupBox_3->sizePolicy().hasHeightForWidth());
        groupBox_3->setSizePolicy(sizePolicy6);
        groupBox_3->setFont(font);
        groupBox_3->setAutoFillBackground(false);
        groupBox_3->setStyleSheet(QString::fromUtf8("#groupBox_3{\n"
"color: rgb(14, 48, 83);\n"
"}"));
        groupBox_3->setAlignment(Qt::AlignCenter);
        groupBox_3->setFlat(false);
        horizontalLayout_24 = new QHBoxLayout(groupBox_3);
        horizontalLayout_24->setSpacing(15);
        horizontalLayout_24->setObjectName(QString::fromUtf8("horizontalLayout_24"));
        horizontalLayout_24->setContentsMargins(0, 30, -1, -1);
        verticalLayout_21 = new QVBoxLayout();
        verticalLayout_21->setSpacing(10);
        verticalLayout_21->setObjectName(QString::fromUtf8("verticalLayout_21"));
        label_VehicleName = new QLabel(groupBox_3);
        label_VehicleName->setObjectName(QString::fromUtf8("label_VehicleName"));
        sizePolicy.setHeightForWidth(label_VehicleName->sizePolicy().hasHeightForWidth());
        label_VehicleName->setSizePolicy(sizePolicy);
        label_VehicleName->setFont(font3);
        label_VehicleName->setTextFormat(Qt::AutoText);
        label_VehicleName->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_21->addWidget(label_VehicleName);

        label_VehicleID = new QLabel(groupBox_3);
        label_VehicleID->setObjectName(QString::fromUtf8("label_VehicleID"));
        sizePolicy.setHeightForWidth(label_VehicleID->sizePolicy().hasHeightForWidth());
        label_VehicleID->setSizePolicy(sizePolicy);
        label_VehicleID->setFont(font3);
        label_VehicleID->setTextFormat(Qt::AutoText);
        label_VehicleID->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_21->addWidget(label_VehicleID);

        label_VehicleType = new QLabel(groupBox_3);
        label_VehicleType->setObjectName(QString::fromUtf8("label_VehicleType"));
        sizePolicy.setHeightForWidth(label_VehicleType->sizePolicy().hasHeightForWidth());
        label_VehicleType->setSizePolicy(sizePolicy);
        label_VehicleType->setFont(font3);
        label_VehicleType->setTextFormat(Qt::AutoText);
        label_VehicleType->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_21->addWidget(label_VehicleType);

        label_RemoteStatus = new QLabel(groupBox_3);
        label_RemoteStatus->setObjectName(QString::fromUtf8("label_RemoteStatus"));
        sizePolicy.setHeightForWidth(label_RemoteStatus->sizePolicy().hasHeightForWidth());
        label_RemoteStatus->setSizePolicy(sizePolicy);
        label_RemoteStatus->setFont(font3);
        label_RemoteStatus->setTextFormat(Qt::AutoText);
        label_RemoteStatus->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_21->addWidget(label_RemoteStatus);

        label_VehicleSpeed = new QLabel(groupBox_3);
        label_VehicleSpeed->setObjectName(QString::fromUtf8("label_VehicleSpeed"));
        sizePolicy.setHeightForWidth(label_VehicleSpeed->sizePolicy().hasHeightForWidth());
        label_VehicleSpeed->setSizePolicy(sizePolicy);
        label_VehicleSpeed->setFont(font3);
        label_VehicleSpeed->setTextFormat(Qt::AutoText);
        label_VehicleSpeed->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_21->addWidget(label_VehicleSpeed);

        label_VehicleACC = new QLabel(groupBox_3);
        label_VehicleACC->setObjectName(QString::fromUtf8("label_VehicleACC"));
        sizePolicy.setHeightForWidth(label_VehicleACC->sizePolicy().hasHeightForWidth());
        label_VehicleACC->setSizePolicy(sizePolicy);
        label_VehicleACC->setFont(font3);
        label_VehicleACC->setTextFormat(Qt::AutoText);
        label_VehicleACC->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_21->addWidget(label_VehicleACC);

        label_VehicleSteering = new QLabel(groupBox_3);
        label_VehicleSteering->setObjectName(QString::fromUtf8("label_VehicleSteering"));
        sizePolicy.setHeightForWidth(label_VehicleSteering->sizePolicy().hasHeightForWidth());
        label_VehicleSteering->setSizePolicy(sizePolicy);
        label_VehicleSteering->setFont(font3);
        label_VehicleSteering->setTextFormat(Qt::AutoText);
        label_VehicleSteering->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_21->addWidget(label_VehicleSteering);

        label_VehicleGear = new QLabel(groupBox_3);
        label_VehicleGear->setObjectName(QString::fromUtf8("label_VehicleGear"));
        sizePolicy.setHeightForWidth(label_VehicleGear->sizePolicy().hasHeightForWidth());
        label_VehicleGear->setSizePolicy(sizePolicy);
        label_VehicleGear->setFont(font3);
        label_VehicleGear->setTextFormat(Qt::AutoText);
        label_VehicleGear->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_21->addWidget(label_VehicleGear);

        label_lat = new QLabel(groupBox_3);
        label_lat->setObjectName(QString::fromUtf8("label_lat"));
        sizePolicy.setHeightForWidth(label_lat->sizePolicy().hasHeightForWidth());
        label_lat->setSizePolicy(sizePolicy);
        label_lat->setFont(font3);
        label_lat->setTextFormat(Qt::AutoText);
        label_lat->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_21->addWidget(label_lat);

        label_long = new QLabel(groupBox_3);
        label_long->setObjectName(QString::fromUtf8("label_long"));
        sizePolicy.setHeightForWidth(label_long->sizePolicy().hasHeightForWidth());
        label_long->setSizePolicy(sizePolicy);
        label_long->setFont(font3);
        label_long->setTextFormat(Qt::AutoText);
        label_long->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_21->addWidget(label_long);

        label_Elevation = new QLabel(groupBox_3);
        label_Elevation->setObjectName(QString::fromUtf8("label_Elevation"));
        sizePolicy.setHeightForWidth(label_Elevation->sizePolicy().hasHeightForWidth());
        label_Elevation->setSizePolicy(sizePolicy);
        label_Elevation->setFont(font3);
        label_Elevation->setTextFormat(Qt::AutoText);
        label_Elevation->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_21->addWidget(label_Elevation);

        label_Heading = new QLabel(groupBox_3);
        label_Heading->setObjectName(QString::fromUtf8("label_Heading"));
        sizePolicy.setHeightForWidth(label_Heading->sizePolicy().hasHeightForWidth());
        label_Heading->setSizePolicy(sizePolicy);
        label_Heading->setFont(font3);
        label_Heading->setTextFormat(Qt::AutoText);
        label_Heading->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_21->addWidget(label_Heading);


        horizontalLayout_24->addLayout(verticalLayout_21);

        verticalLayout_22 = new QVBoxLayout();
        verticalLayout_22->setSpacing(10);
        verticalLayout_22->setObjectName(QString::fromUtf8("verticalLayout_22"));
        label_VehicleName_Value = new QLabel(groupBox_3);
        label_VehicleName_Value->setObjectName(QString::fromUtf8("label_VehicleName_Value"));
        sizePolicy.setHeightForWidth(label_VehicleName_Value->sizePolicy().hasHeightForWidth());
        label_VehicleName_Value->setSizePolicy(sizePolicy);
        label_VehicleName_Value->setTextFormat(Qt::AutoText);
        label_VehicleName_Value->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);

        verticalLayout_22->addWidget(label_VehicleName_Value);

        label_VehicleID_Value = new QLabel(groupBox_3);
        label_VehicleID_Value->setObjectName(QString::fromUtf8("label_VehicleID_Value"));
        sizePolicy.setHeightForWidth(label_VehicleID_Value->sizePolicy().hasHeightForWidth());
        label_VehicleID_Value->setSizePolicy(sizePolicy);
        label_VehicleID_Value->setTextFormat(Qt::AutoText);
        label_VehicleID_Value->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);

        verticalLayout_22->addWidget(label_VehicleID_Value);

        label_VehicleType_Value = new QLabel(groupBox_3);
        label_VehicleType_Value->setObjectName(QString::fromUtf8("label_VehicleType_Value"));
        sizePolicy.setHeightForWidth(label_VehicleType_Value->sizePolicy().hasHeightForWidth());
        label_VehicleType_Value->setSizePolicy(sizePolicy);
        label_VehicleType_Value->setTextFormat(Qt::AutoText);
        label_VehicleType_Value->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);

        verticalLayout_22->addWidget(label_VehicleType_Value);

        label_RemoteStatus_Value = new QLabel(groupBox_3);
        label_RemoteStatus_Value->setObjectName(QString::fromUtf8("label_RemoteStatus_Value"));
        sizePolicy.setHeightForWidth(label_RemoteStatus_Value->sizePolicy().hasHeightForWidth());
        label_RemoteStatus_Value->setSizePolicy(sizePolicy);
        label_RemoteStatus_Value->setTextFormat(Qt::AutoText);
        label_RemoteStatus_Value->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);

        verticalLayout_22->addWidget(label_RemoteStatus_Value);

        label_VehicleSpeed_Value = new QLabel(groupBox_3);
        label_VehicleSpeed_Value->setObjectName(QString::fromUtf8("label_VehicleSpeed_Value"));
        sizePolicy.setHeightForWidth(label_VehicleSpeed_Value->sizePolicy().hasHeightForWidth());
        label_VehicleSpeed_Value->setSizePolicy(sizePolicy);
        label_VehicleSpeed_Value->setTextFormat(Qt::AutoText);
        label_VehicleSpeed_Value->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);

        verticalLayout_22->addWidget(label_VehicleSpeed_Value);

        label_VehicleACC_Value = new QLabel(groupBox_3);
        label_VehicleACC_Value->setObjectName(QString::fromUtf8("label_VehicleACC_Value"));
        sizePolicy.setHeightForWidth(label_VehicleACC_Value->sizePolicy().hasHeightForWidth());
        label_VehicleACC_Value->setSizePolicy(sizePolicy);
        label_VehicleACC_Value->setTextFormat(Qt::AutoText);
        label_VehicleACC_Value->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);

        verticalLayout_22->addWidget(label_VehicleACC_Value);

        label_VehicleSteering_Value = new QLabel(groupBox_3);
        label_VehicleSteering_Value->setObjectName(QString::fromUtf8("label_VehicleSteering_Value"));
        sizePolicy.setHeightForWidth(label_VehicleSteering_Value->sizePolicy().hasHeightForWidth());
        label_VehicleSteering_Value->setSizePolicy(sizePolicy);
        label_VehicleSteering_Value->setTextFormat(Qt::AutoText);
        label_VehicleSteering_Value->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);

        verticalLayout_22->addWidget(label_VehicleSteering_Value);

        label_VehicleGear_Value = new QLabel(groupBox_3);
        label_VehicleGear_Value->setObjectName(QString::fromUtf8("label_VehicleGear_Value"));
        sizePolicy.setHeightForWidth(label_VehicleGear_Value->sizePolicy().hasHeightForWidth());
        label_VehicleGear_Value->setSizePolicy(sizePolicy);
        label_VehicleGear_Value->setTextFormat(Qt::AutoText);
        label_VehicleGear_Value->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);

        verticalLayout_22->addWidget(label_VehicleGear_Value);

        label_lat_Value = new QLabel(groupBox_3);
        label_lat_Value->setObjectName(QString::fromUtf8("label_lat_Value"));
        sizePolicy.setHeightForWidth(label_lat_Value->sizePolicy().hasHeightForWidth());
        label_lat_Value->setSizePolicy(sizePolicy);
        label_lat_Value->setTextFormat(Qt::AutoText);
        label_lat_Value->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);

        verticalLayout_22->addWidget(label_lat_Value);

        label_long_Value = new QLabel(groupBox_3);
        label_long_Value->setObjectName(QString::fromUtf8("label_long_Value"));
        sizePolicy.setHeightForWidth(label_long_Value->sizePolicy().hasHeightForWidth());
        label_long_Value->setSizePolicy(sizePolicy);
        label_long_Value->setTextFormat(Qt::AutoText);
        label_long_Value->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);

        verticalLayout_22->addWidget(label_long_Value);

        label_Elevation_Value = new QLabel(groupBox_3);
        label_Elevation_Value->setObjectName(QString::fromUtf8("label_Elevation_Value"));
        sizePolicy.setHeightForWidth(label_Elevation_Value->sizePolicy().hasHeightForWidth());
        label_Elevation_Value->setSizePolicy(sizePolicy);
        label_Elevation_Value->setTextFormat(Qt::AutoText);
        label_Elevation_Value->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);

        verticalLayout_22->addWidget(label_Elevation_Value);

        label_Heading_Value = new QLabel(groupBox_3);
        label_Heading_Value->setObjectName(QString::fromUtf8("label_Heading_Value"));
        sizePolicy.setHeightForWidth(label_Heading_Value->sizePolicy().hasHeightForWidth());
        label_Heading_Value->setSizePolicy(sizePolicy);
        label_Heading_Value->setTextFormat(Qt::AutoText);
        label_Heading_Value->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);

        verticalLayout_22->addWidget(label_Heading_Value);


        horizontalLayout_24->addLayout(verticalLayout_22);


        verticalLayout_13->addWidget(groupBox_3);

        groupBox_4 = new QGroupBox(frame_12);
        groupBox_4->setObjectName(QString::fromUtf8("groupBox_4"));
        sizePolicy6.setHeightForWidth(groupBox_4->sizePolicy().hasHeightForWidth());
        groupBox_4->setSizePolicy(sizePolicy6);
        groupBox_4->setFont(font);
        groupBox_4->setStyleSheet(QString::fromUtf8("#groupBox_4{\n"
"color: rgb(14, 48, 83);\n"
"}"));
        groupBox_4->setAlignment(Qt::AlignCenter);
        horizontalLayout_26 = new QHBoxLayout(groupBox_4);
        horizontalLayout_26->setSpacing(15);
        horizontalLayout_26->setObjectName(QString::fromUtf8("horizontalLayout_26"));
        horizontalLayout_26->setContentsMargins(0, 30, -1, 2);
        verticalLayout_25 = new QVBoxLayout();
        verticalLayout_25->setSpacing(10);
        verticalLayout_25->setObjectName(QString::fromUtf8("verticalLayout_25"));
        label_OperID = new QLabel(groupBox_4);
        label_OperID->setObjectName(QString::fromUtf8("label_OperID"));
        label_OperID->setFont(font3);
        label_OperID->setLayoutDirection(Qt::LeftToRight);
        label_OperID->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_25->addWidget(label_OperID);

        label_ControlType = new QLabel(groupBox_4);
        label_ControlType->setObjectName(QString::fromUtf8("label_ControlType"));
        label_ControlType->setFont(font3);
        label_ControlType->setLayoutDirection(Qt::RightToLeft);
        label_ControlType->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_25->addWidget(label_ControlType);

        label_RemoteSignal = new QLabel(groupBox_4);
        label_RemoteSignal->setObjectName(QString::fromUtf8("label_RemoteSignal"));
        label_RemoteSignal->setFont(font3);
        label_RemoteSignal->setLayoutDirection(Qt::RightToLeft);
        label_RemoteSignal->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_25->addWidget(label_RemoteSignal);

        label_StreamSignal = new QLabel(groupBox_4);
        label_StreamSignal->setObjectName(QString::fromUtf8("label_StreamSignal"));
        label_StreamSignal->setFont(font3);
        label_StreamSignal->setLayoutDirection(Qt::RightToLeft);
        label_StreamSignal->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_25->addWidget(label_StreamSignal);

        label_OperIndicator = new QLabel(groupBox_4);
        label_OperIndicator->setObjectName(QString::fromUtf8("label_OperIndicator"));
        label_OperIndicator->setFont(font3);
        label_OperIndicator->setLayoutDirection(Qt::RightToLeft);
        label_OperIndicator->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_25->addWidget(label_OperIndicator);

        label_OperThrottle = new QLabel(groupBox_4);
        label_OperThrottle->setObjectName(QString::fromUtf8("label_OperThrottle"));
        label_OperThrottle->setFont(font3);
        label_OperThrottle->setLayoutDirection(Qt::RightToLeft);
        label_OperThrottle->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_25->addWidget(label_OperThrottle);

        label_OperBrake = new QLabel(groupBox_4);
        label_OperBrake->setObjectName(QString::fromUtf8("label_OperBrake"));
        label_OperBrake->setFont(font3);
        label_OperBrake->setLayoutDirection(Qt::RightToLeft);
        label_OperBrake->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_25->addWidget(label_OperBrake);

        label_SteeringAng = new QLabel(groupBox_4);
        label_SteeringAng->setObjectName(QString::fromUtf8("label_SteeringAng"));
        label_SteeringAng->setFont(font3);
        label_SteeringAng->setLayoutDirection(Qt::RightToLeft);
        label_SteeringAng->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_25->addWidget(label_SteeringAng);

        label_OperAcc = new QLabel(groupBox_4);
        label_OperAcc->setObjectName(QString::fromUtf8("label_OperAcc"));
        label_OperAcc->setFont(font3);
        label_OperAcc->setLayoutDirection(Qt::RightToLeft);
        label_OperAcc->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_25->addWidget(label_OperAcc);

        label_OperGear = new QLabel(groupBox_4);
        label_OperGear->setObjectName(QString::fromUtf8("label_OperGear"));
        label_OperGear->setFont(font3);
        label_OperGear->setLayoutDirection(Qt::RightToLeft);
        label_OperGear->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_25->addWidget(label_OperGear);


        horizontalLayout_26->addLayout(verticalLayout_25);

        verticalLayout_26 = new QVBoxLayout();
        verticalLayout_26->setSpacing(10);
        verticalLayout_26->setObjectName(QString::fromUtf8("verticalLayout_26"));
        label_OperID_Value = new QLabel(groupBox_4);
        label_OperID_Value->setObjectName(QString::fromUtf8("label_OperID_Value"));
        label_OperID_Value->setLayoutDirection(Qt::LeftToRight);
        label_OperID_Value->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);

        verticalLayout_26->addWidget(label_OperID_Value);

        label_ControlType_Value = new QLabel(groupBox_4);
        label_ControlType_Value->setObjectName(QString::fromUtf8("label_ControlType_Value"));
        label_ControlType_Value->setLayoutDirection(Qt::RightToLeft);
        label_ControlType_Value->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);

        verticalLayout_26->addWidget(label_ControlType_Value);

        label_RemoteSignal_Value = new QLabel(groupBox_4);
        label_RemoteSignal_Value->setObjectName(QString::fromUtf8("label_RemoteSignal_Value"));
        label_RemoteSignal_Value->setLayoutDirection(Qt::RightToLeft);
        label_RemoteSignal_Value->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);

        verticalLayout_26->addWidget(label_RemoteSignal_Value);

        label_StreamSignal_Value = new QLabel(groupBox_4);
        label_StreamSignal_Value->setObjectName(QString::fromUtf8("label_StreamSignal_Value"));
        label_StreamSignal_Value->setLayoutDirection(Qt::RightToLeft);
        label_StreamSignal_Value->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);

        verticalLayout_26->addWidget(label_StreamSignal_Value);

        label_OperIndicator_Value = new QLabel(groupBox_4);
        label_OperIndicator_Value->setObjectName(QString::fromUtf8("label_OperIndicator_Value"));
        label_OperIndicator_Value->setLayoutDirection(Qt::RightToLeft);
        label_OperIndicator_Value->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);

        verticalLayout_26->addWidget(label_OperIndicator_Value);

        label_OperThrottle_Value = new QLabel(groupBox_4);
        label_OperThrottle_Value->setObjectName(QString::fromUtf8("label_OperThrottle_Value"));
        label_OperThrottle_Value->setLayoutDirection(Qt::RightToLeft);
        label_OperThrottle_Value->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);

        verticalLayout_26->addWidget(label_OperThrottle_Value);

        label_OperBrake_Value = new QLabel(groupBox_4);
        label_OperBrake_Value->setObjectName(QString::fromUtf8("label_OperBrake_Value"));
        label_OperBrake_Value->setLayoutDirection(Qt::RightToLeft);
        label_OperBrake_Value->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);

        verticalLayout_26->addWidget(label_OperBrake_Value);

        label_SteeringAng_Value = new QLabel(groupBox_4);
        label_SteeringAng_Value->setObjectName(QString::fromUtf8("label_SteeringAng_Value"));
        label_SteeringAng_Value->setLayoutDirection(Qt::RightToLeft);
        label_SteeringAng_Value->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);

        verticalLayout_26->addWidget(label_SteeringAng_Value);

        label_OperAcc_Value = new QLabel(groupBox_4);
        label_OperAcc_Value->setObjectName(QString::fromUtf8("label_OperAcc_Value"));
        label_OperAcc_Value->setLayoutDirection(Qt::RightToLeft);
        label_OperAcc_Value->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);

        verticalLayout_26->addWidget(label_OperAcc_Value);

        label_OperGear_Value = new QLabel(groupBox_4);
        label_OperGear_Value->setObjectName(QString::fromUtf8("label_OperGear_Value"));
        label_OperGear_Value->setLayoutDirection(Qt::RightToLeft);
        label_OperGear_Value->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);

        verticalLayout_26->addWidget(label_OperGear_Value);


        horizontalLayout_26->addLayout(verticalLayout_26);


        verticalLayout_13->addWidget(groupBox_4);


        horizontalLayout_21->addWidget(frame_12, 0, Qt::AlignRight);

        stackedWidget->addWidget(page_status);
        page_map = new QWidget();
        page_map->setObjectName(QString::fromUtf8("page_map"));
        verticalLayout_31 = new QVBoxLayout(page_map);
        verticalLayout_31->setObjectName(QString::fromUtf8("verticalLayout_31"));
        frame_25 = new QFrame(page_map);
        frame_25->setObjectName(QString::fromUtf8("frame_25"));
        QSizePolicy sizePolicy7(QSizePolicy::Expanding, QSizePolicy::MinimumExpanding);
        sizePolicy7.setHorizontalStretch(0);
        sizePolicy7.setVerticalStretch(0);
        sizePolicy7.setHeightForWidth(frame_25->sizePolicy().hasHeightForWidth());
        frame_25->setSizePolicy(sizePolicy7);
        frame_25->setFrameShape(QFrame::StyledPanel);
        frame_25->setFrameShadow(QFrame::Raised);
        horizontalLayout_28 = new QHBoxLayout(frame_25);
        horizontalLayout_28->setObjectName(QString::fromUtf8("horizontalLayout_28"));
        LineEdit_PathToMap = new QLineEdit(frame_25);
        LineEdit_PathToMap->setObjectName(QString::fromUtf8("LineEdit_PathToMap"));
        LineEdit_PathToMap->setMinimumSize(QSize(0, 20));

        horizontalLayout_28->addWidget(LineEdit_PathToMap);

        BrowseAndOkBtn_map = new QPushButton(frame_25);
        BrowseAndOkBtn_map->setObjectName(QString::fromUtf8("BrowseAndOkBtn_map"));
        sizePolicy2.setHeightForWidth(BrowseAndOkBtn_map->sizePolicy().hasHeightForWidth());
        BrowseAndOkBtn_map->setSizePolicy(sizePolicy2);
        BrowseAndOkBtn_map->setMinimumSize(QSize(150, 30));
        BrowseAndOkBtn_map->setMaximumSize(QSize(200, 16777215));

        horizontalLayout_28->addWidget(BrowseAndOkBtn_map);


        verticalLayout_31->addWidget(frame_25, 0, Qt::AlignTop);

        frame_24 = new QFrame(page_map);
        frame_24->setObjectName(QString::fromUtf8("frame_24"));
        QSizePolicy sizePolicy8(QSizePolicy::Preferred, QSizePolicy::Expanding);
        sizePolicy8.setHorizontalStretch(0);
        sizePolicy8.setVerticalStretch(0);
        sizePolicy8.setHeightForWidth(frame_24->sizePolicy().hasHeightForWidth());
        frame_24->setSizePolicy(sizePolicy8);
        frame_24->setFrameShape(QFrame::StyledPanel);
        frame_24->setFrameShadow(QFrame::Raised);
        verticalLayout_29 = new QVBoxLayout(frame_24);
        verticalLayout_29->setObjectName(QString::fromUtf8("verticalLayout_29"));
        mapWidget = new QWidget(frame_24);
        mapWidget->setObjectName(QString::fromUtf8("mapWidget"));
        sizePolicy8.setHeightForWidth(mapWidget->sizePolicy().hasHeightForWidth());
        mapWidget->setSizePolicy(sizePolicy8);

        verticalLayout_29->addWidget(mapWidget);


        verticalLayout_31->addWidget(frame_24);

        stackedWidget->addWidget(page_map);
        page_v2xStatus = new QWidget();
        page_v2xStatus->setObjectName(QString::fromUtf8("page_v2xStatus"));
        verticalLayout_41 = new QVBoxLayout(page_v2xStatus);
        verticalLayout_41->setObjectName(QString::fromUtf8("verticalLayout_41"));
        tabWidget = new QTabWidget(page_v2xStatus);
        tabWidget->setObjectName(QString::fromUtf8("tabWidget"));
        tab_server = new QWidget();
        tab_server->setObjectName(QString::fromUtf8("tab_server"));
        horizontalLayout_23 = new QHBoxLayout(tab_server);
        horizontalLayout_23->setObjectName(QString::fromUtf8("horizontalLayout_23"));
        frame_11 = new QFrame(tab_server);
        frame_11->setObjectName(QString::fromUtf8("frame_11"));
        frame_11->setFrameShape(QFrame::StyledPanel);
        frame_11->setFrameShadow(QFrame::Raised);
        verticalLayout_27 = new QVBoxLayout(frame_11);
        verticalLayout_27->setObjectName(QString::fromUtf8("verticalLayout_27"));
        label_ServerList = new QLabel(frame_11);
        label_ServerList->setObjectName(QString::fromUtf8("label_ServerList"));

        verticalLayout_27->addWidget(label_ServerList);

        listWidget_Server = new QListWidget(frame_11);
        listWidget_Server->setObjectName(QString::fromUtf8("listWidget_Server"));

        verticalLayout_27->addWidget(listWidget_Server);

        pushButton_ServerDel = new QPushButton(frame_11);
        pushButton_ServerDel->setObjectName(QString::fromUtf8("pushButton_ServerDel"));

        verticalLayout_27->addWidget(pushButton_ServerDel);


        horizontalLayout_23->addWidget(frame_11);

        frame_29 = new QFrame(tab_server);
        frame_29->setObjectName(QString::fromUtf8("frame_29"));
        frame_29->setFrameShape(QFrame::StyledPanel);
        frame_29->setFrameShadow(QFrame::Raised);
        verticalLayout_36 = new QVBoxLayout(frame_29);
        verticalLayout_36->setObjectName(QString::fromUtf8("verticalLayout_36"));
        label_ClientList = new QLabel(frame_29);
        label_ClientList->setObjectName(QString::fromUtf8("label_ClientList"));

        verticalLayout_36->addWidget(label_ClientList);

        listWidget_Client = new QListWidget(frame_29);
        listWidget_Client->setObjectName(QString::fromUtf8("listWidget_Client"));

        verticalLayout_36->addWidget(listWidget_Client);

        pushButton_ClientDel = new QPushButton(frame_29);
        pushButton_ClientDel->setObjectName(QString::fromUtf8("pushButton_ClientDel"));

        verticalLayout_36->addWidget(pushButton_ClientDel);


        horizontalLayout_23->addWidget(frame_29);

        tabWidget->addTab(tab_server, QString());
        tab_4 = new QWidget();
        tab_4->setObjectName(QString::fromUtf8("tab_4"));
        horizontalLayout_31 = new QHBoxLayout(tab_4);
        horizontalLayout_31->setObjectName(QString::fromUtf8("horizontalLayout_31"));
        listWidget_PSID_Left = new QListWidget(tab_4);
        listWidget_PSID_Left->setObjectName(QString::fromUtf8("listWidget_PSID_Left"));

        horizontalLayout_31->addWidget(listWidget_PSID_Left);

        frame_30 = new QFrame(tab_4);
        frame_30->setObjectName(QString::fromUtf8("frame_30"));
        frame_30->setFrameShape(QFrame::StyledPanel);
        frame_30->setFrameShadow(QFrame::Raised);
        verticalLayout_37 = new QVBoxLayout(frame_30);
        verticalLayout_37->setObjectName(QString::fromUtf8("verticalLayout_37"));
        pushButton_PSID_Add = new QPushButton(frame_30);
        pushButton_PSID_Add->setObjectName(QString::fromUtf8("pushButton_PSID_Add"));
        QIcon icon9;
        icon9.addFile(QString::fromUtf8(":/icon/theme/active/rightarrow.svg"), QSize(), QIcon::Normal, QIcon::Off);
        pushButton_PSID_Add->setIcon(icon9);
        pushButton_PSID_Add->setIconSize(QSize(20, 20));

        verticalLayout_37->addWidget(pushButton_PSID_Add);

        pushButton_PSID_Delete = new QPushButton(frame_30);
        pushButton_PSID_Delete->setObjectName(QString::fromUtf8("pushButton_PSID_Delete"));
        QIcon icon10;
        icon10.addFile(QString::fromUtf8(":/icon/theme/active/leftarrow.svg"), QSize(), QIcon::Normal, QIcon::Off);
        pushButton_PSID_Delete->setIcon(icon10);
        pushButton_PSID_Delete->setIconSize(QSize(20, 20));

        verticalLayout_37->addWidget(pushButton_PSID_Delete);


        horizontalLayout_31->addWidget(frame_30);

        listWidget_PSID_Right = new QListWidget(tab_4);
        listWidget_PSID_Right->setObjectName(QString::fromUtf8("listWidget_PSID_Right"));

        horizontalLayout_31->addWidget(listWidget_PSID_Right);

        tabWidget->addTab(tab_4, QString());
        tab_5 = new QWidget();
        tab_5->setObjectName(QString::fromUtf8("tab_5"));
        tab_5->setInputMethodHints(Qt::ImhNoTextHandles);
        verticalLayout_38 = new QVBoxLayout(tab_5);
        verticalLayout_38->setObjectName(QString::fromUtf8("verticalLayout_38"));
        frame_31 = new QFrame(tab_5);
        frame_31->setObjectName(QString::fromUtf8("frame_31"));
        sizePolicy8.setHeightForWidth(frame_31->sizePolicy().hasHeightForWidth());
        frame_31->setSizePolicy(sizePolicy8);
        frame_31->setFrameShape(QFrame::StyledPanel);
        frame_31->setFrameShadow(QFrame::Raised);
        horizontalLayout_32 = new QHBoxLayout(frame_31);
        horizontalLayout_32->setSpacing(10);
        horizontalLayout_32->setObjectName(QString::fromUtf8("horizontalLayout_32"));
        horizontalLayout_32->setContentsMargins(0, 0, 0, 0);
        frame_32 = new QFrame(frame_31);
        frame_32->setObjectName(QString::fromUtf8("frame_32"));
        frame_32->setFrameShape(QFrame::NoFrame);
        frame_32->setFrameShadow(QFrame::Raised);
        verticalLayout_39 = new QVBoxLayout(frame_32);
        verticalLayout_39->setSpacing(10);
        verticalLayout_39->setObjectName(QString::fromUtf8("verticalLayout_39"));
        verticalLayout_39->setContentsMargins(0, 0, 0, 0);
        horizontalLayout_33 = new QHBoxLayout();
        horizontalLayout_33->setObjectName(QString::fromUtf8("horizontalLayout_33"));
        label_DeviceType = new QLabel(frame_32);
        label_DeviceType->setObjectName(QString::fromUtf8("label_DeviceType"));
        QSizePolicy sizePolicy9(QSizePolicy::Minimum, QSizePolicy::Preferred);
        sizePolicy9.setHorizontalStretch(0);
        sizePolicy9.setVerticalStretch(0);
        sizePolicy9.setHeightForWidth(label_DeviceType->sizePolicy().hasHeightForWidth());
        label_DeviceType->setSizePolicy(sizePolicy9);
        label_DeviceType->setAlignment(Qt::AlignCenter);

        horizontalLayout_33->addWidget(label_DeviceType);

        ComboBox_DeviceType = new QComboBox(frame_32);
        ComboBox_DeviceType->setObjectName(QString::fromUtf8("ComboBox_DeviceType"));

        horizontalLayout_33->addWidget(ComboBox_DeviceType);


        verticalLayout_39->addLayout(horizontalLayout_33);

        horizontalLayout_34 = new QHBoxLayout();
        horizontalLayout_34->setObjectName(QString::fromUtf8("horizontalLayout_34"));
        label_TelecomType = new QLabel(frame_32);
        label_TelecomType->setObjectName(QString::fromUtf8("label_TelecomType"));
        label_TelecomType->setAlignment(Qt::AlignCenter);

        horizontalLayout_34->addWidget(label_TelecomType);

        ComboBox_TelecomType = new QComboBox(frame_32);
        ComboBox_TelecomType->setObjectName(QString::fromUtf8("ComboBox_TelecomType"));

        horizontalLayout_34->addWidget(ComboBox_TelecomType);


        verticalLayout_39->addLayout(horizontalLayout_34);

        horizontalLayout_35 = new QHBoxLayout();
        horizontalLayout_35->setObjectName(QString::fromUtf8("horizontalLayout_35"));
        label_ActionType = new QLabel(frame_32);
        label_ActionType->setObjectName(QString::fromUtf8("label_ActionType"));
        label_ActionType->setAlignment(Qt::AlignCenter);

        horizontalLayout_35->addWidget(label_ActionType);

        ComboBox_ActionType = new QComboBox(frame_32);
        ComboBox_ActionType->setObjectName(QString::fromUtf8("ComboBox_ActionType"));

        horizontalLayout_35->addWidget(ComboBox_ActionType);


        verticalLayout_39->addLayout(horizontalLayout_35);

        horizontalLayout_36 = new QHBoxLayout();
        horizontalLayout_36->setObjectName(QString::fromUtf8("horizontalLayout_36"));
        label_PayloadType = new QLabel(frame_32);
        label_PayloadType->setObjectName(QString::fromUtf8("label_PayloadType"));
        label_PayloadType->setAlignment(Qt::AlignCenter);

        horizontalLayout_36->addWidget(label_PayloadType);

        ComboBox_PayloadType = new QComboBox(frame_32);
        ComboBox_PayloadType->setObjectName(QString::fromUtf8("ComboBox_PayloadType"));

        horizontalLayout_36->addWidget(ComboBox_PayloadType);


        verticalLayout_39->addLayout(horizontalLayout_36);


        horizontalLayout_32->addWidget(frame_32);

        frame_33 = new QFrame(frame_31);
        frame_33->setObjectName(QString::fromUtf8("frame_33"));
        frame_33->setFrameShape(QFrame::NoFrame);
        frame_33->setFrameShadow(QFrame::Raised);
        verticalLayout_40 = new QVBoxLayout(frame_33);
        verticalLayout_40->setSpacing(10);
        verticalLayout_40->setObjectName(QString::fromUtf8("verticalLayout_40"));
        horizontalLayout_8 = new QHBoxLayout();
        horizontalLayout_8->setObjectName(QString::fromUtf8("horizontalLayout_8"));
        label_ServiceID = new QLabel(frame_33);
        label_ServiceID->setObjectName(QString::fromUtf8("label_ServiceID"));
        label_ServiceID->setAlignment(Qt::AlignCenter);

        horizontalLayout_8->addWidget(label_ServiceID);

        ComboBox_ServiceID = new QComboBox(frame_33);
        ComboBox_ServiceID->setObjectName(QString::fromUtf8("ComboBox_ServiceID"));

        horizontalLayout_8->addWidget(ComboBox_ServiceID);


        verticalLayout_40->addLayout(horizontalLayout_8);

        horizontalLayout_38 = new QHBoxLayout();
        horizontalLayout_38->setObjectName(QString::fromUtf8("horizontalLayout_38"));
        label_RegionID = new QLabel(frame_33);
        label_RegionID->setObjectName(QString::fromUtf8("label_RegionID"));
        label_RegionID->setAlignment(Qt::AlignCenter);

        horizontalLayout_38->addWidget(label_RegionID);

        ComboBox_RegionID = new QComboBox(frame_33);
        ComboBox_RegionID->setObjectName(QString::fromUtf8("ComboBox_RegionID"));

        horizontalLayout_38->addWidget(ComboBox_RegionID);


        verticalLayout_40->addLayout(horizontalLayout_38);

        horizontalLayout_39 = new QHBoxLayout();
        horizontalLayout_39->setObjectName(QString::fromUtf8("horizontalLayout_39"));
        label_ComID = new QLabel(frame_33);
        label_ComID->setObjectName(QString::fromUtf8("label_ComID"));
        label_ComID->setAlignment(Qt::AlignCenter);

        horizontalLayout_39->addWidget(label_ComID);

        ComboBox_ComID = new QComboBox(frame_33);
        ComboBox_ComID->setObjectName(QString::fromUtf8("ComboBox_ComID"));

        horizontalLayout_39->addWidget(ComboBox_ComID);


        verticalLayout_40->addLayout(horizontalLayout_39);

        pushButton_DBconfigSave = new QPushButton(frame_33);
        pushButton_DBconfigSave->setObjectName(QString::fromUtf8("pushButton_DBconfigSave"));
        sizePolicy2.setHeightForWidth(pushButton_DBconfigSave->sizePolicy().hasHeightForWidth());
        pushButton_DBconfigSave->setSizePolicy(sizePolicy2);
        pushButton_DBconfigSave->setMinimumSize(QSize(100, 40));
        pushButton_DBconfigSave->setFont(font1);

        verticalLayout_40->addWidget(pushButton_DBconfigSave, 0, Qt::AlignRight);


        horizontalLayout_32->addWidget(frame_33);


        verticalLayout_38->addWidget(frame_31);

        tabWidget->addTab(tab_5, QString());

        verticalLayout_41->addWidget(tabWidget);

        frame_28 = new QFrame(page_v2xStatus);
        frame_28->setObjectName(QString::fromUtf8("frame_28"));
        sizePolicy2.setHeightForWidth(frame_28->sizePolicy().hasHeightForWidth());
        frame_28->setSizePolicy(sizePolicy2);
        frame_28->setMaximumSize(QSize(16777215, 41));
        frame_28->setFrameShape(QFrame::StyledPanel);
        frame_28->setFrameShadow(QFrame::Raised);
        horizontalLayout_22 = new QHBoxLayout(frame_28);
        horizontalLayout_22->setObjectName(QString::fromUtf8("horizontalLayout_22"));
        label_12 = new QLabel(frame_28);
        label_12->setObjectName(QString::fromUtf8("label_12"));

        horizontalLayout_22->addWidget(label_12, 0, Qt::AlignRight);

        comboBox_v2xStatus = new QComboBox(frame_28);
        comboBox_v2xStatus->addItem(QString());
        comboBox_v2xStatus->addItem(QString());
        comboBox_v2xStatus->setObjectName(QString::fromUtf8("comboBox_v2xStatus"));

        horizontalLayout_22->addWidget(comboBox_v2xStatus);


        verticalLayout_41->addWidget(frame_28);

        frame_26 = new QFrame(page_v2xStatus);
        frame_26->setObjectName(QString::fromUtf8("frame_26"));
        sizePolicy.setHeightForWidth(frame_26->sizePolicy().hasHeightForWidth());
        frame_26->setSizePolicy(sizePolicy);
        frame_26->setMinimumSize(QSize(577, 231));
        frame_26->setFrameShape(QFrame::StyledPanel);
        frame_26->setFrameShadow(QFrame::Raised);
        horizontalLayout_40 = new QHBoxLayout(frame_26);
        horizontalLayout_40->setObjectName(QString::fromUtf8("horizontalLayout_40"));
        groupBox_TX_status = new QGroupBox(frame_26);
        groupBox_TX_status->setObjectName(QString::fromUtf8("groupBox_TX_status"));
        horizontalLayout_29 = new QHBoxLayout(groupBox_TX_status);
        horizontalLayout_29->setSpacing(15);
        horizontalLayout_29->setObjectName(QString::fromUtf8("horizontalLayout_29"));
        horizontalLayout_29->setContentsMargins(-1, 20, -1, -1);
        verticalLayout_30 = new QVBoxLayout();
        verticalLayout_30->setSpacing(10);
        verticalLayout_30->setObjectName(QString::fromUtf8("verticalLayout_30"));
        label_TX_Device = new QLabel(groupBox_TX_status);
        label_TX_Device->setObjectName(QString::fromUtf8("label_TX_Device"));
        sizePolicy2.setHeightForWidth(label_TX_Device->sizePolicy().hasHeightForWidth());
        label_TX_Device->setSizePolicy(sizePolicy2);
        label_TX_Device->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_30->addWidget(label_TX_Device);

        label_TX_HW = new QLabel(groupBox_TX_status);
        label_TX_HW->setObjectName(QString::fromUtf8("label_TX_HW"));
        sizePolicy2.setHeightForWidth(label_TX_HW->sizePolicy().hasHeightForWidth());
        label_TX_HW->setSizePolicy(sizePolicy2);
        label_TX_HW->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_30->addWidget(label_TX_HW);

        label_TX_SW = new QLabel(groupBox_TX_status);
        label_TX_SW->setObjectName(QString::fromUtf8("label_TX_SW"));
        sizePolicy2.setHeightForWidth(label_TX_SW->sizePolicy().hasHeightForWidth());
        label_TX_SW->setSizePolicy(sizePolicy2);
        label_TX_SW->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_30->addWidget(label_TX_SW);

        label_TX_Time = new QLabel(groupBox_TX_status);
        label_TX_Time->setObjectName(QString::fromUtf8("label_TX_Time"));
        sizePolicy2.setHeightForWidth(label_TX_Time->sizePolicy().hasHeightForWidth());
        label_TX_Time->setSizePolicy(sizePolicy2);
        label_TX_Time->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_30->addWidget(label_TX_Time);

        label_TX_Power = new QLabel(groupBox_TX_status);
        label_TX_Power->setObjectName(QString::fromUtf8("label_TX_Power"));
        sizePolicy2.setHeightForWidth(label_TX_Power->sizePolicy().hasHeightForWidth());
        label_TX_Power->setSizePolicy(sizePolicy2);
        label_TX_Power->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_30->addWidget(label_TX_Power);

        label_TX_freq = new QLabel(groupBox_TX_status);
        label_TX_freq->setObjectName(QString::fromUtf8("label_TX_freq"));
        sizePolicy2.setHeightForWidth(label_TX_freq->sizePolicy().hasHeightForWidth());
        label_TX_freq->setSizePolicy(sizePolicy2);
        label_TX_freq->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_30->addWidget(label_TX_freq);

        label_TX_bandwidth = new QLabel(groupBox_TX_status);
        label_TX_bandwidth->setObjectName(QString::fromUtf8("label_TX_bandwidth"));
        sizePolicy2.setHeightForWidth(label_TX_bandwidth->sizePolicy().hasHeightForWidth());
        label_TX_bandwidth->setSizePolicy(sizePolicy2);
        label_TX_bandwidth->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_30->addWidget(label_TX_bandwidth);

        label_TX_SCS = new QLabel(groupBox_TX_status);
        label_TX_SCS->setObjectName(QString::fromUtf8("label_TX_SCS"));
        sizePolicy2.setHeightForWidth(label_TX_SCS->sizePolicy().hasHeightForWidth());
        label_TX_SCS->setSizePolicy(sizePolicy2);
        label_TX_SCS->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_30->addWidget(label_TX_SCS);

        label_TX_MCS = new QLabel(groupBox_TX_status);
        label_TX_MCS->setObjectName(QString::fromUtf8("label_TX_MCS"));
        sizePolicy2.setHeightForWidth(label_TX_MCS->sizePolicy().hasHeightForWidth());
        label_TX_MCS->setSizePolicy(sizePolicy2);
        label_TX_MCS->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_30->addWidget(label_TX_MCS);

        label_TX_lat = new QLabel(groupBox_TX_status);
        label_TX_lat->setObjectName(QString::fromUtf8("label_TX_lat"));
        sizePolicy2.setHeightForWidth(label_TX_lat->sizePolicy().hasHeightForWidth());
        label_TX_lat->setSizePolicy(sizePolicy2);
        label_TX_lat->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_30->addWidget(label_TX_lat);

        label_TX_long = new QLabel(groupBox_TX_status);
        label_TX_long->setObjectName(QString::fromUtf8("label_TX_long"));
        sizePolicy2.setHeightForWidth(label_TX_long->sizePolicy().hasHeightForWidth());
        label_TX_long->setSizePolicy(sizePolicy2);
        label_TX_long->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_30->addWidget(label_TX_long);


        horizontalLayout_29->addLayout(verticalLayout_30);

        verticalLayout_33 = new QVBoxLayout();
        verticalLayout_33->setSpacing(10);
        verticalLayout_33->setObjectName(QString::fromUtf8("verticalLayout_33"));
        label_TX_Device_Value = new QLabel(groupBox_TX_status);
        label_TX_Device_Value->setObjectName(QString::fromUtf8("label_TX_Device_Value"));
        sizePolicy2.setHeightForWidth(label_TX_Device_Value->sizePolicy().hasHeightForWidth());
        label_TX_Device_Value->setSizePolicy(sizePolicy2);

        verticalLayout_33->addWidget(label_TX_Device_Value);

        label_TX_HW_Value = new QLabel(groupBox_TX_status);
        label_TX_HW_Value->setObjectName(QString::fromUtf8("label_TX_HW_Value"));
        sizePolicy2.setHeightForWidth(label_TX_HW_Value->sizePolicy().hasHeightForWidth());
        label_TX_HW_Value->setSizePolicy(sizePolicy2);

        verticalLayout_33->addWidget(label_TX_HW_Value);

        label_TX_SW_Value = new QLabel(groupBox_TX_status);
        label_TX_SW_Value->setObjectName(QString::fromUtf8("label_TX_SW_Value"));
        sizePolicy2.setHeightForWidth(label_TX_SW_Value->sizePolicy().hasHeightForWidth());
        label_TX_SW_Value->setSizePolicy(sizePolicy2);

        verticalLayout_33->addWidget(label_TX_SW_Value);

        label_TX_Time_Value = new QLabel(groupBox_TX_status);
        label_TX_Time_Value->setObjectName(QString::fromUtf8("label_TX_Time_Value"));
        sizePolicy2.setHeightForWidth(label_TX_Time_Value->sizePolicy().hasHeightForWidth());
        label_TX_Time_Value->setSizePolicy(sizePolicy2);

        verticalLayout_33->addWidget(label_TX_Time_Value);

        label_TX_Power_Value = new QLabel(groupBox_TX_status);
        label_TX_Power_Value->setObjectName(QString::fromUtf8("label_TX_Power_Value"));
        sizePolicy2.setHeightForWidth(label_TX_Power_Value->sizePolicy().hasHeightForWidth());
        label_TX_Power_Value->setSizePolicy(sizePolicy2);

        verticalLayout_33->addWidget(label_TX_Power_Value);

        label_TX_freq_Value = new QLabel(groupBox_TX_status);
        label_TX_freq_Value->setObjectName(QString::fromUtf8("label_TX_freq_Value"));
        sizePolicy2.setHeightForWidth(label_TX_freq_Value->sizePolicy().hasHeightForWidth());
        label_TX_freq_Value->setSizePolicy(sizePolicy2);

        verticalLayout_33->addWidget(label_TX_freq_Value);

        label_TX_bandwidth_Value = new QLabel(groupBox_TX_status);
        label_TX_bandwidth_Value->setObjectName(QString::fromUtf8("label_TX_bandwidth_Value"));
        sizePolicy2.setHeightForWidth(label_TX_bandwidth_Value->sizePolicy().hasHeightForWidth());
        label_TX_bandwidth_Value->setSizePolicy(sizePolicy2);

        verticalLayout_33->addWidget(label_TX_bandwidth_Value);

        label_TX_SCS_Value = new QLabel(groupBox_TX_status);
        label_TX_SCS_Value->setObjectName(QString::fromUtf8("label_TX_SCS_Value"));
        sizePolicy2.setHeightForWidth(label_TX_SCS_Value->sizePolicy().hasHeightForWidth());
        label_TX_SCS_Value->setSizePolicy(sizePolicy2);

        verticalLayout_33->addWidget(label_TX_SCS_Value);

        label_TX_MCS_Value = new QLabel(groupBox_TX_status);
        label_TX_MCS_Value->setObjectName(QString::fromUtf8("label_TX_MCS_Value"));
        sizePolicy2.setHeightForWidth(label_TX_MCS_Value->sizePolicy().hasHeightForWidth());
        label_TX_MCS_Value->setSizePolicy(sizePolicy2);

        verticalLayout_33->addWidget(label_TX_MCS_Value);

        label_TX_lat_Value = new QLabel(groupBox_TX_status);
        label_TX_lat_Value->setObjectName(QString::fromUtf8("label_TX_lat_Value"));
        sizePolicy2.setHeightForWidth(label_TX_lat_Value->sizePolicy().hasHeightForWidth());
        label_TX_lat_Value->setSizePolicy(sizePolicy2);

        verticalLayout_33->addWidget(label_TX_lat_Value);

        label_TX_long_Value = new QLabel(groupBox_TX_status);
        label_TX_long_Value->setObjectName(QString::fromUtf8("label_TX_long_Value"));
        sizePolicy2.setHeightForWidth(label_TX_long_Value->sizePolicy().hasHeightForWidth());
        label_TX_long_Value->setSizePolicy(sizePolicy2);

        verticalLayout_33->addWidget(label_TX_long_Value);


        horizontalLayout_29->addLayout(verticalLayout_33);


        horizontalLayout_40->addWidget(groupBox_TX_status);

        groupBox_RX_status = new QGroupBox(frame_26);
        groupBox_RX_status->setObjectName(QString::fromUtf8("groupBox_RX_status"));
        horizontalLayout_30 = new QHBoxLayout(groupBox_RX_status);
        horizontalLayout_30->setSpacing(15);
        horizontalLayout_30->setObjectName(QString::fromUtf8("horizontalLayout_30"));
        horizontalLayout_30->setContentsMargins(-1, 20, -1, -1);
        verticalLayout_34 = new QVBoxLayout();
        verticalLayout_34->setSpacing(10);
        verticalLayout_34->setObjectName(QString::fromUtf8("verticalLayout_34"));
        label_RX_Device = new QLabel(groupBox_RX_status);
        label_RX_Device->setObjectName(QString::fromUtf8("label_RX_Device"));
        sizePolicy2.setHeightForWidth(label_RX_Device->sizePolicy().hasHeightForWidth());
        label_RX_Device->setSizePolicy(sizePolicy2);
        label_RX_Device->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_34->addWidget(label_RX_Device);

        label_RX_HW = new QLabel(groupBox_RX_status);
        label_RX_HW->setObjectName(QString::fromUtf8("label_RX_HW"));
        sizePolicy2.setHeightForWidth(label_RX_HW->sizePolicy().hasHeightForWidth());
        label_RX_HW->setSizePolicy(sizePolicy2);
        label_RX_HW->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_34->addWidget(label_RX_HW);

        label_RX_SW = new QLabel(groupBox_RX_status);
        label_RX_SW->setObjectName(QString::fromUtf8("label_RX_SW"));
        sizePolicy2.setHeightForWidth(label_RX_SW->sizePolicy().hasHeightForWidth());
        label_RX_SW->setSizePolicy(sizePolicy2);
        label_RX_SW->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_34->addWidget(label_RX_SW);

        label_RX_Time = new QLabel(groupBox_RX_status);
        label_RX_Time->setObjectName(QString::fromUtf8("label_RX_Time"));
        sizePolicy2.setHeightForWidth(label_RX_Time->sizePolicy().hasHeightForWidth());
        label_RX_Time->setSizePolicy(sizePolicy2);
        label_RX_Time->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_34->addWidget(label_RX_Time);

        label_RX_RSSI = new QLabel(groupBox_RX_status);
        label_RX_RSSI->setObjectName(QString::fromUtf8("label_RX_RSSI"));
        sizePolicy2.setHeightForWidth(label_RX_RSSI->sizePolicy().hasHeightForWidth());
        label_RX_RSSI->setSizePolicy(sizePolicy2);
        label_RX_RSSI->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_34->addWidget(label_RX_RSSI);

        label_RX_RCPI = new QLabel(groupBox_RX_status);
        label_RX_RCPI->setObjectName(QString::fromUtf8("label_RX_RCPI"));
        sizePolicy2.setHeightForWidth(label_RX_RCPI->sizePolicy().hasHeightForWidth());
        label_RX_RCPI->setSizePolicy(sizePolicy2);
        label_RX_RCPI->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_34->addWidget(label_RX_RCPI);

        label_RX_lat = new QLabel(groupBox_RX_status);
        label_RX_lat->setObjectName(QString::fromUtf8("label_RX_lat"));
        sizePolicy2.setHeightForWidth(label_RX_lat->sizePolicy().hasHeightForWidth());
        label_RX_lat->setSizePolicy(sizePolicy2);
        label_RX_lat->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_34->addWidget(label_RX_lat);

        label_RX_long = new QLabel(groupBox_RX_status);
        label_RX_long->setObjectName(QString::fromUtf8("label_RX_long"));
        sizePolicy2.setHeightForWidth(label_RX_long->sizePolicy().hasHeightForWidth());
        label_RX_long->setSizePolicy(sizePolicy2);
        label_RX_long->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_34->addWidget(label_RX_long);


        horizontalLayout_30->addLayout(verticalLayout_34);

        verticalLayout_35 = new QVBoxLayout();
        verticalLayout_35->setSpacing(10);
        verticalLayout_35->setObjectName(QString::fromUtf8("verticalLayout_35"));
        label_RX_Device_Value = new QLabel(groupBox_RX_status);
        label_RX_Device_Value->setObjectName(QString::fromUtf8("label_RX_Device_Value"));
        sizePolicy2.setHeightForWidth(label_RX_Device_Value->sizePolicy().hasHeightForWidth());
        label_RX_Device_Value->setSizePolicy(sizePolicy2);

        verticalLayout_35->addWidget(label_RX_Device_Value);

        label_RX_HW_Value = new QLabel(groupBox_RX_status);
        label_RX_HW_Value->setObjectName(QString::fromUtf8("label_RX_HW_Value"));
        sizePolicy2.setHeightForWidth(label_RX_HW_Value->sizePolicy().hasHeightForWidth());
        label_RX_HW_Value->setSizePolicy(sizePolicy2);

        verticalLayout_35->addWidget(label_RX_HW_Value);

        label_RX_SW_Value = new QLabel(groupBox_RX_status);
        label_RX_SW_Value->setObjectName(QString::fromUtf8("label_RX_SW_Value"));
        sizePolicy2.setHeightForWidth(label_RX_SW_Value->sizePolicy().hasHeightForWidth());
        label_RX_SW_Value->setSizePolicy(sizePolicy2);

        verticalLayout_35->addWidget(label_RX_SW_Value);

        label_RX_Time_Value = new QLabel(groupBox_RX_status);
        label_RX_Time_Value->setObjectName(QString::fromUtf8("label_RX_Time_Value"));
        sizePolicy2.setHeightForWidth(label_RX_Time_Value->sizePolicy().hasHeightForWidth());
        label_RX_Time_Value->setSizePolicy(sizePolicy2);

        verticalLayout_35->addWidget(label_RX_Time_Value);

        label_RX_RSSI_Value = new QLabel(groupBox_RX_status);
        label_RX_RSSI_Value->setObjectName(QString::fromUtf8("label_RX_RSSI_Value"));
        sizePolicy2.setHeightForWidth(label_RX_RSSI_Value->sizePolicy().hasHeightForWidth());
        label_RX_RSSI_Value->setSizePolicy(sizePolicy2);

        verticalLayout_35->addWidget(label_RX_RSSI_Value);

        label_RX_RCPI_Value = new QLabel(groupBox_RX_status);
        label_RX_RCPI_Value->setObjectName(QString::fromUtf8("label_RX_RCPI_Value"));
        sizePolicy2.setHeightForWidth(label_RX_RCPI_Value->sizePolicy().hasHeightForWidth());
        label_RX_RCPI_Value->setSizePolicy(sizePolicy2);

        verticalLayout_35->addWidget(label_RX_RCPI_Value);

        label_RX_lat_Value = new QLabel(groupBox_RX_status);
        label_RX_lat_Value->setObjectName(QString::fromUtf8("label_RX_lat_Value"));
        sizePolicy2.setHeightForWidth(label_RX_lat_Value->sizePolicy().hasHeightForWidth());
        label_RX_lat_Value->setSizePolicy(sizePolicy2);

        verticalLayout_35->addWidget(label_RX_lat_Value);

        label_RX_long_Value = new QLabel(groupBox_RX_status);
        label_RX_long_Value->setObjectName(QString::fromUtf8("label_RX_long_Value"));
        sizePolicy2.setHeightForWidth(label_RX_long_Value->sizePolicy().hasHeightForWidth());
        label_RX_long_Value->setSizePolicy(sizePolicy2);

        verticalLayout_35->addWidget(label_RX_long_Value);


        horizontalLayout_30->addLayout(verticalLayout_35);


        horizontalLayout_40->addWidget(groupBox_RX_status);


        verticalLayout_41->addWidget(frame_26);

        frame_27 = new QFrame(page_v2xStatus);
        frame_27->setObjectName(QString::fromUtf8("frame_27"));
        frame_27->setMaximumSize(QSize(571, 111));
        frame_27->setFrameShape(QFrame::StyledPanel);
        frame_27->setFrameShadow(QFrame::Raised);
        verticalLayout_28 = new QVBoxLayout(frame_27);
        verticalLayout_28->setObjectName(QString::fromUtf8("verticalLayout_28"));
        groupBox_11 = new QGroupBox(frame_27);
        groupBox_11->setObjectName(QString::fromUtf8("groupBox_11"));
        gridLayout_6 = new QGridLayout(groupBox_11);
        gridLayout_6->setObjectName(QString::fromUtf8("gridLayout_6"));
        gridLayout_6->setContentsMargins(-1, 20, -1, 1);
        label_MCU_Device = new QLabel(groupBox_11);
        label_MCU_Device->setObjectName(QString::fromUtf8("label_MCU_Device"));

        gridLayout_6->addWidget(label_MCU_Device, 0, 0, 1, 1);

        lineEdit_MCU_Device = new QLineEdit(groupBox_11);
        lineEdit_MCU_Device->setObjectName(QString::fromUtf8("lineEdit_MCU_Device"));

        gridLayout_6->addWidget(lineEdit_MCU_Device, 0, 1, 1, 1);

        label_MCU_HW = new QLabel(groupBox_11);
        label_MCU_HW->setObjectName(QString::fromUtf8("label_MCU_HW"));

        gridLayout_6->addWidget(label_MCU_HW, 0, 2, 1, 1);

        lineEdit_MCU_HW = new QLineEdit(groupBox_11);
        lineEdit_MCU_HW->setObjectName(QString::fromUtf8("lineEdit_MCU_HW"));

        gridLayout_6->addWidget(lineEdit_MCU_HW, 0, 3, 1, 1);

        label_MCU_Time = new QLabel(groupBox_11);
        label_MCU_Time->setObjectName(QString::fromUtf8("label_MCU_Time"));

        gridLayout_6->addWidget(label_MCU_Time, 1, 0, 1, 1);

        lineEdit_MCU_Time = new QLineEdit(groupBox_11);
        lineEdit_MCU_Time->setObjectName(QString::fromUtf8("lineEdit_MCU_Time"));

        gridLayout_6->addWidget(lineEdit_MCU_Time, 1, 1, 1, 1);

        label_MCU_SW = new QLabel(groupBox_11);
        label_MCU_SW->setObjectName(QString::fromUtf8("label_MCU_SW"));

        gridLayout_6->addWidget(label_MCU_SW, 1, 2, 1, 1);

        lineEdit_MCU_SW = new QLineEdit(groupBox_11);
        lineEdit_MCU_SW->setObjectName(QString::fromUtf8("lineEdit_MCU_SW"));

        gridLayout_6->addWidget(lineEdit_MCU_SW, 1, 3, 1, 1);


        verticalLayout_28->addWidget(groupBox_11);


        verticalLayout_41->addWidget(frame_27);

        stackedWidget->addWidget(page_v2xStatus);
        page_v2xStat = new QWidget();
        page_v2xStat->setObjectName(QString::fromUtf8("page_v2xStat"));
        frame_21 = new QFrame(page_v2xStat);
        frame_21->setObjectName(QString::fromUtf8("frame_21"));
        frame_21->setGeometry(QRect(9, 147, 911, 171));
        frame_21->setFrameShape(QFrame::StyledPanel);
        frame_21->setFrameShadow(QFrame::Raised);
        horizontalLayout_25 = new QHBoxLayout(frame_21);
        horizontalLayout_25->setObjectName(QString::fromUtf8("horizontalLayout_25"));
        groupBox_8 = new QGroupBox(frame_21);
        groupBox_8->setObjectName(QString::fromUtf8("groupBox_8"));
        groupBox_8->setFont(font);
        horizontalLayout_41 = new QHBoxLayout(groupBox_8);
        horizontalLayout_41->setSpacing(15);
        horizontalLayout_41->setObjectName(QString::fromUtf8("horizontalLayout_41"));
        horizontalLayout_41->setContentsMargins(-1, 25, -1, 5);
        verticalLayout_42 = new QVBoxLayout();
        verticalLayout_42->setSpacing(20);
        verticalLayout_42->setObjectName(QString::fromUtf8("verticalLayout_42"));
        label_SendBytesPer = new QLabel(groupBox_8);
        label_SendBytesPer->setObjectName(QString::fromUtf8("label_SendBytesPer"));
        sizePolicy2.setHeightForWidth(label_SendBytesPer->sizePolicy().hasHeightForWidth());
        label_SendBytesPer->setSizePolicy(sizePolicy2);
        label_SendBytesPer->setFont(font3);
        label_SendBytesPer->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_42->addWidget(label_SendBytesPer);

        label_RecvBytesPer = new QLabel(groupBox_8);
        label_RecvBytesPer->setObjectName(QString::fromUtf8("label_RecvBytesPer"));
        sizePolicy2.setHeightForWidth(label_RecvBytesPer->sizePolicy().hasHeightForWidth());
        label_RecvBytesPer->setSizePolicy(sizePolicy2);
        label_RecvBytesPer->setFont(font3);
        label_RecvBytesPer->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_42->addWidget(label_RecvBytesPer);


        horizontalLayout_41->addLayout(verticalLayout_42);

        verticalLayout_43 = new QVBoxLayout();
        verticalLayout_43->setSpacing(20);
        verticalLayout_43->setObjectName(QString::fromUtf8("verticalLayout_43"));
        label_SendBytesPer_Value = new QLabel(groupBox_8);
        label_SendBytesPer_Value->setObjectName(QString::fromUtf8("label_SendBytesPer_Value"));
        sizePolicy2.setHeightForWidth(label_SendBytesPer_Value->sizePolicy().hasHeightForWidth());
        label_SendBytesPer_Value->setSizePolicy(sizePolicy2);

        verticalLayout_43->addWidget(label_SendBytesPer_Value);

        label_RecvBytesPer_Value = new QLabel(groupBox_8);
        label_RecvBytesPer_Value->setObjectName(QString::fromUtf8("label_RecvBytesPer_Value"));
        sizePolicy2.setHeightForWidth(label_RecvBytesPer_Value->sizePolicy().hasHeightForWidth());
        label_RecvBytesPer_Value->setSizePolicy(sizePolicy2);

        verticalLayout_43->addWidget(label_RecvBytesPer_Value);


        horizontalLayout_41->addLayout(verticalLayout_43);


        horizontalLayout_25->addWidget(groupBox_8);

        groupBox_7 = new QGroupBox(frame_21);
        groupBox_7->setObjectName(QString::fromUtf8("groupBox_7"));
        groupBox_7->setFont(font);
        horizontalLayout_42 = new QHBoxLayout(groupBox_7);
        horizontalLayout_42->setSpacing(15);
        horizontalLayout_42->setObjectName(QString::fromUtf8("horizontalLayout_42"));
        horizontalLayout_42->setContentsMargins(-1, 25, -1, 5);
        verticalLayout_44 = new QVBoxLayout();
        verticalLayout_44->setObjectName(QString::fromUtf8("verticalLayout_44"));
        label_LatencyTotal = new QLabel(groupBox_7);
        label_LatencyTotal->setObjectName(QString::fromUtf8("label_LatencyTotal"));
        sizePolicy2.setHeightForWidth(label_LatencyTotal->sizePolicy().hasHeightForWidth());
        label_LatencyTotal->setSizePolicy(sizePolicy2);
        label_LatencyTotal->setFont(font3);
        label_LatencyTotal->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_44->addWidget(label_LatencyTotal);

        label_LatencyMtoM = new QLabel(groupBox_7);
        label_LatencyMtoM->setObjectName(QString::fromUtf8("label_LatencyMtoM"));
        sizePolicy2.setHeightForWidth(label_LatencyMtoM->sizePolicy().hasHeightForWidth());
        label_LatencyMtoM->setSizePolicy(sizePolicy2);
        label_LatencyMtoM->setFont(font3);
        label_LatencyMtoM->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_44->addWidget(label_LatencyMtoM);

        label_LatencyOBU_RSU = new QLabel(groupBox_7);
        label_LatencyOBU_RSU->setObjectName(QString::fromUtf8("label_LatencyOBU_RSU"));
        sizePolicy2.setHeightForWidth(label_LatencyOBU_RSU->sizePolicy().hasHeightForWidth());
        label_LatencyOBU_RSU->setSizePolicy(sizePolicy2);
        label_LatencyOBU_RSU->setFont(font3);
        label_LatencyOBU_RSU->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_44->addWidget(label_LatencyOBU_RSU);

        label_LatencyOBU_MCU = new QLabel(groupBox_7);
        label_LatencyOBU_MCU->setObjectName(QString::fromUtf8("label_LatencyOBU_MCU"));
        sizePolicy2.setHeightForWidth(label_LatencyOBU_MCU->sizePolicy().hasHeightForWidth());
        label_LatencyOBU_MCU->setSizePolicy(sizePolicy2);
        label_LatencyOBU_MCU->setFont(font3);
        label_LatencyOBU_MCU->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        verticalLayout_44->addWidget(label_LatencyOBU_MCU);


        horizontalLayout_42->addLayout(verticalLayout_44);

        verticalLayout_47 = new QVBoxLayout();
        verticalLayout_47->setObjectName(QString::fromUtf8("verticalLayout_47"));
        label_LatencyTotal_Value = new QLabel(groupBox_7);
        label_LatencyTotal_Value->setObjectName(QString::fromUtf8("label_LatencyTotal_Value"));
        sizePolicy2.setHeightForWidth(label_LatencyTotal_Value->sizePolicy().hasHeightForWidth());
        label_LatencyTotal_Value->setSizePolicy(sizePolicy2);

        verticalLayout_47->addWidget(label_LatencyTotal_Value);

        label_LatencyMtoM_Value = new QLabel(groupBox_7);
        label_LatencyMtoM_Value->setObjectName(QString::fromUtf8("label_LatencyMtoM_Value"));
        sizePolicy2.setHeightForWidth(label_LatencyMtoM_Value->sizePolicy().hasHeightForWidth());
        label_LatencyMtoM_Value->setSizePolicy(sizePolicy2);

        verticalLayout_47->addWidget(label_LatencyMtoM_Value);

        label_LatencyOBU_RSU_Value = new QLabel(groupBox_7);
        label_LatencyOBU_RSU_Value->setObjectName(QString::fromUtf8("label_LatencyOBU_RSU_Value"));
        sizePolicy2.setHeightForWidth(label_LatencyOBU_RSU_Value->sizePolicy().hasHeightForWidth());
        label_LatencyOBU_RSU_Value->setSizePolicy(sizePolicy2);

        verticalLayout_47->addWidget(label_LatencyOBU_RSU_Value);

        label_LatencyOBU_MCU_Value = new QLabel(groupBox_7);
        label_LatencyOBU_MCU_Value->setObjectName(QString::fromUtf8("label_LatencyOBU_MCU_Value"));
        sizePolicy2.setHeightForWidth(label_LatencyOBU_MCU_Value->sizePolicy().hasHeightForWidth());
        label_LatencyOBU_MCU_Value->setSizePolicy(sizePolicy2);

        verticalLayout_47->addWidget(label_LatencyOBU_MCU_Value);


        horizontalLayout_42->addLayout(verticalLayout_47);


        horizontalLayout_25->addWidget(groupBox_7);

        frame_34 = new QFrame(page_v2xStat);
        frame_34->setObjectName(QString::fromUtf8("frame_34"));
        frame_34->setGeometry(QRect(9, 9, 921, 131));
        frame_34->setFrameShape(QFrame::StyledPanel);
        frame_34->setFrameShadow(QFrame::Raised);
        verticalLayout_20 = new QVBoxLayout(frame_34);
        verticalLayout_20->setObjectName(QString::fromUtf8("verticalLayout_20"));
        Label_SaveDirectory = new QLabel(frame_34);
        Label_SaveDirectory->setObjectName(QString::fromUtf8("Label_SaveDirectory"));
        sizePolicy2.setHeightForWidth(Label_SaveDirectory->sizePolicy().hasHeightForWidth());
        Label_SaveDirectory->setSizePolicy(sizePolicy2);
        Label_SaveDirectory->setFont(font);

        verticalLayout_20->addWidget(Label_SaveDirectory);

        SaveDirectoryBtn = new QPushButton(frame_34);
        SaveDirectoryBtn->setObjectName(QString::fromUtf8("SaveDirectoryBtn"));
        sizePolicy2.setHeightForWidth(SaveDirectoryBtn->sizePolicy().hasHeightForWidth());
        SaveDirectoryBtn->setSizePolicy(sizePolicy2);
        SaveDirectoryBtn->setMinimumSize(QSize(100, 30));
        SaveDirectoryBtn->setMaximumSize(QSize(200, 16777215));

        verticalLayout_20->addWidget(SaveDirectoryBtn);

        LineEdit_PathSaveDirectory = new QLineEdit(frame_34);
        LineEdit_PathSaveDirectory->setObjectName(QString::fromUtf8("LineEdit_PathSaveDirectory"));

        verticalLayout_20->addWidget(LineEdit_PathSaveDirectory);

        stackedWidget->addWidget(page_v2xStat);
        page_chart = new QWidget();
        page_chart->setObjectName(QString::fromUtf8("page_chart"));
        verticalLayout_24 = new QVBoxLayout(page_chart);
        verticalLayout_24->setObjectName(QString::fromUtf8("verticalLayout_24"));
        frame_22 = new QFrame(page_chart);
        frame_22->setObjectName(QString::fromUtf8("frame_22"));
        sizePolicy7.setHeightForWidth(frame_22->sizePolicy().hasHeightForWidth());
        frame_22->setSizePolicy(sizePolicy7);
        frame_22->setFrameShape(QFrame::StyledPanel);
        frame_22->setFrameShadow(QFrame::Raised);
        verticalLayout_14 = new QVBoxLayout(frame_22);
        verticalLayout_14->setObjectName(QString::fromUtf8("verticalLayout_14"));
        ComboBox_Metric = new QComboBox(frame_22);
        ComboBox_Metric->setObjectName(QString::fromUtf8("ComboBox_Metric"));
        QSizePolicy sizePolicy10(QSizePolicy::Fixed, QSizePolicy::MinimumExpanding);
        sizePolicy10.setHorizontalStretch(0);
        sizePolicy10.setVerticalStretch(0);
        sizePolicy10.setHeightForWidth(ComboBox_Metric->sizePolicy().hasHeightForWidth());
        ComboBox_Metric->setSizePolicy(sizePolicy10);
        ComboBox_Metric->setMinimumSize(QSize(150, 10));
        ComboBox_Metric->setLayoutDirection(Qt::LeftToRight);
        ComboBox_Metric->setEditable(true);
        ComboBox_Metric->setInsertPolicy(QComboBox::InsertAtBottom);

        verticalLayout_14->addWidget(ComboBox_Metric, 0, Qt::AlignRight);


        verticalLayout_24->addWidget(frame_22, 0, Qt::AlignTop);

        frame_23 = new QFrame(page_chart);
        frame_23->setObjectName(QString::fromUtf8("frame_23"));
        sizePolicy8.setHeightForWidth(frame_23->sizePolicy().hasHeightForWidth());
        frame_23->setSizePolicy(sizePolicy8);
        frame_23->setFrameShape(QFrame::StyledPanel);
        frame_23->setFrameShadow(QFrame::Raised);
        verticalLayout_23 = new QVBoxLayout(frame_23);
        verticalLayout_23->setObjectName(QString::fromUtf8("verticalLayout_23"));
        StatsPlot = new QCustomPlot(frame_23);
        StatsPlot->setObjectName(QString::fromUtf8("StatsPlot"));
        sizePolicy8.setHeightForWidth(StatsPlot->sizePolicy().hasHeightForWidth());
        StatsPlot->setSizePolicy(sizePolicy8);

        verticalLayout_23->addWidget(StatsPlot);


        verticalLayout_24->addWidget(frame_23);

        stackedWidget->addWidget(page_chart);
        page_setting = new QWidget();
        page_setting->setObjectName(QString::fromUtf8("page_setting"));
        verticalLayout_3 = new QVBoxLayout(page_setting);
        verticalLayout_3->setSpacing(30);
        verticalLayout_3->setObjectName(QString::fromUtf8("verticalLayout_3"));
        verticalLayout_3->setContentsMargins(-1, 30, -1, 30);
        frame_18 = new QFrame(page_setting);
        frame_18->setObjectName(QString::fromUtf8("frame_18"));
        sizePolicy2.setHeightForWidth(frame_18->sizePolicy().hasHeightForWidth());
        frame_18->setSizePolicy(sizePolicy2);
        frame_18->setFrameShape(QFrame::StyledPanel);
        frame_18->setFrameShadow(QFrame::Raised);
        horizontalLayout_20 = new QHBoxLayout(frame_18);
        horizontalLayout_20->setObjectName(QString::fromUtf8("horizontalLayout_20"));
        horizontalLayout_20->setContentsMargins(-1, 2, -1, 2);
        label = new QLabel(frame_18);
        label->setObjectName(QString::fromUtf8("label"));
        sizePolicy2.setHeightForWidth(label->sizePolicy().hasHeightForWidth());
        label->setSizePolicy(sizePolicy2);
        label->setFont(font);
        label->setAlignment(Qt::AlignRight|Qt::AlignTrailing|Qt::AlignVCenter);

        horizontalLayout_20->addWidget(label);

        ComboBox_IpAddressDevice = new QComboBox(frame_18);
        ComboBox_IpAddressDevice->setObjectName(QString::fromUtf8("ComboBox_IpAddressDevice"));
        ComboBox_IpAddressDevice->setEditable(true);

        horizontalLayout_20->addWidget(ComboBox_IpAddressDevice);


        verticalLayout_3->addWidget(frame_18, 0, Qt::AlignTop);

        frame_Mode = new QFrame(page_setting);
        frame_Mode->setObjectName(QString::fromUtf8("frame_Mode"));
        sizePolicy.setHeightForWidth(frame_Mode->sizePolicy().hasHeightForWidth());
        frame_Mode->setSizePolicy(sizePolicy);
        frame_Mode->setMinimumSize(QSize(0, 60));
        QFont font4;
        font4.setPointSize(11);
        frame_Mode->setFont(font4);
        frame_Mode->setFrameShape(QFrame::NoFrame);
        frame_Mode->setFrameShadow(QFrame::Raised);
        verticalLayout_8 = new QVBoxLayout(frame_Mode);
        verticalLayout_8->setSpacing(0);
        verticalLayout_8->setObjectName(QString::fromUtf8("verticalLayout_8"));
        verticalLayout_8->setContentsMargins(0, 0, 0, 0);
        groupBox_Mode = new QGroupBox(frame_Mode);
        groupBox_Mode->setObjectName(QString::fromUtf8("groupBox_Mode"));
        sizePolicy8.setHeightForWidth(groupBox_Mode->sizePolicy().hasHeightForWidth());
        groupBox_Mode->setSizePolicy(sizePolicy8);
        groupBox_Mode->setMinimumSize(QSize(0, 50));
        groupBox_Mode->setFont(font);
        groupBox_Mode->setLayoutDirection(Qt::LeftToRight);
        groupBox_Mode->setFlat(false);
        horizontalLayout_7 = new QHBoxLayout(groupBox_Mode);
        horizontalLayout_7->setObjectName(QString::fromUtf8("horizontalLayout_7"));
        horizontalLayout_7->setContentsMargins(7, 20, 0, 0);
        radioButton_Vehicle = new QRadioButton(groupBox_Mode);
        radioButton_Vehicle->setObjectName(QString::fromUtf8("radioButton_Vehicle"));

        horizontalLayout_7->addWidget(radioButton_Vehicle, 0, Qt::AlignVCenter);

        radioButton_Operator = new QRadioButton(groupBox_Mode);
        radioButton_Operator->setObjectName(QString::fromUtf8("radioButton_Operator"));

        horizontalLayout_7->addWidget(radioButton_Operator);


        verticalLayout_8->addWidget(groupBox_Mode, 0, Qt::AlignTop);


        verticalLayout_3->addWidget(frame_Mode);

        frame_7 = new QFrame(page_setting);
        frame_7->setObjectName(QString::fromUtf8("frame_7"));
        sizePolicy8.setHeightForWidth(frame_7->sizePolicy().hasHeightForWidth());
        frame_7->setSizePolicy(sizePolicy8);
        frame_7->setMinimumSize(QSize(0, 80));
        frame_7->setMaximumSize(QSize(16777215, 80));
        frame_7->setFrameShape(QFrame::StyledPanel);
        frame_7->setFrameShadow(QFrame::Raised);
        horizontalLayout_16 = new QHBoxLayout(frame_7);
        horizontalLayout_16->setSpacing(15);
        horizontalLayout_16->setObjectName(QString::fromUtf8("horizontalLayout_16"));
        horizontalLayout_16->setContentsMargins(5, 5, -1, 40);
        groupBox = new QGroupBox(frame_7);
        groupBox->setObjectName(QString::fromUtf8("groupBox"));
        sizePolicy.setHeightForWidth(groupBox->sizePolicy().hasHeightForWidth());
        groupBox->setSizePolicy(sizePolicy);
        groupBox->setMinimumSize(QSize(0, 70));
        groupBox->setMaximumSize(QSize(16777215, 70));
        groupBox->setFont(font3);
        horizontalLayout_17 = new QHBoxLayout(groupBox);
        horizontalLayout_17->setSpacing(0);
        horizontalLayout_17->setObjectName(QString::fromUtf8("horizontalLayout_17"));
        horizontalLayout_17->setContentsMargins(0, 20, -1, 0);
        PushButton_DirectControl = new QPushButton(groupBox);
        PushButton_DirectControl->setObjectName(QString::fromUtf8("PushButton_DirectControl"));
        sizePolicy1.setHeightForWidth(PushButton_DirectControl->sizePolicy().hasHeightForWidth());
        PushButton_DirectControl->setSizePolicy(sizePolicy1);
        PushButton_DirectControl->setMaximumSize(QSize(100, 30));

        horizontalLayout_17->addWidget(PushButton_DirectControl);

        PushButton_IndirectControl = new QPushButton(groupBox);
        PushButton_IndirectControl->setObjectName(QString::fromUtf8("PushButton_IndirectControl"));
        sizePolicy1.setHeightForWidth(PushButton_IndirectControl->sizePolicy().hasHeightForWidth());
        PushButton_IndirectControl->setSizePolicy(sizePolicy1);
        PushButton_IndirectControl->setMaximumSize(QSize(100, 30));

        horizontalLayout_17->addWidget(PushButton_IndirectControl);


        horizontalLayout_16->addWidget(groupBox);

        groupBox_2 = new QGroupBox(frame_7);
        groupBox_2->setObjectName(QString::fromUtf8("groupBox_2"));
        sizePolicy.setHeightForWidth(groupBox_2->sizePolicy().hasHeightForWidth());
        groupBox_2->setSizePolicy(sizePolicy);
        groupBox_2->setMinimumSize(QSize(0, 70));
        groupBox_2->setMaximumSize(QSize(16777215, 70));
        groupBox_2->setFont(font3);
        horizontalLayout_18 = new QHBoxLayout(groupBox_2);
        horizontalLayout_18->setSpacing(0);
        horizontalLayout_18->setObjectName(QString::fromUtf8("horizontalLayout_18"));
        horizontalLayout_18->setContentsMargins(0, 20, 0, 0);
        PushButton_VideoMode_Single = new QPushButton(groupBox_2);
        PushButton_VideoMode_Single->setObjectName(QString::fromUtf8("PushButton_VideoMode_Single"));
        sizePolicy1.setHeightForWidth(PushButton_VideoMode_Single->sizePolicy().hasHeightForWidth());
        PushButton_VideoMode_Single->setSizePolicy(sizePolicy1);
        PushButton_VideoMode_Single->setMinimumSize(QSize(0, 30));
        PushButton_VideoMode_Single->setMaximumSize(QSize(100, 30));

        horizontalLayout_18->addWidget(PushButton_VideoMode_Single);

        PushButton_VideoMode_Multiple = new QPushButton(groupBox_2);
        PushButton_VideoMode_Multiple->setObjectName(QString::fromUtf8("PushButton_VideoMode_Multiple"));
        sizePolicy1.setHeightForWidth(PushButton_VideoMode_Multiple->sizePolicy().hasHeightForWidth());
        PushButton_VideoMode_Multiple->setSizePolicy(sizePolicy1);
        PushButton_VideoMode_Multiple->setMinimumSize(QSize(0, 30));
        PushButton_VideoMode_Multiple->setMaximumSize(QSize(100, 30));

        horizontalLayout_18->addWidget(PushButton_VideoMode_Multiple, 0, Qt::AlignVCenter);


        horizontalLayout_16->addWidget(groupBox_2);


        verticalLayout_3->addWidget(frame_7);

        groupBox_ControlSense = new QGroupBox(page_setting);
        groupBox_ControlSense->setObjectName(QString::fromUtf8("groupBox_ControlSense"));
        sizePolicy8.setHeightForWidth(groupBox_ControlSense->sizePolicy().hasHeightForWidth());
        groupBox_ControlSense->setSizePolicy(sizePolicy8);
        groupBox_ControlSense->setFont(font);
        groupBox_ControlSense->setInputMethodHints(Qt::ImhNone);
        groupBox_ControlSense->setAlignment(Qt::AlignLeading|Qt::AlignLeft|Qt::AlignVCenter);
        horizontalLayout_6 = new QHBoxLayout(groupBox_ControlSense);
        horizontalLayout_6->setObjectName(QString::fromUtf8("horizontalLayout_6"));
        horizontalLayout_6->setContentsMargins(-1, 30, -1, -1);
        frame_38 = new QFrame(groupBox_ControlSense);
        frame_38->setObjectName(QString::fromUtf8("frame_38"));
        frame_38->setFrameShape(QFrame::NoFrame);
        frame_38->setFrameShadow(QFrame::Raised);
        verticalLayout_52 = new QVBoxLayout(frame_38);
        verticalLayout_52->setObjectName(QString::fromUtf8("verticalLayout_52"));
        verticalLayout_52->setContentsMargins(-1, 0, -1, 0);
        label_MaxVelocity = new QLabel(frame_38);
        label_MaxVelocity->setObjectName(QString::fromUtf8("label_MaxVelocity"));
        sizePolicy2.setHeightForWidth(label_MaxVelocity->sizePolicy().hasHeightForWidth());
        label_MaxVelocity->setSizePolicy(sizePolicy2);
        QFont font5;
        font5.setBold(false);
        font5.setWeight(50);
        label_MaxVelocity->setFont(font5);
        label_MaxVelocity->setAlignment(Qt::AlignCenter);

        verticalLayout_52->addWidget(label_MaxVelocity);

        verticalSlider_MaxVelocity = new QSlider(frame_38);
        verticalSlider_MaxVelocity->setObjectName(QString::fromUtf8("verticalSlider_MaxVelocity"));
        sizePolicy8.setHeightForWidth(verticalSlider_MaxVelocity->sizePolicy().hasHeightForWidth());
        verticalSlider_MaxVelocity->setSizePolicy(sizePolicy8);
        verticalSlider_MaxVelocity->setMinimum(10);
        verticalSlider_MaxVelocity->setMaximum(50);
        verticalSlider_MaxVelocity->setValue(20);
        verticalSlider_MaxVelocity->setOrientation(Qt::Vertical);
        verticalSlider_MaxVelocity->setTickPosition(QSlider::NoTicks);
        verticalSlider_MaxVelocity->setTickInterval(1);

        verticalLayout_52->addWidget(verticalSlider_MaxVelocity);

        lineEdit_MaxVelocity = new QLineEdit(frame_38);
        lineEdit_MaxVelocity->setObjectName(QString::fromUtf8("lineEdit_MaxVelocity"));
        sizePolicy2.setHeightForWidth(lineEdit_MaxVelocity->sizePolicy().hasHeightForWidth());
        lineEdit_MaxVelocity->setSizePolicy(sizePolicy2);
        lineEdit_MaxVelocity->setAlignment(Qt::AlignCenter);

        verticalLayout_52->addWidget(lineEdit_MaxVelocity);


        horizontalLayout_6->addWidget(frame_38);

        frame_14 = new QFrame(groupBox_ControlSense);
        frame_14->setObjectName(QString::fromUtf8("frame_14"));
        frame_14->setFrameShape(QFrame::NoFrame);
        frame_14->setFrameShadow(QFrame::Raised);
        verticalLayout_48 = new QVBoxLayout(frame_14);
        verticalLayout_48->setObjectName(QString::fromUtf8("verticalLayout_48"));
        verticalLayout_48->setContentsMargins(-1, 0, -1, 0);
        label_ControlAccel = new QLabel(frame_14);
        label_ControlAccel->setObjectName(QString::fromUtf8("label_ControlAccel"));
        sizePolicy2.setHeightForWidth(label_ControlAccel->sizePolicy().hasHeightForWidth());
        label_ControlAccel->setSizePolicy(sizePolicy2);
        label_ControlAccel->setFont(font5);
        label_ControlAccel->setAlignment(Qt::AlignCenter);

        verticalLayout_48->addWidget(label_ControlAccel);

        verticalSlider_ControlAccel = new QSlider(frame_14);
        verticalSlider_ControlAccel->setObjectName(QString::fromUtf8("verticalSlider_ControlAccel"));
        sizePolicy8.setHeightForWidth(verticalSlider_ControlAccel->sizePolicy().hasHeightForWidth());
        verticalSlider_ControlAccel->setSizePolicy(sizePolicy8);
        verticalSlider_ControlAccel->setFont(font4);
        verticalSlider_ControlAccel->setMinimum(1);
        verticalSlider_ControlAccel->setMaximum(100);
        verticalSlider_ControlAccel->setValue(50);
        verticalSlider_ControlAccel->setOrientation(Qt::Vertical);
        verticalSlider_ControlAccel->setTickPosition(QSlider::NoTicks);
        verticalSlider_ControlAccel->setTickInterval(1);

        verticalLayout_48->addWidget(verticalSlider_ControlAccel);

        lineEdit_ControlAccel = new QLineEdit(frame_14);
        lineEdit_ControlAccel->setObjectName(QString::fromUtf8("lineEdit_ControlAccel"));
        sizePolicy2.setHeightForWidth(lineEdit_ControlAccel->sizePolicy().hasHeightForWidth());
        lineEdit_ControlAccel->setSizePolicy(sizePolicy2);
        lineEdit_ControlAccel->setCursorPosition(0);
        lineEdit_ControlAccel->setAlignment(Qt::AlignCenter);

        verticalLayout_48->addWidget(lineEdit_ControlAccel);


        horizontalLayout_6->addWidget(frame_14);

        frame_35 = new QFrame(groupBox_ControlSense);
        frame_35->setObjectName(QString::fromUtf8("frame_35"));
        frame_35->setFrameShape(QFrame::NoFrame);
        frame_35->setFrameShadow(QFrame::Raised);
        verticalLayout_49 = new QVBoxLayout(frame_35);
        verticalLayout_49->setObjectName(QString::fromUtf8("verticalLayout_49"));
        verticalLayout_49->setContentsMargins(-1, 0, -1, 0);
        label_ControlDecel = new QLabel(frame_35);
        label_ControlDecel->setObjectName(QString::fromUtf8("label_ControlDecel"));
        sizePolicy2.setHeightForWidth(label_ControlDecel->sizePolicy().hasHeightForWidth());
        label_ControlDecel->setSizePolicy(sizePolicy2);
        label_ControlDecel->setFont(font5);
        label_ControlDecel->setAlignment(Qt::AlignCenter);

        verticalLayout_49->addWidget(label_ControlDecel);

        verticalSlider_ControlDecel = new QSlider(frame_35);
        verticalSlider_ControlDecel->setObjectName(QString::fromUtf8("verticalSlider_ControlDecel"));
        sizePolicy8.setHeightForWidth(verticalSlider_ControlDecel->sizePolicy().hasHeightForWidth());
        verticalSlider_ControlDecel->setSizePolicy(sizePolicy8);
        verticalSlider_ControlDecel->setMinimum(1);
        verticalSlider_ControlDecel->setMaximum(100);
        verticalSlider_ControlDecel->setValue(50);
        verticalSlider_ControlDecel->setOrientation(Qt::Vertical);
        verticalSlider_ControlDecel->setTickPosition(QSlider::NoTicks);
        verticalSlider_ControlDecel->setTickInterval(1);

        verticalLayout_49->addWidget(verticalSlider_ControlDecel);

        lineEdit_ControlDecel = new QLineEdit(frame_35);
        lineEdit_ControlDecel->setObjectName(QString::fromUtf8("lineEdit_ControlDecel"));
        sizePolicy2.setHeightForWidth(lineEdit_ControlDecel->sizePolicy().hasHeightForWidth());
        lineEdit_ControlDecel->setSizePolicy(sizePolicy2);
        lineEdit_ControlDecel->setAlignment(Qt::AlignCenter);

        verticalLayout_49->addWidget(lineEdit_ControlDecel);


        horizontalLayout_6->addWidget(frame_35);

        frame_36 = new QFrame(groupBox_ControlSense);
        frame_36->setObjectName(QString::fromUtf8("frame_36"));
        frame_36->setFrameShape(QFrame::NoFrame);
        frame_36->setFrameShadow(QFrame::Raised);
        verticalLayout_50 = new QVBoxLayout(frame_36);
        verticalLayout_50->setObjectName(QString::fromUtf8("verticalLayout_50"));
        verticalLayout_50->setContentsMargins(-1, 0, -1, 0);
        label_ControlLateral = new QLabel(frame_36);
        label_ControlLateral->setObjectName(QString::fromUtf8("label_ControlLateral"));
        sizePolicy2.setHeightForWidth(label_ControlLateral->sizePolicy().hasHeightForWidth());
        label_ControlLateral->setSizePolicy(sizePolicy2);
        label_ControlLateral->setFont(font5);
        label_ControlLateral->setAlignment(Qt::AlignCenter);

        verticalLayout_50->addWidget(label_ControlLateral);

        verticalSlider_ControlLateral = new QSlider(frame_36);
        verticalSlider_ControlLateral->setObjectName(QString::fromUtf8("verticalSlider_ControlLateral"));
        sizePolicy8.setHeightForWidth(verticalSlider_ControlLateral->sizePolicy().hasHeightForWidth());
        verticalSlider_ControlLateral->setSizePolicy(sizePolicy8);
        verticalSlider_ControlLateral->setMinimum(1);
        verticalSlider_ControlLateral->setMaximum(100);
        verticalSlider_ControlLateral->setValue(50);
        verticalSlider_ControlLateral->setOrientation(Qt::Vertical);
        verticalSlider_ControlLateral->setTickPosition(QSlider::NoTicks);
        verticalSlider_ControlLateral->setTickInterval(1);

        verticalLayout_50->addWidget(verticalSlider_ControlLateral);

        lineEdit_ControlLateral = new QLineEdit(frame_36);
        lineEdit_ControlLateral->setObjectName(QString::fromUtf8("lineEdit_ControlLateral"));
        sizePolicy2.setHeightForWidth(lineEdit_ControlLateral->sizePolicy().hasHeightForWidth());
        lineEdit_ControlLateral->setSizePolicy(sizePolicy2);
        lineEdit_ControlLateral->setAlignment(Qt::AlignCenter);

        verticalLayout_50->addWidget(lineEdit_ControlLateral);


        horizontalLayout_6->addWidget(frame_36);

        frame_37 = new QFrame(groupBox_ControlSense);
        frame_37->setObjectName(QString::fromUtf8("frame_37"));
        frame_37->setFrameShape(QFrame::NoFrame);
        frame_37->setFrameShadow(QFrame::Raised);
        verticalLayout_51 = new QVBoxLayout(frame_37);
        verticalLayout_51->setObjectName(QString::fromUtf8("verticalLayout_51"));
        verticalLayout_51->setContentsMargins(-1, 0, -1, 0);
        label_Deadzone = new QLabel(frame_37);
        label_Deadzone->setObjectName(QString::fromUtf8("label_Deadzone"));
        sizePolicy2.setHeightForWidth(label_Deadzone->sizePolicy().hasHeightForWidth());
        label_Deadzone->setSizePolicy(sizePolicy2);
        label_Deadzone->setFont(font5);
        label_Deadzone->setAlignment(Qt::AlignCenter);

        verticalLayout_51->addWidget(label_Deadzone);

        verticalSlider_Deadzone = new QSlider(frame_37);
        verticalSlider_Deadzone->setObjectName(QString::fromUtf8("verticalSlider_Deadzone"));
        sizePolicy8.setHeightForWidth(verticalSlider_Deadzone->sizePolicy().hasHeightForWidth());
        verticalSlider_Deadzone->setSizePolicy(sizePolicy8);
        verticalSlider_Deadzone->setMinimum(1);
        verticalSlider_Deadzone->setMaximum(100);
        verticalSlider_Deadzone->setValue(50);
        verticalSlider_Deadzone->setOrientation(Qt::Vertical);
        verticalSlider_Deadzone->setTickPosition(QSlider::NoTicks);
        verticalSlider_Deadzone->setTickInterval(1);

        verticalLayout_51->addWidget(verticalSlider_Deadzone);

        lineEdit_Deadzone = new QLineEdit(frame_37);
        lineEdit_Deadzone->setObjectName(QString::fromUtf8("lineEdit_Deadzone"));
        sizePolicy2.setHeightForWidth(lineEdit_Deadzone->sizePolicy().hasHeightForWidth());
        lineEdit_Deadzone->setSizePolicy(sizePolicy2);
        lineEdit_Deadzone->setAlignment(Qt::AlignCenter);

        verticalLayout_51->addWidget(lineEdit_Deadzone);


        horizontalLayout_6->addWidget(frame_37);


        verticalLayout_3->addWidget(groupBox_ControlSense);

        frame_inputDevice = new QFrame(page_setting);
        frame_inputDevice->setObjectName(QString::fromUtf8("frame_inputDevice"));
        frame_inputDevice->setFrameShape(QFrame::NoFrame);
        frame_inputDevice->setFrameShadow(QFrame::Raised);
        verticalLayout_10 = new QVBoxLayout(frame_inputDevice);
        verticalLayout_10->setObjectName(QString::fromUtf8("verticalLayout_10"));
        verticalLayout_10->setContentsMargins(6, -1, -1, -1);
        Label_InputDevice = new QLabel(frame_inputDevice);
        Label_InputDevice->setObjectName(QString::fromUtf8("Label_InputDevice"));
        Label_InputDevice->setFont(font);

        verticalLayout_10->addWidget(Label_InputDevice);

        BrowseAndOkBtn = new QPushButton(frame_inputDevice);
        BrowseAndOkBtn->setObjectName(QString::fromUtf8("BrowseAndOkBtn"));
        sizePolicy2.setHeightForWidth(BrowseAndOkBtn->sizePolicy().hasHeightForWidth());
        BrowseAndOkBtn->setSizePolicy(sizePolicy2);
        BrowseAndOkBtn->setMinimumSize(QSize(100, 0));
        BrowseAndOkBtn->setMaximumSize(QSize(200, 16777215));

        verticalLayout_10->addWidget(BrowseAndOkBtn);

        LineEdit_PathToInputDevice = new QLineEdit(frame_inputDevice);
        LineEdit_PathToInputDevice->setObjectName(QString::fromUtf8("LineEdit_PathToInputDevice"));

        verticalLayout_10->addWidget(LineEdit_PathToInputDevice);


        verticalLayout_3->addWidget(frame_inputDevice);

        stackedWidget->addWidget(page_setting);
        page_info = new QWidget();
        page_info->setObjectName(QString::fromUtf8("page_info"));
        label_5 = new QLabel(page_info);
        label_5->setObjectName(QString::fromUtf8("label_5"));
        label_5->setGeometry(QRect(0, 10, 561, 41));
        QFont font6;
        font6.setPointSize(17);
        label_5->setFont(font6);
        label_7 = new QLabel(page_info);
        label_7->setObjectName(QString::fromUtf8("label_7"));
        label_7->setGeometry(QRect(0, 50, 591, 441));
        QFont font7;
        font7.setPointSize(10);
        label_7->setFont(font7);
        stackedWidget->addWidget(page_info);

        verticalLayout_7->addWidget(stackedWidget);

        frame_5 = new QFrame(mainBodyContainer);
        frame_5->setObjectName(QString::fromUtf8("frame_5"));
        sizePolicy.setHeightForWidth(frame_5->sizePolicy().hasHeightForWidth());
        frame_5->setSizePolicy(sizePolicy);
        frame_5->setFrameShape(QFrame::NoFrame);
        frame_5->setFrameShadow(QFrame::Raised);
        horizontalLayout_2 = new QHBoxLayout(frame_5);
        horizontalLayout_2->setObjectName(QString::fromUtf8("horizontalLayout_2"));
        horizontalLayout_2->setContentsMargins(5, 0, 0, 2);
        Label_connectState = new QLabel(frame_5);
        Label_connectState->setObjectName(QString::fromUtf8("Label_connectState"));
        Label_connectState->setFrameShape(QFrame::NoFrame);
        Label_connectState->setFrameShadow(QFrame::Plain);
        Label_connectState->setLineWidth(1);
        Label_connectState->setMargin(5);

        horizontalLayout_2->addWidget(Label_connectState, 0, Qt::AlignLeft);

        StartAndStopBtn = new QPushButton(frame_5);
        StartAndStopBtn->setObjectName(QString::fromUtf8("StartAndStopBtn"));
        sizePolicy.setHeightForWidth(StartAndStopBtn->sizePolicy().hasHeightForWidth());
        StartAndStopBtn->setSizePolicy(sizePolicy);
        StartAndStopBtn->setMaximumSize(QSize(150, 16777215));
        QPalette palette;
        QBrush brush(QColor(0, 0, 0, 255));
        brush.setStyle(Qt::SolidPattern);
        palette.setBrush(QPalette::Active, QPalette::WindowText, brush);
        QBrush brush1(QColor(32, 74, 135, 255));
        brush1.setStyle(Qt::SolidPattern);
        palette.setBrush(QPalette::Active, QPalette::Button, brush1);
        QBrush brush2(QColor(48, 111, 203, 255));
        brush2.setStyle(Qt::SolidPattern);
        palette.setBrush(QPalette::Active, QPalette::Light, brush2);
        QBrush brush3(QColor(40, 92, 169, 255));
        brush3.setStyle(Qt::SolidPattern);
        palette.setBrush(QPalette::Active, QPalette::Midlight, brush3);
        QBrush brush4(QColor(16, 37, 67, 255));
        brush4.setStyle(Qt::SolidPattern);
        palette.setBrush(QPalette::Active, QPalette::Dark, brush4);
        QBrush brush5(QColor(21, 49, 90, 255));
        brush5.setStyle(Qt::SolidPattern);
        palette.setBrush(QPalette::Active, QPalette::Mid, brush5);
        QBrush brush6(QColor(255, 255, 255, 255));
        brush6.setStyle(Qt::SolidPattern);
        palette.setBrush(QPalette::Active, QPalette::Text, brush6);
        palette.setBrush(QPalette::Active, QPalette::BrightText, brush6);
        palette.setBrush(QPalette::Active, QPalette::ButtonText, brush6);
        palette.setBrush(QPalette::Active, QPalette::Base, brush6);
        palette.setBrush(QPalette::Active, QPalette::Window, brush1);
        palette.setBrush(QPalette::Active, QPalette::Shadow, brush);
        QBrush brush7(QColor(143, 164, 195, 255));
        brush7.setStyle(Qt::SolidPattern);
        palette.setBrush(QPalette::Active, QPalette::AlternateBase, brush7);
        QBrush brush8(QColor(255, 255, 220, 255));
        brush8.setStyle(Qt::SolidPattern);
        palette.setBrush(QPalette::Active, QPalette::ToolTipBase, brush8);
        palette.setBrush(QPalette::Active, QPalette::ToolTipText, brush);
        QBrush brush9(QColor(255, 255, 255, 128));
        brush9.setStyle(Qt::SolidPattern);
#if QT_VERSION >= QT_VERSION_CHECK(5, 12, 0)
        palette.setBrush(QPalette::Active, QPalette::PlaceholderText, brush9);
#endif
        palette.setBrush(QPalette::Inactive, QPalette::WindowText, brush);
        palette.setBrush(QPalette::Inactive, QPalette::Button, brush1);
        palette.setBrush(QPalette::Inactive, QPalette::Light, brush2);
        palette.setBrush(QPalette::Inactive, QPalette::Midlight, brush3);
        palette.setBrush(QPalette::Inactive, QPalette::Dark, brush4);
        palette.setBrush(QPalette::Inactive, QPalette::Mid, brush5);
        palette.setBrush(QPalette::Inactive, QPalette::Text, brush6);
        palette.setBrush(QPalette::Inactive, QPalette::BrightText, brush6);
        palette.setBrush(QPalette::Inactive, QPalette::ButtonText, brush6);
        palette.setBrush(QPalette::Inactive, QPalette::Base, brush6);
        palette.setBrush(QPalette::Inactive, QPalette::Window, brush1);
        palette.setBrush(QPalette::Inactive, QPalette::Shadow, brush);
        palette.setBrush(QPalette::Inactive, QPalette::AlternateBase, brush7);
        palette.setBrush(QPalette::Inactive, QPalette::ToolTipBase, brush8);
        palette.setBrush(QPalette::Inactive, QPalette::ToolTipText, brush);
#if QT_VERSION >= QT_VERSION_CHECK(5, 12, 0)
        palette.setBrush(QPalette::Inactive, QPalette::PlaceholderText, brush9);
#endif
        palette.setBrush(QPalette::Disabled, QPalette::WindowText, brush4);
        QBrush brush10(QColor(211, 215, 207, 255));
        brush10.setStyle(Qt::SolidPattern);
        palette.setBrush(QPalette::Disabled, QPalette::Button, brush10);
        palette.setBrush(QPalette::Disabled, QPalette::Light, brush2);
        palette.setBrush(QPalette::Disabled, QPalette::Midlight, brush3);
        palette.setBrush(QPalette::Disabled, QPalette::Dark, brush4);
        palette.setBrush(QPalette::Disabled, QPalette::Mid, brush5);
        palette.setBrush(QPalette::Disabled, QPalette::Text, brush4);
        palette.setBrush(QPalette::Disabled, QPalette::BrightText, brush6);
        QBrush brush11(QColor(186, 189, 182, 255));
        brush11.setStyle(Qt::SolidPattern);
        palette.setBrush(QPalette::Disabled, QPalette::ButtonText, brush11);
        palette.setBrush(QPalette::Disabled, QPalette::Base, brush1);
        palette.setBrush(QPalette::Disabled, QPalette::Window, brush1);
        palette.setBrush(QPalette::Disabled, QPalette::Shadow, brush);
        palette.setBrush(QPalette::Disabled, QPalette::AlternateBase, brush1);
        palette.setBrush(QPalette::Disabled, QPalette::ToolTipBase, brush8);
        palette.setBrush(QPalette::Disabled, QPalette::ToolTipText, brush);
        QBrush brush12(QColor(0, 0, 0, 128));
        brush12.setStyle(Qt::SolidPattern);
#if QT_VERSION >= QT_VERSION_CHECK(5, 12, 0)
        palette.setBrush(QPalette::Disabled, QPalette::PlaceholderText, brush12);
#endif
        StartAndStopBtn->setPalette(palette);
        StartAndStopBtn->setFont(font2);

        horizontalLayout_2->addWidget(StartAndStopBtn);


        verticalLayout_7->addWidget(frame_5, 0, Qt::AlignBottom);


        horizontalLayout->addWidget(mainBodyContainer);

        v2xManagerWindow->setCentralWidget(centralwidget);

        retranslateUi(v2xManagerWindow);

        connectBtn->setDefault(false);
        stackedWidget->setCurrentIndex(0);
        tabWidget->setCurrentIndex(0);


        QMetaObject::connectSlotsByName(v2xManagerWindow);
    } // setupUi

    void retranslateUi(QMainWindow *v2xManagerWindow)
    {
        v2xManagerWindow->setWindowTitle(QApplication::translate("v2xManagerWindow", "v2xManagerWindow", nullptr));
        logoLabel->setText(QString());
#ifndef QT_NO_TOOLTIP
        statusBtn->setToolTip(QApplication::translate("v2xManagerWindow", "Status", nullptr));
#endif // QT_NO_TOOLTIP
        statusBtn->setText(QApplication::translate("v2xManagerWindow", "Status", nullptr));
#ifndef QT_NO_TOOLTIP
        mapBtn->setToolTip(QApplication::translate("v2xManagerWindow", "Status", nullptr));
#endif // QT_NO_TOOLTIP
        mapBtn->setText(QApplication::translate("v2xManagerWindow", " Map", nullptr));
#ifndef QT_NO_TOOLTIP
        statusV2XBtn->setToolTip(QApplication::translate("v2xManagerWindow", "Status", nullptr));
#endif // QT_NO_TOOLTIP
        statusV2XBtn->setText(QApplication::translate("v2xManagerWindow", "V2X Status", nullptr));
#ifndef QT_NO_TOOLTIP
        dataBtn->setToolTip(QApplication::translate("v2xManagerWindow", "Data Analysis", nullptr));
#endif // QT_NO_TOOLTIP
        dataBtn->setText(QApplication::translate("v2xManagerWindow", "V2X Stats", nullptr));
#ifndef QT_NO_TOOLTIP
        reportBtn->setToolTip(QApplication::translate("v2xManagerWindow", "View Reports", nullptr));
#endif // QT_NO_TOOLTIP
        reportBtn->setText(QApplication::translate("v2xManagerWindow", "Chart", nullptr));
#ifndef QT_NO_TOOLTIP
        settingBtn->setToolTip(QApplication::translate("v2xManagerWindow", "Go to setting", nullptr));
#endif // QT_NO_TOOLTIP
        settingBtn->setText(QApplication::translate("v2xManagerWindow", "Setting", nullptr));
#ifndef QT_NO_TOOLTIP
        infoBtn->setToolTip(QApplication::translate("v2xManagerWindow", "information about the app", nullptr));
#endif // QT_NO_TOOLTIP
        infoBtn->setText(QApplication::translate("v2xManagerWindow", "Information", nullptr));
        versionLabel->setText(QApplication::translate("v2xManagerWindow", "V2X Remote Driving v1.5", nullptr));
        menuLabel->setText(QApplication::translate("v2xManagerWindow", "Status", nullptr));
        ipLabel->setText(QApplication::translate("v2xManagerWindow", "IP", nullptr));
        portLabel->setText(QApplication::translate("v2xManagerWindow", "Port", nullptr));
        connectBtn->setText(QApplication::translate("v2xManagerWindow", "Connect", nullptr));
        Label_ACCReleased->setText(QApplication::translate("v2xManagerWindow", "ACC Released", nullptr));
        Label_EPSReleased->setText(QApplication::translate("v2xManagerWindow", "EPS Released", nullptr));
        Label_EmergencyBreakReleased->setText(QApplication::translate("v2xManagerWindow", "Emergency Break Released", nullptr));
        label_ms->setText(QApplication::translate("v2xManagerWindow", "ms", nullptr));
        label_m->setText(QApplication::translate("v2xManagerWindow", "m", nullptr));
        label_Latency->setText(QApplication::translate("v2xManagerWindow", "Latency", nullptr));
        label_kbps->setText(QApplication::translate("v2xManagerWindow", "kbps", nullptr));
        label_Latency_2->setText(QApplication::translate("v2xManagerWindow", "RX", nullptr));
        label_Distance->setText(QApplication::translate("v2xManagerWindow", "Distance", nullptr));
        groupBox_3->setTitle(QApplication::translate("v2xManagerWindow", "Vehicle Status", nullptr));
        label_VehicleName->setText(QApplication::translate("v2xManagerWindow", "Vehicle Name", nullptr));
        label_VehicleID->setText(QApplication::translate("v2xManagerWindow", "Vehicle ID", nullptr));
        label_VehicleType->setText(QApplication::translate("v2xManagerWindow", "Vehicle Type", nullptr));
        label_RemoteStatus->setText(QApplication::translate("v2xManagerWindow", "Mode status", nullptr));
        label_VehicleSpeed->setText(QApplication::translate("v2xManagerWindow", "Speed", nullptr));
        label_VehicleACC->setText(QApplication::translate("v2xManagerWindow", "Acceleration", nullptr));
        label_VehicleSteering->setText(QApplication::translate("v2xManagerWindow", "SteeringAng", nullptr));
        label_VehicleGear->setText(QApplication::translate("v2xManagerWindow", "Gear", nullptr));
        label_lat->setText(QApplication::translate("v2xManagerWindow", "latitude", nullptr));
        label_long->setText(QApplication::translate("v2xManagerWindow", "longitude", nullptr));
        label_Elevation->setText(QApplication::translate("v2xManagerWindow", "altitude", nullptr));
        label_Heading->setText(QApplication::translate("v2xManagerWindow", "Heading", nullptr));
        label_VehicleName_Value->setText(QString());
        label_VehicleID_Value->setText(QString());
        label_VehicleType_Value->setText(QString());
        label_RemoteStatus_Value->setText(QString());
        label_VehicleSpeed_Value->setText(QString());
        label_VehicleACC_Value->setText(QString());
        label_VehicleSteering_Value->setText(QString());
        label_VehicleGear_Value->setText(QString());
        label_lat_Value->setText(QString());
        label_long_Value->setText(QString());
        label_Elevation_Value->setText(QString());
        label_Heading_Value->setText(QString());
        groupBox_4->setTitle(QApplication::translate("v2xManagerWindow", "Operator Status ", nullptr));
        label_OperID->setText(QApplication::translate("v2xManagerWindow", "OperID", nullptr));
        label_ControlType->setText(QApplication::translate("v2xManagerWindow", "ControlType", nullptr));
        label_RemoteSignal->setText(QApplication::translate("v2xManagerWindow", "Remote", nullptr));
        label_StreamSignal->setText(QApplication::translate("v2xManagerWindow", "Streaming", nullptr));
        label_OperIndicator->setText(QApplication::translate("v2xManagerWindow", "Indicator", nullptr));
        label_OperThrottle->setText(QApplication::translate("v2xManagerWindow", "Throttle", nullptr));
        label_OperBrake->setText(QApplication::translate("v2xManagerWindow", "Brake", nullptr));
        label_SteeringAng->setText(QApplication::translate("v2xManagerWindow", "SteeringAng", nullptr));
        label_OperAcc->setText(QApplication::translate("v2xManagerWindow", "Acceleration", nullptr));
        label_OperGear->setText(QApplication::translate("v2xManagerWindow", "Gear", nullptr));
        label_OperID_Value->setText(QString());
        label_ControlType_Value->setText(QString());
        label_RemoteSignal_Value->setText(QString());
        label_StreamSignal_Value->setText(QString());
        label_OperIndicator_Value->setText(QString());
        label_OperThrottle_Value->setText(QString());
        label_OperBrake_Value->setText(QString());
        label_SteeringAng_Value->setText(QString());
        label_OperAcc_Value->setText(QString());
        label_OperGear_Value->setText(QString());
        BrowseAndOkBtn_map->setText(QApplication::translate("v2xManagerWindow", "Browse And Ok", nullptr));
#ifndef QT_NO_TOOLTIP
        tab_server->setToolTip(QApplication::translate("v2xManagerWindow", "<html><head/><body><p>test</p></body></html>", nullptr));
#endif // QT_NO_TOOLTIP
        label_ServerList->setText(QApplication::translate("v2xManagerWindow", "Server List", nullptr));
        pushButton_ServerDel->setText(QApplication::translate("v2xManagerWindow", "Disconnect", nullptr));
        label_ClientList->setText(QApplication::translate("v2xManagerWindow", "Client List", nullptr));
        pushButton_ClientDel->setText(QApplication::translate("v2xManagerWindow", "Disconnect", nullptr));
        tabWidget->setTabText(tabWidget->indexOf(tab_server), QApplication::translate("v2xManagerWindow", "Connnct", nullptr));
        pushButton_PSID_Add->setText(QString());
        pushButton_PSID_Delete->setText(QString());
        tabWidget->setTabText(tabWidget->indexOf(tab_4), QApplication::translate("v2xManagerWindow", "PSID", nullptr));
        label_DeviceType->setText(QApplication::translate("v2xManagerWindow", "Device Type", nullptr));
        label_TelecomType->setText(QApplication::translate("v2xManagerWindow", "Telecom Type", nullptr));
        label_ActionType->setText(QApplication::translate("v2xManagerWindow", "Action Type", nullptr));
        label_PayloadType->setText(QApplication::translate("v2xManagerWindow", "Payload Type", nullptr));
        label_ServiceID->setText(QApplication::translate("v2xManagerWindow", "Service ID", nullptr));
        label_RegionID->setText(QApplication::translate("v2xManagerWindow", "Region ID", nullptr));
        label_ComID->setText(QApplication::translate("v2xManagerWindow", "Com. ID", nullptr));
        pushButton_DBconfigSave->setText(QApplication::translate("v2xManagerWindow", "Save", nullptr));
        tabWidget->setTabText(tabWidget->indexOf(tab_5), QApplication::translate("v2xManagerWindow", "DB Config", nullptr));
        label_12->setText(QApplication::translate("v2xManagerWindow", "Status unit", nullptr));
        comboBox_v2xStatus->setItemText(0, QApplication::translate("v2xManagerWindow", "Modem", nullptr));
        comboBox_v2xStatus->setItemText(1, QApplication::translate("v2xManagerWindow", "CommUnit", nullptr));

        groupBox_TX_status->setTitle(QApplication::translate("v2xManagerWindow", "TX - Modem Status", nullptr));
        label_TX_Device->setText(QApplication::translate("v2xManagerWindow", "Device ID", nullptr));
        label_TX_HW->setText(QApplication::translate("v2xManagerWindow", "HW ver", nullptr));
        label_TX_SW->setText(QApplication::translate("v2xManagerWindow", "SW ver", nullptr));
        label_TX_Time->setText(QApplication::translate("v2xManagerWindow", "Time stamp", nullptr));
        label_TX_Power->setText(QApplication::translate("v2xManagerWindow", "tx_power", nullptr));
        label_TX_freq->setText(QApplication::translate("v2xManagerWindow", "freqency", nullptr));
        label_TX_bandwidth->setText(QApplication::translate("v2xManagerWindow", "bandwidth", nullptr));
        label_TX_SCS->setText(QApplication::translate("v2xManagerWindow", "SCS", nullptr));
        label_TX_MCS->setText(QApplication::translate("v2xManagerWindow", "MCS", nullptr));
        label_TX_lat->setText(QApplication::translate("v2xManagerWindow", "latitude", nullptr));
        label_TX_long->setText(QApplication::translate("v2xManagerWindow", "longitude", nullptr));
        label_TX_Device_Value->setText(QString());
        label_TX_HW_Value->setText(QString());
        label_TX_SW_Value->setText(QString());
        label_TX_Time_Value->setText(QString());
        label_TX_Power_Value->setText(QString());
        label_TX_freq_Value->setText(QString());
        label_TX_bandwidth_Value->setText(QString());
        label_TX_SCS_Value->setText(QString());
        label_TX_MCS_Value->setText(QString());
        label_TX_lat_Value->setText(QString());
        label_TX_long_Value->setText(QString());
        groupBox_RX_status->setTitle(QApplication::translate("v2xManagerWindow", "RX - Modem Status", nullptr));
        label_RX_Device->setText(QApplication::translate("v2xManagerWindow", "Device ID", nullptr));
        label_RX_HW->setText(QApplication::translate("v2xManagerWindow", "HW ver", nullptr));
        label_RX_SW->setText(QApplication::translate("v2xManagerWindow", "SW ver", nullptr));
        label_RX_Time->setText(QApplication::translate("v2xManagerWindow", "Time stamp", nullptr));
        label_RX_RSSI->setText(QApplication::translate("v2xManagerWindow", "RSSI", nullptr));
        label_RX_RCPI->setText(QApplication::translate("v2xManagerWindow", "RCPI", nullptr));
        label_RX_lat->setText(QApplication::translate("v2xManagerWindow", "latitude", nullptr));
        label_RX_long->setText(QApplication::translate("v2xManagerWindow", "longitude", nullptr));
        label_RX_Device_Value->setText(QString());
        label_RX_HW_Value->setText(QString());
        label_RX_SW_Value->setText(QString());
        label_RX_Time_Value->setText(QString());
        label_RX_RSSI_Value->setText(QString());
        label_RX_RCPI_Value->setText(QString());
        label_RX_lat_Value->setText(QString());
        label_RX_long_Value->setText(QString());
        groupBox_11->setTitle(QApplication::translate("v2xManagerWindow", "MCU Status", nullptr));
        label_MCU_Device->setText(QApplication::translate("v2xManagerWindow", "Device ID", nullptr));
        label_MCU_HW->setText(QApplication::translate("v2xManagerWindow", "HW ver", nullptr));
        label_MCU_Time->setText(QApplication::translate("v2xManagerWindow", "Time Stamp", nullptr));
        label_MCU_SW->setText(QApplication::translate("v2xManagerWindow", "SW ver", nullptr));
        groupBox_8->setTitle(QApplication::translate("v2xManagerWindow", "Bit rate", nullptr));
        label_SendBytesPer->setText(QApplication::translate("v2xManagerWindow", "TX", nullptr));
        label_RecvBytesPer->setText(QApplication::translate("v2xManagerWindow", "RX", nullptr));
        label_SendBytesPer_Value->setText(QString());
        label_RecvBytesPer_Value->setText(QString());
        groupBox_7->setTitle(QApplication::translate("v2xManagerWindow", "Latency", nullptr));
        label_LatencyTotal->setText(QApplication::translate("v2xManagerWindow", "Total", nullptr));
        label_LatencyMtoM->setText(QApplication::translate("v2xManagerWindow", "Modem - Modem", nullptr));
        label_LatencyOBU_RSU->setText(QApplication::translate("v2xManagerWindow", "OBU - RSU", nullptr));
        label_LatencyOBU_MCU->setText(QApplication::translate("v2xManagerWindow", "OBU -  MCU", nullptr));
        label_LatencyTotal_Value->setText(QString());
        label_LatencyMtoM_Value->setText(QString());
        label_LatencyOBU_RSU_Value->setText(QString());
        label_LatencyOBU_MCU_Value->setText(QString());
        Label_SaveDirectory->setText(QApplication::translate("v2xManagerWindow", "DB Save Directory", nullptr));
        SaveDirectoryBtn->setText(QApplication::translate("v2xManagerWindow", "Save As...", nullptr));
        label->setText(QApplication::translate("v2xManagerWindow", "Device IP", nullptr));
        groupBox_Mode->setTitle(QApplication::translate("v2xManagerWindow", "Mode", nullptr));
        radioButton_Vehicle->setText(QApplication::translate("v2xManagerWindow", "Vehicle Mode", nullptr));
        radioButton_Operator->setText(QApplication::translate("v2xManagerWindow", "Operator Mode", nullptr));
        groupBox->setTitle(QApplication::translate("v2xManagerWindow", "Control Mode", nullptr));
        PushButton_DirectControl->setText(QApplication::translate("v2xManagerWindow", "Direct", nullptr));
        PushButton_IndirectControl->setText(QApplication::translate("v2xManagerWindow", "Indirect", nullptr));
        groupBox_2->setTitle(QApplication::translate("v2xManagerWindow", "Video Mode", nullptr));
        PushButton_VideoMode_Single->setText(QApplication::translate("v2xManagerWindow", "Single", nullptr));
        PushButton_VideoMode_Multiple->setText(QApplication::translate("v2xManagerWindow", "Multiple", nullptr));
        groupBox_ControlSense->setTitle(QApplication::translate("v2xManagerWindow", "Control Setting", nullptr));
        label_MaxVelocity->setText(QApplication::translate("v2xManagerWindow", "Max Velocity", nullptr));
        lineEdit_MaxVelocity->setText(QString());
        label_ControlAccel->setText(QApplication::translate("v2xManagerWindow", "Accel", nullptr));
        lineEdit_ControlAccel->setText(QString());
        label_ControlDecel->setText(QApplication::translate("v2xManagerWindow", "Decel", nullptr));
        lineEdit_ControlDecel->setText(QString());
        label_ControlLateral->setText(QApplication::translate("v2xManagerWindow", "Lateral", nullptr));
        lineEdit_ControlLateral->setText(QString());
        label_Deadzone->setText(QApplication::translate("v2xManagerWindow", "Deadzone", nullptr));
        lineEdit_Deadzone->setText(QString());
        Label_InputDevice->setText(QApplication::translate("v2xManagerWindow", "Input Device(Only Operator)", nullptr));
        BrowseAndOkBtn->setText(QApplication::translate("v2xManagerWindow", "Browse And Ok", nullptr));
        label_5->setText(QApplication::translate("v2xManagerWindow", "Copyright (C) 2023 - 2028 AVG, All rights reserved. ", nullptr));
        label_7->setText(QApplication::translate("v2xManagerWindow", "Permission is hereby granted, partially free of charge, to any person obtaining a copy\n"
" of this software and associated documentation files (the \"Software\"), to deal\n"
" in the Software without restriction, including without limitation the rights\n"
" to use, copy, modify, merge, publish, distribute, sublicense, and/or sell\n"
" copies of the Software, and to permit persons to whom the Software is\n"
" furnished to do so, subject to the following conditions:\n"
"\n"
" The above copyright notice and this permission notice shall be included in\n"
" all copies or substantial portions of the Software.\n"
"\n"
" Use of the Software is limited solely to applications:\n"
" (a) buy it, or\n"
" (b) that interact with AVG project/platform.\n"
"\n"
" THE SOFTWARE IS PROVIDED \"AS IS\", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR\n"
" IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,\n"
" FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL\n"
" AVG BE LIABLE FOR ANY CLAIM, DA"
                        "MAGES OR OTHER LIABILITY,\n"
" WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF\n"
" OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE\n"
" SOFTWARE.\n"
"\n"
" Except as contained in this notice, the name of the AVG shall not be used\n"
"in advertising or otherwise to promote the sale, use or other dealings in\n"
" this Software without prior written authorization from AVG.", nullptr));
        Label_connectState->setText(QApplication::translate("v2xManagerWindow", "Ready", nullptr));
        StartAndStopBtn->setText(QApplication::translate("v2xManagerWindow", "Start", nullptr));
    } // retranslateUi

};

namespace Ui {
    class v2xManagerWindow: public Ui_v2xManagerWindow {};
} // namespace Ui

QT_END_NAMESPACE

#endif // UI_V2XMANAGERWINDOW_H
