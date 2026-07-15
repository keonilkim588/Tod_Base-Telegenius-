#!/usr/bin/env python3
"""
yolo_receiver_node.py  —  Operator 단 YOLO 검출 수신 노드

Vehicle의 vehicle_yolo_node 가 MQTT 로 전송하는 JSON 페이로드를
수신하여 ROS 토픽으로 재발행한다.

발행 토픽:
  /Operator/detection/gps   (tod_yolo/DetectionsGPS)  — GPS 좌표가 포함된 검출 결과
  /Operator/detection/boxes (tod_yolo/BoundingBoxes)  — 바운딩박스 + 지면 거리

MQTT 브로커 IP 는 /Operator/Manager/status_msg (tod_msgs/Status) 에서 자동 획득한다.
tod_status == IDLE 일 때 자동으로 연결을 해제하고, IP 변경 시 재연결한다.
"""

import json
import threading

import rospy
from std_msgs.msg import Header
from tod_msgs.msg import Status
from tod_yolo.msg import BoundingBox, BoundingBoxes, DetectionGPS, DetectionsGPS

import paho.mqtt.client as mqtt


class YoloReceiverNode:
    def __init__(self):
        rospy.init_node("yolo_receiver_node")

        # ── 파라미터 ──────────────────────────────────────────────────
        self._mqtt_topic   = rospy.get_param("~mqtt_topic",   "Vehicle/kona/detections")
        self._broker_port  = rospy.get_param("~broker_port",  1883)
        status_topic       = rospy.get_param("~status_topic", "/Operator/Manager/status_msg")
        gps_out_topic      = rospy.get_param("~gps_topic",    "/Operator/detection/gps")
        boxes_out_topic    = rospy.get_param("~boxes_topic",  "/Operator/detection/boxes")

        # ── 내부 상태 ─────────────────────────────────────────────────
        self._broker_ip  = None
        self._connected  = False
        self._lock       = threading.Lock()

        # ── MQTT 클라이언트 ───────────────────────────────────────────
        self._mqtt = mqtt.Client(client_id="operator_yolo_receiver")
        self._mqtt.on_connect    = self._on_connect
        self._mqtt.on_disconnect = self._on_disconnect
        self._mqtt.on_message    = self._on_message

        # ── ROS 퍼블리셔 / 서브스크라이버 ────────────────────────────
        self._pub_gps   = rospy.Publisher(gps_out_topic,   DetectionsGPS, queue_size=10)
        self._pub_boxes = rospy.Publisher(boxes_out_topic, BoundingBoxes,  queue_size=10)

        rospy.Subscriber(status_topic, Status, self._status_cb, queue_size=1)

        rospy.loginfo(
            f"[yolo_receiver] 구독: {status_topic}\n"
            f"                발행: gps={gps_out_topic}  boxes={boxes_out_topic}\n"
            f"                MQTT topic={self._mqtt_topic}"
        )

    # ------------------------------------------------------------------
    # MQTT 콜백
    # ------------------------------------------------------------------
    def _on_connect(self, client, userdata, flags, rc):
        if rc == 0:
            self._connected = True
            client.subscribe(self._mqtt_topic, qos=0)
            rospy.loginfo(
                f"[yolo_receiver] MQTT 연결 완료 → {self._broker_ip}:{self._broker_port}  "
                f"구독: {self._mqtt_topic}"
            )
        else:
            self._connected = False
            rospy.logwarn(f"[yolo_receiver] MQTT 연결 실패 (rc={rc})")

    def _on_disconnect(self, client, userdata, rc):
        self._connected = False
        if rc != 0:
            rospy.logwarn_throttle(
                5.0, f"[yolo_receiver] MQTT 연결 끊김 (rc={rc})")

    def _on_message(self, client, userdata, msg):
        """Vehicle/kona/detections JSON 수신 → ROS 토픽 발행."""
        try:
            data = json.loads(msg.payload.decode("utf-8"))
        except Exception as e:
            rospy.logwarn_throttle(2.0, f"[yolo_receiver] JSON 파싱 오류: {e}")
            return

        now = rospy.Time.now()
        hdr = Header(stamp=now, frame_id="base_link")

        # ── DetectionsGPS ────────────────────────────────────────────
        gps_msg = DetectionsGPS()
        gps_msg.header            = hdr
        gps_msg.vehicle_latitude  = float(data.get("veh_lat") or 0.0)
        gps_msg.vehicle_longitude = float(data.get("veh_lon") or 0.0)
        gps_msg.vehicle_heading   = float(data.get("veh_hdg") or 0.0)

        # ── BoundingBoxes ─────────────────────────────────────────────
        boxes_msg = BoundingBoxes()
        boxes_msg.header       = hdr
        boxes_msg.image_width  = 0
        boxes_msg.image_height = 0

        for obj in data.get("objects", []):
            cls_name = obj.get("class", "")
            conf     = float(obj.get("conf") or 0.0)
            world_x  = float(obj.get("world_x") or 0.0)
            world_y  = float(obj.get("world_y") or 0.0)
            dist_m   = float(obj.get("dist_m")  or 0.0)
            lat      = float(obj.get("latitude")  or 0.0)
            lon      = float(obj.get("longitude") or 0.0)
            bbox     = obj.get("bbox") or [0, 0, 0, 0]

            # DetectionGPS
            dg = DetectionGPS()
            dg.class_name = cls_name
            dg.confidence = conf
            dg.world_x    = world_x
            dg.world_y    = world_y
            dg.dist       = dist_m
            dg.latitude   = lat
            dg.longitude  = lon
            gps_msg.objects.append(dg)

            # BoundingBox
            bb = BoundingBox()
            bb.class_name = cls_name
            bb.confidence = conf
            bb.xmin = int(bbox[0]); bb.ymin = int(bbox[1])
            bb.xmax = int(bbox[2]); bb.ymax = int(bbox[3])
            bb.cx_norm = 0.0
            bb.cy_norm = 0.0
            bb.world_x = world_x
            bb.world_y = world_y
            bb.dist    = dist_m
            boxes_msg.bounding_boxes.append(bb)

        self._pub_gps.publish(gps_msg)
        self._pub_boxes.publish(boxes_msg)

    # ------------------------------------------------------------------
    # Status 콜백 — 브로커 IP 관리 및 연결 제어
    # ------------------------------------------------------------------
    def _status_cb(self, msg: Status):
        ip = msg.operator_broker_ip_address

        # TOD IDLE → 연결 해제
        if msg.tod_status == Status.TOD_STATUS_IDLE:
            if self._connected:
                rospy.loginfo("[yolo_receiver] TOD_STATUS_IDLE → MQTT 연결 해제")
                self._disconnect()
            return

        if not ip:
            return

        # IP 변경 또는 미연결 시 연결
        with self._lock:
            if ip != self._broker_ip:
                if self._connected:
                    rospy.loginfo(
                        f"[yolo_receiver] Broker IP 변경: {self._broker_ip} → {ip}")
                    self._disconnect()
                self._connect(ip)

    def _connect(self, ip: str):
        try:
            self._mqtt.connect_async(ip, self._broker_port, keepalive=30)
            self._mqtt.loop_start()
            self._broker_ip = ip
            rospy.loginfo(f"[yolo_receiver] MQTT 연결 시도 → {ip}:{self._broker_port}")
        except Exception as e:
            rospy.logerr(f"[yolo_receiver] MQTT connect 오류: {e}")

    def _disconnect(self):
        try:
            self._mqtt.disconnect()
            self._mqtt.loop_stop()
        except Exception:
            pass
        self._connected = False
        self._broker_ip = None


if __name__ == "__main__":
    try:
        node = YoloReceiverNode()
        rospy.spin()
    except rospy.ROSInterruptException:
        pass
