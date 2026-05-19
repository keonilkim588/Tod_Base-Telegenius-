; Auto-generated. Do not edit!


(cl:in-package tod_msgs-msg)


;//! \htmlinclude Shift.msg.html

(cl:defclass <Shift> (roslisp-msg-protocol:ros-message)
  ((data
    :reader data
    :initarg :data
    :type cl:fixnum
    :initform 0))
)

(cl:defclass Shift (<Shift>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Shift>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Shift)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tod_msgs-msg:<Shift> is deprecated: use tod_msgs-msg:Shift instead.")))

(cl:ensure-generic-function 'data-val :lambda-list '(m))
(cl:defmethod data-val ((m <Shift>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:data-val is deprecated.  Use tod_msgs-msg:data instead.")
  (data m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<Shift>)))
    "Constants for message type '<Shift>"
  '((:PARKING . 0)
    (:REVERSE . 7)
    (:NEUTRAL . 6)
    (:DRIVE . 5))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'Shift)))
    "Constants for message type 'Shift"
  '((:PARKING . 0)
    (:REVERSE . 7)
    (:NEUTRAL . 6)
    (:DRIVE . 5))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Shift>) ostream)
  "Serializes a message object of type '<Shift>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'data)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Shift>) istream)
  "Deserializes a message object of type '<Shift>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'data)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Shift>)))
  "Returns string type for a message object of type '<Shift>"
  "tod_msgs/Shift")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Shift)))
  "Returns string type for a message object of type 'Shift"
  "tod_msgs/Shift")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Shift>)))
  "Returns md5sum for a message object of type '<Shift>"
  "9a44aa148741671ea6b81266a7734fe5")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Shift)))
  "Returns md5sum for a message object of type 'Shift"
  "9a44aa148741671ea6b81266a7734fe5")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Shift>)))
  "Returns full string definition for message of type '<Shift>"
  (cl:format cl:nil "uint8 PARKING = 0~%uint8 REVERSE = 7~%uint8 NEUTRAL = 6~%uint8 DRIVE   = 5~%~%uint8 data~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Shift)))
  "Returns full string definition for message of type 'Shift"
  (cl:format cl:nil "uint8 PARKING = 0~%uint8 REVERSE = 7~%uint8 NEUTRAL = 6~%uint8 DRIVE   = 5~%~%uint8 data~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Shift>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Shift>))
  "Converts a ROS message object to a list"
  (cl:list 'Shift
    (cl:cons ':data (data msg))
))
