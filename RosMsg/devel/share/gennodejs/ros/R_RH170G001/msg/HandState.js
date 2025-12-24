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
let geometry_msgs = _finder('geometry_msgs');

//-----------------------------------------------------------

class HandState {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.head_msg = null;
      this.dev_sta = null;
      this.knock_detected = null;
      this.LHandTool = null;
      this.RHandTool = null;
    }
    else {
      if (initObj.hasOwnProperty('head_msg')) {
        this.head_msg = initObj.head_msg
      }
      else {
        this.head_msg = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('dev_sta')) {
        this.dev_sta = initObj.dev_sta
      }
      else {
        this.dev_sta = 0;
      }
      if (initObj.hasOwnProperty('knock_detected')) {
        this.knock_detected = initObj.knock_detected
      }
      else {
        this.knock_detected = 0;
      }
      if (initObj.hasOwnProperty('LHandTool')) {
        this.LHandTool = initObj.LHandTool
      }
      else {
        this.LHandTool = new geometry_msgs.msg.Pose();
      }
      if (initObj.hasOwnProperty('RHandTool')) {
        this.RHandTool = initObj.RHandTool
      }
      else {
        this.RHandTool = new geometry_msgs.msg.Pose();
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type HandState
    // Serialize message field [head_msg]
    bufferOffset = std_msgs.msg.Header.serialize(obj.head_msg, buffer, bufferOffset);
    // Serialize message field [dev_sta]
    bufferOffset = _serializer.int8(obj.dev_sta, buffer, bufferOffset);
    // Serialize message field [knock_detected]
    bufferOffset = _serializer.int8(obj.knock_detected, buffer, bufferOffset);
    // Serialize message field [LHandTool]
    bufferOffset = geometry_msgs.msg.Pose.serialize(obj.LHandTool, buffer, bufferOffset);
    // Serialize message field [RHandTool]
    bufferOffset = geometry_msgs.msg.Pose.serialize(obj.RHandTool, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type HandState
    let len;
    let data = new HandState(null);
    // Deserialize message field [head_msg]
    data.head_msg = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [dev_sta]
    data.dev_sta = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [knock_detected]
    data.knock_detected = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [LHandTool]
    data.LHandTool = geometry_msgs.msg.Pose.deserialize(buffer, bufferOffset);
    // Deserialize message field [RHandTool]
    data.RHandTool = geometry_msgs.msg.Pose.deserialize(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.head_msg);
    return length + 114;
  }

  static datatype() {
    // Returns string type for a message object
    return 'R_RH170G001/HandState';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'cb06e360f2d7531d47d702a3613477e0';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    Header head_msg
    int8 dev_sta
    int8 knock_detected
    geometry_msgs/Pose LHandTool
    geometry_msgs/Pose RHandTool
    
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
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new HandState(null);
    if (msg.head_msg !== undefined) {
      resolved.head_msg = std_msgs.msg.Header.Resolve(msg.head_msg)
    }
    else {
      resolved.head_msg = new std_msgs.msg.Header()
    }

    if (msg.dev_sta !== undefined) {
      resolved.dev_sta = msg.dev_sta;
    }
    else {
      resolved.dev_sta = 0
    }

    if (msg.knock_detected !== undefined) {
      resolved.knock_detected = msg.knock_detected;
    }
    else {
      resolved.knock_detected = 0
    }

    if (msg.LHandTool !== undefined) {
      resolved.LHandTool = geometry_msgs.msg.Pose.Resolve(msg.LHandTool)
    }
    else {
      resolved.LHandTool = new geometry_msgs.msg.Pose()
    }

    if (msg.RHandTool !== undefined) {
      resolved.RHandTool = geometry_msgs.msg.Pose.Resolve(msg.RHandTool)
    }
    else {
      resolved.RHandTool = new geometry_msgs.msg.Pose()
    }

    return resolved;
    }
};

module.exports = HandState;
