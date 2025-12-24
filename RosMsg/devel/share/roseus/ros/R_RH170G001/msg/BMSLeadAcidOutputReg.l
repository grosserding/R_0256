;; Auto-generated. Do not edit!


(when (boundp 'R_RH170G001::BMSLeadAcidOutputReg)
  (if (not (find-package "R_RH170G001"))
    (make-package "R_RH170G001"))
  (shadow 'BMSLeadAcidOutputReg (find-package "R_RH170G001")))
(unless (find-package "R_RH170G001::BMSLEADACIDOUTPUTREG")
  (make-package "R_RH170G001::BMSLEADACIDOUTPUTREG"))

(in-package "ROS")
;;//! \htmlinclude BMSLeadAcidOutputReg.msg.html


(defclass R_RH170G001::BMSLeadAcidOutputReg
  :super ros::object
  :slots (_curPctofBattary _totalVol _curBattary _current _leftTime ))

(defmethod R_RH170G001::BMSLeadAcidOutputReg
  (:init
   (&key
    ((:curPctofBattary __curPctofBattary) 0)
    ((:totalVol __totalVol) 0.0)
    ((:curBattary __curBattary) 0.0)
    ((:current __current) 0.0)
    ((:leftTime __leftTime) 0)
    )
   (send-super :init)
   (setq _curPctofBattary (round __curPctofBattary))
   (setq _totalVol (float __totalVol))
   (setq _curBattary (float __curBattary))
   (setq _current (float __current))
   (setq _leftTime (round __leftTime))
   self)
  (:curPctofBattary
   (&optional __curPctofBattary)
   (if __curPctofBattary (setq _curPctofBattary __curPctofBattary)) _curPctofBattary)
  (:totalVol
   (&optional __totalVol)
   (if __totalVol (setq _totalVol __totalVol)) _totalVol)
  (:curBattary
   (&optional __curBattary)
   (if __curBattary (setq _curBattary __curBattary)) _curBattary)
  (:current
   (&optional __current)
   (if __current (setq _current __current)) _current)
  (:leftTime
   (&optional __leftTime)
   (if __leftTime (setq _leftTime __leftTime)) _leftTime)
  (:serialization-length
   ()
   (+
    ;; uint8 _curPctofBattary
    1
    ;; float32 _totalVol
    4
    ;; float32 _curBattary
    4
    ;; float32 _current
    4
    ;; uint32 _leftTime
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _curPctofBattary
       (write-byte _curPctofBattary s)
     ;; float32 _totalVol
       (sys::poke _totalVol (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _curBattary
       (sys::poke _curBattary (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _current
       (sys::poke _current (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; uint32 _leftTime
       (write-long _leftTime s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _curPctofBattary
     (setq _curPctofBattary (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; float32 _totalVol
     (setq _totalVol (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _curBattary
     (setq _curBattary (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _current
     (setq _current (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; uint32 _leftTime
     (setq _leftTime (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get R_RH170G001::BMSLeadAcidOutputReg :md5sum-) "73936df94ef6e1d7dbba2306a6421b71")
(setf (get R_RH170G001::BMSLeadAcidOutputReg :datatype-) "R_RH170G001/BMSLeadAcidOutputReg")
(setf (get R_RH170G001::BMSLeadAcidOutputReg :definition-)
      "uint8 curPctofBattary
float32 totalVol
float32 curBattary
float32 current
uint32 leftTime

")



(provide :R_RH170G001/BMSLeadAcidOutputReg "73936df94ef6e1d7dbba2306a6421b71")


