#!/usr/bin/env python3
"""rtk_track_viz — 주행 계측 CSV 를 좌표 궤적 + RTK 진단 리포트(HTML) 로 만든다.

입력은 rtk_survey_ros.py / rtk_survey_serial.py 가 쓴 CSV 로, 컬럼이 같아서
스택 가동/비가동 어느 쪽 계측이든 그대로 받는다:

    wall,utc,q,sats,hdop,alt,age,baseid,lat,lon,hdg,sog

출력은 외부 의존이 없는 self-contained HTML 한 장이다 (CDN·폰트·JS 라이브러리
없음). 궤적 지도는 routes/*.csv 중심선과 **같은 프레임**에 그려서 "어느 경로
구간에서 열화하는가" 를 바로 볼 수 있다.

★ 좌표 프레임
  routes/*.csv 의 x,y 는 회전·오프셋을 적용하지 않은 순수 tmerc 다 (실측 확인:
  세 경로 첫 점 모두 오차 0.000 m). waypoint_recorder 가 map_rotation_deg /
  map_offset_x/y 를 넘기지 않기 때문이다(waypoint_autonomous.launch 주석 참조).
  그래서 이 스크립트도 회전·오프셋 없이 tmerc 만 쓴다 — tod_autonomous.launch
  의 offset 을 여기서 적용하면 경로와 19 m 어긋난다.

★ covariance 를 이렇게 계산하는 이유
  /fix 의 position_covariance 는 libnmea_navsat_driver 가

      cov_xx = (hdop x epe(quality))^2                (driver.py:240)

  로 만든다. epe 는 GST 문장이 있을 때만 수신기 실측값이고, 이 수신기는
  GGA/RMC/HDT 세 문장만 내보내므로(docs/rtk_survey_2026-08-10.md) 항상
  quality 별 상수다. 즉 covariance 는 (quality, hdop) 의 결정론적 함수여서
  CSV 의 q·hdop 만으로 정확히 복원된다 — 계측 로거를 고칠 필요가 없다.
  gnssTest.bag 으로 대조 확인: cov_xx 0.000135 = (0.581 x 0.02)^2.

  ☆ 그래서 sigma 는 독립적인 정확도 측정이 아니다. 게다가 드라이버 기본 epe 가
  DGPS=0.1 m < Float=4.0 m 라서 **sigma 의 크기 순서가 품질 등급과 역전된다**
  (DGPS 가 Float 보다 40배 작게 나옴). 리포트에도 이 각주를 박아 둔다.

사용법
  python3 rtk_track_viz.py <survey.csv> [-o out.html] [--routes DIR]
"""
import argparse
import collections
import csv
import html
import json
import math
import os
import statistics

# ── 상수 ──────────────────────────────────────────────────────────────────
PROJ = ('+proj=tmerc +lat_0=36.7293749 +lon_0=127.442852 +k=1 +x_0=0 +y_0=0 '
        '+datum=WGS84 +units=m +no_defs')

# libnmea_navsat_driver 의 quality 별 기본 EPE (driver.py:91-96).
# 수신기가 GST 를 안 내보내므로 이 상수가 그대로 std_dev 로 쓰인다.
EPE = {0: 1000000.0, 1: 4.0, 2: 0.1, 4: 0.02, 5: 4.0, 6: 1000000.0, 9: 3.0}

HDOP_INVALID = 90.0     # 신호 상실 시 GGA hdop 이 99.99 로 채워진다
AGE_LIM = 2.0           # 넘으면 보정(RTCM) 링크 단절 (analyze 와 동일 기준)
HDOP_LIM = 0.8          # 넘으면 차폐·위성 기하 악화
MOVING = 0.5            # m/s. 이 아래는 정차로 본다
BUCKET = 0.25           # s. 다운샘플 버킷 (20 Hz -> 5 샘플당 1 점)

# 지도 궤적의 4 등급 색. 단일 색상 ordinal 램프(파랑 4단)를 먼저 썼는데
# 실사용에서 등급이 구분되지 않았다 — 램프는 CVD 에 안전하지만 지도 위
# 세그먼트끼리는 밝기 차이만으로 갈려서 눈에 안 걸린다. 그래서 서로 다른
# hue 로 바꾸고, 문서화된 categorical 슬롯 8개의 모든 4~5색 부분집합을
# all-pairs 로 전수 검증해 통과 조합을 골랐다(양 모드 전부 통과하는
# 조합은 없다 — palette.md 가 말한 "3 슬롯까지만 all-pairs" 그대로다).
#
# 채택: aqua / blue / yellow / status-critical
#   light  CVD 9.1  normal 22.9  (contrast WARN: aqua 2.74·yellow 2.11
#          -> relief 는 범례 + 품질 분포 표로 충족)
#   dark   CVD 7.2  normal 16.9  (CVD 가 6~8 WARN 밴드 -> 보조 인코딩 필수)
# dark 의 최악 쌍은 정확히 critical<->aqua = 상실<->Fixed 이고, 상실 궤적에는
# 굵기·파선·주기적 x 마커가 붙으므로 그 쌍이 형태로 갈린다. normal-vision
# floor(하드 게이트)는 양 모드 통과.
#
# 5 등급을 4 클래스로 접은 이유: 단독GPS(1)/WAAS(9)는 등급상 DGPS 아래라
# 별도 색이 필요하지만 5색은 어떤 조합도 게이트를 못 넘는다. 스킬의
# "tail 은 Other 로 접어라" 규칙대로 상실과 한 색에 묶고, x 마커 유무로
# 위치가 유효한 단독GPS 와 무효인 상실을 갈랐다. 품질 분포 표에는 q 별로
# 그대로 나오므로 정보는 잃지 않는다.
QCLASS = [
    # (q값들, 라벨, light, dark)
    ((4,),          'RTK Fixed',        '#1baf7a', '#199e70'),
    ((5,),          'RTK Float',        '#2a78d6', '#3987e5'),
    ((2,),          'DGPS',             '#eda100', '#c98500'),
    ((1, 9, 0, 6),  '단독 GPS·상실',    '#d03b3b', '#d03b3b'),
]
LOST_CLS = len(QCLASS) - 1      # 보조 인코딩(굵기·파선·x)을 받는 클래스
LOST_Q = (0, 6)                 # 그 중 위치가 무효인 값 — x 마커 대상
QNAME = {0: 'invalid', 1: '단독GPS', 2: 'DGPS', 4: 'RTK-Fixed',
         5: 'RTK-Float', 6: '추정(DR)', 9: 'WAAS'}


