
(cl:in-package :asdf)

(defsystem "nr_v2x_msgs-msg"
  :depends-on (:roslisp-msg-protocol :roslisp-utils :std_msgs-msg
)
  :components ((:file "_package")
    (:file "CommUnitStatus" :depends-on ("_package_CommUnitStatus"))
    (:file "_package_CommUnitStatus" :depends-on ("_package"))
    (:file "ControlUnitStatus" :depends-on ("_package_ControlUnitStatus"))
    (:file "_package_ControlUnitStatus" :depends-on ("_package"))
    (:file "ModemRxStatus" :depends-on ("_package_ModemRxStatus"))
    (:file "_package_ModemRxStatus" :depends-on ("_package"))
    (:file "ModemTxStatus" :depends-on ("_package_ModemTxStatus"))
    (:file "_package_ModemTxStatus" :depends-on ("_package"))
    (:file "V2XDataBase" :depends-on ("_package_V2XDataBase"))
    (:file "_package_V2XDataBase" :depends-on ("_package"))
    (:file "V2XDataConfig" :depends-on ("_package_V2XDataConfig"))
    (:file "_package_V2XDataConfig" :depends-on ("_package"))
    (:file "V2XStat" :depends-on ("_package_V2XStat"))
    (:file "_package_V2XStat" :depends-on ("_package"))
  ))