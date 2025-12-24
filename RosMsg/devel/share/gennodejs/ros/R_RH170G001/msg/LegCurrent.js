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
let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class LegCurrent {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.head_msg = null;
      this.dev_online = null;
      this.motor_mode = null;
      this.motor_sta = null;
      this.joint = null;
      this.bodyImuQ4 = null;
      this.bodyImuAcc = null;
      this.bodyImuROT = null;
      this.ftSenL = null;
      this.ftSenR = null;
      this.isMotionPwrOn = null;
      this.isCtrlPwrOn = null;
      this.isPwrErr = null;
      this.isPwrCharging = null;
      this.pwrCurrent = null;
      this.pwrVoltage = null;
      this.pwrSocVolume = null;
    }
    else {
      if (initObj.hasOwnProperty('head_msg')) {
        this.head_msg = initObj.head_msg
      }
      else {
        this.head_msg = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('dev_online')) {
        this.dev_online = initObj.dev_online
      }
      else {
        this.dev_online = 0;
      }
      if (initObj.hasOwnProperty('motor_mode')) {
        this.motor_mode = initObj.motor_mode
      }
      else {
        this.motor_mode = new Array(13).fill(0);
      }
      if (initObj.hasOwnProperty('motor_sta')) {
        this.motor_sta = initObj.motor_sta
      }
      else {
        this.motor_sta = new Array(13).fill(0);
      }
      if (initObj.hasOwnProperty('joint')) {
        this.joint = initObj.joint
      }
      else {
        this.joint = new Array(13).fill(new JointTarget());
      }
      if (initObj.hasOwnProperty('bodyImuQ4')) {
        this.bodyImuQ4 = initObj.bodyImuQ4
      }
      else {
        this.bodyImuQ4 = new Array(4).fill(0);
      }
      if (initObj.hasOwnProperty('bodyImuAcc')) {
        this.bodyImuAcc = initObj.bodyImuAcc
      }
      else {
        this.bodyImuAcc = new Array(3).fill(0);
      }
      if (initObj.hasOwnProperty('bodyImuROT')) {
        this.bodyImuROT = initObj.bodyImuROT
      }
      else {
        this.bodyImuROT = new Array(3).fill(0);
      }
      if (initObj.hasOwnProperty('ftSenL')) {
        this.ftSenL = initObj.ftSenL
      }
      else {
        this.ftSenL = new Array(6).fill(0);
      }
      if (initObj.hasOwnProperty('ftSenR')) {
        this.ftSenR = initObj.ftSenR
      }
      else {
        this.ftSenR = new Array(6).fill(0);
      }
      if (initObj.hasOwnProperty('isMotionPwrOn')) {
        this.isMotionPwrOn = initObj.isMotionPwrOn
      }
      else {
        this.isMotionPwrOn = false;
      }
      if (initObj.hasOwnProperty('isCtrlPwrOn')) {
        this.isCtrlPwrOn = initObj.isCtrlPwrOn
      }
      else {
        this.isCtrlPwrOn = false;
      }
      if (initObj.hasOwnProperty('isPwrErr')) {
        this.isPwrErr = initObj.isPwrErr
      }
      else {
        this.isPwrErr = false;
      }
      if (initObj.hasOwnProperty('isPwrCharging')) {
        this.isPwrCharging = initObj.isPwrCharging
      }
      else {
        this.isPwrCharging = false;
      }
      if (initObj.hasOwnProperty('pwrCurrent')) {
        this.pwrCurrent = initObj.pwrCurrent
      }
      else {
        this.pwrCurrent = 0.0;
      }
      if (initObj.hasOwnProperty('pwrVoltage')) {
        this.pwrVoltage = initObj.pwrVoltage
      }
      else {
        this.pwrVoltage = 0.0;
      }
      if (initObj.hasOwnProperty('pwrSocVolume')) {
        this.pwrSocVolume = initObj.pwrSocVolume
      }
      else {
        this.pwrSocVolume = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type LegCurrent
    // Serialize message field [head_msg]
    bufferOffset = std_msgs.msg.Header.serialize(obj.head_msg, buffer, bufferOffset);
    // Serialize message field [dev_online]
    bufferOffset = _serializer.int8(obj.dev_online, buffer, bufferOffset);
    // Check that the constant length array field [motor_mode] has the right length
    if (obj.motor_mode.length !== 13) {
      throw new Error('Unable to serialize array field motor_mode - length must be 13')
    }
    // Serialize message field [motor_mode]
    bufferOffset = _arraySerializer.int8(obj.motor_mode, buffer, bufferOffset, 13);
    // Check that the constant length array field [motor_sta] has the right length
    if (obj.motor_sta.length !== 13) {
      throw new Error('Unable to serialize array field motor_sta - length must be 13')
    }
    // Serialize message field [motor_sta]
    bufferOffset = _arraySerializer.uint16(obj.motor_sta, buffer, bufferOffset, 13);
    // Check that the constant length array field [joint] has the right length
    if (obj.joint.length !== 13) {
      throw new Error('Unable to serialize array field joint - length must be 13')
    }
    // Serialize message field [joint]
    obj.joint.forEach((val) => {
      bufferOffset = JointTarget.serialize(val, buffer, bufferOffset);
    });
    // Check that the constant length array field [bodyImuQ4] has the right length
    if (obj.bodyImuQ4.length !== 4) {
      throw new Error('Unable to serialize array field bodyImuQ4 - length must be 4')
    }
    // Serialize message field [bodyImuQ4]
    bufferOffset = _arraySerializer.float32(obj.bodyImuQ4, buffer, bufferOffset, 4);
    // Check that the constant length array field [bodyImuAcc] has the right length
    if (obj.bodyImuAcc.length !== 3) {
      throw new Error('Unable to serialize array field bodyImuAcc - length must be 3')
    }
    // Serialize message field [bodyImuAcc]
    bufferOffset = _arraySerializer.float32(obj.bodyImuAcc, buffer, bufferOffset, 3);
    // Check that the constant length array field [bodyImuROT] has the right length
    if (obj.bodyImuROT.length !== 3) {
      throw new Error('Unable to serialize array field bodyImuROT - length must be 3')
    }
    // Serialize message field [bodyImuROT]
    bufferOffset = _arraySerializer.float32(obj.bodyImuROT, buffer, bufferOffset, 3);
    // Check that the constant length array field [ftSenL] has the right length
    if (obj.ftSenL.length !== 6) {
      throw new Error('Unable to serialize array field ftSenL - length must be 6')
    }
    // Serialize message field [ftSenL]
    bufferOffset = _arraySerializer.float32(obj.ftSenL, buffer, bufferOffset, 6);
    // Check that the constant length array field [ftSenR] has the right length
    if (obj.ftSenR.length !== 6) {
      throw new Error('Unable to serialize array field ftSenR - length must be 6')
    }
    // Serialize message field [ftSenR]
    bufferOffset = _arraySerializer.float32(obj.ftSenR, buffer, bufferOffset, 6);
    // Serialize message field [isMotionPwrOn]
    bufferOffset = _serializer.bool(obj.isMotionPwrOn, buffer, bufferOffset);
    // Serialize message field [isCtrlPwrOn]
    bufferOffset = _serializer.bool(obj.isCtrlPwrOn, buffer, bufferOffset);
    // Serialize message field [isPwrErr]
    bufferOffset = _serializer.bool(obj.isPwrErr, buffer, bufferOffset);
    // Serialize message field [isPwrCharging]
    bufferOffset = _serializer.bool(obj.isPwrCharging, buffer, bufferOffset);
    // Serialize message field [pwrCurrent]
    bufferOffset = _serializer.float32(obj.pwrCurrent, buffer, bufferOffset);
    // Serialize message field [pwrVoltage]
    bufferOffset = _serializer.float32(obj.pwrVoltage, buffer, bufferOffset);
    // Serialize message field [pwrSocVolume]
    bufferOffset = _serializer.float32(obj.pwrSocVolume, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type LegCurrent
    let len;
    let data = new LegCurrent(null);
    // Deserialize message field [head_msg]
    data.head_msg = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [dev_online]
    data.dev_online = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [motor_mode]
    data.motor_mode = _arrayDeserializer.int8(buffer, bufferOffset, 13)
    // Deserialize message field [motor_sta]
    data.motor_sta = _arrayDeserializer.uint16(buffer, bufferOffset, 13)
    // Deserialize message field [joint]
    len = 13;
    data.joint = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.joint[i] = JointTarget.deserialize(buffer, bufferOffset)
    }
    // Deserialize message field [bodyImuQ4]
    data.bodyImuQ4 = _arrayDeserializer.float32(buffer, bufferOffset, 4)
    // Deserialize message field [bodyImuAcc]
    data.bodyImuAcc = _arrayDeserializer.float32(buffer, bufferOffset, 3)
    // Deserialize message field [bodyImuROT]
    data.bodyImuROT = _arrayDeserializer.float32(buffer, bufferOffset, 3)
    // Deserialize message field [ftSenL]
    data.ftSenL = _arrayDeserializer.float32(buffer, bufferOffset, 6)
    // Deserialize message field [ftSenR]
    data.ftSenR = _arrayDeserializer.float32(buffer, bufferOffset, 6)
    // Deserialize message field [isMotionPwrOn]
    data.isMotionPwrOn = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [isCtrlPwrOn]
    data.isCtrlPwrOn = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [isPwrErr]
    data.isPwrErr = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [isPwrCharging]
    data.isPwrCharging = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [pwrCurrent]
    data.pwrCurrent = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [pwrVoltage]
    data.pwrVoltage = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [pwrSocVolume]
    data.pwrSocVolume = _deserializer.float32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.head_msg);
    return length + 404;
  }

  static datatype() {
    // Returns string type for a message object
    return 'R_RH170G001/LegCurrent';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'ff8a31a9d2744e6058b214e44715343f';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    Header head_msg
    int8 dev_online
    int8[13] motor_mode
    uint16[13] motor_sta
    JointTarget[13] joint
    float32[4] bodyImuQ4
    float32[3] bodyImuAcc
    float32[3] bodyImuROT
    float32[6] ftSenL
    float32[6] ftSenR
    bool isMotionPwrOn
    bool isCtrlPwrOn
    bool isPwrErr
    bool isPwrCharging
    float32 pwrCurrent
    float32 pwrVoltage
    float32 pwrSocVolume
    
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
    const resolved = new LegCurrent(null);
    if (msg.head_msg !== undefined) {
      resolved.head_msg = std_msgs.msg.Header.Resolve(msg.head_msg)
    }
    else {
      resolved.head_msg = new std_msgs.msg.Header()
    }

    if (msg.dev_online !== undefined) {
      resolved.dev_online = msg.dev_online;
    }
    else {
      resolved.dev_online = 0
    }

    if (msg.motor_mode !== undefined) {
      resolved.motor_mode = msg.motor_mode;
    }
    else {
      resolved.motor_mode = new Array(13).fill(0)
    }

    if (msg.motor_sta !== undefined) {
      resolved.motor_sta = msg.motor_sta;
    }
    else {
      resolved.motor_sta = new Array(13).fill(0)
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

    if (msg.bodyImuQ4 !== undefined) {
      resolved.bodyImuQ4 = msg.bodyImuQ4;
    }
    else {
      resolved.bodyImuQ4 = new Array(4).fill(0)
    }

    if (msg.bodyImuAcc !== undefined) {
      resolved.bodyImuAcc = msg.bodyImuAcc;
    }
    else {
      resolved.bodyImuAcc = new Array(3).fill(0)
    }

    if (msg.bodyImuROT !== undefined) {
      resolved.bodyImuROT = msg.bodyImuROT;
    }
    else {
      resolved.bodyImuROT = new Array(3).fill(0)
    }

    if (msg.ftSenL !== undefined) {
      resolved.ftSenL = msg.ftSenL;
    }
    else {
      resolved.ftSenL = new Array(6).fill(0)
    }

    if (msg.ftSenR !== undefined) {
      resolved.ftSenR = msg.ftSenR;
    }
    else {
      resolved.ftSenR = new Array(6).fill(0)
    }

    if (msg.isMotionPwrOn !== undefined) {
      resolved.isMotionPwrOn = msg.isMotionPwrOn;
    }
    else {
      resolved.isMotionPwrOn = false
    }

    if (msg.isCtrlPwrOn !== undefined) {
      resolved.isCtrlPwrOn = msg.isCtrlPwrOn;
    }
    else {
      resolved.isCtrlPwrOn = false
    }

    if (msg.isPwrErr !== undefined) {
      resolved.isPwrErr = msg.isPwrErr;
    }
    else {
      resolved.isPwrErr = false
    }

    if (msg.isPwrCharging !== undefined) {
      resolved.isPwrCharging = msg.isPwrCharging;
    }
    else {
      resolved.isPwrCharging = false
    }

    if (msg.pwrCurrent !== undefined) {
      resolved.pwrCurrent = msg.pwrCurrent;
    }
    else {
      resolved.pwrCurrent = 0.0
    }

    if (msg.pwrVoltage !== undefined) {
      resolved.pwrVoltage = msg.pwrVoltage;
    }
    else {
      resolved.pwrVoltage = 0.0
    }

    if (msg.pwrSocVolume !== undefined) {
      resolved.pwrSocVolume = msg.pwrSocVolume;
    }
    else {
      resolved.pwrSocVolume = 0.0
    }

    return resolved;
    }
};

module.exports = LegCurrent;
