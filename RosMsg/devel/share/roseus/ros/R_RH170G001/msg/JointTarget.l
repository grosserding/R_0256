;; Auto-generated. Do not edit!


(when (boundp 'R_RH170G001::JointTarget)
  (if (not (find-package "R_RH170G001"))
    (make-package "R_RH170G001"))
  (shadow 'JointTarget (find-package "R_RH170G001")))
(unless (find-package "R_RH170G001::JOINTTARGET")
  (make-package "R_RH170G001::JOINTTARGET"))

(in-package "ROS")
;;//! \htmlinclude JointTarget.msg.html


(defclass R_RH170G001::JointTarget
  :super ros::object
  :slots (_torq _speed _pos _kp _kd ))

(defmethod R_RH170G001::JointTarget
  (:init
   (&key
    ((:torq __torq) 0.0)
    ((:speed __speed) 0.0)
    ((:pos __pos) 0.0)
    ((:kp __kp) 0.0)
    ((:kd __kd) 0.0)
    )
   (send-super :init)
   (setq _torq (float __torq))
   (setq _speed (float __speed))
   (setq _pos (float __pos))
   (setq _kp (float __kp))
   (setq _kd (float __kd))
   self)
  (:torq
   (&optional __torq)
   (if __torq (setq _torq __torq)) _torq)
  (:speed
   (&optional __speed)
   (if __speed (setq _speed __speed)) _speed)
  (:pos
   (&optional __pos)
   (if __pos (setq _pos __pos)) _pos)
  (:kp
   (&optional __kp)
   (if __kp (setq _kp __kp)) _kp)
  (:kd
   (&optional __kd)
   (if __kd (setq _kd __kd)) _kd)
  (:serialization-length
   ()
   (+
    ;; float32 _torq
    4
    ;; float32 _speed
    4
    ;; float32 _pos
    4
    ;; float32 _kp
    4
    ;; float32 _kd
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float32 _torq
       (sys::poke _torq (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _speed
       (sys::poke _speed (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _pos
       (sys::poke _pos (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _kp
       (sys::poke _kp (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _kd
       (sys::poke _kd (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float32 _torq
     (setq _torq (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _speed
     (setq _speed (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _pos
     (setq _pos (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _kp
     (setq _kp (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _kd
     (setq _kd (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get R_RH170G001::JointTarget :md5sum-) "814a1ec6b3027f40a4d3ebe57653f65d")
(setf (get R_RH170G001::JointTarget :datatype-) "R_RH170G001/JointTarget")
(setf (get R_RH170G001::JointTarget :definition-)
      "float32 torq
float32 speed
float32 pos
float32 kp
float32 kd

")



(provide :R_RH170G001/JointTarget "814a1ec6b3027f40a4d3ebe57653f65d")


