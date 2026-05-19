// Auto-generated. Do not edit!

// (in-package tcpip_msgs.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let tcp_packet = require('../msg/tcp_packet.js');

//-----------------------------------------------------------


//-----------------------------------------------------------

class send_tcpRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.packet = null;
    }
    else {
      if (initObj.hasOwnProperty('packet')) {
        this.packet = initObj.packet
      }
      else {
        this.packet = new tcp_packet();
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type send_tcpRequest
    // Serialize message field [packet]
    bufferOffset = tcp_packet.serialize(obj.packet, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type send_tcpRequest
    let len;
    let data = new send_tcpRequest(null);
    // Deserialize message field [packet]
    data.packet = tcp_packet.deserialize(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += tcp_packet.getMessageSize(object.packet);
    return length;
  }

  static datatype() {
    // Returns string type for a service object
    return 'tcpip_msgs/send_tcpRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '4e145801b0b09661c0378279b851999e';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Sends a data packet over an open TCP socket.
    
    tcp_packet  packet      # The TCP packet to send.
    
    
    ================================================================================
    MSG: tcpip_msgs/tcp_packet
    # A data packet transferred via TCP.
    
    uint8[]     data                # The packet's data bytes. 
    uint64      time_stamp
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new send_tcpRequest(null);
    if (msg.packet !== undefined) {
      resolved.packet = tcp_packet.Resolve(msg.packet)
    }
    else {
      resolved.packet = new tcp_packet()
    }

    return resolved;
    }
};

class send_tcpResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
    }
    else {
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type send_tcpResponse
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type send_tcpResponse
    let len;
    let data = new send_tcpResponse(null);
    return data;
  }

  static getMessageSize(object) {
    return 0;
  }

  static datatype() {
    // Returns string type for a service object
    return 'tcpip_msgs/send_tcpResponse';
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
    const resolved = new send_tcpResponse(null);
    return resolved;
    }
};

module.exports = {
  Request: send_tcpRequest,
  Response: send_tcpResponse,
  md5sum() { return '4e145801b0b09661c0378279b851999e'; },
  datatype() { return 'tcpip_msgs/send_tcp'; }
};
