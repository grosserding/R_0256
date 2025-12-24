;; Auto-generated. Do not edit!


(when (boundp 'R_RH170G001::LegMotionTgt)
  (if (not (find-package "R_RH170G001"))
    (make-package "R_RH170G001"))
  (shadow 'LegMotionTgt (find-package "R_RH170G001")))
(unless (find-package "R_RH170G001::LEGMOTIONTGT")
  (make-package "R_RH170G001::LEGMOTIONTGT"))

(in-package "ROS")
;;//! \htmlinclude LegMotionTgt.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass R_RH170G001::LegMotionTgt
  :super ros::object
  :slots (_head_msg _mode _moveVelFB _moveVelLR _moveRotYaw ))

(defmethod R_RH170G001::LegMotionTgt
  (:init
   (&key
    ((:head_msg __head_msg) (instance std_msgs::Header :init))
    ((:mode __mode) 0)
    ((:moveVelFB __moveVelFB) 0.0)
    ((:moveVelLR __moveVelLR) 0.0)
    ((:moveRotYaw __moveRotYaw) 0.0)
    )
   (send-super :init)
   (setq _head_msg __head_msg)
   (setq _mode (round __mode))
   (setq _moveVelFB (float __moveVelFB))
   (setq _moveVelLR (float __moveVelLR))
   (setq _moveRotYaw (float __moveRotYaw))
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
  (:moveVelFB
   (&optional __moveVelFB)
   (if __moveVelFB (setq _moveVelFB __moveVelFB)) _moveVelFB)
  (:moveVelLR
   (&optional __moveVelLR)
   (if __moveVelLR (setq _moveVelLR __moveVelLR)) _moveVelLR)
  (:moveRotYaw
   (&optional __moveRotYaw)
   (if __moveRotYaw (setq _moveRotYaw __moveRotYaw)) _moveRotYaw)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _head_msg
    (send _head_msg :serialization-length)
    ;; int8 _mode
    1
    ;; float32 _moveVelFB
    4
    ;; float32 _moveVelLR
    4
    ;; float32 _moveRotYaw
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
     ;; float32 _moveVelFB
       (sys::poke _moveVelFB (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _moveVelLR
       (sys::poke _moveVelLR (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _moveRotYaw
       (sys::poke _moveRotYaw (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _head_msg
     (send _head_msg :deserialize buf ptr-) (incf ptr- (send _head_msg :serialization-length))
   ;; int8 _mode
     (setq _mode (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _mode 127) (setq _mode (- _mode 256)))
   ;; float32 _moveVelFB
     (setq _moveVelFB (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _moveVelLR
     (setq _moveVelLR (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _moveRotYaw
     (setq _moveRotYaw (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get R_RH170G001::LegMotionTgt :md5sum-) "4dd72643017248beecba7365129195c3")
(setf (get R_RH170G001::LegMotionTgt :datatype-) "R_RH170G001/LegMotionTgt")
(setf (get R_RH170G001::LegMotionTgt :definition-)
      "Header head_msg
int8 mode
float32 moveVelFB
float32 moveVelLR
float32 moveRotYaw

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



(provide :R_RH170G001/LegMotionTgt "4dd72643017248beecba7365129195c3")


