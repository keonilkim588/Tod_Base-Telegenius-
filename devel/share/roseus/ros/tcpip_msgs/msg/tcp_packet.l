;; Auto-generated. Do not edit!


(when (boundp 'tcpip_msgs::tcp_packet)
  (if (not (find-package "TCPIP_MSGS"))
    (make-package "TCPIP_MSGS"))
  (shadow 'tcp_packet (find-package "TCPIP_MSGS")))
(unless (find-package "TCPIP_MSGS::TCP_PACKET")
  (make-package "TCPIP_MSGS::TCP_PACKET"))

(in-package "ROS")
;;//! \htmlinclude tcp_packet.msg.html


(defclass tcpip_msgs::tcp_packet
  :super ros::object
  :slots (_data _time_stamp ))

(defmethod tcpip_msgs::tcp_packet
  (:init
   (&key
    ((:data __data) (make-array 0 :initial-element 0 :element-type :char))
    ((:time_stamp __time_stamp) 0)
    )
   (send-super :init)
   (setq _data __data)
   (setq _time_stamp (round __time_stamp))
   self)
  (:data
   (&optional __data)
   (if __data (setq _data __data)) _data)
  (:time_stamp
   (&optional __time_stamp)
   (if __time_stamp (setq _time_stamp __time_stamp)) _time_stamp)
  (:serialization-length
   ()
   (+
    ;; uint8[] _data
    (* 1    (length _data)) 4
    ;; uint64 _time_stamp
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8[] _data
     (write-long (length _data) s)
     (princ _data s)
     ;; uint64 _time_stamp
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _time_stamp (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _time_stamp) (= (length (_time_stamp . bv)) 2)) ;; bignum
              (write-long (ash (elt (_time_stamp . bv) 0) 0) s)
              (write-long (ash (elt (_time_stamp . bv) 1) -1) s))
             ((and (class _time_stamp) (= (length (_time_stamp . bv)) 1)) ;; big1
              (write-long (elt (_time_stamp . bv) 0) s)
              (write-long (if (>= _time_stamp 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _time_stamp s)(write-long (if (>= _time_stamp 0) 0 #xffffffff) s)))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8[] _data
   (let ((n (sys::peek buf ptr- :integer))) (incf ptr- 4)
     (setq _data (make-array n :element-type :char))
     (replace _data buf :start2 ptr-) (incf ptr- n))
   ;; uint64 _time_stamp
     
#+(or :alpha :irix6 :x86_64)
      (setf _time_stamp (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _time_stamp (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;;
   self)
  )

(setf (get tcpip_msgs::tcp_packet :md5sum-) "bfaf4e35cd8c4eeb73ab5bf75eb1699c")
(setf (get tcpip_msgs::tcp_packet :datatype-) "tcpip_msgs/tcp_packet")
(setf (get tcpip_msgs::tcp_packet :definition-)
      "# A data packet transferred via TCP.

uint8[]     data                # The packet's data bytes. 
uint64      time_stamp
")



(provide :tcpip_msgs/tcp_packet "bfaf4e35cd8c4eeb73ab5bf75eb1699c")


