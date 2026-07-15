#!/usr/bin/env python3
"""
map_calibrator.py — GNSS 주행 데이터로 맵 회전 오프셋 계산

사용법:
  python3 map_calibrator.py <gnss.csv> [--osm <map.osm>] [--search 10] [--step 0.05]

gnss.csv 컬럼 형식 (헤더 자동 감지):
  - lat / latitude / Latitude  +  lon / longitude / Longitude
  - 헤더 없으면 첫 두 컬럼을 (위도, 경도) 로 간주

결과:
  최적 map_rotation_deg 값을 출력
  → roslaunch tod_autonomous tod_autonomous.launch map_rotation_deg:=<값>

원리:
  GNSS 트랙(진실)을 다양한 각도로 회전시키면서
  맵 중심선과의 평균 최근접 거리를 최소화하는 각도 탐색.
  TM 원점(lat_0, lon_0) 기준으로 회전 — 관심 영역이 원점 근방이므로 유효.
"""

import os
import sys
import math
import argparse

import numpy as np
from pyproj import Transformer

# ── 경로 설정 ──────────────────────────────────────────────────────────
_here = os.path.dirname(os.path.abspath(__file__))
if _here not in sys.path:
    sys.path.insert(0, _here)

try:
    import rospkg
    _pkg = rospkg.RosPack().get_path('tod_autonomous')
    _default_osm = os.path.join(_pkg, 'map', 'lanelet2_map.osm')
    _default_proj = (
        "+proj=tmerc +lat_0=36.7293749 +lon_0=127.442852 "
        "+k=1 +x_0=0 +y_0=0 +datum=WGS84 +units=m +no_defs"
    )
except Exception:
    _default_osm  = os.path.join(_here, '..', 'map', 'lanelet2_map.osm')
    _default_proj = (
        "+proj=tmerc +lat_0=36.7293749 +lon_0=127.442852 "
        "+k=1 +x_0=0 +y_0=0 +datum=WGS84 +units=m +no_defs"
    )

from lanelet2_parser import Lanelet2Parser


# ── CSV 로더 ───────────────────────────────────────────────────────────
def _load_gnss_csv(path: str):
    """CSV → [(lat, lon), ...]. 헤더 자동 감지."""
    import csv
    lat_col = lon_col = None
    rows = []

    with open(path, newline='') as f:
        sample = f.read(2048)
        f.seek(0)
        has_header = csv.Sniffer().has_header(sample)
        reader = csv.reader(f)

        if has_header:
            header = [h.strip().lower() for h in next(reader)]
            for i, h in enumerate(header):
                if h in ('lat', 'latitude', 'lat_deg', 'gnss_lat'):
                    lat_col = i
                if h in ('lon', 'longitude', 'lng', 'lon_deg', 'gnss_lon'):
                    lon_col = i
            if lat_col is None or lon_col is None:
                # fallback: 처음 두 숫자형 컬럼
                lat_col, lon_col = 0, 1
        else:
            lat_col, lon_col = 0, 1

        for row in reader:
            if not row:
                continue
            try:
                lat = float(row[lat_col])
                lon = float(row[lon_col])
                if abs(lat) <= 90 and abs(lon) <= 180:
                    rows.append((lat, lon))
            except (ValueError, IndexError):
                continue

    if not rows:
        raise ValueError(f"유효한 GPS 좌표를 찾지 못했습니다: {path}")
    return rows


# ── 좌표 변환 ──────────────────────────────────────────────────────────
def _to_tm(latlon_list, proj_str: str):
    """WGS84 (lat, lon) → TM (x, y) 배열 반환."""
    tf = Transformer.from_crs("EPSG:4326", proj_str, always_xy=False)
    pts = np.array([tf.transform(lat, lon) for lat, lon in latlon_list])
    return pts   # (N, 2)  col0=x, col1=y


# ── 서브샘플 ──────────────────────────────────────────────────────────
def _subsample(pts: np.ndarray, max_pts: int = 300) -> np.ndarray:
    """균등 인덱스 서브샘플."""
    if len(pts) <= max_pts:
        return pts
    idx = np.linspace(0, len(pts) - 1, max_pts, dtype=int)
    return pts[idx]


# ── 회전 ──────────────────────────────────────────────────────────────
def _rotate(pts: np.ndarray, deg: float) -> np.ndarray:
    """TM 원점(0,0) 기준 2D 회전."""
    rad = math.radians(deg)
    c, s = math.cos(rad), math.sin(rad)
    R = np.array([[c, -s], [s, c]])
    return pts @ R.T


# ── 최근접 거리 평균 ───────────────────────────────────────────────────
def _mean_nn_dist(query: np.ndarray, target: np.ndarray) -> float:
    """query 각 점에서 target 최근접점까지 거리의 평균 (brute-force)."""
    # (N,1,2) - (1,M,2) → (N,M)
    diff = query[:, None, :] - target[None, :, :]
    dists = np.sqrt((diff ** 2).sum(axis=2))
    return float(dists.min(axis=1).mean())


