; Auto-generated. Do not edit!


(cl:in-package h26x_encoder-msg)


;//! \htmlinclude EncoderStats.msg.html

(cl:defclass <EncoderStats> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (fps_measured
    :reader fps_measured
    :initarg :fps_measured
    :type cl:float
    :initform 0.0)
   (fps_instant
    :reader fps_instant
    :initarg :fps_instant
    :type cl:float
    :initform 0.0)
   (jitter_ms_rms
    :reader jitter_ms_rms
    :initarg :jitter_ms_rms
    :type cl:float
    :initform 0.0)
   (frames_total
    :reader frames_total
    :initarg :frames_total
    :type cl:integer
    :initform 0)
   (frames_dropped
    :reader frames_dropped
    :initarg :frames_dropped
    :type cl:integer
    :initform 0))
)

(cl:defclass EncoderStats (<EncoderStats>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <EncoderStats>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'EncoderStats)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name h26x_encoder-msg:<EncoderStats> is deprecated: use h26x_encoder-msg:EncoderStats instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <EncoderStats>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader h26x_encoder-msg:header-val is deprecated.  Use h26x_encoder-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'fps_measured-val :lambda-list '(m))
(cl:defmethod fps_measured-val ((m <EncoderStats>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader h26x_encoder-msg:fps_measured-val is deprecated.  Use h26x_encoder-msg:fps_measured instead.")
  (fps_measured m))

(cl:ensure-generic-function 'fps_instant-val :lambda-list '(m))
(cl:defmethod fps_instant-val ((m <EncoderStats>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader h26x_encoder-msg:fps_instant-val is deprecated.  Use h26x_encoder-msg:fps_instant instead.")
  (fps_instant m))

(cl:ensure-generic-function 'jitter_ms_rms-val :lambda-list '(m))
(cl:defmethod jitter_ms_rms-val ((m <EncoderStats>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader h26x_encoder-msg:jitter_ms_rms-val is deprecated.  Use h26x_encoder-msg:jitter_ms_rms instead.")
  (jitter_ms_rms m))

(cl:ensure-generic-function 'frames_total-val :lambda-list '(m))
(cl:defmethod frames_total-val ((m <EncoderStats>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader h26x_encoder-msg:frames_total-val is deprecated.  Use h26x_encoder-msg:frames_total instead.")
  (frames_total m))

(cl:ensure-generic-function 'frames_dropped-val :lambda-list '(m))
(cl:defmethod frames_dropped-val ((m <EncoderStats>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader h26x_encoder-msg:frames_dropped-val is deprecated.  Use h26x_encoder-msg:frames_dropped instead.")
  (frames_dropped m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <EncoderStats>) ostream)
  "Serializes a message object of type '<EncoderStats>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'fps_measured))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'fps_instant))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'jitter_ms_rms))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'frames_total)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'frames_total)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'frames_total)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'frames_total)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'frames_dropped)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'frames_dropped)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'frames_dropped)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'frames_dropped)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <EncoderStats>) istream)
  "Deserializes a message object of type '<EncoderStats>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'fps_measured) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'fps_instant) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'jitter_ms_rms) (roslisp-utils:decode-double-float-bits bits)))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'frames_total)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'frames_total)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'frames_total)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'frames_total)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'frames_dropped)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'frames_dropped)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'frames_dropped)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'frames_dropped)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<EncoderStats>)))
  "Returns string type for a message object of type '<EncoderStats>"
  "h26x_encoder/EncoderStats")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'EncoderStats)))
  "Returns string type for a message object of type 'EncoderStats"
  "h26x_encoder/EncoderStats")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<EncoderStats>)))
  "Returns md5sum for a message object of type '<EncoderStats>"
  "a64cfb6ed46c1ce1e8af2b927bff4af4")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'EncoderStats)))
  "Returns md5sum for a message object of type 'EncoderStats"
  "a64cfb6ed46c1ce1e8af2b927bff4af4")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<EncoderStats>)))
  "Returns full string definition for message of type '<EncoderStats>"
  (cl:format cl:nil "std_msgs/Header header~%float64 fps_measured        # 최근 윈도 평균 또는 EMA(권장) FPS~%float64 fps_instant         # 직전 두 프레임 간격 기반 즉시 FPS~%float64 jitter_ms_rms       # 프레임 간격의 RMS 지터(ms)~%uint32  frames_total        # 누적 인코딩/발행된 프레임 수~%uint32  frames_dropped      # 인코더 내부 드롭(큐 초과 등)~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'EncoderStats)))
  "Returns full string definition for message of type 'EncoderStats"
  (cl:format cl:nil "std_msgs/Header header~%float64 fps_measured        # 최근 윈도 평균 또는 EMA(권장) FPS~%float64 fps_instant         # 직전 두 프레임 간격 기반 즉시 FPS~%float64 jitter_ms_rms       # 프레임 간격의 RMS 지터(ms)~%uint32  frames_total        # 누적 인코딩/발행된 프레임 수~%uint32  frames_dropped      # 인코더 내부 드롭(큐 초과 등)~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <EncoderStats>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     8
     8
     8
     4
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <EncoderStats>))
  "Converts a ROS message object to a list"
  (cl:list 'EncoderStats
    (cl:cons ':header (header msg))
    (cl:cons ':fps_measured (fps_measured msg))
    (cl:cons ':fps_instant (fps_instant msg))
    (cl:cons ':jitter_ms_rms (jitter_ms_rms msg))
    (cl:cons ':frames_total (frames_total msg))
    (cl:cons ':frames_dropped (frames_dropped msg))
))
