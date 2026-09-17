#!/usr/bin/env python3
"""
vehicle_yolo_node.py  —  Jetson AGX Xavier 차량단 YOLO 추론 노드

역할:
  1. /v4l/camera/image_raw 구독 → YOLOv8 추론 (CUDA / TensorRT)
  2. 로컬 ProbeVehicleData 에서 GPS + Heading 취득 (네트워크 지연 없음)
  3. IPM 으로 객체 지면 위치 추정 → 절대 GPS 좌표 계산
  4. 결과를 ROS 토픽으로 퍼블리시  (tod_autonomous 등 로컬 노드 연동)
  5. JSON 으로 직렬화 → MQTT 로 Operator PC 전송

TensorRT 변환 (Xavier 권장, 속도 2~3배 향상):
  yolo export model=yolov8m.pt format=engine device=0 half=True
  vehicle_yolo_params.yaml 에서 model: "yolov8m.engine" 으로 변경
"""

import json
import math
import os
import sys
import threading

import rospy
from cv_bridge import CvBridge, CvBridgeError
from sensor_msgs.msg import Image
from tod_msgs.msg import ProbeVehicleData, Status
from tod_yolo.msg import BoundingBox, BoundingBoxes, DetectionGPS, DetectionsGPS

import paho.mqtt.client as mqtt

_METERS_PER_DEG_LAT = 111320.0


def _estimate_object_heading(x1, y1, x2, y2, veh_hdg):
    """bbox 가로/세로 비율로 객체 헤딩 추정.
    aspect > 1.5 → 측면 노출(횡단 이동) → veh_hdg + 90°
    aspect ≤ 1.5 → 정면/후면 노출(동일 방향) → veh_hdg
    """
    bw = x2 - x1
    bh = y2 - y1
    aspect = bw / bh if bh > 0 else 1.0
    if aspect > 1.5:
        return (veh_hdg + 90.0) % 360.0
    return veh_hdg % 360.0


def _relative_to_gps(world_x, world_y, lat0, lon0, heading_deg):
    """차량 기준 상대좌표 (m) → 절대 GPS (WGS-84 도 단위).

    world_x = 전방, world_y = 좌측 (ipm.py 규약)
    heading_deg = GNSS 방위각 (북 기준 시계방향)
    """
    theta = math.radians(heading_deg)
    delta_east  = world_x * math.sin(theta) - world_y * math.cos(theta)
    delta_north = world_x * math.cos(theta) + world_y * math.sin(theta)
    delta_lat = delta_north / _METERS_PER_DEG_LAT
    delta_lon = delta_east  / (_METERS_PER_DEG_LAT * math.cos(math.radians(lat0)))
    return lat0 + delta_lat, lon0 + delta_lon


