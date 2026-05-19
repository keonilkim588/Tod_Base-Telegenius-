// Auto-generated. Do not edit!

// (in-package nr_v2x_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class V2XDataBase {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.eDeviceType = null;
      this.eTeleCommType = null;
      this.unDeviceId = null;
      this.ulTimeStamp = null;
      this.eServiceId = null;
      this.eActionType = null;
      this.eRegionId = null;
      this.ePayloadType = null;
      this.eCommId = null;
      this.usDbVer = null;
      this.usHwVer = null;
      this.usSwVer = null;
      this.ulPayloadLength = null;
    }
    else {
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
      if (initObj.hasOwnProperty('ulTimeStamp')) {
        this.ulTimeStamp = initObj.ulTimeStamp
      }
      else {
        this.ulTimeStamp = 0;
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
      if (initObj.hasOwnProperty('ulPayloadLength')) {
        this.ulPayloadLength = initObj.ulPayloadLength
      }
      else {
        this.ulPayloadLength = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type V2XDataBase
    // Serialize message field [eDeviceType]
    bufferOffset = _serializer.uint16(obj.eDeviceType, buffer, bufferOffset);
    // Serialize message field [eTeleCommType]
    bufferOffset = _serializer.uint16(obj.eTeleCommType, buffer, bufferOffset);
    // Serialize message field [unDeviceId]
    bufferOffset = _serializer.uint32(obj.unDeviceId, buffer, bufferOffset);
    // Serialize message field [ulTimeStamp]
    bufferOffset = _serializer.uint64(obj.ulTimeStamp, buffer, bufferOffset);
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
    // Serialize message field [ulPayloadLength]
    bufferOffset = _serializer.uint32(obj.ulPayloadLength, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type V2XDataBase
    let len;
    let data = new V2XDataBase(null);
    // Deserialize message field [eDeviceType]
    data.eDeviceType = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [eTeleCommType]
    data.eTeleCommType = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [unDeviceId]
    data.unDeviceId = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [ulTimeStamp]
    data.ulTimeStamp = _deserializer.uint64(buffer, bufferOffset);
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
    // Deserialize message field [ulPayloadLength]
    data.ulPayloadLength = _deserializer.uint32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 36;
  }

  static datatype() {
    // Returns string type for a message object
    return 'nr_v2x_msgs/V2XDataBase';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '90bbf0a3e9e3507898fdae51f90ccd58';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    uint16 eDeviceType
    uint16 eTeleCommType
    uint32 unDeviceId
    uint64 ulTimeStamp
    uint16 eServiceId
    uint16 eActionType
    uint16 eRegionId
    uint16 ePayloadType
    uint16 eCommId
    uint16 usDbVer
    uint16 usHwVer
    uint16 usSwVer
    uint32 ulPayloadLength
    # uint16 ulPayloadCrc16
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new V2XDataBase(null);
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

    if (msg.ulTimeStamp !== undefined) {
      resolved.ulTimeStamp = msg.ulTimeStamp;
    }
    else {
      resolved.ulTimeStamp = 0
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

    if (msg.ulPayloadLength !== undefined) {
      resolved.ulPayloadLength = msg.ulPayloadLength;
    }
    else {
      resolved.ulPayloadLength = 0
    }

    return resolved;
    }
};

module.exports = V2XDataBase;
