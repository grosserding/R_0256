; Auto-generated. Do not edit!


(cl:in-package R_RH170G001-msg)


;//! \htmlinclude HandTarget.msg.html

(cl:defclass <HandTarget> (roslisp-msg-protocol:ros-message)
  ((head_msg
    :reader head_msg
    :initarg :head_msg
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (enable
    :reader enable
    :initarg :enable
    :type cl:fixnum
    :initform 0)
   (emgs
    :reader emgs
    :initarg :emgs
    :type cl:fixnum
    :initform 0)
   (reqGrep
    :reader reqGrep
    :initarg :reqGrep
    :type cl:fixnum
    :initform 0)
   (grepItemType
    :reader grepItemType
    :initarg :grepItemType
    :type cl:integer
    :initform 0)
   (bodyImuQ4
    :reader bodyImuQ4
    :initarg :bodyImuQ4
    :type (cl:vector cl:float)
   :initform (cl:make-array 4 :element-type 'cl:float :initial-element 0.0)))
)

(cl:defclass HandTarget (<HandTarget>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <HandTarget>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'HandTarget)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name R_RH170G001-msg:<HandTarget> is deprecated: use R_RH170G001-msg:HandTarget instead.")))

(cl:ensure-generic-function 'head_msg-val :lambda-list '(m))
(cl:defmethod head_msg-val ((m <HandTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:head_msg-val is deprecated.  Use R_RH170G001-msg:head_msg instead.")
  (head_msg m))

(cl:ensure-generic-function 'enable-val :lambda-list '(m))
(cl:defmethod enable-val ((m <HandTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:enable-val is deprecated.  Use R_RH170G001-msg:enable instead.")
  (enable m))

(cl:ensure-generic-function 'emgs-val :lambda-list '(m))
(cl:defmethod emgs-val ((m <HandTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:emgs-val is deprecated.  Use R_RH170G001-msg:emgs instead.")
  (emgs m))

(cl:ensure-generic-function 'reqGrep-val :lambda-list '(m))
(cl:defmethod reqGrep-val ((m <HandTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:reqGrep-val is deprecated.  Use R_RH170G001-msg:reqGrep instead.")
  (reqGrep m))

(cl:ensure-generic-function 'grepItemType-val :lambda-list '(m))
(cl:defmethod grepItemType-val ((m <HandTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:grepItemType-val is deprecated.  Use R_RH170G001-msg:grepItemType instead.")
  (grepItemType m))

(cl:ensure-generic-function 'bodyImuQ4-val :lambda-list '(m))
(cl:defmethod bodyImuQ4-val ((m <HandTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:bodyImuQ4-val is deprecated.  Use R_RH170G001-msg:bodyImuQ4 instead.")
  (bodyImuQ4 m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <HandTarget>) ostream)
  "Serializes a message object of type '<HandTarget>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'head_msg) ostream)
  (cl:let* ((signed (cl:slot-value msg 'enable)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'emgs)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'reqGrep)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'grepItemType)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'bodyImuQ4))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <HandTarget>) istream)
  "Deserializes a message object of type '<HandTarget>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'head_msg) istream)
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'enable) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'emgs) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'reqGrep) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'grepItemType) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
  (cl:setf (cl:slot-value msg 'bodyImuQ4) (cl:make-array 4))
  (cl:let ((vals (cl:slot-value msg 'bodyImuQ4)))
    (cl:dotimes (i 4)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<HandTarget>)))
  "Returns string type for a message object of type '<HandTarget>"
  "R_RH170G001/HandTarget")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'HandTarget)))
  "Returns string type for a message object of type 'HandTarget"
  "R_RH170G001/HandTarget")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<HandTarget>)))
  "Returns md5sum for a message object of type '<HandTarget>"
  "8b870188f4b410532b754587bc23d598")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'HandTarget)))
  "Returns md5sum for a message object of type 'HandTarget"
  "8b870188f4b410532b754587bc23d598")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<HandTarget>)))
  "Returns full string definition for message of type '<HandTarget>"
  (cl:format cl:nil "Header head_msg~%int8 enable ~%int8 emgs~%int8 reqGrep~%int32 grepItemType~%float32[4] bodyImuQ4~%~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'HandTarget)))
  "Returns full string definition for message of type 'HandTarget"
  (cl:format cl:nil "Header head_msg~%int8 enable ~%int8 emgs~%int8 reqGrep~%int32 grepItemType~%float32[4] bodyImuQ4~%~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <HandTarget>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'head_msg))
     1
     1
     1
     4
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'bodyImuQ4) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <HandTarget>))
  "Converts a ROS message object to a list"
  (cl:list 'HandTarget
    (cl:cons ':head_msg (head_msg msg))
    (cl:cons ':enable (enable msg))
    (cl:cons ':emgs (emgs msg))
    (cl:cons ':reqGrep (reqGrep msg))
    (cl:cons ':grepItemType (grepItemType msg))
    (cl:cons ':bodyImuQ4 (bodyImuQ4 msg))
))