# ── 메인 캘리브레이션 ──────────────────────────────────────────────────
def calibrate(gnss_csv: str,
              osm_path: str   = _default_osm,
              proj_str: str   = _default_proj,
              search_deg: float = 10.0,
              step_deg: float   = 0.05,
              offset_x: float   = 0.0,
              offset_y: float   = 0.0,
              plot: bool         = False) -> float:

    # 1. GNSS 트랙 로드 & TM 변환
    print(f"[calibrator] GNSS 파일 로딩: {gnss_csv}")
    latlon = _load_gnss_csv(gnss_csv)
    gnss_tm = _to_tm(latlon, proj_str)
    gnss_sub = _subsample(gnss_tm, 300)
    print(f"[calibrator] GNSS 포인트: {len(latlon)}개 → 서브샘플 {len(gnss_sub)}개")

    # 2. 맵 중심선 로드
    print(f"[calibrator] 맵 로딩: {osm_path}")
    parser = Lanelet2Parser(osm_path, offset_x=offset_x, offset_y=offset_y)
    cl_pts = []
    for cl in parser.get_centerlines_per_lanelet():
        cl_pts.extend(cl)
    map_pts = np.array(cl_pts)
    map_sub = _subsample(map_pts, 2000)
    print(f"[calibrator] 맵 중심선 포인트: {len(map_pts)}개 → 서브샘플 {len(map_sub)}개")

    # 3. 회전 탐색
    angles = np.arange(-search_deg, search_deg + step_deg * 0.5, step_deg)
    costs  = np.zeros(len(angles))

    print(f"[calibrator] 회전 탐색: {-search_deg}° ~ +{search_deg}°, 간격 {step_deg}°  ({len(angles)}스텝)")
    for i, deg in enumerate(angles):
        rotated = _rotate(gnss_sub, deg)
        costs[i] = _mean_nn_dist(rotated, map_sub)

    best_idx = int(np.argmin(costs))
    best_deg = float(angles[best_idx])
    best_cost = float(costs[best_idx])

    # 4. 결과 출력
    print()
    print("=" * 55)
    print(f"  최적 회전각 : {best_deg:+.3f} °")
    print(f"  평균 잔차   : {best_cost:.3f} m")
    print("=" * 55)
    print()
    print("▶ 적용 방법:")
    print(f"  roslaunch tod_autonomous tod_autonomous.launch "
          f"standalone:=true map_rotation_deg:={best_deg:.3f}")
    print()
    print("  또는 tod_autonomous.launch 기본값 변경:")
    print(f'  <arg name="map_rotation_deg" default="{best_deg:.3f}"/>')
    print()

    # 5. 플롯 (선택)
    if plot:
        _plot(gnss_sub, map_sub, best_deg)

    return best_deg


def _plot(gnss_sub, map_sub, best_deg):
    try:
        import matplotlib.pyplot as plt
        fig, axes = plt.subplots(1, 2, figsize=(14, 6))

        # 보정 전
        axes[0].scatter(map_sub[:, 0], map_sub[:, 1],
                        s=1, c='steelblue', label='맵 중심선', alpha=0.5)
        axes[0].scatter(gnss_sub[:, 0], gnss_sub[:, 1],
                        s=5, c='orange', label='GNSS 트랙', zorder=3)
        axes[0].set_title('보정 전')
        axes[0].legend()
        axes[0].set_aspect('equal')
        axes[0].grid(True, alpha=0.3)

        # 보정 후
        gnss_rot = _rotate(gnss_sub, best_deg)
        axes[1].scatter(map_sub[:, 0], map_sub[:, 1],
                        s=1, c='steelblue', label='맵 중심선', alpha=0.5)
        axes[1].scatter(gnss_rot[:, 0], gnss_rot[:, 1],
                        s=5, c='orange', label=f'GNSS 보정 ({best_deg:+.2f}°)', zorder=3)
        axes[1].set_title(f'보정 후 (map_rotation_deg = {best_deg:.3f}°)')
        axes[1].legend()
        axes[1].set_aspect('equal')
        axes[1].grid(True, alpha=0.3)

        plt.tight_layout()
        plt.savefig('/tmp/map_calibration_result.png', dpi=150)
        print(f"  플롯 저장: /tmp/map_calibration_result.png")
        plt.show()
    except ImportError:
        print("  (matplotlib 없음 — 플롯 생략)")


# ── CLI ───────────────────────────────────────────────────────────────
if __name__ == '__main__':
    ap = argparse.ArgumentParser(description='맵 회전 캘리브레이션')
    ap.add_argument('gnss_csv',                     help='GNSS CSV 파일 경로')
    ap.add_argument('--osm',    default=_default_osm, help='OSM 맵 경로')
    ap.add_argument('--search', type=float, default=10.0,  help='탐색 범위 (±도, 기본 10)')
    ap.add_argument('--step',   type=float, default=0.05,  help='탐색 간격 (도, 기본 0.05)')
    ap.add_argument('--offset_x', type=float, default=0.0, help='맵 오프셋 X (m)')
    ap.add_argument('--offset_y', type=float, default=0.0, help='맵 오프셋 Y (m)')
    ap.add_argument('--plot',   action='store_true',        help='matplotlib 결과 플롯')
    args = ap.parse_args()

    if not os.path.isfile(args.gnss_csv):
        print(f"[오류] 파일 없음: {args.gnss_csv}", file=sys.stderr)
        sys.exit(1)
    if not os.path.isfile(args.osm):
        print(f"[오류] OSM 파일 없음: {args.osm}", file=sys.stderr)
        sys.exit(1)

    calibrate(
        gnss_csv  = args.gnss_csv,
        osm_path  = args.osm,
        search_deg= args.search,
        step_deg  = args.step,
        offset_x  = args.offset_x,
        offset_y  = args.offset_y,
        plot      = args.plot,
    )
