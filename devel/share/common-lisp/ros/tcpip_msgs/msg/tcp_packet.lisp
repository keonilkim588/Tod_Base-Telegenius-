; Auto-generated. Do not edit!


(cl:in-package tcpip_msgs-msg)


;//! \htmlinclude tcp_packet.msg.html

(cl:defclass <tcp_packet> (roslisp-msg-protocol:ros-message)
  ((data
    :reader data
    :initarg :data
    :type (cl:vector cl:fixnum)
   :initform (cl:make-array 0 :element-type 'cl:fixnum :initial-element 0))
   (time_stamp
    :reader time_stamp
    :initarg :time_stamp
    :type cl:integer
    :initform 0))
)

(cl:defclass tcp_packet (<tcp_packet>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <tcp_packet>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'tcp_packet)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-msg:<tcp_packet> is deprecated: use tcpip_msgs-msg:tcp_packet instead.")))

(cl:ensure-generic-function 'data-val :lambda-list '(m))
(cl:defmethod data-val ((m <tcp_packet>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:data-val is deprecated.  Use tcpip_msgs-msg:data instead.")
  (data m))

(cl:ensure-generic-function 'time_stamp-val :lambda-list '(m))
(cl:defmethod time_stamp-val ((m <tcp_packet>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:time_stamp-val is deprecated.  Use tcpip_msgs-msg:time_stamp instead.")
  (time_stamp m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <tcp_packet>) ostream)
  "Serializes a message object of type '<tcp_packet>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'data))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:write-byte (cl:ldb (cl:byte 8 0) ele) ostream))
   (cl:slot-value msg 'data))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'time_stamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'time_stamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'time_stamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'time_stamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'time_stamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'time_stamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'time_stamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'time_stamp)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <tcp_packet>) istream)
  "Deserializes a message object of type '<tcp_packet>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'data) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'data)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:aref vals i)) (cl:read-byte istream)))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'time_stamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'time_stamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'time_stamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'time_stamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'time_stamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'time_stamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'time_stamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'time_stamp)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<tcp_packet>)))
  "Returns string type for a message object of type '<tcp_packet>"
  "tcpip_msgs/tcp_packet")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'tcp_packet)))
  "Returns string type for a message object of type 'tcp_packet"
  "tcpip_msgs/tcp_packet")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<tcp_packet>)))
  "Returns md5sum for a message object of type '<tcp_packet>"
  "bfaf4e35cd8c4eeb73ab5bf75eb1699c")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'tcp_packet)))
  "Returns md5sum for a message object of type 'tcp_packet"
  "bfaf4e35cd8c4eeb73ab5bf75eb1699c")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<tcp_packet>)))
  "Returns full string definition for message of type '<tcp_packet>"
  (cl:format cl:nil "# A data packet transferred via TCP.~%~%uint8[]     data                # The packet's data bytes. ~%uint64      time_stamp~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'tcp_packet)))
  "Returns full string definition for message of type 'tcp_packet"
  (cl:format cl:nil "# A data packet transferred via TCP.~%~%uint8[]     data                # The packet's data bytes. ~%uint64      time_stamp~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <tcp_packet>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'data) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 1)))
     8
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <tcp_packet>))
  "Converts a ROS message object to a list"
  (cl:list 'tcp_packet
    (cl:cons ':data (data msg))
    (cl:cons ':time_stamp (time_stamp msg))
))
