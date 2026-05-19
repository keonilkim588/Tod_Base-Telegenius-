;; Auto-generated. Do not edit!


(when (boundp 'nr_v2x_msgs::V2XDataBase)
  (if (not (find-package "NR_V2X_MSGS"))
    (make-package "NR_V2X_MSGS"))
  (shadow 'V2XDataBase (find-package "NR_V2X_MSGS")))
(unless (find-package "NR_V2X_MSGS::V2XDATABASE")
  (make-package "NR_V2X_MSGS::V2XDATABASE"))

(in-package "ROS")
;;//! \htmlinclude V2XDataBase.msg.html


(defclass nr_v2x_msgs::V2XDataBase
  :super ros::object
  :slots (_eDeviceType _eTeleCommType _unDeviceId _ulTimeStamp _eServiceId _eActionType _eRegionId _ePayloadType _eCommId _usDbVer _usHwVer _usSwVer _ulPayloadLength ))

(defmethod nr_v2x_msgs::V2XDataBase
  (:init
   (&key
    ((:eDeviceType __eDeviceType) 0)
    ((:eTeleCommType __eTeleCommType) 0)
    ((:unDeviceId __unDeviceId) 0)
    ((:ulTimeStamp __ulTimeStamp) 0)
    ((:eServiceId __eServiceId) 0)
    ((:eActionType __eActionType) 0)
    ((:eRegionId __eRegionId) 0)
    ((:ePayloadType __ePayloadType) 0)
    ((:eCommId __eCommId) 0)
    ((:usDbVer __usDbVer) 0)
    ((:usHwVer __usHwVer) 0)
    ((:usSwVer __usSwVer) 0)
    ((:ulPayloadLength __ulPayloadLength) 0)
    )
   (send-super :init)
   (setq _eDeviceType (round __eDeviceType))
   (setq _eTeleCommType (round __eTeleCommType))
   (setq _unDeviceId (round __unDeviceId))
   (setq _ulTimeStamp (round __ulTimeStamp))
   (setq _eServiceId (round __eServiceId))
   (setq _eActionType (round __eActionType))
   (setq _eRegionId (round __eRegionId))
   (setq _ePayloadType (round __ePayloadType))
   (setq _eCommId (round __eCommId))
   (setq _usDbVer (round __usDbVer))
   (setq _usHwVer (round __usHwVer))
   (setq _usSwVer (round __usSwVer))
   (setq _ulPayloadLength (round __ulPayloadLength))
   self)
  (:eDeviceType
   (&optional __eDeviceType)
   (if __eDeviceType (setq _eDeviceType __eDeviceType)) _eDeviceType)
  (:eTeleCommType
   (&optional __eTeleCommType)
   (if __eTeleCommType (setq _eTeleCommType __eTeleCommType)) _eTeleCommType)
  (:unDeviceId
   (&optional __unDeviceId)
   (if __unDeviceId (setq _unDeviceId __unDeviceId)) _unDeviceId)
  (:ulTimeStamp
   (&optional __ulTimeStamp)
   (if __ulTimeStamp (setq _ulTimeStamp __ulTimeStamp)) _ulTimeStamp)
  (:eServiceId
   (&optional __eServiceId)
   (if __eServiceId (setq _eServiceId __eServiceId)) _eServiceId)
  (:eActionType
   (&optional __eActionType)
   (if __eActionType (setq _eActionType __eActionType)) _eActionType)
  (:eRegionId
   (&optional __eRegionId)
   (if __eRegionId (setq _eRegionId __eRegionId)) _eRegionId)
  (:ePayloadType
   (&optional __ePayloadType)
   (if __ePayloadType (setq _ePayloadType __ePayloadType)) _ePayloadType)
  (:eCommId
   (&optional __eCommId)
   (if __eCommId (setq _eCommId __eCommId)) _eCommId)
  (:usDbVer
   (&optional __usDbVer)
   (if __usDbVer (setq _usDbVer __usDbVer)) _usDbVer)
  (:usHwVer
   (&optional __usHwVer)
   (if __usHwVer (setq _usHwVer __usHwVer)) _usHwVer)
  (:usSwVer
   (&optional __usSwVer)
   (if __usSwVer (setq _usSwVer __usSwVer)) _usSwVer)
  (:ulPayloadLength
   (&optional __ulPayloadLength)
   (if __ulPayloadLength (setq _ulPayloadLength __ulPayloadLength)) _ulPayloadLength)
  (:serialization-length
   ()
   (+
    ;; uint16 _eDeviceType
    2
    ;; uint16 _eTeleCommType
    2
    ;; uint32 _unDeviceId
    4
    ;; uint64 _ulTimeStamp
    8
    ;; uint16 _eServiceId
    2
    ;; uint16 _eActionType
    2
    ;; uint16 _eRegionId
    2
    ;; uint16 _ePayloadType
    2
    ;; uint16 _eCommId
    2
    ;; uint16 _usDbVer
    2
    ;; uint16 _usHwVer
    2
    ;; uint16 _usSwVer
    2
    ;; uint32 _ulPayloadLength
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint16 _eDeviceType
       (write-word _eDeviceType s)
     ;; uint16 _eTeleCommType
       (write-word _eTeleCommType s)
     ;; uint32 _unDeviceId
       (write-long _unDeviceId s)
     ;; uint64 _ulTimeStamp
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _ulTimeStamp (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _ulTimeStamp) (= (length (_ulTimeStamp . bv)) 2)) ;; bignum
              (write-long (ash (elt (_ulTimeStamp . bv) 0) 0) s)
              (write-long (ash (elt (_ulTimeStamp . bv) 1) -1) s))
             ((and (class _ulTimeStamp) (= (length (_ulTimeStamp . bv)) 1)) ;; big1
              (write-long (elt (_ulTimeStamp . bv) 0) s)
              (write-long (if (>= _ulTimeStamp 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _ulTimeStamp s)(write-long (if (>= _ulTimeStamp 0) 0 #xffffffff) s)))
     ;; uint16 _eServiceId
       (write-word _eServiceId s)
     ;; uint16 _eActionType
       (write-word _eActionType s)
     ;; uint16 _eRegionId
       (write-word _eRegionId s)
     ;; uint16 _ePayloadType
       (write-word _ePayloadType s)
     ;; uint16 _eCommId
       (write-word _eCommId s)
     ;; uint16 _usDbVer
       (write-word _usDbVer s)
     ;; uint16 _usHwVer
       (write-word _usHwVer s)
     ;; uint16 _usSwVer
       (write-word _usSwVer s)
     ;; uint32 _ulPayloadLength
       (write-long _ulPayloadLength s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint16 _eDeviceType
     (setq _eDeviceType (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _eTeleCommType
     (setq _eTeleCommType (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint32 _unDeviceId
     (setq _unDeviceId (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint64 _ulTimeStamp
     
#+(or :alpha :irix6 :x86_64)
      (setf _ulTimeStamp (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _ulTimeStamp (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; uint16 _eServiceId
     (setq _eServiceId (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _eActionType
     (setq _eActionType (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _eRegionId
     (setq _eRegionId (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _ePayloadType
     (setq _ePayloadType (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _eCommId
     (setq _eCommId (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _usDbVer
     (setq _usDbVer (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _usHwVer
     (setq _usHwVer (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _usSwVer
     (setq _usSwVer (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint32 _ulPayloadLength
     (setq _ulPayloadLength (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get nr_v2x_msgs::V2XDataBase :md5sum-) "90bbf0a3e9e3507898fdae51f90ccd58")
(setf (get nr_v2x_msgs::V2XDataBase :datatype-) "nr_v2x_msgs/V2XDataBase")
(setf (get nr_v2x_msgs::V2XDataBase :definition-)
      "uint16 eDeviceType
uint16 eTeleCommType
uint32 unDeviceId
uint64 ulTimeStamp
uint16 eServiceId
uint16 eActionType
uint16 eRegionId
uint16 ePayloadType
uint16 eCommId
uint16 usDbVer
uint16 usHwVer
uint16 usSwVer
uint32 ulPayloadLength
# uint16 ulPayloadCrc16
")



(provide :nr_v2x_msgs/V2XDataBase "90bbf0a3e9e3507898fdae51f90ccd58")


