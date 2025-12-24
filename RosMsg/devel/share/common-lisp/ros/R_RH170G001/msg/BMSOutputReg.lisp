; Auto-generated. Do not edit!


(cl:in-package R_RH170G001-msg)


;//! \htmlinclude BMSOutputReg.msg.html

(cl:defclass <BMSOutputReg> (roslisp-msg-protocol:ros-message)
  ((batChargeStus
    :reader batChargeStus
    :initarg :batChargeStus
    :type cl:integer
    :initform 0)
   (current
    :reader current
    :initarg :current
    :type cl:fixnum
    :initform 0)
   (maxVol
    :reader maxVol
    :initarg :maxVol
    :type cl:fixnum
    :initform 0)
   (minVol
    :reader minVol
    :initarg :minVol
    :type cl:fixnum
    :initform 0)
   (totalVol
    :reader totalVol
    :initarg :totalVol
    :type cl:fixnum
    :initform 0)
   (maxTemp
    :reader maxTemp
    :initarg :maxTemp
    :type cl:fixnum
    :initform 0)
   (minTemp
    :reader minTemp
    :initarg :minTemp
    :type cl:fixnum
    :initform 0)
   (cycles
    :reader cycles
    :initarg :cycles
    :type cl:fixnum
    :initform 0)
   (curBattery
    :reader curBattery
    :initarg :curBattery
    :type cl:fixnum
    :initform 0)
   (totalBattery
    :reader totalBattery
    :initarg :totalBattery
    :type cl:fixnum
    :initform 0)
   (reserved
    :reader reserved
    :initarg :reserved
    :type cl:fixnum
    :initform 0))
)

