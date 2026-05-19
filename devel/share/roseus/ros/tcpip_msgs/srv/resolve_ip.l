;; Auto-generated. Do not edit!


(when (boundp 'tcpip_msgs::resolve_ip)
  (if (not (find-package "TCPIP_MSGS"))
    (make-package "TCPIP_MSGS"))
  (shadow 'resolve_ip (find-package "TCPIP_MSGS")))
(unless (find-package "TCPIP_MSGS::RESOLVE_IP")
  (make-package "TCPIP_MSGS::RESOLVE_IP"))
(unless (find-package "TCPIP_MSGS::RESOLVE_IPREQUEST")
  (make-package "TCPIP_MSGS::RESOLVE_IPREQUEST"))
(unless (find-package "TCPIP_MSGS::RESOLVE_IPRESPONSE")
  (make-package "TCPIP_MSGS::RESOLVE_IPRESPONSE"))

(in-package "ROS")





(defclass tcpip_msgs::resolve_ipRequest
  :super ros::object
  :slots (_hostname ))

(defmethod tcpip_msgs::resolve_ipRequest
  (:init
   (&key
    ((:hostname __hostname) "")
    )
   (send-super :init)
   (setq _hostname (string __hostname))
   self)
  (:hostname
   (&optional __hostname)
   (if __hostname (setq _hostname __hostname)) _hostname)
  (:serialization-length
   ()
   (+
    ;; string _hostname
    4 (length _hostname)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _hostname
       (write-long (length _hostname) s) (princ _hostname s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _hostname
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _hostname (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass tcpip_msgs::resolve_ipResponse
  :super ros::object
  :slots (_ip ))

(defmethod tcpip_msgs::resolve_ipResponse
  (:init
   (&key
    ((:ip __ip) (make-array 4 :initial-element 0 :element-type :char))
    )
   (send-super :init)
   (setq _ip __ip)
   self)
  (:ip
   (&optional __ip)
   (if __ip (setq _ip __ip)) _ip)
  (:serialization-length
   ()
   (+
    ;; uint8[4] _ip
    (* 1    4)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8[4] _ip
     (princ _ip s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8[4] _ip
   (setq _ip (make-array 4 :element-type :char))
   (replace _ip buf :start2 ptr-) (incf ptr- 4)
   ;;
   self)
  )

(defclass tcpip_msgs::resolve_ip
  :super ros::object
  :slots ())

(setf (get tcpip_msgs::resolve_ip :md5sum-) "52ea8b2027469db4fd538e3890b1e89f")
(setf (get tcpip_msgs::resolve_ip :datatype-) "tcpip_msgs/resolve_ip")
(setf (get tcpip_msgs::resolve_ip :request) tcpip_msgs::resolve_ipRequest)
(setf (get tcpip_msgs::resolve_ip :response) tcpip_msgs::resolve_ipResponse)

(defmethod tcpip_msgs::resolve_ipRequest
  (:response () (instance tcpip_msgs::resolve_ipResponse :init)))

(setf (get tcpip_msgs::resolve_ipRequest :md5sum-) "52ea8b2027469db4fd538e3890b1e89f")
(setf (get tcpip_msgs::resolve_ipRequest :datatype-) "tcpip_msgs/resolve_ipRequest")
(setf (get tcpip_msgs::resolve_ipRequest :definition-)
      "# Resolve the IP address of a string hostname.

string      hostname        # The string hostname to attempt to resolve.

---

uint8[4]    ip              # The resolved IP address of the hostname.
")

(setf (get tcpip_msgs::resolve_ipResponse :md5sum-) "52ea8b2027469db4fd538e3890b1e89f")
(setf (get tcpip_msgs::resolve_ipResponse :datatype-) "tcpip_msgs/resolve_ipResponse")
(setf (get tcpip_msgs::resolve_ipResponse :definition-)
      "# Resolve the IP address of a string hostname.

string      hostname        # The string hostname to attempt to resolve.

---

uint8[4]    ip              # The resolved IP address of the hostname.
")



(provide :tcpip_msgs/resolve_ip "52ea8b2027469db4fd538e3890b1e89f")


