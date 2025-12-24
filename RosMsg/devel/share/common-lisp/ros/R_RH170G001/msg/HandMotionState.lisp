; Auto-generated. Do not edit!


(cl:in-package R_RH170G001-msg)


;//! \htmlinclude HandMotionState.msg.html

(cl:defclass <HandMotionState> (roslisp-msg-protocol:ros-message)
  ((head_msg
    :reader head_msg
    :initarg :head_msg
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (lJPos
    :reader lJPos
    :initarg :lJPos
    :type (cl:vector cl:float)
   :initform (cl:make-array 7 :element-type 'cl:float :initial-element 0.0))
   (rJPos
    :reader rJPos
    :initarg :rJPos
    :type (cl:vector cl:float)
   :initform (cl:make-array 7 :element-type 'cl:float :initial-element 0.0))
   (lJVel
    :reader lJVel
    :initarg :lJVel
    :type (cl:vector cl:float)
   :initform (cl:make-array 7 :element-type 'cl:float :initial-element 0.0))
   (rJVel
    :reader rJVel
    :initarg :rJVel
    :type (cl:vector cl:float)
   :initform (cl:make-array 7 :element-type 'cl:float :initial-element 0.0))
   (lJCurr
    :reader lJCurr
    :initarg :lJCurr
    :type (cl:vector cl:float)
   :initform (cl:make-array 7 :element-type 'cl:float :initial-element 0.0))
   (rJCurr
    :reader rJCurr
    :initarg :rJCurr
    :type (cl:vector cl:float)
   :initform (cl:make-array 7 :element-type 'cl:float :initial-element 0.0))
   (lJErr
    :reader lJErr
    :initarg :lJErr
    :type (cl:vector cl:fixnum)
   :initform (cl:make-array 7 :element-type 'cl:fixnum :initial-element 0))
   (rJErr
    :reader rJErr
    :initarg :rJErr
    :type (cl:vector cl:fixnum)
   :initform (cl:make-array 7 :element-type 'cl:fixnum :initial-element 0))
   (lJsta
    :reader lJsta
    :initarg :lJsta
    :type (cl:vector cl:fixnum)
   :initform (cl:make-array 7 :element-type 'cl:fixnum :initial-element 0))
   (rJsta
    :reader rJsta
    :initarg :rJsta
    :type (cl:vector cl:fixnum)
   :initform (cl:make-array 7 :element-type 'cl:fixnum :initial-element 0))
   (lForceTorq
    :reader lForceTorq
    :initarg :lForceTorq
    :type (cl:vector cl:float)
   :initform (cl:make-array 6 :element-type 'cl:float :initial-element 0.0))
   (rForceTorq
    :reader rForceTorq
    :initarg :rForceTorq
    :type (cl:vector cl:float)
   :initform (cl:make-array 6 :element-type 'cl:float :initial-element 0.0))
   (lHandSta
    :reader lHandSta
    :initarg :lHandSta
    :type cl:fixnum
    :initform 0)
   (rHandSta
    :reader rHandSta
    :initarg :rHandSta
    :type cl:fixnum
    :initform 0)
   (lCrawSta
    :reader lCrawSta
    :initarg :lCrawSta
    :type cl:fixnum
    :initform 0)
   (rCrawSta
    :reader rCrawSta
    :initarg :rCrawSta
    :type cl:fixnum
    :initform 0)
   (lPumpSta
    :reader lPumpSta
    :initarg :lPumpSta
    :type cl:fixnum
    :initform 0)
   (rPumpSta
    :reader rPumpSta
    :initarg :rPumpSta
    :type cl:fixnum
    :initform 0)
   (lGpista
    :reader lGpista
    :initarg :lGpista
    :type cl:fixnum
    :initform 0)
   (rGpista
    :reader rGpista
    :initarg :rGpista
    :type cl:fixnum
    :initform 0))
)

(cl:defclass HandMotionState (<HandMotionState>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <HandMotionState>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'HandMotionState)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name R_RH170G001-msg:<HandMotionState> is deprecated: use R_RH170G001-msg:HandMotionState instead.")))

(cl:ensure-generic-function 'head_msg-val :lambda-list '(m))
(cl:defmethod head_msg-val ((m <HandMotionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:head_msg-val is deprecated.  Use R_RH170G001-msg:head_msg instead.")
  (head_msg m))

(cl:ensure-generic-function 'lJPos-val :lambda-list '(m))
(cl:defmethod lJPos-val ((m <HandMotionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:lJPos-val is deprecated.  Use R_RH170G001-msg:lJPos instead.")
  (lJPos m))

(cl:ensure-generic-function 'rJPos-val :lambda-list '(m))
(cl:defmethod rJPos-val ((m <HandMotionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:rJPos-val is deprecated.  Use R_RH170G001-msg:rJPos instead.")
  (rJPos m))

(cl:ensure-generic-function 'lJVel-val :lambda-list '(m))
(cl:defmethod lJVel-val ((m <HandMotionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:lJVel-val is deprecated.  Use R_RH170G001-msg:lJVel instead.")
  (lJVel m))

(cl:ensure-generic-function 'rJVel-val :lambda-list '(m))
(cl:defmethod rJVel-val ((m <HandMotionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:rJVel-val is deprecated.  Use R_RH170G001-msg:rJVel instead.")
  (rJVel m))

(cl:ensure-generic-function 'lJCurr-val :lambda-list '(m))
(cl:defmethod lJCurr-val ((m <HandMotionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:lJCurr-val is deprecated.  Use R_RH170G001-msg:lJCurr instead.")
  (lJCurr m))

(cl:ensure-generic-function 'rJCurr-val :lambda-list '(m))
(cl:defmethod rJCurr-val ((m <HandMotionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:rJCurr-val is deprecated.  Use R_RH170G001-msg:rJCurr instead.")
  (rJCurr m))

(cl:ensure-generic-function 'lJErr-val :lambda-list '(m))
(cl:defmethod lJErr-val ((m <HandMotionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:lJErr-val is deprecated.  Use R_RH170G001-msg:lJErr instead.")
  (lJErr m))

(cl:ensure-generic-function 'rJErr-val :lambda-list '(m))
(cl:defmethod rJErr-val ((m <HandMotionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:rJErr-val is deprecated.  Use R_RH170G001-msg:rJErr instead.")
  (rJErr m))

(cl:ensure-generic-function 'lJsta-val :lambda-list '(m))
(cl:defmethod lJsta-val ((m <HandMotionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:lJsta-val is deprecated.  Use R_RH170G001-msg:lJsta instead.")
  (lJsta m))

(cl:ensure-generic-function 'rJsta-val :lambda-list '(m))
(cl:defmethod rJsta-val ((m <HandMotionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:rJsta-val is deprecated.  Use R_RH170G001-msg:rJsta instead.")
  (rJsta m))

(cl:ensure-generic-function 'lForceTorq-val :lambda-list '(m))
(cl:defmethod lForceTorq-val ((m <HandMotionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:lForceTorq-val is deprecated.  Use R_RH170G001-msg:lForceTorq instead.")
  (lForceTorq m))

(cl:ensure-generic-function 'rForceTorq-val :lambda-list '(m))
(cl:defmethod rForceTorq-val ((m <HandMotionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:rForceTorq-val is deprecated.  Use R_RH170G001-msg:rForceTorq instead.")
  (rForceTorq m))

(cl:ensure-generic-function 'lHandSta-val :lambda-list '(m))
(cl:defmethod lHandSta-val ((m <HandMotionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:lHandSta-val is deprecated.  Use R_RH170G001-msg:lHandSta instead.")
  (lHandSta m))

(cl:ensure-generic-function 'rHandSta-val :lambda-list '(m))
(cl:defmethod rHandSta-val ((m <HandMotionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:rHandSta-val is deprecated.  Use R_RH170G001-msg:rHandSta instead.")
  (rHandSta m))

(cl:ensure-generic-function 'lCrawSta-val :lambda-list '(m))
(cl:defmethod lCrawSta-val ((m <HandMotionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:lCrawSta-val is deprecated.  Use R_RH170G001-msg:lCrawSta instead.")
  (lCrawSta m))

(cl:ensure-generic-function 'rCrawSta-val :lambda-list '(m))
(cl:defmethod rCrawSta-val ((m <HandMotionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:rCrawSta-val is deprecated.  Use R_RH170G001-msg:rCrawSta instead.")
  (rCrawSta m))

(cl:ensure-generic-function 'lPumpSta-val :lambda-list '(m))
(cl:defmethod lPumpSta-val ((m <HandMotionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:lPumpSta-val is deprecated.  Use R_RH170G001-msg:lPumpSta instead.")
  (lPumpSta m))

(cl:ensure-generic-function 'rPumpSta-val :lambda-list '(m))
(cl:defmethod rPumpSta-val ((m <HandMotionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:rPumpSta-val is deprecated.  Use R_RH170G001-msg:rPumpSta instead.")
  (rPumpSta m))

(cl:ensure-generic-function 'lGpista-val :lambda-list '(m))
(cl:defmethod lGpista-val ((m <HandMotionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:lGpista-val is deprecated.  Use R_RH170G001-msg:lGpista instead.")
  (lGpista m))

(cl:ensure-generic-function 'rGpista-val :lambda-list '(m))
(cl:defmethod rGpista-val ((m <HandMotionState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader R_RH170G001-msg:rGpista-val is deprecated.  Use R_RH170G001-msg:rGpista instead.")
  (rGpista m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <HandMotionState>) ostream)
  "Serializes a message object of type '<HandMotionState>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'head_msg) ostream)
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'lJPos))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'rJPos))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'lJVel))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'rJVel))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'lJCurr))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'rJCurr))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:write-byte (cl:ldb (cl:byte 8 0) ele) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) ele) ostream))
   (cl:slot-value msg 'lJErr))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:write-byte (cl:ldb (cl:byte 8 0) ele) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) ele) ostream))
   (cl:slot-value msg 'rJErr))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:write-byte (cl:ldb (cl:byte 8 0) ele) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) ele) ostream))
   (cl:slot-value msg 'lJsta))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:write-byte (cl:ldb (cl:byte 8 0) ele) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) ele) ostream))
   (cl:slot-value msg 'rJsta))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'lForceTorq))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'rForceTorq))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'lHandSta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'lHandSta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rHandSta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rHandSta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'lCrawSta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'lCrawSta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rCrawSta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rCrawSta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'lPumpSta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'lPumpSta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rPumpSta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rPumpSta)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'lGpista)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'lGpista)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rGpista)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rGpista)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <HandMotionState>) istream)
  "Deserializes a message object of type '<HandMotionState>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'head_msg) istream)
  (cl:setf (cl:slot-value msg 'lJPos) (cl:make-array 7))
  (cl:let ((vals (cl:slot-value msg 'lJPos)))
    (cl:dotimes (i 7)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits)))))
  (cl:setf (cl:slot-value msg 'rJPos) (cl:make-array 7))
  (cl:let ((vals (cl:slot-value msg 'rJPos)))
    (cl:dotimes (i 7)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits)))))
  (cl:setf (cl:slot-value msg 'lJVel) (cl:make-array 7))
  (cl:let ((vals (cl:slot-value msg 'lJVel)))
    (cl:dotimes (i 7)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits)))))
  (cl:setf (cl:slot-value msg 'rJVel) (cl:make-array 7))
  (cl:let ((vals (cl:slot-value msg 'rJVel)))
    (cl:dotimes (i 7)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits)))))
  (cl:setf (cl:slot-value msg 'lJCurr) (cl:make-array 7))
  (cl:let ((vals (cl:slot-value msg 'lJCurr)))
    (cl:dotimes (i 7)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits)))))
  (cl:setf (cl:slot-value msg 'rJCurr) (cl:make-array 7))
  (cl:let ((vals (cl:slot-value msg 'rJCurr)))
    (cl:dotimes (i 7)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits)))))
  (cl:setf (cl:slot-value msg 'lJErr) (cl:make-array 7))
  (cl:let ((vals (cl:slot-value msg 'lJErr)))
    (cl:dotimes (i 7)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:aref vals i)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:aref vals i)) (cl:read-byte istream))))
  (cl:setf (cl:slot-value msg 'rJErr) (cl:make-array 7))
  (cl:let ((vals (cl:slot-value msg 'rJErr)))
    (cl:dotimes (i 7)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:aref vals i)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:aref vals i)) (cl:read-byte istream))))
  (cl:setf (cl:slot-value msg 'lJsta) (cl:make-array 7))
  (cl:let ((vals (cl:slot-value msg 'lJsta)))
    (cl:dotimes (i 7)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:aref vals i)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:aref vals i)) (cl:read-byte istream))))
  (cl:setf (cl:slot-value msg 'rJsta) (cl:make-array 7))
  (cl:let ((vals (cl:slot-value msg 'rJsta)))
    (cl:dotimes (i 7)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:aref vals i)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:aref vals i)) (cl:read-byte istream))))
  (cl:setf (cl:slot-value msg 'lForceTorq) (cl:make-array 6))
  (cl:let ((vals (cl:slot-value msg 'lForceTorq)))
    (cl:dotimes (i 6)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits)))))
  (cl:setf (cl:slot-value msg 'rForceTorq) (cl:make-array 6))
  (cl:let ((vals (cl:slot-value msg 'rForceTorq)))
    (cl:dotimes (i 6)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits)))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'lHandSta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'lHandSta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rHandSta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rHandSta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'lCrawSta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'lCrawSta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rCrawSta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rCrawSta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'lPumpSta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'lPumpSta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rPumpSta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rPumpSta)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'lGpista)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'lGpista)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'rGpista)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'rGpista)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<HandMotionState>)))
  "Returns string type for a message object of type '<HandMotionState>"
  "R_RH170G001/HandMotionState")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'HandMotionState)))
  "Returns string type for a message object of type 'HandMotionState"
  "R_RH170G001/HandMotionState")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<HandMotionState>)))
  "Returns md5sum for a message object of type '<HandMotionState>"
  "fa8de070854800298668ab8dc193488c")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'HandMotionState)))
  "Returns md5sum for a message object of type 'HandMotionState"
  "fa8de070854800298668ab8dc193488c")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<HandMotionState>)))
  "Returns full string definition for message of type '<HandMotionState>"
  (cl:format cl:nil "Header head_msg~%float32[7] lJPos~%float32[7] rJPos~%float32[7] lJVel~%float32[7] rJVel~%float32[7] lJCurr~%float32[7] rJCurr~%uint16[7] lJErr~%uint16[7] rJErr~%uint16[7] lJsta~%uint16[7] rJsta~%float32[6] lForceTorq~%float32[6] rForceTorq~%uint16 lHandSta~%uint16 rHandSta~%uint16 lCrawSta~%uint16 rCrawSta~%uint16 lPumpSta~%uint16 rPumpSta~%uint16 lGpista~%uint16 rGpista~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'HandMotionState)))
  "Returns full string definition for message of type 'HandMotionState"
  (cl:format cl:nil "Header head_msg~%float32[7] lJPos~%float32[7] rJPos~%float32[7] lJVel~%float32[7] rJVel~%float32[7] lJCurr~%float32[7] rJCurr~%uint16[7] lJErr~%uint16[7] rJErr~%uint16[7] lJsta~%uint16[7] rJsta~%float32[6] lForceTorq~%float32[6] rForceTorq~%uint16 lHandSta~%uint16 rHandSta~%uint16 lCrawSta~%uint16 rCrawSta~%uint16 lPumpSta~%uint16 rPumpSta~%uint16 lGpista~%uint16 rGpista~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <HandMotionState>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'head_msg))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'lJPos) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'rJPos) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'lJVel) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'rJVel) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'lJCurr) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'rJCurr) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'lJErr) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 2)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'rJErr) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 2)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'lJsta) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 2)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'rJsta) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 2)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'lForceTorq) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'rForceTorq) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     2
     2
     2
     2
     2
     2
     2
     2
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <HandMotionState>))
  "Converts a ROS message object to a list"
  (cl:list 'HandMotionState
    (cl:cons ':head_msg (head_msg msg))
    (cl:cons ':lJPos (lJPos msg))
    (cl:cons ':rJPos (rJPos msg))
    (cl:cons ':lJVel (lJVel msg))
    (cl:cons ':rJVel (rJVel msg))
    (cl:cons ':lJCurr (lJCurr msg))
    (cl:cons ':rJCurr (rJCurr msg))
    (cl:cons ':lJErr (lJErr msg))
    (cl:cons ':rJErr (rJErr msg))
    (cl:cons ':lJsta (lJsta msg))
    (cl:cons ':rJsta (rJsta msg))
    (cl:cons ':lForceTorq (lForceTorq msg))
    (cl:cons ':rForceTorq (rForceTorq msg))
    (cl:cons ':lHandSta (lHandSta msg))
    (cl:cons ':rHandSta (rHandSta msg))
    (cl:cons ':lCrawSta (lCrawSta msg))
    (cl:cons ':rCrawSta (rCrawSta msg))
    (cl:cons ':lPumpSta (lPumpSta msg))
    (cl:cons ':rPumpSta (rPumpSta msg))
    (cl:cons ':lGpista (lGpista msg))
    (cl:cons ':rGpista (rGpista msg))
))
