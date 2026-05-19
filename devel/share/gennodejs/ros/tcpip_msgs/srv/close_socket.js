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

class close_socketRequest {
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
    // Serializes a message object of type close_socketRequest
    // Serialize message field [socket_id]
    bufferOffset = _serializer.uint32(obj.socket_id, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type close_socketRequest
    let len;
    let data = new close_socketRequest(null);
    // Deserialize message field [socket_id]
    data.socket_id = _deserializer.uint32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 4;
  }

  static datatype() {
    // Returns string type for a service object
    return 'tcpip_msgs/close_socketRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'b1837857848e8eaa75efa9f35587ff31';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Closes an open TCP or UDP socket.
    
    uint32  socket_id       # The ID of the socket to close.
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new close_socketRequest(null);
    if (msg.socket_id !== undefined) {
      resolved.socket_id = msg.socket_id;
    }
    else {
      resolved.socket_id = 0
    }

    return resolved;
    }
};

class close_socketResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
    }
    else {
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type close_socketResponse
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type close_socketResponse
    let len;
    let data = new close_socketResponse(null);
    return data;
  }

  static getMessageSize(object) {
    return 0;
  }

  static datatype() {
    // Returns string type for a service object
    return 'tcpip_msgs/close_socketResponse';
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
    const resolved = new close_socketResponse(null);
    return resolved;
    }
};

module.exports = {
  Request: close_socketRequest,
  Response: close_socketResponse,
  md5sum() { return 'b1837857848e8eaa75efa9f35587ff31'; },
  datatype() { return 'tcpip_msgs/close_socket'; }
};
