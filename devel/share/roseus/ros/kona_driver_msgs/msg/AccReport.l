;; Auto-generated. Do not edit!


(when (boundp 'kona_driver_msgs::AccReport)
  (if (not (find-package "KONA_DRIVER_MSGS"))
    (make-package "KONA_DRIVER_MSGS"))
  (shadow 'AccReport (find-package "KONA_DRIVER_MSGS")))
(unless (find-package "KONA_DRIVER_MSGS::ACCREPORT")
  (make-package "KONA_DRIVER_MSGS::ACCREPORT"))

(in-package "ROS")
;;//! \htmlinclude AccReport.msg.html


(defclass kona_driver_msgs::AccReport
  :super ros::object
  :slots (_acc_err _acc_veh_err _acc_user_can_err _acc_control_board_status _acc_en_status _acc_control_status _vehicle_speed _long_accel _acc_alive_cnt ))

(defmethod kona_driver_msgs::AccReport
  (:init
   (&key
    ((:acc_err __acc_err) 0)
    ((:acc_veh_err __acc_veh_err) 0)
    ((:acc_user_can_err __acc_user_can_err) 0)
    ((:acc_control_board_status __acc_control_board_status) 0)
    ((:acc_en_status __acc_en_status) 0)
    ((:acc_control_status __acc_control_status) 0)
    ((:vehicle_speed __vehicle_speed) 0)
    ((:long_accel __long_accel) 0.0)
    ((:acc_alive_cnt __acc_alive_cnt) 0)
    )
   (send-super :init)
   (setq _acc_err (round __acc_err))
   (setq _acc_veh_err (round __acc_veh_err))
   (setq _acc_user_can_err (round __acc_user_can_err))
   (setq _acc_control_board_status (round __acc_control_board_status))
   (setq _acc_en_status (round __acc_en_status))
   (setq _acc_control_status (round __acc_control_status))
   (setq _vehicle_speed (round __vehicle_speed))
   (setq _long_accel (float __long_accel))
   (setq _acc_alive_cnt (round __acc_alive_cnt))
   self)
  (:acc_err
   (&optional __acc_err)
   (if __acc_err (setq _acc_err __acc_err)) _acc_err)
  (:acc_veh_err
   (&optional __acc_veh_err)
   (if __acc_veh_err (setq _acc_veh_err __acc_veh_err)) _acc_veh_err)
  (:acc_user_can_err
   (&optional __acc_user_can_err)
   (if __acc_user_can_err (setq _acc_user_can_err __acc_user_can_err)) _acc_user_can_err)
  (:acc_control_board_status
   (&optional __acc_control_board_status)
   (if __acc_control_board_status (setq _acc_control_board_status __acc_control_board_status)) _acc_control_board_status)
  (:acc_en_status
   (&optional __acc_en_status)
   (if __acc_en_status (setq _acc_en_status __acc_en_status)) _acc_en_status)
  (:acc_control_status
   (&optional __acc_control_status)
   (if __acc_control_status (setq _acc_control_status __acc_control_status)) _acc_control_status)
  (:vehicle_speed
   (&optional __vehicle_speed)
   (if __vehicle_speed (setq _vehicle_speed __vehicle_speed)) _vehicle_speed)
  (:long_accel
   (&optional __long_accel)
   (if __long_accel (setq _long_accel __long_accel)) _long_accel)
  (:acc_alive_cnt
   (&optional __acc_alive_cnt)
   (if __acc_alive_cnt (setq _acc_alive_cnt __acc_alive_cnt)) _acc_alive_cnt)
  (:serialization-length
   ()
   (+
    ;; uint8 _acc_err
    1
    ;; uint8 _acc_veh_err
    1
    ;; uint8 _acc_user_can_err
    1
    ;; uint8 _acc_control_board_status
    1
    ;; uint8 _acc_en_status
    1
    ;; uint8 _acc_control_status
    1
    ;; uint8 _vehicle_speed
    1
    ;; float32 _long_accel
    4
    ;; uint8 _acc_alive_cnt
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _acc_err
       (write-byte _acc_err s)
     ;; uint8 _acc_veh_err
       (write-byte _acc_veh_err s)
     ;; uint8 _acc_user_can_err
       (write-byte _acc_user_can_err s)
     ;; uint8 _acc_control_board_status
       (write-byte _acc_control_board_status s)
     ;; uint8 _acc_en_status
       (write-byte _acc_en_status s)
     ;; uint8 _acc_control_status
       (write-byte _acc_control_status s)
     ;; uint8 _vehicle_speed
       (write-byte _vehicle_speed s)
     ;; float32 _long_accel
       (sys::poke _long_accel (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; uint8 _acc_alive_cnt
       (write-byte _acc_alive_cnt s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _acc_err
     (setq _acc_err (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _acc_veh_err
     (setq _acc_veh_err (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _acc_user_can_err
     (setq _acc_user_can_err (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _acc_control_board_status
     (setq _acc_control_board_status (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _acc_en_status
     (setq _acc_en_status (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _acc_control_status
     (setq _acc_control_status (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _vehicle_speed
     (setq _vehicle_speed (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; float32 _long_accel
     (setq _long_accel (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; uint8 _acc_alive_cnt
     (setq _acc_alive_cnt (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(setf (get kona_driver_msgs::AccReport :md5sum-) "acb508442f2bb40df521bf1bedc6e3d4")
(setf (get kona_driver_msgs::AccReport :datatype-) "kona_driver_msgs/AccReport")
(setf (get kona_driver_msgs::AccReport :definition-)
      "# std_msgs/Header header

uint8 acc_err
uint8 acc_veh_err
uint8 acc_user_can_err
uint8 acc_control_board_status
uint8 acc_en_status
uint8 acc_control_status
uint8 vehicle_speed
float32 long_accel
uint8 acc_alive_cnt
")



(provide :kona_driver_msgs/AccReport "acb508442f2bb40df521bf1bedc6e3d4")


