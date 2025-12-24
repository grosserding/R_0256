; Auto-generated. Do not edit!


(cl:in-package R_RH170G001-msg)


;//! \htmlinclude LegMotionSta.msg.html

(cl:defclass <LegMotionSta> (roslisp-msg-protocol:ros-message)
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
   (moving
    :reader moving
    :initarg :moving
    :type cl:integer
    :initform 0))
)

(cl:defclass LegMotionSta (<LegMotionSta>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LegMotionSta>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LegMotionSta)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name R_RH170G001-msg:<LegMotionSta> is deprecated: use R_RH170G001-msg:LegMotionSta instead.")))

(cl:ensure-generic-function 'head_msg-val :lambda-list '(m))
(cl:defmethod head_msg-val ((m <LegMotionSta>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:head_msg-val is deprecated.  Use R_RH170G001-msg:head_msg instead.")
  (head_msg m))

(cl:ensure-generic-function 'mode-val :lambda-list '(m))
(cl:defmethod mode-val ((m <LegMotionSta>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:mode-val is deprecated.  Use R_RH170G001-msg:mode instead.")
  (mode m))

(cl:ensure-generic-function 'moving-val :lambda-list '(m))
(cl:defmethod moving-val ((m <LegMotionSta>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:moving-val is deprecated.  Use R_RH170G001-msg:moving instead.")
  (moving m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LegMotionSta>) ostream)
  "Serializes a message object of type '<LegMotionSta>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'head_msg) ostream)
  (cl:let* ((signed (cl:slot-value msg 'mode)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'moving)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LegMotionSta>) istream)
  "Deserializes a message object of type '<LegMotionSta>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'head_msg) istream)
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'mode) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'moving) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LegMotionSta>)))
  "Returns string type for a message object of type '<LegMotionSta>"
  "R_RH170G001/LegMotionSta")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LegMotionSta)))
  "Returns string type for a message object of type 'LegMotionSta"
  "R_RH170G001/LegMotionSta")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LegMotionSta>)))
  "Returns md5sum for a message object of type '<LegMotionSta>"
  "05672553c0d75fb29885c0d5047b7082")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LegMotionSta)))
  "Returns md5sum for a message object of type 'LegMotionSta"
  "05672553c0d75fb29885c0d5047b7082")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LegMotionSta>)))
  "Returns full string definition for message of type '<LegMotionSta>"
  (cl:format cl:nil "Header head_msg~%int8 mode~%int32 moving~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LegMotionSta)))
  "Returns full string definition for message of type 'LegMotionSta"
  (cl:format cl:nil "Header head_msg~%int8 mode~%int32 moving~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LegMotionSta>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'head_msg))
     1
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LegMotionSta>))
  "Converts a ROS message object to a list"
  (cl:list 'LegMotionSta
    (cl:cons ':head_msg (head_msg msg))
    (cl:cons ':mode (mode msg))
    (cl:cons ':moving (moving msg))
))
