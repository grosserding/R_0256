// Auto-generated. Do not edit!

// (in-package R_RH170G001.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let JointTarget = require('./JointTarget.js');

//-----------------------------------------------------------

class LegTarget {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.motor_mode = null;
      this.joint = null;
    }
    else {
      if (initObj.hasOwnProperty('motor_mode')) {
        this.motor_mode = initObj.motor_mode
      }
      else {
        this.motor_mode = 0;
      }
      if (initObj.hasOwnProperty('joint')) {
        this.joint = initObj.joint
      }
      else {
        this.joint = new Array(13).fill(new JointTarget());
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type LegTarget
    // Serialize message field [motor_mode]
    bufferOffset = _serializer.int8(obj.motor_mode, buffer, bufferOffset);
    // Check that the constant length array field [joint] has the right length
    if (obj.joint.length !== 13) {
      throw new Error('Unable to serialize array field joint - length must be 13')
    }
    // Serialize message field [joint]
    obj.joint.forEach((val) => {
      bufferOffset = JointTarget.serialize(val, buffer, bufferOffset);
    });
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type LegTarget
    let len;
    let data = new LegTarget(null);
    // Deserialize message field [motor_mode]
    data.motor_mode = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [joint]
    len = 13;
    data.joint = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.joint[i] = JointTarget.deserialize(buffer, bufferOffset)
    }
    return data;
  }

  static getMessageSize(object) {
    return 21;
  }

  static datatype() {
    // Returns string type for a message object
    return 'R_RH170G001/LegTarget';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'b95d2e2464e87357e193edda6b07d29d';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    
    int8 motor_mode
    JointTarget[13] joint
    
    ================================================================================
    MSG: R_RH170G001/JointTarget
    float32 torq
    float32 speed
    float32 pos
    float32 kp
    float32 kd
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new LegTarget(null);
    if (msg.motor_mode !== undefined) {
      resolved.motor_mode = msg.motor_mode;
    }
    else {
      resolved.motor_mode = 0
    }

    if (msg.joint !== undefined) {
      resolved.joint = new Array(13)
      for (let i = 0; i < resolved.joint.length; ++i) {
        if (msg.joint.length > i) {
          resolved.joint[i] = JointTarget.Resolve(msg.joint[i]);
        }
        else {
          resolved.joint[i] = new JointTarget();
        }
      }
    }
    else {
      resolved.joint = new Array(13).fill(new JointTarget())
    }

    return resolved;
    }
};

module.exports = LegTarget;
