#!/usr/bin/env python3
"""nmea_fix_quality_driver — nmea_serial_driver를 대체하는 드롭인 노드.

RosNMEADriver(원본 nmea_navsat_driver)를 그대로 상속해서 기존 발행 동작
(/fix, /vel, /heading, /time_reference)은 완전히 동일하게 유지하면서,
GGA 에서 두 가지를 추가로 발행한다.

1. /fix_quality (std_msgs/UInt8)
   GGA fix quality(0=invalid,1=GPS,2=DGPS,4=RTK Fixed,5=RTK Float,6=추정,9=WAAS).
   표준 nmea_navsat_driver 는 이 값을 NavSatStatus.GBAS_FIX(=2) 로 뭉뚱그려서
   Fixed/Float 구분이 안 되는 문제를 보완하기 위한 것.

2. /fix_diag (std_msgs/Float32MultiArray)  [quality, sats, hdop, age_s, base_id]
   품질이 떨어졌을 때 **원인을 구분**하기 위한 진단값. 한 메시지에 묶어서
   내보내므로 rosbag 으로 받아도 다섯 값의 시각 정렬이 보장된다 — 따로 발행하면
   상관분석 때 재동기가 필요해진다.

     age_s > 2 s          → 보정(RTCM) 링크 단절
     hdop  > 0.8          → 차폐·위성 기하 악화
     base_id 전환          → VRS 재발급·기준국 스위칭
     전부 정상인데 열화     → 멀티패스/사이클슬립 또는 RF 체인 문제

   판별 기준의 근거는 tod_autonomous/docs/rtk_survey_2026-08-10.md.
   ★ age(GGA 14번째 필드)와 base_id(15번째)는 libnmea_navsat_driver 의 파서가 뽑지
   않으므로(parser.py parse_maps["GGA"]) 원문에서 직접 꺼낸다.
   값이 없을 때(보정 미적용/신호상실)는 둘 다 -1.0 으로 내보낸다.

3. ~rate_div (int, 기본 1)  — 발행 레이트 분주
   수신기가 20 Hz 로 내보내는 것을 ROS 발행 단계에서 1/N 로 줄인다.
   rate_div=2 → 10 Hz, 1 → 분주 없음(기존과 완전히 동일).

   ★ 이것은 시리얼 트래픽을 줄이지 않는다. 바이트는 그대로 전부 선을 건너오고
     이 노드가 읽은 뒤 버리는 것이다 (실측: 20 Hz 에서 3755 B/s = 115200 의
     32.6%, 체크섬오류 0). 포트 대역폭 가설을 검증하려면 수신기 출력 레이트
     자체를 바꿔야 하는데, 이 포트에는 ASCII 설정 채널이 열려 있지 않다
     (2026-08-19 벤더 질의 15종 전부 무응답). 즉 이 파라미터로 줄어드는 것은
     **ROS 다운스트림 부하**뿐이다.

   ★ 에폭 경계는 $GNHDT 다. 이 수신기는 HDT → RMC → GGA 순으로 내보내므로
     (2026-08-19 실측) HDT 를 경계로 잡으면 같은 UTC 의 세 문장이 통째로
     남거나 통째로 버려진다. 문장 단위로 세면 /fix 는 에폭 N, /heading 은
     에폭 N+1 이 되어 50 ms 어긋난다.

   ★ /fix_quality 와 /fix_diag 는 기본적으로 분주하지 않는다(~decimate_diag).
     전자는 자율주행 진입·중단을 가르는 안전 게이팅 신호이고, 후자는 지금
     조사 중인 RTK 열화의 진단 분해능이다. 항법 경로를 줄이려고 안전 판정과
     진단을 같이 둔화시킬 이유가 없다.
"""
import serial
import rospy
from std_msgs.msg import UInt8, Float32MultiArray, MultiArrayDimension
from libnmea_navsat_driver.driver import RosNMEADriver
from libnmea_navsat_driver.parser import parse_nmea_sentence

DIAG_LABEL = 'quality,sats,hdop,age_s,base_id'


def gga_age_baseid(nmea_string):
    """GGA 원문에서 (보정 age[s], 기준국 ID) 를 꺼낸다. 없거나 비면 -1.0.

    필드 배치: $xxGGA,utc,lat,N,lon,E,quality,sats,hdop,alt,M,geoid,M,age,baseid*cs
                 0    1   2  3  4  5    6     7    8    9 10   11  12  13    14
    """
    f = nmea_string.split('*')[0].split(',')
    age = base = -1.0
    if len(f) >= 14:
        try:
            age = float(f[13])
        except ValueError:      # 보정 미적용이면 이 필드가 비어 있다
            pass
    if len(f) >= 15:
        try:
            base = float(f[14])
        except ValueError:
            pass
    return age, base


