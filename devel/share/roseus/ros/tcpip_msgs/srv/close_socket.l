;; Auto-generated. Do not edit!


(when (boundp 'tcpip_msgs::close_socket)
  (if (not (find-package "TCPIP_MSGS"))
    (make-package "TCPIP_MSGS"))
  (shadow 'close_socket (find-package "TCPIP_MSGS")))
(unless (find-package "TCPIP_MSGS::CLOSE_SOCKET")
  (make-package "TCPIP_MSGS::CLOSE_SOCKET"))
(unless (find-package "TCPIP_MSGS::CLOSE_SOCKETREQUEST")
  (make-package "TCPIP_MSGS::CLOSE_SOCKETREQUEST"))
(unless (find-package "TCPIP_MSGS::CLOSE_SOCKETRESPONSE")
  (make-package "TCPIP_MSGS::CLOSE_SOCKETRESPONSE"))

(in-package "ROS")





(defclass tcpip_msgs::close_socketRequest
  :super ros::object
  :slots (_socket_id ))

(defmethod tcpip_msgs::close_socketRequest
  (:init
   (&key
    ((:socket_id __socket_id) 0)
    )
   (send-super :init)
   (setq _socket_id (round __socket_id))
   self)
  (:socket_id
   (&optional __socket_id)
   (if __socket_id (setq _socket_id __socket_id)) _socket_id)
  (:serialization-length
   ()
   (+
    ;; uint32 _socket_id
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint32 _socket_id
       (write-long _socket_id s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint32 _socket_id
     (setq _socket_id (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(defclass tcpip_msgs::close_socketResponse
  :super ros::object
  :slots ())

(defmethod tcpip_msgs::close_socketResponse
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

(defclass tcpip_msgs::close_socket
  :super ros::object
  :slots ())

(setf (get tcpip_msgs::close_socket :md5sum-) "b1837857848e8eaa75efa9f35587ff31")
(setf (get tcpip_msgs::close_socket :datatype-) "tcpip_msgs/close_socket")
(setf (get tcpip_msgs::close_socket :request) tcpip_msgs::close_socketRequest)
(setf (get tcpip_msgs::close_socket :response) tcpip_msgs::close_socketResponse)

(defmethod tcpip_msgs::close_socketRequest
  (:response () (instance tcpip_msgs::close_socketResponse :init)))

(setf (get tcpip_msgs::close_socketRequest :md5sum-) "b1837857848e8eaa75efa9f35587ff31")
(setf (get tcpip_msgs::close_socketRequest :datatype-) "tcpip_msgs/close_socketRequest")
(setf (get tcpip_msgs::close_socketRequest :definition-)
      "# Closes an open TCP or UDP socket.

uint32  socket_id       # The ID of the socket to close.

---
")

(setf (get tcpip_msgs::close_socketResponse :md5sum-) "b1837857848e8eaa75efa9f35587ff31")
(setf (get tcpip_msgs::close_socketResponse :datatype-) "tcpip_msgs/close_socketResponse")
(setf (get tcpip_msgs::close_socketResponse :definition-)
      "# Closes an open TCP or UDP socket.

uint32  socket_id       # The ID of the socket to close.

---
")



(provide :tcpip_msgs/close_socket "b1837857848e8eaa75efa9f35587ff31")


