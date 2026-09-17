;; Auto-generated. Do not edit!


(when (boundp 'tod_yolo::DetectionGPS)
  (if (not (find-package "TOD_YOLO"))
    (make-package "TOD_YOLO"))
  (shadow 'DetectionGPS (find-package "TOD_YOLO")))
(unless (find-package "TOD_YOLO::DETECTIONGPS")
  (make-package "TOD_YOLO::DETECTIONGPS"))

(in-package "ROS")
;;//! \htmlinclude DetectionGPS.msg.html


(defclass tod_yolo::DetectionGPS
  :super ros::object
  :slots (_class_name _confidence _world_x _world_y _dist _latitude _longitude _heading_deg ))

(defmethod tod_yolo::DetectionGPS
  (:init
   (&key
    ((:class_name __class_name) "")
    ((:confidence __confidence) 0.0)
    ((:world_x __world_x) 0.0)
    ((:world_y __world_y) 0.0)
    ((:dist __dist) 0.0)
    ((:latitude __latitude) 0.0)
    ((:longitude __longitude) 0.0)
    ((:heading_deg __heading_deg) 0.0)
    )
   (send-super :init)
   (setq _class_name (string __class_name))
   (setq _confidence (float __confidence))
   (setq _world_x (float __world_x))
   (setq _world_y (float __world_y))
   (setq _dist (float __dist))
   (setq _latitude (float __latitude))
   (setq _longitude (float __longitude))
   (setq _heading_deg (float __heading_deg))
   self)
  (:class_name
   (&optional __class_name)
   (if __class_name (setq _class_name __class_name)) _class_name)
  (:confidence
   (&optional __confidence)
   (if __confidence (setq _confidence __confidence)) _confidence)
  (:world_x
   (&optional __world_x)
   (if __world_x (setq _world_x __world_x)) _world_x)
  (:world_y
   (&optional __world_y)
   (if __world_y (setq _world_y __world_y)) _world_y)
  (:dist
   (&optional __dist)
   (if __dist (setq _dist __dist)) _dist)
  (:latitude
   (&optional __latitude)
   (if __latitude (setq _latitude __latitude)) _latitude)
  (:longitude
   (&optional __longitude)
   (if __longitude (setq _longitude __longitude)) _longitude)
  (:heading_deg
   (&optional __heading_deg)
   (if __heading_deg (setq _heading_deg __heading_deg)) _heading_deg)
  (:serialization-length
   ()
   (+
    ;; string _class_name
    4 (length _class_name)
    ;; float32 _confidence
    4
    ;; float32 _world_x
    4
    ;; float32 _world_y
    4
    ;; float32 _dist
    4
    ;; float64 _latitude
    8
    ;; float64 _longitude
    8
    ;; float32 _heading_deg
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _class_name
       (write-long (length _class_name) s) (princ _class_name s)
     ;; float32 _confidence
       (sys::poke _confidence (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _world_x
       (sys::poke _world_x (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _world_y
       (sys::poke _world_y (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _dist
       (sys::poke _dist (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float64 _latitude
       (sys::poke _latitude (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _longitude
       (sys::poke _longitude (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float32 _heading_deg
       (sys::poke _heading_deg (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _class_name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _class_name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; float32 _confidence
     (setq _confidence (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _world_x
     (setq _world_x (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _world_y
     (setq _world_y (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _dist
     (setq _dist (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float64 _latitude
     (setq _latitude (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _longitude
     (setq _longitude (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float32 _heading_deg
     (setq _heading_deg (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get tod_yolo::DetectionGPS :md5sum-) "e3c5e109d40c769244df278e8854141a")
(setf (get tod_yolo::DetectionGPS :datatype-) "tod_yolo/DetectionGPS")
(setf (get tod_yolo::DetectionGPS :definition-)
      "string  class_name
float32 confidence
float32 world_x
float32 world_y
float32 dist
float64 latitude
float64 longitude
float32 heading_deg

")



(provide :tod_yolo/DetectionGPS "e3c5e109d40c769244df278e8854141a")


