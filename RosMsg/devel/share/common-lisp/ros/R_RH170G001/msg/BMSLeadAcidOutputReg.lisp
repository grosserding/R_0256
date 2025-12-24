; Auto-generated. Do not edit!


(cl:in-package R_RH170G001-msg)


;//! \htmlinclude BMSLeadAcidOutputReg.msg.html

(cl:defclass <BMSLeadAcidOutputReg> (roslisp-msg-protocol:ros-message)
  ((curPctofBattary
    :reader curPctofBattary
    :initarg :curPctofBattary
    :type cl:fixnum
    :initform 0)
   (totalVol
    :reader totalVol
    :initarg :totalVol
    :type cl:float
    :initform 0.0)
   (curBattary
    :reader curBattary
    :initarg :curBattary
    :type cl:float
    :initform 0.0)
   (current
    :reader current
    :initarg :current
    :type cl:float
    :initform 0.0)
   (leftTime
    :reader leftTime
    :initarg :leftTime
    :type cl:integer
    :initform 0))
)

(cl:defclass BMSLeadAcidOutputReg (<BMSLeadAcidOutputReg>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <BMSLeadAcidOutputReg>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'BMSLeadAcidOutputReg)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name R_RH170G001-msg:<BMSLeadAcidOutputReg> is deprecated: use R_RH170G001-msg:BMSLeadAcidOutputReg instead.")))

(cl:ensure-generic-function 'curPctofBattary-val :lambda-list '(m))
(cl:defmethod curPctofBattary-val ((m <BMSLeadAcidOutputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:curPctofBattary-val is deprecated.  Use R_RH170G001-msg:curPctofBattary instead.")
  (curPctofBattary m))

(cl:ensure-generic-function 'totalVol-val :lambda-list '(m))
(cl:defmethod totalVol-val ((m <BMSLeadAcidOutputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:totalVol-val is deprecated.  Use R_RH170G001-msg:totalVol instead.")
  (totalVol m))

(cl:ensure-generic-function 'curBattary-val :lambda-list '(m))
(cl:defmethod curBattary-val ((m <BMSLeadAcidOutputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:curBattary-val is deprecated.  Use R_RH170G001-msg:curBattary instead.")
  (curBattary m))

(cl:ensure-generic-function 'current-val :lambda-list '(m))
(cl:defmethod current-val ((m <BMSLeadAcidOutputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:current-val is deprecated.  Use R_RH170G001-msg:current instead.")
  (current m))

(cl:ensure-generic-function 'leftTime-val :lambda-list '(m))
(cl:defmethod leftTime-val ((m <BMSLeadAcidOutputReg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:leftTime-val is deprecated.  Use R_RH170G001-msg:leftTime instead.")
  (leftTime m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <BMSLeadAcidOutputReg>) ostream)
  "Serializes a message object of type '<BMSLeadAcidOutputReg>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'curPctofBattary)) ostream)
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'totalVol))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'curBattary))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'current))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'leftTime)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'leftTime)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'leftTime)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'leftTime)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <BMSLeadAcidOutputReg>) istream)
  "Deserializes a message object of type '<BMSLeadAcidOutputReg>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'curPctofBattary)) (cl:read-byte istream))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'totalVol) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'curBattary) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'current) (roslisp-utils:decode-single-float-bits bits)))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'leftTime)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'leftTime)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'leftTime)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'leftTime)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<BMSLeadAcidOutputReg>)))
  "Returns string type for a message object of type '<BMSLeadAcidOutputReg>"
  "R_RH170G001/BMSLeadAcidOutputReg")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'BMSLeadAcidOutputReg)))
  "Returns string type for a message object of type 'BMSLeadAcidOutputReg"
  "R_RH170G001/BMSLeadAcidOutputReg")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<BMSLeadAcidOutputReg>)))
  "Returns md5sum for a message object of type '<BMSLeadAcidOutputReg>"
  "73936df94ef6e1d7dbba2306a6421b71")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'BMSLeadAcidOutputReg)))
  "Returns md5sum for a message object of type 'BMSLeadAcidOutputReg"
  "73936df94ef6e1d7dbba2306a6421b71")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<BMSLeadAcidOutputReg>)))
  "Returns full string definition for message of type '<BMSLeadAcidOutputReg>"
  (cl:format cl:nil "uint8 curPctofBattary~%float32 totalVol~%float32 curBattary~%float32 current~%uint32 leftTime~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'BMSLeadAcidOutputReg)))
  "Returns full string definition for message of type 'BMSLeadAcidOutputReg"
  (cl:format cl:nil "uint8 curPctofBattary~%float32 totalVol~%float32 curBattary~%float32 current~%uint32 leftTime~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <BMSLeadAcidOutputReg>))
  (cl:+ 0
     1
     4
     4
     4
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <BMSLeadAcidOutputReg>))
  "Converts a ROS message object to a list"
  (cl:list 'BMSLeadAcidOutputReg
    (cl:cons ':curPctofBattary (curPctofBattary msg))
    (cl:cons ':totalVol (totalVol msg))
    (cl:cons ':curBattary (curBattary msg))
    (cl:cons ':current (current msg))
    (cl:cons ':leftTime (leftTime msg))
))
