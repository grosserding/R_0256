;; Auto-generated. Do not edit!


(when (boundp 'R_RH170G001::DetectedTarget)
  (if (not (find-package "R_RH170G001"))
    (make-package "R_RH170G001"))
  (shadow 'DetectedTarget (find-package "R_RH170G001")))
(unless (find-package "R_RH170G001::DETECTEDTARGET")
  (make-package "R_RH170G001::DETECTEDTARGET"))

(in-package "ROS")
;;//! \htmlinclude DetectedTarget.msg.html
(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass R_RH170G001::DetectedTarget
  :super ros::object
  :slots (_head_msg _camState _alarm _targetType _qrCodeStr _targetPose _rectPlan ))

(defmethod R_RH170G001::DetectedTarget
  (:init
   (&key
    ((:head_msg __head_msg) (instance std_msgs::Header :init))
    ((:camState __camState) 0)
    ((:alarm __alarm) 0)
    ((:targetType __targetType) 0)
    ((:qrCodeStr __qrCodeStr) "")
    ((:targetPose __targetPose) (instance geometry_msgs::Pose :init))
    ((:rectPlan __rectPlan) ())
    )
   (send-super :init)
   (setq _head_msg __head_msg)
   (setq _camState (round __camState))
   (setq _alarm (round __alarm))
   (setq _targetType (round __targetType))
   (setq _qrCodeStr (string __qrCodeStr))
   (setq _targetPose __targetPose)
   (setq _rectPlan __rectPlan)
   self)
  (:head_msg
   (&rest __head_msg)
   (if (keywordp (car __head_msg))
       (send* _head_msg __head_msg)
     (progn
       (if __head_msg (setq _head_msg (car __head_msg)))
       _head_msg)))
  (:camState
   (&optional __camState)
   (if __camState (setq _camState __camState)) _camState)
  (:alarm
   (&optional __alarm)
   (if __alarm (setq _alarm __alarm)) _alarm)
  (:targetType
   (&optional __targetType)
   (if __targetType (setq _targetType __targetType)) _targetType)
  (:qrCodeStr
   (&optional __qrCodeStr)
   (if __qrCodeStr (setq _qrCodeStr __qrCodeStr)) _qrCodeStr)
  (:targetPose
   (&rest __targetPose)
   (if (keywordp (car __targetPose))
       (send* _targetPose __targetPose)
     (progn
       (if __targetPose (setq _targetPose (car __targetPose)))
       _targetPose)))
  (:rectPlan
   (&rest __rectPlan)
   (if (keywordp (car __rectPlan))
       (send* _rectPlan __rectPlan)
     (progn
       (if __rectPlan (setq _rectPlan (car __rectPlan)))
       _rectPlan)))
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _head_msg
    (send _head_msg :serialization-length)
    ;; int8 _camState
    1
    ;; int8 _alarm
    1
    ;; int32 _targetType
    4
    ;; string _qrCodeStr
    4 (length _qrCodeStr)
    ;; geometry_msgs/Pose _targetPose
    (send _targetPose :serialization-length)
    ;; R_RH170G001/Rect[] _rectPlan
    (apply #'+ (send-all _rectPlan :serialization-length)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _head_msg
       (send _head_msg :serialize s)
     ;; int8 _camState
       (write-byte _camState s)
     ;; int8 _alarm
       (write-byte _alarm s)
     ;; int32 _targetType
       (write-long _targetType s)
     ;; string _qrCodeStr
       (write-long (length _qrCodeStr) s) (princ _qrCodeStr s)
     ;; geometry_msgs/Pose _targetPose
       (send _targetPose :serialize s)
     ;; R_RH170G001/Rect[] _rectPlan
     (write-long (length _rectPlan) s)
     (dolist (elem _rectPlan)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _head_msg
     (send _head_msg :deserialize buf ptr-) (incf ptr- (send _head_msg :serialization-length))
   ;; int8 _camState
     (setq _camState (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _camState 127) (setq _camState (- _camState 256)))
   ;; int8 _alarm
     (setq _alarm (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _alarm 127) (setq _alarm (- _alarm 256)))
   ;; int32 _targetType
     (setq _targetType (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; string _qrCodeStr
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _qrCodeStr (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; geometry_msgs/Pose _targetPose
     (send _targetPose :deserialize buf ptr-) (incf ptr- (send _targetPose :serialization-length))
   ;; R_RH170G001/Rect[] _rectPlan
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _rectPlan (let (r) (dotimes (i n) (push (instance R_RH170G001::Rect :init) r)) r))
     (dolist (elem- _rectPlan)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;;
   self)
  )

(setf (get R_RH170G001::DetectedTarget :md5sum-) "5361015a5c4b386c13cc662848697a87")
(setf (get R_RH170G001::DetectedTarget :datatype-) "R_RH170G001/DetectedTarget")
(setf (get R_RH170G001::DetectedTarget :definition-)
      "Header head_msg
int8 camState
int8 alarm
int32 targetType
string qrCodeStr
geometry_msgs/Pose targetPose
Rect[] rectPlan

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
MSG: geometry_msgs/Pose
# A representation of pose in free space, composed of position and orientation. 
Point position
Quaternion orientation

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z

================================================================================
MSG: geometry_msgs/Quaternion
# This represents an orientation in free space in quaternion form.

float64 x
float64 y
float64 z
float64 w

================================================================================
MSG: R_RH170G001/Rect
geometry_msgs/Vector3[4] points

================================================================================
MSG: geometry_msgs/Vector3
# This represents a vector in free space. 
# It is only meant to represent a direction. Therefore, it does not
# make sense to apply a translation to it (e.g., when applying a 
# generic rigid transformation to a Vector3, tf2 will only apply the
# rotation). If you want your data to be translatable too, use the
# geometry_msgs/Point message instead.

float64 x
float64 y
float64 z
")



(provide :R_RH170G001/DetectedTarget "5361015a5c4b386c13cc662848697a87")


