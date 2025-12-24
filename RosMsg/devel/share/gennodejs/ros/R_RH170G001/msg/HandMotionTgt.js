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

class HandMotionTgt {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.head_msg = null;
      this.lJPosRef = null;
      this.rJPosRef = null;
      this.lJcmd = null;
      this.rJcmd = null;
      this.lHandCmd = null;
      this.rHandCmd = null;
      this.lCrawCmd = null;
      this.rCrawCmd = null;
      this.lPumpCmd = null;
      this.rPumpCmd = null;
      this.lGpout = null;
      this.rGpout = null;
    }
    else {
      if (initObj.hasOwnProperty('head_msg')) {
        this.head_msg = initObj.head_msg
      }
      else {
        this.head_msg = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('lJPosRef')) {
        this.lJPosRef = initObj.lJPosRef
      }
      else {
        this.lJPosRef = new Array(7).fill(0);
      }
      if (initObj.hasOwnProperty('rJPosRef')) {
        this.rJPosRef = initObj.rJPosRef
      }
      else {
        this.rJPosRef = new Array(7).fill(0);
      }
      if (initObj.hasOwnProperty('lJcmd')) {
        this.lJcmd = initObj.lJcmd
      }
      else {
        this.lJcmd = new Array(7).fill(0);
      }
      if (initObj.hasOwnProperty('rJcmd')) {
        this.rJcmd = initObj.rJcmd
      }
      else {
        this.rJcmd = new Array(7).fill(0);
      }
      if (initObj.hasOwnProperty('lHandCmd')) {
        this.lHandCmd = initObj.lHandCmd
      }
      else {
        this.lHandCmd = 0;
      }
      if (initObj.hasOwnProperty('rHandCmd')) {
        this.rHandCmd = initObj.rHandCmd
      }
      else {
        this.rHandCmd = 0;
      }
      if (initObj.hasOwnProperty('lCrawCmd')) {
        this.lCrawCmd = initObj.lCrawCmd
      }
      else {
        this.lCrawCmd = 0;
      }
      if (initObj.hasOwnProperty('rCrawCmd')) {
        this.rCrawCmd = initObj.rCrawCmd
      }
      else {
        this.rCrawCmd = 0;
      }
      if (initObj.hasOwnProperty('lPumpCmd')) {
        this.lPumpCmd = initObj.lPumpCmd
      }
      else {
        this.lPumpCmd = 0;
      }
      if (initObj.hasOwnProperty('rPumpCmd')) {
        this.rPumpCmd = initObj.rPumpCmd
      }
      else {
        this.rPumpCmd = 0;
      }
      if (initObj.hasOwnProperty('lGpout')) {
        this.lGpout = initObj.lGpout
      }
      else {
        this.lGpout = 0;
      }
      if (initObj.hasOwnProperty('rGpout')) {
        this.rGpout = initObj.rGpout
      }
      else {
        this.rGpout = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type HandMotionTgt
    // Serialize message field [head_msg]
    bufferOffset = std_msgs.msg.Header.serialize(obj.head_msg, buffer, bufferOffset);
    // Check that the constant length array field [lJPosRef] has the right length
    if (obj.lJPosRef.length !== 7) {
      throw new Error('Unable to serialize array field lJPosRef - length must be 7')
    }
    // Serialize message field [lJPosRef]
    bufferOffset = _arraySerializer.float32(obj.lJPosRef, buffer, bufferOffset, 7);
    // Check that the constant length array field [rJPosRef] has the right length
    if (obj.rJPosRef.length !== 7) {
      throw new Error('Unable to serialize array field rJPosRef - length must be 7')
    }
    // Serialize message field [rJPosRef]
    bufferOffset = _arraySerializer.float32(obj.rJPosRef, buffer, bufferOffset, 7);
    // Check that the constant length array field [lJcmd] has the right length
    if (obj.lJcmd.length !== 7) {
      throw new Error('Unable to serialize array field lJcmd - length must be 7')
    }
    // Serialize message field [lJcmd]
    bufferOffset = _arraySerializer.uint16(obj.lJcmd, buffer, bufferOffset, 7);
    // Check that the constant length array field [rJcmd] has the right length
    if (obj.rJcmd.length !== 7) {
      throw new Error('Unable to serialize array field rJcmd - length must be 7')
    }
    // Serialize message field [rJcmd]
    bufferOffset = _arraySerializer.uint16(obj.rJcmd, buffer, bufferOffset, 7);
    // Serialize message field [lHandCmd]
    bufferOffset = _serializer.uint16(obj.lHandCmd, buffer, bufferOffset);
    // Serialize message field [rHandCmd]
    bufferOffset = _serializer.uint16(obj.rHandCmd, buffer, bufferOffset);
    // Serialize message field [lCrawCmd]
    bufferOffset = _serializer.uint16(obj.lCrawCmd, buffer, bufferOffset);
    // Serialize message field [rCrawCmd]
    bufferOffset = _serializer.uint16(obj.rCrawCmd, buffer, bufferOffset);
    // Serialize message field [lPumpCmd]
    bufferOffset = _serializer.uint16(obj.lPumpCmd, buffer, bufferOffset);
    // Serialize message field [rPumpCmd]
    bufferOffset = _serializer.uint16(obj.rPumpCmd, buffer, bufferOffset);
    // Serialize message field [lGpout]
    bufferOffset = _serializer.uint16(obj.lGpout, buffer, bufferOffset);
    // Serialize message field [rGpout]
    bufferOffset = _serializer.uint16(obj.rGpout, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type HandMotionTgt
    let len;
    let data = new HandMotionTgt(null);
    // Deserialize message field [head_msg]
    data.head_msg = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [lJPosRef]
    data.lJPosRef = _arrayDeserializer.float32(buffer, bufferOffset, 7)
    // Deserialize message field [rJPosRef]
    data.rJPosRef = _arrayDeserializer.float32(buffer, bufferOffset, 7)
    // Deserialize message field [lJcmd]
    data.lJcmd = _arrayDeserializer.uint16(buffer, bufferOffset, 7)
    // Deserialize message field [rJcmd]
    data.rJcmd = _arrayDeserializer.uint16(buffer, bufferOffset, 7)
    // Deserialize message field [lHandCmd]
    data.lHandCmd = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [rHandCmd]
    data.rHandCmd = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [lCrawCmd]
    data.lCrawCmd = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [rCrawCmd]
    data.rCrawCmd = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [lPumpCmd]
    data.lPumpCmd = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [rPumpCmd]
    data.rPumpCmd = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [lGpout]
    data.lGpout = _deserializer.uint16(buffer, bufferOffset);
    // Deserialize message field [rGpout]
    data.rGpout = _deserializer.uint16(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.head_msg);
    return length + 100;
  }

  static datatype() {
    // Returns string type for a message object
    return 'R_RH170G001/HandMotionTgt';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '5657f356761f078dbba057d16443f8a8';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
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
    const resolved = new HandMotionTgt(null);
    if (msg.head_msg !== undefined) {
      resolved.head_msg = std_msgs.msg.Header.Resolve(msg.head_msg)
    }
    else {
      resolved.head_msg = new std_msgs.msg.Header()
    }

    if (msg.lJPosRef !== undefined) {
      resolved.lJPosRef = msg.lJPosRef;
    }
    else {
      resolved.lJPosRef = new Array(7).fill(0)
    }

    if (msg.rJPosRef !== undefined) {
      resolved.rJPosRef = msg.rJPosRef;
    }
    else {
      resolved.rJPosRef = new Array(7).fill(0)
    }

    if (msg.lJcmd !== undefined) {
      resolved.lJcmd = msg.lJcmd;
    }
    else {
      resolved.lJcmd = new Array(7).fill(0)
    }

    if (msg.rJcmd !== undefined) {
      resolved.rJcmd = msg.rJcmd;
    }
    else {
      resolved.rJcmd = new Array(7).fill(0)
    }

    if (msg.lHandCmd !== undefined) {
      resolved.lHandCmd = msg.lHandCmd;
    }
    else {
      resolved.lHandCmd = 0
    }

    if (msg.rHandCmd !== undefined) {
      resolved.rHandCmd = msg.rHandCmd;
    }
    else {
      resolved.rHandCmd = 0
    }

    if (msg.lCrawCmd !== undefined) {
      resolved.lCrawCmd = msg.lCrawCmd;
    }
    else {
      resolved.lCrawCmd = 0
    }

    if (msg.rCrawCmd !== undefined) {
      resolved.rCrawCmd = msg.rCrawCmd;
    }
    else {
      resolved.rCrawCmd = 0
    }

    if (msg.lPumpCmd !== undefined) {
      resolved.lPumpCmd = msg.lPumpCmd;
    }
    else {
      resolved.lPumpCmd = 0
    }

    if (msg.rPumpCmd !== undefined) {
      resolved.rPumpCmd = msg.rPumpCmd;
    }
    else {
      resolved.rPumpCmd = 0
    }

    if (msg.lGpout !== undefined) {
      resolved.lGpout = msg.lGpout;
    }
    else {
      resolved.lGpout = 0
    }

    if (msg.rGpout !== undefined) {
      resolved.rGpout = msg.rGpout;
    }
    else {
      resolved.rGpout = 0
    }

    return resolved;
    }
};

module.exports = HandMotionTgt;
