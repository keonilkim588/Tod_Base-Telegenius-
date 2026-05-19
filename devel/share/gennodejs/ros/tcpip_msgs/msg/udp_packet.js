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

class udp_packet {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.data = null;
      this.remote_endpoint = null;
    }
    else {
      if (initObj.hasOwnProperty('data')) {
        this.data = initObj.data
      }
      else {
        this.data = [];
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
    // Serializes a message object of type udp_packet
    // Serialize message field [data]
    bufferOffset = _arraySerializer.uint8(obj.data, buffer, bufferOffset, null);
    // Serialize message field [remote_endpoint]
    bufferOffset = endpoint.serialize(obj.remote_endpoint, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type udp_packet
    let len;
    let data = new udp_packet(null);
    // Deserialize message field [data]
    data.data = _arrayDeserializer.uint8(buffer, bufferOffset, null)
    // Deserialize message field [remote_endpoint]
    data.remote_endpoint = endpoint.deserialize(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += object.data.length;
    return length + 10;
  }

  static datatype() {
    // Returns string type for a message object
    return 'tcpip_msgs/udp_packet';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '971c2b1ae3682493302636c55139f411';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # A data packet transferred via UDP.
    
    uint8[]     data                # The packet's data bytes. 
    endpoint    remote_endpoint     # The remote endpoint for/of the packet.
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
    const resolved = new udp_packet(null);
    if (msg.data !== undefined) {
      resolved.data = msg.data;
    }
    else {
      resolved.data = []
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

module.exports = udp_packet;
