#!/usr/bin/env python3
"""
control_panel_node — 자율주행 컨트롤 패널 (PyQt5 독립 창)

구독:
  /autonomous/status      (std_msgs/String)    — 현재 모드
  probe_vehicle_data      (tod_msgs/ProbeVehicleData) — 속도/조향
  /autonomous/pose        (PoseStamped)        — 차량 위치
  /autonomous/planned_path (nav_msgs/Path)     — 계획 경로
발행:
  /autonomous/enable      (std_msgs/Bool)      — 모드 전환
  /move_base_simple/goal  (PoseStamped)        — 목적지 취소용
"""

import sys
import math
import threading

import rospy
from std_msgs.msg import Bool, String
from geometry_msgs.msg import PoseStamped
from nav_msgs.msg import Path
from tod_msgs.msg import ProbeVehicleData  # 속도/조향 데이터

from PyQt5.QtWidgets import (
    QApplication, QWidget, QVBoxLayout, QHBoxLayout,
    QPushButton, QLabel, QFrame, QSizePolicy, QGroupBox
)
from PyQt5.QtCore import Qt, QTimer, pyqtSignal, QObject
from PyQt5.QtGui import QFont, QColor, QPalette


# ── ROS → Qt 신호 브리지 ─────────────────────────────────────────────
class RosBridge(QObject):
    status_changed  = pyqtSignal(str)
    speed_changed   = pyqtSignal(float, float)   # speed_mps, steer_deg
    pose_changed    = pyqtSignal(float, float)   # x, y
    path_changed    = pyqtSignal(int)            # waypoint count


