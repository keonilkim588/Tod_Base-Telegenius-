#!/usr/bin/env python3
"""
goal_manager_node — RViz 2D Nav Goal → 경로 계획 → /autonomous/planned_path

구독:
  /move_base_simple/goal  (PoseStamped)  — RViz '2D Nav Goal' 버튼
  /autonomous/pose        (PoseStamped)  — 현재 차량 위치
  /autonomous/cancel_goal (std_msgs/Bool) — 목적지 취소 (control_panel)
발행:
  /autonomous/planned_path (nav_msgs/Path)      — 계획된 경로 (빈 = 도착 or 취소)
  /autonomous/goal_vis     (Marker)             — 목적지 마커
  /autonomous/path_vis     (MarkerArray)        — 계획 경로 시각화
"""

import os
import sys
import math
import threading

import rospy
import rospkg
from nav_msgs.msg import Path
from geometry_msgs.msg import PoseStamped, Point, Quaternion
from visualization_msgs.msg import Marker, MarkerArray
from std_msgs.msg import ColorRGBA, Header, Bool

_scripts = os.path.join(
    rospkg.RosPack().get_path('tod_autonomous'), 'scripts')
if _scripts not in sys.path:
    sys.path.insert(0, _scripts)
from lanelet2_parser import Lanelet2Parser


def _yaw_to_quat(yaw):
    cy, sy = math.cos(yaw * 0.5), math.sin(yaw * 0.5)
    return Quaternion(x=0.0, y=0.0, z=sy, w=cy)


