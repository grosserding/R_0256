;; Auto-generated. Do not edit!


(when (boundp 'R_RH170G001::devSta)
  (if (not (find-package "R_RH170G001"))
    (make-package "R_RH170G001"))
  (shadow 'devSta (find-package "R_RH170G001")))
(unless (find-package "R_RH170G001::DEVSTA")
  (make-package "R_RH170G001::DEVSTA"))

(in-package "ROS")
;;//! \htmlinclude devSta.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass R_RH170G001::devSta
  :super ros::object
  :slots (_head_msg _legSta ))

(defmethod R_RH170G001::devSta
  (:init
   (&key
    ((:head_msg __head_msg) (instance std_msgs::Header :init))
    ((:legSta __legSta) (instance R_RH170G001::LegCurrent :init))
    )
   (send-super :init)
   (setq _head_msg __head_msg)
   (setq _legSta __legSta)
   self)
  (:head_msg
   (&rest __head_msg)
   (if (keywordp (car __head_msg))
       (send* _head_msg __head_msg)
     (progn
       (if __head_msg (setq _head_msg (car __head_msg)))
       _head_msg)))
  (:legSta
   (&rest __legSta)
   (if (keywordp (car __legSta))
       (send* _legSta __legSta)
     (progn
       (if __legSta (setq _legSta (car __legSta)))
       _legSta)))
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _head_msg
    (send _head_msg :serialization-length)
    ;; R_RH170G001/LegCurrent _legSta
    (send _legSta :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _head_msg
       (send _head_msg :serialize s)
     ;; R_RH170G001/LegCurrent _legSta
       (send _legSta :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _head_msg
     (send _head_msg :deserialize buf ptr-) (incf ptr- (send _head_msg :serialization-length))
   ;; R_RH170G001/LegCurrent _legSta
     (send _legSta :deserialize buf ptr-) (incf ptr- (send _legSta :serialization-length))
   ;;
   self)
  )

(setf (get R_RH170G001::devSta :md5sum-) "d15fef020f489ae52b9e9a02495845d9")
(setf (get R_RH170G001::devSta :datatype-) "R_RH170G001/devSta")
(setf (get R_RH170G001::devSta :definition-)
      "Header head_msg
LegCurrent legSta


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
MSG: R_RH170G001/LegCurrent
Header head_msg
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
MSG: R_RH170G001/JointTarget
float32 torq
float32 speed
float32 pos
float32 kp
float32 kd

")



(provide :R_RH170G001/devSta "d15fef020f489ae52b9e9a02495845d9")


