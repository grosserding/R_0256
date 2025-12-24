;; Auto-generated. Do not edit!


(when (boundp 'R_RH170G001::DualArmWheelLiftTgt)
  (if (not (find-package "R_RH170G001"))
    (make-package "R_RH170G001"))
  (shadow 'DualArmWheelLiftTgt (find-package "R_RH170G001")))
(unless (find-package "R_RH170G001::DUALARMWHEELLIFTTGT")
  (make-package "R_RH170G001::DUALARMWHEELLIFTTGT"))

(in-package "ROS")
;;//! \htmlinclude DualArmWheelLiftTgt.msg.html


(defclass R_RH170G001::DualArmWheelLiftTgt
  :super ros::object
  :slots (_hands _headRotPitch _headRotPitchSpd _headRotPitchMode _headRotSpd _headRotYaw _headRotYawMode _bodyRotYaw _bodyRotSpd _bodyRotYawMode _liftPosZ _liftPosZSpd _liftPosZMode _agvVelX _agvRotZ _lHandAngle _rHandAngle ))

(defmethod R_RH170G001::DualArmWheelLiftTgt
  (:init
   (&key
    ((:hands __hands) (instance R_RH170G001::HandMotionTgt :init))
    ((:headRotPitch __headRotPitch) 0.0)
    ((:headRotPitchSpd __headRotPitchSpd) 0.0)
    ((:headRotPitchMode __headRotPitchMode) 0)
    ((:headRotSpd __headRotSpd) 0.0)
    ((:headRotYaw __headRotYaw) 0.0)
    ((:headRotYawMode __headRotYawMode) 0)
    ((:bodyRotYaw __bodyRotYaw) 0.0)
    ((:bodyRotSpd __bodyRotSpd) 0.0)
    ((:bodyRotYawMode __bodyRotYawMode) 0)
    ((:liftPosZ __liftPosZ) 0.0)
    ((:liftPosZSpd __liftPosZSpd) 0.0)
    ((:liftPosZMode __liftPosZMode) 0)
    ((:agvVelX __agvVelX) 0.0)
    ((:agvRotZ __agvRotZ) 0.0)
    ((:lHandAngle __lHandAngle) (make-array 6 :initial-element 0.0 :element-type :float))
    ((:rHandAngle __rHandAngle) (make-array 6 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _hands __hands)
   (setq _headRotPitch (float __headRotPitch))
   (setq _headRotPitchSpd (float __headRotPitchSpd))
   (setq _headRotPitchMode (round __headRotPitchMode))
   (setq _headRotSpd (float __headRotSpd))
   (setq _headRotYaw (float __headRotYaw))
   (setq _headRotYawMode (round __headRotYawMode))
   (setq _bodyRotYaw (float __bodyRotYaw))
   (setq _bodyRotSpd (float __bodyRotSpd))
   (setq _bodyRotYawMode (round __bodyRotYawMode))
   (setq _liftPosZ (float __liftPosZ))
   (setq _liftPosZSpd (float __liftPosZSpd))
   (setq _liftPosZMode (round __liftPosZMode))
   (setq _agvVelX (float __agvVelX))
   (setq _agvRotZ (float __agvRotZ))
   (setq _lHandAngle __lHandAngle)
   (setq _rHandAngle __rHandAngle)
   self)
  (:hands
   (&rest __hands)
   (if (keywordp (car __hands))
       (send* _hands __hands)
     (progn
       (if __hands (setq _hands (car __hands)))
       _hands)))
  (:headRotPitch
   (&optional __headRotPitch)
   (if __headRotPitch (setq _headRotPitch __headRotPitch)) _headRotPitch)
  (:headRotPitchSpd
   (&optional __headRotPitchSpd)
   (if __headRotPitchSpd (setq _headRotPitchSpd __headRotPitchSpd)) _headRotPitchSpd)
  (:headRotPitchMode
   (&optional __headRotPitchMode)
   (if __headRotPitchMode (setq _headRotPitchMode __headRotPitchMode)) _headRotPitchMode)
  (:headRotSpd
   (&optional __headRotSpd)
   (if __headRotSpd (setq _headRotSpd __headRotSpd)) _headRotSpd)
  (:headRotYaw
   (&optional __headRotYaw)
   (if __headRotYaw (setq _headRotYaw __headRotYaw)) _headRotYaw)
  (:headRotYawMode
   (&optional __headRotYawMode)
   (if __headRotYawMode (setq _headRotYawMode __headRotYawMode)) _headRotYawMode)
  (:bodyRotYaw
   (&optional __bodyRotYaw)
   (if __bodyRotYaw (setq _bodyRotYaw __bodyRotYaw)) _bodyRotYaw)
  (:bodyRotSpd
   (&optional __bodyRotSpd)
   (if __bodyRotSpd (setq _bodyRotSpd __bodyRotSpd)) _bodyRotSpd)
  (:bodyRotYawMode
   (&optional __bodyRotYawMode)
   (if __bodyRotYawMode (setq _bodyRotYawMode __bodyRotYawMode)) _bodyRotYawMode)
  (:liftPosZ
   (&optional __liftPosZ)
   (if __liftPosZ (setq _liftPosZ __liftPosZ)) _liftPosZ)
  (:liftPosZSpd
   (&optional __liftPosZSpd)
   (if __liftPosZSpd (setq _liftPosZSpd __liftPosZSpd)) _liftPosZSpd)
  (:liftPosZMode
   (&optional __liftPosZMode)
   (if __liftPosZMode (setq _liftPosZMode __liftPosZMode)) _liftPosZMode)
  (:agvVelX
   (&optional __agvVelX)
   (if __agvVelX (setq _agvVelX __agvVelX)) _agvVelX)
  (:agvRotZ
   (&optional __agvRotZ)
   (if __agvRotZ (setq _agvRotZ __agvRotZ)) _agvRotZ)
  (:lHandAngle
   (&optional __lHandAngle)
   (if __lHandAngle (setq _lHandAngle __lHandAngle)) _lHandAngle)
  (:rHandAngle
   (&optional __rHandAngle)
   (if __rHandAngle (setq _rHandAngle __rHandAngle)) _rHandAngle)
  (:serialization-length
   ()
   (+
    ;; R_RH170G001/HandMotionTgt _hands
    (send _hands :serialization-length)
    ;; float32 _headRotPitch
    4
    ;; float32 _headRotPitchSpd
    4
    ;; int8 _headRotPitchMode
    1
    ;; float32 _headRotSpd
    4
    ;; float32 _headRotYaw
    4
    ;; int8 _headRotYawMode
    1
    ;; float32 _bodyRotYaw
    4
    ;; float32 _bodyRotSpd
    4
    ;; int8 _bodyRotYawMode
    1
    ;; float32 _liftPosZ
    4
    ;; float32 _liftPosZSpd
    4
    ;; int8 _liftPosZMode
    1
    ;; float32 _agvVelX
    4
    ;; float32 _agvRotZ
    4
    ;; float32[6] _lHandAngle
    (* 4    6)
    ;; float32[6] _rHandAngle
    (* 4    6)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; R_RH170G001/HandMotionTgt _hands
       (send _hands :serialize s)
     ;; float32 _headRotPitch
       (sys::poke _headRotPitch (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _headRotPitchSpd
       (sys::poke _headRotPitchSpd (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; int8 _headRotPitchMode
       (write-byte _headRotPitchMode s)
     ;; float32 _headRotSpd
       (sys::poke _headRotSpd (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _headRotYaw
       (sys::poke _headRotYaw (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; int8 _headRotYawMode
       (write-byte _headRotYawMode s)
     ;; float32 _bodyRotYaw
       (sys::poke _bodyRotYaw (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _bodyRotSpd
       (sys::poke _bodyRotSpd (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; int8 _bodyRotYawMode
       (write-byte _bodyRotYawMode s)
     ;; float32 _liftPosZ
       (sys::poke _liftPosZ (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _liftPosZSpd
       (sys::poke _liftPosZSpd (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; int8 _liftPosZMode
       (write-byte _liftPosZMode s)
     ;; float32 _agvVelX
       (sys::poke _agvVelX (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _agvRotZ
       (sys::poke _agvRotZ (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32[6] _lHandAngle
     (dotimes (i 6)
       (sys::poke (elt _lHandAngle i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[6] _rHandAngle
     (dotimes (i 6)
       (sys::poke (elt _rHandAngle i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; R_RH170G001/HandMotionTgt _hands
     (send _hands :deserialize buf ptr-) (incf ptr- (send _hands :serialization-length))
   ;; float32 _headRotPitch
     (setq _headRotPitch (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _headRotPitchSpd
     (setq _headRotPitchSpd (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; int8 _headRotPitchMode
     (setq _headRotPitchMode (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _headRotPitchMode 127) (setq _headRotPitchMode (- _headRotPitchMode 256)))
   ;; float32 _headRotSpd
     (setq _headRotSpd (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _headRotYaw
     (setq _headRotYaw (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; int8 _headRotYawMode
     (setq _headRotYawMode (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _headRotYawMode 127) (setq _headRotYawMode (- _headRotYawMode 256)))
   ;; float32 _bodyRotYaw
     (setq _bodyRotYaw (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _bodyRotSpd
     (setq _bodyRotSpd (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; int8 _bodyRotYawMode
     (setq _bodyRotYawMode (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _bodyRotYawMode 127) (setq _bodyRotYawMode (- _bodyRotYawMode 256)))
   ;; float32 _liftPosZ
     (setq _liftPosZ (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _liftPosZSpd
     (setq _liftPosZSpd (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; int8 _liftPosZMode
     (setq _liftPosZMode (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _liftPosZMode 127) (setq _liftPosZMode (- _liftPosZMode 256)))
   ;; float32 _agvVelX
     (setq _agvVelX (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _agvRotZ
     (setq _agvRotZ (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32[6] _lHandAngle
   (dotimes (i (length _lHandAngle))
     (setf (elt _lHandAngle i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     )
   ;; float32[6] _rHandAngle
   (dotimes (i (length _rHandAngle))
     (setf (elt _rHandAngle i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     )
   ;;
   self)
  )

(setf (get R_RH170G001::DualArmWheelLiftTgt :md5sum-) "4b8e31a848116f568488e55681c57d81")
(setf (get R_RH170G001::DualArmWheelLiftTgt :datatype-) "R_RH170G001/DualArmWheelLiftTgt")
(setf (get R_RH170G001::DualArmWheelLiftTgt :definition-)
      "HandMotionTgt hands
float32 headRotPitch
float32 headRotPitchSpd
int8 headRotPitchMode
float32 headRotSpd
float32 headRotYaw
int8 headRotYawMode
float32 bodyRotYaw
float32 bodyRotSpd
int8 bodyRotYawMode
float32 liftPosZ
float32 liftPosZSpd
int8 liftPosZMode
float32 agvVelX
float32 agvRotZ
float32[6] lHandAngle
float32[6] rHandAngle

================================================================================
MSG: R_RH170G001/HandMotionTgt
Header head_msg
float32[7] lJPosRef
float32[7] rJPosRef
uint16[7] lJcmd
uint16[7] rJcmd
uint16 lHandCmd
uint16 rHandCmd
uint16 lCrawCmd
uint16 rCrawCmd
uint16 lPumpCmd
uint16 rPumpCmd
uint16 lGpout
uint16 rGpout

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



(provide :R_RH170G001/DualArmWheelLiftTgt "4b8e31a848116f568488e55681c57d81")


