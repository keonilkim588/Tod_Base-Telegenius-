;; Auto-generated. Do not edit!


(when (boundp 'nr_v2x_msgs::V2XConfig)
  (if (not (find-package "NR_V2X_MSGS"))
    (make-package "NR_V2X_MSGS"))
  (shadow 'V2XConfig (find-package "NR_V2X_MSGS")))
(unless (find-package "NR_V2X_MSGS::V2XCONFIG")
  (make-package "NR_V2X_MSGS::V2XCONFIG"))
(unless (find-package "NR_V2X_MSGS::V2XCONFIGREQUEST")
  (make-package "NR_V2X_MSGS::V2XCONFIGREQUEST"))
(unless (find-package "NR_V2X_MSGS::V2XCONFIGRESPONSE")
  (make-package "NR_V2X_MSGS::V2XCONFIGRESPONSE"))

(in-package "ROS")





(defclass nr_v2x_msgs::V2XConfigRequest
  :super ros::object
  :slots (_psid_ext _cast_mode _src_id _dst_id _eDeviceType _eTeleCommType _unDeviceId _eServiceId _eActionType _eRegionId _ePayloadType _eCommId _usDbVer _usHwVer _usSwVer ))

(defmethod nr_v2x_msgs::V2XConfigRequest
  (:init
   (&key
    ((:psid_ext __psid_ext) 0)
    ((:cast_mode __cast_mode) 0)
    ((:src_id __src_id) 0)
    ((:dst_id __dst_id) 0)
    ((:eDeviceType __eDeviceType) 0)
    ((:eTeleCommType __eTeleCommType) 0)
    ((:unDeviceId __unDeviceId) 0)
    ((:eServiceId __eServiceId) 0)
    ((:eActionType __eActionType) 0)
    ((:eRegionId __eRegionId) 0)
    ((:ePayloadType __ePayloadType) 0)
    ((:eCommId __eCommId) 0)
    ((:usDbVer __usDbVer) 0)
    ((:usHwVer __usHwVer) 0)
    ((:usSwVer __usSwVer) 0)
    )
   (send-super :init)
   (setq _psid_ext (round __psid_ext))
   (setq _cast_mode (round __cast_mode))
   (setq _src_id (round __src_id))
   (setq _dst_id (round __dst_id))
   (setq _eDeviceType (round __eDeviceType))
   (setq _eTeleCommType (round __eTeleCommType))
   (setq _unDeviceId (round __unDeviceId))
   (setq _eServiceId (round __eServiceId))
   (setq _eActionType (round __eActionType))
   (setq _eRegionId (round __eRegionId))
   (setq _ePayloadType (round __ePayloadType))
   (setq _eCommId (round __eCommId))
   (setq _usDbVer (round __usDbVer))
   (setq _usHwVer (round __usHwVer))
   (setq _usSwVer (round __usSwVer))
   self)
  (:psid_ext
   (&optional __psid_ext)
   (if __psid_ext (setq _psid_ext __psid_ext)) _psid_ext)
  (:cast_mode
   (&optional __cast_mode)
   (if __cast_mode (setq _cast_mode __cast_mode)) _cast_mode)
  (:src_id
   (&optional __src_id)
   (if __src_id (setq _src_id __src_id)) _src_id)
  (:dst_id
   (&optional __dst_id)
   (if __dst_id (setq _dst_id __dst_id)) _dst_id)
  (:eDeviceType
   (&optional __eDeviceType)
   (if __eDeviceType (setq _eDeviceType __eDeviceType)) _eDeviceType)
  (:eTeleCommType
   (&optional __eTeleCommType)
   (if __eTeleCommType (setq _eTeleCommType __eTeleCommType)) _eTeleCommType)
  (:unDeviceId
   (&optional __unDeviceId)
   (if __unDeviceId (setq _unDeviceId __unDeviceId)) _unDeviceId)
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
  (:serialization-length
   ()
   (+
    ;; uint32 _psid_ext
    4
    ;; uint8 _cast_mode
    1
    ;; uint32 _src_id
    4
    ;; uint32 _dst_id
    4
    ;; uint16 _eDeviceType
    2
    ;; uint16 _eTeleCommType
    2
    ;; uint32 _unDeviceId
    4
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
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint32 _psid_ext
       (write-long _psid_ext s)
     ;; uint8 _cast_mode
       (write-byte _cast_mode s)
     ;; uint32 _src_id
       (write-long _src_id s)
     ;; uint32 _dst_id
       (write-long _dst_id s)
     ;; uint16 _eDeviceType
       (write-word _eDeviceType s)
     ;; uint16 _eTeleCommType
       (write-word _eTeleCommType s)
     ;; uint32 _unDeviceId
       (write-long _unDeviceId s)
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
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint32 _psid_ext
     (setq _psid_ext (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint8 _cast_mode
     (setq _cast_mode (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint32 _src_id
     (setq _src_id (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _dst_id
     (setq _dst_id (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint16 _eDeviceType
     (setq _eDeviceType (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _eTeleCommType
     (setq _eTeleCommType (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint32 _unDeviceId
     (setq _unDeviceId (sys::peek buf ptr- :integer)) (incf ptr- 4)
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
   ;;
   self)
  )

(defclass nr_v2x_msgs::V2XConfigResponse
  :super ros::object
  :slots (_success _message ))

(defmethod nr_v2x_msgs::V2XConfigResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass nr_v2x_msgs::V2XConfig
  :super ros::object
  :slots ())

(setf (get nr_v2x_msgs::V2XConfig :md5sum-) "fcbe208c19e80412978385d98df18241")
(setf (get nr_v2x_msgs::V2XConfig :datatype-) "nr_v2x_msgs/V2XConfig")
(setf (get nr_v2x_msgs::V2XConfig :request) nr_v2x_msgs::V2XConfigRequest)
(setf (get nr_v2x_msgs::V2XConfig :response) nr_v2x_msgs::V2XConfigResponse)

(defmethod nr_v2x_msgs::V2XConfigRequest
  (:response () (instance nr_v2x_msgs::V2XConfigResponse :init)))

(setf (get nr_v2x_msgs::V2XConfigRequest :md5sum-) "fcbe208c19e80412978385d98df18241")
(setf (get nr_v2x_msgs::V2XConfigRequest :datatype-) "nr_v2x_msgs/V2XConfigRequest")
(setf (get nr_v2x_msgs::V2XConfigRequest :definition-)
      "uint32 psid_ext
uint8 cast_mode
uint32 src_id
uint32 dst_id

uint16 eDeviceType
uint16 eTeleCommType
uint32 unDeviceId
uint16 eServiceId
uint16 eActionType
uint16 eRegionId
uint16 ePayloadType
uint16 eCommId
uint16 usDbVer
uint16 usHwVer
uint16 usSwVer

---

bool success
string message
")

(setf (get nr_v2x_msgs::V2XConfigResponse :md5sum-) "fcbe208c19e80412978385d98df18241")
(setf (get nr_v2x_msgs::V2XConfigResponse :datatype-) "nr_v2x_msgs/V2XConfigResponse")
(setf (get nr_v2x_msgs::V2XConfigResponse :definition-)
      "uint32 psid_ext
uint8 cast_mode
uint32 src_id
uint32 dst_id

uint16 eDeviceType
uint16 eTeleCommType
uint32 unDeviceId
uint16 eServiceId
uint16 eActionType
uint16 eRegionId
uint16 ePayloadType
uint16 eCommId
uint16 usDbVer
uint16 usHwVer
uint16 usSwVer

---

bool success
string message
")



(provide :nr_v2x_msgs/V2XConfig "fcbe208c19e80412978385d98df18241")


