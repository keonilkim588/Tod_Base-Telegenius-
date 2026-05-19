// Auto-generated. Do not edit!

// (in-package nr_v2x_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class V2XStat {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.e2e_latency = null;
      this.modem_latency = null;
      this.distance = null;
      this.ssov_pdr = null;
      this.video_pdr = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('e2e_latency')) {
        this.e2e_latency = initObj.e2e_latency
      }
      else {
        this.e2e_latency = 0;
      }
      if (initObj.hasOwnProperty('modem_latency')) {
        this.modem_latency = initObj.modem_latency
      }
      else {
        this.modem_latency = 0;
      }
      if (initObj.hasOwnProperty('distance')) {
        this.distance = initObj.distance
      }
      else {
        this.distance = 0;
      }
      if (initObj.hasOwnProperty('ssov_pdr')) {
        this.ssov_pdr = initObj.ssov_pdr
      }
      else {
        this.ssov_pdr = 0;
      }
      if (initObj.hasOwnProperty('video_pdr')) {
        this.video_pdr = initObj.video_pdr
      }
      else {
        this.video_pdr = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type V2XStat
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [e2e_latency]
    bufferOffset = _serializer.uint16(obj.e2e_latency, buffer, bufferOffset);
    // Serialize message field [modem_latency]
    bufferOffset = _serializer.uint16(obj.modem_latency, buffer, bufferOffset);
    // Serialize message field [distance]
    bufferOffset = _serializer.uint16(obj.distance, buffer, bufferOffset);
    // Serialize message field [ssov_pdr]
    bufferOffset = _serializer.uint8(obj.ssov_pdr, buffer, bufferOffset);
    // Serialize message field [video_pdr]
    bufferOffset = _arraySerializer.uint8(obj.video_pdr, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type V2XStat
    let len;
    let data = new V2XStat(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [e2e_latency]
    data.e2e_latency = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [modem_latency]
    data.modem_latency = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [distance]
    data.distance = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [ssov_pdr]
    data.ssov_pdr = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [video_pdr]
    data.video_pdr = _arrayDeserializer.uint8(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    length += object.video_pdr.length;
    return length + 11;
  }

  static datatype() {
    // Returns string type for a message object
    return 'nr_v2x_msgs/V2XStat';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'cccac0d7f02b328c43b518a7b85e0ab0';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    std_msgs/Header header
    uint16 e2e_latency
    uint16 modem_latency
    uint16 distance
    uint8 ssov_pdr
    uint8[] video_pdr
    ================================================================================
    MSG: std_msgs/Header
    # Standard metadata for higher-level stamped data types.
    # This is generally used to communicate timestamped data 
    # in a particular coordinate frame.
    # 
    # sequence ID: consecutively increasing ID 
    uint32 seq
    #Two-integer timestamp that is expressed as:
    # * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')
    # * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')
    # time-handling sugar is provided by the client library
    time stamp
    #Frame this data is associated with
    string frame_id
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new V2XStat(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.e2e_latency !== undefined) {
      resolved.e2e_latency = msg.e2e_latency;
    }
    else {
      resolved.e2e_latency = 0
    }

    if (msg.modem_latency !== undefined) {
      resolved.modem_latency = msg.modem_latency;
    }
    else {
      resolved.modem_latency = 0
    }

    if (msg.distance !== undefined) {
      resolved.distance = msg.distance;
    }
    else {
      resolved.distance = 0
    }

    if (msg.ssov_pdr !== undefined) {
      resolved.ssov_pdr = msg.ssov_pdr;
    }
    else {
      resolved.ssov_pdr = 0
    }

    if (msg.video_pdr !== undefined) {
      resolved.video_pdr = msg.video_pdr;
    }
    else {
      resolved.video_pdr = []
    }

    return resolved;
    }
};

module.exports = V2XStat;
