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

class MotorDriverInputReg {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.refpos = null;
      this.refvel = null;
      this.refcurr = null;
      this.mode = null;
      this.profAcc = null;
      this.profVel = null;
    }
    else {
      if (initObj.hasOwnProperty('refpos')) {
        this.refpos = initObj.refpos
      }
      else {
        this.refpos = 0;
      }
      if (initObj.hasOwnProperty('refvel')) {
        this.refvel = initObj.refvel
      }
      else {
        this.refvel = 0;
      }
      if (initObj.hasOwnProperty('refcurr')) {
        this.refcurr = initObj.refcurr
      }
      else {
        this.refcurr = 0;
      }
      if (initObj.hasOwnProperty('mode')) {
        this.mode = initObj.mode
      }
      else {
        this.mode = 0;
      }
      if (initObj.hasOwnProperty('profAcc')) {
        this.profAcc = initObj.profAcc
      }
      else {
        this.profAcc = 0;
      }
      if (initObj.hasOwnProperty('profVel')) {
        this.profVel = initObj.profVel
      }
      else {
        this.profVel = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type MotorDriverInputReg
    // Serialize message field [refpos]
    bufferOffset = _serializer.int32(obj.refpos, buffer, bufferOffset);
    // Serialize message field [refvel]
    bufferOffset = _serializer.int32(obj.refvel, buffer, bufferOffset);
    // Serialize message field [refcurr]
    bufferOffset = _serializer.int16(obj.refcurr, buffer, bufferOffset);
    // Serialize message field [mode]
    bufferOffset = _serializer.uint8(obj.mode, buffer, bufferOffset);
    // Serialize message field [profAcc]
    bufferOffset = _serializer.uint32(obj.profAcc, buffer, bufferOffset);
    // Serialize message field [profVel]
    bufferOffset = _serializer.uint32(obj.profVel, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type MotorDriverInputReg
    let len;
    let data = new MotorDriverInputReg(null);
    // Deserialize message field [refpos]
    data.refpos = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [refvel]
    data.refvel = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [refcurr]
    data.refcurr = _deserializer.int16(buffer, bufferOffset);
    // Deserialize message field [mode]
    data.mode = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [profAcc]
    data.profAcc = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [profVel]
    data.profVel = _deserializer.uint32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 19;
  }

  static datatype() {
    // Returns string type for a message object
    return 'R_RH170G001/MotorDriverInputReg';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'b485da3eff5aa46f5508fa9352b0fad9';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    int32 refpos
    int32 refvel
    int16 refcurr
    uint8 mode
    uint32 profAcc
    uint32 profVel
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new MotorDriverInputReg(null);
    if (msg.refpos !== undefined) {
      resolved.refpos = msg.refpos;
    }
    else {
      resolved.refpos = 0
    }

    if (msg.refvel !== undefined) {
      resolved.refvel = msg.refvel;
    }
    else {
      resolved.refvel = 0
    }

    if (msg.refcurr !== undefined) {
      resolved.refcurr = msg.refcurr;
    }
    else {
      resolved.refcurr = 0
    }

    if (msg.mode !== undefined) {
      resolved.mode = msg.mode;
    }
    else {
      resolved.mode = 0
    }

    if (msg.profAcc !== undefined) {
      resolved.profAcc = msg.profAcc;
    }
    else {
      resolved.profAcc = 0
    }

    if (msg.profVel !== undefined) {
      resolved.profVel = msg.profVel;
    }
    else {
      resolved.profVel = 0
    }

    return resolved;
    }
};

module.exports = MotorDriverInputReg;
