;; Auto-generated. Do not edit!


(when (boundp 'tod_msgs::InputDevice)
  (if (not (find-package "TOD_MSGS"))
    (make-package "TOD_MSGS"))
  (shadow 'InputDevice (find-package "TOD_MSGS")))
(unless (find-package "TOD_MSGS::INPUTDEVICE")
  (make-package "TOD_MSGS::INPUTDEVICE"))
(unless (find-package "TOD_MSGS::INPUTDEVICEREQUEST")
  (make-package "TOD_MSGS::INPUTDEVICEREQUEST"))
(unless (find-package "TOD_MSGS::INPUTDEVICERESPONSE")
  (make-package "TOD_MSGS::INPUTDEVICERESPONSE"))

(in-package "ROS")





(defclass tod_msgs::InputDeviceRequest
  :super ros::object
  :slots (_input_device_directory ))

(defmethod tod_msgs::InputDeviceRequest
  (:init
   (&key
    ((:input_device_directory __input_device_directory) "")
    )
   (send-super :init)
   (setq _input_device_directory (string __input_device_directory))
   self)
  (:input_device_directory
   (&optional __input_device_directory)
   (if __input_device_directory (setq _input_device_directory __input_device_directory)) _input_device_directory)
  (:serialization-length
   ()
   (+
    ;; string _input_device_directory
    4 (length _input_device_directory)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _input_device_directory
       (write-long (length _input_device_directory) s) (princ _input_device_directory s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _input_device_directory
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _input_device_directory (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass tod_msgs::InputDeviceResponse
  :super ros::object
  :slots (_successfully_changed ))

(defmethod tod_msgs::InputDeviceResponse
  (:init
   (&key
    ((:successfully_changed __successfully_changed) nil)
    )
   (send-super :init)
   (setq _successfully_changed __successfully_changed)
   self)
  (:successfully_changed
   (&optional (__successfully_changed :null))
   (if (not (eq __successfully_changed :null)) (setq _successfully_changed __successfully_changed)) _successfully_changed)
  (:serialization-length
   ()
   (+
    ;; bool _successfully_changed
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _successfully_changed
       (if _successfully_changed (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _successfully_changed
     (setq _successfully_changed (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass tod_msgs::InputDevice
  :super ros::object
  :slots ())

(setf (get tod_msgs::InputDevice :md5sum-) "136fe0cd10e89c6b939d1e79163f4fe1")
(setf (get tod_msgs::InputDevice :datatype-) "tod_msgs/InputDevice")
(setf (get tod_msgs::InputDevice :request) tod_msgs::InputDeviceRequest)
(setf (get tod_msgs::InputDevice :response) tod_msgs::InputDeviceResponse)

(defmethod tod_msgs::InputDeviceRequest
  (:response () (instance tod_msgs::InputDeviceResponse :init)))

(setf (get tod_msgs::InputDeviceRequest :md5sum-) "136fe0cd10e89c6b939d1e79163f4fe1")
(setf (get tod_msgs::InputDeviceRequest :datatype-) "tod_msgs/InputDeviceRequest")
(setf (get tod_msgs::InputDeviceRequest :definition-)
      "string input_device_directory
---
bool successfully_changed
")

(setf (get tod_msgs::InputDeviceResponse :md5sum-) "136fe0cd10e89c6b939d1e79163f4fe1")
(setf (get tod_msgs::InputDeviceResponse :datatype-) "tod_msgs/InputDeviceResponse")
(setf (get tod_msgs::InputDeviceResponse :definition-)
      "string input_device_directory
---
bool successfully_changed
")



(provide :tod_msgs/InputDevice "136fe0cd10e89c6b939d1e79163f4fe1")


