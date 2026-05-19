/****************************************************************************
** Meta object code from reading C++ file 'v2xManagerWindow.h'
**
** Created by: The Qt Meta Object Compiler version 67 (Qt 5.12.8)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../../../../../src/tod_operator/tod_manager/include/tod_manager/v2xManagerWindow.h"
#include <QtCore/qbytearray.h>
#include <QtCore/qmetatype.h>
#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'v2xManagerWindow.h' doesn't include <QObject>."
#elif Q_MOC_OUTPUT_REVISION != 67
#error "This file was generated using the moc from 5.12.8. It"
#error "cannot be used with the include files from this version of Qt."
#error "(The moc has changed too much.)"
#endif

QT_BEGIN_MOC_NAMESPACE
QT_WARNING_PUSH
QT_WARNING_DISABLE_DEPRECATED
struct qt_meta_stringdata_v2xManagerWindow_t {
    QByteArrayData data[95];
    char stringdata0[1894];
};
#define QT_MOC_LITERAL(idx, ofs, len) \
    Q_STATIC_BYTE_ARRAY_DATA_HEADER_INITIALIZER_WITH_OFFSET(len, \
    qptrdiff(offsetof(qt_meta_stringdata_v2xManagerWindow_t, stringdata0) + ofs \
        - idx * sizeof(QByteArrayData)) \
    )
static const qt_meta_stringdata_v2xManagerWindow_t qt_meta_stringdata_v2xManagerWindow = {
    {
QT_MOC_LITERAL(0, 0, 16), // "v2xManagerWindow"
QT_MOC_LITERAL(1, 17, 36), // "signal_on_connectBtn_Connect_..."
QT_MOC_LITERAL(2, 54, 0), // ""
QT_MOC_LITERAL(3, 55, 11), // "std::string"
QT_MOC_LITERAL(4, 67, 7), // "ip_addr"
QT_MOC_LITERAL(5, 75, 4), // "port"
QT_MOC_LITERAL(6, 80, 11), // "ip_addr_dev"
QT_MOC_LITERAL(7, 92, 39), // "signal_on_connectBtn_Disconne..."
QT_MOC_LITERAL(8, 132, 32), // "signal_on_closeSocketBtn_clicked"
QT_MOC_LITERAL(9, 165, 8), // "uint32_t"
QT_MOC_LITERAL(10, 174, 9), // "socket_id"
QT_MOC_LITERAL(11, 184, 39), // "signal_on_StartAndStopBtn_Sta..."
QT_MOC_LITERAL(12, 224, 38), // "signal_on_StartAndStopBtn_Sto..."
QT_MOC_LITERAL(13, 263, 44), // "signal_on_pushButton_PSID_Add..."
QT_MOC_LITERAL(14, 308, 4), // "psid"
QT_MOC_LITERAL(15, 313, 6), // "action"
QT_MOC_LITERAL(16, 320, 27), // "signal_control_mode_changed"
QT_MOC_LITERAL(17, 348, 7), // "uint8_t"
QT_MOC_LITERAL(18, 356, 12), // "control_mode"
QT_MOC_LITERAL(19, 369, 27), // "signal_input_device_changed"
QT_MOC_LITERAL(20, 397, 12), // "input_device"
QT_MOC_LITERAL(21, 410, 25), // "signal_video_mode_changed"
QT_MOC_LITERAL(22, 436, 10), // "video_mode"
QT_MOC_LITERAL(23, 447, 41), // "signal_on_pushButton_DBconfig..."
QT_MOC_LITERAL(24, 489, 26), // "nr_v2x_msgs::V2XDataConfig"
QT_MOC_LITERAL(25, 516, 9), // "V2XConfig"
QT_MOC_LITERAL(26, 526, 34), // "signal_save_directory_path_ch..."
QT_MOC_LITERAL(27, 561, 13), // "cur_directory"
QT_MOC_LITERAL(28, 575, 33), // "signal_on_radioBtn_Select_cli..."
QT_MOC_LITERAL(29, 609, 11), // "mode_status"
QT_MOC_LITERAL(30, 621, 21), // "control_value_changed"
QT_MOC_LITERAL(31, 643, 4), // "name"
QT_MOC_LITERAL(32, 648, 5), // "value"
QT_MOC_LITERAL(33, 654, 7), // "quitAll"
QT_MOC_LITERAL(34, 662, 20), // "on_statusBtn_clicked"
QT_MOC_LITERAL(35, 683, 17), // "on_mapBtn_clicked"
QT_MOC_LITERAL(36, 701, 23), // "on_statusV2XBtn_clicked"
QT_MOC_LITERAL(37, 725, 18), // "on_dataBtn_clicked"
QT_MOC_LITERAL(38, 744, 20), // "on_reportBtn_clicked"
QT_MOC_LITERAL(39, 765, 21), // "on_settingBtn_clicked"
QT_MOC_LITERAL(40, 787, 18), // "on_infoBtn_clicked"
QT_MOC_LITERAL(41, 806, 30), // "on_radioButton_Vehicle_clicked"
QT_MOC_LITERAL(42, 837, 31), // "on_radioButton_Operator_clicked"
QT_MOC_LITERAL(43, 869, 21), // "on_connectBtn_clicked"
QT_MOC_LITERAL(44, 891, 26), // "on_StartAndStopBtn_clicked"
QT_MOC_LITERAL(45, 918, 31), // "on_pushButton_ServerDel_clicked"
QT_MOC_LITERAL(46, 950, 31), // "on_pushButton_ClientDel_clicked"
QT_MOC_LITERAL(47, 982, 30), // "on_pushButton_PSID_Add_clicked"
QT_MOC_LITERAL(48, 1013, 33), // "on_pushButton_PSID_Delete_cli..."
QT_MOC_LITERAL(49, 1047, 29), // "on_BrowseAndOkBtn_map_clicked"
QT_MOC_LITERAL(50, 1077, 25), // "on_BrowseAndOkBtn_clicked"
QT_MOC_LITERAL(51, 1103, 27), // "on_SaveDirectoryBtn_clicked"
QT_MOC_LITERAL(52, 1131, 34), // "on_pushButton_DBconfigSave_cl..."
QT_MOC_LITERAL(53, 1166, 35), // "on_PushButton_DirectControl_c..."
QT_MOC_LITERAL(54, 1202, 37), // "on_PushButton_IndirectControl..."
QT_MOC_LITERAL(55, 1240, 38), // "on_PushButton_VideoMode_Singl..."
QT_MOC_LITERAL(56, 1279, 40), // "on_PushButton_VideoMode_Multi..."
QT_MOC_LITERAL(57, 1320, 30), // "change_emergency_stop_released"
QT_MOC_LITERAL(58, 1351, 8), // "released"
QT_MOC_LITERAL(59, 1360, 12), // "lat_approved"
QT_MOC_LITERAL(60, 1373, 8), // "approved"
QT_MOC_LITERAL(61, 1382, 12), // "lon_approved"
QT_MOC_LITERAL(62, 1395, 19), // "set_ListWidget_PSID"
QT_MOC_LITERAL(63, 1415, 7), // "success"
QT_MOC_LITERAL(64, 1423, 13), // "get_socket_id"
QT_MOC_LITERAL(65, 1437, 24), // "get_control_command_data"
QT_MOC_LITERAL(66, 1462, 20), // "tod_msgs::ControlCmd"
QT_MOC_LITERAL(67, 1483, 12), // "control_data"
QT_MOC_LITERAL(68, 1496, 22), // "get_probe_vehicle_data"
QT_MOC_LITERAL(69, 1519, 26), // "tod_msgs::ProbeVehicleData"
QT_MOC_LITERAL(70, 1546, 7), // "pvd_msg"
QT_MOC_LITERAL(71, 1554, 13), // "get_v2x_stats"
QT_MOC_LITERAL(72, 1568, 20), // "nr_v2x_msgs::V2XStat"
QT_MOC_LITERAL(73, 1589, 13), // "v2x_stats_msg"
QT_MOC_LITERAL(74, 1603, 16), // "get_modem_status"
QT_MOC_LITERAL(75, 1620, 26), // "nr_v2x_msgs::ModemRxStatus"
QT_MOC_LITERAL(76, 1647, 8), // "modem_rx"
QT_MOC_LITERAL(77, 1656, 26), // "nr_v2x_msgs::ModemTxStatus"
QT_MOC_LITERAL(78, 1683, 8), // "modem_tx"
QT_MOC_LITERAL(79, 1692, 14), // "get_com_status"
QT_MOC_LITERAL(80, 1707, 27), // "nr_v2x_msgs::CommUnitStatus"
QT_MOC_LITERAL(81, 1735, 10), // "com_status"
QT_MOC_LITERAL(82, 1746, 21), // "change_network_status"
QT_MOC_LITERAL(83, 1768, 18), // "tcpip_msgs::status"
QT_MOC_LITERAL(84, 1787, 11), // "network_msg"
QT_MOC_LITERAL(85, 1799, 11), // "remote_info"
QT_MOC_LITERAL(86, 1811, 15), // "socket_add_flag"
QT_MOC_LITERAL(87, 1827, 8), // "init_map"
QT_MOC_LITERAL(88, 1836, 13), // "refresh_graph"
QT_MOC_LITERAL(89, 1850, 9), // "add_point"
QT_MOC_LITERAL(90, 1860, 9), // "QCPGraph*"
QT_MOC_LITERAL(91, 1870, 1), // "g"
QT_MOC_LITERAL(92, 1872, 1), // "t"
QT_MOC_LITERAL(93, 1874, 1), // "v"
QT_MOC_LITERAL(94, 1876, 17) // "open_lanelet2_map"

    },
    "v2xManagerWindow\0signal_on_connectBtn_Connect_clicked\0"
    "\0std::string\0ip_addr\0port\0ip_addr_dev\0"
    "signal_on_connectBtn_Disconnect_clicked\0"
    "signal_on_closeSocketBtn_clicked\0"
    "uint32_t\0socket_id\0"
    "signal_on_StartAndStopBtn_Start_clicked\0"
    "signal_on_StartAndStopBtn_Stop_clicked\0"
    "signal_on_pushButton_PSID_Add_Delete_clicked\0"
    "psid\0action\0signal_control_mode_changed\0"
    "uint8_t\0control_mode\0signal_input_device_changed\0"
    "input_device\0signal_video_mode_changed\0"
    "video_mode\0signal_on_pushButton_DBconfigSave_clicked\0"
    "nr_v2x_msgs::V2XDataConfig\0V2XConfig\0"
    "signal_save_directory_path_changed\0"
    "cur_directory\0signal_on_radioBtn_Select_clicked\0"
    "mode_status\0control_value_changed\0"
    "name\0value\0quitAll\0on_statusBtn_clicked\0"
    "on_mapBtn_clicked\0on_statusV2XBtn_clicked\0"
    "on_dataBtn_clicked\0on_reportBtn_clicked\0"
    "on_settingBtn_clicked\0on_infoBtn_clicked\0"
    "on_radioButton_Vehicle_clicked\0"
    "on_radioButton_Operator_clicked\0"
    "on_connectBtn_clicked\0on_StartAndStopBtn_clicked\0"
    "on_pushButton_ServerDel_clicked\0"
    "on_pushButton_ClientDel_clicked\0"
    "on_pushButton_PSID_Add_clicked\0"
    "on_pushButton_PSID_Delete_clicked\0"
    "on_BrowseAndOkBtn_map_clicked\0"
    "on_BrowseAndOkBtn_clicked\0"
    "on_SaveDirectoryBtn_clicked\0"
    "on_pushButton_DBconfigSave_clicked\0"
    "on_PushButton_DirectControl_clicked\0"
    "on_PushButton_IndirectControl_clicked\0"
    "on_PushButton_VideoMode_Single_clicked\0"
    "on_PushButton_VideoMode_Multiple_clicked\0"
    "change_emergency_stop_released\0released\0"
    "lat_approved\0approved\0lon_approved\0"
    "set_ListWidget_PSID\0success\0get_socket_id\0"
    "get_control_command_data\0tod_msgs::ControlCmd\0"
    "control_data\0get_probe_vehicle_data\0"
    "tod_msgs::ProbeVehicleData\0pvd_msg\0"
    "get_v2x_stats\0nr_v2x_msgs::V2XStat\0"
    "v2x_stats_msg\0get_modem_status\0"
    "nr_v2x_msgs::ModemRxStatus\0modem_rx\0"
    "nr_v2x_msgs::ModemTxStatus\0modem_tx\0"
    "get_com_status\0nr_v2x_msgs::CommUnitStatus\0"
    "com_status\0change_network_status\0"
    "tcpip_msgs::status\0network_msg\0"
    "remote_info\0socket_add_flag\0init_map\0"
    "refresh_graph\0add_point\0QCPGraph*\0g\0"
    "t\0v\0open_lanelet2_map"
};
#undef QT_MOC_LITERAL

static const uint qt_meta_data_v2xManagerWindow[] = {

 // content:
       8,       // revision
       0,       // classname
       0,    0, // classinfo
      52,   14, // methods
       0,    0, // properties
       0,    0, // enums/sets
       0,    0, // constructors
       0,       // flags
      13,       // signalCount

 // signals: name, argc, parameters, tag, flags
       1,    3,  274,    2, 0x06 /* Public */,
       7,    0,  281,    2, 0x06 /* Public */,
       8,    1,  282,    2, 0x06 /* Public */,
      11,    0,  285,    2, 0x06 /* Public */,
      12,    0,  286,    2, 0x06 /* Public */,
      13,    2,  287,    2, 0x06 /* Public */,
      16,    1,  292,    2, 0x06 /* Public */,
      19,    1,  295,    2, 0x06 /* Public */,
      21,    1,  298,    2, 0x06 /* Public */,
      23,    1,  301,    2, 0x06 /* Public */,
      26,    1,  304,    2, 0x06 /* Public */,
      28,    1,  307,    2, 0x06 /* Public */,
      30,    2,  310,    2, 0x06 /* Public */,

 // slots: name, argc, parameters, tag, flags
      33,    0,  315,    2, 0x0a /* Public */,
      34,    0,  316,    2, 0x0a /* Public */,
      35,    0,  317,    2, 0x0a /* Public */,
      36,    0,  318,    2, 0x0a /* Public */,
      37,    0,  319,    2, 0x0a /* Public */,
      38,    0,  320,    2, 0x0a /* Public */,
      39,    0,  321,    2, 0x0a /* Public */,
      40,    0,  322,    2, 0x0a /* Public */,
      41,    0,  323,    2, 0x0a /* Public */,
      42,    0,  324,    2, 0x0a /* Public */,
      43,    0,  325,    2, 0x0a /* Public */,
      44,    0,  326,    2, 0x0a /* Public */,
      45,    0,  327,    2, 0x0a /* Public */,
      46,    0,  328,    2, 0x0a /* Public */,
      47,    0,  329,    2, 0x0a /* Public */,
      48,    0,  330,    2, 0x0a /* Public */,
      49,    0,  331,    2, 0x0a /* Public */,
      50,    0,  332,    2, 0x0a /* Public */,
      51,    0,  333,    2, 0x0a /* Public */,
      52,    0,  334,    2, 0x0a /* Public */,
      53,    0,  335,    2, 0x0a /* Public */,
      54,    0,  336,    2, 0x0a /* Public */,
      55,    0,  337,    2, 0x0a /* Public */,
      56,    0,  338,    2, 0x0a /* Public */,
      57,    1,  339,    2, 0x0a /* Public */,
      59,    1,  342,    2, 0x0a /* Public */,
      61,    1,  345,    2, 0x0a /* Public */,
      62,    2,  348,    2, 0x0a /* Public */,
      64,    2,  353,    2, 0x0a /* Public */,
      65,    1,  358,    2, 0x0a /* Public */,
      68,    1,  361,    2, 0x0a /* Public */,
      71,    1,  364,    2, 0x0a /* Public */,
      74,    2,  367,    2, 0x0a /* Public */,
      79,    1,  372,    2, 0x0a /* Public */,
      82,    3,  375,    2, 0x0a /* Public */,
      87,    0,  382,    2, 0x0a /* Public */,
      88,    0,  383,    2, 0x0a /* Public */,
      89,    3,  384,    2, 0x0a /* Public */,
      94,    0,  391,    2, 0x0a /* Public */,

 // signals: parameters
    QMetaType::Void, 0x80000000 | 3, QMetaType::Int, 0x80000000 | 3,    4,    5,    6,
    QMetaType::Void,
    QMetaType::Void, 0x80000000 | 9,   10,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void, 0x80000000 | 9, QMetaType::Int,   14,   15,
    QMetaType::Void, 0x80000000 | 17,   18,
    QMetaType::Void, 0x80000000 | 3,   20,
    QMetaType::Void, 0x80000000 | 17,   22,
    QMetaType::Void, 0x80000000 | 24,   25,
    QMetaType::Void, 0x80000000 | 3,   27,
    QMetaType::Void, 0x80000000 | 17,   29,
    QMetaType::Void, 0x80000000 | 3, QMetaType::Int,   31,   32,

 // slots: parameters
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void, 0x80000000 | 17,   58,
    QMetaType::Void, 0x80000000 | 17,   60,
    QMetaType::Void, 0x80000000 | 17,   60,
    QMetaType::Void, QMetaType::Bool, QMetaType::Int,   63,   15,
    QMetaType::Void, QMetaType::Bool, 0x80000000 | 9,   63,   10,
    QMetaType::Void, 0x80000000 | 66,   67,
    QMetaType::Void, 0x80000000 | 69,   70,
    QMetaType::Void, 0x80000000 | 72,   73,
    QMetaType::Void, 0x80000000 | 75, 0x80000000 | 77,   76,   78,
    QMetaType::Void, 0x80000000 | 80,   81,
    QMetaType::Void, 0x80000000 | 83, 0x80000000 | 3, QMetaType::Bool,   84,   85,   86,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void, 0x80000000 | 90, QMetaType::Double, QMetaType::Double,   91,   92,   93,
    QMetaType::Void,

       0        // eod
};

