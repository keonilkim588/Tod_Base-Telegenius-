;; Auto-generated. Do not edit!


(when (boundp 'tod_yolo::DetectionsGPS)
  (if (not (find-package "TOD_YOLO"))
    (make-package "TOD_YOLO"))
  (shadow 'DetectionsGPS (find-package "TOD_YOLO")))
(unless (find-package "TOD_YOLO::DETECTIONSGPS")
  (make-package "TOD_YOLO::DETECTIONSGPS"))

(in-package "ROS")
;;//! \htmlinclude DetectionsGPS.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass tod_yolo::DetectionsGPS
  :super ros::object
  :slots (_header _vehicle_latitude _vehicle_longitude _vehicle_heading _objects ))

(defmethod tod_yolo::DetectionsGPS
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:vehicle_latitude __vehicle_latitude) 0.0)
    ((:vehicle_longitude __vehicle_longitude) 0.0)
    ((:vehicle_heading __vehicle_heading) 0.0)
    ((:objects __objects) ())
    )
   (send-super :init)
   (setq _header __header)
   (setq _vehicle_latitude (float __vehicle_latitude))
   (setq _vehicle_longitude (float __vehicle_longitude))
   (setq _vehicle_heading (float __vehicle_heading))
   (setq _objects __objects)
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:vehicle_latitude
   (&optional __vehicle_latitude)
   (if __vehicle_latitude (setq _vehicle_latitude __vehicle_latitude)) _vehicle_latitude)
  (:vehicle_longitude
   (&optional __vehicle_longitude)
   (if __vehicle_longitude (setq _vehicle_longitude __vehicle_longitude)) _vehicle_longitude)
  (:vehicle_heading
   (&optional __vehicle_heading)
   (if __vehicle_heading (setq _vehicle_heading __vehicle_heading)) _vehicle_heading)
  (:objects
   (&rest __objects)
   (if (keywordp (car __objects))
       (send* _objects __objects)
     (progn
       (if __objects (setq _objects (car __objects)))
       _objects)))
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; float64 _vehicle_latitude
    8
    ;; float64 _vehicle_longitude
    8
    ;; float32 _vehicle_heading
    4
    ;; tod_yolo/DetectionGPS[] _objects
    (apply #'+ (send-all _objects :serialization-length)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; float64 _vehicle_latitude
       (sys::poke _vehicle_latitude (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _vehicle_longitude
       (sys::poke _vehicle_longitude (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float32 _vehicle_heading
       (sys::poke _vehicle_heading (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; tod_yolo/DetectionGPS[] _objects
     (write-long (length _objects) s)
     (dolist (elem _objects)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; float64 _vehicle_latitude
     (setq _vehicle_latitude (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _vehicle_longitude
     (setq _vehicle_longitude (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float32 _vehicle_heading
     (setq _vehicle_heading (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; tod_yolo/DetectionGPS[] _objects
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _objects (let (r) (dotimes (i n) (push (instance tod_yolo::DetectionGPS :init) r)) r))
     (dolist (elem- _objects)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;;
   self)
  )

(setf (get tod_yolo::DetectionsGPS :md5sum-) "0ecd399a79509eab8a7cc46644d0b8ae")
(setf (get tod_yolo::DetectionsGPS :datatype-) "tod_yolo/DetectionsGPS")
(setf (get tod_yolo::DetectionsGPS :definition-)
      "std_msgs/Header         header
float64                 vehicle_latitude
float64                 vehicle_longitude
float32                 vehicle_heading
tod_yolo/DetectionGPS[] objects

================================================================================
MSG: std_msgs/Header
# Standard metadata for higher-level stamped data types.
# This is generally used to communicate timestamped data 
# in a particular coordinate frame.
# 
# sequence ID: consecutively increasing ID 
uint32 seq
#Two-integer timestamp that is expressed as:
# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')
# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')
# time-handling sugar is provided by the client library
time stamp
#Frame this data is associated with
string frame_id

================================================================================
MSG: tod_yolo/DetectionGPS
string  class_name
float32 confidence
float32 world_x
float32 world_y
float32 dist
float64 latitude
float64 longitude
float32 heading_deg

")



(provide :tod_yolo/DetectionsGPS "0ecd399a79509eab8a7cc46644d0b8ae")


