; Auto-generated. Do not edit!


(cl:in-package R_RH170G001-msg)


;//! \htmlinclude devCtrl.msg.html

(cl:defclass <devCtrl> (roslisp-msg-protocol:ros-message)
  ((head_msg
    :reader head_msg
    :initarg :head_msg
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (req_init
    :reader req_init
    :initarg :req_init
    :type cl:fixnum
    :initform 0)
   (req_selfDiagnose
    :reader req_selfDiagnose
    :initarg :req_selfDiagnose
    :type cl:fixnum
    :initform 0)
   (armMotroMode
    :reader armMotroMode
    :initarg :armMotroMode
    :type cl:fixnum
    :initform 0)
   (legMotorMode
    :reader legMotorMode
    :initarg :legMotorMode
    :type cl:fixnum
    :initform 0)
   (armMotionRefSel
    :reader armMotionRefSel
    :initarg :armMotionRefSel
    :type cl:fixnum
    :initform 0)
   (legMotionRefSel
    :reader legMotionRefSel
    :initarg :legMotionRefSel
    :type cl:fixnum
    :initform 0))
)

(cl:defclass devCtrl (<devCtrl>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <devCtrl>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'devCtrl)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name R_RH170G001-msg:<devCtrl> is deprecated: use R_RH170G001-msg:devCtrl instead.")))

(cl:ensure-generic-function 'head_msg-val :lambda-list '(m))
(cl:defmethod head_msg-val ((m <devCtrl>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:head_msg-val is deprecated.  Use R_RH170G001-msg:head_msg instead.")
  (head_msg m))

(cl:ensure-generic-function 'req_init-val :lambda-list '(m))
(cl:defmethod req_init-val ((m <devCtrl>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:req_init-val is deprecated.  Use R_RH170G001-msg:req_init instead.")
  (req_init m))

(cl:ensure-generic-function 'req_selfDiagnose-val :lambda-list '(m))
(cl:defmethod req_selfDiagnose-val ((m <devCtrl>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:req_selfDiagnose-val is deprecated.  Use R_RH170G001-msg:req_selfDiagnose instead.")
  (req_selfDiagnose m))

(cl:ensure-generic-function 'armMotroMode-val :lambda-list '(m))
(cl:defmethod armMotroMode-val ((m <devCtrl>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:armMotroMode-val is deprecated.  Use R_RH170G001-msg:armMotroMode instead.")
  (armMotroMode m))

(cl:ensure-generic-function 'legMotorMode-val :lambda-list '(m))
(cl:defmethod legMotorMode-val ((m <devCtrl>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:legMotorMode-val is deprecated.  Use R_RH170G001-msg:legMotorMode instead.")
  (legMotorMode m))

(cl:ensure-generic-function 'armMotionRefSel-val :lambda-list '(m))
(cl:defmethod armMotionRefSel-val ((m <devCtrl>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:armMotionRefSel-val is deprecated.  Use R_RH170G001-msg:armMotionRefSel instead.")
  (armMotionRefSel m))

(cl:ensure-generic-function 'legMotionRefSel-val :lambda-list '(m))
(cl:defmethod legMotionRefSel-val ((m <devCtrl>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:legMotionRefSel-val is deprecated.  Use R_RH170G001-msg:legMotionRefSel instead.")
  (legMotionRefSel m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <devCtrl>) ostream)
  "Serializes a message object of type '<devCtrl>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'head_msg) ostream)
  (cl:let* ((signed (cl:slot-value msg 'req_init)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'req_selfDiagnose)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'armMotroMode)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'legMotorMode)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'armMotionRefSel)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'legMotionRefSel)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <devCtrl>) istream)
  "Deserializes a message object of type '<devCtrl>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'head_msg) istream)
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'req_init) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'req_selfDiagnose) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'armMotroMode) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'legMotorMode) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'armMotionRefSel) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'legMotionRefSel) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<devCtrl>)))
  "Returns string type for a message object of type '<devCtrl>"
  "R_RH170G001/devCtrl")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'devCtrl)))
  "Returns string type for a message object of type 'devCtrl"
  "R_RH170G001/devCtrl")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<devCtrl>)))
  "Returns md5sum for a message object of type '<devCtrl>"
  "d266cb3b0f11f6909c59204a308ab1a8")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'devCtrl)))
  "Returns md5sum for a message object of type 'devCtrl"
  "d266cb3b0f11f6909c59204a308ab1a8")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<devCtrl>)))
  "Returns full string definition for message of type '<devCtrl>"
  (cl:format cl:nil "Header head_msg~%int8 req_init~%int8 req_selfDiagnose~%int8 armMotroMode~%int8 legMotorMode~%int8 armMotionRefSel~%int8 legMotionRefSel~%~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'devCtrl)))
  "Returns full string definition for message of type 'devCtrl"
  (cl:format cl:nil "Header head_msg~%int8 req_init~%int8 req_selfDiagnose~%int8 armMotroMode~%int8 legMotorMode~%int8 armMotionRefSel~%int8 legMotionRefSel~%~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <devCtrl>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'head_msg))
     1
     1
     1
     1
     1
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <devCtrl>))
  "Converts a ROS message object to a list"
  (cl:list 'devCtrl
    (cl:cons ':head_msg (head_msg msg))
    (cl:cons ':req_init (req_init msg))
    (cl:cons ':req_selfDiagnose (req_selfDiagnose msg))
    (cl:cons ':armMotroMode (armMotroMode msg))
    (cl:cons ':legMotorMode (legMotorMode msg))
    (cl:cons ':armMotionRefSel (armMotionRefSel msg))
    (cl:cons ':legMotionRefSel (legMotionRefSel msg))
))
