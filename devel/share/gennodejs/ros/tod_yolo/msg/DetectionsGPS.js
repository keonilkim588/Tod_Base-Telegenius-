// Auto-generated. Do not edit!

// (in-package tod_yolo.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let DetectionGPS = require('./DetectionGPS.js');
let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class DetectionsGPS {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.vehicle_latitude = null;
      this.vehicle_longitude = null;
      this.vehicle_heading = null;
      this.objects = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('vehicle_latitude')) {
        this.vehicle_latitude = initObj.vehicle_latitude
      }
      else {
        this.vehicle_latitude = 0.0;
      }
      if (initObj.hasOwnProperty('vehicle_longitude')) {
        this.vehicle_longitude = initObj.vehicle_longitude
      }
      else {
        this.vehicle_longitude = 0.0;
      }
      if (initObj.hasOwnProperty('vehicle_heading')) {
        this.vehicle_heading = initObj.vehicle_heading
      }
      else {
        this.vehicle_heading = 0.0;
      }
      if (initObj.hasOwnProperty('objects')) {
        this.objects = initObj.objects
      }
      else {
        this.objects = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type DetectionsGPS
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [vehicle_latitude]
    bufferOffset = _serializer.float64(obj.vehicle_latitude, buffer, bufferOffset);
    // Serialize message field [vehicle_longitude]
    bufferOffset = _serializer.float64(obj.vehicle_longitude, buffer, bufferOffset);
    // Serialize message field [vehicle_heading]
    bufferOffset = _serializer.float32(obj.vehicle_heading, buffer, bufferOffset);
    // Serialize message field [objects]
    // Serialize the length for message field [objects]
    bufferOffset = _serializer.uint32(obj.objects.length, buffer, bufferOffset);
    obj.objects.forEach((val) => {
      bufferOffset = DetectionGPS.serialize(val, buffer, bufferOffset);
    });
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type DetectionsGPS
    let len;
    let data = new DetectionsGPS(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [vehicle_latitude]
    data.vehicle_latitude = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [vehicle_longitude]
    data.vehicle_longitude = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [vehicle_heading]
    data.vehicle_heading = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [objects]
    // Deserialize array length for message field [objects]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.objects = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.objects[i] = DetectionGPS.deserialize(buffer, bufferOffset)
    }
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    object.objects.forEach((val) => {
      length += DetectionGPS.getMessageSize(val);
    });
    return length + 24;
  }

  static datatype() {
    // Returns string type for a message object
    return 'tod_yolo/DetectionsGPS';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '0ecd399a79509eab8a7cc46644d0b8ae';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    std_msgs/Header         header
    float64                 vehicle_latitude
    float64                 vehicle_longitude
    float32                 vehicle_heading
    tod_yolo/DetectionGPS[] objects
    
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
    
    ================================================================================
    MSG: tod_yolo/DetectionGPS
    string  class_name
    float32 confidence
    float32 world_x
    float32 world_y
    float32 dist
    float64 latitude
    float64 longitude
    float32 heading_deg
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new DetectionsGPS(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.vehicle_latitude !== undefined) {
      resolved.vehicle_latitude = msg.vehicle_latitude;
    }
    else {
      resolved.vehicle_latitude = 0.0
    }

    if (msg.vehicle_longitude !== undefined) {
      resolved.vehicle_longitude = msg.vehicle_longitude;
    }
    else {
      resolved.vehicle_longitude = 0.0
    }

    if (msg.vehicle_heading !== undefined) {
      resolved.vehicle_heading = msg.vehicle_heading;
    }
    else {
      resolved.vehicle_heading = 0.0
    }

    if (msg.objects !== undefined) {
      resolved.objects = new Array(msg.objects.length);
      for (let i = 0; i < resolved.objects.length; ++i) {
        resolved.objects[i] = DetectionGPS.Resolve(msg.objects[i]);
      }
    }
    else {
      resolved.objects = []
    }

    return resolved;
    }
};

module.exports = DetectionsGPS;
