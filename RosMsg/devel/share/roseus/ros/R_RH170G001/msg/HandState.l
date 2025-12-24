;; Auto-generated. Do not edit!


(when (boundp 'R_RH170G001::HandState)
  (if (not (find-package "R_RH170G001"))
    (make-package "R_RH170G001"))
  (shadow 'HandState (find-package "R_RH170G001")))
(unless (find-package "R_RH170G001::HANDSTATE")
  (make-package "R_RH170G001::HANDSTATE"))

(in-package "ROS")
;;//! \htmlinclude HandState.msg.html
(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass R_RH170G001::HandState
  :super ros::object
  :slots (_head_msg _dev_sta _knock_detected _LHandTool _RHandTool ))

(defmethod R_RH170G001::HandState
  (:init
   (&key
    ((:head_msg __head_msg) (instance std_msgs::Header :init))
    ((:dev_sta __dev_sta) 0)
    ((:knock_detected __knock_detected) 0)
    ((:LHandTool __LHandTool) (instance geometry_msgs::Pose :init))
    ((:RHandTool __RHandTool) (instance geometry_msgs::Pose :init))
    )
   (send-super :init)
   (setq _head_msg __head_msg)
   (setq _dev_sta (round __dev_sta))
   (setq _knock_detected (round __knock_detected))
   (setq _LHandTool __LHandTool)
   (setq _RHandTool __RHandTool)
   self)
  (:head_msg
   (&rest __head_msg)
   (if (keywordp (car __head_msg))
       (send* _head_msg __head_msg)
     (progn
       (if __head_msg (setq _head_msg (car __head_msg)))
       _head_msg)))
  (:dev_sta
   (&optional __dev_sta)
   (if __dev_sta (setq _dev_sta __dev_sta)) _dev_sta)
  (:knock_detected
   (&optional __knock_detected)
   (if __knock_detected (setq _knock_detected __knock_detected)) _knock_detected)
  (:LHandTool
   (&rest __LHandTool)
   (if (keywordp (car __LHandTool))
       (send* _LHandTool __LHandTool)
     (progn
       (if __LHandTool (setq _LHandTool (car __LHandTool)))
       _LHandTool)))
  (:RHandTool
   (&rest __RHandTool)
   (if (keywordp (car __RHandTool))
       (send* _RHandTool __RHandTool)
     (progn
       (if __RHandTool (setq _RHandTool (car __RHandTool)))
       _RHandTool)))
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _head_msg
    (send _head_msg :serialization-length)
    ;; int8 _dev_sta
    1
    ;; int8 _knock_detected
    1
    ;; geometry_msgs/Pose _LHandTool
    (send _LHandTool :serialization-length)
    ;; geometry_msgs/Pose _RHandTool
    (send _RHandTool :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _head_msg
       (send _head_msg :serialize s)
     ;; int8 _dev_sta
       (write-byte _dev_sta s)
     ;; int8 _knock_detected
       (write-byte _knock_detected s)
     ;; geometry_msgs/Pose _LHandTool
       (send _LHandTool :serialize s)
     ;; geometry_msgs/Pose _RHandTool
       (send _RHandTool :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _head_msg
     (send _head_msg :deserialize buf ptr-) (incf ptr- (send _head_msg :serialization-length))
   ;; int8 _dev_sta
     (setq _dev_sta (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _dev_sta 127) (setq _dev_sta (- _dev_sta 256)))
   ;; int8 _knock_detected
     (setq _knock_detected (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _knock_detected 127) (setq _knock_detected (- _knock_detected 256)))
   ;; geometry_msgs/Pose _LHandTool
     (send _LHandTool :deserialize buf ptr-) (incf ptr- (send _LHandTool :serialization-length))
   ;; geometry_msgs/Pose _RHandTool
     (send _RHandTool :deserialize buf ptr-) (incf ptr- (send _RHandTool :serialization-length))
   ;;
   self)
  )

(setf (get R_RH170G001::HandState :md5sum-) "cb06e360f2d7531d47d702a3613477e0")
(setf (get R_RH170G001::HandState :datatype-) "R_RH170G001/HandState")
(setf (get R_RH170G001::HandState :definition-)
      "Header head_msg
int8 dev_sta
int8 knock_detected
geometry_msgs/Pose LHandTool
geometry_msgs/Pose RHandTool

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

")



(provide :R_RH170G001/HandState "cb06e360f2d7531d47d702a3613477e0")


