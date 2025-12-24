;; Auto-generated. Do not edit!


(when (boundp 'R_RH170G001::BMSOutputReg)
  (if (not (find-package "R_RH170G001"))
    (make-package "R_RH170G001"))
  (shadow 'BMSOutputReg (find-package "R_RH170G001")))
(unless (find-package "R_RH170G001::BMSOUTPUTREG")
  (make-package "R_RH170G001::BMSOUTPUTREG"))

(in-package "ROS")
;;//! \htmlinclude BMSOutputReg.msg.html


(defclass R_RH170G001::BMSOutputReg
  :super ros::object
  :slots (_batChargeStus _current _maxVol _minVol _totalVol _maxTemp _minTemp _cycles _curBattery _totalBattery _reserved ))

(defmethod R_RH170G001::BMSOutputReg
  (:init
   (&key
    ((:batChargeStus __batChargeStus) 0)
    ((:current __current) 0)
    ((:maxVol __maxVol) 0)
    ((:minVol __minVol) 0)
    ((:totalVol __totalVol) 0)
    ((:maxTemp __maxTemp) 0)
    ((:minTemp __minTemp) 0)
    ((:cycles __cycles) 0)
    ((:curBattery __curBattery) 0)
    ((:totalBattery __totalBattery) 0)
    ((:reserved __reserved) 0)
    )
   (send-super :init)
   (setq _batChargeStus (round __batChargeStus))
   (setq _current (round __current))
   (setq _maxVol (round __maxVol))
   (setq _minVol (round __minVol))
   (setq _totalVol (round __totalVol))
   (setq _maxTemp (round __maxTemp))
   (setq _minTemp (round __minTemp))
   (setq _cycles (round __cycles))
   (setq _curBattery (round __curBattery))
   (setq _totalBattery (round __totalBattery))
   (setq _reserved (round __reserved))
   self)
  (:batChargeStus
   (&optional __batChargeStus)
   (if __batChargeStus (setq _batChargeStus __batChargeStus)) _batChargeStus)
  (:current
   (&optional __current)
   (if __current (setq _current __current)) _current)
  (:maxVol
   (&optional __maxVol)
   (if __maxVol (setq _maxVol __maxVol)) _maxVol)
  (:minVol
   (&optional __minVol)
   (if __minVol (setq _minVol __minVol)) _minVol)
  (:totalVol
   (&optional __totalVol)
   (if __totalVol (setq _totalVol __totalVol)) _totalVol)
  (:maxTemp
   (&optional __maxTemp)
   (if __maxTemp (setq _maxTemp __maxTemp)) _maxTemp)
  (:minTemp
   (&optional __minTemp)
   (if __minTemp (setq _minTemp __minTemp)) _minTemp)
  (:cycles
   (&optional __cycles)
   (if __cycles (setq _cycles __cycles)) _cycles)
  (:curBattery
   (&optional __curBattery)
   (if __curBattery (setq _curBattery __curBattery)) _curBattery)
  (:totalBattery
   (&optional __totalBattery)
   (if __totalBattery (setq _totalBattery __totalBattery)) _totalBattery)
  (:reserved
   (&optional __reserved)
   (if __reserved (setq _reserved __reserved)) _reserved)
  (:serialization-length
   ()
   (+
    ;; uint32 _batChargeStus
    4
    ;; int16 _current
    2
    ;; uint16 _maxVol
    2
    ;; uint16 _minVol
    2
    ;; uint16 _totalVol
    2
    ;; int8 _maxTemp
    1
    ;; int8 _minTemp
    1
    ;; uint16 _cycles
    2
    ;; uint16 _curBattery
    2
    ;; uint16 _totalBattery
    2
    ;; uint8 _reserved
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint32 _batChargeStus
       (write-long _batChargeStus s)
     ;; int16 _current
       (write-word _current s)
     ;; uint16 _maxVol
       (write-word _maxVol s)
     ;; uint16 _minVol
       (write-word _minVol s)
     ;; uint16 _totalVol
       (write-word _totalVol s)
     ;; int8 _maxTemp
       (write-byte _maxTemp s)
     ;; int8 _minTemp
       (write-byte _minTemp s)
     ;; uint16 _cycles
       (write-word _cycles s)
     ;; uint16 _curBattery
       (write-word _curBattery s)
     ;; uint16 _totalBattery
       (write-word _totalBattery s)
     ;; uint8 _reserved
       (write-byte _reserved s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint32 _batChargeStus
     (setq _batChargeStus (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int16 _current
     (setq _current (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _maxVol
     (setq _maxVol (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _minVol
     (setq _minVol (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _totalVol
     (setq _totalVol (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; int8 _maxTemp
     (setq _maxTemp (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _maxTemp 127) (setq _maxTemp (- _maxTemp 256)))
   ;; int8 _minTemp
     (setq _minTemp (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _minTemp 127) (setq _minTemp (- _minTemp 256)))
   ;; uint16 _cycles
     (setq _cycles (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _curBattery
     (setq _curBattery (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint16 _totalBattery
     (setq _totalBattery (sys::peek buf ptr- :short)) (incf ptr- 2)
   ;; uint8 _reserved
     (setq _reserved (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(setf (get R_RH170G001::BMSOutputReg :md5sum-) "9a08eb1a67c19540e89288658a487d87")
(setf (get R_RH170G001::BMSOutputReg :datatype-) "R_RH170G001/BMSOutputReg")
(setf (get R_RH170G001::BMSOutputReg :definition-)
      "uint32 batChargeStus
int16 current
uint16 maxVol #mV
uint16 minVol
uint16 totalVol
int8 maxTemp
int8 minTemp
uint16 cycles
uint16 curBattery
uint16 totalBattery
uint8 reserved

")



(provide :R_RH170G001/BMSOutputReg "9a08eb1a67c19540e89288658a487d87")


