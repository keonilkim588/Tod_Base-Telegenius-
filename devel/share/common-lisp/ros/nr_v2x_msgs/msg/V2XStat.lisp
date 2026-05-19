; Auto-generated. Do not edit!


(cl:in-package nr_v2x_msgs-msg)


;//! \htmlinclude V2XStat.msg.html

(cl:defclass <V2XStat> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (e2e_latency
    :reader e2e_latency
    :initarg :e2e_latency
    :type cl:fixnum
    :initform 0)
   (modem_latency
    :reader modem_latency
    :initarg :modem_latency
    :type cl:fixnum
    :initform 0)
   (distance
    :reader distance
    :initarg :distance
    :type cl:fixnum
    :initform 0)
   (ssov_pdr
    :reader ssov_pdr
    :initarg :ssov_pdr
    :type cl:fixnum
    :initform 0)
   (video_pdr
    :reader video_pdr
    :initarg :video_pdr
    :type (cl:vector cl:fixnum)
   :initform (cl:make-array 0 :element-type 'cl:fixnum :initial-element 0)))
)

(cl:defclass V2XStat (<V2XStat>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <V2XStat>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'V2XStat)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name nr_v2x_msgs-msg:<V2XStat> is deprecated: use nr_v2x_msgs-msg:V2XStat instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <V2XStat>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:header-val is deprecated.  Use nr_v2x_msgs-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'e2e_latency-val :lambda-list '(m))
(cl:defmethod e2e_latency-val ((m <V2XStat>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:e2e_latency-val is deprecated.  Use nr_v2x_msgs-msg:e2e_latency instead.")
  (e2e_latency m))

(cl:ensure-generic-function 'modem_latency-val :lambda-list '(m))
(cl:defmethod modem_latency-val ((m <V2XStat>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:modem_latency-val is deprecated.  Use nr_v2x_msgs-msg:modem_latency instead.")
  (modem_latency m))

(cl:ensure-generic-function 'distance-val :lambda-list '(m))
(cl:defmethod distance-val ((m <V2XStat>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:distance-val is deprecated.  Use nr_v2x_msgs-msg:distance instead.")
  (distance m))

(cl:ensure-generic-function 'ssov_pdr-val :lambda-list '(m))
(cl:defmethod ssov_pdr-val ((m <V2XStat>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:ssov_pdr-val is deprecated.  Use nr_v2x_msgs-msg:ssov_pdr instead.")
  (ssov_pdr m))

(cl:ensure-generic-function 'video_pdr-val :lambda-list '(m))
(cl:defmethod video_pdr-val ((m <V2XStat>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:video_pdr-val is deprecated.  Use nr_v2x_msgs-msg:video_pdr instead.")
  (video_pdr m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <V2XStat>) ostream)
  "Serializes a message object of type '<V2XStat>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'e2e_latency)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'e2e_latency)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'modem_latency)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'modem_latency)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'distance)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'distance)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'ssov_pdr)) ostream)
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'video_pdr))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:write-byte (cl:ldb (cl:byte 8 0) ele) ostream))
   (cl:slot-value msg 'video_pdr))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <V2XStat>) istream)
  "Deserializes a message object of type '<V2XStat>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'e2e_latency)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'e2e_latency)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'modem_latency)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'modem_latency)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'distance)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'distance)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'ssov_pdr)) (cl:read-byte istream))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'video_pdr) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'video_pdr)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:aref vals i)) (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<V2XStat>)))
  "Returns string type for a message object of type '<V2XStat>"
  "nr_v2x_msgs/V2XStat")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'V2XStat)))
  "Returns string type for a message object of type 'V2XStat"
  "nr_v2x_msgs/V2XStat")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<V2XStat>)))
  "Returns md5sum for a message object of type '<V2XStat>"
  "cccac0d7f02b328c43b518a7b85e0ab0")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'V2XStat)))
  "Returns md5sum for a message object of type 'V2XStat"
  "cccac0d7f02b328c43b518a7b85e0ab0")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<V2XStat>)))
  "Returns full string definition for message of type '<V2XStat>"
  (cl:format cl:nil "std_msgs/Header header~%uint16 e2e_latency~%uint16 modem_latency~%uint16 distance~%uint8 ssov_pdr~%uint8[] video_pdr~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'V2XStat)))
  "Returns full string definition for message of type 'V2XStat"
  (cl:format cl:nil "std_msgs/Header header~%uint16 e2e_latency~%uint16 modem_latency~%uint16 distance~%uint8 ssov_pdr~%uint8[] video_pdr~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <V2XStat>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     2
     2
     2
     1
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'video_pdr) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 1)))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <V2XStat>))
  "Converts a ROS message object to a list"
  (cl:list 'V2XStat
    (cl:cons ':header (header msg))
    (cl:cons ':e2e_latency (e2e_latency msg))
    (cl:cons ':modem_latency (modem_latency msg))
    (cl:cons ':distance (distance msg))
    (cl:cons ':ssov_pdr (ssov_pdr msg))
    (cl:cons ':video_pdr (video_pdr msg))
))
