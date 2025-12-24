; Auto-generated. Do not edit!


(cl:in-package R_RH170G001-msg)


;//! \htmlinclude MotorDriverOutputReg.msg.html

(cl:defclass <MotorDriverOutputReg> (roslisp-msg-protocol:ros-message)
  ((pos
    :reader pos
    :initarg :pos
    :type cl:integer
    :initform 0)
   (vel
    :reader vel
    :initarg :vel
    :type cl:integer
    :initform 0)
   (curr
    :reader curr
    :initarg :curr
    :type cl:fixnum
    :initform 0)
   (err
    :reader err
    :initarg :err
    :type cl:fixnum
    :initform 0)
   (sta
    :reader sta
    :initarg :sta
    :type cl:fixnum
    :initform 0)
   (gpio
    :reader gpio
    :initarg :gpio
    :type cl:fixnum
    :initform 0))
)

(cl:defclass MotorDriverOutputReg (<MotorDriverOutputReg>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MotorDriverOutputReg>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MotorDriverOutputReg)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name R_RH170G001-msg:<MotorDriverOutputReg> is deprecated: use R_RH170G001-msg:MotorDriverOutputReg instead.")))

(cl:ensure-generic-function 'pos-val :lambda-list '(m))
(cl:defmethod pos-val ((m <MotorDriverOutputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:pos-val is deprecated.  Use R_RH170G001-msg:pos instead.")
  (pos m))

(cl:ensure-generic-function 'vel-val :lambda-list '(m))
(cl:defmethod vel-val ((m <MotorDriverOutputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:vel-val is deprecated.  Use R_RH170G001-msg:vel instead.")
  (vel m))

(cl:ensure-generic-function 'curr-val :lambda-list '(m))
(cl:defmethod curr-val ((m <MotorDriverOutputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:curr-val is deprecated.  Use R_RH170G001-msg:curr instead.")
  (curr m))

(cl:ensure-generic-function 'err-val :lambda-list '(m))
(cl:defmethod err-val ((m <MotorDriverOutputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:err-val is deprecated.  Use R_RH170G001-msg:err instead.")
  (err m))

(cl:ensure-generic-function 'sta-val :lambda-list '(m))
(cl:defmethod sta-val ((m <MotorDriverOutputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:sta-val is deprecated.  Use R_RH170G001-msg:sta instead.")
  (sta m))

(cl:ensure-generic-function 'gpio-val :lambda-list '(m))
(cl:defmethod gpio-val ((m <MotorDriverOutputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:gpio-val is deprecated.  Use R_RH170G001-msg:gpio instead.")
  (gpio m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MotorDriverOutputReg>) ostream)
  "Serializes a message object of type '<MotorDriverOutputReg>"
  (cl:let* ((signed (cl:slot-value msg 'pos)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'vel)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'curr)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 65536) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    )
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'err)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'err)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'sta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'sta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'gpio)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'gpio)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MotorDriverOutputReg>) istream)
  "Deserializes a message object of type '<MotorDriverOutputReg>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'pos) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'vel) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'curr) (cl:if (cl:< unsigned 32768) unsigned (cl:- unsigned 65536))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'err)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'err)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'sta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'sta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'gpio)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'gpio)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MotorDriverOutputReg>)))
  "Returns string type for a message object of type '<MotorDriverOutputReg>"
  "R_RH170G001/MotorDriverOutputReg")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MotorDriverOutputReg)))
  "Returns string type for a message object of type 'MotorDriverOutputReg"
  "R_RH170G001/MotorDriverOutputReg")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MotorDriverOutputReg>)))
  "Returns md5sum for a message object of type '<MotorDriverOutputReg>"
  "708adcb04ab4e479573d8dd09fc41f2c")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MotorDriverOutputReg)))
  "Returns md5sum for a message object of type 'MotorDriverOutputReg"
  "708adcb04ab4e479573d8dd09fc41f2c")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MotorDriverOutputReg>)))
  "Returns full string definition for message of type '<MotorDriverOutputReg>"
  (cl:format cl:nil "int32 pos~%int32 vel~%int16 curr~%uint16 err~%uint16 sta~%uint16 gpio~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MotorDriverOutputReg)))
  "Returns full string definition for message of type 'MotorDriverOutputReg"
  (cl:format cl:nil "int32 pos~%int32 vel~%int16 curr~%uint16 err~%uint16 sta~%uint16 gpio~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MotorDriverOutputReg>))
  (cl:+ 0
     4
     4
     2
     2
     2
     2
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MotorDriverOutputReg>))
  "Converts a ROS message object to a list"
  (cl:list 'MotorDriverOutputReg
    (cl:cons ':pos (pos msg))
    (cl:cons ':vel (vel msg))
    (cl:cons ':curr (curr msg))
    (cl:cons ':err (err msg))
    (cl:cons ':sta (sta msg))
    (cl:cons ':gpio (gpio msg))
))
