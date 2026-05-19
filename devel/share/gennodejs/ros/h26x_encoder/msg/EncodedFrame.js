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

class EncodedFrame {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.codec = null;
      this.width = null;
      this.height = null;
      this.fps_num = null;
      this.fps_den = null;
      this.keyframe = null;
      this.target_bitrate = null;
      this.stream_id = null;
      this.frame_id = null;
      this.pts_us = null;
      this.data = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('codec')) {
        this.codec = initObj.codec
      }
      else {
        this.codec = '';
      }
      if (initObj.hasOwnProperty('width')) {
        this.width = initObj.width
      }
      else {
        this.width = 0;
      }
      if (initObj.hasOwnProperty('height')) {
        this.height = initObj.height
      }
      else {
        this.height = 0;
      }
      if (initObj.hasOwnProperty('fps_num')) {
        this.fps_num = initObj.fps_num
      }
      else {
        this.fps_num = 0;
      }
      if (initObj.hasOwnProperty('fps_den')) {
        this.fps_den = initObj.fps_den
      }
      else {
        this.fps_den = 0;
      }
      if (initObj.hasOwnProperty('keyframe')) {
        this.keyframe = initObj.keyframe
      }
      else {
        this.keyframe = false;
      }
      if (initObj.hasOwnProperty('target_bitrate')) {
        this.target_bitrate = initObj.target_bitrate
      }
      else {
        this.target_bitrate = 0;
      }
      if (initObj.hasOwnProperty('stream_id')) {
        this.stream_id = initObj.stream_id
      }
      else {
        this.stream_id = 0;
      }
      if (initObj.hasOwnProperty('frame_id')) {
        this.frame_id = initObj.frame_id
      }
      else {
        this.frame_id = 0;
      }
      if (initObj.hasOwnProperty('pts_us')) {
        this.pts_us = initObj.pts_us
      }
      else {
        this.pts_us = 0;
      }
      if (initObj.hasOwnProperty('data')) {
        this.data = initObj.data
      }
      else {
        this.data = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type EncodedFrame
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [codec]
    bufferOffset = _serializer.string(obj.codec, buffer, bufferOffset);
    // Serialize message field [width]
    bufferOffset = _serializer.uint32(obj.width, buffer, bufferOffset);
    // Serialize message field [height]
    bufferOffset = _serializer.uint32(obj.height, buffer, bufferOffset);
    // Serialize message field [fps_num]
    bufferOffset = _serializer.uint32(obj.fps_num, buffer, bufferOffset);
    // Serialize message field [fps_den]
    bufferOffset = _serializer.uint32(obj.fps_den, buffer, bufferOffset);
    // Serialize message field [keyframe]
    bufferOffset = _serializer.bool(obj.keyframe, buffer, bufferOffset);
    // Serialize message field [target_bitrate]
    bufferOffset = _serializer.uint32(obj.target_bitrate, buffer, bufferOffset);
    // Serialize message field [stream_id]
    bufferOffset = _serializer.uint8(obj.stream_id, buffer, bufferOffset);
    // Serialize message field [frame_id]
    bufferOffset = _serializer.uint32(obj.frame_id, buffer, bufferOffset);
    // Serialize message field [pts_us]
    bufferOffset = _serializer.uint64(obj.pts_us, buffer, bufferOffset);
    // Serialize message field [data]
    bufferOffset = _arraySerializer.uint8(obj.data, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type EncodedFrame
    let len;
    let data = new EncodedFrame(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [codec]
    data.codec = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [width]
    data.width = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [height]
    data.height = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [fps_num]
    data.fps_num = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [fps_den]
    data.fps_den = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [keyframe]
    data.keyframe = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [target_bitrate]
    data.target_bitrate = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [stream_id]
    data.stream_id = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [frame_id]
    data.frame_id = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [pts_us]
    data.pts_us = _deserializer.uint64(buffer, bufferOffset);
    // Deserialize message field [data]
    data.data = _arrayDeserializer.uint8(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    length += _getByteLength(object.codec);
    length += object.data.length;
    return length + 42;
  }

  static datatype() {
    // Returns string type for a message object
    return 'h26x_encoder/EncodedFrame';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '15c0de828d9d0a8def1eee3e28737fbe';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    std_msgs/Header header          # 게시 시각(또는 파이프라인 상의 처리 시각)
    string codec                    # "h264" | "h265"
    uint32 width
    uint32 height
    uint32 fps_num                  # 명세 FPS(예: 30/1)
    uint32 fps_den
    bool   keyframe                 # true = IDR/CRA 등 non-delta AU
    uint32 target_bitrate           # bps (CBR 기준)
    
    uint8  stream_id                # 0,1,2... (멀티 카메라/스트림 구분)
    uint32 frame_id                 # 프레임 증가값(롤오버 허용)
    uint64 pts_us                   # 원본 캡처 PTS(μs, 모노토닉)
    
    uint8[] data                    # Annex-B byte-stream, 1 AU per message
    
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
    const resolved = new EncodedFrame(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.codec !== undefined) {
      resolved.codec = msg.codec;
    }
    else {
      resolved.codec = ''
    }

    if (msg.width !== undefined) {
      resolved.width = msg.width;
    }
    else {
      resolved.width = 0
    }

    if (msg.height !== undefined) {
      resolved.height = msg.height;
    }
    else {
      resolved.height = 0
    }

    if (msg.fps_num !== undefined) {
      resolved.fps_num = msg.fps_num;
    }
    else {
      resolved.fps_num = 0
    }

    if (msg.fps_den !== undefined) {
      resolved.fps_den = msg.fps_den;
    }
    else {
      resolved.fps_den = 0
    }

    if (msg.keyframe !== undefined) {
      resolved.keyframe = msg.keyframe;
    }
    else {
      resolved.keyframe = false
    }

    if (msg.target_bitrate !== undefined) {
      resolved.target_bitrate = msg.target_bitrate;
    }
    else {
      resolved.target_bitrate = 0
    }

    if (msg.stream_id !== undefined) {
      resolved.stream_id = msg.stream_id;
    }
    else {
      resolved.stream_id = 0
    }

    if (msg.frame_id !== undefined) {
      resolved.frame_id = msg.frame_id;
    }
    else {
      resolved.frame_id = 0
    }

    if (msg.pts_us !== undefined) {
      resolved.pts_us = msg.pts_us;
    }
    else {
      resolved.pts_us = 0
    }

    if (msg.data !== undefined) {
      resolved.data = msg.data;
    }
    else {
      resolved.data = []
    }

    return resolved;
    }
};

module.exports = EncodedFrame;
