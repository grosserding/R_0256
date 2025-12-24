; Auto-generated. Do not edit!


(cl:in-package R_RH170G001-msg)


;//! \htmlinclude MotorDriverInputReg.msg.html

(cl:defclass <MotorDriverInputReg> (roslisp-msg-protocol:ros-message)
  ((refpos
    :reader refpos
    :initarg :refpos
    :type cl:integer
    :initform 0)
   (refvel
    :reader refvel
    :initarg :refvel
    :type cl:integer
    :initform 0)
   (refcurr
    :reader refcurr
    :initarg :refcurr
    :type cl:fixnum
    :initform 0)
   (mode
    :reader mode
    :initarg :mode
    :type cl:fixnum
    :initform 0)
   (profAcc
    :reader profAcc
    :initarg :profAcc
    :type cl:integer
    :initform 0)
   (profVel
    :reader profVel
    :initarg :profVel
    :type cl:integer
    :initform 0))
)

(cl:defclass MotorDriverInputReg (<MotorDriverInputReg>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MotorDriverInputReg>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MotorDriverInputReg)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name R_RH170G001-msg:<MotorDriverInputReg> is deprecated: use R_RH170G001-msg:MotorDriverInputReg instead.")))

(cl:ensure-generic-function 'refpos-val :lambda-list '(m))
(cl:defmethod refpos-val ((m <MotorDriverInputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:refpos-val is deprecated.  Use R_RH170G001-msg:refpos instead.")
  (refpos m))

(cl:ensure-generic-function 'refvel-val :lambda-list '(m))
(cl:defmethod refvel-val ((m <MotorDriverInputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:refvel-val is deprecated.  Use R_RH170G001-msg:refvel instead.")
  (refvel m))

(cl:ensure-generic-function 'refcurr-val :lambda-list '(m))
(cl:defmethod refcurr-val ((m <MotorDriverInputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:refcurr-val is deprecated.  Use R_RH170G001-msg:refcurr instead.")
  (refcurr m))

(cl:ensure-generic-function 'mode-val :lambda-list '(m))
(cl:defmethod mode-val ((m <MotorDriverInputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:mode-val is deprecated.  Use R_RH170G001-msg:mode instead.")
  (mode m))

(cl:ensure-generic-function 'profAcc-val :lambda-list '(m))
(cl:defmethod profAcc-val ((m <MotorDriverInputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:profAcc-val is deprecated.  Use R_RH170G001-msg:profAcc instead.")
  (profAcc m))

(cl:ensure-generic-function 'profVel-val :lambda-list '(m))
(cl:defmethod profVel-val ((m <MotorDriverInputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:profVel-val is deprecated.  Use R_RH170G001-msg:profVel instead.")
  (profVel m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MotorDriverInputReg>) ostream)
  "Serializes a message object of type '<MotorDriverInputReg>"
  (cl:let* ((signed (cl:slot-value msg 'refpos)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'refvel)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'refcurr)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 65536) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    )
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'mode)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'profAcc)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'profAcc)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'profAcc)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'profAcc)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'profVel)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'profVel)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'profVel)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'profVel)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MotorDriverInputReg>) istream)
  "Deserializes a message object of type '<MotorDriverInputReg>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'refpos) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'refvel) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'refcurr) (cl:if (cl:< unsigned 32768) unsigned (cl:- unsigned 65536))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'mode)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'profAcc)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'profAcc)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'profAcc)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'profAcc)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'profVel)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'profVel)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'profVel)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'profVel)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MotorDriverInputReg>)))
  "Returns string type for a message object of type '<MotorDriverInputReg>"
  "R_RH170G001/MotorDriverInputReg")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MotorDriverInputReg)))
  "Returns string type for a message object of type 'MotorDriverInputReg"
  "R_RH170G001/MotorDriverInputReg")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MotorDriverInputReg>)))
  "Returns md5sum for a message object of type '<MotorDriverInputReg>"
  "b485da3eff5aa46f5508fa9352b0fad9")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MotorDriverInputReg)))
  "Returns md5sum for a message object of type 'MotorDriverInputReg"
  "b485da3eff5aa46f5508fa9352b0fad9")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MotorDriverInputReg>)))
  "Returns full string definition for message of type '<MotorDriverInputReg>"
  (cl:format cl:nil "int32 refpos~%int32 refvel~%int16 refcurr~%uint8 mode~%uint32 profAcc~%uint32 profVel~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MotorDriverInputReg)))
  "Returns full string definition for message of type 'MotorDriverInputReg"
  (cl:format cl:nil "int32 refpos~%int32 refvel~%int16 refcurr~%uint8 mode~%uint32 profAcc~%uint32 profVel~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MotorDriverInputReg>))
  (cl:+ 0
     4
     4
     2
     1
     4
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MotorDriverInputReg>))
  "Converts a ROS message object to a list"
  (cl:list 'MotorDriverInputReg
    (cl:cons ':refpos (refpos msg))
    (cl:cons ':refvel (refvel msg))
    (cl:cons ':refcurr (refcurr msg))
    (cl:cons ':mode (mode msg))
    (cl:cons ':profAcc (profAcc msg))
    (cl:cons ':profVel (profVel msg))
))
