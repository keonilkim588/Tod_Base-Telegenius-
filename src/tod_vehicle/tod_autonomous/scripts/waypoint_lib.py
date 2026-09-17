#!/usr/bin/env python3
"""
waypoint_lib — GNSS/RTK waypoint 경로 자료구조 · 후처리 · 추종 계산

ROS를 임포트하지 않는 순수 파이썬 모듈이다. 덕분에 roscore 없이 단독 테스트가 된다:

    python3 waypoint_lib.py --selftest

설계 문서: docs/waypoint_stack_design.md
구현 계획: docs/mvp_implementation_plan.md

좌표 규약
  · x/y 는 proj_string(tmerc)으로 투영한 로컬 미터 좌표 (ENU: x=동, y=북)
  · yaw 는 ENU 기준 반시계 라디안 (동쪽 = 0)
  · cross_track_error 부호: + 이면 차량이 경로 진행방향 기준 '좌측'
"""

import csv
import math
import os
import sys
from dataclasses import dataclass
from typing import List, Optional, Sequence, Tuple

import numpy as np
import yaml


# ─────────────────────────────────────────────────────────────────────
# 상수
# ─────────────────────────────────────────────────────────────────────

# 경로 점 플래그 (CSV flags 컬럼, 비트마스크). 둘 다 후처리에서 자동 부여된다.
FLAG_GOAL        = 4     # 종점
FLAG_LOW_QUALITY = 64    # 녹화 시 RTK Fixed 가 아니었던 구간

# 예약된 비트: 1=STOP_POINT  2=SLOW_ZONE  8=CROSSING  16=TURN_LEFT  32=TURN_RIGHT
#   수동 이벤트 마킹 기능이 있었으나 소비하는 쪽이 없어 제거했다
#   (직선 주행은 좌표 + 속도 프로파일만으로 완결된다).
#   교차로 일시정지·구간 감속처럼 좌표로 표현할 수 없는 정보가 필요해지면
#   다시 넣되, 기존 CSV 와 호환되도록 위 비트값을 그대로 쓸 것.

FLAG_NAMES = {
    FLAG_GOAL:        'GOAL',
    FLAG_LOW_QUALITY: 'LOW_QUALITY',
}

# 완성 경로 CSV 컬럼 (순서 고정)
CSV_COLUMNS = ['seq', 'lat', 'lon', 'alt', 'x', 'y',
               'yaw', 's', 'curvature', 'v_target', 'flags']

# 녹화 원본 CSV 컬럼 (순서 고정) — recorder가 가공 없이 쓴다
RAW_COLUMNS = ['t', 'lat', 'lon', 'alt', 'x', 'y',
               'heading_deg', 'speed_mps', 'fix_quality']

RAW_IDX = {name: i for i, name in enumerate(RAW_COLUMNS)}

_EPS = 1e-9


# ─────────────────────────────────────────────────────────────────────
# 기하 유틸
# ─────────────────────────────────────────────────────────────────────

def normalize_angle(a: float) -> float:
    """각도를 (-pi, pi] 로 정규화."""
    a = math.fmod(a + math.pi, 2.0 * math.pi)
    if a <= 0.0:
        a += 2.0 * math.pi
    return a - math.pi


def yaw_to_quat(yaw: float) -> Tuple[float, float, float, float]:
    """yaw(rad) → (x, y, z, w). roll=pitch=0."""
    return (0.0, 0.0, math.sin(yaw * 0.5), math.cos(yaw * 0.5))


def quat_to_yaw(x: float, y: float, z: float, w: float) -> float:
    """쿼터니언 → yaw(rad)."""
    siny = 2.0 * (w * z + x * y)
    cosy = 1.0 - 2.0 * (y * y + z * z)
    return math.atan2(siny, cosy)


def slew_limit(cur: float, target: float, max_rate: float, dt: float) -> float:
    """변화율 제한. max_rate 단위는 [값/초]."""
    if max_rate <= 0.0 or dt <= 0.0:
        return target
    step = max_rate * dt
    delta = target - cur
    if delta > step:
        return cur + step
    if delta < -step:
        return cur - step
    return target


def _cumulative_s(x: np.ndarray, y: np.ndarray) -> np.ndarray:
    """누적 호길이. s[0] = 0."""
    d = np.hypot(np.diff(x), np.diff(y))
    return np.concatenate(([0.0], np.cumsum(d)))


# ─────────────────────────────────────────────────────────────────────
# 자료구조
# ─────────────────────────────────────────────────────────────────────

@dataclass
class Waypoint:
    seq: int
    lat: float
    lon: float
    alt: float
    x: float
    y: float
    yaw: float
    s: float
    curvature: float
    v_target: float
    flags: int

    def has(self, flag: int) -> bool:
        return bool(self.flags & flag)


class Route:
    """녹화 경로 하나. CSV(점 데이터) + YAML(메타)로 저장된다."""

    def __init__(self,
                 name: str,
                 wps: List[Waypoint],
                 proj_string: str,
                 is_loop: bool = False,
                 meta: Optional[dict] = None):
        self.name = name
        self.wps = wps
        self.proj_string = proj_string
        self.is_loop = is_loop
        self.meta = meta or {}

    # ── 배열 접근 (추종 계산용, 캐시) ──────────────────────────────
    def xy(self) -> np.ndarray:
        if not hasattr(self, '_xy'):
            self._xy = np.array([[w.x, w.y] for w in self.wps], dtype=np.float64)
        return self._xy

    def yaws(self) -> np.ndarray:
        if not hasattr(self, '_yaws'):
            self._yaws = np.array([w.yaw for w in self.wps], dtype=np.float64)
        return self._yaws

    def vs(self) -> np.ndarray:
        if not hasattr(self, '_vs'):
            self._vs = np.array([w.v_target for w in self.wps], dtype=np.float64)
        return self._vs

    def ss(self) -> np.ndarray:
        if not hasattr(self, '_ss'):
            self._ss = np.array([w.s for w in self.wps], dtype=np.float64)
        return self._ss

    def __len__(self) -> int:
        return len(self.wps)

    def length(self) -> float:
        return self.wps[-1].s if self.wps else 0.0

    def mean_ds(self) -> float:
        if len(self.wps) < 2:
            return 0.0
        return self.length() / (len(self.wps) - 1)

    # ── 검증 ───────────────────────────────────────────────────────
    def validate(self, ds_expected: Optional[float] = None) -> List[str]:
        """경고 문자열 목록. 빈 리스트면 정상."""
        warn: List[str] = []
        n = len(self.wps)

        if n < 2:
            warn.append(f'점 개수 부족: {n}')
            return warn

        xy = self.xy()
        ss = self.ss()
        yaws = self.yaws()

        if not np.all(np.isfinite(xy)) or not np.all(np.isfinite(yaws)):
            warn.append('x/y/yaw 에 NaN 또는 inf 포함')

        d_s = np.diff(ss)
        if np.any(d_s <= 0.0):
            warn.append(f's 가 단조증가가 아님 ({int(np.sum(d_s <= 0.0))}개 구간)')

        ds = ds_expected if ds_expected else self.mean_ds()
        if ds > 0.0:
            bad = np.sum(np.abs(d_s - ds) > 0.2 * ds)
            if bad > 0.05 * len(d_s):
                warn.append(f'간격 불균일: {bad}/{len(d_s)} 구간이 {ds:.2f}m ±20% 벗어남')

        d_yaw = np.abs([normalize_angle(yaws[i + 1] - yaws[i]) for i in range(n - 1)])
        jump = int(np.sum(d_yaw > math.radians(30.0)))
        if jump > 0:
            worst = math.degrees(float(np.max(d_yaw)))
            warn.append(f'yaw 불연속 {jump}개 구간 (최대 {worst:.1f}°)')

        if abs(self.wps[-1].v_target) > 1e-3 and not self.is_loop:
            warn.append(f'종점 v_target 이 0 이 아님 ({self.wps[-1].v_target:.2f} m/s)')

        lowq = sum(1 for w in self.wps if w.has(FLAG_LOW_QUALITY))
        if lowq > 0.05 * n:
            warn.append(f'저품질(RTK 미Fixed) 구간 {lowq}/{n} = {100.0*lowq/n:.1f}%')

        if not self.proj_string:
            warn.append('proj_string 이 비어 있음 (YAML 누락?)')

        return warn

    # ── 저장 / 로드 ────────────────────────────────────────────────
    def save(self, csv_path: str) -> Tuple[str, str]:
        """CSV + 동명 YAML 저장. (csv_path, yaml_path) 반환."""
        d = os.path.dirname(os.path.abspath(csv_path))
        if d:
            os.makedirs(d, exist_ok=True)

        with open(csv_path, 'w', newline='') as f:
            w = csv.writer(f)
            w.writerow(CSV_COLUMNS)
            for p in self.wps:
                w.writerow([
                    p.seq,
                    f'{p.lat:.9f}', f'{p.lon:.9f}', f'{p.alt:.3f}',
                    f'{p.x:.4f}', f'{p.y:.4f}',
                    f'{p.yaw:.6f}', f'{p.s:.4f}',
                    f'{p.curvature:.6f}', f'{p.v_target:.3f}',
                    int(p.flags),
                ])

        yaml_path = os.path.splitext(csv_path)[0] + '.yaml'
        meta = dict(self.meta)
        meta.update({
            'name':        self.name,
            'proj_string': self.proj_string,
            'is_loop':     bool(self.is_loop),
            'n_points':    len(self.wps),
            'length_m':    round(self.length(), 3),
            'mean_ds_m':   round(self.mean_ds(), 4),
        })
        with open(yaml_path, 'w') as f:
            yaml.safe_dump(meta, f, allow_unicode=True, sort_keys=False,
                           default_flow_style=False)

        return csv_path, yaml_path

    @classmethod
    def load(cls, csv_path: str) -> 'Route':
        """CSV + 동명 YAML 로드. YAML이 없으면 proj_string='' 로 두어
        상위에서 일치 검사에 걸리게 한다 (조용히 통과시키지 않는다)."""
        with open(csv_path, 'r', newline='') as f:
            rdr = csv.DictReader(f)
            missing = [c for c in CSV_COLUMNS if c not in (rdr.fieldnames or [])]
            if missing:
                raise ValueError(f'CSV 컬럼 누락: {missing}  ({csv_path})')
            wps = [
                Waypoint(
                    seq=int(float(r['seq'])),
                    lat=float(r['lat']), lon=float(r['lon']), alt=float(r['alt']),
                    x=float(r['x']), y=float(r['y']),
                    yaw=float(r['yaw']), s=float(r['s']),
                    curvature=float(r['curvature']),
                    v_target=float(r['v_target']),
                    flags=int(float(r['flags'])),
                )
                for r in rdr
            ]

        yaml_path = os.path.splitext(csv_path)[0] + '.yaml'
        meta = {}
        if os.path.isfile(yaml_path):
            with open(yaml_path, 'r') as f:
                meta = yaml.safe_load(f) or {}

        name = meta.get('name') or os.path.splitext(os.path.basename(csv_path))[0]
        return cls(name=name,
                   wps=wps,
                   proj_string=meta.get('proj_string', ''),
                   is_loop=bool(meta.get('is_loop', False)),
                   meta=meta)


# ─────────────────────────────────────────────────────────────────────
# 후처리 — 녹화 원본 → 완성 경로
# ─────────────────────────────────────────────────────────────────────

def drop_stationary(arr: np.ndarray, min_ds: float = 1e-3) -> np.ndarray:
    """연속 중복/미세이동 점 제거. arr (N,K), col0=x col1=y.
    호길이 보간을 하려면 s가 강한 단조증가여야 한다."""
    if len(arr) < 2:
        return arr
    keep = [0]
    for i in range(1, len(arr)):
        j = keep[-1]
        if math.hypot(arr[i, 0] - arr[j, 0], arr[i, 1] - arr[j, 1]) >= min_ds:
            keep.append(i)
    return arr[keep]


