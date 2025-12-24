;; Auto-generated. Do not edit!


(when (boundp 'R_RH170G001::Rect)
  (if (not (find-package "R_RH170G001"))
    (make-package "R_RH170G001"))
  (shadow 'Rect (find-package "R_RH170G001")))
(unless (find-package "R_RH170G001::RECT")
  (make-package "R_RH170G001::RECT"))

(in-package "ROS")
;;//! \htmlinclude Rect.msg.html
(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))


(defclass R_RH170G001::Rect
  :super ros::object
  :slots (_points ))

(defmethod R_RH170G001::Rect
  (:init
   (&key
    ((:points __points) (let (r) (dotimes (i 4) (push (instance geometry_msgs::Vector3 :init) r)) r))
    )
   (send-super :init)
   (setq _points __points)
   self)
  (:points
   (&rest __points)
   (if (keywordp (car __points))
       (send* _points __points)
     (progn
       (if __points (setq _points (car __points)))
       _points)))
  (:serialization-length
   ()
   (+
    ;; geometry_msgs/Vector3[4] _points
    (apply #'+ (send-all _points :serialization-length))
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; geometry_msgs/Vector3[4] _points
     (dolist (elem _points)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; geometry_msgs/Vector3[4] _points
   (dotimes (i 4)
     (send (elt _points i) :deserialize buf ptr-) (incf ptr- (send (elt _points i) :serialization-length))
     )
   ;;
   self)
  )

(setf (get R_RH170G001::Rect :md5sum-) "3fb3f9dacc279b964c4c8341122c34df")
(setf (get R_RH170G001::Rect :datatype-) "R_RH170G001/Rect")
(setf (get R_RH170G001::Rect :definition-)
      "geometry_msgs/Vector3[4] points

================================================================================
MSG: geometry_msgs/Vector3
# This represents a vector in free space. 
# It is only meant to represent a direction. Therefore, it does not
# make sense to apply a translation to it (e.g., when applying a 
# generic rigid transformation to a Vector3, tf2 will only apply the
# rotation). If you want your data to be translatable too, use the
# geometry_msgs/Point message instead.

float64 x
float64 y
float64 z
")



(provide :R_RH170G001/Rect "3fb3f9dacc279b964c4c8341122c34df")


