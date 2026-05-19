;; Auto-generated. Do not edit!


(when (boundp 'tcpip_msgs::udp_packet)
  (if (not (find-package "TCPIP_MSGS"))
    (make-package "TCPIP_MSGS"))
  (shadow 'udp_packet (find-package "TCPIP_MSGS")))
(unless (find-package "TCPIP_MSGS::UDP_PACKET")
  (make-package "TCPIP_MSGS::UDP_PACKET"))

(in-package "ROS")
;;//! \htmlinclude udp_packet.msg.html


(defclass tcpip_msgs::udp_packet
  :super ros::object
  :slots (_data _remote_endpoint ))

(defmethod tcpip_msgs::udp_packet
  (:init
   (&key
    ((:data __data) (make-array 0 :initial-element 0 :element-type :char))
    ((:remote_endpoint __remote_endpoint) (instance tcpip_msgs::endpoint :init))
    )
   (send-super :init)
   (setq _data __data)
   (setq _remote_endpoint __remote_endpoint)
   self)
  (:data
   (&optional __data)
   (if __data (setq _data __data)) _data)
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
    ;; uint8[] _data
    (* 1    (length _data)) 4
    ;; tcpip_msgs/endpoint _remote_endpoint
    (send _remote_endpoint :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8[] _data
     (write-long (length _data) s)
     (princ _data s)
     ;; tcpip_msgs/endpoint _remote_endpoint
       (send _remote_endpoint :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8[] _data
   (let ((n (sys::peek buf ptr- :integer))) (incf ptr- 4)
     (setq _data (make-array n :element-type :char))
     (replace _data buf :start2 ptr-) (incf ptr- n))
   ;; tcpip_msgs/endpoint _remote_endpoint
     (send _remote_endpoint :deserialize buf ptr-) (incf ptr- (send _remote_endpoint :serialization-length))
   ;;
   self)
  )

(setf (get tcpip_msgs::udp_packet :md5sum-) "971c2b1ae3682493302636c55139f411")
(setf (get tcpip_msgs::udp_packet :datatype-) "tcpip_msgs/udp_packet")
(setf (get tcpip_msgs::udp_packet :definition-)
      "# A data packet transferred via UDP.

uint8[]     data                # The packet's data bytes. 
endpoint    remote_endpoint     # The remote endpoint for/of the packet.
================================================================================
MSG: tcpip_msgs/endpoint
# Describes a network endpoint.

uint8[4]    ip          # The IP address of the endpoint.
uint16      port        # The port of the endpoint.
")



(provide :tcpip_msgs/udp_packet "971c2b1ae3682493302636c55139f411")


