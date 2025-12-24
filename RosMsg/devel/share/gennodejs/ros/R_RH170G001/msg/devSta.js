// Auto-generated. Do not edit!

// (in-package R_RH170G001.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let LegCurrent = require('./LegCurrent.js');
let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class devSta {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.head_msg = null;
      this.legSta = null;
    }
    else {
      if (initObj.hasOwnProperty('head_msg')) {
        this.head_msg = initObj.head_msg
      }
      else {
        this.head_msg = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('legSta')) {
        this.legSta = initObj.legSta
      }
      else {
        this.legSta = new LegCurrent();
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type devSta
    // Serialize message field [head_msg]
    bufferOffset = std_msgs.msg.Header.serialize(obj.head_msg, buffer, bufferOffset);
    // Serialize message field [legSta]
    bufferOffset = LegCurrent.serialize(obj.legSta, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type devSta
    let len;
    let data = new devSta(null);
    // Deserialize message field [head_msg]
    data.head_msg = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [legSta]
    data.legSta = LegCurrent.deserialize(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.head_msg);
    length += LegCurrent.getMessageSize(object.legSta);
    return length;
  }

  static datatype() {
    // Returns string type for a message object
    return 'R_RH170G001/devSta';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'd15fef020f489ae52b9e9a02495845d9';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    Header head_msg
    LegCurrent legSta
    
    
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
    MSG: R_RH170G001/LegCurrent
    Header head_msg
    int8 dev_online
    int8[13] motor_mode
    uint16[13] motor_sta
    JointTarget[13] joint
    float32[4] bodyImuQ4
    float32[3] bodyImuAcc
    float32[3] bodyImuROT
    float32[6] ftSenL
    float32[6] ftSenR
    bool isMotionPwrOn
    bool isCtrlPwrOn
    bool isPwrErr
    bool isPwrCharging
    float32 pwrCurrent
    float32 pwrVoltage
    float32 pwrSocVolume
    
    ================================================================================
    MSG: R_RH170G001/JointTarget
    float32 torq
    float32 speed
    float32 pos
    float32 kp
    float32 kd
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new devSta(null);
    if (msg.head_msg !== undefined) {
      resolved.head_msg = std_msgs.msg.Header.Resolve(msg.head_msg)
    }
    else {
      resolved.head_msg = new std_msgs.msg.Header()
    }

    if (msg.legSta !== undefined) {
      resolved.legSta = LegCurrent.Resolve(msg.legSta)
    }
    else {
      resolved.legSta = new LegCurrent()
    }

    return resolved;
    }
};

module.exports = devSta;
