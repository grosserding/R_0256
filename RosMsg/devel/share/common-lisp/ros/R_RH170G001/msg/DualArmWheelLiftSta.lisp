; Auto-generated. Do not edit!


(cl:in-package R_RH170G001-msg)


;//! \htmlinclude DualArmWheelLiftSta.msg.html

(cl:defclass <DualArmWheelLiftSta> (roslisp-msg-protocol:ros-message)
  ((devReady
    :reader devReady
    :initarg :devReady
    :type cl:boolean
    :initform cl:nil)
   (hands
    :reader hands
    :initarg :hands
    :type R_RH170G001-msg:HandMotionState
    :initform (cl:make-instance 'R_RH170G001-msg:HandMotionState))
   (headRotPitch
    :reader headRotPitch
    :initarg :headRotPitch
    :type cl:float
    :initform 0.0)
   (headRotYaw
    :reader headRotYaw
    :initarg :headRotYaw
    :type cl:float
    :initform 0.0)
   (bodyRotYaw
    :reader bodyRotYaw
    :initarg :bodyRotYaw
    :type cl:float
    :initform 0.0)
   (liftPosZ
    :reader liftPosZ
    :initarg :liftPosZ
    :type cl:float
    :initform 0.0)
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

(cl:defclass DualArmWheelLiftSta (<DualArmWheelLiftSta>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <DualArmWheelLiftSta>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'DualArmWheelLiftSta)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name R_RH170G001-msg:<DualArmWheelLiftSta> is deprecated: use R_RH170G001-msg:DualArmWheelLiftSta instead.")))

(cl:ensure-generic-function 'devReady-val :lambda-list '(m))
(cl:defmethod devReady-val ((m <DualArmWheelLiftSta>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:devReady-val is deprecated.  Use R_RH170G001-msg:devReady instead.")
  (devReady m))

(cl:ensure-generic-function 'hands-val :lambda-list '(m))
(cl:defmethod hands-val ((m <DualArmWheelLiftSta>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:hands-val is deprecated.  Use R_RH170G001-msg:hands instead.")
  (hands m))

(cl:ensure-generic-function 'headRotPitch-val :lambda-list '(m))
(cl:defmethod headRotPitch-val ((m <DualArmWheelLiftSta>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:headRotPitch-val is deprecated.  Use R_RH170G001-msg:headRotPitch instead.")
  (headRotPitch m))

(cl:ensure-generic-function 'headRotYaw-val :lambda-list '(m))
(cl:defmethod headRotYaw-val ((m <DualArmWheelLiftSta>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:headRotYaw-val is deprecated.  Use R_RH170G001-msg:headRotYaw instead.")
  (headRotYaw m))

(cl:ensure-generic-function 'bodyRotYaw-val :lambda-list '(m))
(cl:defmethod bodyRotYaw-val ((m <DualArmWheelLiftSta>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:bodyRotYaw-val is deprecated.  Use R_RH170G001-msg:bodyRotYaw instead.")
  (bodyRotYaw m))

(cl:ensure-generic-function 'liftPosZ-val :lambda-list '(m))
(cl:defmethod liftPosZ-val ((m <DualArmWheelLiftSta>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:liftPosZ-val is deprecated.  Use R_RH170G001-msg:liftPosZ instead.")
  (liftPosZ m))

(cl:ensure-generic-function 'agvVelX-val :lambda-list '(m))
(cl:defmethod agvVelX-val ((m <DualArmWheelLiftSta>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:agvVelX-val is deprecated.  Use R_RH170G001-msg:agvVelX instead.")
  (agvVelX m))

(cl:ensure-generic-function 'agvRotZ-val :lambda-list '(m))
(cl:defmethod agvRotZ-val ((m <DualArmWheelLiftSta>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:agvRotZ-val is deprecated.  Use R_RH170G001-msg:agvRotZ instead.")
  (agvRotZ m))

(cl:ensure-generic-function 'lHandAngle-val :lambda-list '(m))
(cl:defmethod lHandAngle-val ((m <DualArmWheelLiftSta>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:lHandAngle-val is deprecated.  Use R_RH170G001-msg:lHandAngle instead.")
  (lHandAngle m))

(cl:ensure-generic-function 'rHandAngle-val :lambda-list '(m))
(cl:defmethod rHandAngle-val ((m <DualArmWheelLiftSta>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:rHandAngle-val is deprecated.  Use R_RH170G001-msg:rHandAngle instead.")
  (rHandAngle m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <DualArmWheelLiftSta>) ostream)
  "Serializes a message object of type '<DualArmWheelLiftSta>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'devReady) 1 0)) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'hands) ostream)
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'headRotPitch))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'headRotYaw))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'bodyRotYaw))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'liftPosZ))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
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
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <DualArmWheelLiftSta>) istream)
  "Deserializes a message object of type '<DualArmWheelLiftSta>"
    (cl:setf (cl:slot-value msg 'devReady) (cl:not (cl:zerop (cl:read-byte istream))))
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
    (cl:setf (cl:slot-value msg 'headRotYaw) (roslisp-utils:decode-single-float-bits bits)))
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
    (cl:setf (cl:slot-value msg 'liftPosZ) (roslisp-utils:decode-single-float-bits bits)))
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<DualArmWheelLiftSta>)))
  "Returns string type for a message object of type '<DualArmWheelLiftSta>"
  "R_RH170G001/DualArmWheelLiftSta")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'DualArmWheelLiftSta)))
  "Returns string type for a message object of type 'DualArmWheelLiftSta"
  "R_RH170G001/DualArmWheelLiftSta")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<DualArmWheelLiftSta>)))
  "Returns md5sum for a message object of type '<DualArmWheelLiftSta>"
  "5a3dad9644d6c8b0963deb4b6c1f3e4b")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'DualArmWheelLiftSta)))
  "Returns md5sum for a message object of type 'DualArmWheelLiftSta"
  "5a3dad9644d6c8b0963deb4b6c1f3e4b")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<DualArmWheelLiftSta>)))
  "Returns full string definition for message of type '<DualArmWheelLiftSta>"
  (cl:format cl:nil "bool devReady~%HandMotionState hands~%float32 headRotPitch~%float32 headRotYaw~%float32 bodyRotYaw~%float32 liftPosZ~%float32 agvVelX~%float32 agvRotZ~%float32[6] lHandAngle~%float32[6] rHandAngle~%~%================================================================================~%MSG: R_RH170G001/HandMotionState~%Header head_msg~%float32[7] lJPos~%float32[7] rJPos~%float32[7] lJVel~%float32[7] rJVel~%float32[7] lJCurr~%float32[7] rJCurr~%uint16[7] lJErr~%uint16[7] rJErr~%uint16[7] lJsta~%uint16[7] rJsta~%float32[6] lForceTorq~%float32[6] rForceTorq~%uint16 lHandSta~%uint16 rHandSta~%uint16 lCrawSta~%uint16 rCrawSta~%uint16 lPumpSta~%uint16 rPumpSta~%uint16 lGpista~%uint16 rGpista~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'DualArmWheelLiftSta)))
  "Returns full string definition for message of type 'DualArmWheelLiftSta"
  (cl:format cl:nil "bool devReady~%HandMotionState hands~%float32 headRotPitch~%float32 headRotYaw~%float32 bodyRotYaw~%float32 liftPosZ~%float32 agvVelX~%float32 agvRotZ~%float32[6] lHandAngle~%float32[6] rHandAngle~%~%================================================================================~%MSG: R_RH170G001/HandMotionState~%Header head_msg~%float32[7] lJPos~%float32[7] rJPos~%float32[7] lJVel~%float32[7] rJVel~%float32[7] lJCurr~%float32[7] rJCurr~%uint16[7] lJErr~%uint16[7] rJErr~%uint16[7] lJsta~%uint16[7] rJsta~%float32[6] lForceTorq~%float32[6] rForceTorq~%uint16 lHandSta~%uint16 rHandSta~%uint16 lCrawSta~%uint16 rCrawSta~%uint16 lPumpSta~%uint16 rPumpSta~%uint16 lGpista~%uint16 rGpista~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <DualArmWheelLiftSta>))
  (cl:+ 0
     1
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'hands))
     4
     4
     4
     4
     4
     4
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'lHandAngle) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'rHandAngle) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <DualArmWheelLiftSta>))
  "Converts a ROS message object to a list"
  (cl:list 'DualArmWheelLiftSta
    (cl:cons ':devReady (devReady msg))
    (cl:cons ':hands (hands msg))
    (cl:cons ':headRotPitch (headRotPitch msg))
    (cl:cons ':headRotYaw (headRotYaw msg))
    (cl:cons ':bodyRotYaw (bodyRotYaw msg))
    (cl:cons ':liftPosZ (liftPosZ msg))
    (cl:cons ':agvVelX (agvVelX msg))
    (cl:cons ':agvRotZ (agvRotZ msg))
    (cl:cons ':lHandAngle (lHandAngle msg))
    (cl:cons ':rHandAngle (rHandAngle msg))
))
