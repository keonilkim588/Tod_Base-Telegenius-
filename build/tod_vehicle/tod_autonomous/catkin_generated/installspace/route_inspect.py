#!/usr/bin/env python3
"""
route_inspect — 녹화 경로 품질 분석 + follower 제어사이클 오프라인 재현

ROS·차량 없이 돈다. rosbag replay 는 1회에 2분이 걸리므로, 조향 이상의 원인을
찾을 때는 이쪽이 훨씬 빠르다. localization_node 와 동일한 heading 변환을 쓴다.

사용:
    python3 route_inspect.py <route_name> [--raw <raw.csv>]
    python3 route_inspect.py straight_a
"""
import argparse
import csv
import glob
import math
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import waypoint_lib as wl  # noqa: E402

ROUTES_ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                           '..', 'routes')
DEFAULT_SITE = 'ochang'


def analyze_route(route):
    ss, yw = route.ss(), route.yaws()
    kk = np.array([w.curvature for w in route.wps])
    vv = route.vs()
    P = route.xy()
    d = np.diff(ss)

    c = P.mean(0)
    _, _, vt = np.linalg.svd(P - c)
    ax = vt[0]
    perp = (P - c) @ np.array([-ax[1], ax[0]])
    dyaw = np.array([abs(math.degrees(wl.normalize_angle(yw[i + 1] - yw[i])))
                     for i in range(len(yw) - 1)])

    print('=' * 72)
    print(f' 경로: {route.name}')
    print('=' * 72)
    print(f'  점 {len(route)}   길이 {route.length():.3f} m   '
          f'평균간격 {route.mean_ds():.4f} m')
    print(f'  간격      최소 {d.min():.4f}  최대 {d.max():.4f} m')
    print(f'  곡률|κ|   평균 {np.abs(kk).mean():.5f}  최대 {np.abs(kk).max():.5f} 1/m'
          + (f'  (최소반경 {1.0 / np.abs(kk).max():.1f} m)'
             if np.abs(kk).max() > 1e-9 else '  (완전직선)'))
    print(f'  yaw 변화  평균 {dyaw.mean():.3f}°  최대 {dyaw.max():.3f}° / 점')
    print(f'  직선편차  RMS {np.sqrt((perp**2).mean()) * 100:.2f} cm  '
          f'최대 {np.abs(perp).max() * 100:.2f} cm')
    print(f'  속도      최대 {vv.max():.2f}  종점 {vv[-1]:.2f} m/s   '
          f'taper {int(np.sum(vv < vv.max() - 1e-6))}점')
    print(f'  proj      {route.proj_string[:58]}...')
    flags = [(i, w.flags) for i, w in enumerate(route.wps) if w.flags]
    print(f'  플래그    {flags if len(flags) < 12 else str(flags[:12]) + " ..."}')
    warns = route.validate()
    print(f'  검증      {warns if warns else "경고 없음"}')


def analyze_raw(raw):
    I = wl.RAW_IDX
    t, x, y = raw[:, I['t']], raw[:, I['x']], raw[:, I['y']]
    fq = raw[:, I['fix_quality']]
    dt, dd = np.diff(t), np.hypot(np.diff(x), np.diff(y))
    print('\n' + '=' * 72)
    print(' 원본 (raw)')
    print('=' * 72)
    print(f'  점 {len(raw)}   기록시간 {t[-1] - t[0]:.1f} s')
    print(f'  시간간격  중앙값 {np.median(dt):.3f}s  최대 {dt.max():.2f}s  '
          f'(>2s {int(np.sum(dt > 2.0))}개 = 정차)')
    print(f'  점 간격   평균 {dd.mean():.3f}  최소 {dd.min():.3f}  '
          f'최대 {dd.max():.3f} m')
    u, c = np.unique(fq.astype(int), return_counts=True)
    print(f'  fix_quality {dict(zip(u.tolist(), c.tolist()))}   '
          f'(4=RTK Fixed 가 최상, 5=Float 는 그보다 나쁨)')
    mv = dt < 1.0
    if mv.any():
        print(f'  주행구간  {dd[mv].sum():.1f} m / {dt[mv].sum():.1f} s '
              f'→ 평균 {dd[mv].sum() / max(dt[mv].sum(), 1e-9):.2f} m/s')


def estimate_heading_offset(raw):
    """HDT 장착 정렬 편의 추정. 개별 구간 접선은 노이즈가 커서 전역 기준으로 본다."""
    I = wl.RAW_IDX
    x, y, hdg = raw[:, I['x']], raw[:, I['y']], raw[:, I['heading_deg']]
    dt = np.diff(raw[:, I['t']])
    mv = np.where(dt < 1.0)[0]
    if len(mv) < 5:
        print('\n  heading_offset 추정: 주행 표본 부족')
        return

    P = np.stack([x, y], 1)
    c = P.mean(0)
    _, _, vt = np.linalg.svd(P - c)
    axis_deg = math.degrees(math.atan2(vt[0][1], vt[0][0])) % 360
    chord = math.degrees(math.atan2(y[-1] - y[0], x[-1] - x[0])) % 360
    if abs(wl.normalize_angle(math.radians(axis_deg - chord))) > math.pi / 2:
        axis_deg = (axis_deg + 180) % 360

    ang = np.radians([(90.0 - h) % 360.0 for h in hdg[mv]])   # HDT → ENU
    hdt = math.degrees(math.atan2(np.sin(ang).mean(), np.cos(ang).mean())) % 360
    off = math.degrees(wl.normalize_angle(math.radians(axis_deg - hdt)))

    print('\n' + '=' * 72)
    print(' heading_offset_deg 추정')
    print('=' * 72)
    print(f'  경로 주축(ENU) {axis_deg:.3f}°   HDT 원형평균 {hdt:.3f}°   '
          f'표준편차 {np.degrees(np.std(ang)):.3f}°')
    print(f'  편의 {off:+.3f}°  →  heading_offset_deg 권장 {-off:+.3f}')
    print(f'  미보정 시 상수 횡오차 {6.0 * abs(math.radians(off)) * 100:.1f} cm '
          f'(lookahead 6 m,  e_ss = L_d · psi_b)')


