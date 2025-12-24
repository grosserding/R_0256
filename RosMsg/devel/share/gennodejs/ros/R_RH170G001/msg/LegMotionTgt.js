// Auto-generated. Do not edit!

// (in-package R_RH170G001.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class LegMotionTgt {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.head_msg = null;
      this.mode = null;
      this.moveVelFB = null;
      this.moveVelLR = null;
      this.moveRotYaw = null;
    }
    else {
      if (initObj.hasOwnProperty('head_msg')) {
        this.head_msg = initObj.head_msg
      }
      else {
        this.head_msg = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('mode')) {
        this.mode = initObj.mode
      }
      else {
        this.mode = 0;
      }
      if (initObj.hasOwnProperty('moveVelFB')) {
        this.moveVelFB = initObj.moveVelFB
      }
      else {
        this.moveVelFB = 0.0;
      }
      if (initObj.hasOwnProperty('moveVelLR')) {
        this.moveVelLR = initObj.moveVelLR
      }
      else {
        this.moveVelLR = 0.0;
      }
      if (initObj.hasOwnProperty('moveRotYaw')) {
        this.moveRotYaw = initObj.moveRotYaw
      }
      else {
        this.moveRotYaw = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type LegMotionTgt
    // Serialize message field [head_msg]
    bufferOffset = std_msgs.msg.Header.serialize(obj.head_msg, buffer, bufferOffset);
    // Serialize message field [mode]
    bufferOffset = _serializer.int8(obj.mode, buffer, bufferOffset);
    // Serialize message field [moveVelFB]
    bufferOffset = _serializer.float32(obj.moveVelFB, buffer, bufferOffset);
    // Serialize message field [moveVelLR]
    bufferOffset = _serializer.float32(obj.moveVelLR, buffer, bufferOffset);
    // Serialize message field [moveRotYaw]
    bufferOffset = _serializer.float32(obj.moveRotYaw, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type LegMotionTgt
    let len;
    let data = new LegMotionTgt(null);
    // Deserialize message field [head_msg]
    data.head_msg = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [mode]
    data.mode = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [moveVelFB]
    data.moveVelFB = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [moveVelLR]
    data.moveVelLR = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [moveRotYaw]
    data.moveRotYaw = _deserializer.float32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.head_msg);
    return length + 13;
  }

  static datatype() {
    // Returns string type for a message object
    return 'R_RH170G001/LegMotionTgt';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '4dd72643017248beecba7365129195c3';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    Header head_msg
    int8 mode
    float32 moveVelFB
    float32 moveVelLR
    float32 moveRotYaw
    
    ================================================================================
    MSG: std_msgs/Header
    # Standard metadata for higher-level stamped data types.
    # This is generally used to communicate timestamped data 
    # in a particular coordinate frame.
    # 
    # sequence ID: consecutively increasing ID 
    uint32 seq
    #Two-integer timestamp that is expressed as:
    # * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')
    # * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')
    # time-handling sugar is provided by the client library
    time stamp
    #Frame this data is associated with
    string frame_id
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new LegMotionTgt(null);
    if (msg.head_msg !== undefined) {
      resolved.head_msg = std_msgs.msg.Header.Resolve(msg.head_msg)
    }
    else {
      resolved.head_msg = new std_msgs.msg.Header()
    }

    if (msg.mode !== undefined) {
      resolved.mode = msg.mode;
    }
    else {
      resolved.mode = 0
    }

    if (msg.moveVelFB !== undefined) {
      resolved.moveVelFB = msg.moveVelFB;
    }
    else {
      resolved.moveVelFB = 0.0
    }

    if (msg.moveVelLR !== undefined) {
      resolved.moveVelLR = msg.moveVelLR;
    }
    else {
      resolved.moveVelLR = 0.0
    }

    if (msg.moveRotYaw !== undefined) {
      resolved.moveRotYaw = msg.moveRotYaw;
    }
    else {
      resolved.moveRotYaw = 0.0
    }

    return resolved;
    }
};

module.exports = LegMotionTgt;