def trim_stationary_ends(raw: np.ndarray,
                         max_dt: float = 2.0,
                         max_speed: float = 0.1) -> Tuple[np.ndarray, int, int]:
    """녹화 시작/종료의 정차 구간을 잘라낸다. 반환 (trimmed, n_head, n_tail).

    두 기준을 OR 로 적용한다. 하나만으로는 새는 경우가 실측으로 확인됐다.

    ① 시간간격 > max_dt
       정차 중에는 record_min_ds(기본 0.2 m)만큼 GPS가 드리프트해야 점이 하나
       찍히므로 간격이 수 초~수십 초로 벌어진다. 주행 중(1~4 m/s)에는 0.2 m
       이동에 0.05~0.2 s 밖에 안 걸리므로 정차를 잘 가려낸다.

    ② 기록된 속도 <= max_speed
       ①은 "정차하면 점이 드물게 찍힌다"를 전제하는데, GPS 지터가 커서
       record_min_ds 를 계속 넘으면 정차 중에도 정상 간격으로 기록된다.
       그러면 ①이 통째로 실패한다 — VILS_01 실측: 마지막 4점이 speed=0.000
       인데 간격은 0.1~0.6 s 라 trimmed_tail=0 이었고, 그 결과 마지막 점이
       12 cm 뒤로 가서 yaw 가 -178.5° 로 뒤집혔다. 종점 가상연장이 그 yaw 를
       쓰기 때문에 lookahead 가 진행 반대로 뻗어 조향이 크게 튀었다.
       raw 에 speed_mps 컬럼이 이미 있으므로 이 판정은 공짜다.

    양 끝에만 적용한다. 경로 중간의 정차까지 지우면 경로가 끊어지기 때문이며,
    중간 정차는 validate() 의 간격 불균일 경고로 드러난다.
    """
    n = len(raw)
    if n < 3 or (max_dt <= 0.0 and max_speed <= 0.0):
        return raw, 0, 0

    dt = np.diff(raw[:, RAW_IDX['t']])
    spd = raw[:, RAW_IDX['speed_mps']]
    m = len(dt)

    def stationary(i_pt, i_dt):
        if max_dt > 0.0 and dt[i_dt] > max_dt:
            return True
        return max_speed > 0.0 and spd[i_pt] <= max_speed

    head = 0
    while head < m and stationary(head, head):
        head += 1

    tail = 0
    while (m - 1 - tail) > head and stationary(n - 1 - tail, m - 1 - tail):
        tail += 1

    if n - head - tail < 2:
        return raw, 0, 0
    return raw[head:n - tail], head, tail


def trim_backtracking_tail(raw: np.ndarray,
                           span_m: float = 5.0) -> Tuple[np.ndarray, int]:
    """꼬리에서 진행 방향으로 가장 멀리 간 점 이후를 잘라낸다. (trimmed, n_tail)

    시간간격·속도 트림이 둘 다 놓치는 경우가 있다. GPS 가 보고하는 속도는
    1 km/h 단위로 양자화되어(0.278 / 0.556 / 0.833 m/s …) 차가 이미 제자리에서
    튀는 중에도 1~3 km/h 를 보고한다. 실측 City_Centor_Zone_01:

        318  y 51.089  spd 0.556
        319  y 50.805  spd 0.556   ← 28 cm 후퇴
        322  y 51.531  spd 0.278
        323  y 50.859  spd 0.278   ← 67 cm 후퇴 → yaw 179.1° 뒤집힘

    speed 임계를 올려도 해결되지 않는다. 임계 0.6 은 통과하는데 0.9 는 더
    나빠졌다 — 지터가 흩어져 있어 몇 점을 자르느냐에 따라 다른 지터 점에
    착지하기 때문이다. 즉 판정 기준이 "속도" 인 것이 잘못이다.

    그래서 "전진하는가" 로 바꾼다. 꼬리 구간의 진행 방향 u 를 구하고, 그
    방향으로의 투영이 최대인 점까지만 남긴다. 그 뒤 점들은 정의상 전진하지
    않은 점이므로 경로의 끝이 될 수 없다.

    span_m: 진행 방향 추정과 탐색에 쓰는 꼬리 구간 길이 [m].
    """
    n = len(raw)
    if n < 3 or span_m <= 0.0:
        return raw, 0

    x = raw[:, RAW_IDX['x']]
    y = raw[:, RAW_IDX['y']]
    s = _cumulative_s(x, y)

    # 꼬리 구간 = 끝에서 span_m 이내. 방향은 그보다 더 뒤(2·span_m)에서
    # 꼬리 시작점까지의 현으로 잡는다 — 오염된 구간 자체로 방향을 추정하면
    # 방향까지 오염된다.
    i_tail = int(np.searchsorted(s, s[-1] - span_m))
    i_tail = min(max(i_tail, 1), n - 2)
    i_ref = int(np.searchsorted(s, s[-1] - 2.0 * span_m))
    i_ref = min(max(i_ref, 0), i_tail - 1)

    ux, uy = x[i_tail] - x[i_ref], y[i_tail] - y[i_ref]
    norm = math.hypot(ux, uy)
    if norm < 1e-6:
        return raw, 0
    ux, uy = ux / norm, uy / norm

    proj = x[i_tail:] * ux + y[i_tail:] * uy
    k = i_tail + int(np.argmax(proj))
    tail = n - 1 - k
    if tail <= 0 or (k + 1) < 2:
        return raw, 0
    return raw[:k + 1], tail


def terminal_yaw(xy: np.ndarray, ss: np.ndarray,
                 span_m: float = 3.0) -> float:
    """경로 종점의 진행 방향 [rad].

    마지막 점의 yaw 를 그대로 쓰면 점 하나에 통째로 휘둘린다. VILS_01 실측:
    정차 지터로 마지막 점이 12 cm 뒤로 가면서 yaw 가 -178.5° 로 뒤집혔고,
    lookahead 의 종점 가상연장이 그 방향을 쓰는 바람에 목표점이 차 뒤쪽에
    생겨 조향이 크게 튀었다.

    대신 span_m 만큼 뒤의 점에서 종점까지의 현(chord) 방향을 쓴다. 한 점이
    δ 만큼 튀어도 방향 오차가 atan(δ/span) 로 억제된다 — 12 cm / 3 m 면 2.3°.

    곡선 종점에서는 현 방향이 접선보다 약간 안쪽을 가리키지만, 가상연장은
    "최근 진행 방향" 이면 충분하고 한 점 오염에 강한 쪽이 훨씬 중요하다.
    """
    n = len(xy)
    if n < 2:
        return 0.0

    i = int(np.searchsorted(ss, ss[-1] - max(span_m, _EPS)))
    i = min(max(i, 0), n - 2)

    ex, ey = float(xy[-1, 0]), float(xy[-1, 1])
    dx, dy = ex - float(xy[i, 0]), ey - float(xy[i, 1])
    if math.hypot(dx, dy) < 1e-6:
        # 종점 부근이 한 자리에 뭉쳐 있으면 유효 변위가 나올 때까지 뒤로 간다
        for j in range(n - 2, -1, -1):
            dx, dy = ex - float(xy[j, 0]), ey - float(xy[j, 1])
            if math.hypot(dx, dy) >= 1e-6:
                break
        else:
            return 0.0
    return math.atan2(dy, dx)


def resample_by_arclength(arr: np.ndarray, ds: float) -> np.ndarray:
    """arr (N,K), col0=x col1=y 를 호길이 ds 등간격으로 전 컬럼 선형보간.

    GPS 원시 점은 속도에 따라 밀도가 제각각이라(정차 시 한 자리에 수백 점)
    반드시 등간격화해야 lookahead·CTE 계산이 일관된다."""
    arr = drop_stationary(arr)
    if len(arr) < 2:
        return arr
    if ds <= 0.0:
        raise ValueError('ds 는 0보다 커야 함')

    s = _cumulative_s(arr[:, 0], arr[:, 1])
    total = s[-1]
    if total < ds:
        return arr

    # 종점을 반드시 포함하면서 간격을 균일하게 유지한다.
    # arange 로 찍고 종점을 덧붙이면 마지막 구간만 짧아져 간격이 불균일해진다.
    n_seg = max(1, int(round(total / ds)))
    s_new = np.linspace(0.0, total, n_seg + 1)

    out = np.empty((len(s_new), arr.shape[1]), dtype=np.float64)
    for k in range(arr.shape[1]):
        out[:, k] = np.interp(s_new, s, arr[:, k])
    return out


def smooth_xy(x: np.ndarray, y: np.ndarray, window: int) -> Tuple[np.ndarray, np.ndarray]:
    """이동평균 평활. 양 끝 window//2 점은 원본 유지 (끝점 수축 방지)."""
    n = len(x)
    if window is None or window < 3 or n < window:
        return x.copy(), y.copy()
    if window % 2 == 0:
        window += 1
    half = window // 2
    kern = np.ones(window, dtype=np.float64) / float(window)

    xs = x.copy()
    ys = y.copy()
    xs[half:n - half] = np.convolve(x, kern, mode='valid')
    ys[half:n - half] = np.convolve(y, kern, mode='valid')
    return xs, ys


def fit_straight(x: np.ndarray, y: np.ndarray) -> Tuple[np.ndarray, np.ndarray]:
    """PCA 주축에 전 점을 직교 투영 → 완전한 직선.

    진짜 직선 구간에만 쓸 것. 실제로 휜 구간에 적용하면 경로가 주행 가능
    영역을 벗어날 수 있다."""
    n = len(x)
    if n < 2:
        return x.copy(), y.copy()

    cx, cy = float(np.mean(x)), float(np.mean(y))
    p = np.stack([x - cx, y - cy], axis=1)          # (N,2)
    # 공분산 최대 고유벡터 = 주축
    cov = p.T @ p
    evals, evecs = np.linalg.eigh(cov)
    axis = evecs[:, int(np.argmax(evals))]          # 단위벡터
    t = p @ axis                                    # 주축 위 스칼라 좌표
    return cx + t * axis[0], cy + t * axis[1]


def recompute_yaw(x: np.ndarray, y: np.ndarray) -> np.ndarray:
    """경로 접선 방향. 내부는 중앙차분, 양 끝은 전/후방 차분.

    녹화된 HDT heading을 쓰지 않는 이유: heading은 차체 방향이라 슬립·
    장착오차가 섞이지만, 추종에 필요한 건 '경로가 향하는 방향'이다."""
    n = len(x)
    if n < 2:
        return np.zeros(n, dtype=np.float64)

    yaw = np.empty(n, dtype=np.float64)
    yaw[0] = math.atan2(y[1] - y[0], x[1] - x[0])
    yaw[-1] = math.atan2(y[-1] - y[-2], x[-1] - x[-2])
    if n > 2:
        dx = x[2:] - x[:-2]
        dy = y[2:] - y[:-2]
        yaw[1:-1] = np.arctan2(dy, dx)
    return yaw


def compute_curvature(x: np.ndarray, y: np.ndarray) -> np.ndarray:
    """3점 외접원 곡률 κ [1/m]. 부호 + = 좌선회. 직선이면 ≈0."""
    n = len(x)
    k = np.zeros(n, dtype=np.float64)
    if n < 3:
        return k

    x0, y0 = x[:-2], y[:-2]
    x1, y1 = x[1:-1], y[1:-1]
    x2, y2 = x[2:], y[2:]

    # 삼각형 부호있는 면적의 2배
    cross = (x1 - x0) * (y2 - y0) - (y1 - y0) * (x2 - x0)
    a = np.hypot(x1 - x0, y1 - y0)
    b = np.hypot(x2 - x1, y2 - y1)
    c = np.hypot(x2 - x0, y2 - y0)
    denom = a * b * c
    with np.errstate(divide='ignore', invalid='ignore'):
        k_mid = np.where(denom > _EPS, 2.0 * cross / denom, 0.0)

    k[1:-1] = k_mid
    k[0] = k_mid[0]
    k[-1] = k_mid[-1]
    return np.nan_to_num(k)


def speed_profile_const_with_taper(s: np.ndarray,
                                   v_target: float,
                                   a_dec: float,
                                   v_min: float = 0.0) -> np.ndarray:
    """상수 속도 + 종점 감속 taper.

        v_i = min(v_target, sqrt(2·a_dec·(S - s_i)))

    물리적으로 "여기서부터 a_dec 로 감속하면 종점에 딱 0이 되는 속도".
    마지막 점은 0으로 강제한다."""
    S = float(s[-1]) if len(s) else 0.0
    remain = np.maximum(S - s, 0.0)
    v = np.minimum(float(v_target), np.sqrt(2.0 * max(a_dec, _EPS) * remain))
    v = np.maximum(v, v_min)
    if len(v):
        v[-1] = 0.0
    return v


