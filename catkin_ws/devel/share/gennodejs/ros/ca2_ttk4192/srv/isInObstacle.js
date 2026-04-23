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

class isInObstacleRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.vex = null;
      this.radius = null;
    }
    else {
      if (initObj.hasOwnProperty('vex')) {
        this.vex = initObj.vex
      }
      else {
        this.vex = new geometry_msgs.msg.Point();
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
    // Serializes a message object of type isInObstacleRequest
    // Serialize message field [vex]
    bufferOffset = geometry_msgs.msg.Point.serialize(obj.vex, buffer, bufferOffset);
    // Serialize message field [radius]
    bufferOffset = _serializer.float64(obj.radius, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type isInObstacleRequest
    let len;
    let data = new isInObstacleRequest(null);
    // Deserialize message field [vex]
    data.vex = geometry_msgs.msg.Point.deserialize(buffer, bufferOffset);
    // Deserialize message field [radius]
    data.radius = _deserializer.float64(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 32;
  }

  static datatype() {
    // Returns string type for a service object
    return 'ca2_ttk4192/isInObstacleRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '3d694e9539cc45b2f5465d7398829f7f';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    geometry_msgs/Point vex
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
    const resolved = new isInObstacleRequest(null);
    if (msg.vex !== undefined) {
      resolved.vex = geometry_msgs.msg.Point.Resolve(msg.vex)
    }
    else {
      resolved.vex = new geometry_msgs.msg.Point()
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

class isInObstacleResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.inObstacle = null;
    }
    else {
      if (initObj.hasOwnProperty('inObstacle')) {
        this.inObstacle = initObj.inObstacle
      }
      else {
        this.inObstacle = false;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type isInObstacleResponse
    // Serialize message field [inObstacle]
    bufferOffset = _serializer.bool(obj.inObstacle, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type isInObstacleResponse
    let len;
    let data = new isInObstacleResponse(null);
    // Deserialize message field [inObstacle]
    data.inObstacle = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 1;
  }

  static datatype() {
    // Returns string type for a service object
    return 'ca2_ttk4192/isInObstacleResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'e635929603f6029619c587bf081c87ca';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool inObstacle
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new isInObstacleResponse(null);
    if (msg.inObstacle !== undefined) {
      resolved.inObstacle = msg.inObstacle;
    }
    else {
      resolved.inObstacle = false
    }

    return resolved;
    }
};

module.exports = {
  Request: isInObstacleRequest,
  Response: isInObstacleResponse,
  md5sum() { return '821c16a802713506ccdcdc661c275f2f'; },
  datatype() { return 'ca2_ttk4192/isInObstacle'; }
};
