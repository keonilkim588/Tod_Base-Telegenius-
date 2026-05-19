; Auto-generated. Do not edit!


(cl:in-package tod_msgs-msg)


;//! \htmlinclude Status.msg.html

(cl:defclass <Status> (roslisp-msg-protocol:ros-message)
  ((mode_status
    :reader mode_status
    :initarg :mode_status
    :type cl:fixnum
    :initform 0)
   (operator_header
    :reader operator_header
    :initarg :operator_header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (operator_input_device
    :reader operator_input_device
    :initarg :operator_input_device
    :type cl:fixnum
    :initform 0)
   (operator_broker_ip_address
    :reader operator_broker_ip_address
    :initarg :operator_broker_ip_address
    :type cl:string
    :initform "")
   (operator_ip_address
    :reader operator_ip_address
    :initarg :operator_ip_address
    :type cl:string
    :initform "")
   (operator_control_mode
    :reader operator_control_mode
    :initarg :operator_control_mode
    :type cl:fixnum
    :initform 0)
   (operator_video_mode
    :reader operator_video_mode
    :initarg :operator_video_mode
    :type cl:fixnum
    :initform 0)
   (tod_status
    :reader tod_status
    :initarg :tod_status
    :type cl:fixnum
    :initform 0)
   (oper_lat
    :reader oper_lat
    :initarg :oper_lat
    :type cl:float
    :initform 0.0)
   (oper_long
    :reader oper_long
    :initarg :oper_long
    :type cl:float
    :initform 0.0)
   (max_velocity
    :reader max_velocity
    :initarg :max_velocity
    :type cl:fixnum
    :initform 0)
   (vehicle_header
    :reader vehicle_header
    :initarg :vehicle_header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (vehicle_ip_address
    :reader vehicle_ip_address
    :initarg :vehicle_ip_address
    :type cl:string
    :initform "")
   (vehicle_emergency_stop_released
    :reader vehicle_emergency_stop_released
    :initarg :vehicle_emergency_stop_released
    :type cl:fixnum
    :initform 0)
   (vehicle_lat_control_status
    :reader vehicle_lat_control_status
    :initarg :vehicle_lat_control_status
    :type cl:fixnum
    :initform 0)
   (vehicle_lon_control_status
    :reader vehicle_lon_control_status
    :initarg :vehicle_lon_control_status
    :type cl:fixnum
    :initform 0))
)

(cl:defclass Status (<Status>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Status>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Status)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tod_msgs-msg:<Status> is deprecated: use tod_msgs-msg:Status instead.")))

(cl:ensure-generic-function 'mode_status-val :lambda-list '(m))
(cl:defmethod mode_status-val ((m <Status>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:mode_status-val is deprecated.  Use tod_msgs-msg:mode_status instead.")
  (mode_status m))

(cl:ensure-generic-function 'operator_header-val :lambda-list '(m))
(cl:defmethod operator_header-val ((m <Status>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:operator_header-val is deprecated.  Use tod_msgs-msg:operator_header instead.")
  (operator_header m))

(cl:ensure-generic-function 'operator_input_device-val :lambda-list '(m))
(cl:defmethod operator_input_device-val ((m <Status>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:operator_input_device-val is deprecated.  Use tod_msgs-msg:operator_input_device instead.")
  (operator_input_device m))

(cl:ensure-generic-function 'operator_broker_ip_address-val :lambda-list '(m))
(cl:defmethod operator_broker_ip_address-val ((m <Status>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:operator_broker_ip_address-val is deprecated.  Use tod_msgs-msg:operator_broker_ip_address instead.")
  (operator_broker_ip_address m))

(cl:ensure-generic-function 'operator_ip_address-val :lambda-list '(m))
(cl:defmethod operator_ip_address-val ((m <Status>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:operator_ip_address-val is deprecated.  Use tod_msgs-msg:operator_ip_address instead.")
  (operator_ip_address m))

(cl:ensure-generic-function 'operator_control_mode-val :lambda-list '(m))
(cl:defmethod operator_control_mode-val ((m <Status>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:operator_control_mode-val is deprecated.  Use tod_msgs-msg:operator_control_mode instead.")
  (operator_control_mode m))

(cl:ensure-generic-function 'operator_video_mode-val :lambda-list '(m))
(cl:defmethod operator_video_mode-val ((m <Status>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:operator_video_mode-val is deprecated.  Use tod_msgs-msg:operator_video_mode instead.")
  (operator_video_mode m))

(cl:ensure-generic-function 'tod_status-val :lambda-list '(m))
(cl:defmethod tod_status-val ((m <Status>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:tod_status-val is deprecated.  Use tod_msgs-msg:tod_status instead.")
  (tod_status m))

(cl:ensure-generic-function 'oper_lat-val :lambda-list '(m))
(cl:defmethod oper_lat-val ((m <Status>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:oper_lat-val is deprecated.  Use tod_msgs-msg:oper_lat instead.")
  (oper_lat m))

(cl:ensure-generic-function 'oper_long-val :lambda-list '(m))
(cl:defmethod oper_long-val ((m <Status>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:oper_long-val is deprecated.  Use tod_msgs-msg:oper_long instead.")
  (oper_long m))

(cl:ensure-generic-function 'max_velocity-val :lambda-list '(m))
(cl:defmethod max_velocity-val ((m <Status>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:max_velocity-val is deprecated.  Use tod_msgs-msg:max_velocity instead.")
  (max_velocity m))

(cl:ensure-generic-function 'vehicle_header-val :lambda-list '(m))
(cl:defmethod vehicle_header-val ((m <Status>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:vehicle_header-val is deprecated.  Use tod_msgs-msg:vehicle_header instead.")
  (vehicle_header m))

(cl:ensure-generic-function 'vehicle_ip_address-val :lambda-list '(m))
(cl:defmethod vehicle_ip_address-val ((m <Status>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:vehicle_ip_address-val is deprecated.  Use tod_msgs-msg:vehicle_ip_address instead.")
  (vehicle_ip_address m))

(cl:ensure-generic-function 'vehicle_emergency_stop_released-val :lambda-list '(m))
(cl:defmethod vehicle_emergency_stop_released-val ((m <Status>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:vehicle_emergency_stop_released-val is deprecated.  Use tod_msgs-msg:vehicle_emergency_stop_released instead.")
  (vehicle_emergency_stop_released m))

(cl:ensure-generic-function 'vehicle_lat_control_status-val :lambda-list '(m))
(cl:defmethod vehicle_lat_control_status-val ((m <Status>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:vehicle_lat_control_status-val is deprecated.  Use tod_msgs-msg:vehicle_lat_control_status instead.")
  (vehicle_lat_control_status m))

(cl:ensure-generic-function 'vehicle_lon_control_status-val :lambda-list '(m))
(cl:defmethod vehicle_lon_control_status-val ((m <Status>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:vehicle_lon_control_status-val is deprecated.  Use tod_msgs-msg:vehicle_lon_control_status instead.")
  (vehicle_lon_control_status m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<Status>)))
    "Constants for message type '<Status>"
  '((:CONTROL_MODE_DIRECT . 0)
    (:CONTROL_MODE_INDIRECT . 1)
    (:VIDEO_CONTROL_MODE_SINGLE . 0)
    (:VIDEO_CONTROL_MODE_MULTIPLE . 1)
    (:TOD_STATUS_IDLE . 0)
    (:TOD_STATUS_UPLINK_ONLY . 1)
    (:TOD_STATUS_TELEOPERATION . 2))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'Status)))
    "Constants for message type 'Status"
  '((:CONTROL_MODE_DIRECT . 0)
    (:CONTROL_MODE_INDIRECT . 1)
    (:VIDEO_CONTROL_MODE_SINGLE . 0)
    (:VIDEO_CONTROL_MODE_MULTIPLE . 1)
    (:TOD_STATUS_IDLE . 0)
    (:TOD_STATUS_UPLINK_ONLY . 1)
    (:TOD_STATUS_TELEOPERATION . 2))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Status>) ostream)
  "Serializes a message object of type '<Status>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'mode_status)) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'operator_header) ostream)
  (cl:let* ((signed (cl:slot-value msg 'operator_input_device)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'operator_broker_ip_address))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'operator_broker_ip_address))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'operator_ip_address))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'operator_ip_address))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'operator_control_mode)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'operator_video_mode)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'tod_status)) ostream)
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'oper_lat))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'oper_long))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'max_velocity)) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'vehicle_header) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'vehicle_ip_address))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'vehicle_ip_address))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'vehicle_emergency_stop_released)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'vehicle_lat_control_status)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'vehicle_lon_control_status)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Status>) istream)
  "Deserializes a message object of type '<Status>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'mode_status)) (cl:read-byte istream))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'operator_header) istream)
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'operator_input_device) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'operator_broker_ip_address) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'operator_broker_ip_address) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'operator_ip_address) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'operator_ip_address) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'operator_control_mode)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'operator_video_mode)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'tod_status)) (cl:read-byte istream))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'oper_lat) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'oper_long) (roslisp-utils:decode-single-float-bits bits)))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'max_velocity)) (cl:read-byte istream))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'vehicle_header) istream)
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'vehicle_ip_address) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'vehicle_ip_address) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'vehicle_emergency_stop_released)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'vehicle_lat_control_status)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'vehicle_lon_control_status)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Status>)))
  "Returns string type for a message object of type '<Status>"
  "tod_msgs/Status")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Status)))
  "Returns string type for a message object of type 'Status"
  "tod_msgs/Status")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Status>)))
  "Returns md5sum for a message object of type '<Status>"
  "8f62d7bcb8de415ae4245d54cecfea15")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Status)))
  "Returns md5sum for a message object of type 'Status"
  "8f62d7bcb8de415ae4245d54cecfea15")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Status>)))
  "Returns full string definition for message of type '<Status>"
  (cl:format cl:nil "uint8 CONTROL_MODE_DIRECT = 0~%uint8 CONTROL_MODE_INDIRECT = 1~%~%uint8 VIDEO_CONTROL_MODE_SINGLE = 0~%uint8 VIDEO_CONTROL_MODE_MULTIPLE = 1~%~%uint8 TOD_STATUS_IDLE = 0~%uint8 TOD_STATUS_UPLINK_ONLY = 1~%uint8 TOD_STATUS_TELEOPERATION = 2~%~%uint8 mode_status~%std_msgs/Header operator_header~%~%int8 operator_input_device                 # Details at include/tod_msgs/inputDevice.h~%~%string operator_broker_ip_address~%string operator_ip_address~%~%uint8 operator_control_mode~%uint8 operator_video_mode~%~%uint8 tod_status~%~%float32 oper_lat~%float32 oper_long~%~%uint8 max_velocity~%~%std_msgs/Header vehicle_header~%~%string vehicle_ip_address~%~%uint8 vehicle_emergency_stop_released~%uint8 vehicle_lat_control_status      ~%uint8 vehicle_lon_control_status~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Status)))
  "Returns full string definition for message of type 'Status"
  (cl:format cl:nil "uint8 CONTROL_MODE_DIRECT = 0~%uint8 CONTROL_MODE_INDIRECT = 1~%~%uint8 VIDEO_CONTROL_MODE_SINGLE = 0~%uint8 VIDEO_CONTROL_MODE_MULTIPLE = 1~%~%uint8 TOD_STATUS_IDLE = 0~%uint8 TOD_STATUS_UPLINK_ONLY = 1~%uint8 TOD_STATUS_TELEOPERATION = 2~%~%uint8 mode_status~%std_msgs/Header operator_header~%~%int8 operator_input_device                 # Details at include/tod_msgs/inputDevice.h~%~%string operator_broker_ip_address~%string operator_ip_address~%~%uint8 operator_control_mode~%uint8 operator_video_mode~%~%uint8 tod_status~%~%float32 oper_lat~%float32 oper_long~%~%uint8 max_velocity~%~%std_msgs/Header vehicle_header~%~%string vehicle_ip_address~%~%uint8 vehicle_emergency_stop_released~%uint8 vehicle_lat_control_status      ~%uint8 vehicle_lon_control_status~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Status>))
  (cl:+ 0
     1
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'operator_header))
     1
     4 (cl:length (cl:slot-value msg 'operator_broker_ip_address))
     4 (cl:length (cl:slot-value msg 'operator_ip_address))
     1
     1
     1
     4
     4
     1
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'vehicle_header))
     4 (cl:length (cl:slot-value msg 'vehicle_ip_address))
     1
     1
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Status>))
  "Converts a ROS message object to a list"
  (cl:list 'Status
    (cl:cons ':mode_status (mode_status msg))
    (cl:cons ':operator_header (operator_header msg))
    (cl:cons ':operator_input_device (operator_input_device msg))
    (cl:cons ':operator_broker_ip_address (operator_broker_ip_address msg))
    (cl:cons ':operator_ip_address (operator_ip_address msg))
    (cl:cons ':operator_control_mode (operator_control_mode msg))
    (cl:cons ':operator_video_mode (operator_video_mode msg))
    (cl:cons ':tod_status (tod_status msg))
    (cl:cons ':oper_lat (oper_lat msg))
    (cl:cons ':oper_long (oper_long msg))
    (cl:cons ':max_velocity (max_velocity msg))
    (cl:cons ':vehicle_header (vehicle_header msg))
    (cl:cons ':vehicle_ip_address (vehicle_ip_address msg))
    (cl:cons ':vehicle_emergency_stop_released (vehicle_emergency_stop_released msg))
    (cl:cons ':vehicle_lat_control_status (vehicle_lat_control_status msg))
    (cl:cons ':vehicle_lon_control_status (vehicle_lon_control_status msg))
))
