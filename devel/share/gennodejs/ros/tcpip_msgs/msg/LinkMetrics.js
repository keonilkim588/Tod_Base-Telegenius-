// Auto-generated. Do not edit!

// (in-package tcpip_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class LinkMetrics {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.socket_id = null;
      this.label = null;
      this.tx_bps = null;
      this.rx_bps = null;
      this.tx_frames_delta = null;
      this.rx_frames_delta = null;
      this.rx_missing_delta = null;
      this.rx_dup_delta = null;
      this.rx_reorder_delta = null;
      this.pdr_rx = null;
      this.tx_frames = null;
      this.rx_frames = null;
      this.rx_missing = null;
      this.rx_dup = null;
      this.rx_reorder = null;
      this.tx_bytes = null;
      this.rx_bytes = null;
      this.stamp = null;
      this.channel = null;
    }
    else {
      if (initObj.hasOwnProperty('socket_id')) {
        this.socket_id = initObj.socket_id
      }
      else {
        this.socket_id = 0;
      }
      if (initObj.hasOwnProperty('label')) {
        this.label = initObj.label
      }
      else {
        this.label = '';
      }
      if (initObj.hasOwnProperty('tx_bps')) {
        this.tx_bps = initObj.tx_bps
      }
      else {
        this.tx_bps = 0.0;
      }
      if (initObj.hasOwnProperty('rx_bps')) {
        this.rx_bps = initObj.rx_bps
      }
      else {
        this.rx_bps = 0.0;
      }
      if (initObj.hasOwnProperty('tx_frames_delta')) {
        this.tx_frames_delta = initObj.tx_frames_delta
      }
      else {
        this.tx_frames_delta = 0;
      }
      if (initObj.hasOwnProperty('rx_frames_delta')) {
        this.rx_frames_delta = initObj.rx_frames_delta
      }
      else {
        this.rx_frames_delta = 0;
      }
      if (initObj.hasOwnProperty('rx_missing_delta')) {
        this.rx_missing_delta = initObj.rx_missing_delta
      }
      else {
        this.rx_missing_delta = 0;
      }
      if (initObj.hasOwnProperty('rx_dup_delta')) {
        this.rx_dup_delta = initObj.rx_dup_delta
      }
      else {
        this.rx_dup_delta = 0;
      }
      if (initObj.hasOwnProperty('rx_reorder_delta')) {
        this.rx_reorder_delta = initObj.rx_reorder_delta
      }
      else {
        this.rx_reorder_delta = 0;
      }
      if (initObj.hasOwnProperty('pdr_rx')) {
        this.pdr_rx = initObj.pdr_rx
      }
      else {
        this.pdr_rx = 0.0;
      }
      if (initObj.hasOwnProperty('tx_frames')) {
        this.tx_frames = initObj.tx_frames
      }
      else {
        this.tx_frames = 0;
      }
      if (initObj.hasOwnProperty('rx_frames')) {
        this.rx_frames = initObj.rx_frames
      }
      else {
        this.rx_frames = 0;
      }
      if (initObj.hasOwnProperty('rx_missing')) {
        this.rx_missing = initObj.rx_missing
      }
      else {
        this.rx_missing = 0;
      }
      if (initObj.hasOwnProperty('rx_dup')) {
        this.rx_dup = initObj.rx_dup
      }
      else {
        this.rx_dup = 0;
      }
      if (initObj.hasOwnProperty('rx_reorder')) {
        this.rx_reorder = initObj.rx_reorder
      }
      else {
        this.rx_reorder = 0;
      }
      if (initObj.hasOwnProperty('tx_bytes')) {
        this.tx_bytes = initObj.tx_bytes
      }
      else {
        this.tx_bytes = 0;
      }
      if (initObj.hasOwnProperty('rx_bytes')) {
        this.rx_bytes = initObj.rx_bytes
      }
      else {
        this.rx_bytes = 0;
      }
      if (initObj.hasOwnProperty('stamp')) {
        this.stamp = initObj.stamp
      }
      else {
        this.stamp = {secs: 0, nsecs: 0};
      }
      if (initObj.hasOwnProperty('channel')) {
        this.channel = initObj.channel
      }
      else {
        this.channel = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type LinkMetrics
    // Serialize message field [socket_id]
    bufferOffset = _serializer.uint32(obj.socket_id, buffer, bufferOffset);
    // Serialize message field [label]
    bufferOffset = _serializer.string(obj.label, buffer, bufferOffset);
    // Serialize message field [tx_bps]
    bufferOffset = _serializer.float64(obj.tx_bps, buffer, bufferOffset);
    // Serialize message field [rx_bps]
    bufferOffset = _serializer.float64(obj.rx_bps, buffer, bufferOffset);
    // Serialize message field [tx_frames_delta]
    bufferOffset = _serializer.uint64(obj.tx_frames_delta, buffer, bufferOffset);
    // Serialize message field [rx_frames_delta]
    bufferOffset = _serializer.uint64(obj.rx_frames_delta, buffer, bufferOffset);
    // Serialize message field [rx_missing_delta]
    bufferOffset = _serializer.uint64(obj.rx_missing_delta, buffer, bufferOffset);
    // Serialize message field [rx_dup_delta]
    bufferOffset = _serializer.uint64(obj.rx_dup_delta, buffer, bufferOffset);
    // Serialize message field [rx_reorder_delta]
    bufferOffset = _serializer.uint64(obj.rx_reorder_delta, buffer, bufferOffset);
    // Serialize message field [pdr_rx]
    bufferOffset = _serializer.float64(obj.pdr_rx, buffer, bufferOffset);
    // Serialize message field [tx_frames]
    bufferOffset = _serializer.uint64(obj.tx_frames, buffer, bufferOffset);
    // Serialize message field [rx_frames]
    bufferOffset = _serializer.uint64(obj.rx_frames, buffer, bufferOffset);
    // Serialize message field [rx_missing]
    bufferOffset = _serializer.uint64(obj.rx_missing, buffer, bufferOffset);
    // Serialize message field [rx_dup]
    bufferOffset = _serializer.uint64(obj.rx_dup, buffer, bufferOffset);
    // Serialize message field [rx_reorder]
    bufferOffset = _serializer.uint64(obj.rx_reorder, buffer, bufferOffset);
    // Serialize message field [tx_bytes]
    bufferOffset = _serializer.uint64(obj.tx_bytes, buffer, bufferOffset);
    // Serialize message field [rx_bytes]
    bufferOffset = _serializer.uint64(obj.rx_bytes, buffer, bufferOffset);
    // Serialize message field [stamp]
    bufferOffset = _serializer.time(obj.stamp, buffer, bufferOffset);
    // Serialize message field [channel]
    bufferOffset = _serializer.uint8(obj.channel, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type LinkMetrics
    let len;
    let data = new LinkMetrics(null);
    // Deserialize message field [socket_id]
    data.socket_id = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [label]
    data.label = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [tx_bps]
    data.tx_bps = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [rx_bps]
    data.rx_bps = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [tx_frames_delta]
    data.tx_frames_delta = _deserializer.uint64(buffer, bufferOffset);
    // Deserialize message field [rx_frames_delta]
    data.rx_frames_delta = _deserializer.uint64(buffer, bufferOffset);
    // Deserialize message field [rx_missing_delta]
    data.rx_missing_delta = _deserializer.uint64(buffer, bufferOffset);
    // Deserialize message field [rx_dup_delta]
    data.rx_dup_delta = _deserializer.uint64(buffer, bufferOffset);
    // Deserialize message field [rx_reorder_delta]
    data.rx_reorder_delta = _deserializer.uint64(buffer, bufferOffset);
    // Deserialize message field [pdr_rx]
    data.pdr_rx = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [tx_frames]
    data.tx_frames = _deserializer.uint64(buffer, bufferOffset);
    // Deserialize message field [rx_frames]
    data.rx_frames = _deserializer.uint64(buffer, bufferOffset);
    // Deserialize message field [rx_missing]
    data.rx_missing = _deserializer.uint64(buffer, bufferOffset);
    // Deserialize message field [rx_dup]
    data.rx_dup = _deserializer.uint64(buffer, bufferOffset);
    // Deserialize message field [rx_reorder]
    data.rx_reorder = _deserializer.uint64(buffer, bufferOffset);
    // Deserialize message field [tx_bytes]
    data.tx_bytes = _deserializer.uint64(buffer, bufferOffset);
    // Deserialize message field [rx_bytes]
    data.rx_bytes = _deserializer.uint64(buffer, bufferOffset);
    // Deserialize message field [stamp]
    data.stamp = _deserializer.time(buffer, bufferOffset);
    // Deserialize message field [channel]
    data.channel = _deserializer.uint8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.label);
    return length + 137;
  }

  static datatype() {
    // Returns string type for a message object
    return 'tcpip_msgs/LinkMetrics';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'e2381cb1b000e644fdd262c08bec60e4';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # --- 식별/라벨 ---
    uint32   socket_id          # 드라이버 내부 map key (소켓 식별)
    string   label              # 예: "TCP#3/VIDEO0", socket_t::label()
    
    # --- window metrics (sample_and_reset_window() 결과) ---
    float64  tx_bps
    float64  rx_bps
    uint64   tx_frames_delta
    uint64   rx_frames_delta
    uint64   rx_missing_delta
    uint64   rx_dup_delta
    uint64   rx_reorder_delta
    float64  pdr_rx            # rx_frames_delta / (rx_frames_delta + rx_missing_delta)
    
    # --- cumulative metrics (총계) ---
    uint64   tx_frames
    uint64   rx_frames
    uint64   rx_missing
    uint64   rx_dup
    uint64   rx_reorder
    uint64   tx_bytes
    uint64   rx_bytes
    
    # --- (선택) 타임스탬프/채널 ---
    time     stamp              # 드라이버 publish 시각 (header 뜨겁게 안 쓸 때)
    uint8    channel            # app_channel_t 값 그대로 (VIDEO0 등)
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new LinkMetrics(null);
    if (msg.socket_id !== undefined) {
      resolved.socket_id = msg.socket_id;
    }
    else {
      resolved.socket_id = 0
    }

    if (msg.label !== undefined) {
      resolved.label = msg.label;
    }
    else {
      resolved.label = ''
    }

    if (msg.tx_bps !== undefined) {
      resolved.tx_bps = msg.tx_bps;
    }
    else {
      resolved.tx_bps = 0.0
    }

    if (msg.rx_bps !== undefined) {
      resolved.rx_bps = msg.rx_bps;
    }
    else {
      resolved.rx_bps = 0.0
    }

    if (msg.tx_frames_delta !== undefined) {
      resolved.tx_frames_delta = msg.tx_frames_delta;
    }
    else {
      resolved.tx_frames_delta = 0
    }

    if (msg.rx_frames_delta !== undefined) {
      resolved.rx_frames_delta = msg.rx_frames_delta;
    }
    else {
      resolved.rx_frames_delta = 0
    }

    if (msg.rx_missing_delta !== undefined) {
      resolved.rx_missing_delta = msg.rx_missing_delta;
    }
    else {
      resolved.rx_missing_delta = 0
    }

    if (msg.rx_dup_delta !== undefined) {
      resolved.rx_dup_delta = msg.rx_dup_delta;
    }
    else {
      resolved.rx_dup_delta = 0
    }

    if (msg.rx_reorder_delta !== undefined) {
      resolved.rx_reorder_delta = msg.rx_reorder_delta;
    }
    else {
      resolved.rx_reorder_delta = 0
    }

    if (msg.pdr_rx !== undefined) {
      resolved.pdr_rx = msg.pdr_rx;
    }
    else {
      resolved.pdr_rx = 0.0
    }

    if (msg.tx_frames !== undefined) {
      resolved.tx_frames = msg.tx_frames;
    }
    else {
      resolved.tx_frames = 0
    }

    if (msg.rx_frames !== undefined) {
      resolved.rx_frames = msg.rx_frames;
    }
    else {
      resolved.rx_frames = 0
    }

    if (msg.rx_missing !== undefined) {
      resolved.rx_missing = msg.rx_missing;
    }
    else {
      resolved.rx_missing = 0
    }

    if (msg.rx_dup !== undefined) {
      resolved.rx_dup = msg.rx_dup;
    }
    else {
      resolved.rx_dup = 0
    }

    if (msg.rx_reorder !== undefined) {
      resolved.rx_reorder = msg.rx_reorder;
    }
    else {
      resolved.rx_reorder = 0
    }

    if (msg.tx_bytes !== undefined) {
      resolved.tx_bytes = msg.tx_bytes;
    }
    else {
      resolved.tx_bytes = 0
    }

    if (msg.rx_bytes !== undefined) {
      resolved.rx_bytes = msg.rx_bytes;
    }
    else {
      resolved.rx_bytes = 0
    }

    if (msg.stamp !== undefined) {
      resolved.stamp = msg.stamp;
    }
    else {
      resolved.stamp = {secs: 0, nsecs: 0}
    }

    if (msg.channel !== undefined) {
      resolved.channel = msg.channel;
    }
    else {
      resolved.channel = 0
    }

    return resolved;
    }
};

module.exports = LinkMetrics;
