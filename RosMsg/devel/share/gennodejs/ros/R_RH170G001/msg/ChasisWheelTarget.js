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

class ChasisWheelTarget {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.head_msg = null;
      this.lambRgbw = null;
      this.resetErr = null;
      this.rgbwCmdFlg = null;
      this.contactor = null;
      this.speed = null;
      this.angularSpeed = null;
      this.alarmCmdFlag = null;
    }
    else {
      if (initObj.hasOwnProperty('head_msg')) {
        this.head_msg = initObj.head_msg
      }
      else {
        this.head_msg = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('lambRgbw')) {
        this.lambRgbw = initObj.lambRgbw
      }
      else {
        this.lambRgbw = new Array(4).fill(0);
      }
      if (initObj.hasOwnProperty('resetErr')) {
        this.resetErr = initObj.resetErr
      }
      else {
        this.resetErr = false;
      }
      if (initObj.hasOwnProperty('rgbwCmdFlg')) {
        this.rgbwCmdFlg = initObj.rgbwCmdFlg
      }
      else {
        this.rgbwCmdFlg = false;
      }
      if (initObj.hasOwnProperty('contactor')) {
        this.contactor = initObj.contactor
      }
      else {
        this.contactor = false;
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
      if (initObj.hasOwnProperty('alarmCmdFlag')) {
        this.alarmCmdFlag = initObj.alarmCmdFlag
      }
      else {
        this.alarmCmdFlag = false;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type ChasisWheelTarget
    // Serialize message field [head_msg]
    bufferOffset = std_msgs.msg.Header.serialize(obj.head_msg, buffer, bufferOffset);
    // Check that the constant length array field [lambRgbw] has the right length
    if (obj.lambRgbw.length !== 4) {
      throw new Error('Unable to serialize array field lambRgbw - length must be 4')
    }
    // Serialize message field [lambRgbw]
    bufferOffset = _arraySerializer.uint32(obj.lambRgbw, buffer, bufferOffset, 4);
    // Serialize message field [resetErr]
    bufferOffset = _serializer.bool(obj.resetErr, buffer, bufferOffset);
    // Serialize message field [rgbwCmdFlg]
    bufferOffset = _serializer.bool(obj.rgbwCmdFlg, buffer, bufferOffset);
    // Serialize message field [contactor]
    bufferOffset = _serializer.bool(obj.contactor, buffer, bufferOffset);
    // Serialize message field [speed]
    bufferOffset = _serializer.float32(obj.speed, buffer, bufferOffset);
    // Serialize message field [angularSpeed]
    bufferOffset = _serializer.float32(obj.angularSpeed, buffer, bufferOffset);
    // Serialize message field [alarmCmdFlag]
    bufferOffset = _serializer.bool(obj.alarmCmdFlag, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type ChasisWheelTarget
    let len;
    let data = new ChasisWheelTarget(null);
    // Deserialize message field [head_msg]
    data.head_msg = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [lambRgbw]
    data.lambRgbw = _arrayDeserializer.uint32(buffer, bufferOffset, 4)
    // Deserialize message field [resetErr]
    data.resetErr = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [rgbwCmdFlg]
    data.rgbwCmdFlg = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [contactor]
    data.contactor = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [speed]
    data.speed = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [angularSpeed]
    data.angularSpeed = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [alarmCmdFlag]
    data.alarmCmdFlag = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.head_msg);
    return length + 28;
  }

  static datatype() {
    // Returns string type for a message object
    return 'R_RH170G001/ChasisWheelTarget';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '5ef65f6e6f04c240855361a6061ed1b8';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    Header head_msg
    uint32[4] lambRgbw
    bool resetErr
    bool rgbwCmdFlg
    bool contactor
    float32 speed 
    float32 angularSpeed
    bool alarmCmdFlag
    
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
    const resolved = new ChasisWheelTarget(null);
    if (msg.head_msg !== undefined) {
      resolved.head_msg = std_msgs.msg.Header.Resolve(msg.head_msg)
    }
    else {
      resolved.head_msg = new std_msgs.msg.Header()
    }

    if (msg.lambRgbw !== undefined) {
      resolved.lambRgbw = msg.lambRgbw;
    }
    else {
      resolved.lambRgbw = new Array(4).fill(0)
    }

    if (msg.resetErr !== undefined) {
      resolved.resetErr = msg.resetErr;
    }
    else {
      resolved.resetErr = false
    }

    if (msg.rgbwCmdFlg !== undefined) {
      resolved.rgbwCmdFlg = msg.rgbwCmdFlg;
    }
    else {
      resolved.rgbwCmdFlg = false
    }

    if (msg.contactor !== undefined) {
      resolved.contactor = msg.contactor;
    }
    else {
      resolved.contactor = false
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

    if (msg.alarmCmdFlag !== undefined) {
      resolved.alarmCmdFlag = msg.alarmCmdFlag;
    }
    else {
      resolved.alarmCmdFlag = false
    }

    return resolved;
    }
};

module.exports = ChasisWheelTarget;
