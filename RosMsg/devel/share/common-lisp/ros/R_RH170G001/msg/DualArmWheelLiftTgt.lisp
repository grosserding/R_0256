; Auto-generated. Do not edit!


(cl:in-package R_RH170G001-msg)


;//! \htmlinclude DualArmWheelLiftTgt.msg.html

(cl:defclass <DualArmWheelLiftTgt> (roslisp-msg-protocol:ros-message)
  ((hands
    :reader hands
    :initarg :hands
    :type R_RH170G001-msg:HandMotionTgt
    :initform (cl:make-instance 'R_RH170G001-msg:HandMotionTgt))
   (headRotPitch
    :reader headRotPitch
    :initarg :headRotPitch
    :type cl:float
    :initform 0.0)
   (headRotPitchSpd
    :reader headRotPitchSpd
    :initarg :headRotPitchSpd
    :type cl:float
    :initform 0.0)
   (headRotPitchMode
    :reader headRotPitchMode
    :initarg :headRotPitchMode
    :type cl:fixnum
    :initform 0)
   (headRotSpd
    :reader headRotSpd
    :initarg :headRotSpd
    :type cl:float
    :initform 0.0)
   (headRotYaw
    :reader headRotYaw
    :initarg :headRotYaw
    :type cl:float
    :initform 0.0)
   (headRotYawMode
    :reader headRotYawMode
    :initarg :headRotYawMode
    :type cl:fixnum
    :initform 0)
   (bodyRotYaw
    :reader bodyRotYaw
    :initarg :bodyRotYaw
    :type cl:float
    :initform 0.0)
   (bodyRotSpd
    :reader bodyRotSpd
    :initarg :bodyRotSpd
    :type cl:float
    :initform 0.0)
   (bodyRotYawMode
    :reader bodyRotYawMode
    :initarg :bodyRotYawMode
    :type cl:fixnum
    :initform 0)
   (liftPosZ
    :reader liftPosZ
    :initarg :liftPosZ
    :type cl:float
    :initform 0.0)
   (liftPosZSpd
    :reader liftPosZSpd
    :initarg :liftPosZSpd
    :type cl:float
    :initform 0.0)
   (liftPosZMode
    :reader liftPosZMode
    :initarg :liftPosZMode
    :type cl:fixnum
    :initform 0)
   (agvVelX
    :reader agvVelX
    :initarg :agvVelX
    :type cl:float
    :initform 0.0)
   (agvRotZ
    :reader agvRotZ
    :initarg :agvRotZ
    :type cl:float
    :initform 0.0)
   (lHandAngle
    :reader lHandAngle
    :initarg :lHandAngle
    :type (cl:vector cl:float)
   :initform (cl:make-array 6 :element-type 'cl:float :initial-element 0.0))
   (rHandAngle
    :reader rHandAngle
    :initarg :rHandAngle
    :type (cl:vector cl:float)
   :initform (cl:make-array 6 :element-type 'cl:float :initial-element 0.0)))
)

(cl:defclass DualArmWheelLiftTgt (<DualArmWheelLiftTgt>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <DualArmWheelLiftTgt>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'DualArmWheelLiftTgt)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name R_RH170G001-msg:<DualArmWheelLiftTgt> is deprecated: use R_RH170G001-msg:DualArmWheelLiftTgt instead.")))

(cl:ensure-generic-function 'hands-val :lambda-list '(m))
(cl:defmethod hands-val ((m <DualArmWheelLiftTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:hands-val is deprecated.  Use R_RH170G001-msg:hands instead.")
  (hands m))

(cl:ensure-generic-function 'headRotPitch-val :lambda-list '(m))
(cl:defmethod headRotPitch-val ((m <DualArmWheelLiftTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:headRotPitch-val is deprecated.  Use R_RH170G001-msg:headRotPitch instead.")
  (headRotPitch m))

(cl:ensure-generic-function 'headRotPitchSpd-val :lambda-list '(m))
(cl:defmethod headRotPitchSpd-val ((m <DualArmWheelLiftTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:headRotPitchSpd-val is deprecated.  Use R_RH170G001-msg:headRotPitchSpd instead.")
  (headRotPitchSpd m))

(cl:ensure-generic-function 'headRotPitchMode-val :lambda-list '(m))
(cl:defmethod headRotPitchMode-val ((m <DualArmWheelLiftTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:headRotPitchMode-val is deprecated.  Use R_RH170G001-msg:headRotPitchMode instead.")
  (headRotPitchMode m))

(cl:ensure-generic-function 'headRotSpd-val :lambda-list '(m))
(cl:defmethod headRotSpd-val ((m <DualArmWheelLiftTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:headRotSpd-val is deprecated.  Use R_RH170G001-msg:headRotSpd instead.")
  (headRotSpd m))

(cl:ensure-generic-function 'headRotYaw-val :lambda-list '(m))
(cl:defmethod headRotYaw-val ((m <DualArmWheelLiftTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:headRotYaw-val is deprecated.  Use R_RH170G001-msg:headRotYaw instead.")
  (headRotYaw m))

(cl:ensure-generic-function 'headRotYawMode-val :lambda-list '(m))
(cl:defmethod headRotYawMode-val ((m <DualArmWheelLiftTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:headRotYawMode-val is deprecated.  Use R_RH170G001-msg:headRotYawMode instead.")
  (headRotYawMode m))

(cl:ensure-generic-function 'bodyRotYaw-val :lambda-list '(m))
(cl:defmethod bodyRotYaw-val ((m <DualArmWheelLiftTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:bodyRotYaw-val is deprecated.  Use R_RH170G001-msg:bodyRotYaw instead.")
  (bodyRotYaw m))

(cl:ensure-generic-function 'bodyRotSpd-val :lambda-list '(m))
(cl:defmethod bodyRotSpd-val ((m <DualArmWheelLiftTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:bodyRotSpd-val is deprecated.  Use R_RH170G001-msg:bodyRotSpd instead.")
  (bodyRotSpd m))

(cl:ensure-generic-function 'bodyRotYawMode-val :lambda-list '(m))
(cl:defmethod bodyRotYawMode-val ((m <DualArmWheelLiftTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:bodyRotYawMode-val is deprecated.  Use R_RH170G001-msg:bodyRotYawMode instead.")
  (bodyRotYawMode m))

(cl:ensure-generic-function 'liftPosZ-val :lambda-list '(m))
(cl:defmethod liftPosZ-val ((m <DualArmWheelLiftTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:liftPosZ-val is deprecated.  Use R_RH170G001-msg:liftPosZ instead.")
  (liftPosZ m))

(cl:ensure-generic-function 'liftPosZSpd-val :lambda-list '(m))
(cl:defmethod liftPosZSpd-val ((m <DualArmWheelLiftTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:liftPosZSpd-val is deprecated.  Use R_RH170G001-msg:liftPosZSpd instead.")
  (liftPosZSpd m))

(cl:ensure-generic-function 'liftPosZMode-val :lambda-list '(m))
(cl:defmethod liftPosZMode-val ((m <DualArmWheelLiftTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:liftPosZMode-val is deprecated.  Use R_RH170G001-msg:liftPosZMode instead.")
  (liftPosZMode m))

(cl:ensure-generic-function 'agvVelX-val :lambda-list '(m))
(cl:defmethod agvVelX-val ((m <DualArmWheelLiftTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:agvVelX-val is deprecated.  Use R_RH170G001-msg:agvVelX instead.")
  (agvVelX m))

(cl:ensure-generic-function 'agvRotZ-val :lambda-list '(m))
(cl:defmethod agvRotZ-val ((m <DualArmWheelLiftTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:agvRotZ-val is deprecated.  Use R_RH170G001-msg:agvRotZ instead.")
  (agvRotZ m))

(cl:ensure-generic-function 'lHandAngle-val :lambda-list '(m))
(cl:defmethod lHandAngle-val ((m <DualArmWheelLiftTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:lHandAngle-val is deprecated.  Use R_RH170G001-msg:lHandAngle instead.")
  (lHandAngle m))

(cl:ensure-generic-function 'rHandAngle-val :lambda-list '(m))
(cl:defmethod rHandAngle-val ((m <DualArmWheelLiftTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:rHandAngle-val is deprecated.  Use R_RH170G001-msg:rHandAngle instead.")
  (rHandAngle m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <DualArmWheelLiftTgt>) ostream)
  "Serializes a message object of type '<DualArmWheelLiftTgt>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'hands) ostream)
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'headRotPitch))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'headRotPitchSpd))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let* ((signed (cl:slot-value msg 'headRotPitchMode)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'headRotSpd))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'headRotYaw))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let* ((signed (cl:slot-value msg 'headRotYawMode)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'bodyRotYaw))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'bodyRotSpd))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let* ((signed (cl:slot-value msg 'bodyRotYawMode)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'liftPosZ))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'liftPosZSpd))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let* ((signed (cl:slot-value msg 'liftPosZMode)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'agvVelX))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'agvRotZ))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'lHandAngle))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'rHandAngle))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <DualArmWheelLiftTgt>) istream)
  "Deserializes a message object of type '<DualArmWheelLiftTgt>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'hands) istream)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'headRotPitch) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'headRotPitchSpd) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'headRotPitchMode) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'headRotSpd) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'headRotYaw) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'headRotYawMode) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'bodyRotYaw) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'bodyRotSpd) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'bodyRotYawMode) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'liftPosZ) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'liftPosZSpd) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'liftPosZMode) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'agvVelX) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'agvRotZ) (roslisp-utils:decode-single-float-bits bits)))
  (cl:setf (cl:slot-value msg 'lHandAngle) (cl:make-array 6))
  (cl:let ((vals (cl:slot-value msg 'lHandAngle)))
    (cl:dotimes (i 6)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits)))))
  (cl:setf (cl:slot-value msg 'rHandAngle) (cl:make-array 6))
  (cl:let ((vals (cl:slot-value msg 'rHandAngle)))
    (cl:dotimes (i 6)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<DualArmWheelLiftTgt>)))
  "Returns string type for a message object of type '<DualArmWheelLiftTgt>"
  "R_RH170G001/DualArmWheelLiftTgt")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'DualArmWheelLiftTgt)))
  "Returns string type for a message object of type 'DualArmWheelLiftTgt"
  "R_RH170G001/DualArmWheelLiftTgt")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<DualArmWheelLiftTgt>)))
  "Returns md5sum for a message object of type '<DualArmWheelLiftTgt>"
  "4b8e31a848116f568488e55681c57d81")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'DualArmWheelLiftTgt)))
  "Returns md5sum for a message object of type 'DualArmWheelLiftTgt"
  "4b8e31a848116f568488e55681c57d81")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<DualArmWheelLiftTgt>)))
  "Returns full string definition for message of type '<DualArmWheelLiftTgt>"
  (cl:format cl:nil "HandMotionTgt hands~%float32 headRotPitch~%float32 headRotPitchSpd~%int8 headRotPitchMode~%float32 headRotSpd~%float32 headRotYaw~%int8 headRotYawMode~%float32 bodyRotYaw~%float32 bodyRotSpd~%int8 bodyRotYawMode~%float32 liftPosZ~%float32 liftPosZSpd~%int8 liftPosZMode~%float32 agvVelX~%float32 agvRotZ~%float32[6] lHandAngle~%float32[6] rHandAngle~%~%================================================================================~%MSG: R_RH170G001/HandMotionTgt~%Header head_msg~%float32[7] lJPosRef~%float32[7] rJPosRef~%uint16[7] lJcmd~%uint16[7] rJcmd~%uint16 lHandCmd~%uint16 rHandCmd~%uint16 lCrawCmd~%uint16 rCrawCmd~%uint16 lPumpCmd~%uint16 rPumpCmd~%uint16 lGpout~%uint16 rGpout~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'DualArmWheelLiftTgt)))
  "Returns full string definition for message of type 'DualArmWheelLiftTgt"
  (cl:format cl:nil "HandMotionTgt hands~%float32 headRotPitch~%float32 headRotPitchSpd~%int8 headRotPitchMode~%float32 headRotSpd~%float32 headRotYaw~%int8 headRotYawMode~%float32 bodyRotYaw~%float32 bodyRotSpd~%int8 bodyRotYawMode~%float32 liftPosZ~%float32 liftPosZSpd~%int8 liftPosZMode~%float32 agvVelX~%float32 agvRotZ~%float32[6] lHandAngle~%float32[6] rHandAngle~%~%================================================================================~%MSG: R_RH170G001/HandMotionTgt~%Header head_msg~%float32[7] lJPosRef~%float32[7] rJPosRef~%uint16[7] lJcmd~%uint16[7] rJcmd~%uint16 lHandCmd~%uint16 rHandCmd~%uint16 lCrawCmd~%uint16 rCrawCmd~%uint16 lPumpCmd~%uint16 rPumpCmd~%uint16 lGpout~%uint16 rGpout~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <DualArmWheelLiftTgt>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'hands))
     4
     4
     1
     4
     4
     1
     4
     4
     1
     4
     4
     1
     4
     4
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'lHandAngle) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'rHandAngle) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <DualArmWheelLiftTgt>))
  "Converts a ROS message object to a list"
  (cl:list 'DualArmWheelLiftTgt
    (cl:cons ':hands (hands msg))
    (cl:cons ':headRotPitch (headRotPitch msg))
    (cl:cons ':headRotPitchSpd (headRotPitchSpd msg))
    (cl:cons ':headRotPitchMode (headRotPitchMode msg))
    (cl:cons ':headRotSpd (headRotSpd msg))
    (cl:cons ':headRotYaw (headRotYaw msg))
    (cl:cons ':headRotYawMode (headRotYawMode msg))
    (cl:cons ':bodyRotYaw (bodyRotYaw msg))
    (cl:cons ':bodyRotSpd (bodyRotSpd msg))
    (cl:cons ':bodyRotYawMode (bodyRotYawMode msg))
    (cl:cons ':liftPosZ (liftPosZ msg))
    (cl:cons ':liftPosZSpd (liftPosZSpd msg))
    (cl:cons ':liftPosZMode (liftPosZMode msg))
    (cl:cons ':agvVelX (agvVelX msg))
    (cl:cons ':agvRotZ (agvRotZ msg))
    (cl:cons ':lHandAngle (lHandAngle msg))
    (cl:cons ':rHandAngle (rHandAngle msg))
))
