; Auto-generated. Do not edit!


(cl:in-package ca2_ttk4192-srv)


;//! \htmlinclude isInObstacle-request.msg.html

(cl:defclass <isInObstacle-request> (roslisp-msg-protocol:ros-message)
  ((vex
    :reader vex
    :initarg :vex
    :type geometry_msgs-msg:Point
    :initform (cl:make-instance 'geometry_msgs-msg:Point))
   (radius
    :reader radius
    :initarg :radius
    :type cl:float
    :initform 0.0))
)

(cl:defclass isInObstacle-request (<isInObstacle-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <isInObstacle-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'isInObstacle-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name ca2_ttk4192-srv:<isInObstacle-request> is deprecated: use ca2_ttk4192-srv:isInObstacle-request instead.")))

(cl:ensure-generic-function 'vex-val :lambda-list '(m))
(cl:defmethod vex-val ((m <isInObstacle-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader ca2_ttk4192-srv:vex-val is deprecated.  Use ca2_ttk4192-srv:vex instead.")
  (vex m))

(cl:ensure-generic-function 'radius-val :lambda-list '(m))
(cl:defmethod radius-val ((m <isInObstacle-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader ca2_ttk4192-srv:radius-val is deprecated.  Use ca2_ttk4192-srv:radius instead.")
  (radius m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <isInObstacle-request>) ostream)
  "Serializes a message object of type '<isInObstacle-request>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'vex) ostream)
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
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <isInObstacle-request>) istream)
  "Deserializes a message object of type '<isInObstacle-request>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'vex) istream)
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<isInObstacle-request>)))
  "Returns string type for a service object of type '<isInObstacle-request>"
  "ca2_ttk4192/isInObstacleRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'isInObstacle-request)))
  "Returns string type for a service object of type 'isInObstacle-request"
  "ca2_ttk4192/isInObstacleRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<isInObstacle-request>)))
  "Returns md5sum for a message object of type '<isInObstacle-request>"
  "821c16a802713506ccdcdc661c275f2f")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'isInObstacle-request)))
  "Returns md5sum for a message object of type 'isInObstacle-request"
  "821c16a802713506ccdcdc661c275f2f")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<isInObstacle-request>)))
  "Returns full string definition for message of type '<isInObstacle-request>"
  (cl:format cl:nil "geometry_msgs/Point vex~%float64 radius~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'isInObstacle-request)))
  "Returns full string definition for message of type 'isInObstacle-request"
  (cl:format cl:nil "geometry_msgs/Point vex~%float64 radius~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <isInObstacle-request>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'vex))
     8
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <isInObstacle-request>))
  "Converts a ROS message object to a list"
  (cl:list 'isInObstacle-request
    (cl:cons ':vex (vex msg))
    (cl:cons ':radius (radius msg))
))
;//! \htmlinclude isInObstacle-response.msg.html

(cl:defclass <isInObstacle-response> (roslisp-msg-protocol:ros-message)
  ((inObstacle
    :reader inObstacle
    :initarg :inObstacle
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass isInObstacle-response (<isInObstacle-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <isInObstacle-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'isInObstacle-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name ca2_ttk4192-srv:<isInObstacle-response> is deprecated: use ca2_ttk4192-srv:isInObstacle-response instead.")))

(cl:ensure-generic-function 'inObstacle-val :lambda-list '(m))
(cl:defmethod inObstacle-val ((m <isInObstacle-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader ca2_ttk4192-srv:inObstacle-val is deprecated.  Use ca2_ttk4192-srv:inObstacle instead.")
  (inObstacle m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <isInObstacle-response>) ostream)
  "Serializes a message object of type '<isInObstacle-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'inObstacle) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <isInObstacle-response>) istream)
  "Deserializes a message object of type '<isInObstacle-response>"
    (cl:setf (cl:slot-value msg 'inObstacle) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<isInObstacle-response>)))
  "Returns string type for a service object of type '<isInObstacle-response>"
  "ca2_ttk4192/isInObstacleResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'isInObstacle-response)))
  "Returns string type for a service object of type 'isInObstacle-response"
  "ca2_ttk4192/isInObstacleResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<isInObstacle-response>)))
  "Returns md5sum for a message object of type '<isInObstacle-response>"
  "821c16a802713506ccdcdc661c275f2f")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'isInObstacle-response)))
  "Returns md5sum for a message object of type 'isInObstacle-response"
  "821c16a802713506ccdcdc661c275f2f")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<isInObstacle-response>)))
  "Returns full string definition for message of type '<isInObstacle-response>"
  (cl:format cl:nil "bool inObstacle~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'isInObstacle-response)))
  "Returns full string definition for message of type 'isInObstacle-response"
  (cl:format cl:nil "bool inObstacle~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <isInObstacle-response>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <isInObstacle-response>))
  "Converts a ROS message object to a list"
  (cl:list 'isInObstacle-response
    (cl:cons ':inObstacle (inObstacle msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'isInObstacle)))
  'isInObstacle-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'isInObstacle)))
  'isInObstacle-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'isInObstacle)))
  "Returns string type for a service object of type '<isInObstacle>"
  "ca2_ttk4192/isInObstacle")