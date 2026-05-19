;; Auto-generated. Do not edit!


(when (boundp 'kona_driver_msgs::SteerReport)
  (if (not (find-package "KONA_DRIVER_MSGS"))
    (make-package "KONA_DRIVER_MSGS"))
  (shadow 'SteerReport (find-package "KONA_DRIVER_MSGS")))
(unless (find-package "KONA_DRIVER_MSGS::STEERREPORT")
  (make-package "KONA_DRIVER_MSGS::STEERREPORT"))

(in-package "ROS")
;;//! \htmlinclude SteerReport.msg.html


(defclass kona_driver_msgs::SteerReport
  :super ros::object
  :slots (_eps_control_board_status _eps_en_status _override_status _eps_control_status _steering_angle _str_drv_tq _str_out_tq _eps_alive_cnt ))

(defmethod kona_driver_msgs::SteerReport
  (:init
   (&key
    ((:eps_control_board_status __eps_control_board_status) 0)
    ((:eps_en_status __eps_en_status) 0)
    ((:override_status __override_status) 0)
    ((:eps_control_status __eps_control_status) 0)
    ((:steering_angle __steering_angle) 0.0)
    ((:str_drv_tq __str_drv_tq) 0.0)
    ((:str_out_tq __str_out_tq) 0.0)
    ((:eps_alive_cnt __eps_alive_cnt) 0)
    )
   (send-super :init)
   (setq _eps_control_board_status (round __eps_control_board_status))
   (setq _eps_en_status (round __eps_en_status))
   (setq _override_status (round __override_status))
   (setq _eps_control_status (round __eps_control_status))
   (setq _steering_angle (float __steering_angle))
   (setq _str_drv_tq (float __str_drv_tq))
   (setq _str_out_tq (float __str_out_tq))
   (setq _eps_alive_cnt (round __eps_alive_cnt))
   self)
  (:eps_control_board_status
   (&optional __eps_control_board_status)
   (if __eps_control_board_status (setq _eps_control_board_status __eps_control_board_status)) _eps_control_board_status)
  (:eps_en_status
   (&optional __eps_en_status)
   (if __eps_en_status (setq _eps_en_status __eps_en_status)) _eps_en_status)
  (:override_status
   (&optional __override_status)
   (if __override_status (setq _override_status __override_status)) _override_status)
  (:eps_control_status
   (&optional __eps_control_status)
   (if __eps_control_status (setq _eps_control_status __eps_control_status)) _eps_control_status)
  (:steering_angle
   (&optional __steering_angle)
   (if __steering_angle (setq _steering_angle __steering_angle)) _steering_angle)
  (:str_drv_tq
   (&optional __str_drv_tq)
   (if __str_drv_tq (setq _str_drv_tq __str_drv_tq)) _str_drv_tq)
  (:str_out_tq
   (&optional __str_out_tq)
   (if __str_out_tq (setq _str_out_tq __str_out_tq)) _str_out_tq)
  (:eps_alive_cnt
   (&optional __eps_alive_cnt)
   (if __eps_alive_cnt (setq _eps_alive_cnt __eps_alive_cnt)) _eps_alive_cnt)
  (:serialization-length
   ()
   (+
    ;; uint8 _eps_control_board_status
    1
    ;; uint8 _eps_en_status
    1
    ;; uint8 _override_status
    1
    ;; uint8 _eps_control_status
    1
    ;; float32 _steering_angle
    4
    ;; float32 _str_drv_tq
    4
    ;; float32 _str_out_tq
    4
    ;; uint8 _eps_alive_cnt
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _eps_control_board_status
       (write-byte _eps_control_board_status s)
     ;; uint8 _eps_en_status
       (write-byte _eps_en_status s)
     ;; uint8 _override_status
       (write-byte _override_status s)
     ;; uint8 _eps_control_status
       (write-byte _eps_control_status s)
     ;; float32 _steering_angle
       (sys::poke _steering_angle (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _str_drv_tq
       (sys::poke _str_drv_tq (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _str_out_tq
       (sys::poke _str_out_tq (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; uint8 _eps_alive_cnt
       (write-byte _eps_alive_cnt s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _eps_control_board_status
     (setq _eps_control_board_status (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _eps_en_status
     (setq _eps_en_status (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _override_status
     (setq _override_status (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _eps_control_status
     (setq _eps_control_status (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; float32 _steering_angle
     (setq _steering_angle (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _str_drv_tq
     (setq _str_drv_tq (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _str_out_tq
     (setq _str_out_tq (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; uint8 _eps_alive_cnt
     (setq _eps_alive_cnt (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(setf (get kona_driver_msgs::SteerReport :md5sum-) "8b728c1f8899f6a0bc739a4d36980782")
(setf (get kona_driver_msgs::SteerReport :datatype-) "kona_driver_msgs/SteerReport")
(setf (get kona_driver_msgs::SteerReport :definition-)
      "# std_msgs/Header header

uint8 eps_control_board_status
uint8 eps_en_status
uint8 override_status
uint8 eps_control_status
float32 steering_angle
float32 str_drv_tq
float32 str_out_tq
uint8 eps_alive_cnt
")



(provide :kona_driver_msgs/SteerReport "8b728c1f8899f6a0bc739a4d36980782")


