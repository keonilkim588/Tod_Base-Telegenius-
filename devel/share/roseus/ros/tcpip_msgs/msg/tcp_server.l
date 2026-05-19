;; Auto-generated. Do not edit!


(when (boundp 'tcpip_msgs::tcp_server)
  (if (not (find-package "TCPIP_MSGS"))
    (make-package "TCPIP_MSGS"))
  (shadow 'tcp_server (find-package "TCPIP_MSGS")))
(unless (find-package "TCPIP_MSGS::TCP_SERVER")
  (make-package "TCPIP_MSGS::TCP_SERVER"))

(in-package "ROS")
;;//! \htmlinclude tcp_server.msg.html


(defclass tcpip_msgs::tcp_server
  :super ros::object
  :slots (_id _local_endpoint ))

(defmethod tcpip_msgs::tcp_server
  (:init
   (&key
    ((:id __id) 0)
    ((:local_endpoint __local_endpoint) (instance tcpip_msgs::endpoint :init))
    )
   (send-super :init)
   (setq _id (round __id))
   (setq _local_endpoint __local_endpoint)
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
  (:serialization-length
   ()
   (+
    ;; uint32 _id
    4
    ;; tcpip_msgs/endpoint _local_endpoint
    (send _local_endpoint :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint32 _id
       (write-long _id s)
     ;; tcpip_msgs/endpoint _local_endpoint
       (send _local_endpoint :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint32 _id
     (setq _id (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; tcpip_msgs/endpoint _local_endpoint
     (send _local_endpoint :deserialize buf ptr-) (incf ptr- (send _local_endpoint :serialization-length))
   ;;
   self)
  )

(setf (get tcpip_msgs::tcp_server :md5sum-) "51031ea11a454ea937fa14f466b0253a")
(setf (get tcpip_msgs::tcp_server :datatype-) "tcpip_msgs/tcp_server")
(setf (get tcpip_msgs::tcp_server :definition-)
      "# Describes an active TCP server.

uint32      id                  # The unique ID of the server.
endpoint    local_endpoint      # The local endpoint that the server is bound to.
================================================================================
MSG: tcpip_msgs/endpoint
# Describes a network endpoint.

uint8[4]    ip          # The IP address of the endpoint.
uint16      port        # The port of the endpoint.
")



(provide :tcpip_msgs/tcp_server "51031ea11a454ea937fa14f466b0253a")


