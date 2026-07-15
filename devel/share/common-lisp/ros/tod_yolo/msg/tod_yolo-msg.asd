
(cl:in-package :asdf)

(defsystem "tod_yolo-msg"
  :depends-on (:roslisp-msg-protocol :roslisp-utils :std_msgs-msg
)
  :components ((:file "_package")
    (:file "BoundingBox" :depends-on ("_package_BoundingBox"))
    (:file "_package_BoundingBox" :depends-on ("_package"))
    (:file "BoundingBoxes" :depends-on ("_package_BoundingBoxes"))
    (:file "_package_BoundingBoxes" :depends-on ("_package"))
    (:file "DetectionGPS" :depends-on ("_package_DetectionGPS"))
    (:file "_package_DetectionGPS" :depends-on ("_package"))
    (:file "DetectionsGPS" :depends-on ("_package_DetectionsGPS"))
    (:file "_package_DetectionsGPS" :depends-on ("_package"))
  ))