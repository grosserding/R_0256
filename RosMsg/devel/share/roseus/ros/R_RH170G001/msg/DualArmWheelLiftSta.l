;; Auto-generated. Do not edit!


(when (boundp 'R_RH170G001::DualArmWheelLiftSta)
  (if (not (find-package "R_RH170G001"))
    (make-package "R_RH170G001"))
  (shadow 'DualArmWheelLiftSta (find-package "R_RH170G001")))
(unless (find-package "R_RH170G001::DUALARMWHEELLIFTSTA")
  (make-package "R_RH170G001::DUALARMWHEELLIFTSTA"))

(in-package "ROS")
;;//! \htmlinclude DualArmWheelLiftSta.msg.html


(defclass R_RH170G001::DualArmWheelLiftSta
  :super ros::object
  :slots (_devReady _hands _headRotPitch _headRotYaw _bodyRotYaw _liftPosZ _agvVelX _agvRotZ _lHandAngle _rHandAngle ))

(defmethod R_RH170G001::DualArmWheelLiftSta
  (:init
   (&key
    ((:devReady __devReady) nil)
    ((:hands __hands) (instance R_RH170G001::HandMotionState :init))
    ((:headRotPitch __headRotPitch) 0.0)
    ((:headRotYaw __headRotYaw) 0.0)
    ((:bodyRotYaw __bodyRotYaw) 0.0)
    ((:liftPosZ __liftPosZ) 0.0)
    ((:agvVelX __agvVelX) 0.0)
    ((:agvRotZ __agvRotZ) 0.0)
    ((:lHandAngle __lHandAngle) (make-array 6 :initial-element 0.0 :element-type :float))
    ((:rHandAngle __rHandAngle) (make-array 6 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _devReady __devReady)
   (setq _hands __hands)
   (setq _headRotPitch (float __headRotPitch))
   (setq _headRotYaw (float __headRotYaw))
   (setq _bodyRotYaw (float __bodyRotYaw))
   (setq _liftPosZ (float __liftPosZ))
   (setq _agvVelX (float __agvVelX))
   (setq _agvRotZ (float __agvRotZ))
   (setq _lHandAngle __lHandAngle)
   (setq _rHandAngle __rHandAngle)
   self)
  (:devReady
   (&optional (__devReady :null))
   (if (not (eq __devReady :null)) (setq _devReady __devReady)) _devReady)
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
  (:headRotYaw
   (&optional __headRotYaw)
   (if __headRotYaw (setq _headRotYaw __headRotYaw)) _headRotYaw)
  (:bodyRotYaw
   (&optional __bodyRotYaw)
   (if __bodyRotYaw (setq _bodyRotYaw __bodyRotYaw)) _bodyRotYaw)
  (:liftPosZ
   (&optional __liftPosZ)
   (if __liftPosZ (setq _liftPosZ __liftPosZ)) _liftPosZ)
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
    ;; bool _devReady
    1
    ;; R_RH170G001/HandMotionState _hands
    (send _hands :serialization-length)
    ;; float32 _headRotPitch
    4
    ;; float32 _headRotYaw
    4
    ;; float32 _bodyRotYaw
    4
    ;; float32 _liftPosZ
    4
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
     ;; bool _devReady
       (if _devReady (write-byte -1 s) (write-byte 0 s))
     ;; R_RH170G001/HandMotionState _hands
       (send _hands :serialize s)
     ;; float32 _headRotPitch
       (sys::poke _headRotPitch (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _headRotYaw
       (sys::poke _headRotYaw (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _bodyRotYaw
       (sys::poke _bodyRotYaw (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _liftPosZ
       (sys::poke _liftPosZ (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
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
   ;; bool _devReady
     (setq _devReady (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; R_RH170G001/HandMotionState _hands
     (send _hands :deserialize buf ptr-) (incf ptr- (send _hands :serialization-length))
   ;; float32 _headRotPitch
     (setq _headRotPitch (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _headRotYaw
     (setq _headRotYaw (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _bodyRotYaw
     (setq _bodyRotYaw (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _liftPosZ
     (setq _liftPosZ (sys::peek buf ptr- :float)) (incf ptr- 4)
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

(setf (get R_RH170G001::DualArmWheelLiftSta :md5sum-) "5a3dad9644d6c8b0963deb4b6c1f3e4b")
(setf (get R_RH170G001::DualArmWheelLiftSta :datatype-) "R_RH170G001/DualArmWheelLiftSta")
(setf (get R_RH170G001::DualArmWheelLiftSta :definition-)
      "bool devReady
HandMotionState hands
float32 headRotPitch
float32 headRotYaw
float32 bodyRotYaw
float32 liftPosZ
float32 agvVelX
float32 agvRotZ
float32[6] lHandAngle
float32[6] rHandAngle

================================================================================
MSG: R_RH170G001/HandMotionState
Header head_msg
float32[7] lJPos
float32[7] rJPos
float32[7] lJVel
float32[7] rJVel
float32[7] lJCurr
float32[7] rJCurr
uint16[7] lJErr
uint16[7] rJErr
uint16[7] lJsta
uint16[7] rJsta
float32[6] lForceTorq
float32[6] rForceTorq
uint16 lHandSta
uint16 rHandSta
uint16 lCrawSta
uint16 rCrawSta
uint16 lPumpSta
uint16 rPumpSta
uint16 lGpista
uint16 rGpista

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



(provide :R_RH170G001/DualArmWheelLiftSta "5a3dad9644d6c8b0963deb4b6c1f3e4b")