(cl:defclass BMSOutputReg (<BMSOutputReg>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <BMSOutputReg>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'BMSOutputReg)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name R_RH170G001-msg:<BMSOutputReg> is deprecated: use R_RH170G001-msg:BMSOutputReg instead.")))

(cl:ensure-generic-function 'batChargeStus-val :lambda-list '(m))
(cl:defmethod batChargeStus-val ((m <BMSOutputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:batChargeStus-val is deprecated.  Use R_RH170G001-msg:batChargeStus instead.")
  (batChargeStus m))

(cl:ensure-generic-function 'current-val :lambda-list '(m))
(cl:defmethod current-val ((m <BMSOutputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:current-val is deprecated.  Use R_RH170G001-msg:current instead.")
  (current m))

(cl:ensure-generic-function 'maxVol-val :lambda-list '(m))
(cl:defmethod maxVol-val ((m <BMSOutputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:maxVol-val is deprecated.  Use R_RH170G001-msg:maxVol instead.")
  (maxVol m))

(cl:ensure-generic-function 'minVol-val :lambda-list '(m))
(cl:defmethod minVol-val ((m <BMSOutputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:minVol-val is deprecated.  Use R_RH170G001-msg:minVol instead.")
  (minVol m))

(cl:ensure-generic-function 'totalVol-val :lambda-list '(m))
(cl:defmethod totalVol-val ((m <BMSOutputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:totalVol-val is deprecated.  Use R_RH170G001-msg:totalVol instead.")
  (totalVol m))

(cl:ensure-generic-function 'maxTemp-val :lambda-list '(m))
(cl:defmethod maxTemp-val ((m <BMSOutputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:maxTemp-val is deprecated.  Use R_RH170G001-msg:maxTemp instead.")
  (maxTemp m))

(cl:ensure-generic-function 'minTemp-val :lambda-list '(m))
(cl:defmethod minTemp-val ((m <BMSOutputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:minTemp-val is deprecated.  Use R_RH170G001-msg:minTemp instead.")
  (minTemp m))

(cl:ensure-generic-function 'cycles-val :lambda-list '(m))
(cl:defmethod cycles-val ((m <BMSOutputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:cycles-val is deprecated.  Use R_RH170G001-msg:cycles instead.")
  (cycles m))

(cl:ensure-generic-function 'curBattery-val :lambda-list '(m))
(cl:defmethod curBattery-val ((m <BMSOutputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:curBattery-val is deprecated.  Use R_RH170G001-msg:curBattery instead.")
  (curBattery m))

(cl:ensure-generic-function 'totalBattery-val :lambda-list '(m))
(cl:defmethod totalBattery-val ((m <BMSOutputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:totalBattery-val is deprecated.  Use R_RH170G001-msg:totalBattery instead.")
  (totalBattery m))

(cl:ensure-generic-function 'reserved-val :lambda-list '(m))
(cl:defmethod reserved-val ((m <BMSOutputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:reserved-val is deprecated.  Use R_RH170G001-msg:reserved instead.")
  (reserved m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <BMSOutputReg>) ostream)
  "Serializes a message object of type '<BMSOutputReg>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'batChargeStus)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'batChargeStus)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'batChargeStus)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'batChargeStus)) ostream)
  (cl:let* ((signed (cl:slot-value msg 'current)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 65536) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    )
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'maxVol)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'maxVol)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'minVol)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'minVol)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'totalVol)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'totalVol)) ostream)
  (cl:let* ((signed (cl:slot-value msg 'maxTemp)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'minTemp)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'cycles)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'cycles)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'curBattery)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'curBattery)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'totalBattery)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'totalBattery)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'reserved)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <BMSOutputReg>) istream)
  "Deserializes a message object of type '<BMSOutputReg>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'batChargeStus)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'batChargeStus)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'batChargeStus)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'batChargeStus)) (cl:read-byte istream))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'current) (cl:if (cl:< unsigned 32768) unsigned (cl:- unsigned 65536))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'maxVol)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'maxVol)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'minVol)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'minVol)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'totalVol)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'totalVol)) (cl:read-byte istream))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'maxTemp) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'minTemp) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'cycles)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'cycles)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'curBattery)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'curBattery)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'totalBattery)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'totalBattery)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'reserved)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<BMSOutputReg>)))
  "Returns string type for a message object of type '<BMSOutputReg>"
  "R_RH170G001/BMSOutputReg")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'BMSOutputReg)))
  "Returns string type for a message object of type 'BMSOutputReg"
  "R_RH170G001/BMSOutputReg")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<BMSOutputReg>)))
  "Returns md5sum for a message object of type '<BMSOutputReg>"
  "9a08eb1a67c19540e89288658a487d87")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'BMSOutputReg)))
  "Returns md5sum for a message object of type 'BMSOutputReg"
  "9a08eb1a67c19540e89288658a487d87")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<BMSOutputReg>)))
  "Returns full string definition for message of type '<BMSOutputReg>"
  (cl:format cl:nil "uint32 batChargeStus~%int16 current~%uint16 maxVol #mV~%uint16 minVol~%uint16 totalVol~%int8 maxTemp~%int8 minTemp~%uint16 cycles~%uint16 curBattery~%uint16 totalBattery~%uint8 reserved~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'BMSOutputReg)))
  "Returns full string definition for message of type 'BMSOutputReg"
  (cl:format cl:nil "uint32 batChargeStus~%int16 current~%uint16 maxVol #mV~%uint16 minVol~%uint16 totalVol~%int8 maxTemp~%int8 minTemp~%uint16 cycles~%uint16 curBattery~%uint16 totalBattery~%uint8 reserved~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <BMSOutputReg>))
  (cl:+ 0
     4
     2
     2
     2
     2
     1
     1
     2
     2
     2
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <BMSOutputReg>))
  "Converts a ROS message object to a list"
  (cl:list 'BMSOutputReg
    (cl:cons ':batChargeStus (batChargeStus msg))
    (cl:cons ':current (current msg))
    (cl:cons ':maxVol (maxVol msg))
    (cl:cons ':minVol (minVol msg))
    (cl:cons ':totalVol (totalVol msg))
    (cl:cons ':maxTemp (maxTemp msg))
    (cl:cons ':minTemp (minTemp msg))
    (cl:cons ':cycles (cycles msg))
    (cl:cons ':curBattery (curBattery msg))
    (cl:cons ':totalBattery (totalBattery msg))
    (cl:cons ':reserved (reserved msg))
))
