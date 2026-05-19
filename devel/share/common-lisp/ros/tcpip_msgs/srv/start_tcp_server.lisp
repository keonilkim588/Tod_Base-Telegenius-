; Auto-generated. Do not edit!


(cl:in-package tcpip_msgs-srv)


;//! \htmlinclude start_tcp_server-request.msg.html

(cl:defclass <start_tcp_server-request> (roslisp-msg-protocol:ros-message)
  ((local_endpoint
    :reader local_endpoint
    :initarg :local_endpoint
    :type tcpip_msgs-msg:endpoint
    :initform (cl:make-instance 'tcpip_msgs-msg:endpoint)))
)

(cl:defclass start_tcp_server-request (<start_tcp_server-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <start_tcp_server-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'start_tcp_server-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-srv:<start_tcp_server-request> is deprecated: use tcpip_msgs-srv:start_tcp_server-request instead.")))

(cl:ensure-generic-function 'local_endpoint-val :lambda-list '(m))
(cl:defmethod local_endpoint-val ((m <start_tcp_server-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-srv:local_endpoint-val is deprecated.  Use tcpip_msgs-srv:local_endpoint instead.")
  (local_endpoint m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <start_tcp_server-request>) ostream)
  "Serializes a message object of type '<start_tcp_server-request>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'local_endpoint) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <start_tcp_server-request>) istream)
  "Deserializes a message object of type '<start_tcp_server-request>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'local_endpoint) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<start_tcp_server-request>)))
  "Returns string type for a service object of type '<start_tcp_server-request>"
  "tcpip_msgs/start_tcp_serverRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'start_tcp_server-request)))
  "Returns string type for a service object of type 'start_tcp_server-request"
  "tcpip_msgs/start_tcp_serverRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<start_tcp_server-request>)))
  "Returns md5sum for a message object of type '<start_tcp_server-request>"
  "4a8237d6e03517eb504277efcbf0895b")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'start_tcp_server-request)))
  "Returns md5sum for a message object of type 'start_tcp_server-request"
  "4a8237d6e03517eb504277efcbf0895b")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<start_tcp_server-request>)))
  "Returns full string definition for message of type '<start_tcp_server-request>"
  (cl:format cl:nil "# Starts a TCP server on the driver to listen for incoming client connections.~%~%endpoint    local_endpoint      # The local endpoint to start the server on.~%~%~%================================================================================~%MSG: tcpip_msgs/endpoint~%# Describes a network endpoint.~%~%uint8[4]    ip          # The IP address of the endpoint.~%uint16      port        # The port of the endpoint.~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'start_tcp_server-request)))
  "Returns full string definition for message of type 'start_tcp_server-request"
  (cl:format cl:nil "# Starts a TCP server on the driver to listen for incoming client connections.~%~%endpoint    local_endpoint      # The local endpoint to start the server on.~%~%~%================================================================================~%MSG: tcpip_msgs/endpoint~%# Describes a network endpoint.~%~%uint8[4]    ip          # The IP address of the endpoint.~%uint16      port        # The port of the endpoint.~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <start_tcp_server-request>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'local_endpoint))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <start_tcp_server-request>))
  "Converts a ROS message object to a list"
  (cl:list 'start_tcp_server-request
    (cl:cons ':local_endpoint (local_endpoint msg))
))
;//! \htmlinclude start_tcp_server-response.msg.html

(cl:defclass <start_tcp_server-response> (roslisp-msg-protocol:ros-message)
  ((server_id
    :reader server_id
    :initarg :server_id
    :type cl:integer
    :initform 0))
)

(cl:defclass start_tcp_server-response (<start_tcp_server-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <start_tcp_server-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'start_tcp_server-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-srv:<start_tcp_server-response> is deprecated: use tcpip_msgs-srv:start_tcp_server-response instead.")))

(cl:ensure-generic-function 'server_id-val :lambda-list '(m))
(cl:defmethod server_id-val ((m <start_tcp_server-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-srv:server_id-val is deprecated.  Use tcpip_msgs-srv:server_id instead.")
  (server_id m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <start_tcp_server-response>) ostream)
  "Serializes a message object of type '<start_tcp_server-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'server_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'server_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'server_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'server_id)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <start_tcp_server-response>) istream)
  "Deserializes a message object of type '<start_tcp_server-response>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'server_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'server_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'server_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'server_id)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<start_tcp_server-response>)))
  "Returns string type for a service object of type '<start_tcp_server-response>"
  "tcpip_msgs/start_tcp_serverResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'start_tcp_server-response)))
  "Returns string type for a service object of type 'start_tcp_server-response"
  "tcpip_msgs/start_tcp_serverResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<start_tcp_server-response>)))
  "Returns md5sum for a message object of type '<start_tcp_server-response>"
  "4a8237d6e03517eb504277efcbf0895b")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'start_tcp_server-response)))
  "Returns md5sum for a message object of type 'start_tcp_server-response"
  "4a8237d6e03517eb504277efcbf0895b")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<start_tcp_server-response>)))
  "Returns full string definition for message of type '<start_tcp_server-response>"
  (cl:format cl:nil "~%uint32  server_id       # If successful, provides the ID of the started server.~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'start_tcp_server-response)))
  "Returns full string definition for message of type 'start_tcp_server-response"
  (cl:format cl:nil "~%uint32  server_id       # If successful, provides the ID of the started server.~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <start_tcp_server-response>))
  (cl:+ 0
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <start_tcp_server-response>))
  "Converts a ROS message object to a list"
  (cl:list 'start_tcp_server-response
    (cl:cons ':server_id (server_id msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'start_tcp_server)))
  'start_tcp_server-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'start_tcp_server)))
  'start_tcp_server-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'start_tcp_server)))
  "Returns string type for a service object of type '<start_tcp_server>"
  "tcpip_msgs/start_tcp_server")