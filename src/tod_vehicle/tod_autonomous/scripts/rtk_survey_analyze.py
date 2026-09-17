#!/usr/bin/env python3
"""rtk_survey_serial.py 가 만든 CSV 를 분석한다 — ROS 무관 순수 파이썬.

docs/rtk_survey_2026-08-10.md 의 모든 수치가 여기서 나온다. 계측을 다시 하면
같은 명령으로 같은 표를 뽑아 이전 결과와 비교할 수 있다.

사용법
  python3 rtk_survey_analyze.py <csv> [경로디렉터리]
    경로디렉터리 생략 시 ../routes 를 쓴다.

원인 판별 기준 (§5)
  age > 2 s          → 보정 링크 단절
  HDOP > 0.8         → 차폐·기하 악화
  둘 다 정상인데 열화 → 멀티패스/사이클슬립 또는 RF 체인 (C/N0 없이는 구분 불가)
"""
import collections
import csv
import glob
import math
import os
import statistics
import sys

QN = {0: 'invalid', 1: '단독', 2: 'DGPS', 4: 'Fixed', 5: 'Float', 6: '추정', 9: 'WAAS'}
LAT0, LON0 = 36.7293749, 127.442852          # proj_string 원점
KX = math.cos(math.radians(LAT0)) * 111320.0
KY = 110574.0
DT = 0.05                                     # 20 Hz
AGE_LIM = 2.0                                 # 이 값을 넘으면 보정 링크 의심
HDOP_LIM = 0.8                                # 이 값을 넘으면 기하 악화


def _f(x, d=float('nan')):
    try:
        return float(x)
    except (TypeError, ValueError):
        return d


def load(path):
    rows = list(csv.DictReader(open(path)))
    for r in rows:
        r['t'] = _f(r['wall'])
        r['q'] = int(r['q'] or 0)
        r['age'] = _f(r['age'])
        r['hdop'] = _f(r['hdop'])
        r['sog'] = _f(r['sog'], 0.0)
        r['hdg'] = _f(r['hdg'])
        r['alt'] = _f(r['alt'])
        la, lo = _f(r['lat']), _f(r['lon'])
        r['xy'] = None if math.isnan(la) else ((lo - LON0) * KX, (la - LAT0) * KY)
    return rows


def dist(rows):
    """품질 분포를 (개수, 비율%, 누적초) 로."""
    c = collections.Counter(r['q'] for r in rows)
    return [(q, n, 100.0 * n / len(rows), n * DT) for q, n in sorted(c.items())]


