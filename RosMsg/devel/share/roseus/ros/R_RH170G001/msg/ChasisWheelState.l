;; Auto-generated. Do not edit!


(when (boundp 'R_RH170G001::ChasisWheelState)
  (if (not (find-package "R_RH170G001"))
    (make-package "R_RH170G001"))
  (shadow 'ChasisWheelState (find-package "R_RH170G001")))
(unless (find-package "R_RH170G001::CHASISWHEELSTATE")
  (make-package "R_RH170G001::CHASISWHEELSTATE"))

(in-package "ROS")
;;//! \htmlinclude ChasisWheelState.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass R_RH170G001::ChasisWheelState
  :super ros::object
  :slots (_head_msg _bms _bmsLeadAcid _quickStop _collisionF _collisionB _speed _angularSpeed _pos _motorPos _motorStaSpeed ))

(defmethod R_RH170G001::ChasisWheelState
  (:init
   (&key
    ((:head_msg __head_msg) (instance std_msgs::Header :init))
    ((:bms __bms) (instance R_RH170G001::BMSOutputReg :init))
    ((:bmsLeadAcid __bmsLeadAcid) (instance R_RH170G001::BMSLeadAcidOutputReg :init))
    ((:quickStop __quickStop) nil)
    ((:collisionF __collisionF) nil)
    ((:collisionB __collisionB) nil)
    ((:speed __speed) 0.0)
    ((:angularSpeed __angularSpeed) 0.0)
    ((:pos __pos) 0.0)
    ((:motorPos __motorPos) (make-array 2 :initial-element 0.0 :element-type :float))
    ((:motorStaSpeed __motorStaSpeed) (make-array 2 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _head_msg __head_msg)
   (setq _bms __bms)
   (setq _bmsLeadAcid __bmsLeadAcid)
   (setq _quickStop __quickStop)
   (setq _collisionF __collisionF)
   (setq _collisionB __collisionB)
   (setq _speed (float __speed))
   (setq _angularSpeed (float __angularSpeed))
   (setq _pos (float __pos))
   (setq _motorPos __motorPos)
   (setq _motorStaSpeed __motorStaSpeed)
   self)
  (:head_msg
   (&rest __head_msg)
   (if (keywordp (car __head_msg))
       (send* _head_msg __head_msg)
     (progn
       (if __head_msg (setq _head_msg (car __head_msg)))
       _head_msg)))
  (:bms
   (&rest __bms)
   (if (keywordp (car __bms))
       (send* _bms __bms)
     (progn
       (if __bms (setq _bms (car __bms)))
       _bms)))
  (:bmsLeadAcid
   (&rest __bmsLeadAcid)
   (if (keywordp (car __bmsLeadAcid))
       (send* _bmsLeadAcid __bmsLeadAcid)
     (progn
       (if __bmsLeadAcid (setq _bmsLeadAcid (car __bmsLeadAcid)))
       _bmsLeadAcid)))
  (:quickStop
   (&optional (__quickStop :null))
   (if (not (eq __quickStop :null)) (setq _quickStop __quickStop)) _quickStop)
  (:collisionF
   (&optional (__collisionF :null))
   (if (not (eq __collisionF :null)) (setq _collisionF __collisionF)) _collisionF)
  (:collisionB
   (&optional (__collisionB :null))
   (if (not (eq __collisionB :null)) (setq _collisionB __collisionB)) _collisionB)
  (:speed
   (&optional __speed)
   (if __speed (setq _speed __speed)) _speed)
  (:angularSpeed
   (&optional __angularSpeed)
   (if __angularSpeed (setq _angularSpeed __angularSpeed)) _angularSpeed)
  (:pos
   (&optional __pos)
   (if __pos (setq _pos __pos)) _pos)
  (:motorPos
   (&optional __motorPos)
   (if __motorPos (setq _motorPos __motorPos)) _motorPos)
  (:motorStaSpeed
   (&optional __motorStaSpeed)
   (if __motorStaSpeed (setq _motorStaSpeed __motorStaSpeed)) _motorStaSpeed)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _head_msg
    (send _head_msg :serialization-length)
    ;; R_RH170G001/BMSOutputReg _bms
    (send _bms :serialization-length)
    ;; R_RH170G001/BMSLeadAcidOutputReg _bmsLeadAcid
    (send _bmsLeadAcid :serialization-length)
    ;; bool _quickStop
    1
    ;; bool _collisionF
    1
    ;; bool _collisionB
    1
    ;; float32 _speed
    4
    ;; float32 _angularSpeed
    4
    ;; float32 _pos
    4
    ;; float32[2] _motorPos
    (* 4    2)
    ;; float32[2] _motorStaSpeed
    (* 4    2)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _head_msg
       (send _head_msg :serialize s)
     ;; R_RH170G001/BMSOutputReg _bms
       (send _bms :serialize s)
     ;; R_RH170G001/BMSLeadAcidOutputReg _bmsLeadAcid
       (send _bmsLeadAcid :serialize s)
     ;; bool _quickStop
       (if _quickStop (write-byte -1 s) (write-byte 0 s))
     ;; bool _collisionF
       (if _collisionF (write-byte -1 s) (write-byte 0 s))
     ;; bool _collisionB
       (if _collisionB (write-byte -1 s) (write-byte 0 s))
     ;; float32 _speed
       (sys::poke _speed (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _angularSpeed
       (sys::poke _angularSpeed (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _pos
       (sys::poke _pos (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32[2] _motorPos
     (dotimes (i 2)
       (sys::poke (elt _motorPos i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[2] _motorStaSpeed
     (dotimes (i 2)
       (sys::poke (elt _motorStaSpeed i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _head_msg
     (send _head_msg :deserialize buf ptr-) (incf ptr- (send _head_msg :serialization-length))
   ;; R_RH170G001/BMSOutputReg _bms
     (send _bms :deserialize buf ptr-) (incf ptr- (send _bms :serialization-length))
   ;; R_RH170G001/BMSLeadAcidOutputReg _bmsLeadAcid
     (send _bmsLeadAcid :deserialize buf ptr-) (incf ptr- (send _bmsLeadAcid :serialization-length))
   ;; bool _quickStop
     (setq _quickStop (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _collisionF
     (setq _collisionF (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _collisionB
     (setq _collisionB (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; float32 _speed
     (setq _speed (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _angularSpeed
     (setq _angularSpeed (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _pos
     (setq _pos (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32[2] _motorPos
   (dotimes (i (length _motorPos))
     (setf (elt _motorPos i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     )
   ;; float32[2] _motorStaSpeed
   (dotimes (i (length _motorStaSpeed))
     (setf (elt _motorStaSpeed i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     )
   ;;
   self)
  )

(setf (get R_RH170G001::ChasisWheelState :md5sum-) "2cb02106efef344ae3c1a83aa42afc70")
(setf (get R_RH170G001::ChasisWheelState :datatype-) "R_RH170G001/ChasisWheelState")
(setf (get R_RH170G001::ChasisWheelState :definition-)
      "Header head_msg
BMSOutputReg bms
BMSLeadAcidOutputReg bmsLeadAcid
bool quickStop
bool collisionF
bool collisionB
float32 speed
float32 angularSpeed
float32 pos
float32[2] motorPos
float32[2] motorStaSpeed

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

================================================================================
MSG: R_RH170G001/BMSOutputReg
uint32 batChargeStus
int16 current
uint16 maxVol #mV
uint16 minVol
uint16 totalVol
int8 maxTemp
int8 minTemp
uint16 cycles
uint16 curBattery
uint16 totalBattery
uint8 reserved

================================================================================
MSG: R_RH170G001/BMSLeadAcidOutputReg
uint8 curPctofBattary
float32 totalVol
float32 curBattary
float32 current
uint32 leftTime

")



(provide :R_RH170G001/ChasisWheelState "2cb02106efef344ae3c1a83aa42afc70")


