// Auto-generated. Do not edit!

// (in-package ca2_ttk4192.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let geometry_msgs = _finder('geometry_msgs');

//-----------------------------------------------------------


//-----------------------------------------------------------

class isThroughObstacleRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.p0 = null;
      this.p1 = null;
      this.radius = null;
    }
    else {
      if (initObj.hasOwnProperty('p0')) {
        this.p0 = initObj.p0
      }
      else {
        this.p0 = new geometry_msgs.msg.Point();
      }
      if (initObj.hasOwnProperty('p1')) {
        this.p1 = initObj.p1
      }
      else {
        this.p1 = new geometry_msgs.msg.Point();
      }
      if (initObj.hasOwnProperty('radius')) {
        this.radius = initObj.radius
      }
      else {
        this.radius = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type isThroughObstacleRequest
    // Serialize message field [p0]
    bufferOffset = geometry_msgs.msg.Point.serialize(obj.p0, buffer, bufferOffset);
    // Serialize message field [p1]
    bufferOffset = geometry_msgs.msg.Point.serialize(obj.p1, buffer, bufferOffset);
    // Serialize message field [radius]
    bufferOffset = _serializer.float64(obj.radius, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type isThroughObstacleRequest
    let len;
    let data = new isThroughObstacleRequest(null);
    // Deserialize message field [p0]
    data.p0 = geometry_msgs.msg.Point.deserialize(buffer, bufferOffset);
    // Deserialize message field [p1]
    data.p1 = geometry_msgs.msg.Point.deserialize(buffer, bufferOffset);
    // Deserialize message field [radius]
    data.radius = _deserializer.float64(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 56;
  }

  static datatype() {
    // Returns string type for a service object
    return 'ca2_ttk4192/isThroughObstacleRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '8cb2f3222153e1ed99712a1f0f36996b';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    geometry_msgs/Point p0
    geometry_msgs/Point p1
    float64 radius
    
    ================================================================================
    MSG: geometry_msgs/Point
    # This contains the position of a point in free space
    float64 x
    float64 y
    float64 z
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new isThroughObstacleRequest(null);
    if (msg.p0 !== undefined) {
      resolved.p0 = geometry_msgs.msg.Point.Resolve(msg.p0)
    }
    else {
      resolved.p0 = new geometry_msgs.msg.Point()
    }

    if (msg.p1 !== undefined) {
      resolved.p1 = geometry_msgs.msg.Point.Resolve(msg.p1)
    }
    else {
      resolved.p1 = new geometry_msgs.msg.Point()
    }

    if (msg.radius !== undefined) {
      resolved.radius = msg.radius;
    }
    else {
      resolved.radius = 0.0
    }

    return resolved;
    }
};

class isThroughObstacleResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.throughObstacle = null;
    }
    else {
      if (initObj.hasOwnProperty('throughObstacle')) {
        this.throughObstacle = initObj.throughObstacle
      }
      else {
        this.throughObstacle = false;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type isThroughObstacleResponse
    // Serialize message field [throughObstacle]
    bufferOffset = _serializer.bool(obj.throughObstacle, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type isThroughObstacleResponse
    let len;
    let data = new isThroughObstacleResponse(null);
    // Deserialize message field [throughObstacle]
    data.throughObstacle = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 1;
  }

  static datatype() {
    // Returns string type for a service object
    return 'ca2_ttk4192/isThroughObstacleResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '20656c10ba07b03d00ee9f4bc104e8a3';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool throughObstacle
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new isThroughObstacleResponse(null);
    if (msg.throughObstacle !== undefined) {
      resolved.throughObstacle = msg.throughObstacle;
    }
    else {
      resolved.throughObstacle = false
    }

    return resolved;
    }
};

module.exports = {
  Request: isThroughObstacleRequest,
  Response: isThroughObstacleResponse,
  md5sum() { return '096772eb57a25256697d230aa2feb7eb'; },
  datatype() { return 'ca2_ttk4192/isThroughObstacle'; }
};
