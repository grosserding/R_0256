; Auto-generated. Do not edit!


(cl:in-package R_RH170G001-msg)


;//! \htmlinclude JointTarget.msg.html

(cl:defclass <JointTarget> (roslisp-msg-protocol:ros-message)
  ((torq
    :reader torq
    :initarg :torq
    :type cl:float
    :initform 0.0)
   (speed
    :reader speed
    :initarg :speed
    :type cl:float
    :initform 0.0)
   (pos
    :reader pos
    :initarg :pos
    :type cl:float
    :initform 0.0)
   (kp
    :reader kp
    :initarg :kp
    :type cl:float
    :initform 0.0)
   (kd
    :reader kd
    :initarg :kd
    :type cl:float
    :initform 0.0))
)

(cl:defclass JointTarget (<JointTarget>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <JointTarget>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'JointTarget)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name R_RH170G001-msg:<JointTarget> is deprecated: use R_RH170G001-msg:JointTarget instead.")))

(cl:ensure-generic-function 'torq-val :lambda-list '(m))
(cl:defmethod torq-val ((m <JointTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:torq-val is deprecated.  Use R_RH170G001-msg:torq instead.")
  (torq m))

(cl:ensure-generic-function 'speed-val :lambda-list '(m))
(cl:defmethod speed-val ((m <JointTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:speed-val is deprecated.  Use R_RH170G001-msg:speed instead.")
  (speed m))

(cl:ensure-generic-function 'pos-val :lambda-list '(m))
(cl:defmethod pos-val ((m <JointTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:pos-val is deprecated.  Use R_RH170G001-msg:pos instead.")
  (pos m))

(cl:ensure-generic-function 'kp-val :lambda-list '(m))
(cl:defmethod kp-val ((m <JointTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:kp-val is deprecated.  Use R_RH170G001-msg:kp instead.")
  (kp m))

(cl:ensure-generic-function 'kd-val :lambda-list '(m))
(cl:defmethod kd-val ((m <JointTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:kd-val is deprecated.  Use R_RH170G001-msg:kd instead.")
  (kd m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <JointTarget>) ostream)
  "Serializes a message object of type '<JointTarget>"
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'torq))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'speed))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'pos))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'kp))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'kd))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <JointTarget>) istream)
  "Deserializes a message object of type '<JointTarget>"
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'torq) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'speed) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'pos) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'kp) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'kd) (roslisp-utils:decode-single-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<JointTarget>)))
  "Returns string type for a message object of type '<JointTarget>"
  "R_RH170G001/JointTarget")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'JointTarget)))
  "Returns string type for a message object of type 'JointTarget"
  "R_RH170G001/JointTarget")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<JointTarget>)))
  "Returns md5sum for a message object of type '<JointTarget>"
  "814a1ec6b3027f40a4d3ebe57653f65d")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'JointTarget)))
  "Returns md5sum for a message object of type 'JointTarget"
  "814a1ec6b3027f40a4d3ebe57653f65d")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<JointTarget>)))
  "Returns full string definition for message of type '<JointTarget>"
  (cl:format cl:nil "float32 torq~%float32 speed~%float32 pos~%float32 kp~%float32 kd~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'JointTarget)))
  "Returns full string definition for message of type 'JointTarget"
  (cl:format cl:nil "float32 torq~%float32 speed~%float32 pos~%float32 kp~%float32 kd~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <JointTarget>))
  (cl:+ 0
     4
     4
     4
     4
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <JointTarget>))
  "Converts a ROS message object to a list"
  (cl:list 'JointTarget
    (cl:cons ':torq (torq msg))
    (cl:cons ':speed (speed msg))
    (cl:cons ':pos (pos msg))
    (cl:cons ':kp (kp msg))
    (cl:cons ':kd (kd msg))
))
