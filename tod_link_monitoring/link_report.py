#!/usr/bin/env python3
"""link_report.py — link_monitor.sh 가 남긴 파일을 계층별로 집계한다.

사용:  ./link_report.py data/20260917_153636          (접두사)
       ./link_report.py data/20260917_153636 --exclude-episodes

--exclude-episodes 는 지연 에피소드(p95>400ms) 전후 ±25초를 빼고 다시 집계한다.
"음영구간만 고치면 도달하는 성능"을 보는 용도다.
"""
import csv
import re
import sys
import datetime
import statistics as st


def pct(v, p):
    s = sorted(v)
    return s[min(len(s) - 1, int(len(s) * p))]


def read_ping(path):
    rows = []
    try:
        for ln in open(path, errors="replace"):
            m = re.match(r'\[(\d+\.\d+)\].*icmp_seq=(\d+).*time=([\d.]+)', ln)
            if m:
                rows.append((float(m.group(1)), int(m.group(2)), float(m.group(3))))
    except FileNotFoundError:
        pass
    return rows


def ping_line(name, rows):
    if not rows:
        return f"  {name:14s} (데이터 없음)"
    v = [r[2] for r in rows]
    sq = [r[1] for r in rows]
    loss = sq[-1] - sq[0] + 1 - len(sq)
    return (f"  {name:14s} n={len(v):5d}  중앙 {pct(v,.5):6.1f}  p95 {pct(v,.95):6.1f}  "
            f"최대 {max(v):7.1f} ms   유실 {loss}발 ({100*loss/(len(v)+loss):.2f}%)")


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        return
    pre = sys.argv[1]
    excl = "--exclude-episodes" in sys.argv

    print("\n══ 링크 계측 보고 ══════════════════════════════════════════")

    # ── 계층 1·2: ping ──────────────────────────────────────────────
    rt = read_ping(pre + "_ping_router.txt")
    bk = read_ping(pre + "_ping_broker.txt")
    if rt or bk:
        t = [r[0] for r in (rt or bk)]
        print(f"\n구간  {datetime.datetime.fromtimestamp(min(t)):%H:%M:%S} ~ "
              f"{datetime.datetime.fromtimestamp(max(t)):%H:%M:%S}\n")
    print(ping_line("1홉(랜케이블)", rt))
    print(ping_line("전구간(5G)", bk))

    # ── 물리 링크 ────────────────────────────────────────────────────
    try:
        rows = list(csv.DictReader(open(pre + "_link.csv")))
        sp = sorted({r["speed"] for r in rows if r["speed"]})
        crc = [int(r["crc"]) for r in rows if r["crc"].isdigit()]
        tx = [int(r["tx_bytes"]) for r in rows]
        ep = [int(r["epoch"]) for r in rows]
        up = ""
        if len(tx) > 1 and ep[-1] > ep[0]:
            up = f"   평균 업링크 {(tx[-1]-tx[0])*8/(ep[-1]-ep[0])/1000:.0f} kbps"
        print(f"  {'물리링크':14s} 속도 {'/'.join(sp)} Mb/s   "
              f"CRC {crc[0]} → {crc[-1]} (증가 {crc[-1]-crc[0]}){up}")
        if len(sp) > 1:
            print("      ⚠ 속도가 변했다 — 케이블/커넥터 불량 신호")
        if crc[-1] > crc[0]:
            print("      ⚠ CRC 증가 — 전선 위에서 신호가 깨지고 있다")
    except FileNotFoundError:
        pass

    # ── 계층 3: 제어 지연 ────────────────────────────────────────────
    try:
        D = list(csv.DictReader(open(pre + "_delay_stats.csv")))
    except FileNotFoundError:
        D = []
    if not D:
        print("\n  제어 지연: 데이터 없음 (조작자 미연결이었거나 스택 미기동)")
        print("══════════════════════════════════════════════════════════\n")
        return

    f = lambda r, k: float(r[k])
    ev, prev = [], 0.0
    for r in D:
        if f(r, "p95_ms") > 400:
            t = f(r, "epoch")
            if t - prev > 25:
                ev.append([t, f(r, "p95_ms"), f(r, "max_ms"), f(r, "hz"), f(r, "speed_mps")])
            else:
                e = ev[-1]
                e[1] = max(e[1], f(r, "p95_ms")); e[2] = max(e[2], f(r, "max_ms"))
                e[3] = min(e[3], f(r, "hz"));     e[4] = max(e[4], f(r, "speed_mps"))
            prev = t

    def block(label, rows):
        if not rows:
            return
        p50 = [f(r, "p50_ms") for r in rows]; p95 = [f(r, "p95_ms") for r in rows]
        mx = [f(r, "max_ms") for r in rows];  hz = [f(r, "hz") for r in rows]
        print(f"  {label:14s} 창 {len(rows):4d}  p50중앙 {st.median(p50):5.1f}  "
              f"p95중앙 {st.median(p95):5.1f}  p95최악 {max(p95):7.0f}  "
              f"최악지연 {max(mx):7.0f} ms  수신율최소 {min(hz):5.1f} Hz")

    print()
    block("제어 지연", D)
    if excl or ev:
        clean = [r for r in D if all(abs(f(r, "epoch") - e[0]) > 25 for e in ev)]
        block("└ 에피소드 제외", clean)
        print(f"      (제외 {len(D)-len(clean)}창 = {100*(len(D)-len(clean))/len(D):.1f}%)")

    if ev:
        print(f"\n  지연 에피소드 {len(ev)}건 (p95 > 400 ms)")
        print("    #   시각      최대p95   최악지연  수신율최소  차속   직전간격")
        last = None
        for i, (t, p95, mx, hz, sp_) in enumerate(ev, 1):
            g = f"{t-last:6.0f}초" if last else "     -"
            print(f"    {i:<3d} {datetime.datetime.fromtimestamp(t):%H:%M:%S}  "
                  f"{p95:8.0f}  {mx:8.0f}  {hz:8.1f}  {sp_:5.1f}  {g}")
            last = t
        if len(ev) >= 3:
            gaps = [ev[i][0] - ev[i-1][0] for i in range(1, len(ev))]
            cv = 100 * st.pstdev(gaps) / st.mean(gaps) if st.mean(gaps) else 0
            print(f"    간격 평균 {st.mean(gaps):.0f}초  편차 {cv:.1f}%"
                  f"{'  → 주기적 = 고정 음영구간 유력' if cv < 10 else ''}")

    try:
        C = list(csv.DictReader(open(pre + "_outages.csv")))
        big = [c for c in C if float(c["outage_sec"]) >= 1.0]
        print(f"\n  명령 두절 {len(C)}건 (1초 이상 {len(big)}건, 최장 "
              f"{max((float(c['outage_sec']) for c in C), default=0):.2f}초)")
    except FileNotFoundError:
        pass

    print("\n  판정: 1홉 평탄 + 전구간만 튐 → 5G 구간")
    print("        CRC 증가 / 속도 강등      → 랜케이블")
    print("        셋 다 정상인데 지연만     → 브로커 또는 조작자 PC")
    print("══════════════════════════════════════════════════════════\n")


if __name__ == "__main__":
    main()