def episodes(rows):
    """비-Fixed 연속 구간. 각 구간의 길이·이동거리·최대HDOP·완전상실 시간."""
    out, cur = [], None
    for r in rows:
        if r['q'] != 4:
            if cur is None:
                cur = {'t0': r['t'], 'q': collections.Counter(), 'hdop': 0.0,
                       'dr': 0, 'dist': 0.0, 'age': 0.0}
            cur['t1'] = r['t']
            cur['q'][r['q']] += 1
            if not math.isnan(r['hdop']):
                cur['hdop'] = max(cur['hdop'], r['hdop'])
            if not math.isnan(r['age']):
                cur['age'] = max(cur['age'], r['age'])
            cur['dr'] += (r['q'] == 6)
            cur['dist'] += r['sog'] * DT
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
        return '보정링크 단절 (age %.1fs)' % e['age']
    if e['dr']:
        return '완전 신호상실 %.1fs (차폐)' % (e['dr'] * DT)
    if e['hdop'] > HDOP_LIM:
        return '차폐·기하 악화 (HDOP %.2f)' % e['hdop']
    return '지표 정상 — 멀티패스/RF 의심'


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        return 1
    rows = load(sys.argv[1])
    route_dir = sys.argv[2] if len(sys.argv) > 2 else \
        os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'routes')
    n, dur = len(rows), rows[-1]['t']

    print('=' * 72)
    print('%s   %d 샘플 / %.1f s (%.1f 분) / %.1f Hz'
          % (os.path.basename(sys.argv[1]), n, dur, dur / 60, n / dur))

    print('\n[1] 품질 분포')
    for q, k, pct, sec in dist(rows):
        print('    %-8s %6d  %6.2f%%   누적 %6.1f s' % (QN.get(q, q), k, pct, sec))

    print('\n[2] 정차 vs 주행 (임계 0.5 m/s)')
    for lab, g in (('정차', [r for r in rows if r['sog'] <= 0.5]),
                   ('주행', [r for r in rows if r['sog'] > 0.5])):
        if not g:
            continue
        c = collections.Counter(r['q'] for r in g)
        print('    %s  %6d 샘플  Fixed %5.2f%%  | %s'
              % (lab, len(g), 100.0 * c.get(4, 0) / len(g),
                 {QN.get(k, k): '%.1f%%' % (100.0 * v / len(g))
                  for k, v in sorted(c.items())}))
    print('    최고속도 %.1f km/h' % (max(r['sog'] for r in rows) * 3.6))

    print('\n[3] 보정 age — 링크 단절 판별')
    for lab, q in (('Fixed', 4), ('Float', 5), ('DGPS', 2)):
        a = sorted(r['age'] for r in rows if r['q'] == q and not math.isnan(r['age']))
        if not a:
            continue
        print('    %-6s n=%5d  중앙 %.1f  95%% %.1f  최대 %.1f s'
              % (lab, len(a), a[len(a) // 2], a[int(len(a) * .95)], a[-1]))
    allage = [r['age'] for r in rows if not math.isnan(r['age'])]
    print('    전체 최대 %.1f s   age>%.0fs 샘플 %d 개  → %s'
          % (max(allage), AGE_LIM, sum(1 for x in allage if x > AGE_LIM),
             '링크 정상' if not any(x > 5 for x in allage) else '★ 링크 단절 있음'))

    print('\n[4] HDOP 대 품질')
    for lo, hi in ((0, 0.8), (0.8, 1.5), (1.5, 3), (3, 6), (6, 99)):
        g = [r for r in rows if not math.isnan(r['hdop']) and lo <= r['hdop'] < hi]
        if not g:
            continue
        c = collections.Counter(r['q'] for r in g)
        print('    HDOP %4.1f~%-4.1f n=%6d  Fixed %5.1f%%  Float %5.1f%%  DGPS %5.1f%%'
              % (lo, hi, len(g), 100.0 * c.get(4, 0) / len(g),
                 100.0 * c.get(5, 0) / len(g), 100.0 * c.get(2, 0) / len(g)))

    print('\n[5] ★ 지표 정상인데 열화한 비중 (age≤%.0fs AND HDOP<%.1f)' % (AGE_LIM, HDOP_LIM))
    norm = [r for r in rows if not math.isnan(r['hdop']) and r['hdop'] < HDOP_LIM
            and not math.isnan(r['age']) and r['age'] <= AGE_LIM]
    bad = [r for r in norm if r['q'] != 4]
    tot_bad = sum(1 for r in rows if r['q'] != 4) * DT
    print('    정상지표 %d 샘플 (전체의 %.1f%%) 중 비-Fixed %d = %.1f s'
          % (len(norm), 100.0 * len(norm) / n, len(bad), len(bad) * DT))
    print('    → 전체 열화시간 %.1f s 의 %.0f%%' % (tot_bad, 100.0 * len(bad) * DT / tot_bad))

    eps = episodes(rows)
    print('\n[6] 비-Fixed 에피소드 %d 개 / 누적 %.1f s' % (eps and len(eps) or 0,
                                                      sum(e['len'] for e in eps)))
    for lo, hi in ((0, .5), (.5, 2), (2, 10), (10, 30), (30, 1e9)):
        k = [e for e in eps if lo <= e['len'] < hi]
        if k:
            print('    %5.1f~%-5.1fs : %3d 개  누적 %6.1f s'
                  % (lo, min(hi, 99), len(k), sum(e['len'] for e in k)))
    if eps:
        L = sorted(e['len'] for e in eps)
        print('    중앙 %.2fs  평균 %.2fs  최장 %.1fs' % (statistics.median(L),
                                                     sum(L) / len(L), L[-1]))
        print('    ── 상위 10 개 ──')
        print('    %-7s %-7s %-6s %-8s %s' % ('시작s', '길이s', '이동m', '최대HDOP', '판정'))
        for e in sorted(eps, key=lambda x: -x['len'])[:10]:
            print('    %7.1f %7.1f %6.0f %8.2f %s'
                  % (e['t0'], e['len'], e['dist'], e['hdop'], verdict(e)))
        c = collections.Counter(verdict(e).split(' (')[0].split(' —')[0] for e in eps)
        print('    판정 집계: %s' % dict(c))

    print('\n[7] 시간축 Fixed 비율 (60 s)')
    b = collections.defaultdict(collections.Counter)
    for r in rows:
        b[int(r['t'] // 60)][r['q']] += 1
    for k in sorted(b):
        v = b[k]
        f = 100.0 * v.get(4, 0) / sum(v.values())
        print('    +%2d분  %5.1f%% %s' % (k, f, '█' * int(f / 5)))

    print('\n[8] 20 m 격자 Fixed 지도 (주행 샘플)   # >95  + >70  - >30  x <30  D 상실우세')
    g = collections.defaultdict(collections.Counter)
    for r in rows:
        if r['sog'] > 0.5 and r['xy']:
            g[(round(r['xy'][0] / 20), round(r['xy'][1] / 20))][r['q']] += 1
    if g:
        xs = [k[0] for k in g]
        ys = [k[1] for k in g]
        for gy in range(max(ys), min(ys) - 1, -1):
            line = ''
            for gx in range(min(xs), max(xs) + 1):
                v = g.get((gx, gy))
                if not v or sum(v.values()) < 8:
                    line += ' .'
                    continue
                tot = sum(v.values())
                f = v.get(4, 0) / tot
                line += (' D' if v.get(6, 0) / tot > 0.4 else
                         ' #' if f > .95 else ' +' if f > .70 else
                         ' -' if f > .30 else ' x')
            print('  y%+5d %s' % (gy * 20, line))
        print('  x=%+d ~ %+d m' % (min(xs) * 20, max(xs) * 20))

    print('\n[9] 녹화 경로별 품질 (중심선 8 m 이내)')
    for f in sorted(glob.glob(os.path.join(route_dir, '*.csv'))):
        try:
            pts = [(float(a['x']), float(a['y'])) for a in csv.DictReader(open(f))]
        except (KeyError, ValueError):
            continue
        hit = collections.Counter()
        for r in rows:
            if not r['xy']:
                continue
            x, y = r['xy']
            for px, py in pts:
                if abs(px - x) < 8 and abs(py - y) < 8 and (px - x) ** 2 + (py - y) ** 2 < 64:
                    hit[r['q']] += 1
                    break
        tot = sum(hit.values())
        nm = os.path.basename(f)[:-4]
        if not tot:
            print('    %-24s 통과 안 함' % nm)
            continue
        fx = 100.0 * hit.get(4, 0) / tot
        print('    %-24s %5d 샘플  Fixed %5.1f%%  %s   %s'
              % (nm, tot, fx,
                 ' '.join('%s %d%%' % (QN.get(k, k), round(100.0 * c / tot))
                          for k, c in hit.most_common()),
                 '✅' if fx > 95 else '⚠' if fx > 80 else '❌'))
    return 0


if __name__ == '__main__':
    sys.exit(main())
