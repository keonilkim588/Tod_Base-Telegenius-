; Auto-generated. Do not edit!


(cl:in-package kona_driver_msgs-msg)


;//! \htmlinclude PrimaryCommand.msg.html

(cl:defclass <PrimaryCommand> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (steer_angle_target
    :reader steer_angle_target
    :initarg :steer_angle_target
    :type cl:integer
    :initform 0)
   (accel_dec_cmd
    :reader accel_dec_cmd
    :initarg :accel_dec_cmd
    :type cl:float
    :initform 0.0)
   (checksum_157
    :reader checksum_157
    :initarg :checksum_157
    :type cl:fixnum
    :initform 0))
)

(cl:defclass PrimaryCommand (<PrimaryCommand>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <PrimaryCommand>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'PrimaryCommand)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name kona_driver_msgs-msg:<PrimaryCommand> is deprecated: use kona_driver_msgs-msg:PrimaryCommand instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <PrimaryCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:header-val is deprecated.  Use kona_driver_msgs-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'steer_angle_target-val :lambda-list '(m))
(cl:defmethod steer_angle_target-val ((m <PrimaryCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:steer_angle_target-val is deprecated.  Use kona_driver_msgs-msg:steer_angle_target instead.")
  (steer_angle_target m))

(cl:ensure-generic-function 'accel_dec_cmd-val :lambda-list '(m))
(cl:defmethod accel_dec_cmd-val ((m <PrimaryCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:accel_dec_cmd-val is deprecated.  Use kona_driver_msgs-msg:accel_dec_cmd instead.")
  (accel_dec_cmd m))

(cl:ensure-generic-function 'checksum_157-val :lambda-list '(m))
(cl:defmethod checksum_157-val ((m <PrimaryCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:checksum_157-val is deprecated.  Use kona_driver_msgs-msg:checksum_157 instead.")
  (checksum_157 m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <PrimaryCommand>) ostream)
  "Serializes a message object of type '<PrimaryCommand>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:let* ((signed (cl:slot-value msg 'steer_angle_target)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'accel_dec_cmd))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'checksum_157)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <PrimaryCommand>) istream)
  "Deserializes a message object of type '<PrimaryCommand>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'steer_angle_target) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'accel_dec_cmd) (roslisp-utils:decode-single-float-bits bits)))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'checksum_157)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<PrimaryCommand>)))
  "Returns string type for a message object of type '<PrimaryCommand>"
  "kona_driver_msgs/PrimaryCommand")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'PrimaryCommand)))
  "Returns string type for a message object of type 'PrimaryCommand"
  "kona_driver_msgs/PrimaryCommand")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<PrimaryCommand>)))
  "Returns md5sum for a message object of type '<PrimaryCommand>"
  "64d7fc0c72940a4c5bacb018243dad0e")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'PrimaryCommand)))
  "Returns md5sum for a message object of type 'PrimaryCommand"
  "64d7fc0c72940a4c5bacb018243dad0e")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<PrimaryCommand>)))
  "Returns full string definition for message of type '<PrimaryCommand>"
  (cl:format cl:nil "std_msgs/Header header~%~%int32 steer_angle_target~%float32 accel_dec_cmd~%uint8 checksum_157~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'PrimaryCommand)))
  "Returns full string definition for message of type 'PrimaryCommand"
  (cl:format cl:nil "std_msgs/Header header~%~%int32 steer_angle_target~%float32 accel_dec_cmd~%uint8 checksum_157~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <PrimaryCommand>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     4
     4
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <PrimaryCommand>))
  "Converts a ROS message object to a list"
  (cl:list 'PrimaryCommand
    (cl:cons ':header (header msg))
    (cl:cons ':steer_angle_target (steer_angle_target msg))
    (cl:cons ':accel_dec_cmd (accel_dec_cmd msg))
    (cl:cons ':checksum_157 (checksum_157 msg))
))
