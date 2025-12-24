;; Auto-generated. Do not edit!


(when (boundp 'R_RH170G001::HandMotionState)
  (if (not (find-package "R_RH170G001"))
    (make-package "R_RH170G001"))
  (shadow 'HandMotionState (find-package "R_RH170G001")))
(unless (find-package "R_RH170G001::HANDMOTIONSTATE")
  (make-package "R_RH170G001::HANDMOTIONSTATE"))

(in-package "ROS")
;;//! \htmlinclude HandMotionState.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass R_RH170G001::HandMotionState
  :super ros::object
  :slots (_head_msg _lJPos _rJPos _lJVel _rJVel _lJCurr _rJCurr _lJErr _rJErr _lJsta _rJsta _lForceTorq _rForceTorq _lHandSta _rHandSta _lCrawSta _rCrawSta _lPumpSta _rPumpSta _lGpista _rGpista ))

(defmethod R_RH170G001::HandMotionState
  (:init
   (&key
    ((:head_msg __head_msg) (instance std_msgs::Header :init))
    ((:lJPos __lJPos) (make-array 7 :initial-element 0.0 :element-type :float))
    ((:rJPos __rJPos) (make-array 7 :initial-element 0.0 :element-type :float))
    ((:lJVel __lJVel) (make-array 7 :initial-element 0.0 :element-type :float))
    ((:rJVel __rJVel) (make-array 7 :initial-element 0.0 :element-type :float))
    ((:lJCurr __lJCurr) (make-array 7 :initial-element 0.0 :element-type :float))
    ((:rJCurr __rJCurr) (make-array 7 :initial-element 0.0 :element-type :float))
    ((:lJErr __lJErr) (make-array 7 :initial-element 0 :element-type :integer))
    ((:rJErr __rJErr) (make-array 7 :initial-element 0 :element-type :integer))
    ((:lJsta __lJsta) (make-array 7 :initial-element 0 :element-type :integer))
    ((:rJsta __rJsta) (make-array 7 :initial-element 0 :element-type :integer))
    ((:lForceTorq __lForceTorq) (make-array 6 :initial-element 0.0 :element-type :float))
    ((:rForceTorq __rForceTorq) (make-array 6 :initial-element 0.0 :element-type :float))
    ((:lHandSta __lHandSta) 0)
    ((:rHandSta __rHandSta) 0)
    ((:lCrawSta __lCrawSta) 0)
    ((:rCrawSta __rCrawSta) 0)
    ((:lPumpSta __lPumpSta) 0)
    ((:rPumpSta __rPumpSta) 0)
    ((:lGpista __lGpista) 0)
    ((:rGpista __rGpista) 0)
    )
   (send-super :init)
   (setq _head_msg __head_msg)
   (setq _lJPos __lJPos)
   (setq _rJPos __rJPos)
   (setq _lJVel __lJVel)
   (setq _rJVel __rJVel)
   (setq _lJCurr __lJCurr)
   (setq _rJCurr __rJCurr)
   (setq _lJErr __lJErr)
   (setq _rJErr __rJErr)
   (setq _lJsta __lJsta)
   (setq _rJsta __rJsta)
   (setq _lForceTorq __lForceTorq)
   (setq _rForceTorq __rForceTorq)
   (setq _lHandSta (round __lHandSta))
   (setq _rHandSta (round __rHandSta))
   (setq _lCrawSta (round __lCrawSta))
   (setq _rCrawSta (round __rCrawSta))
   (setq _lPumpSta (round __lPumpSta))
   (setq _rPumpSta (round __rPumpSta))
   (setq _lGpista (round __lGpista))
   (setq _rGpista (round __rGpista))
   self)
  (:head_msg
   (&rest __head_msg)
   (if (keywordp (car __head_msg))
       (send* _head_msg __head_msg)
     (progn
       (if __head_msg (setq _head_msg (car __head_msg)))
       _head_msg)))
  (:lJPos
   (&optional __lJPos)
   (if __lJPos (setq _lJPos __lJPos)) _lJPos)
  (:rJPos
   (&optional __rJPos)
   (if __rJPos (setq _rJPos __rJPos)) _rJPos)
  (:lJVel
   (&optional __lJVel)
   (if __lJVel (setq _lJVel __lJVel)) _lJVel)
  (:rJVel
   (&optional __rJVel)
   (if __rJVel (setq _rJVel __rJVel)) _rJVel)
  (:lJCurr
   (&optional __lJCurr)
   (if __lJCurr (setq _lJCurr __lJCurr)) _lJCurr)
  (:rJCurr
   (&optional __rJCurr)
   (if __rJCurr (setq _rJCurr __rJCurr)) _rJCurr)
  (:lJErr
   (&optional __lJErr)
   (if __lJErr (setq _lJErr __lJErr)) _lJErr)
  (:rJErr
   (&optional __rJErr)
   (if __rJErr (setq _rJErr __rJErr)) _rJErr)
  (:lJsta
   (&optional __lJsta)
   (if __lJsta (setq _lJsta __lJsta)) _lJsta)
  (:rJsta
   (&optional __rJsta)
   (if __rJsta (setq _rJsta __rJsta)) _rJsta)
  (:lForceTorq
   (&optional __lForceTorq)
   (if __lForceTorq (setq _lForceTorq __lForceTorq)) _lForceTorq)
  (:rForceTorq
   (&optional __rForceTorq)
   (if __rForceTorq (setq _rForceTorq __rForceTorq)) _rForceTorq)
  (:lHandSta
   (&optional __lHandSta)
   (if __lHandSta (setq _lHandSta __lHandSta)) _lHandSta)
  (:rHandSta
   (&optional __rHandSta)
   (if __rHandSta (setq _rHandSta __rHandSta)) _rHandSta)
  (:lCrawSta
   (&optional __lCrawSta)
   (if __lCrawSta (setq _lCrawSta __lCrawSta)) _lCrawSta)
  (:rCrawSta
   (&optional __rCrawSta)
   (if __rCrawSta (setq _rCrawSta __rCrawSta)) _rCrawSta)
  (:lPumpSta
   (&optional __lPumpSta)
   (if __lPumpSta (setq _lPumpSta __lPumpSta)) _lPumpSta)
  (:rPumpSta
   (&optional __rPumpSta)
   (if __rPumpSta (setq _rPumpSta __rPumpSta)) _rPumpSta)
  (:lGpista
   (&optional __lGpista)
   (if __lGpista (setq _lGpista __lGpista)) _lGpista)
  (:rGpista
   (&optional __rGpista)
   (if __rGpista (setq _rGpista __rGpista)) _rGpista)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _head_msg
    (send _head_msg :serialization-length)
    ;; float32[7] _lJPos
    (* 4    7)
    ;; float32[7] _rJPos
    (* 4    7)
    ;; float32[7] _lJVel
    (* 4    7)
    ;; float32[7] _rJVel
    (* 4    7)
    ;; float32[7] _lJCurr
    (* 4    7)
    ;; float32[7] _rJCurr
    (* 4    7)
    ;; uint16[7] _lJErr
    (* 2    7)
    ;; uint16[7] _rJErr
    (* 2    7)
    ;; uint16[7] _lJsta
    (* 2    7)
    ;; uint16[7] _rJsta
    (* 2    7)
    ;; float32[6] _lForceTorq
    (* 4    6)
    ;; float32[6] _rForceTorq
    (* 4    6)
    ;; uint16 _lHandSta
    2
    ;; uint16 _rHandSta
    2
    ;; uint16 _lCrawSta
    2
    ;; uint16 _rCrawSta
    2
    ;; uint16 _lPumpSta
    2
    ;; uint16 _rPumpSta
    2
    ;; uint16 _lGpista
    2
    ;; uint16 _rGpista
    2
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _head_msg
       (send _head_msg :serialize s)
     ;; float32[7] _lJPos
     (dotimes (i 7)
       (sys::poke (elt _lJPos i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[7] _rJPos
     (dotimes (i 7)
       (sys::poke (elt _rJPos i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[7] _lJVel
     (dotimes (i 7)
       (sys::poke (elt _lJVel i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[7] _rJVel
     (dotimes (i 7)
       (sys::poke (elt _rJVel i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[7] _lJCurr
     (dotimes (i 7)
       (sys::poke (elt _lJCurr i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[7] _rJCurr
     (dotimes (i 7)
       (sys::poke (elt _rJCurr i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; uint16[7] _lJErr
     (dotimes (i 7)
       (write-word (elt _lJErr i) s)
       )
     ;; uint16[7] _rJErr
     (dotimes (i 7)
       (write-word (elt _rJErr i) s)
       )
     ;; uint16[7] _lJsta
     (dotimes (i 7)
       (write-word (elt _lJsta i) s)
       )
     ;; uint16[7] _rJsta
     (dotimes (i 7)
       (write-word (elt _rJsta i) s)
       )
     ;; float32[6] _lForceTorq
     (dotimes (i 6)
       (sys::poke (elt _lForceTorq i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[6] _rForceTorq
     (dotimes (i 6)
       (sys::poke (elt _rForceTorq i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; uint16 _lHandSta
       (write-word _lHandSta s)
     ;; uint16 _rHandSta
       (write-word _rHandSta s)
     ;; uint16 _lCrawSta
       (write-word _lCrawSta s)
     ;; uint16 _rCrawSta
       (write-word _rCrawSta s)
     ;; uint16 _lPumpSta
       (write-word _lPumpSta s)
     ;; uint16 _rPumpSta
       (write-word _rPumpSta s)
     ;; uint16 _lGpista
       (write-word _lGpista s)
     ;; uint16 _rGpista
       (write-word _rGpista s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _head_msg
     (send _head_msg :deserialize buf ptr-) (incf ptr- (send _head_msg :serialization-length))
   ;; float32[7] _lJPos
   (dotimes (i (length _lJPos))
     (setf (elt _lJPos i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     )
   ;; float32[7] _rJPos
   (dotimes (i (length _rJPos))
     (setf (elt _rJPos i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     )
   ;; float32[7] _lJVel
   (dotimes (i (length _lJVel))
     (setf (elt _lJVel i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     )
   ;; float32[7] _rJVel
   (dotimes (i (length _rJVel))
     (setf (elt _rJVel i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     )
   ;; float32[7] _lJCurr
   (dotimes (i (length _lJCurr))
     (setf (elt _lJCurr i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     )
   ;; float32[7] _rJCurr
   (dotimes (i (length _rJCurr))
     (setf (elt _rJCurr i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     )
   ;; uint16[7] _lJErr
   (dotimes (i (length _lJErr))
     (setf (elt _lJErr i) (sys::peek buf ptr- :short)) (incf ptr- 2)
     )
   ;; uint16[7] _rJErr
   (dotimes (i (length _rJErr))
     (setf (elt _rJErr i) (sys::peek buf ptr- :short)) (incf ptr- 2)
     )
   ;; uint16[7] _lJsta
   (dotimes (i (length _lJsta))
     (setf (elt _lJsta i) (sys::peek buf ptr- :short)) (incf ptr- 2)
     )
   ;; uint16[7] _rJsta
   (dotimes (i (length _rJsta))
     (setf (elt _rJsta i) (sys::peek buf ptr- :short)) (incf ptr- 2)
     )
   ;; float32[6] _lForceTorq
   (dotimes (i (length _lForceTorq))
     (setf (elt _lForceTorq i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     )
   ;; float32[6] _rForceTorq
   (dotimes (i (length _rForceTorq))
     (setf (elt _rForceTorq i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     )
   ;; uint16 _lHandSta
     (setq _lHandSta (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _rHandSta
     (setq _rHandSta (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _lCrawSta
     (setq _lCrawSta (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _rCrawSta
     (setq _rCrawSta (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _lPumpSta
     (setq _lPumpSta (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _rPumpSta
     (setq _rPumpSta (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _lGpista
     (setq _lGpista (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _rGpista
     (setq _rGpista (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;;
   self)
  )

(setf (get R_RH170G001::HandMotionState :md5sum-) "fa8de070854800298668ab8dc193488c")
(setf (get R_RH170G001::HandMotionState :datatype-) "R_RH170G001/HandMotionState")
(setf (get R_RH170G001::HandMotionState :definition-)
      "Header head_msg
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



(provide :R_RH170G001/HandMotionState "fa8de070854800298668ab8dc193488c")


