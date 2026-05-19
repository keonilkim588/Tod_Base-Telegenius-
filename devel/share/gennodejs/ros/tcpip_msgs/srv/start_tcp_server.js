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

class start_tcp_serverRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.local_endpoint = null;
    }
    else {
      if (initObj.hasOwnProperty('local_endpoint')) {
        this.local_endpoint = initObj.local_endpoint
      }
      else {
        this.local_endpoint = new endpoint();
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type start_tcp_serverRequest
    // Serialize message field [local_endpoint]
    bufferOffset = endpoint.serialize(obj.local_endpoint, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type start_tcp_serverRequest
    let len;
    let data = new start_tcp_serverRequest(null);
    // Deserialize message field [local_endpoint]
    data.local_endpoint = endpoint.deserialize(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 6;
  }

  static datatype() {
    // Returns string type for a service object
    return 'tcpip_msgs/start_tcp_serverRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '9a772ec6397d15e081bea00ddbef1da4';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Starts a TCP server on the driver to listen for incoming client connections.
    
    endpoint    local_endpoint      # The local endpoint to start the server on.
    
    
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
    const resolved = new start_tcp_serverRequest(null);
    if (msg.local_endpoint !== undefined) {
      resolved.local_endpoint = endpoint.Resolve(msg.local_endpoint)
    }
    else {
      resolved.local_endpoint = new endpoint()
    }

    return resolved;
    }
};

class start_tcp_serverResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.server_id = null;
    }
    else {
      if (initObj.hasOwnProperty('server_id')) {
        this.server_id = initObj.server_id
      }
      else {
        this.server_id = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type start_tcp_serverResponse
    // Serialize message field [server_id]
    bufferOffset = _serializer.uint32(obj.server_id, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type start_tcp_serverResponse
    let len;
    let data = new start_tcp_serverResponse(null);
    // Deserialize message field [server_id]
    data.server_id = _deserializer.uint32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 4;
  }

  static datatype() {
    // Returns string type for a service object
    return 'tcpip_msgs/start_tcp_serverResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '28c68cbc3faa9888879b833629e26cff';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    
    uint32  server_id       # If successful, provides the ID of the started server.
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new start_tcp_serverResponse(null);
    if (msg.server_id !== undefined) {
      resolved.server_id = msg.server_id;
    }
    else {
      resolved.server_id = 0
    }

    return resolved;
    }
};

module.exports = {
  Request: start_tcp_serverRequest,
  Response: start_tcp_serverResponse,
  md5sum() { return '4a8237d6e03517eb504277efcbf0895b'; },
  datatype() { return 'tcpip_msgs/start_tcp_server'; }
};