def _cls(q):
    """q -> QCLASS 인덱스. 모르는 값은 최악 클래스로 본다."""
    for i, (qs, _, _, _) in enumerate(QCLASS):
        if q in qs:
            return i
    return LOST_CLS


def _f(x, d=float('nan')):
    try:
        return float(x)
    except (TypeError, ValueError):
        return d


# ── 데이터 ────────────────────────────────────────────────────────────────
def load(path):
    from pyproj import Transformer
    tr = Transformer.from_crs('EPSG:4326', PROJ, always_xy=False)
    rows = []
    for r in csv.DictReader(open(path)):
        t = _f(r.get('wall'))
        la, lo = _f(r.get('lat')), _f(r.get('lon'))
        if math.isnan(t) or math.isnan(la) or math.isnan(lo):
            continue
        q = int(r['q'] or 0)
        hdop = _f(r.get('hdop'))
        x, y = tr.transform(la, lo)
        # hdop 이 무효(99.99)면 sigma 도 무효 — 스케일을 망치므로 nan 으로 둔다
        sig = (hdop * EPE.get(q, 4.0)
               if not math.isnan(hdop) and hdop < HDOP_INVALID else float('nan'))
        rows.append({
            't': t, 'q': q, 'c': _cls(q),
            'sats': int(_f(r.get('sats'), 0)),
            'hdop': hdop, 'age': _f(r.get('age')),
            'sig': sig, 'sog': _f(r.get('sog'), 0.0),
            'lat': la, 'lon': lo, 'x': x, 'y': y,
        })
    rows.sort(key=lambda r: r['t'])
    return rows


def load_routes(route_dir):
    """routes/*.csv 중심선. 계측과 같은 tmerc 프레임의 x,y 를 그대로 쓴다."""
    out = []
    if not os.path.isdir(route_dir):
        return out
    for fn in sorted(os.listdir(route_dir)):
        if not fn.endswith('.csv'):
            continue
        try:
            pts = [(float(a['x']), float(a['y']))
                   for a in csv.DictReader(open(os.path.join(route_dir, fn)))]
        except (KeyError, ValueError, OSError):
            continue
        if len(pts) > 1:
            out.append((fn[:-4], pts))
    return out


def downsample(rows):
    """0.25 s 버킷당 1 점. 대표값은 **최악값**(hdop 최대·sats 최소)을 쓰고,
    버킷 안에서 품질이 바뀌면 전이를 잃지 않도록 그 경계를 살린다."""
    out = []
    for r in rows:
        k = int(r['t'] / BUCKET)
        if out and out[-1]['_k'] == k and out[-1]['c'] == r['c']:
            p = out[-1]
            # 최악값 유지 — 스파이크를 평균으로 지우지 않는다
            if not math.isnan(r['hdop']) and (math.isnan(p['hdop'])
                                              or r['hdop'] > p['hdop']):
                p['hdop'], p['sig'] = r['hdop'], r['sig']
            if r['sats'] < p['sats']:
                p['sats'] = r['sats']
            if not math.isnan(r['age']) and (math.isnan(p['age'])
                                             or r['age'] > p['age']):
                p['age'] = r['age']
            continue
        d = dict(r)
        d['_k'] = k
        out.append(d)
    return out


def episodes(rows):
    """비-Fixed 연속 구간. dt 는 샘플 간격에서 직접 재서 20 Hz 를 가정하지 않는다."""
    out, cur = [], None
    for i, r in enumerate(rows):
        dt = (rows[i + 1]['t'] - r['t']) if i + 1 < len(rows) else 0.0
        dt = dt if 0 < dt < 1.0 else 0.05
        if r['q'] != 4:
            if cur is None:
                cur = {'t0': r['t'], 'q': collections.Counter(), 'hdop': 0.0,
                       'age': 0.0, 'lost': 0.0, 'dist': 0.0,
                       'x': r['x'], 'y': r['y']}
            cur['t1'] = r['t'] + dt
            cur['q'][r['q']] += 1
            if not math.isnan(r['hdop']) and r['hdop'] < HDOP_INVALID:
                cur['hdop'] = max(cur['hdop'], r['hdop'])
            if not math.isnan(r['age']):
                cur['age'] = max(cur['age'], r['age'])
            if r['q'] in (0, 6):
                cur['lost'] += dt
            cur['dist'] += r['sog'] * dt
        elif cur:
            out.append(cur)
            cur = None
    if cur:
        out.append(cur)
    for e in out:
        e['len'] = e['t1'] - e['t0']
    return out


def verdict(e):
    if e['age'] > AGE_LIM:
        return ('보정링크 단절', 'age %.1f s' % e['age'])
    if e['lost'] > 0:
        return ('신호 상실', '%.1f s 차폐' % e['lost'])
    if e['hdop'] > HDOP_LIM:
        return ('기하 악화', 'HDOP %.2f' % e['hdop'])
    return ('지표 정상', '멀티패스/RF 의심')


