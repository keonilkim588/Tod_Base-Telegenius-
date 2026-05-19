;; Auto-generated. Do not edit!


(when (boundp 'h26x_encoder::EncoderStats)
  (if (not (find-package "H26X_ENCODER"))
    (make-package "H26X_ENCODER"))
  (shadow 'EncoderStats (find-package "H26X_ENCODER")))
(unless (find-package "H26X_ENCODER::ENCODERSTATS")
  (make-package "H26X_ENCODER::ENCODERSTATS"))

(in-package "ROS")
;;//! \htmlinclude EncoderStats.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass h26x_encoder::EncoderStats
  :super ros::object
  :slots (_header _fps_measured _fps_instant _jitter_ms_rms _frames_total _frames_dropped ))

(defmethod h26x_encoder::EncoderStats
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:fps_measured __fps_measured) 0.0)
    ((:fps_instant __fps_instant) 0.0)
    ((:jitter_ms_rms __jitter_ms_rms) 0.0)
    ((:frames_total __frames_total) 0)
    ((:frames_dropped __frames_dropped) 0)
    )
   (send-super :init)
   (setq _header __header)
   (setq _fps_measured (float __fps_measured))
   (setq _fps_instant (float __fps_instant))
   (setq _jitter_ms_rms (float __jitter_ms_rms))
   (setq _frames_total (round __frames_total))
   (setq _frames_dropped (round __frames_dropped))
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:fps_measured
   (&optional __fps_measured)
   (if __fps_measured (setq _fps_measured __fps_measured)) _fps_measured)
  (:fps_instant
   (&optional __fps_instant)
   (if __fps_instant (setq _fps_instant __fps_instant)) _fps_instant)
  (:jitter_ms_rms
   (&optional __jitter_ms_rms)
   (if __jitter_ms_rms (setq _jitter_ms_rms __jitter_ms_rms)) _jitter_ms_rms)
  (:frames_total
   (&optional __frames_total)
   (if __frames_total (setq _frames_total __frames_total)) _frames_total)
  (:frames_dropped
   (&optional __frames_dropped)
   (if __frames_dropped (setq _frames_dropped __frames_dropped)) _frames_dropped)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; float64 _fps_measured
    8
    ;; float64 _fps_instant
    8
    ;; float64 _jitter_ms_rms
    8
    ;; uint32 _frames_total
    4
    ;; uint32 _frames_dropped
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; float64 _fps_measured
       (sys::poke _fps_measured (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _fps_instant
       (sys::poke _fps_instant (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _jitter_ms_rms
       (sys::poke _jitter_ms_rms (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; uint32 _frames_total
       (write-long _frames_total s)
     ;; uint32 _frames_dropped
       (write-long _frames_dropped s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; float64 _fps_measured
     (setq _fps_measured (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _fps_instant
     (setq _fps_instant (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _jitter_ms_rms
     (setq _jitter_ms_rms (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; uint32 _frames_total
     (setq _frames_total (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _frames_dropped
     (setq _frames_dropped (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get h26x_encoder::EncoderStats :md5sum-) "a64cfb6ed46c1ce1e8af2b927bff4af4")
(setf (get h26x_encoder::EncoderStats :datatype-) "h26x_encoder/EncoderStats")
(setf (get h26x_encoder::EncoderStats :definition-)
      "std_msgs/Header header
float64 fps_measured        # 최근 윈도 평균 또는 EMA(권장) FPS
float64 fps_instant         # 직전 두 프레임 간격 기반 즉시 FPS
float64 jitter_ms_rms       # 프레임 간격의 RMS 지터(ms)
uint32  frames_total        # 누적 인코딩/발행된 프레임 수
uint32  frames_dropped      # 인코더 내부 드롭(큐 초과 등)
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



(provide :h26x_encoder/EncoderStats "a64cfb6ed46c1ce1e8af2b927bff4af4")


