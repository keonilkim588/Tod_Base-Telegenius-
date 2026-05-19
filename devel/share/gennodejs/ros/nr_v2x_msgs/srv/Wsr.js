// Auto-generated. Do not edit!

// (in-package nr_v2x_msgs.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------


//-----------------------------------------------------------

class WsrRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.action = null;
      this.request_psid = null;
    }
    else {
      if (initObj.hasOwnProperty('action')) {
        this.action = initObj.action
      }
      else {
        this.action = 0;
      }
      if (initObj.hasOwnProperty('request_psid')) {
        this.request_psid = initObj.request_psid
      }
      else {
        this.request_psid = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type WsrRequest
    // Serialize message field [action]
    bufferOffset = _serializer.uint8(obj.action, buffer, bufferOffset);
    // Serialize message field [request_psid]
    bufferOffset = _serializer.uint32(obj.request_psid, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type WsrRequest
    let len;
    let data = new WsrRequest(null);
    // Deserialize message field [action]
    data.action = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [request_psid]
    data.request_psid = _deserializer.uint32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 5;
  }

  static datatype() {
    // Returns string type for a service object
    return 'nr_v2x_msgs/WsrRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'a41cdc737a4983e4595b2dfff57a40aa';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # WSM Service Request and Response
    uint8 action                    # 0:add PSID, 1:delete PSID, 2: delete all
    uint32 request_psid
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new WsrRequest(null);
    if (msg.action !== undefined) {
      resolved.action = msg.action;
    }
    else {
      resolved.action = 0
    }

    if (msg.request_psid !== undefined) {
      resolved.request_psid = msg.request_psid;
    }
    else {
      resolved.request_psid = 0
    }

    return resolved;
    }
};

class WsrResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.success = null;
      this.message = null;
      this.action_result = null;
      this.response_psid = null;
    }
    else {
      if (initObj.hasOwnProperty('success')) {
        this.success = initObj.success
      }
      else {
        this.success = false;
      }
      if (initObj.hasOwnProperty('message')) {
        this.message = initObj.message
      }
      else {
        this.message = '';
      }
      if (initObj.hasOwnProperty('action_result')) {
        this.action_result = initObj.action_result
      }
      else {
        this.action_result = 0;
      }
      if (initObj.hasOwnProperty('response_psid')) {
        this.response_psid = initObj.response_psid
      }
      else {
        this.response_psid = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type WsrResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    // Serialize message field [action_result]
    bufferOffset = _serializer.uint8(obj.action_result, buffer, bufferOffset);
    // Serialize message field [response_psid]
    bufferOffset = _serializer.uint32(obj.response_psid, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type WsrResponse
    let len;
    let data = new WsrResponse(null);
    // Deserialize message field [success]
    data.success = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [action_result]
    data.action_result = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [response_psid]
    data.response_psid = _deserializer.uint32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.message);
    return length + 10;
  }

  static datatype() {
    // Returns string type for a service object
    return 'nr_v2x_msgs/WsrResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '407029ec68dd3943247bad44f1b2e489';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool success
    string message
    uint8 action_result             # 0: WSR failure, 1: added, 2:already added, 3: deleted, 4:not exist, 5: all deleted
    uint32 response_psid
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new WsrResponse(null);
    if (msg.success !== undefined) {
      resolved.success = msg.success;
    }
    else {
      resolved.success = false
    }

    if (msg.message !== undefined) {
      resolved.message = msg.message;
    }
    else {
      resolved.message = ''
    }

    if (msg.action_result !== undefined) {
      resolved.action_result = msg.action_result;
    }
    else {
      resolved.action_result = 0
    }

    if (msg.response_psid !== undefined) {
      resolved.response_psid = msg.response_psid;
    }
    else {
      resolved.response_psid = 0
    }

    return resolved;
    }
};

module.exports = {
  Request: WsrRequest,
  Response: WsrResponse,
  md5sum() { return 'b29bc7cf9f8ad2041a31785475e21fd8'; },
  datatype() { return 'nr_v2x_msgs/Wsr'; }
};
