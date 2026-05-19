;; Auto-generated. Do not edit!


(when (boundp 'tcpip_msgs::endpoint)
  (if (not (find-package "TCPIP_MSGS"))
    (make-package "TCPIP_MSGS"))
  (shadow 'endpoint (find-package "TCPIP_MSGS")))
(unless (find-package "TCPIP_MSGS::ENDPOINT")
  (make-package "TCPIP_MSGS::ENDPOINT"))

(in-package "ROS")
;;//! \htmlinclude endpoint.msg.html


(defclass tcpip_msgs::endpoint
  :super ros::object
  :slots (_ip _port ))

(defmethod tcpip_msgs::endpoint
  (:init
   (&key
    ((:ip __ip) (make-array 4 :initial-element 0 :element-type :char))
    ((:port __port) 0)
    )
   (send-super :init)
   (setq _ip __ip)
   (setq _port (round __port))
   self)
  (:ip
   (&optional __ip)
   (if __ip (setq _ip __ip)) _ip)
  (:port
   (&optional __port)
   (if __port (setq _port __port)) _port)
  (:serialization-length
   ()
   (+
    ;; uint8[4] _ip
    (* 1    4)
    ;; uint16 _port
    2
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8[4] _ip
     (princ _ip s)
     ;; uint16 _port
       (write-word _port s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8[4] _ip
   (setq _ip (make-array 4 :element-type :char))
   (replace _ip buf :start2 ptr-) (incf ptr- 4)
   ;; uint16 _port
     (setq _port (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;;
   self)
  )

(setf (get tcpip_msgs::endpoint :md5sum-) "9287232221e5dd078c47bac602e5609e")
(setf (get tcpip_msgs::endpoint :datatype-) "tcpip_msgs/endpoint")
(setf (get tcpip_msgs::endpoint :definition-)
      "# Describes a network endpoint.

uint8[4]    ip          # The IP address of the endpoint.
uint16      port        # The port of the endpoint.
")



(provide :tcpip_msgs/endpoint "9287232221e5dd078c47bac602e5609e")


