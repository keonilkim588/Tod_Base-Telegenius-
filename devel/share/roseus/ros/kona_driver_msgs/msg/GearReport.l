;; Auto-generated. Do not edit!


(when (boundp 'kona_driver_msgs::GearReport)
  (if (not (find-package "KONA_DRIVER_MSGS"))
    (make-package "KONA_DRIVER_MSGS"))
  (shadow 'GearReport (find-package "KONA_DRIVER_MSGS")))
(unless (find-package "KONA_DRIVER_MSGS::GEARREPORT")
  (make-package "KONA_DRIVER_MSGS::GEARREPORT"))

(in-package "ROS")
;;//! \htmlinclude GearReport.msg.html


(defclass kona_driver_msgs::GearReport
  :super ros::object
  :slots (_gear_current _gear_cmd _gear_control_status ))

(defmethod kona_driver_msgs::GearReport
  (:init
   (&key
    ((:gear_current __gear_current) 0)
    ((:gear_cmd __gear_cmd) 0)
    ((:gear_control_status __gear_control_status) 0)
    )
   (send-super :init)
   (setq _gear_current (round __gear_current))
   (setq _gear_cmd (round __gear_cmd))
   (setq _gear_control_status (round __gear_control_status))
   self)
  (:gear_current
   (&optional __gear_current)
   (if __gear_current (setq _gear_current __gear_current)) _gear_current)
  (:gear_cmd
   (&optional __gear_cmd)
   (if __gear_cmd (setq _gear_cmd __gear_cmd)) _gear_cmd)
  (:gear_control_status
   (&optional __gear_control_status)
   (if __gear_control_status (setq _gear_control_status __gear_control_status)) _gear_control_status)
  (:serialization-length
   ()
   (+
    ;; uint8 _gear_current
    1
    ;; uint8 _gear_cmd
    1
    ;; uint8 _gear_control_status
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _gear_current
       (write-byte _gear_current s)
     ;; uint8 _gear_cmd
       (write-byte _gear_cmd s)
     ;; uint8 _gear_control_status
       (write-byte _gear_control_status s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _gear_current
     (setq _gear_current (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _gear_cmd
     (setq _gear_cmd (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _gear_control_status
     (setq _gear_control_status (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(setf (get kona_driver_msgs::GearReport :md5sum-) "e0f4bf9b959097e5e311f65aafb2daba")
(setf (get kona_driver_msgs::GearReport :datatype-) "kona_driver_msgs/GearReport")
(setf (get kona_driver_msgs::GearReport :definition-)
      "# std_msgs/Header header

uint8 gear_current
uint8 gear_cmd
uint8 gear_control_status

")



(provide :kona_driver_msgs/GearReport "e0f4bf9b959097e5e311f65aafb2daba")


