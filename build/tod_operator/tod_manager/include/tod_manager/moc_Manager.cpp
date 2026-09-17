/****************************************************************************
** Meta object code from reading C++ file 'Manager.h'
**
** Created by: The Qt Meta Object Compiler version 67 (Qt 5.12.8)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../../../../../src/tod_operator/tod_manager/include/tod_manager/Manager.h"
#include <QtCore/qbytearray.h>
#include <QtCore/qmetatype.h>
#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'Manager.h' doesn't include <QObject>."
#elif Q_MOC_OUTPUT_REVISION != 67
#error "This file was generated using the moc from 5.12.8. It"
#error "cannot be used with the include files from this version of Qt."
#error "(The moc has changed too much.)"
#endif

QT_BEGIN_MOC_NAMESPACE
QT_WARNING_PUSH
QT_WARNING_DISABLE_DEPRECATED
struct qt_meta_stringdata_Manager_t {
    QByteArrayData data[35];
    char stringdata0[643];
};
#define QT_MOC_LITERAL(idx, ofs, len) \
    Q_STATIC_BYTE_ARRAY_DATA_HEADER_INITIALIZER_WITH_OFFSET(len, \
    qptrdiff(offsetof(qt_meta_stringdata_Manager_t, stringdata0) + ofs \
        - idx * sizeof(QByteArrayData)) \
    )
static const qt_meta_stringdata_Manager_t qt_meta_stringdata_Manager = {
    {
QT_MOC_LITERAL(0, 0, 7), // "Manager"
QT_MOC_LITERAL(1, 8, 27), // "signal_psid_register_result"
QT_MOC_LITERAL(2, 36, 0), // ""
QT_MOC_LITERAL(3, 37, 7), // "success"
QT_MOC_LITERAL(4, 45, 6), // "action"
QT_MOC_LITERAL(5, 52, 38), // "signal_vehicle_emergency_stop..."
QT_MOC_LITERAL(6, 91, 7), // "uint8_t"
QT_MOC_LITERAL(7, 99, 8), // "released"
QT_MOC_LITERAL(8, 108, 27), // "signal_vehicle_lat_approved"
QT_MOC_LITERAL(9, 136, 8), // "approved"
QT_MOC_LITERAL(10, 145, 27), // "signal_vehicle_lon_approved"
QT_MOC_LITERAL(11, 173, 27), // "signal_control_command_data"
QT_MOC_LITERAL(12, 201, 20), // "tod_msgs::ControlCmd"
QT_MOC_LITERAL(13, 222, 25), // "signal_probe_vehicle_data"
QT_MOC_LITERAL(14, 248, 26), // "tod_msgs::ProbeVehicleData"
QT_MOC_LITERAL(15, 275, 21), // "signal_v2x_stats_info"
QT_MOC_LITERAL(16, 297, 20), // "nr_v2x_msgs::V2XStat"
QT_MOC_LITERAL(17, 318, 19), // "signal_modem_status"
QT_MOC_LITERAL(18, 338, 26), // "nr_v2x_msgs::ModemRxStatus"
QT_MOC_LITERAL(19, 365, 26), // "nr_v2x_msgs::ModemTxStatus"
QT_MOC_LITERAL(20, 392, 17), // "signal_com_status"
QT_MOC_LITERAL(21, 410, 27), // "nr_v2x_msgs::CommUnitStatus"
QT_MOC_LITERAL(22, 438, 21), // "signal_network_status"
QT_MOC_LITERAL(23, 460, 18), // "tcpip_msgs::status"
QT_MOC_LITERAL(24, 479, 11), // "std::string"
QT_MOC_LITERAL(25, 491, 16), // "signal_socket_id"
QT_MOC_LITERAL(26, 508, 8), // "uint32_t"
QT_MOC_LITERAL(27, 517, 9), // "socket_id"
QT_MOC_LITERAL(28, 527, 17), // "signal_Disconnect"
QT_MOC_LITERAL(29, 545, 20), // "signal_focus_request"
QT_MOC_LITERAL(30, 566, 6), // "reason"
QT_MOC_LITERAL(31, 573, 19), // "signal_engage_ready"
QT_MOC_LITERAL(32, 593, 21), // "signal_authority_mode"
QT_MOC_LITERAL(33, 615, 4), // "mode"
QT_MOC_LITERAL(34, 620, 22) // "signal_session_request"

    },
    "Manager\0signal_psid_register_result\0"
    "\0success\0action\0signal_vehicle_emergency_stop_released\0"
    "uint8_t\0released\0signal_vehicle_lat_approved\0"
    "approved\0signal_vehicle_lon_approved\0"
    "signal_control_command_data\0"
    "tod_msgs::ControlCmd\0signal_probe_vehicle_data\0"
    "tod_msgs::ProbeVehicleData\0"
    "signal_v2x_stats_info\0nr_v2x_msgs::V2XStat\0"
    "signal_modem_status\0nr_v2x_msgs::ModemRxStatus\0"
    "nr_v2x_msgs::ModemTxStatus\0signal_com_status\0"
    "nr_v2x_msgs::CommUnitStatus\0"
    "signal_network_status\0tcpip_msgs::status\0"
    "std::string\0signal_socket_id\0uint32_t\0"
    "socket_id\0signal_Disconnect\0"
    "signal_focus_request\0reason\0"
    "signal_engage_ready\0signal_authority_mode\0"
    "mode\0signal_session_request"
};
#undef QT_MOC_LITERAL

static const uint qt_meta_data_Manager[] = {

 // content:
       8,       // revision
       0,       // classname
       0,    0, // classinfo
      16,   14, // methods
       0,    0, // properties
       0,    0, // enums/sets
       0,    0, // constructors
       0,       // flags
      16,       // signalCount

 // signals: name, argc, parameters, tag, flags
       1,    2,   94,    2, 0x06 /* Public */,
       5,    1,   99,    2, 0x06 /* Public */,
       8,    1,  102,    2, 0x06 /* Public */,
      10,    1,  105,    2, 0x06 /* Public */,
      11,    1,  108,    2, 0x06 /* Public */,
      13,    1,  111,    2, 0x06 /* Public */,
      15,    1,  114,    2, 0x06 /* Public */,
      17,    2,  117,    2, 0x06 /* Public */,
      20,    1,  122,    2, 0x06 /* Public */,
      22,    3,  125,    2, 0x06 /* Public */,
      25,    2,  132,    2, 0x06 /* Public */,
      28,    0,  137,    2, 0x06 /* Public */,
      29,    1,  138,    2, 0x06 /* Public */,
      31,    1,  141,    2, 0x06 /* Public */,
      32,    1,  144,    2, 0x06 /* Public */,
      34,    1,  147,    2, 0x06 /* Public */,

 // signals: parameters
    QMetaType::Void, QMetaType::Bool, QMetaType::Int,    3,    4,
    QMetaType::Void, 0x80000000 | 6,    7,
    QMetaType::Void, 0x80000000 | 6,    9,
    QMetaType::Void, 0x80000000 | 6,    9,
    QMetaType::Void, 0x80000000 | 12,    2,
    QMetaType::Void, 0x80000000 | 14,    2,
    QMetaType::Void, 0x80000000 | 16,    2,
    QMetaType::Void, 0x80000000 | 18, 0x80000000 | 19,    2,    2,
    QMetaType::Void, 0x80000000 | 21,    2,
    QMetaType::Void, 0x80000000 | 23, 0x80000000 | 24, QMetaType::Bool,    2,    2,    2,
    QMetaType::Void, QMetaType::Bool, 0x80000000 | 26,    3,   27,
    QMetaType::Void,
    QMetaType::Void, QMetaType::QString,   30,
    QMetaType::Void, QMetaType::QString,   30,
    QMetaType::Void, QMetaType::QString,   33,
    QMetaType::Void, QMetaType::QString,    4,

       0        // eod
};

