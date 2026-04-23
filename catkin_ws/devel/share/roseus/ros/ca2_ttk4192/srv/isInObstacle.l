;; Auto-generated. Do not edit!


(when (boundp 'ca2_ttk4192::isInObstacle)
  (if (not (find-package "CA2_TTK4192"))
    (make-package "CA2_TTK4192"))
  (shadow 'isInObstacle (find-package "CA2_TTK4192")))
(unless (find-package "CA2_TTK4192::ISINOBSTACLE")
  (make-package "CA2_TTK4192::ISINOBSTACLE"))
(unless (find-package "CA2_TTK4192::ISINOBSTACLEREQUEST")
  (make-package "CA2_TTK4192::ISINOBSTACLEREQUEST"))
(unless (find-package "CA2_TTK4192::ISINOBSTACLERESPONSE")
  (make-package "CA2_TTK4192::ISINOBSTACLERESPONSE"))

(in-package "ROS")

(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))




(defclass ca2_ttk4192::isInObstacleRequest
  :super ros::object
  :slots (_vex _radius ))

(defmethod ca2_ttk4192::isInObstacleRequest
  (:init
   (&key
    ((:vex __vex) (instance geometry_msgs::Point :init))
    ((:radius __radius) 0.0)
    )
   (send-super :init)
   (setq _vex __vex)
   (setq _radius (float __radius))
   self)
  (:vex
   (&rest __vex)
   (if (keywordp (car __vex))
       (send* _vex __vex)
     (progn
       (if __vex (setq _vex (car __vex)))
       _vex)))
  (:radius
   (&optional __radius)
   (if __radius (setq _radius __radius)) _radius)
  (:serialization-length
   ()
   (+
    ;; geometry_msgs/Point _vex
    (send _vex :serialization-length)
    ;; float64 _radius
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; geometry_msgs/Point _vex
       (send _vex :serialize s)
     ;; float64 _radius
       (sys::poke _radius (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; geometry_msgs/Point _vex
     (send _vex :deserialize buf ptr-) (incf ptr- (send _vex :serialization-length))
   ;; float64 _radius
     (setq _radius (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(defclass ca2_ttk4192::isInObstacleResponse
  :super ros::object
  :slots (_inObstacle ))

(defmethod ca2_ttk4192::isInObstacleResponse
  (:init
   (&key
    ((:inObstacle __inObstacle) nil)
    )
   (send-super :init)
   (setq _inObstacle __inObstacle)
   self)
  (:inObstacle
   (&optional (__inObstacle :null))
   (if (not (eq __inObstacle :null)) (setq _inObstacle __inObstacle)) _inObstacle)
  (:serialization-length
   ()
   (+
    ;; bool _inObstacle
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _inObstacle
       (if _inObstacle (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _inObstacle
     (setq _inObstacle (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass ca2_ttk4192::isInObstacle
  :super ros::object
  :slots ())

(setf (get ca2_ttk4192::isInObstacle :md5sum-) "821c16a802713506ccdcdc661c275f2f")
(setf (get ca2_ttk4192::isInObstacle :datatype-) "ca2_ttk4192/isInObstacle")
(setf (get ca2_ttk4192::isInObstacle :request) ca2_ttk4192::isInObstacleRequest)
(setf (get ca2_ttk4192::isInObstacle :response) ca2_ttk4192::isInObstacleResponse)

(defmethod ca2_ttk4192::isInObstacleRequest
  (:response () (instance ca2_ttk4192::isInObstacleResponse :init)))

(setf (get ca2_ttk4192::isInObstacleRequest :md5sum-) "821c16a802713506ccdcdc661c275f2f")
(setf (get ca2_ttk4192::isInObstacleRequest :datatype-) "ca2_ttk4192/isInObstacleRequest")
(setf (get ca2_ttk4192::isInObstacleRequest :definition-)
      "geometry_msgs/Point vex
float64 radius

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z
---
bool inObstacle

")

(setf (get ca2_ttk4192::isInObstacleResponse :md5sum-) "821c16a802713506ccdcdc661c275f2f")
(setf (get ca2_ttk4192::isInObstacleResponse :datatype-) "ca2_ttk4192/isInObstacleResponse")
(setf (get ca2_ttk4192::isInObstacleResponse :definition-)
      "geometry_msgs/Point vex
float64 radius

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z
---
bool inObstacle

")



(provide :ca2_ttk4192/isInObstacle "821c16a802713506ccdcdc661c275f2f")


