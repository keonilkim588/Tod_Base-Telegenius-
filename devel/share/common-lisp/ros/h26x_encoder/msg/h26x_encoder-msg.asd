
(cl:in-package :asdf)

(defsystem "h26x_encoder-msg"
  :depends-on (:roslisp-msg-protocol :roslisp-utils :std_msgs-msg
)
  :components ((:file "_package")
    (:file "EncodedFrame" :depends-on ("_package_EncodedFrame"))
    (:file "_package_EncodedFrame" :depends-on ("_package"))
    (:file "EncodedFrameV2" :depends-on ("_package_EncodedFrameV2"))
    (:file "_package_EncodedFrameV2" :depends-on ("_package"))
    (:file "EncoderStats" :depends-on ("_package_EncoderStats"))
    (:file "_package_EncoderStats" :depends-on ("_package"))
    (:file "EncoderStatsV2" :depends-on ("_package_EncoderStatsV2"))
    (:file "_package_EncoderStatsV2" :depends-on ("_package"))
  ))