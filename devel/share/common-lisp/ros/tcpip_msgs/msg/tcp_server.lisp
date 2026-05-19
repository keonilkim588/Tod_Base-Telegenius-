; Auto-generated. Do not edit!


(cl:in-package tcpip_msgs-msg)


;//! \htmlinclude tcp_server.msg.html

(cl:defclass <tcp_server> (roslisp-msg-protocol:ros-message)
  ((id
    :reader id
    :initarg :id
    :type cl:integer
    :initform 0)
   (local_endpoint
    :reader local_endpoint
    :initarg :local_endpoint
    :type tcpip_msgs-msg:endpoint
    :initform (cl:make-instance 'tcpip_msgs-msg:endpoint)))
)

(cl:defclass tcp_server (<tcp_server>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <tcp_server>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'tcp_server)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-msg:<tcp_server> is deprecated: use tcpip_msgs-msg:tcp_server instead.")))

(cl:ensure-generic-function 'id-val :lambda-list '(m))
(cl:defmethod id-val ((m <tcp_server>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:id-val is deprecated.  Use tcpip_msgs-msg:id instead.")
  (id m))

(cl:ensure-generic-function 'local_endpoint-val :lambda-list '(m))
(cl:defmethod local_endpoint-val ((m <tcp_server>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:local_endpoint-val is deprecated.  Use tcpip_msgs-msg:local_endpoint instead.")
  (local_endpoint m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <tcp_server>) ostream)
  "Serializes a message object of type '<tcp_server>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'id)) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'local_endpoint) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <tcp_server>) istream)
  "Deserializes a message object of type '<tcp_server>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'id)) (cl:read-byte istream))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'local_endpoint) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<tcp_server>)))
  "Returns string type for a message object of type '<tcp_server>"
  "tcpip_msgs/tcp_server")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'tcp_server)))
  "Returns string type for a message object of type 'tcp_server"
  "tcpip_msgs/tcp_server")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<tcp_server>)))
  "Returns md5sum for a message object of type '<tcp_server>"
  "51031ea11a454ea937fa14f466b0253a")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'tcp_server)))
  "Returns md5sum for a message object of type 'tcp_server"
  "51031ea11a454ea937fa14f466b0253a")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<tcp_server>)))
  "Returns full string definition for message of type '<tcp_server>"
  (cl:format cl:nil "# Describes an active TCP server.~%~%uint32      id                  # The unique ID of the server.~%endpoint    local_endpoint      # The local endpoint that the server is bound to.~%================================================================================~%MSG: tcpip_msgs/endpoint~%# Describes a network endpoint.~%~%uint8[4]    ip          # The IP address of the endpoint.~%uint16      port        # The port of the endpoint.~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'tcp_server)))
  "Returns full string definition for message of type 'tcp_server"
  (cl:format cl:nil "# Describes an active TCP server.~%~%uint32      id                  # The unique ID of the server.~%endpoint    local_endpoint      # The local endpoint that the server is bound to.~%================================================================================~%MSG: tcpip_msgs/endpoint~%# Describes a network endpoint.~%~%uint8[4]    ip          # The IP address of the endpoint.~%uint16      port        # The port of the endpoint.~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <tcp_server>))
  (cl:+ 0
     4
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'local_endpoint))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <tcp_server>))
  "Converts a ROS message object to a list"
  (cl:list 'tcp_server
    (cl:cons ':id (id msg))
    (cl:cons ':local_endpoint (local_endpoint msg))
))
