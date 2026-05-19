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

class AccReport {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.acc_err = null;
      this.acc_veh_err = null;
      this.acc_user_can_err = null;
      this.acc_control_board_status = null;
      this.acc_en_status = null;
      this.acc_control_status = null;
      this.vehicle_speed = null;
      this.long_accel = null;
      this.acc_alive_cnt = null;
    }
    else {
      if (initObj.hasOwnProperty('acc_err')) {
        this.acc_err = initObj.acc_err
      }
      else {
        this.acc_err = 0;
      }
      if (initObj.hasOwnProperty('acc_veh_err')) {
        this.acc_veh_err = initObj.acc_veh_err
      }
      else {
        this.acc_veh_err = 0;
      }
      if (initObj.hasOwnProperty('acc_user_can_err')) {
        this.acc_user_can_err = initObj.acc_user_can_err
      }
      else {
        this.acc_user_can_err = 0;
      }
      if (initObj.hasOwnProperty('acc_control_board_status')) {
        this.acc_control_board_status = initObj.acc_control_board_status
      }
      else {
        this.acc_control_board_status = 0;
      }
      if (initObj.hasOwnProperty('acc_en_status')) {
        this.acc_en_status = initObj.acc_en_status
      }
      else {
        this.acc_en_status = 0;
      }
      if (initObj.hasOwnProperty('acc_control_status')) {
        this.acc_control_status = initObj.acc_control_status
      }
      else {
        this.acc_control_status = 0;
      }
      if (initObj.hasOwnProperty('vehicle_speed')) {
        this.vehicle_speed = initObj.vehicle_speed
      }
      else {
        this.vehicle_speed = 0;
      }
      if (initObj.hasOwnProperty('long_accel')) {
        this.long_accel = initObj.long_accel
      }
      else {
        this.long_accel = 0.0;
      }
      if (initObj.hasOwnProperty('acc_alive_cnt')) {
        this.acc_alive_cnt = initObj.acc_alive_cnt
      }
      else {
        this.acc_alive_cnt = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type AccReport
    // Serialize message field [acc_err]
    bufferOffset = _serializer.uint8(obj.acc_err, buffer, bufferOffset);
    // Serialize message field [acc_veh_err]
    bufferOffset = _serializer.uint8(obj.acc_veh_err, buffer, bufferOffset);
    // Serialize message field [acc_user_can_err]
    bufferOffset = _serializer.uint8(obj.acc_user_can_err, buffer, bufferOffset);
    // Serialize message field [acc_control_board_status]
    bufferOffset = _serializer.uint8(obj.acc_control_board_status, buffer, bufferOffset);
    // Serialize message field [acc_en_status]
    bufferOffset = _serializer.uint8(obj.acc_en_status, buffer, bufferOffset);
    // Serialize message field [acc_control_status]
    bufferOffset = _serializer.uint8(obj.acc_control_status, buffer, bufferOffset);
    // Serialize message field [vehicle_speed]
    bufferOffset = _serializer.uint8(obj.vehicle_speed, buffer, bufferOffset);
    // Serialize message field [long_accel]
    bufferOffset = _serializer.float32(obj.long_accel, buffer, bufferOffset);
    // Serialize message field [acc_alive_cnt]
    bufferOffset = _serializer.uint8(obj.acc_alive_cnt, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type AccReport
    let len;
    let data = new AccReport(null);
    // Deserialize message field [acc_err]
    data.acc_err = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [acc_veh_err]
    data.acc_veh_err = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [acc_user_can_err]
    data.acc_user_can_err = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [acc_control_board_status]
    data.acc_control_board_status = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [acc_en_status]
    data.acc_en_status = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [acc_control_status]
    data.acc_control_status = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [vehicle_speed]
    data.vehicle_speed = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [long_accel]
    data.long_accel = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [acc_alive_cnt]
    data.acc_alive_cnt = _deserializer.uint8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 12;
  }

  static datatype() {
    // Returns string type for a message object
    return 'kona_driver_msgs/AccReport';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'acb508442f2bb40df521bf1bedc6e3d4';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # std_msgs/Header header
    
    uint8 acc_err
    uint8 acc_veh_err
    uint8 acc_user_can_err
    uint8 acc_control_board_status
    uint8 acc_en_status
    uint8 acc_control_status
    uint8 vehicle_speed
    float32 long_accel
    uint8 acc_alive_cnt
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new AccReport(null);
    if (msg.acc_err !== undefined) {
      resolved.acc_err = msg.acc_err;
    }
    else {
      resolved.acc_err = 0
    }

    if (msg.acc_veh_err !== undefined) {
      resolved.acc_veh_err = msg.acc_veh_err;
    }
    else {
      resolved.acc_veh_err = 0
    }

    if (msg.acc_user_can_err !== undefined) {
      resolved.acc_user_can_err = msg.acc_user_can_err;
    }
    else {
      resolved.acc_user_can_err = 0
    }

    if (msg.acc_control_board_status !== undefined) {
      resolved.acc_control_board_status = msg.acc_control_board_status;
    }
    else {
      resolved.acc_control_board_status = 0
    }

    if (msg.acc_en_status !== undefined) {
      resolved.acc_en_status = msg.acc_en_status;
    }
    else {
      resolved.acc_en_status = 0
    }

    if (msg.acc_control_status !== undefined) {
      resolved.acc_control_status = msg.acc_control_status;
    }
    else {
      resolved.acc_control_status = 0
    }

    if (msg.vehicle_speed !== undefined) {
      resolved.vehicle_speed = msg.vehicle_speed;
    }
    else {
      resolved.vehicle_speed = 0
    }

    if (msg.long_accel !== undefined) {
      resolved.long_accel = msg.long_accel;
    }
    else {
      resolved.long_accel = 0.0
    }

    if (msg.acc_alive_cnt !== undefined) {
      resolved.acc_alive_cnt = msg.acc_alive_cnt;
    }
    else {
      resolved.acc_alive_cnt = 0
    }

    return resolved;
    }
};

module.exports = AccReport;
