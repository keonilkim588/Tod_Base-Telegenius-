// Auto-generated. Do not edit!

// (in-package tcpip_msgs.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let endpoint = require('../msg/endpoint.js');

//-----------------------------------------------------------


//-----------------------------------------------------------

class start_tcp_clientRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.local_endpoint = null;
      this.remote_endpoint = null;
    }
    else {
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
    // Serializes a message object of type start_tcp_clientRequest
    // Serialize message field [local_endpoint]
    bufferOffset = endpoint.serialize(obj.local_endpoint, buffer, bufferOffset);
    // Serialize message field [remote_endpoint]
    bufferOffset = endpoint.serialize(obj.remote_endpoint, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type start_tcp_clientRequest
    let len;
    let data = new start_tcp_clientRequest(null);
    // Deserialize message field [local_endpoint]
    data.local_endpoint = endpoint.deserialize(buffer, bufferOffset);
    // Deserialize message field [remote_endpoint]
    data.remote_endpoint = endpoint.deserialize(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 12;
  }

  static datatype() {
    // Returns string type for a service object
    return 'tcpip_msgs/start_tcp_clientRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '6864fec44251f4fed3f32cbaf31cb6d8';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Starts a new TCP client on the driver.
    
    endpoint    local_endpoint      # The local endpoint of the client.
    endpoint    remote_endpoint     # The remote endpoint of the server to connect to.
    
    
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
    const resolved = new start_tcp_clientRequest(null);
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

class start_tcp_clientResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.client_id = null;
    }
    else {
      if (initObj.hasOwnProperty('client_id')) {
        this.client_id = initObj.client_id
      }
      else {
        this.client_id = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type start_tcp_clientResponse
    // Serialize message field [client_id]
    bufferOffset = _serializer.uint32(obj.client_id, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type start_tcp_clientResponse
    let len;
    let data = new start_tcp_clientResponse(null);
    // Deserialize message field [client_id]
    data.client_id = _deserializer.uint32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 4;
  }

  static datatype() {
    // Returns string type for a service object
    return 'tcpip_msgs/start_tcp_clientResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '10be8b174c9bd95aef58c0273df278e4';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    
    uint32      client_id           # If successful, provides the ID of the started client.
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new start_tcp_clientResponse(null);
    if (msg.client_id !== undefined) {
      resolved.client_id = msg.client_id;
    }
    else {
      resolved.client_id = 0
    }

    return resolved;
    }
};

module.exports = {
  Request: start_tcp_clientRequest,
  Response: start_tcp_clientResponse,
  md5sum() { return '19f7fb7aace41e6e0e319746a4d9e338'; },
  datatype() { return 'tcpip_msgs/start_tcp_client'; }
};
