; Auto-generated. Do not edit!


(cl:in-package tcpip_msgs-srv)


;//! \htmlinclude start_tcp_client-request.msg.html

(cl:defclass <start_tcp_client-request> (roslisp-msg-protocol:ros-message)
  ((local_endpoint
    :reader local_endpoint
    :initarg :local_endpoint
    :type tcpip_msgs-msg:endpoint
    :initform (cl:make-instance 'tcpip_msgs-msg:endpoint))
   (remote_endpoint
    :reader remote_endpoint
    :initarg :remote_endpoint
    :type tcpip_msgs-msg:endpoint
    :initform (cl:make-instance 'tcpip_msgs-msg:endpoint)))
)

(cl:defclass start_tcp_client-request (<start_tcp_client-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <start_tcp_client-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'start_tcp_client-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-srv:<start_tcp_client-request> is deprecated: use tcpip_msgs-srv:start_tcp_client-request instead.")))

(cl:ensure-generic-function 'local_endpoint-val :lambda-list '(m))
(cl:defmethod local_endpoint-val ((m <start_tcp_client-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-srv:local_endpoint-val is deprecated.  Use tcpip_msgs-srv:local_endpoint instead.")
  (local_endpoint m))

(cl:ensure-generic-function 'remote_endpoint-val :lambda-list '(m))
(cl:defmethod remote_endpoint-val ((m <start_tcp_client-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-srv:remote_endpoint-val is deprecated.  Use tcpip_msgs-srv:remote_endpoint instead.")
  (remote_endpoint m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <start_tcp_client-request>) ostream)
  "Serializes a message object of type '<start_tcp_client-request>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'local_endpoint) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'remote_endpoint) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <start_tcp_client-request>) istream)
  "Deserializes a message object of type '<start_tcp_client-request>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'local_endpoint) istream)
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'remote_endpoint) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<start_tcp_client-request>)))
  "Returns string type for a service object of type '<start_tcp_client-request>"
  "tcpip_msgs/start_tcp_clientRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'start_tcp_client-request)))
  "Returns string type for a service object of type 'start_tcp_client-request"
  "tcpip_msgs/start_tcp_clientRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<start_tcp_client-request>)))
  "Returns md5sum for a message object of type '<start_tcp_client-request>"
  "19f7fb7aace41e6e0e319746a4d9e338")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'start_tcp_client-request)))
  "Returns md5sum for a message object of type 'start_tcp_client-request"
  "19f7fb7aace41e6e0e319746a4d9e338")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<start_tcp_client-request>)))
  "Returns full string definition for message of type '<start_tcp_client-request>"
  (cl:format cl:nil "# Starts a new TCP client on the driver.~%~%endpoint    local_endpoint      # The local endpoint of the client.~%endpoint    remote_endpoint     # The remote endpoint of the server to connect to.~%~%~%================================================================================~%MSG: tcpip_msgs/endpoint~%# Describes a network endpoint.~%~%uint8[4]    ip          # The IP address of the endpoint.~%uint16      port        # The port of the endpoint.~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'start_tcp_client-request)))
  "Returns full string definition for message of type 'start_tcp_client-request"
  (cl:format cl:nil "# Starts a new TCP client on the driver.~%~%endpoint    local_endpoint      # The local endpoint of the client.~%endpoint    remote_endpoint     # The remote endpoint of the server to connect to.~%~%~%================================================================================~%MSG: tcpip_msgs/endpoint~%# Describes a network endpoint.~%~%uint8[4]    ip          # The IP address of the endpoint.~%uint16      port        # The port of the endpoint.~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <start_tcp_client-request>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'local_endpoint))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'remote_endpoint))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <start_tcp_client-request>))
  "Converts a ROS message object to a list"
  (cl:list 'start_tcp_client-request
    (cl:cons ':local_endpoint (local_endpoint msg))
    (cl:cons ':remote_endpoint (remote_endpoint msg))
))
;//! \htmlinclude start_tcp_client-response.msg.html

(cl:defclass <start_tcp_client-response> (roslisp-msg-protocol:ros-message)
  ((client_id
    :reader client_id
    :initarg :client_id
    :type cl:integer
    :initform 0))
)

(cl:defclass start_tcp_client-response (<start_tcp_client-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <start_tcp_client-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'start_tcp_client-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-srv:<start_tcp_client-response> is deprecated: use tcpip_msgs-srv:start_tcp_client-response instead.")))

(cl:ensure-generic-function 'client_id-val :lambda-list '(m))
(cl:defmethod client_id-val ((m <start_tcp_client-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-srv:client_id-val is deprecated.  Use tcpip_msgs-srv:client_id instead.")
  (client_id m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <start_tcp_client-response>) ostream)
  "Serializes a message object of type '<start_tcp_client-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'client_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'client_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'client_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'client_id)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <start_tcp_client-response>) istream)
  "Deserializes a message object of type '<start_tcp_client-response>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'client_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'client_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'client_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'client_id)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<start_tcp_client-response>)))
  "Returns string type for a service object of type '<start_tcp_client-response>"
  "tcpip_msgs/start_tcp_clientResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'start_tcp_client-response)))
  "Returns string type for a service object of type 'start_tcp_client-response"
  "tcpip_msgs/start_tcp_clientResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<start_tcp_client-response>)))
  "Returns md5sum for a message object of type '<start_tcp_client-response>"
  "19f7fb7aace41e6e0e319746a4d9e338")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'start_tcp_client-response)))
  "Returns md5sum for a message object of type 'start_tcp_client-response"
  "19f7fb7aace41e6e0e319746a4d9e338")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<start_tcp_client-response>)))
  "Returns full string definition for message of type '<start_tcp_client-response>"
  (cl:format cl:nil "~%uint32      client_id           # If successful, provides the ID of the started client.~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'start_tcp_client-response)))
  "Returns full string definition for message of type 'start_tcp_client-response"
  (cl:format cl:nil "~%uint32      client_id           # If successful, provides the ID of the started client.~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <start_tcp_client-response>))
  (cl:+ 0
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <start_tcp_client-response>))
  "Converts a ROS message object to a list"
  (cl:list 'start_tcp_client-response
    (cl:cons ':client_id (client_id msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'start_tcp_client)))
  'start_tcp_client-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'start_tcp_client)))
  'start_tcp_client-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'start_tcp_client)))
  "Returns string type for a service object of type '<start_tcp_client>"
  "tcpip_msgs/start_tcp_client")