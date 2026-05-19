; Auto-generated. Do not edit!


(cl:in-package tcpip_msgs-srv)


;//! \htmlinclude open_udp_socket-request.msg.html

(cl:defclass <open_udp_socket-request> (roslisp-msg-protocol:ros-message)
  ((local_endpoint
    :reader local_endpoint
    :initarg :local_endpoint
    :type tcpip_msgs-msg:endpoint
    :initform (cl:make-instance 'tcpip_msgs-msg:endpoint)))
)

(cl:defclass open_udp_socket-request (<open_udp_socket-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <open_udp_socket-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'open_udp_socket-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-srv:<open_udp_socket-request> is deprecated: use tcpip_msgs-srv:open_udp_socket-request instead.")))

(cl:ensure-generic-function 'local_endpoint-val :lambda-list '(m))
(cl:defmethod local_endpoint-val ((m <open_udp_socket-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-srv:local_endpoint-val is deprecated.  Use tcpip_msgs-srv:local_endpoint instead.")
  (local_endpoint m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <open_udp_socket-request>) ostream)
  "Serializes a message object of type '<open_udp_socket-request>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'local_endpoint) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <open_udp_socket-request>) istream)
  "Deserializes a message object of type '<open_udp_socket-request>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'local_endpoint) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<open_udp_socket-request>)))
  "Returns string type for a service object of type '<open_udp_socket-request>"
  "tcpip_msgs/open_udp_socketRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'open_udp_socket-request)))
  "Returns string type for a service object of type 'open_udp_socket-request"
  "tcpip_msgs/open_udp_socketRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<open_udp_socket-request>)))
  "Returns md5sum for a message object of type '<open_udp_socket-request>"
  "1731f5d02d1a178a8d3fd24b5d45ae29")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'open_udp_socket-request)))
  "Returns md5sum for a message object of type 'open_udp_socket-request"
  "1731f5d02d1a178a8d3fd24b5d45ae29")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<open_udp_socket-request>)))
  "Returns full string definition for message of type '<open_udp_socket-request>"
  (cl:format cl:nil "# Opens a new UDP socket on the driver.~%~%endpoint    local_endpoint      # The local endpoint to open the socket on.~%~%~%================================================================================~%MSG: tcpip_msgs/endpoint~%# Describes a network endpoint.~%~%uint8[4]    ip          # The IP address of the endpoint.~%uint16      port        # The port of the endpoint.~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'open_udp_socket-request)))
  "Returns full string definition for message of type 'open_udp_socket-request"
  (cl:format cl:nil "# Opens a new UDP socket on the driver.~%~%endpoint    local_endpoint      # The local endpoint to open the socket on.~%~%~%================================================================================~%MSG: tcpip_msgs/endpoint~%# Describes a network endpoint.~%~%uint8[4]    ip          # The IP address of the endpoint.~%uint16      port        # The port of the endpoint.~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <open_udp_socket-request>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'local_endpoint))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <open_udp_socket-request>))
  "Converts a ROS message object to a list"
  (cl:list 'open_udp_socket-request
    (cl:cons ':local_endpoint (local_endpoint msg))
))
;//! \htmlinclude open_udp_socket-response.msg.html

(cl:defclass <open_udp_socket-response> (roslisp-msg-protocol:ros-message)
  ((socket_id
    :reader socket_id
    :initarg :socket_id
    :type cl:integer
    :initform 0))
)

(cl:defclass open_udp_socket-response (<open_udp_socket-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <open_udp_socket-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'open_udp_socket-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-srv:<open_udp_socket-response> is deprecated: use tcpip_msgs-srv:open_udp_socket-response instead.")))

(cl:ensure-generic-function 'socket_id-val :lambda-list '(m))
(cl:defmethod socket_id-val ((m <open_udp_socket-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-srv:socket_id-val is deprecated.  Use tcpip_msgs-srv:socket_id instead.")
  (socket_id m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <open_udp_socket-response>) ostream)
  "Serializes a message object of type '<open_udp_socket-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'socket_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'socket_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'socket_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'socket_id)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <open_udp_socket-response>) istream)
  "Deserializes a message object of type '<open_udp_socket-response>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'socket_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'socket_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'socket_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'socket_id)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<open_udp_socket-response>)))
  "Returns string type for a service object of type '<open_udp_socket-response>"
  "tcpip_msgs/open_udp_socketResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'open_udp_socket-response)))
  "Returns string type for a service object of type 'open_udp_socket-response"
  "tcpip_msgs/open_udp_socketResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<open_udp_socket-response>)))
  "Returns md5sum for a message object of type '<open_udp_socket-response>"
  "1731f5d02d1a178a8d3fd24b5d45ae29")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'open_udp_socket-response)))
  "Returns md5sum for a message object of type 'open_udp_socket-response"
  "1731f5d02d1a178a8d3fd24b5d45ae29")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<open_udp_socket-response>)))
  "Returns full string definition for message of type '<open_udp_socket-response>"
  (cl:format cl:nil "~%uint32      socket_id       # If successful, provides the ID of the opened socket.~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'open_udp_socket-response)))
  "Returns full string definition for message of type 'open_udp_socket-response"
  (cl:format cl:nil "~%uint32      socket_id       # If successful, provides the ID of the opened socket.~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <open_udp_socket-response>))
  (cl:+ 0
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <open_udp_socket-response>))
  "Converts a ROS message object to a list"
  (cl:list 'open_udp_socket-response
    (cl:cons ':socket_id (socket_id msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'open_udp_socket)))
  'open_udp_socket-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'open_udp_socket)))
  'open_udp_socket-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'open_udp_socket)))
  "Returns string type for a service object of type '<open_udp_socket>"
  "tcpip_msgs/open_udp_socket")