def build_route(raw: np.ndarray,
                *,
                name: str,
                proj_string: str,
                ds: float = 0.5,
                mode: str = 'smooth',
                smooth_window: int = 11,
                v_target: float = 1.5,
                a_dec: float = 1.0,
                require_fix_quality: int = 4,
                trim_stationary_s: float = 2.0,
                trim_speed_mps: float = 0.1,
                trim_backtrack_span_m: float = 5.0,
                is_loop: bool = False,
                meta: Optional[dict] = None) -> Route:
    """녹화 원본(RAW_COLUMNS 순서) → 완성 Route.

    mode: 'smooth'(기본, 이동평균) | 'straight'(PCA 직선 투영) | 'raw'(가공 없음)
    trim_stationary_s: 양 끝 정차 판정 시간간격 임계 [s]. 0이면 비활성.
    trim_speed_mps:    양 끝 정차 판정 속도 임계 [m/s]. 0이면 비활성.
    trim_backtrack_span_m: 꼬리 역행 판정 구간 [m]. 0이면 비활성.
    """
    if mode not in ('smooth', 'straight', 'raw'):
        raise ValueError(f'알 수 없는 mode: {mode}')
    raw = np.asarray(raw, dtype=np.float64)
    if raw.ndim != 2 or raw.shape[1] != len(RAW_COLUMNS):
        raise ValueError(f'raw 형상 오류: {raw.shape}, 기대 (N,{len(RAW_COLUMNS)})')
    if len(raw) < 2:
        raise ValueError(f'점 개수 부족: {len(raw)}')

    raw, n_head, n_tail = trim_stationary_ends(raw, trim_stationary_s,
                                               trim_speed_mps)
    if len(raw) < 2:
        raise ValueError('정차 구간 제거 후 점 개수 부족')

    # 시간간격·속도 트림을 통과했더라도 꼬리가 전진하지 않는 경우가 있다
    # (GPS 속도가 1 km/h 단위로 양자화되어 제자리 지터를 정상 주행으로 보고).
    raw, n_back = trim_backtracking_tail(raw, trim_backtrack_span_m)
    n_tail += n_back
    if len(raw) < 2:
        raise ValueError('역행 꼬리 제거 후 점 개수 부족')

    # 리샘플용으로 col0=x, col1=y 가 되도록 재배열
    packed = np.stack([
        raw[:, RAW_IDX['x']],
        raw[:, RAW_IDX['y']],
        raw[:, RAW_IDX['lat']],
        raw[:, RAW_IDX['lon']],
        raw[:, RAW_IDX['alt']],
        raw[:, RAW_IDX['fix_quality']],
    ], axis=1)

    rs = resample_by_arclength(packed, ds)
    if len(rs) < 2:
        raise ValueError('리샘플 후 점 개수 부족 (이동거리가 너무 짧음)')

    x, y = rs[:, 0], rs[:, 1]
    lat, lon, alt = rs[:, 2], rs[:, 3], rs[:, 4]
    fixq = rs[:, 5]

    if mode == 'smooth':
        x, y = smooth_xy(x, y, smooth_window)
    elif mode == 'straight':
        x, y = fit_straight(x, y)

    s = _cumulative_s(x, y)
    yaw = recompute_yaw(x, y)
    kappa = compute_curvature(x, y)
    v = speed_profile_const_with_taper(s, v_target, a_dec)

    # 저품질 구간 표시.
    # NMEA fix quality 코드는 크기 순서가 품질 순서가 아니다
    # (4=RTK Fixed 가 최상, 5=RTK Float 는 그보다 나쁨). 따라서 대소 비교가
    # 아니라 "요구 코드와 같은가"로 판정한다. 리샘플 보간으로 생긴 소수값은
    # 전이 구간이므로 함께 저품질로 본다.
    if require_fix_quality > 0:
        low = np.abs(fixq - float(require_fix_quality)) > 0.5
    else:
        low = np.zeros(len(fixq), dtype=bool)

    wps: List[Waypoint] = []
    n = len(x)
    for i in range(n):
        flags = FLAG_LOW_QUALITY if low[i] else 0
        if i == n - 1 and not is_loop:
            flags |= FLAG_GOAL
        wps.append(Waypoint(
            seq=i, lat=float(lat[i]), lon=float(lon[i]), alt=float(alt[i]),
            x=float(x[i]), y=float(y[i]), yaw=float(yaw[i]), s=float(s[i]),
            curvature=float(kappa[i]), v_target=float(v[i]), flags=int(flags),
        ))

    m = dict(meta or {})
    m.update({
        'sample_ds':          ds,
        'postprocess_mode':   mode,
        'smooth_window':      smooth_window if mode == 'smooth' else None,
        'v_target_mps':       v_target,
        'a_dec_mps2':         a_dec,
        'raw_points':         int(len(raw)),
        'low_quality_points': int(np.sum(low)),
        'trim_stationary_s':  trim_stationary_s,
        'trim_speed_mps':     trim_speed_mps,
        'trim_backtrack_span_m': trim_backtrack_span_m,
        'trimmed_head':       int(n_head),
        'trimmed_tail':       int(n_tail),
    })
    return Route(name=name, wps=wps, proj_string=proj_string,
                 is_loop=is_loop, meta=m)


# ─────────────────────────────────────────────────────────────────────
# 추종 계산
# ─────────────────────────────────────────────────────────────────────

def closest_index(xy: np.ndarray, px: float, py: float,
                  hint: Optional[int] = None,
                  back: int = 5, fwd: int = 60) -> int:
    """경로 상 가장 가까운 점의 인덱스.

    hint(직전 인덱스)가 있으면 [hint-back, hint+fwd] 국소 구간만 본다.
    전역 argmin 을 매 주기 돌리면 왕복로/인접차선에서 반대편 구간으로
    순간 점프하는 현상이 생긴다 (레인렛 시절 lane_jitter 조사 참고)."""
    n = len(xy)
    if n == 0:
        raise ValueError('빈 경로')
    if n == 1:
        return 0

    if hint is None:
        lo, hi = 0, n
    else:
        lo = max(0, int(hint) - int(back))
        hi = min(n, int(hint) + int(fwd) + 1)
        if hi - lo < 2:
            lo, hi = max(0, n - 2), n

    seg = xy[lo:hi]
    d2 = (seg[:, 0] - px) ** 2 + (seg[:, 1] - py) ** 2
    return lo + int(np.argmin(d2))


def cross_track_error(xy: np.ndarray, yaws: np.ndarray,
                      idx: int, px: float, py: float) -> float:
    """부호있는 횡방향 오차 [m]. + = 차량이 경로 진행방향 기준 '좌측'.

        t = (cos yaw, sin yaw)          경로 접선
        d = (px - wx, py - wy)          경로점 → 차량
        cte = t.x·d.y - t.y·d.x         (2D 외적)
    """
    wx, wy = float(xy[idx, 0]), float(xy[idx, 1])
    yaw = float(yaws[idx])
    dx, dy = px - wx, py - wy
    return math.cos(yaw) * dy - math.sin(yaw) * dx


def _segment_circle(ax, ay, bx, by, px, py, ld):
    """선분 AB 와 중심(px,py)·반지름 ld 원의 전방 교점. 없으면 None.

        P = A + t·(B-A),  |P - C| = ld
        a = d·d,  b = 2·f·d,  c = f·f - ld²   (d = B-A, f = A-C)
    """
    dx, dy = bx - ax, by - ay
    fx, fy = ax - px, ay - py
    a = dx * dx + dy * dy
    if a < _EPS:
        return None
    b = 2.0 * (fx * dx + fy * dy)
    c = fx * fx + fy * fy - ld * ld
    disc = b * b - 4.0 * a * c
    if disc < 0.0:
        return None
    sq = math.sqrt(disc)
    for t in ((-b + sq) / (2.0 * a), (-b - sq) / (2.0 * a)):   # 전방 = 큰 근
        if 0.0 <= t <= 1.0:
            return ax + t * dx, ay + t * dy
    return None


def lookahead_point(xy: np.ndarray, idx: int, px: float, py: float,
                    ld: float,
                    extend_yaw: Optional[float] = None
                    ) -> Tuple[float, float, bool]:
    """차량 중심 반지름 ld 원과 경로의 전방 교점.

    "ld 이상 떨어진 첫 점"을 그냥 고르면 ds 간격(0.5 m)만큼 목표점이 계단식으로
    점프해서 조향이 떨린다. 선분-원 교차를 해석적으로 풀어 보간한다.

    extend_yaw 를 주면 경로 종점 이후를 그 방향으로 가상 연장해서 계속 푼다.
    이게 없으면 차량이 종점에 도달했을 때 마지막 점까지의 벡터 방향이 불안정해져
    (거리 → 0) 조향각이 발산한다 — 실측에서 로드휠 90°까지 튀었다.
    보통 경로의 마지막 yaw 를 넘긴다.

    반환 (lx, ly, found). found=False 는 실제 경로에서도 가상 연장에서도
    교점을 못 찾은 경우(마지막 점 반환)다.
    """
    n = len(xy)
    if n == 0:
        raise ValueError('빈 경로')
    if n == 1:
        return float(xy[0, 0]), float(xy[0, 1]), False

    i0 = max(0, min(int(idx), n - 2))
    for i in range(i0, n - 1):
        hit = _segment_circle(float(xy[i, 0]), float(xy[i, 1]),
                              float(xy[i + 1, 0]), float(xy[i + 1, 1]),
                              px, py, ld)
        if hit is not None:
            return hit[0], hit[1], True

    if extend_yaw is not None:
        ex, ey = float(xy[-1, 0]), float(xy[-1, 1])
        # 종점 이후를 접선 방향으로 넉넉히(2·ld) 연장
        gx = ex + 2.0 * ld * math.cos(extend_yaw)
        gy = ey + 2.0 * ld * math.sin(extend_yaw)
        hit = _segment_circle(ex, ey, gx, gy, px, py, ld)
        if hit is not None:
            return hit[0], hit[1], True

    return float(xy[-1, 0]), float(xy[-1, 1]), False


def pure_pursuit_steer(px: float, py: float, yaw: float,
                       lx: float, ly: float, wheelbase: float) -> float:
    """Pure Pursuit 로드휠 조향각 [rad].

        δ = atan2(2·L·sin(α), ld)      α = 차량 기준 목표점 방위각
    """
    dx_w = lx - px
    dy_w = ly - py
    # 목표점을 차량 좌표계로 회전
    cy, sy = math.cos(-yaw), math.sin(-yaw)
    fx = cy * dx_w - sy * dy_w
    fy = sy * dx_w + cy * dy_w

    ld = math.hypot(fx, fy)
    if ld < 1e-3:
        return 0.0
    alpha = math.atan2(fy, fx)
    return math.atan2(2.0 * wheelbase * math.sin(alpha), ld)


# ─────────────────────────────────────────────────────────────────────
# selftest
# ─────────────────────────────────────────────────────────────────────

# ─────────────────────────────────────────────────────────────────────
# 추측항법 (DR) — RTK 열화 구간을 GNSS 헤딩 + 휠 오도메트리로 통과한다
#
# 설계: docs/dr_fallback_design.md §4    측정 근거: docs/dr_mvp_shadow.md
#
# 원리는 섀도우 DR(localization_node.DRShadow)과 같다 — **헤딩을 적분하지
# 않는다.** 듀얼안테나 $GNHDT 헤딩은 위치 해가 무너져도 유효율 99.6~100% 로
# 살아 있으므로(실측 65,635 샘플), 추측해야 하는 것은 위치뿐이다. 고전 DR 의
# 발산항인 헤딩 누적이 없어 자전거 모델·조향비·축거가 위치 전파에 불필요하다
# (조향각은 §4-4 헤딩 게이트의 교차검증에만 쓴다).
#
#     p(t+dt) = p(t) + sign · v · dt · k_wheel · [cos ψ, sin ψ]
#
# 실측 정확도 (2026-09-10 저속 직선 세션, 표본 9,517):
#     경과 5 s  → 횡오차 중앙 1.4 cm / 95% 4.8 cm
#     경과 10 s → 횡오차 중앙 2.1 cm / 95% 7.1 cm
#     경과 15 s → 횡오차 중앙 1.6 cm / 95% 9.6 cm
# ─────────────────────────────────────────────────────────────────────

# pose 출처 (/autonomous/pose_source, std_msgs/UInt8)
SRC_GNSS_FIXED = 0     # RTK Fixed 실측 위치
SRC_DR         = 1     # 추측항법 위치 (복귀 슬루 중 포함)
SRC_INVALID    = 2     # DR 불가 — 소비자는 기존 정차 경로로 가야 한다

