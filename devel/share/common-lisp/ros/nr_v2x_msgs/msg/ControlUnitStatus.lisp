; Auto-generated. Do not edit!


(cl:in-package nr_v2x_msgs-msg)


;//! \htmlinclude ControlUnitStatus.msg.html

(cl:defclass <ControlUnitStatus> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (dev_type
    :reader dev_type
    :initarg :dev_type
    :type cl:fixnum
    :initform 0)
   (tx_rx
    :reader tx_rx
    :initarg :tx_rx
    :type cl:fixnum
    :initform 0)
   (dev_id
    :reader dev_id
    :initarg :dev_id
    :type cl:integer
    :initform 0)
   (hw_ver
    :reader hw_ver
    :initarg :hw_ver
    :type cl:fixnum
    :initform 0)
   (sw_ver
    :reader sw_ver
    :initarg :sw_ver
    :type cl:fixnum
    :initform 0)
   (device_timestamp
    :reader device_timestamp
    :initarg :device_timestamp
    :type cl:integer
    :initform 0)
   (cpu_temp
    :reader cpu_temp
    :initarg :cpu_temp
    :type cl:fixnum
    :initform 0)
   (peri_temp
    :reader peri_temp
    :initarg :peri_temp
    :type cl:fixnum
    :initform 0))
)

