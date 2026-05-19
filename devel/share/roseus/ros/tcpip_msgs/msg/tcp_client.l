;; Auto-generated. Do not edit!


(when (boundp 'tcpip_msgs::tcp_client)
  (if (not (find-package "TCPIP_MSGS"))
    (make-package "TCPIP_MSGS"))
  (shadow 'tcp_client (find-package "TCPIP_MSGS")))
(unless (find-package "TCPIP_MSGS::TCP_CLIENT")
  (make-package "TCPIP_MSGS::TCP_CLIENT"))

(in-package "ROS")
;;//! \htmlinclude tcp_client.msg.html


(defclass tcpip_msgs::tcp_client
  :super ros::object
  :slots (_id _local_endpoint _remote_endpoint ))

(defmethod tcpip_msgs::tcp_client
  (:init
   (&key
    ((:id __id) 0)
    ((:local_endpoint __local_endpoint) (instance tcpip_msgs::endpoint :init))
    ((:remote_endpoint __remote_endpoint) (instance tcpip_msgs::endpoint :init))
    )
   (send-super :init)
   (setq _id (round __id))
   (setq _local_endpoint __local_endpoint)
   (setq _remote_endpoint __remote_endpoint)
   self)
  (:id
   (&optional __id)
   (if __id (setq _id __id)) _id)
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
    ;; uint32 _id
    4
    ;; tcpip_msgs/endpoint _local_endpoint
    (send _local_endpoint :serialization-length)
    ;; tcpip_msgs/endpoint _remote_endpoint
    (send _remote_endpoint :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint32 _id
       (write-long _id s)
     ;; tcpip_msgs/endpoint _local_endpoint
       (send _local_endpoint :serialize s)
     ;; tcpip_msgs/endpoint _remote_endpoint
       (send _remote_endpoint :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint32 _id
     (setq _id (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; tcpip_msgs/endpoint _local_endpoint
     (send _local_endpoint :deserialize buf ptr-) (incf ptr- (send _local_endpoint :serialization-length))
   ;; tcpip_msgs/endpoint _remote_endpoint
     (send _remote_endpoint :deserialize buf ptr-) (incf ptr- (send _remote_endpoint :serialization-length))
   ;;
   self)
  )

(setf (get tcpip_msgs::tcp_client :md5sum-) "89d4542ef66b05105be3d76d12aa0ddb")
(setf (get tcpip_msgs::tcp_client :datatype-) "tcpip_msgs/tcp_client")
(setf (get tcpip_msgs::tcp_client :definition-)
      "# Describes an TCP client waiting for connection.

uint32      id                  # The unique ID of the client.
endpoint    local_endpoint      # The local endpoint that the client is bound to.
endpoint    remote_endpoint     # The remote endpoint that the client is attempting to connect to.
================================================================================
MSG: tcpip_msgs/endpoint
# Describes a network endpoint.

uint8[4]    ip          # The IP address of the endpoint.
uint16      port        # The port of the endpoint.
")



(provide :tcpip_msgs/tcp_client "89d4542ef66b05105be3d76d12aa0ddb")


