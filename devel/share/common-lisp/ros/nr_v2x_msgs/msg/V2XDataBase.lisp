; Auto-generated. Do not edit!


(cl:in-package nr_v2x_msgs-msg)


;//! \htmlinclude V2XDataBase.msg.html

(cl:defclass <V2XDataBase> (roslisp-msg-protocol:ros-message)
  ((eDeviceType
    :reader eDeviceType
    :initarg :eDeviceType
    :type cl:fixnum
    :initform 0)
   (eTeleCommType
    :reader eTeleCommType
    :initarg :eTeleCommType
    :type cl:fixnum
    :initform 0)
   (unDeviceId
    :reader unDeviceId
    :initarg :unDeviceId
    :type cl:integer
    :initform 0)
   (ulTimeStamp
    :reader ulTimeStamp
    :initarg :ulTimeStamp
    :type cl:integer
    :initform 0)
   (eServiceId
    :reader eServiceId
    :initarg :eServiceId
    :type cl:fixnum
    :initform 0)
   (eActionType
    :reader eActionType
    :initarg :eActionType
    :type cl:fixnum
    :initform 0)
   (eRegionId
    :reader eRegionId
    :initarg :eRegionId
    :type cl:fixnum
    :initform 0)
   (ePayloadType
    :reader ePayloadType
    :initarg :ePayloadType
    :type cl:fixnum
    :initform 0)
   (eCommId
    :reader eCommId
    :initarg :eCommId
    :type cl:fixnum
    :initform 0)
   (usDbVer
    :reader usDbVer
    :initarg :usDbVer
    :type cl:fixnum
    :initform 0)
   (usHwVer
    :reader usHwVer
    :initarg :usHwVer
    :type cl:fixnum
    :initform 0)
   (usSwVer
    :reader usSwVer
    :initarg :usSwVer
    :type cl:fixnum
    :initform 0)
   (ulPayloadLength
    :reader ulPayloadLength
    :initarg :ulPayloadLength
    :type cl:integer
    :initform 0))
)

