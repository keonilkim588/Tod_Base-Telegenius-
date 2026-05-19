; Auto-generated. Do not edit!


(cl:in-package kona_driver_msgs-msg)


;//! \htmlinclude SteerReport.msg.html

(cl:defclass <SteerReport> (roslisp-msg-protocol:ros-message)
  ((eps_control_board_status
    :reader eps_control_board_status
    :initarg :eps_control_board_status
    :type cl:fixnum
    :initform 0)
   (eps_en_status
    :reader eps_en_status
    :initarg :eps_en_status
    :type cl:fixnum
    :initform 0)
   (override_status
    :reader override_status
    :initarg :override_status
    :type cl:fixnum
    :initform 0)
   (eps_control_status
    :reader eps_control_status
    :initarg :eps_control_status
    :type cl:fixnum
    :initform 0)
   (steering_angle
    :reader steering_angle
    :initarg :steering_angle
    :type cl:float
    :initform 0.0)
   (str_drv_tq
    :reader str_drv_tq
    :initarg :str_drv_tq
    :type cl:float
    :initform 0.0)
   (str_out_tq
    :reader str_out_tq
    :initarg :str_out_tq
    :type cl:float
    :initform 0.0)
   (eps_alive_cnt
    :reader eps_alive_cnt
    :initarg :eps_alive_cnt
    :type cl:fixnum
    :initform 0))
)

(cl:defclass SteerReport (<SteerReport>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SteerReport>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SteerReport)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name kona_driver_msgs-msg:<SteerReport> is deprecated: use kona_driver_msgs-msg:SteerReport instead.")))

(cl:ensure-generic-function 'eps_control_board_status-val :lambda-list '(m))
(cl:defmethod eps_control_board_status-val ((m <SteerReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:eps_control_board_status-val is deprecated.  Use kona_driver_msgs-msg:eps_control_board_status instead.")
  (eps_control_board_status m))

(cl:ensure-generic-function 'eps_en_status-val :lambda-list '(m))
(cl:defmethod eps_en_status-val ((m <SteerReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:eps_en_status-val is deprecated.  Use kona_driver_msgs-msg:eps_en_status instead.")
  (eps_en_status m))

(cl:ensure-generic-function 'override_status-val :lambda-list '(m))
(cl:defmethod override_status-val ((m <SteerReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:override_status-val is deprecated.  Use kona_driver_msgs-msg:override_status instead.")
  (override_status m))

(cl:ensure-generic-function 'eps_control_status-val :lambda-list '(m))
(cl:defmethod eps_control_status-val ((m <SteerReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:eps_control_status-val is deprecated.  Use kona_driver_msgs-msg:eps_control_status instead.")
  (eps_control_status m))

(cl:ensure-generic-function 'steering_angle-val :lambda-list '(m))
(cl:defmethod steering_angle-val ((m <SteerReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:steering_angle-val is deprecated.  Use kona_driver_msgs-msg:steering_angle instead.")
  (steering_angle m))

(cl:ensure-generic-function 'str_drv_tq-val :lambda-list '(m))
(cl:defmethod str_drv_tq-val ((m <SteerReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:str_drv_tq-val is deprecated.  Use kona_driver_msgs-msg:str_drv_tq instead.")
  (str_drv_tq m))

(cl:ensure-generic-function 'str_out_tq-val :lambda-list '(m))
(cl:defmethod str_out_tq-val ((m <SteerReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:str_out_tq-val is deprecated.  Use kona_driver_msgs-msg:str_out_tq instead.")
  (str_out_tq m))

(cl:ensure-generic-function 'eps_alive_cnt-val :lambda-list '(m))
(cl:defmethod eps_alive_cnt-val ((m <SteerReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:eps_alive_cnt-val is deprecated.  Use kona_driver_msgs-msg:eps_alive_cnt instead.")
  (eps_alive_cnt m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SteerReport>) ostream)
  "Serializes a message object of type '<SteerReport>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eps_control_board_status)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eps_en_status)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'override_status)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eps_control_status)) ostream)
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'steering_angle))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'str_drv_tq))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'str_out_tq))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eps_alive_cnt)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SteerReport>) istream)
  "Deserializes a message object of type '<SteerReport>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eps_control_board_status)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eps_en_status)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'override_status)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eps_control_status)) (cl:read-byte istream))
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
    (cl:setf (cl:slot-value msg 'str_drv_tq) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'str_out_tq) (roslisp-utils:decode-single-float-bits bits)))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eps_alive_cnt)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SteerReport>)))
  "Returns string type for a message object of type '<SteerReport>"
  "kona_driver_msgs/SteerReport")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SteerReport)))
  "Returns string type for a message object of type 'SteerReport"
  "kona_driver_msgs/SteerReport")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SteerReport>)))
  "Returns md5sum for a message object of type '<SteerReport>"
  "8b728c1f8899f6a0bc739a4d36980782")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SteerReport)))
  "Returns md5sum for a message object of type 'SteerReport"
  "8b728c1f8899f6a0bc739a4d36980782")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SteerReport>)))
  "Returns full string definition for message of type '<SteerReport>"
  (cl:format cl:nil "# std_msgs/Header header~%~%uint8 eps_control_board_status~%uint8 eps_en_status~%uint8 override_status~%uint8 eps_control_status~%float32 steering_angle~%float32 str_drv_tq~%float32 str_out_tq~%uint8 eps_alive_cnt~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SteerReport)))
  "Returns full string definition for message of type 'SteerReport"
  (cl:format cl:nil "# std_msgs/Header header~%~%uint8 eps_control_board_status~%uint8 eps_en_status~%uint8 override_status~%uint8 eps_control_status~%float32 steering_angle~%float32 str_drv_tq~%float32 str_out_tq~%uint8 eps_alive_cnt~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SteerReport>))
  (cl:+ 0
     1
     1
     1
     1
     4
     4
     4
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SteerReport>))
  "Converts a ROS message object to a list"
  (cl:list 'SteerReport
    (cl:cons ':eps_control_board_status (eps_control_board_status msg))
    (cl:cons ':eps_en_status (eps_en_status msg))
    (cl:cons ':override_status (override_status msg))
    (cl:cons ':eps_control_status (eps_control_status msg))
    (cl:cons ':steering_angle (steering_angle msg))
    (cl:cons ':str_drv_tq (str_drv_tq msg))
    (cl:cons ':str_out_tq (str_out_tq msg))
    (cl:cons ':eps_alive_cnt (eps_alive_cnt msg))
))
