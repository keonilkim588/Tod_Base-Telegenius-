;; Auto-generated. Do not edit!


(when (boundp 'kona_driver_msgs::BrakeReport)
  (if (not (find-package "KONA_DRIVER_MSGS"))
    (make-package "KONA_DRIVER_MSGS"))
  (shadow 'BrakeReport (find-package "KONA_DRIVER_MSGS")))
(unless (find-package "KONA_DRIVER_MSGS::BRAKEREPORT")
  (make-package "KONA_DRIVER_MSGS::BRAKEREPORT"))

(in-package "ROS")
;;//! \htmlinclude BrakeReport.msg.html


(defclass kona_driver_msgs::BrakeReport
  :super ros::object
  :slots (_lat_accel _yaw_rate _brk_cylinder ))

(defmethod kona_driver_msgs::BrakeReport
  (:init
   (&key
    ((:lat_accel __lat_accel) 0.0)
    ((:yaw_rate __yaw_rate) 0.0)
    ((:brk_cylinder __brk_cylinder) 0.0)
    )
   (send-super :init)
   (setq _lat_accel (float __lat_accel))
   (setq _yaw_rate (float __yaw_rate))
   (setq _brk_cylinder (float __brk_cylinder))
   self)
  (:lat_accel
   (&optional __lat_accel)
   (if __lat_accel (setq _lat_accel __lat_accel)) _lat_accel)
  (:yaw_rate
   (&optional __yaw_rate)
   (if __yaw_rate (setq _yaw_rate __yaw_rate)) _yaw_rate)
  (:brk_cylinder
   (&optional __brk_cylinder)
   (if __brk_cylinder (setq _brk_cylinder __brk_cylinder)) _brk_cylinder)
  (:serialization-length
   ()
   (+
    ;; float32 _lat_accel
    4
    ;; float32 _yaw_rate
    4
    ;; float32 _brk_cylinder
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float32 _lat_accel
       (sys::poke _lat_accel (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _yaw_rate
       (sys::poke _yaw_rate (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _brk_cylinder
       (sys::poke _brk_cylinder (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float32 _lat_accel
     (setq _lat_accel (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _yaw_rate
     (setq _yaw_rate (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _brk_cylinder
     (setq _brk_cylinder (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get kona_driver_msgs::BrakeReport :md5sum-) "248649818bac56b7e958f53bf9b8eeba")
(setf (get kona_driver_msgs::BrakeReport :datatype-) "kona_driver_msgs/BrakeReport")
(setf (get kona_driver_msgs::BrakeReport :definition-)
      "# std_msgs/Header header

float32 lat_accel
float32 yaw_rate
float32 brk_cylinder

")



(provide :kona_driver_msgs/BrakeReport "248649818bac56b7e958f53bf9b8eeba")


