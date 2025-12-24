// Auto-generated. Do not edit!

// (in-package R_RH170G001.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let Rect = require('./Rect.js');
let std_msgs = _finder('std_msgs');
let geometry_msgs = _finder('geometry_msgs');

//-----------------------------------------------------------

class DetectedTarget {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.head_msg = null;
      this.camState = null;
      this.alarm = null;
      this.targetType = null;
      this.qrCodeStr = null;
      this.targetPose = null;
      this.rectPlan = null;
    }
    else {
      if (initObj.hasOwnProperty('head_msg')) {
        this.head_msg = initObj.head_msg
      }
      else {
        this.head_msg = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('camState')) {
        this.camState = initObj.camState
      }
      else {
        this.camState = 0;
      }
      if (initObj.hasOwnProperty('alarm')) {
        this.alarm = initObj.alarm
      }
      else {
        this.alarm = 0;
      }
      if (initObj.hasOwnProperty('targetType')) {
        this.targetType = initObj.targetType
      }
      else {
        this.targetType = 0;
      }
      if (initObj.hasOwnProperty('qrCodeStr')) {
        this.qrCodeStr = initObj.qrCodeStr
      }
      else {
        this.qrCodeStr = '';
      }
      if (initObj.hasOwnProperty('targetPose')) {
        this.targetPose = initObj.targetPose
      }
      else {
        this.targetPose = new geometry_msgs.msg.Pose();
      }
      if (initObj.hasOwnProperty('rectPlan')) {
        this.rectPlan = initObj.rectPlan
      }
      else {
        this.rectPlan = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type DetectedTarget
    // Serialize message field [head_msg]
    bufferOffset = std_msgs.msg.Header.serialize(obj.head_msg, buffer, bufferOffset);
    // Serialize message field [camState]
    bufferOffset = _serializer.int8(obj.camState, buffer, bufferOffset);
    // Serialize message field [alarm]
    bufferOffset = _serializer.int8(obj.alarm, buffer, bufferOffset);
    // Serialize message field [targetType]
    bufferOffset = _serializer.int32(obj.targetType, buffer, bufferOffset);
    // Serialize message field [qrCodeStr]
    bufferOffset = _serializer.string(obj.qrCodeStr, buffer, bufferOffset);
    // Serialize message field [targetPose]
    bufferOffset = geometry_msgs.msg.Pose.serialize(obj.targetPose, buffer, bufferOffset);
    // Serialize message field [rectPlan]
    // Serialize the length for message field [rectPlan]
    bufferOffset = _serializer.uint32(obj.rectPlan.length, buffer, bufferOffset);
    obj.rectPlan.forEach((val) => {
      bufferOffset = Rect.serialize(val, buffer, bufferOffset);
    });
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type DetectedTarget
    let len;
    let data = new DetectedTarget(null);
    // Deserialize message field [head_msg]
    data.head_msg = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [camState]
    data.camState = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [alarm]
    data.alarm = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [targetType]
    data.targetType = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [qrCodeStr]
    data.qrCodeStr = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [targetPose]
    data.targetPose = geometry_msgs.msg.Pose.deserialize(buffer, bufferOffset);
    // Deserialize message field [rectPlan]
    // Deserialize array length for message field [rectPlan]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.rectPlan = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.rectPlan[i] = Rect.deserialize(buffer, bufferOffset)
    }
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.head_msg);
    length += _getByteLength(object.qrCodeStr);
    length += 24 * object.rectPlan.length;
    return length + 70;
  }

  static datatype() {
    // Returns string type for a message object
    return 'R_RH170G001/DetectedTarget';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '5361015a5c4b386c13cc662848697a87';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    Header head_msg
    int8 camState
    int8 alarm
    int32 targetType
    string qrCodeStr
    geometry_msgs/Pose targetPose
    Rect[] rectPlan
    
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
    MSG: geometry_msgs/Pose
    # A representation of pose in free space, composed of position and orientation. 
    Point position
    Quaternion orientation
    
    ================================================================================
    MSG: geometry_msgs/Point
    # This contains the position of a point in free space
    float64 x
    float64 y
    float64 z
    
    ================================================================================
    MSG: geometry_msgs/Quaternion
    # This represents an orientation in free space in quaternion form.
    
    float64 x
    float64 y
    float64 z
    float64 w
    
    ================================================================================
    MSG: R_RH170G001/Rect
    geometry_msgs/Vector3[4] points
    
    ================================================================================
    MSG: geometry_msgs/Vector3
    # This represents a vector in free space. 
    # It is only meant to represent a direction. Therefore, it does not
    # make sense to apply a translation to it (e.g., when applying a 
    # generic rigid transformation to a Vector3, tf2 will only apply the
    # rotation). If you want your data to be translatable too, use the
    # geometry_msgs/Point message instead.
    
    float64 x
    float64 y
    float64 z
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new DetectedTarget(null);
    if (msg.head_msg !== undefined) {
      resolved.head_msg = std_msgs.msg.Header.Resolve(msg.head_msg)
    }
    else {
      resolved.head_msg = new std_msgs.msg.Header()
    }

    if (msg.camState !== undefined) {
      resolved.camState = msg.camState;
    }
    else {
      resolved.camState = 0
    }

    if (msg.alarm !== undefined) {
      resolved.alarm = msg.alarm;
    }
    else {
      resolved.alarm = 0
    }

    if (msg.targetType !== undefined) {
      resolved.targetType = msg.targetType;
    }
    else {
      resolved.targetType = 0
    }

    if (msg.qrCodeStr !== undefined) {
      resolved.qrCodeStr = msg.qrCodeStr;
    }
    else {
      resolved.qrCodeStr = ''
    }

    if (msg.targetPose !== undefined) {
      resolved.targetPose = geometry_msgs.msg.Pose.Resolve(msg.targetPose)
    }
    else {
      resolved.targetPose = new geometry_msgs.msg.Pose()
    }

    if (msg.rectPlan !== undefined) {
      resolved.rectPlan = new Array(msg.rectPlan.length);
      for (let i = 0; i < resolved.rectPlan.length; ++i) {
        resolved.rectPlan[i] = Rect.Resolve(msg.rectPlan[i]);
      }
    }
    else {
      resolved.rectPlan = []
    }

    return resolved;
    }
};

module.exports = DetectedTarget;
