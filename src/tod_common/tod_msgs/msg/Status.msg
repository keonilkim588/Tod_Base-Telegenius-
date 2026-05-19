uint8 CONTROL_MODE_DIRECT = 0
uint8 CONTROL_MODE_INDIRECT = 1

uint8 VIDEO_CONTROL_MODE_SINGLE = 0
uint8 VIDEO_CONTROL_MODE_MULTIPLE = 1

uint8 TOD_STATUS_IDLE = 0
uint8 TOD_STATUS_UPLINK_ONLY = 1
uint8 TOD_STATUS_TELEOPERATION = 2

uint8 mode_status
std_msgs/Header operator_header

int8 operator_input_device                 # Details at include/tod_msgs/inputDevice.h

string operator_broker_ip_address
string operator_ip_address

uint8 operator_control_mode
uint8 operator_video_mode

uint8 tod_status

float32 oper_lat
float32 oper_long

uint8 max_velocity

std_msgs/Header vehicle_header

string vehicle_ip_address

uint8 vehicle_emergency_stop_released
uint8 vehicle_lat_control_status      
uint8 vehicle_lon_control_status