; Auto-generated. Do not edit!


(cl:in-package tod_msgs-msg)


;//! \htmlinclude Weather.msg.html

(cl:defclass <Weather> (roslisp-msg-protocol:ros-message)
  ((obs_time
    :reader obs_time
    :initarg :obs_time
    :type cl:string
    :initform "")
   (temp_c
    :reader temp_c
    :initarg :temp_c
    :type cl:float
    :initform 0.0)
   (sky
    :reader sky
    :initarg :sky
    :type cl:fixnum
    :initform 0)
   (pty
    :reader pty
    :initarg :pty
    :type cl:fixnum
    :initform 0)
   (text
    :reader text
    :initarg :text
    :type cl:string
    :initform ""))
)

(cl:defclass Weather (<Weather>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Weather>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Weather)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tod_msgs-msg:<Weather> is deprecated: use tod_msgs-msg:Weather instead.")))

(cl:ensure-generic-function 'obs_time-val :lambda-list '(m))
(cl:defmethod obs_time-val ((m <Weather>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:obs_time-val is deprecated.  Use tod_msgs-msg:obs_time instead.")
  (obs_time m))

(cl:ensure-generic-function 'temp_c-val :lambda-list '(m))
(cl:defmethod temp_c-val ((m <Weather>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:temp_c-val is deprecated.  Use tod_msgs-msg:temp_c instead.")
  (temp_c m))

(cl:ensure-generic-function 'sky-val :lambda-list '(m))
(cl:defmethod sky-val ((m <Weather>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:sky-val is deprecated.  Use tod_msgs-msg:sky instead.")
  (sky m))

(cl:ensure-generic-function 'pty-val :lambda-list '(m))
(cl:defmethod pty-val ((m <Weather>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:pty-val is deprecated.  Use tod_msgs-msg:pty instead.")
  (pty m))

(cl:ensure-generic-function 'text-val :lambda-list '(m))
(cl:defmethod text-val ((m <Weather>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:text-val is deprecated.  Use tod_msgs-msg:text instead.")
  (text m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Weather>) ostream)
  "Serializes a message object of type '<Weather>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'obs_time))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'obs_time))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'temp_c))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'sky)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'pty)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'text))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'text))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Weather>) istream)
  "Deserializes a message object of type '<Weather>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'obs_time) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'obs_time) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'temp_c) (roslisp-utils:decode-single-float-bits bits)))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'sky)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'pty)) (cl:read-byte istream))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'text) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'text) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Weather>)))
  "Returns string type for a message object of type '<Weather>"
  "tod_msgs/Weather")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Weather)))
  "Returns string type for a message object of type 'Weather"
  "tod_msgs/Weather")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Weather>)))
  "Returns md5sum for a message object of type '<Weather>"
  "27e1e6ce4c7a9100644cfe7be28d4100")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Weather)))
  "Returns md5sum for a message object of type 'Weather"
  "27e1e6ce4c7a9100644cfe7be28d4100")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Weather>)))
  "Returns full string definition for message of type '<Weather>"
  (cl:format cl:nil "string obs_time~%float32 temp_c~%uint8 sky              # 1:맑음 2:구름조금 3:구름많음 4:흐림~%uint8 pty              # 0:없음 1:비 2:비/눈 3:눈 4:소나기 ...~%string text            # \"흐림 22°\" 같이 표시용~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Weather)))
  "Returns full string definition for message of type 'Weather"
  (cl:format cl:nil "string obs_time~%float32 temp_c~%uint8 sky              # 1:맑음 2:구름조금 3:구름많음 4:흐림~%uint8 pty              # 0:없음 1:비 2:비/눈 3:눈 4:소나기 ...~%string text            # \"흐림 22°\" 같이 표시용~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Weather>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'obs_time))
     4
     1
     1
     4 (cl:length (cl:slot-value msg 'text))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Weather>))
  "Converts a ROS message object to a list"
  (cl:list 'Weather
    (cl:cons ':obs_time (obs_time msg))
    (cl:cons ':temp_c (temp_c msg))
    (cl:cons ':sky (sky msg))
    (cl:cons ':pty (pty msg))
    (cl:cons ':text (text msg))
))