void v2xManagerWindow::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    if (_c == QMetaObject::InvokeMetaMethod) {
        auto *_t = static_cast<v2xManagerWindow *>(_o);
        Q_UNUSED(_t)
        switch (_id) {
        case 0: _t->signal_on_connectBtn_Connect_clicked((*reinterpret_cast< const std::string(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2])),(*reinterpret_cast< const std::string(*)>(_a[3]))); break;
        case 1: _t->signal_on_connectBtn_Disconnect_clicked(); break;
        case 2: _t->signal_on_closeSocketBtn_clicked((*reinterpret_cast< uint32_t(*)>(_a[1]))); break;
        case 3: _t->signal_on_StartAndStopBtn_Start_clicked(); break;
        case 4: _t->signal_on_StartAndStopBtn_Stop_clicked(); break;
        case 5: _t->signal_on_pushButton_PSID_Add_Delete_clicked((*reinterpret_cast< uint32_t(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2]))); break;
        case 6: _t->signal_control_mode_changed((*reinterpret_cast< uint8_t(*)>(_a[1]))); break;
        case 7: _t->signal_input_device_changed((*reinterpret_cast< const std::string(*)>(_a[1]))); break;
        case 8: _t->signal_video_mode_changed((*reinterpret_cast< uint8_t(*)>(_a[1]))); break;
        case 9: _t->signal_on_pushButton_DBconfigSave_clicked((*reinterpret_cast< const nr_v2x_msgs::V2XDataConfig(*)>(_a[1]))); break;
        case 10: _t->signal_save_directory_path_changed((*reinterpret_cast< const std::string(*)>(_a[1]))); break;
        case 11: _t->signal_on_radioBtn_Select_clicked((*reinterpret_cast< uint8_t(*)>(_a[1]))); break;
        case 12: _t->control_value_changed((*reinterpret_cast< const std::string(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2]))); break;
        case 13: _t->quitAll(); break;
        case 14: _t->on_statusBtn_clicked(); break;
        case 15: _t->on_mapBtn_clicked(); break;
        case 16: _t->on_statusV2XBtn_clicked(); break;
        case 17: _t->on_dataBtn_clicked(); break;
        case 18: _t->on_reportBtn_clicked(); break;
        case 19: _t->on_settingBtn_clicked(); break;
        case 20: _t->on_infoBtn_clicked(); break;
        case 21: _t->on_radioButton_Vehicle_clicked(); break;
        case 22: _t->on_radioButton_Operator_clicked(); break;
        case 23: _t->on_connectBtn_clicked(); break;
        case 24: _t->on_StartAndStopBtn_clicked(); break;
        case 25: _t->on_pushButton_ServerDel_clicked(); break;
        case 26: _t->on_pushButton_ClientDel_clicked(); break;
        case 27: _t->on_pushButton_PSID_Add_clicked(); break;
        case 28: _t->on_pushButton_PSID_Delete_clicked(); break;
        case 29: _t->on_BrowseAndOkBtn_map_clicked(); break;
        case 30: _t->on_BrowseAndOkBtn_clicked(); break;
        case 31: _t->on_SaveDirectoryBtn_clicked(); break;
        case 32: _t->on_pushButton_DBconfigSave_clicked(); break;
        case 33: _t->on_PushButton_DirectControl_clicked(); break;
        case 34: _t->on_PushButton_IndirectControl_clicked(); break;
        case 35: _t->on_PushButton_VideoMode_Single_clicked(); break;
        case 36: _t->on_PushButton_VideoMode_Multiple_clicked(); break;
        case 37: _t->change_emergency_stop_released((*reinterpret_cast< uint8_t(*)>(_a[1]))); break;
        case 38: _t->lat_approved((*reinterpret_cast< uint8_t(*)>(_a[1]))); break;
        case 39: _t->lon_approved((*reinterpret_cast< uint8_t(*)>(_a[1]))); break;
        case 40: _t->set_ListWidget_PSID((*reinterpret_cast< bool(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2]))); break;
        case 41: _t->get_socket_id((*reinterpret_cast< bool(*)>(_a[1])),(*reinterpret_cast< uint32_t(*)>(_a[2]))); break;
        case 42: _t->get_control_command_data((*reinterpret_cast< const tod_msgs::ControlCmd(*)>(_a[1]))); break;
        case 43: _t->get_probe_vehicle_data((*reinterpret_cast< const tod_msgs::ProbeVehicleData(*)>(_a[1]))); break;
        case 44: _t->get_v2x_stats((*reinterpret_cast< const nr_v2x_msgs::V2XStat(*)>(_a[1]))); break;
        case 45: _t->get_modem_status((*reinterpret_cast< const nr_v2x_msgs::ModemRxStatus(*)>(_a[1])),(*reinterpret_cast< const nr_v2x_msgs::ModemTxStatus(*)>(_a[2]))); break;
        case 46: _t->get_com_status((*reinterpret_cast< const nr_v2x_msgs::CommUnitStatus(*)>(_a[1]))); break;
        case 47: _t->change_network_status((*reinterpret_cast< const tcpip_msgs::status(*)>(_a[1])),(*reinterpret_cast< const std::string(*)>(_a[2])),(*reinterpret_cast< bool(*)>(_a[3]))); break;
        case 48: _t->init_map(); break;
        case 49: _t->refresh_graph(); break;
        case 50: _t->add_point((*reinterpret_cast< QCPGraph*(*)>(_a[1])),(*reinterpret_cast< double(*)>(_a[2])),(*reinterpret_cast< double(*)>(_a[3]))); break;
        case 51: _t->open_lanelet2_map(); break;
        default: ;
        }
    } else if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        switch (_id) {
        default: *reinterpret_cast<int*>(_a[0]) = -1; break;
        case 50:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 0:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QCPGraph* >(); break;
            }
            break;
        }
    } else if (_c == QMetaObject::IndexOfMethod) {
        int *result = reinterpret_cast<int *>(_a[0]);
        {
            using _t = void (v2xManagerWindow::*)(const std::string & , int , const std::string & );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&v2xManagerWindow::signal_on_connectBtn_Connect_clicked)) {
                *result = 0;
                return;
            }
        }
        {
            using _t = void (v2xManagerWindow::*)();
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&v2xManagerWindow::signal_on_connectBtn_Disconnect_clicked)) {
                *result = 1;
                return;
            }
        }
        {
            using _t = void (v2xManagerWindow::*)(uint32_t );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&v2xManagerWindow::signal_on_closeSocketBtn_clicked)) {
                *result = 2;
                return;
            }
        }
        {
            using _t = void (v2xManagerWindow::*)();
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&v2xManagerWindow::signal_on_StartAndStopBtn_Start_clicked)) {
                *result = 3;
                return;
            }
        }
        {
            using _t = void (v2xManagerWindow::*)();
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&v2xManagerWindow::signal_on_StartAndStopBtn_Stop_clicked)) {
                *result = 4;
                return;
            }
        }
        {
            using _t = void (v2xManagerWindow::*)(uint32_t , int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&v2xManagerWindow::signal_on_pushButton_PSID_Add_Delete_clicked)) {
                *result = 5;
                return;
            }
        }
        {
            using _t = void (v2xManagerWindow::*)(uint8_t );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&v2xManagerWindow::signal_control_mode_changed)) {
                *result = 6;
                return;
            }
        }
        {
            using _t = void (v2xManagerWindow::*)(const std::string & );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&v2xManagerWindow::signal_input_device_changed)) {
                *result = 7;
                return;
            }
        }
        {
            using _t = void (v2xManagerWindow::*)(uint8_t );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&v2xManagerWindow::signal_video_mode_changed)) {
                *result = 8;
                return;
            }
        }
        {
            using _t = void (v2xManagerWindow::*)(const nr_v2x_msgs::V2XDataConfig );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&v2xManagerWindow::signal_on_pushButton_DBconfigSave_clicked)) {
                *result = 9;
                return;
            }
        }
        {
            using _t = void (v2xManagerWindow::*)(const std::string );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&v2xManagerWindow::signal_save_directory_path_changed)) {
                *result = 10;
                return;
            }
        }
        {
            using _t = void (v2xManagerWindow::*)(uint8_t );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&v2xManagerWindow::signal_on_radioBtn_Select_clicked)) {
                *result = 11;
                return;
            }
        }
        {
            using _t = void (v2xManagerWindow::*)(const std::string & , int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&v2xManagerWindow::control_value_changed)) {
                *result = 12;
                return;
            }
        }
    }
}

