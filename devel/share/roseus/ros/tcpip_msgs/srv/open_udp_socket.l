;; Auto-generated. Do not edit!


(when (boundp 'tcpip_msgs::open_udp_socket)
  (if (not (find-package "TCPIP_MSGS"))
    (make-package "TCPIP_MSGS"))
  (shadow 'open_udp_socket (find-package "TCPIP_MSGS")))
(unless (find-package "TCPIP_MSGS::OPEN_UDP_SOCKET")
  (make-package "TCPIP_MSGS::OPEN_UDP_SOCKET"))
(unless (find-package "TCPIP_MSGS::OPEN_UDP_SOCKETREQUEST")
  (make-package "TCPIP_MSGS::OPEN_UDP_SOCKETREQUEST"))
(unless (find-package "TCPIP_MSGS::OPEN_UDP_SOCKETRESPONSE")
  (make-package "TCPIP_MSGS::OPEN_UDP_SOCKETRESPONSE"))

(in-package "ROS")





(defclass tcpip_msgs::open_udp_socketRequest
  :super ros::object
  :slots (_local_endpoint ))

(defmethod tcpip_msgs::open_udp_socketRequest
  (:init
   (&key
    ((:local_endpoint __local_endpoint) (instance tcpip_msgs::endpoint :init))
    )
   (send-super :init)
   (setq _local_endpoint __local_endpoint)
   self)
  (:local_endpoint
   (&rest __local_endpoint)
   (if (keywordp (car __local_endpoint))
       (send* _local_endpoint __local_endpoint)
     (progn
       (if __local_endpoint (setq _local_endpoint (car __local_endpoint)))
       _local_endpoint)))
  (:serialization-length
   ()
   (+
    ;; tcpip_msgs/endpoint _local_endpoint
    (send _local_endpoint :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; tcpip_msgs/endpoint _local_endpoint
       (send _local_endpoint :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; tcpip_msgs/endpoint _local_endpoint
     (send _local_endpoint :deserialize buf ptr-) (incf ptr- (send _local_endpoint :serialization-length))
   ;;
   self)
  )

(defclass tcpip_msgs::open_udp_socketResponse
  :super ros::object
  :slots (_socket_id ))

(defmethod tcpip_msgs::open_udp_socketResponse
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

(defclass tcpip_msgs::open_udp_socket
  :super ros::object
  :slots ())

(setf (get tcpip_msgs::open_udp_socket :md5sum-) "1731f5d02d1a178a8d3fd24b5d45ae29")
(setf (get tcpip_msgs::open_udp_socket :datatype-) "tcpip_msgs/open_udp_socket")
(setf (get tcpip_msgs::open_udp_socket :request) tcpip_msgs::open_udp_socketRequest)
(setf (get tcpip_msgs::open_udp_socket :response) tcpip_msgs::open_udp_socketResponse)

(defmethod tcpip_msgs::open_udp_socketRequest
  (:response () (instance tcpip_msgs::open_udp_socketResponse :init)))

(setf (get tcpip_msgs::open_udp_socketRequest :md5sum-) "1731f5d02d1a178a8d3fd24b5d45ae29")
(setf (get tcpip_msgs::open_udp_socketRequest :datatype-) "tcpip_msgs/open_udp_socketRequest")
(setf (get tcpip_msgs::open_udp_socketRequest :definition-)
      "# Opens a new UDP socket on the driver.

endpoint    local_endpoint      # The local endpoint to open the socket on.


================================================================================
MSG: tcpip_msgs/endpoint
# Describes a network endpoint.

uint8[4]    ip          # The IP address of the endpoint.
---

uint32      socket_id       # If successful, provides the ID of the opened socket.
")

(setf (get tcpip_msgs::open_udp_socketResponse :md5sum-) "1731f5d02d1a178a8d3fd24b5d45ae29")
(setf (get tcpip_msgs::open_udp_socketResponse :datatype-) "tcpip_msgs/open_udp_socketResponse")
(setf (get tcpip_msgs::open_udp_socketResponse :definition-)
      "# Opens a new UDP socket on the driver.

endpoint    local_endpoint      # The local endpoint to open the socket on.


================================================================================
MSG: tcpip_msgs/endpoint
# Describes a network endpoint.

uint8[4]    ip          # The IP address of the endpoint.
---

uint32      socket_id       # If successful, provides the ID of the opened socket.
")



(provide :tcpip_msgs/open_udp_socket "1731f5d02d1a178a8d3fd24b5d45ae29")


