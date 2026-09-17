#!/usr/bin/env python3
"""
waypoint_panel_node — Waypoint 자율주행 컨트롤 패널 (PyQt5)

기존 control_panel_node.py 는 레인렛 스택 전용이라 건드리지 않고 별도로 둔다.

┌─ 주행 탭 ──────────────────┐  ┌─ 녹화 탭 ──────────────────┐
│  상태 (IDLE/TRACKING/...)  │  │  경로 이름 입력             │
│  경로 선택 콤보 + 정보      │  │  REC 표시 + 경과시간        │
│  자율주행 ON / ToD 요청     │  │  RTK·점 개수·거리·경고      │
│  RTK·속도·조향·CTE·진행률   │  │  시작 / 정지&저장 / 취소     │
└────────────────────────────┘  │  경로 보정 (재주행 없이)     │
┌─ 설정 탭 ──────────────────┐  └────────────────────────────┘
│  현재 부지 · 원점 · 좌표계  │
│  경로별 proj_string 일치검사│
│  부지 전환 (재기동 명령 안내)│
│  새 부지 등록               │
└────────────────────────────┘

설정 탭은 값을 "적용"하지 않는다 — 좌표계 원점은 노드가 기동 시 한 번 읽어
Transformer 를 만들고 끝이라 런타임 변경이 구조적으로 불가능하다. 바꾸면 이미
발행 중인 pose·TF·로드된 경로가 전부 옛 원점 기준이라 어긋난다. 그래서 이 탭은
① 지금 무엇이 활성인지 보여주고 ② 새 부지 파일을 만들고 ③ 재기동 명령을 알려주는
세 가지만 한다. 실제 전환은 재기동으로만 일어난다.

구독
  /autonomous/follower_state      String    상태머신
  /autonomous/cross_track_error   Float32   횡오차
  /autonomous/progress            Float32   진행률
  /autonomous/recording_status    String    녹화 상태 (JSON)
  /autonomous/planned_path        Path      로드된 경로
  ~fix_quality_topic              UInt8     RTK 품질
  ~pvd_topic                      ProbeVehicleData  속도·조향

발행
  /autonomous/enable        Bool     자율주행 on/off
  /autonomous/route_select  String   경로 선택
  /autonomous/record_cmd    String   start:<name> / stop / cancel / rebuild:<a>,<b> (보정)

경로 목록은 routes 디렉터리를 직접 스캔한다 (패널이 차량측에서 함께 돌기 때문).
"""
import glob
import json
import os
import re
import sys
import threading
from collections import deque
from datetime import datetime

import rospkg
import rospy
import yaml
from nav_msgs.msg import Path
from sensor_msgs.msg import NavSatFix
from std_msgs.msg import Bool, Float32, Float32MultiArray, String, UInt8

from PyQt5.QtCore import QObject, Qt, QTimer, pyqtSignal
from PyQt5.QtGui import QFont
from PyQt5.QtWidgets import (QApplication, QCheckBox, QComboBox, QDialog,
                             QFrame, QGridLayout, QGroupBox, QHBoxLayout,
                             QLabel, QLineEdit, QProgressBar, QPushButton,
                             QScrollArea, QTabWidget, QVBoxLayout, QWidget)

try:
    from tod_msgs.msg import ControlCmd, ProbeVehicleData, Status
except ImportError:
    ControlCmd = ProbeVehicleData = Status = None

# tod_msgs/Status.tod_status
TOD_IDLE, TOD_UPLINK_ONLY, TOD_TELEOPERATION = 0, 1, 2

# ── 색 ────────────────────────────────────────────────────────────────
BG, FG, PANEL, LINE = '#1e1e2e', '#cdd6f4', '#313244', '#45475a'
GREEN, RED, BLUE, ORANGE, GRAY = '#a6e3a1', '#f38ba8', '#89b4fa', '#fab387', '#6c7086'

STATE_COLOR = {
    'IDLE': BLUE, 'TRACKING': GREEN, 'APPROACH': ORANGE,
    'STOPPED': BLUE, 'LOST': RED, 'ABORT': ORANGE,
    # 주행 전 체결·변속 단계 (기어 명령 + 제동만, 가속 0)
    'ARMING': ORANGE, 'SHIFTING': ORANGE,
    # 도착 후 파킹 단계
    'PARKING': ORANGE, 'PARKED': BLUE,
    # [ToD 요청] 인계 중 — 제동으로 세우고 TOD 가속 명령을 기다린다
    'HANDOVER': ORANGE,
    # 회복 불가로 판정된 비상 정지. LOST(회복 대기)와 반드시 구분해 보여준다.
    'E-STOP': RED,
}
# 자율주행이 차량 제어권을 잡고 있는 상태 (이때 실행 버튼이 정지 버튼이 된다).
# 체결·변속·정차·파킹은 아직 차가 안 움직여도 EPS/ACC 가 물려 있으므로
# 포함한다 — 이 구간에 경로를 갈아끼우거나 다시 실행을 누르면 안 된다.
DRIVING_STATES = ('ARMING', 'SHIFTING', 'TRACKING', 'APPROACH',
                  'STOPPED', 'PARKING', 'LOST', 'ABORT', 'E-STOP',
                  'HANDOVER')
# NMEA GGA fix quality. 크기 순서가 품질 순서가 아니다 —
# 4(RTK Fixed, 2cm)가 최상이고 5(RTK Float, 30cm~)는 그보다 나쁘다.
FIXQ_NAME = {0: 'invalid', 1: 'GPS 단독', 2: 'DGPS', 4: 'RTK Fixed',
             5: 'RTK Float', 6: 'estimated', 9: 'WAAS'}

# validate() 경고 문자열 → (심각도, 뜻, 원인, 조치).
# 경고만 띄우고 해석을 안 주면 현장에서 판단할 수가 없다.
# 키는 waypoint_lib.validate() 가 만드는 문자열의 앞부분과 매칭한다.
SEV_STOP, SEV_WARN = '주행 금지', '주의'
WARN_HELP = [
    ('점 개수 부족', SEV_STOP,
     '경로에 점이 2개 미만입니다.',
     '녹화 직후 중단됐거나 이동 거리가 0.2 m 에 못 미쳤습니다.',
     '다시 녹화하세요.'),
    ('NaN', SEV_STOP,
     '좌표나 방향에 유효하지 않은 값이 있습니다.',
     'proj_string 오류 또는 GPS 이상값이 섞였습니다.',
     '이 경로로 주행하지 마세요. 원본을 확인하고 재녹화가 필요합니다.'),
    ('s 가 단조증가', SEV_STOP,
     '누적거리가 뒤로 갑니다 — 점이 역행하거나 겹칩니다.',
     '정차 중 GPS 드리프트, 또는 리샘플 실패입니다.',
     '보정을 다시 실행하고, 그래도 남으면 재녹화하세요.'),
    ('간격 불균일', SEV_WARN,
     f'점 간격이 목표값에서 20% 넘게 벗어난 구간이 많습니다.',
     '리샘플이 제대로 되지 않았습니다.',
     '보정을 다시 실행하세요.'),
    ('yaw 불연속', SEV_WARN,
     '인접한 두 점 사이에서 진행 방향이 30° 넘게 꺾입니다.',
     '정차 구간에서 점이 좁게 뭉쳐 방향 계산이 튄 경우가 대부분입니다.',
     '해당 지점에서 조향이 급변할 수 있습니다. '
     '정차 없이 재주행하는 것을 권장합니다.'),
    ('종점 v_target', SEV_WARN,
     '마지막 점의 목표속도가 0이 아닙니다.',
     '종점 감속 taper 가 제대로 계산되지 않았습니다.',
     '종점에서 정지하지 않습니다. 보정을 다시 실행하세요.'),
    ('저품질', SEV_WARN,
     'RTK Fixed 가 아닌 상태로 기록된 구간이 있습니다.',
     'DGPS 또는 RTK Float 수신 구간입니다 (오차 30 cm ~ 1 m).',
     'waypoint 정밀도가 떨어집니다. RTK Fixed 상태로 재녹화를 권장합니다.'),
    ('proj_string', SEV_STOP,
     '좌표계 정보가 없습니다.',
     'YAML 파일이 누락됐거나 손상됐습니다.',
     '경로 로드가 거부됩니다. 보정을 실행해 YAML 을 다시 만드세요.'),
]


def warn_help(text):
    """경고 문자열에 대응하는 해설을 찾는다. 없으면 None."""
    for key, sev, mean, cause, act in WARN_HELP:
        if key in text:
            return sev, mean, cause, act
    return None


# ══ 부지(site) ═══════════════════════════════════════════════════════
SITE_NAME_RE = re.compile(r'^[A-Za-z0-9_-]{1,64}$')

# 새 부지 파일 서식. yaml.dump 를 쓰지 않는 이유는 주석이 통째로 사라지기
# 때문이다 — 이 파일은 사람이 읽고 판단해야 하는 값이라 주석이 본문이다.
#
# ★ proj_string 안의 lat_0/lon_0 과 origin_lat/lon 을 같은 문자열에서
#   포맷한다. 둘이 어긋나면 화면이 거짓말을 하게 되는데, 손으로 두 번
#   적는 구조면 언젠가 반드시 어긋난다. 구조적으로 막는다.
SITE_YAML_TEMPLATE = '''# ═══════════════════════════════════════════════════════════════════
#  사이트(부지) 프로파일 — {name}
#  waypoint_panel_node 설정 탭에서 생성 ({created})
#
#  ★ 이 파일이 좌표계 원점의 단일 진실 소스다.
#    한 번 정하면 바꾸지 않는다 — 바꾸면 이 부지 모든 경로의 x/y 가
#    무의미해진다 (CSV 의 lat/lon 원본으로 rebuild 재생성은 가능하지만,
#    재생성 전까지 로드가 거부된다).
#
#  경로는 routes/{name}/ 아래에만 둔다.
#  기동:  roslaunch tod_autonomous waypoint_autonomous.launch site:={name} ...
# ═══════════════════════════════════════════════════════════════════

site_name: "{name}"

# 좌표계 원점. lon_0 이 축척을 좌우하고(k=1 이라 원점에서 동서로 멀수록
# 거리가 늘어 보인다), lat_0 는 y=0 위치만 정한다. 부지에서 10 km 이내면
# 왜곡은 mm 급이다.
proj_string: "+proj=tmerc +lat_0={lat} +lon_0={lon} +k=1 +x_0=0 +y_0=0 +datum=WGS84 +units=m +no_defs"

# 표시용. proj_string 의 lat_0 / lon_0 와 반드시 같은 값 (생성 시 함께 기록됨).
origin_lat: {lat}
origin_lon: {lon}
'''


def parse_proj_origin(proj_string):
    """proj_string 에서 (lat_0, lon_0) 을 꺼낸다. 없으면 (None, None).

    표시용 origin_lat/lon 과 대조해 어긋남을 잡는 데 쓴다 — 실제로 쓰이는
    값은 proj_string 쪽이라, 둘이 다르면 화면이 거짓말을 하는 셈이 된다."""
    try:
        lat = re.search(r'\+lat_0=([-\d.]+)', proj_string)
        lon = re.search(r'\+lon_0=([-\d.]+)', proj_string)
        return (float(lat.group(1)) if lat else None,
                float(lon.group(1)) if lon else None)
    except (AttributeError, ValueError):
        return None, None


