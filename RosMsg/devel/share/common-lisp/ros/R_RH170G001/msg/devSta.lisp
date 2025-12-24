; Auto-generated. Do not edit!


(cl:in-package R_RH170G001-msg)


;//! \htmlinclude devSta.msg.html

(cl:defclass <devSta> (roslisp-msg-protocol:ros-message)
  ((head_msg
    :reader head_msg
    :initarg :head_msg
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (legSta
    :reader legSta
    :initarg :legSta
    :type R_RH170G001-msg:LegCurrent
    :initform (cl:make-instance 'R_RH170G001-msg:LegCurrent)))
)

(cl:defclass devSta (<devSta>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <devSta>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'devSta)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name R_RH170G001-msg:<devSta> is deprecated: use R_RH170G001-msg:devSta instead.")))

(cl:ensure-generic-function 'head_msg-val :lambda-list '(m))
(cl:defmethod head_msg-val ((m <devSta>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:head_msg-val is deprecated.  Use R_RH170G001-msg:head_msg instead.")
  (head_msg m))

(cl:ensure-generic-function 'legSta-val :lambda-list '(m))
(cl:defmethod legSta-val ((m <devSta>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:legSta-val is deprecated.  Use R_RH170G001-msg:legSta instead.")
  (legSta m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <devSta>) ostream)
  "Serializes a message object of type '<devSta>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'head_msg) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'legSta) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <devSta>) istream)
  "Deserializes a message object of type '<devSta>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'head_msg) istream)
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'legSta) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<devSta>)))
  "Returns string type for a message object of type '<devSta>"
  "R_RH170G001/devSta")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'devSta)))
  "Returns string type for a message object of type 'devSta"
  "R_RH170G001/devSta")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<devSta>)))
  "Returns md5sum for a message object of type '<devSta>"
  "d15fef020f489ae52b9e9a02495845d9")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'devSta)))
  "Returns md5sum for a message object of type 'devSta"
  "d15fef020f489ae52b9e9a02495845d9")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<devSta>)))
  "Returns full string definition for message of type '<devSta>"
  (cl:format cl:nil "Header head_msg~%LegCurrent legSta~%~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: R_RH170G001/LegCurrent~%Header head_msg~%int8 dev_online~%int8[13] motor_mode~%uint16[13] motor_sta~%JointTarget[13] joint~%float32[4] bodyImuQ4~%float32[3] bodyImuAcc~%float32[3] bodyImuROT~%float32[6] ftSenL~%float32[6] ftSenR~%bool isMotionPwrOn~%bool isCtrlPwrOn~%bool isPwrErr~%bool isPwrCharging~%float32 pwrCurrent~%float32 pwrVoltage~%float32 pwrSocVolume~%~%================================================================================~%MSG: R_RH170G001/JointTarget~%float32 torq~%float32 speed~%float32 pos~%float32 kp~%float32 kd~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'devSta)))
  "Returns full string definition for message of type 'devSta"
  (cl:format cl:nil "Header head_msg~%LegCurrent legSta~%~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: R_RH170G001/LegCurrent~%Header head_msg~%int8 dev_online~%int8[13] motor_mode~%uint16[13] motor_sta~%JointTarget[13] joint~%float32[4] bodyImuQ4~%float32[3] bodyImuAcc~%float32[3] bodyImuROT~%float32[6] ftSenL~%float32[6] ftSenR~%bool isMotionPwrOn~%bool isCtrlPwrOn~%bool isPwrErr~%bool isPwrCharging~%float32 pwrCurrent~%float32 pwrVoltage~%float32 pwrSocVolume~%~%================================================================================~%MSG: R_RH170G001/JointTarget~%float32 torq~%float32 speed~%float32 pos~%float32 kp~%float32 kd~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <devSta>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'head_msg))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'legSta))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <devSta>))
  "Converts a ROS message object to a list"
  (cl:list 'devSta
    (cl:cons ':head_msg (head_msg msg))
    (cl:cons ':legSta (legSta msg))
))
