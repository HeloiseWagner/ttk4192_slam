;; Auto-generated. Do not edit!


(when (boundp 'ca2_ttk4192::isThroughObstacle)
  (if (not (find-package "CA2_TTK4192"))
    (make-package "CA2_TTK4192"))
  (shadow 'isThroughObstacle (find-package "CA2_TTK4192")))
(unless (find-package "CA2_TTK4192::ISTHROUGHOBSTACLE")
  (make-package "CA2_TTK4192::ISTHROUGHOBSTACLE"))
(unless (find-package "CA2_TTK4192::ISTHROUGHOBSTACLEREQUEST")
  (make-package "CA2_TTK4192::ISTHROUGHOBSTACLEREQUEST"))
(unless (find-package "CA2_TTK4192::ISTHROUGHOBSTACLERESPONSE")
  (make-package "CA2_TTK4192::ISTHROUGHOBSTACLERESPONSE"))

(in-package "ROS")

(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))




(defclass ca2_ttk4192::isThroughObstacleRequest
  :super ros::object
  :slots (_p0 _p1 _radius ))

(defmethod ca2_ttk4192::isThroughObstacleRequest
  (:init
   (&key
    ((:p0 __p0) (instance geometry_msgs::Point :init))
    ((:p1 __p1) (instance geometry_msgs::Point :init))
    ((:radius __radius) 0.0)
    )
   (send-super :init)
   (setq _p0 __p0)
   (setq _p1 __p1)
   (setq _radius (float __radius))
   self)
  (:p0
   (&rest __p0)
   (if (keywordp (car __p0))
       (send* _p0 __p0)
     (progn
       (if __p0 (setq _p0 (car __p0)))
       _p0)))
  (:p1
   (&rest __p1)
   (if (keywordp (car __p1))
       (send* _p1 __p1)
     (progn
       (if __p1 (setq _p1 (car __p1)))
       _p1)))
  (:radius
   (&optional __radius)
   (if __radius (setq _radius __radius)) _radius)
  (:serialization-length
   ()
   (+
    ;; geometry_msgs/Point _p0
    (send _p0 :serialization-length)
    ;; geometry_msgs/Point _p1
    (send _p1 :serialization-length)
    ;; float64 _radius
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; geometry_msgs/Point _p0
       (send _p0 :serialize s)
     ;; geometry_msgs/Point _p1
       (send _p1 :serialize s)
     ;; float64 _radius
       (sys::poke _radius (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; geometry_msgs/Point _p0
     (send _p0 :deserialize buf ptr-) (incf ptr- (send _p0 :serialization-length))
   ;; geometry_msgs/Point _p1
     (send _p1 :deserialize buf ptr-) (incf ptr- (send _p1 :serialization-length))
   ;; float64 _radius
     (setq _radius (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(defclass ca2_ttk4192::isThroughObstacleResponse
  :super ros::object
  :slots (_throughObstacle ))

(defmethod ca2_ttk4192::isThroughObstacleResponse
  (:init
   (&key
    ((:throughObstacle __throughObstacle) nil)
    )
   (send-super :init)
   (setq _throughObstacle __throughObstacle)
   self)
  (:throughObstacle
   (&optional (__throughObstacle :null))
   (if (not (eq __throughObstacle :null)) (setq _throughObstacle __throughObstacle)) _throughObstacle)
  (:serialization-length
   ()
   (+
    ;; bool _throughObstacle
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _throughObstacle
       (if _throughObstacle (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _throughObstacle
     (setq _throughObstacle (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass ca2_ttk4192::isThroughObstacle
  :super ros::object
  :slots ())

(setf (get ca2_ttk4192::isThroughObstacle :md5sum-) "096772eb57a25256697d230aa2feb7eb")
(setf (get ca2_ttk4192::isThroughObstacle :datatype-) "ca2_ttk4192/isThroughObstacle")
(setf (get ca2_ttk4192::isThroughObstacle :request) ca2_ttk4192::isThroughObstacleRequest)
(setf (get ca2_ttk4192::isThroughObstacle :response) ca2_ttk4192::isThroughObstacleResponse)

(defmethod ca2_ttk4192::isThroughObstacleRequest
  (:response () (instance ca2_ttk4192::isThroughObstacleResponse :init)))

(setf (get ca2_ttk4192::isThroughObstacleRequest :md5sum-) "096772eb57a25256697d230aa2feb7eb")
(setf (get ca2_ttk4192::isThroughObstacleRequest :datatype-) "ca2_ttk4192/isThroughObstacleRequest")
(setf (get ca2_ttk4192::isThroughObstacleRequest :definition-)
      "geometry_msgs/Point p0
geometry_msgs/Point p1
float64 radius

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z
---
bool throughObstacle
")

(setf (get ca2_ttk4192::isThroughObstacleResponse :md5sum-) "096772eb57a25256697d230aa2feb7eb")
(setf (get ca2_ttk4192::isThroughObstacleResponse :datatype-) "ca2_ttk4192/isThroughObstacleResponse")
(setf (get ca2_ttk4192::isThroughObstacleResponse :definition-)
      "geometry_msgs/Point p0
geometry_msgs/Point p1
float64 radius

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z
---
bool throughObstacle
")



(provide :ca2_ttk4192/isThroughObstacle "096772eb57a25256697d230aa2feb7eb")


