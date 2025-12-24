;; Auto-generated. Do not edit!


(when (boundp 'R_RH170G001::MotorDriverOutputReg)
  (if (not (find-package "R_RH170G001"))
    (make-package "R_RH170G001"))
  (shadow 'MotorDriverOutputReg (find-package "R_RH170G001")))
(unless (find-package "R_RH170G001::MOTORDRIVEROUTPUTREG")
  (make-package "R_RH170G001::MOTORDRIVEROUTPUTREG"))

(in-package "ROS")
;;//! \htmlinclude MotorDriverOutputReg.msg.html


(defclass R_RH170G001::MotorDriverOutputReg
  :super ros::object
  :slots (_pos _vel _curr _err _sta _gpio ))

(defmethod R_RH170G001::MotorDriverOutputReg
  (:init
   (&key
    ((:pos __pos) 0)
    ((:vel __vel) 0)
    ((:curr __curr) 0)
    ((:err __err) 0)
    ((:sta __sta) 0)
    ((:gpio __gpio) 0)
    )
   (send-super :init)
   (setq _pos (round __pos))
   (setq _vel (round __vel))
   (setq _curr (round __curr))
   (setq _err (round __err))
   (setq _sta (round __sta))
   (setq _gpio (round __gpio))
   self)
  (:pos
   (&optional __pos)
   (if __pos (setq _pos __pos)) _pos)
  (:vel
   (&optional __vel)
   (if __vel (setq _vel __vel)) _vel)
  (:curr
   (&optional __curr)
   (if __curr (setq _curr __curr)) _curr)
  (:err
   (&optional __err)
   (if __err (setq _err __err)) _err)
  (:sta
   (&optional __sta)
   (if __sta (setq _sta __sta)) _sta)
  (:gpio
   (&optional __gpio)
   (if __gpio (setq _gpio __gpio)) _gpio)
  (:serialization-length
   ()
   (+
    ;; int32 _pos
    4
    ;; int32 _vel
    4
    ;; int16 _curr
    2
    ;; uint16 _err
    2
    ;; uint16 _sta
    2
    ;; uint16 _gpio
    2
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _pos
       (write-long _pos s)
     ;; int32 _vel
       (write-long _vel s)
     ;; int16 _curr
       (write-word _curr s)
     ;; uint16 _err
       (write-word _err s)
     ;; uint16 _sta
       (write-word _sta s)
     ;; uint16 _gpio
       (write-word _gpio s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _pos
     (setq _pos (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int32 _vel
     (setq _vel (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int16 _curr
     (setq _curr (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _err
     (setq _err (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _sta
     (setq _sta (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _gpio
     (setq _gpio (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;;
   self)
  )

(setf (get R_RH170G001::MotorDriverOutputReg :md5sum-) "708adcb04ab4e479573d8dd09fc41f2c")
(setf (get R_RH170G001::MotorDriverOutputReg :datatype-) "R_RH170G001/MotorDriverOutputReg")
(setf (get R_RH170G001::MotorDriverOutputReg :definition-)
      "int32 pos
int32 vel
int16 curr
uint16 err
uint16 sta
uint16 gpio

")



(provide :R_RH170G001/MotorDriverOutputReg "708adcb04ab4e479573d8dd09fc41f2c")


