; Auto-generated. Do not edit!


(cl:in-package kona_driver_msgs-msg)


;//! \htmlinclude GearReport.msg.html

(cl:defclass <GearReport> (roslisp-msg-protocol:ros-message)
  ((gear_current
    :reader gear_current
    :initarg :gear_current
    :type cl:fixnum
    :initform 0)
   (gear_cmd
    :reader gear_cmd
    :initarg :gear_cmd
    :type cl:fixnum
    :initform 0)
   (gear_control_status
    :reader gear_control_status
    :initarg :gear_control_status
    :type cl:fixnum
    :initform 0))
)

(cl:defclass GearReport (<GearReport>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <GearReport>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'GearReport)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name kona_driver_msgs-msg:<GearReport> is deprecated: use kona_driver_msgs-msg:GearReport instead.")))

(cl:ensure-generic-function 'gear_current-val :lambda-list '(m))
(cl:defmethod gear_current-val ((m <GearReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:gear_current-val is deprecated.  Use kona_driver_msgs-msg:gear_current instead.")
  (gear_current m))

(cl:ensure-generic-function 'gear_cmd-val :lambda-list '(m))
(cl:defmethod gear_cmd-val ((m <GearReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:gear_cmd-val is deprecated.  Use kona_driver_msgs-msg:gear_cmd instead.")
  (gear_cmd m))

(cl:ensure-generic-function 'gear_control_status-val :lambda-list '(m))
(cl:defmethod gear_control_status-val ((m <GearReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:gear_control_status-val is deprecated.  Use kona_driver_msgs-msg:gear_control_status instead.")
  (gear_control_status m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <GearReport>) ostream)
  "Serializes a message object of type '<GearReport>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'gear_current)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'gear_cmd)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'gear_control_status)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <GearReport>) istream)
  "Deserializes a message object of type '<GearReport>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'gear_current)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'gear_cmd)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'gear_control_status)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<GearReport>)))
  "Returns string type for a message object of type '<GearReport>"
  "kona_driver_msgs/GearReport")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GearReport)))
  "Returns string type for a message object of type 'GearReport"
  "kona_driver_msgs/GearReport")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<GearReport>)))
  "Returns md5sum for a message object of type '<GearReport>"
  "e0f4bf9b959097e5e311f65aafb2daba")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'GearReport)))
  "Returns md5sum for a message object of type 'GearReport"
  "e0f4bf9b959097e5e311f65aafb2daba")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<GearReport>)))
  "Returns full string definition for message of type '<GearReport>"
  (cl:format cl:nil "# std_msgs/Header header~%~%uint8 gear_current~%uint8 gear_cmd~%uint8 gear_control_status~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'GearReport)))
  "Returns full string definition for message of type 'GearReport"
  (cl:format cl:nil "# std_msgs/Header header~%~%uint8 gear_current~%uint8 gear_cmd~%uint8 gear_control_status~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <GearReport>))
  (cl:+ 0
     1
     1
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <GearReport>))
  "Converts a ROS message object to a list"
  (cl:list 'GearReport
    (cl:cons ':gear_current (gear_current msg))
    (cl:cons ':gear_cmd (gear_cmd msg))
    (cl:cons ':gear_control_status (gear_control_status msg))
))
