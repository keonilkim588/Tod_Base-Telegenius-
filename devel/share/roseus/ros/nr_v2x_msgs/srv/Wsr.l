;; Auto-generated. Do not edit!


(when (boundp 'nr_v2x_msgs::Wsr)
  (if (not (find-package "NR_V2X_MSGS"))
    (make-package "NR_V2X_MSGS"))
  (shadow 'Wsr (find-package "NR_V2X_MSGS")))
(unless (find-package "NR_V2X_MSGS::WSR")
  (make-package "NR_V2X_MSGS::WSR"))
(unless (find-package "NR_V2X_MSGS::WSRREQUEST")
  (make-package "NR_V2X_MSGS::WSRREQUEST"))
(unless (find-package "NR_V2X_MSGS::WSRRESPONSE")
  (make-package "NR_V2X_MSGS::WSRRESPONSE"))

(in-package "ROS")





(defclass nr_v2x_msgs::WsrRequest
  :super ros::object
  :slots (_action _request_psid ))

(defmethod nr_v2x_msgs::WsrRequest
  (:init
   (&key
    ((:action __action) 0)
    ((:request_psid __request_psid) 0)
    )
   (send-super :init)
   (setq _action (round __action))
   (setq _request_psid (round __request_psid))
   self)
  (:action
   (&optional __action)
   (if __action (setq _action __action)) _action)
  (:request_psid
   (&optional __request_psid)
   (if __request_psid (setq _request_psid __request_psid)) _request_psid)
  (:serialization-length
   ()
   (+
    ;; uint8 _action
    1
    ;; uint32 _request_psid
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _action
       (write-byte _action s)
     ;; uint32 _request_psid
       (write-long _request_psid s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _action
     (setq _action (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint32 _request_psid
     (setq _request_psid (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(defclass nr_v2x_msgs::WsrResponse
  :super ros::object
  :slots (_success _message _action_result _response_psid ))

(defmethod nr_v2x_msgs::WsrResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    ((:action_result __action_result) 0)
    ((:response_psid __response_psid) 0)
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   (setq _action_result (round __action_result))
   (setq _response_psid (round __response_psid))
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:action_result
   (&optional __action_result)
   (if __action_result (setq _action_result __action_result)) _action_result)
  (:response_psid
   (&optional __response_psid)
   (if __response_psid (setq _response_psid __response_psid)) _response_psid)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ;; uint8 _action_result
    1
    ;; uint32 _response_psid
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; uint8 _action_result
       (write-byte _action_result s)
     ;; uint32 _response_psid
       (write-long _response_psid s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; uint8 _action_result
     (setq _action_result (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint32 _response_psid
     (setq _response_psid (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(defclass nr_v2x_msgs::Wsr
  :super ros::object
  :slots ())

(setf (get nr_v2x_msgs::Wsr :md5sum-) "b29bc7cf9f8ad2041a31785475e21fd8")
(setf (get nr_v2x_msgs::Wsr :datatype-) "nr_v2x_msgs/Wsr")
(setf (get nr_v2x_msgs::Wsr :request) nr_v2x_msgs::WsrRequest)
(setf (get nr_v2x_msgs::Wsr :response) nr_v2x_msgs::WsrResponse)

(defmethod nr_v2x_msgs::WsrRequest
  (:response () (instance nr_v2x_msgs::WsrResponse :init)))

(setf (get nr_v2x_msgs::WsrRequest :md5sum-) "b29bc7cf9f8ad2041a31785475e21fd8")
(setf (get nr_v2x_msgs::WsrRequest :datatype-) "nr_v2x_msgs/WsrRequest")
(setf (get nr_v2x_msgs::WsrRequest :definition-)
      "# WSM Service Request and Response
uint8 action                    # 0:add PSID, 1:delete PSID, 2: delete all
uint32 request_psid

---
bool success
string message
uint8 action_result             # 0: WSR failure, 1: added, 2:already added, 3: deleted, 4:not exist, 5: all deleted
uint32 response_psid
")

(setf (get nr_v2x_msgs::WsrResponse :md5sum-) "b29bc7cf9f8ad2041a31785475e21fd8")
(setf (get nr_v2x_msgs::WsrResponse :datatype-) "nr_v2x_msgs/WsrResponse")
(setf (get nr_v2x_msgs::WsrResponse :definition-)
      "# WSM Service Request and Response
uint8 action                    # 0:add PSID, 1:delete PSID, 2: delete all
uint32 request_psid

---
bool success
string message
uint8 action_result             # 0: WSR failure, 1: added, 2:already added, 3: deleted, 4:not exist, 5: all deleted
uint32 response_psid
")



(provide :nr_v2x_msgs/Wsr "b29bc7cf9f8ad2041a31785475e21fd8")


