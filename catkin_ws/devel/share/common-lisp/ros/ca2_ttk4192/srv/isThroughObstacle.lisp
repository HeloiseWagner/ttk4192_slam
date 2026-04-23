; Auto-generated. Do not edit!


(cl:in-package ca2_ttk4192-srv)


;//! \htmlinclude isThroughObstacle-request.msg.html

(cl:defclass <isThroughObstacle-request> (roslisp-msg-protocol:ros-message)
  ((p0
    :reader p0
    :initarg :p0
    :type geometry_msgs-msg:Point
    :initform (cl:make-instance 'geometry_msgs-msg:Point))
   (p1
    :reader p1
    :initarg :p1
    :type geometry_msgs-msg:Point
    :initform (cl:make-instance 'geometry_msgs-msg:Point))
   (radius
    :reader radius
    :initarg :radius
    :type cl:float
    :initform 0.0))
)

(cl:defclass isThroughObstacle-request (<isThroughObstacle-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <isThroughObstacle-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'isThroughObstacle-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name ca2_ttk4192-srv:<isThroughObstacle-request> is deprecated: use ca2_ttk4192-srv:isThroughObstacle-request instead.")))

(cl:ensure-generic-function 'p0-val :lambda-list '(m))
(cl:defmethod p0-val ((m <isThroughObstacle-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader ca2_ttk4192-srv:p0-val is deprecated.  Use ca2_ttk4192-srv:p0 instead.")
  (p0 m))

(cl:ensure-generic-function 'p1-val :lambda-list '(m))
(cl:defmethod p1-val ((m <isThroughObstacle-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader ca2_ttk4192-srv:p1-val is deprecated.  Use ca2_ttk4192-srv:p1 instead.")
  (p1 m))

(cl:ensure-generic-function 'radius-val :lambda-list '(m))
(cl:defmethod radius-val ((m <isThroughObstacle-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader ca2_ttk4192-srv:radius-val is deprecated.  Use ca2_ttk4192-srv:radius instead.")
  (radius m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <isThroughObstacle-request>) ostream)
  "Serializes a message object of type '<isThroughObstacle-request>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'p0) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'p1) ostream)
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'radius))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <isThroughObstacle-request>) istream)
  "Deserializes a message object of type '<isThroughObstacle-request>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'p0) istream)
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'p1) istream)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'radius) (roslisp-utils:decode-double-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<isThroughObstacle-request>)))
  "Returns string type for a service object of type '<isThroughObstacle-request>"
  "ca2_ttk4192/isThroughObstacleRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'isThroughObstacle-request)))
  "Returns string type for a service object of type 'isThroughObstacle-request"
  "ca2_ttk4192/isThroughObstacleRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<isThroughObstacle-request>)))
  "Returns md5sum for a message object of type '<isThroughObstacle-request>"
  "096772eb57a25256697d230aa2feb7eb")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'isThroughObstacle-request)))
  "Returns md5sum for a message object of type 'isThroughObstacle-request"
  "096772eb57a25256697d230aa2feb7eb")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<isThroughObstacle-request>)))
  "Returns full string definition for message of type '<isThroughObstacle-request>"
  (cl:format cl:nil "geometry_msgs/Point p0~%geometry_msgs/Point p1~%float64 radius~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'isThroughObstacle-request)))
  "Returns full string definition for message of type 'isThroughObstacle-request"
  (cl:format cl:nil "geometry_msgs/Point p0~%geometry_msgs/Point p1~%float64 radius~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <isThroughObstacle-request>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'p0))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'p1))
     8
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <isThroughObstacle-request>))
  "Converts a ROS message object to a list"
  (cl:list 'isThroughObstacle-request
    (cl:cons ':p0 (p0 msg))
    (cl:cons ':p1 (p1 msg))
    (cl:cons ':radius (radius msg))
))
;//! \htmlinclude isThroughObstacle-response.msg.html

(cl:defclass <isThroughObstacle-response> (roslisp-msg-protocol:ros-message)
  ((throughObstacle
    :reader throughObstacle
    :initarg :throughObstacle
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass isThroughObstacle-response (<isThroughObstacle-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <isThroughObstacle-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'isThroughObstacle-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name ca2_ttk4192-srv:<isThroughObstacle-response> is deprecated: use ca2_ttk4192-srv:isThroughObstacle-response instead.")))

(cl:ensure-generic-function 'throughObstacle-val :lambda-list '(m))
(cl:defmethod throughObstacle-val ((m <isThroughObstacle-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader ca2_ttk4192-srv:throughObstacle-val is deprecated.  Use ca2_ttk4192-srv:throughObstacle instead.")
  (throughObstacle m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <isThroughObstacle-response>) ostream)
  "Serializes a message object of type '<isThroughObstacle-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'throughObstacle) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <isThroughObstacle-response>) istream)
  "Deserializes a message object of type '<isThroughObstacle-response>"
    (cl:setf (cl:slot-value msg 'throughObstacle) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<isThroughObstacle-response>)))
  "Returns string type for a service object of type '<isThroughObstacle-response>"
  "ca2_ttk4192/isThroughObstacleResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'isThroughObstacle-response)))
  "Returns string type for a service object of type 'isThroughObstacle-response"
  "ca2_ttk4192/isThroughObstacleResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<isThroughObstacle-response>)))
  "Returns md5sum for a message object of type '<isThroughObstacle-response>"
  "096772eb57a25256697d230aa2feb7eb")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'isThroughObstacle-response)))
  "Returns md5sum for a message object of type 'isThroughObstacle-response"
  "096772eb57a25256697d230aa2feb7eb")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<isThroughObstacle-response>)))
  "Returns full string definition for message of type '<isThroughObstacle-response>"
  (cl:format cl:nil "bool throughObstacle~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'isThroughObstacle-response)))
  "Returns full string definition for message of type 'isThroughObstacle-response"
  (cl:format cl:nil "bool throughObstacle~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <isThroughObstacle-response>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <isThroughObstacle-response>))
  "Converts a ROS message object to a list"
  (cl:list 'isThroughObstacle-response
    (cl:cons ':throughObstacle (throughObstacle msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'isThroughObstacle)))
  'isThroughObstacle-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'isThroughObstacle)))
  'isThroughObstacle-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'isThroughObstacle)))
  "Returns string type for a service object of type '<isThroughObstacle>"
  "ca2_ttk4192/isThroughObstacle")