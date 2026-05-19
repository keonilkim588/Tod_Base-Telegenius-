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

class open_udp_socketRequest {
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
    // Serializes a message object of type open_udp_socketRequest
    // Serialize message field [local_endpoint]
    bufferOffset = endpoint.serialize(obj.local_endpoint, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type open_udp_socketRequest
    let len;
    let data = new open_udp_socketRequest(null);
    // Deserialize message field [local_endpoint]
    data.local_endpoint = endpoint.deserialize(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 6;
  }

  static datatype() {
    // Returns string type for a service object
    return 'tcpip_msgs/open_udp_socketRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '9a772ec6397d15e081bea00ddbef1da4';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Opens a new UDP socket on the driver.
    
    endpoint    local_endpoint      # The local endpoint to open the socket on.
    
    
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
    const resolved = new open_udp_socketRequest(null);
    if (msg.local_endpoint !== undefined) {
      resolved.local_endpoint = endpoint.Resolve(msg.local_endpoint)
    }
    else {
      resolved.local_endpoint = new endpoint()
    }

    return resolved;
    }
};

class open_udp_socketResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.socket_id = null;
    }
    else {
      if (initObj.hasOwnProperty('socket_id')) {
        this.socket_id = initObj.socket_id
      }
      else {
        this.socket_id = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type open_udp_socketResponse
    // Serialize message field [socket_id]
    bufferOffset = _serializer.uint32(obj.socket_id, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type open_udp_socketResponse
    let len;
    let data = new open_udp_socketResponse(null);
    // Deserialize message field [socket_id]
    data.socket_id = _deserializer.uint32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 4;
  }

  static datatype() {
    // Returns string type for a service object
    return 'tcpip_msgs/open_udp_socketResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'b1837857848e8eaa75efa9f35587ff31';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    
    uint32      socket_id       # If successful, provides the ID of the opened socket.
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new open_udp_socketResponse(null);
    if (msg.socket_id !== undefined) {
      resolved.socket_id = msg.socket_id;
    }
    else {
      resolved.socket_id = 0
    }

    return resolved;
    }
};

module.exports = {
  Request: open_udp_socketRequest,
  Response: open_udp_socketResponse,
  md5sum() { return '1731f5d02d1a178a8d3fd24b5d45ae29'; },
  datatype() { return 'tcpip_msgs/open_udp_socket'; }
};
