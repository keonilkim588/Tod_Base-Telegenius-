;; Auto-generated. Do not edit!


(when (boundp 'tod_msgs::Shift)
  (if (not (find-package "TOD_MSGS"))
    (make-package "TOD_MSGS"))
  (shadow 'Shift (find-package "TOD_MSGS")))
(unless (find-package "TOD_MSGS::SHIFT")
  (make-package "TOD_MSGS::SHIFT"))

(in-package "ROS")
;;//! \htmlinclude Shift.msg.html


(intern "*PARKING*" (find-package "TOD_MSGS::SHIFT"))
(shadow '*PARKING* (find-package "TOD_MSGS::SHIFT"))
(defconstant tod_msgs::Shift::*PARKING* 0)
(intern "*REVERSE*" (find-package "TOD_MSGS::SHIFT"))
(shadow '*REVERSE* (find-package "TOD_MSGS::SHIFT"))
(defconstant tod_msgs::Shift::*REVERSE* 7)
(intern "*NEUTRAL*" (find-package "TOD_MSGS::SHIFT"))
(shadow '*NEUTRAL* (find-package "TOD_MSGS::SHIFT"))
(defconstant tod_msgs::Shift::*NEUTRAL* 6)
(intern "*DRIVE*" (find-package "TOD_MSGS::SHIFT"))
(shadow '*DRIVE* (find-package "TOD_MSGS::SHIFT"))
(defconstant tod_msgs::Shift::*DRIVE* 5)

(defun tod_msgs::Shift-to-symbol (const)
  (cond
        ((= const 0) 'tod_msgs::Shift::*PARKING*)
        ((= const 7) 'tod_msgs::Shift::*REVERSE*)
        ((= const 6) 'tod_msgs::Shift::*NEUTRAL*)
        ((= const 5) 'tod_msgs::Shift::*DRIVE*)
        (t nil)))

(defclass tod_msgs::Shift
  :super ros::object
  :slots (_data ))

(defmethod tod_msgs::Shift
  (:init
   (&key
    ((:data __data) 0)
    )
   (send-super :init)
   (setq _data (round __data))
   self)
  (:data
   (&optional __data)
   (if __data (setq _data __data)) _data)
  (:serialization-length
   ()
   (+
    ;; uint8 _data
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _data
       (write-byte _data s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _data
     (setq _data (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(setf (get tod_msgs::Shift :md5sum-) "9a44aa148741671ea6b81266a7734fe5")
(setf (get tod_msgs::Shift :datatype-) "tod_msgs/Shift")
(setf (get tod_msgs::Shift :definition-)
      "uint8 PARKING = 0
uint8 REVERSE = 7
uint8 NEUTRAL = 6
uint8 DRIVE   = 5

uint8 data
")



(provide :tod_msgs/Shift "9a44aa148741671ea6b81266a7734fe5")


