#!/usr/bin/env python3
"""
path_tracker_node — Pure Pursuit + 속도 P제어 → tod_msgs/ControlCmd

/autonomous/pose        (PoseStamped)
/autonomous/target_path (nav_msgs/Path)
→ /autonomous/control_cmd (tod_msgs/ControlCmd)
"""

import math
import rospy
import numpy as np
from nav_msgs.msg import Path
from geometry_msgs.msg import PoseStamped, Point, Quaternion
from visualization_msgs.msg import Marker
from std_msgs.msg import ColorRGBA, Header
from tod_msgs.msg import ControlCmd, RawControlCommand


# ControlCmd.control_type
TOD_CONTROL_VEL = 2


class PathTrackerNode:
    def __init__(self):
        rospy.init_node("path_tracker_node")

        self.wheelbase      = rospy.get_param("~wheelbase_m",          2.6)
        self.steer_ratio    = rospy.get_param("~steering_ratio",        15.0)
        self.max_steer_deg  = rospy.get_param("~max_steer_wheel_deg",   450.0)
        self.ld_min         = rospy.get_param("~min_lookahead_m",       3.0)
        self.ld_k           = rospy.get_param("~lookahead_speed_k",     0.5)
        self.target_spd     = rospy.get_param("~target_speed_mps",      3.0)
        self.max_spd        = rospy.get_param("~max_speed_mps",         8.0)
        self.speed_kp       = rospy.get_param("~speed_kp",              1.2)
        self.max_accel      = rospy.get_param("~max_accel_mps2",        1.0)
        self.max_decel      = rospy.get_param("~max_decel_mps2",        2.0)
        auto_cmd_topic      = rospy.get_param("~auto_cmd_topic",        "/autonomous/control_cmd")

        self._pose = None
        self._path = None
        self._cur_speed = 0.0

        self._pub_cmd     = rospy.Publisher(auto_cmd_topic, ControlCmd, queue_size=1)
        self._pub_la_vis  = rospy.Publisher("/autonomous/lookahead_vis", Marker, queue_size=1)

        rospy.Subscriber("/autonomous/pose",        PoseStamped, self._pose_cb)
        rospy.Subscriber("/autonomous/target_path", Path,        self._path_cb)

        # 차량 현재 속도 (ProbeVehicleData에서 수신)
        from tod_msgs.msg import ProbeVehicleData
        pvd_topic = rospy.get_param("~pvd_topic", "probe_vehicle_data")
        rospy.Subscriber(pvd_topic, ProbeVehicleData, self._pvd_cb)

        rospy.loginfo("[path_tracker] Pure Pursuit ready. "
                      f"wheelbase={self.wheelbase}m  steer_ratio={self.steer_ratio}")

        rospy.Timer(rospy.Duration(0.05), self._control_cb)  # 20 Hz

    # ------------------------------------------------------------------
    def _pose_cb(self, msg): self._pose = msg
    def _path_cb(self, msg): self._path = msg
    def _pvd_cb(self, msg):
        self._cur_speed = msg.velocity / 3.6  # km/h → m/s (uint8)

    # ------------------------------------------------------------------
    def _control_cb(self, _event):
        if self._pose is None or self._path is None or not self._path.poses:
            return

        px   = self._pose.pose.position.x
        py   = self._pose.pose.position.y
        yaw  = self._quat_to_yaw(self._pose.pose.orientation)

        # adaptive lookahead
        ld = max(self.ld_min, self.ld_min + self.ld_k * self._cur_speed)

        # lookahead point 탐색
        la_pt = self._find_lookahead(px, py, ld)
        if la_pt is None:
            self._publish_stop()
            return

        lx, ly = la_pt

        # lookahead 벡터를 차량 좌표계로 변환
        dx =  math.cos(-yaw) * (lx - px) - math.sin(-yaw) * (ly - py)
        dy =  math.sin(-yaw) * (lx - px) + math.cos(-yaw) * (ly - py)

        # Pure Pursuit 조향각 (road wheel, rad)
        actual_ld = math.hypot(dx, dy)
        if actual_ld < 0.1:
            return
        alpha = math.atan2(dy, dx)
        road_wheel_rad = math.atan2(2.0 * self.wheelbase * math.sin(alpha), actual_ld)

        # 조향휠 각도 변환 (degrees)
        steer_wheel_deg = math.degrees(road_wheel_rad) * self.steer_ratio
        steer_wheel_deg = max(-self.max_steer_deg, min(self.max_steer_deg, steer_wheel_deg))

        # 속도 P 제어 → 가속도 명령
        spd_err  = self.target_spd - self._cur_speed
        accel    = self.speed_kp * spd_err
        accel    = max(-self.max_decel, min(self.max_accel, accel))

        self._publish_cmd(steer_wheel_deg, accel)
        self._publish_la_marker(lx, ly)

    # ------------------------------------------------------------------
    def _find_lookahead(self, px, py, ld):
        """경로 상에서 lookahead 거리에 해당하는 점 탐색"""
        poses = self._path.poses
        # 가장 가까운 점 찾기
        min_d = float('inf')
        closest = 0
        for i, ps in enumerate(poses):
            d = math.hypot(ps.pose.position.x - px, ps.pose.position.y - py)
            if d < min_d:
                min_d, closest = d, i

        # closest 이후에서 lookahead 거리 이상인 첫 번째 점
        for i in range(closest, len(poses)):
            d = math.hypot(poses[i].pose.position.x - px,
                           poses[i].pose.position.y - py)
            if d >= ld:
                return poses[i].pose.position.x, poses[i].pose.position.y

        # 경로 끝에 도달 → 마지막 점 반환
        last = poses[-1].pose.position
        return last.x, last.y

    # ------------------------------------------------------------------
    def _publish_cmd(self, steer_deg, accel):
        cmd = ControlCmd()
        cmd.header.stamp       = rospy.Time.now()
        cmd.control_type       = TOD_CONTROL_VEL
        cmd.velocity           = float(self.target_spd)
        cmd.acceleration       = float(accel)
        cmd.control.steering_angle = float(steer_deg)
        cmd.control.steering_angle_velocity = 150.0
        cmd.remote_flag        = True
        self._pub_cmd.publish(cmd)

    def _publish_stop(self):
        cmd = ControlCmd()
        cmd.header.stamp       = rospy.Time.now()
        cmd.control_type       = TOD_CONTROL_VEL
        cmd.velocity           = 0.0
        cmd.acceleration       = -self.max_decel
        cmd.control.steering_angle = 0.0
        cmd.remote_flag        = True
        self._pub_cmd.publish(cmd)

    def _publish_la_marker(self, lx, ly):
        m = Marker()
        m.header.stamp    = rospy.Time.now()
        m.header.frame_id = "map"
        m.ns = "lookahead"; m.id = 0
        m.type   = Marker.SPHERE
        m.action = Marker.ADD
        m.pose.position    = Point(x=lx, y=ly, z=0.2)
        m.pose.orientation = Quaternion(w=1.0)
        m.scale.x = m.scale.y = m.scale.z = 0.8
        m.color   = ColorRGBA(0.0, 0.8, 1.0, 1.0)
        m.lifetime = rospy.Duration(0.2)
        self._pub_la_vis.publish(m)

    @staticmethod
    def _quat_to_yaw(q):
        siny = 2.0 * (q.w * q.z + q.x * q.y)
        cosy = 1.0 - 2.0 * (q.y * q.y + q.z * q.z)
        return math.atan2(siny, cosy)


if __name__ == "__main__":
    try:
        PathTrackerNode()
        rospy.spin()
    except rospy.ROSInterruptException:
        pass
