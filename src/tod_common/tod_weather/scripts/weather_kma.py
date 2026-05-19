#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
KMA(기상청) 초단기실황 + 초단기예보 합성 노드 (APIHub / XML / authKey)
- 실황(getUltraSrtNcst): T1H(기온), PTY(강수형태) 수집
- 예보(getUltraSrtFcst): SKY(하늘상태) 수집 → 텍스트 보완
- DFS 격자(nx,ny), base_time 00/30 내리깎기
- 결측(-999 등) 무시 + 마지막 정상값 캐시
- requests Retry(urllib3 구/신버전 호환), HTTPS 실패 시 HTTP 1회 폴백
- 퍼블리시: /tod/weather (tod_msgs/Weather.msg)

ROS Params:
  ~auth_key        : (필수) APIHub 인증키(authKey)
  ~lat, ~lon       : 좌표(기본 판교 근처)
  ~interval_sec    : 호출 주기(기본 600)
  ~timeout_sec     : HTTP 타임아웃(기본 12.0)
  ~retries_total   : 재시도 횟수(기본 4)
  ~backoff_factor  : 백오프 계수(기본 0.6)
"""

import os, sys, time, math, datetime as dt
import requests, xml.etree.ElementTree as ET
import rospy
from tod_msgs.msg import Weather

# ----- Retry 호환 임포트 -----
from requests.adapters import HTTPAdapter
try:
    from urllib3.util import Retry  # 최신
except Exception:
    from requests.packages.urllib3.util.retry import Retry  # 구버전 vendor

try:
    from urllib.parse import unquote
except Exception:
    from urlparse import unquote


# ========== 좌표 변환 ==========
def latlon_to_grid(lat, lon):
    RE=6371.00877; GRID=5.0
    SLAT1=30.0; SLAT2=60.0; OLON=126.0; OLAT=38.0
    XO=43; YO=136
    DEGRAD=math.pi/180.0
    re = RE/GRID
    sl1=SLAT1*DEGRAD; sl2=SLAT2*DEGRAD
    ol1=OLON*DEGRAD;  ola=OLAT*DEGRAD
    sn = math.log(math.cos(sl1)/math.cos(sl2)) / \
         math.log(math.tan(math.pi*0.25+sl2*0.5)/math.tan(math.pi*0.25+sl1*0.5))
    sf = (math.tan(math.pi*0.25+sl1*0.5)**sn)*math.cos(sl1)/sn
    ro = re*sf/(math.tan(math.pi*0.25+ola*0.5)**sn)
    ra = re*sf/(math.tan(math.pi*0.25+(lat*DEGRAD)*0.5)**sn)
    theta = (lon*DEGRAD-ol1)*sn
    nx = int(math.floor(ra*math.sin(theta)+XO+0.5))
    ny = int(math.floor(ro-ra*math.cos(theta)+YO+0.5))
    return nx, ny

# ========== 시간 내리깎기 ==========
def base_dt_for_ultra(now_kst):
    base = now_kst - dt.timedelta(minutes=40)  # 안전 마진
    ymd = base.strftime("%Y%m%d")
    mm  = 0 if int(base.strftime("%M")) < 30 else 30
    return ymd, base.strftime("%H") + ("%02d" % mm)

# ========== 라벨 ==========
def sky_label(sky, pty):
    if pty == 1: return u"비"
    if pty == 2: return u"비/눈"
    if pty == 3: return u"눈"
    if pty == 4: return u"소나기"
    return {1:u"맑음", 2:u"구름조금", 3:u"구름많음", 4:u"흐림"}.get(sky, u"흐림")

# ========== XML 파서 ==========
def parse_ncst_xml(xml_text):
    """ 초단기실황: {category: obsrValue}, baseDate, baseTime """
    root = ET.fromstring(xml_text)
    rc = root.find(".//resultCode"); rm = root.find(".//resultMsg")
    if rc is not None and rc.text and rc.text != "00":
        raise RuntimeError("KMA(NCST) resultCode=%s, resultMsg=%s" % (rc.text, rm.text if rm is not None else ""))
    items = {}
    bd = bt = None
    for it in root.findall(".//item"):
        cate = it.findtext("category")
        val  = it.findtext("obsrValue")
        bd_i = it.findtext("baseDate")
        bt_i = it.findtext("baseTime")
        if bd_i: bd = bd_i
        if bt_i: bt = bt_i
        if cate: items[cate] = val
    return items, bd, bt

def parse_fcst_xml_for_sky(xml_text, now_hhmm=None):
    """ 초단기예보: SKY에 해당하는 fcstValue를 가장 근접한 시각으로 선택 """
    root = ET.fromstring(xml_text)
    rc = root.find(".//resultCode"); rm = root.find(".//resultMsg")
    if rc is not None and rc.text and rc.text != "00":
        raise RuntimeError("KMA(FCST) resultCode=%s, resultMsg=%s" % (rc.text, rm.text if rm is not None else ""))

    # SKY 항목들을 수집하고, now_hhmm(예: '1320')이 주어지면 그 이상 중 가장 가까운 fcstTime을 우선
    candidates = []
    for it in root.findall(".//item"):
        cate = it.findtext("category")
        if cate != "SKY":
            continue
        ft = it.findtext("fcstTime")  # HHMM
        fv = it.findtext("fcstValue")
        if ft and fv:
            candidates.append((ft, fv))

    if not candidates:
        return None, None, None  # SKY 없음

    # 정렬
    candidates.sort(key=lambda x: x[0])
    if now_hhmm:
        for ft, fv in candidates:
            if ft >= now_hhmm:
                return int(fv), it.findtext("baseDate"), it.findtext("baseTime")  # SKY, (무시해도 무방)
        # 없으면 마지막 것을 반환
    ft, fv = candidates[-1]
    return int(fv), None, None

# ========== 메인 ==========
def main():
    rospy.init_node("weather_kma")

    # 파라미터
    auth_key      = rospy.get_param("~auth_key", "") or rospy.get_param("~service_key", "")
    lat           = float(rospy.get_param("~lat", 37.4021))
    lon           = float(rospy.get_param("~lon",127.1082))
    interval_sec  = int(rospy.get_param("~interval_sec", 600))
    timeout_sec   = float(rospy.get_param("~timeout_sec", 12.0))
    retries_total = int(rospy.get_param("~retries_total", 4))
    backoff       = float(rospy.get_param("~backoff_factor", 0.6))

    if not auth_key:
        rospy.logerr("~auth_key (또는 ~service_key)가 필요합니다.")
        sys.exit(1)

    auth_key = unquote(auth_key)
    nx, ny = latlon_to_grid(lat, lon)

    pub = rospy.Publisher("/tod/weather", Weather, queue_size=1, latch=True)
    last_msg = None
    last_good_temp = None
    last_good_sky  = 4

    BASE_HTTPS = "https://apihub.kma.go.kr/api/typ02/openApi/VilageFcstInfoService_2.0"
    BASE_HTTP  = "http://apihub.kma.go.kr/api/typ02/openApi/VilageFcstInfoService_2.0"
    PATH_NCST  = "/getUltraSrtNcst"
    PATH_FCST  = "/getUltraSrtFcst"

    # 세션/재시도
    session = requests.Session()
    retry_kwargs = dict(
        total=retries_total, read=retries_total, connect=retries_total,
        backoff_factor=backoff, status_forcelist=(429,500,502,503,504),
        raise_on_status=False,
    )
    if "allowed_methods" in Retry.__init__.__code__.co_varnames:
        retry_kwargs["allowed_methods"] = frozenset(["GET"])
    else:
        retry_kwargs["method_whitelist"] = frozenset(["GET"])
    adapter = HTTPAdapter(max_retries=Retry(**retry_kwargs))
    session.mount("https://", adapter); session.mount("http://", adapter)

    while not rospy.is_shutdown():
        try:
            now = dt.datetime.now()  # KST 가정(UTC면 +9 보정)
            base_date, base_time = base_dt_for_ultra(now)
            hhmm_now = now.strftime("%H%M")

            # 1) 실황: T1H(기온), PTY(강수형태)
            params_ncst = {
                "pageNo":1, "numOfRows":1000, "dataType":"XML",
                "base_date":base_date, "base_time":base_time,
                "nx":nx, "ny":ny, "authKey":auth_key,
            }
            url = BASE_HTTPS + PATH_NCST
            r = session.get(url, params=params_ncst, timeout=timeout_sec)
            ok = True
            try: r.raise_for_status()
            except Exception: ok = False
            if (not ok) or (not r.text):
                url = BASE_HTTP + PATH_NCST
                r = session.get(url, params=params_ncst, timeout=timeout_sec)
                r.raise_for_status()
            items_ncst, bd_ncst, bt_ncst = parse_ncst_xml(r.text)

            t1h = items_ncst.get("T1H", None)  # 기온
            pty = items_ncst.get("PTY", None)  # 강수형태
            # 결측 처리 (-99/-999 등은 무시)
            temp_c = None
            if t1h is not None:
                try:
                    v = float(t1h)
                    if v > -90.0:  # -99/-999 거르기
                        temp_c = v
                        last_good_temp = v
                except Exception:
                    pass
            if temp_c is None and last_good_temp is not None:
                temp_c = last_good_temp

            pty_i = 0
            try:
                pty_i = int(pty) if pty is not None else 0
                if pty_i < 0: pty_i = 0
            except Exception:
                pty_i = 0

            # 2) 예보: SKY(하늘상태) 보완
            sky_i = last_good_sky
            try:
                params_fcst = {
                    "pageNo":1, "numOfRows":1000, "dataType":"XML",
                    "base_date":base_date, "base_time":base_time,
                    "nx":nx, "ny":ny, "authKey":auth_key,
                }
                url = BASE_HTTPS + PATH_FCST
                rf = session.get(url, params=params_fcst, timeout=timeout_sec)
                ok2 = True
                try: rf.raise_for_status()
                except Exception: ok2 = False
                if (not ok2) or (not rf.text):
                    url = BASE_HTTP + PATH_FCST
                    rf = session.get(url, params=params_fcst, timeout=timeout_sec)
                    rf.raise_for_status()
                sky_val, _, _ = parse_fcst_xml_for_sky(rf.text, now_hhmm=hhmm_now)
                if sky_val in (1,2,3,4):
                    sky_i = sky_val
                    last_good_sky = sky_i
            except Exception as e_fcst:
                rospy.logwarn_throttle(120, "SKY(fcst) fetch failed: %s", e_fcst)

            # 3) 메시지 조립
            label = sky_label(sky_i, pty_i)
            ttxt  = "--" if (temp_c is None) else str(int(round(temp_c)))
            msg = Weather()
            msg.obs_time = (bd_ncst or base_date) + (bt_ncst or base_time)
            msg.temp_c   = 0.0 if (temp_c is None) else float(temp_c)
            msg.sky      = int(sky_i)
            msg.pty      = int(pty_i)
            msg.text     = u"%s %s°" % (label, ttxt)

            pub.publish(msg)
            last_msg = msg
            rospy.loginfo_throttle(60, "KMA Weather OK: %s", msg.text.encode('utf-8'))

        except Exception as e:
            masked = (auth_key[:6]+"..."+auth_key[-4:]) if len(auth_key)>12 else "****"
            rospy.logwarn("KMA fetch failed: %s (key=%s base=%s%s nx=%d ny=%d)",
                          e, masked, base_date, base_time, nx, ny)
            if last_msg: pub.publish(last_msg)

        for _ in range(max(1, int(interval_sec))):
            if rospy.is_shutdown(): break
            time.sleep(1)

if __name__ == "__main__":
    main()
