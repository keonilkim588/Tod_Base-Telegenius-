;; Auto-generated. Do not edit!


(when (boundp 'tcpip_msgs::status)
  (if (not (find-package "TCPIP_MSGS"))
    (make-package "TCPIP_MSGS"))
  (shadow 'status (find-package "TCPIP_MSGS")))
(unless (find-package "TCPIP_MSGS::STATUS")
  (make-package "TCPIP_MSGS::STATUS"))

(in-package "ROS")
;;//! \htmlinclude status.msg.html


(defclass tcpip_msgs::status
  :super ros::object
  :slots (_udp_sockets _tcp_sockets _tcp_servers _tcp_clients _socket_metrics ))

(defmethod tcpip_msgs::status
  (:init
   (&key
    ((:udp_sockets __udp_sockets) ())
    ((:tcp_sockets __tcp_sockets) ())
    ((:tcp_servers __tcp_servers) ())
    ((:tcp_clients __tcp_clients) ())
    ((:socket_metrics __socket_metrics) ())
    )
   (send-super :init)
   (setq _udp_sockets __udp_sockets)
   (setq _tcp_sockets __tcp_sockets)
   (setq _tcp_servers __tcp_servers)
   (setq _tcp_clients __tcp_clients)
   (setq _socket_metrics __socket_metrics)
   self)
  (:udp_sockets
   (&rest __udp_sockets)
   (if (keywordp (car __udp_sockets))
       (send* _udp_sockets __udp_sockets)
     (progn
       (if __udp_sockets (setq _udp_sockets (car __udp_sockets)))
       _udp_sockets)))
  (:tcp_sockets
   (&rest __tcp_sockets)
   (if (keywordp (car __tcp_sockets))
       (send* _tcp_sockets __tcp_sockets)
     (progn
       (if __tcp_sockets (setq _tcp_sockets (car __tcp_sockets)))
       _tcp_sockets)))
  (:tcp_servers
   (&rest __tcp_servers)
   (if (keywordp (car __tcp_servers))
       (send* _tcp_servers __tcp_servers)
     (progn
       (if __tcp_servers (setq _tcp_servers (car __tcp_servers)))
       _tcp_servers)))
  (:tcp_clients
   (&rest __tcp_clients)
   (if (keywordp (car __tcp_clients))
       (send* _tcp_clients __tcp_clients)
     (progn
       (if __tcp_clients (setq _tcp_clients (car __tcp_clients)))
       _tcp_clients)))
  (:socket_metrics
   (&rest __socket_metrics)
   (if (keywordp (car __socket_metrics))
       (send* _socket_metrics __socket_metrics)
     (progn
       (if __socket_metrics (setq _socket_metrics (car __socket_metrics)))
       _socket_metrics)))
  (:serialization-length
   ()
   (+
    ;; tcpip_msgs/udp_socket[] _udp_sockets
    (apply #'+ (send-all _udp_sockets :serialization-length)) 4
    ;; tcpip_msgs/tcp_socket[] _tcp_sockets
    (apply #'+ (send-all _tcp_sockets :serialization-length)) 4
    ;; tcpip_msgs/tcp_server[] _tcp_servers
    (apply #'+ (send-all _tcp_servers :serialization-length)) 4
    ;; tcpip_msgs/tcp_client[] _tcp_clients
    (apply #'+ (send-all _tcp_clients :serialization-length)) 4
    ;; tcpip_msgs/LinkMetrics[] _socket_metrics
    (apply #'+ (send-all _socket_metrics :serialization-length)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; tcpip_msgs/udp_socket[] _udp_sockets
     (write-long (length _udp_sockets) s)
     (dolist (elem _udp_sockets)
       (send elem :serialize s)
       )
     ;; tcpip_msgs/tcp_socket[] _tcp_sockets
     (write-long (length _tcp_sockets) s)
     (dolist (elem _tcp_sockets)
       (send elem :serialize s)
       )
     ;; tcpip_msgs/tcp_server[] _tcp_servers
     (write-long (length _tcp_servers) s)
     (dolist (elem _tcp_servers)
       (send elem :serialize s)
       )
     ;; tcpip_msgs/tcp_client[] _tcp_clients
     (write-long (length _tcp_clients) s)
     (dolist (elem _tcp_clients)
       (send elem :serialize s)
       )
     ;; tcpip_msgs/LinkMetrics[] _socket_metrics
     (write-long (length _socket_metrics) s)
     (dolist (elem _socket_metrics)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; tcpip_msgs/udp_socket[] _udp_sockets
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _udp_sockets (let (r) (dotimes (i n) (push (instance tcpip_msgs::udp_socket :init) r)) r))
     (dolist (elem- _udp_sockets)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;; tcpip_msgs/tcp_socket[] _tcp_sockets
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _tcp_sockets (let (r) (dotimes (i n) (push (instance tcpip_msgs::tcp_socket :init) r)) r))
     (dolist (elem- _tcp_sockets)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;; tcpip_msgs/tcp_server[] _tcp_servers
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _tcp_servers (let (r) (dotimes (i n) (push (instance tcpip_msgs::tcp_server :init) r)) r))
     (dolist (elem- _tcp_servers)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;; tcpip_msgs/tcp_client[] _tcp_clients
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _tcp_clients (let (r) (dotimes (i n) (push (instance tcpip_msgs::tcp_client :init) r)) r))
     (dolist (elem- _tcp_clients)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;; tcpip_msgs/LinkMetrics[] _socket_metrics
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _socket_metrics (let (r) (dotimes (i n) (push (instance tcpip_msgs::LinkMetrics :init) r)) r))
     (dolist (elem- _socket_metrics)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;;
   self)
  )

(setf (get tcpip_msgs::status :md5sum-) "3feee220345c524fb936fd10ccb289a3")
(setf (get tcpip_msgs::status :datatype-) "tcpip_msgs/status")
(setf (get tcpip_msgs::status :definition-)
      "# Describes the current status of the driver's sockets and servers.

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
string   label              # 예: \"TCP#3/VIDEO0\", socket_t::label()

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

")



(provide :tcpip_msgs/status "3feee220345c524fb936fd10ccb289a3")


