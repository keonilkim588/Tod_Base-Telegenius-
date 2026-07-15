;; Auto-generated. Do not edit!


(when (boundp 'tod_yolo::BoundingBox)
  (if (not (find-package "TOD_YOLO"))
    (make-package "TOD_YOLO"))
  (shadow 'BoundingBox (find-package "TOD_YOLO")))
(unless (find-package "TOD_YOLO::BOUNDINGBOX")
  (make-package "TOD_YOLO::BOUNDINGBOX"))

(in-package "ROS")
;;//! \htmlinclude BoundingBox.msg.html


(defclass tod_yolo::BoundingBox
  :super ros::object
  :slots (_class_name _confidence _xmin _ymin _xmax _ymax _cx_norm _cy_norm _world_x _world_y _dist ))

(defmethod tod_yolo::BoundingBox
  (:init
   (&key
    ((:class_name __class_name) "")
    ((:confidence __confidence) 0.0)
    ((:xmin __xmin) 0)
    ((:ymin __ymin) 0)
    ((:xmax __xmax) 0)
    ((:ymax __ymax) 0)
    ((:cx_norm __cx_norm) 0.0)
    ((:cy_norm __cy_norm) 0.0)
    ((:world_x __world_x) 0.0)
    ((:world_y __world_y) 0.0)
    ((:dist __dist) 0.0)
    )
   (send-super :init)
   (setq _class_name (string __class_name))
   (setq _confidence (float __confidence))
   (setq _xmin (round __xmin))
   (setq _ymin (round __ymin))
   (setq _xmax (round __xmax))
   (setq _ymax (round __ymax))
   (setq _cx_norm (float __cx_norm))
   (setq _cy_norm (float __cy_norm))
   (setq _world_x (float __world_x))
   (setq _world_y (float __world_y))
   (setq _dist (float __dist))
   self)
  (:class_name
   (&optional __class_name)
   (if __class_name (setq _class_name __class_name)) _class_name)
  (:confidence
   (&optional __confidence)
   (if __confidence (setq _confidence __confidence)) _confidence)
  (:xmin
   (&optional __xmin)
   (if __xmin (setq _xmin __xmin)) _xmin)
  (:ymin
   (&optional __ymin)
   (if __ymin (setq _ymin __ymin)) _ymin)
  (:xmax
   (&optional __xmax)
   (if __xmax (setq _xmax __xmax)) _xmax)
  (:ymax
   (&optional __ymax)
   (if __ymax (setq _ymax __ymax)) _ymax)
  (:cx_norm
   (&optional __cx_norm)
   (if __cx_norm (setq _cx_norm __cx_norm)) _cx_norm)
  (:cy_norm
   (&optional __cy_norm)
   (if __cy_norm (setq _cy_norm __cy_norm)) _cy_norm)
  (:world_x
   (&optional __world_x)
   (if __world_x (setq _world_x __world_x)) _world_x)
  (:world_y
   (&optional __world_y)
   (if __world_y (setq _world_y __world_y)) _world_y)
  (:dist
   (&optional __dist)
   (if __dist (setq _dist __dist)) _dist)
  (:serialization-length
   ()
   (+
    ;; string _class_name
    4 (length _class_name)
    ;; float32 _confidence
    4
    ;; int32 _xmin
    4
    ;; int32 _ymin
    4
    ;; int32 _xmax
    4
    ;; int32 _ymax
    4
    ;; float32 _cx_norm
    4
    ;; float32 _cy_norm
    4
    ;; float32 _world_x
    4
    ;; float32 _world_y
    4
    ;; float32 _dist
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
     ;; int32 _xmin
       (write-long _xmin s)
     ;; int32 _ymin
       (write-long _ymin s)
     ;; int32 _xmax
       (write-long _xmax s)
     ;; int32 _ymax
       (write-long _ymax s)
     ;; float32 _cx_norm
       (sys::poke _cx_norm (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _cy_norm
       (sys::poke _cy_norm (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _world_x
       (sys::poke _world_x (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _world_y
       (sys::poke _world_y (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _dist
       (sys::poke _dist (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _class_name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _class_name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; float32 _confidence
     (setq _confidence (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; int32 _xmin
     (setq _xmin (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int32 _ymin
     (setq _ymin (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int32 _xmax
     (setq _xmax (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int32 _ymax
     (setq _ymax (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; float32 _cx_norm
     (setq _cx_norm (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _cy_norm
     (setq _cy_norm (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _world_x
     (setq _world_x (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _world_y
     (setq _world_y (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _dist
     (setq _dist (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get tod_yolo::BoundingBox :md5sum-) "a4946cf0e2af6d3d3e1f0cb42320e8cc")
(setf (get tod_yolo::BoundingBox :datatype-) "tod_yolo/BoundingBox")
(setf (get tod_yolo::BoundingBox :definition-)
      "string   class_name
float32  confidence
int32    xmin
int32    ymin
int32    xmax
int32    ymax
float32  cx_norm
float32  cy_norm
float32  world_x
float32  world_y
float32  dist

")



(provide :tod_yolo/BoundingBox "a4946cf0e2af6d3d3e1f0cb42320e8cc")


