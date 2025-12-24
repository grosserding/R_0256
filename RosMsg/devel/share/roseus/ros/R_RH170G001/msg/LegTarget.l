;; Auto-generated. Do not edit!


(when (boundp 'R_RH170G001::LegTarget)
  (if (not (find-package "R_RH170G001"))
    (make-package "R_RH170G001"))
  (shadow 'LegTarget (find-package "R_RH170G001")))
(unless (find-package "R_RH170G001::LEGTARGET")
  (make-package "R_RH170G001::LEGTARGET"))

(in-package "ROS")
;;//! \htmlinclude LegTarget.msg.html


(defclass R_RH170G001::LegTarget
  :super ros::object
  :slots (_motor_mode _joint ))

(defmethod R_RH170G001::LegTarget
  (:init
   (&key
    ((:motor_mode __motor_mode) 0)
    ((:joint __joint) (let (r) (dotimes (i 13) (push (instance R_RH170G001::JointTarget :init) r)) r))
    )
   (send-super :init)
   (setq _motor_mode (round __motor_mode))
   (setq _joint __joint)
   self)
  (:motor_mode
   (&optional __motor_mode)
   (if __motor_mode (setq _motor_mode __motor_mode)) _motor_mode)
  (:joint
   (&rest __joint)
   (if (keywordp (car __joint))
       (send* _joint __joint)
     (progn
       (if __joint (setq _joint (car __joint)))
       _joint)))
  (:serialization-length
   ()
   (+
    ;; int8 _motor_mode
    1
    ;; R_RH170G001/JointTarget[13] _joint
    (apply #'+ (send-all _joint :serialization-length))
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int8 _motor_mode
       (write-byte _motor_mode s)
     ;; R_RH170G001/JointTarget[13] _joint
     (dolist (elem _joint)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int8 _motor_mode
     (setq _motor_mode (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _motor_mode 127) (setq _motor_mode (- _motor_mode 256)))
   ;; R_RH170G001/JointTarget[13] _joint
   (dotimes (i 13)
     (send (elt _joint i) :deserialize buf ptr-) (incf ptr- (send (elt _joint i) :serialization-length))
     )
   ;;
   self)
  )

(setf (get R_RH170G001::LegTarget :md5sum-) "b95d2e2464e87357e193edda6b07d29d")
(setf (get R_RH170G001::LegTarget :datatype-) "R_RH170G001/LegTarget")
(setf (get R_RH170G001::LegTarget :definition-)
      "
int8 motor_mode
JointTarget[13] joint

================================================================================
MSG: R_RH170G001/JointTarget
float32 torq
float32 speed
float32 pos
float32 kp
float32 kd

")



(provide :R_RH170G001/LegTarget "b95d2e2464e87357e193edda6b07d29d")


