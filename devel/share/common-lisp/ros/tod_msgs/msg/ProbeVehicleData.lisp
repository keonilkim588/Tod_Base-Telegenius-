; Auto-generated. Do not edit!


(cl:in-package tod_msgs-msg)


;//! \htmlinclude ProbeVehicleData.msg.html

(cl:defclass <ProbeVehicleData> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (vehicle_name
    :reader vehicle_name
    :initarg :vehicle_name
    :type cl:string
    :initform "")
   (vehicle_id
    :reader vehicle_id
    :initarg :vehicle_id
    :type cl:string
    :initform "")
   (vehicle_type
    :reader vehicle_type
    :initarg :vehicle_type
    :type cl:fixnum
    :initform 0)
   (longitude
    :reader longitude
    :initarg :longitude
    :type cl:float
    :initform 0.0)
   (latitude
    :reader latitude
    :initarg :latitude
    :type cl:float
    :initform 0.0)
   (altitude
    :reader altitude
    :initarg :altitude
    :type cl:float
    :initform 0.0)
   (heading
    :reader heading
    :initarg :heading
    :type cl:float
    :initform 0.0)
   (steering_wheel
    :reader steering_wheel
    :initarg :steering_wheel
    :type cl:float
    :initform 0.0)
   (acceleration
    :reader acceleration
    :initarg :acceleration
    :type cl:float
    :initform 0.0)
   (velocity
    :reader velocity
    :initarg :velocity
    :type cl:fixnum
    :initform 0)
   (gear_status
    :reader gear_status
    :initarg :gear_status
    :type cl:fixnum
    :initform 0)
   (vehicle_mile
    :reader vehicle_mile
    :initarg :vehicle_mile
    :type cl:fixnum
    :initform 0)
   (vehicle_mode_status
    :reader vehicle_mode_status
    :initarg :vehicle_mode_status
    :type cl:fixnum
    :initform 0)
   (gnss_status
    :reader gnss_status
    :initarg :gnss_status
    :type cl:fixnum
    :initform 0)
   (camera_status
    :reader camera_status
    :initarg :camera_status
    :type (cl:vector cl:fixnum)
   :initform (cl:make-array 0 :element-type 'cl:fixnum :initial-element 0)))
)

(cl:defclass ProbeVehicleData (<ProbeVehicleData>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ProbeVehicleData>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ProbeVehicleData)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tod_msgs-msg:<ProbeVehicleData> is deprecated: use tod_msgs-msg:ProbeVehicleData instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <ProbeVehicleData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:header-val is deprecated.  Use tod_msgs-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'vehicle_name-val :lambda-list '(m))
(cl:defmethod vehicle_name-val ((m <ProbeVehicleData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:vehicle_name-val is deprecated.  Use tod_msgs-msg:vehicle_name instead.")
  (vehicle_name m))

(cl:ensure-generic-function 'vehicle_id-val :lambda-list '(m))
(cl:defmethod vehicle_id-val ((m <ProbeVehicleData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:vehicle_id-val is deprecated.  Use tod_msgs-msg:vehicle_id instead.")
  (vehicle_id m))

(cl:ensure-generic-function 'vehicle_type-val :lambda-list '(m))
(cl:defmethod vehicle_type-val ((m <ProbeVehicleData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:vehicle_type-val is deprecated.  Use tod_msgs-msg:vehicle_type instead.")
  (vehicle_type m))

(cl:ensure-generic-function 'longitude-val :lambda-list '(m))
(cl:defmethod longitude-val ((m <ProbeVehicleData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:longitude-val is deprecated.  Use tod_msgs-msg:longitude instead.")
  (longitude m))

(cl:ensure-generic-function 'latitude-val :lambda-list '(m))
(cl:defmethod latitude-val ((m <ProbeVehicleData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:latitude-val is deprecated.  Use tod_msgs-msg:latitude instead.")
  (latitude m))

(cl:ensure-generic-function 'altitude-val :lambda-list '(m))
(cl:defmethod altitude-val ((m <ProbeVehicleData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:altitude-val is deprecated.  Use tod_msgs-msg:altitude instead.")
  (altitude m))

(cl:ensure-generic-function 'heading-val :lambda-list '(m))
(cl:defmethod heading-val ((m <ProbeVehicleData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:heading-val is deprecated.  Use tod_msgs-msg:heading instead.")
  (heading m))

(cl:ensure-generic-function 'steering_wheel-val :lambda-list '(m))
(cl:defmethod steering_wheel-val ((m <ProbeVehicleData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:steering_wheel-val is deprecated.  Use tod_msgs-msg:steering_wheel instead.")
  (steering_wheel m))

(cl:ensure-generic-function 'acceleration-val :lambda-list '(m))
(cl:defmethod acceleration-val ((m <ProbeVehicleData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:acceleration-val is deprecated.  Use tod_msgs-msg:acceleration instead.")
  (acceleration m))

(cl:ensure-generic-function 'velocity-val :lambda-list '(m))
(cl:defmethod velocity-val ((m <ProbeVehicleData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:velocity-val is deprecated.  Use tod_msgs-msg:velocity instead.")
  (velocity m))

(cl:ensure-generic-function 'gear_status-val :lambda-list '(m))
(cl:defmethod gear_status-val ((m <ProbeVehicleData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:gear_status-val is deprecated.  Use tod_msgs-msg:gear_status instead.")
  (gear_status m))

(cl:ensure-generic-function 'vehicle_mile-val :lambda-list '(m))
(cl:defmethod vehicle_mile-val ((m <ProbeVehicleData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:vehicle_mile-val is deprecated.  Use tod_msgs-msg:vehicle_mile instead.")
  (vehicle_mile m))

(cl:ensure-generic-function 'vehicle_mode_status-val :lambda-list '(m))
(cl:defmethod vehicle_mode_status-val ((m <ProbeVehicleData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:vehicle_mode_status-val is deprecated.  Use tod_msgs-msg:vehicle_mode_status instead.")
  (vehicle_mode_status m))

(cl:ensure-generic-function 'gnss_status-val :lambda-list '(m))
(cl:defmethod gnss_status-val ((m <ProbeVehicleData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:gnss_status-val is deprecated.  Use tod_msgs-msg:gnss_status instead.")
  (gnss_status m))

(cl:ensure-generic-function 'camera_status-val :lambda-list '(m))
(cl:defmethod camera_status-val ((m <ProbeVehicleData>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:camera_status-val is deprecated.  Use tod_msgs-msg:camera_status instead.")
  (camera_status m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ProbeVehicleData>) ostream)
  "Serializes a message object of type '<ProbeVehicleData>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'vehicle_name))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'vehicle_name))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'vehicle_id))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'vehicle_id))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'vehicle_type)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'vehicle_type)) ostream)
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'longitude))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'latitude))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'altitude))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'heading))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'steering_wheel))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'acceleration))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'velocity)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'gear_status)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'vehicle_mile)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'vehicle_mile)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'vehicle_mode_status)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'gnss_status)) ostream)
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'camera_status))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:write-byte (cl:ldb (cl:byte 8 0) ele) ostream))
   (cl:slot-value msg 'camera_status))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ProbeVehicleData>) istream)
  "Deserializes a message object of type '<ProbeVehicleData>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'vehicle_name) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'vehicle_name) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'vehicle_id) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'vehicle_id) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'vehicle_type)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'vehicle_type)) (cl:read-byte istream))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'longitude) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'latitude) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'altitude) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'heading) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'steering_wheel) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'acceleration) (roslisp-utils:decode-single-float-bits bits)))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'velocity)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'gear_status)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'vehicle_mile)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'vehicle_mile)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'vehicle_mode_status)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'gnss_status)) (cl:read-byte istream))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'camera_status) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'camera_status)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:aref vals i)) (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ProbeVehicleData>)))
  "Returns string type for a message object of type '<ProbeVehicleData>"
  "tod_msgs/ProbeVehicleData")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ProbeVehicleData)))
  "Returns string type for a message object of type 'ProbeVehicleData"
  "tod_msgs/ProbeVehicleData")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ProbeVehicleData>)))
  "Returns md5sum for a message object of type '<ProbeVehicleData>"
  "71a35d1fe778723aa6de7ac75e54c2aa")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ProbeVehicleData)))
  "Returns md5sum for a message object of type 'ProbeVehicleData"
  "71a35d1fe778723aa6de7ac75e54c2aa")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ProbeVehicleData>)))
  "Returns full string definition for message of type '<ProbeVehicleData>"
  (cl:format cl:nil "std_msgs/Header header~%~%# #probe ID~%string vehicle_name~%string vehicle_id~%~%#vehicle type~%uint16 vehicle_type~%~%#vehicle status~%float64 longitude~%float64 latitude~%float32 altitude~%float32 heading~%~%float32 steering_wheel~%float32 acceleration~%uint8 velocity~%~%uint8 gear_status~%~%uint16 vehicle_mile~%~%uint8 vehicle_mode_status~%# uint8 acc_status~%# uint8 steer_status~%~%#sensor status~%uint8 gnss_status~%uint8[] camera_status~%# uint8[] lidar_status~%# uint8[] radar_status~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ProbeVehicleData)))
  "Returns full string definition for message of type 'ProbeVehicleData"
  (cl:format cl:nil "std_msgs/Header header~%~%# #probe ID~%string vehicle_name~%string vehicle_id~%~%#vehicle type~%uint16 vehicle_type~%~%#vehicle status~%float64 longitude~%float64 latitude~%float32 altitude~%float32 heading~%~%float32 steering_wheel~%float32 acceleration~%uint8 velocity~%~%uint8 gear_status~%~%uint16 vehicle_mile~%~%uint8 vehicle_mode_status~%# uint8 acc_status~%# uint8 steer_status~%~%#sensor status~%uint8 gnss_status~%uint8[] camera_status~%# uint8[] lidar_status~%# uint8[] radar_status~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ProbeVehicleData>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     4 (cl:length (cl:slot-value msg 'vehicle_name))
     4 (cl:length (cl:slot-value msg 'vehicle_id))
     2
     8
     8
     4
     4
     4
     4
     1
     1
     2
     1
     1
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'camera_status) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 1)))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ProbeVehicleData>))
  "Converts a ROS message object to a list"
  (cl:list 'ProbeVehicleData
    (cl:cons ':header (header msg))
    (cl:cons ':vehicle_name (vehicle_name msg))
    (cl:cons ':vehicle_id (vehicle_id msg))
    (cl:cons ':vehicle_type (vehicle_type msg))
    (cl:cons ':longitude (longitude msg))
    (cl:cons ':latitude (latitude msg))
    (cl:cons ':altitude (altitude msg))
    (cl:cons ':heading (heading msg))
    (cl:cons ':steering_wheel (steering_wheel msg))
    (cl:cons ':acceleration (acceleration msg))
    (cl:cons ':velocity (velocity msg))
    (cl:cons ':gear_status (gear_status msg))
    (cl:cons ':vehicle_mile (vehicle_mile msg))
    (cl:cons ':vehicle_mode_status (vehicle_mode_status msg))
    (cl:cons ':gnss_status (gnss_status msg))
    (cl:cons ':camera_status (camera_status msg))
))