class GoalManagerNode:
    def __init__(self):
        rospy.init_node('goal_manager_node')

        osm_path       = rospy.get_param('~osm_path',       '')
        self.map_frame = rospy.get_param('~map_frame',      'map')
        offset_x       = rospy.get_param('~map_offset_x',   0.0)
        offset_y       = rospy.get_param('~map_offset_y',   0.0)
        self.goal_tol  = rospy.get_param('~goal_tolerance', 2.0)   # m

        if not osm_path or not os.path.isfile(osm_path):
            rospy.logfatal(f'[goal_manager] osm_path 없음: "{osm_path}"')
            return

        rospy.loginfo('[goal_manager] lanelet2 맵 로딩...')
        self._parser = Lanelet2Parser(osm_path, offset_x=offset_x, offset_y=offset_y)
        rospy.loginfo(f'[goal_manager] {len(self._parser.lanelets)} lanelets')

        self._lock        = threading.Lock()
        self._pose        = None
        self._goal        = None
        self._waypoints   = []   # [(x,y), ...]
        self._wp_idx      = 0    # 현재 추종 중인 waypoint 인덱스

        self._pub_path     = rospy.Publisher('/autonomous/planned_path',
                                             Path, queue_size=1)
        self._pub_goal_vis = rospy.Publisher('/autonomous/goal_vis',
                                             Marker, queue_size=1)
        self._pub_path_vis = rospy.Publisher('/autonomous/path_vis',
                                             MarkerArray, queue_size=1)

        rospy.Subscriber('/move_base_simple/goal',  PoseStamped, self._goal_cb)
        rospy.Subscriber('/autonomous/pose',        PoseStamped, self._pose_cb)
        rospy.Subscriber('/autonomous/cancel_goal', Bool,        self._cancel_cb)

        rospy.Timer(rospy.Duration(0.2), self._timer_cb)   # 5 Hz
        rospy.loginfo('[goal_manager] 준비 완료. RViz에서 "2D Nav Goal" 버튼으로 목적지 설정')
        rospy.spin()

    # ------------------------------------------------------------------
    def _cancel_cb(self, _msg: Bool):
        rospy.loginfo('[goal_manager] 목적지 취소')
        with self._lock:
            self._waypoints = []
            self._goal      = None
        self._pub_path.publish(Path())
        self._clear_goal_marker()
        self._pub_path_vis.publish(MarkerArray())

    def _pose_cb(self, msg: PoseStamped):
        with self._lock:
            self._pose = msg

    def _goal_cb(self, msg: PoseStamped):
        gx = msg.pose.position.x
        gy = msg.pose.position.y
        rospy.loginfo(f'[goal_manager] 새 목적지: ({gx:.1f}, {gy:.1f})')

        with self._lock:
            pose = self._pose

        if pose is None:
            rospy.logwarn('[goal_manager] 현재 위치 미수신. 목적지 무시')
            return

        sx = pose.pose.position.x
        sy = pose.pose.position.y
        wps = self._parser.plan_path(sx, sy, gx, gy)

        if not wps:
            rospy.logwarn('[goal_manager] 경로 계획 실패 (연결된 lanelet 없음)')
            return

        rospy.loginfo(f'[goal_manager] 경로 계획 성공: {len(wps)} waypoints')

        with self._lock:
            self._goal      = (gx, gy)
            self._waypoints = wps
            self._wp_idx    = 0

        self._publish_goal_marker(gx, gy)
        self._publish_path()

    # ------------------------------------------------------------------
    def _timer_cb(self, _event):
        with self._lock:
            if not self._waypoints or self._pose is None:
                return
            pose = self._pose
            wps  = self._waypoints
            goal = self._goal

        px = pose.pose.position.x
        py = pose.pose.position.y

        # 목적지 도착 확인
        if goal:
            d_goal = math.hypot(px - goal[0], py - goal[1])
            if d_goal < self.goal_tol:
                rospy.loginfo('[goal_manager] 목적지 도착! 경로 초기화')
                with self._lock:
                    self._waypoints = []
                    self._goal      = None
                self._pub_path.publish(Path())
                self._clear_goal_marker()
                self._pub_path_vis.publish(MarkerArray())
                return

        self._publish_path()

    # ------------------------------------------------------------------
    def _publish_path(self):
        with self._lock:
            wps = list(self._waypoints)
        if not wps:
            return

        msg = Path()
        msg.header.stamp    = rospy.Time.now()
        msg.header.frame_id = self.map_frame

        for i in range(len(wps)):
            ps = PoseStamped()
            ps.header = msg.header
            ps.pose.position = Point(x=wps[i][0], y=wps[i][1], z=0.0)
            if i + 1 < len(wps):
                dx = wps[i+1][0] - wps[i][0]
                dy = wps[i+1][1] - wps[i][1]
                ps.pose.orientation = _yaw_to_quat(math.atan2(dy, dx))
            else:
                ps.pose.orientation = Quaternion(w=1.0)
            msg.poses.append(ps)

        self._pub_path.publish(msg)
        self._pub_path_vis.publish(self._make_path_vis(wps))

    # ------------------------------------------------------------------
    def _make_path_vis(self, wps) -> MarkerArray:
        ma = MarkerArray()
        m  = Marker()
        m.header.stamp    = rospy.Time.now()
        m.header.frame_id = self.map_frame
        m.ns     = 'planned_path'
        m.id     = 0
        m.type   = Marker.LINE_STRIP
        m.action = Marker.ADD
        m.scale.x = 0.25
        m.color   = ColorRGBA(0.0, 0.5, 1.0, 0.9)
        m.lifetime = rospy.Duration(0.5)
        m.points = [Point(x=p[0], y=p[1], z=0.1) for p in wps]
        ma.markers.append(m)
        return ma

    def _publish_goal_marker(self, gx, gy):
        m = Marker()
        m.header.stamp    = rospy.Time.now()
        m.header.frame_id = self.map_frame
        m.ns     = 'goal'
        m.id     = 0
        m.type   = Marker.CYLINDER
        m.action = Marker.ADD
        m.pose.position    = Point(x=gx, y=gy, z=0.5)
        m.pose.orientation = Quaternion(w=1.0)
        m.scale.x = m.scale.y = 1.0
        m.scale.z = 1.0
        m.color   = ColorRGBA(1.0, 0.4, 0.0, 0.85)
        m.lifetime = rospy.Duration(0)
        self._pub_goal_vis.publish(m)

    def _clear_goal_marker(self):
        m = Marker()
        m.header.frame_id = self.map_frame
        m.ns = 'goal'; m.id = 0
        m.action = Marker.DELETE
        self._pub_goal_vis.publish(m)


if __name__ == '__main__':
    try:
        GoalManagerNode()
    except rospy.ROSInterruptException:
        pass
