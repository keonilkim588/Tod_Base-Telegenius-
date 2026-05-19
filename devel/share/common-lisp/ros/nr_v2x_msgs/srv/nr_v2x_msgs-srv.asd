
(cl:in-package :asdf)

(defsystem "nr_v2x_msgs-srv"
  :depends-on (:roslisp-msg-protocol :roslisp-utils )
  :components ((:file "_package")
    (:file "V2XConfig" :depends-on ("_package_V2XConfig"))
    (:file "_package_V2XConfig" :depends-on ("_package"))
    (:file "Wsr" :depends-on ("_package_Wsr"))
    (:file "_package_Wsr" :depends-on ("_package"))
  ))