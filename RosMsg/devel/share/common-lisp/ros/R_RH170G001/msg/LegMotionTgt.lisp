; Auto-generated. Do not edit!


(cl:in-package R_RH170G001-msg)


;//! \htmlinclude LegMotionTgt.msg.html

(cl:defclass <LegMotionTgt> (roslisp-msg-protocol:ros-message)
  ((head_msg
    :reader head_msg
    :initarg :head_msg
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (mode
    :reader mode
    :initarg :mode
    :type cl:fixnum
    :initform 0)
   (moveVelFB
    :reader moveVelFB
    :initarg :moveVelFB
    :type cl:float
    :initform 0.0)
   (moveVelLR
    :reader moveVelLR
    :initarg :moveVelLR
    :type cl:float
    :initform 0.0)
   (moveRotYaw
    :reader moveRotYaw
    :initarg :moveRotYaw
    :type cl:float
    :initform 0.0))
)

(cl:defclass LegMotionTgt (<LegMotionTgt>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LegMotionTgt>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LegMotionTgt)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name R_RH170G001-msg:<LegMotionTgt> is deprecated: use R_RH170G001-msg:LegMotionTgt instead.")))

(cl:ensure-generic-function 'head_msg-val :lambda-list '(m))
(cl:defmethod head_msg-val ((m <LegMotionTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:head_msg-val is deprecated.  Use R_RH170G001-msg:head_msg instead.")
  (head_msg m))

(cl:ensure-generic-function 'mode-val :lambda-list '(m))
(cl:defmethod mode-val ((m <LegMotionTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:mode-val is deprecated.  Use R_RH170G001-msg:mode instead.")
  (mode m))

(cl:ensure-generic-function 'moveVelFB-val :lambda-list '(m))
(cl:defmethod moveVelFB-val ((m <LegMotionTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:moveVelFB-val is deprecated.  Use R_RH170G001-msg:moveVelFB instead.")
  (moveVelFB m))

(cl:ensure-generic-function 'moveVelLR-val :lambda-list '(m))
(cl:defmethod moveVelLR-val ((m <LegMotionTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:moveVelLR-val is deprecated.  Use R_RH170G001-msg:moveVelLR instead.")
  (moveVelLR m))

(cl:ensure-generic-function 'moveRotYaw-val :lambda-list '(m))
(cl:defmethod moveRotYaw-val ((m <LegMotionTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:moveRotYaw-val is deprecated.  Use R_RH170G001-msg:moveRotYaw instead.")
  (moveRotYaw m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LegMotionTgt>) ostream)
  "Serializes a message object of type '<LegMotionTgt>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'head_msg) ostream)
  (cl:let* ((signed (cl:slot-value msg 'mode)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'moveVelFB))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'moveVelLR))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'moveRotYaw))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LegMotionTgt>) istream)
  "Deserializes a message object of type '<LegMotionTgt>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'head_msg) istream)
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'mode) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'moveVelFB) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'moveVelLR) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'moveRotYaw) (roslisp-utils:decode-single-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LegMotionTgt>)))
  "Returns string type for a message object of type '<LegMotionTgt>"
  "R_RH170G001/LegMotionTgt")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LegMotionTgt)))
  "Returns string type for a message object of type 'LegMotionTgt"
  "R_RH170G001/LegMotionTgt")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LegMotionTgt>)))
  "Returns md5sum for a message object of type '<LegMotionTgt>"
  "4dd72643017248beecba7365129195c3")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LegMotionTgt)))
  "Returns md5sum for a message object of type 'LegMotionTgt"
  "4dd72643017248beecba7365129195c3")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LegMotionTgt>)))
  "Returns full string definition for message of type '<LegMotionTgt>"
  (cl:format cl:nil "Header head_msg~%int8 mode~%float32 moveVelFB~%float32 moveVelLR~%float32 moveRotYaw~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LegMotionTgt)))
  "Returns full string definition for message of type 'LegMotionTgt"
  (cl:format cl:nil "Header head_msg~%int8 mode~%float32 moveVelFB~%float32 moveVelLR~%float32 moveRotYaw~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LegMotionTgt>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'head_msg))
     1
     4
     4
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LegMotionTgt>))
  "Converts a ROS message object to a list"
  (cl:list 'LegMotionTgt
    (cl:cons ':head_msg (head_msg msg))
    (cl:cons ':mode (mode msg))
    (cl:cons ':moveVelFB (moveVelFB msg))
    (cl:cons ':moveVelLR (moveVelLR msg))
    (cl:cons ':moveRotYaw (moveRotYaw msg))
))
