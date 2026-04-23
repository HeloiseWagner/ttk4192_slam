;; Auto-generated. Do not edit!


(when (boundp 'ca2_ttk4192::positionControl)
  (if (not (find-package "CA2_TTK4192"))
    (make-package "CA2_TTK4192"))
  (shadow 'positionControl (find-package "CA2_TTK4192")))
(unless (find-package "CA2_TTK4192::POSITIONCONTROL")
  (make-package "CA2_TTK4192::POSITIONCONTROL"))
(unless (find-package "CA2_TTK4192::POSITIONCONTROLREQUEST")
  (make-package "CA2_TTK4192::POSITIONCONTROLREQUEST"))
(unless (find-package "CA2_TTK4192::POSITIONCONTROLRESPONSE")
  (make-package "CA2_TTK4192::POSITIONCONTROLRESPONSE"))

(in-package "ROS")

(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))




(defclass ca2_ttk4192::positionControlRequest
  :super ros::object
  :slots (_pos ))

(defmethod ca2_ttk4192::positionControlRequest
  (:init
   (&key
    ((:pos __pos) (instance geometry_msgs::Point :init))
    )
   (send-super :init)
   (setq _pos __pos)
   self)
  (:pos
   (&rest __pos)
   (if (keywordp (car __pos))
       (send* _pos __pos)
     (progn
       (if __pos (setq _pos (car __pos)))
       _pos)))
  (:serialization-length
   ()
   (+
    ;; geometry_msgs/Point _pos
    (send _pos :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; geometry_msgs/Point _pos
       (send _pos :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; geometry_msgs/Point _pos
     (send _pos :deserialize buf ptr-) (incf ptr- (send _pos :serialization-length))
   ;;
   self)
  )

(defclass ca2_ttk4192::positionControlResponse
  :super ros::object
  :slots (_finished ))

(defmethod ca2_ttk4192::positionControlResponse
  (:init
   (&key
    ((:finished __finished) nil)
    )
   (send-super :init)
   (setq _finished __finished)
   self)
  (:finished
   (&optional (__finished :null))
   (if (not (eq __finished :null)) (setq _finished __finished)) _finished)
  (:serialization-length
   ()
   (+
    ;; bool _finished
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _finished
       (if _finished (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _finished
     (setq _finished (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass ca2_ttk4192::positionControl
  :super ros::object
  :slots ())

(setf (get ca2_ttk4192::positionControl :md5sum-) "7e8894329a7adc98fa6fb9283382363c")
(setf (get ca2_ttk4192::positionControl :datatype-) "ca2_ttk4192/positionControl")
(setf (get ca2_ttk4192::positionControl :request) ca2_ttk4192::positionControlRequest)
(setf (get ca2_ttk4192::positionControl :response) ca2_ttk4192::positionControlResponse)

(defmethod ca2_ttk4192::positionControlRequest
  (:response () (instance ca2_ttk4192::positionControlResponse :init)))

(setf (get ca2_ttk4192::positionControlRequest :md5sum-) "7e8894329a7adc98fa6fb9283382363c")
(setf (get ca2_ttk4192::positionControlRequest :datatype-) "ca2_ttk4192/positionControlRequest")
(setf (get ca2_ttk4192::positionControlRequest :definition-)
      "geometry_msgs/Point pos

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z
---
bool finished
")

(setf (get ca2_ttk4192::positionControlResponse :md5sum-) "7e8894329a7adc98fa6fb9283382363c")
(setf (get ca2_ttk4192::positionControlResponse :datatype-) "ca2_ttk4192/positionControlResponse")
(setf (get ca2_ttk4192::positionControlResponse :definition-)
      "geometry_msgs/Point pos

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z
---
bool finished
")



(provide :ca2_ttk4192/positionControl "7e8894329a7adc98fa6fb9283382363c")


