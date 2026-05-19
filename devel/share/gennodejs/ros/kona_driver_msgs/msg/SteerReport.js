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

class SteerReport {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.eps_control_board_status = null;
      this.eps_en_status = null;
      this.override_status = null;
      this.eps_control_status = null;
      this.steering_angle = null;
      this.str_drv_tq = null;
      this.str_out_tq = null;
      this.eps_alive_cnt = null;
    }
    else {
      if (initObj.hasOwnProperty('eps_control_board_status')) {
        this.eps_control_board_status = initObj.eps_control_board_status
      }
      else {
        this.eps_control_board_status = 0;
      }
      if (initObj.hasOwnProperty('eps_en_status')) {
        this.eps_en_status = initObj.eps_en_status
      }
      else {
        this.eps_en_status = 0;
      }
      if (initObj.hasOwnProperty('override_status')) {
        this.override_status = initObj.override_status
      }
      else {
        this.override_status = 0;
      }
      if (initObj.hasOwnProperty('eps_control_status')) {
        this.eps_control_status = initObj.eps_control_status
      }
      else {
        this.eps_control_status = 0;
      }
      if (initObj.hasOwnProperty('steering_angle')) {
        this.steering_angle = initObj.steering_angle
      }
      else {
        this.steering_angle = 0.0;
      }
      if (initObj.hasOwnProperty('str_drv_tq')) {
        this.str_drv_tq = initObj.str_drv_tq
      }
      else {
        this.str_drv_tq = 0.0;
      }
      if (initObj.hasOwnProperty('str_out_tq')) {
        this.str_out_tq = initObj.str_out_tq
      }
      else {
        this.str_out_tq = 0.0;
      }
      if (initObj.hasOwnProperty('eps_alive_cnt')) {
        this.eps_alive_cnt = initObj.eps_alive_cnt
      }
      else {
        this.eps_alive_cnt = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type SteerReport
    // Serialize message field [eps_control_board_status]
    bufferOffset = _serializer.uint8(obj.eps_control_board_status, buffer, bufferOffset);
    // Serialize message field [eps_en_status]
    bufferOffset = _serializer.uint8(obj.eps_en_status, buffer, bufferOffset);
    // Serialize message field [override_status]
    bufferOffset = _serializer.uint8(obj.override_status, buffer, bufferOffset);
    // Serialize message field [eps_control_status]
    bufferOffset = _serializer.uint8(obj.eps_control_status, buffer, bufferOffset);
    // Serialize message field [steering_angle]
    bufferOffset = _serializer.float32(obj.steering_angle, buffer, bufferOffset);
    // Serialize message field [str_drv_tq]
    bufferOffset = _serializer.float32(obj.str_drv_tq, buffer, bufferOffset);
    // Serialize message field [str_out_tq]
    bufferOffset = _serializer.float32(obj.str_out_tq, buffer, bufferOffset);
    // Serialize message field [eps_alive_cnt]
    bufferOffset = _serializer.uint8(obj.eps_alive_cnt, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type SteerReport
    let len;
    let data = new SteerReport(null);
    // Deserialize message field [eps_control_board_status]
    data.eps_control_board_status = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [eps_en_status]
    data.eps_en_status = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [override_status]
    data.override_status = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [eps_control_status]
    data.eps_control_status = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [steering_angle]
    data.steering_angle = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [str_drv_tq]
    data.str_drv_tq = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [str_out_tq]
    data.str_out_tq = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [eps_alive_cnt]
    data.eps_alive_cnt = _deserializer.uint8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 17;
  }

  static datatype() {
    // Returns string type for a message object
    return 'kona_driver_msgs/SteerReport';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '8b728c1f8899f6a0bc739a4d36980782';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # std_msgs/Header header
    
    uint8 eps_control_board_status
    uint8 eps_en_status
    uint8 override_status
    uint8 eps_control_status
    float32 steering_angle
    float32 str_drv_tq
    float32 str_out_tq
    uint8 eps_alive_cnt
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new SteerReport(null);
    if (msg.eps_control_board_status !== undefined) {
      resolved.eps_control_board_status = msg.eps_control_board_status;
    }
    else {
      resolved.eps_control_board_status = 0
    }

    if (msg.eps_en_status !== undefined) {
      resolved.eps_en_status = msg.eps_en_status;
    }
    else {
      resolved.eps_en_status = 0
    }

    if (msg.override_status !== undefined) {
      resolved.override_status = msg.override_status;
    }
    else {
      resolved.override_status = 0
    }

    if (msg.eps_control_status !== undefined) {
      resolved.eps_control_status = msg.eps_control_status;
    }
    else {
      resolved.eps_control_status = 0
    }

    if (msg.steering_angle !== undefined) {
      resolved.steering_angle = msg.steering_angle;
    }
    else {
      resolved.steering_angle = 0.0
    }

    if (msg.str_drv_tq !== undefined) {
      resolved.str_drv_tq = msg.str_drv_tq;
    }
    else {
      resolved.str_drv_tq = 0.0
    }

    if (msg.str_out_tq !== undefined) {
      resolved.str_out_tq = msg.str_out_tq;
    }
    else {
      resolved.str_out_tq = 0.0
    }

    if (msg.eps_alive_cnt !== undefined) {
      resolved.eps_alive_cnt = msg.eps_alive_cnt;
    }
    else {
      resolved.eps_alive_cnt = 0
    }

    return resolved;
    }
};

module.exports = SteerReport;
