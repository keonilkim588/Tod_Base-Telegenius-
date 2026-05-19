// Auto-generated. Do not edit!

// (in-package tcpip_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class endpoint {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.ip = null;
      this.port = null;
    }
    else {
      if (initObj.hasOwnProperty('ip')) {
        this.ip = initObj.ip
      }
      else {
        this.ip = new Array(4).fill(0);
      }
      if (initObj.hasOwnProperty('port')) {
        this.port = initObj.port
      }
      else {
        this.port = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type endpoint
    // Check that the constant length array field [ip] has the right length
    if (obj.ip.length !== 4) {
      throw new Error('Unable to serialize array field ip - length must be 4')
    }
    // Serialize message field [ip]
    bufferOffset = _arraySerializer.uint8(obj.ip, buffer, bufferOffset, 4);
    // Serialize message field [port]
    bufferOffset = _serializer.uint16(obj.port, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type endpoint
    let len;
    let data = new endpoint(null);
    // Deserialize message field [ip]
    data.ip = _arrayDeserializer.uint8(buffer, bufferOffset, 4)
    // Deserialize message field [port]
    data.port = _deserializer.uint16(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 6;
  }

  static datatype() {
    // Returns string type for a message object
    return 'tcpip_msgs/endpoint';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '9287232221e5dd078c47bac602e5609e';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Describes a network endpoint.
    
    uint8[4]    ip          # The IP address of the endpoint.
    uint16      port        # The port of the endpoint.
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new endpoint(null);
    if (msg.ip !== undefined) {
      resolved.ip = msg.ip;
    }
    else {
      resolved.ip = new Array(4).fill(0)
    }

    if (msg.port !== undefined) {
      resolved.port = msg.port;
    }
    else {
      resolved.port = 0
    }

    return resolved;
    }
};

module.exports = endpoint;
