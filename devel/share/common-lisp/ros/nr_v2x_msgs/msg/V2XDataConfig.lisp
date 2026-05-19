; Auto-generated. Do not edit!


(cl:in-package nr_v2x_msgs-msg)


;//! \htmlinclude V2XDataConfig.msg.html

(cl:defclass <V2XDataConfig> (roslisp-msg-protocol:ros-message)
  ((psid_ext
    :reader psid_ext
    :initarg :psid_ext
    :type cl:integer
    :initform 0)
   (cast_mode
    :reader cast_mode
    :initarg :cast_mode
    :type cl:fixnum
    :initform 0)
   (src_id
    :reader src_id
    :initarg :src_id
    :type cl:integer
    :initform 0)
   (dst_id
    :reader dst_id
    :initarg :dst_id
    :type cl:integer
    :initform 0)
   (eDeviceType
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
    :initform 0))
)

(cl:defclass V2XDataConfig (<V2XDataConfig>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <V2XDataConfig>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'V2XDataConfig)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name nr_v2x_msgs-msg:<V2XDataConfig> is deprecated: use nr_v2x_msgs-msg:V2XDataConfig instead.")))

(cl:ensure-generic-function 'psid_ext-val :lambda-list '(m))
(cl:defmethod psid_ext-val ((m <V2XDataConfig>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:psid_ext-val is deprecated.  Use nr_v2x_msgs-msg:psid_ext instead.")
  (psid_ext m))

(cl:ensure-generic-function 'cast_mode-val :lambda-list '(m))
(cl:defmethod cast_mode-val ((m <V2XDataConfig>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:cast_mode-val is deprecated.  Use nr_v2x_msgs-msg:cast_mode instead.")
  (cast_mode m))

(cl:ensure-generic-function 'src_id-val :lambda-list '(m))
(cl:defmethod src_id-val ((m <V2XDataConfig>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:src_id-val is deprecated.  Use nr_v2x_msgs-msg:src_id instead.")
  (src_id m))

(cl:ensure-generic-function 'dst_id-val :lambda-list '(m))
(cl:defmethod dst_id-val ((m <V2XDataConfig>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:dst_id-val is deprecated.  Use nr_v2x_msgs-msg:dst_id instead.")
  (dst_id m))

(cl:ensure-generic-function 'eDeviceType-val :lambda-list '(m))
(cl:defmethod eDeviceType-val ((m <V2XDataConfig>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:eDeviceType-val is deprecated.  Use nr_v2x_msgs-msg:eDeviceType instead.")
  (eDeviceType m))

(cl:ensure-generic-function 'eTeleCommType-val :lambda-list '(m))
(cl:defmethod eTeleCommType-val ((m <V2XDataConfig>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:eTeleCommType-val is deprecated.  Use nr_v2x_msgs-msg:eTeleCommType instead.")
  (eTeleCommType m))

(cl:ensure-generic-function 'unDeviceId-val :lambda-list '(m))
(cl:defmethod unDeviceId-val ((m <V2XDataConfig>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:unDeviceId-val is deprecated.  Use nr_v2x_msgs-msg:unDeviceId instead.")
  (unDeviceId m))

(cl:ensure-generic-function 'eServiceId-val :lambda-list '(m))
(cl:defmethod eServiceId-val ((m <V2XDataConfig>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:eServiceId-val is deprecated.  Use nr_v2x_msgs-msg:eServiceId instead.")
  (eServiceId m))

(cl:ensure-generic-function 'eActionType-val :lambda-list '(m))
(cl:defmethod eActionType-val ((m <V2XDataConfig>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:eActionType-val is deprecated.  Use nr_v2x_msgs-msg:eActionType instead.")
  (eActionType m))

(cl:ensure-generic-function 'eRegionId-val :lambda-list '(m))
(cl:defmethod eRegionId-val ((m <V2XDataConfig>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:eRegionId-val is deprecated.  Use nr_v2x_msgs-msg:eRegionId instead.")
  (eRegionId m))

(cl:ensure-generic-function 'ePayloadType-val :lambda-list '(m))
(cl:defmethod ePayloadType-val ((m <V2XDataConfig>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:ePayloadType-val is deprecated.  Use nr_v2x_msgs-msg:ePayloadType instead.")
  (ePayloadType m))

(cl:ensure-generic-function 'eCommId-val :lambda-list '(m))
(cl:defmethod eCommId-val ((m <V2XDataConfig>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:eCommId-val is deprecated.  Use nr_v2x_msgs-msg:eCommId instead.")
  (eCommId m))

(cl:ensure-generic-function 'usDbVer-val :lambda-list '(m))
(cl:defmethod usDbVer-val ((m <V2XDataConfig>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:usDbVer-val is deprecated.  Use nr_v2x_msgs-msg:usDbVer instead.")
  (usDbVer m))

(cl:ensure-generic-function 'usHwVer-val :lambda-list '(m))
(cl:defmethod usHwVer-val ((m <V2XDataConfig>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:usHwVer-val is deprecated.  Use nr_v2x_msgs-msg:usHwVer instead.")
  (usHwVer m))

(cl:ensure-generic-function 'usSwVer-val :lambda-list '(m))
(cl:defmethod usSwVer-val ((m <V2XDataConfig>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-msg:usSwVer-val is deprecated.  Use nr_v2x_msgs-msg:usSwVer instead.")
  (usSwVer m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <V2XDataConfig>) ostream)
  "Serializes a message object of type '<V2XDataConfig>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'psid_ext)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'psid_ext)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'psid_ext)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'psid_ext)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'cast_mode)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'src_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'src_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'src_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'src_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'dst_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'dst_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'dst_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'dst_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eDeviceType)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'eDeviceType)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eTeleCommType)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'eTeleCommType)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'unDeviceId)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'unDeviceId)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'unDeviceId)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'unDeviceId)) ostream)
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
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <V2XDataConfig>) istream)
  "Deserializes a message object of type '<V2XDataConfig>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'psid_ext)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'psid_ext)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'psid_ext)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'psid_ext)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'cast_mode)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'src_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'src_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'src_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'src_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'dst_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'dst_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'dst_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'dst_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eDeviceType)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'eDeviceType)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eTeleCommType)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'eTeleCommType)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'unDeviceId)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'unDeviceId)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'unDeviceId)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'unDeviceId)) (cl:read-byte istream))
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
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<V2XDataConfig>)))
  "Returns string type for a message object of type '<V2XDataConfig>"
  "nr_v2x_msgs/V2XDataConfig")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'V2XDataConfig)))
  "Returns string type for a message object of type 'V2XDataConfig"
  "nr_v2x_msgs/V2XDataConfig")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<V2XDataConfig>)))
  "Returns md5sum for a message object of type '<V2XDataConfig>"
  "adf976b4f15cc5b52e0e38c7375819bd")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'V2XDataConfig)))
  "Returns md5sum for a message object of type 'V2XDataConfig"
  "adf976b4f15cc5b52e0e38c7375819bd")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<V2XDataConfig>)))
  "Returns full string definition for message of type '<V2XDataConfig>"
  (cl:format cl:nil "uint32 psid_ext~%uint8 cast_mode~%uint32 src_id~%uint32 dst_id~%~%uint16 eDeviceType~%uint16 eTeleCommType~%uint32 unDeviceId~%uint16 eServiceId~%uint16 eActionType~%uint16 eRegionId~%uint16 ePayloadType~%uint16 eCommId~%uint16 usDbVer~%uint16 usHwVer~%uint16 usSwVer~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'V2XDataConfig)))
  "Returns full string definition for message of type 'V2XDataConfig"
  (cl:format cl:nil "uint32 psid_ext~%uint8 cast_mode~%uint32 src_id~%uint32 dst_id~%~%uint16 eDeviceType~%uint16 eTeleCommType~%uint32 unDeviceId~%uint16 eServiceId~%uint16 eActionType~%uint16 eRegionId~%uint16 ePayloadType~%uint16 eCommId~%uint16 usDbVer~%uint16 usHwVer~%uint16 usSwVer~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <V2XDataConfig>))
  (cl:+ 0
     4
     1
     4
     4
     2
     2
     4
     2
     2
     2
     2
     2
     2
     2
     2
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <V2XDataConfig>))
  "Converts a ROS message object to a list"
  (cl:list 'V2XDataConfig
    (cl:cons ':psid_ext (psid_ext msg))
    (cl:cons ':cast_mode (cast_mode msg))
    (cl:cons ':src_id (src_id msg))
    (cl:cons ':dst_id (dst_id msg))
    (cl:cons ':eDeviceType (eDeviceType msg))
    (cl:cons ':eTeleCommType (eTeleCommType msg))
    (cl:cons ':unDeviceId (unDeviceId msg))
    (cl:cons ':eServiceId (eServiceId msg))
    (cl:cons ':eActionType (eActionType msg))
    (cl:cons ':eRegionId (eRegionId msg))
    (cl:cons ':ePayloadType (ePayloadType msg))
    (cl:cons ':eCommId (eCommId msg))
    (cl:cons ':usDbVer (usDbVer msg))
    (cl:cons ':usHwVer (usHwVer msg))
    (cl:cons ':usSwVer (usSwVer msg))
))