# DR 내부 모드
DR_GNSS   = 'GNSS'     # 정상. 매 Fixed 마다 앵커를 갱신한다
DR_ACTIVE = 'DR'       # 열화 구간을 DR 로 통과 중
DR_REJOIN = 'REJOIN'   # Fixed 복귀. 누적오차를 슬루로 흡수하는 중
DR_FAILED = 'FAILED'   # 게이트 실패/복귀 점프 과대 — Fixed 복귀까지 금지


class DeadReckoner:
    """추측항법 엔진 — ROS 무관 순수 계산. `--selftest` 로 검증한다.

    시각은 float 초로 받는다. 호출 규약:

        integrate(t, v, psi, sign, steer_deg)   휠 콜백 50 Hz
        update_fix(t, x, y, quality)            fix 콜백 20 Hz
            → (x_pub, y_pub, source)

    좌표는 localization 이 발행하는 것과 같은 **안테나 위치**다. lever arm 을
    주면 내부적으로 후축으로 옮겨 전파한 뒤 다시 안테나로 되돌려 놓으므로,
    발행 좌표의 의미(= 기존 경로 CSV 의 기준점)는 바뀌지 않는다.
    docs/dr_fallback_design.md §6-3 의 base_footprint 정의 충돌을 건드리지
    않기 위한 선택이다.
    """

    def __init__(self, k_wheel=1.0, lever_arm=(0.0, 0.0), wheelbase=2.6,
                 steering_ratio=15.0, allow_quality=(5, 2), estimated_quality=6,
                 yaw_rate_max_deg=40.0, yaw_tol_deg=15.0, gate_fail_ticks=5,
                 gate_hold_s=1.0, gate_min_speed=0.3,
                 yaw_jump_deg=45.0, hdg_dt_max=0.2,
                 rejoin_snap_m=0.30, rejoin_rate_mps=0.50, rejoin_abort_m=2.0,
                 fail_hold_s=2.0, divergence_max_m=3.0, max_int_gap=0.5):
        self.k_wheel      = float(k_wheel)
        self.lever        = (float(lever_arm[0]), float(lever_arm[1]))
        self.wheelbase    = float(wheelbase)
        self.steer_ratio  = float(steering_ratio)
        self.allow_q      = tuple(int(q) for q in allow_quality)
        self.estimated_q  = int(estimated_quality)
        self.yaw_rate_max = math.radians(float(yaw_rate_max_deg))
        self.yaw_tol      = math.radians(float(yaw_tol_deg))
        self.gate_ticks   = max(1, int(gate_fail_ticks))
        self.gate_hold_s  = float(gate_hold_s)
        self.gate_min_v   = float(gate_min_speed)
        self.yaw_jump     = math.radians(float(yaw_jump_deg))
        self.hdg_dt_max   = float(hdg_dt_max)
        self.snap_m       = float(rejoin_snap_m)
        self.fail_hold_s  = float(fail_hold_s)
        self.diverge_max  = float(divergence_max_m)
        self.rejoin_rate  = float(rejoin_rate_mps)
        self.abort_m      = float(rejoin_abort_m)
        self.max_int_gap  = float(max_int_gap)

        self.mode      = DR_GNSS
        self.gate_ok   = True
        self.elapsed_s = 0.0     # DR 경과 (예산 판정은 소비자가 한다)
        self.dist_m    = 0.0     # DR 로 전파한 거리
        self.last_jump = 0.0     # 마지막 복귀 점프 — DR 정확도의 상시 계측기
        self.n_enter   = 0
        self.n_abort   = 0
        self.diverge_m = 0.0     # DR 예측과 열화 GNSS 의 거리 (독립 감시)
        self.fail_reason = ''

        self._anchor     = None  # 마지막 Fixed 안테나 위치
        self._anchor_psi = None  # 그때의 헤딩 (lever arm 되돌림에 필요)
        self._dx = self._dy = 0.0        # 후축 누적 변위
        self._offx = self._offy = 0.0    # 복귀 슬루 잔여 오프셋
        self._t0 = None
        self._psi = None                 # 슬루 제한된 헤딩 (전파에 쓰는 값)
        self._psi_meas = None            # 직전 헤딩 측정값
        self._psi_meas_t = None          # 그 측정값이 '바뀐' 시각
        self._last_t = None
        self._gate_fail = 0
        self._gate_hold_until = None
        self._fail_until = None
        self._abort_streak = 0
        self._div_streak = 0

    # ── 입력 ─────────────────────────────────────────────────────────
    def integrate(self, t, v_mps, psi_meas, sign=1, steer_deg=None):
        """휠 속도 콜백에서 호출. 헤딩은 적분하지 않고 측정값을 그대로 쓴다.

        sign      : +1=D, −1=R, 0=그 외 (휠속은 부호가 없다)
        steer_deg : 조향휠 각 [deg]. None 이면 게이트 ②를 건너뛴다
        """
        t = float(t)
        if self._psi is None:
            self._psi = psi_meas
        self._gate(t, v_mps, psi_meas, steer_deg)

        last, self._last_t = self._last_t, t
        if last is None:
            return
        dt = t - last
        if not (0.0 < dt <= self.max_int_gap):
            return                      # 공백 구간은 적분에서 제외한다
        self._psi = _slew_angle(self._psi, psi_meas, self.yaw_rate_max, dt)
        if self.mode == DR_FAILED:
            return
        self._decay_offset(dt)
        # ★ 정상(GNSS) 구간에서도 누적한다. 매 Fixed 마다 앵커와 함께 0 으로
        #   되돌아가므로, 열화가 시작되는 순간 '마지막 Fixed 이후의 이동'이
        #   이미 들어 있는 상태가 된다.
        d = float(sign) * float(v_mps) * dt * self.k_wheel
        self._dx += d * math.cos(self._psi)
        self._dy += d * math.sin(self._psi)
        if self.mode in (DR_ACTIVE, DR_REJOIN):
            self.dist_m += abs(d)

    def update_fix(self, t, x, y, quality):
        """fix 콜백에서 호출. 발행할 (x, y, source) 를 돌려준다."""
        t, q = float(t), int(quality)
        fixed = (q == 4)
        allowed = (q in self.allow_q) or (q == self.estimated_q)

        # ★ 예산 시계는 **fix 기준**으로 센다. integrate 안에서 세면 휠
        #   입력이 끊겼을 때 경과가 함께 멈춰, 소비자가 예산 초과를 영영
        #   보지 못한 채 얼어붙은 위치로 계속 달린다.
        if self._t0 is not None and self.mode in (DR_ACTIVE, DR_REJOIN):
            self.elapsed_s = t - self._t0

        # 휠 오도메트리가 끊긴 DR 은 '위치를 추측'하는 것이 아니라 그냥
        # 멈춰 있는 위치를 계속 발행하는 것이다 — 즉시 중단한다.
        if self.mode in (DR_ACTIVE, DR_REJOIN) and (
                self._last_t is None or (t - self._last_t) > self.max_int_gap):
            self._to_failed(t)
            return x, y, SRC_INVALID

        if self.mode == DR_FAILED:
            # ★ 바로 다음 Fixed 에 복귀시키면 안 된다. 실패 판정은 '방금까지
            #   쓰던 위치가 틀렸다'는 뜻이라 소비자(follower)가 제동하고
            #   회복을 확인할 시간이 필요한데, INVALID 가 한 샘플만 뜨면
            #   20 Hz 제어 루프가 통째로 놓친다.
            if fixed and (self._fail_until is None or t >= self._fail_until):
                self._to_gnss(x, y)
                return x, y, SRC_GNSS_FIXED
            return x, y, SRC_INVALID

        if fixed:
            if self.mode == DR_GNSS:
                self._to_gnss(x, y)
                return x, y, SRC_GNSS_FIXED
            return self._rejoin(t, x, y)

        if allowed and self.gate_ok:
            if self.mode == DR_GNSS:
                if self._anchor is None:
                    return x, y, SRC_INVALID    # 시작점이 없다
                # ★ _dx/_dy 를 여기서 리셋하지 않는다. 누적 변위는 마지막
                #   Fixed(_to_gnss)에서 이미 0 으로 시작했고, 그 뒤로 계속
                #   쌓이고 있다. 진입 시점에 다시 0 으로 만들면 '마지막 Fixed
                #   → 열화 첫 샘플' 사이의 이동(fix 주기 50 ms)이 통째로
                #   사라져 상시 오차가 된다. 앵커는 마지막 Fixed 위치다.
                self.mode = DR_ACTIVE
                self._t0 = t
                self.dist_m = self.elapsed_s = 0.0
                self.n_enter += 1
            px, py = self.predict()

            # ★ DR 중 유일한 **독립** 검증이다.
            #   lost_cte_m 은 DR pose 로 CTE 를 재므로 DR 오차와 함께
            #   드리프트해 발산을 못 잡는다. 복귀 점프는 예산이 끝나야
            #   나오므로 최대 60 s 뒤다 — 그 사이 1 m/s 로 60 m 를 눈 감고
            #   간다. 그래서 '제어에 쓰기엔 나쁘지만 존재하는' 열화 GNSS 를
            #   감시자로 쓴다.
            #   Float/DGPS 의 지배 오차는 치우침 30 cm~1 m 로 **유계**이고
            #   (설계 §3-1), 60 s DR 의 예상 오차는 약 20 cm 다. 임계를
            #   3 m 로 두면 정상 구간에서는 절대 안 걸리고, 휠 스케일 폭주나
            #   헤딩 고착 같은 통째 발산만 잡힌다.
            self.diverge_m = math.hypot(px - x, py - y)
            if self.diverge_m > self.diverge_max:
                self._div_streak += 1
                if self._div_streak >= self.gate_ticks:
                    self.fail_reason = (f'DR 발산 {self.diverge_m:.2f} m > '
                                        f'{self.diverge_max:.1f} m '
                                        f'(열화 GNSS 대조)')
                    self._to_failed(t)
                    return x, y, SRC_INVALID
            else:
                self._div_streak = 0
            return px, py, SRC_DR

        # 품질 0/1/기타, 또는 게이트 실패 → DR 금지
        if self.mode in (DR_ACTIVE, DR_REJOIN):
            self._to_failed(t)
        return x, y, SRC_INVALID

    # ── 출력 ─────────────────────────────────────────────────────────
    def invalidate(self, t, reason=''):
        """외부 사유로 DR 을 중단시킨다 (예: 헤딩 토픽 두절).

        DeadReckoner 는 psi 를 인자로 받으므로 '값이 안 바뀐 것'과 '입력이
        끊긴 것'을 스스로 구분할 수 없다. 그 판단은 노드가 하고 여기로
        내려보낸다. 2026-08-24 에 \$GNHDT 필드가 비어 헤딩이 그대로 얼어붙은
        사고가 있었다 — 그때 DR 이 켜져 있었다면 얼어붙은 방향으로 계속
        전파했을 것이다.
        """
        self.gate_ok = False
        self._gate_fail = self.gate_ticks
        self._gate_hold_until = float(t) + self.gate_hold_s
        self.fail_reason = reason
        if self.mode in (DR_ACTIVE, DR_REJOIN):
            self._to_failed(float(t))

    def predict(self):
        """현재 DR 추정 안테나 위치."""
        if self._anchor is None:
            return None
        ax, ay = self._anchor
        lx, ly = self.lever
        px = ax + self._dx + self._offx
        py = ay + self._dy + self._offy
        if lx or ly:
            # 앵커 시점 안테나 → 후축 (빼고), 현재 헤딩으로 다시 안테나 (더하고).
            # 직선에서는 두 항이 상쇄되어 0 이다.
            p0, p1 = self._anchor_psi, self._psi
            if p0 is not None and p1 is not None:
                c0, s0, c1, s1 = (math.cos(p0), math.sin(p0),
                                  math.cos(p1), math.sin(p1))
                px += (lx * c1 - ly * s1) - (lx * c0 - ly * s0)
                py += (lx * s1 + ly * c1) - (lx * s0 + ly * c0)
        return px, py

    def status(self):
        """(elapsed_s, dist_m, last_jump_m, gate_ok, diverge_m).

        ★ 5번째(diverge_m)는 나중에 붙였다. 기존 소비자는 앞 4개만 읽으므로
          (follower `len(d) >= 4`, 패널 `[:4]`) 호환이 깨지지 않는다.
        """
        return (self.elapsed_s, self.dist_m, self.last_jump,
                1.0 if self.gate_ok else 0.0, self.diverge_m)

    # ── 내부 ─────────────────────────────────────────────────────────
    def _to_gnss(self, x, y):
        """정상 상태로 되돌린다. 앵커를 실측 Fixed 위치로 새로 잡는다."""
        self.mode = DR_GNSS
        self._anchor = (x, y)
        self._anchor_psi = self._psi
        self._dx = self._dy = 0.0
        self._offx = self._offy = 0.0
        self._t0 = None
        self.elapsed_s = self.dist_m = 0.0
        self._abort_streak = 0
        self._div_streak = 0
        self.diverge_m = 0.0
        self._fail_until = None

    def _to_failed(self, t):
        """DR 을 중단하고 유예시간 동안 INVALID 를 유지한다."""
        self.mode = DR_FAILED
        self._fail_until = t + self.fail_hold_s
        self._offx = self._offy = 0.0

    def _rejoin(self, t, x, y):
        """DR/REJOIN 중 Fixed 가 돌아왔다. 누적오차를 어떻게 흡수할지 정한다."""
        p = self.predict()
        jump = math.hypot(p[0] - x, p[1] - y) if p else 0.0
        self.last_jump = jump

        if jump > self.abort_m:
            # 큰 점프는 DR 이 틀렸다는 신호다 — 조용히 받아들이면 안 된다.
            # 단발 Fixed 이상치로 제동하지 않도록 연속 확인을 요구한다.
            self._abort_streak += 1
            if self._abort_streak >= self.gate_ticks:
                self._to_failed(t)
                self.n_abort += 1
                return x, y, SRC_INVALID
            return p[0], p[1], SRC_DR
        self._abort_streak = 0

        if jump <= self.snap_m:
            # Pure Pursuit 이 흡수할 수 있는 크기 — 즉시 복귀한다
            self._to_gnss(x, y)
            return x, y, SRC_GNSS_FIXED

        # 슬루 복귀. 앵커를 실측으로 옮기고 차이를 오프셋으로 넘겨 감쇠시킨다.
        # ★ 예산 시계(_t0)는 리셋하지 않는다 — 품질이 깜빡이는 동안 DR 이
        #   무한정 연장되는 것을 막는다. 완전 복귀(_to_gnss)에서만 풀린다.
        self.mode = DR_REJOIN
        self._offx, self._offy = p[0] - x, p[1] - y
        self._anchor = (x, y)
        self._anchor_psi = self._psi
        self._dx = self._dy = 0.0
        return x + self._offx, y + self._offy, SRC_DR

    def _decay_offset(self, dt):
        if self.mode != DR_REJOIN:
            return
        d = math.hypot(self._offx, self._offy)
        step = self.rejoin_rate * dt
        if d <= step or d <= _EPS:
            # 오프셋이 소진됐다. 앵커는 이미 실측 Fixed 위치이므로 정상 복귀다.
            self._to_gnss(*self._anchor)
            return
        k = (d - step) / d
        self._offx *= k
        self._offy *= k

    def _gate(self, t, v_mps, psi_meas, steer_deg):
        """헤딩 이상치 게이트 (§4-4).

        Float 에서 |Δhdg| 최대 166.19° 가 관측됐다. 한 번 적분에 들어가면
        위치가 즉시 발산한다. IMU 가 없으므로 독립 검증 수단은 조향각+휠속의
        자전거 모델뿐이다.

        ★ 설계문서는 ①도 연속 실패를 요구하지만, ① 위반은 **물리적으로 불가능한
          값**이라 단발로도 증거가 충분하다. 게다가 뒤집힘은 전이 한 틱에서만
          큰 Δψ 를 내고 그 다음부터는 조용하므로, 연속 확인을 요구하면 영영
          걸리지 않는다. 그래서 ①은 즉시, ②(모델 불일치)만 연속 확인이다.
        """
        prev, prev_t = self._psi_meas, self._psi_meas_t
        if prev is None or psi_meas != prev:
            self._psi_meas, self._psi_meas_t = psi_meas, t
        # 헤딩 소스는 20 Hz, 이 콜백은 50 Hz 라 같은 값이 반복 들어온다.
        # 값이 실제로 바뀐 샘플에서만 판정한다.
        if prev is None or prev_t is None or psi_meas == prev:
            self._gate_release(t)
            return
        step = normalize_angle(psi_meas - prev)     # 샘플간 각도 계단

        # ── ① 이상치: **rate 가 아니라 계단 크기로 판정한다** ──────────
        # 처음에는 |Δψ|/Δt 를 차량 yaw rate 상한(40 °/s)과 비교했는데,
        # 그것이 실차에서 DR 을 매번 끊었다. 실측 헤딩 지터가 그 임계를
        # 정상적으로 넘기 때문이다 (설계 §2-1):
        #     Fixed  샘플간 |Δhdg| 최대 16.65°  → 20 Hz 로 333 °/s
        #     Float  샘플간 |Δhdg| 최대 166.19° → 20 Hz 로 3324 °/s
        # 40 °/s 는 **차체의 물리적 yaw rate 상한**이지 GNSS 헤딩 샘플의
        # 이상치 임계가 아니다. 두 역할을 한 상수로 겸했던 것이 잘못이다.
        # 계단으로 보면 16.65° 와 166° 사이가 10배로 벌어져 깨끗이 갈린다.
        # 게다가 계단은 Δt 를 쓰지 않으므로 헤딩 레이트가 흔들려도
        # (50 Hz 콜백 · 20 Hz 소스) 판정이 부풀지 않는다.
        # 실제 전파를 지키는 것은 ③ 슬루 클램프다 — 지터가 들어와도
        # 전파 헤딩은 틱당 yaw_rate_max·dt(=0.8° @50 Hz) 만 움직인다.
        if abs(step) > self.yaw_jump:
            self.fail_reason = (f'헤딩 계단 {math.degrees(step):+.1f}° > '
                                f'{math.degrees(self.yaw_jump):.0f}°')
            self._gate_trip(t, self.gate_ticks)     # ① 즉시
            return

        # ── ② 자전거 모델 교차검증 (연속 실패 시에만 중단) ────────────
        dt = t - prev_t
        # ★ 여기서는 **참 Δt** 를 써야 한다. 예전에 ① 때문에 넣었던
        #   dt 상한(0.1 s)이 ② 까지 오염시켰다 — 근사 직선 주행에서 헤딩
        #   값이 몇 틱 같다가 2° 바뀌면 참 Δt 0.15 s 를 0.1 로 잘라
        #   관측 rate 가 20 °/s 로 부풀고, 모델은 ~0 이라 |차이|가 임계를
        #   넘는다. 그게 근사 직선에서 반복되니 연속 실패가 금방 찼다.
        if not (0.0 < dt <= self.hdg_dt_max):
            self._gate_release(t)      # Δt 가 이상하면 ② 를 평가하지 않는다
            return
        if steer_deg is not None and abs(v_mps) >= self.gate_min_v:
            rate = step / dt
            delta = math.radians(float(steer_deg) / max(self.steer_ratio, _EPS))
            model = v_mps * math.tan(delta) / max(self.wheelbase, _EPS)
            if abs(rate - model) > self.yaw_tol:
                self.fail_reason = (
                    f'모델 불일치 관측 {math.degrees(rate):+.1f}°/s vs '
                    f'모델 {math.degrees(model):+.1f}°/s '
                    f'(조향 {steer_deg:+.1f}° v {v_mps:.2f} m/s)')
                self._gate_trip(t, 1)               # ② 연속 확인
                return
        self._gate_fail = 0
        self._gate_release(t)

    def _gate_trip(self, t, weight):
        self._gate_fail += int(weight)
        if self._gate_fail >= self.gate_ticks:
            self.gate_ok = False
            self._gate_hold_until = t + self.gate_hold_s
            if self.mode in (DR_ACTIVE, DR_REJOIN):
                self._to_failed(t)

    def _gate_release(self, t):
        """이상이 멎고 유예가 지나면 게이트를 되돌린다 (영구 래치 아님)."""
        if self.gate_ok:
            return
        if self._gate_hold_until is not None and t >= self._gate_hold_until:
            self.gate_ok = True
            self._gate_fail = 0
            self._gate_hold_until = None
            self.fail_reason = ''


