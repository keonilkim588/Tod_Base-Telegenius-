;; Auto-generated. Do not edit!


(when (boundp 'tod_msgs::ProbeVehicleData)
  (if (not (find-package "TOD_MSGS"))
    (make-package "TOD_MSGS"))
  (shadow 'ProbeVehicleData (find-package "TOD_MSGS")))
(unless (find-package "TOD_MSGS::PROBEVEHICLEDATA")
  (make-package "TOD_MSGS::PROBEVEHICLEDATA"))

(in-package "ROS")
;;//! \htmlinclude ProbeVehicleData.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass tod_msgs::ProbeVehicleData
  :super ros::object
  :slots (_header _vehicle_name _vehicle_id _vehicle_type _longitude _latitude _altitude _heading _steering_wheel _acceleration _velocity _gear_status _vehicle_mile _vehicle_mode_status _gnss_status _camera_status ))

(defmethod tod_msgs::ProbeVehicleData
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:vehicle_name __vehicle_name) "")
    ((:vehicle_id __vehicle_id) "")
    ((:vehicle_type __vehicle_type) 0)
    ((:longitude __longitude) 0.0)
    ((:latitude __latitude) 0.0)
    ((:altitude __altitude) 0.0)
    ((:heading __heading) 0.0)
    ((:steering_wheel __steering_wheel) 0.0)
    ((:acceleration __acceleration) 0.0)
    ((:velocity __velocity) 0)
    ((:gear_status __gear_status) 0)
    ((:vehicle_mile __vehicle_mile) 0)
    ((:vehicle_mode_status __vehicle_mode_status) 0)
    ((:gnss_status __gnss_status) 0)
    ((:camera_status __camera_status) (make-array 0 :initial-element 0 :element-type :char))
    )
   (send-super :init)
   (setq _header __header)
   (setq _vehicle_name (string __vehicle_name))
   (setq _vehicle_id (string __vehicle_id))
   (setq _vehicle_type (round __vehicle_type))
   (setq _longitude (float __longitude))
   (setq _latitude (float __latitude))
   (setq _altitude (float __altitude))
   (setq _heading (float __heading))
   (setq _steering_wheel (float __steering_wheel))
   (setq _acceleration (float __acceleration))
   (setq _velocity (round __velocity))
   (setq _gear_status (round __gear_status))
   (setq _vehicle_mile (round __vehicle_mile))
   (setq _vehicle_mode_status (round __vehicle_mode_status))
   (setq _gnss_status (round __gnss_status))
   (setq _camera_status __camera_status)
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:vehicle_name
   (&optional __vehicle_name)
   (if __vehicle_name (setq _vehicle_name __vehicle_name)) _vehicle_name)
  (:vehicle_id
   (&optional __vehicle_id)
   (if __vehicle_id (setq _vehicle_id __vehicle_id)) _vehicle_id)
  (:vehicle_type
   (&optional __vehicle_type)
   (if __vehicle_type (setq _vehicle_type __vehicle_type)) _vehicle_type)
  (:longitude
   (&optional __longitude)
   (if __longitude (setq _longitude __longitude)) _longitude)
  (:latitude
   (&optional __latitude)
   (if __latitude (setq _latitude __latitude)) _latitude)
  (:altitude
   (&optional __altitude)
   (if __altitude (setq _altitude __altitude)) _altitude)
  (:heading
   (&optional __heading)
   (if __heading (setq _heading __heading)) _heading)
  (:steering_wheel
   (&optional __steering_wheel)
   (if __steering_wheel (setq _steering_wheel __steering_wheel)) _steering_wheel)
  (:acceleration
   (&optional __acceleration)
   (if __acceleration (setq _acceleration __acceleration)) _acceleration)
  (:velocity
   (&optional __velocity)
   (if __velocity (setq _velocity __velocity)) _velocity)
  (:gear_status
   (&optional __gear_status)
   (if __gear_status (setq _gear_status __gear_status)) _gear_status)
  (:vehicle_mile
   (&optional __vehicle_mile)
   (if __vehicle_mile (setq _vehicle_mile __vehicle_mile)) _vehicle_mile)
  (:vehicle_mode_status
   (&optional __vehicle_mode_status)
   (if __vehicle_mode_status (setq _vehicle_mode_status __vehicle_mode_status)) _vehicle_mode_status)
  (:gnss_status
   (&optional __gnss_status)
   (if __gnss_status (setq _gnss_status __gnss_status)) _gnss_status)
  (:camera_status
   (&optional __camera_status)
   (if __camera_status (setq _camera_status __camera_status)) _camera_status)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; string _vehicle_name
    4 (length _vehicle_name)
    ;; string _vehicle_id
    4 (length _vehicle_id)
    ;; uint16 _vehicle_type
    2
    ;; float64 _longitude
    8
    ;; float64 _latitude
    8
    ;; float32 _altitude
    4
    ;; float32 _heading
    4
    ;; float32 _steering_wheel
    4
    ;; float32 _acceleration
    4
    ;; uint8 _velocity
    1
    ;; uint8 _gear_status
    1
    ;; uint16 _vehicle_mile
    2
    ;; uint8 _vehicle_mode_status
    1
    ;; uint8 _gnss_status
    1
    ;; uint8[] _camera_status
    (* 1    (length _camera_status)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; string _vehicle_name
       (write-long (length _vehicle_name) s) (princ _vehicle_name s)
     ;; string _vehicle_id
       (write-long (length _vehicle_id) s) (princ _vehicle_id s)
     ;; uint16 _vehicle_type
       (write-word _vehicle_type s)
     ;; float64 _longitude
       (sys::poke _longitude (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _latitude
       (sys::poke _latitude (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float32 _altitude
       (sys::poke _altitude (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _heading
       (sys::poke _heading (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _steering_wheel
       (sys::poke _steering_wheel (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _acceleration
       (sys::poke _acceleration (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; uint8 _velocity
       (write-byte _velocity s)
     ;; uint8 _gear_status
       (write-byte _gear_status s)
     ;; uint16 _vehicle_mile
       (write-word _vehicle_mile s)
     ;; uint8 _vehicle_mode_status
       (write-byte _vehicle_mode_status s)
     ;; uint8 _gnss_status
       (write-byte _gnss_status s)
     ;; uint8[] _camera_status
     (write-long (length _camera_status) s)
     (princ _camera_status s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; string _vehicle_name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _vehicle_name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _vehicle_id
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _vehicle_id (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; uint16 _vehicle_type
     (setq _vehicle_type (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; float64 _longitude
     (setq _longitude (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _latitude
     (setq _latitude (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float32 _altitude
     (setq _altitude (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _heading
     (setq _heading (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _steering_wheel
     (setq _steering_wheel (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _acceleration
     (setq _acceleration (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; uint8 _velocity
     (setq _velocity (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _gear_status
     (setq _gear_status (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint16 _vehicle_mile
     (setq _vehicle_mile (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint8 _vehicle_mode_status
     (setq _vehicle_mode_status (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _gnss_status
     (setq _gnss_status (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8[] _camera_status
   (let ((n (sys::peek buf ptr- :integer))) (incf ptr- 4)
     (setq _camera_status (make-array n :element-type :char))
     (replace _camera_status buf :start2 ptr-) (incf ptr- n))
   ;;
   self)
  )

(setf (get tod_msgs::ProbeVehicleData :md5sum-) "71a35d1fe778723aa6de7ac75e54c2aa")
(setf (get tod_msgs::ProbeVehicleData :datatype-) "tod_msgs/ProbeVehicleData")
(setf (get tod_msgs::ProbeVehicleData :definition-)
      "std_msgs/Header header

# #probe ID
string vehicle_name
string vehicle_id

#vehicle type
uint16 vehicle_type

#vehicle status
float64 longitude
float64 latitude
float32 altitude
float32 heading

float32 steering_wheel
float32 acceleration
uint8 velocity

uint8 gear_status

uint16 vehicle_mile

uint8 vehicle_mode_status
# uint8 acc_status
# uint8 steer_status

#sensor status
uint8 gnss_status
uint8[] camera_status
# uint8[] lidar_status
# uint8[] radar_status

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

")



(provide :tod_msgs/ProbeVehicleData "71a35d1fe778723aa6de7ac75e54c2aa")


