; Auto-generated. Do not edit!


(cl:in-package tcpip_msgs-srv)


;//! \htmlinclude resolve_ip-request.msg.html

(cl:defclass <resolve_ip-request> (roslisp-msg-protocol:ros-message)
  ((hostname
    :reader hostname
    :initarg :hostname
    :type cl:string
    :initform ""))
)

(cl:defclass resolve_ip-request (<resolve_ip-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <resolve_ip-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'resolve_ip-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-srv:<resolve_ip-request> is deprecated: use tcpip_msgs-srv:resolve_ip-request instead.")))

(cl:ensure-generic-function 'hostname-val :lambda-list '(m))
(cl:defmethod hostname-val ((m <resolve_ip-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-srv:hostname-val is deprecated.  Use tcpip_msgs-srv:hostname instead.")
  (hostname m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <resolve_ip-request>) ostream)
  "Serializes a message object of type '<resolve_ip-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'hostname))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'hostname))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <resolve_ip-request>) istream)
  "Deserializes a message object of type '<resolve_ip-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'hostname) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'hostname) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<resolve_ip-request>)))
  "Returns string type for a service object of type '<resolve_ip-request>"
  "tcpip_msgs/resolve_ipRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'resolve_ip-request)))
  "Returns string type for a service object of type 'resolve_ip-request"
  "tcpip_msgs/resolve_ipRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<resolve_ip-request>)))
  "Returns md5sum for a message object of type '<resolve_ip-request>"
  "52ea8b2027469db4fd538e3890b1e89f")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'resolve_ip-request)))
  "Returns md5sum for a message object of type 'resolve_ip-request"
  "52ea8b2027469db4fd538e3890b1e89f")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<resolve_ip-request>)))
  "Returns full string definition for message of type '<resolve_ip-request>"
  (cl:format cl:nil "# Resolve the IP address of a string hostname.~%~%string      hostname        # The string hostname to attempt to resolve.~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'resolve_ip-request)))
  "Returns full string definition for message of type 'resolve_ip-request"
  (cl:format cl:nil "# Resolve the IP address of a string hostname.~%~%string      hostname        # The string hostname to attempt to resolve.~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <resolve_ip-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'hostname))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <resolve_ip-request>))
  "Converts a ROS message object to a list"
  (cl:list 'resolve_ip-request
    (cl:cons ':hostname (hostname msg))
))
;//! \htmlinclude resolve_ip-response.msg.html

(cl:defclass <resolve_ip-response> (roslisp-msg-protocol:ros-message)
  ((ip
    :reader ip
    :initarg :ip
    :type (cl:vector cl:fixnum)
   :initform (cl:make-array 4 :element-type 'cl:fixnum :initial-element 0)))
)

(cl:defclass resolve_ip-response (<resolve_ip-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <resolve_ip-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'resolve_ip-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-srv:<resolve_ip-response> is deprecated: use tcpip_msgs-srv:resolve_ip-response instead.")))

(cl:ensure-generic-function 'ip-val :lambda-list '(m))
(cl:defmethod ip-val ((m <resolve_ip-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-srv:ip-val is deprecated.  Use tcpip_msgs-srv:ip instead.")
  (ip m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <resolve_ip-response>) ostream)
  "Serializes a message object of type '<resolve_ip-response>"
  (cl:map cl:nil #'(cl:lambda (ele) (cl:write-byte (cl:ldb (cl:byte 8 0) ele) ostream))
   (cl:slot-value msg 'ip))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <resolve_ip-response>) istream)
  "Deserializes a message object of type '<resolve_ip-response>"
  (cl:setf (cl:slot-value msg 'ip) (cl:make-array 4))
  (cl:let ((vals (cl:slot-value msg 'ip)))
    (cl:dotimes (i 4)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:aref vals i)) (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<resolve_ip-response>)))
  "Returns string type for a service object of type '<resolve_ip-response>"
  "tcpip_msgs/resolve_ipResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'resolve_ip-response)))
  "Returns string type for a service object of type 'resolve_ip-response"
  "tcpip_msgs/resolve_ipResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<resolve_ip-response>)))
  "Returns md5sum for a message object of type '<resolve_ip-response>"
  "52ea8b2027469db4fd538e3890b1e89f")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'resolve_ip-response)))
  "Returns md5sum for a message object of type 'resolve_ip-response"
  "52ea8b2027469db4fd538e3890b1e89f")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<resolve_ip-response>)))
  "Returns full string definition for message of type '<resolve_ip-response>"
  (cl:format cl:nil "~%uint8[4]    ip              # The resolved IP address of the hostname.~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'resolve_ip-response)))
  "Returns full string definition for message of type 'resolve_ip-response"
  (cl:format cl:nil "~%uint8[4]    ip              # The resolved IP address of the hostname.~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <resolve_ip-response>))
  (cl:+ 0
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'ip) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 1)))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <resolve_ip-response>))
  "Converts a ROS message object to a list"
  (cl:list 'resolve_ip-response
    (cl:cons ':ip (ip msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'resolve_ip)))
  'resolve_ip-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'resolve_ip)))
  'resolve_ip-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'resolve_ip)))
  "Returns string type for a service object of type '<resolve_ip>"
  "tcpip_msgs/resolve_ip")