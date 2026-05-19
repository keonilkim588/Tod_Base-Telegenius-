;; Auto-generated. Do not edit!


(when (boundp 'kona_driver_msgs::WheelSpeedReport)
  (if (not (find-package "KONA_DRIVER_MSGS"))
    (make-package "KONA_DRIVER_MSGS"))
  (shadow 'WheelSpeedReport (find-package "KONA_DRIVER_MSGS")))
(unless (find-package "KONA_DRIVER_MSGS::WHEELSPEEDREPORT")
  (make-package "KONA_DRIVER_MSGS::WHEELSPEEDREPORT"))

(in-package "ROS")
;;//! \htmlinclude WheelSpeedReport.msg.html


(defclass kona_driver_msgs::WheelSpeedReport
  :super ros::object
  :slots (_wheel_spd_fl _wheel_spd_fr _wheel_spd_rl _wheel_spd_rr ))

(defmethod kona_driver_msgs::WheelSpeedReport
  (:init
   (&key
    ((:wheel_spd_fl __wheel_spd_fl) 0.0)
    ((:wheel_spd_fr __wheel_spd_fr) 0.0)
    ((:wheel_spd_rl __wheel_spd_rl) 0.0)
    ((:wheel_spd_rr __wheel_spd_rr) 0.0)
    )
   (send-super :init)
   (setq _wheel_spd_fl (float __wheel_spd_fl))
   (setq _wheel_spd_fr (float __wheel_spd_fr))
   (setq _wheel_spd_rl (float __wheel_spd_rl))
   (setq _wheel_spd_rr (float __wheel_spd_rr))
   self)
  (:wheel_spd_fl
   (&optional __wheel_spd_fl)
   (if __wheel_spd_fl (setq _wheel_spd_fl __wheel_spd_fl)) _wheel_spd_fl)
  (:wheel_spd_fr
   (&optional __wheel_spd_fr)
   (if __wheel_spd_fr (setq _wheel_spd_fr __wheel_spd_fr)) _wheel_spd_fr)
  (:wheel_spd_rl
   (&optional __wheel_spd_rl)
   (if __wheel_spd_rl (setq _wheel_spd_rl __wheel_spd_rl)) _wheel_spd_rl)
  (:wheel_spd_rr
   (&optional __wheel_spd_rr)
   (if __wheel_spd_rr (setq _wheel_spd_rr __wheel_spd_rr)) _wheel_spd_rr)
  (:serialization-length
   ()
   (+
    ;; float32 _wheel_spd_fl
    4
    ;; float32 _wheel_spd_fr
    4
    ;; float32 _wheel_spd_rl
    4
    ;; float32 _wheel_spd_rr
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float32 _wheel_spd_fl
       (sys::poke _wheel_spd_fl (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _wheel_spd_fr
       (sys::poke _wheel_spd_fr (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _wheel_spd_rl
       (sys::poke _wheel_spd_rl (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _wheel_spd_rr
       (sys::poke _wheel_spd_rr (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float32 _wheel_spd_fl
     (setq _wheel_spd_fl (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _wheel_spd_fr
     (setq _wheel_spd_fr (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _wheel_spd_rl
     (setq _wheel_spd_rl (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _wheel_spd_rr
     (setq _wheel_spd_rr (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get kona_driver_msgs::WheelSpeedReport :md5sum-) "8db5026116994367ec05bf219fbe2316")
(setf (get kona_driver_msgs::WheelSpeedReport :datatype-) "kona_driver_msgs/WheelSpeedReport")
(setf (get kona_driver_msgs::WheelSpeedReport :definition-)
      "# std_msgs/Header header

float32 wheel_spd_fl
float32 wheel_spd_fr
float32 wheel_spd_rl
float32 wheel_spd_rr
")



(provide :kona_driver_msgs/WheelSpeedReport "8db5026116994367ec05bf219fbe2316")


