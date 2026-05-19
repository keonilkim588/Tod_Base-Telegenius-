; Auto-generated. Do not edit!


(cl:in-package kona_driver_msgs-msg)


;//! \htmlinclude SecondCommand.msg.html

(cl:defclass <SecondCommand> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (eps_en
    :reader eps_en
    :initarg :eps_en
    :type cl:fixnum
    :initform 0)
   (override_ignore
    :reader override_ignore
    :initarg :override_ignore
    :type cl:fixnum
    :initform 0)
   (eps_speed
    :reader eps_speed
    :initarg :eps_speed
    :type cl:fixnum
    :initform 0)
   (acc_en
    :reader acc_en
    :initarg :acc_en
    :type cl:fixnum
    :initform 0)
   (aeb_en
    :reader aeb_en
    :initarg :aeb_en
    :type cl:fixnum
    :initform 0)
   (indicator
    :reader indicator
    :initarg :indicator
    :type cl:fixnum
    :initform 0)
   (gear_cmd
    :reader gear_cmd
    :initarg :gear_cmd
    :type cl:fixnum
    :initform 0)
   (checksum_156
    :reader checksum_156
    :initarg :checksum_156
    :type cl:fixnum
    :initform 0))
)

(cl:defclass SecondCommand (<SecondCommand>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SecondCommand>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SecondCommand)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name kona_driver_msgs-msg:<SecondCommand> is deprecated: use kona_driver_msgs-msg:SecondCommand instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <SecondCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:header-val is deprecated.  Use kona_driver_msgs-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'eps_en-val :lambda-list '(m))
(cl:defmethod eps_en-val ((m <SecondCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:eps_en-val is deprecated.  Use kona_driver_msgs-msg:eps_en instead.")
  (eps_en m))

(cl:ensure-generic-function 'override_ignore-val :lambda-list '(m))
(cl:defmethod override_ignore-val ((m <SecondCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:override_ignore-val is deprecated.  Use kona_driver_msgs-msg:override_ignore instead.")
  (override_ignore m))

(cl:ensure-generic-function 'eps_speed-val :lambda-list '(m))
(cl:defmethod eps_speed-val ((m <SecondCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:eps_speed-val is deprecated.  Use kona_driver_msgs-msg:eps_speed instead.")
  (eps_speed m))

(cl:ensure-generic-function 'acc_en-val :lambda-list '(m))
(cl:defmethod acc_en-val ((m <SecondCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:acc_en-val is deprecated.  Use kona_driver_msgs-msg:acc_en instead.")
  (acc_en m))

(cl:ensure-generic-function 'aeb_en-val :lambda-list '(m))
(cl:defmethod aeb_en-val ((m <SecondCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:aeb_en-val is deprecated.  Use kona_driver_msgs-msg:aeb_en instead.")
  (aeb_en m))

(cl:ensure-generic-function 'indicator-val :lambda-list '(m))
(cl:defmethod indicator-val ((m <SecondCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:indicator-val is deprecated.  Use kona_driver_msgs-msg:indicator instead.")
  (indicator m))

(cl:ensure-generic-function 'gear_cmd-val :lambda-list '(m))
(cl:defmethod gear_cmd-val ((m <SecondCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:gear_cmd-val is deprecated.  Use kona_driver_msgs-msg:gear_cmd instead.")
  (gear_cmd m))

(cl:ensure-generic-function 'checksum_156-val :lambda-list '(m))
(cl:defmethod checksum_156-val ((m <SecondCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader kona_driver_msgs-msg:checksum_156-val is deprecated.  Use kona_driver_msgs-msg:checksum_156 instead.")
  (checksum_156 m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SecondCommand>) ostream)
  "Serializes a message object of type '<SecondCommand>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eps_en)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'override_ignore)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eps_speed)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'acc_en)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'aeb_en)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'indicator)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'gear_cmd)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'checksum_156)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SecondCommand>) istream)
  "Deserializes a message object of type '<SecondCommand>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eps_en)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'override_ignore)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'eps_speed)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'acc_en)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'aeb_en)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'indicator)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'gear_cmd)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'checksum_156)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SecondCommand>)))
  "Returns string type for a message object of type '<SecondCommand>"
  "kona_driver_msgs/SecondCommand")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SecondCommand)))
  "Returns string type for a message object of type 'SecondCommand"
  "kona_driver_msgs/SecondCommand")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SecondCommand>)))
  "Returns md5sum for a message object of type '<SecondCommand>"
  "8f03fbcdd04538b9f0667099c14370e1")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SecondCommand)))
  "Returns md5sum for a message object of type 'SecondCommand"
  "8f03fbcdd04538b9f0667099c14370e1")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SecondCommand>)))
  "Returns full string definition for message of type '<SecondCommand>"
  (cl:format cl:nil "std_msgs/Header header~%~%uint8 eps_en~%uint8 override_ignore~%uint8 eps_speed~%uint8 acc_en~%uint8 aeb_en~%uint8 indicator~%uint8 gear_cmd~%uint8 checksum_156~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SecondCommand)))
  "Returns full string definition for message of type 'SecondCommand"
  (cl:format cl:nil "std_msgs/Header header~%~%uint8 eps_en~%uint8 override_ignore~%uint8 eps_speed~%uint8 acc_en~%uint8 aeb_en~%uint8 indicator~%uint8 gear_cmd~%uint8 checksum_156~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SecondCommand>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     1
     1
     1
     1
     1
     1
     1
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SecondCommand>))
  "Converts a ROS message object to a list"
  (cl:list 'SecondCommand
    (cl:cons ':header (header msg))
    (cl:cons ':eps_en (eps_en msg))
    (cl:cons ':override_ignore (override_ignore msg))
    (cl:cons ':eps_speed (eps_speed msg))
    (cl:cons ':acc_en (acc_en msg))
    (cl:cons ':aeb_en (aeb_en msg))
    (cl:cons ':indicator (indicator msg))
    (cl:cons ':gear_cmd (gear_cmd msg))
    (cl:cons ':checksum_156 (checksum_156 msg))
))