void Manager::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    if (_c == QMetaObject::InvokeMetaMethod) {
        auto *_t = static_cast<Manager *>(_o);
        Q_UNUSED(_t)
        switch (_id) {
        case 0: _t->signal_psid_register_result((*reinterpret_cast< bool(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2]))); break;
        case 1: _t->signal_vehicle_emergency_stop_released((*reinterpret_cast< uint8_t(*)>(_a[1]))); break;
        case 2: _t->signal_vehicle_lat_approved((*reinterpret_cast< uint8_t(*)>(_a[1]))); break;
        case 3: _t->signal_vehicle_lon_approved((*reinterpret_cast< uint8_t(*)>(_a[1]))); break;
        case 4: _t->signal_control_command_data((*reinterpret_cast< tod_msgs::ControlCmd(*)>(_a[1]))); break;
        case 5: _t->signal_probe_vehicle_data((*reinterpret_cast< tod_msgs::ProbeVehicleData(*)>(_a[1]))); break;
        case 6: _t->signal_v2x_stats_info((*reinterpret_cast< nr_v2x_msgs::V2XStat(*)>(_a[1]))); break;
        case 7: _t->signal_modem_status((*reinterpret_cast< nr_v2x_msgs::ModemRxStatus(*)>(_a[1])),(*reinterpret_cast< nr_v2x_msgs::ModemTxStatus(*)>(_a[2]))); break;
        case 8: _t->signal_com_status((*reinterpret_cast< nr_v2x_msgs::CommUnitStatus(*)>(_a[1]))); break;
        case 9: _t->signal_network_status((*reinterpret_cast< tcpip_msgs::status(*)>(_a[1])),(*reinterpret_cast< std::string(*)>(_a[2])),(*reinterpret_cast< bool(*)>(_a[3]))); break;
        case 10: _t->signal_socket_id((*reinterpret_cast< bool(*)>(_a[1])),(*reinterpret_cast< uint32_t(*)>(_a[2]))); break;
        case 11: _t->signal_Disconnect(); break;
        case 12: _t->signal_focus_request((*reinterpret_cast< QString(*)>(_a[1]))); break;
        case 13: _t->signal_engage_ready((*reinterpret_cast< QString(*)>(_a[1]))); break;
        case 14: _t->signal_authority_mode((*reinterpret_cast< QString(*)>(_a[1]))); break;
        case 15: _t->signal_session_request((*reinterpret_cast< QString(*)>(_a[1]))); break;
        default: ;
        }
    } else if (_c == QMetaObject::IndexOfMethod) {
        int *result = reinterpret_cast<int *>(_a[0]);
        {
            using _t = void (Manager::*)(bool , int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Manager::signal_psid_register_result)) {
                *result = 0;
                return;
            }
        }
        {
            using _t = void (Manager::*)(uint8_t );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Manager::signal_vehicle_emergency_stop_released)) {
                *result = 1;
                return;
            }
        }
        {
            using _t = void (Manager::*)(uint8_t );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Manager::signal_vehicle_lat_approved)) {
                *result = 2;
                return;
            }
        }
        {
            using _t = void (Manager::*)(uint8_t );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Manager::signal_vehicle_lon_approved)) {
                *result = 3;
                return;
            }
        }
        {
            using _t = void (Manager::*)(tod_msgs::ControlCmd );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Manager::signal_control_command_data)) {
                *result = 4;
                return;
            }
        }
        {
            using _t = void (Manager::*)(tod_msgs::ProbeVehicleData );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Manager::signal_probe_vehicle_data)) {
                *result = 5;
                return;
            }
        }
        {
            using _t = void (Manager::*)(nr_v2x_msgs::V2XStat );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Manager::signal_v2x_stats_info)) {
                *result = 6;
                return;
            }
        }
        {
            using _t = void (Manager::*)(nr_v2x_msgs::ModemRxStatus , nr_v2x_msgs::ModemTxStatus );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Manager::signal_modem_status)) {
                *result = 7;
                return;
            }
        }
        {
            using _t = void (Manager::*)(nr_v2x_msgs::CommUnitStatus );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Manager::signal_com_status)) {
                *result = 8;
                return;
            }
        }
        {
            using _t = void (Manager::*)(tcpip_msgs::status , std::string , bool );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Manager::signal_network_status)) {
                *result = 9;
                return;
            }
        }
        {
            using _t = void (Manager::*)(bool , uint32_t );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Manager::signal_socket_id)) {
                *result = 10;
                return;
            }
        }
        {
            using _t = void (Manager::*)();
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Manager::signal_Disconnect)) {
                *result = 11;
                return;
            }
        }
        {
            using _t = void (Manager::*)(QString );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Manager::signal_focus_request)) {
                *result = 12;
                return;
            }
        }
        {
            using _t = void (Manager::*)(QString );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Manager::signal_engage_ready)) {
                *result = 13;
                return;
            }
        }
        {
            using _t = void (Manager::*)(QString );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Manager::signal_authority_mode)) {
                *result = 14;
                return;
            }
        }
        {
            using _t = void (Manager::*)(QString );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Manager::signal_session_request)) {
                *result = 15;
                return;
            }
        }
    }
}

