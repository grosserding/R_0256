// Auto-generated. Do not edit!

// (in-package R_RH170G001.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class BMSLeadAcidOutputReg {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.curPctofBattary = null;
      this.totalVol = null;
      this.curBattary = null;
      this.current = null;
      this.leftTime = null;
    }
    else {
      if (initObj.hasOwnProperty('curPctofBattary')) {
        this.curPctofBattary = initObj.curPctofBattary
      }
      else {
        this.curPctofBattary = 0;
      }
      if (initObj.hasOwnProperty('totalVol')) {
        this.totalVol = initObj.totalVol
      }
      else {
        this.totalVol = 0.0;
      }
      if (initObj.hasOwnProperty('curBattary')) {
        this.curBattary = initObj.curBattary
      }
      else {
        this.curBattary = 0.0;
      }
      if (initObj.hasOwnProperty('current')) {
        this.current = initObj.current
      }
      else {
        this.current = 0.0;
      }
      if (initObj.hasOwnProperty('leftTime')) {
        this.leftTime = initObj.leftTime
      }
      else {
        this.leftTime = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type BMSLeadAcidOutputReg
    // Serialize message field [curPctofBattary]
    bufferOffset = _serializer.uint8(obj.curPctofBattary, buffer, bufferOffset);
    // Serialize message field [totalVol]
    bufferOffset = _serializer.float32(obj.totalVol, buffer, bufferOffset);
    // Serialize message field [curBattary]
    bufferOffset = _serializer.float32(obj.curBattary, buffer, bufferOffset);
    // Serialize message field [current]
    bufferOffset = _serializer.float32(obj.current, buffer, bufferOffset);
    // Serialize message field [leftTime]
    bufferOffset = _serializer.uint32(obj.leftTime, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type BMSLeadAcidOutputReg
    let len;
    let data = new BMSLeadAcidOutputReg(null);
    // Deserialize message field [curPctofBattary]
    data.curPctofBattary = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [totalVol]
    data.totalVol = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [curBattary]
    data.curBattary = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [current]
    data.current = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [leftTime]
    data.leftTime = _deserializer.uint32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 17;
  }

  static datatype() {
    // Returns string type for a message object
    return 'R_RH170G001/BMSLeadAcidOutputReg';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '73936df94ef6e1d7dbba2306a6421b71';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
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
    const resolved = new BMSLeadAcidOutputReg(null);
    if (msg.curPctofBattary !== undefined) {
      resolved.curPctofBattary = msg.curPctofBattary;
    }
    else {
      resolved.curPctofBattary = 0
    }

    if (msg.totalVol !== undefined) {
      resolved.totalVol = msg.totalVol;
    }
    else {
      resolved.totalVol = 0.0
    }

    if (msg.curBattary !== undefined) {
      resolved.curBattary = msg.curBattary;
    }
    else {
      resolved.curBattary = 0.0
    }

    if (msg.current !== undefined) {
      resolved.current = msg.current;
    }
    else {
      resolved.current = 0.0
    }

    if (msg.leftTime !== undefined) {
      resolved.leftTime = msg.leftTime;
    }
    else {
      resolved.leftTime = 0
    }

    return resolved;
    }
};

module.exports = BMSLeadAcidOutputReg;
