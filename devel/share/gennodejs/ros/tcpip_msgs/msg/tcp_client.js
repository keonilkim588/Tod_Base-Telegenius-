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

class tcp_client {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.id = null;
      this.local_endpoint = null;
      this.remote_endpoint = null;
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
      if (initObj.hasOwnProperty('remote_endpoint')) {
        this.remote_endpoint = initObj.remote_endpoint
      }
      else {
        this.remote_endpoint = new endpoint();
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type tcp_client
    // Serialize message field [id]
    bufferOffset = _serializer.uint32(obj.id, buffer, bufferOffset);
    // Serialize message field [local_endpoint]
    bufferOffset = endpoint.serialize(obj.local_endpoint, buffer, bufferOffset);
    // Serialize message field [remote_endpoint]
    bufferOffset = endpoint.serialize(obj.remote_endpoint, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type tcp_client
    let len;
    let data = new tcp_client(null);
    // Deserialize message field [id]
    data.id = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [local_endpoint]
    data.local_endpoint = endpoint.deserialize(buffer, bufferOffset);
    // Deserialize message field [remote_endpoint]
    data.remote_endpoint = endpoint.deserialize(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 16;
  }

  static datatype() {
    // Returns string type for a message object
    return 'tcpip_msgs/tcp_client';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '89d4542ef66b05105be3d76d12aa0ddb';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Describes an TCP client waiting for connection.
    
    uint32      id                  # The unique ID of the client.
    endpoint    local_endpoint      # The local endpoint that the client is bound to.
    endpoint    remote_endpoint     # The remote endpoint that the client is attempting to connect to.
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
    const resolved = new tcp_client(null);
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

    if (msg.remote_endpoint !== undefined) {
      resolved.remote_endpoint = endpoint.Resolve(msg.remote_endpoint)
    }
    else {
      resolved.remote_endpoint = new endpoint()
    }

    return resolved;
    }
};

module.exports = tcp_client;
