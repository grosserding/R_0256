; Auto-generated. Do not edit!


(cl:in-package R_RH170G001-msg)


;//! \htmlinclude DetectedTarget.msg.html

(cl:defclass <DetectedTarget> (roslisp-msg-protocol:ros-message)
  ((head_msg
    :reader head_msg
    :initarg :head_msg
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (camState
    :reader camState
    :initarg :camState
    :type cl:fixnum
    :initform 0)
   (alarm
    :reader alarm
    :initarg :alarm
    :type cl:fixnum
    :initform 0)
   (targetType
    :reader targetType
    :initarg :targetType
    :type cl:integer
    :initform 0)
   (qrCodeStr
    :reader qrCodeStr
    :initarg :qrCodeStr
    :type cl:string
    :initform "")
   (targetPose
    :reader targetPose
    :initarg :targetPose
    :type geometry_msgs-msg:Pose
    :initform (cl:make-instance 'geometry_msgs-msg:Pose))
   (rectPlan
    :reader rectPlan
    :initarg :rectPlan
    :type (cl:vector R_RH170G001-msg:Rect)
   :initform (cl:make-array 0 :element-type 'R_RH170G001-msg:Rect :initial-element (cl:make-instance 'R_RH170G001-msg:Rect))))
)

(cl:defclass DetectedTarget (<DetectedTarget>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <DetectedTarget>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'DetectedTarget)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name R_RH170G001-msg:<DetectedTarget> is deprecated: use R_RH170G001-msg:DetectedTarget instead.")))

(cl:ensure-generic-function 'head_msg-val :lambda-list '(m))
(cl:defmethod head_msg-val ((m <DetectedTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:head_msg-val is deprecated.  Use R_RH170G001-msg:head_msg instead.")
  (head_msg m))

(cl:ensure-generic-function 'camState-val :lambda-list '(m))
(cl:defmethod camState-val ((m <DetectedTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:camState-val is deprecated.  Use R_RH170G001-msg:camState instead.")
  (camState m))

(cl:ensure-generic-function 'alarm-val :lambda-list '(m))
(cl:defmethod alarm-val ((m <DetectedTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:alarm-val is deprecated.  Use R_RH170G001-msg:alarm instead.")
  (alarm m))

(cl:ensure-generic-function 'targetType-val :lambda-list '(m))
(cl:defmethod targetType-val ((m <DetectedTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:targetType-val is deprecated.  Use R_RH170G001-msg:targetType instead.")
  (targetType m))

(cl:ensure-generic-function 'qrCodeStr-val :lambda-list '(m))
(cl:defmethod qrCodeStr-val ((m <DetectedTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:qrCodeStr-val is deprecated.  Use R_RH170G001-msg:qrCodeStr instead.")
  (qrCodeStr m))

(cl:ensure-generic-function 'targetPose-val :lambda-list '(m))
(cl:defmethod targetPose-val ((m <DetectedTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:targetPose-val is deprecated.  Use R_RH170G001-msg:targetPose instead.")
  (targetPose m))

(cl:ensure-generic-function 'rectPlan-val :lambda-list '(m))
(cl:defmethod rectPlan-val ((m <DetectedTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:rectPlan-val is deprecated.  Use R_RH170G001-msg:rectPlan instead.")
  (rectPlan m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <DetectedTarget>) ostream)
  "Serializes a message object of type '<DetectedTarget>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'head_msg) ostream)
  (cl:let* ((signed (cl:slot-value msg 'camState)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'alarm)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'targetType)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'qrCodeStr))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'qrCodeStr))
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'targetPose) ostream)
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'rectPlan))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'rectPlan))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <DetectedTarget>) istream)
  "Deserializes a message object of type '<DetectedTarget>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'head_msg) istream)
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'camState) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'alarm) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'targetType) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'qrCodeStr) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'qrCodeStr) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'targetPose) istream)
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'rectPlan) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'rectPlan)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'R_RH170G001-msg:Rect))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<DetectedTarget>)))
  "Returns string type for a message object of type '<DetectedTarget>"
  "R_RH170G001/DetectedTarget")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'DetectedTarget)))
  "Returns string type for a message object of type 'DetectedTarget"
  "R_RH170G001/DetectedTarget")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<DetectedTarget>)))
  "Returns md5sum for a message object of type '<DetectedTarget>"
  "5361015a5c4b386c13cc662848697a87")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'DetectedTarget)))
  "Returns md5sum for a message object of type 'DetectedTarget"
  "5361015a5c4b386c13cc662848697a87")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<DetectedTarget>)))
  "Returns full string definition for message of type '<DetectedTarget>"
  (cl:format cl:nil "Header head_msg~%int8 camState~%int8 alarm~%int32 targetType~%string qrCodeStr~%geometry_msgs/Pose targetPose~%Rect[] rectPlan~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%================================================================================~%MSG: R_RH170G001/Rect~%geometry_msgs/Vector3[4] points~%~%================================================================================~%MSG: geometry_msgs/Vector3~%# This represents a vector in free space. ~%# It is only meant to represent a direction. Therefore, it does not~%# make sense to apply a translation to it (e.g., when applying a ~%# generic rigid transformation to a Vector3, tf2 will only apply the~%# rotation). If you want your data to be translatable too, use the~%# geometry_msgs/Point message instead.~%~%float64 x~%float64 y~%float64 z~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'DetectedTarget)))
  "Returns full string definition for message of type 'DetectedTarget"
  (cl:format cl:nil "Header head_msg~%int8 camState~%int8 alarm~%int32 targetType~%string qrCodeStr~%geometry_msgs/Pose targetPose~%Rect[] rectPlan~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%================================================================================~%MSG: R_RH170G001/Rect~%geometry_msgs/Vector3[4] points~%~%================================================================================~%MSG: geometry_msgs/Vector3~%# This represents a vector in free space. ~%# It is only meant to represent a direction. Therefore, it does not~%# make sense to apply a translation to it (e.g., when applying a ~%# generic rigid transformation to a Vector3, tf2 will only apply the~%# rotation). If you want your data to be translatable too, use the~%# geometry_msgs/Point message instead.~%~%float64 x~%float64 y~%float64 z~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <DetectedTarget>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'head_msg))
     1
     1
     4
     4 (cl:length (cl:slot-value msg 'qrCodeStr))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'targetPose))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'rectPlan) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <DetectedTarget>))
  "Converts a ROS message object to a list"
  (cl:list 'DetectedTarget
    (cl:cons ':head_msg (head_msg msg))
    (cl:cons ':camState (camState msg))
    (cl:cons ':alarm (alarm msg))
    (cl:cons ':targetType (targetType msg))
    (cl:cons ':qrCodeStr (qrCodeStr msg))
    (cl:cons ':targetPose (targetPose msg))
    (cl:cons ':rectPlan (rectPlan msg))
))
