;; Auto-generated. Do not edit!


(when (boundp 'tod_msgs::Status)
  (if (not (find-package "TOD_MSGS"))
    (make-package "TOD_MSGS"))
  (shadow 'Status (find-package "TOD_MSGS")))
(unless (find-package "TOD_MSGS::STATUS")
  (make-package "TOD_MSGS::STATUS"))

(in-package "ROS")
;;//! \htmlinclude Status.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(intern "*CONTROL_MODE_DIRECT*" (find-package "TOD_MSGS::STATUS"))
(shadow '*CONTROL_MODE_DIRECT* (find-package "TOD_MSGS::STATUS"))
(defconstant tod_msgs::Status::*CONTROL_MODE_DIRECT* 0)
(intern "*CONTROL_MODE_INDIRECT*" (find-package "TOD_MSGS::STATUS"))
(shadow '*CONTROL_MODE_INDIRECT* (find-package "TOD_MSGS::STATUS"))
(defconstant tod_msgs::Status::*CONTROL_MODE_INDIRECT* 1)
(intern "*VIDEO_CONTROL_MODE_SINGLE*" (find-package "TOD_MSGS::STATUS"))
(shadow '*VIDEO_CONTROL_MODE_SINGLE* (find-package "TOD_MSGS::STATUS"))
(defconstant tod_msgs::Status::*VIDEO_CONTROL_MODE_SINGLE* 0)
(intern "*VIDEO_CONTROL_MODE_MULTIPLE*" (find-package "TOD_MSGS::STATUS"))
(shadow '*VIDEO_CONTROL_MODE_MULTIPLE* (find-package "TOD_MSGS::STATUS"))
(defconstant tod_msgs::Status::*VIDEO_CONTROL_MODE_MULTIPLE* 1)
(intern "*TOD_STATUS_IDLE*" (find-package "TOD_MSGS::STATUS"))
(shadow '*TOD_STATUS_IDLE* (find-package "TOD_MSGS::STATUS"))
(defconstant tod_msgs::Status::*TOD_STATUS_IDLE* 0)
(intern "*TOD_STATUS_UPLINK_ONLY*" (find-package "TOD_MSGS::STATUS"))
(shadow '*TOD_STATUS_UPLINK_ONLY* (find-package "TOD_MSGS::STATUS"))
(defconstant tod_msgs::Status::*TOD_STATUS_UPLINK_ONLY* 1)
(intern "*TOD_STATUS_TELEOPERATION*" (find-package "TOD_MSGS::STATUS"))
(shadow '*TOD_STATUS_TELEOPERATION* (find-package "TOD_MSGS::STATUS"))
(defconstant tod_msgs::Status::*TOD_STATUS_TELEOPERATION* 2)

(defun tod_msgs::Status-to-symbol (const)
  (cond
        ((= const 0) 'tod_msgs::Status::*CONTROL_MODE_DIRECT*)
        ((= const 1) 'tod_msgs::Status::*CONTROL_MODE_INDIRECT*)
        ((= const 0) 'tod_msgs::Status::*VIDEO_CONTROL_MODE_SINGLE*)
        ((= const 1) 'tod_msgs::Status::*VIDEO_CONTROL_MODE_MULTIPLE*)
        ((= const 0) 'tod_msgs::Status::*TOD_STATUS_IDLE*)
        ((= const 1) 'tod_msgs::Status::*TOD_STATUS_UPLINK_ONLY*)
        ((= const 2) 'tod_msgs::Status::*TOD_STATUS_TELEOPERATION*)
        (t nil)))

(defclass tod_msgs::Status
  :super ros::object
  :slots (_mode_status _operator_header _operator_input_device _operator_broker_ip_address _operator_ip_address _operator_control_mode _operator_video_mode _tod_status _oper_lat _oper_long _max_velocity _vehicle_header _vehicle_ip_address _vehicle_emergency_stop_released _vehicle_lat_control_status _vehicle_lon_control_status ))

(defmethod tod_msgs::Status
  (:init
   (&key
    ((:mode_status __mode_status) 0)
    ((:operator_header __operator_header) (instance std_msgs::Header :init))
    ((:operator_input_device __operator_input_device) 0)
    ((:operator_broker_ip_address __operator_broker_ip_address) "")
    ((:operator_ip_address __operator_ip_address) "")
    ((:operator_control_mode __operator_control_mode) 0)
    ((:operator_video_mode __operator_video_mode) 0)
    ((:tod_status __tod_status) 0)
    ((:oper_lat __oper_lat) 0.0)
    ((:oper_long __oper_long) 0.0)
    ((:max_velocity __max_velocity) 0)
    ((:vehicle_header __vehicle_header) (instance std_msgs::Header :init))
    ((:vehicle_ip_address __vehicle_ip_address) "")
    ((:vehicle_emergency_stop_released __vehicle_emergency_stop_released) 0)
    ((:vehicle_lat_control_status __vehicle_lat_control_status) 0)
    ((:vehicle_lon_control_status __vehicle_lon_control_status) 0)
    )
   (send-super :init)
   (setq _mode_status (round __mode_status))
   (setq _operator_header __operator_header)
   (setq _operator_input_device (round __operator_input_device))
   (setq _operator_broker_ip_address (string __operator_broker_ip_address))
   (setq _operator_ip_address (string __operator_ip_address))
   (setq _operator_control_mode (round __operator_control_mode))
   (setq _operator_video_mode (round __operator_video_mode))
   (setq _tod_status (round __tod_status))
   (setq _oper_lat (float __oper_lat))
   (setq _oper_long (float __oper_long))
   (setq _max_velocity (round __max_velocity))
   (setq _vehicle_header __vehicle_header)
   (setq _vehicle_ip_address (string __vehicle_ip_address))
   (setq _vehicle_emergency_stop_released (round __vehicle_emergency_stop_released))
   (setq _vehicle_lat_control_status (round __vehicle_lat_control_status))
   (setq _vehicle_lon_control_status (round __vehicle_lon_control_status))
   self)
  (:mode_status
   (&optional __mode_status)
   (if __mode_status (setq _mode_status __mode_status)) _mode_status)
  (:operator_header
   (&rest __operator_header)
   (if (keywordp (car __operator_header))
       (send* _operator_header __operator_header)
     (progn
       (if __operator_header (setq _operator_header (car __operator_header)))
       _operator_header)))
  (:operator_input_device
   (&optional __operator_input_device)
   (if __operator_input_device (setq _operator_input_device __operator_input_device)) _operator_input_device)
  (:operator_broker_ip_address
   (&optional __operator_broker_ip_address)
   (if __operator_broker_ip_address (setq _operator_broker_ip_address __operator_broker_ip_address)) _operator_broker_ip_address)
  (:operator_ip_address
   (&optional __operator_ip_address)
   (if __operator_ip_address (setq _operator_ip_address __operator_ip_address)) _operator_ip_address)
  (:operator_control_mode
   (&optional __operator_control_mode)
   (if __operator_control_mode (setq _operator_control_mode __operator_control_mode)) _operator_control_mode)
  (:operator_video_mode
   (&optional __operator_video_mode)
   (if __operator_video_mode (setq _operator_video_mode __operator_video_mode)) _operator_video_mode)
  (:tod_status
   (&optional __tod_status)
   (if __tod_status (setq _tod_status __tod_status)) _tod_status)
  (:oper_lat
   (&optional __oper_lat)
   (if __oper_lat (setq _oper_lat __oper_lat)) _oper_lat)
  (:oper_long
   (&optional __oper_long)
   (if __oper_long (setq _oper_long __oper_long)) _oper_long)
  (:max_velocity
   (&optional __max_velocity)
   (if __max_velocity (setq _max_velocity __max_velocity)) _max_velocity)
  (:vehicle_header
   (&rest __vehicle_header)
   (if (keywordp (car __vehicle_header))
       (send* _vehicle_header __vehicle_header)
     (progn
       (if __vehicle_header (setq _vehicle_header (car __vehicle_header)))
       _vehicle_header)))
  (:vehicle_ip_address
   (&optional __vehicle_ip_address)
   (if __vehicle_ip_address (setq _vehicle_ip_address __vehicle_ip_address)) _vehicle_ip_address)
  (:vehicle_emergency_stop_released
   (&optional __vehicle_emergency_stop_released)
   (if __vehicle_emergency_stop_released (setq _vehicle_emergency_stop_released __vehicle_emergency_stop_released)) _vehicle_emergency_stop_released)
  (:vehicle_lat_control_status
   (&optional __vehicle_lat_control_status)
   (if __vehicle_lat_control_status (setq _vehicle_lat_control_status __vehicle_lat_control_status)) _vehicle_lat_control_status)
  (:vehicle_lon_control_status
   (&optional __vehicle_lon_control_status)
   (if __vehicle_lon_control_status (setq _vehicle_lon_control_status __vehicle_lon_control_status)) _vehicle_lon_control_status)
  (:serialization-length
   ()
   (+
    ;; uint8 _mode_status
    1
    ;; std_msgs/Header _operator_header
    (send _operator_header :serialization-length)
    ;; int8 _operator_input_device
    1
    ;; string _operator_broker_ip_address
    4 (length _operator_broker_ip_address)
    ;; string _operator_ip_address
    4 (length _operator_ip_address)
    ;; uint8 _operator_control_mode
    1
    ;; uint8 _operator_video_mode
    1
    ;; uint8 _tod_status
    1
    ;; float32 _oper_lat
    4
    ;; float32 _oper_long
    4
    ;; uint8 _max_velocity
    1
    ;; std_msgs/Header _vehicle_header
    (send _vehicle_header :serialization-length)
    ;; string _vehicle_ip_address
    4 (length _vehicle_ip_address)
    ;; uint8 _vehicle_emergency_stop_released
    1
    ;; uint8 _vehicle_lat_control_status
    1
    ;; uint8 _vehicle_lon_control_status
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _mode_status
       (write-byte _mode_status s)
     ;; std_msgs/Header _operator_header
       (send _operator_header :serialize s)
     ;; int8 _operator_input_device
       (write-byte _operator_input_device s)
     ;; string _operator_broker_ip_address
       (write-long (length _operator_broker_ip_address) s) (princ _operator_broker_ip_address s)
     ;; string _operator_ip_address
       (write-long (length _operator_ip_address) s) (princ _operator_ip_address s)
     ;; uint8 _operator_control_mode
       (write-byte _operator_control_mode s)
     ;; uint8 _operator_video_mode
       (write-byte _operator_video_mode s)
     ;; uint8 _tod_status
       (write-byte _tod_status s)
     ;; float32 _oper_lat
       (sys::poke _oper_lat (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _oper_long
       (sys::poke _oper_long (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; uint8 _max_velocity
       (write-byte _max_velocity s)
     ;; std_msgs/Header _vehicle_header
       (send _vehicle_header :serialize s)
     ;; string _vehicle_ip_address
       (write-long (length _vehicle_ip_address) s) (princ _vehicle_ip_address s)
     ;; uint8 _vehicle_emergency_stop_released
       (write-byte _vehicle_emergency_stop_released s)
     ;; uint8 _vehicle_lat_control_status
       (write-byte _vehicle_lat_control_status s)
     ;; uint8 _vehicle_lon_control_status
       (write-byte _vehicle_lon_control_status s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _mode_status
     (setq _mode_status (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; std_msgs/Header _operator_header
     (send _operator_header :deserialize buf ptr-) (incf ptr- (send _operator_header :serialization-length))
   ;; int8 _operator_input_device
     (setq _operator_input_device (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _operator_input_device 127) (setq _operator_input_device (- _operator_input_device 256)))
   ;; string _operator_broker_ip_address
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _operator_broker_ip_address (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _operator_ip_address
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _operator_ip_address (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; uint8 _operator_control_mode
     (setq _operator_control_mode (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _operator_video_mode
     (setq _operator_video_mode (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _tod_status
     (setq _tod_status (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; float32 _oper_lat
     (setq _oper_lat (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _oper_long
     (setq _oper_long (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; uint8 _max_velocity
     (setq _max_velocity (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; std_msgs/Header _vehicle_header
     (send _vehicle_header :deserialize buf ptr-) (incf ptr- (send _vehicle_header :serialization-length))
   ;; string _vehicle_ip_address
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _vehicle_ip_address (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; uint8 _vehicle_emergency_stop_released
     (setq _vehicle_emergency_stop_released (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _vehicle_lat_control_status
     (setq _vehicle_lat_control_status (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _vehicle_lon_control_status
     (setq _vehicle_lon_control_status (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(setf (get tod_msgs::Status :md5sum-) "8f62d7bcb8de415ae4245d54cecfea15")
(setf (get tod_msgs::Status :datatype-) "tod_msgs/Status")
(setf (get tod_msgs::Status :definition-)
      "uint8 CONTROL_MODE_DIRECT = 0
uint8 CONTROL_MODE_INDIRECT = 1

uint8 VIDEO_CONTROL_MODE_SINGLE = 0
uint8 VIDEO_CONTROL_MODE_MULTIPLE = 1

uint8 TOD_STATUS_IDLE = 0
uint8 TOD_STATUS_UPLINK_ONLY = 1
uint8 TOD_STATUS_TELEOPERATION = 2

uint8 mode_status
std_msgs/Header operator_header

int8 operator_input_device                 # Details at include/tod_msgs/inputDevice.h

string operator_broker_ip_address
string operator_ip_address

uint8 operator_control_mode
uint8 operator_video_mode

uint8 tod_status

float32 oper_lat
float32 oper_long

uint8 max_velocity

std_msgs/Header vehicle_header

string vehicle_ip_address

uint8 vehicle_emergency_stop_released
uint8 vehicle_lat_control_status      
uint8 vehicle_lon_control_status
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



(provide :tod_msgs/Status "8f62d7bcb8de415ae4245d54cecfea15")


