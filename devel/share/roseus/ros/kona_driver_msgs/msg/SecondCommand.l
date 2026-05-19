;; Auto-generated. Do not edit!


(when (boundp 'kona_driver_msgs::SecondCommand)
  (if (not (find-package "KONA_DRIVER_MSGS"))
    (make-package "KONA_DRIVER_MSGS"))
  (shadow 'SecondCommand (find-package "KONA_DRIVER_MSGS")))
(unless (find-package "KONA_DRIVER_MSGS::SECONDCOMMAND")
  (make-package "KONA_DRIVER_MSGS::SECONDCOMMAND"))

(in-package "ROS")
;;//! \htmlinclude SecondCommand.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass kona_driver_msgs::SecondCommand
  :super ros::object
  :slots (_header _eps_en _override_ignore _eps_speed _acc_en _aeb_en _indicator _gear_cmd _checksum_156 ))

(defmethod kona_driver_msgs::SecondCommand
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:eps_en __eps_en) 0)
    ((:override_ignore __override_ignore) 0)
    ((:eps_speed __eps_speed) 0)
    ((:acc_en __acc_en) 0)
    ((:aeb_en __aeb_en) 0)
    ((:indicator __indicator) 0)
    ((:gear_cmd __gear_cmd) 0)
    ((:checksum_156 __checksum_156) 0)
    )
   (send-super :init)
   (setq _header __header)
   (setq _eps_en (round __eps_en))
   (setq _override_ignore (round __override_ignore))
   (setq _eps_speed (round __eps_speed))
   (setq _acc_en (round __acc_en))
   (setq _aeb_en (round __aeb_en))
   (setq _indicator (round __indicator))
   (setq _gear_cmd (round __gear_cmd))
   (setq _checksum_156 (round __checksum_156))
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:eps_en
   (&optional __eps_en)
   (if __eps_en (setq _eps_en __eps_en)) _eps_en)
  (:override_ignore
   (&optional __override_ignore)
   (if __override_ignore (setq _override_ignore __override_ignore)) _override_ignore)
  (:eps_speed
   (&optional __eps_speed)
   (if __eps_speed (setq _eps_speed __eps_speed)) _eps_speed)
  (:acc_en
   (&optional __acc_en)
   (if __acc_en (setq _acc_en __acc_en)) _acc_en)
  (:aeb_en
   (&optional __aeb_en)
   (if __aeb_en (setq _aeb_en __aeb_en)) _aeb_en)
  (:indicator
   (&optional __indicator)
   (if __indicator (setq _indicator __indicator)) _indicator)
  (:gear_cmd
   (&optional __gear_cmd)
   (if __gear_cmd (setq _gear_cmd __gear_cmd)) _gear_cmd)
  (:checksum_156
   (&optional __checksum_156)
   (if __checksum_156 (setq _checksum_156 __checksum_156)) _checksum_156)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; uint8 _eps_en
    1
    ;; uint8 _override_ignore
    1
    ;; uint8 _eps_speed
    1
    ;; uint8 _acc_en
    1
    ;; uint8 _aeb_en
    1
    ;; uint8 _indicator
    1
    ;; uint8 _gear_cmd
    1
    ;; uint8 _checksum_156
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; uint8 _eps_en
       (write-byte _eps_en s)
     ;; uint8 _override_ignore
       (write-byte _override_ignore s)
     ;; uint8 _eps_speed
       (write-byte _eps_speed s)
     ;; uint8 _acc_en
       (write-byte _acc_en s)
     ;; uint8 _aeb_en
       (write-byte _aeb_en s)
     ;; uint8 _indicator
       (write-byte _indicator s)
     ;; uint8 _gear_cmd
       (write-byte _gear_cmd s)
     ;; uint8 _checksum_156
       (write-byte _checksum_156 s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; uint8 _eps_en
     (setq _eps_en (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _override_ignore
     (setq _override_ignore (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _eps_speed
     (setq _eps_speed (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _acc_en
     (setq _acc_en (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _aeb_en
     (setq _aeb_en (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _indicator
     (setq _indicator (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _gear_cmd
     (setq _gear_cmd (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _checksum_156
     (setq _checksum_156 (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(setf (get kona_driver_msgs::SecondCommand :md5sum-) "8f03fbcdd04538b9f0667099c14370e1")
(setf (get kona_driver_msgs::SecondCommand :datatype-) "kona_driver_msgs/SecondCommand")
(setf (get kona_driver_msgs::SecondCommand :definition-)
      "std_msgs/Header header

uint8 eps_en
uint8 override_ignore
uint8 eps_speed
uint8 acc_en
uint8 aeb_en
uint8 indicator
uint8 gear_cmd
uint8 checksum_156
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



(provide :kona_driver_msgs/SecondCommand "8f03fbcdd04538b9f0667099c14370e1")


