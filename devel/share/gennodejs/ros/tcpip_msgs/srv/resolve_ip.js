// Auto-generated. Do not edit!

// (in-package tcpip_msgs.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------


//-----------------------------------------------------------

class resolve_ipRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.hostname = null;
    }
    else {
      if (initObj.hasOwnProperty('hostname')) {
        this.hostname = initObj.hostname
      }
      else {
        this.hostname = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type resolve_ipRequest
    // Serialize message field [hostname]
    bufferOffset = _serializer.string(obj.hostname, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type resolve_ipRequest
    let len;
    let data = new resolve_ipRequest(null);
    // Deserialize message field [hostname]
    data.hostname = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.hostname);
    return length + 4;
  }

  static datatype() {
    // Returns string type for a service object
    return 'tcpip_msgs/resolve_ipRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'd4bde1a789e92e2404098dc2291241d0';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Resolve the IP address of a string hostname.
    
    string      hostname        # The string hostname to attempt to resolve.
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new resolve_ipRequest(null);
    if (msg.hostname !== undefined) {
      resolved.hostname = msg.hostname;
    }
    else {
      resolved.hostname = ''
    }

    return resolved;
    }
};

class resolve_ipResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.ip = null;
    }
    else {
      if (initObj.hasOwnProperty('ip')) {
        this.ip = initObj.ip
      }
      else {
        this.ip = new Array(4).fill(0);
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type resolve_ipResponse
    // Check that the constant length array field [ip] has the right length
    if (obj.ip.length !== 4) {
      throw new Error('Unable to serialize array field ip - length must be 4')
    }
    // Serialize message field [ip]
    bufferOffset = _arraySerializer.uint8(obj.ip, buffer, bufferOffset, 4);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type resolve_ipResponse
    let len;
    let data = new resolve_ipResponse(null);
    // Deserialize message field [ip]
    data.ip = _arrayDeserializer.uint8(buffer, bufferOffset, 4)
    return data;
  }

  static getMessageSize(object) {
    return 4;
  }

  static datatype() {
    // Returns string type for a service object
    return 'tcpip_msgs/resolve_ipResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '7dddab1d727f8f260b78a43e27b18903';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    
    uint8[4]    ip              # The resolved IP address of the hostname.
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new resolve_ipResponse(null);
    if (msg.ip !== undefined) {
      resolved.ip = msg.ip;
    }
    else {
      resolved.ip = new Array(4).fill(0)
    }

    return resolved;
    }
};

module.exports = {
  Request: resolve_ipRequest,
  Response: resolve_ipResponse,
  md5sum() { return '52ea8b2027469db4fd538e3890b1e89f'; },
  datatype() { return 'tcpip_msgs/resolve_ip'; }
};
