; Auto-generated. Do not edit!


(cl:in-package R_RH170G001-msg)


;//! \htmlinclude ChasisWheelState.msg.html

(cl:defclass <ChasisWheelState> (roslisp-msg-protocol:ros-message)
  ((head_msg
    :reader head_msg
    :initarg :head_msg
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (bms
    :reader bms
    :initarg :bms
    :type R_RH170G001-msg:BMSOutputReg
    :initform (cl:make-instance 'R_RH170G001-msg:BMSOutputReg))
   (bmsLeadAcid
    :reader bmsLeadAcid
    :initarg :bmsLeadAcid
    :type R_RH170G001-msg:BMSLeadAcidOutputReg
    :initform (cl:make-instance 'R_RH170G001-msg:BMSLeadAcidOutputReg))
   (quickStop
    :reader quickStop
    :initarg :quickStop
    :type cl:boolean
    :initform cl:nil)
   (collisionF
    :reader collisionF
    :initarg :collisionF
    :type cl:boolean
    :initform cl:nil)
   (collisionB
    :reader collisionB
    :initarg :collisionB
    :type cl:boolean
    :initform cl:nil)
   (speed
    :reader speed
    :initarg :speed
    :type cl:float
    :initform 0.0)
   (angularSpeed
    :reader angularSpeed
    :initarg :angularSpeed
    :type cl:float
    :initform 0.0)
   (pos
    :reader pos
    :initarg :pos
    :type cl:float
    :initform 0.0)
   (motorPos
    :reader motorPos
    :initarg :motorPos
    :type (cl:vector cl:float)
   :initform (cl:make-array 2 :element-type 'cl:float :initial-element 0.0))
   (motorStaSpeed
    :reader motorStaSpeed
    :initarg :motorStaSpeed
    :type (cl:vector cl:float)
   :initform (cl:make-array 2 :element-type 'cl:float :initial-element 0.0)))
)

(cl:defclass ChasisWheelState (<ChasisWheelState>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ChasisWheelState>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ChasisWheelState)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name R_RH170G001-msg:<ChasisWheelState> is deprecated: use R_RH170G001-msg:ChasisWheelState instead.")))

(cl:ensure-generic-function 'head_msg-val :lambda-list '(m))
(cl:defmethod head_msg-val ((m <ChasisWheelState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:head_msg-val is deprecated.  Use R_RH170G001-msg:head_msg instead.")
  (head_msg m))

(cl:ensure-generic-function 'bms-val :lambda-list '(m))
(cl:defmethod bms-val ((m <ChasisWheelState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:bms-val is deprecated.  Use R_RH170G001-msg:bms instead.")
  (bms m))

(cl:ensure-generic-function 'bmsLeadAcid-val :lambda-list '(m))
(cl:defmethod bmsLeadAcid-val ((m <ChasisWheelState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:bmsLeadAcid-val is deprecated.  Use R_RH170G001-msg:bmsLeadAcid instead.")
  (bmsLeadAcid m))

(cl:ensure-generic-function 'quickStop-val :lambda-list '(m))
(cl:defmethod quickStop-val ((m <ChasisWheelState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:quickStop-val is deprecated.  Use R_RH170G001-msg:quickStop instead.")
  (quickStop m))

(cl:ensure-generic-function 'collisionF-val :lambda-list '(m))
(cl:defmethod collisionF-val ((m <ChasisWheelState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:collisionF-val is deprecated.  Use R_RH170G001-msg:collisionF instead.")
  (collisionF m))

(cl:ensure-generic-function 'collisionB-val :lambda-list '(m))
(cl:defmethod collisionB-val ((m <ChasisWheelState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:collisionB-val is deprecated.  Use R_RH170G001-msg:collisionB instead.")
  (collisionB m))

(cl:ensure-generic-function 'speed-val :lambda-list '(m))
(cl:defmethod speed-val ((m <ChasisWheelState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:speed-val is deprecated.  Use R_RH170G001-msg:speed instead.")
  (speed m))

(cl:ensure-generic-function 'angularSpeed-val :lambda-list '(m))
(cl:defmethod angularSpeed-val ((m <ChasisWheelState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:angularSpeed-val is deprecated.  Use R_RH170G001-msg:angularSpeed instead.")
  (angularSpeed m))

(cl:ensure-generic-function 'pos-val :lambda-list '(m))
(cl:defmethod pos-val ((m <ChasisWheelState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:pos-val is deprecated.  Use R_RH170G001-msg:pos instead.")
  (pos m))

(cl:ensure-generic-function 'motorPos-val :lambda-list '(m))
(cl:defmethod motorPos-val ((m <ChasisWheelState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:motorPos-val is deprecated.  Use R_RH170G001-msg:motorPos instead.")
  (motorPos m))

(cl:ensure-generic-function 'motorStaSpeed-val :lambda-list '(m))
(cl:defmethod motorStaSpeed-val ((m <ChasisWheelState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:motorStaSpeed-val is deprecated.  Use R_RH170G001-msg:motorStaSpeed instead.")
  (motorStaSpeed m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ChasisWheelState>) ostream)
  "Serializes a message object of type '<ChasisWheelState>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'head_msg) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'bms) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'bmsLeadAcid) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'quickStop) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'collisionF) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'collisionB) 1 0)) ostream)
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'speed))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'angularSpeed))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'pos))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'motorPos))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'motorStaSpeed))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ChasisWheelState>) istream)
  "Deserializes a message object of type '<ChasisWheelState>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'head_msg) istream)
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'bms) istream)
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'bmsLeadAcid) istream)
    (cl:setf (cl:slot-value msg 'quickStop) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'collisionF) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'collisionB) (cl:not (cl:zerop (cl:read-byte istream))))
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
    (cl:setf (cl:slot-value msg 'angularSpeed) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'pos) (roslisp-utils:decode-single-float-bits bits)))
  (cl:setf (cl:slot-value msg 'motorPos) (cl:make-array 2))
  (cl:let ((vals (cl:slot-value msg 'motorPos)))
    (cl:dotimes (i 2)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits)))))
  (cl:setf (cl:slot-value msg 'motorStaSpeed) (cl:make-array 2))
  (cl:let ((vals (cl:slot-value msg 'motorStaSpeed)))
    (cl:dotimes (i 2)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ChasisWheelState>)))
  "Returns string type for a message object of type '<ChasisWheelState>"
  "R_RH170G001/ChasisWheelState")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ChasisWheelState)))
  "Returns string type for a message object of type 'ChasisWheelState"
  "R_RH170G001/ChasisWheelState")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ChasisWheelState>)))
  "Returns md5sum for a message object of type '<ChasisWheelState>"
  "2cb02106efef344ae3c1a83aa42afc70")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ChasisWheelState)))
  "Returns md5sum for a message object of type 'ChasisWheelState"
  "2cb02106efef344ae3c1a83aa42afc70")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ChasisWheelState>)))
  "Returns full string definition for message of type '<ChasisWheelState>"
  (cl:format cl:nil "Header head_msg~%BMSOutputReg bms~%BMSLeadAcidOutputReg bmsLeadAcid~%bool quickStop~%bool collisionF~%bool collisionB~%float32 speed~%float32 angularSpeed~%float32 pos~%float32[2] motorPos~%float32[2] motorStaSpeed~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: R_RH170G001/BMSOutputReg~%uint32 batChargeStus~%int16 current~%uint16 maxVol #mV~%uint16 minVol~%uint16 totalVol~%int8 maxTemp~%int8 minTemp~%uint16 cycles~%uint16 curBattery~%uint16 totalBattery~%uint8 reserved~%~%================================================================================~%MSG: R_RH170G001/BMSLeadAcidOutputReg~%uint8 curPctofBattary~%float32 totalVol~%float32 curBattary~%float32 current~%uint32 leftTime~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ChasisWheelState)))
  "Returns full string definition for message of type 'ChasisWheelState"
  (cl:format cl:nil "Header head_msg~%BMSOutputReg bms~%BMSLeadAcidOutputReg bmsLeadAcid~%bool quickStop~%bool collisionF~%bool collisionB~%float32 speed~%float32 angularSpeed~%float32 pos~%float32[2] motorPos~%float32[2] motorStaSpeed~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: R_RH170G001/BMSOutputReg~%uint32 batChargeStus~%int16 current~%uint16 maxVol #mV~%uint16 minVol~%uint16 totalVol~%int8 maxTemp~%int8 minTemp~%uint16 cycles~%uint16 curBattery~%uint16 totalBattery~%uint8 reserved~%~%================================================================================~%MSG: R_RH170G001/BMSLeadAcidOutputReg~%uint8 curPctofBattary~%float32 totalVol~%float32 curBattary~%float32 current~%uint32 leftTime~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ChasisWheelState>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'head_msg))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'bms))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'bmsLeadAcid))
     1
     1
     1
     4
     4
     4
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'motorPos) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'motorStaSpeed) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ChasisWheelState>))
  "Converts a ROS message object to a list"
  (cl:list 'ChasisWheelState
    (cl:cons ':head_msg (head_msg msg))
    (cl:cons ':bms (bms msg))
    (cl:cons ':bmsLeadAcid (bmsLeadAcid msg))
    (cl:cons ':quickStop (quickStop msg))
    (cl:cons ':collisionF (collisionF msg))
    (cl:cons ':collisionB (collisionB msg))
    (cl:cons ':speed (speed msg))
    (cl:cons ':angularSpeed (angularSpeed msg))
    (cl:cons ':pos (pos msg))
    (cl:cons ':motorPos (motorPos msg))
    (cl:cons ':motorStaSpeed (motorStaSpeed msg))
))
