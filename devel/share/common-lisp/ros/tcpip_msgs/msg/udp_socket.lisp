; Auto-generated. Do not edit!


(cl:in-package tcpip_msgs-msg)


;//! \htmlinclude udp_socket.msg.html

(cl:defclass <udp_socket> (roslisp-msg-protocol:ros-message)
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

(cl:defclass udp_socket (<udp_socket>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <udp_socket>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'udp_socket)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-msg:<udp_socket> is deprecated: use tcpip_msgs-msg:udp_socket instead.")))

(cl:ensure-generic-function 'id-val :lambda-list '(m))
(cl:defmethod id-val ((m <udp_socket>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:id-val is deprecated.  Use tcpip_msgs-msg:id instead.")
  (id m))

(cl:ensure-generic-function 'local_endpoint-val :lambda-list '(m))
(cl:defmethod local_endpoint-val ((m <udp_socket>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:local_endpoint-val is deprecated.  Use tcpip_msgs-msg:local_endpoint instead.")
  (local_endpoint m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <udp_socket>) ostream)
  "Serializes a message object of type '<udp_socket>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'id)) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'local_endpoint) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <udp_socket>) istream)
  "Deserializes a message object of type '<udp_socket>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'id)) (cl:read-byte istream))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'local_endpoint) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<udp_socket>)))
  "Returns string type for a message object of type '<udp_socket>"
  "tcpip_msgs/udp_socket")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'udp_socket)))
  "Returns string type for a message object of type 'udp_socket"
  "tcpip_msgs/udp_socket")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<udp_socket>)))
  "Returns md5sum for a message object of type '<udp_socket>"
  "51031ea11a454ea937fa14f466b0253a")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'udp_socket)))
  "Returns md5sum for a message object of type 'udp_socket"
  "51031ea11a454ea937fa14f466b0253a")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<udp_socket>)))
  "Returns full string definition for message of type '<udp_socket>"
  (cl:format cl:nil "# Describes an open UDP socket.~%~%uint32      id                  # The unique ID of the socket.~%endpoint    local_endpoint      # The local endpoint the socket is bound to.~%================================================================================~%MSG: tcpip_msgs/endpoint~%# Describes a network endpoint.~%~%uint8[4]    ip          # The IP address of the endpoint.~%uint16      port        # The port of the endpoint.~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'udp_socket)))
  "Returns full string definition for message of type 'udp_socket"
  (cl:format cl:nil "# Describes an open UDP socket.~%~%uint32      id                  # The unique ID of the socket.~%endpoint    local_endpoint      # The local endpoint the socket is bound to.~%================================================================================~%MSG: tcpip_msgs/endpoint~%# Describes a network endpoint.~%~%uint8[4]    ip          # The IP address of the endpoint.~%uint16      port        # The port of the endpoint.~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <udp_socket>))
  (cl:+ 0
     4
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'local_endpoint))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <udp_socket>))
  "Converts a ROS message object to a list"
  (cl:list 'udp_socket
    (cl:cons ':id (id msg))
    (cl:cons ':local_endpoint (local_endpoint msg))
))
