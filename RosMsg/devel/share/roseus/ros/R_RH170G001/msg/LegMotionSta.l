;; Auto-generated. Do not edit!


(when (boundp 'R_RH170G001::LegMotionSta)
  (if (not (find-package "R_RH170G001"))
    (make-package "R_RH170G001"))
  (shadow 'LegMotionSta (find-package "R_RH170G001")))
(unless (find-package "R_RH170G001::LEGMOTIONSTA")
  (make-package "R_RH170G001::LEGMOTIONSTA"))

(in-package "ROS")
;;//! \htmlinclude LegMotionSta.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass R_RH170G001::LegMotionSta
  :super ros::object
  :slots (_head_msg _mode _moving ))

(defmethod R_RH170G001::LegMotionSta
  (:init
   (&key
    ((:head_msg __head_msg) (instance std_msgs::Header :init))
    ((:mode __mode) 0)
    ((:moving __moving) 0)
    )
   (send-super :init)
   (setq _head_msg __head_msg)
   (setq _mode (round __mode))
   (setq _moving (round __moving))
   self)
  (:head_msg
   (&rest __head_msg)
   (if (keywordp (car __head_msg))
       (send* _head_msg __head_msg)
     (progn
       (if __head_msg (setq _head_msg (car __head_msg)))
       _head_msg)))
  (:mode
   (&optional __mode)
   (if __mode (setq _mode __mode)) _mode)
  (:moving
   (&optional __moving)
   (if __moving (setq _moving __moving)) _moving)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _head_msg
    (send _head_msg :serialization-length)
    ;; int8 _mode
    1
    ;; int32 _moving
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _head_msg
       (send _head_msg :serialize s)
     ;; int8 _mode
       (write-byte _mode s)
     ;; int32 _moving
       (write-long _moving s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _head_msg
     (send _head_msg :deserialize buf ptr-) (incf ptr- (send _head_msg :serialization-length))
   ;; int8 _mode
     (setq _mode (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _mode 127) (setq _mode (- _mode 256)))
   ;; int32 _moving
     (setq _moving (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get R_RH170G001::LegMotionSta :md5sum-) "05672553c0d75fb29885c0d5047b7082")
(setf (get R_RH170G001::LegMotionSta :datatype-) "R_RH170G001/LegMotionSta")
(setf (get R_RH170G001::LegMotionSta :definition-)
      "Header head_msg
int8 mode
int32 moving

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



(provide :R_RH170G001/LegMotionSta "05672553c0d75fb29885c0d5047b7082")


