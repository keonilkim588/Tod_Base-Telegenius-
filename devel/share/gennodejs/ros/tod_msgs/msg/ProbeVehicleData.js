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

class ProbeVehicleData {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.vehicle_name = null;
      this.vehicle_id = null;
      this.vehicle_type = null;
      this.longitude = null;
      this.latitude = null;
      this.altitude = null;
      this.heading = null;
      this.steering_wheel = null;
      this.acceleration = null;
      this.velocity = null;
      this.gear_status = null;
      this.vehicle_mile = null;
      this.vehicle_mode_status = null;
      this.gnss_status = null;
      this.camera_status = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('vehicle_name')) {
        this.vehicle_name = initObj.vehicle_name
      }
      else {
        this.vehicle_name = '';
      }
      if (initObj.hasOwnProperty('vehicle_id')) {
        this.vehicle_id = initObj.vehicle_id
      }
      else {
        this.vehicle_id = '';
      }
      if (initObj.hasOwnProperty('vehicle_type')) {
        this.vehicle_type = initObj.vehicle_type
      }
      else {
        this.vehicle_type = 0;
      }
      if (initObj.hasOwnProperty('longitude')) {
        this.longitude = initObj.longitude
      }
      else {
        this.longitude = 0.0;
      }
      if (initObj.hasOwnProperty('latitude')) {
        this.latitude = initObj.latitude
      }
      else {
        this.latitude = 0.0;
      }
      if (initObj.hasOwnProperty('altitude')) {
        this.altitude = initObj.altitude
      }
      else {
        this.altitude = 0.0;
      }
      if (initObj.hasOwnProperty('heading')) {
        this.heading = initObj.heading
      }
      else {
        this.heading = 0.0;
      }
      if (initObj.hasOwnProperty('steering_wheel')) {
        this.steering_wheel = initObj.steering_wheel
      }
      else {
        this.steering_wheel = 0.0;
      }
      if (initObj.hasOwnProperty('acceleration')) {
        this.acceleration = initObj.acceleration
      }
      else {
        this.acceleration = 0.0;
      }
      if (initObj.hasOwnProperty('velocity')) {
        this.velocity = initObj.velocity
      }
      else {
        this.velocity = 0;
      }
      if (initObj.hasOwnProperty('gear_status')) {
        this.gear_status = initObj.gear_status
      }
      else {
        this.gear_status = 0;
      }
      if (initObj.hasOwnProperty('vehicle_mile')) {
        this.vehicle_mile = initObj.vehicle_mile
      }
      else {
        this.vehicle_mile = 0;
      }
      if (initObj.hasOwnProperty('vehicle_mode_status')) {
        this.vehicle_mode_status = initObj.vehicle_mode_status
      }
      else {
        this.vehicle_mode_status = 0;
      }
      if (initObj.hasOwnProperty('gnss_status')) {
        this.gnss_status = initObj.gnss_status
      }
      else {
        this.gnss_status = 0;
      }
      if (initObj.hasOwnProperty('camera_status')) {
        this.camera_status = initObj.camera_status
      }
      else {
        this.camera_status = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type ProbeVehicleData
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [vehicle_name]
    bufferOffset = _serializer.string(obj.vehicle_name, buffer, bufferOffset);
    // Serialize message field [vehicle_id]
    bufferOffset = _serializer.string(obj.vehicle_id, buffer, bufferOffset);
    // Serialize message field [vehicle_type]
    bufferOffset = _serializer.uint16(obj.vehicle_type, buffer, bufferOffset);
    // Serialize message field [longitude]
    bufferOffset = _serializer.float64(obj.longitude, buffer, bufferOffset);
    // Serialize message field [latitude]
    bufferOffset = _serializer.float64(obj.latitude, buffer, bufferOffset);
    // Serialize message field [altitude]
    bufferOffset = _serializer.float32(obj.altitude, buffer, bufferOffset);
    // Serialize message field [heading]
    bufferOffset = _serializer.float32(obj.heading, buffer, bufferOffset);
    // Serialize message field [steering_wheel]
    bufferOffset = _serializer.float32(obj.steering_wheel, buffer, bufferOffset);
    // Serialize message field [acceleration]
    bufferOffset = _serializer.float32(obj.acceleration, buffer, bufferOffset);
    // Serialize message field [velocity]
    bufferOffset = _serializer.uint8(obj.velocity, buffer, bufferOffset);
    // Serialize message field [gear_status]
    bufferOffset = _serializer.uint8(obj.gear_status, buffer, bufferOffset);
    // Serialize message field [vehicle_mile]
    bufferOffset = _serializer.uint16(obj.vehicle_mile, buffer, bufferOffset);
    // Serialize message field [vehicle_mode_status]
    bufferOffset = _serializer.uint8(obj.vehicle_mode_status, buffer, bufferOffset);
    // Serialize message field [gnss_status]
    bufferOffset = _serializer.uint8(obj.gnss_status, buffer, bufferOffset);
    // Serialize message field [camera_status]
    bufferOffset = _arraySerializer.uint8(obj.camera_status, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type ProbeVehicleData
    let len;
    let data = new ProbeVehicleData(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [vehicle_name]
    data.vehicle_name = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [vehicle_id]
    data.vehicle_id = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [vehicle_type]
    data.vehicle_type = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [longitude]
    data.longitude = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [latitude]
    data.latitude = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [altitude]
    data.altitude = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [heading]
    data.heading = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [steering_wheel]
    data.steering_wheel = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [acceleration]
    data.acceleration = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [velocity]
    data.velocity = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [gear_status]
    data.gear_status = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [vehicle_mile]
    data.vehicle_mile = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [vehicle_mode_status]
    data.vehicle_mode_status = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [gnss_status]
    data.gnss_status = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [camera_status]
    data.camera_status = _arrayDeserializer.uint8(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    length += _getByteLength(object.vehicle_name);
    length += _getByteLength(object.vehicle_id);
    length += object.camera_status.length;
    return length + 52;
  }

  static datatype() {
    // Returns string type for a message object
    return 'tod_msgs/ProbeVehicleData';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '71a35d1fe778723aa6de7ac75e54c2aa';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    std_msgs/Header header
    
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
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new ProbeVehicleData(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.vehicle_name !== undefined) {
      resolved.vehicle_name = msg.vehicle_name;
    }
    else {
      resolved.vehicle_name = ''
    }

    if (msg.vehicle_id !== undefined) {
      resolved.vehicle_id = msg.vehicle_id;
    }
    else {
      resolved.vehicle_id = ''
    }

    if (msg.vehicle_type !== undefined) {
      resolved.vehicle_type = msg.vehicle_type;
    }
    else {
      resolved.vehicle_type = 0
    }

    if (msg.longitude !== undefined) {
      resolved.longitude = msg.longitude;
    }
    else {
      resolved.longitude = 0.0
    }

    if (msg.latitude !== undefined) {
      resolved.latitude = msg.latitude;
    }
    else {
      resolved.latitude = 0.0
    }

    if (msg.altitude !== undefined) {
      resolved.altitude = msg.altitude;
    }
    else {
      resolved.altitude = 0.0
    }

    if (msg.heading !== undefined) {
      resolved.heading = msg.heading;
    }
    else {
      resolved.heading = 0.0
    }

    if (msg.steering_wheel !== undefined) {
      resolved.steering_wheel = msg.steering_wheel;
    }
    else {
      resolved.steering_wheel = 0.0
    }

    if (msg.acceleration !== undefined) {
      resolved.acceleration = msg.acceleration;
    }
    else {
      resolved.acceleration = 0.0
    }

    if (msg.velocity !== undefined) {
      resolved.velocity = msg.velocity;
    }
    else {
      resolved.velocity = 0
    }

    if (msg.gear_status !== undefined) {
      resolved.gear_status = msg.gear_status;
    }
    else {
      resolved.gear_status = 0
    }

    if (msg.vehicle_mile !== undefined) {
      resolved.vehicle_mile = msg.vehicle_mile;
    }
    else {
      resolved.vehicle_mile = 0
    }

    if (msg.vehicle_mode_status !== undefined) {
      resolved.vehicle_mode_status = msg.vehicle_mode_status;
    }
    else {
      resolved.vehicle_mode_status = 0
    }

    if (msg.gnss_status !== undefined) {
      resolved.gnss_status = msg.gnss_status;
    }
    else {
      resolved.gnss_status = 0
    }

    if (msg.camera_status !== undefined) {
      resolved.camera_status = msg.camera_status;
    }
    else {
      resolved.camera_status = []
    }

    return resolved;
    }
};

module.exports = ProbeVehicleData;
