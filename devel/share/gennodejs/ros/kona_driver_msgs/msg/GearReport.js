// Auto-generated. Do not edit!

// (in-package kona_driver_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class GearReport {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.gear_current = null;
      this.gear_cmd = null;
      this.gear_control_status = null;
    }
    else {
      if (initObj.hasOwnProperty('gear_current')) {
        this.gear_current = initObj.gear_current
      }
      else {
        this.gear_current = 0;
      }
      if (initObj.hasOwnProperty('gear_cmd')) {
        this.gear_cmd = initObj.gear_cmd
      }
      else {
        this.gear_cmd = 0;
      }
      if (initObj.hasOwnProperty('gear_control_status')) {
        this.gear_control_status = initObj.gear_control_status
      }
      else {
        this.gear_control_status = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type GearReport
    // Serialize message field [gear_current]
    bufferOffset = _serializer.uint8(obj.gear_current, buffer, bufferOffset);
    // Serialize message field [gear_cmd]
    bufferOffset = _serializer.uint8(obj.gear_cmd, buffer, bufferOffset);
    // Serialize message field [gear_control_status]
    bufferOffset = _serializer.uint8(obj.gear_control_status, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type GearReport
    let len;
    let data = new GearReport(null);
    // Deserialize message field [gear_current]
    data.gear_current = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [gear_cmd]
    data.gear_cmd = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [gear_control_status]
    data.gear_control_status = _deserializer.uint8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 3;
  }

  static datatype() {
    // Returns string type for a message object
    return 'kona_driver_msgs/GearReport';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'e0f4bf9b959097e5e311f65aafb2daba';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # std_msgs/Header header
    
    uint8 gear_current
    uint8 gear_cmd
    uint8 gear_control_status
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new GearReport(null);
    if (msg.gear_current !== undefined) {
      resolved.gear_current = msg.gear_current;
    }
    else {
      resolved.gear_current = 0
    }

    if (msg.gear_cmd !== undefined) {
      resolved.gear_cmd = msg.gear_cmd;
    }
    else {
      resolved.gear_cmd = 0
    }

    if (msg.gear_control_status !== undefined) {
      resolved.gear_control_status = msg.gear_control_status;
    }
    else {
      resolved.gear_control_status = 0
    }

    return resolved;
    }
};

module.exports = GearReport;
