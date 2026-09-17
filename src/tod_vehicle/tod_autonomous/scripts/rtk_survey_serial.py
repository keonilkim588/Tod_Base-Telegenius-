#!/usr/bin/env python3
"""RTK 열화 원인 규명용 GGA 계측 로거 (시리얼 직접 탭 버전).

/dev/ttyUSB0 를 단독 점유해서 읽는다. **ROS GPS 드라이버가 떠 있으면 절대 쓰지 말 것**
— 바이트를 빼앗아 차량 측위가 깨진다. 수동 주행 진단용.

기록 컬럼
  wall      로거 시작 후 경과 [s]
  utc       GGA UTC 시각
  q         fix quality (4=Fixed 5=Float 2=DGPS 1=단독 0=invalid)
  sats      사용 위성 수
  hdop      수평 정밀도 저하율
  alt       고도 [m]
  age       ★ 보정정보 age [s] — 열화 원인 판별의 핵심
  baseid    기준국 ID (VRS 전환 감지용)
  lat/lon   위치 [deg] — 열화 지점 특정용
  hdg       $GNHDT 헤딩 [deg], 없으면 빈칸
  sog       $GNRMC 대지속도 [m/s], 없으면 빈칸

사용법
  python3 rtk_survey_serial.py [출력파일] [지속시간초]
  기본: rtk_survey_<타임스탬프>.csv, 무한 (Ctrl+C 로 종료)
"""
import sys
import time
import signal
import serial

PORT = '/dev/ttyUSB0'
BAUD = 115200

QNAME = {0: 'invalid', 1: '단독GPS', 2: 'DGPS', 4: 'RTK-Fixed',
         5: 'RTK-Float', 6: '추정', 9: 'WAAS'}


def nmea_deg(val, hemi):
    """ddmm.mmmm / dddmm.mmmm → 10진 도"""
    if not val:
        return None
    dot = val.find('.')
    deg = float(val[:dot - 2])
    minute = float(val[dot - 2:])
    d = deg + minute / 60.0
    return -d if hemi in ('S', 'W') else d


def main():
    out_path = sys.argv[1] if len(sys.argv) > 1 else \
        'rtk_survey_%s.csv' % time.strftime('%Y%m%d_%H%M%S')
    duration = float(sys.argv[2]) if len(sys.argv) > 2 else float('inf')

    try:
        ser = serial.Serial(PORT, BAUD, timeout=1)
    except Exception as exc:                                   # noqa: BLE001
        print('시리얼 열기 실패: %s' % exc, file=sys.stderr)
        print('→ ROS GPS 드라이버가 포트를 잡고 있는지 확인하십시오.',
              file=sys.stderr)
        return 1

    fp = open(out_path, 'w', buffering=1)
    fp.write('wall,utc,q,sats,hdop,alt,age,baseid,lat,lon,hdg,sog\n')

    stop = {'v': False}
    signal.signal(signal.SIGINT, lambda *_: stop.update(v=True))
    signal.signal(signal.SIGTERM, lambda *_: stop.update(v=True))

    t0 = time.time()
    hdg = sog = ''
    n = 0
    prev_q = None
    counts = {}
    max_age = 0.0
    events = []          # (경과시간, 이전q, 새q, lat, lon, age, sats, hdop)

    print('▶ 계측 시작 → %s   (Ctrl+C 종료)' % out_path)
    while not stop['v'] and (time.time() - t0) < duration:
        try:
            line = ser.readline().decode('ascii', 'replace').strip()
        except Exception:                                      # noqa: BLE001
            continue
        if not line.startswith('$'):
            continue
        body = line.split('*')[0]
        f = body.split(',')
        tag = f[0][3:]

        if tag == 'HDT' and len(f) > 1:
            hdg = f[1]
            continue
        if tag == 'RMC' and len(f) > 7:
            try:
                sog = '%.2f' % (float(f[7]) * 0.514444)        # knot → m/s
            except ValueError:
                sog = ''
            continue
        if tag != 'GGA' or len(f) < 15:
            continue

        el = time.time() - t0
        q = int(f[6]) if f[6] else 0
        lat = nmea_deg(f[2], f[3])
        lon = nmea_deg(f[4], f[5])
        age = f[13]
        fp.write('%.2f,%s,%d,%s,%s,%s,%s,%s,%s,%s,%s,%s\n' % (
            el, f[1], q, f[7], f[8], f[9], age, f[14],
            '%.9f' % lat if lat else '', '%.9f' % lon if lon else '',
            hdg, sog))

        n += 1
        counts[q] = counts.get(q, 0) + 1
        try:
            max_age = max(max_age, float(age))
        except ValueError:
            pass

        if prev_q is not None and q != prev_q:
            events.append((el, prev_q, q, lat, lon, age, f[7], f[8]))
            print('  [%7.1fs] %-9s → %-9s   age=%-5s sats=%-3s hdop=%-5s  '
                  '%.7f,%.7f' % (el, QNAME.get(prev_q, prev_q),
                                 QNAME.get(q, q), age, f[7], f[8],
                                 lat or 0, lon or 0))
        prev_q = q

        if n % 2000 == 0:
            print('  … %d 샘플 / %.0fs / 분포 %s / age최대 %.1fs'
                  % (n, el, {QNAME.get(k, k): v for k, v in counts.items()},
                     max_age))

    ser.close()
    fp.close()

    dur = time.time() - t0
    print('\n■ 계측 종료 — %d 샘플 / %.1f s' % (n, dur))
    print('  파일: %s' % out_path)
    if n:
        print('  품질 분포:')
        for k in sorted(counts):
            print('    %-10s %6d  (%5.2f%%)'
                  % (QNAME.get(k, k), counts[k], 100.0 * counts[k] / n))
        print('  보정 age 최대: %.1f s' % max_age)
        print('  품질 전이: %d 회' % len(events))
        if events:
            print('\n  ── 열화 순간 판독 ──')
            for el, a, b, la, lo, age, sats, hdop in events:
                if b == 4:
                    continue
                try:
                    agef = float(age)
                except ValueError:
                    agef = -1.0
                if agef > 2.0:
                    cause = '보정링크 단절 (age %.1fs)' % agef
                elif int(sats or 0) < 10 or float(hdop or 99) > 1.5:
                    cause = '차폐/멀티패스 (sats %s, hdop %s)' % (sats, hdop)
                else:
                    cause = '기선장/전리층/AR검정 실패 (지표 정상)'
                print('    %7.1fs  %-9s → %-9s  %s'
                      % (el, QNAME.get(a, a), QNAME.get(b, b), cause))
    return 0


if __name__ == '__main__':
    sys.exit(main())
