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

class ControlUnitStatus {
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
    // Serializes a message object of type ControlUnitStatus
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
    // Serialize message field [cpu_temp]
    bufferOffset = _serializer.int8(obj.cpu_temp, buffer, bufferOffset);
    // Serialize message field [peri_temp]
    bufferOffset = _serializer.int8(obj.peri_temp, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type ControlUnitStatus
    let len;
    let data = new ControlUnitStatus(null);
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
    // Deserialize message field [cpu_temp]
    data.cpu_temp = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [peri_temp]
    data.peri_temp = _deserializer.int8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    return length + 20;
  }

  static datatype() {
    // Returns string type for a message object
    return 'nr_v2x_msgs/ControlUnitStatus';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '92014336cc8b282b69dd71a84a2ce0ae';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # nr_v2x_msgs/ControlUnitStatus.msg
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
    
    std_msgs/Header header
    
    uint8  dev_type                      # =22
    uint8  tx_rx
    uint32 dev_id
    uint16 hw_ver
    uint16 sw_ver
    uint64 device_timestamp
    
    int8   cpu_temp                      # V2만 존재, 아니면 NO_MEASURE
    int8   peri_temp
    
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
    const resolved = new ControlUnitStatus(null);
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
ControlUnitStatus.Constants = {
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

module.exports = ControlUnitStatus;
