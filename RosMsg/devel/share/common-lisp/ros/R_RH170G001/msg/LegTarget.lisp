; Auto-generated. Do not edit!


(cl:in-package R_RH170G001-msg)


;//! \htmlinclude LegTarget.msg.html

(cl:defclass <LegTarget> (roslisp-msg-protocol:ros-message)
  ((motor_mode
    :reader motor_mode
    :initarg :motor_mode
    :type cl:fixnum
    :initform 0)
   (joint
    :reader joint
    :initarg :joint
    :type (cl:vector R_RH170G001-msg:JointTarget)
   :initform (cl:make-array 13 :element-type 'R_RH170G001-msg:JointTarget :initial-element (cl:make-instance 'R_RH170G001-msg:JointTarget))))
)

(cl:defclass LegTarget (<LegTarget>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LegTarget>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LegTarget)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name R_RH170G001-msg:<LegTarget> is deprecated: use R_RH170G001-msg:LegTarget instead.")))

(cl:ensure-generic-function 'motor_mode-val :lambda-list '(m))
(cl:defmethod motor_mode-val ((m <LegTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:motor_mode-val is deprecated.  Use R_RH170G001-msg:motor_mode instead.")
  (motor_mode m))

(cl:ensure-generic-function 'joint-val :lambda-list '(m))
(cl:defmethod joint-val ((m <LegTarget>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:joint-val is deprecated.  Use R_RH170G001-msg:joint instead.")
  (joint m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LegTarget>) ostream)
  "Serializes a message object of type '<LegTarget>"
  (cl:let* ((signed (cl:slot-value msg 'motor_mode)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'joint))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LegTarget>) istream)
  "Deserializes a message object of type '<LegTarget>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'motor_mode) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
  (cl:setf (cl:slot-value msg 'joint) (cl:make-array 13))
  (cl:let ((vals (cl:slot-value msg 'joint)))
    (cl:dotimes (i 13)
    (cl:setf (cl:aref vals i) (cl:make-instance 'R_RH170G001-msg:JointTarget))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LegTarget>)))
  "Returns string type for a message object of type '<LegTarget>"
  "R_RH170G001/LegTarget")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LegTarget)))
  "Returns string type for a message object of type 'LegTarget"
  "R_RH170G001/LegTarget")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LegTarget>)))
  "Returns md5sum for a message object of type '<LegTarget>"
  "b95d2e2464e87357e193edda6b07d29d")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LegTarget)))
  "Returns md5sum for a message object of type 'LegTarget"
  "b95d2e2464e87357e193edda6b07d29d")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LegTarget>)))
  "Returns full string definition for message of type '<LegTarget>"
  (cl:format cl:nil "~%int8 motor_mode~%JointTarget[13] joint~%~%================================================================================~%MSG: R_RH170G001/JointTarget~%float32 torq~%float32 speed~%float32 pos~%float32 kp~%float32 kd~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LegTarget)))
  "Returns full string definition for message of type 'LegTarget"
  (cl:format cl:nil "~%int8 motor_mode~%JointTarget[13] joint~%~%================================================================================~%MSG: R_RH170G001/JointTarget~%float32 torq~%float32 speed~%float32 pos~%float32 kp~%float32 kd~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LegTarget>))
  (cl:+ 0
     1
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'joint) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LegTarget>))
  "Converts a ROS message object to a list"
  (cl:list 'LegTarget
    (cl:cons ':motor_mode (motor_mode msg))
    (cl:cons ':joint (joint msg))
))
