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

class BMSOutputReg {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.batChargeStus = null;
      this.current = null;
      this.maxVol = null;
      this.minVol = null;
      this.totalVol = null;
      this.maxTemp = null;
      this.minTemp = null;
      this.cycles = null;
      this.curBattery = null;
      this.totalBattery = null;
      this.reserved = null;
    }
    else {
      if (initObj.hasOwnProperty('batChargeStus')) {
        this.batChargeStus = initObj.batChargeStus
      }
      else {
        this.batChargeStus = 0;
      }
      if (initObj.hasOwnProperty('current')) {
        this.current = initObj.current
      }
      else {
        this.current = 0;
      }
      if (initObj.hasOwnProperty('maxVol')) {
        this.maxVol = initObj.maxVol
      }
      else {
        this.maxVol = 0;
      }
      if (initObj.hasOwnProperty('minVol')) {
        this.minVol = initObj.minVol
      }
      else {
        this.minVol = 0;
      }
      if (initObj.hasOwnProperty('totalVol')) {
        this.totalVol = initObj.totalVol
      }
      else {
        this.totalVol = 0;
      }
      if (initObj.hasOwnProperty('maxTemp')) {
        this.maxTemp = initObj.maxTemp
      }
      else {
        this.maxTemp = 0;
      }
      if (initObj.hasOwnProperty('minTemp')) {
        this.minTemp = initObj.minTemp
      }
      else {
        this.minTemp = 0;
      }
      if (initObj.hasOwnProperty('cycles')) {
        this.cycles = initObj.cycles
      }
      else {
        this.cycles = 0;
      }
      if (initObj.hasOwnProperty('curBattery')) {
        this.curBattery = initObj.curBattery
      }
      else {
        this.curBattery = 0;
      }
      if (initObj.hasOwnProperty('totalBattery')) {
        this.totalBattery = initObj.totalBattery
      }
      else {
        this.totalBattery = 0;
      }
      if (initObj.hasOwnProperty('reserved')) {
        this.reserved = initObj.reserved
      }
      else {
        this.reserved = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type BMSOutputReg
    // Serialize message field [batChargeStus]
    bufferOffset = _serializer.uint32(obj.batChargeStus, buffer, bufferOffset);
    // Serialize message field [current]
    bufferOffset = _serializer.int16(obj.current, buffer, bufferOffset);
    // Serialize message field [maxVol]
    bufferOffset = _serializer.uint16(obj.maxVol, buffer, bufferOffset);
    // Serialize message field [minVol]
    bufferOffset = _serializer.uint16(obj.minVol, buffer, bufferOffset);
    // Serialize message field [totalVol]
    bufferOffset = _serializer.uint16(obj.totalVol, buffer, bufferOffset);
    // Serialize message field [maxTemp]
    bufferOffset = _serializer.int8(obj.maxTemp, buffer, bufferOffset);
    // Serialize message field [minTemp]
    bufferOffset = _serializer.int8(obj.minTemp, buffer, bufferOffset);
    // Serialize message field [cycles]
    bufferOffset = _serializer.uint16(obj.cycles, buffer, bufferOffset);
    // Serialize message field [curBattery]
    bufferOffset = _serializer.uint16(obj.curBattery, buffer, bufferOffset);
    // Serialize message field [totalBattery]
    bufferOffset = _serializer.uint16(obj.totalBattery, buffer, bufferOffset);
    // Serialize message field [reserved]
    bufferOffset = _serializer.uint8(obj.reserved, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type BMSOutputReg
    let len;
    let data = new BMSOutputReg(null);
    // Deserialize message field [batChargeStus]
    data.batChargeStus = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [current]
    data.current = _deserializer.int16(buffer, bufferOffset);
    // Deserialize message field [maxVol]
    data.maxVol = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [minVol]
    data.minVol = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [totalVol]
    data.totalVol = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [maxTemp]
    data.maxTemp = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [minTemp]
    data.minTemp = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [cycles]
    data.cycles = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [curBattery]
    data.curBattery = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [totalBattery]
    data.totalBattery = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [reserved]
    data.reserved = _deserializer.uint8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 21;
  }

  static datatype() {
    // Returns string type for a message object
    return 'R_RH170G001/BMSOutputReg';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '9a08eb1a67c19540e89288658a487d87';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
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
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new BMSOutputReg(null);
    if (msg.batChargeStus !== undefined) {
      resolved.batChargeStus = msg.batChargeStus;
    }
    else {
      resolved.batChargeStus = 0
    }

    if (msg.current !== undefined) {
      resolved.current = msg.current;
    }
    else {
      resolved.current = 0
    }

    if (msg.maxVol !== undefined) {
      resolved.maxVol = msg.maxVol;
    }
    else {
      resolved.maxVol = 0
    }

    if (msg.minVol !== undefined) {
      resolved.minVol = msg.minVol;
    }
    else {
      resolved.minVol = 0
    }

    if (msg.totalVol !== undefined) {
      resolved.totalVol = msg.totalVol;
    }
    else {
      resolved.totalVol = 0
    }

    if (msg.maxTemp !== undefined) {
      resolved.maxTemp = msg.maxTemp;
    }
    else {
      resolved.maxTemp = 0
    }

    if (msg.minTemp !== undefined) {
      resolved.minTemp = msg.minTemp;
    }
    else {
      resolved.minTemp = 0
    }

    if (msg.cycles !== undefined) {
      resolved.cycles = msg.cycles;
    }
    else {
      resolved.cycles = 0
    }

    if (msg.curBattery !== undefined) {
      resolved.curBattery = msg.curBattery;
    }
    else {
      resolved.curBattery = 0
    }

    if (msg.totalBattery !== undefined) {
      resolved.totalBattery = msg.totalBattery;
    }
    else {
      resolved.totalBattery = 0
    }

    if (msg.reserved !== undefined) {
      resolved.reserved = msg.reserved;
    }
    else {
      resolved.reserved = 0
    }

    return resolved;
    }
};

module.exports = BMSOutputReg;
