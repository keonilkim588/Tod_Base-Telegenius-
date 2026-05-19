
(cl:in-package :asdf)

(defsystem "tod_msgs-srv"
  :depends-on (:roslisp-msg-protocol :roslisp-utils )
  :components ((:file "_package")
    (:file "InputDevice" :depends-on ("_package_InputDevice"))
    (:file "_package_InputDevice" :depends-on ("_package"))
  ))