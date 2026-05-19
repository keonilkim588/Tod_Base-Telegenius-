; Auto-generated. Do not edit!


(cl:in-package tod_msgs-srv)


;//! \htmlinclude InputDevice-request.msg.html

(cl:defclass <InputDevice-request> (roslisp-msg-protocol:ros-message)
  ((input_device_directory
    :reader input_device_directory
    :initarg :input_device_directory
    :type cl:string
    :initform ""))
)

(cl:defclass InputDevice-request (<InputDevice-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <InputDevice-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'InputDevice-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tod_msgs-srv:<InputDevice-request> is deprecated: use tod_msgs-srv:InputDevice-request instead.")))

(cl:ensure-generic-function 'input_device_directory-val :lambda-list '(m))
(cl:defmethod input_device_directory-val ((m <InputDevice-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-srv:input_device_directory-val is deprecated.  Use tod_msgs-srv:input_device_directory instead.")
  (input_device_directory m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <InputDevice-request>) ostream)
  "Serializes a message object of type '<InputDevice-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'input_device_directory))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'input_device_directory))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <InputDevice-request>) istream)
  "Deserializes a message object of type '<InputDevice-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'input_device_directory) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'input_device_directory) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<InputDevice-request>)))
  "Returns string type for a service object of type '<InputDevice-request>"
  "tod_msgs/InputDeviceRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'InputDevice-request)))
  "Returns string type for a service object of type 'InputDevice-request"
  "tod_msgs/InputDeviceRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<InputDevice-request>)))
  "Returns md5sum for a message object of type '<InputDevice-request>"
  "136fe0cd10e89c6b939d1e79163f4fe1")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'InputDevice-request)))
  "Returns md5sum for a message object of type 'InputDevice-request"
  "136fe0cd10e89c6b939d1e79163f4fe1")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<InputDevice-request>)))
  "Returns full string definition for message of type '<InputDevice-request>"
  (cl:format cl:nil "string input_device_directory~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'InputDevice-request)))
  "Returns full string definition for message of type 'InputDevice-request"
  (cl:format cl:nil "string input_device_directory~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <InputDevice-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'input_device_directory))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <InputDevice-request>))
  "Converts a ROS message object to a list"
  (cl:list 'InputDevice-request
    (cl:cons ':input_device_directory (input_device_directory msg))
))
;//! \htmlinclude InputDevice-response.msg.html

(cl:defclass <InputDevice-response> (roslisp-msg-protocol:ros-message)
  ((successfully_changed
    :reader successfully_changed
    :initarg :successfully_changed
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass InputDevice-response (<InputDevice-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <InputDevice-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'InputDevice-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tod_msgs-srv:<InputDevice-response> is deprecated: use tod_msgs-srv:InputDevice-response instead.")))

(cl:ensure-generic-function 'successfully_changed-val :lambda-list '(m))
(cl:defmethod successfully_changed-val ((m <InputDevice-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tod_msgs-srv:successfully_changed-val is deprecated.  Use tod_msgs-srv:successfully_changed instead.")
  (successfully_changed m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <InputDevice-response>) ostream)
  "Serializes a message object of type '<InputDevice-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'successfully_changed) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <InputDevice-response>) istream)
  "Deserializes a message object of type '<InputDevice-response>"
    (cl:setf (cl:slot-value msg 'successfully_changed) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<InputDevice-response>)))
  "Returns string type for a service object of type '<InputDevice-response>"
  "tod_msgs/InputDeviceResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'InputDevice-response)))
  "Returns string type for a service object of type 'InputDevice-response"
  "tod_msgs/InputDeviceResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<InputDevice-response>)))
  "Returns md5sum for a message object of type '<InputDevice-response>"
  "136fe0cd10e89c6b939d1e79163f4fe1")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'InputDevice-response)))
  "Returns md5sum for a message object of type 'InputDevice-response"
  "136fe0cd10e89c6b939d1e79163f4fe1")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<InputDevice-response>)))
  "Returns full string definition for message of type '<InputDevice-response>"
  (cl:format cl:nil "bool successfully_changed~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'InputDevice-response)))
  "Returns full string definition for message of type 'InputDevice-response"
  (cl:format cl:nil "bool successfully_changed~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <InputDevice-response>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <InputDevice-response>))
  "Converts a ROS message object to a list"
  (cl:list 'InputDevice-response
    (cl:cons ':successfully_changed (successfully_changed msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'InputDevice)))
  'InputDevice-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'InputDevice)))
  'InputDevice-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'InputDevice)))
  "Returns string type for a service object of type '<InputDevice>"
  "tod_msgs/InputDevice")