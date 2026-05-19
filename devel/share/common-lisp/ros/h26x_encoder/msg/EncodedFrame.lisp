; Auto-generated. Do not edit!


(cl:in-package h26x_encoder-msg)


;//! \htmlinclude EncodedFrame.msg.html

(cl:defclass <EncodedFrame> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (codec
    :reader codec
    :initarg :codec
    :type cl:string
    :initform "")
   (width
    :reader width
    :initarg :width
    :type cl:integer
    :initform 0)
   (height
    :reader height
    :initarg :height
    :type cl:integer
    :initform 0)
   (fps_num
    :reader fps_num
    :initarg :fps_num
    :type cl:integer
    :initform 0)
   (fps_den
    :reader fps_den
    :initarg :fps_den
    :type cl:integer
    :initform 0)
   (keyframe
    :reader keyframe
    :initarg :keyframe
    :type cl:boolean
    :initform cl:nil)
   (target_bitrate
    :reader target_bitrate
    :initarg :target_bitrate
    :type cl:integer
    :initform 0)
   (stream_id
    :reader stream_id
    :initarg :stream_id
    :type cl:fixnum
    :initform 0)
   (frame_id
    :reader frame_id
    :initarg :frame_id
    :type cl:integer
    :initform 0)
   (pts_us
    :reader pts_us
    :initarg :pts_us
    :type cl:integer
    :initform 0)
   (data
    :reader data
    :initarg :data
    :type (cl:vector cl:fixnum)
   :initform (cl:make-array 0 :element-type 'cl:fixnum :initial-element 0)))
)

(cl:defclass EncodedFrame (<EncodedFrame>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <EncodedFrame>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'EncodedFrame)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name h26x_encoder-msg:<EncodedFrame> is deprecated: use h26x_encoder-msg:EncodedFrame instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <EncodedFrame>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader h26x_encoder-msg:header-val is deprecated.  Use h26x_encoder-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'codec-val :lambda-list '(m))
(cl:defmethod codec-val ((m <EncodedFrame>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader h26x_encoder-msg:codec-val is deprecated.  Use h26x_encoder-msg:codec instead.")
  (codec m))

(cl:ensure-generic-function 'width-val :lambda-list '(m))
(cl:defmethod width-val ((m <EncodedFrame>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader h26x_encoder-msg:width-val is deprecated.  Use h26x_encoder-msg:width instead.")
  (width m))

(cl:ensure-generic-function 'height-val :lambda-list '(m))
(cl:defmethod height-val ((m <EncodedFrame>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader h26x_encoder-msg:height-val is deprecated.  Use h26x_encoder-msg:height instead.")
  (height m))

(cl:ensure-generic-function 'fps_num-val :lambda-list '(m))
(cl:defmethod fps_num-val ((m <EncodedFrame>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader h26x_encoder-msg:fps_num-val is deprecated.  Use h26x_encoder-msg:fps_num instead.")
  (fps_num m))

(cl:ensure-generic-function 'fps_den-val :lambda-list '(m))
(cl:defmethod fps_den-val ((m <EncodedFrame>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader h26x_encoder-msg:fps_den-val is deprecated.  Use h26x_encoder-msg:fps_den instead.")
  (fps_den m))

(cl:ensure-generic-function 'keyframe-val :lambda-list '(m))
(cl:defmethod keyframe-val ((m <EncodedFrame>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader h26x_encoder-msg:keyframe-val is deprecated.  Use h26x_encoder-msg:keyframe instead.")
  (keyframe m))

(cl:ensure-generic-function 'target_bitrate-val :lambda-list '(m))
(cl:defmethod target_bitrate-val ((m <EncodedFrame>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader h26x_encoder-msg:target_bitrate-val is deprecated.  Use h26x_encoder-msg:target_bitrate instead.")
  (target_bitrate m))

(cl:ensure-generic-function 'stream_id-val :lambda-list '(m))
(cl:defmethod stream_id-val ((m <EncodedFrame>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader h26x_encoder-msg:stream_id-val is deprecated.  Use h26x_encoder-msg:stream_id instead.")
  (stream_id m))

(cl:ensure-generic-function 'frame_id-val :lambda-list '(m))
(cl:defmethod frame_id-val ((m <EncodedFrame>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader h26x_encoder-msg:frame_id-val is deprecated.  Use h26x_encoder-msg:frame_id instead.")
  (frame_id m))

(cl:ensure-generic-function 'pts_us-val :lambda-list '(m))
(cl:defmethod pts_us-val ((m <EncodedFrame>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader h26x_encoder-msg:pts_us-val is deprecated.  Use h26x_encoder-msg:pts_us instead.")
  (pts_us m))

(cl:ensure-generic-function 'data-val :lambda-list '(m))
(cl:defmethod data-val ((m <EncodedFrame>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader h26x_encoder-msg:data-val is deprecated.  Use h26x_encoder-msg:data instead.")
  (data m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <EncodedFrame>) ostream)
  "Serializes a message object of type '<EncodedFrame>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'codec))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'codec))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'width)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'width)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'width)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'width)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'height)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'height)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'height)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'height)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'fps_num)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'fps_num)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'fps_num)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'fps_num)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'fps_den)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'fps_den)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'fps_den)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'fps_den)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'keyframe) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'target_bitrate)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'target_bitrate)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'target_bitrate)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'target_bitrate)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'stream_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'frame_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'frame_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'frame_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'frame_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'pts_us)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'pts_us)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'pts_us)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'pts_us)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'pts_us)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'pts_us)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'pts_us)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'pts_us)) ostream)
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'data))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:write-byte (cl:ldb (cl:byte 8 0) ele) ostream))
   (cl:slot-value msg 'data))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <EncodedFrame>) istream)
  "Deserializes a message object of type '<EncodedFrame>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'codec) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'codec) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'width)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'width)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'width)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'width)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'height)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'height)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'height)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'height)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'fps_num)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'fps_num)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'fps_num)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'fps_num)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'fps_den)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'fps_den)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'fps_den)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'fps_den)) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'keyframe) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'target_bitrate)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'target_bitrate)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'target_bitrate)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'target_bitrate)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'stream_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'frame_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'frame_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'frame_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'frame_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'pts_us)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'pts_us)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'pts_us)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'pts_us)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'pts_us)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'pts_us)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'pts_us)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'pts_us)) (cl:read-byte istream))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'data) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'data)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:aref vals i)) (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<EncodedFrame>)))
  "Returns string type for a message object of type '<EncodedFrame>"
  "h26x_encoder/EncodedFrame")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'EncodedFrame)))
  "Returns string type for a message object of type 'EncodedFrame"
  "h26x_encoder/EncodedFrame")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<EncodedFrame>)))
  "Returns md5sum for a message object of type '<EncodedFrame>"
  "15c0de828d9d0a8def1eee3e28737fbe")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'EncodedFrame)))
  "Returns md5sum for a message object of type 'EncodedFrame"
  "15c0de828d9d0a8def1eee3e28737fbe")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<EncodedFrame>)))
  "Returns full string definition for message of type '<EncodedFrame>"
  (cl:format cl:nil "std_msgs/Header header          # 게시 시각(또는 파이프라인 상의 처리 시각)~%string codec                    # \"h264\" | \"h265\"~%uint32 width~%uint32 height~%uint32 fps_num                  # 명세 FPS(예: 30/1)~%uint32 fps_den~%bool   keyframe                 # true = IDR/CRA 등 non-delta AU~%uint32 target_bitrate           # bps (CBR 기준)~%~%uint8  stream_id                # 0,1,2... (멀티 카메라/스트림 구분)~%uint32 frame_id                 # 프레임 증가값(롤오버 허용)~%uint64 pts_us                   # 원본 캡처 PTS(μs, 모노토닉)~%~%uint8[] data                    # Annex-B byte-stream, 1 AU per message~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'EncodedFrame)))
  "Returns full string definition for message of type 'EncodedFrame"
  (cl:format cl:nil "std_msgs/Header header          # 게시 시각(또는 파이프라인 상의 처리 시각)~%string codec                    # \"h264\" | \"h265\"~%uint32 width~%uint32 height~%uint32 fps_num                  # 명세 FPS(예: 30/1)~%uint32 fps_den~%bool   keyframe                 # true = IDR/CRA 등 non-delta AU~%uint32 target_bitrate           # bps (CBR 기준)~%~%uint8  stream_id                # 0,1,2... (멀티 카메라/스트림 구분)~%uint32 frame_id                 # 프레임 증가값(롤오버 허용)~%uint64 pts_us                   # 원본 캡처 PTS(μs, 모노토닉)~%~%uint8[] data                    # Annex-B byte-stream, 1 AU per message~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <EncodedFrame>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     4 (cl:length (cl:slot-value msg 'codec))
     4
     4
     4
     4
     1
     4
     1
     4
     8
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'data) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 1)))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <EncodedFrame>))
  "Converts a ROS message object to a list"
  (cl:list 'EncodedFrame
    (cl:cons ':header (header msg))
    (cl:cons ':codec (codec msg))
    (cl:cons ':width (width msg))
    (cl:cons ':height (height msg))
    (cl:cons ':fps_num (fps_num msg))
    (cl:cons ':fps_den (fps_den msg))
    (cl:cons ':keyframe (keyframe msg))
    (cl:cons ':target_bitrate (target_bitrate msg))
    (cl:cons ':stream_id (stream_id msg))
    (cl:cons ':frame_id (frame_id msg))
    (cl:cons ':pts_us (pts_us msg))
    (cl:cons ':data (data msg))
))
