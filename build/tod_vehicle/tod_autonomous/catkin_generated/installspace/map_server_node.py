#!/usr/bin/env python3
"""
map_server_node — Lanelet2 OSM → ROS 토픽 발행

/autonomous/lane_path  (nav_msgs/Path,       latched) — 전체 중심선 (lane_follower 입력)
/autonomous/map_vis    (MarkerArray,          latched) — 좌/우 차선 경계 (RViz)
/autonomous/ll_graph   (MarkerArray,          latched) — 중심선 연결그래프 (RViz)
"""

import os
import sys
import math

import rospy
import rospkg
import numpy as np
from nav_msgs.msg import Path
from geometry_msgs.msg import PoseStamped, Point, Quaternion
from visualization_msgs.msg import Marker, MarkerArray
from std_msgs.msg import ColorRGBA

# ── lanelet2_parser 임포트 (catkin wrapper 우회) ──────────────────────
_scripts = os.path.join(
    rospkg.RosPack().get_path('tod_autonomous'), 'scripts')
if _scripts not in sys.path:
    sys.path.insert(0, _scripts)
from lanelet2_parser import Lanelet2Parser


def _yaw_to_quat(yaw):
    cy, sy = math.cos(yaw * 0.5), math.sin(yaw * 0.5)
    return Quaternion(x=0.0, y=0.0, z=sy, w=cy)


class MapServerNode:
    def __init__(self):
        rospy.init_node('map_server_node')

        osm_path   = rospy.get_param('~osm_path',     '')
        sample_ds  = rospy.get_param('~sample_ds',    0.5)
        self.frame = rospy.get_param('~map_frame',    'map')
        offset_x   = rospy.get_param('~map_offset_x', 0.0)
        offset_y   = rospy.get_param('~map_offset_y', 0.0)

        if not osm_path or not os.path.isfile(osm_path):
            rospy.logfatal(f'[map_server] osm_path 없음: "{osm_path}"')
            return

        rospy.loginfo(f'[map_server] 맵 로딩: {osm_path}  offset=({offset_x},{offset_y})')
        parser = Lanelet2Parser(osm_path, offset_x=offset_x, offset_y=offset_y)
        rospy.loginfo(f'[map_server] lanelet {len(parser.lanelets)}개 로딩 완료')

        pub_path = rospy.Publisher('/autonomous/lane_path', Path,
                                   queue_size=1, latch=True)
        pub_vis  = rospy.Publisher('/autonomous/map_vis',  MarkerArray,
                                   queue_size=1, latch=True)
        pub_cl   = rospy.Publisher('/autonomous/ll_graph', MarkerArray,
                                   queue_size=1, latch=True)

        pub_path.publish(self._build_path(parser, sample_ds))
        pub_vis.publish(self._build_boundary_markers(parser))
        pub_cl.publish(self._build_centerline_markers(parser))

        rospy.loginfo('[map_server] 토픽 발행 완료 (latched)')
        rospy.spin()

    # ------------------------------------------------------------------
    def _build_path(self, parser: Lanelet2Parser, ds: float) -> Path:
        """모든 lanelet 중심선을 ds 간격으로 리샘플 → nav_msgs/Path"""
        msg = Path()
        msg.header.stamp    = rospy.Time.now()
        msg.header.frame_id = self.frame

        raw_pts = parser.get_all_centerline_pts()
        if not raw_pts:
            return msg

        pts = [raw_pts[0]]
        for p in raw_pts[1:]:
            if math.hypot(p[0]-pts[-1][0], p[1]-pts[-1][1]) > 0.02:
                pts.append(p)

        accum = 0.0
        for i in range(1, len(pts)):
            dx = pts[i][0] - pts[i-1][0]
            dy = pts[i][1] - pts[i-1][1]
            seg = math.hypot(dx, dy)
            accum += seg
            if accum >= ds:
                accum = 0.0
                ps = PoseStamped()
                ps.header = msg.header
                ps.pose.position    = Point(x=pts[i][0], y=pts[i][1], z=0.0)
                ps.pose.orientation = _yaw_to_quat(math.atan2(dy, dx))
                msg.poses.append(ps)

        rospy.loginfo(f'[map_server] lane_path: {len(msg.poses)} 포인트')
        return msg

    # ------------------------------------------------------------------
    def _build_boundary_markers(self, parser: Lanelet2Parser) -> MarkerArray:
        """좌/우 차선 경계를 LINE_STRIP 마커로 발행"""
        ma  = MarkerArray()
        now = rospy.Time.now()

        for idx, (lpts, rpts) in enumerate(parser.get_left_right_boundaries()):
            for side, pts, color in [
                ('L', lpts, ColorRGBA(0.2, 0.85, 0.2, 0.9)),
                ('R', rpts, ColorRGBA(0.85, 0.85, 0.2, 0.9)),
            ]:
                if len(pts) < 2:
                    continue
                m = Marker()
                m.header.stamp    = now
                m.header.frame_id = self.frame
                m.ns      = f'boundary_{side}'
                m.id      = idx
                m.type    = Marker.LINE_STRIP
                m.action  = Marker.ADD
                m.scale.x = 0.12
                m.color   = color
                m.lifetime = rospy.Duration(0)
                m.points  = [Point(x=p[0], y=p[1], z=0.05) for p in pts]
                ma.markers.append(m)

        return ma

    # ------------------------------------------------------------------
    def _build_centerline_markers(self, parser: Lanelet2Parser) -> MarkerArray:
        """각 lanelet 중심선을 LINE_STRIP 마커로 발행"""
        ma  = MarkerArray()
        now = rospy.Time.now()

        for idx, cl in enumerate(parser.get_centerlines_per_lanelet()):
            if len(cl) < 2:
                continue
            m = Marker()
            m.header.stamp    = now
            m.header.frame_id = self.frame
            m.ns      = 'centerline'
            m.id      = idx
            m.type    = Marker.LINE_STRIP
            m.action  = Marker.ADD
            m.scale.x = 0.08
            m.color   = ColorRGBA(0.3, 0.6, 1.0, 0.5)
            m.lifetime = rospy.Duration(0)
            m.points  = [Point(x=p[0], y=p[1], z=0.08) for p in cl]
            ma.markers.append(m)

        return ma


if __name__ == '__main__':
    try:
        MapServerNode()
    except rospy.ROSInterruptException:
        pass
