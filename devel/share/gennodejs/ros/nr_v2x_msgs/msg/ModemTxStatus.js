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

class ModemTxStatus {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.dev_type = null;
      this.tx_rx = null;
      this.dev_id = null;
      this.hw_ver = null;
      this.sw_ver = null;
      this.device_timestamp = null;
      this.tx_power = null;
      this.freq = null;
      this.bandwidth = null;
      this.scs = null;
      this.mcs = null;
      this.latitude = null;
      this.longitude = null;
      this.cpu_temp = null;
      this.peri_temp = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('dev_type')) {
        this.dev_type = initObj.dev_type
      }
      else {
        this.dev_type = 0;
      }
      if (initObj.hasOwnProperty('tx_rx')) {
        this.tx_rx = initObj.tx_rx
      }
      else {
        this.tx_rx = 0;
      }
      if (initObj.hasOwnProperty('dev_id')) {
        this.dev_id = initObj.dev_id
      }
      else {
        this.dev_id = 0;
      }
      if (initObj.hasOwnProperty('hw_ver')) {
        this.hw_ver = initObj.hw_ver
      }
      else {
        this.hw_ver = 0;
      }
      if (initObj.hasOwnProperty('sw_ver')) {
        this.sw_ver = initObj.sw_ver
      }
      else {
        this.sw_ver = 0;
      }
      if (initObj.hasOwnProperty('device_timestamp')) {
        this.device_timestamp = initObj.device_timestamp
      }
      else {
        this.device_timestamp = 0;
      }
      if (initObj.hasOwnProperty('tx_power')) {
        this.tx_power = initObj.tx_power
      }
      else {
        this.tx_power = 0;
      }
      if (initObj.hasOwnProperty('freq')) {
        this.freq = initObj.freq
      }
      else {
        this.freq = 0;
      }
      if (initObj.hasOwnProperty('bandwidth')) {
        this.bandwidth = initObj.bandwidth
      }
      else {
        this.bandwidth = 0;
      }
      if (initObj.hasOwnProperty('scs')) {
        this.scs = initObj.scs
      }
      else {
        this.scs = 0;
      }
      if (initObj.hasOwnProperty('mcs')) {
        this.mcs = initObj.mcs
      }
      else {
        this.mcs = 0;
      }
      if (initObj.hasOwnProperty('latitude')) {
        this.latitude = initObj.latitude
      }
      else {
        this.latitude = 0;
      }
      if (initObj.hasOwnProperty('longitude')) {
        this.longitude = initObj.longitude
      }
      else {
        this.longitude = 0;
      }
      if (initObj.hasOwnProperty('cpu_temp')) {
        this.cpu_temp = initObj.cpu_temp
      }
      else {
        this.cpu_temp = 0;
      }
      if (initObj.hasOwnProperty('peri_temp')) {
        this.peri_temp = initObj.peri_temp
      }
      else {
        this.peri_temp = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type ModemTxStatus
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [dev_type]
    bufferOffset = _serializer.uint8(obj.dev_type, buffer, bufferOffset);
    // Serialize message field [tx_rx]
    bufferOffset = _serializer.uint8(obj.tx_rx, buffer, bufferOffset);
    // Serialize message field [dev_id]
    bufferOffset = _serializer.uint32(obj.dev_id, buffer, bufferOffset);
    // Serialize message field [hw_ver]
    bufferOffset = _serializer.uint16(obj.hw_ver, buffer, bufferOffset);
    // Serialize message field [sw_ver]
    bufferOffset = _serializer.uint16(obj.sw_ver, buffer, bufferOffset);
    // Serialize message field [device_timestamp]
    bufferOffset = _serializer.uint64(obj.device_timestamp, buffer, bufferOffset);
    // Serialize message field [tx_power]
    bufferOffset = _serializer.int8(obj.tx_power, buffer, bufferOffset);
    // Serialize message field [freq]
    bufferOffset = _serializer.uint16(obj.freq, buffer, bufferOffset);
    // Serialize message field [bandwidth]
    bufferOffset = _serializer.uint8(obj.bandwidth, buffer, bufferOffset);
    // Serialize message field [scs]
    bufferOffset = _serializer.uint8(obj.scs, buffer, bufferOffset);
    // Serialize message field [mcs]
    bufferOffset = _serializer.uint8(obj.mcs, buffer, bufferOffset);
    // Serialize message field [latitude]
    bufferOffset = _serializer.int32(obj.latitude, buffer, bufferOffset);
    // Serialize message field [longitude]
    bufferOffset = _serializer.int32(obj.longitude, buffer, bufferOffset);
    // Serialize message field [cpu_temp]
    bufferOffset = _serializer.int8(obj.cpu_temp, buffer, bufferOffset);
    // Serialize message field [peri_temp]
    bufferOffset = _serializer.int8(obj.peri_temp, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type ModemTxStatus
    let len;
    let data = new ModemTxStatus(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [dev_type]
    data.dev_type = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [tx_rx]
    data.tx_rx = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [dev_id]
    data.dev_id = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [hw_ver]
    data.hw_ver = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [sw_ver]
    data.sw_ver = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [device_timestamp]
    data.device_timestamp = _deserializer.uint64(buffer, bufferOffset);
    // Deserialize message field [tx_power]
    data.tx_power = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [freq]
    data.freq = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [bandwidth]
    data.bandwidth = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [scs]
    data.scs = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [mcs]
    data.mcs = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [latitude]
    data.latitude = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [longitude]
    data.longitude = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [cpu_temp]
    data.cpu_temp = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [peri_temp]
    data.peri_temp = _deserializer.int8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    return length + 34;
  }

  static datatype() {
    // Returns string type for a message object
    return 'nr_v2x_msgs/ModemTxStatus';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'aaf00a4d007f9c0b99384a335e0b5617';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # nr_v2x_msgs/ModemTxStatus.msg
    # --- constants (vendor spec) ---
    uint8 DEVTYPE_OBU_MODEM=10
    uint8 DEVTYPE_OBU=11
    uint8 DEVTYPE_RSU_MODEM=20
    uint8 DEVTYPE_RSU=21
    uint8 DEVTYPE_RSU_CONTROL=22
    
    uint8 TXRX_TX=0
    uint8 TXRX_RX=1
    
    int8  TEMPERATURE_NO_MEASURE=-128
    int8  TEMPERATURE_LIMIT_OVER=127
    int8  TEMPERATURE_LIMIT_BELOW=-127
    
    # --- common header ---
    std_msgs/Header header               # stamp=ROS 수신 시각
    
    # --- common fields from TLVC status ---
    uint8  dev_type                      # =10 or 20 here
    uint8  tx_rx                         # =0 (Tx)
    uint32 dev_id
    uint16 hw_ver
    uint16 sw_ver
    uint64 device_timestamp              # 장비 타임스탬프(be64→host)
    
    # --- modem TX specific (TLVC_STATUS_Tx_ModemUnit) ---
    int8   tx_power
    uint16 freq                          # 원 단위 그대로(벤더 스펙)
    uint8  bandwidth
    uint8  scs
    uint8  mcs
    int32  latitude                      # 원 데이터(예: 1e-7 deg scale라면 상위에서 변환)
    int32  longitude
    
    # --- V2 확장 프레임에서만 존재할 수 있는 항목 ---
    int8   cpu_temp                      # 없으면 TEMPERATURE_NO_MEASURE로 세팅
    int8   peri_temp                     # 없으면 TEMPERATURE_NO_MEASURE
    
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
    const resolved = new ModemTxStatus(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.dev_type !== undefined) {
      resolved.dev_type = msg.dev_type;
    }
    else {
      resolved.dev_type = 0
    }

    if (msg.tx_rx !== undefined) {
      resolved.tx_rx = msg.tx_rx;
    }
    else {
      resolved.tx_rx = 0
    }

    if (msg.dev_id !== undefined) {
      resolved.dev_id = msg.dev_id;
    }
    else {
      resolved.dev_id = 0
    }

    if (msg.hw_ver !== undefined) {
      resolved.hw_ver = msg.hw_ver;
    }
    else {
      resolved.hw_ver = 0
    }

    if (msg.sw_ver !== undefined) {
      resolved.sw_ver = msg.sw_ver;
    }
    else {
      resolved.sw_ver = 0
    }

    if (msg.device_timestamp !== undefined) {
      resolved.device_timestamp = msg.device_timestamp;
    }
    else {
      resolved.device_timestamp = 0
    }

    if (msg.tx_power !== undefined) {
      resolved.tx_power = msg.tx_power;
    }
    else {
      resolved.tx_power = 0
    }

    if (msg.freq !== undefined) {
      resolved.freq = msg.freq;
    }
    else {
      resolved.freq = 0
    }

    if (msg.bandwidth !== undefined) {
      resolved.bandwidth = msg.bandwidth;
    }
    else {
      resolved.bandwidth = 0
    }

    if (msg.scs !== undefined) {
      resolved.scs = msg.scs;
    }
    else {
      resolved.scs = 0
    }

    if (msg.mcs !== undefined) {
      resolved.mcs = msg.mcs;
    }
    else {
      resolved.mcs = 0
    }

    if (msg.latitude !== undefined) {
      resolved.latitude = msg.latitude;
    }
    else {
      resolved.latitude = 0
    }

    if (msg.longitude !== undefined) {
      resolved.longitude = msg.longitude;
    }
    else {
      resolved.longitude = 0
    }

    if (msg.cpu_temp !== undefined) {
      resolved.cpu_temp = msg.cpu_temp;
    }
    else {
      resolved.cpu_temp = 0
    }

    if (msg.peri_temp !== undefined) {
      resolved.peri_temp = msg.peri_temp;
    }
    else {
      resolved.peri_temp = 0
    }

    return resolved;
    }
};

// Constants for message
ModemTxStatus.Constants = {
  DEVTYPE_OBU_MODEM: 10,
  DEVTYPE_OBU: 11,
  DEVTYPE_RSU_MODEM: 20,
  DEVTYPE_RSU: 21,
  DEVTYPE_RSU_CONTROL: 22,
  TXRX_TX: 0,
  TXRX_RX: 1,
  TEMPERATURE_NO_MEASURE: -128,
  TEMPERATURE_LIMIT_OVER: 127,
  TEMPERATURE_LIMIT_BELOW: -127,
}

module.exports = ModemTxStatus;
