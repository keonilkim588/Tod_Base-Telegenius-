// Auto-generated. Do not edit!

// (in-package tod_msgs.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------


//-----------------------------------------------------------

class InputDeviceRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.input_device_directory = null;
    }
    else {
      if (initObj.hasOwnProperty('input_device_directory')) {
        this.input_device_directory = initObj.input_device_directory
      }
      else {
        this.input_device_directory = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type InputDeviceRequest
    // Serialize message field [input_device_directory]
    bufferOffset = _serializer.string(obj.input_device_directory, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type InputDeviceRequest
    let len;
    let data = new InputDeviceRequest(null);
    // Deserialize message field [input_device_directory]
    data.input_device_directory = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.input_device_directory);
    return length + 4;
  }

  static datatype() {
    // Returns string type for a service object
    return 'tod_msgs/InputDeviceRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '6110f547162d1ac826f9b0f459889b8d';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string input_device_directory
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new InputDeviceRequest(null);
    if (msg.input_device_directory !== undefined) {
      resolved.input_device_directory = msg.input_device_directory;
    }
    else {
      resolved.input_device_directory = ''
    }

    return resolved;
    }
};

class InputDeviceResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.successfully_changed = null;
    }
    else {
      if (initObj.hasOwnProperty('successfully_changed')) {
        this.successfully_changed = initObj.successfully_changed
      }
      else {
        this.successfully_changed = false;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type InputDeviceResponse
    // Serialize message field [successfully_changed]
    bufferOffset = _serializer.bool(obj.successfully_changed, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type InputDeviceResponse
    let len;
    let data = new InputDeviceResponse(null);
    // Deserialize message field [successfully_changed]
    data.successfully_changed = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 1;
  }

  static datatype() {
    // Returns string type for a service object
    return 'tod_msgs/InputDeviceResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'be30fce6ea1f87ed816a7aa4ae51b365';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool successfully_changed
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new InputDeviceResponse(null);
    if (msg.successfully_changed !== undefined) {
      resolved.successfully_changed = msg.successfully_changed;
    }
    else {
      resolved.successfully_changed = false
    }

    return resolved;
    }
};

module.exports = {
  Request: InputDeviceRequest,
  Response: InputDeviceResponse,
  md5sum() { return '136fe0cd10e89c6b939d1e79163f4fe1'; },
  datatype() { return 'tod_msgs/InputDevice'; }
};
