;; Auto-generated. Do not edit!


(when (boundp 'R_RH170G001::MotorDriverInputReg)
  (if (not (find-package "R_RH170G001"))
    (make-package "R_RH170G001"))
  (shadow 'MotorDriverInputReg (find-package "R_RH170G001")))
(unless (find-package "R_RH170G001::MOTORDRIVERINPUTREG")
  (make-package "R_RH170G001::MOTORDRIVERINPUTREG"))

(in-package "ROS")
;;//! \htmlinclude MotorDriverInputReg.msg.html


(defclass R_RH170G001::MotorDriverInputReg
  :super ros::object
  :slots (_refpos _refvel _refcurr _mode _profAcc _profVel ))

(defmethod R_RH170G001::MotorDriverInputReg
  (:init
   (&key
    ((:refpos __refpos) 0)
    ((:refvel __refvel) 0)
    ((:refcurr __refcurr) 0)
    ((:mode __mode) 0)
    ((:profAcc __profAcc) 0)
    ((:profVel __profVel) 0)
    )
   (send-super :init)
   (setq _refpos (round __refpos))
   (setq _refvel (round __refvel))
   (setq _refcurr (round __refcurr))
   (setq _mode (round __mode))
   (setq _profAcc (round __profAcc))
   (setq _profVel (round __profVel))
   self)
  (:refpos
   (&optional __refpos)
   (if __refpos (setq _refpos __refpos)) _refpos)
  (:refvel
   (&optional __refvel)
   (if __refvel (setq _refvel __refvel)) _refvel)
  (:refcurr
   (&optional __refcurr)
   (if __refcurr (setq _refcurr __refcurr)) _refcurr)
  (:mode
   (&optional __mode)
   (if __mode (setq _mode __mode)) _mode)
  (:profAcc
   (&optional __profAcc)
   (if __profAcc (setq _profAcc __profAcc)) _profAcc)
  (:profVel
   (&optional __profVel)
   (if __profVel (setq _profVel __profVel)) _profVel)
  (:serialization-length
   ()
   (+
    ;; int32 _refpos
    4
    ;; int32 _refvel
    4
    ;; int16 _refcurr
    2
    ;; uint8 _mode
    1
    ;; uint32 _profAcc
    4
    ;; uint32 _profVel
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _refpos
       (write-long _refpos s)
     ;; int32 _refvel
       (write-long _refvel s)
     ;; int16 _refcurr
       (write-word _refcurr s)
     ;; uint8 _mode
       (write-byte _mode s)
     ;; uint32 _profAcc
       (write-long _profAcc s)
     ;; uint32 _profVel
       (write-long _profVel s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _refpos
     (setq _refpos (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int32 _refvel
     (setq _refvel (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int16 _refcurr
     (setq _refcurr (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint8 _mode
     (setq _mode (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint32 _profAcc
     (setq _profAcc (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _profVel
     (setq _profVel (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get R_RH170G001::MotorDriverInputReg :md5sum-) "b485da3eff5aa46f5508fa9352b0fad9")
(setf (get R_RH170G001::MotorDriverInputReg :datatype-) "R_RH170G001/MotorDriverInputReg")
(setf (get R_RH170G001::MotorDriverInputReg :definition-)
      "int32 refpos
int32 refvel
int16 refcurr
uint8 mode
uint32 profAcc
uint32 profVel

")



(provide :R_RH170G001/MotorDriverInputReg "b485da3eff5aa46f5508fa9352b0fad9")


