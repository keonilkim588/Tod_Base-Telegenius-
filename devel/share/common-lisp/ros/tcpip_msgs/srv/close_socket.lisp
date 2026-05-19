; Auto-generated. Do not edit!


(cl:in-package tcpip_msgs-srv)


;//! \htmlinclude close_socket-request.msg.html

(cl:defclass <close_socket-request> (roslisp-msg-protocol:ros-message)
  ((socket_id
    :reader socket_id
    :initarg :socket_id
    :type cl:integer
    :initform 0))
)

(cl:defclass close_socket-request (<close_socket-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <close_socket-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'close_socket-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-srv:<close_socket-request> is deprecated: use tcpip_msgs-srv:close_socket-request instead.")))

(cl:ensure-generic-function 'socket_id-val :lambda-list '(m))
(cl:defmethod socket_id-val ((m <close_socket-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-srv:socket_id-val is deprecated.  Use tcpip_msgs-srv:socket_id instead.")
  (socket_id m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <close_socket-request>) ostream)
  "Serializes a message object of type '<close_socket-request>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'socket_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'socket_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'socket_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'socket_id)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <close_socket-request>) istream)
  "Deserializes a message object of type '<close_socket-request>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'socket_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'socket_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'socket_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'socket_id)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<close_socket-request>)))
  "Returns string type for a service object of type '<close_socket-request>"
  "tcpip_msgs/close_socketRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'close_socket-request)))
  "Returns string type for a service object of type 'close_socket-request"
  "tcpip_msgs/close_socketRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<close_socket-request>)))
  "Returns md5sum for a message object of type '<close_socket-request>"
  "b1837857848e8eaa75efa9f35587ff31")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'close_socket-request)))
  "Returns md5sum for a message object of type 'close_socket-request"
  "b1837857848e8eaa75efa9f35587ff31")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<close_socket-request>)))
  "Returns full string definition for message of type '<close_socket-request>"
  (cl:format cl:nil "# Closes an open TCP or UDP socket.~%~%uint32  socket_id       # The ID of the socket to close.~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'close_socket-request)))
  "Returns full string definition for message of type 'close_socket-request"
  (cl:format cl:nil "# Closes an open TCP or UDP socket.~%~%uint32  socket_id       # The ID of the socket to close.~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <close_socket-request>))
  (cl:+ 0
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <close_socket-request>))
  "Converts a ROS message object to a list"
  (cl:list 'close_socket-request
    (cl:cons ':socket_id (socket_id msg))
))
;//! \htmlinclude close_socket-response.msg.html

(cl:defclass <close_socket-response> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass close_socket-response (<close_socket-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <close_socket-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'close_socket-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-srv:<close_socket-response> is deprecated: use tcpip_msgs-srv:close_socket-response instead.")))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <close_socket-response>) ostream)
  "Serializes a message object of type '<close_socket-response>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <close_socket-response>) istream)
  "Deserializes a message object of type '<close_socket-response>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<close_socket-response>)))
  "Returns string type for a service object of type '<close_socket-response>"
  "tcpip_msgs/close_socketResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'close_socket-response)))
  "Returns string type for a service object of type 'close_socket-response"
  "tcpip_msgs/close_socketResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<close_socket-response>)))
  "Returns md5sum for a message object of type '<close_socket-response>"
  "b1837857848e8eaa75efa9f35587ff31")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'close_socket-response)))
  "Returns md5sum for a message object of type 'close_socket-response"
  "b1837857848e8eaa75efa9f35587ff31")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<close_socket-response>)))
  "Returns full string definition for message of type '<close_socket-response>"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'close_socket-response)))
  "Returns full string definition for message of type 'close_socket-response"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <close_socket-response>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <close_socket-response>))
  "Converts a ROS message object to a list"
  (cl:list 'close_socket-response
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'close_socket)))
  'close_socket-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'close_socket)))
  'close_socket-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'close_socket)))
  "Returns string type for a service object of type '<close_socket>"
  "tcpip_msgs/close_socket")