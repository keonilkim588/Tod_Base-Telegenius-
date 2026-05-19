// Auto-generated. Do not edit!

// (in-package tod_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let RawControlCommand = require('./RawControlCommand.js');
let Shift = require('./Shift.js');
let TurnSignal = require('./TurnSignal.js');
let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class ControlCmd {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.operator_id = null;
      this.control = null;
      this.shift = null;
      this.indicator = null;
      this.velocity = null;
      this.acceleration = null;
      this.control_type = null;
      this.remote_flag = null;
      this.stream_flag = null;
      this.avm_flag = null;
      this.parking_flag = null;
      this.object_flag = null;
      this.aeb_flag = null;
      this.cruise_flag = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('operator_id')) {
        this.operator_id = initObj.operator_id
      }
      else {
        this.operator_id = '';
      }
      if (initObj.hasOwnProperty('control')) {
        this.control = initObj.control
      }
      else {
        this.control = new RawControlCommand();
      }
      if (initObj.hasOwnProperty('shift')) {
        this.shift = initObj.shift
      }
      else {
        this.shift = new Shift();
      }
      if (initObj.hasOwnProperty('indicator')) {
        this.indicator = initObj.indicator
      }
      else {
        this.indicator = new TurnSignal();
      }
      if (initObj.hasOwnProperty('velocity')) {
        this.velocity = initObj.velocity
      }
      else {
        this.velocity = 0.0;
      }
      if (initObj.hasOwnProperty('acceleration')) {
        this.acceleration = initObj.acceleration
      }
      else {
        this.acceleration = 0.0;
      }
      if (initObj.hasOwnProperty('control_type')) {
        this.control_type = initObj.control_type
      }
      else {
        this.control_type = 0;
      }
      if (initObj.hasOwnProperty('remote_flag')) {
        this.remote_flag = initObj.remote_flag
      }
      else {
        this.remote_flag = false;
      }
      if (initObj.hasOwnProperty('stream_flag')) {
        this.stream_flag = initObj.stream_flag
      }
      else {
        this.stream_flag = false;
      }
      if (initObj.hasOwnProperty('avm_flag')) {
        this.avm_flag = initObj.avm_flag
      }
      else {
        this.avm_flag = false;
      }
      if (initObj.hasOwnProperty('parking_flag')) {
        this.parking_flag = initObj.parking_flag
      }
      else {
        this.parking_flag = false;
      }
      if (initObj.hasOwnProperty('object_flag')) {
        this.object_flag = initObj.object_flag
      }
      else {
        this.object_flag = false;
      }
      if (initObj.hasOwnProperty('aeb_flag')) {
        this.aeb_flag = initObj.aeb_flag
      }
      else {
        this.aeb_flag = false;
      }
      if (initObj.hasOwnProperty('cruise_flag')) {
        this.cruise_flag = initObj.cruise_flag
      }
      else {
        this.cruise_flag = false;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type ControlCmd
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [operator_id]
    bufferOffset = _serializer.string(obj.operator_id, buffer, bufferOffset);
    // Serialize message field [control]
    bufferOffset = RawControlCommand.serialize(obj.control, buffer, bufferOffset);
    // Serialize message field [shift]
    bufferOffset = Shift.serialize(obj.shift, buffer, bufferOffset);
    // Serialize message field [indicator]
    bufferOffset = TurnSignal.serialize(obj.indicator, buffer, bufferOffset);
    // Serialize message field [velocity]
    bufferOffset = _serializer.float32(obj.velocity, buffer, bufferOffset);
    // Serialize message field [acceleration]
    bufferOffset = _serializer.float32(obj.acceleration, buffer, bufferOffset);
    // Serialize message field [control_type]
    bufferOffset = _serializer.uint8(obj.control_type, buffer, bufferOffset);
    // Serialize message field [remote_flag]
    bufferOffset = _serializer.bool(obj.remote_flag, buffer, bufferOffset);
    // Serialize message field [stream_flag]
    bufferOffset = _serializer.bool(obj.stream_flag, buffer, bufferOffset);
    // Serialize message field [avm_flag]
    bufferOffset = _serializer.bool(obj.avm_flag, buffer, bufferOffset);
    // Serialize message field [parking_flag]
    bufferOffset = _serializer.bool(obj.parking_flag, buffer, bufferOffset);
    // Serialize message field [object_flag]
    bufferOffset = _serializer.bool(obj.object_flag, buffer, bufferOffset);
    // Serialize message field [aeb_flag]
    bufferOffset = _serializer.bool(obj.aeb_flag, buffer, bufferOffset);
    // Serialize message field [cruise_flag]
    bufferOffset = _serializer.bool(obj.cruise_flag, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type ControlCmd
    let len;
    let data = new ControlCmd(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [operator_id]
    data.operator_id = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [control]
    data.control = RawControlCommand.deserialize(buffer, bufferOffset);
    // Deserialize message field [shift]
    data.shift = Shift.deserialize(buffer, bufferOffset);
    // Deserialize message field [indicator]
    data.indicator = TurnSignal.deserialize(buffer, bufferOffset);
    // Deserialize message field [velocity]
    data.velocity = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [acceleration]
    data.acceleration = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [control_type]
    data.control_type = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [remote_flag]
    data.remote_flag = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [stream_flag]
    data.stream_flag = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [avm_flag]
    data.avm_flag = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [parking_flag]
    data.parking_flag = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [object_flag]
    data.object_flag = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [aeb_flag]
    data.aeb_flag = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [cruise_flag]
    data.cruise_flag = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    length += _getByteLength(object.operator_id);
    return length + 32;
  }

  static datatype() {
    // Returns string type for a message object
    return 'tod_msgs/ControlCmd';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'b9e0cb0a31e6dcd9e07ba273a3a27e82';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    uint8 TOD_CONTROL_RAW = 0
    uint8 TOD_CONTROL_ACC = 1
    uint8 TOD_CONTROL_VEL = 2
    
    std_msgs/Header header
    
    string operator_id
    tod_msgs/RawControlCommand control
    tod_msgs/Shift shift
    tod_msgs/TurnSignal indicator
    
    float32 velocity
    float32 acceleration
    
    uint8 control_type
    
    bool remote_flag
    bool stream_flag
    bool avm_flag
    bool parking_flag
    bool object_flag
    bool aeb_flag
    bool cruise_flag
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
    MSG: tod_msgs/RawControlCommand
    float32 steering_angle
    float32 steering_angle_velocity
    uint8 throttle
    uint8 brake
    ================================================================================
    MSG: tod_msgs/Shift
    uint8 PARKING = 0
    uint8 REVERSE = 7
    uint8 NEUTRAL = 6
    uint8 DRIVE   = 5
    
    uint8 data
    ================================================================================
    MSG: tod_msgs/TurnSignal
    uint8 NONE = 0
    uint8 LEFT = 1
    uint8 RIGHT = 2
    uint8 HAZARD = 3
    
    uint8 data
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new ControlCmd(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.operator_id !== undefined) {
      resolved.operator_id = msg.operator_id;
    }
    else {
      resolved.operator_id = ''
    }

    if (msg.control !== undefined) {
      resolved.control = RawControlCommand.Resolve(msg.control)
    }
    else {
      resolved.control = new RawControlCommand()
    }

    if (msg.shift !== undefined) {
      resolved.shift = Shift.Resolve(msg.shift)
    }
    else {
      resolved.shift = new Shift()
    }

    if (msg.indicator !== undefined) {
      resolved.indicator = TurnSignal.Resolve(msg.indicator)
    }
    else {
      resolved.indicator = new TurnSignal()
    }

    if (msg.velocity !== undefined) {
      resolved.velocity = msg.velocity;
    }
    else {
      resolved.velocity = 0.0
    }

    if (msg.acceleration !== undefined) {
      resolved.acceleration = msg.acceleration;
    }
    else {
      resolved.acceleration = 0.0
    }

    if (msg.control_type !== undefined) {
      resolved.control_type = msg.control_type;
    }
    else {
      resolved.control_type = 0
    }

    if (msg.remote_flag !== undefined) {
      resolved.remote_flag = msg.remote_flag;
    }
    else {
      resolved.remote_flag = false
    }

    if (msg.stream_flag !== undefined) {
      resolved.stream_flag = msg.stream_flag;
    }
    else {
      resolved.stream_flag = false
    }

    if (msg.avm_flag !== undefined) {
      resolved.avm_flag = msg.avm_flag;
    }
    else {
      resolved.avm_flag = false
    }

    if (msg.parking_flag !== undefined) {
      resolved.parking_flag = msg.parking_flag;
    }
    else {
      resolved.parking_flag = false
    }

    if (msg.object_flag !== undefined) {
      resolved.object_flag = msg.object_flag;
    }
    else {
      resolved.object_flag = false
    }

    if (msg.aeb_flag !== undefined) {
      resolved.aeb_flag = msg.aeb_flag;
    }
    else {
      resolved.aeb_flag = false
    }

    if (msg.cruise_flag !== undefined) {
      resolved.cruise_flag = msg.cruise_flag;
    }
    else {
      resolved.cruise_flag = false
    }

    return resolved;
    }
};

// Constants for message
ControlCmd.Constants = {
  TOD_CONTROL_RAW: 0,
  TOD_CONTROL_ACC: 1,
  TOD_CONTROL_VEL: 2,
}

module.exports = ControlCmd;
