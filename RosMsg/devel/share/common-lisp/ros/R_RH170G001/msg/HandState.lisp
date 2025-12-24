; Auto-generated. Do not edit!


(cl:in-package R_RH170G001-msg)


;//! \htmlinclude HandState.msg.html

(cl:defclass <HandState> (roslisp-msg-protocol:ros-message)
  ((head_msg
    :reader head_msg
    :initarg :head_msg
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (dev_sta
    :reader dev_sta
    :initarg :dev_sta
    :type cl:fixnum
    :initform 0)
   (knock_detected
    :reader knock_detected
    :initarg :knock_detected
    :type cl:fixnum
    :initform 0)
   (LHandTool
    :reader LHandTool
    :initarg :LHandTool
    :type geometry_msgs-msg:Pose
    :initform (cl:make-instance 'geometry_msgs-msg:Pose))
   (RHandTool
    :reader RHandTool
    :initarg :RHandTool
    :type geometry_msgs-msg:Pose
    :initform (cl:make-instance 'geometry_msgs-msg:Pose)))
)

(cl:defclass HandState (<HandState>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <HandState>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'HandState)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name R_RH170G001-msg:<HandState> is deprecated: use R_RH170G001-msg:HandState instead.")))

(cl:ensure-generic-function 'head_msg-val :lambda-list '(m))
(cl:defmethod head_msg-val ((m <HandState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:head_msg-val is deprecated.  Use R_RH170G001-msg:head_msg instead.")
  (head_msg m))

(cl:ensure-generic-function 'dev_sta-val :lambda-list '(m))
(cl:defmethod dev_sta-val ((m <HandState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:dev_sta-val is deprecated.  Use R_RH170G001-msg:dev_sta instead.")
  (dev_sta m))

(cl:ensure-generic-function 'knock_detected-val :lambda-list '(m))
(cl:defmethod knock_detected-val ((m <HandState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:knock_detected-val is deprecated.  Use R_RH170G001-msg:knock_detected instead.")
  (knock_detected m))

(cl:ensure-generic-function 'LHandTool-val :lambda-list '(m))
(cl:defmethod LHandTool-val ((m <HandState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:LHandTool-val is deprecated.  Use R_RH170G001-msg:LHandTool instead.")
  (LHandTool m))

(cl:ensure-generic-function 'RHandTool-val :lambda-list '(m))
(cl:defmethod RHandTool-val ((m <HandState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:RHandTool-val is deprecated.  Use R_RH170G001-msg:RHandTool instead.")
  (RHandTool m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <HandState>) ostream)
  "Serializes a message object of type '<HandState>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'head_msg) ostream)
  (cl:let* ((signed (cl:slot-value msg 'dev_sta)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'knock_detected)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'LHandTool) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'RHandTool) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <HandState>) istream)
  "Deserializes a message object of type '<HandState>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'head_msg) istream)
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'dev_sta) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'knock_detected) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'LHandTool) istream)
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'RHandTool) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<HandState>)))
  "Returns string type for a message object of type '<HandState>"
  "R_RH170G001/HandState")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'HandState)))
  "Returns string type for a message object of type 'HandState"
  "R_RH170G001/HandState")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<HandState>)))
  "Returns md5sum for a message object of type '<HandState>"
  "cb06e360f2d7531d47d702a3613477e0")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'HandState)))
  "Returns md5sum for a message object of type 'HandState"
  "cb06e360f2d7531d47d702a3613477e0")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<HandState>)))
  "Returns full string definition for message of type '<HandState>"
  (cl:format cl:nil "Header head_msg~%int8 dev_sta~%int8 knock_detected~%geometry_msgs/Pose LHandTool~%geometry_msgs/Pose RHandTool~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'HandState)))
  "Returns full string definition for message of type 'HandState"
  (cl:format cl:nil "Header head_msg~%int8 dev_sta~%int8 knock_detected~%geometry_msgs/Pose LHandTool~%geometry_msgs/Pose RHandTool~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <HandState>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'head_msg))
     1
     1
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'LHandTool))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'RHandTool))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <HandState>))
  "Converts a ROS message object to a list"
  (cl:list 'HandState
    (cl:cons ':head_msg (head_msg msg))
    (cl:cons ':dev_sta (dev_sta msg))
    (cl:cons ':knock_detected (knock_detected msg))
    (cl:cons ':LHandTool (LHandTool msg))
    (cl:cons ':RHandTool (RHandTool msg))
))
