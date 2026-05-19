;; Auto-generated. Do not edit!


(when (boundp 'tcpip_msgs::LinkMetrics)
  (if (not (find-package "TCPIP_MSGS"))
    (make-package "TCPIP_MSGS"))
  (shadow 'LinkMetrics (find-package "TCPIP_MSGS")))
(unless (find-package "TCPIP_MSGS::LINKMETRICS")
  (make-package "TCPIP_MSGS::LINKMETRICS"))

(in-package "ROS")
;;//! \htmlinclude LinkMetrics.msg.html


(defclass tcpip_msgs::LinkMetrics
  :super ros::object
  :slots (_socket_id _label _tx_bps _rx_bps _tx_frames_delta _rx_frames_delta _rx_missing_delta _rx_dup_delta _rx_reorder_delta _pdr_rx _tx_frames _rx_frames _rx_missing _rx_dup _rx_reorder _tx_bytes _rx_bytes _stamp _channel ))

(defmethod tcpip_msgs::LinkMetrics
  (:init
   (&key
    ((:socket_id __socket_id) 0)
    ((:label __label) "")
    ((:tx_bps __tx_bps) 0.0)
    ((:rx_bps __rx_bps) 0.0)
    ((:tx_frames_delta __tx_frames_delta) 0)
    ((:rx_frames_delta __rx_frames_delta) 0)
    ((:rx_missing_delta __rx_missing_delta) 0)
    ((:rx_dup_delta __rx_dup_delta) 0)
    ((:rx_reorder_delta __rx_reorder_delta) 0)
    ((:pdr_rx __pdr_rx) 0.0)
    ((:tx_frames __tx_frames) 0)
    ((:rx_frames __rx_frames) 0)
    ((:rx_missing __rx_missing) 0)
    ((:rx_dup __rx_dup) 0)
    ((:rx_reorder __rx_reorder) 0)
    ((:tx_bytes __tx_bytes) 0)
    ((:rx_bytes __rx_bytes) 0)
    ((:stamp __stamp) (instance ros::time :init))
    ((:channel __channel) 0)
    )
   (send-super :init)
   (setq _socket_id (round __socket_id))
   (setq _label (string __label))
   (setq _tx_bps (float __tx_bps))
   (setq _rx_bps (float __rx_bps))
   (setq _tx_frames_delta (round __tx_frames_delta))
   (setq _rx_frames_delta (round __rx_frames_delta))
   (setq _rx_missing_delta (round __rx_missing_delta))
   (setq _rx_dup_delta (round __rx_dup_delta))
   (setq _rx_reorder_delta (round __rx_reorder_delta))
   (setq _pdr_rx (float __pdr_rx))
   (setq _tx_frames (round __tx_frames))
   (setq _rx_frames (round __rx_frames))
   (setq _rx_missing (round __rx_missing))
   (setq _rx_dup (round __rx_dup))
   (setq _rx_reorder (round __rx_reorder))
   (setq _tx_bytes (round __tx_bytes))
   (setq _rx_bytes (round __rx_bytes))
   (setq _stamp __stamp)
   (setq _channel (round __channel))
   self)
  (:socket_id
   (&optional __socket_id)
   (if __socket_id (setq _socket_id __socket_id)) _socket_id)
  (:label
   (&optional __label)
   (if __label (setq _label __label)) _label)
  (:tx_bps
   (&optional __tx_bps)
   (if __tx_bps (setq _tx_bps __tx_bps)) _tx_bps)
  (:rx_bps
   (&optional __rx_bps)
   (if __rx_bps (setq _rx_bps __rx_bps)) _rx_bps)
  (:tx_frames_delta
   (&optional __tx_frames_delta)
   (if __tx_frames_delta (setq _tx_frames_delta __tx_frames_delta)) _tx_frames_delta)
  (:rx_frames_delta
   (&optional __rx_frames_delta)
   (if __rx_frames_delta (setq _rx_frames_delta __rx_frames_delta)) _rx_frames_delta)
  (:rx_missing_delta
   (&optional __rx_missing_delta)
   (if __rx_missing_delta (setq _rx_missing_delta __rx_missing_delta)) _rx_missing_delta)
  (:rx_dup_delta
   (&optional __rx_dup_delta)
   (if __rx_dup_delta (setq _rx_dup_delta __rx_dup_delta)) _rx_dup_delta)
  (:rx_reorder_delta
   (&optional __rx_reorder_delta)
   (if __rx_reorder_delta (setq _rx_reorder_delta __rx_reorder_delta)) _rx_reorder_delta)
  (:pdr_rx
   (&optional __pdr_rx)
   (if __pdr_rx (setq _pdr_rx __pdr_rx)) _pdr_rx)
  (:tx_frames
   (&optional __tx_frames)
   (if __tx_frames (setq _tx_frames __tx_frames)) _tx_frames)
  (:rx_frames
   (&optional __rx_frames)
   (if __rx_frames (setq _rx_frames __rx_frames)) _rx_frames)
  (:rx_missing
   (&optional __rx_missing)
   (if __rx_missing (setq _rx_missing __rx_missing)) _rx_missing)
  (:rx_dup
   (&optional __rx_dup)
   (if __rx_dup (setq _rx_dup __rx_dup)) _rx_dup)
  (:rx_reorder
   (&optional __rx_reorder)
   (if __rx_reorder (setq _rx_reorder __rx_reorder)) _rx_reorder)
  (:tx_bytes
   (&optional __tx_bytes)
   (if __tx_bytes (setq _tx_bytes __tx_bytes)) _tx_bytes)
  (:rx_bytes
   (&optional __rx_bytes)
   (if __rx_bytes (setq _rx_bytes __rx_bytes)) _rx_bytes)
  (:stamp
   (&optional __stamp)
   (if __stamp (setq _stamp __stamp)) _stamp)
  (:channel
   (&optional __channel)
   (if __channel (setq _channel __channel)) _channel)
  (:serialization-length
   ()
   (+
    ;; uint32 _socket_id
    4
    ;; string _label
    4 (length _label)
    ;; float64 _tx_bps
    8
    ;; float64 _rx_bps
    8
    ;; uint64 _tx_frames_delta
    8
    ;; uint64 _rx_frames_delta
    8
    ;; uint64 _rx_missing_delta
    8
    ;; uint64 _rx_dup_delta
    8
    ;; uint64 _rx_reorder_delta
    8
    ;; float64 _pdr_rx
    8
    ;; uint64 _tx_frames
    8
    ;; uint64 _rx_frames
    8
    ;; uint64 _rx_missing
    8
    ;; uint64 _rx_dup
    8
    ;; uint64 _rx_reorder
    8
    ;; uint64 _tx_bytes
    8
    ;; uint64 _rx_bytes
    8
    ;; time _stamp
    8
    ;; uint8 _channel
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint32 _socket_id
       (write-long _socket_id s)
     ;; string _label
       (write-long (length _label) s) (princ _label s)
     ;; float64 _tx_bps
       (sys::poke _tx_bps (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _rx_bps
       (sys::poke _rx_bps (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; uint64 _tx_frames_delta
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _tx_frames_delta (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _tx_frames_delta) (= (length (_tx_frames_delta . bv)) 2)) ;; bignum
              (write-long (ash (elt (_tx_frames_delta . bv) 0) 0) s)
              (write-long (ash (elt (_tx_frames_delta . bv) 1) -1) s))
             ((and (class _tx_frames_delta) (= (length (_tx_frames_delta . bv)) 1)) ;; big1
              (write-long (elt (_tx_frames_delta . bv) 0) s)
              (write-long (if (>= _tx_frames_delta 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _tx_frames_delta s)(write-long (if (>= _tx_frames_delta 0) 0 #xffffffff) s)))
     ;; uint64 _rx_frames_delta
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _rx_frames_delta (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _rx_frames_delta) (= (length (_rx_frames_delta . bv)) 2)) ;; bignum
              (write-long (ash (elt (_rx_frames_delta . bv) 0) 0) s)
              (write-long (ash (elt (_rx_frames_delta . bv) 1) -1) s))
             ((and (class _rx_frames_delta) (= (length (_rx_frames_delta . bv)) 1)) ;; big1
              (write-long (elt (_rx_frames_delta . bv) 0) s)
              (write-long (if (>= _rx_frames_delta 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _rx_frames_delta s)(write-long (if (>= _rx_frames_delta 0) 0 #xffffffff) s)))
     ;; uint64 _rx_missing_delta
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _rx_missing_delta (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _rx_missing_delta) (= (length (_rx_missing_delta . bv)) 2)) ;; bignum
              (write-long (ash (elt (_rx_missing_delta . bv) 0) 0) s)
              (write-long (ash (elt (_rx_missing_delta . bv) 1) -1) s))
             ((and (class _rx_missing_delta) (= (length (_rx_missing_delta . bv)) 1)) ;; big1
              (write-long (elt (_rx_missing_delta . bv) 0) s)
              (write-long (if (>= _rx_missing_delta 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _rx_missing_delta s)(write-long (if (>= _rx_missing_delta 0) 0 #xffffffff) s)))
     ;; uint64 _rx_dup_delta
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _rx_dup_delta (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _rx_dup_delta) (= (length (_rx_dup_delta . bv)) 2)) ;; bignum
              (write-long (ash (elt (_rx_dup_delta . bv) 0) 0) s)
              (write-long (ash (elt (_rx_dup_delta . bv) 1) -1) s))
             ((and (class _rx_dup_delta) (= (length (_rx_dup_delta . bv)) 1)) ;; big1
              (write-long (elt (_rx_dup_delta . bv) 0) s)
              (write-long (if (>= _rx_dup_delta 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _rx_dup_delta s)(write-long (if (>= _rx_dup_delta 0) 0 #xffffffff) s)))
     ;; uint64 _rx_reorder_delta
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _rx_reorder_delta (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _rx_reorder_delta) (= (length (_rx_reorder_delta . bv)) 2)) ;; bignum
              (write-long (ash (elt (_rx_reorder_delta . bv) 0) 0) s)
              (write-long (ash (elt (_rx_reorder_delta . bv) 1) -1) s))
             ((and (class _rx_reorder_delta) (= (length (_rx_reorder_delta . bv)) 1)) ;; big1
              (write-long (elt (_rx_reorder_delta . bv) 0) s)
              (write-long (if (>= _rx_reorder_delta 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _rx_reorder_delta s)(write-long (if (>= _rx_reorder_delta 0) 0 #xffffffff) s)))
     ;; float64 _pdr_rx
       (sys::poke _pdr_rx (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; uint64 _tx_frames
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _tx_frames (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _tx_frames) (= (length (_tx_frames . bv)) 2)) ;; bignum
              (write-long (ash (elt (_tx_frames . bv) 0) 0) s)
              (write-long (ash (elt (_tx_frames . bv) 1) -1) s))
             ((and (class _tx_frames) (= (length (_tx_frames . bv)) 1)) ;; big1
              (write-long (elt (_tx_frames . bv) 0) s)
              (write-long (if (>= _tx_frames 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _tx_frames s)(write-long (if (>= _tx_frames 0) 0 #xffffffff) s)))
     ;; uint64 _rx_frames
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _rx_frames (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _rx_frames) (= (length (_rx_frames . bv)) 2)) ;; bignum
              (write-long (ash (elt (_rx_frames . bv) 0) 0) s)
              (write-long (ash (elt (_rx_frames . bv) 1) -1) s))
             ((and (class _rx_frames) (= (length (_rx_frames . bv)) 1)) ;; big1
              (write-long (elt (_rx_frames . bv) 0) s)
              (write-long (if (>= _rx_frames 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _rx_frames s)(write-long (if (>= _rx_frames 0) 0 #xffffffff) s)))
     ;; uint64 _rx_missing
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _rx_missing (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _rx_missing) (= (length (_rx_missing . bv)) 2)) ;; bignum
              (write-long (ash (elt (_rx_missing . bv) 0) 0) s)
              (write-long (ash (elt (_rx_missing . bv) 1) -1) s))
             ((and (class _rx_missing) (= (length (_rx_missing . bv)) 1)) ;; big1
              (write-long (elt (_rx_missing . bv) 0) s)
              (write-long (if (>= _rx_missing 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _rx_missing s)(write-long (if (>= _rx_missing 0) 0 #xffffffff) s)))
     ;; uint64 _rx_dup
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _rx_dup (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _rx_dup) (= (length (_rx_dup . bv)) 2)) ;; bignum
              (write-long (ash (elt (_rx_dup . bv) 0) 0) s)
              (write-long (ash (elt (_rx_dup . bv) 1) -1) s))
             ((and (class _rx_dup) (= (length (_rx_dup . bv)) 1)) ;; big1
              (write-long (elt (_rx_dup . bv) 0) s)
              (write-long (if (>= _rx_dup 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _rx_dup s)(write-long (if (>= _rx_dup 0) 0 #xffffffff) s)))
     ;; uint64 _rx_reorder
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _rx_reorder (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _rx_reorder) (= (length (_rx_reorder . bv)) 2)) ;; bignum
              (write-long (ash (elt (_rx_reorder . bv) 0) 0) s)
              (write-long (ash (elt (_rx_reorder . bv) 1) -1) s))
             ((and (class _rx_reorder) (= (length (_rx_reorder . bv)) 1)) ;; big1
              (write-long (elt (_rx_reorder . bv) 0) s)
              (write-long (if (>= _rx_reorder 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _rx_reorder s)(write-long (if (>= _rx_reorder 0) 0 #xffffffff) s)))
     ;; uint64 _tx_bytes
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _tx_bytes (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _tx_bytes) (= (length (_tx_bytes . bv)) 2)) ;; bignum
              (write-long (ash (elt (_tx_bytes . bv) 0) 0) s)
              (write-long (ash (elt (_tx_bytes . bv) 1) -1) s))
             ((and (class _tx_bytes) (= (length (_tx_bytes . bv)) 1)) ;; big1
              (write-long (elt (_tx_bytes . bv) 0) s)
              (write-long (if (>= _tx_bytes 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _tx_bytes s)(write-long (if (>= _tx_bytes 0) 0 #xffffffff) s)))
     ;; uint64 _rx_bytes
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _rx_bytes (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _rx_bytes) (= (length (_rx_bytes . bv)) 2)) ;; bignum
              (write-long (ash (elt (_rx_bytes . bv) 0) 0) s)
              (write-long (ash (elt (_rx_bytes . bv) 1) -1) s))
             ((and (class _rx_bytes) (= (length (_rx_bytes . bv)) 1)) ;; big1
              (write-long (elt (_rx_bytes . bv) 0) s)
              (write-long (if (>= _rx_bytes 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _rx_bytes s)(write-long (if (>= _rx_bytes 0) 0 #xffffffff) s)))
     ;; time _stamp
       (write-long (send _stamp :sec) s) (write-long (send _stamp :nsec) s)
     ;; uint8 _channel
       (write-byte _channel s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint32 _socket_id
     (setq _socket_id (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; string _label
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _label (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; float64 _tx_bps
     (setq _tx_bps (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _rx_bps
     (setq _rx_bps (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; uint64 _tx_frames_delta
     
#+(or :alpha :irix6 :x86_64)
      (setf _tx_frames_delta (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _tx_frames_delta (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; uint64 _rx_frames_delta
     
#+(or :alpha :irix6 :x86_64)
      (setf _rx_frames_delta (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _rx_frames_delta (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; uint64 _rx_missing_delta
     
#+(or :alpha :irix6 :x86_64)
      (setf _rx_missing_delta (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _rx_missing_delta (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; uint64 _rx_dup_delta
     
#+(or :alpha :irix6 :x86_64)
      (setf _rx_dup_delta (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _rx_dup_delta (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; uint64 _rx_reorder_delta
     
#+(or :alpha :irix6 :x86_64)
      (setf _rx_reorder_delta (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _rx_reorder_delta (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; float64 _pdr_rx
     (setq _pdr_rx (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; uint64 _tx_frames
     
#+(or :alpha :irix6 :x86_64)
      (setf _tx_frames (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _tx_frames (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; uint64 _rx_frames
     
#+(or :alpha :irix6 :x86_64)
      (setf _rx_frames (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _rx_frames (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; uint64 _rx_missing
     
#+(or :alpha :irix6 :x86_64)
      (setf _rx_missing (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _rx_missing (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; uint64 _rx_dup
     
#+(or :alpha :irix6 :x86_64)
      (setf _rx_dup (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _rx_dup (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; uint64 _rx_reorder
     
#+(or :alpha :irix6 :x86_64)
      (setf _rx_reorder (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _rx_reorder (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; uint64 _tx_bytes
     
#+(or :alpha :irix6 :x86_64)
      (setf _tx_bytes (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _tx_bytes (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; uint64 _rx_bytes
     
#+(or :alpha :irix6 :x86_64)
      (setf _rx_bytes (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _rx_bytes (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; time _stamp
     (send _stamp :sec (sys::peek buf ptr- :integer)) (incf ptr- 4)  (send _stamp :nsec (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint8 _channel
     (setq _channel (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(setf (get tcpip_msgs::LinkMetrics :md5sum-) "e2381cb1b000e644fdd262c08bec60e4")
(setf (get tcpip_msgs::LinkMetrics :datatype-) "tcpip_msgs/LinkMetrics")
(setf (get tcpip_msgs::LinkMetrics :definition-)
      "# --- 식별/라벨 ---
uint32   socket_id          # 드라이버 내부 map key (소켓 식별)
string   label              # 예: \"TCP#3/VIDEO0\", socket_t::label()

# --- window metrics (sample_and_reset_window() 결과) ---
float64  tx_bps
float64  rx_bps
uint64   tx_frames_delta
uint64   rx_frames_delta
uint64   rx_missing_delta
uint64   rx_dup_delta
uint64   rx_reorder_delta
float64  pdr_rx            # rx_frames_delta / (rx_frames_delta + rx_missing_delta)

# --- cumulative metrics (총계) ---
uint64   tx_frames
uint64   rx_frames
uint64   rx_missing
uint64   rx_dup
uint64   rx_reorder
uint64   tx_bytes
uint64   rx_bytes

# --- (선택) 타임스탬프/채널 ---
time     stamp              # 드라이버 publish 시각 (header 뜨겁게 안 쓸 때)
uint8    channel            # app_channel_t 값 그대로 (VIDEO0 등)

")



(provide :tcpip_msgs/LinkMetrics "e2381cb1b000e644fdd262c08bec60e4")