def simulate_follower(route, raw, wheelbase=2.6, ratio=15.0,
                      ld_min=3.0, ld_k=0.5, ld_max=12.0,
                      slew=200.0, rate=20.0, extend=True):
    """follower 제어사이클을 raw 궤적 위에서 재현."""
    I = wl.RAW_IDX
    xy, yaws, ss = route.xy(), route.yaws(), route.ss()
    ext = float(yaws[-1]) if extend else None
    dt = 1.0 / rate

    last_idx, sp = None, 0.0
    out = []
    for k in range(len(raw)):
        px, py = raw[k, I['x']], raw[k, I['y']]
        v = raw[k, I['speed_mps']]
        yaw = math.radians(90.0 - raw[k, I['heading_deg']])   # localization 과 동일

        idx = wl.closest_index(xy, px, py, hint=last_idx)
        last_idx = idx
        cte = wl.cross_track_error(xy, yaws, idx, px, py)
        ld = min(max(ld_min + ld_k * v, ld_min), ld_max)
        lx, ly, found = wl.lookahead_point(xy, idx, px, py, ld, extend_yaw=ext)
        delta = wl.pure_pursuit_steer(px, py, yaw, lx, ly, wheelbase)
        sw = wl.slew_limit(sp, math.degrees(delta) * ratio, slew, dt)
        sp = sw
        out.append((v, cte, math.degrees(delta), sw, float(found),
                    float(ss[-1] - ss[idx])))
    return np.array(out)


def report_sim(a, label):
    v, cte, rw, sw, fnd, rem = [a[:, i] for i in range(6)]
    mov = v > 0.5
    if not mov.any():
        print(f'  {label}: 주행 표본 없음')
        return
    print(f'  {label}')
    print(f'    CTE     RMS {np.sqrt((cte[mov]**2).mean()) * 100:6.2f} cm   '
          f'평균 {cte[mov].mean() * 100:+6.2f}   |최대| {np.abs(cte[mov]).max() * 100:6.2f} cm')
    print(f'    로드휠  |최대| {np.abs(rw[mov]).max():7.3f}°   '
          f'표준편차 {rw[mov].std():.3f}°')
    print(f'    조향휠  |최대| {np.abs(sw[mov]).max():7.2f}°')
    print(f'    lookahead 미발견 {int((fnd[mov] == 0).sum())} 표본')
    for lo, hi, nm in [(20, 1e9, '종점 20m 이전'), (5, 20, '종점 5~20m'),
                       (0, 5, '종점 5m 이내')]:
        m = mov & (rem >= lo) & (rem < hi)
        if m.sum():
            print(f'      {nm:14s} n={int(m.sum()):4d}  '
                  f'CTE RMS {np.sqrt((cte[m]**2).mean()) * 100:5.2f} cm  '
                  f'로드휠 |최대| {np.abs(rw[m]).max():6.3f}°')


def main():
    ap = argparse.ArgumentParser(description='경로 품질 분석 + follower 오프라인 재현')
    ap.add_argument('route', help='경로 이름 (routes/<site>/<name>.csv)')
    ap.add_argument('--site', default=DEFAULT_SITE,
                    help=f'부지 프로파일 (기본 {DEFAULT_SITE}). '
                         '--route-dir 을 주면 무시된다')
    ap.add_argument('--route-dir', default=None,
                    help='기본: routes/<site>')
    ap.add_argument('--raw', default=None, help='원본 CSV (기본: 최신 raw 자동 탐색)')
    ap.add_argument('--no-sim', action='store_true', help='follower 재현 생략')
    args = ap.parse_args()

    if args.route_dir is None:
        args.route_dir = os.path.join(ROUTES_ROOT, args.site)

    csv_path = os.path.join(args.route_dir, f'{args.route}.csv')
    if not os.path.isfile(csv_path):
        print(f'경로 없음: {csv_path}', file=sys.stderr)
        return 1
    route = wl.Route.load(csv_path)
    analyze_route(route)

    raw_path = args.raw
    if raw_path is None:
        cands = sorted(glob.glob(os.path.join(args.route_dir, 'raw',
                                              f'{args.route}_*_raw.csv')))
        raw_path = cands[-1] if cands else None
    if raw_path is None or not os.path.isfile(raw_path):
        print('\n  (원본 없음 — raw 분석/재현 생략)')
        return 0

    raw = np.loadtxt(raw_path, delimiter=',', skiprows=1, ndmin=2)
    analyze_raw(raw)
    estimate_heading_offset(raw)

    if not args.no_sim:
        print('\n' + '=' * 72)
        print(' follower 오프라인 재현')
        print('=' * 72)
        report_sim(simulate_follower(route, raw, extend=False),
                   '종점 가상연장 없음 (참고 — 종점에서 조향 발산)')
        print()
        report_sim(simulate_follower(route, raw, extend=True),
                   '종점 가상연장 있음 (현재 구현)')
    return 0


if __name__ == '__main__':
    sys.exit(main())
