;; Auto-generated. Do not edit!


(when (boundp 'tod_msgs::RawControlCommand)
  (if (not (find-package "TOD_MSGS"))
    (make-package "TOD_MSGS"))
  (shadow 'RawControlCommand (find-package "TOD_MSGS")))
(unless (find-package "TOD_MSGS::RAWCONTROLCOMMAND")
  (make-package "TOD_MSGS::RAWCONTROLCOMMAND"))

(in-package "ROS")
;;//! \htmlinclude RawControlCommand.msg.html


(defclass tod_msgs::RawControlCommand
  :super ros::object
  :slots (_steering_angle _steering_angle_velocity _throttle _brake ))

(defmethod tod_msgs::RawControlCommand
  (:init
   (&key
    ((:steering_angle __steering_angle) 0.0)
    ((:steering_angle_velocity __steering_angle_velocity) 0.0)
    ((:throttle __throttle) 0)
    ((:brake __brake) 0)
    )
   (send-super :init)
   (setq _steering_angle (float __steering_angle))
   (setq _steering_angle_velocity (float __steering_angle_velocity))
   (setq _throttle (round __throttle))
   (setq _brake (round __brake))
   self)
  (:steering_angle
   (&optional __steering_angle)
   (if __steering_angle (setq _steering_angle __steering_angle)) _steering_angle)
  (:steering_angle_velocity
   (&optional __steering_angle_velocity)
   (if __steering_angle_velocity (setq _steering_angle_velocity __steering_angle_velocity)) _steering_angle_velocity)
  (:throttle
   (&optional __throttle)
   (if __throttle (setq _throttle __throttle)) _throttle)
  (:brake
   (&optional __brake)
   (if __brake (setq _brake __brake)) _brake)
  (:serialization-length
   ()
   (+
    ;; float32 _steering_angle
    4
    ;; float32 _steering_angle_velocity
    4
    ;; uint8 _throttle
    1
    ;; uint8 _brake
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float32 _steering_angle
       (sys::poke _steering_angle (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _steering_angle_velocity
       (sys::poke _steering_angle_velocity (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; uint8 _throttle
       (write-byte _throttle s)
     ;; uint8 _brake
       (write-byte _brake s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float32 _steering_angle
     (setq _steering_angle (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _steering_angle_velocity
     (setq _steering_angle_velocity (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; uint8 _throttle
     (setq _throttle (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _brake
     (setq _brake (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(setf (get tod_msgs::RawControlCommand :md5sum-) "c4bf13da7f8b7961f4e3fb9609195ffd")
(setf (get tod_msgs::RawControlCommand :datatype-) "tod_msgs/RawControlCommand")
(setf (get tod_msgs::RawControlCommand :definition-)
      "float32 steering_angle
float32 steering_angle_velocity
uint8 throttle
uint8 brake
")



(provide :tod_msgs/RawControlCommand "c4bf13da7f8b7961f4e3fb9609195ffd")