class VehicleYoloNode:
    def __init__(self):
        rospy.init_node("vehicle_yolo_node")

        # ── 파라미터 ──────────────────────────────────────────────────
        model_path   = rospy.get_param("~model",         "yolov8m.pt")
        device       = rospy.get_param("~device",        "cuda:0")
        self.conf    = rospy.get_param("~conf",          0.5)
        self.iou     = rospy.get_param("~iou",           0.45)
        self.imgsz   = rospy.get_param("~imgsz",         640)
        classes_raw  = rospy.get_param("~classes",       [])
        self.classes = classes_raw if classes_raw else None

        img_topic    = rospy.get_param("~image_topic",   "/v4l/camera/image_raw")
        pvd_topic    = rospy.get_param("~pvd_topic",     "/Vehicle/kona/interface/probe_vehicle_data")
        status_topic = rospy.get_param("~status_topic",  "/Vehicle/Manager/status_msg")
        det_topic    = rospy.get_param("~det_topic",     "/Vehicle/detection/boxes")
        gps_topic    = rospy.get_param("~gps_topic",     "/Vehicle/detection/gps")

        self._mqtt_topic  = rospy.get_param("~mqtt_topic",  "Vehicle/kona/detections")
        self._broker_port = rospy.get_param("~broker_port", 1883)
        calib_path        = rospy.get_param("~camera_calib", "")

        # ── YOLO 모델 로드 ────────────────────────────────────────────
        from ultralytics import YOLO
        self.model = YOLO(model_path)
        if not model_path.endswith(".engine"):
            self.model.to(device)
        rospy.loginfo(f"[vehicle_yolo] model={model_path}  device={device}")

        # ── IPM (지면 좌표 추정) ──────────────────────────────────────
        self.ipm = self._load_ipm(calib_path)

        # ── MQTT 클라이언트 ───────────────────────────────────────────
        self._broker_ip      = None
        self._mqtt_connected = False
        self._mqtt_lock      = threading.Lock()
        self._mqtt_client    = mqtt.Client(client_id="vehicle_yolo_sender")
        self._mqtt_client.on_connect    = self._on_mqtt_connect
        self._mqtt_client.on_disconnect = self._on_mqtt_disconnect

        # ── 차량 GPS 상태 (PVD 콜백에서 갱신) ────────────────────────
        self._pvd_lock = threading.Lock()
        self._veh_lat  = None
        self._veh_lon  = None
        self._veh_hdg  = None

        # ── ROS 퍼블리셔 / 서브스크라이버 ────────────────────────────
        self.bridge    = CvBridge()
        self.pub_boxes = rospy.Publisher(det_topic, BoundingBoxes, queue_size=5)
        self.pub_gps   = rospy.Publisher(gps_topic, DetectionsGPS, queue_size=5)

        rospy.Subscriber(pvd_topic,    ProbeVehicleData, self._pvd_cb,    queue_size=1)
        rospy.Subscriber(status_topic, Status,           self._status_cb, queue_size=1)
        rospy.Subscriber(img_topic,    Image,            self._image_cb,
                         queue_size=1, buff_size=2**24)

        rospy.loginfo(
            f"[vehicle_yolo] 구독: image={img_topic}  pvd={pvd_topic}\n"
            f"               퍼블리시: det={det_topic}  gps={gps_topic}\n"
            f"               MQTT topic={self._mqtt_topic}  IPM={'on' if self.ipm else 'off'}"
        )

    # ------------------------------------------------------------------
    # IPM 로드
    # ------------------------------------------------------------------
    def _load_ipm(self, calib_path: str):
        # tod_yolo_vehicle/scripts/ipm.py 를 경로에 추가
        script_dir = os.path.dirname(os.path.abspath(__file__))
        if script_dir not in sys.path:
            sys.path.insert(0, script_dir)
        try:
            from ipm import IPM
        except ImportError:
            rospy.logwarn("[vehicle_yolo] ipm.py 없음 — 지면 좌표 추정 비활성화")
            return None

        if not calib_path:
            rospy.logwarn("[vehicle_yolo] camera_calib 미설정 — IPM 비활성화")
            return None

        path = os.path.expanduser(calib_path)
        if not os.path.isfile(path):
            rospy.logwarn(f"[vehicle_yolo] camera_calib 파일 없음: {path}")
            return None

        try:
            ipm = IPM.from_yaml(path)
            rospy.loginfo(
                f"[vehicle_yolo] IPM 로드: h={ipm.h:.3f}m  "
                f"pitch={math.degrees(ipm.alpha):.1f}°")
            return ipm
        except Exception as e:
            rospy.logwarn(f"[vehicle_yolo] IPM 로드 실패: {e}")
            return None

    # ------------------------------------------------------------------
    # MQTT
    # ------------------------------------------------------------------
    def _on_mqtt_connect(self, client, userdata, flags, rc):
        if rc == 0:
            self._mqtt_connected = True
            rospy.loginfo(
                f"[vehicle_yolo] MQTT 연결 완료 → {self._broker_ip}:{self._broker_port}")
        else:
            self._mqtt_connected = False
            rospy.logwarn(f"[vehicle_yolo] MQTT 연결 실패 (rc={rc})")

    def _on_mqtt_disconnect(self, client, userdata, rc):
        self._mqtt_connected = False
        if rc != 0:
            rospy.logwarn_throttle(
                5.0, f"[vehicle_yolo] MQTT 연결 끊김 (rc={rc}) — 재연결 대기")

    def _mqtt_connect(self, ip: str):
        with self._mqtt_lock:
            try:
                if self._mqtt_connected:
                    self._mqtt_client.disconnect()
                    self._mqtt_client.loop_stop()
                self._mqtt_client.connect_async(ip, self._broker_port, keepalive=30)
                self._mqtt_client.loop_start()
                self._broker_ip = ip
            except Exception as e:
                rospy.logerr(f"[vehicle_yolo] MQTT connect 오류: {e}")

    def _mqtt_publish_json(self, payload: str):
        if not self._mqtt_connected:
            return
        try:
            self._mqtt_client.publish(self._mqtt_topic, payload, qos=0)
        except Exception as e:
            rospy.logwarn_throttle(2.0, f"[vehicle_yolo] MQTT publish 오류: {e}")

    # ------------------------------------------------------------------
    # ROS 콜백
    # ------------------------------------------------------------------
    def _status_cb(self, msg: Status):
        """Status 메시지에서 Operator 브로커 IP를 가져와 MQTT 연결."""
        ip = msg.operator_broker_ip_address
        if not ip:
            return
        if ip != self._broker_ip:
            rospy.loginfo(f"[vehicle_yolo] Operator 브로커 IP 감지: {ip} → MQTT 연결")
            self._mqtt_connect(ip)

    def _pvd_cb(self, msg: ProbeVehicleData):
        with self._pvd_lock:
            self._veh_lat = msg.latitude
            self._veh_lon = msg.longitude
            self._veh_hdg = msg.heading

        # ProbeVehicleData → JSON → MQTT (tod_d2x_bridge 수신용)
        if self._mqtt_connected:
            try:
                payload = json.dumps({
                    "stamp":     msg.header.stamp.to_sec(),
                    "latitude":  msg.latitude,
                    "longitude": msg.longitude,
                    "altitude":  msg.altitude,
                    "heading":   msg.heading,
                    "speed_kmh": int(msg.velocity),
                    "gear":      int(msg.gear_status),
                })
                self._mqtt_client.publish(
                    "Vehicle/kona/probe_vehicle_data_json", payload, qos=0)
            except Exception as e:
                rospy.logwarn_throttle(5.0, f"[vehicle_yolo] PVD JSON publish 오류: {e}")

    def _image_cb(self, msg: Image):
        try:
            frame = self.bridge.imgmsg_to_cv2(msg, "bgr8")
        except CvBridgeError as e:
            rospy.logwarn_throttle(2.0, f"[vehicle_yolo] cv_bridge: {e}")
            return

        h, w = frame.shape[:2]

        with self._pvd_lock:
            veh_lat = self._veh_lat
            veh_lon = self._veh_lon
            veh_hdg = self._veh_hdg

        gps_ok = (veh_lat is not None and veh_lon is not None
                  and veh_hdg is not None
                  and veh_lat != 0.0 and veh_lon != 0.0)

        # ── YOLO 추론 ─────────────────────────────────────────────────
        results = self.model(
            frame,
            conf=self.conf,
            iou=self.iou,
            imgsz=self.imgsz,
            classes=self.classes,
            verbose=False,
        )

        # ── 메시지 초기화 ─────────────────────────────────────────────
        boxes_msg = BoundingBoxes()
        boxes_msg.header       = msg.header
        boxes_msg.image_width  = w
        boxes_msg.image_height = h

        gps_msg = DetectionsGPS()
        gps_msg.header            = msg.header
        gps_msg.vehicle_latitude  = veh_lat if gps_ok else 0.0
        gps_msg.vehicle_longitude = veh_lon if gps_ok else 0.0
        gps_msg.vehicle_heading   = veh_hdg if gps_ok else 0.0

        json_objects = []

        for r in results:
            for box in r.boxes:
                x1, y1, x2, y2 = box.xyxy[0].cpu().numpy().astype(int).tolist()
                cls_name = self.model.names[int(box.cls)]
                conf_val = float(box.conf)
                cx_bot   = (x1 + x2) / 2.0  # 바운딩박스 하단 중심 (IPM 입력)

                # ── 지면 좌표 (IPM) ───────────────────────────────────
                if self.ipm is not None:
                    wx, wy, dist = self.ipm.pixel_to_ground(cx_bot, float(y2))
                else:
                    wx = wy = dist = float('nan')

                pos_ok = math.isfinite(wx) and math.isfinite(wy) and dist > 0.0

                # ── 절대 GPS 좌표 ─────────────────────────────────────
                if pos_ok and gps_ok:
                    obj_lat, obj_lon = _relative_to_gps(wx, wy, veh_lat, veh_lon, veh_hdg)
                else:
                    obj_lat = obj_lon = 0.0

                # ── 객체 헤딩 추정 (bbox 종횡비 기반) ─────────────────
                obj_hdg = _estimate_object_heading(x1, y1, x2, y2, veh_hdg) if gps_ok else 0.0

                # ── BoundingBoxes (로컬 ROS) ──────────────────────────
                b = BoundingBox()
                b.class_name = cls_name
                b.confidence = conf_val
                b.xmin = x1;   b.ymin = y1;   b.xmax = x2;   b.ymax = y2
                b.cx_norm = (x1 + x2) / 2.0 / w
                b.cy_norm = (y1 + y2) / 2.0 / h
                b.world_x = wx   if pos_ok else float('nan')
                b.world_y = wy   if pos_ok else float('nan')
                b.dist    = dist if pos_ok else float('nan')
                boxes_msg.bounding_boxes.append(b)

                # ── DetectionsGPS (로컬 ROS) ──────────────────────────
                dg = DetectionGPS()
                dg.class_name = cls_name
                dg.confidence = conf_val
                dg.world_x    = wx    if pos_ok else 0.0
                dg.world_y    = wy    if pos_ok else 0.0
                dg.dist       = dist  if pos_ok else 0.0
                dg.latitude    = obj_lat
                dg.longitude   = obj_lon
                dg.heading_deg = obj_hdg
                gps_msg.objects.append(dg)

                # ── JSON (MQTT 전송) ───────────────────────────────────
                json_objects.append({
                    "class":       cls_name,
                    "conf":        round(conf_val, 3),
                    "bbox":        [x1, y1, x2, y2],
                    "dist_m":      round(dist, 2)    if pos_ok else None,
                    "world_x":     round(wx, 2)      if pos_ok else None,
                    "world_y":     round(wy, 2)      if pos_ok else None,
                    "latitude":    round(obj_lat, 7) if pos_ok and gps_ok else None,
                    "longitude":   round(obj_lon, 7) if pos_ok and gps_ok else None,
                    "heading_deg": round(obj_hdg, 1) if gps_ok else None,
                })

        self.pub_boxes.publish(boxes_msg)
        self.pub_gps.publish(gps_msg)

        # ── MQTT 전송 ─────────────────────────────────────────────────
        if self._mqtt_connected:
            payload = json.dumps({
                "stamp":    msg.header.stamp.to_sec(),
                "veh_lat":  round(veh_lat, 7) if gps_ok else None,
                "veh_lon":  round(veh_lon, 7) if gps_ok else None,
                "veh_hdg":  round(veh_hdg, 2) if gps_ok else None,
                "count":    len(json_objects),
                "objects":  json_objects,
            }, ensure_ascii=False)
            self._mqtt_publish_json(payload)


if __name__ == "__main__":
    try:
        node = VehicleYoloNode()
        rospy.spin()
    except rospy.ROSInterruptException:
        pass