(cl:defclass V2XDataBase (<V2XDataBase>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <V2XDataBase>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'V2XDataBase)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name nr_v2x_msgs-msg:<V2XDataBase> is deprecated: use nr_v2x_msgs-msg:V2XDataBase instead.")))

(cl:ensure-generic-function 'eDeviceType-val :lambda-list '(m))
(cl:defmethod eDeviceType-val ((m <V2XDataBase>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:eDeviceType-val is deprecated.  Use nr_v2x_msgs-msg:eDeviceType instead.")
  (eDeviceType m))

(cl:ensure-generic-function 'eTeleCommType-val :lambda-list '(m))
(cl:defmethod eTeleCommType-val ((m <V2XDataBase>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:eTeleCommType-val is deprecated.  Use nr_v2x_msgs-msg:eTeleCommType instead.")
  (eTeleCommType m))

(cl:ensure-generic-function 'unDeviceId-val :lambda-list '(m))
(cl:defmethod unDeviceId-val ((m <V2XDataBase>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:unDeviceId-val is deprecated.  Use nr_v2x_msgs-msg:unDeviceId instead.")
  (unDeviceId m))

(cl:ensure-generic-function 'ulTimeStamp-val :lambda-list '(m))
(cl:defmethod ulTimeStamp-val ((m <V2XDataBase>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:ulTimeStamp-val is deprecated.  Use nr_v2x_msgs-msg:ulTimeStamp instead.")
  (ulTimeStamp m))

(cl:ensure-generic-function 'eServiceId-val :lambda-list '(m))
(cl:defmethod eServiceId-val ((m <V2XDataBase>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:eServiceId-val is deprecated.  Use nr_v2x_msgs-msg:eServiceId instead.")
  (eServiceId m))

(cl:ensure-generic-function 'eActionType-val :lambda-list '(m))
(cl:defmethod eActionType-val ((m <V2XDataBase>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:eActionType-val is deprecated.  Use nr_v2x_msgs-msg:eActionType instead.")
  (eActionType m))

(cl:ensure-generic-function 'eRegionId-val :lambda-list '(m))
(cl:defmethod eRegionId-val ((m <V2XDataBase>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:eRegionId-val is deprecated.  Use nr_v2x_msgs-msg:eRegionId instead.")
  (eRegionId m))

(cl:ensure-generic-function 'ePayloadType-val :lambda-list '(m))
(cl:defmethod ePayloadType-val ((m <V2XDataBase>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:ePayloadType-val is deprecated.  Use nr_v2x_msgs-msg:ePayloadType instead.")
  (ePayloadType m))

(cl:ensure-generic-function 'eCommId-val :lambda-list '(m))
(cl:defmethod eCommId-val ((m <V2XDataBase>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:eCommId-val is deprecated.  Use nr_v2x_msgs-msg:eCommId instead.")
  (eCommId m))

(cl:ensure-generic-function 'usDbVer-val :lambda-list '(m))
(cl:defmethod usDbVer-val ((m <V2XDataBase>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:usDbVer-val is deprecated.  Use nr_v2x_msgs-msg:usDbVer instead.")
  (usDbVer m))

(cl:ensure-generic-function 'usHwVer-val :lambda-list '(m))
(cl:defmethod usHwVer-val ((m <V2XDataBase>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:usHwVer-val is deprecated.  Use nr_v2x_msgs-msg:usHwVer instead.")
  (usHwVer m))

(cl:ensure-generic-function 'usSwVer-val :lambda-list '(m))
(cl:defmethod usSwVer-val ((m <V2XDataBase>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:usSwVer-val is deprecated.  Use nr_v2x_msgs-msg:usSwVer instead.")
  (usSwVer m))

(cl:ensure-generic-function 'ulPayloadLength-val :lambda-list '(m))
(cl:defmethod ulPayloadLength-val ((m <V2XDataBase>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:ulPayloadLength-val is deprecated.  Use nr_v2x_msgs-msg:ulPayloadLength instead.")
  (ulPayloadLength m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <V2XDataBase>) ostream)
  "Serializes a message object of type '<V2XDataBase>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eDeviceType)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'eDeviceType)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eTeleCommType)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'eTeleCommType)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'unDeviceId)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'unDeviceId)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'unDeviceId)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'unDeviceId)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'ulTimeStamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'ulTimeStamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'ulTimeStamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'ulTimeStamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'ulTimeStamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'ulTimeStamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'ulTimeStamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'ulTimeStamp)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eServiceId)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'eServiceId)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eActionType)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'eActionType)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eRegionId)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'eRegionId)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'ePayloadType)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'ePayloadType)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eCommId)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'eCommId)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'usDbVer)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'usDbVer)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'usHwVer)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'usHwVer)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'usSwVer)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'usSwVer)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'ulPayloadLength)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'ulPayloadLength)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'ulPayloadLength)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'ulPayloadLength)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <V2XDataBase>) istream)
  "Deserializes a message object of type '<V2XDataBase>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eDeviceType)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'eDeviceType)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eTeleCommType)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'eTeleCommType)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'unDeviceId)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'unDeviceId)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'unDeviceId)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'unDeviceId)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'ulTimeStamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'ulTimeStamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'ulTimeStamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'ulTimeStamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'ulTimeStamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'ulTimeStamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'ulTimeStamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'ulTimeStamp)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eServiceId)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'eServiceId)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eActionType)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'eActionType)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eRegionId)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'eRegionId)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'ePayloadType)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'ePayloadType)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eCommId)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'eCommId)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'usDbVer)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'usDbVer)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'usHwVer)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'usHwVer)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'usSwVer)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'usSwVer)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'ulPayloadLength)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'ulPayloadLength)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'ulPayloadLength)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'ulPayloadLength)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<V2XDataBase>)))
  "Returns string type for a message object of type '<V2XDataBase>"
  "nr_v2x_msgs/V2XDataBase")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'V2XDataBase)))
  "Returns string type for a message object of type 'V2XDataBase"
  "nr_v2x_msgs/V2XDataBase")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<V2XDataBase>)))
  "Returns md5sum for a message object of type '<V2XDataBase>"
  "90bbf0a3e9e3507898fdae51f90ccd58")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'V2XDataBase)))
  "Returns md5sum for a message object of type 'V2XDataBase"
  "90bbf0a3e9e3507898fdae51f90ccd58")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<V2XDataBase>)))
  "Returns full string definition for message of type '<V2XDataBase>"
  (cl:format cl:nil "uint16 eDeviceType~%uint16 eTeleCommType~%uint32 unDeviceId~%uint64 ulTimeStamp~%uint16 eServiceId~%uint16 eActionType~%uint16 eRegionId~%uint16 ePayloadType~%uint16 eCommId~%uint16 usDbVer~%uint16 usHwVer~%uint16 usSwVer~%uint32 ulPayloadLength~%# uint16 ulPayloadCrc16~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'V2XDataBase)))
  "Returns full string definition for message of type 'V2XDataBase"
  (cl:format cl:nil "uint16 eDeviceType~%uint16 eTeleCommType~%uint32 unDeviceId~%uint64 ulTimeStamp~%uint16 eServiceId~%uint16 eActionType~%uint16 eRegionId~%uint16 ePayloadType~%uint16 eCommId~%uint16 usDbVer~%uint16 usHwVer~%uint16 usSwVer~%uint32 ulPayloadLength~%# uint16 ulPayloadCrc16~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <V2XDataBase>))
  (cl:+ 0
     2
     2
     4
     8
     2
     2
     2
     2
     2
     2
     2
     2
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <V2XDataBase>))
  "Converts a ROS message object to a list"
  (cl:list 'V2XDataBase
    (cl:cons ':eDeviceType (eDeviceType msg))
    (cl:cons ':eTeleCommType (eTeleCommType msg))
    (cl:cons ':unDeviceId (unDeviceId msg))
    (cl:cons ':ulTimeStamp (ulTimeStamp msg))
    (cl:cons ':eServiceId (eServiceId msg))
    (cl:cons ':eActionType (eActionType msg))
    (cl:cons ':eRegionId (eRegionId msg))
    (cl:cons ':ePayloadType (ePayloadType msg))
    (cl:cons ':eCommId (eCommId msg))
    (cl:cons ':usDbVer (usDbVer msg))
    (cl:cons ':usHwVer (usHwVer msg))
    (cl:cons ':usSwVer (usSwVer msg))
    (cl:cons ':ulPayloadLength (ulPayloadLength msg))
))
