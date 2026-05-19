;; Auto-generated. Do not edit!


(when (boundp 'tcpip_msgs::stop_tcp_server)
  (if (not (find-package "TCPIP_MSGS"))
    (make-package "TCPIP_MSGS"))
  (shadow 'stop_tcp_server (find-package "TCPIP_MSGS")))
(unless (find-package "TCPIP_MSGS::STOP_TCP_SERVER")
  (make-package "TCPIP_MSGS::STOP_TCP_SERVER"))
(unless (find-package "TCPIP_MSGS::STOP_TCP_SERVERREQUEST")
  (make-package "TCPIP_MSGS::STOP_TCP_SERVERREQUEST"))
(unless (find-package "TCPIP_MSGS::STOP_TCP_SERVERRESPONSE")
  (make-package "TCPIP_MSGS::STOP_TCP_SERVERRESPONSE"))

(in-package "ROS")





(defclass tcpip_msgs::stop_tcp_serverRequest
  :super ros::object
  :slots (_server_id ))

(defmethod tcpip_msgs::stop_tcp_serverRequest
  (:init
   (&key
    ((:server_id __server_id) 0)
    )
   (send-super :init)
   (setq _server_id (round __server_id))
   self)
  (:server_id
   (&optional __server_id)
   (if __server_id (setq _server_id __server_id)) _server_id)
  (:serialization-length
   ()
   (+
    ;; uint32 _server_id
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint32 _server_id
       (write-long _server_id s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint32 _server_id
     (setq _server_id (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(defclass tcpip_msgs::stop_tcp_serverResponse
  :super ros::object
  :slots ())

(defmethod tcpip_msgs::stop_tcp_serverResponse
  (:init
   (&key
    )
   (send-super :init)
   self)
  (:serialization-length
   ()
   (+
    0
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;;
   self)
  )

(defclass tcpip_msgs::stop_tcp_server
  :super ros::object
  :slots ())

(setf (get tcpip_msgs::stop_tcp_server :md5sum-) "28c68cbc3faa9888879b833629e26cff")
(setf (get tcpip_msgs::stop_tcp_server :datatype-) "tcpip_msgs/stop_tcp_server")
(setf (get tcpip_msgs::stop_tcp_server :request) tcpip_msgs::stop_tcp_serverRequest)
(setf (get tcpip_msgs::stop_tcp_server :response) tcpip_msgs::stop_tcp_serverResponse)

(defmethod tcpip_msgs::stop_tcp_serverRequest
  (:response () (instance tcpip_msgs::stop_tcp_serverResponse :init)))

(setf (get tcpip_msgs::stop_tcp_serverRequest :md5sum-) "28c68cbc3faa9888879b833629e26cff")
(setf (get tcpip_msgs::stop_tcp_serverRequest :datatype-) "tcpip_msgs/stop_tcp_serverRequest")
(setf (get tcpip_msgs::stop_tcp_serverRequest :definition-)
      "# Stops an existing TCP server on the driver.

uint32  server_id       # The ID of the TCP server to stop.

---
")

(setf (get tcpip_msgs::stop_tcp_serverResponse :md5sum-) "28c68cbc3faa9888879b833629e26cff")
(setf (get tcpip_msgs::stop_tcp_serverResponse :datatype-) "tcpip_msgs/stop_tcp_serverResponse")
(setf (get tcpip_msgs::stop_tcp_serverResponse :definition-)
      "# Stops an existing TCP server on the driver.

uint32  server_id       # The ID of the TCP server to stop.

---
")



(provide :tcpip_msgs/stop_tcp_server "28c68cbc3faa9888879b833629e26cff")


