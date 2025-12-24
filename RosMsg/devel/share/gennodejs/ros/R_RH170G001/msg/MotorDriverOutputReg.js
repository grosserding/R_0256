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

class MotorDriverOutputReg {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.pos = null;
      this.vel = null;
      this.curr = null;
      this.err = null;
      this.sta = null;
      this.gpio = null;
    }
    else {
      if (initObj.hasOwnProperty('pos')) {
        this.pos = initObj.pos
      }
      else {
        this.pos = 0;
      }
      if (initObj.hasOwnProperty('vel')) {
        this.vel = initObj.vel
      }
      else {
        this.vel = 0;
      }
      if (initObj.hasOwnProperty('curr')) {
        this.curr = initObj.curr
      }
      else {
        this.curr = 0;
      }
      if (initObj.hasOwnProperty('err')) {
        this.err = initObj.err
      }
      else {
        this.err = 0;
      }
      if (initObj.hasOwnProperty('sta')) {
        this.sta = initObj.sta
      }
      else {
        this.sta = 0;
      }
      if (initObj.hasOwnProperty('gpio')) {
        this.gpio = initObj.gpio
      }
      else {
        this.gpio = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type MotorDriverOutputReg
    // Serialize message field [pos]
    bufferOffset = _serializer.int32(obj.pos, buffer, bufferOffset);
    // Serialize message field [vel]
    bufferOffset = _serializer.int32(obj.vel, buffer, bufferOffset);
    // Serialize message field [curr]
    bufferOffset = _serializer.int16(obj.curr, buffer, bufferOffset);
    // Serialize message field [err]
    bufferOffset = _serializer.uint16(obj.err, buffer, bufferOffset);
    // Serialize message field [sta]
    bufferOffset = _serializer.uint16(obj.sta, buffer, bufferOffset);
    // Serialize message field [gpio]
    bufferOffset = _serializer.uint16(obj.gpio, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type MotorDriverOutputReg
    let len;
    let data = new MotorDriverOutputReg(null);
    // Deserialize message field [pos]
    data.pos = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [vel]
    data.vel = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [curr]
    data.curr = _deserializer.int16(buffer, bufferOffset);
    // Deserialize message field [err]
    data.err = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [sta]
    data.sta = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [gpio]
    data.gpio = _deserializer.uint16(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 16;
  }

  static datatype() {
    // Returns string type for a message object
    return 'R_RH170G001/MotorDriverOutputReg';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '708adcb04ab4e479573d8dd09fc41f2c';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    int32 pos
    int32 vel
    int16 curr
    uint16 err
    uint16 sta
    uint16 gpio
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new MotorDriverOutputReg(null);
    if (msg.pos !== undefined) {
      resolved.pos = msg.pos;
    }
    else {
      resolved.pos = 0
    }

    if (msg.vel !== undefined) {
      resolved.vel = msg.vel;
    }
    else {
      resolved.vel = 0
    }

    if (msg.curr !== undefined) {
      resolved.curr = msg.curr;
    }
    else {
      resolved.curr = 0
    }

    if (msg.err !== undefined) {
      resolved.err = msg.err;
    }
    else {
      resolved.err = 0
    }

    if (msg.sta !== undefined) {
      resolved.sta = msg.sta;
    }
    else {
      resolved.sta = 0
    }

    if (msg.gpio !== undefined) {
      resolved.gpio = msg.gpio;
    }
    else {
      resolved.gpio = 0
    }

    return resolved;
    }
};

module.exports = MotorDriverOutputReg;
