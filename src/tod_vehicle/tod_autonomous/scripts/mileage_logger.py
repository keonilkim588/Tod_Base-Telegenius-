#!/usr/bin/env python3
"""
mileage_logger — 제어권별 주행 마일리지 기록 (TOD / 자율주행 / 매뉴얼)

구독
  ~wheel_topic  (kona_driver_msgs/WheelSpeedReport)  후륜 속도 [km/h]  ← 거리 산출원
  ~pvd_topic    (tod_msgs/ProbeVehicleData)          vehicle_mode_status ← 구간 분류

발행
  ~mileage      (std_msgs/Float64MultiArray)  1 Hz
                [tod_m, manual_m, auto_m, unknown_m,
                 session_total_m, lifetime_total_m,
                 tod_s, manual_s, auto_s, unknown_s]

저장물
  ~totals_path   JSON  영구 누적 (재기동해도 이어짐).  원자적 쓰기(tmp+rename)
  ~session_path  CSV   이번 세션의 구간별 기록 (제어권이 바뀔 때마다 한 줄)

────────────────────────────────────────────────────────────────────────────
거리 산출

  v = 0.5 * (wheel_spd_rl + wheel_spd_rr) / 3.6      [m/s]
  d = v * dt * k_wheel

  localization_node 의 DeadReckoner 와 동일한 식이다
  (waypoint_lib.DeadReckoner, `d = sign · v · dt · k_wheel`).
  k_wheel 기본값은 config/waypoint.yaml 과 같은 1.0235 를 쓴다.

  ★ k_wheel 은 속도 의존적이다. 1.0235 는 0.8~1.5 m/s 대역 실측값이고
    고속에서는 과대평가된다 (scale 중앙값: 1 m/s 1.019 → 10 m/s 1.007).
    마일리지 용도로는 1% 내외 오차라 실용상 문제없지만, 정밀이 필요하면
    ~k_wheel 을 주행 속도대에 맞춰 넣을 것.

  ★ 휠 속도는 부호가 없다. 후진도 양수 거리로 누적된다 (주행거리계와 동일).

★ 데드밴드가 반드시 필요하다
  정차 중에도 wheel_spd_rl 이 0.0625 km/h 로 찍힌다 (2026-09-17 실측).
  그대로 적분하면 세워만 둬도 시간당 약 31 m 가 쌓인다.
  ~deadband_mps 이하는 0 으로 본다 (기본 0.3 m/s ≈ 1.1 km/h).

구간 분류 — ProbeVehicleData.vehicle_mode_status
  0 = 매뉴얼   (미체결. 안전요원이 직접 운전)
  1 = 자율주행 (autonomous_authority)
  2 = TOD      (원격운전)
  PVD 가 ~pvd_stale_sec 이상 끊기면 'unknown' 으로 따로 쌓는다.
  집계에서 unknown 이 크면 PVD 경로를 의심할 것.
"""

import json
import os
import tempfile
import threading
from collections import OrderedDict

import rospy
from std_msgs.msg import Float64MultiArray

from kona_driver_msgs.msg import WheelSpeedReport
from tod_msgs.msg import ProbeVehicleData

MODES = ("tod", "manual", "auto", "unknown")   # 출력·배열 순서
MODE_KR = {"tod": "TOD", "auto": "자율주행", "manual": "매뉴얼", "unknown": "미상"}
# vehicle_mode_status → 내부 키
MODE_MAP = {2: "tod", 1: "auto", 0: "manual"}


