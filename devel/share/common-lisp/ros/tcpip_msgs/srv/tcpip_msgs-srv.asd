
(cl:in-package :asdf)

(defsystem "tcpip_msgs-srv"
  :depends-on (:roslisp-msg-protocol :roslisp-utils :tcpip_msgs-msg
)
  :components ((:file "_package")
    (:file "close_socket" :depends-on ("_package_close_socket"))
    (:file "_package_close_socket" :depends-on ("_package"))
    (:file "open_udp_socket" :depends-on ("_package_open_udp_socket"))
    (:file "_package_open_udp_socket" :depends-on ("_package"))
    (:file "resolve_ip" :depends-on ("_package_resolve_ip"))
    (:file "_package_resolve_ip" :depends-on ("_package"))
    (:file "send_tcp" :depends-on ("_package_send_tcp"))
    (:file "_package_send_tcp" :depends-on ("_package"))
    (:file "start_tcp_client" :depends-on ("_package_start_tcp_client"))
    (:file "_package_start_tcp_client" :depends-on ("_package"))
    (:file "start_tcp_server" :depends-on ("_package_start_tcp_server"))
    (:file "_package_start_tcp_server" :depends-on ("_package"))
    (:file "stop_tcp_client" :depends-on ("_package_stop_tcp_client"))
    (:file "_package_stop_tcp_client" :depends-on ("_package"))
    (:file "stop_tcp_server" :depends-on ("_package_stop_tcp_server"))
    (:file "_package_stop_tcp_server" :depends-on ("_package"))
  ))