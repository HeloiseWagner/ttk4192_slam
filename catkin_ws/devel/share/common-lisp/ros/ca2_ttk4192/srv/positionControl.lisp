; Auto-generated. Do not edit!


(cl:in-package ca2_ttk4192-srv)


;//! \htmlinclude positionControl-request.msg.html

(cl:defclass <positionControl-request> (roslisp-msg-protocol:ros-message)
  ((pos
    :reader pos
    :initarg :pos
    :type geometry_msgs-msg:Point
    :initform (cl:make-instance 'geometry_msgs-msg:Point)))
)

(cl:defclass positionControl-request (<positionControl-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <positionControl-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'positionControl-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name ca2_ttk4192-srv:<positionControl-request> is deprecated: use ca2_ttk4192-srv:positionControl-request instead.")))

(cl:ensure-generic-function 'pos-val :lambda-list '(m))
(cl:defmethod pos-val ((m <positionControl-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader ca2_ttk4192-srv:pos-val is deprecated.  Use ca2_ttk4192-srv:pos instead.")
  (pos m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <positionControl-request>) ostream)
  "Serializes a message object of type '<positionControl-request>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'pos) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <positionControl-request>) istream)
  "Deserializes a message object of type '<positionControl-request>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'pos) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<positionControl-request>)))
  "Returns string type for a service object of type '<positionControl-request>"
  "ca2_ttk4192/positionControlRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'positionControl-request)))
  "Returns string type for a service object of type 'positionControl-request"
  "ca2_ttk4192/positionControlRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<positionControl-request>)))
  "Returns md5sum for a message object of type '<positionControl-request>"
  "7e8894329a7adc98fa6fb9283382363c")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'positionControl-request)))
  "Returns md5sum for a message object of type 'positionControl-request"
  "7e8894329a7adc98fa6fb9283382363c")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<positionControl-request>)))
  "Returns full string definition for message of type '<positionControl-request>"
  (cl:format cl:nil "geometry_msgs/Point pos~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'positionControl-request)))
  "Returns full string definition for message of type 'positionControl-request"
  (cl:format cl:nil "geometry_msgs/Point pos~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <positionControl-request>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'pos))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <positionControl-request>))
  "Converts a ROS message object to a list"
  (cl:list 'positionControl-request
    (cl:cons ':pos (pos msg))
))
;//! \htmlinclude positionControl-response.msg.html

(cl:defclass <positionControl-response> (roslisp-msg-protocol:ros-message)
  ((finished
    :reader finished
    :initarg :finished
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass positionControl-response (<positionControl-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <positionControl-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'positionControl-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name ca2_ttk4192-srv:<positionControl-response> is deprecated: use ca2_ttk4192-srv:positionControl-response instead.")))

(cl:ensure-generic-function 'finished-val :lambda-list '(m))
(cl:defmethod finished-val ((m <positionControl-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader ca2_ttk4192-srv:finished-val is deprecated.  Use ca2_ttk4192-srv:finished instead.")
  (finished m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <positionControl-response>) ostream)
  "Serializes a message object of type '<positionControl-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'finished) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <positionControl-response>) istream)
  "Deserializes a message object of type '<positionControl-response>"
    (cl:setf (cl:slot-value msg 'finished) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<positionControl-response>)))
  "Returns string type for a service object of type '<positionControl-response>"
  "ca2_ttk4192/positionControlResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'positionControl-response)))
  "Returns string type for a service object of type 'positionControl-response"
  "ca2_ttk4192/positionControlResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<positionControl-response>)))
  "Returns md5sum for a message object of type '<positionControl-response>"
  "7e8894329a7adc98fa6fb9283382363c")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'positionControl-response)))
  "Returns md5sum for a message object of type 'positionControl-response"
  "7e8894329a7adc98fa6fb9283382363c")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<positionControl-response>)))
  "Returns full string definition for message of type '<positionControl-response>"
  (cl:format cl:nil "bool finished~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'positionControl-response)))
  "Returns full string definition for message of type 'positionControl-response"
  (cl:format cl:nil "bool finished~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <positionControl-response>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <positionControl-response>))
  "Converts a ROS message object to a list"
  (cl:list 'positionControl-response
    (cl:cons ':finished (finished msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'positionControl)))
  'positionControl-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'positionControl)))
  'positionControl-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'positionControl)))
  "Returns string type for a service object of type '<positionControl>"
  "ca2_ttk4192/positionControl")