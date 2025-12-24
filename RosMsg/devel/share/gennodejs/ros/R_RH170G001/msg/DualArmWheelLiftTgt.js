// Auto-generated. Do not edit!

// (in-package R_RH170G001.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let HandMotionTgt = require('./HandMotionTgt.js');

//-----------------------------------------------------------

class DualArmWheelLiftTgt {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.hands = null;
      this.headRotPitch = null;
      this.headRotPitchSpd = null;
      this.headRotPitchMode = null;
      this.headRotSpd = null;
      this.headRotYaw = null;
      this.headRotYawMode = null;
      this.bodyRotYaw = null;
      this.bodyRotSpd = null;
      this.bodyRotYawMode = null;
      this.liftPosZ = null;
      this.liftPosZSpd = null;
      this.liftPosZMode = null;
      this.agvVelX = null;
      this.agvRotZ = null;
      this.lHandAngle = null;
      this.rHandAngle = null;
    }
    else {
      if (initObj.hasOwnProperty('hands')) {
        this.hands = initObj.hands
      }
      else {
        this.hands = new HandMotionTgt();
      }
      if (initObj.hasOwnProperty('headRotPitch')) {
        this.headRotPitch = initObj.headRotPitch
      }
      else {
        this.headRotPitch = 0.0;
      }
      if (initObj.hasOwnProperty('headRotPitchSpd')) {
        this.headRotPitchSpd = initObj.headRotPitchSpd
      }
      else {
        this.headRotPitchSpd = 0.0;
      }
      if (initObj.hasOwnProperty('headRotPitchMode')) {
        this.headRotPitchMode = initObj.headRotPitchMode
      }
      else {
        this.headRotPitchMode = 0;
      }
      if (initObj.hasOwnProperty('headRotSpd')) {
        this.headRotSpd = initObj.headRotSpd
      }
      else {
        this.headRotSpd = 0.0;
      }
      if (initObj.hasOwnProperty('headRotYaw')) {
        this.headRotYaw = initObj.headRotYaw
      }
      else {
        this.headRotYaw = 0.0;
      }
      if (initObj.hasOwnProperty('headRotYawMode')) {
        this.headRotYawMode = initObj.headRotYawMode
      }
      else {
        this.headRotYawMode = 0;
      }
      if (initObj.hasOwnProperty('bodyRotYaw')) {
        this.bodyRotYaw = initObj.bodyRotYaw
      }
      else {
        this.bodyRotYaw = 0.0;
      }
      if (initObj.hasOwnProperty('bodyRotSpd')) {
        this.bodyRotSpd = initObj.bodyRotSpd
      }
      else {
        this.bodyRotSpd = 0.0;
      }
      if (initObj.hasOwnProperty('bodyRotYawMode')) {
        this.bodyRotYawMode = initObj.bodyRotYawMode
      }
      else {
        this.bodyRotYawMode = 0;
      }
      if (initObj.hasOwnProperty('liftPosZ')) {
        this.liftPosZ = initObj.liftPosZ
      }
      else {
        this.liftPosZ = 0.0;
      }
      if (initObj.hasOwnProperty('liftPosZSpd')) {
        this.liftPosZSpd = initObj.liftPosZSpd
      }
      else {
        this.liftPosZSpd = 0.0;
      }
      if (initObj.hasOwnProperty('liftPosZMode')) {
        this.liftPosZMode = initObj.liftPosZMode
      }
      else {
        this.liftPosZMode = 0;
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
    // Serializes a message object of type DualArmWheelLiftTgt
    // Serialize message field [hands]
    bufferOffset = HandMotionTgt.serialize(obj.hands, buffer, bufferOffset);
    // Serialize message field [headRotPitch]
    bufferOffset = _serializer.float32(obj.headRotPitch, buffer, bufferOffset);
    // Serialize message field [headRotPitchSpd]
    bufferOffset = _serializer.float32(obj.headRotPitchSpd, buffer, bufferOffset);
    // Serialize message field [headRotPitchMode]
    bufferOffset = _serializer.int8(obj.headRotPitchMode, buffer, bufferOffset);
    // Serialize message field [headRotSpd]
    bufferOffset = _serializer.float32(obj.headRotSpd, buffer, bufferOffset);
    // Serialize message field [headRotYaw]
    bufferOffset = _serializer.float32(obj.headRotYaw, buffer, bufferOffset);
    // Serialize message field [headRotYawMode]
    bufferOffset = _serializer.int8(obj.headRotYawMode, buffer, bufferOffset);
    // Serialize message field [bodyRotYaw]
    bufferOffset = _serializer.float32(obj.bodyRotYaw, buffer, bufferOffset);
    // Serialize message field [bodyRotSpd]
    bufferOffset = _serializer.float32(obj.bodyRotSpd, buffer, bufferOffset);
    // Serialize message field [bodyRotYawMode]
    bufferOffset = _serializer.int8(obj.bodyRotYawMode, buffer, bufferOffset);
    // Serialize message field [liftPosZ]
    bufferOffset = _serializer.float32(obj.liftPosZ, buffer, bufferOffset);
    // Serialize message field [liftPosZSpd]
    bufferOffset = _serializer.float32(obj.liftPosZSpd, buffer, bufferOffset);
    // Serialize message field [liftPosZMode]
    bufferOffset = _serializer.int8(obj.liftPosZMode, buffer, bufferOffset);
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
    //deserializes a message object of type DualArmWheelLiftTgt
    let len;
    let data = new DualArmWheelLiftTgt(null);
    // Deserialize message field [hands]
    data.hands = HandMotionTgt.deserialize(buffer, bufferOffset);
    // Deserialize message field [headRotPitch]
    data.headRotPitch = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [headRotPitchSpd]
    data.headRotPitchSpd = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [headRotPitchMode]
    data.headRotPitchMode = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [headRotSpd]
    data.headRotSpd = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [headRotYaw]
    data.headRotYaw = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [headRotYawMode]
    data.headRotYawMode = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [bodyRotYaw]
    data.bodyRotYaw = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [bodyRotSpd]
    data.bodyRotSpd = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [bodyRotYawMode]
    data.bodyRotYawMode = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [liftPosZ]
    data.liftPosZ = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [liftPosZSpd]
    data.liftPosZSpd = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [liftPosZMode]
    data.liftPosZMode = _deserializer.int8(buffer, bufferOffset);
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
    length += HandMotionTgt.getMessageSize(object.hands);
    return length + 92;
  }

  static datatype() {
    // Returns string type for a message object
    return 'R_RH170G001/DualArmWheelLiftTgt';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '4b8e31a848116f568488e55681c57d81';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    HandMotionTgt hands
    float32 headRotPitch
    float32 headRotPitchSpd
    int8 headRotPitchMode
    float32 headRotSpd
    float32 headRotYaw
    int8 headRotYawMode
    float32 bodyRotYaw
    float32 bodyRotSpd
    int8 bodyRotYawMode
    float32 liftPosZ
    float32 liftPosZSpd
    int8 liftPosZMode
    float32 agvVelX
    float32 agvRotZ
    float32[6] lHandAngle
    float32[6] rHandAngle
    
    ================================================================================
    MSG: R_RH170G001/HandMotionTgt
    Header head_msg
    float32[7] lJPosRef
    float32[7] rJPosRef
    uint16[7] lJcmd
    uint16[7] rJcmd
    uint16 lHandCmd
    uint16 rHandCmd
    uint16 lCrawCmd
    uint16 rCrawCmd
    uint16 lPumpCmd
    uint16 rPumpCmd
    uint16 lGpout
    uint16 rGpout
    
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
    const resolved = new DualArmWheelLiftTgt(null);
    if (msg.hands !== undefined) {
      resolved.hands = HandMotionTgt.Resolve(msg.hands)
    }
    else {
      resolved.hands = new HandMotionTgt()
    }

    if (msg.headRotPitch !== undefined) {
      resolved.headRotPitch = msg.headRotPitch;
    }
    else {
      resolved.headRotPitch = 0.0
    }

    if (msg.headRotPitchSpd !== undefined) {
      resolved.headRotPitchSpd = msg.headRotPitchSpd;
    }
    else {
      resolved.headRotPitchSpd = 0.0
    }

    if (msg.headRotPitchMode !== undefined) {
      resolved.headRotPitchMode = msg.headRotPitchMode;
    }
    else {
      resolved.headRotPitchMode = 0
    }

    if (msg.headRotSpd !== undefined) {
      resolved.headRotSpd = msg.headRotSpd;
    }
    else {
      resolved.headRotSpd = 0.0
    }

    if (msg.headRotYaw !== undefined) {
      resolved.headRotYaw = msg.headRotYaw;
    }
    else {
      resolved.headRotYaw = 0.0
    }

    if (msg.headRotYawMode !== undefined) {
      resolved.headRotYawMode = msg.headRotYawMode;
    }
    else {
      resolved.headRotYawMode = 0
    }

    if (msg.bodyRotYaw !== undefined) {
      resolved.bodyRotYaw = msg.bodyRotYaw;
    }
    else {
      resolved.bodyRotYaw = 0.0
    }

    if (msg.bodyRotSpd !== undefined) {
      resolved.bodyRotSpd = msg.bodyRotSpd;
    }
    else {
      resolved.bodyRotSpd = 0.0
    }

    if (msg.bodyRotYawMode !== undefined) {
      resolved.bodyRotYawMode = msg.bodyRotYawMode;
    }
    else {
      resolved.bodyRotYawMode = 0
    }

    if (msg.liftPosZ !== undefined) {
      resolved.liftPosZ = msg.liftPosZ;
    }
    else {
      resolved.liftPosZ = 0.0
    }

    if (msg.liftPosZSpd !== undefined) {
      resolved.liftPosZSpd = msg.liftPosZSpd;
    }
    else {
      resolved.liftPosZSpd = 0.0
    }

    if (msg.liftPosZMode !== undefined) {
      resolved.liftPosZMode = msg.liftPosZMode;
    }
    else {
      resolved.liftPosZMode = 0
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

module.exports = DualArmWheelLiftTgt;
