; Auto-generated. Do not edit!


(cl:in-package tcpip_msgs-srv)


;//! \htmlinclude send_tcp-request.msg.html

(cl:defclass <send_tcp-request> (roslisp-msg-protocol:ros-message)
  ((packet
    :reader packet
    :initarg :packet
    :type tcpip_msgs-msg:tcp_packet
    :initform (cl:make-instance 'tcpip_msgs-msg:tcp_packet)))
)

(cl:defclass send_tcp-request (<send_tcp-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <send_tcp-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'send_tcp-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-srv:<send_tcp-request> is deprecated: use tcpip_msgs-srv:send_tcp-request instead.")))

(cl:ensure-generic-function 'packet-val :lambda-list '(m))
(cl:defmethod packet-val ((m <send_tcp-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-srv:packet-val is deprecated.  Use tcpip_msgs-srv:packet instead.")
  (packet m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <send_tcp-request>) ostream)
  "Serializes a message object of type '<send_tcp-request>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'packet) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <send_tcp-request>) istream)
  "Deserializes a message object of type '<send_tcp-request>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'packet) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<send_tcp-request>)))
  "Returns string type for a service object of type '<send_tcp-request>"
  "tcpip_msgs/send_tcpRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'send_tcp-request)))
  "Returns string type for a service object of type 'send_tcp-request"
  "tcpip_msgs/send_tcpRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<send_tcp-request>)))
  "Returns md5sum for a message object of type '<send_tcp-request>"
  "4e145801b0b09661c0378279b851999e")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'send_tcp-request)))
  "Returns md5sum for a message object of type 'send_tcp-request"
  "4e145801b0b09661c0378279b851999e")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<send_tcp-request>)))
  "Returns full string definition for message of type '<send_tcp-request>"
  (cl:format cl:nil "# Sends a data packet over an open TCP socket.~%~%tcp_packet  packet      # The TCP packet to send.~%~%~%================================================================================~%MSG: tcpip_msgs/tcp_packet~%# A data packet transferred via TCP.~%~%uint8[]     data                # The packet's data bytes. ~%uint64      time_stamp~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'send_tcp-request)))
  "Returns full string definition for message of type 'send_tcp-request"
  (cl:format cl:nil "# Sends a data packet over an open TCP socket.~%~%tcp_packet  packet      # The TCP packet to send.~%~%~%================================================================================~%MSG: tcpip_msgs/tcp_packet~%# A data packet transferred via TCP.~%~%uint8[]     data                # The packet's data bytes. ~%uint64      time_stamp~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <send_tcp-request>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'packet))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <send_tcp-request>))
  "Converts a ROS message object to a list"
  (cl:list 'send_tcp-request
    (cl:cons ':packet (packet msg))
))
;//! \htmlinclude send_tcp-response.msg.html

(cl:defclass <send_tcp-response> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass send_tcp-response (<send_tcp-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <send_tcp-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'send_tcp-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-srv:<send_tcp-response> is deprecated: use tcpip_msgs-srv:send_tcp-response instead.")))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <send_tcp-response>) ostream)
  "Serializes a message object of type '<send_tcp-response>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <send_tcp-response>) istream)
  "Deserializes a message object of type '<send_tcp-response>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<send_tcp-response>)))
  "Returns string type for a service object of type '<send_tcp-response>"
  "tcpip_msgs/send_tcpResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'send_tcp-response)))
  "Returns string type for a service object of type 'send_tcp-response"
  "tcpip_msgs/send_tcpResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<send_tcp-response>)))
  "Returns md5sum for a message object of type '<send_tcp-response>"
  "4e145801b0b09661c0378279b851999e")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'send_tcp-response)))
  "Returns md5sum for a message object of type 'send_tcp-response"
  "4e145801b0b09661c0378279b851999e")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<send_tcp-response>)))
  "Returns full string definition for message of type '<send_tcp-response>"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'send_tcp-response)))
  "Returns full string definition for message of type 'send_tcp-response"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <send_tcp-response>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <send_tcp-response>))
  "Converts a ROS message object to a list"
  (cl:list 'send_tcp-response
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'send_tcp)))
  'send_tcp-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'send_tcp)))
  'send_tcp-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'send_tcp)))
  "Returns string type for a service object of type '<send_tcp>"
  "tcpip_msgs/send_tcp")