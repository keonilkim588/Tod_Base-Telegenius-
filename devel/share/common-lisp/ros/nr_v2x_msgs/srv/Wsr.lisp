; Auto-generated. Do not edit!


(cl:in-package nr_v2x_msgs-srv)


;//! \htmlinclude Wsr-request.msg.html

(cl:defclass <Wsr-request> (roslisp-msg-protocol:ros-message)
  ((action
    :reader action
    :initarg :action
    :type cl:fixnum
    :initform 0)
   (request_psid
    :reader request_psid
    :initarg :request_psid
    :type cl:integer
    :initform 0))
)

(cl:defclass Wsr-request (<Wsr-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Wsr-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Wsr-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name nr_v2x_msgs-srv:<Wsr-request> is deprecated: use nr_v2x_msgs-srv:Wsr-request instead.")))

(cl:ensure-generic-function 'action-val :lambda-list '(m))
(cl:defmethod action-val ((m <Wsr-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:action-val is deprecated.  Use nr_v2x_msgs-srv:action instead.")
  (action m))

(cl:ensure-generic-function 'request_psid-val :lambda-list '(m))
(cl:defmethod request_psid-val ((m <Wsr-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:request_psid-val is deprecated.  Use nr_v2x_msgs-srv:request_psid instead.")
  (request_psid m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Wsr-request>) ostream)
  "Serializes a message object of type '<Wsr-request>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'action)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'request_psid)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'request_psid)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'request_psid)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'request_psid)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Wsr-request>) istream)
  "Deserializes a message object of type '<Wsr-request>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'action)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'request_psid)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'request_psid)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'request_psid)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'request_psid)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Wsr-request>)))
  "Returns string type for a service object of type '<Wsr-request>"
  "nr_v2x_msgs/WsrRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Wsr-request)))
  "Returns string type for a service object of type 'Wsr-request"
  "nr_v2x_msgs/WsrRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Wsr-request>)))
  "Returns md5sum for a message object of type '<Wsr-request>"
  "b29bc7cf9f8ad2041a31785475e21fd8")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Wsr-request)))
  "Returns md5sum for a message object of type 'Wsr-request"
  "b29bc7cf9f8ad2041a31785475e21fd8")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Wsr-request>)))
  "Returns full string definition for message of type '<Wsr-request>"
  (cl:format cl:nil "# WSM Service Request and Response~%uint8 action                    # 0:add PSID, 1:delete PSID, 2: delete all~%uint32 request_psid~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Wsr-request)))
  "Returns full string definition for message of type 'Wsr-request"
  (cl:format cl:nil "# WSM Service Request and Response~%uint8 action                    # 0:add PSID, 1:delete PSID, 2: delete all~%uint32 request_psid~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Wsr-request>))
  (cl:+ 0
     1
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Wsr-request>))
  "Converts a ROS message object to a list"
  (cl:list 'Wsr-request
    (cl:cons ':action (action msg))
    (cl:cons ':request_psid (request_psid msg))
))
;//! \htmlinclude Wsr-response.msg.html

(cl:defclass <Wsr-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil)
   (message
    :reader message
    :initarg :message
    :type cl:string
    :initform "")
   (action_result
    :reader action_result
    :initarg :action_result
    :type cl:fixnum
    :initform 0)
   (response_psid
    :reader response_psid
    :initarg :response_psid
    :type cl:integer
    :initform 0))
)

(cl:defclass Wsr-response (<Wsr-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Wsr-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Wsr-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name nr_v2x_msgs-srv:<Wsr-response> is deprecated: use nr_v2x_msgs-srv:Wsr-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <Wsr-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:success-val is deprecated.  Use nr_v2x_msgs-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <Wsr-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:message-val is deprecated.  Use nr_v2x_msgs-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'action_result-val :lambda-list '(m))
(cl:defmethod action_result-val ((m <Wsr-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:action_result-val is deprecated.  Use nr_v2x_msgs-srv:action_result instead.")
  (action_result m))

(cl:ensure-generic-function 'response_psid-val :lambda-list '(m))
(cl:defmethod response_psid-val ((m <Wsr-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nr_v2x_msgs-srv:response_psid-val is deprecated.  Use nr_v2x_msgs-srv:response_psid instead.")
  (response_psid m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Wsr-response>) ostream)
  "Serializes a message object of type '<Wsr-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'action_result)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'response_psid)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'response_psid)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'response_psid)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'response_psid)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Wsr-response>) istream)
  "Deserializes a message object of type '<Wsr-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'action_result)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'response_psid)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'response_psid)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'response_psid)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'response_psid)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Wsr-response>)))
  "Returns string type for a service object of type '<Wsr-response>"
  "nr_v2x_msgs/WsrResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Wsr-response)))
  "Returns string type for a service object of type 'Wsr-response"
  "nr_v2x_msgs/WsrResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Wsr-response>)))
  "Returns md5sum for a message object of type '<Wsr-response>"
  "b29bc7cf9f8ad2041a31785475e21fd8")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Wsr-response)))
  "Returns md5sum for a message object of type 'Wsr-response"
  "b29bc7cf9f8ad2041a31785475e21fd8")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Wsr-response>)))
  "Returns full string definition for message of type '<Wsr-response>"
  (cl:format cl:nil "bool success~%string message~%uint8 action_result             # 0: WSR failure, 1: added, 2:already added, 3: deleted, 4:not exist, 5: all deleted~%uint32 response_psid~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Wsr-response)))
  "Returns full string definition for message of type 'Wsr-response"
  (cl:format cl:nil "bool success~%string message~%uint8 action_result             # 0: WSR failure, 1: added, 2:already added, 3: deleted, 4:not exist, 5: all deleted~%uint32 response_psid~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Wsr-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     1
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Wsr-response>))
  "Converts a ROS message object to a list"
  (cl:list 'Wsr-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':action_result (action_result msg))
    (cl:cons ':response_psid (response_psid msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'Wsr)))
  'Wsr-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'Wsr)))
  'Wsr-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Wsr)))
  "Returns string type for a service object of type '<Wsr>"
  "nr_v2x_msgs/Wsr")