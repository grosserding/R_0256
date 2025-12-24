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

class devCtrl {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.head_msg = null;
      this.req_init = null;
      this.req_selfDiagnose = null;
      this.armMotroMode = null;
      this.legMotorMode = null;
      this.armMotionRefSel = null;
      this.legMotionRefSel = null;
    }
    else {
      if (initObj.hasOwnProperty('head_msg')) {
        this.head_msg = initObj.head_msg
      }
      else {
        this.head_msg = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('req_init')) {
        this.req_init = initObj.req_init
      }
      else {
        this.req_init = 0;
      }
      if (initObj.hasOwnProperty('req_selfDiagnose')) {
        this.req_selfDiagnose = initObj.req_selfDiagnose
      }
      else {
        this.req_selfDiagnose = 0;
      }
      if (initObj.hasOwnProperty('armMotroMode')) {
        this.armMotroMode = initObj.armMotroMode
      }
      else {
        this.armMotroMode = 0;
      }
      if (initObj.hasOwnProperty('legMotorMode')) {
        this.legMotorMode = initObj.legMotorMode
      }
      else {
        this.legMotorMode = 0;
      }
      if (initObj.hasOwnProperty('armMotionRefSel')) {
        this.armMotionRefSel = initObj.armMotionRefSel
      }
      else {
        this.armMotionRefSel = 0;
      }
      if (initObj.hasOwnProperty('legMotionRefSel')) {
        this.legMotionRefSel = initObj.legMotionRefSel
      }
      else {
        this.legMotionRefSel = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type devCtrl
    // Serialize message field [head_msg]
    bufferOffset = std_msgs.msg.Header.serialize(obj.head_msg, buffer, bufferOffset);
    // Serialize message field [req_init]
    bufferOffset = _serializer.int8(obj.req_init, buffer, bufferOffset);
    // Serialize message field [req_selfDiagnose]
    bufferOffset = _serializer.int8(obj.req_selfDiagnose, buffer, bufferOffset);
    // Serialize message field [armMotroMode]
    bufferOffset = _serializer.int8(obj.armMotroMode, buffer, bufferOffset);
    // Serialize message field [legMotorMode]
    bufferOffset = _serializer.int8(obj.legMotorMode, buffer, bufferOffset);
    // Serialize message field [armMotionRefSel]
    bufferOffset = _serializer.int8(obj.armMotionRefSel, buffer, bufferOffset);
    // Serialize message field [legMotionRefSel]
    bufferOffset = _serializer.int8(obj.legMotionRefSel, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type devCtrl
    let len;
    let data = new devCtrl(null);
    // Deserialize message field [head_msg]
    data.head_msg = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [req_init]
    data.req_init = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [req_selfDiagnose]
    data.req_selfDiagnose = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [armMotroMode]
    data.armMotroMode = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [legMotorMode]
    data.legMotorMode = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [armMotionRefSel]
    data.armMotionRefSel = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [legMotionRefSel]
    data.legMotionRefSel = _deserializer.int8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.head_msg);
    return length + 6;
  }

  static datatype() {
    // Returns string type for a message object
    return 'R_RH170G001/devCtrl';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'd266cb3b0f11f6909c59204a308ab1a8';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    Header head_msg
    int8 req_init
    int8 req_selfDiagnose
    int8 armMotroMode
    int8 legMotorMode
    int8 armMotionRefSel
    int8 legMotionRefSel
    
    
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
    const resolved = new devCtrl(null);
    if (msg.head_msg !== undefined) {
      resolved.head_msg = std_msgs.msg.Header.Resolve(msg.head_msg)
    }
    else {
      resolved.head_msg = new std_msgs.msg.Header()
    }

    if (msg.req_init !== undefined) {
      resolved.req_init = msg.req_init;
    }
    else {
      resolved.req_init = 0
    }

    if (msg.req_selfDiagnose !== undefined) {
      resolved.req_selfDiagnose = msg.req_selfDiagnose;
    }
    else {
      resolved.req_selfDiagnose = 0
    }

    if (msg.armMotroMode !== undefined) {
      resolved.armMotroMode = msg.armMotroMode;
    }
    else {
      resolved.armMotroMode = 0
    }

    if (msg.legMotorMode !== undefined) {
      resolved.legMotorMode = msg.legMotorMode;
    }
    else {
      resolved.legMotorMode = 0
    }

    if (msg.armMotionRefSel !== undefined) {
      resolved.armMotionRefSel = msg.armMotionRefSel;
    }
    else {
      resolved.armMotionRefSel = 0
    }

    if (msg.legMotionRefSel !== undefined) {
      resolved.legMotionRefSel = msg.legMotionRefSel;
    }
    else {
      resolved.legMotionRefSel = 0
    }

    return resolved;
    }
};

module.exports = devCtrl;
