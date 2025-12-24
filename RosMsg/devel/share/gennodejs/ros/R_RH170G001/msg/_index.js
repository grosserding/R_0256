
"use strict";

let Rect = require('./Rect.js');
let DetectedTarget = require('./DetectedTarget.js');
let devCtrl = require('./devCtrl.js');
let LegMotionSta = require('./LegMotionSta.js');
let DualArmWheelLiftTgt = require('./DualArmWheelLiftTgt.js');
let ChasisWheelTarget = require('./ChasisWheelTarget.js');
let devSta = require('./devSta.js');
let LegTarget = require('./LegTarget.js');
let LegCurrent = require('./LegCurrent.js');
let MotorDriverInputReg = require('./MotorDriverInputReg.js');
let ChasisWheelState = require('./ChasisWheelState.js');
let BMSOutputReg = require('./BMSOutputReg.js');
let MotorDriverOutputReg = require('./MotorDriverOutputReg.js');
let BMSLeadAcidOutputReg = require('./BMSLeadAcidOutputReg.js');
let HandMotionState = require('./HandMotionState.js');
let HandTarget = require('./HandTarget.js');
let JointTarget = require('./JointTarget.js');
let HandMotionTgt = require('./HandMotionTgt.js');
let DualArmWheelLiftSta = require('./DualArmWheelLiftSta.js');
let LegMotionTgt = require('./LegMotionTgt.js');
let HandState = require('./HandState.js');

module.exports = {
  Rect: Rect,
  DetectedTarget: DetectedTarget,
  devCtrl: devCtrl,
  LegMotionSta: LegMotionSta,
  DualArmWheelLiftTgt: DualArmWheelLiftTgt,
  ChasisWheelTarget: ChasisWheelTarget,
  devSta: devSta,
  LegTarget: LegTarget,
  LegCurrent: LegCurrent,
  MotorDriverInputReg: MotorDriverInputReg,
  ChasisWheelState: ChasisWheelState,
  BMSOutputReg: BMSOutputReg,
  MotorDriverOutputReg: MotorDriverOutputReg,
  BMSLeadAcidOutputReg: BMSLeadAcidOutputReg,
  HandMotionState: HandMotionState,
  HandTarget: HandTarget,
  JointTarget: JointTarget,
  HandMotionTgt: HandMotionTgt,
  DualArmWheelLiftSta: DualArmWheelLiftSta,
  LegMotionTgt: LegMotionTgt,
  HandState: HandState,
};
