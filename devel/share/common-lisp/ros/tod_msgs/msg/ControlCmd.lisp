; Auto-generated. Do not edit!


(cl:in-package tod_msgs-msg)


;//! \htmlinclude ControlCmd.msg.html

(cl:defclass <ControlCmd> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (operator_id
    :reader operator_id
    :initarg :operator_id
    :type cl:string
    :initform "")
   (control
    :reader control
    :initarg :control
    :type tod_msgs-msg:RawControlCommand
    :initform (cl:make-instance 'tod_msgs-msg:RawControlCommand))
   (shift
    :reader shift
    :initarg :shift
    :type tod_msgs-msg:Shift
    :initform (cl:make-instance 'tod_msgs-msg:Shift))
   (indicator
    :reader indicator
    :initarg :indicator
    :type tod_msgs-msg:TurnSignal
    :initform (cl:make-instance 'tod_msgs-msg:TurnSignal))
   (velocity
    :reader velocity
    :initarg :velocity
    :type cl:float
    :initform 0.0)
   (acceleration
    :reader acceleration
    :initarg :acceleration
    :type cl:float
    :initform 0.0)
   (control_type
    :reader control_type
    :initarg :control_type
    :type cl:fixnum
    :initform 0)
   (remote_flag
    :reader remote_flag
    :initarg :remote_flag
    :type cl:boolean
    :initform cl:nil)
   (stream_flag
    :reader stream_flag
    :initarg :stream_flag
    :type cl:boolean
    :initform cl:nil)
   (avm_flag
    :reader avm_flag
    :initarg :avm_flag
    :type cl:boolean
    :initform cl:nil)
   (parking_flag
    :reader parking_flag
    :initarg :parking_flag
    :type cl:boolean
    :initform cl:nil)
   (object_flag
    :reader object_flag
    :initarg :object_flag
    :type cl:boolean
    :initform cl:nil)
   (aeb_flag
    :reader aeb_flag
    :initarg :aeb_flag
    :type cl:boolean
    :initform cl:nil)
   (cruise_flag
    :reader cruise_flag
    :initarg :cruise_flag
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass ControlCmd (<ControlCmd>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ControlCmd>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ControlCmd)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tod_msgs-msg:<ControlCmd> is deprecated: use tod_msgs-msg:ControlCmd instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <ControlCmd>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:header-val is deprecated.  Use tod_msgs-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'operator_id-val :lambda-list '(m))
(cl:defmethod operator_id-val ((m <ControlCmd>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:operator_id-val is deprecated.  Use tod_msgs-msg:operator_id instead.")
  (operator_id m))

(cl:ensure-generic-function 'control-val :lambda-list '(m))
(cl:defmethod control-val ((m <ControlCmd>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:control-val is deprecated.  Use tod_msgs-msg:control instead.")
  (control m))

(cl:ensure-generic-function 'shift-val :lambda-list '(m))
(cl:defmethod shift-val ((m <ControlCmd>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:shift-val is deprecated.  Use tod_msgs-msg:shift instead.")
  (shift m))

(cl:ensure-generic-function 'indicator-val :lambda-list '(m))
(cl:defmethod indicator-val ((m <ControlCmd>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:indicator-val is deprecated.  Use tod_msgs-msg:indicator instead.")
  (indicator m))

(cl:ensure-generic-function 'velocity-val :lambda-list '(m))
(cl:defmethod velocity-val ((m <ControlCmd>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:velocity-val is deprecated.  Use tod_msgs-msg:velocity instead.")
  (velocity m))

(cl:ensure-generic-function 'acceleration-val :lambda-list '(m))
(cl:defmethod acceleration-val ((m <ControlCmd>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:acceleration-val is deprecated.  Use tod_msgs-msg:acceleration instead.")
  (acceleration m))

(cl:ensure-generic-function 'control_type-val :lambda-list '(m))
(cl:defmethod control_type-val ((m <ControlCmd>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:control_type-val is deprecated.  Use tod_msgs-msg:control_type instead.")
  (control_type m))

(cl:ensure-generic-function 'remote_flag-val :lambda-list '(m))
(cl:defmethod remote_flag-val ((m <ControlCmd>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:remote_flag-val is deprecated.  Use tod_msgs-msg:remote_flag instead.")
  (remote_flag m))

(cl:ensure-generic-function 'stream_flag-val :lambda-list '(m))
(cl:defmethod stream_flag-val ((m <ControlCmd>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:stream_flag-val is deprecated.  Use tod_msgs-msg:stream_flag instead.")
  (stream_flag m))

(cl:ensure-generic-function 'avm_flag-val :lambda-list '(m))
(cl:defmethod avm_flag-val ((m <ControlCmd>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:avm_flag-val is deprecated.  Use tod_msgs-msg:avm_flag instead.")
  (avm_flag m))

(cl:ensure-generic-function 'parking_flag-val :lambda-list '(m))
(cl:defmethod parking_flag-val ((m <ControlCmd>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:parking_flag-val is deprecated.  Use tod_msgs-msg:parking_flag instead.")
  (parking_flag m))

(cl:ensure-generic-function 'object_flag-val :lambda-list '(m))
(cl:defmethod object_flag-val ((m <ControlCmd>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:object_flag-val is deprecated.  Use tod_msgs-msg:object_flag instead.")
  (object_flag m))

(cl:ensure-generic-function 'aeb_flag-val :lambda-list '(m))
(cl:defmethod aeb_flag-val ((m <ControlCmd>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:aeb_flag-val is deprecated.  Use tod_msgs-msg:aeb_flag instead.")
  (aeb_flag m))

(cl:ensure-generic-function 'cruise_flag-val :lambda-list '(m))
(cl:defmethod cruise_flag-val ((m <ControlCmd>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:cruise_flag-val is deprecated.  Use tod_msgs-msg:cruise_flag instead.")
  (cruise_flag m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<ControlCmd>)))
    "Constants for message type '<ControlCmd>"
  '((:TOD_CONTROL_RAW . 0)
    (:TOD_CONTROL_ACC . 1)
    (:TOD_CONTROL_VEL . 2))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'ControlCmd)))
    "Constants for message type 'ControlCmd"
  '((:TOD_CONTROL_RAW . 0)
    (:TOD_CONTROL_ACC . 1)
    (:TOD_CONTROL_VEL . 2))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ControlCmd>) ostream)
  "Serializes a message object of type '<ControlCmd>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'operator_id))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'operator_id))
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'control) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'shift) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'indicator) ostream)
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'velocity))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'acceleration))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'control_type)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'remote_flag) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'stream_flag) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'avm_flag) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'parking_flag) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'object_flag) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'aeb_flag) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'cruise_flag) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ControlCmd>) istream)
  "Deserializes a message object of type '<ControlCmd>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'operator_id) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'operator_id) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'control) istream)
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'shift) istream)
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'indicator) istream)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'velocity) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'acceleration) (roslisp-utils:decode-single-float-bits bits)))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'control_type)) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'remote_flag) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'stream_flag) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'avm_flag) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'parking_flag) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'object_flag) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'aeb_flag) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'cruise_flag) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ControlCmd>)))
  "Returns string type for a message object of type '<ControlCmd>"
  "tod_msgs/ControlCmd")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ControlCmd)))
  "Returns string type for a message object of type 'ControlCmd"
  "tod_msgs/ControlCmd")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ControlCmd>)))
  "Returns md5sum for a message object of type '<ControlCmd>"
  "b9e0cb0a31e6dcd9e07ba273a3a27e82")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ControlCmd)))
  "Returns md5sum for a message object of type 'ControlCmd"
  "b9e0cb0a31e6dcd9e07ba273a3a27e82")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ControlCmd>)))
  "Returns full string definition for message of type '<ControlCmd>"
  (cl:format cl:nil "uint8 TOD_CONTROL_RAW = 0~%uint8 TOD_CONTROL_ACC = 1~%uint8 TOD_CONTROL_VEL = 2~%~%std_msgs/Header header~%~%string operator_id~%tod_msgs/RawControlCommand control~%tod_msgs/Shift shift~%tod_msgs/TurnSignal indicator~%~%float32 velocity~%float32 acceleration~%~%uint8 control_type~%~%bool remote_flag~%bool stream_flag~%bool avm_flag~%bool parking_flag~%bool object_flag~%bool aeb_flag~%bool cruise_flag~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: tod_msgs/RawControlCommand~%float32 steering_angle~%float32 steering_angle_velocity~%uint8 throttle~%uint8 brake~%================================================================================~%MSG: tod_msgs/Shift~%uint8 PARKING = 0~%uint8 REVERSE = 7~%uint8 NEUTRAL = 6~%uint8 DRIVE   = 5~%~%uint8 data~%================================================================================~%MSG: tod_msgs/TurnSignal~%uint8 NONE = 0~%uint8 LEFT = 1~%uint8 RIGHT = 2~%uint8 HAZARD = 3~%~%uint8 data~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ControlCmd)))
  "Returns full string definition for message of type 'ControlCmd"
  (cl:format cl:nil "uint8 TOD_CONTROL_RAW = 0~%uint8 TOD_CONTROL_ACC = 1~%uint8 TOD_CONTROL_VEL = 2~%~%std_msgs/Header header~%~%string operator_id~%tod_msgs/RawControlCommand control~%tod_msgs/Shift shift~%tod_msgs/TurnSignal indicator~%~%float32 velocity~%float32 acceleration~%~%uint8 control_type~%~%bool remote_flag~%bool stream_flag~%bool avm_flag~%bool parking_flag~%bool object_flag~%bool aeb_flag~%bool cruise_flag~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: tod_msgs/RawControlCommand~%float32 steering_angle~%float32 steering_angle_velocity~%uint8 throttle~%uint8 brake~%================================================================================~%MSG: tod_msgs/Shift~%uint8 PARKING = 0~%uint8 REVERSE = 7~%uint8 NEUTRAL = 6~%uint8 DRIVE   = 5~%~%uint8 data~%================================================================================~%MSG: tod_msgs/TurnSignal~%uint8 NONE = 0~%uint8 LEFT = 1~%uint8 RIGHT = 2~%uint8 HAZARD = 3~%~%uint8 data~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ControlCmd>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     4 (cl:length (cl:slot-value msg 'operator_id))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'control))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'shift))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'indicator))
     4
     4
     1
     1
     1
     1
     1
     1
     1
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ControlCmd>))
  "Converts a ROS message object to a list"
  (cl:list 'ControlCmd
    (cl:cons ':header (header msg))
    (cl:cons ':operator_id (operator_id msg))
    (cl:cons ':control (control msg))
    (cl:cons ':shift (shift msg))
    (cl:cons ':indicator (indicator msg))
    (cl:cons ':velocity (velocity msg))
    (cl:cons ':acceleration (acceleration msg))
    (cl:cons ':control_type (control_type msg))
    (cl:cons ':remote_flag (remote_flag msg))
    (cl:cons ':stream_flag (stream_flag msg))
    (cl:cons ':avm_flag (avm_flag msg))
    (cl:cons ':parking_flag (parking_flag msg))
    (cl:cons ':object_flag (object_flag msg))
    (cl:cons ':aeb_flag (aeb_flag msg))
    (cl:cons ':cruise_flag (cruise_flag msg))
))
