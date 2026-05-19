; Auto-generated. Do not edit!


(cl:in-package nr_v2x_msgs-srv)


;//! \htmlinclude V2XConfig-request.msg.html

(cl:defclass <V2XConfig-request> (roslisp-msg-protocol:ros-message)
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

(cl:defclass V2XConfig-request (<V2XConfig-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <V2XConfig-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'V2XConfig-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name nr_v2x_msgs-srv:<V2XConfig-request> is deprecated: use nr_v2x_msgs-srv:V2XConfig-request instead.")))

(cl:ensure-generic-function 'psid_ext-val :lambda-list '(m))
(cl:defmethod psid_ext-val ((m <V2XConfig-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:psid_ext-val is deprecated.  Use nr_v2x_msgs-srv:psid_ext instead.")
  (psid_ext m))

(cl:ensure-generic-function 'cast_mode-val :lambda-list '(m))
(cl:defmethod cast_mode-val ((m <V2XConfig-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:cast_mode-val is deprecated.  Use nr_v2x_msgs-srv:cast_mode instead.")
  (cast_mode m))

(cl:ensure-generic-function 'src_id-val :lambda-list '(m))
(cl:defmethod src_id-val ((m <V2XConfig-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:src_id-val is deprecated.  Use nr_v2x_msgs-srv:src_id instead.")
  (src_id m))

(cl:ensure-generic-function 'dst_id-val :lambda-list '(m))
(cl:defmethod dst_id-val ((m <V2XConfig-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:dst_id-val is deprecated.  Use nr_v2x_msgs-srv:dst_id instead.")
  (dst_id m))

(cl:ensure-generic-function 'eDeviceType-val :lambda-list '(m))
(cl:defmethod eDeviceType-val ((m <V2XConfig-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:eDeviceType-val is deprecated.  Use nr_v2x_msgs-srv:eDeviceType instead.")
  (eDeviceType m))

(cl:ensure-generic-function 'eTeleCommType-val :lambda-list '(m))
(cl:defmethod eTeleCommType-val ((m <V2XConfig-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:eTeleCommType-val is deprecated.  Use nr_v2x_msgs-srv:eTeleCommType instead.")
  (eTeleCommType m))

(cl:ensure-generic-function 'unDeviceId-val :lambda-list '(m))
(cl:defmethod unDeviceId-val ((m <V2XConfig-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:unDeviceId-val is deprecated.  Use nr_v2x_msgs-srv:unDeviceId instead.")
  (unDeviceId m))

(cl:ensure-generic-function 'eServiceId-val :lambda-list '(m))
(cl:defmethod eServiceId-val ((m <V2XConfig-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:eServiceId-val is deprecated.  Use nr_v2x_msgs-srv:eServiceId instead.")
  (eServiceId m))

(cl:ensure-generic-function 'eActionType-val :lambda-list '(m))
(cl:defmethod eActionType-val ((m <V2XConfig-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:eActionType-val is deprecated.  Use nr_v2x_msgs-srv:eActionType instead.")
  (eActionType m))

(cl:ensure-generic-function 'eRegionId-val :lambda-list '(m))
(cl:defmethod eRegionId-val ((m <V2XConfig-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:eRegionId-val is deprecated.  Use nr_v2x_msgs-srv:eRegionId instead.")
  (eRegionId m))

(cl:ensure-generic-function 'ePayloadType-val :lambda-list '(m))
(cl:defmethod ePayloadType-val ((m <V2XConfig-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:ePayloadType-val is deprecated.  Use nr_v2x_msgs-srv:ePayloadType instead.")
  (ePayloadType m))

(cl:ensure-generic-function 'eCommId-val :lambda-list '(m))
(cl:defmethod eCommId-val ((m <V2XConfig-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:eCommId-val is deprecated.  Use nr_v2x_msgs-srv:eCommId instead.")
  (eCommId m))

(cl:ensure-generic-function 'usDbVer-val :lambda-list '(m))
(cl:defmethod usDbVer-val ((m <V2XConfig-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:usDbVer-val is deprecated.  Use nr_v2x_msgs-srv:usDbVer instead.")
  (usDbVer m))

(cl:ensure-generic-function 'usHwVer-val :lambda-list '(m))
(cl:defmethod usHwVer-val ((m <V2XConfig-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:usHwVer-val is deprecated.  Use nr_v2x_msgs-srv:usHwVer instead.")
  (usHwVer m))

(cl:ensure-generic-function 'usSwVer-val :lambda-list '(m))
(cl:defmethod usSwVer-val ((m <V2XConfig-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:usSwVer-val is deprecated.  Use nr_v2x_msgs-srv:usSwVer instead.")
  (usSwVer m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <V2XConfig-request>) ostream)
  "Serializes a message object of type '<V2XConfig-request>"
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
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <V2XConfig-request>) istream)
  "Deserializes a message object of type '<V2XConfig-request>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<V2XConfig-request>)))
  "Returns string type for a service object of type '<V2XConfig-request>"
  "nr_v2x_msgs/V2XConfigRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'V2XConfig-request)))
  "Returns string type for a service object of type 'V2XConfig-request"
  "nr_v2x_msgs/V2XConfigRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<V2XConfig-request>)))
  "Returns md5sum for a message object of type '<V2XConfig-request>"
  "fcbe208c19e80412978385d98df18241")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'V2XConfig-request)))
  "Returns md5sum for a message object of type 'V2XConfig-request"
  "fcbe208c19e80412978385d98df18241")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<V2XConfig-request>)))
  "Returns full string definition for message of type '<V2XConfig-request>"
  (cl:format cl:nil "uint32 psid_ext~%uint8 cast_mode~%uint32 src_id~%uint32 dst_id~%~%uint16 eDeviceType~%uint16 eTeleCommType~%uint32 unDeviceId~%uint16 eServiceId~%uint16 eActionType~%uint16 eRegionId~%uint16 ePayloadType~%uint16 eCommId~%uint16 usDbVer~%uint16 usHwVer~%uint16 usSwVer~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'V2XConfig-request)))
  "Returns full string definition for message of type 'V2XConfig-request"
  (cl:format cl:nil "uint32 psid_ext~%uint8 cast_mode~%uint32 src_id~%uint32 dst_id~%~%uint16 eDeviceType~%uint16 eTeleCommType~%uint32 unDeviceId~%uint16 eServiceId~%uint16 eActionType~%uint16 eRegionId~%uint16 ePayloadType~%uint16 eCommId~%uint16 usDbVer~%uint16 usHwVer~%uint16 usSwVer~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <V2XConfig-request>))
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
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <V2XConfig-request>))
  "Converts a ROS message object to a list"
  (cl:list 'V2XConfig-request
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
;//! \htmlinclude V2XConfig-response.msg.html

(cl:defclass <V2XConfig-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil)
   (message
    :reader message
    :initarg :message
    :type cl:string
    :initform ""))
)

(cl:defclass V2XConfig-response (<V2XConfig-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <V2XConfig-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'V2XConfig-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name nr_v2x_msgs-srv:<V2XConfig-response> is deprecated: use nr_v2x_msgs-srv:V2XConfig-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <V2XConfig-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:success-val is deprecated.  Use nr_v2x_msgs-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <V2XConfig-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:message-val is deprecated.  Use nr_v2x_msgs-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <V2XConfig-response>) ostream)
  "Serializes a message object of type '<V2XConfig-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <V2XConfig-response>) istream)
  "Deserializes a message object of type '<V2XConfig-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<V2XConfig-response>)))
  "Returns string type for a service object of type '<V2XConfig-response>"
  "nr_v2x_msgs/V2XConfigResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'V2XConfig-response)))
  "Returns string type for a service object of type 'V2XConfig-response"
  "nr_v2x_msgs/V2XConfigResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<V2XConfig-response>)))
  "Returns md5sum for a message object of type '<V2XConfig-response>"
  "fcbe208c19e80412978385d98df18241")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'V2XConfig-response)))
  "Returns md5sum for a message object of type 'V2XConfig-response"
  "fcbe208c19e80412978385d98df18241")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<V2XConfig-response>)))
  "Returns full string definition for message of type '<V2XConfig-response>"
  (cl:format cl:nil "~%bool success~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'V2XConfig-response)))
  "Returns full string definition for message of type 'V2XConfig-response"
  (cl:format cl:nil "~%bool success~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <V2XConfig-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <V2XConfig-response>))
  "Converts a ROS message object to a list"
  (cl:list 'V2XConfig-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'V2XConfig)))
  'V2XConfig-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'V2XConfig)))
  'V2XConfig-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'V2XConfig)))
  "Returns string type for a service object of type '<V2XConfig>"
  "nr_v2x_msgs/V2XConfig")