class SiteCreateDialog(QDialog):
    """새 부지 등록.

    기존 부지 편집은 일부러 넣지 않았다. 원점을 바꾸는 것은 그 부지의 모든
    경로를 무효로 만드는 일이라, 화면에서 두 번 클릭으로 할 수 있어서는 안
    된다. 정말 바꿔야 하면 파일을 직접 고치고 경로를 rebuild 하는 것이 맞다.

    저장해도 지금 돌고 있는 노드는 바뀌지 않는다 — 파일과 디렉터리만 만들고
    재기동 명령을 알려준다."""

    def __init__(self, parent, sites_dir, routes_root, fix_getter):
        super().__init__(parent)
        self.sites_dir = sites_dir
        self.routes_root = routes_root
        self._fix_getter = fix_getter       # () -> (lat, lon) or None
        self.created = None                 # 성공 시 부지 이름

        self.setWindowTitle('새 부지 등록')
        self.setMinimumWidth(470)
        self.setStyleSheet(f'background-color:{BG}; color:{FG};')

        v = QVBoxLayout(self)
        v.setSpacing(9)

        head = QLabel('새 부지 프로파일을 만듭니다')
        head.setFont(QFont('monospace', 13, QFont.Bold))
        v.addWidget(head)

        note = QLabel(
            '원점의 절대 정확도는 중요하지 않습니다 — 틀려도 모든 좌표가 함께\n'
            '평행이동할 뿐이라 경로 추종 기하는 같습니다. 부지에서 10 km 이내,\n'
            '그리고 한 번 정하면 바꾸지 않는 것 두 가지만 지키면 됩니다.')
        note.setFont(QFont('monospace', 10))
        note.setStyleSheet(f'color:{GRAY};')
        v.addWidget(note)

        grid = QGridLayout()
        grid.setVerticalSpacing(6)
        self.ed_name = self._edit('영문/숫자/_/- 만, 1~64자')
        self.ed_lat = self._edit('예) 36.7293749')
        self.ed_lon = self._edit('예) 127.442852')
        for i, (k, w) in enumerate([('부지 이름', self.ed_name),
                                    ('원점 위도', self.ed_lat),
                                    ('원점 경도', self.ed_lon)]):
            lab = QLabel(k)
            lab.setFont(QFont('monospace', 11))
            lab.setStyleSheet(f'color:{GRAY};')
            lab.setFixedWidth(88)
            grid.addWidget(lab, i, 0)
            grid.addWidget(w, i, 1)
        grid.setColumnStretch(1, 1)
        v.addLayout(grid)

        self.btn_fill = QPushButton('현재 GPS 위치로 채우기')
        self.btn_fill.setFixedHeight(30)
        self.btn_fill.setFont(QFont('monospace', 11))
        self.btn_fill.setStyleSheet(WaypointPanel._btn_style(BLUE))
        self.btn_fill.clicked.connect(self._on_fill)
        v.addWidget(self.btn_fill)

        self.lbl_msg = QLabel('')
        self.lbl_msg.setWordWrap(True)
        self.lbl_msg.setFont(QFont('monospace', 10))
        self.lbl_msg.setMinimumHeight(34)
        v.addWidget(self.lbl_msg)

        row = QHBoxLayout()
        self.btn_ok = QPushButton('만들기')
        self.btn_ok.setFixedHeight(34)
        self.btn_ok.setFont(QFont('monospace', 12, QFont.Bold))
        self.btn_ok.setStyleSheet(WaypointPanel._btn_style(GREEN))
        self.btn_ok.clicked.connect(self._on_create)
        btn_cancel = QPushButton('취소')
        btn_cancel.setFixedHeight(34)
        btn_cancel.setFont(QFont('monospace', 12))
        btn_cancel.setStyleSheet(WaypointPanel._btn_style(GRAY))
        btn_cancel.clicked.connect(self.reject)
        row.addWidget(self.btn_ok)
        row.addWidget(btn_cancel)
        v.addLayout(row)

    def _edit(self, placeholder):
        e = QLineEdit()
        e.setPlaceholderText(placeholder)
        e.setFont(QFont('monospace', 12))
        e.setStyleSheet(f'background:{PANEL}; color:{FG}; padding:5px;'
                        f' border:1px solid {LINE};')
        return e

    def _msg(self, text, color):
        self.lbl_msg.setText(text)
        self.lbl_msg.setStyleSheet(f'color:{color};')

    def _on_fill(self):
        fix = self._fix_getter()
        if fix is None:
            self._msg('GPS 수신이 없습니다 — 위경도를 직접 입력하세요', ORANGE)
            return
        lat, lon = fix
        self.ed_lat.setText(f'{lat:.7f}')
        self.ed_lon.setText(f'{lon:.7f}')
        self._msg('현재 위치를 넣었습니다. 정밀할 필요는 없습니다', GRAY)

    def _on_create(self):
        name = self.ed_name.text().strip()
        if not SITE_NAME_RE.match(name):
            self._msg('부지 이름이 올바르지 않습니다 (영문/숫자/_/- 만, 1~64자)', RED)
            return
        path = os.path.join(self.sites_dir, f'{name}.yaml')
        if os.path.exists(path):
            self._msg(f'같은 이름의 부지가 이미 있습니다: {name}.yaml\n'
                      '기존 부지의 원점은 화면에서 바꿀 수 없습니다 '
                      '(그 부지 경로 전체가 무효가 되므로).', RED)
            return
        try:
            lat = float(self.ed_lat.text().strip())
            lon = float(self.ed_lon.text().strip())
        except ValueError:
            self._msg('위경도를 숫자로 입력하세요', RED)
            return
        if not (-90.0 <= lat <= 90.0) or not (-180.0 <= lon <= 180.0):
            self._msg(f'위경도 범위를 벗어났습니다 (lat {lat}, lon {lon})', RED)
            return

        # proj_string 과 origin_lat/lon 이 같은 포맷 결과를 쓰도록 여기서 한 번만
        # 문자열로 만든다. 두 번 포맷하면 반올림이 갈릴 수 있다.
        s_lat, s_lon = f'{lat:.7f}', f'{lon:.7f}'
        body = SITE_YAML_TEMPLATE.format(
            name=name, lat=s_lat, lon=s_lon,
            created=datetime.now().strftime('%Y-%m-%dT%H:%M:%S'))

        route_dir = os.path.join(self.routes_root, name)
        try:
            os.makedirs(os.path.join(route_dir, 'raw'), exist_ok=True)
            with open(path, 'w') as f:
                f.write(body)
        except OSError as e:
            self._msg(f'생성 실패: {e}', RED)
            return

        rospy.logwarn('[panel] 새 부지 생성: %s (원점 %s, %s) → %s',
                      name, s_lat, s_lon, path)
        self.created = name
        self.accept()


class RosBridge(QObject):
    state = pyqtSignal(str)
    cte = pyqtSignal(float)
    progress = pyqtSignal(float)
    fixq = pyqtSignal(int)
    pose_src = pyqtSignal(int)              # 0=GNSS Fixed 1=DR 2=신뢰불가
    dr_status = pyqtSignal(float, float, float, float)  # 경과s,거리m,점프m,gate
    vehicle = pyqtSignal(float, float)      # speed[m/s], steer[deg]
    path_n = pyqtSignal(int)
    engage_block = pyqtSignal(str)   # engage 차단 사유 ('' = 통과)
    estop = pyqtSignal(str)          # E-STOP 사유
    rec = pyqtSignal(str)                   # JSON
    fix = pyqtSignal(float, float)          # lat, lon — 새 부지 원점 채우기용
    tod_cmd = pyqtSignal(bool, float, float)  # remote_flag, 가속, 조향
    mode_status = pyqtSignal(int)           # 2 = EPS·ACC 체결됨
    auth_mode = pyqtSignal(str)             # 제어권 'TOD' / 'AUTONOMOUS'
    cancelable = pyqtSignal(bool)           # 인계 취소 가능 여부
    tod_session = pyqtSignal(int)           # 조작자 세션 (tod_status)
    link_ok = pyqtSignal(bool)              # 조작자 상태 수신이 살아 있는가
    engage_ready = pyqtSignal(str)          # '' = 지금 engage 가능


class RouteDetailDialog(QDialog):
    """경로 경고 + 요약을 보여주는 팝업.

    검증 경고는 저장을 막지 않는다 — 주행 여부는 사람이 판단한다.
    그래서 경고 문구만 나열하지 않고 뜻·원인·조치를 함께 보여준다."""

    def __init__(self, parent, name, meta, csv_path):
        super().__init__(parent)
        self.setWindowTitle(f'경로 상세 — {name}')
        self.setMinimumSize(430, 400)
        self.setStyleSheet(f'background-color:{BG}; color:{FG};')

        warn = (meta or {}).get('warnings') or []
        outer = QVBoxLayout(self)

        head = QLabel(f'⚠ 경고 {len(warn)}건' if warn else '✔ 경고 없음')
        head.setFont(QFont('monospace', 14, QFont.Bold))
        head.setStyleSheet(f'color:{ORANGE if warn else GREEN};')
        outer.addWidget(head)

        area = QScrollArea()
        area.setWidgetResizable(True)
        area.setStyleSheet(f'border:1px solid {LINE};')
        body = QWidget()
        v = QVBoxLayout(body)
        v.setSpacing(10)

        for w in warn:
            v.addWidget(self._warn_block(w))

        v.addWidget(self._section('경로 요약', self._summary(meta, csv_path)))
        v.addWidget(self._section('후처리 설정', self._params(meta)))
        v.addStretch(1)
        area.setWidget(body)
        outer.addWidget(area, 1)

        btn = QPushButton('닫기')
        btn.setFixedHeight(32)
        btn.setStyleSheet(
            f'QPushButton {{ background:{PANEL}; color:{FG};'
            f' border:1px solid {LINE}; border-radius:4px; font-size:12px; }}'
            f'QPushButton:hover {{ background:{LINE}; }}')
        btn.clicked.connect(self.accept)
        outer.addWidget(btn)

    def _warn_block(self, text):
        h = warn_help(text)
        sev, color = ('주의', ORANGE) if not h else (h[0],
                                                    RED if h[0] == SEV_STOP else ORANGE)
        box = QGroupBox(f'[{sev}]')
        box.setStyleSheet(
            f'QGroupBox {{ border:1px solid {color}; border-radius:5px;'
            f' margin-top:8px; padding:8px; color:{color}; font-size:10px; }}'
            f'QGroupBox::title {{ subcontrol-origin:margin; left:8px; }}')
        g = QVBoxLayout(box)

        t = QLabel(text)
        t.setWordWrap(True)
        t.setFont(QFont('monospace', 11, QFont.Bold))
        t.setStyleSheet(f'color:{color};')
        g.addWidget(t)

        if h:
            for label, val in (('뜻', h[1]), ('원인', h[2]), ('조치', h[3])):
                r = QLabel(f'{label}   {val}')
                r.setWordWrap(True)
                r.setFont(QFont('monospace', 10))
                r.setStyleSheet(f'color:{FG if label == "조치" else GRAY};')
                g.addWidget(r)
        else:
            r = QLabel('해설이 등록되지 않은 경고입니다. 로그를 확인하세요.')
            r.setWordWrap(True)
            r.setFont(QFont('monospace', 10))
            r.setStyleSheet(f'color:{GRAY};')
            g.addWidget(r)
        return box

    def _section(self, title, rows):
        box = QGroupBox(title)
        box.setStyleSheet(
            f'QGroupBox {{ border:1px solid {LINE}; border-radius:5px;'
            f' margin-top:8px; padding:8px; color:{BLUE}; font-size:10px; }}'
            f'QGroupBox::title {{ subcontrol-origin:margin; left:8px; }}')
        g = QGridLayout(box)
        g.setVerticalSpacing(3)
        for i, (k, val, warn_flag) in enumerate(rows):
            a = QLabel(k)
            a.setFont(QFont('monospace', 10))
            a.setStyleSheet(f'color:{GRAY};')
            b = QLabel(str(val))
            b.setFont(QFont('monospace', 10, QFont.Bold))
            b.setStyleSheet(f'color:{ORANGE if warn_flag else FG};')
            g.addWidget(a, i, 0)
            g.addWidget(b, i, 1)
        g.setColumnStretch(1, 1)
        return box

    def _summary(self, m, csv_path):
        m = m or {}
        rows = [
            ('점 개수',   m.get('n_points', '?'), False),
            ('길이',      f"{m.get('length_m', '?')} m", False),
            ('평균 간격', f"{m.get('mean_ds_m', '?')} m", False),
        ]
        # 최소 회전반경은 YAML 에 없어서 CSV 에서 직접 구한다 (수백 행이라 즉시).
        try:
            import csv as _csv
            kap = []
            with open(csv_path) as f:
                for r in _csv.DictReader(f):
                    kap.append(abs(float(r['curvature'])))
            if kap:
                kmax = max(kap)
                if kmax > 1e-6:
                    R = 1.0 / kmax
                    rows.append(('최소 회전반경', f'{R:.1f} m', R < 5.0))
        except Exception:               # noqa: BLE001
            pass

        lq = m.get('low_quality_points', 0)
        n = m.get('n_points') or 1
        rows.append(('저품질 점', f'{lq} 개', bool(lq and lq > 0.05 * n)))
        stats = m.get('fix_quality_stats') or {}
        if stats:
            rows.append(('RTK 분포',
                         ' '.join(f'{FIXQ_NAME.get(int(k), k)}×{v}'
                                  for k, v in stats.items()),
                         any(int(k) != 4 for k in stats)))
        rows.append(('원본 점', m.get('raw_points', '?'), False))
        d = m.get('record_duration_s')
        rows.append(('기록 시간', f'{d} s' if d else '(보정으로 생성)', False))
        return rows

    def _params(self, m):
        m = m or {}
        return [
            ('모드',        m.get('postprocess_mode', '?'), False),
            ('리샘플 간격', f"{m.get('sample_ds', '?')} m", False),
            ('평활 창',     f"{m.get('smooth_window', '?')} 점", False),
            ('목표 속도',   f"{m.get('v_target_mps', '?')} m/s", False),
            ('감속도',      f"{m.get('a_dec_mps2', '?')} m/s²", False),
            ('정차 트리밍', f"앞 {m.get('trimmed_head', 0)} / "
                            f"뒤 {m.get('trimmed_tail', 0)} 점", False),
            ('생성 시각',   m.get('created', '?'), False),
        ]


