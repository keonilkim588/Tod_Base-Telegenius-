; Auto-generated. Do not edit!


(cl:in-package tcpip_msgs-msg)


;//! \htmlinclude LinkMetrics.msg.html

(cl:defclass <LinkMetrics> (roslisp-msg-protocol:ros-message)
  ((socket_id
    :reader socket_id
    :initarg :socket_id
    :type cl:integer
    :initform 0)
   (label
    :reader label
    :initarg :label
    :type cl:string
    :initform "")
   (tx_bps
    :reader tx_bps
    :initarg :tx_bps
    :type cl:float
    :initform 0.0)
   (rx_bps
    :reader rx_bps
    :initarg :rx_bps
    :type cl:float
    :initform 0.0)
   (tx_frames_delta
    :reader tx_frames_delta
    :initarg :tx_frames_delta
    :type cl:integer
    :initform 0)
   (rx_frames_delta
    :reader rx_frames_delta
    :initarg :rx_frames_delta
    :type cl:integer
    :initform 0)
   (rx_missing_delta
    :reader rx_missing_delta
    :initarg :rx_missing_delta
    :type cl:integer
    :initform 0)
   (rx_dup_delta
    :reader rx_dup_delta
    :initarg :rx_dup_delta
    :type cl:integer
    :initform 0)
   (rx_reorder_delta
    :reader rx_reorder_delta
    :initarg :rx_reorder_delta
    :type cl:integer
    :initform 0)
   (pdr_rx
    :reader pdr_rx
    :initarg :pdr_rx
    :type cl:float
    :initform 0.0)
   (tx_frames
    :reader tx_frames
    :initarg :tx_frames
    :type cl:integer
    :initform 0)
   (rx_frames
    :reader rx_frames
    :initarg :rx_frames
    :type cl:integer
    :initform 0)
   (rx_missing
    :reader rx_missing
    :initarg :rx_missing
    :type cl:integer
    :initform 0)
   (rx_dup
    :reader rx_dup
    :initarg :rx_dup
    :type cl:integer
    :initform 0)
   (rx_reorder
    :reader rx_reorder
    :initarg :rx_reorder
    :type cl:integer
    :initform 0)
   (tx_bytes
    :reader tx_bytes
    :initarg :tx_bytes
    :type cl:integer
    :initform 0)
   (rx_bytes
    :reader rx_bytes
    :initarg :rx_bytes
    :type cl:integer
    :initform 0)
   (stamp
    :reader stamp
    :initarg :stamp
    :type cl:real
    :initform 0)
   (channel
    :reader channel
    :initarg :channel
    :type cl:fixnum
    :initform 0))
)

