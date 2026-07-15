#!/usr/bin/env python3
"""
mode_manager_node — TOD ↔ 자율주행 ControlCmd 중재

/autonomous/enable (std_msgs/Bool)  True = 자율주행 모드
/Vehicle/Control/control_cmd_data   TOD 명령 (네트워크 수신)
/autonomous/control_cmd             자율주행 명령 (path_tracker)
→ /Vehicle/Control/control_cmd_final  → kona_control_probe

상태 토픽: /autonomous/status (std_msgs/String)
"""

import rospy
from std_msgs.msg import Bool, String
from tod_msgs.msg import ControlCmd


class ModeManagerNode:
    def __init__(self):
        rospy.init_node("mode_manager_node")

        tod_cmd_topic  = rospy.get_param("~tod_cmd_topic",  "/Vehicle/Control/control_cmd_data")
        auto_cmd_topic = rospy.get_param("~auto_cmd_topic", "/autonomous/control_cmd")
        out_cmd_topic  = rospy.get_param("~out_cmd_topic",  "/Vehicle/Control/control_cmd_final")
        enable_topic   = rospy.get_param("~enable_topic",   "/autonomous/enable")

        self._auto_mode   = False
        self._latest_auto = None
        self._latest_tod  = None

        self._pub_cmd    = rospy.Publisher(out_cmd_topic,      ControlCmd, queue_size=1)
        self._pub_status = rospy.Publisher("/autonomous/status", String,   queue_size=1, latch=True)

        rospy.Subscriber(tod_cmd_topic,  ControlCmd, self._tod_cb)
        rospy.Subscriber(auto_cmd_topic, ControlCmd, self._auto_cb)
        rospy.Subscriber(enable_topic,   Bool,       self._enable_cb)

        rospy.loginfo(f"[mode_manager] TOD={tod_cmd_topic}")
        rospy.loginfo(f"[mode_manager] AUTO={auto_cmd_topic}")
        rospy.loginfo(f"[mode_manager] OUT={out_cmd_topic}")
        rospy.loginfo("[mode_manager] 초기 모드: TOD (원격운전)")
        self._pub_status.publish(String(data="TOD"))

    # ------------------------------------------------------------------
    def _enable_cb(self, msg: Bool):
        prev = self._auto_mode
        self._auto_mode = msg.data
        if self._auto_mode != prev:
            mode_str = "AUTONOMOUS" if self._auto_mode else "TOD"
            rospy.loginfo(f"[mode_manager] 모드 전환 → {mode_str}")
            self._pub_status.publish(String(data=mode_str))

    def _tod_cb(self, msg: ControlCmd):
        self._latest_tod = msg
        if not self._auto_mode:
            self._pub_cmd.publish(msg)

    def _auto_cb(self, msg: ControlCmd):
        self._latest_auto = msg
        if self._auto_mode:
            self._pub_cmd.publish(msg)


if __name__ == "__main__":
    try:
        ModeManagerNode()
        rospy.spin()
    except rospy.ROSInterruptException:
        pass
