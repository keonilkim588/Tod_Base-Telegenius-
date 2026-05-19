;; Auto-generated. Do not edit!


(when (boundp 'tod_msgs::SafetyDriverStatus)
  (if (not (find-package "TOD_MSGS"))
    (make-package "TOD_MSGS"))
  (shadow 'SafetyDriverStatus (find-package "TOD_MSGS")))
(unless (find-package "TOD_MSGS::SAFETYDRIVERSTATUS")
  (make-package "TOD_MSGS::SAFETYDRIVERSTATUS"))

(in-package "ROS")
;;//! \htmlinclude SafetyDriverStatus.msg.html


(defclass tod_msgs::SafetyDriverStatus
  :super ros::object
  :slots (_vehicle_emergency_stop_released _vehicle_EPS_approved _vehicle_ACC_approved _vehicle_EPS_Status _vehicle_ACC_Status ))

(defmethod tod_msgs::SafetyDriverStatus
  (:init
   (&key
    ((:vehicle_emergency_stop_released __vehicle_emergency_stop_released) nil)
    ((:vehicle_EPS_approved __vehicle_EPS_approved) nil)
    ((:vehicle_ACC_approved __vehicle_ACC_approved) nil)
    ((:vehicle_EPS_Status __vehicle_EPS_Status) nil)
    ((:vehicle_ACC_Status __vehicle_ACC_Status) nil)
    )
   (send-super :init)
   (setq _vehicle_emergency_stop_released __vehicle_emergency_stop_released)
   (setq _vehicle_EPS_approved __vehicle_EPS_approved)
   (setq _vehicle_ACC_approved __vehicle_ACC_approved)
   (setq _vehicle_EPS_Status __vehicle_EPS_Status)
   (setq _vehicle_ACC_Status __vehicle_ACC_Status)
   self)
  (:vehicle_emergency_stop_released
   (&optional (__vehicle_emergency_stop_released :null))
   (if (not (eq __vehicle_emergency_stop_released :null)) (setq _vehicle_emergency_stop_released __vehicle_emergency_stop_released)) _vehicle_emergency_stop_released)
  (:vehicle_EPS_approved
   (&optional (__vehicle_EPS_approved :null))
   (if (not (eq __vehicle_EPS_approved :null)) (setq _vehicle_EPS_approved __vehicle_EPS_approved)) _vehicle_EPS_approved)
  (:vehicle_ACC_approved
   (&optional (__vehicle_ACC_approved :null))
   (if (not (eq __vehicle_ACC_approved :null)) (setq _vehicle_ACC_approved __vehicle_ACC_approved)) _vehicle_ACC_approved)
  (:vehicle_EPS_Status
   (&optional (__vehicle_EPS_Status :null))
   (if (not (eq __vehicle_EPS_Status :null)) (setq _vehicle_EPS_Status __vehicle_EPS_Status)) _vehicle_EPS_Status)
  (:vehicle_ACC_Status
   (&optional (__vehicle_ACC_Status :null))
   (if (not (eq __vehicle_ACC_Status :null)) (setq _vehicle_ACC_Status __vehicle_ACC_Status)) _vehicle_ACC_Status)
  (:serialization-length
   ()
   (+
    ;; bool _vehicle_emergency_stop_released
    1
    ;; bool _vehicle_EPS_approved
    1
    ;; bool _vehicle_ACC_approved
    1
    ;; bool _vehicle_EPS_Status
    1
    ;; bool _vehicle_ACC_Status
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _vehicle_emergency_stop_released
       (if _vehicle_emergency_stop_released (write-byte -1 s) (write-byte 0 s))
     ;; bool _vehicle_EPS_approved
       (if _vehicle_EPS_approved (write-byte -1 s) (write-byte 0 s))
     ;; bool _vehicle_ACC_approved
       (if _vehicle_ACC_approved (write-byte -1 s) (write-byte 0 s))
     ;; bool _vehicle_EPS_Status
       (if _vehicle_EPS_Status (write-byte -1 s) (write-byte 0 s))
     ;; bool _vehicle_ACC_Status
       (if _vehicle_ACC_Status (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _vehicle_emergency_stop_released
     (setq _vehicle_emergency_stop_released (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _vehicle_EPS_approved
     (setq _vehicle_EPS_approved (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _vehicle_ACC_approved
     (setq _vehicle_ACC_approved (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _vehicle_EPS_Status
     (setq _vehicle_EPS_Status (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _vehicle_ACC_Status
     (setq _vehicle_ACC_Status (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(setf (get tod_msgs::SafetyDriverStatus :md5sum-) "0c43063c3bb00f80fc875691ea977273")
(setf (get tod_msgs::SafetyDriverStatus :datatype-) "tod_msgs/SafetyDriverStatus")
(setf (get tod_msgs::SafetyDriverStatus :definition-)
      "bool vehicle_emergency_stop_released
bool vehicle_EPS_approved
bool vehicle_ACC_approved
bool vehicle_EPS_Status
bool vehicle_ACC_Status
")



(provide :tod_msgs/SafetyDriverStatus "0c43063c3bb00f80fc875691ea977273")


