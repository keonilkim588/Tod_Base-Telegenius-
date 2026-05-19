;; Auto-generated. Do not edit!


(when (boundp 'nr_v2x_msgs::V2XStat)
  (if (not (find-package "NR_V2X_MSGS"))
    (make-package "NR_V2X_MSGS"))
  (shadow 'V2XStat (find-package "NR_V2X_MSGS")))
(unless (find-package "NR_V2X_MSGS::V2XSTAT")
  (make-package "NR_V2X_MSGS::V2XSTAT"))

(in-package "ROS")
;;//! \htmlinclude V2XStat.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass nr_v2x_msgs::V2XStat
  :super ros::object
  :slots (_header _e2e_latency _modem_latency _distance _ssov_pdr _video_pdr ))

(defmethod nr_v2x_msgs::V2XStat
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:e2e_latency __e2e_latency) 0)
    ((:modem_latency __modem_latency) 0)
    ((:distance __distance) 0)
    ((:ssov_pdr __ssov_pdr) 0)
    ((:video_pdr __video_pdr) (make-array 0 :initial-element 0 :element-type :char))
    )
   (send-super :init)
   (setq _header __header)
   (setq _e2e_latency (round __e2e_latency))
   (setq _modem_latency (round __modem_latency))
   (setq _distance (round __distance))
   (setq _ssov_pdr (round __ssov_pdr))
   (setq _video_pdr __video_pdr)
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:e2e_latency
   (&optional __e2e_latency)
   (if __e2e_latency (setq _e2e_latency __e2e_latency)) _e2e_latency)
  (:modem_latency
   (&optional __modem_latency)
   (if __modem_latency (setq _modem_latency __modem_latency)) _modem_latency)
  (:distance
   (&optional __distance)
   (if __distance (setq _distance __distance)) _distance)
  (:ssov_pdr
   (&optional __ssov_pdr)
   (if __ssov_pdr (setq _ssov_pdr __ssov_pdr)) _ssov_pdr)
  (:video_pdr
   (&optional __video_pdr)
   (if __video_pdr (setq _video_pdr __video_pdr)) _video_pdr)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; uint16 _e2e_latency
    2
    ;; uint16 _modem_latency
    2
    ;; uint16 _distance
    2
    ;; uint8 _ssov_pdr
    1
    ;; uint8[] _video_pdr
    (* 1    (length _video_pdr)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; uint16 _e2e_latency
       (write-word _e2e_latency s)
     ;; uint16 _modem_latency
       (write-word _modem_latency s)
     ;; uint16 _distance
       (write-word _distance s)
     ;; uint8 _ssov_pdr
       (write-byte _ssov_pdr s)
     ;; uint8[] _video_pdr
     (write-long (length _video_pdr) s)
     (princ _video_pdr s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; uint16 _e2e_latency
     (setq _e2e_latency (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _modem_latency
     (setq _modem_latency (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _distance
     (setq _distance (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint8 _ssov_pdr
     (setq _ssov_pdr (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8[] _video_pdr
   (let ((n (sys::peek buf ptr- :integer))) (incf ptr- 4)
     (setq _video_pdr (make-array n :element-type :char))
     (replace _video_pdr buf :start2 ptr-) (incf ptr- n))
   ;;
   self)
  )

(setf (get nr_v2x_msgs::V2XStat :md5sum-) "cccac0d7f02b328c43b518a7b85e0ab0")
(setf (get nr_v2x_msgs::V2XStat :datatype-) "nr_v2x_msgs/V2XStat")
(setf (get nr_v2x_msgs::V2XStat :definition-)
      "std_msgs/Header header
uint16 e2e_latency
uint16 modem_latency
uint16 distance
uint8 ssov_pdr
uint8[] video_pdr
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



(provide :nr_v2x_msgs/V2XStat "cccac0d7f02b328c43b518a7b85e0ab0")


