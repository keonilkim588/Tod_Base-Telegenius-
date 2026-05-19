;; Auto-generated. Do not edit!


(when (boundp 'h26x_encoder::EncodedFrame)
  (if (not (find-package "H26X_ENCODER"))
    (make-package "H26X_ENCODER"))
  (shadow 'EncodedFrame (find-package "H26X_ENCODER")))
(unless (find-package "H26X_ENCODER::ENCODEDFRAME")
  (make-package "H26X_ENCODER::ENCODEDFRAME"))

(in-package "ROS")
;;//! \htmlinclude EncodedFrame.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass h26x_encoder::EncodedFrame
  :super ros::object
  :slots (_header _codec _width _height _fps_num _fps_den _keyframe _target_bitrate _stream_id _frame_id _pts_us _data ))

(defmethod h26x_encoder::EncodedFrame
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:codec __codec) "")
    ((:width __width) 0)
    ((:height __height) 0)
    ((:fps_num __fps_num) 0)
    ((:fps_den __fps_den) 0)
    ((:keyframe __keyframe) nil)
    ((:target_bitrate __target_bitrate) 0)
    ((:stream_id __stream_id) 0)
    ((:frame_id __frame_id) 0)
    ((:pts_us __pts_us) 0)
    ((:data __data) (make-array 0 :initial-element 0 :element-type :char))
    )
   (send-super :init)
   (setq _header __header)
   (setq _codec (string __codec))
   (setq _width (round __width))
   (setq _height (round __height))
   (setq _fps_num (round __fps_num))
   (setq _fps_den (round __fps_den))
   (setq _keyframe __keyframe)
   (setq _target_bitrate (round __target_bitrate))
   (setq _stream_id (round __stream_id))
   (setq _frame_id (round __frame_id))
   (setq _pts_us (round __pts_us))
   (setq _data __data)
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:codec
   (&optional __codec)
   (if __codec (setq _codec __codec)) _codec)
  (:width
   (&optional __width)
   (if __width (setq _width __width)) _width)
  (:height
   (&optional __height)
   (if __height (setq _height __height)) _height)
  (:fps_num
   (&optional __fps_num)
   (if __fps_num (setq _fps_num __fps_num)) _fps_num)
  (:fps_den
   (&optional __fps_den)
   (if __fps_den (setq _fps_den __fps_den)) _fps_den)
  (:keyframe
   (&optional (__keyframe :null))
   (if (not (eq __keyframe :null)) (setq _keyframe __keyframe)) _keyframe)
  (:target_bitrate
   (&optional __target_bitrate)
   (if __target_bitrate (setq _target_bitrate __target_bitrate)) _target_bitrate)
  (:stream_id
   (&optional __stream_id)
   (if __stream_id (setq _stream_id __stream_id)) _stream_id)
  (:frame_id
   (&optional __frame_id)
   (if __frame_id (setq _frame_id __frame_id)) _frame_id)
  (:pts_us
   (&optional __pts_us)
   (if __pts_us (setq _pts_us __pts_us)) _pts_us)
  (:data
   (&optional __data)
   (if __data (setq _data __data)) _data)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; string _codec
    4 (length _codec)
    ;; uint32 _width
    4
    ;; uint32 _height
    4
    ;; uint32 _fps_num
    4
    ;; uint32 _fps_den
    4
    ;; bool _keyframe
    1
    ;; uint32 _target_bitrate
    4
    ;; uint8 _stream_id
    1
    ;; uint32 _frame_id
    4
    ;; uint64 _pts_us
    8
    ;; uint8[] _data
    (* 1    (length _data)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; string _codec
       (write-long (length _codec) s) (princ _codec s)
     ;; uint32 _width
       (write-long _width s)
     ;; uint32 _height
       (write-long _height s)
     ;; uint32 _fps_num
       (write-long _fps_num s)
     ;; uint32 _fps_den
       (write-long _fps_den s)
     ;; bool _keyframe
       (if _keyframe (write-byte -1 s) (write-byte 0 s))
     ;; uint32 _target_bitrate
       (write-long _target_bitrate s)
     ;; uint8 _stream_id
       (write-byte _stream_id s)
     ;; uint32 _frame_id
       (write-long _frame_id s)
     ;; uint64 _pts_us
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _pts_us (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _pts_us) (= (length (_pts_us . bv)) 2)) ;; bignum
              (write-long (ash (elt (_pts_us . bv) 0) 0) s)
              (write-long (ash (elt (_pts_us . bv) 1) -1) s))
             ((and (class _pts_us) (= (length (_pts_us . bv)) 1)) ;; big1
              (write-long (elt (_pts_us . bv) 0) s)
              (write-long (if (>= _pts_us 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _pts_us s)(write-long (if (>= _pts_us 0) 0 #xffffffff) s)))
     ;; uint8[] _data
     (write-long (length _data) s)
     (princ _data s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; string _codec
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _codec (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; uint32 _width
     (setq _width (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _height
     (setq _height (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _fps_num
     (setq _fps_num (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _fps_den
     (setq _fps_den (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; bool _keyframe
     (setq _keyframe (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; uint32 _target_bitrate
     (setq _target_bitrate (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint8 _stream_id
     (setq _stream_id (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint32 _frame_id
     (setq _frame_id (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint64 _pts_us
     
#+(or :alpha :irix6 :x86_64)
      (setf _pts_us (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _pts_us (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; uint8[] _data
   (let ((n (sys::peek buf ptr- :integer))) (incf ptr- 4)
     (setq _data (make-array n :element-type :char))
     (replace _data buf :start2 ptr-) (incf ptr- n))
   ;;
   self)
  )

(setf (get h26x_encoder::EncodedFrame :md5sum-) "15c0de828d9d0a8def1eee3e28737fbe")
(setf (get h26x_encoder::EncodedFrame :datatype-) "h26x_encoder/EncodedFrame")
(setf (get h26x_encoder::EncodedFrame :definition-)
      "std_msgs/Header header          # 게시 시각(또는 파이프라인 상의 처리 시각)
string codec                    # \"h264\" | \"h265\"
uint32 width
uint32 height
uint32 fps_num                  # 명세 FPS(예: 30/1)
uint32 fps_den
bool   keyframe                 # true = IDR/CRA 등 non-delta AU
uint32 target_bitrate           # bps (CBR 기준)

uint8  stream_id                # 0,1,2... (멀티 카메라/스트림 구분)
uint32 frame_id                 # 프레임 증가값(롤오버 허용)
uint64 pts_us                   # 원본 캡처 PTS(μs, 모노토닉)

uint8[] data                    # Annex-B byte-stream, 1 AU per message

================================================================================
MSG: std_msgs/Header
# Standard metadata for higher-level stamped data types.
# This is generally used to communicate timestamped data 
# in a particular coordinate frame.
# 
# sequence ID: consecutively increasing ID 
uint32 seq
#Two-integer timestamp that is expressed as:
# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')
# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')
# time-handling sugar is provided by the client library
time stamp
#Frame this data is associated with
string frame_id

")



(provide :h26x_encoder/EncodedFrame "15c0de828d9d0a8def1eee3e28737fbe")


