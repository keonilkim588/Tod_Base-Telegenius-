;; Auto-generated. Do not edit!


(when (boundp 'tcpip_msgs::stop_tcp_client)
  (if (not (find-package "TCPIP_MSGS"))
    (make-package "TCPIP_MSGS"))
  (shadow 'stop_tcp_client (find-package "TCPIP_MSGS")))
(unless (find-package "TCPIP_MSGS::STOP_TCP_CLIENT")
  (make-package "TCPIP_MSGS::STOP_TCP_CLIENT"))
(unless (find-package "TCPIP_MSGS::STOP_TCP_CLIENTREQUEST")
  (make-package "TCPIP_MSGS::STOP_TCP_CLIENTREQUEST"))
(unless (find-package "TCPIP_MSGS::STOP_TCP_CLIENTRESPONSE")
  (make-package "TCPIP_MSGS::STOP_TCP_CLIENTRESPONSE"))

(in-package "ROS")





(defclass tcpip_msgs::stop_tcp_clientRequest
  :super ros::object
  :slots (_client_id ))

(defmethod tcpip_msgs::stop_tcp_clientRequest
  (:init
   (&key
    ((:client_id __client_id) 0)
    )
   (send-super :init)
   (setq _client_id (round __client_id))
   self)
  (:client_id
   (&optional __client_id)
   (if __client_id (setq _client_id __client_id)) _client_id)
  (:serialization-length
   ()
   (+
    ;; uint32 _client_id
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint32 _client_id
       (write-long _client_id s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint32 _client_id
     (setq _client_id (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(defclass tcpip_msgs::stop_tcp_clientResponse
  :super ros::object
  :slots ())

(defmethod tcpip_msgs::stop_tcp_clientResponse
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

(defclass tcpip_msgs::stop_tcp_client
  :super ros::object
  :slots ())

(setf (get tcpip_msgs::stop_tcp_client :md5sum-) "10be8b174c9bd95aef58c0273df278e4")
(setf (get tcpip_msgs::stop_tcp_client :datatype-) "tcpip_msgs/stop_tcp_client")
(setf (get tcpip_msgs::stop_tcp_client :request) tcpip_msgs::stop_tcp_clientRequest)
(setf (get tcpip_msgs::stop_tcp_client :response) tcpip_msgs::stop_tcp_clientResponse)

(defmethod tcpip_msgs::stop_tcp_clientRequest
  (:response () (instance tcpip_msgs::stop_tcp_clientResponse :init)))

(setf (get tcpip_msgs::stop_tcp_clientRequest :md5sum-) "10be8b174c9bd95aef58c0273df278e4")
(setf (get tcpip_msgs::stop_tcp_clientRequest :datatype-) "tcpip_msgs/stop_tcp_clientRequest")
(setf (get tcpip_msgs::stop_tcp_clientRequest :definition-)
      "# Stops an existing TCP client on the driver.

uint32  client_id       # The ID of the TCP client to stop.

---
")

(setf (get tcpip_msgs::stop_tcp_clientResponse :md5sum-) "10be8b174c9bd95aef58c0273df278e4")
(setf (get tcpip_msgs::stop_tcp_clientResponse :datatype-) "tcpip_msgs/stop_tcp_clientResponse")
(setf (get tcpip_msgs::stop_tcp_clientResponse :definition-)
      "# Stops an existing TCP client on the driver.

uint32  client_id       # The ID of the TCP client to stop.

---
")



(provide :tcpip_msgs/stop_tcp_client "10be8b174c9bd95aef58c0273df278e4")


