; Auto-generated. Do not edit!


(cl:in-package tcpip_msgs-msg)


;//! \htmlinclude status.msg.html

(cl:defclass <status> (roslisp-msg-protocol:ros-message)
  ((udp_sockets
    :reader udp_sockets
    :initarg :udp_sockets
    :type (cl:vector tcpip_msgs-msg:udp_socket)
   :initform (cl:make-array 0 :element-type 'tcpip_msgs-msg:udp_socket :initial-element (cl:make-instance 'tcpip_msgs-msg:udp_socket)))
   (tcp_sockets
    :reader tcp_sockets
    :initarg :tcp_sockets
    :type (cl:vector tcpip_msgs-msg:tcp_socket)
   :initform (cl:make-array 0 :element-type 'tcpip_msgs-msg:tcp_socket :initial-element (cl:make-instance 'tcpip_msgs-msg:tcp_socket)))
   (tcp_servers
    :reader tcp_servers
    :initarg :tcp_servers
    :type (cl:vector tcpip_msgs-msg:tcp_server)
   :initform (cl:make-array 0 :element-type 'tcpip_msgs-msg:tcp_server :initial-element (cl:make-instance 'tcpip_msgs-msg:tcp_server)))
   (tcp_clients
    :reader tcp_clients
    :initarg :tcp_clients
    :type (cl:vector tcpip_msgs-msg:tcp_client)
   :initform (cl:make-array 0 :element-type 'tcpip_msgs-msg:tcp_client :initial-element (cl:make-instance 'tcpip_msgs-msg:tcp_client)))
   (socket_metrics
    :reader socket_metrics
    :initarg :socket_metrics
    :type (cl:vector tcpip_msgs-msg:LinkMetrics)
   :initform (cl:make-array 0 :element-type 'tcpip_msgs-msg:LinkMetrics :initial-element (cl:make-instance 'tcpip_msgs-msg:LinkMetrics))))
)