(cl:defclass LinkMetrics (<LinkMetrics>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LinkMetrics>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LinkMetrics)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tcpip_msgs-msg:<LinkMetrics> is deprecated: use tcpip_msgs-msg:LinkMetrics instead.")))

(cl:ensure-generic-function 'socket_id-val :lambda-list '(m))
(cl:defmethod socket_id-val ((m <LinkMetrics>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:socket_id-val is deprecated.  Use tcpip_msgs-msg:socket_id instead.")
  (socket_id m))

(cl:ensure-generic-function 'label-val :lambda-list '(m))
(cl:defmethod label-val ((m <LinkMetrics>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:label-val is deprecated.  Use tcpip_msgs-msg:label instead.")
  (label m))

(cl:ensure-generic-function 'tx_bps-val :lambda-list '(m))
(cl:defmethod tx_bps-val ((m <LinkMetrics>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:tx_bps-val is deprecated.  Use tcpip_msgs-msg:tx_bps instead.")
  (tx_bps m))

(cl:ensure-generic-function 'rx_bps-val :lambda-list '(m))
(cl:defmethod rx_bps-val ((m <LinkMetrics>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:rx_bps-val is deprecated.  Use tcpip_msgs-msg:rx_bps instead.")
  (rx_bps m))

(cl:ensure-generic-function 'tx_frames_delta-val :lambda-list '(m))
(cl:defmethod tx_frames_delta-val ((m <LinkMetrics>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:tx_frames_delta-val is deprecated.  Use tcpip_msgs-msg:tx_frames_delta instead.")
  (tx_frames_delta m))

(cl:ensure-generic-function 'rx_frames_delta-val :lambda-list '(m))
(cl:defmethod rx_frames_delta-val ((m <LinkMetrics>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:rx_frames_delta-val is deprecated.  Use tcpip_msgs-msg:rx_frames_delta instead.")
  (rx_frames_delta m))

(cl:ensure-generic-function 'rx_missing_delta-val :lambda-list '(m))
(cl:defmethod rx_missing_delta-val ((m <LinkMetrics>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:rx_missing_delta-val is deprecated.  Use tcpip_msgs-msg:rx_missing_delta instead.")
  (rx_missing_delta m))

(cl:ensure-generic-function 'rx_dup_delta-val :lambda-list '(m))
(cl:defmethod rx_dup_delta-val ((m <LinkMetrics>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:rx_dup_delta-val is deprecated.  Use tcpip_msgs-msg:rx_dup_delta instead.")
  (rx_dup_delta m))

(cl:ensure-generic-function 'rx_reorder_delta-val :lambda-list '(m))
(cl:defmethod rx_reorder_delta-val ((m <LinkMetrics>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:rx_reorder_delta-val is deprecated.  Use tcpip_msgs-msg:rx_reorder_delta instead.")
  (rx_reorder_delta m))

(cl:ensure-generic-function 'pdr_rx-val :lambda-list '(m))
(cl:defmethod pdr_rx-val ((m <LinkMetrics>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:pdr_rx-val is deprecated.  Use tcpip_msgs-msg:pdr_rx instead.")
  (pdr_rx m))

(cl:ensure-generic-function 'tx_frames-val :lambda-list '(m))
(cl:defmethod tx_frames-val ((m <LinkMetrics>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:tx_frames-val is deprecated.  Use tcpip_msgs-msg:tx_frames instead.")
  (tx_frames m))

(cl:ensure-generic-function 'rx_frames-val :lambda-list '(m))
(cl:defmethod rx_frames-val ((m <LinkMetrics>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:rx_frames-val is deprecated.  Use tcpip_msgs-msg:rx_frames instead.")
  (rx_frames m))

(cl:ensure-generic-function 'rx_missing-val :lambda-list '(m))
(cl:defmethod rx_missing-val ((m <LinkMetrics>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:rx_missing-val is deprecated.  Use tcpip_msgs-msg:rx_missing instead.")
  (rx_missing m))

(cl:ensure-generic-function 'rx_dup-val :lambda-list '(m))
(cl:defmethod rx_dup-val ((m <LinkMetrics>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:rx_dup-val is deprecated.  Use tcpip_msgs-msg:rx_dup instead.")
  (rx_dup m))

(cl:ensure-generic-function 'rx_reorder-val :lambda-list '(m))
(cl:defmethod rx_reorder-val ((m <LinkMetrics>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:rx_reorder-val is deprecated.  Use tcpip_msgs-msg:rx_reorder instead.")
  (rx_reorder m))

(cl:ensure-generic-function 'tx_bytes-val :lambda-list '(m))
(cl:defmethod tx_bytes-val ((m <LinkMetrics>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:tx_bytes-val is deprecated.  Use tcpip_msgs-msg:tx_bytes instead.")
  (tx_bytes m))

(cl:ensure-generic-function 'rx_bytes-val :lambda-list '(m))
(cl:defmethod rx_bytes-val ((m <LinkMetrics>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:rx_bytes-val is deprecated.  Use tcpip_msgs-msg:rx_bytes instead.")
  (rx_bytes m))

(cl:ensure-generic-function 'stamp-val :lambda-list '(m))
(cl:defmethod stamp-val ((m <LinkMetrics>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:stamp-val is deprecated.  Use tcpip_msgs-msg:stamp instead.")
  (stamp m))

(cl:ensure-generic-function 'channel-val :lambda-list '(m))
(cl:defmethod channel-val ((m <LinkMetrics>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tcpip_msgs-msg:channel-val is deprecated.  Use tcpip_msgs-msg:channel instead.")
  (channel m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LinkMetrics>) ostream)
  "Serializes a message object of type '<LinkMetrics>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'socket_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'socket_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'socket_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'socket_id)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'label))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'label))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'tx_bps))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'rx_bps))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'tx_frames_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'tx_frames_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'tx_frames_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'tx_frames_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'tx_frames_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'tx_frames_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'tx_frames_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'tx_frames_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rx_frames_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rx_frames_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'rx_frames_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'rx_frames_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'rx_frames_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'rx_frames_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'rx_frames_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'rx_frames_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rx_missing_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rx_missing_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'rx_missing_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'rx_missing_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'rx_missing_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'rx_missing_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'rx_missing_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'rx_missing_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rx_dup_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rx_dup_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'rx_dup_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'rx_dup_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'rx_dup_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'rx_dup_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'rx_dup_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'rx_dup_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rx_reorder_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rx_reorder_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'rx_reorder_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'rx_reorder_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'rx_reorder_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'rx_reorder_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'rx_reorder_delta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'rx_reorder_delta)) ostream)
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'pdr_rx))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'tx_frames)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'tx_frames)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'tx_frames)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'tx_frames)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'tx_frames)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'tx_frames)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'tx_frames)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'tx_frames)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rx_frames)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rx_frames)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'rx_frames)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'rx_frames)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'rx_frames)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'rx_frames)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'rx_frames)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'rx_frames)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rx_missing)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rx_missing)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'rx_missing)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'rx_missing)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'rx_missing)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'rx_missing)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'rx_missing)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'rx_missing)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rx_dup)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rx_dup)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'rx_dup)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'rx_dup)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'rx_dup)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'rx_dup)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'rx_dup)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'rx_dup)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rx_reorder)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rx_reorder)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'rx_reorder)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'rx_reorder)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'rx_reorder)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'rx_reorder)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'rx_reorder)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'rx_reorder)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'tx_bytes)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'tx_bytes)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'tx_bytes)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'tx_bytes)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'tx_bytes)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'tx_bytes)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'tx_bytes)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'tx_bytes)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rx_bytes)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rx_bytes)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'rx_bytes)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'rx_bytes)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'rx_bytes)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'rx_bytes)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'rx_bytes)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'rx_bytes)) ostream)
  (cl:let ((__sec (cl:floor (cl:slot-value msg 'stamp)))
        (__nsec (cl:round (cl:* 1e9 (cl:- (cl:slot-value msg 'stamp) (cl:floor (cl:slot-value msg 'stamp)))))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __sec) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __sec) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __sec) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __sec) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 0) __nsec) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __nsec) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __nsec) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __nsec) ostream))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'channel)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LinkMetrics>) istream)
  "Deserializes a message object of type '<LinkMetrics>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'socket_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'socket_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'socket_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'socket_id)) (cl:read-byte istream))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'label) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'label) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'tx_bps) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'rx_bps) (roslisp-utils:decode-double-float-bits bits)))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'tx_frames_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'tx_frames_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'tx_frames_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'tx_frames_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'tx_frames_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'tx_frames_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'tx_frames_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'tx_frames_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rx_frames_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rx_frames_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'rx_frames_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'rx_frames_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'rx_frames_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'rx_frames_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'rx_frames_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'rx_frames_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rx_missing_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rx_missing_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'rx_missing_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'rx_missing_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'rx_missing_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'rx_missing_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'rx_missing_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'rx_missing_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rx_dup_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rx_dup_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'rx_dup_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'rx_dup_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'rx_dup_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'rx_dup_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'rx_dup_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'rx_dup_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rx_reorder_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rx_reorder_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'rx_reorder_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'rx_reorder_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'rx_reorder_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'rx_reorder_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'rx_reorder_delta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'rx_reorder_delta)) (cl:read-byte istream))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'pdr_rx) (roslisp-utils:decode-double-float-bits bits)))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'tx_frames)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'tx_frames)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'tx_frames)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'tx_frames)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'tx_frames)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'tx_frames)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'tx_frames)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'tx_frames)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rx_frames)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rx_frames)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'rx_frames)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'rx_frames)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'rx_frames)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'rx_frames)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'rx_frames)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'rx_frames)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rx_missing)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rx_missing)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'rx_missing)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'rx_missing)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'rx_missing)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'rx_missing)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'rx_missing)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'rx_missing)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rx_dup)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rx_dup)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'rx_dup)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'rx_dup)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'rx_dup)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'rx_dup)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'rx_dup)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'rx_dup)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rx_reorder)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rx_reorder)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'rx_reorder)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'rx_reorder)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'rx_reorder)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'rx_reorder)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'rx_reorder)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'rx_reorder)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'tx_bytes)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'tx_bytes)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'tx_bytes)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'tx_bytes)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'tx_bytes)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'tx_bytes)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'tx_bytes)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'tx_bytes)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rx_bytes)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rx_bytes)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'rx_bytes)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'rx_bytes)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'rx_bytes)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'rx_bytes)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'rx_bytes)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'rx_bytes)) (cl:read-byte istream))
    (cl:let ((__sec 0) (__nsec 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __sec) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __sec) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __sec) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __sec) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 0) __nsec) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __nsec) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __nsec) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __nsec) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'stamp) (cl:+ (cl:coerce __sec 'cl:double-float) (cl:/ __nsec 1e9))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'channel)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LinkMetrics>)))
  "Returns string type for a message object of type '<LinkMetrics>"
  "tcpip_msgs/LinkMetrics")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LinkMetrics)))
  "Returns string type for a message object of type 'LinkMetrics"
  "tcpip_msgs/LinkMetrics")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LinkMetrics>)))
  "Returns md5sum for a message object of type '<LinkMetrics>"
  "e2381cb1b000e644fdd262c08bec60e4")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LinkMetrics)))
  "Returns md5sum for a message object of type 'LinkMetrics"
  "e2381cb1b000e644fdd262c08bec60e4")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LinkMetrics>)))
  "Returns full string definition for message of type '<LinkMetrics>"
  (cl:format cl:nil "# --- 식별/라벨 ---~%uint32   socket_id          # 드라이버 내부 map key (소켓 식별)~%string   label              # 예: \"TCP#3/VIDEO0\", socket_t::label()~%~%# --- window metrics (sample_and_reset_window() 결과) ---~%float64  tx_bps~%float64  rx_bps~%uint64   tx_frames_delta~%uint64   rx_frames_delta~%uint64   rx_missing_delta~%uint64   rx_dup_delta~%uint64   rx_reorder_delta~%float64  pdr_rx            # rx_frames_delta / (rx_frames_delta + rx_missing_delta)~%~%# --- cumulative metrics (총계) ---~%uint64   tx_frames~%uint64   rx_frames~%uint64   rx_missing~%uint64   rx_dup~%uint64   rx_reorder~%uint64   tx_bytes~%uint64   rx_bytes~%~%# --- (선택) 타임스탬프/채널 ---~%time     stamp              # 드라이버 publish 시각 (header 뜨겁게 안 쓸 때)~%uint8    channel            # app_channel_t 값 그대로 (VIDEO0 등)~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LinkMetrics)))
  "Returns full string definition for message of type 'LinkMetrics"
  (cl:format cl:nil "# --- 식별/라벨 ---~%uint32   socket_id          # 드라이버 내부 map key (소켓 식별)~%string   label              # 예: \"TCP#3/VIDEO0\", socket_t::label()~%~%# --- window metrics (sample_and_reset_window() 결과) ---~%float64  tx_bps~%float64  rx_bps~%uint64   tx_frames_delta~%uint64   rx_frames_delta~%uint64   rx_missing_delta~%uint64   rx_dup_delta~%uint64   rx_reorder_delta~%float64  pdr_rx            # rx_frames_delta / (rx_frames_delta + rx_missing_delta)~%~%# --- cumulative metrics (총계) ---~%uint64   tx_frames~%uint64   rx_frames~%uint64   rx_missing~%uint64   rx_dup~%uint64   rx_reorder~%uint64   tx_bytes~%uint64   rx_bytes~%~%# --- (선택) 타임스탬프/채널 ---~%time     stamp              # 드라이버 publish 시각 (header 뜨겁게 안 쓸 때)~%uint8    channel            # app_channel_t 값 그대로 (VIDEO0 등)~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LinkMetrics>))
  (cl:+ 0
     4
     4 (cl:length (cl:slot-value msg 'label))
     8
     8
     8
     8
     8
     8
     8
     8
     8
     8
     8
     8
     8
     8
     8
     8
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LinkMetrics>))
  "Converts a ROS message object to a list"
  (cl:list 'LinkMetrics
    (cl:cons ':socket_id (socket_id msg))
    (cl:cons ':label (label msg))
    (cl:cons ':tx_bps (tx_bps msg))
    (cl:cons ':rx_bps (rx_bps msg))
    (cl:cons ':tx_frames_delta (tx_frames_delta msg))
    (cl:cons ':rx_frames_delta (rx_frames_delta msg))
    (cl:cons ':rx_missing_delta (rx_missing_delta msg))
    (cl:cons ':rx_dup_delta (rx_dup_delta msg))
    (cl:cons ':rx_reorder_delta (rx_reorder_delta msg))
    (cl:cons ':pdr_rx (pdr_rx msg))
    (cl:cons ':tx_frames (tx_frames msg))
    (cl:cons ':rx_frames (rx_frames msg))
    (cl:cons ':rx_missing (rx_missing msg))
    (cl:cons ':rx_dup (rx_dup msg))
    (cl:cons ':rx_reorder (rx_reorder msg))
    (cl:cons ':tx_bytes (tx_bytes msg))
    (cl:cons ':rx_bytes (rx_bytes msg))
    (cl:cons ':stamp (stamp msg))
    (cl:cons ':channel (channel msg))
))
