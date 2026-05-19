; Auto-generated. Do not edit!


(cl:in-package kona_driver_msgs-msg)


;//! \htmlinclude AccReport.msg.html

(cl:defclass <AccReport> (roslisp-msg-protocol:ros-message)
  ((acc_err
    :reader acc_err
    :initarg :acc_err
    :type cl:fixnum
    :initform 0)
   (acc_veh_err
    :reader acc_veh_err
    :initarg :acc_veh_err
    :type cl:fixnum
    :initform 0)
   (acc_user_can_err
    :reader acc_user_can_err
    :initarg :acc_user_can_err
    :type cl:fixnum
    :initform 0)
   (acc_control_board_status
    :reader acc_control_board_status
    :initarg :acc_control_board_status
    :type cl:fixnum
    :initform 0)
   (acc_en_status
    :reader acc_en_status
    :initarg :acc_en_status
    :type cl:fixnum
    :initform 0)
   (acc_control_status
    :reader acc_control_status
    :initarg :acc_control_status
    :type cl:fixnum
    :initform 0)
   (vehicle_speed
    :reader vehicle_speed
    :initarg :vehicle_speed
    :type cl:fixnum
    :initform 0)
   (long_accel
    :reader long_accel
    :initarg :long_accel
    :type cl:float
    :initform 0.0)
   (acc_alive_cnt
    :reader acc_alive_cnt
    :initarg :acc_alive_cnt
    :type cl:fixnum
    :initform 0))
)

(cl:defclass AccReport (<AccReport>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <AccReport>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'AccReport)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name kona_driver_msgs-msg:<AccReport> is deprecated: use kona_driver_msgs-msg:AccReport instead.")))

(cl:ensure-generic-function 'acc_err-val :lambda-list '(m))
(cl:defmethod acc_err-val ((m <AccReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:acc_err-val is deprecated.  Use kona_driver_msgs-msg:acc_err instead.")
  (acc_err m))

(cl:ensure-generic-function 'acc_veh_err-val :lambda-list '(m))
(cl:defmethod acc_veh_err-val ((m <AccReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:acc_veh_err-val is deprecated.  Use kona_driver_msgs-msg:acc_veh_err instead.")
  (acc_veh_err m))

(cl:ensure-generic-function 'acc_user_can_err-val :lambda-list '(m))
(cl:defmethod acc_user_can_err-val ((m <AccReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:acc_user_can_err-val is deprecated.  Use kona_driver_msgs-msg:acc_user_can_err instead.")
  (acc_user_can_err m))

(cl:ensure-generic-function 'acc_control_board_status-val :lambda-list '(m))
(cl:defmethod acc_control_board_status-val ((m <AccReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:acc_control_board_status-val is deprecated.  Use kona_driver_msgs-msg:acc_control_board_status instead.")
  (acc_control_board_status m))

(cl:ensure-generic-function 'acc_en_status-val :lambda-list '(m))
(cl:defmethod acc_en_status-val ((m <AccReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:acc_en_status-val is deprecated.  Use kona_driver_msgs-msg:acc_en_status instead.")
  (acc_en_status m))

(cl:ensure-generic-function 'acc_control_status-val :lambda-list '(m))
(cl:defmethod acc_control_status-val ((m <AccReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:acc_control_status-val is deprecated.  Use kona_driver_msgs-msg:acc_control_status instead.")
  (acc_control_status m))

(cl:ensure-generic-function 'vehicle_speed-val :lambda-list '(m))
(cl:defmethod vehicle_speed-val ((m <AccReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:vehicle_speed-val is deprecated.  Use kona_driver_msgs-msg:vehicle_speed instead.")
  (vehicle_speed m))

(cl:ensure-generic-function 'long_accel-val :lambda-list '(m))
(cl:defmethod long_accel-val ((m <AccReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:long_accel-val is deprecated.  Use kona_driver_msgs-msg:long_accel instead.")
  (long_accel m))

(cl:ensure-generic-function 'acc_alive_cnt-val :lambda-list '(m))
(cl:defmethod acc_alive_cnt-val ((m <AccReport>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:acc_alive_cnt-val is deprecated.  Use kona_driver_msgs-msg:acc_alive_cnt instead.")
  (acc_alive_cnt m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <AccReport>) ostream)
  "Serializes a message object of type '<AccReport>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'acc_err)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'acc_veh_err)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'acc_user_can_err)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'acc_control_board_status)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'acc_en_status)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'acc_control_status)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'vehicle_speed)) ostream)
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'long_accel))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'acc_alive_cnt)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <AccReport>) istream)
  "Deserializes a message object of type '<AccReport>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'acc_err)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'acc_veh_err)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'acc_user_can_err)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'acc_control_board_status)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'acc_en_status)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'acc_control_status)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'vehicle_speed)) (cl:read-byte istream))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'long_accel) (roslisp-utils:decode-single-float-bits bits)))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'acc_alive_cnt)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<AccReport>)))
  "Returns string type for a message object of type '<AccReport>"
  "kona_driver_msgs/AccReport")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'AccReport)))
  "Returns string type for a message object of type 'AccReport"
  "kona_driver_msgs/AccReport")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<AccReport>)))
  "Returns md5sum for a message object of type '<AccReport>"
  "acb508442f2bb40df521bf1bedc6e3d4")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'AccReport)))
  "Returns md5sum for a message object of type 'AccReport"
  "acb508442f2bb40df521bf1bedc6e3d4")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<AccReport>)))
  "Returns full string definition for message of type '<AccReport>"
  (cl:format cl:nil "# std_msgs/Header header~%~%uint8 acc_err~%uint8 acc_veh_err~%uint8 acc_user_can_err~%uint8 acc_control_board_status~%uint8 acc_en_status~%uint8 acc_control_status~%uint8 vehicle_speed~%float32 long_accel~%uint8 acc_alive_cnt~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'AccReport)))
  "Returns full string definition for message of type 'AccReport"
  (cl:format cl:nil "# std_msgs/Header header~%~%uint8 acc_err~%uint8 acc_veh_err~%uint8 acc_user_can_err~%uint8 acc_control_board_status~%uint8 acc_en_status~%uint8 acc_control_status~%uint8 vehicle_speed~%float32 long_accel~%uint8 acc_alive_cnt~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <AccReport>))
  (cl:+ 0
     1
     1
     1
     1
     1
     1
     1
     4
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <AccReport>))
  "Converts a ROS message object to a list"
  (cl:list 'AccReport
    (cl:cons ':acc_err (acc_err msg))
    (cl:cons ':acc_veh_err (acc_veh_err msg))
    (cl:cons ':acc_user_can_err (acc_user_can_err msg))
    (cl:cons ':acc_control_board_status (acc_control_board_status msg))
    (cl:cons ':acc_en_status (acc_en_status msg))
    (cl:cons ':acc_control_status (acc_control_status msg))
    (cl:cons ':vehicle_speed (vehicle_speed msg))
    (cl:cons ':long_accel (long_accel msg))
    (cl:cons ':acc_alive_cnt (acc_alive_cnt msg))
))
