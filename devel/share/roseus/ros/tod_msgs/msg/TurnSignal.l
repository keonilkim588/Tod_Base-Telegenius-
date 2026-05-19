;; Auto-generated. Do not edit!


(when (boundp 'tod_msgs::TurnSignal)
  (if (not (find-package "TOD_MSGS"))
    (make-package "TOD_MSGS"))
  (shadow 'TurnSignal (find-package "TOD_MSGS")))
(unless (find-package "TOD_MSGS::TURNSIGNAL")
  (make-package "TOD_MSGS::TURNSIGNAL"))

(in-package "ROS")
;;//! \htmlinclude TurnSignal.msg.html


(intern "*NONE*" (find-package "TOD_MSGS::TURNSIGNAL"))
(shadow '*NONE* (find-package "TOD_MSGS::TURNSIGNAL"))
(defconstant tod_msgs::TurnSignal::*NONE* 0)
(intern "*LEFT*" (find-package "TOD_MSGS::TURNSIGNAL"))
(shadow '*LEFT* (find-package "TOD_MSGS::TURNSIGNAL"))
(defconstant tod_msgs::TurnSignal::*LEFT* 1)
(intern "*RIGHT*" (find-package "TOD_MSGS::TURNSIGNAL"))
(shadow '*RIGHT* (find-package "TOD_MSGS::TURNSIGNAL"))
(defconstant tod_msgs::TurnSignal::*RIGHT* 2)
(intern "*HAZARD*" (find-package "TOD_MSGS::TURNSIGNAL"))
(shadow '*HAZARD* (find-package "TOD_MSGS::TURNSIGNAL"))
(defconstant tod_msgs::TurnSignal::*HAZARD* 3)

(defun tod_msgs::TurnSignal-to-symbol (const)
  (cond
        ((= const 0) 'tod_msgs::TurnSignal::*NONE*)
        ((= const 1) 'tod_msgs::TurnSignal::*LEFT*)
        ((= const 2) 'tod_msgs::TurnSignal::*RIGHT*)
        ((= const 3) 'tod_msgs::TurnSignal::*HAZARD*)
        (t nil)))

(defclass tod_msgs::TurnSignal
  :super ros::object
  :slots (_data ))

(defmethod tod_msgs::TurnSignal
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

(setf (get tod_msgs::TurnSignal :md5sum-) "5da061e0edcfa9d3cc2214f57a4eeccc")
(setf (get tod_msgs::TurnSignal :datatype-) "tod_msgs/TurnSignal")
(setf (get tod_msgs::TurnSignal :definition-)
      "uint8 NONE = 0
uint8 LEFT = 1
uint8 RIGHT = 2
uint8 HAZARD = 3

uint8 data
")



(provide :tod_msgs/TurnSignal "5da061e0edcfa9d3cc2214f57a4eeccc")


