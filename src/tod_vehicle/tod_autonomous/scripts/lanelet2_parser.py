#!/usr/bin/env python3
"""
lanelet2_parser.py — Lanelet2 OSM 파서 + Dijkstra 경로 계획
local_x / local_y 좌표를 그대로 사용 (map_offset_x/y 파라미터로 보정 가능)
"""

import xml.etree.ElementTree as ET
import math
import heapq

import numpy as np


class Lanelet2Parser:
    def __init__(self, osm_path, offset_x=0.0, offset_y=0.0):
        self.offset_x = offset_x
        self.offset_y = offset_y
        self.nodes = {}      # id → (x, y)
        self.ways  = {}      # id → [node_id, ...]
        self.lanelets = []   # list[dict]
        self.ll_by_id = {}   # id → dict

        self._parse(osm_path)
        self._build_centerlines()
        self._build_adjacency()

    # ------------------------------------------------------------------
    def _parse(self, path):
        tree = ET.parse(path)
        root = tree.getroot()

        for node in root.findall('.//node'):
            nid  = node.get('id')
            tags = {t.get('k'): t.get('v') for t in node.findall('tag')}
            if 'local_x' in tags and 'local_y' in tags:
                self.nodes[nid] = (
                    float(tags['local_x']) + self.offset_x,
                    float(tags['local_y']) + self.offset_y,
                )

        for way in root.findall('.//way'):
            self.ways[way.get('id')] = [nd.get('ref') for nd in way.findall('nd')]

        for rel in root.findall('.//relation'):
            tags = {t.get('k'): t.get('v') for t in rel.findall('tag')}
            if tags.get('type') == 'lanelet' and tags.get('subtype') == 'road':
                left = right = None
                for m in rel.findall('member'):
                    if m.get('role') == 'left':  left  = m.get('ref')
                    if m.get('role') == 'right': right = m.get('ref')
                if left and right:
                    ll = {
                        'id':          rel.get('id'),
                        'left':        left,
                        'right':       right,
                        'speed_limit': float(tags.get('speed_limit', 10.0)),
                        'centerline':  [],
                    }
                    self.lanelets.append(ll)
                    self.ll_by_id[ll['id']] = ll

    # ------------------------------------------------------------------
    def _build_centerlines(self):
        for ll in self.lanelets:
            lpts = [self.nodes[n] for n in self.ways.get(ll['left'],  []) if n in self.nodes]
            rpts = [self.nodes[n] for n in self.ways.get(ll['right'], []) if n in self.nodes]
            if not lpts or not rpts:
                continue

            n = max(len(lpts), len(rpts), 2)
            t = np.linspace(0.0, 1.0, n)

            def interp(pts, axis):
                return np.interp(t, np.linspace(0.0, 1.0, len(pts)),
                                 [p[axis] for p in pts])

            cx = (interp(lpts, 0) + interp(rpts, 0)) / 2.0
            cy = (interp(lpts, 1) + interp(rpts, 1)) / 2.0
            ll['centerline'] = list(zip(cx.tolist(), cy.tolist()))

    # ------------------------------------------------------------------
    def _build_adjacency(self):
        start_map = {}   # (left_first_node, right_first_node) → ll_id

        for ll in self.lanelets:
            lnodes = self.ways.get(ll['left'],  [])
            rnodes = self.ways.get(ll['right'], [])
            if lnodes and rnodes:
                ll['start_key'] = (lnodes[0],  rnodes[0])
                ll['end_key']   = (lnodes[-1], rnodes[-1])
                start_map[ll['start_key']] = ll['id']
            else:
                ll['start_key'] = ll['end_key'] = None

        self.successors = {}
        for ll in self.lanelets:
            succs = []
            if ll['end_key']:
                nxt = start_map.get(ll['end_key'])
                if nxt:
                    succs.append(nxt)
            self.successors[ll['id']] = succs

    # ------------------------------------------------------------------
    def get_all_centerline_pts(self):
        """전체 도로 중심선 포인트 (순서 없음, 시각화용)"""
        pts = []
        for ll in self.lanelets:
            pts.extend(ll['centerline'])
        return pts

    def get_left_right_boundaries(self):
        """(left_pts_list, right_pts_list) 쌍 리스트 — 차선 경계 시각화용"""
        result = []
        for ll in self.lanelets:
            lpts = [self.nodes[n] for n in self.ways.get(ll['left'],  []) if n in self.nodes]
            rpts = [self.nodes[n] for n in self.ways.get(ll['right'], []) if n in self.nodes]
            result.append((lpts, rpts))
        return result

    def get_centerlines_per_lanelet(self):
        """lanelet별 centerline 포인트 리스트"""
        return [ll['centerline'] for ll in self.lanelets]

    # ------------------------------------------------------------------
    def find_nearest_lanelet(self, x, y):
        """(x,y)에 가장 가까운 lanelet id"""
        best_id, best_d = None, float('inf')
        for ll in self.lanelets:
            for pt in ll['centerline']:
                d = (pt[0] - x) ** 2 + (pt[1] - y) ** 2
                if d < best_d:
                    best_d, best_id = d, ll['id']
        return best_id

    def plan_path(self, sx, sy, gx, gy):
        """
        Dijkstra 기반 경로 계획
        Returns: [(x, y), ...] centerline waypoints, 빈 리스트 = 경로 없음
        """
        start_ll = self.find_nearest_lanelet(sx, sy)
        goal_ll  = self.find_nearest_lanelet(gx, gy)
        if start_ll is None or goal_ll is None:
            return []
        if start_ll == goal_ll:
            return list(self.ll_by_id[start_ll]['centerline'])

        # Dijkstra
        INF = float('inf')
        dist = {ll['id']: INF for ll in self.lanelets}
        prev = {}
        dist[start_ll] = 0.0
        heap = [(0.0, start_ll)]

        while heap:
            d, cur = heapq.heappop(heap)
            if d > dist[cur]:
                continue
            if cur == goal_ll:
                break
            for nxt in self.successors.get(cur, []):
                cl = self.ll_by_id[nxt]['centerline']
                length = sum(
                    math.hypot(cl[i+1][0] - cl[i][0], cl[i+1][1] - cl[i][1])
                    for i in range(len(cl) - 1)
                ) if len(cl) > 1 else 1.0
                nd = d + length
                if nd < dist[nxt]:
                    dist[nxt] = nd
                    prev[nxt]  = cur
                    heapq.heappush(heap, (nd, nxt))

        if dist[goal_ll] == INF:
            return []

        # 역추적
        path_ids = []
        cur = goal_ll
        while cur in prev:
            path_ids.append(cur)
            cur = prev[cur]
        path_ids.append(start_ll)
        path_ids.reverse()

        # centerline 연결 (중복 끝점 제거)
        waypoints = []
        for lid in path_ids:
            cl = self.ll_by_id[lid]['centerline']
            if waypoints and cl:
                if math.hypot(waypoints[-1][0] - cl[0][0],
                              waypoints[-1][1] - cl[0][1]) < 0.05:
                    cl = cl[1:]
            waypoints.extend(cl)

        return waypoints