(cl:defclass status (<status>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <status>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'status)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-msg:<status> is deprecated: use tcpip_msgs-msg:status instead.")))

(cl:ensure-generic-function 'udp_sockets-val :lambda-list '(m))
(cl:defmethod udp_sockets-val ((m <status>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:udp_sockets-val is deprecated.  Use tcpip_msgs-msg:udp_sockets instead.")
  (udp_sockets m))

(cl:ensure-generic-function 'tcp_sockets-val :lambda-list '(m))
(cl:defmethod tcp_sockets-val ((m <status>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:tcp_sockets-val is deprecated.  Use tcpip_msgs-msg:tcp_sockets instead.")
  (tcp_sockets m))

(cl:ensure-generic-function 'tcp_servers-val :lambda-list '(m))
(cl:defmethod tcp_servers-val ((m <status>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:tcp_servers-val is deprecated.  Use tcpip_msgs-msg:tcp_servers instead.")
  (tcp_servers m))

(cl:ensure-generic-function 'tcp_clients-val :lambda-list '(m))
(cl:defmethod tcp_clients-val ((m <status>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:tcp_clients-val is deprecated.  Use tcpip_msgs-msg:tcp_clients instead.")
  (tcp_clients m))

(cl:ensure-generic-function 'socket_metrics-val :lambda-list '(m))
(cl:defmethod socket_metrics-val ((m <status>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:socket_metrics-val is deprecated.  Use tcpip_msgs-msg:socket_metrics instead.")
  (socket_metrics m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <status>) ostream)
  "Serializes a message object of type '<status>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'udp_sockets))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'udp_sockets))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'tcp_sockets))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'tcp_sockets))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'tcp_servers))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'tcp_servers))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'tcp_clients))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'tcp_clients))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'socket_metrics))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'socket_metrics))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <status>) istream)
  "Deserializes a message object of type '<status>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'udp_sockets) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'udp_sockets)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'tcpip_msgs-msg:udp_socket))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'tcp_sockets) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'tcp_sockets)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'tcpip_msgs-msg:tcp_socket))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'tcp_servers) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'tcp_servers)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'tcpip_msgs-msg:tcp_server))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'tcp_clients) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'tcp_clients)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'tcpip_msgs-msg:tcp_client))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'socket_metrics) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'socket_metrics)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'tcpip_msgs-msg:LinkMetrics))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<status>)))
  "Returns string type for a message object of type '<status>"
  "tcpip_msgs/status")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'status)))
  "Returns string type for a message object of type 'status"
  "tcpip_msgs/status")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<status>)))
  "Returns md5sum for a message object of type '<status>"
  "3feee220345c524fb936fd10ccb289a3")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'status)))
  "Returns md5sum for a message object of type 'status"
  "3feee220345c524fb936fd10ccb289a3")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<status>)))
  "Returns full string definition for message of type '<status>"
  (cl:format cl:nil "# Describes the current status of the driver's sockets and servers.~%~%udp_socket[]    udp_sockets     # The list of open UDP sockets.~%tcp_socket[]    tcp_sockets     # The list of open TCP sockets.~%~%tcp_server[]    tcp_servers     # The list of active TCP servers.~%tcp_client[]    tcp_clients     # The list of active TCP clients.~%~%LinkMetrics[] socket_metrics~%================================================================================~%MSG: tcpip_msgs/udp_socket~%# Describes an open UDP socket.~%~%uint32      id                  # The unique ID of the socket.~%endpoint    local_endpoint      # The local endpoint the socket is bound to.~%================================================================================~%MSG: tcpip_msgs/endpoint~%# Describes a network endpoint.~%~%uint8[4]    ip          # The IP address of the endpoint.~%uint16      port        # The port of the endpoint.~%================================================================================~%MSG: tcpip_msgs/tcp_socket~%# Describes an open TCP socket.~%~%uint32      id                  # The unique ID of the socket.~%endpoint    local_endpoint      # The local endpoint the socket is bound to.~%endpoint    remote_endpoint     # The remote endpoint the socket is connected to.~%================================================================================~%MSG: tcpip_msgs/tcp_server~%# Describes an active TCP server.~%~%uint32      id                  # The unique ID of the server.~%endpoint    local_endpoint      # The local endpoint that the server is bound to.~%================================================================================~%MSG: tcpip_msgs/tcp_client~%# Describes an TCP client waiting for connection.~%~%uint32      id                  # The unique ID of the client.~%endpoint    local_endpoint      # The local endpoint that the client is bound to.~%endpoint    remote_endpoint     # The remote endpoint that the client is attempting to connect to.~%================================================================================~%MSG: tcpip_msgs/LinkMetrics~%# --- 식별/라벨 ---~%uint32   socket_id          # 드라이버 내부 map key (소켓 식별)~%string   label              # 예: \"TCP#3/VIDEO0\", socket_t::label()~%~%# --- window metrics (sample_and_reset_window() 결과) ---~%float64  tx_bps~%float64  rx_bps~%uint64   tx_frames_delta~%uint64   rx_frames_delta~%uint64   rx_missing_delta~%uint64   rx_dup_delta~%uint64   rx_reorder_delta~%float64  pdr_rx            # rx_frames_delta / (rx_frames_delta + rx_missing_delta)~%~%# --- cumulative metrics (총계) ---~%uint64   tx_frames~%uint64   rx_frames~%uint64   rx_missing~%uint64   rx_dup~%uint64   rx_reorder~%uint64   tx_bytes~%uint64   rx_bytes~%~%# --- (선택) 타임스탬프/채널 ---~%time     stamp              # 드라이버 publish 시각 (header 뜨겁게 안 쓸 때)~%uint8    channel            # app_channel_t 값 그대로 (VIDEO0 등)~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'status)))
  "Returns full string definition for message of type 'status"
  (cl:format cl:nil "# Describes the current status of the driver's sockets and servers.~%~%udp_socket[]    udp_sockets     # The list of open UDP sockets.~%tcp_socket[]    tcp_sockets     # The list of open TCP sockets.~%~%tcp_server[]    tcp_servers     # The list of active TCP servers.~%tcp_client[]    tcp_clients     # The list of active TCP clients.~%~%LinkMetrics[] socket_metrics~%================================================================================~%MSG: tcpip_msgs/udp_socket~%# Describes an open UDP socket.~%~%uint32      id                  # The unique ID of the socket.~%endpoint    local_endpoint      # The local endpoint the socket is bound to.~%================================================================================~%MSG: tcpip_msgs/endpoint~%# Describes a network endpoint.~%~%uint8[4]    ip          # The IP address of the endpoint.~%uint16      port        # The port of the endpoint.~%================================================================================~%MSG: tcpip_msgs/tcp_socket~%# Describes an open TCP socket.~%~%uint32      id                  # The unique ID of the socket.~%endpoint    local_endpoint      # The local endpoint the socket is bound to.~%endpoint    remote_endpoint     # The remote endpoint the socket is connected to.~%================================================================================~%MSG: tcpip_msgs/tcp_server~%# Describes an active TCP server.~%~%uint32      id                  # The unique ID of the server.~%endpoint    local_endpoint      # The local endpoint that the server is bound to.~%================================================================================~%MSG: tcpip_msgs/tcp_client~%# Describes an TCP client waiting for connection.~%~%uint32      id                  # The unique ID of the client.~%endpoint    local_endpoint      # The local endpoint that the client is bound to.~%endpoint    remote_endpoint     # The remote endpoint that the client is attempting to connect to.~%================================================================================~%MSG: tcpip_msgs/LinkMetrics~%# --- 식별/라벨 ---~%uint32   socket_id          # 드라이버 내부 map key (소켓 식별)~%string   label              # 예: \"TCP#3/VIDEO0\", socket_t::label()~%~%# --- window metrics (sample_and_reset_window() 결과) ---~%float64  tx_bps~%float64  rx_bps~%uint64   tx_frames_delta~%uint64   rx_frames_delta~%uint64   rx_missing_delta~%uint64   rx_dup_delta~%uint64   rx_reorder_delta~%float64  pdr_rx            # rx_frames_delta / (rx_frames_delta + rx_missing_delta)~%~%# --- cumulative metrics (총계) ---~%uint64   tx_frames~%uint64   rx_frames~%uint64   rx_missing~%uint64   rx_dup~%uint64   rx_reorder~%uint64   tx_bytes~%uint64   rx_bytes~%~%# --- (선택) 타임스탬프/채널 ---~%time     stamp              # 드라이버 publish 시각 (header 뜨겁게 안 쓸 때)~%uint8    channel            # app_channel_t 값 그대로 (VIDEO0 등)~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <status>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'udp_sockets) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'tcp_sockets) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'tcp_servers) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'tcp_clients) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'socket_metrics) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <status>))
  "Converts a ROS message object to a list"
  (cl:list 'status
    (cl:cons ':udp_sockets (udp_sockets msg))
    (cl:cons ':tcp_sockets (tcp_sockets msg))
    (cl:cons ':tcp_servers (tcp_servers msg))
    (cl:cons ':tcp_clients (tcp_clients msg))
    (cl:cons ':socket_metrics (socket_metrics msg))
))
