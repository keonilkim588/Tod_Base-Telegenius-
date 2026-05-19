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

class BrakeReport {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.lat_accel = null;
      this.yaw_rate = null;
      this.brk_cylinder = null;
    }
    else {
      if (initObj.hasOwnProperty('lat_accel')) {
        this.lat_accel = initObj.lat_accel
      }
      else {
        this.lat_accel = 0.0;
      }
      if (initObj.hasOwnProperty('yaw_rate')) {
        this.yaw_rate = initObj.yaw_rate
      }
      else {
        this.yaw_rate = 0.0;
      }
      if (initObj.hasOwnProperty('brk_cylinder')) {
        this.brk_cylinder = initObj.brk_cylinder
      }
      else {
        this.brk_cylinder = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type BrakeReport
    // Serialize message field [lat_accel]
    bufferOffset = _serializer.float32(obj.lat_accel, buffer, bufferOffset);
    // Serialize message field [yaw_rate]
    bufferOffset = _serializer.float32(obj.yaw_rate, buffer, bufferOffset);
    // Serialize message field [brk_cylinder]
    bufferOffset = _serializer.float32(obj.brk_cylinder, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type BrakeReport
    let len;
    let data = new BrakeReport(null);
    // Deserialize message field [lat_accel]
    data.lat_accel = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [yaw_rate]
    data.yaw_rate = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [brk_cylinder]
    data.brk_cylinder = _deserializer.float32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 12;
  }

  static datatype() {
    // Returns string type for a message object
    return 'kona_driver_msgs/BrakeReport';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '248649818bac56b7e958f53bf9b8eeba';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # std_msgs/Header header
    
    float32 lat_accel
    float32 yaw_rate
    float32 brk_cylinder
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new BrakeReport(null);
    if (msg.lat_accel !== undefined) {
      resolved.lat_accel = msg.lat_accel;
    }
    else {
      resolved.lat_accel = 0.0
    }

    if (msg.yaw_rate !== undefined) {
      resolved.yaw_rate = msg.yaw_rate;
    }
    else {
      resolved.yaw_rate = 0.0
    }

    if (msg.brk_cylinder !== undefined) {
      resolved.brk_cylinder = msg.brk_cylinder;
    }
    else {
      resolved.brk_cylinder = 0.0
    }

    return resolved;
    }
};

module.exports = BrakeReport;
