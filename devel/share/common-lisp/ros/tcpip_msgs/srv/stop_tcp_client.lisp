; Auto-generated. Do not edit!


(cl:in-package tcpip_msgs-srv)


;//! \htmlinclude stop_tcp_client-request.msg.html

(cl:defclass <stop_tcp_client-request> (roslisp-msg-protocol:ros-message)
  ((client_id
    :reader client_id
    :initarg :client_id
    :type cl:integer
    :initform 0))
)

(cl:defclass stop_tcp_client-request (<stop_tcp_client-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <stop_tcp_client-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'stop_tcp_client-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-srv:<stop_tcp_client-request> is deprecated: use tcpip_msgs-srv:stop_tcp_client-request instead.")))

(cl:ensure-generic-function 'client_id-val :lambda-list '(m))
(cl:defmethod client_id-val ((m <stop_tcp_client-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-srv:client_id-val is deprecated.  Use tcpip_msgs-srv:client_id instead.")
  (client_id m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <stop_tcp_client-request>) ostream)
  "Serializes a message object of type '<stop_tcp_client-request>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'client_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'client_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'client_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'client_id)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <stop_tcp_client-request>) istream)
  "Deserializes a message object of type '<stop_tcp_client-request>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'client_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'client_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'client_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'client_id)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<stop_tcp_client-request>)))
  "Returns string type for a service object of type '<stop_tcp_client-request>"
  "tcpip_msgs/stop_tcp_clientRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'stop_tcp_client-request)))
  "Returns string type for a service object of type 'stop_tcp_client-request"
  "tcpip_msgs/stop_tcp_clientRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<stop_tcp_client-request>)))
  "Returns md5sum for a message object of type '<stop_tcp_client-request>"
  "10be8b174c9bd95aef58c0273df278e4")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'stop_tcp_client-request)))
  "Returns md5sum for a message object of type 'stop_tcp_client-request"
  "10be8b174c9bd95aef58c0273df278e4")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<stop_tcp_client-request>)))
  "Returns full string definition for message of type '<stop_tcp_client-request>"
  (cl:format cl:nil "# Stops an existing TCP client on the driver.~%~%uint32  client_id       # The ID of the TCP client to stop.~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'stop_tcp_client-request)))
  "Returns full string definition for message of type 'stop_tcp_client-request"
  (cl:format cl:nil "# Stops an existing TCP client on the driver.~%~%uint32  client_id       # The ID of the TCP client to stop.~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <stop_tcp_client-request>))
  (cl:+ 0
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <stop_tcp_client-request>))
  "Converts a ROS message object to a list"
  (cl:list 'stop_tcp_client-request
    (cl:cons ':client_id (client_id msg))
))
;//! \htmlinclude stop_tcp_client-response.msg.html

(cl:defclass <stop_tcp_client-response> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass stop_tcp_client-response (<stop_tcp_client-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <stop_tcp_client-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'stop_tcp_client-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-srv:<stop_tcp_client-response> is deprecated: use tcpip_msgs-srv:stop_tcp_client-response instead.")))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <stop_tcp_client-response>) ostream)
  "Serializes a message object of type '<stop_tcp_client-response>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <stop_tcp_client-response>) istream)
  "Deserializes a message object of type '<stop_tcp_client-response>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<stop_tcp_client-response>)))
  "Returns string type for a service object of type '<stop_tcp_client-response>"
  "tcpip_msgs/stop_tcp_clientResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'stop_tcp_client-response)))
  "Returns string type for a service object of type 'stop_tcp_client-response"
  "tcpip_msgs/stop_tcp_clientResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<stop_tcp_client-response>)))
  "Returns md5sum for a message object of type '<stop_tcp_client-response>"
  "10be8b174c9bd95aef58c0273df278e4")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'stop_tcp_client-response)))
  "Returns md5sum for a message object of type 'stop_tcp_client-response"
  "10be8b174c9bd95aef58c0273df278e4")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<stop_tcp_client-response>)))
  "Returns full string definition for message of type '<stop_tcp_client-response>"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'stop_tcp_client-response)))
  "Returns full string definition for message of type 'stop_tcp_client-response"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <stop_tcp_client-response>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <stop_tcp_client-response>))
  "Converts a ROS message object to a list"
  (cl:list 'stop_tcp_client-response
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'stop_tcp_client)))
  'stop_tcp_client-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'stop_tcp_client)))
  'stop_tcp_client-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'stop_tcp_client)))
  "Returns string type for a service object of type '<stop_tcp_client>"
  "tcpip_msgs/stop_tcp_client")