class RouteDeleteDialog(QDialog):
    """경로 삭제 확인창.

    경로 하나는 csv + yaml + raw 세 파일로 이루어진다. 원본(raw)만 남아 있으면
    보정으로 언제든 복원되므로, 기본값은 원본 보존이다. 원본까지 지우는 것은
    되돌릴 수 없어서 경로 이름을 직접 타이핑해야 실행된다."""

    def __init__(self, parent, name, route_dir):
        super().__init__(parent)
        self.name = name
        self.route_dir = route_dir
        self.targets = []               # 실제로 지울 절대경로

        self.setWindowTitle(f'경로 삭제 — {name}')
        self.setMinimumWidth(400)
        self.setStyleSheet(f'background-color:{BG}; color:{FG};')

        self.csv  = os.path.join(route_dir, f'{name}.csv')
        self.yml  = os.path.join(route_dir, f'{name}.yaml')
        self.raws = sorted(glob.glob(
            os.path.join(route_dir, 'raw', f'{name}_*_raw.csv')))

        v = QVBoxLayout(self)
        v.setSpacing(10)

        head = QLabel(f'{name} 을 삭제합니다')
        head.setFont(QFont('monospace', 13, QFont.Bold))
        v.addWidget(head)

        v.addWidget(self._file_list('삭제됨', [
            (os.path.basename(self.csv), self._csv_info()),
            (os.path.basename(self.yml), '메타데이터'),
        ], RED))

        # 원본 목록 — 여러 번 녹화했으면 여러 개일 수 있다
        raw_rows = [(os.path.relpath(p, route_dir), self._raw_info(p))
                    for p in self.raws] or [('(원본 없음)', '')]
        self.box_raw = self._file_list('원본', raw_rows, GRAY)
        v.addWidget(self.box_raw)

        self.chk_raw = QCheckBox(f'원본까지 삭제 ({len(self.raws)}개) — 복구 불가')
        self.chk_raw.setFont(QFont('monospace', 11))
        self.chk_raw.setStyleSheet(f'color:{FG};')
        self.chk_raw.setEnabled(bool(self.raws))
        self.chk_raw.stateChanged.connect(self._on_toggle_raw)
        v.addWidget(self.chk_raw)

        self.lbl_keep = QLabel('원본은 유지됩니다 — [보정]으로 언제든 복원 가능')
        self.lbl_keep.setWordWrap(True)
        self.lbl_keep.setFont(QFont('monospace', 10))
        self.lbl_keep.setStyleSheet(f'color:{GREEN};')
        v.addWidget(self.lbl_keep)

        # 원본까지 지울 때만 나타나는 타이핑 확인
        self.wrap_confirm = QWidget()
        cv = QVBoxLayout(self.wrap_confirm)
        cv.setContentsMargins(0, 0, 0, 0)
        lab = QLabel(f'확인을 위해 "{name}" 을 입력하세요')
        lab.setFont(QFont('monospace', 10))
        lab.setStyleSheet(f'color:{RED};')
        cv.addWidget(lab)
        self.ed_confirm = QLineEdit()
        self.ed_confirm.setFont(QFont('monospace', 12))
        self.ed_confirm.setStyleSheet(
            f'background:{PANEL}; color:{FG}; border:1px solid {RED};'
            f' padding:5px;')
        self.ed_confirm.textChanged.connect(self._sync_btn)
        cv.addWidget(self.ed_confirm)
        self.wrap_confirm.hide()
        v.addWidget(self.wrap_confirm)

        row = QHBoxLayout()
        btn_cancel = QPushButton('취소')
        btn_cancel.setFixedHeight(34)
        btn_cancel.setStyleSheet(
            f'QPushButton {{ background:{PANEL}; color:{FG};'
            f' border:1px solid {LINE}; border-radius:4px; font-size:12px; }}'
            f'QPushButton:hover {{ background:{LINE}; }}')
        btn_cancel.clicked.connect(self.reject)
        self.btn_del = QPushButton('삭제')
        self.btn_del.setFixedHeight(34)
        self.btn_del.clicked.connect(self._do_delete)
        row.addWidget(btn_cancel)
        row.addWidget(self.btn_del)
        v.addLayout(row)

        self._sync_btn()

    # ── 표시 보조 ────────────────────────────────────────────────────
    def _csv_info(self):
        try:
            m = yaml.safe_load(open(self.yml)) or {}
            return f"{m.get('n_points','?')}점 / {m.get('length_m','?')} m"
        except Exception:               # noqa: BLE001
            return ''

    def _raw_info(self, p):
        try:
            n = sum(1 for _ in open(p)) - 1
            return f'{n}점 / {os.path.getsize(p) // 1024} KB'
        except OSError:
            return ''

    def _file_list(self, title, rows, color):
        box = QGroupBox(title)
        box.setStyleSheet(
            f'QGroupBox {{ border:1px solid {color}; border-radius:5px;'
            f' margin-top:8px; padding:8px; color:{color}; font-size:10px; }}'
            f'QGroupBox::title {{ subcontrol-origin:margin; left:8px; }}')
        g = QVBoxLayout(box)
        for fname, info in rows:
            lab = QLabel(f'• {fname}' + (f'   {info}' if info else ''))
            lab.setFont(QFont('monospace', 10))
            lab.setStyleSheet(f'color:{FG};')
            lab.setWordWrap(True)
            g.addWidget(lab)
        return box

    def _on_toggle_raw(self):
        on = self.chk_raw.isChecked()
        self.wrap_confirm.setVisible(on)
        self.lbl_keep.setVisible(not on)
        if not on:
            self.ed_confirm.clear()
        self.box_raw.setStyleSheet(
            f'QGroupBox {{ border:1px solid {RED if on else GRAY};'
            f' border-radius:5px; margin-top:8px; padding:8px;'
            f' color:{RED if on else GRAY}; font-size:10px; }}'
            f'QGroupBox::title {{ subcontrol-origin:margin; left:8px; }}')
        self._sync_btn()
        self.adjustSize()

    def _sync_btn(self):
        ok = (not self.chk_raw.isChecked()
              or self.ed_confirm.text().strip() == self.name)
        self.btn_del.setEnabled(ok)
        c = RED if ok else GRAY
        self.btn_del.setStyleSheet(
            f'QPushButton {{ background:{PANEL}; color:{c};'
            f' border:1px solid {c}; border-radius:4px; font-size:12px;'
            f' font-weight:bold; }}'
            f'QPushButton:hover:enabled {{ background:{c}; color:{BG}; }}')

    # ── 실행 ─────────────────────────────────────────────────────────
    def _do_delete(self):
        targets = [self.csv, self.yml]
        if self.chk_raw.isChecked():
            targets += self.raws

        removed, failed = [], []
        for p in targets:
            if not os.path.exists(p):
                continue            # yaml 이 원래 없을 수 있다
            try:
                os.remove(p)
                removed.append(os.path.basename(p))
            except OSError as e:
                failed.append(f'{os.path.basename(p)}: {e}')

        self.removed, self.failed = removed, failed
        if failed:
            rospy.logerr('[panel] 삭제 실패: %s', '; '.join(failed))
        else:
            rospy.logwarn('[panel] 경로 삭제: %s (%s)',
                          self.name, ', '.join(removed))
        self.accept()


