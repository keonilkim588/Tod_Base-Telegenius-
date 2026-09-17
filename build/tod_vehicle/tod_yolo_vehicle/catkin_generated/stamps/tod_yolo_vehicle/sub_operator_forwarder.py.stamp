#!/usr/bin/env python3
"""
sub_operator_forwarder.py
- 차량의 ProbeVehicleData(GPS/속도/방향) + YOLO 검출 결과를 구독
- 지정한 서브 Operator IP의 MQTT 브로커로 JSON 전송
- 연결 실패 시 5초마다 재시도 (서브 Operator가 나중에 켜져도 자동 연결)

실행:
  roslaunch tod_yolo_vehicle sub_operator_forwarder.launch sub_broker_ip:=192.168.x.x
"""

import json
import time
import threading
import rospy
import paho.mqtt.client as mqtt

from tod_msgs.msg import ProbeVehicleData

try:
    from tod_yolo.msg import DetectionsGPS
    _YOLO_AVAILABLE = True
except ImportError:
    _YOLO_AVAILABLE = False

MQTT_TOPIC_PVD  = "Vehicle/kona/probe_vehicle_data_json"
MQTT_TOPIC_YOLO = "Vehicle/kona/detections"
RETRY_INTERVAL  = 5  # 재연결 시도 간격 (초)


class SubOperatorForwarder:
    def __init__(self):
        rospy.init_node("sub_operator_forwarder", anonymous=False)

        self._ip   = rospy.get_param("~sub_broker_ip",   "")
        self._port = rospy.get_param("~sub_broker_port", 1883)
        pvd_topic  = rospy.get_param("~pvd_ros_topic",  "/Vehicle/kona/interface/probe_vehicle_data")
        yolo_topic = rospy.get_param("~yolo_ros_topic", "/Vehicle/detection/detections_gps")

        self._connected = False
        self._client = mqtt.Client(client_id="kona_sub_forwarder",
                                   callback_api_version=mqtt.CallbackAPIVersion.VERSION1)
        self._client.on_connect    = self._on_connect
        self._client.on_disconnect = self._on_disconnect
        self._client.loop_start()

        # 백그라운드 재시도 스레드
        self._retry_thread = threading.Thread(target=self._connect_loop, daemon=True)
        self._retry_thread.start()

        # ROS 구독 (연결 여부와 무관하게 등록 — 연결되면 자동 발행)
        rospy.Subscriber(pvd_topic, ProbeVehicleData, self._cb_pvd, queue_size=5)
        if _YOLO_AVAILABLE:
            rospy.Subscriber(yolo_topic, DetectionsGPS, self._cb_yolo, queue_size=5)
        else:
            rospy.logwarn("[Forwarder] tod_yolo 미설치 — ProbeVehicleData만 전송")

        rospy.loginfo(f"[Forwarder] 서브 Operator {self._ip}:{self._port} 연결 시도 중...")

    # ------------------------------------------------------------------ 연결 재시도
    def _connect_loop(self):
        while not rospy.is_shutdown():
            if not self._connected:
                try:
                    self._client.connect(self._ip, self._port, keepalive=30)
                except Exception as e:
                    rospy.logwarn_throttle(30.0,
                        f"[Forwarder] 연결 실패 ({self._ip}:{self._port}) — {e}. "
                        f"{RETRY_INTERVAL}초 후 재시도")
            time.sleep(RETRY_INTERVAL)

    # ------------------------------------------------------------------ MQTT 콜백
    def _on_connect(self, client, userdata, flags, rc):
        if rc == 0:
            self._connected = True
            rospy.loginfo(f"[Forwarder] 서브 Operator MQTT 연결 성공: {self._ip}:{self._port}")
        else:
            rospy.logerr(f"[Forwarder] MQTT 연결 거부 rc={rc}")

    def _on_disconnect(self, client, userdata, rc):
        self._connected = False
        if rc != 0:
            rospy.logwarn(f"[Forwarder] MQTT 연결 끊김 (rc={rc}) — 재연결 시도")

    def _publish(self, topic: str, payload: dict):
        if not self._connected:
            return
        try:
            self._client.publish(topic, json.dumps(payload), qos=0, retain=False)
        except Exception as e:
            rospy.logwarn_throttle(5.0, f"[Forwarder] publish 오류: {e}")

    # ------------------------------------------------------------------ ROS 콜백
    def _cb_pvd(self, msg: ProbeVehicleData):
        self._publish(MQTT_TOPIC_PVD, {
            "stamp":     msg.header.stamp.to_sec(),
            "latitude":  msg.latitude,
            "longitude": msg.longitude,
            "altitude":  msg.altitude,
            "speed_kmh": int(msg.velocity),
            "heading":   msg.heading,
            "gear":      int(msg.gear_status),
        })

    def _cb_yolo(self, msg):
        objects = [{
            "class":      o.class_name,
            "confidence": round(float(o.confidence), 3),
            "world_x":    round(float(o.world_x), 2),
            "world_y":    round(float(o.world_y), 2),
            "dist":       round(float(o.dist), 2),
            "latitude":   o.latitude,
            "longitude":  o.longitude,
        } for o in msg.objects]

        self._publish(MQTT_TOPIC_YOLO, {
            "stamp":             msg.header.stamp.to_sec(),
            "vehicle_latitude":  msg.vehicle_latitude,
            "vehicle_longitude": msg.vehicle_longitude,
            "vehicle_heading":   msg.vehicle_heading,
            "objects":           objects,
        })

    def spin(self):
        rospy.spin()
        self._client.loop_stop()
        self._client.disconnect()


if __name__ == "__main__":
    try:
        node = SubOperatorForwarder()
        node.spin()
    except rospy.ROSInterruptException:
        pass