class ControlPanelNode(QWidget):
    def __init__(self):
        self._app = QApplication(sys.argv)
        super().__init__()

        rospy.init_node('control_panel_node', anonymous=False)

        self._bridge = RosBridge()
        self._lock   = threading.Lock()
        self._mode   = 'TOD'
        self._speed  = 0.0
        self._steer  = 0.0
        self._pos    = (0.0, 0.0)
        self._wp_cnt = 0

        # publishers
        self._pub_enable = rospy.Publisher('/autonomous/enable',      Bool, queue_size=1)
        self._pub_cancel = rospy.Publisher('/autonomous/cancel_goal', Bool, queue_size=1)

        # subscribers
        rospy.Subscriber('/autonomous/status',   String,           self._status_cb)
        rospy.Subscriber('probe_vehicle_data',   ProbeVehicleData, self._pvd_cb)
        rospy.Subscriber('/autonomous/pose',      PoseStamped,      self._pose_cb)
        rospy.Subscriber('/autonomous/planned_path', Path,          self._path_cb)

        self._build_ui()

        # ROS 신호 → Qt UI 업데이트
        self._bridge.status_changed.connect(self._update_mode_ui)
        self._bridge.speed_changed.connect(self._update_speed_ui)
        self._bridge.pose_changed.connect(self._update_pose_ui)
        self._bridge.path_changed.connect(self._update_path_ui)

        # ROS spin을 별도 스레드에서 실행
        self._ros_thread = threading.Thread(target=rospy.spin, daemon=True)
        self._ros_thread.start()

    # ------------------------------------------------------------------
    # ROS callbacks
    # ------------------------------------------------------------------
    def _status_cb(self, msg: String):
        self._bridge.status_changed.emit(msg.data)

    def _pvd_cb(self, msg: ProbeVehicleData):
        spd = msg.velocity / 3.6
        steer = getattr(msg, 'steer_wheel_angle', 0.0)
        self._bridge.speed_changed.emit(spd, float(steer))

    def _pose_cb(self, msg: PoseStamped):
        x = msg.pose.position.x
        y = msg.pose.position.y
        self._bridge.pose_changed.emit(x, y)

    def _path_cb(self, msg: Path):
        self._bridge.path_changed.emit(len(msg.poses))

    # ------------------------------------------------------------------
    # UI 구성
    # ------------------------------------------------------------------
    def _build_ui(self):
        self.setWindowTitle('Autonomous Control Panel')
        self.setFixedSize(360, 480)
        self.setStyleSheet('background-color: #1e1e2e; color: #cdd6f4;')

        root = QVBoxLayout(self)
        root.setSpacing(10)
        root.setContentsMargins(14, 14, 14, 14)

        # ── 모드 상태 표시 ────────────────────────────────────────────
        self._mode_label = QLabel('TOD')
        self._mode_label.setAlignment(Qt.AlignCenter)
        self._mode_label.setFont(QFont('monospace', 28, QFont.Bold))
        self._mode_label.setFixedHeight(70)
        self._mode_label.setStyleSheet(
            'background-color: #313244; border-radius: 8px;'
            'color: #89b4fa;'
        )
        root.addWidget(self._mode_label)

        # ── 경로 준비 상태 표시 ──────────────────────────────────────
        self._ready_label = QLabel('[대기] RViz에서 목적지를 설정하세요')
        self._ready_label.setAlignment(Qt.AlignCenter)
        self._ready_label.setFont(QFont('monospace', 10))
        self._ready_label.setFixedHeight(28)
        self._ready_label.setStyleSheet(
            'background-color: #2a2a3e; border-radius: 5px;'
            'color: #6c7086;'
        )
        root.addWidget(self._ready_label)

        # ── 모드 전환 버튼 ────────────────────────────────────────────
        btn_row = QHBoxLayout()
        self._btn_auto = QPushButton('자율주행 ON')
        self._btn_tod  = QPushButton('TOD 복귀')
        for btn, color in [(self._btn_auto, '#a6e3a1'),
                           (self._btn_tod,  '#f38ba8')]:
            btn.setFixedHeight(52)
            btn.setFont(QFont('monospace', 13, QFont.Bold))
            btn.setStyleSheet(
                f'QPushButton {{ background-color: #313244; color: {color};'
                f'border: 2px solid {color}; border-radius: 6px; }}'
                f'QPushButton:hover {{ background-color: #45475a; }}'
                f'QPushButton:pressed {{ background-color: #585b70; }}'
            )
        self._btn_auto.clicked.connect(self._on_auto_on)
        self._btn_tod.clicked.connect(self._on_tod)
        self._btn_auto.setEnabled(False)   # 경로 설정 전까지 비활성
        btn_row.addWidget(self._btn_auto)
        btn_row.addWidget(self._btn_tod)
        root.addLayout(btn_row)

        # ── 목적지 취소 버튼 ──────────────────────────────────────────
        self._btn_cancel = QPushButton('목적지 취소 (루프 모드)')
        self._btn_cancel.setFixedHeight(38)
        self._btn_cancel.setFont(QFont('monospace', 11))
        self._btn_cancel.setStyleSheet(
            'QPushButton { background-color: #313244; color: #fab387;'
            'border: 1px solid #fab387; border-radius: 5px; }'
            'QPushButton:hover { background-color: #45475a; }'
        )
        self._btn_cancel.clicked.connect(self._on_cancel_goal)
        root.addWidget(self._btn_cancel)

        # ── 구분선 ────────────────────────────────────────────────────
        line = QFrame()
        line.setFrameShape(QFrame.HLine)
        line.setStyleSheet('color: #45475a;')
        root.addWidget(line)

        # ── 상태 정보 ─────────────────────────────────────────────────
        info_box = QGroupBox('차량 상태')
        info_box.setFont(QFont('monospace', 10))
        info_box.setStyleSheet(
            'QGroupBox { color: #7f849c; border: 1px solid #45475a;'
            'border-radius: 6px; margin-top: 6px; padding-top: 4px; }'
            'QGroupBox::title { subcontrol-origin: margin; left: 10px; }'
        )
        info_layout = QVBoxLayout(info_box)
        info_layout.setSpacing(6)

        self._lbl_speed = self._make_info_label('속도', '0.0 m/s')
        self._lbl_steer = self._make_info_label('조향', '0.0 °')
        self._lbl_pos   = self._make_info_label('위치', 'GPS 대기')
        self._lbl_path  = self._make_info_label('계획 경로', '없음 (루프)')

        for w in [self._lbl_speed, self._lbl_steer,
                  self._lbl_pos, self._lbl_path]:
            info_layout.addWidget(w)

        root.addWidget(info_box)

        # ── 하단 안내 ─────────────────────────────────────────────────
        hint = QLabel('목적지 설정: RViz → 2D Nav Goal')
        hint.setAlignment(Qt.AlignCenter)
        hint.setFont(QFont('monospace', 9))
        hint.setStyleSheet('color: #585b70;')
        root.addWidget(hint)

        root.addStretch()

    def _make_info_label(self, key: str, val: str) -> QWidget:
        row = QWidget()
        hl  = QHBoxLayout(row)
        hl.setContentsMargins(4, 0, 4, 0)
        k = QLabel(f'{key}:')
        k.setFont(QFont('monospace', 10))
        k.setStyleSheet('color: #7f849c;')
        k.setFixedWidth(80)
        v = QLabel(val)
        v.setFont(QFont('monospace', 11, QFont.Bold))
        v.setStyleSheet('color: #cdd6f4;')
        v.setObjectName(f'val_{key}')
        hl.addWidget(k)
        hl.addWidget(v)
        hl.addStretch()
        row._val_label = v
        return row

    # ------------------------------------------------------------------
    # Qt 슬롯 — UI 업데이트
    # ------------------------------------------------------------------
    def _update_mode_ui(self, mode: str):
        self._mode = mode
        self._mode_label.setText(mode)
        if mode == 'AUTONOMOUS':
            self._mode_label.setStyleSheet(
                'background-color: #1e3a2e; border-radius: 8px;'
                'color: #a6e3a1; border: 2px solid #a6e3a1;'
            )
        else:
            self._mode_label.setStyleSheet(
                'background-color: #313244; border-radius: 8px;'
                'color: #89b4fa;'
            )

    def _update_speed_ui(self, spd: float, steer: float):
        self._lbl_speed._val_label.setText(f'{spd:.1f} m/s')
        self._lbl_steer._val_label.setText(f'{steer:+.1f} °')

    def _update_pose_ui(self, x: float, y: float):
        self._lbl_pos._val_label.setText(f'({x:.1f}, {y:.1f}) m')

    def _update_path_ui(self, cnt: int):
        if cnt > 0:
            self._lbl_path._val_label.setText(f'{cnt} waypoints')
            self._lbl_path._val_label.setStyleSheet('color: #89b4fa;')
            self._btn_auto.setEnabled(True)
            self._ready_label.setText('[준비] 경로 설정 완료 — 자율주행 시작 가능')
            self._ready_label.setStyleSheet(
                'background-color: #1e3a2e; border-radius: 5px;'
                'color: #a6e3a1;'
            )
        else:
            self._lbl_path._val_label.setText('없음 (루프)')
            self._lbl_path._val_label.setStyleSheet('color: #7f849c;')
            self._btn_auto.setEnabled(False)
            self._ready_label.setText('[대기] RViz에서 목적지를 설정하세요')
            self._ready_label.setStyleSheet(
                'background-color: #2a2a3e; border-radius: 5px;'
                'color: #6c7086;'
            )

    # ------------------------------------------------------------------
    # 버튼 핸들러
    # ------------------------------------------------------------------
    def _on_auto_on(self):
        if self._wp_cnt == 0:
            rospy.logwarn('[control_panel] 경로 미설정 — 자율주행 불가')
            return
        self._pub_enable.publish(Bool(data=True))
        rospy.loginfo('[control_panel] 자율주행 모드 ON')

    def _on_tod(self):
        self._pub_enable.publish(Bool(data=False))
        rospy.loginfo('[control_panel] TOD 모드 복귀')

    def _on_cancel_goal(self):
        self._pub_cancel.publish(Bool(data=True))
        rospy.loginfo('[control_panel] 목적지 취소')

    # ------------------------------------------------------------------
    def run(self):
        self.show()
        sys.exit(self._app.exec_())


if __name__ == '__main__':
    try:
        node = ControlPanelNode()
        node.run()
    except rospy.ROSInterruptException:
        pass
