// Auto-generated. Do not edit!

// (in-package tod_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class Status {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.mode_status = null;
      this.operator_header = null;
      this.operator_input_device = null;
      this.operator_broker_ip_address = null;
      this.operator_ip_address = null;
      this.operator_control_mode = null;
      this.operator_video_mode = null;
      this.tod_status = null;
      this.oper_lat = null;
      this.oper_long = null;
      this.max_velocity = null;
      this.vehicle_header = null;
      this.vehicle_ip_address = null;
      this.vehicle_emergency_stop_released = null;
      this.vehicle_lat_control_status = null;
      this.vehicle_lon_control_status = null;
    }
    else {
      if (initObj.hasOwnProperty('mode_status')) {
        this.mode_status = initObj.mode_status
      }
      else {
        this.mode_status = 0;
      }
      if (initObj.hasOwnProperty('operator_header')) {
        this.operator_header = initObj.operator_header
      }
      else {
        this.operator_header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('operator_input_device')) {
        this.operator_input_device = initObj.operator_input_device
      }
      else {
        this.operator_input_device = 0;
      }
      if (initObj.hasOwnProperty('operator_broker_ip_address')) {
        this.operator_broker_ip_address = initObj.operator_broker_ip_address
      }
      else {
        this.operator_broker_ip_address = '';
      }
      if (initObj.hasOwnProperty('operator_ip_address')) {
        this.operator_ip_address = initObj.operator_ip_address
      }
      else {
        this.operator_ip_address = '';
      }
      if (initObj.hasOwnProperty('operator_control_mode')) {
        this.operator_control_mode = initObj.operator_control_mode
      }
      else {
        this.operator_control_mode = 0;
      }
      if (initObj.hasOwnProperty('operator_video_mode')) {
        this.operator_video_mode = initObj.operator_video_mode
      }
      else {
        this.operator_video_mode = 0;
      }
      if (initObj.hasOwnProperty('tod_status')) {
        this.tod_status = initObj.tod_status
      }
      else {
        this.tod_status = 0;
      }
      if (initObj.hasOwnProperty('oper_lat')) {
        this.oper_lat = initObj.oper_lat
      }
      else {
        this.oper_lat = 0.0;
      }
      if (initObj.hasOwnProperty('oper_long')) {
        this.oper_long = initObj.oper_long
      }
      else {
        this.oper_long = 0.0;
      }
      if (initObj.hasOwnProperty('max_velocity')) {
        this.max_velocity = initObj.max_velocity
      }
      else {
        this.max_velocity = 0;
      }
      if (initObj.hasOwnProperty('vehicle_header')) {
        this.vehicle_header = initObj.vehicle_header
      }
      else {
        this.vehicle_header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('vehicle_ip_address')) {
        this.vehicle_ip_address = initObj.vehicle_ip_address
      }
      else {
        this.vehicle_ip_address = '';
      }
      if (initObj.hasOwnProperty('vehicle_emergency_stop_released')) {
        this.vehicle_emergency_stop_released = initObj.vehicle_emergency_stop_released
      }
      else {
        this.vehicle_emergency_stop_released = 0;
      }
      if (initObj.hasOwnProperty('vehicle_lat_control_status')) {
        this.vehicle_lat_control_status = initObj.vehicle_lat_control_status
      }
      else {
        this.vehicle_lat_control_status = 0;
      }
      if (initObj.hasOwnProperty('vehicle_lon_control_status')) {
        this.vehicle_lon_control_status = initObj.vehicle_lon_control_status
      }
      else {
        this.vehicle_lon_control_status = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type Status
    // Serialize message field [mode_status]
    bufferOffset = _serializer.uint8(obj.mode_status, buffer, bufferOffset);
    // Serialize message field [operator_header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.operator_header, buffer, bufferOffset);
    // Serialize message field [operator_input_device]
    bufferOffset = _serializer.int8(obj.operator_input_device, buffer, bufferOffset);
    // Serialize message field [operator_broker_ip_address]
    bufferOffset = _serializer.string(obj.operator_broker_ip_address, buffer, bufferOffset);
    // Serialize message field [operator_ip_address]
    bufferOffset = _serializer.string(obj.operator_ip_address, buffer, bufferOffset);
    // Serialize message field [operator_control_mode]
    bufferOffset = _serializer.uint8(obj.operator_control_mode, buffer, bufferOffset);
    // Serialize message field [operator_video_mode]
    bufferOffset = _serializer.uint8(obj.operator_video_mode, buffer, bufferOffset);
    // Serialize message field [tod_status]
    bufferOffset = _serializer.uint8(obj.tod_status, buffer, bufferOffset);
    // Serialize message field [oper_lat]
    bufferOffset = _serializer.float32(obj.oper_lat, buffer, bufferOffset);
    // Serialize message field [oper_long]
    bufferOffset = _serializer.float32(obj.oper_long, buffer, bufferOffset);
    // Serialize message field [max_velocity]
    bufferOffset = _serializer.uint8(obj.max_velocity, buffer, bufferOffset);
    // Serialize message field [vehicle_header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.vehicle_header, buffer, bufferOffset);
    // Serialize message field [vehicle_ip_address]
    bufferOffset = _serializer.string(obj.vehicle_ip_address, buffer, bufferOffset);
    // Serialize message field [vehicle_emergency_stop_released]
    bufferOffset = _serializer.uint8(obj.vehicle_emergency_stop_released, buffer, bufferOffset);
    // Serialize message field [vehicle_lat_control_status]
    bufferOffset = _serializer.uint8(obj.vehicle_lat_control_status, buffer, bufferOffset);
    // Serialize message field [vehicle_lon_control_status]
    bufferOffset = _serializer.uint8(obj.vehicle_lon_control_status, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type Status
    let len;
    let data = new Status(null);
    // Deserialize message field [mode_status]
    data.mode_status = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [operator_header]
    data.operator_header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [operator_input_device]
    data.operator_input_device = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [operator_broker_ip_address]
    data.operator_broker_ip_address = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [operator_ip_address]
    data.operator_ip_address = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [operator_control_mode]
    data.operator_control_mode = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [operator_video_mode]
    data.operator_video_mode = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [tod_status]
    data.tod_status = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [oper_lat]
    data.oper_lat = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [oper_long]
    data.oper_long = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [max_velocity]
    data.max_velocity = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [vehicle_header]
    data.vehicle_header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [vehicle_ip_address]
    data.vehicle_ip_address = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [vehicle_emergency_stop_released]
    data.vehicle_emergency_stop_released = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [vehicle_lat_control_status]
    data.vehicle_lat_control_status = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [vehicle_lon_control_status]
    data.vehicle_lon_control_status = _deserializer.uint8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.operator_header);
    length += _getByteLength(object.operator_broker_ip_address);
    length += _getByteLength(object.operator_ip_address);
    length += std_msgs.msg.Header.getMessageSize(object.vehicle_header);
    length += _getByteLength(object.vehicle_ip_address);
    return length + 29;
  }

  static datatype() {
    // Returns string type for a message object
    return 'tod_msgs/Status';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '8f62d7bcb8de415ae4245d54cecfea15';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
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
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new Status(null);
    if (msg.mode_status !== undefined) {
      resolved.mode_status = msg.mode_status;
    }
    else {
      resolved.mode_status = 0
    }

    if (msg.operator_header !== undefined) {
      resolved.operator_header = std_msgs.msg.Header.Resolve(msg.operator_header)
    }
    else {
      resolved.operator_header = new std_msgs.msg.Header()
    }

    if (msg.operator_input_device !== undefined) {
      resolved.operator_input_device = msg.operator_input_device;
    }
    else {
      resolved.operator_input_device = 0
    }

    if (msg.operator_broker_ip_address !== undefined) {
      resolved.operator_broker_ip_address = msg.operator_broker_ip_address;
    }
    else {
      resolved.operator_broker_ip_address = ''
    }

    if (msg.operator_ip_address !== undefined) {
      resolved.operator_ip_address = msg.operator_ip_address;
    }
    else {
      resolved.operator_ip_address = ''
    }

    if (msg.operator_control_mode !== undefined) {
      resolved.operator_control_mode = msg.operator_control_mode;
    }
    else {
      resolved.operator_control_mode = 0
    }

    if (msg.operator_video_mode !== undefined) {
      resolved.operator_video_mode = msg.operator_video_mode;
    }
    else {
      resolved.operator_video_mode = 0
    }

    if (msg.tod_status !== undefined) {
      resolved.tod_status = msg.tod_status;
    }
    else {
      resolved.tod_status = 0
    }

    if (msg.oper_lat !== undefined) {
      resolved.oper_lat = msg.oper_lat;
    }
    else {
      resolved.oper_lat = 0.0
    }

    if (msg.oper_long !== undefined) {
      resolved.oper_long = msg.oper_long;
    }
    else {
      resolved.oper_long = 0.0
    }

    if (msg.max_velocity !== undefined) {
      resolved.max_velocity = msg.max_velocity;
    }
    else {
      resolved.max_velocity = 0
    }

    if (msg.vehicle_header !== undefined) {
      resolved.vehicle_header = std_msgs.msg.Header.Resolve(msg.vehicle_header)
    }
    else {
      resolved.vehicle_header = new std_msgs.msg.Header()
    }

    if (msg.vehicle_ip_address !== undefined) {
      resolved.vehicle_ip_address = msg.vehicle_ip_address;
    }
    else {
      resolved.vehicle_ip_address = ''
    }

    if (msg.vehicle_emergency_stop_released !== undefined) {
      resolved.vehicle_emergency_stop_released = msg.vehicle_emergency_stop_released;
    }
    else {
      resolved.vehicle_emergency_stop_released = 0
    }

    if (msg.vehicle_lat_control_status !== undefined) {
      resolved.vehicle_lat_control_status = msg.vehicle_lat_control_status;
    }
    else {
      resolved.vehicle_lat_control_status = 0
    }

    if (msg.vehicle_lon_control_status !== undefined) {
      resolved.vehicle_lon_control_status = msg.vehicle_lon_control_status;
    }
    else {
      resolved.vehicle_lon_control_status = 0
    }

    return resolved;
    }
};

// Constants for message
Status.Constants = {
  CONTROL_MODE_DIRECT: 0,
  CONTROL_MODE_INDIRECT: 1,
  VIDEO_CONTROL_MODE_SINGLE: 0,
  VIDEO_CONTROL_MODE_MULTIPLE: 1,
  TOD_STATUS_IDLE: 0,
  TOD_STATUS_UPLINK_ONLY: 1,
  TOD_STATUS_TELEOPERATION: 2,
}

module.exports = Status;
