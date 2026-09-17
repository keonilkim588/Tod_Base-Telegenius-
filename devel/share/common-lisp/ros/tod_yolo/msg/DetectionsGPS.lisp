; Auto-generated. Do not edit!


(cl:in-package tod_yolo-msg)


;//! \htmlinclude DetectionsGPS.msg.html

(cl:defclass <DetectionsGPS> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (vehicle_latitude
    :reader vehicle_latitude
    :initarg :vehicle_latitude
    :type cl:float
    :initform 0.0)
   (vehicle_longitude
    :reader vehicle_longitude
    :initarg :vehicle_longitude
    :type cl:float
    :initform 0.0)
   (vehicle_heading
    :reader vehicle_heading
    :initarg :vehicle_heading
    :type cl:float
    :initform 0.0)
   (objects
    :reader objects
    :initarg :objects
    :type (cl:vector tod_yolo-msg:DetectionGPS)
   :initform (cl:make-array 0 :element-type 'tod_yolo-msg:DetectionGPS :initial-element (cl:make-instance 'tod_yolo-msg:DetectionGPS))))
)

(cl:defclass DetectionsGPS (<DetectionsGPS>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <DetectionsGPS>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'DetectionsGPS)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tod_yolo-msg:<DetectionsGPS> is deprecated: use tod_yolo-msg:DetectionsGPS instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <DetectionsGPS>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_yolo-msg:header-val is deprecated.  Use tod_yolo-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'vehicle_latitude-val :lambda-list '(m))
(cl:defmethod vehicle_latitude-val ((m <DetectionsGPS>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_yolo-msg:vehicle_latitude-val is deprecated.  Use tod_yolo-msg:vehicle_latitude instead.")
  (vehicle_latitude m))

(cl:ensure-generic-function 'vehicle_longitude-val :lambda-list '(m))
(cl:defmethod vehicle_longitude-val ((m <DetectionsGPS>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_yolo-msg:vehicle_longitude-val is deprecated.  Use tod_yolo-msg:vehicle_longitude instead.")
  (vehicle_longitude m))

(cl:ensure-generic-function 'vehicle_heading-val :lambda-list '(m))
(cl:defmethod vehicle_heading-val ((m <DetectionsGPS>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_yolo-msg:vehicle_heading-val is deprecated.  Use tod_yolo-msg:vehicle_heading instead.")
  (vehicle_heading m))

(cl:ensure-generic-function 'objects-val :lambda-list '(m))
(cl:defmethod objects-val ((m <DetectionsGPS>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_yolo-msg:objects-val is deprecated.  Use tod_yolo-msg:objects instead.")
  (objects m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <DetectionsGPS>) ostream)
  "Serializes a message object of type '<DetectionsGPS>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'vehicle_latitude))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'vehicle_longitude))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'vehicle_heading))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'objects))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'objects))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <DetectionsGPS>) istream)
  "Deserializes a message object of type '<DetectionsGPS>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'vehicle_latitude) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'vehicle_longitude) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'vehicle_heading) (roslisp-utils:decode-single-float-bits bits)))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'objects) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'objects)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'tod_yolo-msg:DetectionGPS))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<DetectionsGPS>)))
  "Returns string type for a message object of type '<DetectionsGPS>"
  "tod_yolo/DetectionsGPS")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'DetectionsGPS)))
  "Returns string type for a message object of type 'DetectionsGPS"
  "tod_yolo/DetectionsGPS")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<DetectionsGPS>)))
  "Returns md5sum for a message object of type '<DetectionsGPS>"
  "0ecd399a79509eab8a7cc46644d0b8ae")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'DetectionsGPS)))
  "Returns md5sum for a message object of type 'DetectionsGPS"
  "0ecd399a79509eab8a7cc46644d0b8ae")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<DetectionsGPS>)))
  "Returns full string definition for message of type '<DetectionsGPS>"
  (cl:format cl:nil "std_msgs/Header         header~%float64                 vehicle_latitude~%float64                 vehicle_longitude~%float32                 vehicle_heading~%tod_yolo/DetectionGPS[] objects~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: tod_yolo/DetectionGPS~%string  class_name~%float32 confidence~%float32 world_x~%float32 world_y~%float32 dist~%float64 latitude~%float64 longitude~%float32 heading_deg~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'DetectionsGPS)))
  "Returns full string definition for message of type 'DetectionsGPS"
  (cl:format cl:nil "std_msgs/Header         header~%float64                 vehicle_latitude~%float64                 vehicle_longitude~%float32                 vehicle_heading~%tod_yolo/DetectionGPS[] objects~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: tod_yolo/DetectionGPS~%string  class_name~%float32 confidence~%float32 world_x~%float32 world_y~%float32 dist~%float64 latitude~%float64 longitude~%float32 heading_deg~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <DetectionsGPS>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     8
     8
     4
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'objects) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <DetectionsGPS>))
  "Converts a ROS message object to a list"
  (cl:list 'DetectionsGPS
    (cl:cons ':header (header msg))
    (cl:cons ':vehicle_latitude (vehicle_latitude msg))
    (cl:cons ':vehicle_longitude (vehicle_longitude msg))
    (cl:cons ':vehicle_heading (vehicle_heading msg))
    (cl:cons ':objects (objects msg))
))
