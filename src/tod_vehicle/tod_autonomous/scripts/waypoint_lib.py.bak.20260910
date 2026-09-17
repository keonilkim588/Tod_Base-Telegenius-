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

    print(f'\n{"="*46}\n  통과 {passed} / 실패 {failed}\n{"="*46}')
    return 0 if failed == 0 else 1


if __name__ == '__main__':
    if '--selftest' in sys.argv:
        sys.exit(_selftest())
    print(__doc__)
    print('사용법: python3 waypoint_lib.py --selftest')
