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

class stop_tcp_clientRequest {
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
    // Serializes a message object of type stop_tcp_clientRequest
    // Serialize message field [client_id]
    bufferOffset = _serializer.uint32(obj.client_id, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type stop_tcp_clientRequest
    let len;
    let data = new stop_tcp_clientRequest(null);
    // Deserialize message field [client_id]
    data.client_id = _deserializer.uint32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 4;
  }

  static datatype() {
    // Returns string type for a service object
    return 'tcpip_msgs/stop_tcp_clientRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '10be8b174c9bd95aef58c0273df278e4';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Stops an existing TCP client on the driver.
    
    uint32  client_id       # The ID of the TCP client to stop.
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new stop_tcp_clientRequest(null);
    if (msg.client_id !== undefined) {
      resolved.client_id = msg.client_id;
    }
    else {
      resolved.client_id = 0
    }

    return resolved;
    }
};

class stop_tcp_clientResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
    }
    else {
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type stop_tcp_clientResponse
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type stop_tcp_clientResponse
    let len;
    let data = new stop_tcp_clientResponse(null);
    return data;
  }

  static getMessageSize(object) {
    return 0;
  }

  static datatype() {
    // Returns string type for a service object
    return 'tcpip_msgs/stop_tcp_clientResponse';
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
    const resolved = new stop_tcp_clientResponse(null);
    return resolved;
    }
};

module.exports = {
  Request: stop_tcp_clientRequest,
  Response: stop_tcp_clientResponse,
  md5sum() { return '10be8b174c9bd95aef58c0273df278e4'; },
  datatype() { return 'tcpip_msgs/stop_tcp_client'; }
};
