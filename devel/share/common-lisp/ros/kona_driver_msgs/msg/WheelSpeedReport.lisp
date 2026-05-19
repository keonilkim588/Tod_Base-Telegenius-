; Auto-generated. Do not edit!


(cl:in-package kona_driver_msgs-msg)


;//! \htmlinclude WheelSpeedReport.msg.html

(cl:defclass <WheelSpeedReport> (roslisp-msg-protocol:ros-message)
  ((wheel_spd_fl
    :reader wheel_spd_fl
    :initarg :wheel_spd_fl
    :type cl:float
    :initform 0.0)
   (wheel_spd_fr
    :reader wheel_spd_fr
    :initarg :wheel_spd_fr
    :type cl:float
    :initform 0.0)
   (wheel_spd_rl
    :reader wheel_spd_rl
    :initarg :wheel_spd_rl
    :type cl:float
    :initform 0.0)
   (wheel_spd_rr
    :reader wheel_spd_rr
    :initarg :wheel_spd_rr
    :type cl:float
    :initform 0.0))
)

(cl:defclass WheelSpeedReport (<WheelSpeedReport>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <WheelSpeedReport>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'WheelSpeedReport)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name kona_driver_msgs-msg:<WheelSpeedReport> is deprecated: use kona_driver_msgs-msg:WheelSpeedReport instead.")))

(cl:ensure-generic-function 'wheel_spd_fl-val :lambda-list '(m))
(cl:defmethod wheel_spd_fl-val ((m <WheelSpeedReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:wheel_spd_fl-val is deprecated.  Use kona_driver_msgs-msg:wheel_spd_fl instead.")
  (wheel_spd_fl m))

(cl:ensure-generic-function 'wheel_spd_fr-val :lambda-list '(m))
(cl:defmethod wheel_spd_fr-val ((m <WheelSpeedReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:wheel_spd_fr-val is deprecated.  Use kona_driver_msgs-msg:wheel_spd_fr instead.")
  (wheel_spd_fr m))

(cl:ensure-generic-function 'wheel_spd_rl-val :lambda-list '(m))
(cl:defmethod wheel_spd_rl-val ((m <WheelSpeedReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:wheel_spd_rl-val is deprecated.  Use kona_driver_msgs-msg:wheel_spd_rl instead.")
  (wheel_spd_rl m))

(cl:ensure-generic-function 'wheel_spd_rr-val :lambda-list '(m))
(cl:defmethod wheel_spd_rr-val ((m <WheelSpeedReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:wheel_spd_rr-val is deprecated.  Use kona_driver_msgs-msg:wheel_spd_rr instead.")
  (wheel_spd_rr m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <WheelSpeedReport>) ostream)
  "Serializes a message object of type '<WheelSpeedReport>"
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'wheel_spd_fl))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'wheel_spd_fr))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'wheel_spd_rl))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'wheel_spd_rr))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <WheelSpeedReport>) istream)
  "Deserializes a message object of type '<WheelSpeedReport>"
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'wheel_spd_fl) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'wheel_spd_fr) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'wheel_spd_rl) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'wheel_spd_rr) (roslisp-utils:decode-single-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<WheelSpeedReport>)))
  "Returns string type for a message object of type '<WheelSpeedReport>"
  "kona_driver_msgs/WheelSpeedReport")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'WheelSpeedReport)))
  "Returns string type for a message object of type 'WheelSpeedReport"
  "kona_driver_msgs/WheelSpeedReport")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<WheelSpeedReport>)))
  "Returns md5sum for a message object of type '<WheelSpeedReport>"
  "8db5026116994367ec05bf219fbe2316")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'WheelSpeedReport)))
  "Returns md5sum for a message object of type 'WheelSpeedReport"
  "8db5026116994367ec05bf219fbe2316")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<WheelSpeedReport>)))
  "Returns full string definition for message of type '<WheelSpeedReport>"
  (cl:format cl:nil "# std_msgs/Header header~%~%float32 wheel_spd_fl~%float32 wheel_spd_fr~%float32 wheel_spd_rl~%float32 wheel_spd_rr~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'WheelSpeedReport)))
  "Returns full string definition for message of type 'WheelSpeedReport"
  (cl:format cl:nil "# std_msgs/Header header~%~%float32 wheel_spd_fl~%float32 wheel_spd_fr~%float32 wheel_spd_rl~%float32 wheel_spd_rr~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <WheelSpeedReport>))
  (cl:+ 0
     4
     4
     4
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <WheelSpeedReport>))
  "Converts a ROS message object to a list"
  (cl:list 'WheelSpeedReport
    (cl:cons ':wheel_spd_fl (wheel_spd_fl msg))
    (cl:cons ':wheel_spd_fr (wheel_spd_fr msg))
    (cl:cons ':wheel_spd_rl (wheel_spd_rl msg))
    (cl:cons ':wheel_spd_rr (wheel_spd_rr msg))
))
