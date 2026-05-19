;; Auto-generated. Do not edit!


(when (boundp 'tcpip_msgs::start_tcp_client)
  (if (not (find-package "TCPIP_MSGS"))
    (make-package "TCPIP_MSGS"))
  (shadow 'start_tcp_client (find-package "TCPIP_MSGS")))
(unless (find-package "TCPIP_MSGS::START_TCP_CLIENT")
  (make-package "TCPIP_MSGS::START_TCP_CLIENT"))
(unless (find-package "TCPIP_MSGS::START_TCP_CLIENTREQUEST")
  (make-package "TCPIP_MSGS::START_TCP_CLIENTREQUEST"))
(unless (find-package "TCPIP_MSGS::START_TCP_CLIENTRESPONSE")
  (make-package "TCPIP_MSGS::START_TCP_CLIENTRESPONSE"))

(in-package "ROS")





(defclass tcpip_msgs::start_tcp_clientRequest
  :super ros::object
  :slots (_local_endpoint _remote_endpoint ))

(defmethod tcpip_msgs::start_tcp_clientRequest
  (:init
   (&key
    ((:local_endpoint __local_endpoint) (instance tcpip_msgs::endpoint :init))
    ((:remote_endpoint __remote_endpoint) (instance tcpip_msgs::endpoint :init))
    )
   (send-super :init)
   (setq _local_endpoint __local_endpoint)
   (setq _remote_endpoint __remote_endpoint)
   self)
  (:local_endpoint
   (&rest __local_endpoint)
   (if (keywordp (car __local_endpoint))
       (send* _local_endpoint __local_endpoint)
     (progn
       (if __local_endpoint (setq _local_endpoint (car __local_endpoint)))
       _local_endpoint)))
  (:remote_endpoint
   (&rest __remote_endpoint)
   (if (keywordp (car __remote_endpoint))
       (send* _remote_endpoint __remote_endpoint)
     (progn
       (if __remote_endpoint (setq _remote_endpoint (car __remote_endpoint)))
       _remote_endpoint)))
  (:serialization-length
   ()
   (+
    ;; tcpip_msgs/endpoint _local_endpoint
    (send _local_endpoint :serialization-length)
    ;; tcpip_msgs/endpoint _remote_endpoint
    (send _remote_endpoint :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; tcpip_msgs/endpoint _local_endpoint
       (send _local_endpoint :serialize s)
     ;; tcpip_msgs/endpoint _remote_endpoint
       (send _remote_endpoint :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; tcpip_msgs/endpoint _local_endpoint
     (send _local_endpoint :deserialize buf ptr-) (incf ptr- (send _local_endpoint :serialization-length))
   ;; tcpip_msgs/endpoint _remote_endpoint
     (send _remote_endpoint :deserialize buf ptr-) (incf ptr- (send _remote_endpoint :serialization-length))
   ;;
   self)
  )

(defclass tcpip_msgs::start_tcp_clientResponse
  :super ros::object
  :slots (_client_id ))

(defmethod tcpip_msgs::start_tcp_clientResponse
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

(defclass tcpip_msgs::start_tcp_client
  :super ros::object
  :slots ())

(setf (get tcpip_msgs::start_tcp_client :md5sum-) "19f7fb7aace41e6e0e319746a4d9e338")
(setf (get tcpip_msgs::start_tcp_client :datatype-) "tcpip_msgs/start_tcp_client")
(setf (get tcpip_msgs::start_tcp_client :request) tcpip_msgs::start_tcp_clientRequest)
(setf (get tcpip_msgs::start_tcp_client :response) tcpip_msgs::start_tcp_clientResponse)

(defmethod tcpip_msgs::start_tcp_clientRequest
  (:response () (instance tcpip_msgs::start_tcp_clientResponse :init)))

(setf (get tcpip_msgs::start_tcp_clientRequest :md5sum-) "19f7fb7aace41e6e0e319746a4d9e338")
(setf (get tcpip_msgs::start_tcp_clientRequest :datatype-) "tcpip_msgs/start_tcp_clientRequest")
(setf (get tcpip_msgs::start_tcp_clientRequest :definition-)
      "# Starts a new TCP client on the driver.

endpoint    local_endpoint      # The local endpoint of the client.
endpoint    remote_endpoint     # The remote endpoint of the server to connect to.


================================================================================
MSG: tcpip_msgs/endpoint
# Describes a network endpoint.

uint8[4]    ip          # The IP address of the endpoint.
---

uint32      client_id           # If successful, provides the ID of the started client.
")

(setf (get tcpip_msgs::start_tcp_clientResponse :md5sum-) "19f7fb7aace41e6e0e319746a4d9e338")
(setf (get tcpip_msgs::start_tcp_clientResponse :datatype-) "tcpip_msgs/start_tcp_clientResponse")
(setf (get tcpip_msgs::start_tcp_clientResponse :definition-)
      "# Starts a new TCP client on the driver.

endpoint    local_endpoint      # The local endpoint of the client.
endpoint    remote_endpoint     # The remote endpoint of the server to connect to.


================================================================================
MSG: tcpip_msgs/endpoint
# Describes a network endpoint.

uint8[4]    ip          # The IP address of the endpoint.
---

uint32      client_id           # If successful, provides the ID of the started client.
")



(provide :tcpip_msgs/start_tcp_client "19f7fb7aace41e6e0e319746a4d9e338")


