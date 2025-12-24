// Auto-generated. Do not edit!

// (in-package R_RH170G001.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let BMSOutputReg = require('./BMSOutputReg.js');
let BMSLeadAcidOutputReg = require('./BMSLeadAcidOutputReg.js');
let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class ChasisWheelState {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.head_msg = null;
      this.bms = null;
      this.bmsLeadAcid = null;
      this.quickStop = null;
      this.collisionF = null;
      this.collisionB = null;
      this.speed = null;
      this.angularSpeed = null;
      this.pos = null;
      this.motorPos = null;
      this.motorStaSpeed = null;
    }
    else {
      if (initObj.hasOwnProperty('head_msg')) {
        this.head_msg = initObj.head_msg
      }
      else {
        this.head_msg = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('bms')) {
        this.bms = initObj.bms
      }
      else {
        this.bms = new BMSOutputReg();
      }
      if (initObj.hasOwnProperty('bmsLeadAcid')) {
        this.bmsLeadAcid = initObj.bmsLeadAcid
      }
      else {
        this.bmsLeadAcid = new BMSLeadAcidOutputReg();
      }
      if (initObj.hasOwnProperty('quickStop')) {
        this.quickStop = initObj.quickStop
      }
      else {
        this.quickStop = false;
      }
      if (initObj.hasOwnProperty('collisionF')) {
        this.collisionF = initObj.collisionF
      }
      else {
        this.collisionF = false;
      }
      if (initObj.hasOwnProperty('collisionB')) {
        this.collisionB = initObj.collisionB
      }
      else {
        this.collisionB = false;
      }
      if (initObj.hasOwnProperty('speed')) {
        this.speed = initObj.speed
      }
      else {
        this.speed = 0.0;
      }
      if (initObj.hasOwnProperty('angularSpeed')) {
        this.angularSpeed = initObj.angularSpeed
      }
      else {
        this.angularSpeed = 0.0;
      }
      if (initObj.hasOwnProperty('pos')) {
        this.pos = initObj.pos
      }
      else {
        this.pos = 0.0;
      }
      if (initObj.hasOwnProperty('motorPos')) {
        this.motorPos = initObj.motorPos
      }
      else {
        this.motorPos = new Array(2).fill(0);
      }
      if (initObj.hasOwnProperty('motorStaSpeed')) {
        this.motorStaSpeed = initObj.motorStaSpeed
      }
      else {
        this.motorStaSpeed = new Array(2).fill(0);
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type ChasisWheelState
    // Serialize message field [head_msg]
    bufferOffset = std_msgs.msg.Header.serialize(obj.head_msg, buffer, bufferOffset);
    // Serialize message field [bms]
    bufferOffset = BMSOutputReg.serialize(obj.bms, buffer, bufferOffset);
    // Serialize message field [bmsLeadAcid]
    bufferOffset = BMSLeadAcidOutputReg.serialize(obj.bmsLeadAcid, buffer, bufferOffset);
    // Serialize message field [quickStop]
    bufferOffset = _serializer.bool(obj.quickStop, buffer, bufferOffset);
    // Serialize message field [collisionF]
    bufferOffset = _serializer.bool(obj.collisionF, buffer, bufferOffset);
    // Serialize message field [collisionB]
    bufferOffset = _serializer.bool(obj.collisionB, buffer, bufferOffset);
    // Serialize message field [speed]
    bufferOffset = _serializer.float32(obj.speed, buffer, bufferOffset);
    // Serialize message field [angularSpeed]
    bufferOffset = _serializer.float32(obj.angularSpeed, buffer, bufferOffset);
    // Serialize message field [pos]
    bufferOffset = _serializer.float32(obj.pos, buffer, bufferOffset);
    // Check that the constant length array field [motorPos] has the right length
    if (obj.motorPos.length !== 2) {
      throw new Error('Unable to serialize array field motorPos - length must be 2')
    }
    // Serialize message field [motorPos]
    bufferOffset = _arraySerializer.float32(obj.motorPos, buffer, bufferOffset, 2);
    // Check that the constant length array field [motorStaSpeed] has the right length
    if (obj.motorStaSpeed.length !== 2) {
      throw new Error('Unable to serialize array field motorStaSpeed - length must be 2')
    }
    // Serialize message field [motorStaSpeed]
    bufferOffset = _arraySerializer.float32(obj.motorStaSpeed, buffer, bufferOffset, 2);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type ChasisWheelState
    let len;
    let data = new ChasisWheelState(null);
    // Deserialize message field [head_msg]
    data.head_msg = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [bms]
    data.bms = BMSOutputReg.deserialize(buffer, bufferOffset);
    // Deserialize message field [bmsLeadAcid]
    data.bmsLeadAcid = BMSLeadAcidOutputReg.deserialize(buffer, bufferOffset);
    // Deserialize message field [quickStop]
    data.quickStop = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [collisionF]
    data.collisionF = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [collisionB]
    data.collisionB = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [speed]
    data.speed = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [angularSpeed]
    data.angularSpeed = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [pos]
    data.pos = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [motorPos]
    data.motorPos = _arrayDeserializer.float32(buffer, bufferOffset, 2)
    // Deserialize message field [motorStaSpeed]
    data.motorStaSpeed = _arrayDeserializer.float32(buffer, bufferOffset, 2)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.head_msg);
    return length + 69;
  }

  static datatype() {
    // Returns string type for a message object
    return 'R_RH170G001/ChasisWheelState';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '2cb02106efef344ae3c1a83aa42afc70';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    Header head_msg
    BMSOutputReg bms
    BMSLeadAcidOutputReg bmsLeadAcid
    bool quickStop
    bool collisionF
    bool collisionB
    float32 speed
    float32 angularSpeed
    float32 pos
    float32[2] motorPos
    float32[2] motorStaSpeed
    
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
    MSG: R_RH170G001/BMSOutputReg
    uint32 batChargeStus
    int16 current
    uint16 maxVol #mV
    uint16 minVol
    uint16 totalVol
    int8 maxTemp
    int8 minTemp
    uint16 cycles
    uint16 curBattery
    uint16 totalBattery
    uint8 reserved
    
    ================================================================================
    MSG: R_RH170G001/BMSLeadAcidOutputReg
    uint8 curPctofBattary
    float32 totalVol
    float32 curBattary
    float32 current
    uint32 leftTime
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new ChasisWheelState(null);
    if (msg.head_msg !== undefined) {
      resolved.head_msg = std_msgs.msg.Header.Resolve(msg.head_msg)
    }
    else {
      resolved.head_msg = new std_msgs.msg.Header()
    }

    if (msg.bms !== undefined) {
      resolved.bms = BMSOutputReg.Resolve(msg.bms)
    }
    else {
      resolved.bms = new BMSOutputReg()
    }

    if (msg.bmsLeadAcid !== undefined) {
      resolved.bmsLeadAcid = BMSLeadAcidOutputReg.Resolve(msg.bmsLeadAcid)
    }
    else {
      resolved.bmsLeadAcid = new BMSLeadAcidOutputReg()
    }

    if (msg.quickStop !== undefined) {
      resolved.quickStop = msg.quickStop;
    }
    else {
      resolved.quickStop = false
    }

    if (msg.collisionF !== undefined) {
      resolved.collisionF = msg.collisionF;
    }
    else {
      resolved.collisionF = false
    }

    if (msg.collisionB !== undefined) {
      resolved.collisionB = msg.collisionB;
    }
    else {
      resolved.collisionB = false
    }

    if (msg.speed !== undefined) {
      resolved.speed = msg.speed;
    }
    else {
      resolved.speed = 0.0
    }

    if (msg.angularSpeed !== undefined) {
      resolved.angularSpeed = msg.angularSpeed;
    }
    else {
      resolved.angularSpeed = 0.0
    }

    if (msg.pos !== undefined) {
      resolved.pos = msg.pos;
    }
    else {
      resolved.pos = 0.0
    }

    if (msg.motorPos !== undefined) {
      resolved.motorPos = msg.motorPos;
    }
    else {
      resolved.motorPos = new Array(2).fill(0)
    }

    if (msg.motorStaSpeed !== undefined) {
      resolved.motorStaSpeed = msg.motorStaSpeed;
    }
    else {
      resolved.motorStaSpeed = new Array(2).fill(0)
    }

    return resolved;
    }
};

module.exports = ChasisWheelState;