# ── SVG 헬퍼 ──────────────────────────────────────────────────────────────
def _envelope(ts, vals, t0, t1, cols, worst=max):
    """픽셀 열마다 **최악값** 하나로 줄인다.

    20 Hz 원본을 그대로 그리면 age(0.5~1.5 s 를 매 샘플 오르내림)가 세로선
    밭이 되어 아무것도 읽을 수 없다. 진단에서 필요한 건 "이 시점의 최악이
    임계를 넘었는가" 이므로 평균이 아니라 max(위성 수는 min)를 남긴다.
    """
    span = max(t1 - t0, 1e-9)
    acc = [None] * cols
    for t, v in zip(ts, vals):
        if math.isnan(v):
            continue
        k = int((t - t0) / span * (cols - 1))
        k = max(0, min(cols - 1, k))
        acc[k] = v if acc[k] is None else worst(acc[k], v)
    return acc


def _spark(vals, ts, w, h, lim=None, lo=None, hi=None, worst=max, cols=490):
    """단일 시리즈 미니 차트. (path, ylo, yhi, limy, clipped) 반환.

    yhi 를 넘는 값은 상한에 클램프하고 clipped 로 몇 개인지 알려준다 —
    스파이크 하나가 축 전체를 지배해서 정상 구간이 납작해지는 것을 막는다.
    """
    good = [v for v in vals if not math.isnan(v)]
    if not good:
        return '', 0.0, 1.0, None, 0
    t0, t1 = ts[0], ts[-1]
    # 열이 샘플보다 많으면 빈 열이 생겨 선이 점선처럼 끊긴다 (짧은 주행에서
    # 실제로 발생: 42 s / 837 샘플을 490 열에 넣으면 열당 1.7 샘플).
    cols = max(2, min(cols, len(good) // 2))
    env = _envelope(ts, vals, t0, t1, cols, worst)
    evals = [v for v in env if v is not None]
    if not evals:
        return '', 0.0, 1.0, None, 0
    ylo = lo if lo is not None else min(evals)
    yhi = hi if hi is not None else max(evals)
    if yhi - ylo < 1e-9:
        yhi = ylo + 1.0
    clipped = sum(1 for v in evals if v > yhi)

    # 상하 여백. 값이 상수면(위성 수가 12 로 고정 등) 라인이 축 경계에
    # 딱 붙어 선 굵기의 절반이 잘려 나간다 — 눈으로 보면 사라진 것처럼 된다.
    pad = 3.0

    def py(v):
        return (h - pad) - (v - ylo) / (yhi - ylo) * (h - 2 * pad)

    # 빈 열 1~2 개는 리샘플 격자가 샘플과 어긋나서 생기는 틈이므로 이어 붙이고,
    # 3 열 이상 연속으로 비면 진짜 결측(age 필드가 비는 구간 등)이라 끊는다.
    # 구분하지 않으면 정상 구간이 점선으로 보인다 (짧은 주행에서 실제로 발생).
    GAP_BREAK = 3
    segs, cur, gap = [], [], 0
    for k, v in enumerate(env):
        if v is None:
            gap += 1
            continue
        if cur and gap >= GAP_BREAK:
            if len(cur) > 1:
                segs.append(cur)
            cur = []
        gap = 0
        cur.append('%.1f,%.2f' % (k / (cols - 1) * w,
                                  py(max(ylo, min(yhi, v)))))
    if len(cur) > 1:
        segs.append(cur)
    path = ' '.join('M' + ' L'.join(s) for s in segs)
    limy = py(lim) if (lim is not None and ylo <= lim <= yhi) else None
    return path, ylo, yhi, limy, clipped


def _fmt(v, n=2):
    return '–' if (v is None or (isinstance(v, float) and math.isnan(v))) \
        else f'%.{n}f' % v


# ── HTML ──────────────────────────────────────────────────────────────────
def build(rows, routes, src_name):
    ds = downsample(rows)
    n = len(rows)
    dur = rows[-1]['t'] - rows[0]['t']
    hz = n / dur if dur > 0 else 0.0
    qc = collections.Counter(r['q'] for r in rows)
    fixed_pct = 100.0 * qc.get(4, 0) / n
    eps = episodes(rows)
    ep_sorted = sorted(eps, key=lambda e: -e['len'])
    ages = [r['age'] for r in rows if not math.isnan(r['age'])]
    sats = [r['sats'] for r in rows]
    hdops = [r['hdop'] for r in rows
             if not math.isnan(r['hdop']) and r['hdop'] < HDOP_INVALID]
    moving = [r for r in rows if r['sog'] > MOVING]
    nonfixed_s = sum(e['len'] for e in eps)

    # ── 지도 geometry ───────────────────────────────────────────────────
    xs = [r['x'] for r in ds]
    ys = [r['y'] for r in ds]
    for _, pts in routes:
        xs += [p[0] for p in pts]
        ys += [p[1] for p in pts]
    pad = max(8.0, 0.04 * max(max(xs) - min(xs), max(ys) - min(ys)))
    x0, x1 = min(xs) - pad, max(xs) + pad
    y0, y1 = min(ys) - pad, max(ys) + pad
    vw, vh = x1 - x0, y1 - y0

    def mx(x):
        return x - x0

    def my(y):
        return y1 - y          # 북쪽이 위

    # 품질 런별 polyline — 세그먼트를 병합해서 노드 수를 줄인다
    runs, cur = [], None
    for p in ds:
        if cur is None or cur[0] != p['c']:
            if cur and len(cur[1]) > 1:
                runs.append(cur)
            # 런 경계를 이어 붙여 선이 끊기지 않게 이전 점을 물려준다
            seed = [cur[1][-1]] if cur and cur[1] else []
            cur = (p['c'], seed)
        cur[1].append('%.2f,%.2f' % (mx(p['x']), my(p['y'])))
    if cur and len(cur[1]) > 1:
        runs.append(cur)

    route_paths = ''.join(
        '<path class="route" d="M%s"/>' % ' L'.join(
            '%.2f,%.2f' % (mx(px), my(py)) for px, py in pts)
        for _, pts in routes)

    track_paths = ''.join(
        '<path class="q%d%s" d="M%s"/>'
        % (c, ' qlost' if c == LOST_CLS else '', ' L'.join(pts))
        for c, pts in runs)

    # 상실 지점 x 마커. 다크 모드에서 critical<->aqua 가 CVD WARN 밴드(7.2)라
    # 이 형태 단서가 그 쌍의 보조 인코딩 역할을 한다 — 구간마다 1 개만 찍으면
    # 긴 상실 구간이 색만으로 남으므로 25 m 간격으로 반복해서 찍는다.
    lost_pts, last = [], None
    for p in ds:
        if p['q'] not in LOST_Q:
            continue
        if last is None or math.hypot(p['x'] - last[0], p['y'] - last[1]) > 25:
            lost_pts.append(p)
            last = (p['x'], p['y'])
    lost_marks = ''.join(
        '<path class="lost" d="M%.1f,%.1f l-3.4,-3.4 m3.4,3.4 l3.4,3.4 '
        'm-3.4,-3.4 l-3.4,3.4 m3.4,-3.4 l3.4,-3.4"/>'
        % (mx(p['x']), my(p['y'])) for p in lost_pts)

    # ── 시계열 4 패널 ───────────────────────────────────────────────────
    SW, SH = 980.0, 96.0
    ts = [p['t'] for p in ds]
    hd_vals = [float('nan') if (math.isnan(p['hdop'])
                               or p['hdop'] >= HDOP_INVALID)
               else p['hdop'] for p in ds]
    # 축 상한은 임계의 몇 배로 잘라 정상 구간이 납작해지는 것을 막는다.
    # 잘린 개수는 패널에 적고, 실제 최대값은 stat 과 에피소드 표에 남는다.
    panels = [
        # 제목, key, 값, 임계, ylo, yhi, 단위, 소수, 최악방향
        ('위성 수', 'sats', [float(p['sats']) for p in ds], None, 0.0, None,
         '개', 0, min),
        ('HDOP', 'hdop', hd_vals, HDOP_LIM, 0.0, HDOP_LIM * 5, '', 2, max),
        ('보정 age', 'age', [p['age'] for p in ds], AGE_LIM, 0.0,
         AGE_LIM * 1.5, 's', 1, max),
        ('σ (수평, 파생값)', 'sig', [p['sig'] for p in ds], None, 0.0,
         None, 'm', 3, max),
    ]
    panel_html = []
    for title, key, vals, lim, lo, hi, unit, dec, worst in panels:
        good = [v for v in vals if not math.isnan(v)]
        # σ 는 품질별 상수 epe 때문에 계단형이라 p98 로 잘라야 형태가 보인다
        if key == 'sig' and good:
            hi = sorted(good)[int(len(good) * 0.98)] * 1.15 or None
        path, ylo, yhi, limy, clipped = _spark(vals, ts, SW, SH, lim, lo, hi,
                                              worst)
        if good:
            ext = min(good) if worst is min else max(good)
            stat = '중앙 %s / %s %s %s' % (
                _fmt(statistics.median(good), dec),
                '최소' if worst is min else '최대', _fmt(ext, dec), unit)
        else:
            stat = '데이터 없음'
        limline = ('<line class="limit" x1="0" y1="%.2f" x2="%.1f" y2="%.2f"/>'
                   % (limy, SW, limy) if limy is not None else '')
        limtag = ('<span class="limtag" style="top:%.1f%%">기준 %s%s</span>'
                  % (100.0 * limy / SH, _fmt(lim, dec),
                     (' ' + unit) if unit else '')
                  if limy is not None else '')
        cliptag = ('<span class="cliptag">축 상한 %s 초과 %d 열 클리핑</span>'
                   % (_fmt(yhi, dec), clipped) if clipped else '')
        panel_html.append(f'''
      <figure class="panel">
        <figcaption><span class="ptitle">{html.escape(title)}</span>
          <span class="pstat">{html.escape(stat)}</span></figcaption>
        <div class="plot">
          <svg viewBox="0 0 {SW:.0f} {SH:.0f}" preserveAspectRatio="none"
               class="spark" data-key="{key}" role="img"
               aria-label="{html.escape(title)} 시계열 (최악값 포락선)">
            <line class="grid" x1="0" y1="{SH / 2:.1f}" x2="{SW:.0f}"
                  y2="{SH / 2:.1f}"/>
            {limline}
            <path class="series" d="{path}"/>
            <line class="cross" x1="0" y1="0" x2="0" y2="{SH:.0f}"
                  style="display:none"/>
          </svg>
          <span class="ytop">{_fmt(yhi, dec)}</span>
          <span class="ybot">{_fmt(ylo, dec)}</span>
          {limtag}{cliptag}
        </div>
      </figure>''')

    # ── 표 ──────────────────────────────────────────────────────────────
    # q 값 순(2,4,5,6)이 아니라 **품질 등급 순**으로 세운다 — 값 순서는
    # Fixed 가 DGPS 아래로 내려가서 표가 등급표로 읽히지 않는다.
    qorder = [q for qs, _, _, _ in QCLASS for q in qs if qc.get(q)]
    qrows = ''.join(
        '<tr><td><span class="sw q%d"></span>%s</td><td>%d</td>'
        '<td>%.2f%%</td><td>%.1f</td></tr>'
        % (_cls(q), html.escape(QNAME.get(q, str(q))), qc[q],
           100.0 * qc[q] / n, qc[q] / hz if hz else 0.0)
        for q in qorder)

    eprows = ''.join(
        '<tr><td>%.1f</td><td>%.2f</td><td>%.0f</td><td>%s</td><td>%s</td>'
        '<td><b>%s</b> <span class="dim">%s</span></td></tr>'
        % (e['t0'], e['len'], e['dist'], _fmt(e['hdop']), _fmt(e['age'], 1),
           html.escape(verdict(e)[0]), html.escape(verdict(e)[1]))
        for e in ep_sorted[:40])

    vc = collections.Counter(verdict(e)[0] for e in eps)
    vsum = ' · '.join('%s %d건' % (k, v) for k, v in vc.most_common())

    legend = ''.join(
        '<span class="lg"><span class="sw q%d"></span>%s'
        '<span class="dim">%.1f%%</span></span>'
        % (i, html.escape(lab),
           100.0 * sum(qc.get(q, 0) for q in qs) / n)
        for i, (qs, lab, _, _) in enumerate(QCLASS)
        if sum(qc.get(q, 0) for q in qs))

    # 호버용 데이터 — 배열로 보내 JSON 크기를 줄인다
    hov = [[round(p['t'], 2), round(mx(p['x']), 1), round(my(p['y']), 1),
            p['q'], p['sats'],
            None if math.isnan(p['hdop']) or p['hdop'] >= HDOP_INVALID
            else round(p['hdop'], 2),
            None if math.isnan(p['age']) else round(p['age'], 1),
            None if math.isnan(p['sig']) else round(p['sig'], 3),
            round(p['sog'] * 3.6, 1), round(p['lat'], 7), round(p['lon'], 7)]
           for p in ds]

    css_q = '\n'.join(
        '  .q%d{--qc:%s}' % (i, lt) for i, (_, _, lt, _) in enumerate(QCLASS))
    css_q_dark = '\n'.join(
        '    .q%d{--qc:%s}' % (i, dk) for i, (_, _, _, dk) in enumerate(QCLASS))

    return f'''<title>RTK 주행 궤적 리포트 — {html.escape(src_name)}</title>
<style>
:root{{
  color-scheme: light;
  --page:#f9f9f7; --surface:#fcfcfb; --ink:#0b0b0b; --ink2:#52514e;
  --muted:#898781; --grid:#e1e0d9; --axis:#c3c2b7;
  --series:#2a78d6; --critical:#d03b3b;
  --border:rgba(11,11,11,0.10);
  --sans:system-ui,-apple-system,"Segoe UI",sans-serif;
{css_q}
}}
@media (prefers-color-scheme:dark){{
  :root:not([data-theme="light"]){{
    color-scheme: dark;
    --page:#0d0d0d; --surface:#1a1a19; --ink:#ffffff; --ink2:#c3c2b7;
    --muted:#898781; --grid:#2c2c2a; --axis:#383835;
    --series:#3987e5; --critical:#d03b3b;
    --border:rgba(255,255,255,0.10);
{css_q_dark}
  }}
}}
:root[data-theme="dark"]{{
  color-scheme: dark;
  --page:#0d0d0d; --surface:#1a1a19; --ink:#ffffff; --ink2:#c3c2b7;
  --muted:#898781; --grid:#2c2c2a; --axis:#383835;
  --series:#3987e5; --critical:#d03b3b;
  --border:rgba(255,255,255,0.10);
{css_q_dark}
}}
*{{box-sizing:border-box}}
body{{margin:0;background:var(--page);color:var(--ink);font-family:var(--sans);
  font-size:14px;line-height:1.5}}
.wrap{{max-width:1120px;margin:0 auto;padding:28px 20px 64px}}
h1{{font-size:19px;font-weight:650;margin:0 0 4px}}
h2{{font-size:14px;font-weight:650;margin:34px 0 10px;
  padding-bottom:7px;border-bottom:1px solid var(--border)}}
.sub{{color:var(--muted);font-size:12.5px;margin:0 0 22px}}
.dim{{color:var(--muted);font-weight:400}}

.tiles{{display:grid;gap:10px;
  grid-template-columns:repeat(auto-fit,minmax(150px,1fr))}}
.tile{{background:var(--surface);border:1px solid var(--border);
  border-radius:9px;padding:13px 15px}}
.tile .k{{font-size:11.5px;color:var(--muted);letter-spacing:.02em}}
.tile .v{{font-size:25px;font-weight:600;margin-top:3px}}
.tile .v small{{font-size:13px;font-weight:500;color:var(--ink2)}}
.tile .n{{font-size:11.5px;color:var(--muted);margin-top:2px}}

.card{{background:var(--surface);border:1px solid var(--border);
  border-radius:9px;padding:14px}}
.legend{{display:flex;flex-wrap:wrap;gap:7px 18px;align-items:center;
  margin-bottom:11px;font-size:12.5px}}
.lg{{display:inline-flex;align-items:center;gap:6px}}
.sw{{width:11px;height:11px;border-radius:3px;background:var(--qc);
  display:inline-block;flex:0 0 auto}}
.lg .dim{{font-variant-numeric:tabular-nums}}
.lost-key{{color:var(--critical);font-weight:700}}

.mapbox{{position:relative;overflow-x:auto}}
svg.map{{display:block;width:100%;height:auto;max-height:74vh;
  touch-action:none}}
/* 녹화 경로는 궤적이 지나갈 '띠' 로 깔린다 — 얇게 그리면 궤적에 완전히
   덮여 안 보인다 (실측 확인). 궤적보다 먼저 그려 아래에 둔다. */
.route{{fill:none;stroke:var(--axis);stroke-width:9;stroke-linejoin:round;
  stroke-linecap:round;opacity:.42;vector-effect:non-scaling-stroke}}
svg.map path[class^="q"]{{fill:none;stroke:var(--qc);stroke-width:2.6;
  stroke-linecap:round;stroke-linejoin:round;
  vector-effect:non-scaling-stroke}}
/* 상실 궤적의 보조 인코딩. 다크에서 critical<->Fixed 가 CVD 7.2(6~8 WARN
   밴드)라 색만으로는 부족하고, 이 굵기+파선이 형태 단서가 된다. */
svg.map path.qlost{{stroke-width:4;stroke-dasharray:7 4;
  stroke-linecap:butt}}
.lost{{fill:none;stroke:var(--critical);stroke-width:2;
  vector-effect:non-scaling-stroke}}
#cursor{{fill:none;stroke:var(--ink);stroke-width:2;
  vector-effect:non-scaling-stroke}}
/* 스케일바는 JS 가 실제 렌더 배율(getScreenCTM)로 그린다. SVG 안에 두면
   두 가지가 깨진다: <text> 가 viewBox 단위(=미터)로 렌더돼 글자가 수십 미터
   크기가 되고, preserveAspectRatio="meet" 로 중앙 정렬된 그림의 좌표는
   컨테이너의 % 위치와 어긋난다(선 따로 글자 따로 놓임). */
.scalewrap{{position:absolute;left:12px;bottom:10px;pointer-events:none;
  font-size:11.5px;color:var(--ink2);font-variant-numeric:tabular-nums}}
.scalerule{{height:6px;border:1.5px solid var(--ink2);border-top:0;
  margin-bottom:3px}}

.panel{{margin:0 0 14px}}
.panel figcaption{{display:flex;justify-content:space-between;
  align-items:baseline;font-size:12px;margin-bottom:3px}}
.ptitle{{font-weight:600}}
.pstat{{color:var(--muted);font-variant-numeric:tabular-nums}}
/* 라벨은 플롯 위에 절대배치한다. preserveAspectRatio="none" 이라 SVG 안의
   텍스트는 가로로 늘어나고, 음수 마진으로 얹으면 데이터 라인과 겹친다. */
.plot{{position:relative;padding-left:44px}}
svg.spark{{display:block;width:100%;height:78px}}
.series{{fill:none;stroke:var(--series);stroke-width:2;
  vector-effect:non-scaling-stroke}}
.grid{{stroke:var(--grid);stroke-width:1;vector-effect:non-scaling-stroke}}
.limit{{stroke:var(--critical);stroke-width:1;
  vector-effect:non-scaling-stroke}}
.cross{{stroke:var(--ink);stroke-width:1;vector-effect:non-scaling-stroke}}
.ytop,.ybot{{position:absolute;left:0;width:40px;text-align:right;
  font-size:10.5px;color:var(--muted);font-variant-numeric:tabular-nums;
  pointer-events:none}}
.ytop{{top:-2px}}
.ybot{{top:66px}}
.limtag{{position:absolute;right:2px;transform:translateY(-130%);
  font-size:10px;color:var(--critical);
  font-variant-numeric:tabular-nums;pointer-events:none}}
.cliptag{{position:absolute;left:50px;top:-2px;font-size:10px;
  color:var(--muted);pointer-events:none}}

#tip{{position:fixed;z-index:9;pointer-events:none;display:none;
  background:var(--surface);border:1px solid var(--border);border-radius:7px;
  padding:9px 11px;font-size:12px;box-shadow:0 4px 18px rgba(0,0,0,.28);
  min-width:186px}}
#tip .h{{font-weight:650;margin-bottom:5px;display:flex;gap:6px;
  align-items:center}}
#tip table{{border-collapse:collapse;width:100%}}
#tip td{{padding:1px 0;font-variant-numeric:tabular-nums}}
#tip td:last-child{{text-align:right;padding-left:14px}}
#tip .lbl{{color:var(--muted)}}

table.data{{width:100%;border-collapse:collapse;font-size:12.5px;
  font-variant-numeric:tabular-nums}}
table.data th{{text-align:right;font-weight:600;color:var(--ink2);
  padding:6px 9px;border-bottom:1px solid var(--axis);white-space:nowrap}}
table.data td{{text-align:right;padding:5px 9px;
  border-bottom:1px solid var(--grid)}}
table.data th:first-child,table.data td:first-child{{text-align:left}}
table.data th:last-child,table.data td:last-child{{text-align:left}}
table.data td:first-child{{display:flex;align-items:center;gap:7px}}
.tblwrap{{overflow-x:auto}}
.note{{font-size:12px;color:var(--muted);margin-top:9px;
  padding-left:11px;border-left:2px solid var(--axis)}}
.note b{{color:var(--ink2)}}
</style>

<div class="wrap">
<h1>RTK 주행 궤적 리포트</h1>
<p class="sub">{html.escape(src_name)} · {n:,} 샘플 · {dur:.0f} s
 ({dur / 60:.1f} 분) · {hz:.1f} Hz · 좌표계 tmerc (lat₀ 36.7293749,
 lon₀ 127.442852) — <code>routes/*.csv</code> 와 동일 프레임</p>

<div class="tiles">
  <div class="tile"><div class="k">RTK Fixed 비율</div>
    <div class="v">{fixed_pct:.1f}<small> %</small></div>
    <div class="n">{qc.get(4, 0):,} / {n:,} 샘플</div></div>
  <div class="tile"><div class="k">비-Fixed 누적</div>
    <div class="v">{nonfixed_s:.0f}<small> s</small></div>
    <div class="n">{len(eps)} 개 구간 · 최장 {(ep_sorted[0]['len'] if eps else 0):.1f} s</div></div>
  <div class="tile"><div class="k">보정 age 최대</div>
    <div class="v">{(max(ages) if ages else float('nan')):.1f}<small> s</small></div>
    <div class="n">{'링크 정상' if ages and max(ages) <= 5 else '★ 단절 있음' if ages else '데이터 없음'}
      (기준 {AGE_LIM:.0f} s)</div></div>
  <div class="tile"><div class="k">위성 수</div>
    <div class="v">{min(sats)}–{max(sats)}</div>
    <div class="n">중앙 {statistics.median(sats):.0f} 개</div></div>
  <div class="tile"><div class="k">HDOP</div>
    <div class="v">{(min(hdops) if hdops else float('nan')):.2f}<small>
      – {(max(hdops) if hdops else float('nan')):.2f}</small></div>
    <div class="n">중앙 {(statistics.median(hdops) if hdops else float('nan')):.2f}
      (기준 {HDOP_LIM}) </div></div>
  <div class="tile"><div class="k">주행 구간</div>
    <div class="v">{100.0 * len(moving) / n:.0f}<small> %</small></div>
    <div class="n">최고 {max(r['sog'] for r in rows) * 3.6:.1f} km/h</div></div>
</div>

<h2>주행 궤적 — 색이 RTK 품질</h2>
<div class="card">
  <div class="legend">{legend}
    <span class="lg"><span class="lost-key">✕</span>신호 상실 지점</span>
    <span class="lg"><span class="sw" style="--qc:var(--axis)"></span>녹화 경로
      {html.escape(', '.join(nm for nm, _ in routes)) if routes else '없음'}</span>
  </div>
  <div class="mapbox">
  <svg class="map" id="map" viewBox="0 0 {vw:.2f} {vh:.2f}"
       preserveAspectRatio="xMidYMid meet" role="img"
       aria-label="RTK 품질별 주행 궤적 지도">
    {route_paths}
    {track_paths}
    {lost_marks}
    <path id="cursor" style="display:none"
          d="M0,0 m-7,0 h14 m-7,-7 v14"/>
  </svg>
  <div class="scalewrap"><div class="scalerule" id="srule"></div>
    <span id="stag"></span></div>
  </div>
  <p class="note">궤적 위에 마우스를 올리면 그 지점의 품질·위성·HDOP·σ·age 와
    위경도가 나온다. 색은 등급 순서대로 <b>청록(Fixed) → 파랑(Float) →
    노랑(DGPS) → 빨강</b> 이다. 마지막 빨강은 단독GPS 와 신호 상실을 함께
    쓰는데, <b>✕ 가 찍힌 곳이 위치가 무효인 상실 구간</b>이고 ✕ 없는 빨강은
    단독GPS(위치는 나오지만 미터급 오차)다. 상실 궤적만 굵은 파선으로 그려서
    색각 이상에서도 Fixed 와 갈린다. q 값별 정확한 내역은 아래 품질 분포 표에
    있다.</p>
</div>

<h2>시간축 진단</h2>
<div class="card" id="panels">
  {''.join(panel_html)}
  <p class="note">네 패널은 <b>최악값 포락선</b>이다 — 가로 한 열마다 그 구간의
    최대값(위성 수는 최소값)만 남긴다. 20 Hz 원본을 그대로 그리면 age 가 매
    샘플 0.5~1.5 s 를 오르내려 세로선 밭이 되고, 정작 필요한 "임계를 넘었는가"
    가 안 보인다. 붉은 선이 판정 기준이고, 실제 최대값은 오른쪽 통계와 아래
    구간 표에 그대로 남는다.</p>
  <p class="note"><b>σ 는 파생값이다.</b> 드라이버가
    <code>cov = (HDOP × epe(품질))²</code> 로 만들고, 이 수신기는 GST 문장을
    내보내지 않아 <code>epe</code> 가 품질별 상수(Fixed 0.02 · DGPS 0.1 ·
    Float 4.0 m)로 고정된다. 그래서 σ 는 HDOP 을 미터로 환산한 값일 뿐 독립적인
    정확도 측정이 아니고, <b>DGPS 가 Float 보다 40배 작게 나오는 순서 역전</b>이
    있다. 품질 판단은 σ 가 아니라 품질 등급·HDOP·age 로 한다. 위성별 C/N0 도
    GSV 미출력이라 여기 없다 — 위성 <em>개수</em>만 있다.</p>
</div>

<h2>품질 분포</h2>
<div class="card tblwrap">
<table class="data"><thead><tr><th>품질</th><th>샘플</th><th>비율</th>
  <th>누적 s</th></tr></thead><tbody>{qrows}</tbody></table>
</div>

<h2>비-Fixed 구간 {len(eps)} 개 · 누적 {nonfixed_s:.1f} s</h2>
<div class="card tblwrap">
<table class="data"><thead><tr><th>시작 s</th><th>길이 s ▼</th><th>이동 m</th>
  <th>최대 HDOP</th><th>최대 age</th><th>판정</th></tr></thead>
<tbody>{eprows}</tbody></table>
<p class="note">판정 집계: {html.escape(vsum) if vsum else '없음'}.
  기준 — age &gt; {AGE_LIM:.0f} s 는 보정 링크 단절, HDOP &gt; {HDOP_LIM} 은
  차폐·기하 악화, 둘 다 정상인데 열화하면 멀티패스/RF 를 의심한다
  (<code>docs/rtk_survey_2026-08-10.md</code> §5).
  {'긴 구간 상위 40 개만 보인다.' if len(eps) > 40 else ''}</p>
</div>
</div>

<div id="tip"></div>
<script>
const HOV = {json.dumps(hov, separators=(',', ':'))};
const QN = {json.dumps(QNAME, ensure_ascii=False)};
const CLS = {json.dumps([list(q) for q, _, _, _ in QCLASS])};
const SW = {SW:.0f}, T0 = HOV.length ? HOV[0][0] : 0,
      T1 = HOV.length ? HOV[HOV.length - 1][0] : 1;
const map = document.getElementById('map'),
      tip = document.getElementById('tip'),
      cur = document.getElementById('cursor'),
      crosses = [...document.querySelectorAll('.cross')];
const clsOf = q => {{ for (let i = 0; i < CLS.length; i++)
    if (CLS[i].includes(q)) return i; return 4; }};

function show(i, ev) {{
  const p = HOV[i];
  cur.setAttribute('transform', `translate(${{p[1]}},${{p[2]}})`);
  cur.style.display = '';
  const x = (p[0] - T0) / Math.max(T1 - T0, 1e-9) * SW;
  crosses.forEach(c => {{ c.setAttribute('x1', x); c.setAttribute('x2', x);
    c.style.display = ''; }});
  const row = (l, v) => v === null || v === undefined ? '' :
    `<tr><td class="lbl">${{l}}</td><td>${{v}}</td></tr>`;
  tip.innerHTML = `<div class="h"><span class="sw q${{clsOf(p[3])}}"></span>`
    + `${{QN[p[3]] || p[3]}}</div><table>`
    + row('경과', p[0].toFixed(2) + ' s')
    + row('위성', p[4] + ' 개')
    + row('HDOP', p[5] === null ? '무효' : p[5].toFixed(2))
    + row('보정 age', p[6] === null ? '없음' : p[6].toFixed(1) + ' s')
    + row('σ', p[7] === null ? '무효' : p[7].toFixed(3) + ' m')
    + row('속도', p[8].toFixed(1) + ' km/h')
    + row('위도', p[9].toFixed(7))
    + row('경도', p[10].toFixed(7))
    + '</table>';
  tip.style.display = 'block';
  const w = tip.offsetWidth, h = tip.offsetHeight;
  tip.style.left = Math.min(ev.clientX + 16, innerWidth - w - 8) + 'px';
  tip.style.top = Math.min(Math.max(ev.clientY - h / 2, 8),
                           innerHeight - h - 8) + 'px';
}}
function hide() {{
  tip.style.display = 'none'; cur.style.display = 'none';
  crosses.forEach(c => c.style.display = 'none');
}}

// 지도: 최근접 점. 히트 영역을 마크보다 크게 두려고 반경 제한을 두지 않는다.
map.addEventListener('pointermove', ev => {{
  const pt = map.createSVGPoint();
  pt.x = ev.clientX; pt.y = ev.clientY;
  const l = pt.matrixTransform(map.getScreenCTM().inverse());
  let bi = -1, bd = Infinity;
  for (let i = 0; i < HOV.length; i++) {{
    const dx = HOV[i][1] - l.x, dy = HOV[i][2] - l.y, d = dx * dx + dy * dy;
    if (d < bd) {{ bd = d; bi = i; }}
  }}
  if (bi >= 0) show(bi, ev);
}});
map.addEventListener('pointerleave', hide);

// 시계열: x 를 시간으로 되돌려 같은 샘플을 집는다 — 지도와 커서가 연동된다
document.getElementById('panels').addEventListener('pointermove', ev => {{
  const svg = ev.target.closest('svg.spark');
  if (!svg) return;
  const r = svg.getBoundingClientRect();
  const t = T0 + (ev.clientX - r.left) / r.width * (T1 - T0);
  let bi = 0, bd = Infinity;
  for (let i = 0; i < HOV.length; i++) {{
    const d = Math.abs(HOV[i][0] - t);
    if (d < bd) {{ bd = d; bi = i; }}
  }}
  show(bi, ev);
}});
document.getElementById('panels').addEventListener('pointerleave', hide);

// 스케일바: viewBox 단위가 미터이므로 CTM 의 배율이 그대로 px/m 다.
// 등축척(preserveAspectRatio="meet")이라 가로 배율 하나만 보면 된다.
const NICE = [1, 2, 5, 10, 20, 50, 100, 200, 500, 1000, 2000];
function scalebar() {{
  const ctm = map.getScreenCTM();
  if (!ctm || !ctm.a) return;
  const pxm = ctm.a;                      // CSS px per meter
  const m = NICE.find(v => v * pxm >= 90) ?? NICE[NICE.length - 1];
  document.getElementById('srule').style.width = (m * pxm).toFixed(1) + 'px';
  document.getElementById('stag').textContent = m + ' m';
}}
scalebar();
addEventListener('resize', scalebar);
</script>
'''


def main():
    ap = argparse.ArgumentParser(
        description='RTK 주행 계측 CSV -> 궤적 + 진단 HTML 리포트')
    ap.add_argument('csv', help='rtk_survey_ros.py / _serial.py 가 쓴 CSV')
    ap.add_argument('-o', '--out', help='출력 HTML (기본: CSV 와 같은 이름)')
    ap.add_argument('--routes', help='녹화 경로 디렉터리 (기본: ../routes)')
    a = ap.parse_args()

    here = os.path.dirname(os.path.abspath(__file__))
    route_dir = a.routes or os.path.join(here, '..', 'routes')
    out = a.out or os.path.splitext(a.csv)[0] + '_track.html'

    rows = load(a.csv)
    if not rows:
        raise SystemExit('좌표가 있는 행이 없습니다: ' + a.csv)
    routes = load_routes(route_dir)

    with open(out, 'w') as f:
        f.write(build(rows, routes, os.path.basename(a.csv)))

    dur = rows[-1]['t'] - rows[0]['t']
    qc = collections.Counter(r['q'] for r in rows)
    print('%s  %d 샘플 / %.0f s / Fixed %.1f%% / 경로 %d 개'
          % (os.path.basename(a.csv), len(rows), dur,
             100.0 * qc.get(4, 0) / len(rows), len(routes)))
    print('→ %s  (%.0f KB)' % (out, os.path.getsize(out) / 1024))


if __name__ == '__main__':
    main()
