// Auto-generated. Do not edit!

// (in-package h26x_encoder.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class EncoderStats {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.fps_measured = null;
      this.fps_instant = null;
      this.jitter_ms_rms = null;
      this.frames_total = null;
      this.frames_dropped = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('fps_measured')) {
        this.fps_measured = initObj.fps_measured
      }
      else {
        this.fps_measured = 0.0;
      }
      if (initObj.hasOwnProperty('fps_instant')) {
        this.fps_instant = initObj.fps_instant
      }
      else {
        this.fps_instant = 0.0;
      }
      if (initObj.hasOwnProperty('jitter_ms_rms')) {
        this.jitter_ms_rms = initObj.jitter_ms_rms
      }
      else {
        this.jitter_ms_rms = 0.0;
      }
      if (initObj.hasOwnProperty('frames_total')) {
        this.frames_total = initObj.frames_total
      }
      else {
        this.frames_total = 0;
      }
      if (initObj.hasOwnProperty('frames_dropped')) {
        this.frames_dropped = initObj.frames_dropped
      }
      else {
        this.frames_dropped = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type EncoderStats
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [fps_measured]
    bufferOffset = _serializer.float64(obj.fps_measured, buffer, bufferOffset);
    // Serialize message field [fps_instant]
    bufferOffset = _serializer.float64(obj.fps_instant, buffer, bufferOffset);
    // Serialize message field [jitter_ms_rms]
    bufferOffset = _serializer.float64(obj.jitter_ms_rms, buffer, bufferOffset);
    // Serialize message field [frames_total]
    bufferOffset = _serializer.uint32(obj.frames_total, buffer, bufferOffset);
    // Serialize message field [frames_dropped]
    bufferOffset = _serializer.uint32(obj.frames_dropped, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type EncoderStats
    let len;
    let data = new EncoderStats(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [fps_measured]
    data.fps_measured = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [fps_instant]
    data.fps_instant = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [jitter_ms_rms]
    data.jitter_ms_rms = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [frames_total]
    data.frames_total = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [frames_dropped]
    data.frames_dropped = _deserializer.uint32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    return length + 32;
  }

  static datatype() {
    // Returns string type for a message object
    return 'h26x_encoder/EncoderStats';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'a64cfb6ed46c1ce1e8af2b927bff4af4';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    std_msgs/Header header
    float64 fps_measured        # 최근 윈도 평균 또는 EMA(권장) FPS
    float64 fps_instant         # 직전 두 프레임 간격 기반 즉시 FPS
    float64 jitter_ms_rms       # 프레임 간격의 RMS 지터(ms)
    uint32  frames_total        # 누적 인코딩/발행된 프레임 수
    uint32  frames_dropped      # 인코더 내부 드롭(큐 초과 등)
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
    const resolved = new EncoderStats(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.fps_measured !== undefined) {
      resolved.fps_measured = msg.fps_measured;
    }
    else {
      resolved.fps_measured = 0.0
    }

    if (msg.fps_instant !== undefined) {
      resolved.fps_instant = msg.fps_instant;
    }
    else {
      resolved.fps_instant = 0.0
    }

    if (msg.jitter_ms_rms !== undefined) {
      resolved.jitter_ms_rms = msg.jitter_ms_rms;
    }
    else {
      resolved.jitter_ms_rms = 0.0
    }

    if (msg.frames_total !== undefined) {
      resolved.frames_total = msg.frames_total;
    }
    else {
      resolved.frames_total = 0
    }

    if (msg.frames_dropped !== undefined) {
      resolved.frames_dropped = msg.frames_dropped;
    }
    else {
      resolved.frames_dropped = 0
    }

    return resolved;
    }
};

module.exports = EncoderStats;
