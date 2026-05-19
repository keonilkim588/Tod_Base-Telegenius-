// Auto-generated. Do not edit!

// (in-package tod_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class SafetyDriverStatus {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.vehicle_emergency_stop_released = null;
      this.vehicle_EPS_approved = null;
      this.vehicle_ACC_approved = null;
      this.vehicle_EPS_Status = null;
      this.vehicle_ACC_Status = null;
    }
    else {
      if (initObj.hasOwnProperty('vehicle_emergency_stop_released')) {
        this.vehicle_emergency_stop_released = initObj.vehicle_emergency_stop_released
      }
      else {
        this.vehicle_emergency_stop_released = false;
      }
      if (initObj.hasOwnProperty('vehicle_EPS_approved')) {
        this.vehicle_EPS_approved = initObj.vehicle_EPS_approved
      }
      else {
        this.vehicle_EPS_approved = false;
      }
      if (initObj.hasOwnProperty('vehicle_ACC_approved')) {
        this.vehicle_ACC_approved = initObj.vehicle_ACC_approved
      }
      else {
        this.vehicle_ACC_approved = false;
      }
      if (initObj.hasOwnProperty('vehicle_EPS_Status')) {
        this.vehicle_EPS_Status = initObj.vehicle_EPS_Status
      }
      else {
        this.vehicle_EPS_Status = false;
      }
      if (initObj.hasOwnProperty('vehicle_ACC_Status')) {
        this.vehicle_ACC_Status = initObj.vehicle_ACC_Status
      }
      else {
        this.vehicle_ACC_Status = false;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type SafetyDriverStatus
    // Serialize message field [vehicle_emergency_stop_released]
    bufferOffset = _serializer.bool(obj.vehicle_emergency_stop_released, buffer, bufferOffset);
    // Serialize message field [vehicle_EPS_approved]
    bufferOffset = _serializer.bool(obj.vehicle_EPS_approved, buffer, bufferOffset);
    // Serialize message field [vehicle_ACC_approved]
    bufferOffset = _serializer.bool(obj.vehicle_ACC_approved, buffer, bufferOffset);
    // Serialize message field [vehicle_EPS_Status]
    bufferOffset = _serializer.bool(obj.vehicle_EPS_Status, buffer, bufferOffset);
    // Serialize message field [vehicle_ACC_Status]
    bufferOffset = _serializer.bool(obj.vehicle_ACC_Status, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type SafetyDriverStatus
    let len;
    let data = new SafetyDriverStatus(null);
    // Deserialize message field [vehicle_emergency_stop_released]
    data.vehicle_emergency_stop_released = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [vehicle_EPS_approved]
    data.vehicle_EPS_approved = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [vehicle_ACC_approved]
    data.vehicle_ACC_approved = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [vehicle_EPS_Status]
    data.vehicle_EPS_Status = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [vehicle_ACC_Status]
    data.vehicle_ACC_Status = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 5;
  }

  static datatype() {
    // Returns string type for a message object
    return 'tod_msgs/SafetyDriverStatus';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '0c43063c3bb00f80fc875691ea977273';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool vehicle_emergency_stop_released
    bool vehicle_EPS_approved
    bool vehicle_ACC_approved
    bool vehicle_EPS_Status
    bool vehicle_ACC_Status
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new SafetyDriverStatus(null);
    if (msg.vehicle_emergency_stop_released !== undefined) {
      resolved.vehicle_emergency_stop_released = msg.vehicle_emergency_stop_released;
    }
    else {
      resolved.vehicle_emergency_stop_released = false
    }

    if (msg.vehicle_EPS_approved !== undefined) {
      resolved.vehicle_EPS_approved = msg.vehicle_EPS_approved;
    }
    else {
      resolved.vehicle_EPS_approved = false
    }

    if (msg.vehicle_ACC_approved !== undefined) {
      resolved.vehicle_ACC_approved = msg.vehicle_ACC_approved;
    }
    else {
      resolved.vehicle_ACC_approved = false
    }

    if (msg.vehicle_EPS_Status !== undefined) {
      resolved.vehicle_EPS_Status = msg.vehicle_EPS_Status;
    }
    else {
      resolved.vehicle_EPS_Status = false
    }

    if (msg.vehicle_ACC_Status !== undefined) {
      resolved.vehicle_ACC_Status = msg.vehicle_ACC_Status;
    }
    else {
      resolved.vehicle_ACC_Status = false
    }

    return resolved;
    }
};

module.exports = SafetyDriverStatus;
