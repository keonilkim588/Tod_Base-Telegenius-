// Auto-generated. Do not edit!

// (in-package kona_driver_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class PrimaryCommand {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.steer_angle_target = null;
      this.accel_dec_cmd = null;
      this.checksum_157 = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('steer_angle_target')) {
        this.steer_angle_target = initObj.steer_angle_target
      }
      else {
        this.steer_angle_target = 0;
      }
      if (initObj.hasOwnProperty('accel_dec_cmd')) {
        this.accel_dec_cmd = initObj.accel_dec_cmd
      }
      else {
        this.accel_dec_cmd = 0.0;
      }
      if (initObj.hasOwnProperty('checksum_157')) {
        this.checksum_157 = initObj.checksum_157
      }
      else {
        this.checksum_157 = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type PrimaryCommand
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [steer_angle_target]
    bufferOffset = _serializer.int32(obj.steer_angle_target, buffer, bufferOffset);
    // Serialize message field [accel_dec_cmd]
    bufferOffset = _serializer.float32(obj.accel_dec_cmd, buffer, bufferOffset);
    // Serialize message field [checksum_157]
    bufferOffset = _serializer.uint8(obj.checksum_157, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type PrimaryCommand
    let len;
    let data = new PrimaryCommand(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [steer_angle_target]
    data.steer_angle_target = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [accel_dec_cmd]
    data.accel_dec_cmd = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [checksum_157]
    data.checksum_157 = _deserializer.uint8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    return length + 9;
  }

  static datatype() {
    // Returns string type for a message object
    return 'kona_driver_msgs/PrimaryCommand';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '64d7fc0c72940a4c5bacb018243dad0e';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    std_msgs/Header header
    
    int32 steer_angle_target
    float32 accel_dec_cmd
    uint8 checksum_157
    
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
    const resolved = new PrimaryCommand(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.steer_angle_target !== undefined) {
      resolved.steer_angle_target = msg.steer_angle_target;
    }
    else {
      resolved.steer_angle_target = 0
    }

    if (msg.accel_dec_cmd !== undefined) {
      resolved.accel_dec_cmd = msg.accel_dec_cmd;
    }
    else {
      resolved.accel_dec_cmd = 0.0
    }

    if (msg.checksum_157 !== undefined) {
      resolved.checksum_157 = msg.checksum_157;
    }
    else {
      resolved.checksum_157 = 0
    }

    return resolved;
    }
};

module.exports = PrimaryCommand;
