#!/usr/bin/env python3
"""
localization_node — GNSS + Heading → map frame PoseStamped + TF

/fix (NavSatFix) + /heading (QuaternionStamped)
→ /autonomous/pose (PoseStamped, frame=map)
→ TF: map → base_footprint
"""

import math
import sys, os
import rospy
import tf2_ros
from pyproj import Transformer
from sensor_msgs.msg import NavSatFix
from geometry_msgs.msg import (PoseStamped, Pose, Point, Quaternion,
                                QuaternionStamped, TransformStamped)
from std_msgs.msg import Header


def _yaw_to_quat(yaw_rad):
    """yaw → geometry_msgs/Quaternion (roll=0, pitch=0)"""
    cy, sy = math.cos(yaw_rad * 0.5), math.sin(yaw_rad * 0.5)
    return Quaternion(x=0.0, y=0.0, z=sy, w=cy)


def _quat_to_yaw(q):
    """geometry_msgs/Quaternion → yaw (rad)"""
    siny = 2.0 * (q.w * q.z + q.x * q.y)
    cosy = 1.0 - 2.0 * (q.y * q.y + q.z * q.z)
    return math.atan2(siny, cosy)


class LocalizationNode:
    def __init__(self):
        rospy.init_node("localization_node")

        proj_str   = rospy.get_param("~proj_string",
                        "+proj=tmerc +lat_0=36.7293749 +lon_0=127.442852 "
                        "+k=1 +x_0=0 +y_0=0 +datum=WGS84 +units=m +no_defs")
        self.map_frame  = rospy.get_param("~map_frame",  "map")
        self.base_frame = rospy.get_param("~base_frame", "base_footprint")
        fix_topic     = rospy.get_param("~fix_topic",     "/fix")
        heading_topic = rospy.get_param("~heading_topic", "/heading")

        # WGS84 → local TM 변환기
        self._transformer = Transformer.from_crs(
            "EPSG:4326",  # WGS84
            proj_str,
            always_xy=False  # input order: lat, lon
        )

        rot_deg = rospy.get_param("~map_rotation_deg", 0.0)
        self._cos_r = math.cos(math.radians(rot_deg))
        self._sin_r = math.sin(math.radians(rot_deg))
        self._apply_rot = (rot_deg != 0.0)
        if self._apply_rot:
            rospy.loginfo(f"[localization] 맵 회전 보정: {rot_deg:.3f}°")

        self._lat = self._lon = None
        self._yaw = 0.0
        self._has_fix = False

        self._tf_broadcaster = tf2_ros.TransformBroadcaster()
        self._pub = rospy.Publisher("/autonomous/pose", PoseStamped, queue_size=5)

        rospy.Subscriber(fix_topic,     NavSatFix,         self._fix_cb)
        rospy.Subscriber(heading_topic, QuaternionStamped, self._heading_cb)

        rospy.loginfo(f"[localization] fix={fix_topic}  heading={heading_topic}")
        rospy.loginfo(f"[localization] proj={proj_str[:60]}...")

    def _fix_cb(self, msg: NavSatFix):
        if msg.status.status < 0:
            return
        self._lat = msg.latitude
        self._lon = msg.longitude
        self._has_fix = True
        self._publish(msg.header.stamp)

    def _heading_cb(self, msg: QuaternionStamped):
        self._yaw = _quat_to_yaw(msg.quaternion)

    def _publish(self, stamp):
        if not self._has_fix:
            return

        # GPS(WGS84) → 로컬 TM 좌표 (meters)
        # Transformer with EPSG:4326: input = (lat, lon)
        x, y = self._transformer.transform(self._lat, self._lon)

        if self._apply_rot:
            x, y = (x * self._cos_r - y * self._sin_r,
                    x * self._sin_r + y * self._cos_r)

        quat = _yaw_to_quat(self._yaw + math.pi)

        # PoseStamped
        ps = PoseStamped()
        ps.header.stamp    = stamp
        ps.header.frame_id = self.map_frame
        ps.pose.position   = Point(x=x, y=y, z=0.0)
        ps.pose.orientation = quat
        self._pub.publish(ps)

        # TF: map → base_footprint
        tf_msg = TransformStamped()
        tf_msg.header.stamp    = stamp
        tf_msg.header.frame_id = self.map_frame
        tf_msg.child_frame_id  = self.base_frame
        tf_msg.transform.translation.x = x
        tf_msg.transform.translation.y = y
        tf_msg.transform.translation.z = 0.0
        tf_msg.transform.rotation = quat
        self._tf_broadcaster.sendTransform(tf_msg)


if __name__ == "__main__":
    try:
        LocalizationNode()
        rospy.spin()
    except rospy.ROSInterruptException:
        pass
