;; Auto-generated. Do not edit!


(when (boundp 'nr_v2x_msgs::ModemRxStatus)
  (if (not (find-package "NR_V2X_MSGS"))
    (make-package "NR_V2X_MSGS"))
  (shadow 'ModemRxStatus (find-package "NR_V2X_MSGS")))
(unless (find-package "NR_V2X_MSGS::MODEMRXSTATUS")
  (make-package "NR_V2X_MSGS::MODEMRXSTATUS"))

(in-package "ROS")
;;//! \htmlinclude ModemRxStatus.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(intern "*DEVTYPE_OBU_MODEM*" (find-package "NR_V2X_MSGS::MODEMRXSTATUS"))
(shadow '*DEVTYPE_OBU_MODEM* (find-package "NR_V2X_MSGS::MODEMRXSTATUS"))
(defconstant nr_v2x_msgs::ModemRxStatus::*DEVTYPE_OBU_MODEM* 10)
(intern "*DEVTYPE_OBU*" (find-package "NR_V2X_MSGS::MODEMRXSTATUS"))
(shadow '*DEVTYPE_OBU* (find-package "NR_V2X_MSGS::MODEMRXSTATUS"))
(defconstant nr_v2x_msgs::ModemRxStatus::*DEVTYPE_OBU* 11)
(intern "*DEVTYPE_RSU_MODEM*" (find-package "NR_V2X_MSGS::MODEMRXSTATUS"))
(shadow '*DEVTYPE_RSU_MODEM* (find-package "NR_V2X_MSGS::MODEMRXSTATUS"))
(defconstant nr_v2x_msgs::ModemRxStatus::*DEVTYPE_RSU_MODEM* 20)
(intern "*DEVTYPE_RSU*" (find-package "NR_V2X_MSGS::MODEMRXSTATUS"))
(shadow '*DEVTYPE_RSU* (find-package "NR_V2X_MSGS::MODEMRXSTATUS"))
(defconstant nr_v2x_msgs::ModemRxStatus::*DEVTYPE_RSU* 21)
(intern "*DEVTYPE_RSU_CONTROL*" (find-package "NR_V2X_MSGS::MODEMRXSTATUS"))
(shadow '*DEVTYPE_RSU_CONTROL* (find-package "NR_V2X_MSGS::MODEMRXSTATUS"))
(defconstant nr_v2x_msgs::ModemRxStatus::*DEVTYPE_RSU_CONTROL* 22)
(intern "*TXRX_TX*" (find-package "NR_V2X_MSGS::MODEMRXSTATUS"))
(shadow '*TXRX_TX* (find-package "NR_V2X_MSGS::MODEMRXSTATUS"))
(defconstant nr_v2x_msgs::ModemRxStatus::*TXRX_TX* 0)
(intern "*TXRX_RX*" (find-package "NR_V2X_MSGS::MODEMRXSTATUS"))
(shadow '*TXRX_RX* (find-package "NR_V2X_MSGS::MODEMRXSTATUS"))
(defconstant nr_v2x_msgs::ModemRxStatus::*TXRX_RX* 1)
(intern "*TEMPERATURE_NO_MEASURE*" (find-package "NR_V2X_MSGS::MODEMRXSTATUS"))
(shadow '*TEMPERATURE_NO_MEASURE* (find-package "NR_V2X_MSGS::MODEMRXSTATUS"))
(defconstant nr_v2x_msgs::ModemRxStatus::*TEMPERATURE_NO_MEASURE* -128)
(intern "*TEMPERATURE_LIMIT_OVER*" (find-package "NR_V2X_MSGS::MODEMRXSTATUS"))
(shadow '*TEMPERATURE_LIMIT_OVER* (find-package "NR_V2X_MSGS::MODEMRXSTATUS"))
(defconstant nr_v2x_msgs::ModemRxStatus::*TEMPERATURE_LIMIT_OVER* 127)
(intern "*TEMPERATURE_LIMIT_BELOW*" (find-package "NR_V2X_MSGS::MODEMRXSTATUS"))
(shadow '*TEMPERATURE_LIMIT_BELOW* (find-package "NR_V2X_MSGS::MODEMRXSTATUS"))
(defconstant nr_v2x_msgs::ModemRxStatus::*TEMPERATURE_LIMIT_BELOW* -127)

(defun nr_v2x_msgs::ModemRxStatus-to-symbol (const)
  (cond
        ((= const 10) 'nr_v2x_msgs::ModemRxStatus::*DEVTYPE_OBU_MODEM*)
        ((= const 11) 'nr_v2x_msgs::ModemRxStatus::*DEVTYPE_OBU*)
        ((= const 20) 'nr_v2x_msgs::ModemRxStatus::*DEVTYPE_RSU_MODEM*)
        ((= const 21) 'nr_v2x_msgs::ModemRxStatus::*DEVTYPE_RSU*)
        ((= const 22) 'nr_v2x_msgs::ModemRxStatus::*DEVTYPE_RSU_CONTROL*)
        ((= const 0) 'nr_v2x_msgs::ModemRxStatus::*TXRX_TX*)
        ((= const 1) 'nr_v2x_msgs::ModemRxStatus::*TXRX_RX*)
        ((= const -128) 'nr_v2x_msgs::ModemRxStatus::*TEMPERATURE_NO_MEASURE*)
        ((= const 127) 'nr_v2x_msgs::ModemRxStatus::*TEMPERATURE_LIMIT_OVER*)
        ((= const -127) 'nr_v2x_msgs::ModemRxStatus::*TEMPERATURE_LIMIT_BELOW*)
        (t nil)))

(defclass nr_v2x_msgs::ModemRxStatus
  :super ros::object
  :slots (_header _dev_type _tx_rx _dev_id _hw_ver _sw_ver _device_timestamp _rssi _rcpi _latitude _longitude _cpu_temp _peri_temp ))

(defmethod nr_v2x_msgs::ModemRxStatus
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:dev_type __dev_type) 0)
    ((:tx_rx __tx_rx) 0)
    ((:dev_id __dev_id) 0)
    ((:hw_ver __hw_ver) 0)
    ((:sw_ver __sw_ver) 0)
    ((:device_timestamp __device_timestamp) 0)
    ((:rssi __rssi) 0)
    ((:rcpi __rcpi) 0)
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
   (setq _rssi (round __rssi))
   (setq _rcpi (round __rcpi))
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
  (:rssi
   (&optional __rssi)
   (if __rssi (setq _rssi __rssi)) _rssi)
  (:rcpi
   (&optional __rcpi)
   (if __rcpi (setq _rcpi __rcpi)) _rcpi)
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
    ;; int8 _rssi
    1
    ;; uint8 _rcpi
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
     ;; int8 _rssi
       (write-byte _rssi s)
     ;; uint8 _rcpi
       (write-byte _rcpi s)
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
   ;; int8 _rssi
     (setq _rssi (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _rssi 127) (setq _rssi (- _rssi 256)))
   ;; uint8 _rcpi
     (setq _rcpi (sys::peek buf ptr- :char)) (incf ptr- 1)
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

(setf (get nr_v2x_msgs::ModemRxStatus :md5sum-) "9a90bce14f1b6a8848d5787c0fd1f08e")
(setf (get nr_v2x_msgs::ModemRxStatus :datatype-) "nr_v2x_msgs/ModemRxStatus")
(setf (get nr_v2x_msgs::ModemRxStatus :definition-)
      "# nr_v2x_msgs/ModemRxStatus.msg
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

std_msgs/Header header

uint8  dev_type                      # =10 or 20 here
uint8  tx_rx                         # =1 (Rx)
uint32 dev_id
uint16 hw_ver
uint16 sw_ver
uint64 device_timestamp

int8   rssi
uint8  rcpi
int32  latitude
int32  longitude

int8   cpu_temp                      # 없으면 TEMPERATURE_NO_MEASURE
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



(provide :nr_v2x_msgs/ModemRxStatus "9a90bce14f1b6a8848d5787c0fd1f08e")


