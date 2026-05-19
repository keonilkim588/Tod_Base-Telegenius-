;; Auto-generated. Do not edit!


(when (boundp 'tcpip_msgs::send_tcp)
  (if (not (find-package "TCPIP_MSGS"))
    (make-package "TCPIP_MSGS"))
  (shadow 'send_tcp (find-package "TCPIP_MSGS")))
(unless (find-package "TCPIP_MSGS::SEND_TCP")
  (make-package "TCPIP_MSGS::SEND_TCP"))
(unless (find-package "TCPIP_MSGS::SEND_TCPREQUEST")
  (make-package "TCPIP_MSGS::SEND_TCPREQUEST"))
(unless (find-package "TCPIP_MSGS::SEND_TCPRESPONSE")
  (make-package "TCPIP_MSGS::SEND_TCPRESPONSE"))

(in-package "ROS")





(defclass tcpip_msgs::send_tcpRequest
  :super ros::object
  :slots (_packet ))

(defmethod tcpip_msgs::send_tcpRequest
  (:init
   (&key
    ((:packet __packet) (instance tcpip_msgs::tcp_packet :init))
    )
   (send-super :init)
   (setq _packet __packet)
   self)
  (:packet
   (&rest __packet)
   (if (keywordp (car __packet))
       (send* _packet __packet)
     (progn
       (if __packet (setq _packet (car __packet)))
       _packet)))
  (:serialization-length
   ()
   (+
    ;; tcpip_msgs/tcp_packet _packet
    (send _packet :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; tcpip_msgs/tcp_packet _packet
       (send _packet :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; tcpip_msgs/tcp_packet _packet
     (send _packet :deserialize buf ptr-) (incf ptr- (send _packet :serialization-length))
   ;;
   self)
  )

(defclass tcpip_msgs::send_tcpResponse
  :super ros::object
  :slots ())

(defmethod tcpip_msgs::send_tcpResponse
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

(defclass tcpip_msgs::send_tcp
  :super ros::object
  :slots ())

(setf (get tcpip_msgs::send_tcp :md5sum-) "4e145801b0b09661c0378279b851999e")
(setf (get tcpip_msgs::send_tcp :datatype-) "tcpip_msgs/send_tcp")
(setf (get tcpip_msgs::send_tcp :request) tcpip_msgs::send_tcpRequest)
(setf (get tcpip_msgs::send_tcp :response) tcpip_msgs::send_tcpResponse)

(defmethod tcpip_msgs::send_tcpRequest
  (:response () (instance tcpip_msgs::send_tcpResponse :init)))

(setf (get tcpip_msgs::send_tcpRequest :md5sum-) "4e145801b0b09661c0378279b851999e")
(setf (get tcpip_msgs::send_tcpRequest :datatype-) "tcpip_msgs/send_tcpRequest")
(setf (get tcpip_msgs::send_tcpRequest :definition-)
      "# Sends a data packet over an open TCP socket.

tcp_packet  packet      # The TCP packet to send.


================================================================================
MSG: tcpip_msgs/tcp_packet
# A data packet transferred via TCP.

uint8[]     data                # The packet's data bytes. 
---
")

(setf (get tcpip_msgs::send_tcpResponse :md5sum-) "4e145801b0b09661c0378279b851999e")
(setf (get tcpip_msgs::send_tcpResponse :datatype-) "tcpip_msgs/send_tcpResponse")
(setf (get tcpip_msgs::send_tcpResponse :definition-)
      "# Sends a data packet over an open TCP socket.

tcp_packet  packet      # The TCP packet to send.


================================================================================
MSG: tcpip_msgs/tcp_packet
# A data packet transferred via TCP.

uint8[]     data                # The packet's data bytes. 
---
")



(provide :tcpip_msgs/send_tcp "4e145801b0b09661c0378279b851999e")


