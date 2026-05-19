;; Auto-generated. Do not edit!


(when (boundp 'tod_msgs::Weather)
  (if (not (find-package "TOD_MSGS"))
    (make-package "TOD_MSGS"))
  (shadow 'Weather (find-package "TOD_MSGS")))
(unless (find-package "TOD_MSGS::WEATHER")
  (make-package "TOD_MSGS::WEATHER"))

(in-package "ROS")
;;//! \htmlinclude Weather.msg.html


(defclass tod_msgs::Weather
  :super ros::object
  :slots (_obs_time _temp_c _sky _pty _text ))

(defmethod tod_msgs::Weather
  (:init
   (&key
    ((:obs_time __obs_time) "")
    ((:temp_c __temp_c) 0.0)
    ((:sky __sky) 0)
    ((:pty __pty) 0)
    ((:text __text) "")
    )
   (send-super :init)
   (setq _obs_time (string __obs_time))
   (setq _temp_c (float __temp_c))
   (setq _sky (round __sky))
   (setq _pty (round __pty))
   (setq _text (string __text))
   self)
  (:obs_time
   (&optional __obs_time)
   (if __obs_time (setq _obs_time __obs_time)) _obs_time)
  (:temp_c
   (&optional __temp_c)
   (if __temp_c (setq _temp_c __temp_c)) _temp_c)
  (:sky
   (&optional __sky)
   (if __sky (setq _sky __sky)) _sky)
  (:pty
   (&optional __pty)
   (if __pty (setq _pty __pty)) _pty)
  (:text
   (&optional __text)
   (if __text (setq _text __text)) _text)
  (:serialization-length
   ()
   (+
    ;; string _obs_time
    4 (length _obs_time)
    ;; float32 _temp_c
    4
    ;; uint8 _sky
    1
    ;; uint8 _pty
    1
    ;; string _text
    4 (length _text)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _obs_time
       (write-long (length _obs_time) s) (princ _obs_time s)
     ;; float32 _temp_c
       (sys::poke _temp_c (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; uint8 _sky
       (write-byte _sky s)
     ;; uint8 _pty
       (write-byte _pty s)
     ;; string _text
       (write-long (length _text) s) (princ _text s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _obs_time
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _obs_time (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; float32 _temp_c
     (setq _temp_c (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; uint8 _sky
     (setq _sky (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _pty
     (setq _pty (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; string _text
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _text (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get tod_msgs::Weather :md5sum-) "27e1e6ce4c7a9100644cfe7be28d4100")
(setf (get tod_msgs::Weather :datatype-) "tod_msgs/Weather")
(setf (get tod_msgs::Weather :definition-)
      "string obs_time
float32 temp_c
uint8 sky              # 1:맑음 2:구름조금 3:구름많음 4:흐림
uint8 pty              # 0:없음 1:비 2:비/눈 3:눈 4:소나기 ...
string text            # \"흐림 22°\" 같이 표시용
")



(provide :tod_msgs/Weather "27e1e6ce4c7a9100644cfe7be28d4100")