QT_INIT_METAOBJECT const QMetaObject Manager::staticMetaObject = { {
    &QObject::staticMetaObject,
    qt_meta_stringdata_Manager.data,
    qt_meta_data_Manager,
    qt_static_metacall,
    nullptr,
    nullptr
} };


const QMetaObject *Manager::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *Manager::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_meta_stringdata_Manager.stringdata0))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int Manager::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 16)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 16;
    } else if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 16)
            *reinterpret_cast<int*>(_a[0]) = -1;
        _id -= 16;
    }
    return _id;
}

// SIGNAL 0
void Manager::signal_psid_register_result(bool _t1, int _t2)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)), const_cast<void*>(reinterpret_cast<const void*>(&_t2)) };
    QMetaObject::activate(this, &staticMetaObject, 0, _a);
}

// SIGNAL 1
void Manager::signal_vehicle_emergency_stop_released(uint8_t _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)) };
    QMetaObject::activate(this, &staticMetaObject, 1, _a);
}

// SIGNAL 2
void Manager::signal_vehicle_lat_approved(uint8_t _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)) };
    QMetaObject::activate(this, &staticMetaObject, 2, _a);
}

// SIGNAL 3
void Manager::signal_vehicle_lon_approved(uint8_t _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)) };
    QMetaObject::activate(this, &staticMetaObject, 3, _a);
}

