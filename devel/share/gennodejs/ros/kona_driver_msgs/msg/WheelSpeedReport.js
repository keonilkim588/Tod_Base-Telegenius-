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

class WheelSpeedReport {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.wheel_spd_fl = null;
      this.wheel_spd_fr = null;
      this.wheel_spd_rl = null;
      this.wheel_spd_rr = null;
    }
    else {
      if (initObj.hasOwnProperty('wheel_spd_fl')) {
        this.wheel_spd_fl = initObj.wheel_spd_fl
      }
      else {
        this.wheel_spd_fl = 0.0;
      }
      if (initObj.hasOwnProperty('wheel_spd_fr')) {
        this.wheel_spd_fr = initObj.wheel_spd_fr
      }
      else {
        this.wheel_spd_fr = 0.0;
      }
      if (initObj.hasOwnProperty('wheel_spd_rl')) {
        this.wheel_spd_rl = initObj.wheel_spd_rl
      }
      else {
        this.wheel_spd_rl = 0.0;
      }
      if (initObj.hasOwnProperty('wheel_spd_rr')) {
        this.wheel_spd_rr = initObj.wheel_spd_rr
      }
      else {
        this.wheel_spd_rr = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type WheelSpeedReport
    // Serialize message field [wheel_spd_fl]
    bufferOffset = _serializer.float32(obj.wheel_spd_fl, buffer, bufferOffset);
    // Serialize message field [wheel_spd_fr]
    bufferOffset = _serializer.float32(obj.wheel_spd_fr, buffer, bufferOffset);
    // Serialize message field [wheel_spd_rl]
    bufferOffset = _serializer.float32(obj.wheel_spd_rl, buffer, bufferOffset);
    // Serialize message field [wheel_spd_rr]
    bufferOffset = _serializer.float32(obj.wheel_spd_rr, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type WheelSpeedReport
    let len;
    let data = new WheelSpeedReport(null);
    // Deserialize message field [wheel_spd_fl]
    data.wheel_spd_fl = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [wheel_spd_fr]
    data.wheel_spd_fr = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [wheel_spd_rl]
    data.wheel_spd_rl = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [wheel_spd_rr]
    data.wheel_spd_rr = _deserializer.float32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 16;
  }

  static datatype() {
    // Returns string type for a message object
    return 'kona_driver_msgs/WheelSpeedReport';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '8db5026116994367ec05bf219fbe2316';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # std_msgs/Header header
    
    float32 wheel_spd_fl
    float32 wheel_spd_fr
    float32 wheel_spd_rl
    float32 wheel_spd_rr
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new WheelSpeedReport(null);
    if (msg.wheel_spd_fl !== undefined) {
      resolved.wheel_spd_fl = msg.wheel_spd_fl;
    }
    else {
      resolved.wheel_spd_fl = 0.0
    }

    if (msg.wheel_spd_fr !== undefined) {
      resolved.wheel_spd_fr = msg.wheel_spd_fr;
    }
    else {
      resolved.wheel_spd_fr = 0.0
    }

    if (msg.wheel_spd_rl !== undefined) {
      resolved.wheel_spd_rl = msg.wheel_spd_rl;
    }
    else {
      resolved.wheel_spd_rl = 0.0
    }

    if (msg.wheel_spd_rr !== undefined) {
      resolved.wheel_spd_rr = msg.wheel_spd_rr;
    }
    else {
      resolved.wheel_spd_rr = 0.0
    }

    return resolved;
    }
};

module.exports = WheelSpeedReport;
