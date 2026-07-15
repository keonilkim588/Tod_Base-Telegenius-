"""
xodr_parser.py — OpenDRIVE (.xodr) 도로 기준선 파서

지원 geometry 타입: line, arc, spiral(clothoid)
반환: list of (x, y, heading_rad) in xodr local coordinate frame
"""

import math
import xml.etree.ElementTree as ET
import numpy as np


def _line_sample(x0, y0, hdg, length, ds):
    pts = []
    s = 0.0
    while s < length:
        pts.append((x0 + math.cos(hdg) * s,
                    y0 + math.sin(hdg) * s,
                    hdg))
        s += ds
    return pts


def _arc_sample(x0, y0, hdg, length, curvature, ds):
    pts = []
    x, y, h = x0, y0, hdg
    s = 0.0
    while s < length:
        pts.append((x, y, h))
        x += math.cos(h) * ds
        y += math.sin(h) * ds
        h += curvature * ds
        s += ds
    return pts


def _spiral_sample(x0, y0, hdg, length, curv_start, curv_end, ds):
    """Clothoid (Euler spiral) — 수치 적분"""
    pts = []
    x, y, h = x0, y0, hdg
    k = curv_start
    dk = (curv_end - curv_start) / length if length > 0 else 0.0
    s = 0.0
    while s < length:
        pts.append((x, y, h))
        x += math.cos(h) * ds
        y += math.sin(h) * ds
        h += k * ds
        k += dk * ds
        s += ds
    return pts


def _parse_geometry(geo_elem, ds):
    s   = float(geo_elem.get('s', 0))
    x0  = float(geo_elem.get('x', 0))
    y0  = float(geo_elem.get('y', 0))
    hdg = float(geo_elem.get('hdg', 0))
    length = float(geo_elem.get('length', 0))

    line   = geo_elem.find('line')
    arc    = geo_elem.find('arc')
    spiral = geo_elem.find('spiral')

    if line is not None:
        return _line_sample(x0, y0, hdg, length, ds)
    elif arc is not None:
        curv = float(arc.get('curvature', 0))
        return _arc_sample(x0, y0, hdg, length, curv, ds)
    elif spiral is not None:
        cs = float(spiral.get('curvStart', 0))
        ce = float(spiral.get('curvEnd', 0))
        return _spiral_sample(x0, y0, hdg, length, cs, ce, ds)
    return []


def parse_xodr(xodr_path, ds=0.5):
    """
    xodr 파일에서 모든 도로의 기준선(reference line)을 샘플링.

    Returns:
        roads: dict {road_id: {'pts': [(x,y,hdg),...], 'length': float,
                                'predecessor': ..., 'successor': ...}}
    """
    tree = ET.parse(xodr_path)
    root = tree.getroot()

    roads = {}
    for road in root.findall('road'):
        rid    = road.get('id')
        length = float(road.get('length', 0))

        # predecessor / successor for connectivity
        link = road.find('link')
        pred = succ = None
        if link is not None:
            p = link.find('predecessor')
            s = link.find('successor')
            if p is not None:
                pred = (p.get('elementType'), p.get('elementId'), p.get('contactPoint'))
            if s is not None:
                succ = (s.get('elementType'), s.get('elementId'), s.get('contactPoint'))

        pts = []
        plan_view = road.find('planView')
        if plan_view is not None:
            for geo in plan_view.findall('geometry'):
                pts.extend(_parse_geometry(geo, ds))

        if pts:
            roads[rid] = {
                'pts':         pts,
                'length':      length,
                'predecessor': pred,
                'successor':   succ,
            }

    return roads


def build_ordered_path(roads, ds=0.5):
    """
    도로들을 연결 순서대로 이어서 단일 경로(waypoints) 반환.
    순환 트랙의 경우 시작점으로 돌아오는 루프를 구성.

    Returns:
        waypoints: np.ndarray shape (N, 3) — columns: x, y, heading_rad
    """
    if not roads:
        return np.zeros((0, 3))

    # 도로 연결 그래프 구성
    succ_map = {}  # road_id → successor road_id
    for rid, info in roads.items():
        if info['successor'] and info['successor'][0] == 'road':
            succ_map[rid] = info['successor'][1]

    # 시작 도로 선택: predecessor가 없는 도로 또는 첫 번째 도로
    start_id = None
    all_ids = set(roads.keys())
    successor_ids = set(succ_map.values())
    candidates = all_ids - successor_ids
    start_id = next(iter(candidates)) if candidates else next(iter(all_ids))

    # 연결 순서대로 순회
    visited = set()
    ordered_pts = []
    current = start_id

    while current and current not in visited:
        visited.add(current)
        if current in roads:
            pts = roads[current]['pts']
            ordered_pts.extend(pts)
        current = succ_map.get(current)

    # 남은 도로 (연결 안 된 것) 추가
    for rid, info in roads.items():
        if rid not in visited:
            ordered_pts.extend(info['pts'])

    if not ordered_pts:
        return np.zeros((0, 3))

    return np.array(ordered_pts, dtype=np.float64)  # (N, 3): x, y, hdg
