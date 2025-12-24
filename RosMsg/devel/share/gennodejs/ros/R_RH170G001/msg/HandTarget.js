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

class HandTarget {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.head_msg = null;
      this.enable = null;
      this.emgs = null;
      this.reqGrep = null;
      this.grepItemType = null;
      this.bodyImuQ4 = null;
    }
    else {
      if (initObj.hasOwnProperty('head_msg')) {
        this.head_msg = initObj.head_msg
      }
      else {
        this.head_msg = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('enable')) {
        this.enable = initObj.enable
      }
      else {
        this.enable = 0;
      }
      if (initObj.hasOwnProperty('emgs')) {
        this.emgs = initObj.emgs
      }
      else {
        this.emgs = 0;
      }
      if (initObj.hasOwnProperty('reqGrep')) {
        this.reqGrep = initObj.reqGrep
      }
      else {
        this.reqGrep = 0;
      }
      if (initObj.hasOwnProperty('grepItemType')) {
        this.grepItemType = initObj.grepItemType
      }
      else {
        this.grepItemType = 0;
      }
      if (initObj.hasOwnProperty('bodyImuQ4')) {
        this.bodyImuQ4 = initObj.bodyImuQ4
      }
      else {
        this.bodyImuQ4 = new Array(4).fill(0);
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type HandTarget
    // Serialize message field [head_msg]
    bufferOffset = std_msgs.msg.Header.serialize(obj.head_msg, buffer, bufferOffset);
    // Serialize message field [enable]
    bufferOffset = _serializer.int8(obj.enable, buffer, bufferOffset);
    // Serialize message field [emgs]
    bufferOffset = _serializer.int8(obj.emgs, buffer, bufferOffset);
    // Serialize message field [reqGrep]
    bufferOffset = _serializer.int8(obj.reqGrep, buffer, bufferOffset);
    // Serialize message field [grepItemType]
    bufferOffset = _serializer.int32(obj.grepItemType, buffer, bufferOffset);
    // Check that the constant length array field [bodyImuQ4] has the right length
    if (obj.bodyImuQ4.length !== 4) {
      throw new Error('Unable to serialize array field bodyImuQ4 - length must be 4')
    }
    // Serialize message field [bodyImuQ4]
    bufferOffset = _arraySerializer.float32(obj.bodyImuQ4, buffer, bufferOffset, 4);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type HandTarget
    let len;
    let data = new HandTarget(null);
    // Deserialize message field [head_msg]
    data.head_msg = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [enable]
    data.enable = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [emgs]
    data.emgs = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [reqGrep]
    data.reqGrep = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [grepItemType]
    data.grepItemType = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [bodyImuQ4]
    data.bodyImuQ4 = _arrayDeserializer.float32(buffer, bufferOffset, 4)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.head_msg);
    return length + 23;
  }

  static datatype() {
    // Returns string type for a message object
    return 'R_RH170G001/HandTarget';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '8b870188f4b410532b754587bc23d598';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    Header head_msg
    int8 enable 
    int8 emgs
    int8 reqGrep
    int32 grepItemType
    float32[4] bodyImuQ4
    
    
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
    const resolved = new HandTarget(null);
    if (msg.head_msg !== undefined) {
      resolved.head_msg = std_msgs.msg.Header.Resolve(msg.head_msg)
    }
    else {
      resolved.head_msg = new std_msgs.msg.Header()
    }

    if (msg.enable !== undefined) {
      resolved.enable = msg.enable;
    }
    else {
      resolved.enable = 0
    }

    if (msg.emgs !== undefined) {
      resolved.emgs = msg.emgs;
    }
    else {
      resolved.emgs = 0
    }

    if (msg.reqGrep !== undefined) {
      resolved.reqGrep = msg.reqGrep;
    }
    else {
      resolved.reqGrep = 0
    }

    if (msg.grepItemType !== undefined) {
      resolved.grepItemType = msg.grepItemType;
    }
    else {
      resolved.grepItemType = 0
    }

    if (msg.bodyImuQ4 !== undefined) {
      resolved.bodyImuQ4 = msg.bodyImuQ4;
    }
    else {
      resolved.bodyImuQ4 = new Array(4).fill(0)
    }

    return resolved;
    }
};

module.exports = HandTarget;