class FixQualityNMEADriver(RosNMEADriver):
    # HDT 가 이 시간 안에 온 적이 있으면 HDT 를 에폭 경계로 신뢰한다.
    # 헤딩을 잃어 HDT 가 끊기는 구성에서도 분주가 멈추지 않게 utc 폴백을 둔다.
    HDT_TRUST_S = 0.5

    def __init__(self):
        super().__init__()
        self.fix_quality_pub = rospy.Publisher('fix_quality', UInt8, queue_size=1)
        self.fix_diag_pub = rospy.Publisher('fix_diag', Float32MultiArray,
                                            queue_size=1)

        self.rate_div = int(rospy.get_param('~rate_div', 1))
        if self.rate_div < 1:
            rospy.logwarn(f"~rate_div={self.rate_div} 는 1 미만이라 1 로 보정한다")
            self.rate_div = 1
        self.decimate_diag = bool(rospy.get_param('~decimate_diag', False))

        self._epoch = 0
        self._keep = True
        self._last_hdt = None       # HDT 를 마지막으로 본 시각 (rospy.Time)
        self._last_utc = None       # utc 폴백용
        # 직전 에폭이 GGA 로 닫혔는가. HDT 가 한 에폭에 두 번 오면(수신기 특성 또는
        # 손상줄) 에폭 중간에 경계가 잡혀 HDT 는 남고 GGA 는 버려진다 — /fix 와
        # /heading 개수가 어긋난다(실측: 120 vs 121). GGA 를 본 뒤에만 새 에폭을
        # 열어 에폭 원자성을 보장한다.
        self._epoch_closed = True

        if self.rate_div > 1:
            rospy.loginfo(
                f"[nmea] 발행 분주 1/{self.rate_div} — 수신기 20 Hz 기준 출력 "
                f"약 {20.0 / self.rate_div:.1f} Hz. "
                f"진단 분주 {'적용' if self.decimate_diag else '미적용'}. "
                f"※ 시리얼 트래픽은 줄지 않는다 (읽고 버리는 것)")
        else:
            rospy.loginfo("[nmea] 발행 분주 없음 (~rate_div=1)")

    def _keep_epoch(self, nmea_string):
        """에폭 단위 keep/drop 판정. 에폭 경계에서만 카운터를 올린다."""
        if self.rate_div == 1:
            return True

        f = nmea_string.split('*')[0].split(',')
        tag = f[0]
        now = rospy.Time.now()
        new_epoch = False

        if tag.endswith('HDT'):
            self._last_hdt = now
            if self._epoch_closed:      # 중복 HDT 로 에폭이 쪼개지지 않게
                new_epoch = True
        elif len(f) > 1 and (tag.endswith('GGA') or tag.endswith('RMC')):
            hdt_fresh = (self._last_hdt is not None
                         and (now - self._last_hdt).to_sec() < self.HDT_TRUST_S)
            if not hdt_fresh and f[1] and f[1] != self._last_utc:
                new_epoch = True        # HDT 가 없을 때만 utc 변화를 경계로 쓴다
            self._last_utc = f[1] or self._last_utc
            if tag.endswith('GGA'):
                self._epoch_closed = True   # 이 에폭은 GGA 로 닫혔다

        if new_epoch:
            self._epoch += 1
            self._keep = (self._epoch % self.rate_div == 0)
            self._epoch_closed = False
        return self._keep

    def add_sentence(self, nmea_string, frame_id, timestamp=None):
        keep = self._keep_epoch(nmea_string)
        result = (super().add_sentence(nmea_string, frame_id, timestamp=timestamp)
                  if keep else False)
        if self.decimate_diag and not keep:
            return result
        try:
            parsed = parse_nmea_sentence(nmea_string)
        except ValueError:
            parsed = None
        if parsed and 'GGA' in parsed:
            gga = parsed['GGA']
            self.fix_quality_pub.publish(UInt8(data=gga['fix_type']))

            age, base_id = gga_age_baseid(nmea_string)
            msg = Float32MultiArray()
            msg.layout.dim = [MultiArrayDimension(label=DIAG_LABEL, size=5,
                                                  stride=5)]
            msg.data = [float(gga['fix_type']),
                        float(gga['num_satellites']),
                        float(gga['hdop']),
                        age,
                        base_id]
            self.fix_diag_pub.publish(msg)
        return result


def main():
    rospy.init_node('nmea_serial_driver')

    port = rospy.get_param('~port', '/dev/ttyUSB0')
    baud = rospy.get_param('~baud', 4800)
    frame_id = RosNMEADriver.get_frame_id()

    try:
        GPS = serial.Serial(port=port, baudrate=baud, timeout=2)
        try:
            driver = FixQualityNMEADriver()
            while not rospy.is_shutdown():
                data = GPS.readline().strip()
                try:
                    nmea_str = data.decode('ascii')
                    driver.add_sentence(nmea_str, frame_id)
                except UnicodeError as e:
                    rospy.logwarn(f"디코딩 실패, 스킵: {data}")
                except ValueError as e:
                    rospy.logwarn(f"NMEA 파싱 실패: {e}")
        except (rospy.ROSInterruptException, serial.serialutil.SerialException):
            GPS.close()
    except serial.SerialException as ex:
        rospy.logfatal(f"시리얼 포트 열기 실패: {ex}")


if __name__ == '__main__':
    main()
