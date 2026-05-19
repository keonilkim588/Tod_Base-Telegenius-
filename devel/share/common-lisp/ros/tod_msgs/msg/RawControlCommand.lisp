; Auto-generated. Do not edit!


(cl:in-package tod_msgs-msg)


;//! \htmlinclude RawControlCommand.msg.html

(cl:defclass <RawControlCommand> (roslisp-msg-protocol:ros-message)
  ((steering_angle
    :reader steering_angle
    :initarg :steering_angle
    :type cl:float
    :initform 0.0)
   (steering_angle_velocity
    :reader steering_angle_velocity
    :initarg :steering_angle_velocity
    :type cl:float
    :initform 0.0)
   (throttle
    :reader throttle
    :initarg :throttle
    :type cl:fixnum
    :initform 0)
   (brake
    :reader brake
    :initarg :brake
    :type cl:fixnum
    :initform 0))
)

(cl:defclass RawControlCommand (<RawControlCommand>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <RawControlCommand>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'RawControlCommand)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tod_msgs-msg:<RawControlCommand> is deprecated: use tod_msgs-msg:RawControlCommand instead.")))

(cl:ensure-generic-function 'steering_angle-val :lambda-list '(m))
(cl:defmethod steering_angle-val ((m <RawControlCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:steering_angle-val is deprecated.  Use tod_msgs-msg:steering_angle instead.")
  (steering_angle m))

(cl:ensure-generic-function 'steering_angle_velocity-val :lambda-list '(m))
(cl:defmethod steering_angle_velocity-val ((m <RawControlCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:steering_angle_velocity-val is deprecated.  Use tod_msgs-msg:steering_angle_velocity instead.")
  (steering_angle_velocity m))

(cl:ensure-generic-function 'throttle-val :lambda-list '(m))
(cl:defmethod throttle-val ((m <RawControlCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:throttle-val is deprecated.  Use tod_msgs-msg:throttle instead.")
  (throttle m))

(cl:ensure-generic-function 'brake-val :lambda-list '(m))
(cl:defmethod brake-val ((m <RawControlCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:brake-val is deprecated.  Use tod_msgs-msg:brake instead.")
  (brake m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <RawControlCommand>) ostream)
  "Serializes a message object of type '<RawControlCommand>"
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'steering_angle))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'steering_angle_velocity))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'throttle)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'brake)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <RawControlCommand>) istream)
  "Deserializes a message object of type '<RawControlCommand>"
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'steering_angle) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'steering_angle_velocity) (roslisp-utils:decode-single-float-bits bits)))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'throttle)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'brake)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<RawControlCommand>)))
  "Returns string type for a message object of type '<RawControlCommand>"
  "tod_msgs/RawControlCommand")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'RawControlCommand)))
  "Returns string type for a message object of type 'RawControlCommand"
  "tod_msgs/RawControlCommand")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<RawControlCommand>)))
  "Returns md5sum for a message object of type '<RawControlCommand>"
  "c4bf13da7f8b7961f4e3fb9609195ffd")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'RawControlCommand)))
  "Returns md5sum for a message object of type 'RawControlCommand"
  "c4bf13da7f8b7961f4e3fb9609195ffd")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<RawControlCommand>)))
  "Returns full string definition for message of type '<RawControlCommand>"
  (cl:format cl:nil "float32 steering_angle~%float32 steering_angle_velocity~%uint8 throttle~%uint8 brake~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'RawControlCommand)))
  "Returns full string definition for message of type 'RawControlCommand"
  (cl:format cl:nil "float32 steering_angle~%float32 steering_angle_velocity~%uint8 throttle~%uint8 brake~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <RawControlCommand>))
  (cl:+ 0
     4
     4
     1
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <RawControlCommand>))
  "Converts a ROS message object to a list"
  (cl:list 'RawControlCommand
    (cl:cons ':steering_angle (steering_angle msg))
    (cl:cons ':steering_angle_velocity (steering_angle_velocity msg))
    (cl:cons ':throttle (throttle msg))
    (cl:cons ':brake (brake msg))
))
