;; Auto-generated. Do not edit!


(when (boundp 'R_RH170G001::devCtrl)
  (if (not (find-package "R_RH170G001"))
    (make-package "R_RH170G001"))
  (shadow 'devCtrl (find-package "R_RH170G001")))
(unless (find-package "R_RH170G001::DEVCTRL")
  (make-package "R_RH170G001::DEVCTRL"))

(in-package "ROS")
;;//! \htmlinclude devCtrl.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass R_RH170G001::devCtrl
  :super ros::object
  :slots (_head_msg _req_init _req_selfDiagnose _armMotroMode _legMotorMode _armMotionRefSel _legMotionRefSel ))

(defmethod R_RH170G001::devCtrl
  (:init
   (&key
    ((:head_msg __head_msg) (instance std_msgs::Header :init))
    ((:req_init __req_init) 0)
    ((:req_selfDiagnose __req_selfDiagnose) 0)
    ((:armMotroMode __armMotroMode) 0)
    ((:legMotorMode __legMotorMode) 0)
    ((:armMotionRefSel __armMotionRefSel) 0)
    ((:legMotionRefSel __legMotionRefSel) 0)
    )
   (send-super :init)
   (setq _head_msg __head_msg)
   (setq _req_init (round __req_init))
   (setq _req_selfDiagnose (round __req_selfDiagnose))
   (setq _armMotroMode (round __armMotroMode))
   (setq _legMotorMode (round __legMotorMode))
   (setq _armMotionRefSel (round __armMotionRefSel))
   (setq _legMotionRefSel (round __legMotionRefSel))
   self)
  (:head_msg
   (&rest __head_msg)
   (if (keywordp (car __head_msg))
       (send* _head_msg __head_msg)
     (progn
       (if __head_msg (setq _head_msg (car __head_msg)))
       _head_msg)))
  (:req_init
   (&optional __req_init)
   (if __req_init (setq _req_init __req_init)) _req_init)
  (:req_selfDiagnose
   (&optional __req_selfDiagnose)
   (if __req_selfDiagnose (setq _req_selfDiagnose __req_selfDiagnose)) _req_selfDiagnose)
  (:armMotroMode
   (&optional __armMotroMode)
   (if __armMotroMode (setq _armMotroMode __armMotroMode)) _armMotroMode)
  (:legMotorMode
   (&optional __legMotorMode)
   (if __legMotorMode (setq _legMotorMode __legMotorMode)) _legMotorMode)
  (:armMotionRefSel
   (&optional __armMotionRefSel)
   (if __armMotionRefSel (setq _armMotionRefSel __armMotionRefSel)) _armMotionRefSel)
  (:legMotionRefSel
   (&optional __legMotionRefSel)
   (if __legMotionRefSel (setq _legMotionRefSel __legMotionRefSel)) _legMotionRefSel)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _head_msg
    (send _head_msg :serialization-length)
    ;; int8 _req_init
    1
    ;; int8 _req_selfDiagnose
    1
    ;; int8 _armMotroMode
    1
    ;; int8 _legMotorMode
    1
    ;; int8 _armMotionRefSel
    1
    ;; int8 _legMotionRefSel
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _head_msg
       (send _head_msg :serialize s)
     ;; int8 _req_init
       (write-byte _req_init s)
     ;; int8 _req_selfDiagnose
       (write-byte _req_selfDiagnose s)
     ;; int8 _armMotroMode
       (write-byte _armMotroMode s)
     ;; int8 _legMotorMode
       (write-byte _legMotorMode s)
     ;; int8 _armMotionRefSel
       (write-byte _armMotionRefSel s)
     ;; int8 _legMotionRefSel
       (write-byte _legMotionRefSel s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _head_msg
     (send _head_msg :deserialize buf ptr-) (incf ptr- (send _head_msg :serialization-length))
   ;; int8 _req_init
     (setq _req_init (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _req_init 127) (setq _req_init (- _req_init 256)))
   ;; int8 _req_selfDiagnose
     (setq _req_selfDiagnose (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _req_selfDiagnose 127) (setq _req_selfDiagnose (- _req_selfDiagnose 256)))
   ;; int8 _armMotroMode
     (setq _armMotroMode (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _armMotroMode 127) (setq _armMotroMode (- _armMotroMode 256)))
   ;; int8 _legMotorMode
     (setq _legMotorMode (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _legMotorMode 127) (setq _legMotorMode (- _legMotorMode 256)))
   ;; int8 _armMotionRefSel
     (setq _armMotionRefSel (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _armMotionRefSel 127) (setq _armMotionRefSel (- _armMotionRefSel 256)))
   ;; int8 _legMotionRefSel
     (setq _legMotionRefSel (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _legMotionRefSel 127) (setq _legMotionRefSel (- _legMotionRefSel 256)))
   ;;
   self)
  )

(setf (get R_RH170G001::devCtrl :md5sum-) "d266cb3b0f11f6909c59204a308ab1a8")
(setf (get R_RH170G001::devCtrl :datatype-) "R_RH170G001/devCtrl")
(setf (get R_RH170G001::devCtrl :definition-)
      "Header head_msg
int8 req_init
int8 req_selfDiagnose
int8 armMotroMode
int8 legMotorMode
int8 armMotionRefSel
int8 legMotionRefSel


================================================================================
MSG: std_msgs/Header
# Standard metadata for higher-level stamped data types.
# This is generally used to communicate timestamped data 
# in a particular coordinate frame.
# 
# sequence ID: consecutively increasing ID 
uint32 seq
#Two-integer timestamp that is expressed as:
# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')
# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')
# time-handling sugar is provided by the client library
time stamp
#Frame this data is associated with
string frame_id

")



(provide :R_RH170G001/devCtrl "d266cb3b0f11f6909c59204a308ab1a8")


