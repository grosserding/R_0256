;; Auto-generated. Do not edit!


(when (boundp 'R_RH170G001::HandTarget)
  (if (not (find-package "R_RH170G001"))
    (make-package "R_RH170G001"))
  (shadow 'HandTarget (find-package "R_RH170G001")))
(unless (find-package "R_RH170G001::HANDTARGET")
  (make-package "R_RH170G001::HANDTARGET"))

(in-package "ROS")
;;//! \htmlinclude HandTarget.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass R_RH170G001::HandTarget
  :super ros::object
  :slots (_head_msg _enable _emgs _reqGrep _grepItemType _bodyImuQ4 ))

(defmethod R_RH170G001::HandTarget
  (:init
   (&key
    ((:head_msg __head_msg) (instance std_msgs::Header :init))
    ((:enable __enable) 0)
    ((:emgs __emgs) 0)
    ((:reqGrep __reqGrep) 0)
    ((:grepItemType __grepItemType) 0)
    ((:bodyImuQ4 __bodyImuQ4) (make-array 4 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _head_msg __head_msg)
   (setq _enable (round __enable))
   (setq _emgs (round __emgs))
   (setq _reqGrep (round __reqGrep))
   (setq _grepItemType (round __grepItemType))
   (setq _bodyImuQ4 __bodyImuQ4)
   self)
  (:head_msg
   (&rest __head_msg)
   (if (keywordp (car __head_msg))
       (send* _head_msg __head_msg)
     (progn
       (if __head_msg (setq _head_msg (car __head_msg)))
       _head_msg)))
  (:enable
   (&optional __enable)
   (if __enable (setq _enable __enable)) _enable)
  (:emgs
   (&optional __emgs)
   (if __emgs (setq _emgs __emgs)) _emgs)
  (:reqGrep
   (&optional __reqGrep)
   (if __reqGrep (setq _reqGrep __reqGrep)) _reqGrep)
  (:grepItemType
   (&optional __grepItemType)
   (if __grepItemType (setq _grepItemType __grepItemType)) _grepItemType)
  (:bodyImuQ4
   (&optional __bodyImuQ4)
   (if __bodyImuQ4 (setq _bodyImuQ4 __bodyImuQ4)) _bodyImuQ4)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _head_msg
    (send _head_msg :serialization-length)
    ;; int8 _enable
    1
    ;; int8 _emgs
    1
    ;; int8 _reqGrep
    1
    ;; int32 _grepItemType
    4
    ;; float32[4] _bodyImuQ4
    (* 4    4)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _head_msg
       (send _head_msg :serialize s)
     ;; int8 _enable
       (write-byte _enable s)
     ;; int8 _emgs
       (write-byte _emgs s)
     ;; int8 _reqGrep
       (write-byte _reqGrep s)
     ;; int32 _grepItemType
       (write-long _grepItemType s)
     ;; float32[4] _bodyImuQ4
     (dotimes (i 4)
       (sys::poke (elt _bodyImuQ4 i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _head_msg
     (send _head_msg :deserialize buf ptr-) (incf ptr- (send _head_msg :serialization-length))
   ;; int8 _enable
     (setq _enable (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _enable 127) (setq _enable (- _enable 256)))
   ;; int8 _emgs
     (setq _emgs (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _emgs 127) (setq _emgs (- _emgs 256)))
   ;; int8 _reqGrep
     (setq _reqGrep (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _reqGrep 127) (setq _reqGrep (- _reqGrep 256)))
   ;; int32 _grepItemType
     (setq _grepItemType (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; float32[4] _bodyImuQ4
   (dotimes (i (length _bodyImuQ4))
     (setf (elt _bodyImuQ4 i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     )
   ;;
   self)
  )

(setf (get R_RH170G001::HandTarget :md5sum-) "8b870188f4b410532b754587bc23d598")
(setf (get R_RH170G001::HandTarget :datatype-) "R_RH170G001/HandTarget")
(setf (get R_RH170G001::HandTarget :definition-)
      "Header head_msg
int8 enable 
int8 emgs
int8 reqGrep
int32 grepItemType
float32[4] bodyImuQ4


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



(provide :R_RH170G001/HandTarget "8b870188f4b410532b754587bc23d598")


