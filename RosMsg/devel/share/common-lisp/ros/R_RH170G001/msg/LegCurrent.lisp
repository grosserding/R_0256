; Auto-generated. Do not edit!


(cl:in-package R_RH170G001-msg)


;//! \htmlinclude LegCurrent.msg.html

(cl:defclass <LegCurrent> (roslisp-msg-protocol:ros-message)
  ((head_msg
    :reader head_msg
    :initarg :head_msg
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (dev_online
    :reader dev_online
    :initarg :dev_online
    :type cl:fixnum
    :initform 0)
   (motor_mode
    :reader motor_mode
    :initarg :motor_mode
    :type (cl:vector cl:fixnum)
   :initform (cl:make-array 13 :element-type 'cl:fixnum :initial-element 0))
   (motor_sta
    :reader motor_sta
    :initarg :motor_sta
    :type (cl:vector cl:fixnum)
   :initform (cl:make-array 13 :element-type 'cl:fixnum :initial-element 0))
   (joint
    :reader joint
    :initarg :joint
    :type (cl:vector R_RH170G001-msg:JointTarget)
   :initform (cl:make-array 13 :element-type 'R_RH170G001-msg:JointTarget :initial-element (cl:make-instance 'R_RH170G001-msg:JointTarget)))
   (bodyImuQ4
    :reader bodyImuQ4
    :initarg :bodyImuQ4
    :type (cl:vector cl:float)
   :initform (cl:make-array 4 :element-type 'cl:float :initial-element 0.0))
   (bodyImuAcc
    :reader bodyImuAcc
    :initarg :bodyImuAcc
    :type (cl:vector cl:float)
   :initform (cl:make-array 3 :element-type 'cl:float :initial-element 0.0))
   (bodyImuROT
    :reader bodyImuROT
    :initarg :bodyImuROT
    :type (cl:vector cl:float)
   :initform (cl:make-array 3 :element-type 'cl:float :initial-element 0.0))
   (ftSenL
    :reader ftSenL
    :initarg :ftSenL
    :type (cl:vector cl:float)
   :initform (cl:make-array 6 :element-type 'cl:float :initial-element 0.0))
   (ftSenR
    :reader ftSenR
    :initarg :ftSenR
    :type (cl:vector cl:float)
   :initform (cl:make-array 6 :element-type 'cl:float :initial-element 0.0))
   (isMotionPwrOn
    :reader isMotionPwrOn
    :initarg :isMotionPwrOn
    :type cl:boolean
    :initform cl:nil)
   (isCtrlPwrOn
    :reader isCtrlPwrOn
    :initarg :isCtrlPwrOn
    :type cl:boolean
    :initform cl:nil)
   (isPwrErr
    :reader isPwrErr
    :initarg :isPwrErr
    :type cl:boolean
    :initform cl:nil)
   (isPwrCharging
    :reader isPwrCharging
    :initarg :isPwrCharging
    :type cl:boolean
    :initform cl:nil)
   (pwrCurrent
    :reader pwrCurrent
    :initarg :pwrCurrent
    :type cl:float
    :initform 0.0)
   (pwrVoltage
    :reader pwrVoltage
    :initarg :pwrVoltage
    :type cl:float
    :initform 0.0)
   (pwrSocVolume
    :reader pwrSocVolume
    :initarg :pwrSocVolume
    :type cl:float
    :initform 0.0))
)

(cl:defclass LegCurrent (<LegCurrent>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LegCurrent>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LegCurrent)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name R_RH170G001-msg:<LegCurrent> is deprecated: use R_RH170G001-msg:LegCurrent instead.")))

(cl:ensure-generic-function 'head_msg-val :lambda-list '(m))
(cl:defmethod head_msg-val ((m <LegCurrent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:head_msg-val is deprecated.  Use R_RH170G001-msg:head_msg instead.")
  (head_msg m))

(cl:ensure-generic-function 'dev_online-val :lambda-list '(m))
(cl:defmethod dev_online-val ((m <LegCurrent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:dev_online-val is deprecated.  Use R_RH170G001-msg:dev_online instead.")
  (dev_online m))

(cl:ensure-generic-function 'motor_mode-val :lambda-list '(m))
(cl:defmethod motor_mode-val ((m <LegCurrent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:motor_mode-val is deprecated.  Use R_RH170G001-msg:motor_mode instead.")
  (motor_mode m))

(cl:ensure-generic-function 'motor_sta-val :lambda-list '(m))
(cl:defmethod motor_sta-val ((m <LegCurrent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:motor_sta-val is deprecated.  Use R_RH170G001-msg:motor_sta instead.")
  (motor_sta m))

(cl:ensure-generic-function 'joint-val :lambda-list '(m))
(cl:defmethod joint-val ((m <LegCurrent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:joint-val is deprecated.  Use R_RH170G001-msg:joint instead.")
  (joint m))

(cl:ensure-generic-function 'bodyImuQ4-val :lambda-list '(m))
(cl:defmethod bodyImuQ4-val ((m <LegCurrent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:bodyImuQ4-val is deprecated.  Use R_RH170G001-msg:bodyImuQ4 instead.")
  (bodyImuQ4 m))

(cl:ensure-generic-function 'bodyImuAcc-val :lambda-list '(m))
(cl:defmethod bodyImuAcc-val ((m <LegCurrent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:bodyImuAcc-val is deprecated.  Use R_RH170G001-msg:bodyImuAcc instead.")
  (bodyImuAcc m))

(cl:ensure-generic-function 'bodyImuROT-val :lambda-list '(m))
(cl:defmethod bodyImuROT-val ((m <LegCurrent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:bodyImuROT-val is deprecated.  Use R_RH170G001-msg:bodyImuROT instead.")
  (bodyImuROT m))

(cl:ensure-generic-function 'ftSenL-val :lambda-list '(m))
(cl:defmethod ftSenL-val ((m <LegCurrent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:ftSenL-val is deprecated.  Use R_RH170G001-msg:ftSenL instead.")
  (ftSenL m))

(cl:ensure-generic-function 'ftSenR-val :lambda-list '(m))
(cl:defmethod ftSenR-val ((m <LegCurrent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:ftSenR-val is deprecated.  Use R_RH170G001-msg:ftSenR instead.")
  (ftSenR m))

(cl:ensure-generic-function 'isMotionPwrOn-val :lambda-list '(m))
(cl:defmethod isMotionPwrOn-val ((m <LegCurrent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:isMotionPwrOn-val is deprecated.  Use R_RH170G001-msg:isMotionPwrOn instead.")
  (isMotionPwrOn m))

(cl:ensure-generic-function 'isCtrlPwrOn-val :lambda-list '(m))
(cl:defmethod isCtrlPwrOn-val ((m <LegCurrent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:isCtrlPwrOn-val is deprecated.  Use R_RH170G001-msg:isCtrlPwrOn instead.")
  (isCtrlPwrOn m))

(cl:ensure-generic-function 'isPwrErr-val :lambda-list '(m))
(cl:defmethod isPwrErr-val ((m <LegCurrent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:isPwrErr-val is deprecated.  Use R_RH170G001-msg:isPwrErr instead.")
  (isPwrErr m))

(cl:ensure-generic-function 'isPwrCharging-val :lambda-list '(m))
(cl:defmethod isPwrCharging-val ((m <LegCurrent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:isPwrCharging-val is deprecated.  Use R_RH170G001-msg:isPwrCharging instead.")
  (isPwrCharging m))

(cl:ensure-generic-function 'pwrCurrent-val :lambda-list '(m))
(cl:defmethod pwrCurrent-val ((m <LegCurrent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:pwrCurrent-val is deprecated.  Use R_RH170G001-msg:pwrCurrent instead.")
  (pwrCurrent m))

(cl:ensure-generic-function 'pwrVoltage-val :lambda-list '(m))
(cl:defmethod pwrVoltage-val ((m <LegCurrent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:pwrVoltage-val is deprecated.  Use R_RH170G001-msg:pwrVoltage instead.")
  (pwrVoltage m))

(cl:ensure-generic-function 'pwrSocVolume-val :lambda-list '(m))
(cl:defmethod pwrSocVolume-val ((m <LegCurrent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:pwrSocVolume-val is deprecated.  Use R_RH170G001-msg:pwrSocVolume instead.")
  (pwrSocVolume m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LegCurrent>) ostream)
  "Serializes a message object of type '<LegCurrent>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'head_msg) ostream)
  (cl:let* ((signed (cl:slot-value msg 'dev_online)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let* ((signed ele) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    ))
   (cl:slot-value msg 'motor_mode))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:write-byte (cl:ldb (cl:byte 8 0) ele) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) ele) ostream))
   (cl:slot-value msg 'motor_sta))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'joint))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'bodyImuQ4))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'bodyImuAcc))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'bodyImuROT))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'ftSenL))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'ftSenR))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'isMotionPwrOn) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'isCtrlPwrOn) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'isPwrErr) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'isPwrCharging) 1 0)) ostream)
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'pwrCurrent))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'pwrVoltage))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'pwrSocVolume))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LegCurrent>) istream)
  "Deserializes a message object of type '<LegCurrent>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'head_msg) istream)
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'dev_online) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
  (cl:setf (cl:slot-value msg 'motor_mode) (cl:make-array 13))
  (cl:let ((vals (cl:slot-value msg 'motor_mode)))
    (cl:dotimes (i 13)
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:aref vals i) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))))
  (cl:setf (cl:slot-value msg 'motor_sta) (cl:make-array 13))
  (cl:let ((vals (cl:slot-value msg 'motor_sta)))
    (cl:dotimes (i 13)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:aref vals i)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:aref vals i)) (cl:read-byte istream))))
  (cl:setf (cl:slot-value msg 'joint) (cl:make-array 13))
  (cl:let ((vals (cl:slot-value msg 'joint)))
    (cl:dotimes (i 13)
    (cl:setf (cl:aref vals i) (cl:make-instance 'R_RH170G001-msg:JointTarget))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream)))
  (cl:setf (cl:slot-value msg 'bodyImuQ4) (cl:make-array 4))
  (cl:let ((vals (cl:slot-value msg 'bodyImuQ4)))
    (cl:dotimes (i 4)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits)))))
  (cl:setf (cl:slot-value msg 'bodyImuAcc) (cl:make-array 3))
  (cl:let ((vals (cl:slot-value msg 'bodyImuAcc)))
    (cl:dotimes (i 3)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits)))))
  (cl:setf (cl:slot-value msg 'bodyImuROT) (cl:make-array 3))
  (cl:let ((vals (cl:slot-value msg 'bodyImuROT)))
    (cl:dotimes (i 3)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits)))))
  (cl:setf (cl:slot-value msg 'ftSenL) (cl:make-array 6))
  (cl:let ((vals (cl:slot-value msg 'ftSenL)))
    (cl:dotimes (i 6)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits)))))
  (cl:setf (cl:slot-value msg 'ftSenR) (cl:make-array 6))
  (cl:let ((vals (cl:slot-value msg 'ftSenR)))
    (cl:dotimes (i 6)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits)))))
    (cl:setf (cl:slot-value msg 'isMotionPwrOn) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'isCtrlPwrOn) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'isPwrErr) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'isPwrCharging) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'pwrCurrent) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'pwrVoltage) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'pwrSocVolume) (roslisp-utils:decode-single-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LegCurrent>)))
  "Returns string type for a message object of type '<LegCurrent>"
  "R_RH170G001/LegCurrent")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LegCurrent)))
  "Returns string type for a message object of type 'LegCurrent"
  "R_RH170G001/LegCurrent")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LegCurrent>)))
  "Returns md5sum for a message object of type '<LegCurrent>"
  "ff8a31a9d2744e6058b214e44715343f")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LegCurrent)))
  "Returns md5sum for a message object of type 'LegCurrent"
  "ff8a31a9d2744e6058b214e44715343f")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LegCurrent>)))
  "Returns full string definition for message of type '<LegCurrent>"
  (cl:format cl:nil "Header head_msg~%int8 dev_online~%int8[13] motor_mode~%uint16[13] motor_sta~%JointTarget[13] joint~%float32[4] bodyImuQ4~%float32[3] bodyImuAcc~%float32[3] bodyImuROT~%float32[6] ftSenL~%float32[6] ftSenR~%bool isMotionPwrOn~%bool isCtrlPwrOn~%bool isPwrErr~%bool isPwrCharging~%float32 pwrCurrent~%float32 pwrVoltage~%float32 pwrSocVolume~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: R_RH170G001/JointTarget~%float32 torq~%float32 speed~%float32 pos~%float32 kp~%float32 kd~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LegCurrent)))
  "Returns full string definition for message of type 'LegCurrent"
  (cl:format cl:nil "Header head_msg~%int8 dev_online~%int8[13] motor_mode~%uint16[13] motor_sta~%JointTarget[13] joint~%float32[4] bodyImuQ4~%float32[3] bodyImuAcc~%float32[3] bodyImuROT~%float32[6] ftSenL~%float32[6] ftSenR~%bool isMotionPwrOn~%bool isCtrlPwrOn~%bool isPwrErr~%bool isPwrCharging~%float32 pwrCurrent~%float32 pwrVoltage~%float32 pwrSocVolume~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: R_RH170G001/JointTarget~%float32 torq~%float32 speed~%float32 pos~%float32 kp~%float32 kd~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LegCurrent>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'head_msg))
     1
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'motor_mode) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 1)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'motor_sta) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 2)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'joint) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'bodyImuQ4) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'bodyImuAcc) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'bodyImuROT) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'ftSenL) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'ftSenR) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     1
     1
     1
     1
     4
     4
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LegCurrent>))
  "Converts a ROS message object to a list"
  (cl:list 'LegCurrent
    (cl:cons ':head_msg (head_msg msg))
    (cl:cons ':dev_online (dev_online msg))
    (cl:cons ':motor_mode (motor_mode msg))
    (cl:cons ':motor_sta (motor_sta msg))
    (cl:cons ':joint (joint msg))
    (cl:cons ':bodyImuQ4 (bodyImuQ4 msg))
    (cl:cons ':bodyImuAcc (bodyImuAcc msg))
    (cl:cons ':bodyImuROT (bodyImuROT msg))
    (cl:cons ':ftSenL (ftSenL msg))
    (cl:cons ':ftSenR (ftSenR msg))
    (cl:cons ':isMotionPwrOn (isMotionPwrOn msg))
    (cl:cons ':isCtrlPwrOn (isCtrlPwrOn msg))
    (cl:cons ':isPwrErr (isPwrErr msg))
    (cl:cons ':isPwrCharging (isPwrCharging msg))
    (cl:cons ':pwrCurrent (pwrCurrent msg))
    (cl:cons ':pwrVoltage (pwrVoltage msg))
    (cl:cons ':pwrSocVolume (pwrSocVolume msg))
))
