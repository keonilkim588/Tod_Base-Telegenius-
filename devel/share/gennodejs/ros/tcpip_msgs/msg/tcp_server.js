// Auto-generated. Do not edit!

// (in-package tcpip_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let endpoint = require('./endpoint.js');

//-----------------------------------------------------------

class tcp_server {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.id = null;
      this.local_endpoint = null;
    }
    else {
      if (initObj.hasOwnProperty('id')) {
        this.id = initObj.id
      }
      else {
        this.id = 0;
      }
      if (initObj.hasOwnProperty('local_endpoint')) {
        this.local_endpoint = initObj.local_endpoint
      }
      else {
        this.local_endpoint = new endpoint();
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type tcp_server
    // Serialize message field [id]
    bufferOffset = _serializer.uint32(obj.id, buffer, bufferOffset);
    // Serialize message field [local_endpoint]
    bufferOffset = endpoint.serialize(obj.local_endpoint, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type tcp_server
    let len;
    let data = new tcp_server(null);
    // Deserialize message field [id]
    data.id = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [local_endpoint]
    data.local_endpoint = endpoint.deserialize(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 10;
  }

  static datatype() {
    // Returns string type for a message object
    return 'tcpip_msgs/tcp_server';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '51031ea11a454ea937fa14f466b0253a';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Describes an active TCP server.
    
    uint32      id                  # The unique ID of the server.
    endpoint    local_endpoint      # The local endpoint that the server is bound to.
    ================================================================================
    MSG: tcpip_msgs/endpoint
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
    const resolved = new tcp_server(null);
    if (msg.id !== undefined) {
      resolved.id = msg.id;
    }
    else {
      resolved.id = 0
    }

    if (msg.local_endpoint !== undefined) {
      resolved.local_endpoint = endpoint.Resolve(msg.local_endpoint)
    }
    else {
      resolved.local_endpoint = new endpoint()
    }

    return resolved;
    }
};

module.exports = tcp_server;