def _slew_angle(cur, target, max_rate, dt):
    """각도 슬루 제한 (게이트 ③). wrap 을 고려해 최단 방향으로 움직인다."""
    d = normalize_angle(target - cur)
    step = max_rate * dt
    if d > step:
        d = step
    elif d < -step:
        d = -step
    return normalize_angle(cur + d)


def _make_raw_line(length=100.0, step=0.13, heading_deg=90.0, fixq=4.0):
    """합성 직선 원본 (동쪽 진행). heading_deg 는 NMEA 규약(북=0, CW)."""
    n = int(length / step) + 1
    rows = []
    for i in range(n):
        x = i * step
        rows.append([i * 0.05, 36.0 + i * 1e-7, 127.0 + i * 1e-7, 70.0,
                     x, 0.0, heading_deg, 1.5, fixq])
    return np.array(rows, dtype=np.float64)


def _make_raw_arc(radius=20.0, sweep_deg=90.0, step_deg=0.3, fixq=4.0):
    """합성 원호 원본 (반시계, 곡률 +1/R)."""
    rows = []
    k = 0
    for a in np.arange(0.0, math.radians(sweep_deg), math.radians(step_deg)):
        x = radius * math.sin(a)
        y = radius * (1.0 - math.cos(a))
        rows.append([k * 0.05, 36.0, 127.0, 70.0, x, y, 0.0, 1.5, fixq])
        k += 1
    return np.array(rows, dtype=np.float64)


