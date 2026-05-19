; Auto-generated. Do not edit!


(cl:in-package tod_msgs-msg)


;//! \htmlinclude SafetyDriverStatus.msg.html

(cl:defclass <SafetyDriverStatus> (roslisp-msg-protocol:ros-message)
  ((vehicle_emergency_stop_released
    :reader vehicle_emergency_stop_released
    :initarg :vehicle_emergency_stop_released
    :type cl:boolean
    :initform cl:nil)
   (vehicle_EPS_approved
    :reader vehicle_EPS_approved
    :initarg :vehicle_EPS_approved
    :type cl:boolean
    :initform cl:nil)
   (vehicle_ACC_approved
    :reader vehicle_ACC_approved
    :initarg :vehicle_ACC_approved
    :type cl:boolean
    :initform cl:nil)
   (vehicle_EPS_Status
    :reader vehicle_EPS_Status
    :initarg :vehicle_EPS_Status
    :type cl:boolean
    :initform cl:nil)
   (vehicle_ACC_Status
    :reader vehicle_ACC_Status
    :initarg :vehicle_ACC_Status
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass SafetyDriverStatus (<SafetyDriverStatus>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SafetyDriverStatus>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SafetyDriverStatus)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tod_msgs-msg:<SafetyDriverStatus> is deprecated: use tod_msgs-msg:SafetyDriverStatus instead.")))

(cl:ensure-generic-function 'vehicle_emergency_stop_released-val :lambda-list '(m))
(cl:defmethod vehicle_emergency_stop_released-val ((m <SafetyDriverStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:vehicle_emergency_stop_released-val is deprecated.  Use tod_msgs-msg:vehicle_emergency_stop_released instead.")
  (vehicle_emergency_stop_released m))

(cl:ensure-generic-function 'vehicle_EPS_approved-val :lambda-list '(m))
(cl:defmethod vehicle_EPS_approved-val ((m <SafetyDriverStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:vehicle_EPS_approved-val is deprecated.  Use tod_msgs-msg:vehicle_EPS_approved instead.")
  (vehicle_EPS_approved m))

(cl:ensure-generic-function 'vehicle_ACC_approved-val :lambda-list '(m))
(cl:defmethod vehicle_ACC_approved-val ((m <SafetyDriverStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:vehicle_ACC_approved-val is deprecated.  Use tod_msgs-msg:vehicle_ACC_approved instead.")
  (vehicle_ACC_approved m))

(cl:ensure-generic-function 'vehicle_EPS_Status-val :lambda-list '(m))
(cl:defmethod vehicle_EPS_Status-val ((m <SafetyDriverStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:vehicle_EPS_Status-val is deprecated.  Use tod_msgs-msg:vehicle_EPS_Status instead.")
  (vehicle_EPS_Status m))

(cl:ensure-generic-function 'vehicle_ACC_Status-val :lambda-list '(m))
(cl:defmethod vehicle_ACC_Status-val ((m <SafetyDriverStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-msg:vehicle_ACC_Status-val is deprecated.  Use tod_msgs-msg:vehicle_ACC_Status instead.")
  (vehicle_ACC_Status m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SafetyDriverStatus>) ostream)
  "Serializes a message object of type '<SafetyDriverStatus>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'vehicle_emergency_stop_released) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'vehicle_EPS_approved) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'vehicle_ACC_approved) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'vehicle_EPS_Status) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'vehicle_ACC_Status) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SafetyDriverStatus>) istream)
  "Deserializes a message object of type '<SafetyDriverStatus>"
    (cl:setf (cl:slot-value msg 'vehicle_emergency_stop_released) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'vehicle_EPS_approved) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'vehicle_ACC_approved) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'vehicle_EPS_Status) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'vehicle_ACC_Status) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SafetyDriverStatus>)))
  "Returns string type for a message object of type '<SafetyDriverStatus>"
  "tod_msgs/SafetyDriverStatus")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SafetyDriverStatus)))
  "Returns string type for a message object of type 'SafetyDriverStatus"
  "tod_msgs/SafetyDriverStatus")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SafetyDriverStatus>)))
  "Returns md5sum for a message object of type '<SafetyDriverStatus>"
  "0c43063c3bb00f80fc875691ea977273")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SafetyDriverStatus)))
  "Returns md5sum for a message object of type 'SafetyDriverStatus"
  "0c43063c3bb00f80fc875691ea977273")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SafetyDriverStatus>)))
  "Returns full string definition for message of type '<SafetyDriverStatus>"
  (cl:format cl:nil "bool vehicle_emergency_stop_released~%bool vehicle_EPS_approved~%bool vehicle_ACC_approved~%bool vehicle_EPS_Status~%bool vehicle_ACC_Status~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SafetyDriverStatus)))
  "Returns full string definition for message of type 'SafetyDriverStatus"
  (cl:format cl:nil "bool vehicle_emergency_stop_released~%bool vehicle_EPS_approved~%bool vehicle_ACC_approved~%bool vehicle_EPS_Status~%bool vehicle_ACC_Status~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SafetyDriverStatus>))
  (cl:+ 0
     1
     1
     1
     1
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SafetyDriverStatus>))
  "Converts a ROS message object to a list"
  (cl:list 'SafetyDriverStatus
    (cl:cons ':vehicle_emergency_stop_released (vehicle_emergency_stop_released msg))
    (cl:cons ':vehicle_EPS_approved (vehicle_EPS_approved msg))
    (cl:cons ':vehicle_ACC_approved (vehicle_ACC_approved msg))
    (cl:cons ':vehicle_EPS_Status (vehicle_EPS_Status msg))
    (cl:cons ':vehicle_ACC_Status (vehicle_ACC_Status msg))
))
