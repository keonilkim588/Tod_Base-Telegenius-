; Auto-generated. Do not edit!


(cl:in-package tod_msgs-msg)


;//! \htmlinclude TurnSignal.msg.html

(cl:defclass <TurnSignal> (roslisp-msg-protocol:ros-message)
  ((data
    :reader data
    :initarg :data
    :type cl:fixnum
    :initform 0))
)

(cl:defclass TurnSignal (<TurnSignal>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <TurnSignal>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'TurnSignal)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tod_msgs-msg:<TurnSignal> is deprecated: use tod_msgs-msg:TurnSignal instead.")))

(cl:ensure-generic-function 'data-val :lambda-list '(m))
(cl:defmethod data-val ((m <TurnSignal>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:data-val is deprecated.  Use tod_msgs-msg:data instead.")
  (data m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<TurnSignal>)))
    "Constants for message type '<TurnSignal>"
  '((:NONE . 0)
    (:LEFT . 1)
    (:RIGHT . 2)
    (:HAZARD . 3))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'TurnSignal)))
    "Constants for message type 'TurnSignal"
  '((:NONE . 0)
    (:LEFT . 1)
    (:RIGHT . 2)
    (:HAZARD . 3))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <TurnSignal>) ostream)
  "Serializes a message object of type '<TurnSignal>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'data)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <TurnSignal>) istream)
  "Deserializes a message object of type '<TurnSignal>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'data)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<TurnSignal>)))
  "Returns string type for a message object of type '<TurnSignal>"
  "tod_msgs/TurnSignal")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'TurnSignal)))
  "Returns string type for a message object of type 'TurnSignal"
  "tod_msgs/TurnSignal")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<TurnSignal>)))
  "Returns md5sum for a message object of type '<TurnSignal>"
  "5da061e0edcfa9d3cc2214f57a4eeccc")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'TurnSignal)))
  "Returns md5sum for a message object of type 'TurnSignal"
  "5da061e0edcfa9d3cc2214f57a4eeccc")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<TurnSignal>)))
  "Returns full string definition for message of type '<TurnSignal>"
  (cl:format cl:nil "uint8 NONE = 0~%uint8 LEFT = 1~%uint8 RIGHT = 2~%uint8 HAZARD = 3~%~%uint8 data~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'TurnSignal)))
  "Returns full string definition for message of type 'TurnSignal"
  (cl:format cl:nil "uint8 NONE = 0~%uint8 LEFT = 1~%uint8 RIGHT = 2~%uint8 HAZARD = 3~%~%uint8 data~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <TurnSignal>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <TurnSignal>))
  "Converts a ROS message object to a list"
  (cl:list 'TurnSignal
    (cl:cons ':data (data msg))
))
