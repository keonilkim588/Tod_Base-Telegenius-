// Auto-generated. Do not edit!

// (in-package tcpip_msgs.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let udp_socket = require('./udp_socket.js');
let tcp_socket = require('./tcp_socket.js');
let tcp_server = require('./tcp_server.js');
let tcp_client = require('./tcp_client.js');
let LinkMetrics = require('./LinkMetrics.js');

//-----------------------------------------------------------

class status {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.udp_sockets = null;
      this.tcp_sockets = null;
      this.tcp_servers = null;
      this.tcp_clients = null;
      this.socket_metrics = null;
    }
    else {
      if (initObj.hasOwnProperty('udp_sockets')) {
        this.udp_sockets = initObj.udp_sockets
      }
      else {
        this.udp_sockets = [];
      }
      if (initObj.hasOwnProperty('tcp_sockets')) {
        this.tcp_sockets = initObj.tcp_sockets
      }
      else {
        this.tcp_sockets = [];
      }
      if (initObj.hasOwnProperty('tcp_servers')) {
        this.tcp_servers = initObj.tcp_servers
      }
      else {
        this.tcp_servers = [];
      }
      if (initObj.hasOwnProperty('tcp_clients')) {
        this.tcp_clients = initObj.tcp_clients
      }
      else {
        this.tcp_clients = [];
      }
      if (initObj.hasOwnProperty('socket_metrics')) {
        this.socket_metrics = initObj.socket_metrics
      }
      else {
        this.socket_metrics = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type status
    // Serialize message field [udp_sockets]
    // Serialize the length for message field [udp_sockets]
    bufferOffset = _serializer.uint32(obj.udp_sockets.length, buffer, bufferOffset);
    obj.udp_sockets.forEach((val) => {
      bufferOffset = udp_socket.serialize(val, buffer, bufferOffset);
    });
    // Serialize message field [tcp_sockets]
    // Serialize the length for message field [tcp_sockets]
    bufferOffset = _serializer.uint32(obj.tcp_sockets.length, buffer, bufferOffset);
    obj.tcp_sockets.forEach((val) => {
      bufferOffset = tcp_socket.serialize(val, buffer, bufferOffset);
    });
    // Serialize message field [tcp_servers]
    // Serialize the length for message field [tcp_servers]
    bufferOffset = _serializer.uint32(obj.tcp_servers.length, buffer, bufferOffset);
    obj.tcp_servers.forEach((val) => {
      bufferOffset = tcp_server.serialize(val, buffer, bufferOffset);
    });
    // Serialize message field [tcp_clients]
    // Serialize the length for message field [tcp_clients]
    bufferOffset = _serializer.uint32(obj.tcp_clients.length, buffer, bufferOffset);
    obj.tcp_clients.forEach((val) => {
      bufferOffset = tcp_client.serialize(val, buffer, bufferOffset);
    });
    // Serialize message field [socket_metrics]
    // Serialize the length for message field [socket_metrics]
    bufferOffset = _serializer.uint32(obj.socket_metrics.length, buffer, bufferOffset);
    obj.socket_metrics.forEach((val) => {
      bufferOffset = LinkMetrics.serialize(val, buffer, bufferOffset);
    });
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type status
    let len;
    let data = new status(null);
    // Deserialize message field [udp_sockets]
    // Deserialize array length for message field [udp_sockets]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.udp_sockets = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.udp_sockets[i] = udp_socket.deserialize(buffer, bufferOffset)
    }
    // Deserialize message field [tcp_sockets]
    // Deserialize array length for message field [tcp_sockets]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.tcp_sockets = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.tcp_sockets[i] = tcp_socket.deserialize(buffer, bufferOffset)
    }
    // Deserialize message field [tcp_servers]
    // Deserialize array length for message field [tcp_servers]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.tcp_servers = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.tcp_servers[i] = tcp_server.deserialize(buffer, bufferOffset)
    }
    // Deserialize message field [tcp_clients]
    // Deserialize array length for message field [tcp_clients]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.tcp_clients = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.tcp_clients[i] = tcp_client.deserialize(buffer, bufferOffset)
    }
    // Deserialize message field [socket_metrics]
    // Deserialize array length for message field [socket_metrics]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.socket_metrics = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.socket_metrics[i] = LinkMetrics.deserialize(buffer, bufferOffset)
    }
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += 10 * object.udp_sockets.length;
    length += 16 * object.tcp_sockets.length;
    length += 10 * object.tcp_servers.length;
    length += 16 * object.tcp_clients.length;
    object.socket_metrics.forEach((val) => {
      length += LinkMetrics.getMessageSize(val);
    });
    return length + 20;
  }

  static datatype() {
    // Returns string type for a message object
    return 'tcpip_msgs/status';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '3feee220345c524fb936fd10ccb289a3';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Describes the current status of the driver's sockets and servers.
    
    udp_socket[]    udp_sockets     # The list of open UDP sockets.
    tcp_socket[]    tcp_sockets     # The list of open TCP sockets.
    
    tcp_server[]    tcp_servers     # The list of active TCP servers.
    tcp_client[]    tcp_clients     # The list of active TCP clients.
    
    LinkMetrics[] socket_metrics
    ================================================================================
    MSG: tcpip_msgs/udp_socket
    # Describes an open UDP socket.
    
    uint32      id                  # The unique ID of the socket.
    endpoint    local_endpoint      # The local endpoint the socket is bound to.
    ================================================================================
    MSG: tcpip_msgs/endpoint
    # Describes a network endpoint.
    
    uint8[4]    ip          # The IP address of the endpoint.
    uint16      port        # The port of the endpoint.
    ================================================================================
    MSG: tcpip_msgs/tcp_socket
    # Describes an open TCP socket.
    
    uint32      id                  # The unique ID of the socket.
    endpoint    local_endpoint      # The local endpoint the socket is bound to.
    endpoint    remote_endpoint     # The remote endpoint the socket is connected to.
    ================================================================================
    MSG: tcpip_msgs/tcp_server
    # Describes an active TCP server.
    
    uint32      id                  # The unique ID of the server.
    endpoint    local_endpoint      # The local endpoint that the server is bound to.
    ================================================================================
    MSG: tcpip_msgs/tcp_client
    # Describes an TCP client waiting for connection.
    
    uint32      id                  # The unique ID of the client.
    endpoint    local_endpoint      # The local endpoint that the client is bound to.
    endpoint    remote_endpoint     # The remote endpoint that the client is attempting to connect to.
    ================================================================================
    MSG: tcpip_msgs/LinkMetrics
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
    const resolved = new status(null);
    if (msg.udp_sockets !== undefined) {
      resolved.udp_sockets = new Array(msg.udp_sockets.length);
      for (let i = 0; i < resolved.udp_sockets.length; ++i) {
        resolved.udp_sockets[i] = udp_socket.Resolve(msg.udp_sockets[i]);
      }
    }
    else {
      resolved.udp_sockets = []
    }

    if (msg.tcp_sockets !== undefined) {
      resolved.tcp_sockets = new Array(msg.tcp_sockets.length);
      for (let i = 0; i < resolved.tcp_sockets.length; ++i) {
        resolved.tcp_sockets[i] = tcp_socket.Resolve(msg.tcp_sockets[i]);
      }
    }
    else {
      resolved.tcp_sockets = []
    }

    if (msg.tcp_servers !== undefined) {
      resolved.tcp_servers = new Array(msg.tcp_servers.length);
      for (let i = 0; i < resolved.tcp_servers.length; ++i) {
        resolved.tcp_servers[i] = tcp_server.Resolve(msg.tcp_servers[i]);
      }
    }
    else {
      resolved.tcp_servers = []
    }

    if (msg.tcp_clients !== undefined) {
      resolved.tcp_clients = new Array(msg.tcp_clients.length);
      for (let i = 0; i < resolved.tcp_clients.length; ++i) {
        resolved.tcp_clients[i] = tcp_client.Resolve(msg.tcp_clients[i]);
      }
    }
    else {
      resolved.tcp_clients = []
    }

    if (msg.socket_metrics !== undefined) {
      resolved.socket_metrics = new Array(msg.socket_metrics.length);
      for (let i = 0; i < resolved.socket_metrics.length; ++i) {
        resolved.socket_metrics[i] = LinkMetrics.Resolve(msg.socket_metrics[i]);
      }
    }
    else {
      resolved.socket_metrics = []
    }

    return resolved;
    }
};

module.exports = status;
