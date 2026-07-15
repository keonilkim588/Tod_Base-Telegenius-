// Auto-generated. Do not edit!

// (in-package tod_yolo.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class BoundingBox {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.class_name = null;
      this.confidence = null;
      this.xmin = null;
      this.ymin = null;
      this.xmax = null;
      this.ymax = null;
      this.cx_norm = null;
      this.cy_norm = null;
      this.world_x = null;
      this.world_y = null;
      this.dist = null;
    }
    else {
      if (initObj.hasOwnProperty('class_name')) {
        this.class_name = initObj.class_name
      }
      else {
        this.class_name = '';
      }
      if (initObj.hasOwnProperty('confidence')) {
        this.confidence = initObj.confidence
      }
      else {
        this.confidence = 0.0;
      }
      if (initObj.hasOwnProperty('xmin')) {
        this.xmin = initObj.xmin
      }
      else {
        this.xmin = 0;
      }
      if (initObj.hasOwnProperty('ymin')) {
        this.ymin = initObj.ymin
      }
      else {
        this.ymin = 0;
      }
      if (initObj.hasOwnProperty('xmax')) {
        this.xmax = initObj.xmax
      }
      else {
        this.xmax = 0;
      }
      if (initObj.hasOwnProperty('ymax')) {
        this.ymax = initObj.ymax
      }
      else {
        this.ymax = 0;
      }
      if (initObj.hasOwnProperty('cx_norm')) {
        this.cx_norm = initObj.cx_norm
      }
      else {
        this.cx_norm = 0.0;
      }
      if (initObj.hasOwnProperty('cy_norm')) {
        this.cy_norm = initObj.cy_norm
      }
      else {
        this.cy_norm = 0.0;
      }
      if (initObj.hasOwnProperty('world_x')) {
        this.world_x = initObj.world_x
      }
      else {
        this.world_x = 0.0;
      }
      if (initObj.hasOwnProperty('world_y')) {
        this.world_y = initObj.world_y
      }
      else {
        this.world_y = 0.0;
      }
      if (initObj.hasOwnProperty('dist')) {
        this.dist = initObj.dist
      }
      else {
        this.dist = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type BoundingBox
    // Serialize message field [class_name]
    bufferOffset = _serializer.string(obj.class_name, buffer, bufferOffset);
    // Serialize message field [confidence]
    bufferOffset = _serializer.float32(obj.confidence, buffer, bufferOffset);
    // Serialize message field [xmin]
    bufferOffset = _serializer.int32(obj.xmin, buffer, bufferOffset);
    // Serialize message field [ymin]
    bufferOffset = _serializer.int32(obj.ymin, buffer, bufferOffset);
    // Serialize message field [xmax]
    bufferOffset = _serializer.int32(obj.xmax, buffer, bufferOffset);
    // Serialize message field [ymax]
    bufferOffset = _serializer.int32(obj.ymax, buffer, bufferOffset);
    // Serialize message field [cx_norm]
    bufferOffset = _serializer.float32(obj.cx_norm, buffer, bufferOffset);
    // Serialize message field [cy_norm]
    bufferOffset = _serializer.float32(obj.cy_norm, buffer, bufferOffset);
    // Serialize message field [world_x]
    bufferOffset = _serializer.float32(obj.world_x, buffer, bufferOffset);
    // Serialize message field [world_y]
    bufferOffset = _serializer.float32(obj.world_y, buffer, bufferOffset);
    // Serialize message field [dist]
    bufferOffset = _serializer.float32(obj.dist, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type BoundingBox
    let len;
    let data = new BoundingBox(null);
    // Deserialize message field [class_name]
    data.class_name = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [confidence]
    data.confidence = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [xmin]
    data.xmin = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [ymin]
    data.ymin = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [xmax]
    data.xmax = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [ymax]
    data.ymax = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [cx_norm]
    data.cx_norm = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [cy_norm]
    data.cy_norm = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [world_x]
    data.world_x = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [world_y]
    data.world_y = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [dist]
    data.dist = _deserializer.float32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.class_name);
    return length + 44;
  }

  static datatype() {
    // Returns string type for a message object
    return 'tod_yolo/BoundingBox';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'a4946cf0e2af6d3d3e1f0cb42320e8cc';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string   class_name
    float32  confidence
    int32    xmin
    int32    ymin
    int32    xmax
    int32    ymax
    float32  cx_norm
    float32  cy_norm
    float32  world_x
    float32  world_y
    float32  dist
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new BoundingBox(null);
    if (msg.class_name !== undefined) {
      resolved.class_name = msg.class_name;
    }
    else {
      resolved.class_name = ''
    }

    if (msg.confidence !== undefined) {
      resolved.confidence = msg.confidence;
    }
    else {
      resolved.confidence = 0.0
    }

    if (msg.xmin !== undefined) {
      resolved.xmin = msg.xmin;
    }
    else {
      resolved.xmin = 0
    }

    if (msg.ymin !== undefined) {
      resolved.ymin = msg.ymin;
    }
    else {
      resolved.ymin = 0
    }

    if (msg.xmax !== undefined) {
      resolved.xmax = msg.xmax;
    }
    else {
      resolved.xmax = 0
    }

    if (msg.ymax !== undefined) {
      resolved.ymax = msg.ymax;
    }
    else {
      resolved.ymax = 0
    }

    if (msg.cx_norm !== undefined) {
      resolved.cx_norm = msg.cx_norm;
    }
    else {
      resolved.cx_norm = 0.0
    }

    if (msg.cy_norm !== undefined) {
      resolved.cy_norm = msg.cy_norm;
    }
    else {
      resolved.cy_norm = 0.0
    }

    if (msg.world_x !== undefined) {
      resolved.world_x = msg.world_x;
    }
    else {
      resolved.world_x = 0.0
    }

    if (msg.world_y !== undefined) {
      resolved.world_y = msg.world_y;
    }
    else {
      resolved.world_y = 0.0
    }

    if (msg.dist !== undefined) {
      resolved.dist = msg.dist;
    }
    else {
      resolved.dist = 0.0
    }

    return resolved;
    }
};

module.exports = BoundingBox;
