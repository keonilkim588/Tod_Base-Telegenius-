; Auto-generated. Do not edit!


(cl:in-package tcpip_msgs-msg)


;//! \htmlinclude udp_packet.msg.html

(cl:defclass <udp_packet> (roslisp-msg-protocol:ros-message)
  ((data
    :reader data
    :initarg :data
    :type (cl:vector cl:fixnum)
   :initform (cl:make-array 0 :element-type 'cl:fixnum :initial-element 0))
   (remote_endpoint
    :reader remote_endpoint
    :initarg :remote_endpoint
    :type tcpip_msgs-msg:endpoint
    :initform (cl:make-instance 'tcpip_msgs-msg:endpoint)))
)

(cl:defclass udp_packet (<udp_packet>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <udp_packet>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'udp_packet)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-msg:<udp_packet> is deprecated: use tcpip_msgs-msg:udp_packet instead.")))

(cl:ensure-generic-function 'data-val :lambda-list '(m))
(cl:defmethod data-val ((m <udp_packet>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:data-val is deprecated.  Use tcpip_msgs-msg:data instead.")
  (data m))

(cl:ensure-generic-function 'remote_endpoint-val :lambda-list '(m))
(cl:defmethod remote_endpoint-val ((m <udp_packet>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:remote_endpoint-val is deprecated.  Use tcpip_msgs-msg:remote_endpoint instead.")
  (remote_endpoint m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <udp_packet>) ostream)
  "Serializes a message object of type '<udp_packet>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'data))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:write-byte (cl:ldb (cl:byte 8 0) ele) ostream))
   (cl:slot-value msg 'data))
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'remote_endpoint) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <udp_packet>) istream)
  "Deserializes a message object of type '<udp_packet>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'data) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'data)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:aref vals i)) (cl:read-byte istream)))))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'remote_endpoint) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<udp_packet>)))
  "Returns string type for a message object of type '<udp_packet>"
  "tcpip_msgs/udp_packet")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'udp_packet)))
  "Returns string type for a message object of type 'udp_packet"
  "tcpip_msgs/udp_packet")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<udp_packet>)))
  "Returns md5sum for a message object of type '<udp_packet>"
  "971c2b1ae3682493302636c55139f411")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'udp_packet)))
  "Returns md5sum for a message object of type 'udp_packet"
  "971c2b1ae3682493302636c55139f411")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<udp_packet>)))
  "Returns full string definition for message of type '<udp_packet>"
  (cl:format cl:nil "# A data packet transferred via UDP.~%~%uint8[]     data                # The packet's data bytes. ~%endpoint    remote_endpoint     # The remote endpoint for/of the packet.~%================================================================================~%MSG: tcpip_msgs/endpoint~%# Describes a network endpoint.~%~%uint8[4]    ip          # The IP address of the endpoint.~%uint16      port        # The port of the endpoint.~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'udp_packet)))
  "Returns full string definition for message of type 'udp_packet"
  (cl:format cl:nil "# A data packet transferred via UDP.~%~%uint8[]     data                # The packet's data bytes. ~%endpoint    remote_endpoint     # The remote endpoint for/of the packet.~%================================================================================~%MSG: tcpip_msgs/endpoint~%# Describes a network endpoint.~%~%uint8[4]    ip          # The IP address of the endpoint.~%uint16      port        # The port of the endpoint.~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <udp_packet>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'data) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 1)))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'remote_endpoint))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <udp_packet>))
  "Converts a ROS message object to a list"
  (cl:list 'udp_packet
    (cl:cons ':data (data msg))
    (cl:cons ':remote_endpoint (remote_endpoint msg))
))