QT_INIT_METAOBJECT const QMetaObject v2xManagerWindow::staticMetaObject = { {
    &QMainWindow::staticMetaObject,
    qt_meta_stringdata_v2xManagerWindow.data,
    qt_meta_data_v2xManagerWindow,
    qt_static_metacall,
    nullptr,
    nullptr
} };


const QMetaObject *v2xManagerWindow::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *v2xManagerWindow::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_meta_stringdata_v2xManagerWindow.stringdata0))
        return static_cast<void*>(this);
    return QMainWindow::qt_metacast(_clname);
}

int v2xManagerWindow::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QMainWindow::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 52)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 52;
    } else if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 52)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 52;
    }
    return _id;
}

// SIGNAL 0
void v2xManagerWindow::signal_on_connectBtn_Connect_clicked(const std::string & _t1, int _t2, const std::string & _t3)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)), const_cast<void*>(reinterpret_cast<const void*>(&_t2)), const_cast<void*>(reinterpret_cast<const void*>(&_t3)) };
    QMetaObject::activate(this, &staticMetaObject, 0, _a);
}

// SIGNAL 1
void v2xManagerWindow::signal_on_connectBtn_Disconnect_clicked()
{
    QMetaObject::activate(this, &staticMetaObject, 1, nullptr);
}

