;; Auto-generated. Do not edit!


(when (boundp 'R_RH170G001::LegCurrent)
  (if (not (find-package "R_RH170G001"))
    (make-package "R_RH170G001"))
  (shadow 'LegCurrent (find-package "R_RH170G001")))
(unless (find-package "R_RH170G001::LEGCURRENT")
  (make-package "R_RH170G001::LEGCURRENT"))

(in-package "ROS")
;;//! \htmlinclude LegCurrent.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass R_RH170G001::LegCurrent
  :super ros::object
  :slots (_head_msg _dev_online _motor_mode _motor_sta _joint _bodyImuQ4 _bodyImuAcc _bodyImuROT _ftSenL _ftSenR _isMotionPwrOn _isCtrlPwrOn _isPwrErr _isPwrCharging _pwrCurrent _pwrVoltage _pwrSocVolume ))

(defmethod R_RH170G001::LegCurrent
  (:init
   (&key
    ((:head_msg __head_msg) (instance std_msgs::Header :init))
    ((:dev_online __dev_online) 0)
    ((:motor_mode __motor_mode) (make-array 13 :initial-element 0 :element-type :integer))
    ((:motor_sta __motor_sta) (make-array 13 :initial-element 0 :element-type :integer))
    ((:joint __joint) (let (r) (dotimes (i 13) (push (instance R_RH170G001::JointTarget :init) r)) r))
    ((:bodyImuQ4 __bodyImuQ4) (make-array 4 :initial-element 0.0 :element-type :float))
    ((:bodyImuAcc __bodyImuAcc) (make-array 3 :initial-element 0.0 :element-type :float))
    ((:bodyImuROT __bodyImuROT) (make-array 3 :initial-element 0.0 :element-type :float))
    ((:ftSenL __ftSenL) (make-array 6 :initial-element 0.0 :element-type :float))
    ((:ftSenR __ftSenR) (make-array 6 :initial-element 0.0 :element-type :float))
    ((:isMotionPwrOn __isMotionPwrOn) nil)
    ((:isCtrlPwrOn __isCtrlPwrOn) nil)
    ((:isPwrErr __isPwrErr) nil)
    ((:isPwrCharging __isPwrCharging) nil)
    ((:pwrCurrent __pwrCurrent) 0.0)
    ((:pwrVoltage __pwrVoltage) 0.0)
    ((:pwrSocVolume __pwrSocVolume) 0.0)
    )
   (send-super :init)
   (setq _head_msg __head_msg)
   (setq _dev_online (round __dev_online))
   (setq _motor_mode __motor_mode)
   (setq _motor_sta __motor_sta)
   (setq _joint __joint)
   (setq _bodyImuQ4 __bodyImuQ4)
   (setq _bodyImuAcc __bodyImuAcc)
   (setq _bodyImuROT __bodyImuROT)
   (setq _ftSenL __ftSenL)
   (setq _ftSenR __ftSenR)
   (setq _isMotionPwrOn __isMotionPwrOn)
   (setq _isCtrlPwrOn __isCtrlPwrOn)
   (setq _isPwrErr __isPwrErr)
   (setq _isPwrCharging __isPwrCharging)
   (setq _pwrCurrent (float __pwrCurrent))
   (setq _pwrVoltage (float __pwrVoltage))
   (setq _pwrSocVolume (float __pwrSocVolume))
   self)
  (:head_msg
   (&rest __head_msg)
   (if (keywordp (car __head_msg))
       (send* _head_msg __head_msg)
     (progn
       (if __head_msg (setq _head_msg (car __head_msg)))
       _head_msg)))
  (:dev_online
   (&optional __dev_online)
   (if __dev_online (setq _dev_online __dev_online)) _dev_online)
  (:motor_mode
   (&optional __motor_mode)
   (if __motor_mode (setq _motor_mode __motor_mode)) _motor_mode)
  (:motor_sta
   (&optional __motor_sta)
   (if __motor_sta (setq _motor_sta __motor_sta)) _motor_sta)
  (:joint
   (&rest __joint)
   (if (keywordp (car __joint))
       (send* _joint __joint)
     (progn
       (if __joint (setq _joint (car __joint)))
       _joint)))
  (:bodyImuQ4
   (&optional __bodyImuQ4)
   (if __bodyImuQ4 (setq _bodyImuQ4 __bodyImuQ4)) _bodyImuQ4)
  (:bodyImuAcc
   (&optional __bodyImuAcc)
   (if __bodyImuAcc (setq _bodyImuAcc __bodyImuAcc)) _bodyImuAcc)
  (:bodyImuROT
   (&optional __bodyImuROT)
   (if __bodyImuROT (setq _bodyImuROT __bodyImuROT)) _bodyImuROT)
  (:ftSenL
   (&optional __ftSenL)
   (if __ftSenL (setq _ftSenL __ftSenL)) _ftSenL)
  (:ftSenR
   (&optional __ftSenR)
   (if __ftSenR (setq _ftSenR __ftSenR)) _ftSenR)
  (:isMotionPwrOn
   (&optional (__isMotionPwrOn :null))
   (if (not (eq __isMotionPwrOn :null)) (setq _isMotionPwrOn __isMotionPwrOn)) _isMotionPwrOn)
  (:isCtrlPwrOn
   (&optional (__isCtrlPwrOn :null))
   (if (not (eq __isCtrlPwrOn :null)) (setq _isCtrlPwrOn __isCtrlPwrOn)) _isCtrlPwrOn)
  (:isPwrErr
   (&optional (__isPwrErr :null))
   (if (not (eq __isPwrErr :null)) (setq _isPwrErr __isPwrErr)) _isPwrErr)
  (:isPwrCharging
   (&optional (__isPwrCharging :null))
   (if (not (eq __isPwrCharging :null)) (setq _isPwrCharging __isPwrCharging)) _isPwrCharging)
  (:pwrCurrent
   (&optional __pwrCurrent)
   (if __pwrCurrent (setq _pwrCurrent __pwrCurrent)) _pwrCurrent)
  (:pwrVoltage
   (&optional __pwrVoltage)
   (if __pwrVoltage (setq _pwrVoltage __pwrVoltage)) _pwrVoltage)
  (:pwrSocVolume
   (&optional __pwrSocVolume)
   (if __pwrSocVolume (setq _pwrSocVolume __pwrSocVolume)) _pwrSocVolume)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _head_msg
    (send _head_msg :serialization-length)
    ;; int8 _dev_online
    1
    ;; int8[13] _motor_mode
    (* 1    13)
    ;; uint16[13] _motor_sta
    (* 2    13)
    ;; R_RH170G001/JointTarget[13] _joint
    (apply #'+ (send-all _joint :serialization-length))
    ;; float32[4] _bodyImuQ4
    (* 4    4)
    ;; float32[3] _bodyImuAcc
    (* 4    3)
    ;; float32[3] _bodyImuROT
    (* 4    3)
    ;; float32[6] _ftSenL
    (* 4    6)
    ;; float32[6] _ftSenR
    (* 4    6)
    ;; bool _isMotionPwrOn
    1
    ;; bool _isCtrlPwrOn
    1
    ;; bool _isPwrErr
    1
    ;; bool _isPwrCharging
    1
    ;; float32 _pwrCurrent
    4
    ;; float32 _pwrVoltage
    4
    ;; float32 _pwrSocVolume
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _head_msg
       (send _head_msg :serialize s)
     ;; int8 _dev_online
       (write-byte _dev_online s)
     ;; int8[13] _motor_mode
     (dotimes (i 13)
       (write-byte (elt _motor_mode i) s)
       )
     ;; uint16[13] _motor_sta
     (dotimes (i 13)
       (write-word (elt _motor_sta i) s)
       )
     ;; R_RH170G001/JointTarget[13] _joint
     (dolist (elem _joint)
       (send elem :serialize s)
       )
     ;; float32[4] _bodyImuQ4
     (dotimes (i 4)
       (sys::poke (elt _bodyImuQ4 i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[3] _bodyImuAcc
     (dotimes (i 3)
       (sys::poke (elt _bodyImuAcc i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[3] _bodyImuROT
     (dotimes (i 3)
       (sys::poke (elt _bodyImuROT i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[6] _ftSenL
     (dotimes (i 6)
       (sys::poke (elt _ftSenL i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[6] _ftSenR
     (dotimes (i 6)
       (sys::poke (elt _ftSenR i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; bool _isMotionPwrOn
       (if _isMotionPwrOn (write-byte -1 s) (write-byte 0 s))
     ;; bool _isCtrlPwrOn
       (if _isCtrlPwrOn (write-byte -1 s) (write-byte 0 s))
     ;; bool _isPwrErr
       (if _isPwrErr (write-byte -1 s) (write-byte 0 s))
     ;; bool _isPwrCharging
       (if _isPwrCharging (write-byte -1 s) (write-byte 0 s))
     ;; float32 _pwrCurrent
       (sys::poke _pwrCurrent (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _pwrVoltage
       (sys::poke _pwrVoltage (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _pwrSocVolume
       (sys::poke _pwrSocVolume (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _head_msg
     (send _head_msg :deserialize buf ptr-) (incf ptr- (send _head_msg :serialization-length))
   ;; int8 _dev_online
     (setq _dev_online (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _dev_online 127) (setq _dev_online (- _dev_online 256)))
   ;; int8[13] _motor_mode
   (dotimes (i (length _motor_mode))
     (setf (elt _motor_mode i) (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> (elt _motor_mode i) 127) (setf (elt _motor_mode i) (- (elt _motor_mode i) 256)))
     )
   ;; uint16[13] _motor_sta
   (dotimes (i (length _motor_sta))
     (setf (elt _motor_sta i) (sys::peek buf ptr- :short)) (incf ptr- 2)
     )
   ;; R_RH170G001/JointTarget[13] _joint
   (dotimes (i 13)
     (send (elt _joint i) :deserialize buf ptr-) (incf ptr- (send (elt _joint i) :serialization-length))
     )
   ;; float32[4] _bodyImuQ4
   (dotimes (i (length _bodyImuQ4))
     (setf (elt _bodyImuQ4 i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     )
   ;; float32[3] _bodyImuAcc
   (dotimes (i (length _bodyImuAcc))
     (setf (elt _bodyImuAcc i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     )
   ;; float32[3] _bodyImuROT
   (dotimes (i (length _bodyImuROT))
     (setf (elt _bodyImuROT i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     )
   ;; float32[6] _ftSenL
   (dotimes (i (length _ftSenL))
     (setf (elt _ftSenL i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     )
   ;; float32[6] _ftSenR
   (dotimes (i (length _ftSenR))
     (setf (elt _ftSenR i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     )
   ;; bool _isMotionPwrOn
     (setq _isMotionPwrOn (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _isCtrlPwrOn
     (setq _isCtrlPwrOn (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _isPwrErr
     (setq _isPwrErr (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _isPwrCharging
     (setq _isPwrCharging (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; float32 _pwrCurrent
     (setq _pwrCurrent (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _pwrVoltage
     (setq _pwrVoltage (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _pwrSocVolume
     (setq _pwrSocVolume (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get R_RH170G001::LegCurrent :md5sum-) "ff8a31a9d2744e6058b214e44715343f")
(setf (get R_RH170G001::LegCurrent :datatype-) "R_RH170G001/LegCurrent")
(setf (get R_RH170G001::LegCurrent :definition-)
      "Header head_msg
int8 dev_online
int8[13] motor_mode
uint16[13] motor_sta
JointTarget[13] joint
float32[4] bodyImuQ4
float32[3] bodyImuAcc
float32[3] bodyImuROT
float32[6] ftSenL
float32[6] ftSenR
bool isMotionPwrOn
bool isCtrlPwrOn
bool isPwrErr
bool isPwrCharging
float32 pwrCurrent
float32 pwrVoltage
float32 pwrSocVolume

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
MSG: R_RH170G001/JointTarget
float32 torq
float32 speed
float32 pos
float32 kp
float32 kd

")



(provide :R_RH170G001/LegCurrent "ff8a31a9d2744e6058b214e44715343f")