// SIGNAL 4
void Manager::signal_control_command_data(tod_msgs::ControlCmd _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)) };
    QMetaObject::activate(this, &staticMetaObject, 4, _a);
}

// SIGNAL 5
void Manager::signal_probe_vehicle_data(tod_msgs::ProbeVehicleData _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)) };
    QMetaObject::activate(this, &staticMetaObject, 5, _a);
}

// SIGNAL 6
void Manager::signal_v2x_stats_info(nr_v2x_msgs::V2XStat _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)) };
    QMetaObject::activate(this, &staticMetaObject, 6, _a);
}

// SIGNAL 7
void Manager::signal_modem_status(nr_v2x_msgs::ModemRxStatus _t1, nr_v2x_msgs::ModemTxStatus _t2)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)), const_cast<void*>(reinterpret_cast<const void*>(&_t2)) };
    QMetaObject::activate(this, &staticMetaObject, 7, _a);
}

// SIGNAL 8
void Manager::signal_com_status(nr_v2x_msgs::CommUnitStatus _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)) };
    QMetaObject::activate(this, &staticMetaObject, 8, _a);
}

// SIGNAL 9
void Manager::signal_network_status(tcpip_msgs::status _t1, std::string _t2, bool _t3)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)), const_cast<void*>(reinterpret_cast<const void*>(&_t2)), const_cast<void*>(reinterpret_cast<const void*>(&_t3)) };
    QMetaObject::activate(this, &staticMetaObject, 9, _a);
}

// SIGNAL 10
void Manager::signal_socket_id(bool _t1, uint32_t _t2)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)), const_cast<void*>(reinterpret_cast<const void*>(&_t2)) };
    QMetaObject::activate(this, &staticMetaObject, 10, _a);
}

// SIGNAL 11
void Manager::signal_Disconnect()
{
    QMetaObject::activate(this, &staticMetaObject, 11, nullptr);
}

// SIGNAL 12
void Manager::signal_focus_request(QString _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)) };
    QMetaObject::activate(this, &staticMetaObject, 12, _a);
}

// SIGNAL 13
void Manager::signal_engage_ready(QString _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)) };
    QMetaObject::activate(this, &staticMetaObject, 13, _a);
}

// SIGNAL 14
void Manager::signal_authority_mode(QString _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)) };
    QMetaObject::activate(this, &staticMetaObject, 14, _a);
}

// SIGNAL 15
void Manager::signal_session_request(QString _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(&_t1)) };
    QMetaObject::activate(this, &staticMetaObject, 15, _a);
}
QT_WARNING_POP
QT_END_MOC_NAMESPACE
