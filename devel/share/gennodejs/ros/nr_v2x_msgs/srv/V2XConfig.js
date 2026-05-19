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

class V2XConfigRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.psid_ext = null;
      this.cast_mode = null;
      this.src_id = null;
      this.dst_id = null;
      this.eDeviceType = null;
      this.eTeleCommType = null;
      this.unDeviceId = null;
      this.eServiceId = null;
      this.eActionType = null;
      this.eRegionId = null;
      this.ePayloadType = null;
      this.eCommId = null;
      this.usDbVer = null;
      this.usHwVer = null;
      this.usSwVer = null;
    }
    else {
      if (initObj.hasOwnProperty('psid_ext')) {
        this.psid_ext = initObj.psid_ext
      }
      else {
        this.psid_ext = 0;
      }
      if (initObj.hasOwnProperty('cast_mode')) {
        this.cast_mode = initObj.cast_mode
      }
      else {
        this.cast_mode = 0;
      }
      if (initObj.hasOwnProperty('src_id')) {
        this.src_id = initObj.src_id
      }
      else {
        this.src_id = 0;
      }
      if (initObj.hasOwnProperty('dst_id')) {
        this.dst_id = initObj.dst_id
      }
      else {
        this.dst_id = 0;
      }
      if (initObj.hasOwnProperty('eDeviceType')) {
        this.eDeviceType = initObj.eDeviceType
      }
      else {
        this.eDeviceType = 0;
      }
      if (initObj.hasOwnProperty('eTeleCommType')) {
        this.eTeleCommType = initObj.eTeleCommType
      }
      else {
        this.eTeleCommType = 0;
      }
      if (initObj.hasOwnProperty('unDeviceId')) {
        this.unDeviceId = initObj.unDeviceId
      }
      else {
        this.unDeviceId = 0;
      }
      if (initObj.hasOwnProperty('eServiceId')) {
        this.eServiceId = initObj.eServiceId
      }
      else {
        this.eServiceId = 0;
      }
      if (initObj.hasOwnProperty('eActionType')) {
        this.eActionType = initObj.eActionType
      }
      else {
        this.eActionType = 0;
      }
      if (initObj.hasOwnProperty('eRegionId')) {
        this.eRegionId = initObj.eRegionId
      }
      else {
        this.eRegionId = 0;
      }
      if (initObj.hasOwnProperty('ePayloadType')) {
        this.ePayloadType = initObj.ePayloadType
      }
      else {
        this.ePayloadType = 0;
      }
      if (initObj.hasOwnProperty('eCommId')) {
        this.eCommId = initObj.eCommId
      }
      else {
        this.eCommId = 0;
      }
      if (initObj.hasOwnProperty('usDbVer')) {
        this.usDbVer = initObj.usDbVer
      }
      else {
        this.usDbVer = 0;
      }
      if (initObj.hasOwnProperty('usHwVer')) {
        this.usHwVer = initObj.usHwVer
      }
      else {
        this.usHwVer = 0;
      }
      if (initObj.hasOwnProperty('usSwVer')) {
        this.usSwVer = initObj.usSwVer
      }
      else {
        this.usSwVer = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type V2XConfigRequest
    // Serialize message field [psid_ext]
    bufferOffset = _serializer.uint32(obj.psid_ext, buffer, bufferOffset);
    // Serialize message field [cast_mode]
    bufferOffset = _serializer.uint8(obj.cast_mode, buffer, bufferOffset);
    // Serialize message field [src_id]
    bufferOffset = _serializer.uint32(obj.src_id, buffer, bufferOffset);
    // Serialize message field [dst_id]
    bufferOffset = _serializer.uint32(obj.dst_id, buffer, bufferOffset);
    // Serialize message field [eDeviceType]
    bufferOffset = _serializer.uint16(obj.eDeviceType, buffer, bufferOffset);
    // Serialize message field [eTeleCommType]
    bufferOffset = _serializer.uint16(obj.eTeleCommType, buffer, bufferOffset);
    // Serialize message field [unDeviceId]
    bufferOffset = _serializer.uint32(obj.unDeviceId, buffer, bufferOffset);
    // Serialize message field [eServiceId]
    bufferOffset = _serializer.uint16(obj.eServiceId, buffer, bufferOffset);
    // Serialize message field [eActionType]
    bufferOffset = _serializer.uint16(obj.eActionType, buffer, bufferOffset);
    // Serialize message field [eRegionId]
    bufferOffset = _serializer.uint16(obj.eRegionId, buffer, bufferOffset);
    // Serialize message field [ePayloadType]
    bufferOffset = _serializer.uint16(obj.ePayloadType, buffer, bufferOffset);
    // Serialize message field [eCommId]
    bufferOffset = _serializer.uint16(obj.eCommId, buffer, bufferOffset);
    // Serialize message field [usDbVer]
    bufferOffset = _serializer.uint16(obj.usDbVer, buffer, bufferOffset);
    // Serialize message field [usHwVer]
    bufferOffset = _serializer.uint16(obj.usHwVer, buffer, bufferOffset);
    // Serialize message field [usSwVer]
    bufferOffset = _serializer.uint16(obj.usSwVer, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type V2XConfigRequest
    let len;
    let data = new V2XConfigRequest(null);
    // Deserialize message field [psid_ext]
    data.psid_ext = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [cast_mode]
    data.cast_mode = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [src_id]
    data.src_id = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [dst_id]
    data.dst_id = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [eDeviceType]
    data.eDeviceType = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [eTeleCommType]
    data.eTeleCommType = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [unDeviceId]
    data.unDeviceId = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [eServiceId]
    data.eServiceId = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [eActionType]
    data.eActionType = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [eRegionId]
    data.eRegionId = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [ePayloadType]
    data.ePayloadType = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [eCommId]
    data.eCommId = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [usDbVer]
    data.usDbVer = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [usHwVer]
    data.usHwVer = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [usSwVer]
    data.usSwVer = _deserializer.uint16(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 37;
  }

  static datatype() {
    // Returns string type for a service object
    return 'nr_v2x_msgs/V2XConfigRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'adf976b4f15cc5b52e0e38c7375819bd';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    uint32 psid_ext
    uint8 cast_mode
    uint32 src_id
    uint32 dst_id
    
    uint16 eDeviceType
    uint16 eTeleCommType
    uint32 unDeviceId
    uint16 eServiceId
    uint16 eActionType
    uint16 eRegionId
    uint16 ePayloadType
    uint16 eCommId
    uint16 usDbVer
    uint16 usHwVer
    uint16 usSwVer
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new V2XConfigRequest(null);
    if (msg.psid_ext !== undefined) {
      resolved.psid_ext = msg.psid_ext;
    }
    else {
      resolved.psid_ext = 0
    }

    if (msg.cast_mode !== undefined) {
      resolved.cast_mode = msg.cast_mode;
    }
    else {
      resolved.cast_mode = 0
    }

    if (msg.src_id !== undefined) {
      resolved.src_id = msg.src_id;
    }
    else {
      resolved.src_id = 0
    }

    if (msg.dst_id !== undefined) {
      resolved.dst_id = msg.dst_id;
    }
    else {
      resolved.dst_id = 0
    }

    if (msg.eDeviceType !== undefined) {
      resolved.eDeviceType = msg.eDeviceType;
    }
    else {
      resolved.eDeviceType = 0
    }

    if (msg.eTeleCommType !== undefined) {
      resolved.eTeleCommType = msg.eTeleCommType;
    }
    else {
      resolved.eTeleCommType = 0
    }

    if (msg.unDeviceId !== undefined) {
      resolved.unDeviceId = msg.unDeviceId;
    }
    else {
      resolved.unDeviceId = 0
    }

    if (msg.eServiceId !== undefined) {
      resolved.eServiceId = msg.eServiceId;
    }
    else {
      resolved.eServiceId = 0
    }

    if (msg.eActionType !== undefined) {
      resolved.eActionType = msg.eActionType;
    }
    else {
      resolved.eActionType = 0
    }

    if (msg.eRegionId !== undefined) {
      resolved.eRegionId = msg.eRegionId;
    }
    else {
      resolved.eRegionId = 0
    }

    if (msg.ePayloadType !== undefined) {
      resolved.ePayloadType = msg.ePayloadType;
    }
    else {
      resolved.ePayloadType = 0
    }

    if (msg.eCommId !== undefined) {
      resolved.eCommId = msg.eCommId;
    }
    else {
      resolved.eCommId = 0
    }

    if (msg.usDbVer !== undefined) {
      resolved.usDbVer = msg.usDbVer;
    }
    else {
      resolved.usDbVer = 0
    }

    if (msg.usHwVer !== undefined) {
      resolved.usHwVer = msg.usHwVer;
    }
    else {
      resolved.usHwVer = 0
    }

    if (msg.usSwVer !== undefined) {
      resolved.usSwVer = msg.usSwVer;
    }
    else {
      resolved.usSwVer = 0
    }

    return resolved;
    }
};

class V2XConfigResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.success = null;
      this.message = null;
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
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type V2XConfigResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type V2XConfigResponse
    let len;
    let data = new V2XConfigResponse(null);
    // Deserialize message field [success]
    data.success = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.message);
    return length + 5;
  }

  static datatype() {
    // Returns string type for a service object
    return 'nr_v2x_msgs/V2XConfigResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '937c9679a518e3a18d831e57125ea522';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    
    bool success
    string message
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new V2XConfigResponse(null);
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

    return resolved;
    }
};

module.exports = {
  Request: V2XConfigRequest,
  Response: V2XConfigResponse,
  md5sum() { return 'fcbe208c19e80412978385d98df18241'; },
  datatype() { return 'nr_v2x_msgs/V2XConfig'; }
};