// SIGNAL 2
void v2xManagerWindow::signal_on_closeSocketBtn_clicked(uint32_t _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)) };
    QMetaObject::activate(this, &staticMetaObject, 2, _a);
}

// SIGNAL 3
void v2xManagerWindow::signal_on_StartAndStopBtn_Start_clicked()
{
    QMetaObject::activate(this, &staticMetaObject, 3, nullptr);
}

// SIGNAL 4
void v2xManagerWindow::signal_on_StartAndStopBtn_Stop_clicked()
{
    QMetaObject::activate(this, &staticMetaObject, 4, nullptr);
}

// SIGNAL 5
void v2xManagerWindow::signal_on_pushButton_PSID_Add_Delete_clicked(uint32_t _t1, int _t2)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)), const_cast<void*>(reinterpret_cast<const void*>(&_t2)) };
    QMetaObject::activate(this, &staticMetaObject, 5, _a);
}

// SIGNAL 6
void v2xManagerWindow::signal_control_mode_changed(uint8_t _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)) };
    QMetaObject::activate(this, &staticMetaObject, 6, _a);
}

// SIGNAL 7
void v2xManagerWindow::signal_input_device_changed(const std::string & _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)) };
    QMetaObject::activate(this, &staticMetaObject, 7, _a);
}

// SIGNAL 8
void v2xManagerWindow::signal_video_mode_changed(uint8_t _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)) };
    QMetaObject::activate(this, &staticMetaObject, 8, _a);
}

// SIGNAL 9
void v2xManagerWindow::signal_on_pushButton_DBconfigSave_clicked(const nr_v2x_msgs::V2XDataConfig _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)) };
    QMetaObject::activate(this, &staticMetaObject, 9, _a);
}

// SIGNAL 10
void v2xManagerWindow::signal_save_directory_path_changed(const std::string _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)) };
    QMetaObject::activate(this, &staticMetaObject, 10, _a);
}

// SIGNAL 11
void v2xManagerWindow::signal_on_radioBtn_Select_clicked(uint8_t _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)) };
    QMetaObject::activate(this, &staticMetaObject, 11, _a);
}

// SIGNAL 12
void v2xManagerWindow::control_value_changed(const std::string & _t1, int _t2)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)), const_cast<void*>(reinterpret_cast<const void*>(&_t2)) };
    QMetaObject::activate(this, &staticMetaObject, 12, _a);
}
QT_WARNING_POP
QT_END_MOC_NAMESPACE
