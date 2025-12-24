;; Auto-generated. Do not edit!


(when (boundp 'R_RH170G001::ChasisWheelTarget)
  (if (not (find-package "R_RH170G001"))
    (make-package "R_RH170G001"))
  (shadow 'ChasisWheelTarget (find-package "R_RH170G001")))
(unless (find-package "R_RH170G001::CHASISWHEELTARGET")
  (make-package "R_RH170G001::CHASISWHEELTARGET"))

(in-package "ROS")
;;//! \htmlinclude ChasisWheelTarget.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass R_RH170G001::ChasisWheelTarget
  :super ros::object
  :slots (_head_msg _lambRgbw _resetErr _rgbwCmdFlg _contactor _speed _angularSpeed _alarmCmdFlag ))

(defmethod R_RH170G001::ChasisWheelTarget
  (:init
   (&key
    ((:head_msg __head_msg) (instance std_msgs::Header :init))
    ((:lambRgbw __lambRgbw) (make-array 4 :initial-element 0 :element-type :integer))
    ((:resetErr __resetErr) nil)
    ((:rgbwCmdFlg __rgbwCmdFlg) nil)
    ((:contactor __contactor) nil)
    ((:speed __speed) 0.0)
    ((:angularSpeed __angularSpeed) 0.0)
    ((:alarmCmdFlag __alarmCmdFlag) nil)
    )
   (send-super :init)
   (setq _head_msg __head_msg)
   (setq _lambRgbw __lambRgbw)
   (setq _resetErr __resetErr)
   (setq _rgbwCmdFlg __rgbwCmdFlg)
   (setq _contactor __contactor)
   (setq _speed (float __speed))
   (setq _angularSpeed (float __angularSpeed))
   (setq _alarmCmdFlag __alarmCmdFlag)
   self)
  (:head_msg
   (&rest __head_msg)
   (if (keywordp (car __head_msg))
       (send* _head_msg __head_msg)
     (progn
       (if __head_msg (setq _head_msg (car __head_msg)))
       _head_msg)))
  (:lambRgbw
   (&optional __lambRgbw)
   (if __lambRgbw (setq _lambRgbw __lambRgbw)) _lambRgbw)
  (:resetErr
   (&optional (__resetErr :null))
   (if (not (eq __resetErr :null)) (setq _resetErr __resetErr)) _resetErr)
  (:rgbwCmdFlg
   (&optional (__rgbwCmdFlg :null))
   (if (not (eq __rgbwCmdFlg :null)) (setq _rgbwCmdFlg __rgbwCmdFlg)) _rgbwCmdFlg)
  (:contactor
   (&optional (__contactor :null))
   (if (not (eq __contactor :null)) (setq _contactor __contactor)) _contactor)
  (:speed
   (&optional __speed)
   (if __speed (setq _speed __speed)) _speed)
  (:angularSpeed
   (&optional __angularSpeed)
   (if __angularSpeed (setq _angularSpeed __angularSpeed)) _angularSpeed)
  (:alarmCmdFlag
   (&optional (__alarmCmdFlag :null))
   (if (not (eq __alarmCmdFlag :null)) (setq _alarmCmdFlag __alarmCmdFlag)) _alarmCmdFlag)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _head_msg
    (send _head_msg :serialization-length)
    ;; uint32[4] _lambRgbw
    (* 4    4)
    ;; bool _resetErr
    1
    ;; bool _rgbwCmdFlg
    1
    ;; bool _contactor
    1
    ;; float32 _speed
    4
    ;; float32 _angularSpeed
    4
    ;; bool _alarmCmdFlag
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _head_msg
       (send _head_msg :serialize s)
     ;; uint32[4] _lambRgbw
     (dotimes (i 4)
       (write-long (elt _lambRgbw i) s)
       )
     ;; bool _resetErr
       (if _resetErr (write-byte -1 s) (write-byte 0 s))
     ;; bool _rgbwCmdFlg
       (if _rgbwCmdFlg (write-byte -1 s) (write-byte 0 s))
     ;; bool _contactor
       (if _contactor (write-byte -1 s) (write-byte 0 s))
     ;; float32 _speed
       (sys::poke _speed (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _angularSpeed
       (sys::poke _angularSpeed (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; bool _alarmCmdFlag
       (if _alarmCmdFlag (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _head_msg
     (send _head_msg :deserialize buf ptr-) (incf ptr- (send _head_msg :serialization-length))
   ;; uint32[4] _lambRgbw
   (dotimes (i (length _lambRgbw))
     (setf (elt _lambRgbw i) (sys::peek buf ptr- :integer)) (incf ptr- 4)
     )
   ;; bool _resetErr
     (setq _resetErr (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _rgbwCmdFlg
     (setq _rgbwCmdFlg (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _contactor
     (setq _contactor (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; float32 _speed
     (setq _speed (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _angularSpeed
     (setq _angularSpeed (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; bool _alarmCmdFlag
     (setq _alarmCmdFlag (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(setf (get R_RH170G001::ChasisWheelTarget :md5sum-) "5ef65f6e6f04c240855361a6061ed1b8")
(setf (get R_RH170G001::ChasisWheelTarget :datatype-) "R_RH170G001/ChasisWheelTarget")
(setf (get R_RH170G001::ChasisWheelTarget :definition-)
      "Header head_msg
uint32[4] lambRgbw
bool resetErr
bool rgbwCmdFlg
bool contactor
float32 speed 
float32 angularSpeed
bool alarmCmdFlag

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



(provide :R_RH170G001/ChasisWheelTarget "5ef65f6e6f04c240855361a6061ed1b8")


