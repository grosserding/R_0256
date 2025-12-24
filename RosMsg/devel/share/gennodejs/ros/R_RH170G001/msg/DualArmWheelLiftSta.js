// Auto-generated. Do not edit!

// (in-package R_RH170G001.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let HandMotionState = require('./HandMotionState.js');

//-----------------------------------------------------------

class DualArmWheelLiftSta {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.devReady = null;
      this.hands = null;
      this.headRotPitch = null;
      this.headRotYaw = null;
      this.bodyRotYaw = null;
      this.liftPosZ = null;
      this.agvVelX = null;
      this.agvRotZ = null;
      this.lHandAngle = null;
      this.rHandAngle = null;
    }
    else {
      if (initObj.hasOwnProperty('devReady')) {
        this.devReady = initObj.devReady
      }
      else {
        this.devReady = false;
      }
      if (initObj.hasOwnProperty('hands')) {
        this.hands = initObj.hands
      }
      else {
        this.hands = new HandMotionState();
      }
      if (initObj.hasOwnProperty('headRotPitch')) {
        this.headRotPitch = initObj.headRotPitch
      }
      else {
        this.headRotPitch = 0.0;
      }
      if (initObj.hasOwnProperty('headRotYaw')) {
        this.headRotYaw = initObj.headRotYaw
      }
      else {
        this.headRotYaw = 0.0;
      }
      if (initObj.hasOwnProperty('bodyRotYaw')) {
        this.bodyRotYaw = initObj.bodyRotYaw
      }
      else {
        this.bodyRotYaw = 0.0;
      }
      if (initObj.hasOwnProperty('liftPosZ')) {
        this.liftPosZ = initObj.liftPosZ
      }
      else {
        this.liftPosZ = 0.0;
      }
      if (initObj.hasOwnProperty('agvVelX')) {
        this.agvVelX = initObj.agvVelX
      }
      else {
        this.agvVelX = 0.0;
      }
      if (initObj.hasOwnProperty('agvRotZ')) {
        this.agvRotZ = initObj.agvRotZ
      }
      else {
        this.agvRotZ = 0.0;
      }
      if (initObj.hasOwnProperty('lHandAngle')) {
        this.lHandAngle = initObj.lHandAngle
      }
      else {
        this.lHandAngle = new Array(6).fill(0);
      }
      if (initObj.hasOwnProperty('rHandAngle')) {
        this.rHandAngle = initObj.rHandAngle
      }
      else {
        this.rHandAngle = new Array(6).fill(0);
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type DualArmWheelLiftSta
    // Serialize message field [devReady]
    bufferOffset = _serializer.bool(obj.devReady, buffer, bufferOffset);
    // Serialize message field [hands]
    bufferOffset = HandMotionState.serialize(obj.hands, buffer, bufferOffset);
    // Serialize message field [headRotPitch]
    bufferOffset = _serializer.float32(obj.headRotPitch, buffer, bufferOffset);
    // Serialize message field [headRotYaw]
    bufferOffset = _serializer.float32(obj.headRotYaw, buffer, bufferOffset);
    // Serialize message field [bodyRotYaw]
    bufferOffset = _serializer.float32(obj.bodyRotYaw, buffer, bufferOffset);
    // Serialize message field [liftPosZ]
    bufferOffset = _serializer.float32(obj.liftPosZ, buffer, bufferOffset);
    // Serialize message field [agvVelX]
    bufferOffset = _serializer.float32(obj.agvVelX, buffer, bufferOffset);
    // Serialize message field [agvRotZ]
    bufferOffset = _serializer.float32(obj.agvRotZ, buffer, bufferOffset);
    // Check that the constant length array field [lHandAngle] has the right length
    if (obj.lHandAngle.length !== 6) {
      throw new Error('Unable to serialize array field lHandAngle - length must be 6')
    }
    // Serialize message field [lHandAngle]
    bufferOffset = _arraySerializer.float32(obj.lHandAngle, buffer, bufferOffset, 6);
    // Check that the constant length array field [rHandAngle] has the right length
    if (obj.rHandAngle.length !== 6) {
      throw new Error('Unable to serialize array field rHandAngle - length must be 6')
    }
    // Serialize message field [rHandAngle]
    bufferOffset = _arraySerializer.float32(obj.rHandAngle, buffer, bufferOffset, 6);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type DualArmWheelLiftSta
    let len;
    let data = new DualArmWheelLiftSta(null);
    // Deserialize message field [devReady]
    data.devReady = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [hands]
    data.hands = HandMotionState.deserialize(buffer, bufferOffset);
    // Deserialize message field [headRotPitch]
    data.headRotPitch = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [headRotYaw]
    data.headRotYaw = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [bodyRotYaw]
    data.bodyRotYaw = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [liftPosZ]
    data.liftPosZ = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [agvVelX]
    data.agvVelX = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [agvRotZ]
    data.agvRotZ = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [lHandAngle]
    data.lHandAngle = _arrayDeserializer.float32(buffer, bufferOffset, 6)
    // Deserialize message field [rHandAngle]
    data.rHandAngle = _arrayDeserializer.float32(buffer, bufferOffset, 6)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += HandMotionState.getMessageSize(object.hands);
    return length + 73;
  }

  static datatype() {
    // Returns string type for a message object
    return 'R_RH170G001/DualArmWheelLiftSta';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '5a3dad9644d6c8b0963deb4b6c1f3e4b';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool devReady
    HandMotionState hands
    float32 headRotPitch
    float32 headRotYaw
    float32 bodyRotYaw
    float32 liftPosZ
    float32 agvVelX
    float32 agvRotZ
    float32[6] lHandAngle
    float32[6] rHandAngle
    
    ================================================================================
    MSG: R_RH170G001/HandMotionState
    Header head_msg
    float32[7] lJPos
    float32[7] rJPos
    float32[7] lJVel
    float32[7] rJVel
    float32[7] lJCurr
    float32[7] rJCurr
    uint16[7] lJErr
    uint16[7] rJErr
    uint16[7] lJsta
    uint16[7] rJsta
    float32[6] lForceTorq
    float32[6] rForceTorq
    uint16 lHandSta
    uint16 rHandSta
    uint16 lCrawSta
    uint16 rCrawSta
    uint16 lPumpSta
    uint16 rPumpSta
    uint16 lGpista
    uint16 rGpista
    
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
    const resolved = new DualArmWheelLiftSta(null);
    if (msg.devReady !== undefined) {
      resolved.devReady = msg.devReady;
    }
    else {
      resolved.devReady = false
    }

    if (msg.hands !== undefined) {
      resolved.hands = HandMotionState.Resolve(msg.hands)
    }
    else {
      resolved.hands = new HandMotionState()
    }

    if (msg.headRotPitch !== undefined) {
      resolved.headRotPitch = msg.headRotPitch;
    }
    else {
      resolved.headRotPitch = 0.0
    }

    if (msg.headRotYaw !== undefined) {
      resolved.headRotYaw = msg.headRotYaw;
    }
    else {
      resolved.headRotYaw = 0.0
    }

    if (msg.bodyRotYaw !== undefined) {
      resolved.bodyRotYaw = msg.bodyRotYaw;
    }
    else {
      resolved.bodyRotYaw = 0.0
    }

    if (msg.liftPosZ !== undefined) {
      resolved.liftPosZ = msg.liftPosZ;
    }
    else {
      resolved.liftPosZ = 0.0
    }

    if (msg.agvVelX !== undefined) {
      resolved.agvVelX = msg.agvVelX;
    }
    else {
      resolved.agvVelX = 0.0
    }

    if (msg.agvRotZ !== undefined) {
      resolved.agvRotZ = msg.agvRotZ;
    }
    else {
      resolved.agvRotZ = 0.0
    }

    if (msg.lHandAngle !== undefined) {
      resolved.lHandAngle = msg.lHandAngle;
    }
    else {
      resolved.lHandAngle = new Array(6).fill(0)
    }

    if (msg.rHandAngle !== undefined) {
      resolved.rHandAngle = msg.rHandAngle;
    }
    else {
      resolved.rHandAngle = new Array(6).fill(0)
    }

    return resolved;
    }
};

module.exports = DualArmWheelLiftSta;
