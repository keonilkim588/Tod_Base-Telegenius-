;; Auto-generated. Do not edit!


(when (boundp 'nr_v2x_msgs::ModemTxStatus)
  (if (not (find-package "NR_V2X_MSGS"))
    (make-package "NR_V2X_MSGS"))
  (shadow 'ModemTxStatus (find-package "NR_V2X_MSGS")))
(unless (find-package "NR_V2X_MSGS::MODEMTXSTATUS")
  (make-package "NR_V2X_MSGS::MODEMTXSTATUS"))

(in-package "ROS")
;;//! \htmlinclude ModemTxStatus.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(intern "*DEVTYPE_OBU_MODEM*" (find-package "NR_V2X_MSGS::MODEMTXSTATUS"))
(shadow '*DEVTYPE_OBU_MODEM* (find-package "NR_V2X_MSGS::MODEMTXSTATUS"))
(defconstant nr_v2x_msgs::ModemTxStatus::*DEVTYPE_OBU_MODEM* 10)
(intern "*DEVTYPE_OBU*" (find-package "NR_V2X_MSGS::MODEMTXSTATUS"))
(shadow '*DEVTYPE_OBU* (find-package "NR_V2X_MSGS::MODEMTXSTATUS"))
(defconstant nr_v2x_msgs::ModemTxStatus::*DEVTYPE_OBU* 11)
(intern "*DEVTYPE_RSU_MODEM*" (find-package "NR_V2X_MSGS::MODEMTXSTATUS"))
(shadow '*DEVTYPE_RSU_MODEM* (find-package "NR_V2X_MSGS::MODEMTXSTATUS"))
(defconstant nr_v2x_msgs::ModemTxStatus::*DEVTYPE_RSU_MODEM* 20)
(intern "*DEVTYPE_RSU*" (find-package "NR_V2X_MSGS::MODEMTXSTATUS"))
(shadow '*DEVTYPE_RSU* (find-package "NR_V2X_MSGS::MODEMTXSTATUS"))
(defconstant nr_v2x_msgs::ModemTxStatus::*DEVTYPE_RSU* 21)
(intern "*DEVTYPE_RSU_CONTROL*" (find-package "NR_V2X_MSGS::MODEMTXSTATUS"))
(shadow '*DEVTYPE_RSU_CONTROL* (find-package "NR_V2X_MSGS::MODEMTXSTATUS"))
(defconstant nr_v2x_msgs::ModemTxStatus::*DEVTYPE_RSU_CONTROL* 22)
(intern "*TXRX_TX*" (find-package "NR_V2X_MSGS::MODEMTXSTATUS"))
(shadow '*TXRX_TX* (find-package "NR_V2X_MSGS::MODEMTXSTATUS"))
(defconstant nr_v2x_msgs::ModemTxStatus::*TXRX_TX* 0)
(intern "*TXRX_RX*" (find-package "NR_V2X_MSGS::MODEMTXSTATUS"))
(shadow '*TXRX_RX* (find-package "NR_V2X_MSGS::MODEMTXSTATUS"))
(defconstant nr_v2x_msgs::ModemTxStatus::*TXRX_RX* 1)
(intern "*TEMPERATURE_NO_MEASURE*" (find-package "NR_V2X_MSGS::MODEMTXSTATUS"))
(shadow '*TEMPERATURE_NO_MEASURE* (find-package "NR_V2X_MSGS::MODEMTXSTATUS"))
(defconstant nr_v2x_msgs::ModemTxStatus::*TEMPERATURE_NO_MEASURE* -128)
(intern "*TEMPERATURE_LIMIT_OVER*" (find-package "NR_V2X_MSGS::MODEMTXSTATUS"))
(shadow '*TEMPERATURE_LIMIT_OVER* (find-package "NR_V2X_MSGS::MODEMTXSTATUS"))
(defconstant nr_v2x_msgs::ModemTxStatus::*TEMPERATURE_LIMIT_OVER* 127)
(intern "*TEMPERATURE_LIMIT_BELOW*" (find-package "NR_V2X_MSGS::MODEMTXSTATUS"))
(shadow '*TEMPERATURE_LIMIT_BELOW* (find-package "NR_V2X_MSGS::MODEMTXSTATUS"))
(defconstant nr_v2x_msgs::ModemTxStatus::*TEMPERATURE_LIMIT_BELOW* -127)

(defun nr_v2x_msgs::ModemTxStatus-to-symbol (const)
  (cond
        ((= const 10) 'nr_v2x_msgs::ModemTxStatus::*DEVTYPE_OBU_MODEM*)
        ((= const 11) 'nr_v2x_msgs::ModemTxStatus::*DEVTYPE_OBU*)
        ((= const 20) 'nr_v2x_msgs::ModemTxStatus::*DEVTYPE_RSU_MODEM*)
        ((= const 21) 'nr_v2x_msgs::ModemTxStatus::*DEVTYPE_RSU*)
        ((= const 22) 'nr_v2x_msgs::ModemTxStatus::*DEVTYPE_RSU_CONTROL*)
        ((= const 0) 'nr_v2x_msgs::ModemTxStatus::*TXRX_TX*)
        ((= const 1) 'nr_v2x_msgs::ModemTxStatus::*TXRX_RX*)
        ((= const -128) 'nr_v2x_msgs::ModemTxStatus::*TEMPERATURE_NO_MEASURE*)
        ((= const 127) 'nr_v2x_msgs::ModemTxStatus::*TEMPERATURE_LIMIT_OVER*)
        ((= const -127) 'nr_v2x_msgs::ModemTxStatus::*TEMPERATURE_LIMIT_BELOW*)
        (t nil)))

(defclass nr_v2x_msgs::ModemTxStatus
  :super ros::object
  :slots (_header _dev_type _tx_rx _dev_id _hw_ver _sw_ver _device_timestamp _tx_power _freq _bandwidth _scs _mcs _latitude _longitude _cpu_temp _peri_temp ))

(defmethod nr_v2x_msgs::ModemTxStatus
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:dev_type __dev_type) 0)
    ((:tx_rx __tx_rx) 0)
    ((:dev_id __dev_id) 0)
    ((:hw_ver __hw_ver) 0)
    ((:sw_ver __sw_ver) 0)
    ((:device_timestamp __device_timestamp) 0)
    ((:tx_power __tx_power) 0)
    ((:freq __freq) 0)
    ((:bandwidth __bandwidth) 0)
    ((:scs __scs) 0)
    ((:mcs __mcs) 0)
    ((:latitude __latitude) 0)
    ((:longitude __longitude) 0)
    ((:cpu_temp __cpu_temp) 0)
    ((:peri_temp __peri_temp) 0)
    )
   (send-super :init)
   (setq _header __header)
   (setq _dev_type (round __dev_type))
   (setq _tx_rx (round __tx_rx))
   (setq _dev_id (round __dev_id))
   (setq _hw_ver (round __hw_ver))
   (setq _sw_ver (round __sw_ver))
   (setq _device_timestamp (round __device_timestamp))
   (setq _tx_power (round __tx_power))
   (setq _freq (round __freq))
   (setq _bandwidth (round __bandwidth))
   (setq _scs (round __scs))
   (setq _mcs (round __mcs))
   (setq _latitude (round __latitude))
   (setq _longitude (round __longitude))
   (setq _cpu_temp (round __cpu_temp))
   (setq _peri_temp (round __peri_temp))
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:dev_type
   (&optional __dev_type)
   (if __dev_type (setq _dev_type __dev_type)) _dev_type)
  (:tx_rx
   (&optional __tx_rx)
   (if __tx_rx (setq _tx_rx __tx_rx)) _tx_rx)
  (:dev_id
   (&optional __dev_id)
   (if __dev_id (setq _dev_id __dev_id)) _dev_id)
  (:hw_ver
   (&optional __hw_ver)
   (if __hw_ver (setq _hw_ver __hw_ver)) _hw_ver)
  (:sw_ver
   (&optional __sw_ver)
   (if __sw_ver (setq _sw_ver __sw_ver)) _sw_ver)
  (:device_timestamp
   (&optional __device_timestamp)
   (if __device_timestamp (setq _device_timestamp __device_timestamp)) _device_timestamp)
  (:tx_power
   (&optional __tx_power)
   (if __tx_power (setq _tx_power __tx_power)) _tx_power)
  (:freq
   (&optional __freq)
   (if __freq (setq _freq __freq)) _freq)
  (:bandwidth
   (&optional __bandwidth)
   (if __bandwidth (setq _bandwidth __bandwidth)) _bandwidth)
  (:scs
   (&optional __scs)
   (if __scs (setq _scs __scs)) _scs)
  (:mcs
   (&optional __mcs)
   (if __mcs (setq _mcs __mcs)) _mcs)
  (:latitude
   (&optional __latitude)
   (if __latitude (setq _latitude __latitude)) _latitude)
  (:longitude
   (&optional __longitude)
   (if __longitude (setq _longitude __longitude)) _longitude)
  (:cpu_temp
   (&optional __cpu_temp)
   (if __cpu_temp (setq _cpu_temp __cpu_temp)) _cpu_temp)
  (:peri_temp
   (&optional __peri_temp)
   (if __peri_temp (setq _peri_temp __peri_temp)) _peri_temp)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; uint8 _dev_type
    1
    ;; uint8 _tx_rx
    1
    ;; uint32 _dev_id
    4
    ;; uint16 _hw_ver
    2
    ;; uint16 _sw_ver
    2
    ;; uint64 _device_timestamp
    8
    ;; int8 _tx_power
    1
    ;; uint16 _freq
    2
    ;; uint8 _bandwidth
    1
    ;; uint8 _scs
    1
    ;; uint8 _mcs
    1
    ;; int32 _latitude
    4
    ;; int32 _longitude
    4
    ;; int8 _cpu_temp
    1
    ;; int8 _peri_temp
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; uint8 _dev_type
       (write-byte _dev_type s)
     ;; uint8 _tx_rx
       (write-byte _tx_rx s)
     ;; uint32 _dev_id
       (write-long _dev_id s)
     ;; uint16 _hw_ver
       (write-word _hw_ver s)
     ;; uint16 _sw_ver
       (write-word _sw_ver s)
     ;; uint64 _device_timestamp
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _device_timestamp (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _device_timestamp) (= (length (_device_timestamp . bv)) 2)) ;; bignum
              (write-long (ash (elt (_device_timestamp . bv) 0) 0) s)
              (write-long (ash (elt (_device_timestamp . bv) 1) -1) s))
             ((and (class _device_timestamp) (= (length (_device_timestamp . bv)) 1)) ;; big1
              (write-long (elt (_device_timestamp . bv) 0) s)
              (write-long (if (>= _device_timestamp 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _device_timestamp s)(write-long (if (>= _device_timestamp 0) 0 #xffffffff) s)))
     ;; int8 _tx_power
       (write-byte _tx_power s)
     ;; uint16 _freq
       (write-word _freq s)
     ;; uint8 _bandwidth
       (write-byte _bandwidth s)
     ;; uint8 _scs
       (write-byte _scs s)
     ;; uint8 _mcs
       (write-byte _mcs s)
     ;; int32 _latitude
       (write-long _latitude s)
     ;; int32 _longitude
       (write-long _longitude s)
     ;; int8 _cpu_temp
       (write-byte _cpu_temp s)
     ;; int8 _peri_temp
       (write-byte _peri_temp s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; uint8 _dev_type
     (setq _dev_type (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _tx_rx
     (setq _tx_rx (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint32 _dev_id
     (setq _dev_id (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint16 _hw_ver
     (setq _hw_ver (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _sw_ver
     (setq _sw_ver (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint64 _device_timestamp
     
#+(or :alpha :irix6 :x86_64)
      (setf _device_timestamp (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _device_timestamp (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; int8 _tx_power
     (setq _tx_power (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _tx_power 127) (setq _tx_power (- _tx_power 256)))
   ;; uint16 _freq
     (setq _freq (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint8 _bandwidth
     (setq _bandwidth (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _scs
     (setq _scs (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _mcs
     (setq _mcs (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; int32 _latitude
     (setq _latitude (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int32 _longitude
     (setq _longitude (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int8 _cpu_temp
     (setq _cpu_temp (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _cpu_temp 127) (setq _cpu_temp (- _cpu_temp 256)))
   ;; int8 _peri_temp
     (setq _peri_temp (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _peri_temp 127) (setq _peri_temp (- _peri_temp 256)))
   ;;
   self)
  )

(setf (get nr_v2x_msgs::ModemTxStatus :md5sum-) "aaf00a4d007f9c0b99384a335e0b5617")
(setf (get nr_v2x_msgs::ModemTxStatus :datatype-) "nr_v2x_msgs/ModemTxStatus")
(setf (get nr_v2x_msgs::ModemTxStatus :definition-)
      "# nr_v2x_msgs/ModemTxStatus.msg
# --- constants (vendor spec) ---
uint8 DEVTYPE_OBU_MODEM=10
uint8 DEVTYPE_OBU=11
uint8 DEVTYPE_RSU_MODEM=20
uint8 DEVTYPE_RSU=21
uint8 DEVTYPE_RSU_CONTROL=22

uint8 TXRX_TX=0
uint8 TXRX_RX=1

int8  TEMPERATURE_NO_MEASURE=-128
int8  TEMPERATURE_LIMIT_OVER=127
int8  TEMPERATURE_LIMIT_BELOW=-127

# --- common header ---
std_msgs/Header header               # stamp=ROS 수신 시각

# --- common fields from TLVC status ---
uint8  dev_type                      # =10 or 20 here
uint8  tx_rx                         # =0 (Tx)
uint32 dev_id
uint16 hw_ver
uint16 sw_ver
uint64 device_timestamp              # 장비 타임스탬프(be64→host)

# --- modem TX specific (TLVC_STATUS_Tx_ModemUnit) ---
int8   tx_power
uint16 freq                          # 원 단위 그대로(벤더 스펙)
uint8  bandwidth
uint8  scs
uint8  mcs
int32  latitude                      # 원 데이터(예: 1e-7 deg scale라면 상위에서 변환)
int32  longitude

# --- V2 확장 프레임에서만 존재할 수 있는 항목 ---
int8   cpu_temp                      # 없으면 TEMPERATURE_NO_MEASURE로 세팅
int8   peri_temp                     # 없으면 TEMPERATURE_NO_MEASURE

================================================================================
MSG: std_msgs/Header
# Standard metadata for higher-level stamped data types.
# This is generally used to communicate timestamped data 
# in a particular coordinate frame.
# 
# sequence ID: consecutively increasing ID 
uint32 seq
#Two-integer timestamp that is expressed as:
# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')
# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')
# time-handling sugar is provided by the client library
time stamp
#Frame this data is associated with
string frame_id

")



(provide :nr_v2x_msgs/ModemTxStatus "aaf00a4d007f9c0b99384a335e0b5617")


