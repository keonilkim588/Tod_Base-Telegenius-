;; Auto-generated. Do not edit!


(when (boundp 'kona_driver_msgs::PrimaryCommand)
  (if (not (find-package "KONA_DRIVER_MSGS"))
    (make-package "KONA_DRIVER_MSGS"))
  (shadow 'PrimaryCommand (find-package "KONA_DRIVER_MSGS")))
(unless (find-package "KONA_DRIVER_MSGS::PRIMARYCOMMAND")
  (make-package "KONA_DRIVER_MSGS::PRIMARYCOMMAND"))

(in-package "ROS")
;;//! \htmlinclude PrimaryCommand.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass kona_driver_msgs::PrimaryCommand
  :super ros::object
  :slots (_header _steer_angle_target _accel_dec_cmd _checksum_157 ))

(defmethod kona_driver_msgs::PrimaryCommand
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:steer_angle_target __steer_angle_target) 0)
    ((:accel_dec_cmd __accel_dec_cmd) 0.0)
    ((:checksum_157 __checksum_157) 0)
    )
   (send-super :init)
   (setq _header __header)
   (setq _steer_angle_target (round __steer_angle_target))
   (setq _accel_dec_cmd (float __accel_dec_cmd))
   (setq _checksum_157 (round __checksum_157))
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:steer_angle_target
   (&optional __steer_angle_target)
   (if __steer_angle_target (setq _steer_angle_target __steer_angle_target)) _steer_angle_target)
  (:accel_dec_cmd
   (&optional __accel_dec_cmd)
   (if __accel_dec_cmd (setq _accel_dec_cmd __accel_dec_cmd)) _accel_dec_cmd)
  (:checksum_157
   (&optional __checksum_157)
   (if __checksum_157 (setq _checksum_157 __checksum_157)) _checksum_157)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; int32 _steer_angle_target
    4
    ;; float32 _accel_dec_cmd
    4
    ;; uint8 _checksum_157
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; int32 _steer_angle_target
       (write-long _steer_angle_target s)
     ;; float32 _accel_dec_cmd
       (sys::poke _accel_dec_cmd (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; uint8 _checksum_157
       (write-byte _checksum_157 s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; int32 _steer_angle_target
     (setq _steer_angle_target (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; float32 _accel_dec_cmd
     (setq _accel_dec_cmd (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; uint8 _checksum_157
     (setq _checksum_157 (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(setf (get kona_driver_msgs::PrimaryCommand :md5sum-) "64d7fc0c72940a4c5bacb018243dad0e")
(setf (get kona_driver_msgs::PrimaryCommand :datatype-) "kona_driver_msgs/PrimaryCommand")
(setf (get kona_driver_msgs::PrimaryCommand :definition-)
      "std_msgs/Header header

int32 steer_angle_target
float32 accel_dec_cmd
uint8 checksum_157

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



(provide :kona_driver_msgs/PrimaryCommand "64d7fc0c72940a4c5bacb018243dad0e")


