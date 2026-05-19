// Auto-generated. Do not edit!

// (in-package tod_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class Weather {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.obs_time = null;
      this.temp_c = null;
      this.sky = null;
      this.pty = null;
      this.text = null;
    }
    else {
      if (initObj.hasOwnProperty('obs_time')) {
        this.obs_time = initObj.obs_time
      }
      else {
        this.obs_time = '';
      }
      if (initObj.hasOwnProperty('temp_c')) {
        this.temp_c = initObj.temp_c
      }
      else {
        this.temp_c = 0.0;
      }
      if (initObj.hasOwnProperty('sky')) {
        this.sky = initObj.sky
      }
      else {
        this.sky = 0;
      }
      if (initObj.hasOwnProperty('pty')) {
        this.pty = initObj.pty
      }
      else {
        this.pty = 0;
      }
      if (initObj.hasOwnProperty('text')) {
        this.text = initObj.text
      }
      else {
        this.text = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type Weather
    // Serialize message field [obs_time]
    bufferOffset = _serializer.string(obj.obs_time, buffer, bufferOffset);
    // Serialize message field [temp_c]
    bufferOffset = _serializer.float32(obj.temp_c, buffer, bufferOffset);
    // Serialize message field [sky]
    bufferOffset = _serializer.uint8(obj.sky, buffer, bufferOffset);
    // Serialize message field [pty]
    bufferOffset = _serializer.uint8(obj.pty, buffer, bufferOffset);
    // Serialize message field [text]
    bufferOffset = _serializer.string(obj.text, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type Weather
    let len;
    let data = new Weather(null);
    // Deserialize message field [obs_time]
    data.obs_time = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [temp_c]
    data.temp_c = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [sky]
    data.sky = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [pty]
    data.pty = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [text]
    data.text = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.obs_time);
    length += _getByteLength(object.text);
    return length + 14;
  }

  static datatype() {
    // Returns string type for a message object
    return 'tod_msgs/Weather';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '27e1e6ce4c7a9100644cfe7be28d4100';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string obs_time
    float32 temp_c
    uint8 sky              # 1:맑음 2:구름조금 3:구름많음 4:흐림
    uint8 pty              # 0:없음 1:비 2:비/눈 3:눈 4:소나기 ...
    string text            # "흐림 22°" 같이 표시용
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new Weather(null);
    if (msg.obs_time !== undefined) {
      resolved.obs_time = msg.obs_time;
    }
    else {
      resolved.obs_time = ''
    }

    if (msg.temp_c !== undefined) {
      resolved.temp_c = msg.temp_c;
    }
    else {
      resolved.temp_c = 0.0
    }

    if (msg.sky !== undefined) {
      resolved.sky = msg.sky;
    }
    else {
      resolved.sky = 0
    }

    if (msg.pty !== undefined) {
      resolved.pty = msg.pty;
    }
    else {
      resolved.pty = 0
    }

    if (msg.text !== undefined) {
      resolved.text = msg.text;
    }
    else {
      resolved.text = ''
    }

    return resolved;
    }
};

module.exports = Weather;
