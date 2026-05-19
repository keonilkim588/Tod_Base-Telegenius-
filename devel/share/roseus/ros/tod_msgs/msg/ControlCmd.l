;; Auto-generated. Do not edit!


(when (boundp 'tod_msgs::ControlCmd)
  (if (not (find-package "TOD_MSGS"))
    (make-package "TOD_MSGS"))
  (shadow 'ControlCmd (find-package "TOD_MSGS")))
(unless (find-package "TOD_MSGS::CONTROLCMD")
  (make-package "TOD_MSGS::CONTROLCMD"))

(in-package "ROS")
;;//! \htmlinclude ControlCmd.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(intern "*TOD_CONTROL_RAW*" (find-package "TOD_MSGS::CONTROLCMD"))
(shadow '*TOD_CONTROL_RAW* (find-package "TOD_MSGS::CONTROLCMD"))
(defconstant tod_msgs::ControlCmd::*TOD_CONTROL_RAW* 0)
(intern "*TOD_CONTROL_ACC*" (find-package "TOD_MSGS::CONTROLCMD"))
(shadow '*TOD_CONTROL_ACC* (find-package "TOD_MSGS::CONTROLCMD"))
(defconstant tod_msgs::ControlCmd::*TOD_CONTROL_ACC* 1)
(intern "*TOD_CONTROL_VEL*" (find-package "TOD_MSGS::CONTROLCMD"))
(shadow '*TOD_CONTROL_VEL* (find-package "TOD_MSGS::CONTROLCMD"))
(defconstant tod_msgs::ControlCmd::*TOD_CONTROL_VEL* 2)

(defun tod_msgs::ControlCmd-to-symbol (const)
  (cond
        ((= const 0) 'tod_msgs::ControlCmd::*TOD_CONTROL_RAW*)
        ((= const 1) 'tod_msgs::ControlCmd::*TOD_CONTROL_ACC*)
        ((= const 2) 'tod_msgs::ControlCmd::*TOD_CONTROL_VEL*)
        (t nil)))

(defclass tod_msgs::ControlCmd
  :super ros::object
  :slots (_header _operator_id _control _shift _indicator _velocity _acceleration _control_type _remote_flag _stream_flag _avm_flag _parking_flag _object_flag _aeb_flag _cruise_flag ))

(defmethod tod_msgs::ControlCmd
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:operator_id __operator_id) "")
    ((:control __control) (instance tod_msgs::RawControlCommand :init))
    ((:shift __shift) (instance tod_msgs::Shift :init))
    ((:indicator __indicator) (instance tod_msgs::TurnSignal :init))
    ((:velocity __velocity) 0.0)
    ((:acceleration __acceleration) 0.0)
    ((:control_type __control_type) 0)
    ((:remote_flag __remote_flag) nil)
    ((:stream_flag __stream_flag) nil)
    ((:avm_flag __avm_flag) nil)
    ((:parking_flag __parking_flag) nil)
    ((:object_flag __object_flag) nil)
    ((:aeb_flag __aeb_flag) nil)
    ((:cruise_flag __cruise_flag) nil)
    )
   (send-super :init)
   (setq _header __header)
   (setq _operator_id (string __operator_id))
   (setq _control __control)
   (setq _shift __shift)
   (setq _indicator __indicator)
   (setq _velocity (float __velocity))
   (setq _acceleration (float __acceleration))
   (setq _control_type (round __control_type))
   (setq _remote_flag __remote_flag)
   (setq _stream_flag __stream_flag)
   (setq _avm_flag __avm_flag)
   (setq _parking_flag __parking_flag)
   (setq _object_flag __object_flag)
   (setq _aeb_flag __aeb_flag)
   (setq _cruise_flag __cruise_flag)
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:operator_id
   (&optional __operator_id)
   (if __operator_id (setq _operator_id __operator_id)) _operator_id)
  (:control
   (&rest __control)
   (if (keywordp (car __control))
       (send* _control __control)
     (progn
       (if __control (setq _control (car __control)))
       _control)))
  (:shift
   (&rest __shift)
   (if (keywordp (car __shift))
       (send* _shift __shift)
     (progn
       (if __shift (setq _shift (car __shift)))
       _shift)))
  (:indicator
   (&rest __indicator)
   (if (keywordp (car __indicator))
       (send* _indicator __indicator)
     (progn
       (if __indicator (setq _indicator (car __indicator)))
       _indicator)))
  (:velocity
   (&optional __velocity)
   (if __velocity (setq _velocity __velocity)) _velocity)
  (:acceleration
   (&optional __acceleration)
   (if __acceleration (setq _acceleration __acceleration)) _acceleration)
  (:control_type
   (&optional __control_type)
   (if __control_type (setq _control_type __control_type)) _control_type)
  (:remote_flag
   (&optional (__remote_flag :null))
   (if (not (eq __remote_flag :null)) (setq _remote_flag __remote_flag)) _remote_flag)
  (:stream_flag
   (&optional (__stream_flag :null))
   (if (not (eq __stream_flag :null)) (setq _stream_flag __stream_flag)) _stream_flag)
  (:avm_flag
   (&optional (__avm_flag :null))
   (if (not (eq __avm_flag :null)) (setq _avm_flag __avm_flag)) _avm_flag)
  (:parking_flag
   (&optional (__parking_flag :null))
   (if (not (eq __parking_flag :null)) (setq _parking_flag __parking_flag)) _parking_flag)
  (:object_flag
   (&optional (__object_flag :null))
   (if (not (eq __object_flag :null)) (setq _object_flag __object_flag)) _object_flag)
  (:aeb_flag
   (&optional (__aeb_flag :null))
   (if (not (eq __aeb_flag :null)) (setq _aeb_flag __aeb_flag)) _aeb_flag)
  (:cruise_flag
   (&optional (__cruise_flag :null))
   (if (not (eq __cruise_flag :null)) (setq _cruise_flag __cruise_flag)) _cruise_flag)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; string _operator_id
    4 (length _operator_id)
    ;; tod_msgs/RawControlCommand _control
    (send _control :serialization-length)
    ;; tod_msgs/Shift _shift
    (send _shift :serialization-length)
    ;; tod_msgs/TurnSignal _indicator
    (send _indicator :serialization-length)
    ;; float32 _velocity
    4
    ;; float32 _acceleration
    4
    ;; uint8 _control_type
    1
    ;; bool _remote_flag
    1
    ;; bool _stream_flag
    1
    ;; bool _avm_flag
    1
    ;; bool _parking_flag
    1
    ;; bool _object_flag
    1
    ;; bool _aeb_flag
    1
    ;; bool _cruise_flag
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; string _operator_id
       (write-long (length _operator_id) s) (princ _operator_id s)
     ;; tod_msgs/RawControlCommand _control
       (send _control :serialize s)
     ;; tod_msgs/Shift _shift
       (send _shift :serialize s)
     ;; tod_msgs/TurnSignal _indicator
       (send _indicator :serialize s)
     ;; float32 _velocity
       (sys::poke _velocity (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _acceleration
       (sys::poke _acceleration (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; uint8 _control_type
       (write-byte _control_type s)
     ;; bool _remote_flag
       (if _remote_flag (write-byte -1 s) (write-byte 0 s))
     ;; bool _stream_flag
       (if _stream_flag (write-byte -1 s) (write-byte 0 s))
     ;; bool _avm_flag
       (if _avm_flag (write-byte -1 s) (write-byte 0 s))
     ;; bool _parking_flag
       (if _parking_flag (write-byte -1 s) (write-byte 0 s))
     ;; bool _object_flag
       (if _object_flag (write-byte -1 s) (write-byte 0 s))
     ;; bool _aeb_flag
       (if _aeb_flag (write-byte -1 s) (write-byte 0 s))
     ;; bool _cruise_flag
       (if _cruise_flag (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; string _operator_id
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _operator_id (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; tod_msgs/RawControlCommand _control
     (send _control :deserialize buf ptr-) (incf ptr- (send _control :serialization-length))
   ;; tod_msgs/Shift _shift
     (send _shift :deserialize buf ptr-) (incf ptr- (send _shift :serialization-length))
   ;; tod_msgs/TurnSignal _indicator
     (send _indicator :deserialize buf ptr-) (incf ptr- (send _indicator :serialization-length))
   ;; float32 _velocity
     (setq _velocity (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _acceleration
     (setq _acceleration (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; uint8 _control_type
     (setq _control_type (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; bool _remote_flag
     (setq _remote_flag (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _stream_flag
     (setq _stream_flag (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _avm_flag
     (setq _avm_flag (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _parking_flag
     (setq _parking_flag (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _object_flag
     (setq _object_flag (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _aeb_flag
     (setq _aeb_flag (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _cruise_flag
     (setq _cruise_flag (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(setf (get tod_msgs::ControlCmd :md5sum-) "b9e0cb0a31e6dcd9e07ba273a3a27e82")
(setf (get tod_msgs::ControlCmd :datatype-) "tod_msgs/ControlCmd")
(setf (get tod_msgs::ControlCmd :definition-)
      "uint8 TOD_CONTROL_RAW = 0
uint8 TOD_CONTROL_ACC = 1
uint8 TOD_CONTROL_VEL = 2

std_msgs/Header header

string operator_id
tod_msgs/RawControlCommand control
tod_msgs/Shift shift
tod_msgs/TurnSignal indicator

float32 velocity
float32 acceleration

uint8 control_type

bool remote_flag
bool stream_flag
bool avm_flag
bool parking_flag
bool object_flag
bool aeb_flag
bool cruise_flag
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

================================================================================
MSG: tod_msgs/RawControlCommand
float32 steering_angle
float32 steering_angle_velocity
uint8 throttle
uint8 brake
================================================================================
MSG: tod_msgs/Shift
uint8 PARKING = 0
uint8 REVERSE = 7
uint8 NEUTRAL = 6
uint8 DRIVE   = 5

uint8 data
================================================================================
MSG: tod_msgs/TurnSignal
uint8 NONE = 0
uint8 LEFT = 1
uint8 RIGHT = 2
uint8 HAZARD = 3

uint8 data
")



(provide :tod_msgs/ControlCmd "b9e0cb0a31e6dcd9e07ba273a3a27e82")


