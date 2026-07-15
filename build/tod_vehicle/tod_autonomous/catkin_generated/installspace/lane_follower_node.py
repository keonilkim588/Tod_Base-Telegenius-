#!/usr/bin/env python3
"""
lane_follower_node — 현재 위치 기반 전방 경로 추출 → /autonomous/target_path

우선순위:
  1. /autonomous/planned_path  (goal_manager 계획 경로) — 목적지 설정 시
  2. /autonomous/lane_path     (전체 루프)              — 루프 모드

/autonomous/pose    (PoseStamped)
→ /autonomous/target_path (nav_msgs/Path)
"""

import math
import rospy
import numpy as np
from nav_msgs.msg import Path
from geometry_msgs.msg import PoseStamped, Point, Quaternion
from visualization_msgs.msg import Marker
from std_msgs.msg import ColorRGBA


class LaneFollowerNode:
    def __init__(self):
        rospy.init_node('lane_follower_node')

        self.map_frame     = rospy.get_param('~map_frame',        'map')
        self.window        = rospy.get_param('~lookahead_window',  80)
        self.lane_offset_m = rospy.get_param('~lane_offset_m',     0.0)

        self._waypoints_loop    = None   # np.ndarray (N, 3): 루프 경로
        self._waypoints_planned = None   # np.ndarray (M, 3): 계획 경로 (목적지 모드)
        self._pose              = None

        self._pub_path    = rospy.Publisher('/autonomous/target_path',
                                            Path, queue_size=1)
        self._pub_closest = rospy.Publisher('/autonomous/closest_wp_vis',
                                            Marker, queue_size=1)

        rospy.Subscriber('/autonomous/lane_path',    Path,        self._loop_cb)
        rospy.Subscriber('/autonomous/planned_path', Path,        self._planned_cb)
        rospy.Subscriber('/autonomous/pose',         PoseStamped, self._pose_cb)

        rospy.loginfo('[lane_follower] 대기 중 (맵/포즈 수신 전)...')

    # ------------------------------------------------------------------
    def _loop_cb(self, msg: Path):
        if self._waypoints_loop is not None:
            return  # 한 번만 로드
        pts = [(p.pose.position.x, p.pose.position.y,
                self._quat_to_yaw(p.pose.orientation))
               for p in msg.poses]
        self._waypoints_loop = np.array(pts, dtype=np.float64)
        rospy.loginfo(f'[lane_follower] 루프 맵 수신: {len(pts)} waypoints')

    def _planned_cb(self, msg: Path):
        if not msg.poses:
            self._waypoints_planned = None
            rospy.loginfo('[lane_follower] 계획 경로 초기화 → 루프 모드')
            return
        pts = [(p.pose.position.x, p.pose.position.y,
                self._quat_to_yaw(p.pose.orientation))
               for p in msg.poses]
        self._waypoints_planned = np.array(pts, dtype=np.float64)
        rospy.loginfo(f'[lane_follower] 계획 경로 수신: {len(pts)} waypoints')

    def _pose_cb(self, msg: PoseStamped):
        self._pose = msg
        wps = self._active_waypoints()
        if wps is not None:
            self._publish_target(wps)

    # ------------------------------------------------------------------
    def _active_waypoints(self):
        if self._waypoints_planned is not None and len(self._waypoints_planned) > 0:
            return self._waypoints_planned
        return self._waypoints_loop

    def _publish_target(self, waypoints: np.ndarray):
        px = self._pose.pose.position.x
        py = self._pose.pose.position.y

        dx    = waypoints[:, 0] - px
        dy    = waypoints[:, 1] - py
        dists = dx * dx + dy * dy
        idx   = int(np.argmin(dists))

        is_loop = (self._waypoints_planned is None)
        N       = len(waypoints)

        if is_loop:
            indices = [(idx + i) % N for i in range(self.window)]
        else:
            # 계획 경로는 순환하지 않음 — 끝에 도달하면 마지막 점 유지
            end = min(idx + self.window, N)
            indices = list(range(idx, end))

        path_msg = Path()
        path_msg.header.stamp    = self._pose.header.stamp
        path_msg.header.frame_id = self.map_frame

        for i in indices:
            x, y, hdg = waypoints[i]

            if abs(self.lane_offset_m) > 0.01:
                x += -math.sin(hdg) * self.lane_offset_m
                y +=  math.cos(hdg) * self.lane_offset_m

            ps = PoseStamped()
            ps.header = path_msg.header
            ps.pose.position    = Point(x=x, y=y, z=0.0)
            ps.pose.orientation = self._yaw_to_quat(hdg)
            path_msg.poses.append(ps)

        self._pub_path.publish(path_msg)

        # 가장 가까운 waypoint 마커
        m = Marker()
        m.header           = path_msg.header
        m.ns = 'closest';  m.id = 0
        m.type             = Marker.SPHERE
        m.action           = Marker.ADD
        m.pose.position    = Point(x=float(waypoints[idx, 0]),
                                   y=float(waypoints[idx, 1]), z=0.15)
        m.pose.orientation = Quaternion(w=1.0)
        m.scale.x = m.scale.y = m.scale.z = 0.5
        m.color            = ColorRGBA(1.0, 0.5, 0.0, 1.0)
        m.lifetime         = rospy.Duration(0.5)
        self._pub_closest.publish(m)

    # ------------------------------------------------------------------
    @staticmethod
    def _quat_to_yaw(q):
        siny = 2.0 * (q.w * q.z + q.x * q.y)
        cosy = 1.0 - 2.0 * (q.y * q.y + q.z * q.z)
        return math.atan2(siny, cosy)

    @staticmethod
    def _yaw_to_quat(yaw):
        cy, sy = math.cos(yaw * 0.5), math.sin(yaw * 0.5)
        return Quaternion(x=0.0, y=0.0, z=sy, w=cy)


if __name__ == '__main__':
    try:
        LaneFollowerNode()
        rospy.spin()
    except rospy.ROSInterruptException:
        pass