class MileageLogger(object):
    def __init__(self):
        ns = rospy.get_param("~vehicle_ns", "/Vehicle/kona/interface")
        self.wheel_topic = rospy.get_param("~wheel_topic", ns + "/wheel_report")
        self.pvd_topic = rospy.get_param("~pvd_topic", ns + "/probe_vehicle_data")

        self.k_wheel = float(rospy.get_param("~k_wheel", 1.0235))
        self.deadband = float(rospy.get_param("~deadband_mps", 0.3))
        self.max_dt = float(rospy.get_param("~max_dt_sec", 0.5))
        self.pvd_stale = float(rospy.get_param("~pvd_stale_sec", 2.0))
        self.save_period = float(rospy.get_param("~save_period_sec", 10.0))
        self.print_period = float(rospy.get_param("~print_period_sec", 60.0))

        home = os.path.expanduser("~")
        self.totals_path = os.path.expanduser(
            rospy.get_param("~totals_path", os.path.join(home, "tod_logs", "mileage_totals.json")))
        session_dir = os.path.expanduser(
            rospy.get_param("~session_dir", os.path.join(home, "tod_logs")))
        stamp = rospy.get_param("~session_name", "") or \
            __import__("datetime").datetime.now().strftime("%Y%m%d_%H%M%S")
        self.session_path = os.path.join(session_dir, "mileage_%s.csv" % stamp)

        # ── 상태 ──────────────────────────────────────────────────────
        self.session = OrderedDict((m, 0.0) for m in MODES)       # 거리 [m]
        self.session_t = OrderedDict((m, 0.0) for m in MODES)     # 시간 [s]
        self.lifetime = OrderedDict((m, 0.0) for m in MODES)
        self.lifetime_t = OrderedDict((m, 0.0) for m in MODES)

        # ★ rospy 는 토픽마다 별도 스레드에서 콜백을 돌린다.
        #   on_wheel(거리 적산)과 on_pvd(구간 마감)가 동시에 돌면 구간 경계에서
        #   거리가 새어 CSV 구간 합과 총계가 어긋난다 (실측 0.22 m).
        #   공유 상태 변경은 전부 이 락 안에서 한다.
        self.lock = threading.Lock()

        self.mode = "unknown"
        self.mode_since = None          # 현재 구간 시작 시각
        # 구간 거리는 누적값의 차분이 아니라 직접 적산한다.
        # 차분을 쓰면 모드 전환 경계에서 CSV 구간 합과 총계가 어긋난다
        # (휠과 PVD 가 별도 토픽이라 콜백 순서에 따라 수 cm~수십 cm 가 양쪽으로 샌다).
        self.seg_dist = 0.0
        self.last_wheel_t = None
        self.last_pvd_t = None
        self.v_mps = 0.0
        self.v_max = 0.0

        self._load_totals()
        self._open_session()

        self.pub = rospy.Publisher("~mileage", Float64MultiArray, queue_size=1)
        rospy.Subscriber(self.wheel_topic, WheelSpeedReport, self.on_wheel, queue_size=20)
        rospy.Subscriber(self.pvd_topic, ProbeVehicleData, self.on_pvd, queue_size=5)

        rospy.Timer(rospy.Duration(1.0), self.on_publish)
        rospy.Timer(rospy.Duration(self.save_period), lambda e: self._save_totals())
        rospy.Timer(rospy.Duration(self.print_period), lambda e: self._print())
        rospy.on_shutdown(self.on_shutdown)

        rospy.loginfo(
            "[mileage] 시작\n"
            "  wheel = %s\n  pvd   = %s\n"
            "  k_wheel=%.4f  데드밴드=%.2f m/s (%.1f km/h)  max_dt=%.2f s\n"
            "  누적   = %s\n  세션   = %s\n"
            "  기존 누적: TOD %.3f km / 매뉴얼 %.3f km / 자율 %.3f km",
            self.wheel_topic, self.pvd_topic,
            self.k_wheel, self.deadband, self.deadband * 3.6, self.max_dt,
            self.totals_path, self.session_path,
            self.lifetime["tod"] / 1000.0, self.lifetime["manual"] / 1000.0,
            self.lifetime["auto"] / 1000.0)

    # ── 저장/복원 ────────────────────────────────────────────────────
    def _load_totals(self):
        try:
            with open(self.totals_path) as f:
                d = json.load(f)
            for m in MODES:
                self.lifetime[m] = float(d.get("distance_m", {}).get(m, 0.0))
                self.lifetime_t[m] = float(d.get("duration_s", {}).get(m, 0.0))
        except FileNotFoundError:
            rospy.loginfo("[mileage] 누적 파일이 없어 0 에서 시작한다: %s", self.totals_path)
        except Exception as e:
            # 손상된 파일을 덮어쓰지 않도록 백업만 남기고 0 에서 간다
            rospy.logwarn("[mileage] 누적 파일을 읽지 못했다 (%s). 0 에서 시작한다.", e)
            try:
                os.rename(self.totals_path, self.totals_path + ".bad")
                rospy.logwarn("[mileage] 원본을 %s.bad 로 옮겼다", self.totals_path)
            except OSError:
                pass

    def _save_totals(self):
        """원자적 쓰기 — 전원이 끊겨도 파일이 반쯤 쓰이지 않도록 tmp+rename."""
        d = {
            "version": 1,
            "updated": rospy.get_time(),
            "updated_str": __import__("datetime").datetime.now().isoformat(timespec="seconds"),
            "distance_m": {m: round(self.lifetime[m] + self.session[m], 3) for m in MODES},
            "duration_s": {m: round(self.lifetime_t[m] + self.session_t[m], 1) for m in MODES},
            "k_wheel": self.k_wheel,
            "deadband_mps": self.deadband,
        }
        try:
            dirname = os.path.dirname(self.totals_path)
            if dirname:
                os.makedirs(dirname, exist_ok=True)
            fd, tmp = tempfile.mkstemp(dir=dirname or ".", prefix=".mileage_", suffix=".tmp")
            with os.fdopen(fd, "w") as f:
                json.dump(d, f, indent=2, ensure_ascii=False)
                f.flush()
                os.fsync(f.fileno())
            os.replace(tmp, self.totals_path)
        except Exception as e:
            rospy.logwarn_throttle(60.0, "[mileage] 누적 저장 실패: %s", e)

    def _open_session(self):
        try:
            os.makedirs(os.path.dirname(self.session_path), exist_ok=True)
            self.csv = open(self.session_path, "w")
            self.csv.write("start_iso,end_iso,mode,duration_s,distance_m,v_max_mps\n")
            self.csv.flush()
        except Exception as e:
            rospy.logwarn("[mileage] 세션 CSV 를 열지 못했다 (%s). 기록 없이 계속한다.", e)
            self.csv = None

    def _write_segment(self, mode, t0, t1, dist, vmax):
        if self.csv is None or t0 is None:
            return
        dt = __import__("datetime").datetime
        try:
            self.csv.write("%s,%s,%s,%.1f,%.2f,%.2f\n" % (
                dt.fromtimestamp(t0).isoformat(timespec="seconds"),
                dt.fromtimestamp(t1).isoformat(timespec="seconds"),
                mode, t1 - t0, dist, vmax))
            self.csv.flush()
        except Exception as e:
            rospy.logwarn_throttle(60.0, "[mileage] 세션 CSV 기록 실패: %s", e)

    # ── 콜백 ─────────────────────────────────────────────────────────
    def on_pvd(self, msg):
        now = rospy.get_time()
        self.last_pvd_t = now
        new_mode = MODE_MAP.get(int(msg.vehicle_mode_status), "unknown")
        with self.lock:
            if new_mode != self.mode:
                self._switch_mode(new_mode, now)   # 호출자가 락을 쥐고 있어야 한다

    def _switch_mode(self, new_mode, now):
        if self.mode_since is not None:
            self._write_segment(self.mode, self.mode_since, now, self.seg_dist, self.v_max)
            if self.seg_dist > 1.0:
                rospy.loginfo("[mileage] %s 구간 종료 — %.1f m / %.0f 초",
                              MODE_KR[self.mode], self.seg_dist, now - self.mode_since)
        self.mode = new_mode
        self.mode_since = now
        self.seg_dist = 0.0
        self.v_max = 0.0

    def on_wheel(self, msg):
        now = rospy.get_time()

        # PVD 가 끊기면 분류를 신뢰할 수 없다 → unknown 으로 격리
        if self.last_pvd_t is None or (now - self.last_pvd_t) > self.pvd_stale:
            with self.lock:
                if self.mode != "unknown":
                    rospy.logwarn("[mileage] PVD %.1f 초 두절 — 'unknown' 으로 분류한다",
                                  now - (self.last_pvd_t or now))
                    self._switch_mode("unknown", now)

        if self.last_wheel_t is None:
            self.last_wheel_t = now
            if self.mode_since is None:
                self.mode_since = now
            return

        dt = now - self.last_wheel_t
        self.last_wheel_t = now
        # 정지/재개, 로그 점프 등으로 dt 가 크게 벌어지면 그 구간은 버린다
        if dt <= 0.0 or dt > self.max_dt:
            return

        v = 0.5 * (float(msg.wheel_spd_rl) + float(msg.wheel_spd_rr)) / 3.6
        self.v_mps = v
        if v < self.deadband:       # ★ 정차 중 잔류값 차단
            return
        if v > self.v_max:
            self.v_max = v

        d = v * dt * self.k_wheel
        with self.lock:
            self.session[self.mode] += d
            self.session_t[self.mode] += dt
            self.seg_dist += d

    # ── 출력 ─────────────────────────────────────────────────────────
    def on_publish(self, _):
        m = Float64MultiArray()
        s_tot = sum(self.session.values())
        l_tot = sum(self.lifetime[k] + self.session[k] for k in MODES)
        m.data = [self.session[k] for k in MODES] + [s_tot, l_tot] + \
                 [self.session_t[k] for k in MODES]
        self.pub.publish(m)

    def _print(self):
        rospy.loginfo(
            "[mileage] 세션  TOD %.0f m / 매뉴얼 %.0f m / 자율 %.0f m / 미상 %.0f m  (합 %.0f m)\n"
            "          누적  TOD %.3f km / 매뉴얼 %.3f km / 자율 %.3f km  (합 %.3f km)",
            self.session["tod"], self.session["manual"], self.session["auto"],
            self.session["unknown"], sum(self.session.values()),
            (self.lifetime["tod"] + self.session["tod"]) / 1000.0,
            (self.lifetime["manual"] + self.session["manual"]) / 1000.0,
            (self.lifetime["auto"] + self.session["auto"]) / 1000.0,
            sum(self.lifetime[k] + self.session[k] for k in MODES) / 1000.0)

    def on_shutdown(self):
        now = rospy.get_time()
        with self.lock:
            if self.mode_since is not None:
                self._write_segment(self.mode, self.mode_since, now, self.seg_dist, self.v_max)
                self.mode_since = None
        self._save_totals()
        if self.csv:
            try:
                self.csv.close()
            except Exception:
                pass
        # rospy.loginfo 는 종료 중에 유실될 수 있어 stdout 으로도 찍는다
        lines = ["", "── 마일리지 요약 ──────────────────────────────",
                 "  구분        이번 세션        영구 누적"]
        for k in MODES:
            if self.session[k] == 0.0 and self.lifetime[k] == 0.0:
                continue
            lines.append("  %-9s %8.1f m   %10.3f km" % (
                MODE_KR[k], self.session[k], (self.lifetime[k] + self.session[k]) / 1000.0))
        lines.append("  %-9s %8.1f m   %10.3f km" % (
            "합계", sum(self.session.values()),
            sum(self.lifetime[k] + self.session[k] for k in MODES) / 1000.0))
        lines.append("  세션 CSV: %s" % self.session_path)
        lines.append("  누적 JSON: %s" % self.totals_path)
        lines.append("")
        print("\n".join(lines), flush=True)


def main():
    rospy.init_node("mileage_logger")
    MileageLogger()
    rospy.spin()


if __name__ == "__main__":
    try:
        main()
    except rospy.ROSInterruptException:
        pass
