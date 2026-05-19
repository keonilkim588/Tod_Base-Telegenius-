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

class stop_tcp_serverRequest {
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
    // Serializes a message object of type stop_tcp_serverRequest
    // Serialize message field [server_id]
    bufferOffset = _serializer.uint32(obj.server_id, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type stop_tcp_serverRequest
    let len;
    let data = new stop_tcp_serverRequest(null);
    // Deserialize message field [server_id]
    data.server_id = _deserializer.uint32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 4;
  }

  static datatype() {
    // Returns string type for a service object
    return 'tcpip_msgs/stop_tcp_serverRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '28c68cbc3faa9888879b833629e26cff';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Stops an existing TCP server on the driver.
    
    uint32  server_id       # The ID of the TCP server to stop.
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new stop_tcp_serverRequest(null);
    if (msg.server_id !== undefined) {
      resolved.server_id = msg.server_id;
    }
    else {
      resolved.server_id = 0
    }

    return resolved;
    }
};

class stop_tcp_serverResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
    }
    else {
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type stop_tcp_serverResponse
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type stop_tcp_serverResponse
    let len;
    let data = new stop_tcp_serverResponse(null);
    return data;
  }

  static getMessageSize(object) {
    return 0;
  }

  static datatype() {
    // Returns string type for a service object
    return 'tcpip_msgs/stop_tcp_serverResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'd41d8cd98f00b204e9800998ecf8427e';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new stop_tcp_serverResponse(null);
    return resolved;
    }
};

module.exports = {
  Request: stop_tcp_serverRequest,
  Response: stop_tcp_serverResponse,
  md5sum() { return '28c68cbc3faa9888879b833629e26cff'; },
  datatype() { return 'tcpip_msgs/stop_tcp_server'; }
};
