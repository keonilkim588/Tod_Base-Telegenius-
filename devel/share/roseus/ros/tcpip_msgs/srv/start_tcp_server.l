;; Auto-generated. Do not edit!


(when (boundp 'tcpip_msgs::start_tcp_server)
  (if (not (find-package "TCPIP_MSGS"))
    (make-package "TCPIP_MSGS"))
  (shadow 'start_tcp_server (find-package "TCPIP_MSGS")))
(unless (find-package "TCPIP_MSGS::START_TCP_SERVER")
  (make-package "TCPIP_MSGS::START_TCP_SERVER"))
(unless (find-package "TCPIP_MSGS::START_TCP_SERVERREQUEST")
  (make-package "TCPIP_MSGS::START_TCP_SERVERREQUEST"))
(unless (find-package "TCPIP_MSGS::START_TCP_SERVERRESPONSE")
  (make-package "TCPIP_MSGS::START_TCP_SERVERRESPONSE"))

(in-package "ROS")





(defclass tcpip_msgs::start_tcp_serverRequest
  :super ros::object
  :slots (_local_endpoint ))

(defmethod tcpip_msgs::start_tcp_serverRequest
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

(defclass tcpip_msgs::start_tcp_serverResponse
  :super ros::object
  :slots (_server_id ))

(defmethod tcpip_msgs::start_tcp_serverResponse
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

(defclass tcpip_msgs::start_tcp_server
  :super ros::object
  :slots ())

(setf (get tcpip_msgs::start_tcp_server :md5sum-) "4a8237d6e03517eb504277efcbf0895b")
(setf (get tcpip_msgs::start_tcp_server :datatype-) "tcpip_msgs/start_tcp_server")
(setf (get tcpip_msgs::start_tcp_server :request) tcpip_msgs::start_tcp_serverRequest)
(setf (get tcpip_msgs::start_tcp_server :response) tcpip_msgs::start_tcp_serverResponse)

(defmethod tcpip_msgs::start_tcp_serverRequest
  (:response () (instance tcpip_msgs::start_tcp_serverResponse :init)))

(setf (get tcpip_msgs::start_tcp_serverRequest :md5sum-) "4a8237d6e03517eb504277efcbf0895b")
(setf (get tcpip_msgs::start_tcp_serverRequest :datatype-) "tcpip_msgs/start_tcp_serverRequest")
(setf (get tcpip_msgs::start_tcp_serverRequest :definition-)
      "# Starts a TCP server on the driver to listen for incoming client connections.

endpoint    local_endpoint      # The local endpoint to start the server on.


================================================================================
MSG: tcpip_msgs/endpoint
# Describes a network endpoint.

uint8[4]    ip          # The IP address of the endpoint.
---

uint32  server_id       # If successful, provides the ID of the started server.
")

(setf (get tcpip_msgs::start_tcp_serverResponse :md5sum-) "4a8237d6e03517eb504277efcbf0895b")
(setf (get tcpip_msgs::start_tcp_serverResponse :datatype-) "tcpip_msgs/start_tcp_serverResponse")
(setf (get tcpip_msgs::start_tcp_serverResponse :definition-)
      "# Starts a TCP server on the driver to listen for incoming client connections.

endpoint    local_endpoint      # The local endpoint to start the server on.


================================================================================
MSG: tcpip_msgs/endpoint
# Describes a network endpoint.

uint8[4]    ip          # The IP address of the endpoint.
---

uint32  server_id       # If successful, provides the ID of the started server.
")



(provide :tcpip_msgs/start_tcp_server "4a8237d6e03517eb504277efcbf0895b")