def _selftest() -> int:
    import tempfile

    passed, failed = 0, 0

    def check(name, cond, detail=''):
        nonlocal passed, failed
        if cond:
            passed += 1
            print(f'  ok   {name}')
        else:
            failed += 1
            print(f'  FAIL {name}   {detail}')

    proj = ('+proj=tmerc +lat_0=36.7293749 +lon_0=127.442852 +k=1 '
            '+x_0=0 +y_0=0 +datum=WGS84 +units=m +no_defs')

    print('\n[1] 직선 100 m, ds=0.5')
    r = build_route(_make_raw_line(100.0), name='line', proj_string=proj,
                    ds=0.5, mode='smooth', v_target=1.5, a_dec=1.0)
    check('점 개수 201', len(r) == 201, f'실제 {len(r)}')
    check('총 길이 ≈100 m', abs(r.length() - 100.0) < 0.6, f'{r.length():.3f}')
    d_s = np.diff(r.ss())
    check('간격 균일 0.5±0.01', float(np.max(np.abs(d_s - 0.5))) < 0.01,
          f'max dev {float(np.max(np.abs(d_s-0.5))):.4f}')
    check('yaw ≈ 0 (동쪽)', float(np.max(np.abs(r.yaws()))) < 1e-6,
          f'{float(np.max(np.abs(r.yaws()))):.2e}')
    check('κ ≈ 0', float(np.max(np.abs([w.curvature for w in r.wps]))) < 1e-4)
    check('종점 v=0', abs(r.wps[-1].v_target) < 1e-6)
    check('종점 GOAL 플래그', r.wps[-1].has(FLAG_GOAL))
    check('validate 경고 없음', r.validate(0.5) == [], str(r.validate(0.5)))

    print('\n[2] 속도 프로파일 taper')
    v = r.vs()
    check('중간 구간 = v_target', abs(v[50] - 1.5) < 1e-6, f'{v[50]:.3f}')
    # 종점 1.125 m 전 → sqrt(2*1.0*1.125) = 1.5 → 그 안쪽부터 감속
    check('종점 근처 감속', v[-2] < 1.5 and v[-2] > 0.0, f'{v[-2]:.3f}')
    check('단조 비증가(끝부분)', bool(np.all(np.diff(v[-10:]) <= 1e-9)))

    print('\n[3] 원호 R=20, κ 검증')
    ra = build_route(_make_raw_arc(20.0, 90.0), name='arc', proj_string=proj,
                     ds=0.5, mode='raw', v_target=1.5, a_dec=1.0)
    k_mid = float(np.median([w.curvature for w in ra.wps[5:-5]]))
    check('κ ≈ +0.05 (±5%)', abs(k_mid - 0.05) < 0.0025, f'{k_mid:.5f}')

    print('\n[4] cross_track_error 부호')
    xy, yaws = r.xy(), r.yaws()
    i = closest_index(xy, 50.0, 1.0)
    check('좌측 +1.0 m', abs(cross_track_error(xy, yaws, i, 50.0, 1.0) - 1.0) < 1e-6,
          f'{cross_track_error(xy, yaws, i, 50.0, 1.0):.6f}')
    i = closest_index(xy, 50.0, -1.0)
    check('우측 -1.0 m', abs(cross_track_error(xy, yaws, i, 50.0, -1.0) + 1.0) < 1e-6,
          f'{cross_track_error(xy, yaws, i, 50.0, -1.0):.6f}')

    print('\n[5] lookahead 보간')
    lx, ly, found = lookahead_point(xy, closest_index(xy, 10.0, 0.0), 10.0, 0.0, 5.0)
    check('found', found)
    check('정확히 5 m 앞', abs(lx - 15.0) < 1e-6 and abs(ly) < 1e-6, f'({lx:.4f},{ly:.4f})')
    # ds 배수가 아닌 거리도 보간되는지
    lx2, _, f2 = lookahead_point(xy, closest_index(xy, 10.0, 0.0), 10.0, 0.0, 5.3)
    check('비정수배 5.3 m 보간', f2 and abs(lx2 - 15.3) < 1e-6, f'{lx2:.4f}')
    # 경로 끝
    _, _, f3 = lookahead_point(xy, len(xy) - 3, 99.8, 0.0, 5.0)
    check('경로 끝 found=False', not f3)
    # 가상 연장: 종점 이후에도 교점이 잡히고 방향이 안정적이어야 한다
    lx4, ly4, f4 = lookahead_point(xy, len(xy) - 3, 99.8, 0.0, 5.0,
                                   extend_yaw=0.0)
    check('종점 연장 found=True', f4)
    check('종점 연장 위치 = 104.8 m', abs(lx4 - 104.8) < 1e-6 and abs(ly4) < 1e-6,
          f'({lx4:.4f},{ly4:.4f})')
    # 종점을 지난 뒤에도 조향이 발산하지 않아야 한다 (연장 없으면 alpha 불안정)
    worst_ext = worst_no = 0.0
    for off in np.arange(-0.4, 0.45, 0.05):
        ex, ey = 100.0 + off, 0.02
        i5 = closest_index(xy, ex, ey)
        p1 = lookahead_point(xy, i5, ex, ey, 3.0, extend_yaw=0.0)
        p0 = lookahead_point(xy, i5, ex, ey, 3.0)
        worst_ext = max(worst_ext, abs(math.degrees(
            pure_pursuit_steer(ex, ey, 0.0, p1[0], p1[1], 2.6))))
        worst_no = max(worst_no, abs(math.degrees(
            pure_pursuit_steer(ex, ey, 0.0, p0[0], p0[1], 2.6))))
    check('종점 통과 시 조향 안정(연장)', worst_ext < 2.0, f'{worst_ext:.2f}°')
    check('연장 없으면 발산 재현', worst_no > 10.0, f'{worst_no:.2f}°')

    print('\n[6] closest_index hint')
    check('hint 없이 전역', closest_index(xy, 50.0, 0.0) == 100)
    check('hint 국소', closest_index(xy, 50.0, 0.0, hint=98) == 100)
    # 뒤쪽에서 앞으로 못 튀는지 (back=5 제한)
    check('역행 제한', closest_index(xy, 10.0, 0.0, hint=100, back=5) >= 95)

    print('\n[7] pure_pursuit')
    d = pure_pursuit_steer(0.0, 0.0, 0.0, 10.0, 0.0, 2.6)
    check('정면 목표 → 조향 0', abs(d) < 1e-9, f'{d:.2e}')
    d = pure_pursuit_steer(0.0, 0.0, 0.0, 10.0, 1.0, 2.6)
    check('좌측 목표 → 좌조향(+)', d > 0.0, f'{d:.4f}')
    d = pure_pursuit_steer(0.0, 0.0, 0.0, 10.0, -1.0, 2.6)
    check('우측 목표 → 우조향(-)', d < 0.0, f'{d:.4f}')

    print('\n[8] slew_limit')
    check('상승 제한', abs(slew_limit(0.0, 100.0, 200.0, 0.05) - 10.0) < 1e-9)
    check('하강 제한', abs(slew_limit(0.0, -100.0, 200.0, 0.05) + 10.0) < 1e-9)
    check('범위 내 통과', abs(slew_limit(0.0, 5.0, 200.0, 0.05) - 5.0) < 1e-9)

    print('\n[9] CSV/YAML 왕복')
    with tempfile.TemporaryDirectory() as td:
        p = os.path.join(td, 'line.csv')
        r.save(p)
        r2 = Route.load(p)
        check('점 개수 일치', len(r2) == len(r))
        check('proj_string 일치', r2.proj_string == proj)
        check('is_loop 일치', r2.is_loop == r.is_loop)
        ok = all(
            abs(a.x - b.x) < 1e-4 and abs(a.y - b.y) < 1e-4 and
            abs(a.yaw - b.yaw) < 1e-6 and abs(a.s - b.s) < 1e-4 and
            abs(a.v_target - b.v_target) < 1e-3 and a.flags == b.flags and
            abs(a.lat - b.lat) < 1e-9 and abs(a.lon - b.lon) < 1e-9
            for a, b in zip(r.wps, r2.wps))
        check('전 필드 왕복 일치', ok)
        check('YAML 생성', os.path.isfile(os.path.join(td, 'line.yaml')))

    print('\n[10] straight 모드 + 저품질 플래그')
    noisy = _make_raw_line(50.0)
    noisy[:, RAW_IDX['y']] += np.random.RandomState(0).normal(0, 0.05, len(noisy))
    rst = build_route(noisy, name='st', proj_string=proj, ds=0.5, mode='straight',
                      v_target=1.5, a_dec=1.0)
    # PCA 주축은 노이즈에 따라 미세하게 기울 수 있다. 따라서 "y가 상수"가 아니라
    # "모든 점이 한 직선 위에 있는가"(첫점-끝점 직선까지의 수직거리 0)를 본다.
    P = rst.xy()
    v = P[-1] - P[0]
    v = v / np.linalg.norm(v)
    rel = P - P[0]
    resid = float(np.max(np.abs(rel[:, 0] * v[1] - rel[:, 1] * v[0])))
    check('straight → 완전 직선 (수직잔차 ~0)', resid < 1e-9, f'{resid:.2e}')
    check('straight → yaw 일정', float(np.std(rst.yaws())) < 1e-12,
          f'{float(np.std(rst.yaws())):.2e}')

    lowq = _make_raw_line(30.0)
    lowq[100:200, RAW_IDX['fix_quality']] = 5.0
    rlq = build_route(lowq, name='lq', proj_string=proj, ds=0.5, mode='raw',
                      v_target=1.5, a_dec=1.0, require_fix_quality=4)
    check('LOW_QUALITY 표시됨',
          any(w.has(FLAG_LOW_QUALITY) for w in rlq.wps))

    print('\n[11] 정차 구간 트림')
    # 앞 3점: 30/12/9초 간격으로 제자리 지그재그, 뒤 2점: 8/6초 정차
    line = _make_raw_line(40.0)
    line[:, RAW_IDX['t']] = np.arange(len(line)) * 0.05 + 60.0
    head = np.array([
        [0.0,  36.0, 127.0, 70.0, -0.15,  0.18, 90.0, 0.0, 4.0],
        [30.0, 36.0, 127.0, 70.0,  0.05, -0.12, 90.0, 0.0, 4.0],
        [42.0, 36.0, 127.0, 70.0, -0.10,  0.09, 90.0, 0.0, 4.0],
    ])
    tail = np.array([
        [line[-1, 0] + 8.0,  36.0, 127.0, 70.0, 39.9,  0.20, 90.0, 0.0, 4.0],
        [line[-1, 0] + 14.0, 36.0, 127.0, 70.0, 40.1, -0.15, 90.0, 0.0, 4.0],
    ])
    mixed = np.vstack([head, line, tail])

    tr, nh, nt = trim_stationary_ends(mixed, 2.0)
    check('앞 3점 제거', nh == 3, f'{nh}')
    check('뒤 2점 제거', nt == 2, f'{nt}')
    check('본문 보존', len(tr) == len(line), f'{len(tr)} vs {len(line)}')

    # 기준선은 두 트림을 모두 꺼야 한다. 속도 트림이 생긴 뒤로는
    # trim_stationary_s=0.0 만으로는 "트림 없음"이 되지 않는다.
    r_no = build_route(mixed, name='no', proj_string=proj, ds=0.5, mode='raw',
                       v_target=1.5, a_dec=1.0, trim_stationary_s=0.0,
                       trim_speed_mps=0.0)
    r_tr = build_route(mixed, name='tr', proj_string=proj, ds=0.5, mode='raw',
                       v_target=1.5, a_dec=1.0, trim_stationary_s=2.0)
    k_no = float(np.max(np.abs([w.curvature for w in r_no.wps])))
    k_tr = float(np.max(np.abs([w.curvature for w in r_tr.wps])))
    check('트림이 곡률 오염 제거', k_tr < k_no * 0.2, f'{k_no:.4f} → {k_tr:.4f}')
    d_no = float(np.min(np.diff(r_no.ss())))
    d_tr = float(np.min(np.diff(r_tr.ss())))
    check('트림이 간격 이상 제거', d_tr > 0.4 and d_no < 0.4, f'{d_no:.4f} → {d_tr:.4f}')
    check('메타 기록', r_tr.meta['trimmed_head'] == 3 and r_tr.meta['trimmed_tail'] == 2)
    check('비활성화 시 그대로', r_no.meta['trimmed_head'] == 0)

    # 속도 기반 트림 — VILS_01 실차 회귀.
    # 정차 중 GPS 지터가 record_min_ds 를 계속 넘으면 점이 정상 간격(0.1 s)으로
    # 기록되어 시간간격 트림이 통째로 실패한다. 그때 남은 꼬리가 뒤로 가면서
    # 마지막 yaw 가 뒤집히고, 종점 가상연장이 진행 반대로 뻗는다.
    jit = np.array([
        [line[-1, 0] + 0.1, 36.0, 127.0, 70.0, 40.10, 0.02, 90.0, 0.0, 4.0],
        [line[-1, 0] + 0.2, 36.0, 127.0, 70.0, 39.98, -0.05, 90.0, 0.0, 4.0],
        [line[-1, 0] + 0.4, 36.0, 127.0, 70.0, 39.92, 0.04, 90.0, 0.0, 4.0],
    ])
    jmix = np.vstack([line, jit])
    _, _, nt_dt = trim_stationary_ends(jmix, 2.0, 0.0)      # 시간간격만
    _, _, nt_sp = trim_stationary_ends(jmix, 2.0, 0.1)      # + 속도
    check('시간간격 트림은 지터 꼬리를 못 잡음', nt_dt == 0, f'{nt_dt}')
    check('속도 트림이 지터 꼬리 제거', nt_sp == 3, f'{nt_sp}')

    r_jit = build_route(jmix, name='j', proj_string=proj, ds=0.5, mode='raw',
                        v_target=1.5, a_dec=1.0, trim_stationary_s=2.0)
    # 꼬리가 남으면 마지막 yaw 가 진행방향(동쪽=0 rad)에서 뒤집힌다
    check('종점 yaw 보존', abs(normalize_angle(r_jit.yaws()[-1])) < math.radians(30),
          f'{math.degrees(r_jit.yaws()[-1]):.1f}°')
    check('지터 꼬리 경고 없음', not r_jit.validate(), f'{r_jit.validate()}')

    print('\n[12] 역행 꼬리 트림 (GPS 속도 양자화 대응)')
    # City_Centor_Zone_01 실차 회귀. GPS 는 속도를 1 km/h 단위로 보고하므로
    # 제자리 지터 중에도 0.278~0.833 m/s 가 찍힌다 → 속도 트림이 통과시킨다.
    # 마지막 점이 진행 방향으로 후퇴하면 yaw 가 뒤집힌다.
    body = _make_raw_line(30.0)
    body[:, RAW_IDX['t']] = np.arange(len(body)) * 0.05 + 10.0
    # 꼬리: 속도는 0.278(1km/h) 로 찍히지만 위치는 전진하지 않고 튄다
    bx = body[-1, RAW_IDX['x']]
    jit_xy = [(bx + 0.20, 0.05), (bx - 0.15, -0.08), (bx + 0.30, 0.06),
              (bx - 0.40, 0.02)]
    jt = np.array([[body[-1, 0] + 0.1 * (i + 1), 36.0, 127.0, 70.0,
                    jx, jy, 90.0, 0.278, 4.0]
                   for i, (jx, jy) in enumerate(jit_xy)])
    bmix = np.vstack([body, jt])

    _, nt_sp = (lambda t: (t[0], t[2]))(
        trim_stationary_ends(bmix, 2.0, 0.1))
    check('속도 트림은 양자화된 지터를 못 잡음', nt_sp == 0, f'{nt_sp}')
    _, nt_bk = trim_backtracking_tail(bmix, 5.0)
    check('역행 트림이 잡아냄', nt_bk > 0, f'{nt_bk}점 제거')

    r_bk = build_route(bmix, name='bk', proj_string=proj, ds=0.5, mode='raw',
                       v_target=1.5, a_dec=1.0, trim_stationary_s=2.0)
    check('종점 yaw 진행방향 유지',
          abs(normalize_angle(r_bk.yaws()[-1])) < math.radians(30),
          f'{math.degrees(r_bk.yaws()[-1]):+.1f}°')
    check('yaw 불연속 경고 없음',
          not any('yaw 불연속' in w for w in r_bk.validate()),
          f'{r_bk.validate() or "없음"}')
    check('비활성화 시 그대로',
          trim_backtracking_tail(bmix, 0.0)[1] == 0)

    print('\n[13] terminal_yaw — 종점 방향 견고성')
    # 트림이 실패해 꼬리가 남은 경우에도 가상연장 방향은 살아 있어야 한다.
    r_bad = build_route(jmix, name='b', proj_string=proj, ds=0.5, mode='raw',
                        v_target=1.5, a_dec=1.0, trim_stationary_s=0.0,
                        trim_speed_mps=0.0)
    xy_b, ss_b, y_b = r_bad.xy(), r_bad.ss(), r_bad.yaws()
    ty = terminal_yaw(xy_b, ss_b, 3.0)
    check('오염 꼬리에서도 진행방향 유지',
          abs(normalize_angle(ty)) < math.radians(15),
          f'마지막점yaw {math.degrees(y_b[-1]):+.1f}° → chord {math.degrees(ty):+.1f}°')

    xy_c, ss_c = r_tr.xy(), r_tr.ss()
    check('정상 경로에서 마지막 yaw 와 일치',
          abs(normalize_angle(terminal_yaw(xy_c, ss_c, 3.0)
                              - r_tr.yaws()[-1])) < math.radians(10),
          f'{math.degrees(terminal_yaw(xy_c, ss_c, 3.0)):+.1f}° vs '
          f'{math.degrees(r_tr.yaws()[-1]):+.1f}°')

    # span 이 경로보다 길어도, 점이 2개뿐이어도 죽지 않아야 한다
    check('span 초과 시 안전', abs(terminal_yaw(xy_c, ss_c, 1e6)) < math.pi + 1)
    tiny = np.array([[0.0, 0.0], [1.0, 0.0]])
    check('2점 경로 안전',
          abs(terminal_yaw(tiny, np.array([0.0, 1.0]), 3.0)) < 1e-6)

    # ─────────────────────────────────────────────────────────────────
    print('\n[12] DeadReckoner — 추측항법 (docs/dr_fallback_design.md §4)')

    class _Sim:
        """합성 주행. 참 궤적을 update_fix 로, 계측치를 integrate 로 넣는다.

        시각·위치·헤딩을 인스턴스가 이어서 들고 있으므로 구간을 연달아
        굴릴 수 있다 (수동으로 t0 를 잇다가 시간이 역행하는 실수를 막는다).
        fix 20 Hz · 휠 50 Hz 로 실차 레이트를 그대로 쓴다.
        """

        def __init__(self, dr, dt=0.02):
            self.dr, self.dt = dr, dt
            self.t, self.x, self.y, self.psi = 1000.0, 0.0, 0.0, 0.0
            self.tx = self.ty = 0.0      # 마지막 fix 를 넣은 시점의 참 위치
            self.pub = self.src = None

        def run(self, dur, v=1.0, q=4, scale=1.0, psi_bias_deg=0.0, omega=0.0,
                sign=1, steer=None, jump=(0.0, 0.0)):
            """scale=휠속 과대율, psi_bias_deg=헤딩 편의, jump=fix 에 주입할 오프셋"""
            n_fix = max(1, int(round(0.05 / self.dt)))
            bias = math.radians(psi_bias_deg)
            for i in range(int(round(dur / self.dt))):
                self.dr.integrate(self.t, v * scale, self.psi + bias,
                                  sign=sign, steer_deg=steer)
                if i % n_fix == 0:
                    qq = q(self.t) if callable(q) else q
                    px, py, self.src = self.dr.update_fix(
                        self.t, self.x + jump[0], self.y + jump[1], qq)
                    self.pub = (px, py)
                    self.tx, self.ty = self.x, self.y
                self.x += sign * v * math.cos(self.psi) * self.dt
                self.y += sign * v * math.sin(self.psi) * self.dt
                self.psi = normalize_angle(self.psi + omega * self.dt)
                self.t += self.dt
            return self.pub, self.src, (self.x, self.y)

        def err(self):
            return math.hypot(self.pub[0] - self.tx, self.pub[1] - self.ty)

    # 12-1. 완벽한 계측 → DR 오차 ~0
    dr = DeadReckoner()
    s = _Sim(dr)
    s.run(3.0)                                   # Fixed 로 앵커 확보
    s.run(10.0, q=5)                             # 열화 10 s
    check('완벽 계측 10 s DR 오차 <1 cm', s.err() < 0.01, f'{s.err()*100:.2f} cm')
    check('source = DR', s.src == SRC_DR, str(s.src))
    check('elapsed ≈10 s', abs(dr.elapsed_s - 10.0) < 0.2, f'{dr.elapsed_s:.2f}')
    check('dist ≈10 m', abs(dr.dist_m - 10.0) < 0.2, f'{dr.dist_m:.2f}')

    # 12-2. 휠 스케일 2% 과대 → 종방향만 2%
    dr = DeadReckoner(); s = _Sim(dr)
    s.run(3.0); s.run(10.0, q=5, scale=1.02)
    check('스케일 2% → 종방향 +2%', abs((s.pub[0] - s.tx) - 0.2) < 0.015,
          f'{(s.pub[0]-s.tx)*100:+.1f} cm')
    check('스케일 오차는 횡으로 새지 않는다', abs(s.pub[1] - s.ty) < 0.01,
          f'{(s.pub[1]-s.ty)*100:+.2f} cm')

    # 12-3. k_wheel 로 스케일 보정
    dr = DeadReckoner(k_wheel=1.0 / 1.02); s = _Sim(dr)
    s.run(3.0); s.run(10.0, q=5, scale=1.02)
    check('k_wheel 보정 후 오차 <1 cm', s.err() < 0.01, f'{s.err()*100:.2f} cm')

    # 12-4. 헤딩 1° 편의 → 횡오차 = 거리·sin(1°)
    dr = DeadReckoner(); s = _Sim(dr)
    s.run(3.0); s.run(10.0, q=5, psi_bias_deg=1.0)
    want = 10.0 * math.sin(math.radians(1.0))
    check(f'헤딩 1° → 횡 ≈{want*100:.0f} cm', abs(abs(s.pub[1]-s.ty) - want) < 0.03,
          f'{(s.pub[1]-s.ty)*100:+.1f} cm')

    # 12-5. 헤딩 166° 뒤집힘 → 게이트 ① 이 즉시 DR 을 중단시킨다 (실측 최대치)
    dr = DeadReckoner(); s = _Sim(dr)
    s.run(3.0); s.run(2.0, q=5)
    check('뒤집힘 전 DR 정상', dr.mode == DR_ACTIVE and dr.gate_ok,
          f'{dr.mode} {dr.gate_ok}')
    dr.integrate(s.t, 1.0, math.radians(166.19))          # ★ 한 틱 뒤집힘
    check('166° 뒤집힘 → 게이트 차단', not dr.gate_ok)
    check('166° 뒤집힘 → DR 중단', dr.mode == DR_FAILED, dr.mode)
    check('중단 후 source = INVALID',
          dr.update_fix(s.t + 0.02, s.tx, s.ty, 5)[2] == SRC_INVALID)
    check('중단 중에는 원시 GNSS 위치를 그대로 발행',
          dr.update_fix(s.t + 0.04, s.tx, s.ty, 5)[0] == s.tx)

    # 12-5b. 직선 주행(헤딩 상수)에서도 뒤집힘을 놓치지 않는다
    #        — Δt 가 늙으면 166°/5 s = 33 °/s 로 상한을 통과해 버린다
    dr = DeadReckoner(); s = _Sim(dr)
    s.run(6.0)                       # 6 s 동안 헤딩 비트단위로 상수
    s.run(1.0, q=5)
    dr.integrate(s.t, 1.0, math.radians(166.19))
    check('헤딩이 오래 상수였어도 뒤집힘 검출', dr.mode == DR_FAILED, dr.mode)

    # 12-5c. ★ 실측 헤딩 지터가 게이트를 때리면 안 된다 (2026-09-10 실차 결함)
    #        Fixed 구간 샘플간 |Δhdg| 최대 16.65° 가 실측돼 있다(설계 §2-1).
    #        이걸 20 Hz 로 나누면 333 °/s 라, 차량 yaw rate 상한(40 °/s)을
    #        ① 임계로 쓰면 정상 지터에 매번 걸린다. 실차에서 DR 진입 4회가
    #        전부 이 이유로 끊겼다.
    dr = DeadReckoner(); s = _Sim(dr)
    s.run(3.0); s.run(2.0, q=5)
    t, x, y = s.t, s.tx, s.ty
    for i in range(200):                    # 20 Hz 헤딩에 지터 스파이크 주입
        if i % 5 == 0:
            psi = math.radians(16.0 if i % 10 == 0 else -16.0)   # ±16° 지터
        else:
            psi = math.radians(0.3 * ((i % 3) - 1))
        dr.integrate(t, 1.0, psi)
        # ★ 지터는 '계측'이지 실제 운동이 아니다 — 참 위치는 곧게 전진한다.
        x += 1.0 * 0.02
        if i % 3 == 0:
            dr.update_fix(t, x, y, 5)
        t += 0.02
    check('실측 규모 지터(±16°)로는 게이트가 안 걸린다',
          dr.gate_ok and dr.mode == DR_ACTIVE, f'{dr.mode} {dr.fail_reason}')
    # 그래도 전파에 쓰는 헤딩은 ③ 슬루 클램프가 잡아 둔다
    check('③ 슬루 클램프가 전파 헤딩을 묶어 둔다',
          abs(math.degrees(dr._psi)) < 16.0, f'{math.degrees(dr._psi):+.2f}°')

    # 12-5d. 근사 직선에서 헤딩이 띄엄띄엄 바뀌어도 ② 가 오발동하지 않는다
    #        (Δt 상한이 참 Δt 를 잘라 관측 rate 를 부풀리던 결함)
    dr = DeadReckoner(yaw_tol_deg=15.0); s = _Sim(dr)
    s.run(3.0, steer=0.0); s.run(1.0, q=5, steer=0.0)
    t, psi, x, y = s.t, 0.0, s.tx, s.ty
    for i in range(400):
        if i % 8 == 0:                      # 헤딩이 0.16 s 마다 0.5° 씩만 변한다
            psi += math.radians(0.5)
        dr.integrate(t, 1.5, psi, steer_deg=0.0)
        # 실제로 도는 상황이므로 참 위치도 그 헤딩을 따라간다
        x += 1.5 * math.cos(psi) * 0.02
        y += 1.5 * math.sin(psi) * 0.02
        if i % 3 == 0:
            dr.update_fix(t, x, y, 5)
        t += 0.02
    check('띄엄띄엄 갱신되는 헤딩에 ② 가 오발동하지 않는다',
          dr.gate_ok and dr.mode == DR_ACTIVE, f'{dr.mode} {dr.fail_reason}')

    # 12-6. 물리적으로 일관된 선회는 게이트를 오발동시키지 않는다
    omega = 0.15                                          # 8.6 °/s
    steer = math.degrees(math.atan(omega * 2.6 / 1.0)) * 15.0
    dr = DeadReckoner(); s = _Sim(dr)
    s.run(3.0, omega=omega, steer=steer)
    s.run(10.0, q=5, omega=omega, steer=steer)
    check('정상 선회에서 게이트 오발동 없음',
          dr.gate_ok and dr.mode == DR_ACTIVE, f'{dr.mode} {dr.gate_ok}')

    # 12-7. 조향과 어긋난 헤딩 드리프트 → 게이트 ② 가 연속 확인 후 차단
    dr = DeadReckoner(yaw_tol_deg=5.0, gate_fail_ticks=5); s = _Sim(dr)
    s.run(3.0, steer=0.0)
    s.run(4.0, q=5, omega=math.radians(20.0), steer=0.0)   # 도는데 조향은 0
    check('조향 불일치 드리프트 → 게이트 ② 차단', not dr.gate_ok)

    # 12-8. 품질 0/1 은 DR 금지
    dr = DeadReckoner(); s = _Sim(dr)
    s.run(3.0); s.run(1.0, q=1)
    check('quality 1 → DR 금지 · INVALID', s.src == SRC_INVALID, str(s.src))
    check('quality 1 → 원시 GNSS 를 그대로 발행', abs(s.pub[0] - s.tx) < 0.01,
          f'{s.pub[0]:.3f} vs {s.tx:.3f}')

    # 12-9. 복귀 스냅 — 점프가 작으면 즉시 GNSS 로
    dr = DeadReckoner(rejoin_snap_m=0.30); s = _Sim(dr)
    s.run(3.0); s.run(5.0, q=5, scale=1.02)               # 10 cm 밀림
    s.run(0.2, q=4)
    check('작은 점프 → 즉시 Fixed 복귀',
          s.src == SRC_GNSS_FIXED and dr.mode == DR_GNSS, f'{s.src} {dr.mode}')
    check('복귀 점프가 기록된다 (DR 정확도 상시 계측기)',
          0.0 < dr.last_jump < 0.30, f'{dr.last_jump:.3f} m')
    check('복귀 후 예산 시계 리셋', dr.elapsed_s == 0.0, f'{dr.elapsed_s}')

    # 12-10. 복귀 슬루 — 중간 크기 점프는 rejoin_rate 로 수렴
    dr = DeadReckoner(rejoin_snap_m=0.10, rejoin_rate_mps=0.5, rejoin_abort_m=2.0)
    s = _Sim(dr)
    s.run(3.0); s.run(5.0, q=5)
    s.run(0.1, q=4, jump=(-0.5, 0.0))
    check('중간 점프 → 슬루 복귀 진입',
          dr.mode == DR_REJOIN and s.src == SRC_DR, f'{dr.mode} {s.src}')
    off0 = math.hypot(dr._offx, dr._offy)
    s.run(0.5, q=4, jump=(-0.5, 0.0))
    off1 = math.hypot(dr._offx, dr._offy)
    check('오프셋이 rejoin_rate(0.5 m/s)로 감쇠',
          abs((off0 - off1) - 0.25) < 0.06, f'{off0:.3f} → {off1:.3f} m')
    s.run(2.0, q=4, jump=(-0.5, 0.0))
    check('슬루 완료 후 GNSS 복귀', dr.mode == DR_GNSS, dr.mode)

    # 12-11. 복귀 점프 과대 → DR 실패. 유예 동안 INVALID 를 유지한다
    dr = DeadReckoner(rejoin_abort_m=2.0, gate_fail_ticks=5, fail_hold_s=2.0)
    s = _Sim(dr)
    s.run(3.0); s.run(5.0, q=5)
    s.run(0.5, q=4, jump=(-5.0, 0.0))
    check('점프 5 m → DR 실패 · INVALID',
          dr.mode == DR_FAILED and s.src == SRC_INVALID, f'{dr.mode} {s.src}')
    s.run(1.0, q=4)
    check('유예 중에는 Fixed 여도 INVALID 유지 (제동할 시간을 준다)',
          s.src == SRC_INVALID, str(s.src))
    s.run(2.0, q=4)
    check('유예 경과 후 Fixed 정상 복귀',
          s.src == SRC_GNSS_FIXED and dr.mode == DR_GNSS, f'{s.src} {dr.mode}')

    # 12-12. 후진 부호
    dr = DeadReckoner(); s = _Sim(dr)
    s.run(3.0, sign=-1); s.run(5.0, q=5, sign=-1)
    check('후진(R) 부호 반전 정상', s.err() < 0.01, f'{s.err()*100:.2f} cm')

    # 12-13. lever arm — 직선에서 무해, 선회에서 보정항이 붙는다
    dr = DeadReckoner(lever_arm=(1.5, 0.0)); s = _Sim(dr)
    s.run(3.0); s.run(5.0, q=5)
    check('직선에서는 lever arm 이 무해 (보정항 0)', s.err() < 0.01,
          f'{s.err()*100:.2f} cm')
    pubs = {}
    for lev in ((0.0, 0.0), (1.5, 0.0)):
        d2 = DeadReckoner(lever_arm=lev); s2 = _Sim(d2)
        s2.run(3.0, omega=0.2, v=1.0, steer=steer)
        s2.run(5.0, q=5, omega=0.2, v=1.0, steer=steer)
        pubs[lev] = s2.pub
    d = math.hypot(pubs[(0.0, 0.0)][0] - pubs[(1.5, 0.0)][0],
                   pubs[(0.0, 0.0)][1] - pubs[(1.5, 0.0)][1])
    check('선회에서는 lever arm 보정항이 붙는다 (|r|·Δψ 규모)',
          0.5 < d < 4.0, f'{d:.3f} m')

    # 12-14. 적분 공백(max_int_gap 초과)은 적분에서 제외한다
    dr = DeadReckoner(max_int_gap=0.5); s = _Sim(dr)
    s.run(3.0)
    dr.update_fix(s.t, s.tx, s.ty, 5)
    dr.integrate(s.t + 0.02, 1.0, 0.0)
    before = dr.predict()
    dr.integrate(s.t + 7.00, 1.0, 0.0)                    # 7 s 공백
    after = dr.predict()
    check('공백 구간은 적분하지 않는다', abs(after[0] - before[0]) < 1e-9,
          f'{before[0]:.3f} → {after[0]:.3f}')

    # 12-15. 20 Hz 헤딩을 50 Hz 로 반복 입력해도 ψ̇ 가 부풀지 않는다
    dr = DeadReckoner(yaw_rate_max_deg=40.0)
    t, psi = 1000.0, 0.0
    for i in range(300):
        if i % 3 == 0:                     # 헤딩은 세 틱에 한 번만 갱신
            psi = normalize_angle(psi + math.radians(30.0) * 0.06)
        dr.integrate(t, 1.0, psi)          # 실제 30 °/s < 상한 40
        dr.update_fix(t, 0.0, 0.0, 4)
        t += 0.02
    check('레이트 불일치(50 Hz 콜백 · 20 Hz 헤딩)로 오발동하지 않는다', dr.gate_ok)

    # 12-16b. 휠 입력 두절 → DR 중단 (얼어붙은 위치로 달리면 안 된다)
    dr = DeadReckoner(max_int_gap=0.5); s = _Sim(dr)
    s.run(3.0); s.run(2.0, q=5)
    check('두절 전 DR 정상', dr.mode == DR_ACTIVE, dr.mode)
    # 휠 콜백 없이 fix 만 계속 들어온다 (CAN 두절 재현)
    for k in range(1, 30):
        px, py, src = dr.update_fix(s.t + 0.05 * k, s.tx, s.ty, 5)
    check('휠 두절 → DR 중단 · INVALID',
          dr.mode == DR_FAILED and src == SRC_INVALID, f'{dr.mode} {src}')

    # 12-16c. 예산 시계는 휠이 끊겨도 fix 기준으로 계속 흐른다
    dr = DeadReckoner(max_int_gap=1e9)   # 두절 판정만 끄고 시계를 본다
    s = _Sim(dr)
    s.run(3.0); s.run(2.0, q=5)
    e0 = dr.elapsed_s
    for k in range(1, 60):               # 3 s 동안 fix 만
        dr.update_fix(s.t + 0.05 * k, s.tx, s.ty, 5)
    check('휠이 끊겨도 예산 경과는 흐른다', dr.elapsed_s > e0 + 2.5,
          f'{e0:.1f} → {dr.elapsed_s:.1f} s')

    # 12-16d. 헤딩 두절 — 노드가 invalidate() 로 내려보낸다
    dr = DeadReckoner(); s = _Sim(dr)
    s.run(3.0); s.run(2.0, q=5)
    check('두절 전 DR 정상', dr.mode == DR_ACTIVE, dr.mode)
    dr.invalidate(s.t, '헤딩 두절')
    check('invalidate → DR 중단', dr.mode == DR_FAILED, dr.mode)
    check('invalidate → 게이트 차단', not dr.gate_ok)
    check('중단 사유 기록', dr.fail_reason == '헤딩 두절', dr.fail_reason)
    check('중단 후 INVALID', dr.update_fix(s.t + 0.05, s.tx, s.ty, 5)[2]
          == SRC_INVALID)

    # 12-16. status() 계약
    dr = DeadReckoner(); s = _Sim(dr)
    s.run(3.0); s.run(4.0, q=5)
    el, dist, jump, gok, div = dr.status()
    check('status = (elapsed, dist, jump, gate_ok, diverge)',
          abs(el - 4.0) < 0.2 and abs(dist - 4.0) < 0.2 and gok == 1.0,
          f'{dr.status()}')

    # 12-19. ★ DR 발산 감시 — 열화 GNSS 를 독립 감시자로 쓴다
    #        (DR 중에는 lost_cte_m 이 DR pose 로 CTE 를 재므로 무력하다)
    dr = DeadReckoner(divergence_max_m=3.0, gate_fail_ticks=5)
    s = _Sim(dr)
    s.run(3.0)
    s.run(3.0, q=5, jump=(-0.8, 0.0))     # Float 치우침 0.8 m — 정상 범위
    check('Float 치우침(0.8 m)으로는 발산 판정 안 한다',
          dr.mode == DR_ACTIVE and s.src == SRC_DR, f'{dr.mode} {dr.fail_reason}')
    check('발산량이 status 에 실린다', 0.5 < dr.status()[4] < 1.2,
          f'{dr.status()[4]:.2f} m')
    # 휠 스케일 폭주로 DR 이 통째로 앞서 나가는 경우
    dr2 = DeadReckoner(divergence_max_m=3.0, gate_fail_ticks=5)
    s2 = _Sim(dr2)
    s2.run(3.0)
    s2.run(8.0, q=5, scale=2.5)           # 휠속이 2.5배로 폭주
    check('휠 스케일 폭주 → 발산 감지로 DR 중단',
          dr2.mode == DR_FAILED and s2.src == SRC_INVALID,
          f'{dr2.mode} {s2.src}')
    check('중단 사유에 발산이 적힌다', '발산' in dr2.fail_reason,
          dr2.fail_reason)

    # 12-17. 앵커 없이 시작하면 DR 하지 않는다 (기동 직후 열화)
    dr = DeadReckoner(); s = _Sim(dr)
    s.run(2.0, q=5)
    check('Fixed 앵커 없이 DR 진입 금지', s.src == SRC_INVALID, str(s.src))

    # 12-18. 품질이 깜빡여도 예산 시계가 연장되지 않는다
    #        (부분 복귀만으로 DR 이 무한정 늘어나면 예산이 무의미해진다)
    dr = DeadReckoner(rejoin_snap_m=0.001, rejoin_rate_mps=0.01)
    s = _Sim(dr)
    s.run(3.0)
    s.run(4.0, q=5)
    e1 = dr.elapsed_s
    s.run(0.2, q=4, jump=(-0.5, 0.0))      # 슬루로만 부분 복귀
    s.run(3.0, q=5)                        # 다시 열화
    check('부분 복귀는 예산 시계를 리셋하지 않는다', dr.elapsed_s > e1 + 2.5,
          f'{e1:.1f} → {dr.elapsed_s:.1f} s')

    print(f'\n{"="*46}\n  통과 {passed} / 실패 {failed}\n{"="*46}')
    return 0 if failed == 0 else 1


if __name__ == '__main__':
    if '--selftest' in sys.argv:
        sys.exit(_selftest())
    print(__doc__)
    print('사용법: python3 waypoint_lib.py --selftest')