(cl:defclass ControlUnitStatus (<ControlUnitStatus>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ControlUnitStatus>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ControlUnitStatus)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name nr_v2x_msgs-msg:<ControlUnitStatus> is deprecated: use nr_v2x_msgs-msg:ControlUnitStatus instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <ControlUnitStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:header-val is deprecated.  Use nr_v2x_msgs-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'dev_type-val :lambda-list '(m))
(cl:defmethod dev_type-val ((m <ControlUnitStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:dev_type-val is deprecated.  Use nr_v2x_msgs-msg:dev_type instead.")
  (dev_type m))

(cl:ensure-generic-function 'tx_rx-val :lambda-list '(m))
(cl:defmethod tx_rx-val ((m <ControlUnitStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:tx_rx-val is deprecated.  Use nr_v2x_msgs-msg:tx_rx instead.")
  (tx_rx m))

(cl:ensure-generic-function 'dev_id-val :lambda-list '(m))
(cl:defmethod dev_id-val ((m <ControlUnitStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:dev_id-val is deprecated.  Use nr_v2x_msgs-msg:dev_id instead.")
  (dev_id m))

(cl:ensure-generic-function 'hw_ver-val :lambda-list '(m))
(cl:defmethod hw_ver-val ((m <ControlUnitStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:hw_ver-val is deprecated.  Use nr_v2x_msgs-msg:hw_ver instead.")
  (hw_ver m))

(cl:ensure-generic-function 'sw_ver-val :lambda-list '(m))
(cl:defmethod sw_ver-val ((m <ControlUnitStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:sw_ver-val is deprecated.  Use nr_v2x_msgs-msg:sw_ver instead.")
  (sw_ver m))

(cl:ensure-generic-function 'device_timestamp-val :lambda-list '(m))
(cl:defmethod device_timestamp-val ((m <ControlUnitStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:device_timestamp-val is deprecated.  Use nr_v2x_msgs-msg:device_timestamp instead.")
  (device_timestamp m))

(cl:ensure-generic-function 'cpu_temp-val :lambda-list '(m))
(cl:defmethod cpu_temp-val ((m <ControlUnitStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:cpu_temp-val is deprecated.  Use nr_v2x_msgs-msg:cpu_temp instead.")
  (cpu_temp m))

(cl:ensure-generic-function 'peri_temp-val :lambda-list '(m))
(cl:defmethod peri_temp-val ((m <ControlUnitStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:peri_temp-val is deprecated.  Use nr_v2x_msgs-msg:peri_temp instead.")
  (peri_temp m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<ControlUnitStatus>)))
    "Constants for message type '<ControlUnitStatus>"
  '((:DEVTYPE_OBU_MODEM . 10)
    (:DEVTYPE_OBU . 11)
    (:DEVTYPE_RSU_MODEM . 20)
    (:DEVTYPE_RSU . 21)
    (:DEVTYPE_RSU_CONTROL . 22)
    (:TXRX_TX . 0)
    (:TXRX_RX . 1)
    (:TEMPERATURE_NO_MEASURE . -128)
    (:TEMPERATURE_LIMIT_OVER . 127)
    (:TEMPERATURE_LIMIT_BELOW . -127))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'ControlUnitStatus)))
    "Constants for message type 'ControlUnitStatus"
  '((:DEVTYPE_OBU_MODEM . 10)
    (:DEVTYPE_OBU . 11)
    (:DEVTYPE_RSU_MODEM . 20)
    (:DEVTYPE_RSU . 21)
    (:DEVTYPE_RSU_CONTROL . 22)
    (:TXRX_TX . 0)
    (:TXRX_RX . 1)
    (:TEMPERATURE_NO_MEASURE . -128)
    (:TEMPERATURE_LIMIT_OVER . 127)
    (:TEMPERATURE_LIMIT_BELOW . -127))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ControlUnitStatus>) ostream)
  "Serializes a message object of type '<ControlUnitStatus>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'dev_type)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'tx_rx)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'dev_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'dev_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'dev_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'dev_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'hw_ver)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'hw_ver)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'sw_ver)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'sw_ver)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'device_timestamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'device_timestamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'device_timestamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'device_timestamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'device_timestamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'device_timestamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'device_timestamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'device_timestamp)) ostream)
  (cl:let* ((signed (cl:slot-value msg 'cpu_temp)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'peri_temp)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ControlUnitStatus>) istream)
  "Deserializes a message object of type '<ControlUnitStatus>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'dev_type)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'tx_rx)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'dev_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'dev_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'dev_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'dev_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'hw_ver)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'hw_ver)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'sw_ver)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'sw_ver)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'device_timestamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'device_timestamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'device_timestamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'device_timestamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'device_timestamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'device_timestamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'device_timestamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'device_timestamp)) (cl:read-byte istream))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'cpu_temp) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'peri_temp) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ControlUnitStatus>)))
  "Returns string type for a message object of type '<ControlUnitStatus>"
  "nr_v2x_msgs/ControlUnitStatus")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ControlUnitStatus)))
  "Returns string type for a message object of type 'ControlUnitStatus"
  "nr_v2x_msgs/ControlUnitStatus")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ControlUnitStatus>)))
  "Returns md5sum for a message object of type '<ControlUnitStatus>"
  "92014336cc8b282b69dd71a84a2ce0ae")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ControlUnitStatus)))
  "Returns md5sum for a message object of type 'ControlUnitStatus"
  "92014336cc8b282b69dd71a84a2ce0ae")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ControlUnitStatus>)))
  "Returns full string definition for message of type '<ControlUnitStatus>"
  (cl:format cl:nil "# nr_v2x_msgs/ControlUnitStatus.msg~%uint8 DEVTYPE_OBU_MODEM=10~%uint8 DEVTYPE_OBU=11~%uint8 DEVTYPE_RSU_MODEM=20~%uint8 DEVTYPE_RSU=21~%uint8 DEVTYPE_RSU_CONTROL=22~%~%uint8 TXRX_TX=0~%uint8 TXRX_RX=1~%~%int8  TEMPERATURE_NO_MEASURE=-128~%int8  TEMPERATURE_LIMIT_OVER=127~%int8  TEMPERATURE_LIMIT_BELOW=-127~%~%std_msgs/Header header~%~%uint8  dev_type                      # =22~%uint8  tx_rx~%uint32 dev_id~%uint16 hw_ver~%uint16 sw_ver~%uint64 device_timestamp~%~%int8   cpu_temp                      # V2만 존재, 아니면 NO_MEASURE~%int8   peri_temp~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ControlUnitStatus)))
  "Returns full string definition for message of type 'ControlUnitStatus"
  (cl:format cl:nil "# nr_v2x_msgs/ControlUnitStatus.msg~%uint8 DEVTYPE_OBU_MODEM=10~%uint8 DEVTYPE_OBU=11~%uint8 DEVTYPE_RSU_MODEM=20~%uint8 DEVTYPE_RSU=21~%uint8 DEVTYPE_RSU_CONTROL=22~%~%uint8 TXRX_TX=0~%uint8 TXRX_RX=1~%~%int8  TEMPERATURE_NO_MEASURE=-128~%int8  TEMPERATURE_LIMIT_OVER=127~%int8  TEMPERATURE_LIMIT_BELOW=-127~%~%std_msgs/Header header~%~%uint8  dev_type                      # =22~%uint8  tx_rx~%uint32 dev_id~%uint16 hw_ver~%uint16 sw_ver~%uint64 device_timestamp~%~%int8   cpu_temp                      # V2만 존재, 아니면 NO_MEASURE~%int8   peri_temp~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ControlUnitStatus>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     1
     1
     4
     2
     2
     8
     1
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ControlUnitStatus>))
  "Converts a ROS message object to a list"
  (cl:list 'ControlUnitStatus
    (cl:cons ':header (header msg))
    (cl:cons ':dev_type (dev_type msg))
    (cl:cons ':tx_rx (tx_rx msg))
    (cl:cons ':dev_id (dev_id msg))
    (cl:cons ':hw_ver (hw_ver msg))
    (cl:cons ':sw_ver (sw_ver msg))
    (cl:cons ':device_timestamp (device_timestamp msg))
    (cl:cons ':cpu_temp (cpu_temp msg))
    (cl:cons ':peri_temp (peri_temp msg))
))
