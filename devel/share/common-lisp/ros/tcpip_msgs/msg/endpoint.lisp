; Auto-generated. Do not edit!


(cl:in-package tcpip_msgs-msg)


;//! \htmlinclude endpoint.msg.html

(cl:defclass <endpoint> (roslisp-msg-protocol:ros-message)
  ((ip
    :reader ip
    :initarg :ip
    :type (cl:vector cl:fixnum)
   :initform (cl:make-array 4 :element-type 'cl:fixnum :initial-element 0))
   (port
    :reader port
    :initarg :port
    :type cl:fixnum
    :initform 0))
)

(cl:defclass endpoint (<endpoint>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <endpoint>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'endpoint)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-msg:<endpoint> is deprecated: use tcpip_msgs-msg:endpoint instead.")))

(cl:ensure-generic-function 'ip-val :lambda-list '(m))
(cl:defmethod ip-val ((m <endpoint>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:ip-val is deprecated.  Use tcpip_msgs-msg:ip instead.")
  (ip m))

(cl:ensure-generic-function 'port-val :lambda-list '(m))
(cl:defmethod port-val ((m <endpoint>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:port-val is deprecated.  Use tcpip_msgs-msg:port instead.")
  (port m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <endpoint>) ostream)
  "Serializes a message object of type '<endpoint>"
  (cl:map cl:nil #'(cl:lambda (ele) (cl:write-byte (cl:ldb (cl:byte 8 0) ele) ostream))
   (cl:slot-value msg 'ip))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'port)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'port)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <endpoint>) istream)
  "Deserializes a message object of type '<endpoint>"
  (cl:setf (cl:slot-value msg 'ip) (cl:make-array 4))
  (cl:let ((vals (cl:slot-value msg 'ip)))
    (cl:dotimes (i 4)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:aref vals i)) (cl:read-byte istream))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'port)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'port)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<endpoint>)))
  "Returns string type for a message object of type '<endpoint>"
  "tcpip_msgs/endpoint")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'endpoint)))
  "Returns string type for a message object of type 'endpoint"
  "tcpip_msgs/endpoint")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<endpoint>)))
  "Returns md5sum for a message object of type '<endpoint>"
  "9287232221e5dd078c47bac602e5609e")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'endpoint)))
  "Returns md5sum for a message object of type 'endpoint"
  "9287232221e5dd078c47bac602e5609e")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<endpoint>)))
  "Returns full string definition for message of type '<endpoint>"
  (cl:format cl:nil "# Describes a network endpoint.~%~%uint8[4]    ip          # The IP address of the endpoint.~%uint16      port        # The port of the endpoint.~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'endpoint)))
  "Returns full string definition for message of type 'endpoint"
  (cl:format cl:nil "# Describes a network endpoint.~%~%uint8[4]    ip          # The IP address of the endpoint.~%uint16      port        # The port of the endpoint.~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <endpoint>))
  (cl:+ 0
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'ip) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 1)))
     2
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <endpoint>))
  "Converts a ROS message object to a list"
  (cl:list 'endpoint
    (cl:cons ':ip (ip msg))
    (cl:cons ':port (port msg))
))
