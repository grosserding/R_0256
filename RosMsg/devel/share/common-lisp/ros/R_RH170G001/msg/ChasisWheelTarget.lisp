; Auto-generated. Do not edit!


(cl:in-package R_RH170G001-msg)


;//! \htmlinclude ChasisWheelTarget.msg.html

(cl:defclass <ChasisWheelTarget> (roslisp-msg-protocol:ros-message)
  ((head_msg
    :reader head_msg
    :initarg :head_msg
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (lambRgbw
    :reader lambRgbw
    :initarg :lambRgbw
    :type (cl:vector cl:integer)
   :initform (cl:make-array 4 :element-type 'cl:integer :initial-element 0))
   (resetErr
    :reader resetErr
    :initarg :resetErr
    :type cl:boolean
    :initform cl:nil)
   (rgbwCmdFlg
    :reader rgbwCmdFlg
    :initarg :rgbwCmdFlg
    :type cl:boolean
    :initform cl:nil)
   (contactor
    :reader contactor
    :initarg :contactor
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
   (alarmCmdFlag
    :reader alarmCmdFlag
    :initarg :alarmCmdFlag
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass ChasisWheelTarget (<ChasisWheelTarget>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ChasisWheelTarget>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ChasisWheelTarget)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name R_RH170G001-msg:<ChasisWheelTarget> is deprecated: use R_RH170G001-msg:ChasisWheelTarget instead.")))

(cl:ensure-generic-function 'head_msg-val :lambda-list '(m))
(cl:defmethod head_msg-val ((m <ChasisWheelTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:head_msg-val is deprecated.  Use R_RH170G001-msg:head_msg instead.")
  (head_msg m))

(cl:ensure-generic-function 'lambRgbw-val :lambda-list '(m))
(cl:defmethod lambRgbw-val ((m <ChasisWheelTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:lambRgbw-val is deprecated.  Use R_RH170G001-msg:lambRgbw instead.")
  (lambRgbw m))

(cl:ensure-generic-function 'resetErr-val :lambda-list '(m))
(cl:defmethod resetErr-val ((m <ChasisWheelTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:resetErr-val is deprecated.  Use R_RH170G001-msg:resetErr instead.")
  (resetErr m))

(cl:ensure-generic-function 'rgbwCmdFlg-val :lambda-list '(m))
(cl:defmethod rgbwCmdFlg-val ((m <ChasisWheelTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:rgbwCmdFlg-val is deprecated.  Use R_RH170G001-msg:rgbwCmdFlg instead.")
  (rgbwCmdFlg m))

(cl:ensure-generic-function 'contactor-val :lambda-list '(m))
(cl:defmethod contactor-val ((m <ChasisWheelTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:contactor-val is deprecated.  Use R_RH170G001-msg:contactor instead.")
  (contactor m))

(cl:ensure-generic-function 'speed-val :lambda-list '(m))
(cl:defmethod speed-val ((m <ChasisWheelTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:speed-val is deprecated.  Use R_RH170G001-msg:speed instead.")
  (speed m))

(cl:ensure-generic-function 'angularSpeed-val :lambda-list '(m))
(cl:defmethod angularSpeed-val ((m <ChasisWheelTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:angularSpeed-val is deprecated.  Use R_RH170G001-msg:angularSpeed instead.")
  (angularSpeed m))

(cl:ensure-generic-function 'alarmCmdFlag-val :lambda-list '(m))
(cl:defmethod alarmCmdFlag-val ((m <ChasisWheelTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:alarmCmdFlag-val is deprecated.  Use R_RH170G001-msg:alarmCmdFlag instead.")
  (alarmCmdFlag m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ChasisWheelTarget>) ostream)
  "Serializes a message object of type '<ChasisWheelTarget>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'head_msg) ostream)
  (cl:map cl:nil #'(cl:lambda (ele) (cl:write-byte (cl:ldb (cl:byte 8 0) ele) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) ele) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) ele) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) ele) ostream))
   (cl:slot-value msg 'lambRgbw))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'resetErr) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'rgbwCmdFlg) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'contactor) 1 0)) ostream)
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
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'alarmCmdFlag) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ChasisWheelTarget>) istream)
  "Deserializes a message object of type '<ChasisWheelTarget>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'head_msg) istream)
  (cl:setf (cl:slot-value msg 'lambRgbw) (cl:make-array 4))
  (cl:let ((vals (cl:slot-value msg 'lambRgbw)))
    (cl:dotimes (i 4)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:aref vals i)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:aref vals i)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:aref vals i)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:aref vals i)) (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'resetErr) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'rgbwCmdFlg) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'contactor) (cl:not (cl:zerop (cl:read-byte istream))))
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
    (cl:setf (cl:slot-value msg 'alarmCmdFlag) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ChasisWheelTarget>)))
  "Returns string type for a message object of type '<ChasisWheelTarget>"
  "R_RH170G001/ChasisWheelTarget")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ChasisWheelTarget)))
  "Returns string type for a message object of type 'ChasisWheelTarget"
  "R_RH170G001/ChasisWheelTarget")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ChasisWheelTarget>)))
  "Returns md5sum for a message object of type '<ChasisWheelTarget>"
  "5ef65f6e6f04c240855361a6061ed1b8")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ChasisWheelTarget)))
  "Returns md5sum for a message object of type 'ChasisWheelTarget"
  "5ef65f6e6f04c240855361a6061ed1b8")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ChasisWheelTarget>)))
  "Returns full string definition for message of type '<ChasisWheelTarget>"
  (cl:format cl:nil "Header head_msg~%uint32[4] lambRgbw~%bool resetErr~%bool rgbwCmdFlg~%bool contactor~%float32 speed ~%float32 angularSpeed~%bool alarmCmdFlag~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ChasisWheelTarget)))
  "Returns full string definition for message of type 'ChasisWheelTarget"
  (cl:format cl:nil "Header head_msg~%uint32[4] lambRgbw~%bool resetErr~%bool rgbwCmdFlg~%bool contactor~%float32 speed ~%float32 angularSpeed~%bool alarmCmdFlag~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ChasisWheelTarget>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'head_msg))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'lambRgbw) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     1
     1
     1
     4
     4
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ChasisWheelTarget>))
  "Converts a ROS message object to a list"
  (cl:list 'ChasisWheelTarget
    (cl:cons ':head_msg (head_msg msg))
    (cl:cons ':lambRgbw (lambRgbw msg))
    (cl:cons ':resetErr (resetErr msg))
    (cl:cons ':rgbwCmdFlg (rgbwCmdFlg msg))
    (cl:cons ':contactor (contactor msg))
    (cl:cons ':speed (speed msg))
    (cl:cons ':angularSpeed (angularSpeed msg))
    (cl:cons ':alarmCmdFlag (alarmCmdFlag msg))
))
