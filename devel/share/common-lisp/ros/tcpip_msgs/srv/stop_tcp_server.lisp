; Auto-generated. Do not edit!


(cl:in-package tcpip_msgs-srv)


;//! \htmlinclude stop_tcp_server-request.msg.html

(cl:defclass <stop_tcp_server-request> (roslisp-msg-protocol:ros-message)
  ((server_id
    :reader server_id
    :initarg :server_id
    :type cl:integer
    :initform 0))
)

(cl:defclass stop_tcp_server-request (<stop_tcp_server-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <stop_tcp_server-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'stop_tcp_server-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-srv:<stop_tcp_server-request> is deprecated: use tcpip_msgs-srv:stop_tcp_server-request instead.")))

(cl:ensure-generic-function 'server_id-val :lambda-list '(m))
(cl:defmethod server_id-val ((m <stop_tcp_server-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-srv:server_id-val is deprecated.  Use tcpip_msgs-srv:server_id instead.")
  (server_id m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <stop_tcp_server-request>) ostream)
  "Serializes a message object of type '<stop_tcp_server-request>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'server_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'server_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'server_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'server_id)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <stop_tcp_server-request>) istream)
  "Deserializes a message object of type '<stop_tcp_server-request>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'server_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'server_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'server_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'server_id)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<stop_tcp_server-request>)))
  "Returns string type for a service object of type '<stop_tcp_server-request>"
  "tcpip_msgs/stop_tcp_serverRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'stop_tcp_server-request)))
  "Returns string type for a service object of type 'stop_tcp_server-request"
  "tcpip_msgs/stop_tcp_serverRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<stop_tcp_server-request>)))
  "Returns md5sum for a message object of type '<stop_tcp_server-request>"
  "28c68cbc3faa9888879b833629e26cff")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'stop_tcp_server-request)))
  "Returns md5sum for a message object of type 'stop_tcp_server-request"
  "28c68cbc3faa9888879b833629e26cff")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<stop_tcp_server-request>)))
  "Returns full string definition for message of type '<stop_tcp_server-request>"
  (cl:format cl:nil "# Stops an existing TCP server on the driver.~%~%uint32  server_id       # The ID of the TCP server to stop.~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'stop_tcp_server-request)))
  "Returns full string definition for message of type 'stop_tcp_server-request"
  (cl:format cl:nil "# Stops an existing TCP server on the driver.~%~%uint32  server_id       # The ID of the TCP server to stop.~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <stop_tcp_server-request>))
  (cl:+ 0
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <stop_tcp_server-request>))
  "Converts a ROS message object to a list"
  (cl:list 'stop_tcp_server-request
    (cl:cons ':server_id (server_id msg))
))
;//! \htmlinclude stop_tcp_server-response.msg.html

(cl:defclass <stop_tcp_server-response> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass stop_tcp_server-response (<stop_tcp_server-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <stop_tcp_server-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'stop_tcp_server-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-srv:<stop_tcp_server-response> is deprecated: use tcpip_msgs-srv:stop_tcp_server-response instead.")))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <stop_tcp_server-response>) ostream)
  "Serializes a message object of type '<stop_tcp_server-response>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <stop_tcp_server-response>) istream)
  "Deserializes a message object of type '<stop_tcp_server-response>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<stop_tcp_server-response>)))
  "Returns string type for a service object of type '<stop_tcp_server-response>"
  "tcpip_msgs/stop_tcp_serverResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'stop_tcp_server-response)))
  "Returns string type for a service object of type 'stop_tcp_server-response"
  "tcpip_msgs/stop_tcp_serverResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<stop_tcp_server-response>)))
  "Returns md5sum for a message object of type '<stop_tcp_server-response>"
  "28c68cbc3faa9888879b833629e26cff")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'stop_tcp_server-response)))
  "Returns md5sum for a message object of type 'stop_tcp_server-response"
  "28c68cbc3faa9888879b833629e26cff")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<stop_tcp_server-response>)))
  "Returns full string definition for message of type '<stop_tcp_server-response>"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'stop_tcp_server-response)))
  "Returns full string definition for message of type 'stop_tcp_server-response"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <stop_tcp_server-response>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <stop_tcp_server-response>))
  "Converts a ROS message object to a list"
  (cl:list 'stop_tcp_server-response
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'stop_tcp_server)))
  'stop_tcp_server-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'stop_tcp_server)))
  'stop_tcp_server-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'stop_tcp_server)))
  "Returns string type for a service object of type '<stop_tcp_server>"
  "tcpip_msgs/stop_tcp_server")