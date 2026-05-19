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

class SecondCommand {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.eps_en = null;
      this.override_ignore = null;
      this.eps_speed = null;
      this.acc_en = null;
      this.aeb_en = null;
      this.indicator = null;
      this.gear_cmd = null;
      this.checksum_156 = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('eps_en')) {
        this.eps_en = initObj.eps_en
      }
      else {
        this.eps_en = 0;
      }
      if (initObj.hasOwnProperty('override_ignore')) {
        this.override_ignore = initObj.override_ignore
      }
      else {
        this.override_ignore = 0;
      }
      if (initObj.hasOwnProperty('eps_speed')) {
        this.eps_speed = initObj.eps_speed
      }
      else {
        this.eps_speed = 0;
      }
      if (initObj.hasOwnProperty('acc_en')) {
        this.acc_en = initObj.acc_en
      }
      else {
        this.acc_en = 0;
      }
      if (initObj.hasOwnProperty('aeb_en')) {
        this.aeb_en = initObj.aeb_en
      }
      else {
        this.aeb_en = 0;
      }
      if (initObj.hasOwnProperty('indicator')) {
        this.indicator = initObj.indicator
      }
      else {
        this.indicator = 0;
      }
      if (initObj.hasOwnProperty('gear_cmd')) {
        this.gear_cmd = initObj.gear_cmd
      }
      else {
        this.gear_cmd = 0;
      }
      if (initObj.hasOwnProperty('checksum_156')) {
        this.checksum_156 = initObj.checksum_156
      }
      else {
        this.checksum_156 = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type SecondCommand
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [eps_en]
    bufferOffset = _serializer.uint8(obj.eps_en, buffer, bufferOffset);
    // Serialize message field [override_ignore]
    bufferOffset = _serializer.uint8(obj.override_ignore, buffer, bufferOffset);
    // Serialize message field [eps_speed]
    bufferOffset = _serializer.uint8(obj.eps_speed, buffer, bufferOffset);
    // Serialize message field [acc_en]
    bufferOffset = _serializer.uint8(obj.acc_en, buffer, bufferOffset);
    // Serialize message field [aeb_en]
    bufferOffset = _serializer.uint8(obj.aeb_en, buffer, bufferOffset);
    // Serialize message field [indicator]
    bufferOffset = _serializer.uint8(obj.indicator, buffer, bufferOffset);
    // Serialize message field [gear_cmd]
    bufferOffset = _serializer.uint8(obj.gear_cmd, buffer, bufferOffset);
    // Serialize message field [checksum_156]
    bufferOffset = _serializer.uint8(obj.checksum_156, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type SecondCommand
    let len;
    let data = new SecondCommand(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [eps_en]
    data.eps_en = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [override_ignore]
    data.override_ignore = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [eps_speed]
    data.eps_speed = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [acc_en]
    data.acc_en = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [aeb_en]
    data.aeb_en = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [indicator]
    data.indicator = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [gear_cmd]
    data.gear_cmd = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [checksum_156]
    data.checksum_156 = _deserializer.uint8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    return length + 8;
  }

  static datatype() {
    // Returns string type for a message object
    return 'kona_driver_msgs/SecondCommand';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '8f03fbcdd04538b9f0667099c14370e1';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    std_msgs/Header header
    
    uint8 eps_en
    uint8 override_ignore
    uint8 eps_speed
    uint8 acc_en
    uint8 aeb_en
    uint8 indicator
    uint8 gear_cmd
    uint8 checksum_156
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
    const resolved = new SecondCommand(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.eps_en !== undefined) {
      resolved.eps_en = msg.eps_en;
    }
    else {
      resolved.eps_en = 0
    }

    if (msg.override_ignore !== undefined) {
      resolved.override_ignore = msg.override_ignore;
    }
    else {
      resolved.override_ignore = 0
    }

    if (msg.eps_speed !== undefined) {
      resolved.eps_speed = msg.eps_speed;
    }
    else {
      resolved.eps_speed = 0
    }

    if (msg.acc_en !== undefined) {
      resolved.acc_en = msg.acc_en;
    }
    else {
      resolved.acc_en = 0
    }

    if (msg.aeb_en !== undefined) {
      resolved.aeb_en = msg.aeb_en;
    }
    else {
      resolved.aeb_en = 0
    }

    if (msg.indicator !== undefined) {
      resolved.indicator = msg.indicator;
    }
    else {
      resolved.indicator = 0
    }

    if (msg.gear_cmd !== undefined) {
      resolved.gear_cmd = msg.gear_cmd;
    }
    else {
      resolved.gear_cmd = 0
    }

    if (msg.checksum_156 !== undefined) {
      resolved.checksum_156 = msg.checksum_156;
    }
    else {
      resolved.checksum_156 = 0
    }

    return resolved;
    }
};

module.exports = SecondCommand;