class WaypointPanel(QWidget):

    def __init__(self):
        self._app = QApplication(sys.argv)
        super().__init__()
        rospy.init_node('waypoint_panel_node', anonymous=False,
                        disable_signals=True)

        pkg = rospkg.RosPack().get_path('tod_autonomous')
        self.routes_root = os.path.join(pkg, 'routes')
        self.sites_dir = os.path.join(pkg, 'config', 'sites')
        self.route_dir = rospy.get_param('~route_dir', self.routes_root)
        self.require_fixq = int(rospy.get_param('~require_fix_quality', 4))
        fixq_topic = rospy.get_param('~fix_quality_topic',
                                     '/Vehicle/kona/interface/fix_quality')
        pvd_topic = rospy.get_param('~pvd_topic',
                                    '/Vehicle/kona/interface/probe_vehicle_data')
        fix_topic = rospy.get_param('~fix_topic', '/Vehicle/kona/interface/fix')
        # 조작자가 실제로 차를 잡고 있는지 판정하는 입력 (_remote_state 참조)
        tod_cmd_topic = rospy.get_param('~tod_cmd_topic',
                                        '/Vehicle/Control/control_cmd_data')
        self.tod_timeout = float(rospy.get_param('~tod_engaged_timeout_s', 1.0))

        # ── 부지 ────────────────────────────────────────────────────
        # launch 가 config/sites/<site>.yaml 을 이 노드의 private ns 에
        # 로드한다. 패널은 값을 소유하지 않고 보여주기만 한다 — 좌표계 원점을
        # 실제로 쓰는 것은 localization/recorder/follower 이고, 그들도 기동 시
        # 한 번 읽는다. 여기서 바꿔봐야 반영될 곳이 없다.
        self.site_name = rospy.get_param('~site_name', '(미지정)')
        self.proj_string = rospy.get_param('~proj_string', '')
        self.origin_lat = rospy.get_param('~origin_lat', None)
        self.origin_lon = rospy.get_param('~origin_lon', None)

        # 상태
        self.state = 'IDLE'
        self.speed = 0.0
        self.fixq_v = 0
        # DR 폴백 상태. pose_src None = 발행이 없다 = DR 이 꺼져 있다.
        self.pose_src = None
        self.dr_elapsed = self.dr_dist = self.dr_jump = 0.0
        self.dr_gate_ok = True
        self.recording = False
        self.route_loaded = False
        self.engage_block = ''   # follower 가 알려주는 engage 차단 사유
        # "지금 켜면 engage 되는가". engage_block 과 다르다 — 그쪽은 이미 켠
        # 뒤에만 사유를 싣기 때문에 켜기 전 판정에는 쓸 수 없다.
        self.engage_ready = '자율주행 스택 미수신'
        self.tod_session = TOD_IDLE     # 조작자 세션 상태
        self.link_ok = False            # 조작자 상태 수신 생존
        # 마지막으로 받은 세션 통지가 IDLE(정상 종료)이었는가.
        # Disconnect 는 IDLE 을 딱 한 번 통지하고 발행을 멈추므로
        # (Manager::handle_signal_on_disconnect_clicked), 래치하지 않으면
        # 2초 뒤 "끊김" 으로 넘어가 정상 종료와 비정상 단절이 구분되지 않는다.
        self._remote_left_cleanly = False
        self.estop_reason = ''   # 마지막 E-STOP 사유
        self._fix_pending = None    # (경로이름, 요청시각) — 보정 응답 대기
        self._rec_msg_seq = -1      # 이미 처리한 recorder 메시지 일련번호
        self._meta = {}             # 선택된 경로의 YAML 메타
        self._loaded_route = None   # follower 에 로드된 경로 — 삭제 금지 대상
        self._last_fix = None       # (lat, lon) — 새 부지 원점 채우기용
        # 제어권 판정용. 둘 중 하나만 성립해도 "조작자가 잡고 있다"로 본다.
        self._tod_flag = False      # 마지막 TOD 명령의 remote_flag
        self._tod_t = None          # 그 명령을 받은 시각 (신선도)
        self._tod_accel = 0.0       # 마지막 가속 명령
        # 최근 창의 조향 이력. 조향이 움직이면 사람이 있다는 증거다 —
        # InputDevice 는 조작 여부와 무관하게 계속 발행하므로 신선도만으로는
        # 조작자가 실제로 앞에 있는지 알 수 없다.
        self._tod_steer_hist = deque()
        # "차가 움직일 수 있는가" 의 기준. 조향만 움직이면 차는 안 움직인다.
        self.tod_active_accel = float(rospy.get_param('~tod_active_accel', 0.05))
        self.tod_active_steer = float(rospy.get_param('~tod_active_steer_deg', 2.0))
        self._mode_status = 0       # 0 미체결 / 1 체결·자율 / 2 체결·원격

        self.b = RosBridge()

        self.pub_enable = rospy.Publisher('/autonomous/enable', Bool, queue_size=1)
        self.pub_stop = rospy.Publisher('/autonomous/stop', Bool, queue_size=1)
        # [ToD 요청]. enable=false 를 직접 쏘지 않는다 — follower 가 제동으로
        # 세운 뒤 스스로 넘긴다 (follower 의 HANDOVER 상수 주석 참조).
        self.pub_handover = rospy.Publisher('/autonomous/handover_request',
                                            Bool, queue_size=1)
        # follower 무응답 시 폴백까지의 시간 [s] (_handover_fallback 참조)
        self.handover_fallback_s = float(
            rospy.get_param('~handover_fallback_s', 5.0))
        self._handover_pending = False
        # 제어권 현재 위치 (mode_manager 가 latched 로 알려준다).
        # mode_manager 의 초기 모드가 TOD 이므로 초기값도 TOD 로 둔다.
        self.auth_mode = 'TOD'
        self.pub_route = rospy.Publisher('/autonomous/route_select', String, queue_size=1)
        self.pub_rec = rospy.Publisher('/autonomous/record_cmd', String, queue_size=1)
        # [ToD 요청] 시 TOD 세션을 START 로 올린다.
        # ★ 전이 기반 자동 START(tod_manager 의 Manager)만으로는 부족하다.
        #   그쪽은 /autonomous/status 의 AUTONOMOUS→TOD 전이에서만 발화하는데,
        #   이미 TOD 인 상태에서 누르면 전이가 없어 세션이 Start 인 채로 남는다.
        #   조작자 입장에서 [ToD 요청] 은 "TOD 를 쓰겠다" 는 뜻이므로 여기서도
        #   요청한다. 이미 START 면 request_session 이 무시하므로 중복은 무해하다.
        self.pub_session = rospy.Publisher('/tod/ui/session_request',
                                           String, queue_size=1)
        # 잘못 누른 인계를 되돌린다 (감속 중에만 — follower 가 판정).
        self.pub_cancel = rospy.Publisher('/autonomous/handover_cancel',
                                          Bool, queue_size=1)
        self.cancelable = False
        # [ToD 요청] 으로 제어권을 넘긴 직후 tod_manager 창을 앞으로 부른다.
        # 제어권은 넘어갔는데 조작 화면이 이 패널 뒤에 가려져 있으면 안전요원이
        # 그걸 찾느라 시간을 버린다.
        self.pub_focus = rospy.Publisher('/tod/ui/focus_request', String,
                                         queue_size=1)

        # closeEvent 에서 일괄 unregister 하려고 보관한다.
        self._subs = [
            rospy.Subscriber('/autonomous/follower_state', String,
                             lambda m: self.b.state.emit(m.data)),
            rospy.Subscriber('/autonomous/cross_track_error', Float32,
                             lambda m: self.b.cte.emit(m.data)),
            rospy.Subscriber('/autonomous/progress', Float32,
                             lambda m: self.b.progress.emit(m.data)),
            rospy.Subscriber('/autonomous/recording_status', String,
                             lambda m: self.b.rec.emit(m.data)),
            rospy.Subscriber('/autonomous/planned_path', Path,
                             lambda m: self.b.path_n.emit(len(m.poses))),
            # engage 게이트의 판단 주체는 follower 다. 여기서 조건을 다시
            # 구현하면 follower 와 어긋나 "버튼은 눌리는데 아무 일도 안
            # 일어나는" 상태가 된다 (실제로 겪음). 사유를 받아쓰기만 한다.
            rospy.Subscriber('/autonomous/engage_block', String,
                             lambda m: self.b.engage_block.emit(m.data)),
            rospy.Subscriber('/autonomous/estop_reason', String,
                             lambda m: self.b.estop.emit(m.data)),
            # 제어권이 지금 어디 있는가 (mode_manager, latched).
            # 폴백 오탐을 막는 데 쓴다 — _handover_fallback 참조.
            rospy.Subscriber('/autonomous/status', String,
                             lambda m: self.b.auth_mode.emit(m.data)),
            # 인계 취소가 지금 가능한가 (follower 가 판단, latched).
            # 패널이 속도를 보고 자체 판정하지 않는다 — follower 와 어긋난다.
            rospy.Subscriber('/autonomous/handover_cancelable', Bool,
                             lambda m: self.b.cancelable.emit(bool(m.data))),
            # 켜기 전에 engage 가 되는지 (follower 판단, latched).
            rospy.Subscriber('/autonomous/engage_ready', String,
                             lambda m: self.b.engage_ready.emit(m.data)),
            # 조작자 상태 수신이 살아 있는가 (tod_manager, 차량 역할에서 발행).
            rospy.Subscriber('/tod/operator_link_ok', Bool,
                             lambda m: self.b.link_ok.emit(bool(m.data))),
            rospy.Subscriber(fixq_topic, UInt8,
                             lambda m: self.b.fixq.emit(int(m.data))),
            # DR 폴백 상태. localization_node 가 dr_enabled 일 때만 발행한다
            # (안 오면 '위치' 행이 '—' 로 남는다 = DR 없음).
            rospy.Subscriber('/autonomous/pose_source', UInt8,
                             lambda m: self.b.pose_src.emit(int(m.data))),
            rospy.Subscriber('/autonomous/dr_status', Float32MultiArray,
                             lambda m: self.b.dr_status.emit(
                                 *(list(m.data) + [0.0] * 4)[:4])),
            # 새 부지 원점을 현재 위치로 채우는 용도로만 쓴다.
            rospy.Subscriber(fix_topic, NavSatFix,
                             lambda m: self.b.fix.emit(m.latitude, m.longitude)),
        ]
        if ProbeVehicleData is not None:
            self._subs.append(
                rospy.Subscriber(pvd_topic, ProbeVehicleData, self._cb_pvd))
        if Status is not None:
            # 조작자 세션 상태. tod_manager 가 MQTT 로 받은 상대측 tod_status 를
            # 병합해 20 Hz 로 내보낸다 (Manager::set_its_status_msg).
            self._subs.append(
                rospy.Subscriber('/Vehicle/Manager/status_msg', Status,
                                 lambda m: self.b.tod_session.emit(int(m.tod_status))))
        if ControlCmd is not None:
            # 조작자의 원격 명령. 값을 쓰는 게 아니라 "흐르고 있는가 +
            # 체결을 걸었는가" 만 본다.
            self._subs.append(
                rospy.Subscriber(tod_cmd_topic, ControlCmd,
                                 lambda m: self.b.tod_cmd.emit(
                                     bool(m.remote_flag),
                                     float(m.acceleration),
                                     float(m.control.steering_angle))))

        self._build_ui()

        self.b.state.connect(self._on_state)
        self.b.cte.connect(self._on_cte)
        self.b.progress.connect(self._on_progress)
        self.b.fixq.connect(self._on_fixq)
        self.b.pose_src.connect(self._on_pose_src)
        self.b.dr_status.connect(self._on_dr_status)
        self.b.vehicle.connect(self._on_vehicle)
        self.b.path_n.connect(self._on_path)
        self.b.engage_block.connect(self._on_engage_block)
        self.b.estop.connect(self._on_estop)
        self.b.rec.connect(self._on_rec)
        self.b.fix.connect(self._on_fix)
        self.b.tod_cmd.connect(self._on_tod_cmd)
        self.b.mode_status.connect(self._on_mode_status)
        self.b.auth_mode.connect(self._on_auth_mode)
        self.b.cancelable.connect(self._on_cancelable)
        self.b.tod_session.connect(self._on_tod_session)
        self.b.link_ok.connect(self._on_link_ok)
        self.b.engage_ready.connect(self._on_engage_ready)

        self.refresh_routes()
        threading.Thread(target=rospy.spin, daemon=True).start()
        QTimer.singleShot(200, self._update_interlocks)
        t = QTimer(self)
        t.timeout.connect(self._update_interlocks)
        t.start(500)

    def _cb_pvd(self, m):
        self.b.vehicle.emit(m.velocity / 3.6,
                            float(getattr(m, 'steering_wheel', 0.0)))
        self.b.mode_status.emit(int(getattr(m, 'vehicle_mode_status', 0)))

    # ══ UI ═══════════════════════════════════════════════════════════
    def _build_ui(self):
        self.setWindowTitle('Waypoint Autonomous Panel')
        # 고정 크기를 쓰지 않는다. 내용이 늘 때마다 잘려서 못 보는 항목이 생겼고,
        # 차량마다 붙는 화면 해상도도 다르다. 최소 크기만 정하고 나머지는
        # 사용자가 조절하게 둔다.
        self.setMinimumSize(560, 560)
        self.resize(*rospy.get_param('~window_size', [760, 740]))
        self.setStyleSheet(f'background-color:{BG}; color:{FG};')

        root = QVBoxLayout(self)
        root.setContentsMargins(10, 10, 10, 10)
        tabs = QTabWidget()
        tabs.setStyleSheet(
            f'QTabBar::tab {{ background:{PANEL}; color:{FG}; padding:9px 26px;'
            f' font-size:14px; }}'
            f'QTabBar::tab:selected {{ background:{LINE}; color:{BLUE};'
            f' font-weight:bold; }}'
            f'QTabWidget::pane {{ border:1px solid {LINE}; }}')
        tabs.addTab(self._scrollable(self._tab_drive()), '주행')
        tabs.addTab(self._scrollable(self._tab_record()), '녹화')
        tabs.addTab(self._scrollable(self._tab_settings()), '설정')
        root.addWidget(tabs)

    @staticmethod
    def _scrollable(widget):
        """탭 내용을 스크롤 영역에 담는다.

        창을 줄이거나 항목이 더 늘어도 아래쪽 버튼이 잘려 못 누르는 일이
        없게 한다 (녹화 탭은 이미 세로로 꽤 길다)."""
        area = QScrollArea()
        area.setWidgetResizable(True)
        area.setFrameShape(QFrame.NoFrame)
        area.setHorizontalScrollBarPolicy(Qt.ScrollBarAlwaysOff)
        area.setStyleSheet(f'QScrollArea {{ border:none; background:{BG}; }}')
        area.setWidget(widget)
        return area

    # ── 주행 탭 ──────────────────────────────────────────────────────
    def _tab_drive(self):
        w = QWidget()
        v = QVBoxLayout(w)
        v.setSpacing(9)

        self.lbl_state = QLabel('IDLE')
        self.lbl_state.setAlignment(Qt.AlignCenter)
        self.lbl_state.setFont(QFont('monospace', 24, QFont.Bold))
        self.lbl_state.setFixedHeight(62)
        v.addWidget(self.lbl_state)

        self.lbl_hint = QLabel('경로를 선택하세요')
        self.lbl_hint.setAlignment(Qt.AlignCenter)
        self.lbl_hint.setFont(QFont('monospace', 10))
        self.lbl_hint.setStyleSheet(f'color:{GRAY};')
        v.addWidget(self.lbl_hint)

        # 원격 세션 · 제어권 · 체결 요약.
        # 자율주행 상태는 위 lbl_state 에 크게 나오므로 중복하지 않는다.
        # 이 셋은 지금까지 패널 어디에도 표시되지 않았다 — 차량 옆에서
        # 조작자가 붙었는지, 제어권이 어디 있는지 알 방법이 없었다.
        self.lbl_link = QLabel('—')
        self.lbl_link.setAlignment(Qt.AlignCenter)
        self.lbl_link.setFont(QFont('monospace', 11))
        self.lbl_link.setTextFormat(Qt.RichText)
        v.addWidget(self.lbl_link)

        box = QGroupBox('경로')
        box.setStyleSheet(self._gb_style())
        g = QVBoxLayout(box)
        row = QHBoxLayout()
        self.cmb_route = QComboBox()
        self.cmb_route.setFont(QFont('monospace', 12))
        self.cmb_route.setStyleSheet(
            f'QComboBox {{ background:{PANEL}; color:{FG}; padding:5px;'
            f' border:1px solid {LINE}; }}'
            f'QComboBox QAbstractItemView {{ background:{PANEL}; color:{FG};'
            f' selection-background-color:{LINE}; }}')
        # 연결은 여기서 한 번만. refresh_routes 안에서 연결하면 갱신할 때마다
        # 핸들러가 중복 등록된다.
        self.cmb_route.currentTextChanged.connect(self._show_route_info)
        btn_ref = self._btn('↻', GRAY, 34)
        btn_ref.clicked.connect(self.refresh_routes)
        row.addWidget(self.cmb_route, 1)
        row.addWidget(btn_ref)
        g.addLayout(row)

        self.lbl_route_info = QLabel('—')
        self.lbl_route_info.setFont(QFont('monospace', 10))
        self.lbl_route_info.setStyleSheet(f'color:{GRAY};')
        g.addWidget(self.lbl_route_info)

        # 경고가 있으면 눈에 띄게, 없으면 조용히. 어느 쪽이든 눌러서 상세를 본다.
        self.btn_warn = QPushButton('ⓘ 경로 상세')
        self.btn_warn.setFont(QFont('monospace', 10))
        self.btn_warn.setFixedHeight(26)
        self.btn_warn.setCursor(Qt.PointingHandCursor)
        self.btn_warn.clicked.connect(self._on_show_detail)
        g.addWidget(self.btn_warn)

        self.btn_load = self._btn('경로 로드', BLUE, 34)
        self.btn_load.clicked.connect(self._on_load)
        g.addWidget(self.btn_load)
        v.addWidget(box)

        row = QHBoxLayout()
        # 주행 중에는 같은 자리에서 정지 버튼으로 바뀐다 (_sync_auto_btn).
        self.btn_auto = self._btn('자율주행 실행', GREEN, 50)
        self.btn_tod = self._btn('ToD 요청', RED, 50)
        self.btn_auto.clicked.connect(self._on_auto_btn)
        self.btn_tod.clicked.connect(self._on_tod_btn)
        self.btn_tod.setToolTip(
            '제동으로 세운 뒤 운전자에게 넘깁니다. 정차 후 TOD 가속 명령이 '
            '오면 그때 제어권이 넘어갑니다.\n'
            '즉시 손을 떼야 하는 긴급 상황에는 [정지]를 쓰세요.')
        row.addWidget(self.btn_auto)
        row.addWidget(self.btn_tod)
        v.addLayout(row)

        box = QGroupBox('차량 상태')
        box.setStyleSheet(self._gb_style())
        grid = QGridLayout(box)
        grid.setVerticalSpacing(5)
        self.val = {}
        for i, (k, unit) in enumerate([('RTK', ''), ('위치', ''),
                                       ('속도', 'm/s'),
                                       ('조향', '°'), ('CTE', 'm')]):
            grid.addWidget(self._key(k), i, 0)
            lab = QLabel('—')
            lab.setFont(QFont('monospace', 12, QFont.Bold))
            self.val[k] = lab
            grid.addWidget(lab, i, 1)
        self.val['위치'].setToolTip(
            '발행되는 pose 의 출처.\n'
            'RTK 실측 = GNSS Fixed 위치\n'
            'DR = 추측항법(휠 오도메트리 + GNSS 헤딩)으로 전파한 위치. '
            '열화 구간을 정차 없이 통과하는 중이다\n'
            '신뢰불가 = DR 이 중단됐다 (헤딩 게이트 실패 / 복귀 점프 과대). '
            'follower 가 제동한다\n'
            '— = DR 폴백이 꺼져 있다 (dr_enabled:=false)')
        grid.addWidget(self._key('진행'), 5, 0)
        self.bar = QProgressBar()
        self.bar.setTextVisible(True)
        self.bar.setFixedHeight(18)
        self.bar.setStyleSheet(
            f'QProgressBar {{ background:{PANEL}; border:1px solid {LINE};'
            f' border-radius:4px; color:{FG}; font-size:10px; }}'
            f'QProgressBar::chunk {{ background:{BLUE}; }}')
        grid.addWidget(self.bar, 5, 1)
        v.addWidget(box)
        v.addStretch()
        return w

    # ── 녹화 탭 ──────────────────────────────────────────────────────
    def _tab_record(self):
        w = QWidget()
        v = QVBoxLayout(w)
        v.setSpacing(9)

        row = QHBoxLayout()
        row.addWidget(self._key('경로 이름'))
        self.txt_name = QLineEdit()
        self.txt_name.setPlaceholderText('영문/숫자/_/- 만')
        self.txt_name.setFont(QFont('monospace', 12))
        self.txt_name.setStyleSheet(
            f'background:{PANEL}; color:{FG}; padding:5px; border:1px solid {LINE};')
        row.addWidget(self.txt_name, 1)
        v.addLayout(row)

        self.lbl_rec = QLabel('대기')
        self.lbl_rec.setAlignment(Qt.AlignCenter)
        self.lbl_rec.setFont(QFont('monospace', 19, QFont.Bold))
        self.lbl_rec.setFixedHeight(56)
        self.lbl_rec.setStyleSheet(
            f'background:{PANEL}; border-radius:7px; color:{GRAY};')
        v.addWidget(self.lbl_rec)

        box = QGroupBox('녹화 상태')
        box.setStyleSheet(self._gb_style())
        grid = QGridLayout(box)
        grid.setVerticalSpacing(5)
        self.rval = {}
        for i, k in enumerate(['RTK', '기록점', '거리', '품질경고']):
            grid.addWidget(self._key(k), i, 0)
            lab = QLabel('—')
            lab.setFont(QFont('monospace', 12, QFont.Bold))
            self.rval[k] = lab
            grid.addWidget(lab, i, 1)
        v.addWidget(box)

        row = QHBoxLayout()
        self.btn_rec_start = self._btn('● 녹화 시작', GREEN, 46)
        self.btn_rec_stop = self._btn('■ 정지 & 저장', ORANGE, 46)
        self.btn_rec_start.clicked.connect(self._on_rec_start)
        self.btn_rec_stop.clicked.connect(lambda: self._rec_cmd('stop'))
        row.addWidget(self.btn_rec_start)
        row.addWidget(self.btn_rec_stop)
        v.addLayout(row)

        self.btn_rec_cancel = self._btn('취소 (원본까지 버림)', RED, 32)
        self.btn_rec_cancel.clicked.connect(lambda: self._rec_cmd('cancel'))
        v.addWidget(self.btn_rec_cancel)

        # 보정·삭제의 대상 경로는 주행 탭과 분리한다. 주행 탭 콤보는 "다음에
        # 주행할 경로"라서, 지우려고 그걸 옮겨놓으면 그대로 로드해 버리기 쉽다.
        box = QGroupBox('대상 경로 (보정·삭제)')
        box.setStyleSheet(self._gb_style())
        g = QVBoxLayout(box)
        row = QHBoxLayout()
        self.cmb_manage = QComboBox()
        self.cmb_manage.setFont(QFont('monospace', 12))
        self.cmb_manage.setStyleSheet(
            f'QComboBox {{ background:{PANEL}; color:{FG}; padding:5px;'
            f' border:1px solid {LINE}; }}'
            f'QComboBox QAbstractItemView {{ background:{PANEL}; color:{FG};'
            f' selection-background-color:{LINE}; }}')
        self.cmb_manage.currentTextChanged.connect(self._show_manage_info)
        btn_r = self._btn('↻', GRAY, 34)
        btn_r.clicked.connect(self.refresh_routes)
        row.addWidget(self.cmb_manage, 1)
        row.addWidget(btn_r)
        g.addLayout(row)
        self.lbl_manage_info = QLabel('—')
        self.lbl_manage_info.setFont(QFont('monospace', 10))
        self.lbl_manage_info.setStyleSheet(f'color:{GRAY};')
        self.lbl_manage_info.setWordWrap(True)
        g.addWidget(self.lbl_manage_info)
        v.addWidget(box)

        box = QGroupBox('경로 보정 (다시 주행하지 않고)')
        box.setStyleSheet(self._gb_style())
        g = QVBoxLayout(box)
        row = QHBoxLayout()
        self.cmb_mode = QComboBox()
        self.cmb_mode.addItems(['smooth', 'straight', 'raw'])
        self.cmb_mode.setFont(QFont('monospace', 11))
        self.cmb_mode.setStyleSheet(
            f'QComboBox {{ background:{PANEL}; color:{FG}; padding:4px;'
            f' border:1px solid {LINE}; }}'
            f'QComboBox QAbstractItemView {{ background:{PANEL}; color:{FG}; }}')
        self.btn_rebuild = self._btn('보정 실행', ORANGE, 30)
        self.btn_rebuild.clicked.connect(self._on_rebuild)
        row.addWidget(self.cmb_mode, 1)
        row.addWidget(self.btn_rebuild, 1)
        g.addLayout(row)
        hint = QLabel('위에서 고른 대상 경로의 원본을 다시 처리합니다')
        hint.setFont(QFont('monospace', 10))
        hint.setStyleSheet(f'color:{GRAY};')
        g.addWidget(hint)

        # 보정 결과 배너 — 평소엔 숨기고, 끝났을 때만 띄운다
        self.lbl_fix_result = QLabel('')
        self.lbl_fix_result.setWordWrap(True)
        self.lbl_fix_result.setFont(QFont('monospace', 10, QFont.Bold))
        self.lbl_fix_result.setAlignment(Qt.AlignCenter)
        self.lbl_fix_result.setMinimumHeight(34)
        self.lbl_fix_result.hide()
        g.addWidget(self.lbl_fix_result)
        v.addWidget(box)

        box = QGroupBox('경로 삭제')
        box.setStyleSheet(self._gb_style())
        g = QVBoxLayout(box)
        self.btn_delete = self._btn('선택한 경로 삭제', RED, 30)
        self.btn_delete.clicked.connect(self._on_delete)
        g.addWidget(self.btn_delete)
        hint = QLabel('위에서 고른 대상 경로를 지웁니다 (원본 삭제는 선택)')
        hint.setFont(QFont('monospace', 10))
        hint.setStyleSheet(f'color:{GRAY};')
        g.addWidget(hint)
        v.addWidget(box)

        self.lbl_rec_msg = QLabel('')
        self.lbl_rec_msg.setWordWrap(True)
        self.lbl_rec_msg.setFont(QFont('monospace', 10))
        self.lbl_rec_msg.setStyleSheet(f'color:{ORANGE};')
        v.addWidget(self.lbl_rec_msg)
        v.addStretch()
        return w

    # ── 설정 탭 ──────────────────────────────────────────────────────
    def _tab_settings(self):
        """부지·좌표계 상태 표시 + 새 부지 등록.

        여기서 값을 적용하지 않는다 (모듈 docstring 참조). 편집 가능한 것은
        '새 부지 만들기' 하나뿐이고, 그것도 파일을 만들 뿐 현재 세션에는
        영향이 없다."""
        w = QWidget()
        v = QVBoxLayout(w)
        v.setSpacing(9)

        # ── 현재 부지 ────────────────────────────────────────────────
        box = QGroupBox('현재 부지')
        box.setStyleSheet(self._gb_style())
        grid = QGridLayout(box)
        grid.setVerticalSpacing(5)
        self.sval = {}
        for i, k in enumerate(['부지', '원점', '경로 폴더']):
            grid.addWidget(self._key(k), i, 0)
            lab = QLabel('—')
            lab.setFont(QFont('monospace', 11, QFont.Bold))
            lab.setWordWrap(True)
            lab.setTextInteractionFlags(Qt.TextSelectableByMouse)
            self.sval[k] = lab
            grid.addWidget(lab, i, 1)
        grid.setColumnStretch(1, 1)
        v.addWidget(box)

        box = QGroupBox('좌표계 (proj_string)')
        box.setStyleSheet(self._gb_style())
        g = QVBoxLayout(box)
        self.lbl_proj = QLabel('—')
        self.lbl_proj.setFont(QFont('monospace', 10))
        self.lbl_proj.setWordWrap(True)
        self.lbl_proj.setTextInteractionFlags(Qt.TextSelectableByMouse)
        g.addWidget(self.lbl_proj)
        # proj_string 과 표시용 origin_lat/lon 이 어긋나면 화면이 거짓말을 한다.
        # 실제로 쓰이는 것은 proj_string 쪽이라, 어긋남 자체를 경고로 띄운다.
        self.lbl_proj_warn = QLabel('')
        self.lbl_proj_warn.setFont(QFont('monospace', 10, QFont.Bold))
        self.lbl_proj_warn.setWordWrap(True)
        self.lbl_proj_warn.hide()
        g.addWidget(self.lbl_proj_warn)
        v.addWidget(box)

        # ── 경로 일치 검사 ───────────────────────────────────────────
        box = QGroupBox('경로 좌표계 일치 검사')
        box.setStyleSheet(self._gb_style())
        g = QVBoxLayout(box)
        row = QHBoxLayout()
        self.lbl_projchk = QLabel('—')
        self.lbl_projchk.setFont(QFont('monospace', 11, QFont.Bold))
        self.lbl_projchk.setWordWrap(True)
        row.addWidget(self.lbl_projchk, 1)
        btn_chk = self._btn('↻', GRAY, 30)
        btn_chk.setFixedWidth(40)
        btn_chk.clicked.connect(self._refresh_settings)
        row.addWidget(btn_chk)
        g.addLayout(row)
        self.lbl_projchk_detail = QLabel('')
        self.lbl_projchk_detail.setFont(QFont('monospace', 10))
        self.lbl_projchk_detail.setWordWrap(True)
        self.lbl_projchk_detail.setStyleSheet(f'color:{GRAY};')
        g.addWidget(self.lbl_projchk_detail)
        v.addWidget(box)

        # ── 부지 전환 ────────────────────────────────────────────────
        box = QGroupBox('부지 전환 — 재기동이 필요합니다')
        box.setStyleSheet(self._gb_style())
        g = QVBoxLayout(box)
        row = QHBoxLayout()
        self.cmb_site = QComboBox()
        self.cmb_site.setFont(QFont('monospace', 12))
        self.cmb_site.setStyleSheet(
            f'QComboBox {{ background:{PANEL}; color:{FG}; padding:5px;'
            f' border:1px solid {LINE}; }}'
            f'QComboBox QAbstractItemView {{ background:{PANEL}; color:{FG};'
            f' selection-background-color:{LINE}; }}')
        self.cmb_site.currentTextChanged.connect(self._on_site_preview)
        row.addWidget(self.cmb_site, 1)
        btn_new = self._btn('＋ 새 부지', BLUE, 34)
        btn_new.clicked.connect(self._on_new_site)
        self.btn_new_site = btn_new
        row.addWidget(btn_new)
        g.addLayout(row)

        self.lbl_site_preview = QLabel('')
        self.lbl_site_preview.setFont(QFont('monospace', 10))
        self.lbl_site_preview.setWordWrap(True)
        self.lbl_site_preview.setStyleSheet(f'color:{GRAY};')
        g.addWidget(self.lbl_site_preview)

        hint = QLabel(
            '좌표계 원점은 노드가 기동할 때 한 번 읽습니다. 여기서 고른다고\n'
            '바뀌지 않습니다 — 아래 명령으로 다시 띄워야 실제로 전환됩니다.')
        hint.setFont(QFont('monospace', 10))
        hint.setStyleSheet(f'color:{GRAY};')
        g.addWidget(hint)

        self.ed_cmd = QLineEdit()
        self.ed_cmd.setReadOnly(True)
        self.ed_cmd.setFont(QFont('monospace', 10))
        self.ed_cmd.setStyleSheet(
            f'background:{PANEL}; color:{BLUE}; padding:5px;'
            f' border:1px solid {LINE};')
        self.ed_cmd.setToolTip('선택해서 복사하세요')
        g.addWidget(self.ed_cmd)
        v.addWidget(box)

        self.lbl_site_msg = QLabel('')
        self.lbl_site_msg.setWordWrap(True)
        self.lbl_site_msg.setFont(QFont('monospace', 10, QFont.Bold))
        self.lbl_site_msg.setMinimumHeight(30)
        v.addWidget(self.lbl_site_msg)

        v.addStretch()
        self._refresh_settings()
        return w

    def _refresh_settings(self):
        """부지 표시 + 부지 목록 + 경로 일치 검사를 한 번에 갱신한다.

        주기 갱신을 걸지 않는다 — 원점은 기동 중 바뀌지 않고, 경로 검사는
        디렉터리 전체의 YAML 을 읽으므로 500 ms 마다 돌 일이 아니다."""
        self.sval['부지'].setText(str(self.site_name))
        self.sval['부지'].setStyleSheet(f'color:{FG};')
        self.sval['경로 폴더'].setText(self.route_dir)
        self.sval['경로 폴더'].setStyleSheet(f'color:{GRAY};')

        p_lat, p_lon = parse_proj_origin(self.proj_string)
        if p_lat is None:
            self.sval['원점'].setText('(proj_string 없음)')
            self.sval['원점'].setStyleSheet(f'color:{RED};')
        else:
            self.sval['원점'].setText(f'{p_lat:.7f}, {p_lon:.7f}')
            self.sval['원점'].setStyleSheet(f'color:{FG};')

        self.lbl_proj.setText(self.proj_string or '(없음 — 노드가 기동하지 못합니다)')
        self.lbl_proj.setStyleSheet(f'color:{FG if self.proj_string else RED};')

        # 표시용 origin_lat/lon 과 실제 값(proj_string) 대조
        bad = []
        for nm, shown, actual in (('origin_lat', self.origin_lat, p_lat),
                                  ('origin_lon', self.origin_lon, p_lon)):
            if shown is not None and actual is not None \
                    and abs(float(shown) - actual) > 1e-9:
                bad.append(f'{nm}={shown} 인데 proj_string 은 {actual}')
        if bad:
            self.lbl_proj_warn.setText(
                '⚠ 사이트 파일의 표시값이 proj_string 과 다릅니다 — '
                '실제로 쓰이는 값은 proj_string 입니다.\n  ' + '\n  '.join(bad))
            self.lbl_proj_warn.setStyleSheet(f'color:{RED};')
            self.lbl_proj_warn.show()
        else:
            self.lbl_proj_warn.hide()

        self._refresh_site_list()
        self._check_route_projs()

    def _refresh_site_list(self):
        names = sorted(os.path.splitext(os.path.basename(p))[0]
                       for p in glob.glob(os.path.join(self.sites_dir, '*.yaml')))
        self.cmb_site.blockSignals(True)
        self.cmb_site.clear()
        self.cmb_site.addItems(names)
        if self.site_name in names:
            self.cmb_site.setCurrentText(self.site_name)
        self.cmb_site.blockSignals(False)
        self._on_site_preview(self.cmb_site.currentText())

    def _on_site_preview(self, name):
        """고른 부지의 원점을 미리 보여주고 재기동 명령을 만든다."""
        if not name:
            self.lbl_site_preview.setText('')
            self.ed_cmd.setText('')
            return
        try:
            m = yaml.safe_load(
                open(os.path.join(self.sites_dir, f'{name}.yaml'))) or {}
            lat, lon = parse_proj_origin(m.get('proj_string', ''))
            n_routes = len(glob.glob(
                os.path.join(self.routes_root, name, '*.csv')))
            txt = (f'원점 {lat:.7f}, {lon:.7f}' if lat is not None
                   else '원점 정보 없음')
            txt += f'   ·   경로 {n_routes}개'
            if name == self.site_name:
                txt += '   ·   현재 활성'
            self.lbl_site_preview.setText(txt)
            self.lbl_site_preview.setStyleSheet(
                f'color:{GREEN if name == self.site_name else GRAY};')
        except Exception as e:              # noqa: BLE001
            self.lbl_site_preview.setText(f'사이트 파일을 읽을 수 없습니다: {e}')
            self.lbl_site_preview.setStyleSheet(f'color:{RED};')

        self.ed_cmd.setText(
            'roslaunch tod_autonomous waypoint_autonomous.launch '
            f'mode:=drive site:={name} use_panel:=true')

    def _check_route_projs(self):
        """경로 디렉터리의 모든 경로가 현재 원점과 같은지 검사한다.

        follower 도 로드 시 같은 검사를 하지만, 그건 로드를 눌러야 알 수 있다.
        여기서는 눌러보기 전에 디렉터리 전체 상태를 한눈에 보여준다."""
        if not self.proj_string:
            self.lbl_projchk.setText('현재 proj_string 이 없어 검사할 수 없습니다')
            self.lbl_projchk.setStyleSheet(f'color:{RED};')
            self.lbl_projchk_detail.setText('')
            return
        try:
            names = sorted(f[:-4] for f in os.listdir(self.route_dir)
                           if f.endswith('.csv'))
        except OSError as e:
            self.lbl_projchk.setText(f'경로 폴더를 읽을 수 없습니다: {e}')
            self.lbl_projchk.setStyleSheet(f'color:{RED};')
            self.lbl_projchk_detail.setText('')
            return

        bad, nometa = [], []
        for n in names:
            try:
                m = yaml.safe_load(
                    open(os.path.join(self.route_dir, f'{n}.yaml'))) or {}
            except Exception:               # noqa: BLE001
                nometa.append(n)
                continue
            if m.get('proj_string', '') != self.proj_string:
                bad.append(n)

        if not names:
            self.lbl_projchk.setText('경로 없음 — 녹화 탭에서 먼저 녹화하세요')
            self.lbl_projchk.setStyleSheet(f'color:{GRAY};')
            self.lbl_projchk_detail.setText('')
        elif bad or nometa:
            self.lbl_projchk.setText(
                f'✖ {len(bad) + len(nometa)} / {len(names)} 개 경로가 '
                '로드 거부됩니다')
            self.lbl_projchk.setStyleSheet(f'color:{RED};')
            det = []
            if bad:
                det.append('원점 불일치: ' + ', '.join(bad)
                           + '  — 다른 부지에서 만든 경로입니다. '
                             '그 부지로 재기동하거나, 원본이 있으면 보정으로 '
                             '다시 만드세요.')
            if nometa:
                det.append('메타(.yaml) 없음: ' + ', '.join(nometa)
                           + '  — 보정을 실행해 YAML 을 다시 만드세요.')
            self.lbl_projchk_detail.setText('\n'.join(det))
        else:
            self.lbl_projchk.setText(f'✔ 경로 {len(names)}개 모두 원점 일치')
            self.lbl_projchk.setStyleSheet(f'color:{GREEN};')
            self.lbl_projchk_detail.setText('')

    def _on_new_site(self):
        dlg = SiteCreateDialog(self, self.sites_dir, self.routes_root,
                               lambda: self._last_fix)
        if dlg.exec_() != QDialog.Accepted:
            return
        self._refresh_site_list()
        self.cmb_site.setCurrentText(dlg.created)
        self.lbl_site_msg.setText(
            f'✔ 부지 "{dlg.created}" 생성 — config/sites/{dlg.created}.yaml, '
            f'routes/{dlg.created}/\n'
            '지금 세션은 그대로입니다. 위 명령으로 재기동한 뒤 녹화부터 '
            '시작하세요 (RTK Fixed 필요).')
        self.lbl_site_msg.setStyleSheet(f'color:{GREEN};')

    # ── 위젯 헬퍼 ────────────────────────────────────────────────────
    @staticmethod
    def _gb_style():
        return (f'QGroupBox {{ color:{GRAY}; border:1px solid {LINE};'
                f' border-radius:6px; margin-top:8px; padding-top:6px;'
                f' font-size:10px; }}'
                f'QGroupBox::title {{ subcontrol-origin:margin; left:9px; }}')

    @staticmethod
    def _key(text):
        lab = QLabel(f'{text}')
        lab.setFont(QFont('monospace', 11))
        lab.setStyleSheet(f'color:{GRAY};')
        lab.setFixedWidth(88)
        return lab

    @staticmethod
    def _btn(text, color, height):
        b = QPushButton(text)
        b.setFixedHeight(height)
        b.setFont(QFont('monospace', 12, QFont.Bold))
        b.setStyleSheet(WaypointPanel._btn_style(color))
        return b

    @staticmethod
    def _btn_style(color):
        return (f'QPushButton {{ background:{PANEL}; color:{color};'
                f' border:2px solid {color}; border-radius:6px; }}'
                f'QPushButton:hover  {{ background:{LINE}; }}'
                f'QPushButton:disabled {{ color:{GRAY};'
                f' border:2px solid {LINE}; }}')

    # ══ 경로 ═════════════════════════════════════════════════════════
    def refresh_routes(self):
        cur = self.cmb_route.currentText()
        try:
            names = sorted(f[:-4] for f in os.listdir(self.route_dir)
                           if f.endswith('.csv'))
        except OSError:
            names = []
        # 목록을 다시 채우는 동안 신호를 막는다. clear()/addItems() 가 각각
        # currentTextChanged 를 쏘기 때문에 그대로 두면 YAML 을 여러 번 읽는다.
        cur_m = self.cmb_manage.currentText()
        for cmb, keep in ((self.cmb_route, cur), (self.cmb_manage, cur_m)):
            cmb.blockSignals(True)
            cmb.clear()
            cmb.addItems(names)
            if keep in names:
                cmb.setCurrentText(keep)
            cmb.blockSignals(False)
        self._show_route_info(self.cmb_route.currentText())
        self._show_manage_info(self.cmb_manage.currentText())
        # 경로가 늘거나 보정으로 YAML 이 다시 써졌을 수 있다. 설정 탭은
        # _build_ui 뒤에 만들어지므로 첫 refresh_routes 때는 아직 없다.
        if hasattr(self, 'lbl_projchk'):
            self._check_route_projs()

    def _show_manage_info(self, name):
        """대상 경로 요약 — 지우기 전에 무엇을 지우는지 보이게 한다."""
        if not name:
            self.lbl_manage_info.setText('경로 없음')
            self.lbl_manage_info.setStyleSheet(f'color:{GRAY};')
            return
        raws = sorted(glob.glob(
            os.path.join(self.route_dir, 'raw', f'{name}_*_raw.csv')))
        try:
            m = yaml.safe_load(
                open(os.path.join(self.route_dir, f'{name}.yaml'))) or {}
            base = (f"{m.get('n_points','?')}점 / {m.get('length_m','?')} m / "
                    f"{m.get('postprocess_mode','?')}")
            warn = m.get('warnings') or []
        except Exception:               # noqa: BLE001
            base, warn = '메타(.yaml) 없음', []
        txt = base + f'   원본 {len(raws)}개'
        if warn:
            txt += f'   ⚠ 경고 {len(warn)}건'
        if name == self._loaded_route:
            txt += '\n※ 현재 로드된 경로 — 삭제할 수 없습니다'
        self.lbl_manage_info.setText(txt)
        self.lbl_manage_info.setStyleSheet(
            f'color:{RED if name == self._loaded_route else (ORANGE if warn else GRAY)};')

    def _show_route_info(self, name):
        self._meta = {}
        if not name:
            self.lbl_route_info.setText('경로 없음 — 녹화 탭에서 먼저 녹화하세요')
            self._set_warn_btn(None)
            return
        p = os.path.join(self.route_dir, f'{name}.yaml')
        try:
            m = yaml.safe_load(open(p)) or {}
            self._meta = m
            warn = m.get('warnings') or []
            self.lbl_route_info.setText(
                f"{m.get('n_points','?')}점 / {m.get('length_m','?')} m / "
                f"{m.get('postprocess_mode','?')}"
                + (f'  ⚠ 경고 {len(warn)}건' if warn else ''))
            self.lbl_route_info.setStyleSheet(
                f'color:{ORANGE if warn else GRAY};')
            self._set_warn_btn(warn)
        except Exception:               # noqa: BLE001
            self.lbl_route_info.setText('메타(.yaml) 없음 — proj 검사에서 거부됩니다')
            self.lbl_route_info.setStyleSheet(f'color:{RED};')
            self._set_warn_btn(['proj_string 이 비어 있음 (YAML 누락?)'])

    def _set_warn_btn(self, warn):
        """경고 유무에 따라 버튼 모양을 바꾼다."""
        if warn is None:
            self.btn_warn.setEnabled(False)
            self.btn_warn.setText('—')
            self.btn_warn.setStyleSheet(
                f'QPushButton {{ background:{PANEL}; color:{GRAY};'
                f' border:1px solid {LINE}; border-radius:4px; }}')
            return
        self.btn_warn.setEnabled(True)
        if warn:
            # STOP 급이 하나라도 있으면 빨강, 아니면 주황
            stop = any((warn_help(w) or ('',))[0] == SEV_STOP for w in warn)
            c = RED if stop else ORANGE
            self.btn_warn.setText(f'⚠ 경고 {len(warn)}건 — 눌러서 확인')
        else:
            c = GRAY
            self.btn_warn.setText('ⓘ 경로 상세')
        self.btn_warn.setStyleSheet(
            f'QPushButton {{ background:{PANEL}; color:{c};'
            f' border:1px solid {c}; border-radius:4px; }}'
            f'QPushButton:hover {{ background:{LINE}; }}')

    def _on_show_detail(self):
        name = self.cmb_route.currentText()
        if not name:
            return
        RouteDetailDialog(self, name, self._meta,
                          os.path.join(self.route_dir, f'{name}.csv')).exec_()

    def _on_load(self):
        name = self.cmb_route.currentText()
        if name:
            self.pub_route.publish(String(data=name))
            self._loaded_route = name
            rospy.loginfo('[panel] 경로 로드 요청: %s', name)
            self._show_manage_info(self.cmb_manage.currentText())

    def _on_delete(self):
        """삭제는 되돌릴 수 없으므로 UI 인터락 외에 여기서도 다시 검사한다."""
        name = self.cmb_manage.currentText()
        if not name:
            return
        if self.recording:
            self._show_fix_result('녹화 중에는 삭제할 수 없습니다', ORANGE)
            return
        if self.state in DRIVING_STATES:
            self._show_fix_result(
                f'자율주행 중({self.state})에는 삭제할 수 없습니다', RED)
            return
        if name == self._loaded_route:
            self._show_fix_result(
                f'{name} 은 지금 로드된 경로입니다 — 다른 경로를 로드한 뒤 삭제하세요',
                ORANGE)
            return

        dlg = RouteDeleteDialog(self, name, self.route_dir)
        if dlg.exec_() != QDialog.Accepted:
            return
        if dlg.failed:
            self._show_fix_result('삭제 실패: ' + ' / '.join(dlg.failed), RED)
        else:
            self._show_fix_result(
                f'✔ 삭제 완료: {name} ({len(dlg.removed)}개 파일)', GREEN)
        self.refresh_routes()

    def _on_rebuild(self):
        name = self.cmb_manage.currentText()
        if not name:
            self._show_fix_result('대상 경로를 먼저 선택하세요', ORANGE)
            return
        mode = self.cmb_mode.currentText()
        rospy.set_param('/waypoint_recorder_node/postprocess_mode', mode)

        # 응답 대기 시작. recorder 가 msg_seq 를 올려 보내면 완료로 판정한다.
        self._fix_pending = (name, rospy.Time.now())
        self._show_fix_result(f'보정 중…  {name} ({mode})', BLUE)
        self._rec_cmd(f'rebuild:{name}')       # 명령 이름은 프로토콜 그대로
        self._update_interlocks()              # 버튼 즉시 잠금

    def _show_fix_result(self, text, color):
        self.lbl_fix_result.setText(text)
        self.lbl_fix_result.setStyleSheet(
            f'color:{color}; background:{PANEL}; border:1px solid {color};'
            f' border-radius:5px; padding:6px;')
        self.lbl_fix_result.show()

    def _check_fix_timeout(self):
        """recorder 가 죽었거나 명령을 못 받았을 때 무한 '보정 중…' 방지."""
        if not self._fix_pending:
            return
        name, t0 = self._fix_pending
        if (rospy.Time.now() - t0).to_sec() > 5.0:
            self._fix_pending = None
            self._show_fix_result(
                f'응답 없음 — recorder 노드를 확인하세요 ({name})', RED)

    # ══ 명령 ═════════════════════════════════════════════════════════
    def _enable(self, on):
        self.pub_enable.publish(Bool(data=bool(on)))
        rospy.loginfo('[panel] 자율주행 %s', 'ON' if on else 'OFF')

    def _on_tod_btn(self):
        """상태에 따라 [ToD 요청] 또는 [인계 취소] 로 동작한다.

        ★ 재클릭을 취소로 삼지 않고 라벨을 바꾸는 이유 — 급한 상황에서 두 번
          누른 사람이 자율주행을 되살리게 되면 의도와 정반대다. 라벨이 바뀌면
          두 번째 클릭이 무엇인지 눈에 보인다."""
        if self.state == 'HANDOVER':
            self._on_cancel_btn()
            return
        self._request_tod()

    def _on_cancel_btn(self):
        """인계 취소. 가능 여부는 follower 가 판단하므로 여기서는 요청만 한다.

        ★ _handover_pending 을 반드시 내린다. 취소하면 상태가 TRACKING 이
          되는데 이 플래그가 남아 있으면 5초 뒤 폴백이 enable=false 를 쏜다 —
          취소했는데 주행 중 제어권이 넘어가고 제동 없이 손을 놓게 된다.
          고치려던 것보다 나쁜 결과다."""
        self._handover_pending = False
        self.pub_cancel.publish(Bool(data=True))
        rospy.logwarn('[panel] ◆ 인계 취소 요청 (상태 %s)', self.state)

    def _request_tod(self):
        """ToD 요청 — follower 가 제동으로 세운 뒤 제어권을 넘긴다.

        ★ 여기서 enable=false 를 직접 쏘지 않는다. 예전에는 그렇게 했는데,
          그러면 제동 없이 손을 놓게 되고(차가 굴러간다) 뒤이은 정리 명령이
          mode_manager 에서 버려진다. 게다가 kona_control_probe 는 명령
          워치독이 없어 마지막 주행 명령을 계속 재전송한다. 그래서 인계
          시퀀스 전체를 follower 에 맡긴다 (follower 의 HANDOVER 참조).

        ★ 창은 지금 띄운다. 제어권이 실제로 넘어오기까지 몇 초가 걸리므로
          조작자가 미리 화면을 잡고 가속을 넣을 수 있어야 한다 — 그 가속이
          바로 인계 조건이다."""
        self.pub_handover.publish(Bool(data=True))
        if self.auth_mode != 'AUTONOMOUS':
            # 제어권이 이미 TOD 에 있다 — 넘길 것이 없다. 폴백을 무장하면
            # 5초 뒤 "follower 무응답" 오탐이 뜬다. follower 가 미체결
            # 상태에서 즉시 인계하는 경로는 상태 전이도 모드 전환도 일으키지
            # 않아 폴백을 해제할 신호가 없기 때문이다.
            rospy.loginfo('[panel] ToD 요청 — 제어권이 이미 TOD 에 있다 '
                          '(상태 %s). 세션을 올리고 조작 화면을 앞으로 부른다',
                          self.state)
            self.pub_session.publish(String(data='START'))
            self.pub_focus.publish(String(data='ToD 요청 (차량 패널)'))
            return
        self._handover_pending = True
        rospy.logwarn('[panel] ◆ ToD 요청 — 제동 후 인계 (상태 %s)',
                      self.state)
        QTimer.singleShot(int(self.handover_fallback_s * 1000),
                          self._handover_fallback)
        # 창과 세션을 지금 올린다. 인계 조건이 "조작자의 가속 명령" 이므로,
        # 조작자가 미리 화면과 세션을 잡고 있어야 인계가 성립한다.
        self.pub_session.publish(String(data='START'))
        self.pub_focus.publish(String(data='ToD 요청 (차량 패널)'))

    def _handover_fallback(self):
        """follower 가 인계 요청에 응답하지 않을 때의 마지막 수단.

        ★ 왜 필요한가 — 순차 인계는 follower 가 살아 있어야 성립한다. 노드가
          죽었거나 멈춰 있으면 handover_request 는 아무 데도 가지 않고
          조작자는 제어권을 영영 받지 못한다. 예전 방식(패널이 직접
          enable=false)에는 없던 구멍이라 폴백을 반드시 둬야 한다.

        follower 가 HANDOVER 로 들어갔다면 살아 있다는 뜻이므로 기다린다 —
        그쪽은 자체 handover_timeout_s 로 종단까지 책임진다."""
        if not self._handover_pending:
            return                      # 이미 인계가 끝났다 (_on_state)
        if self.state == 'HANDOVER':
            return                      # follower 가 정상 진행 중
        if self.auth_mode != 'AUTONOMOUS':
            # 누른 뒤 5초 사이에 인계가 끝났다. 오탐을 내지 않는다.
            self._handover_pending = False
            return

        # 여기까지 왔다 = 요청을 보냈는데 HANDOVER 로도 못 들어갔고 인계 완료
        # 신호(IDLE/PARKED 전이)도 못 받았다. 상태가 무엇이든 조건 없이 넘긴다.
        # ★ 상태로 조건을 걸면 안 된다. follower 가 죽은 채 마지막 상태가
        #   IDLE 로 남아 있으면(그때가 바로 폴백이 필요한 상황이다) 조건에
        #   걸려 아무 일도 하지 않고, 조작자는 제어권을 받지 못한다.
        #   이미 TOD 모드라면 enable=false 는 무해한 중복이다.
        self._handover_pending = False
        rospy.logerr('[panel] ★ ToD 요청 무응답 %.0fs (상태 %s) — follower 가 '
                     '응답하지 않는다. 제동 없이 즉시 제어권을 넘긴다',
                     self.handover_fallback_s, self.state)
        self._enable(False)

    def _on_auto_btn(self):
        """같은 버튼이 상태에 따라 실행/정지로 동작한다."""
        if self.state in DRIVING_STATES:
            self.pub_stop.publish(Bool(data=True))
            rospy.logwarn('[panel] ■ 정지 요청 (%s)', self.state)
        else:
            self._enable(True)

    def _sync_tod_btn(self):
        """HANDOVER 중에는 같은 버튼이 [인계 취소] 로 바뀐다.

        활성 여부는 follower 가 알려준 cancelable 을 받아쓴다 — 정차 후에는
        취소가 거부되므로 눌러도 아무 일이 없다. 눌리는데 반응이 없는 상태를
        만들지 않으려면 버튼을 잠그고 사유를 툴팁에 적어야 한다."""
        if self.state == 'HANDOVER':
            self.btn_tod.setText('인계 취소')
            self.btn_tod.setEnabled(self.cancelable)
            self.btn_tod.setToolTip(
                '감속을 멈추고 자율주행을 이어갑니다'
                if self.cancelable else
                '정차 완료 — 취소 불가. 자율로 돌아가려면 [정지] 후 다시 실행하세요')
            return
        self.btn_tod.setText('ToD 요청')
        self.btn_tod.setEnabled(True)
        self.btn_tod.setToolTip(
            '제동으로 세운 뒤 운전자에게 넘깁니다. 정차 후 TOD 가속 명령이 '
            '오면 그때 제어권이 넘어갑니다.\n'
            '즉시 손을 떼야 하는 긴급 상황에는 [정지]를 쓰세요.')

    def _sync_auto_btn(self, driving):
        if driving:
            self.btn_auto.setText('■ 정지')
            self.btn_auto.setStyleSheet(self._btn_style(RED))
            self.btn_auto.setToolTip('감속해서 차를 세우고 자율주행을 해제합니다')
        else:
            self.btn_auto.setText('자율주행 실행')
            self.btn_auto.setStyleSheet(self._btn_style(GREEN))
            self.btn_auto.setToolTip('')

    def _rec_cmd(self, cmd):
        self.pub_rec.publish(String(data=cmd))
        rospy.loginfo('[panel] record_cmd: %s', cmd)

    def _on_rec_start(self):
        name = self.txt_name.text().strip()
        if not name:
            self.lbl_rec_msg.setText('경로 이름을 입력하세요')
            return
        self._rec_cmd(f'start:{name}')

    # ══ 슬롯 ═════════════════════════════════════════════════════════
    def _on_state(self, s):
        if self._handover_pending and s in ('IDLE', 'PARKED'):
            # follower 가 인계를 끝내고 정리까지 마쳤다.
            self._handover_pending = False
            rospy.loginfo('[panel] ToD 요청 완료 — 제어권이 TOD 로 넘어갔다')
        self.state = s
        # HANDOVER 진입·이탈 시 버튼 라벨이 곧바로 바뀌어야 한다.
        # 주기 갱신을 기다리면 눌러야 할 순간에 옛 라벨이 보인다.
        self._update_interlocks()
        self.lbl_state.setText(s)
        c = STATE_COLOR.get(s, FG)
        self.lbl_state.setStyleSheet(
            f'background:{PANEL}; border-radius:8px; color:{c};'
            f' border:2px solid {c};')

    def _on_cte(self, v):
        self.val['CTE'].setText(f'{v:+.3f} m')
        self.val['CTE'].setStyleSheet(
            f'color:{RED if abs(v) > 0.5 else (ORANGE if abs(v) > 0.2 else GREEN)};')

    def _on_estop(self, reason):
        """E-STOP 사유. 상태(E-STOP)만으로는 왜 세웠는지 알 수 없다."""
        self.estop_reason = (reason or '').strip()
        if self.estop_reason:
            rospy.logerr('[panel] ★★ E-STOP — %s', self.estop_reason)
        self._refresh_buttons()

    def _on_auth_mode(self, mode):
        """제어권 위치 갱신. 인계 완료를 여기서도 잡는다.

        follower 가 미체결 상태에서 즉시 인계하는 경로는 상태 전이를 일으키지
        않아 _on_state 로는 완료를 알 수 없다. 모드 전환은 그 경로도 덮는다."""
        self.auth_mode = (mode or '').strip()
        if self._handover_pending and self.auth_mode == 'TOD':
            self._handover_pending = False
            rospy.loginfo('[panel] ToD 요청 완료 — 제어권이 TOD 로 넘어갔다')

    def _on_tod_session(self, st):
        self.tod_session = int(st)
        # ★ link_ok 가 true 일 때만 래치를 갱신한다. 이 토픽에는 차량 자신의
        #   tod_status 도 실린다 — init_its_status_msg_data() 가 IDLE 로
        #   초기화하고 그 값이 20 Hz 로 계속 나가므로, 게이트가 없으면
        #   조작자가 한 번도 없었는데 "정상 종료" 로 판정된다.
        #   link_ok 가 true 면 그 값은 조작자가 덮어쓴 것이다.
        if self.link_ok:
            self._remote_left_cleanly = (self.tod_session == TOD_IDLE)
        self._update_interlocks()

    def _on_link_ok(self, ok):
        self.link_ok = bool(ok)
        self._update_interlocks()

    def _on_engage_ready(self, reason):
        self.engage_ready = (reason or '').strip()
        self._update_interlocks()

    def _on_cancelable(self, ok):
        self.cancelable = bool(ok)
        self._update_interlocks()

    def _on_engage_block(self, reason):
        """follower 가 engage 를 막는 사유. 빈 문자열이면 통과.

        패널이 조건을 다시 판단하지 않는다 — follower 가 판단 주체다."""
        self.engage_block = (reason or '').strip()
        self._refresh_buttons()

    def _on_progress(self, v):
        self.bar.setValue(int(max(0.0, min(1.0, v)) * 100))

    def _on_fixq(self, q):
        self.fixq_v = q
        ok = (q == self.require_fixq) or self.require_fixq == 0
        txt = FIXQ_NAME.get(q, str(q))
        for lab in (self.val['RTK'], self.rval['RTK']):
            lab.setText(f'{txt} ({q})')
            lab.setStyleSheet(f'color:{GREEN if ok else RED};')
            lab.setToolTip('' if ok else
                           f'녹화·자율주행은 RTK Fixed({self.require_fixq}) 에서만 '
                           f'가능합니다.\nDGPS/Float 는 오차가 30cm~1m 라 '
                           f'waypoint 경로로 부적합합니다.')

    def _on_pose_src(self, src):
        """pose 출처 표시. DR 이 켜져 있을 때만 이 콜백이 돈다."""
        self.pose_src = src
        self._refresh_pose_src()

    def _on_dr_status(self, elapsed, dist, jump, gate_ok):
        self.dr_elapsed, self.dr_dist = elapsed, dist
        self.dr_jump, self.dr_gate_ok = jump, bool(gate_ok)
        self._refresh_pose_src()

    def _refresh_pose_src(self):
        lab = self.val.get('위치')
        if lab is None or self.pose_src is None:
            return
        if self.pose_src == 0:
            lab.setText('RTK 실측')
            lab.setStyleSheet(f'color:{GREEN};')
        elif self.pose_src == 1:
            # 예산은 follower 가 걸지만, 남은 시간을 보여줘야 안전요원이
            # "곧 설 것인가"를 미리 안다.
            lab.setText(f'DR {self.dr_elapsed:.1f}s / {self.dr_dist:.0f}m')
            lab.setStyleSheet(f'color:{ORANGE};')
        else:
            lab.setText('신뢰불가')
            lab.setStyleSheet(f'color:{RED};')

    def _on_vehicle(self, spd, steer):
        self.speed = spd
        self.val['속도'].setText(f'{spd:.2f} m/s')
        self.val['조향'].setText(f'{steer:+.1f} °')

    def _on_path(self, n):
        self.route_loaded = n > 0

    def _on_fix(self, lat, lon):
        """새 부지 원점 채우기 전용. 표시나 판단에는 쓰지 않는다."""
        self._last_fix = (lat, lon)

    def _on_tod_cmd(self, remote_flag, accel, steer):
        now = rospy.Time.now()
        self._tod_flag = remote_flag
        self._tod_t = now
        self._tod_accel = accel
        self._tod_steer_hist.append((now, steer))
        cutoff = now - rospy.Duration(self.tod_timeout)
        while self._tod_steer_hist and self._tod_steer_hist[0][0] < cutoff:
            self._tod_steer_hist.popleft()

    def _on_mode_status(self, v):
        self._mode_status = v
        self._update_interlocks()

    @staticmethod
    def _seg(label, value, color):
        return (f'<span style="color:{GRAY}">{label}</span> '
                f'<span style="color:{color}"><b>{value}</b></span>')

    def _refresh_summary(self):
        """원격 세션 · 제어권 · 체결을 한 줄로. 인터락과 같은 데이터를 쓴다.

        판정과 표시가 같은 값을 보게 해야 "버튼은 잠겼는데 화면은 멀쩡" 이
        생기지 않는다."""
        label, color, _ = self._remote_state()
        sess = self._seg('원격', label, color)

        auto = self.auth_mode == 'AUTONOMOUS'
        ctrl = self._seg('제어권', '자율주행' if auto else 'TOD',
                         GREEN if auto else BLUE)
        # 계약: 0 미체결 / 1 체결·자율 / 2 체결·원격 → 체결은 in (1, 2)
        engaged = self._mode_status in (1, 2)
        eng = self._seg('체결', 'EPS·ACC' if engaged else '해제',
                        ORANGE if engaged else GRAY)
        self.lbl_link.setText(f'{sess} &nbsp;·&nbsp; {ctrl} &nbsp;·&nbsp; {eng}')

    def _tod_activity(self):
        """조작자 명령의 활동 상태 — (신선한가, 가속이 있는가, 조향이 움직이는가).

        ★ 신선도만으로는 조작자가 앞에 있는지 알 수 없다. InputDevice 는 조작
          여부와 무관하게 계속 발행하므로, 아무도 안 만져도 명령은 흐른다.
          값의 변화를 봐야 사람이 있는지 알 수 있다.
        """
        fresh = (self._tod_t is not None and
                 (rospy.Time.now() - self._tod_t).to_sec() <= self.tod_timeout)
        accel = abs(self._tod_accel) > self.tod_active_accel
        steers = [v for _, v in self._tod_steer_hist]
        steer = bool(steers) and (max(steers) - min(steers)) > self.tod_active_steer
        return fresh, accel, steer

    def _remote_state(self):
        """원격 상태 — (라벨, 색, 조작자가 차를 움직일 수 있는 상태인가).

        판정 재료 셋:
          · 세션 상태 (tod_status)   — link_ok 가 true 일 때만 신뢰한다
          · 가속 명령                 — 이것이 있어야 차가 움직인다
          · 조향 명령의 변화          — 사람이 앞에 있다는 증거

        ★ "제어 중" 은 차가 움직일 수 있는 상태를 뜻한다. 조향만 돌리고 있으면
          차는 안 움직이므로 "대기" 다. 안전요원이 알아야 하는 것은 "지금 차가
          움직일 수 있나" 이고, 조향 여부는 그 판단을 바꾸지 않는다.

        ★ 이 값으로 자율주행 버튼을 잠그지는 않는다 (2026-09-02 결정).
          표시와 안내에만 쓴다.
        """
        fresh, accel_active, steer_active = self._tod_activity()
        moving = bool(fresh and self._tod_flag and accel_active)
        warn = ''

        if self.link_ok:
            # 세션을 신뢰할 수 있다. 운전 선언(TELEOPERATION)은 가속이 아직
            # 없어도 "제어 중" 으로 본다 — 조작자가 그렇게 선언했으므로.
            if self.tod_session == TOD_TELEOPERATION:
                moving = True
        elif fresh:
            warn = ' ⚠'        # 명령은 오는데 세션을 모른다 (Connect 미클릭)

        if moving:
            return (f'제어 중{warn}', ORANGE, True)
        if self.link_ok or fresh:
            return (f'대기{warn}', BLUE, False)
        if self._remote_left_cleanly:
            return ('없음', GRAY, False)
        return ('끊김', RED, False)

    def _on_rec(self, js):
        try:
            d = json.loads(js)
        except ValueError:
            return
        self.recording = (d.get('state') == 'RECORDING')
        if self.recording:
            self.lbl_rec.setText(f"● REC  {d.get('elapsed',0):.0f}s")
            self.lbl_rec.setStyleSheet(
                f'background:#3a1e1e; border-radius:7px; color:{RED};'
                f' border:2px solid {RED};')
        else:
            self.lbl_rec.setText('대기')
            self.lbl_rec.setStyleSheet(
                f'background:{PANEL}; border-radius:7px; color:{GRAY};')
        self.rval['기록점'].setText(f"{d.get('n', 0)} 개")
        self.rval['거리'].setText(f"{d.get('dist', 0.0):.1f} m")
        lq = d.get('low_q', 0)
        self.rval['품질경고'].setText(f'{lq} 점')
        self.rval['품질경고'].setStyleSheet(f'color:{RED if lq else GREEN};')
        msg = d.get('msg') or ''
        seq = int(d.get('msg_seq', 0))
        if msg:
            self.lbl_rec_msg.setText(msg)

        # 새 메시지일 때만 반응한다. seq 를 쓰는 이유는 같은 경로를 연속으로
        # 보정하면 msg 문자열이 동일해서 내용 비교로는 구분할 수 없기 때문.
        if seq != self._rec_msg_seq:
            self._rec_msg_seq = seq
            if '완료' in msg:
                self.refresh_routes()
            if self._fix_pending:
                if '보정 완료' in msg:
                    self._fix_pending = None
                    ok = '경고 없음' in msg
                    self._show_fix_result(
                        '✔ ' + msg, GREEN if ok else ORANGE)
                elif '보정 실패' in msg or '불가' in msg or '없음' in msg:
                    self._fix_pending = None
                    self._show_fix_result('✖ ' + msg, RED)

        self._check_fix_timeout()

    # ══ 인터락 ═══════════════════════════════════════════════════════
    def _update_interlocks(self):
        """UI 차단은 편의일 뿐이고, 노드 쪽에도 같은 검사가 중복 구현되어 있다.

        버튼이 왜 꺼졌는지를 각 버튼 툴팁과 하단 안내에 명시한다.
        사유를 안 보여주면 "왜 안 눌리지"로 시간을 버리게 된다."""
        driving = self.state in DRIVING_STATES
        moving = self.speed > 0.3
        self._refresh_summary()
        self._sync_auto_btn(driving)
        rtk_ok = (self.require_fixq == 0) or (self.fixq_v == self.require_fixq)
        rtk_txt = (f'RTK Fixed 아님 (현재 {self.fixq_v}='
                   f'{FIXQ_NAME.get(self.fixq_v, "?")})')

        def gate(btn, reasons):
            """reasons 가 비어 있으면 활성. 아니면 비활성 + 사유 툴팁."""
            btn.setEnabled(not reasons)
            btn.setToolTip(' / '.join(reasons) if reasons else '')
            return reasons

        # 자율주행 실행 / 정지.
        # 주행 중에는 이 버튼이 정지 버튼이므로 어떤 이유로도 잠그지 않는다 —
        # 세울 수단을 UI 가 막아버리면 안 된다.
        if driving:
            r_auto = []
            self.btn_auto.setEnabled(True)
            self.btn_auto.setToolTip('감속해서 차를 세우고 자율주행을 해제합니다')
        else:
            r_auto = []
            if self.recording:        r_auto.append('녹화 중')
            if not self.route_loaded: r_auto.append('경로 미로드')
            if not rtk_ok:            r_auto.append(rtk_txt)
            # ★ 조작자가 차를 잡고 있어도 잠그지 않는다 (2026-09-02 결정).
            #   차량 측에서 조건만 맞으면 즉시 자율주행으로 복귀할 수 있어야
            #   한다는 요구다. 위험이 제한적인 근거 — engage 게이트가 이미
            #   정차(engage_max_speed_mps)를 요구하므로 조작자가 주행 중인
            #   차를 뺏기지는 않는다. 정차 상태에서 되찾는 것은 의도된 권한이다.
            #   대신 요약 줄에 "원격 제어 중" 이 뜨고, 아래에서 버튼 툴팁에도
            #   같은 사실을 적어 조작자가 있다는 것을 숨기지 않는다.
            # follower 가 막고 있으면 그 사유를 그대로 보여준다. 눌러도
            # 아무 일이 안 일어나는 것보다 왜 안 되는지 보이는 게 낫다.
            #
            # ★ engage_block 이 아니라 engage_ready 를 본다. engage_block 은
            #   자율주행을 켠 뒤에만 사유를 싣기 때문에(안 켠 상태의
            #   'enable=false' 는 사유가 아니라 정상) 켜기 전에는 항상 빈
            #   문자열이고, 그래서 이 검사가 한 번도 성립하지 않았다.
            #   방향이 180° 틀어져 있어도 버튼이 눌렸다.
            if self.engage_ready:     r_auto.append(self.engage_ready)
            gate(self.btn_auto, r_auto)
            # 잠그지는 않지만 조작자가 잡고 있다는 사실은 알린다.
            if not r_auto:
                label, _, moving = self._remote_state()
                fresh, accel_active, steer_active = self._tod_activity()
                if moving:
                    self.btn_auto.setToolTip(
                        f'조작자가 차량을 움직일 수 있는 상태입니다 (원격 {label}). '
                        '누르면 제어권을 자율주행으로 가져옵니다')
                elif fresh and steer_active:
                    # 차는 안 움직이지만 사람이 앞에 있다 — 알려두는 게 낫다
                    self.btn_auto.setToolTip(
                        '조작자가 조향만 조작 중입니다 (가속 없음). '
                        '누르면 제어권을 자율주행으로 가져옵니다')
        self._sync_tod_btn()

        # 경로 로드/교체
        r_load = []
        if driving:                   r_load.append(f'자율주행 중({self.state})')
        if moving:                    r_load.append(f'주행 중 {self.speed:.1f} m/s')
        if self.recording:            r_load.append('녹화 중')
        gate(self.btn_load, r_load)
        self.cmb_route.setEnabled(not r_load)

        # 녹화 시작
        r_rec = []
        if self.recording:            r_rec.append('이미 녹화 중')
        if driving:                   r_rec.append(f'자율주행 중({self.state})')
        if not rtk_ok:                r_rec.append(rtk_txt)
        gate(self.btn_rec_start, r_rec)

        self.btn_rec_stop.setEnabled(self.recording)
        self.btn_rec_cancel.setEnabled(self.recording)
        # 보정 대기 중에도 잠근다 — 연타로 같은 명령이 중복 발행되면
        # 완료 판정이 꼬인다.
        self._check_fix_timeout()
        gate(self.btn_rebuild,
             (['녹화 중'] if self.recording else [])
             + ([f'자율주행 중({self.state})'] if driving else [])
             + (['보정 진행 중'] if self._fix_pending else []))

        # 새 부지 등록 — 파일·디렉터리를 만드는 동작이라 주행·녹화 중에는 막는다.
        # (부지 콤보 자체는 미리보기일 뿐이라 잠그지 않는다.)
        gate(self.btn_new_site,
             (['녹화 중'] if self.recording else [])
             + ([f'자율주행 중({self.state})'] if driving else []))

        sel = self.cmb_manage.currentText()
        gate(self.btn_delete,
             (['녹화 중'] if self.recording else [])
             + ([f'자율주행 중({self.state})'] if driving else [])
             + (['대상 경로 없음'] if not sel else [])
             + (['현재 로드된 경로'] if sel and sel == self._loaded_route else []))

        # 하단 안내 — 지금 무엇이 막혀 있는지 전부 보여준다
        if self.recording:
            self.lbl_hint.setText('녹화 중 — 자율주행·경로교체 불가')
            self.lbl_hint.setStyleSheet(f'color:{ORANGE};')
        elif driving:
            self.lbl_hint.setText(f'자율주행 중({self.state}) — 경로교체·녹화 불가')
            self.lbl_hint.setStyleSheet(f'color:{GREEN};')
        elif r_auto or r_rec:
            blocked = []
            if r_auto:
                blocked.append('자율주행: ' + ', '.join(r_auto))
            if r_rec:
                blocked.append('녹화: ' + ', '.join(r_rec))
            self.lbl_hint.setText('  |  '.join(blocked))
            self.lbl_hint.setStyleSheet(f'color:{RED if not rtk_ok else GRAY};')
        else:
            self.lbl_hint.setText('준비 완료')
            self.lbl_hint.setStyleSheet(f'color:{GREEN};')

    def closeEvent(self, ev):
        """창을 닫을 때 ROS 구독을 먼저 내린다.

        그냥 닫으면 Qt 객체가 파괴된 뒤에도 rospy 콜백이 계속 들어와
        'wrapped C/C++ object of type RosBridge has been deleted' 를 쏟아낸다."""
        try:
            for s in self._subs:
                s.unregister()
        except Exception:               # noqa: BLE001
            pass
        rospy.signal_shutdown('panel closed')
        ev.accept()

    def run(self):
        self.show()
        sys.exit(self._app.exec_())


if __name__ == '__main__':
    try:
        WaypointPanel().run()
    except rospy.ROSInterruptException:
        pass
