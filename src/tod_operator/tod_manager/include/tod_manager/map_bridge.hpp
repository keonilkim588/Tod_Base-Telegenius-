#pragma once
#include <QObject>
#include <QString>
#include <QDebug>

class MapBridge : public QObject {
    Q_OBJECT
public:
    using QObject::QObject;

signals:
    // C++ -> JS (좌표 순서: lon, lat)
    void setRobotPosition(double lon, double lat, double headingDeg /*=0.0*/, const QString& id /*=""*/);
    void setCarPosition  (double lon, double lat, double headingDeg /*=0.0*/, const QString& id /*=""*/);
    void panTo(double lon, double lat, double zoom);

    // (선택) JS 쪽 ‘follow’ on/off를 외부에서 제어하고 싶다면:
    void setFollowEnabled(bool enabled);

public slots:
    // JS -> C++
    void onMapClicked(double lon, double lat) {
        qInfo().nospace() << "[Map] clicked lon=" << lon << ", lat=" << lat;
        emit panTo(lon, lat, 16.0);
    }
};
