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

class HandMotionState {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.head_msg = null;
      this.lJPos = null;
      this.rJPos = null;
      this.lJVel = null;
      this.rJVel = null;
      this.lJCurr = null;
      this.rJCurr = null;
      this.lJErr = null;
      this.rJErr = null;
      this.lJsta = null;
      this.rJsta = null;
      this.lForceTorq = null;
      this.rForceTorq = null;
      this.lHandSta = null;
      this.rHandSta = null;
      this.lCrawSta = null;
      this.rCrawSta = null;
      this.lPumpSta = null;
      this.rPumpSta = null;
      this.lGpista = null;
      this.rGpista = null;
    }
    else {
      if (initObj.hasOwnProperty('head_msg')) {
        this.head_msg = initObj.head_msg
      }
      else {
        this.head_msg = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('lJPos')) {
        this.lJPos = initObj.lJPos
      }
      else {
        this.lJPos = new Array(7).fill(0);
      }
      if (initObj.hasOwnProperty('rJPos')) {
        this.rJPos = initObj.rJPos
      }
      else {
        this.rJPos = new Array(7).fill(0);
      }
      if (initObj.hasOwnProperty('lJVel')) {
        this.lJVel = initObj.lJVel
      }
      else {
        this.lJVel = new Array(7).fill(0);
      }
      if (initObj.hasOwnProperty('rJVel')) {
        this.rJVel = initObj.rJVel
      }
      else {
        this.rJVel = new Array(7).fill(0);
      }
      if (initObj.hasOwnProperty('lJCurr')) {
        this.lJCurr = initObj.lJCurr
      }
      else {
        this.lJCurr = new Array(7).fill(0);
      }
      if (initObj.hasOwnProperty('rJCurr')) {
        this.rJCurr = initObj.rJCurr
      }
      else {
        this.rJCurr = new Array(7).fill(0);
      }
      if (initObj.hasOwnProperty('lJErr')) {
        this.lJErr = initObj.lJErr
      }
      else {
        this.lJErr = new Array(7).fill(0);
      }
      if (initObj.hasOwnProperty('rJErr')) {
        this.rJErr = initObj.rJErr
      }
      else {
        this.rJErr = new Array(7).fill(0);
      }
      if (initObj.hasOwnProperty('lJsta')) {
        this.lJsta = initObj.lJsta
      }
      else {
        this.lJsta = new Array(7).fill(0);
      }
      if (initObj.hasOwnProperty('rJsta')) {
        this.rJsta = initObj.rJsta
      }
      else {
        this.rJsta = new Array(7).fill(0);
      }
      if (initObj.hasOwnProperty('lForceTorq')) {
        this.lForceTorq = initObj.lForceTorq
      }
      else {
        this.lForceTorq = new Array(6).fill(0);
      }
      if (initObj.hasOwnProperty('rForceTorq')) {
        this.rForceTorq = initObj.rForceTorq
      }
      else {
        this.rForceTorq = new Array(6).fill(0);
      }
      if (initObj.hasOwnProperty('lHandSta')) {
        this.lHandSta = initObj.lHandSta
      }
      else {
        this.lHandSta = 0;
      }
      if (initObj.hasOwnProperty('rHandSta')) {
        this.rHandSta = initObj.rHandSta
      }
      else {
        this.rHandSta = 0;
      }
      if (initObj.hasOwnProperty('lCrawSta')) {
        this.lCrawSta = initObj.lCrawSta
      }
      else {
        this.lCrawSta = 0;
      }
      if (initObj.hasOwnProperty('rCrawSta')) {
        this.rCrawSta = initObj.rCrawSta
      }
      else {
        this.rCrawSta = 0;
      }
      if (initObj.hasOwnProperty('lPumpSta')) {
        this.lPumpSta = initObj.lPumpSta
      }
      else {
        this.lPumpSta = 0;
      }
      if (initObj.hasOwnProperty('rPumpSta')) {
        this.rPumpSta = initObj.rPumpSta
      }
      else {
        this.rPumpSta = 0;
      }
      if (initObj.hasOwnProperty('lGpista')) {
        this.lGpista = initObj.lGpista
      }
      else {
        this.lGpista = 0;
      }
      if (initObj.hasOwnProperty('rGpista')) {
        this.rGpista = initObj.rGpista
      }
      else {
        this.rGpista = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type HandMotionState
    // Serialize message field [head_msg]
    bufferOffset = std_msgs.msg.Header.serialize(obj.head_msg, buffer, bufferOffset);
    // Check that the constant length array field [lJPos] has the right length
    if (obj.lJPos.length !== 7) {
      throw new Error('Unable to serialize array field lJPos - length must be 7')
    }
    // Serialize message field [lJPos]
    bufferOffset = _arraySerializer.float32(obj.lJPos, buffer, bufferOffset, 7);
    // Check that the constant length array field [rJPos] has the right length
    if (obj.rJPos.length !== 7) {
      throw new Error('Unable to serialize array field rJPos - length must be 7')
    }
    // Serialize message field [rJPos]
    bufferOffset = _arraySerializer.float32(obj.rJPos, buffer, bufferOffset, 7);
    // Check that the constant length array field [lJVel] has the right length
    if (obj.lJVel.length !== 7) {
      throw new Error('Unable to serialize array field lJVel - length must be 7')
    }
    // Serialize message field [lJVel]
    bufferOffset = _arraySerializer.float32(obj.lJVel, buffer, bufferOffset, 7);
    // Check that the constant length array field [rJVel] has the right length
    if (obj.rJVel.length !== 7) {
      throw new Error('Unable to serialize array field rJVel - length must be 7')
    }
    // Serialize message field [rJVel]
    bufferOffset = _arraySerializer.float32(obj.rJVel, buffer, bufferOffset, 7);
    // Check that the constant length array field [lJCurr] has the right length
    if (obj.lJCurr.length !== 7) {
      throw new Error('Unable to serialize array field lJCurr - length must be 7')
    }
    // Serialize message field [lJCurr]
    bufferOffset = _arraySerializer.float32(obj.lJCurr, buffer, bufferOffset, 7);
    // Check that the constant length array field [rJCurr] has the right length
    if (obj.rJCurr.length !== 7) {
      throw new Error('Unable to serialize array field rJCurr - length must be 7')
    }
    // Serialize message field [rJCurr]
    bufferOffset = _arraySerializer.float32(obj.rJCurr, buffer, bufferOffset, 7);
    // Check that the constant length array field [lJErr] has the right length
    if (obj.lJErr.length !== 7) {
      throw new Error('Unable to serialize array field lJErr - length must be 7')
    }
    // Serialize message field [lJErr]
    bufferOffset = _arraySerializer.uint16(obj.lJErr, buffer, bufferOffset, 7);
    // Check that the constant length array field [rJErr] has the right length
    if (obj.rJErr.length !== 7) {
      throw new Error('Unable to serialize array field rJErr - length must be 7')
    }
    // Serialize message field [rJErr]
    bufferOffset = _arraySerializer.uint16(obj.rJErr, buffer, bufferOffset, 7);
    // Check that the constant length array field [lJsta] has the right length
    if (obj.lJsta.length !== 7) {
      throw new Error('Unable to serialize array field lJsta - length must be 7')
    }
    // Serialize message field [lJsta]
    bufferOffset = _arraySerializer.uint16(obj.lJsta, buffer, bufferOffset, 7);
    // Check that the constant length array field [rJsta] has the right length
    if (obj.rJsta.length !== 7) {
      throw new Error('Unable to serialize array field rJsta - length must be 7')
    }
    // Serialize message field [rJsta]
    bufferOffset = _arraySerializer.uint16(obj.rJsta, buffer, bufferOffset, 7);
    // Check that the constant length array field [lForceTorq] has the right length
    if (obj.lForceTorq.length !== 6) {
      throw new Error('Unable to serialize array field lForceTorq - length must be 6')
    }
    // Serialize message field [lForceTorq]
    bufferOffset = _arraySerializer.float32(obj.lForceTorq, buffer, bufferOffset, 6);
    // Check that the constant length array field [rForceTorq] has the right length
    if (obj.rForceTorq.length !== 6) {
      throw new Error('Unable to serialize array field rForceTorq - length must be 6')
    }
    // Serialize message field [rForceTorq]
    bufferOffset = _arraySerializer.float32(obj.rForceTorq, buffer, bufferOffset, 6);
    // Serialize message field [lHandSta]
    bufferOffset = _serializer.uint16(obj.lHandSta, buffer, bufferOffset);
    // Serialize message field [rHandSta]
    bufferOffset = _serializer.uint16(obj.rHandSta, buffer, bufferOffset);
    // Serialize message field [lCrawSta]
    bufferOffset = _serializer.uint16(obj.lCrawSta, buffer, bufferOffset);
    // Serialize message field [rCrawSta]
    bufferOffset = _serializer.uint16(obj.rCrawSta, buffer, bufferOffset);
    // Serialize message field [lPumpSta]
    bufferOffset = _serializer.uint16(obj.lPumpSta, buffer, bufferOffset);
    // Serialize message field [rPumpSta]
    bufferOffset = _serializer.uint16(obj.rPumpSta, buffer, bufferOffset);
    // Serialize message field [lGpista]
    bufferOffset = _serializer.uint16(obj.lGpista, buffer, bufferOffset);
    // Serialize message field [rGpista]
    bufferOffset = _serializer.uint16(obj.rGpista, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type HandMotionState
    let len;
    let data = new HandMotionState(null);
    // Deserialize message field [head_msg]
    data.head_msg = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [lJPos]
    data.lJPos = _arrayDeserializer.float32(buffer, bufferOffset, 7)
    // Deserialize message field [rJPos]
    data.rJPos = _arrayDeserializer.float32(buffer, bufferOffset, 7)
    // Deserialize message field [lJVel]
    data.lJVel = _arrayDeserializer.float32(buffer, bufferOffset, 7)
    // Deserialize message field [rJVel]
    data.rJVel = _arrayDeserializer.float32(buffer, bufferOffset, 7)
    // Deserialize message field [lJCurr]
    data.lJCurr = _arrayDeserializer.float32(buffer, bufferOffset, 7)
    // Deserialize message field [rJCurr]
    data.rJCurr = _arrayDeserializer.float32(buffer, bufferOffset, 7)
    // Deserialize message field [lJErr]
    data.lJErr = _arrayDeserializer.uint16(buffer, bufferOffset, 7)
    // Deserialize message field [rJErr]
    data.rJErr = _arrayDeserializer.uint16(buffer, bufferOffset, 7)
    // Deserialize message field [lJsta]
    data.lJsta = _arrayDeserializer.uint16(buffer, bufferOffset, 7)
    // Deserialize message field [rJsta]
    data.rJsta = _arrayDeserializer.uint16(buffer, bufferOffset, 7)
    // Deserialize message field [lForceTorq]
    data.lForceTorq = _arrayDeserializer.float32(buffer, bufferOffset, 6)
    // Deserialize message field [rForceTorq]
    data.rForceTorq = _arrayDeserializer.float32(buffer, bufferOffset, 6)
    // Deserialize message field [lHandSta]
    data.lHandSta = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [rHandSta]
    data.rHandSta = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [lCrawSta]
    data.lCrawSta = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [rCrawSta]
    data.rCrawSta = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [lPumpSta]
    data.lPumpSta = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [rPumpSta]
    data.rPumpSta = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [lGpista]
    data.lGpista = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [rGpista]
    data.rGpista = _deserializer.uint16(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.head_msg);
    return length + 288;
  }

  static datatype() {
    // Returns string type for a message object
    return 'R_RH170G001/HandMotionState';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'fa8de070854800298668ab8dc193488c';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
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
    const resolved = new HandMotionState(null);
    if (msg.head_msg !== undefined) {
      resolved.head_msg = std_msgs.msg.Header.Resolve(msg.head_msg)
    }
    else {
      resolved.head_msg = new std_msgs.msg.Header()
    }

    if (msg.lJPos !== undefined) {
      resolved.lJPos = msg.lJPos;
    }
    else {
      resolved.lJPos = new Array(7).fill(0)
    }

    if (msg.rJPos !== undefined) {
      resolved.rJPos = msg.rJPos;
    }
    else {
      resolved.rJPos = new Array(7).fill(0)
    }

    if (msg.lJVel !== undefined) {
      resolved.lJVel = msg.lJVel;
    }
    else {
      resolved.lJVel = new Array(7).fill(0)
    }

    if (msg.rJVel !== undefined) {
      resolved.rJVel = msg.rJVel;
    }
    else {
      resolved.rJVel = new Array(7).fill(0)
    }

    if (msg.lJCurr !== undefined) {
      resolved.lJCurr = msg.lJCurr;
    }
    else {
      resolved.lJCurr = new Array(7).fill(0)
    }

    if (msg.rJCurr !== undefined) {
      resolved.rJCurr = msg.rJCurr;
    }
    else {
      resolved.rJCurr = new Array(7).fill(0)
    }

    if (msg.lJErr !== undefined) {
      resolved.lJErr = msg.lJErr;
    }
    else {
      resolved.lJErr = new Array(7).fill(0)
    }

    if (msg.rJErr !== undefined) {
      resolved.rJErr = msg.rJErr;
    }
    else {
      resolved.rJErr = new Array(7).fill(0)
    }

    if (msg.lJsta !== undefined) {
      resolved.lJsta = msg.lJsta;
    }
    else {
      resolved.lJsta = new Array(7).fill(0)
    }

    if (msg.rJsta !== undefined) {
      resolved.rJsta = msg.rJsta;
    }
    else {
      resolved.rJsta = new Array(7).fill(0)
    }

    if (msg.lForceTorq !== undefined) {
      resolved.lForceTorq = msg.lForceTorq;
    }
    else {
      resolved.lForceTorq = new Array(6).fill(0)
    }

    if (msg.rForceTorq !== undefined) {
      resolved.rForceTorq = msg.rForceTorq;
    }
    else {
      resolved.rForceTorq = new Array(6).fill(0)
    }

    if (msg.lHandSta !== undefined) {
      resolved.lHandSta = msg.lHandSta;
    }
    else {
      resolved.lHandSta = 0
    }

    if (msg.rHandSta !== undefined) {
      resolved.rHandSta = msg.rHandSta;
    }
    else {
      resolved.rHandSta = 0
    }

    if (msg.lCrawSta !== undefined) {
      resolved.lCrawSta = msg.lCrawSta;
    }
    else {
      resolved.lCrawSta = 0
    }

    if (msg.rCrawSta !== undefined) {
      resolved.rCrawSta = msg.rCrawSta;
    }
    else {
      resolved.rCrawSta = 0
    }

    if (msg.lPumpSta !== undefined) {
      resolved.lPumpSta = msg.lPumpSta;
    }
    else {
      resolved.lPumpSta = 0
    }

    if (msg.rPumpSta !== undefined) {
      resolved.rPumpSta = msg.rPumpSta;
    }
    else {
      resolved.rPumpSta = 0
    }

    if (msg.lGpista !== undefined) {
      resolved.lGpista = msg.lGpista;
    }
    else {
      resolved.lGpista = 0
    }

    if (msg.rGpista !== undefined) {
      resolved.rGpista = msg.rGpista;
    }
    else {
      resolved.rGpista = 0
    }

    return resolved;
    }
};

module.exports = HandMotionState;
