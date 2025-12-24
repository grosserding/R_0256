; Auto-generated. Do not edit!


(cl:in-package R_RH170G001-msg)


;//! \htmlinclude HandMotionTgt.msg.html

(cl:defclass <HandMotionTgt> (roslisp-msg-protocol:ros-message)
  ((head_msg
    :reader head_msg
    :initarg :head_msg
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (lJPosRef
    :reader lJPosRef
    :initarg :lJPosRef
    :type (cl:vector cl:float)
   :initform (cl:make-array 7 :element-type 'cl:float :initial-element 0.0))
   (rJPosRef
    :reader rJPosRef
    :initarg :rJPosRef
    :type (cl:vector cl:float)
   :initform (cl:make-array 7 :element-type 'cl:float :initial-element 0.0))
   (lJcmd
    :reader lJcmd
    :initarg :lJcmd
    :type (cl:vector cl:fixnum)
   :initform (cl:make-array 7 :element-type 'cl:fixnum :initial-element 0))
   (rJcmd
    :reader rJcmd
    :initarg :rJcmd
    :type (cl:vector cl:fixnum)
   :initform (cl:make-array 7 :element-type 'cl:fixnum :initial-element 0))
   (lHandCmd
    :reader lHandCmd
    :initarg :lHandCmd
    :type cl:fixnum
    :initform 0)
   (rHandCmd
    :reader rHandCmd
    :initarg :rHandCmd
    :type cl:fixnum
    :initform 0)
   (lCrawCmd
    :reader lCrawCmd
    :initarg :lCrawCmd
    :type cl:fixnum
    :initform 0)
   (rCrawCmd
    :reader rCrawCmd
    :initarg :rCrawCmd
    :type cl:fixnum
    :initform 0)
   (lPumpCmd
    :reader lPumpCmd
    :initarg :lPumpCmd
    :type cl:fixnum
    :initform 0)
   (rPumpCmd
    :reader rPumpCmd
    :initarg :rPumpCmd
    :type cl:fixnum
    :initform 0)
   (lGpout
    :reader lGpout
    :initarg :lGpout
    :type cl:fixnum
    :initform 0)
   (rGpout
    :reader rGpout
    :initarg :rGpout
    :type cl:fixnum
    :initform 0))
)

(cl:defclass HandMotionTgt (<HandMotionTgt>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <HandMotionTgt>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'HandMotionTgt)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name R_RH170G001-msg:<HandMotionTgt> is deprecated: use R_RH170G001-msg:HandMotionTgt instead.")))

(cl:ensure-generic-function 'head_msg-val :lambda-list '(m))
(cl:defmethod head_msg-val ((m <HandMotionTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:head_msg-val is deprecated.  Use R_RH170G001-msg:head_msg instead.")
  (head_msg m))

(cl:ensure-generic-function 'lJPosRef-val :lambda-list '(m))
(cl:defmethod lJPosRef-val ((m <HandMotionTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:lJPosRef-val is deprecated.  Use R_RH170G001-msg:lJPosRef instead.")
  (lJPosRef m))

(cl:ensure-generic-function 'rJPosRef-val :lambda-list '(m))
(cl:defmethod rJPosRef-val ((m <HandMotionTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:rJPosRef-val is deprecated.  Use R_RH170G001-msg:rJPosRef instead.")
  (rJPosRef m))

(cl:ensure-generic-function 'lJcmd-val :lambda-list '(m))
(cl:defmethod lJcmd-val ((m <HandMotionTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:lJcmd-val is deprecated.  Use R_RH170G001-msg:lJcmd instead.")
  (lJcmd m))

(cl:ensure-generic-function 'rJcmd-val :lambda-list '(m))
(cl:defmethod rJcmd-val ((m <HandMotionTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:rJcmd-val is deprecated.  Use R_RH170G001-msg:rJcmd instead.")
  (rJcmd m))

(cl:ensure-generic-function 'lHandCmd-val :lambda-list '(m))
(cl:defmethod lHandCmd-val ((m <HandMotionTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:lHandCmd-val is deprecated.  Use R_RH170G001-msg:lHandCmd instead.")
  (lHandCmd m))

(cl:ensure-generic-function 'rHandCmd-val :lambda-list '(m))
(cl:defmethod rHandCmd-val ((m <HandMotionTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:rHandCmd-val is deprecated.  Use R_RH170G001-msg:rHandCmd instead.")
  (rHandCmd m))

(cl:ensure-generic-function 'lCrawCmd-val :lambda-list '(m))
(cl:defmethod lCrawCmd-val ((m <HandMotionTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:lCrawCmd-val is deprecated.  Use R_RH170G001-msg:lCrawCmd instead.")
  (lCrawCmd m))

(cl:ensure-generic-function 'rCrawCmd-val :lambda-list '(m))
(cl:defmethod rCrawCmd-val ((m <HandMotionTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:rCrawCmd-val is deprecated.  Use R_RH170G001-msg:rCrawCmd instead.")
  (rCrawCmd m))

(cl:ensure-generic-function 'lPumpCmd-val :lambda-list '(m))
(cl:defmethod lPumpCmd-val ((m <HandMotionTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:lPumpCmd-val is deprecated.  Use R_RH170G001-msg:lPumpCmd instead.")
  (lPumpCmd m))

(cl:ensure-generic-function 'rPumpCmd-val :lambda-list '(m))
(cl:defmethod rPumpCmd-val ((m <HandMotionTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:rPumpCmd-val is deprecated.  Use R_RH170G001-msg:rPumpCmd instead.")
  (rPumpCmd m))

(cl:ensure-generic-function 'lGpout-val :lambda-list '(m))
(cl:defmethod lGpout-val ((m <HandMotionTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:lGpout-val is deprecated.  Use R_RH170G001-msg:lGpout instead.")
  (lGpout m))

(cl:ensure-generic-function 'rGpout-val :lambda-list '(m))
(cl:defmethod rGpout-val ((m <HandMotionTgt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:rGpout-val is deprecated.  Use R_RH170G001-msg:rGpout instead.")
  (rGpout m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <HandMotionTgt>) ostream)
  "Serializes a message object of type '<HandMotionTgt>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'head_msg) ostream)
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'lJPosRef))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'rJPosRef))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:write-byte (cl:ldb (cl:byte 8 0) ele) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) ele) ostream))
   (cl:slot-value msg 'lJcmd))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:write-byte (cl:ldb (cl:byte 8 0) ele) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) ele) ostream))
   (cl:slot-value msg 'rJcmd))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'lHandCmd)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'lHandCmd)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rHandCmd)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rHandCmd)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'lCrawCmd)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'lCrawCmd)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rCrawCmd)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rCrawCmd)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'lPumpCmd)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'lPumpCmd)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rPumpCmd)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rPumpCmd)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'lGpout)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'lGpout)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rGpout)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rGpout)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <HandMotionTgt>) istream)
  "Deserializes a message object of type '<HandMotionTgt>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'head_msg) istream)
  (cl:setf (cl:slot-value msg 'lJPosRef) (cl:make-array 7))
  (cl:let ((vals (cl:slot-value msg 'lJPosRef)))
    (cl:dotimes (i 7)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits)))))
  (cl:setf (cl:slot-value msg 'rJPosRef) (cl:make-array 7))
  (cl:let ((vals (cl:slot-value msg 'rJPosRef)))
    (cl:dotimes (i 7)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits)))))
  (cl:setf (cl:slot-value msg 'lJcmd) (cl:make-array 7))
  (cl:let ((vals (cl:slot-value msg 'lJcmd)))
    (cl:dotimes (i 7)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:aref vals i)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:aref vals i)) (cl:read-byte istream))))
  (cl:setf (cl:slot-value msg 'rJcmd) (cl:make-array 7))
  (cl:let ((vals (cl:slot-value msg 'rJcmd)))
    (cl:dotimes (i 7)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:aref vals i)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:aref vals i)) (cl:read-byte istream))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'lHandCmd)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'lHandCmd)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rHandCmd)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rHandCmd)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'lCrawCmd)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'lCrawCmd)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rCrawCmd)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rCrawCmd)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'lPumpCmd)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'lPumpCmd)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rPumpCmd)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rPumpCmd)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'lGpout)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'lGpout)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rGpout)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rGpout)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<HandMotionTgt>)))
  "Returns string type for a message object of type '<HandMotionTgt>"
  "R_RH170G001/HandMotionTgt")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'HandMotionTgt)))
  "Returns string type for a message object of type 'HandMotionTgt"
  "R_RH170G001/HandMotionTgt")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<HandMotionTgt>)))
  "Returns md5sum for a message object of type '<HandMotionTgt>"
  "5657f356761f078dbba057d16443f8a8")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'HandMotionTgt)))
  "Returns md5sum for a message object of type 'HandMotionTgt"
  "5657f356761f078dbba057d16443f8a8")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<HandMotionTgt>)))
  "Returns full string definition for message of type '<HandMotionTgt>"
  (cl:format cl:nil "Header head_msg~%float32[7] lJPosRef~%float32[7] rJPosRef~%uint16[7] lJcmd~%uint16[7] rJcmd~%uint16 lHandCmd~%uint16 rHandCmd~%uint16 lCrawCmd~%uint16 rCrawCmd~%uint16 lPumpCmd~%uint16 rPumpCmd~%uint16 lGpout~%uint16 rGpout~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'HandMotionTgt)))
  "Returns full string definition for message of type 'HandMotionTgt"
  (cl:format cl:nil "Header head_msg~%float32[7] lJPosRef~%float32[7] rJPosRef~%uint16[7] lJcmd~%uint16[7] rJcmd~%uint16 lHandCmd~%uint16 rHandCmd~%uint16 lCrawCmd~%uint16 rCrawCmd~%uint16 lPumpCmd~%uint16 rPumpCmd~%uint16 lGpout~%uint16 rGpout~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <HandMotionTgt>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'head_msg))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'lJPosRef) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'rJPosRef) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'lJcmd) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 2)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'rJcmd) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 2)))
     2
     2
     2
     2
     2
     2
     2
     2
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <HandMotionTgt>))
  "Converts a ROS message object to a list"
  (cl:list 'HandMotionTgt
    (cl:cons ':head_msg (head_msg msg))
    (cl:cons ':lJPosRef (lJPosRef msg))
    (cl:cons ':rJPosRef (rJPosRef msg))
    (cl:cons ':lJcmd (lJcmd msg))
    (cl:cons ':rJcmd (rJcmd msg))
    (cl:cons ':lHandCmd (lHandCmd msg))
    (cl:cons ':rHandCmd (rHandCmd msg))
    (cl:cons ':lCrawCmd (lCrawCmd msg))
    (cl:cons ':rCrawCmd (rCrawCmd msg))
    (cl:cons ':lPumpCmd (lPumpCmd msg))
    (cl:cons ':rPumpCmd (rPumpCmd msg))
    (cl:cons ':lGpout (lGpout msg))
    (cl:cons ':rGpout (rGpout msg))
))
