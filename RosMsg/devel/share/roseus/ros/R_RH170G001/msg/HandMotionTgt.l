;; Auto-generated. Do not edit!


(when (boundp 'R_RH170G001::HandMotionTgt)
  (if (not (find-package "R_RH170G001"))
    (make-package "R_RH170G001"))
  (shadow 'HandMotionTgt (find-package "R_RH170G001")))
(unless (find-package "R_RH170G001::HANDMOTIONTGT")
  (make-package "R_RH170G001::HANDMOTIONTGT"))

(in-package "ROS")
;;//! \htmlinclude HandMotionTgt.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass R_RH170G001::HandMotionTgt
  :super ros::object
  :slots (_head_msg _lJPosRef _rJPosRef _lJcmd _rJcmd _lHandCmd _rHandCmd _lCrawCmd _rCrawCmd _lPumpCmd _rPumpCmd _lGpout _rGpout ))

(defmethod R_RH170G001::HandMotionTgt
  (:init
   (&key
    ((:head_msg __head_msg) (instance std_msgs::Header :init))
    ((:lJPosRef __lJPosRef) (make-array 7 :initial-element 0.0 :element-type :float))
    ((:rJPosRef __rJPosRef) (make-array 7 :initial-element 0.0 :element-type :float))
    ((:lJcmd __lJcmd) (make-array 7 :initial-element 0 :element-type :integer))
    ((:rJcmd __rJcmd) (make-array 7 :initial-element 0 :element-type :integer))
    ((:lHandCmd __lHandCmd) 0)
    ((:rHandCmd __rHandCmd) 0)
    ((:lCrawCmd __lCrawCmd) 0)
    ((:rCrawCmd __rCrawCmd) 0)
    ((:lPumpCmd __lPumpCmd) 0)
    ((:rPumpCmd __rPumpCmd) 0)
    ((:lGpout __lGpout) 0)
    ((:rGpout __rGpout) 0)
    )
   (send-super :init)
   (setq _head_msg __head_msg)
   (setq _lJPosRef __lJPosRef)
   (setq _rJPosRef __rJPosRef)
   (setq _lJcmd __lJcmd)
   (setq _rJcmd __rJcmd)
   (setq _lHandCmd (round __lHandCmd))
   (setq _rHandCmd (round __rHandCmd))
   (setq _lCrawCmd (round __lCrawCmd))
   (setq _rCrawCmd (round __rCrawCmd))
   (setq _lPumpCmd (round __lPumpCmd))
   (setq _rPumpCmd (round __rPumpCmd))
   (setq _lGpout (round __lGpout))
   (setq _rGpout (round __rGpout))
   self)
  (:head_msg
   (&rest __head_msg)
   (if (keywordp (car __head_msg))
       (send* _head_msg __head_msg)
     (progn
       (if __head_msg (setq _head_msg (car __head_msg)))
       _head_msg)))
  (:lJPosRef
   (&optional __lJPosRef)
   (if __lJPosRef (setq _lJPosRef __lJPosRef)) _lJPosRef)
  (:rJPosRef
   (&optional __rJPosRef)
   (if __rJPosRef (setq _rJPosRef __rJPosRef)) _rJPosRef)
  (:lJcmd
   (&optional __lJcmd)
   (if __lJcmd (setq _lJcmd __lJcmd)) _lJcmd)
  (:rJcmd
   (&optional __rJcmd)
   (if __rJcmd (setq _rJcmd __rJcmd)) _rJcmd)
  (:lHandCmd
   (&optional __lHandCmd)
   (if __lHandCmd (setq _lHandCmd __lHandCmd)) _lHandCmd)
  (:rHandCmd
   (&optional __rHandCmd)
   (if __rHandCmd (setq _rHandCmd __rHandCmd)) _rHandCmd)
  (:lCrawCmd
   (&optional __lCrawCmd)
   (if __lCrawCmd (setq _lCrawCmd __lCrawCmd)) _lCrawCmd)
  (:rCrawCmd
   (&optional __rCrawCmd)
   (if __rCrawCmd (setq _rCrawCmd __rCrawCmd)) _rCrawCmd)
  (:lPumpCmd
   (&optional __lPumpCmd)
   (if __lPumpCmd (setq _lPumpCmd __lPumpCmd)) _lPumpCmd)
  (:rPumpCmd
   (&optional __rPumpCmd)
   (if __rPumpCmd (setq _rPumpCmd __rPumpCmd)) _rPumpCmd)
  (:lGpout
   (&optional __lGpout)
   (if __lGpout (setq _lGpout __lGpout)) _lGpout)
  (:rGpout
   (&optional __rGpout)
   (if __rGpout (setq _rGpout __rGpout)) _rGpout)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _head_msg
    (send _head_msg :serialization-length)
    ;; float32[7] _lJPosRef
    (* 4    7)
    ;; float32[7] _rJPosRef
    (* 4    7)
    ;; uint16[7] _lJcmd
    (* 2    7)
    ;; uint16[7] _rJcmd
    (* 2    7)
    ;; uint16 _lHandCmd
    2
    ;; uint16 _rHandCmd
    2
    ;; uint16 _lCrawCmd
    2
    ;; uint16 _rCrawCmd
    2
    ;; uint16 _lPumpCmd
    2
    ;; uint16 _rPumpCmd
    2
    ;; uint16 _lGpout
    2
    ;; uint16 _rGpout
    2
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _head_msg
       (send _head_msg :serialize s)
     ;; float32[7] _lJPosRef
     (dotimes (i 7)
       (sys::poke (elt _lJPosRef i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[7] _rJPosRef
     (dotimes (i 7)
       (sys::poke (elt _rJPosRef i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; uint16[7] _lJcmd
     (dotimes (i 7)
       (write-word (elt _lJcmd i) s)
       )
     ;; uint16[7] _rJcmd
     (dotimes (i 7)
       (write-word (elt _rJcmd i) s)
       )
     ;; uint16 _lHandCmd
       (write-word _lHandCmd s)
     ;; uint16 _rHandCmd
       (write-word _rHandCmd s)
     ;; uint16 _lCrawCmd
       (write-word _lCrawCmd s)
     ;; uint16 _rCrawCmd
       (write-word _rCrawCmd s)
     ;; uint16 _lPumpCmd
       (write-word _lPumpCmd s)
     ;; uint16 _rPumpCmd
       (write-word _rPumpCmd s)
     ;; uint16 _lGpout
       (write-word _lGpout s)
     ;; uint16 _rGpout
       (write-word _rGpout s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _head_msg
     (send _head_msg :deserialize buf ptr-) (incf ptr- (send _head_msg :serialization-length))
   ;; float32[7] _lJPosRef
   (dotimes (i (length _lJPosRef))
     (setf (elt _lJPosRef i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     )
   ;; float32[7] _rJPosRef
   (dotimes (i (length _rJPosRef))
     (setf (elt _rJPosRef i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     )
   ;; uint16[7] _lJcmd
   (dotimes (i (length _lJcmd))
     (setf (elt _lJcmd i) (sys::peek buf ptr- :short)) (incf ptr- 2)
     )
   ;; uint16[7] _rJcmd
   (dotimes (i (length _rJcmd))
     (setf (elt _rJcmd i) (sys::peek buf ptr- :short)) (incf ptr- 2)
     )
   ;; uint16 _lHandCmd
     (setq _lHandCmd (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _rHandCmd
     (setq _rHandCmd (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _lCrawCmd
     (setq _lCrawCmd (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _rCrawCmd
     (setq _rCrawCmd (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _lPumpCmd
     (setq _lPumpCmd (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _rPumpCmd
     (setq _rPumpCmd (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _lGpout
     (setq _lGpout (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _rGpout
     (setq _rGpout (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;;
   self)
  )

(setf (get R_RH170G001::HandMotionTgt :md5sum-) "5657f356761f078dbba057d16443f8a8")
(setf (get R_RH170G001::HandMotionTgt :datatype-) "R_RH170G001/HandMotionTgt")
(setf (get R_RH170G001::HandMotionTgt :definition-)
      "Header head_msg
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



(provide :R_RH170G001/HandMotionTgt "5657f356761f078dbba057d16443f8a8")


