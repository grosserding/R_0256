/* ****************************************************
 * \copyright (C)2023,CETC。
 * \file platformDefine平.h
 * \brief 硬件通讯软件配置项入口
 * \see R/RH170G001B03.SSD  软件概要设计说明 V0.0.0
 * \author Huanghao
 * \date 2023/12/16
 * \version 0.0.0 尚未正式提交
 * \history1
 * ***************************************************/
#ifndef PLATFORMDEFINE_H
#define PLATFORMDEFINE_H

/*!
 * \defgroup PlatFormDef 平台基本定义，含关节数量和序号、传感器序号等
 * @{
 */

#define DRV_DS402_MODE_ENC  (-3) ///< 编码器模式
#define DRV_DS402_MODE_PP   (1)  ///< 位置轮廓插补模式
#define DRV_DS402_MODE_V    (2)  ///< 速度模式
#define DRV_DS402_MODE_PV   (3)  ///< 速度轮廓插补模式
#define DRV_DS402_MODE_PT   (4)  ///< 力矩轮廓插补模式
#define DRV_DS402_MODE_HOME (5)  ///< 回零位模式
#define DRV_DS402_MODE_SP   (8)  ///< 周期同步位置模式
#define DRV_DS402_MODE_SV   (9)  ///< 周期同步速度模式
#define DRV_DS402_MODE_ST   (10) ///< 周期同步转距模式

/*!
 * \brief JointNameInd
 */
enum JointNameInd{
    JointHipYaw=0,///< 腰Yaw自由度关节序号
    JointLeftHipYaw=1,///< 左髋Yaw自由度关节序号
    JointLeftHipRoll=2,///< 左髋Roll自由度关节序号
    JointLeftHipPitch=3,///< 左髋Pitch自由度关节序号
    JointLeftKneePitch=4,///< 左膝Pitch自由度关节序号
    JointLeftAnklePitch=5,///< 左踝Pitch自由度关节序号
    JointLeftAnkleRoll=6,///< 左踝Roll自由度关节序号
    JointRightHipYaw=7,///< 右髋Yaw自由度关节序号
    JointRightHipRoll=8,///< 右髋Roll自由度关节序号
    JointRightHipPitch=9,///< 右髋Pitch自由度关节序号
    JointRightKneePitch=10,///< 右膝Pitch自由度关节序号
    JointRightAnklePitch=11,///< 右踝Pitch自由度关节序号
    JointRightAnkleRoll=12///< 右踝Roll自由度关节序号
};
enum FtSenNameInd{
    FtSenLeftFoot=0,
    FtSenRightFoot=1
};
struct ECATPos{
    unsigned short masterInd;
    unsigned short slaveInd;
};
const ECATPos c_JointECATPos[]={
    {1,0},  ///JointHipYaw=0
    {1,2},  ///JointLeftHipYaw=1
    {1,1},  ///JointLeftHipRoll=2
    {1,4},  ///JointLeftHipPitch=3
    {1,3},  ///JointLeftKneePitch=4
    {1,5},  ///JointLeftAnklePitch=5
    {1,6},  ///JointLeftAnkleRoll=6
    {0,1},  ///JointRightHipYaw=7
    {0,0},  ///JointRightHipRoll=8
    {0,3},  ///JointRightHipPitch=9
    {0,2},  ///JointRightKneePitch=10
    {0,4},  ///JointRightAnklePitch=11
    {0,5}   ///JointRightAnkleRoll=12
};
const ECATPos c_FtSenECATPos[]={
    {1,7},  ///FtSenLeftFoot=0,
    {0,6}   ///FtSenRightFoot=1
};
#define JOINT_IND_HIP   (0)
#define JOINT_IND_LHY   (1)
#define JOINT_IND_LHR   (2)
#define JOINT_IND_LHP   (3)
#define JOINT_IND_LKP   (4)
#define JOINT_IND_LAP   (5)
#define JOINT_IND_LAR   (6)
#define JOINT_IND_RHY   (7)
#define JOINT_IND_RHR   (8)
#define JOINT_IND_RHP   (9)
#define JOINT_IND_RKP   (10)
#define JOINT_IND_RAP   (11)
#define JOINT_IND_RAR   (12)

#define FSEN_IND_LLEG   (0) ///< 左腿六维力传感器序号
#define FSEN_IND_RLEG   (1) ///< 右腿六维力传感器序号

#define LEG_JOINTCNT    (13) ///< 腿部关节总数量
#define LEG_IMUCNT      (1)  ///< 腿部IMU总数量
#define LEG_FORCECNT    (2)  ///< 腿部力传感器总数量

#define ARM_JOINTCNT    (0)  ///< 手臂关节总数量
#define ARM_IMUCNT      (0)  ///< 手臂IMU总数量
#define ARM_FORCECNT    (0)  ///< 手臂力传感器总数量

#define PLD_JOINTCNT    (0)  ///< 附加关节数量
#define PLD_IMUCNT      (0)  ///< 附加IMU数量
#define PLD_FORCECNT    (0)  ///< 附加力传感器数量

///关节总数量
#define TOTAL_JOINTCNT  (LEG_JOINTCNT+ARM_JOINTCNT+PLD_JOINTCNT)
///IMU总数量
#define TOTAL_IMUCNT    (LEG_IMUCNT+ARM_IMUCNT+PLD_IMUCNT)
///力传感器总数量
#define TOTAL_FORCECNT  (LEG_FORCECNT+ARM_FORCECNT+PLD_FORCECNT)

///颈部Pitch关节序号
#define NECKMOTIND_PITCH (0)
///颈部Yaw关节序号
#define NECKMOTIND_YAW   (1)

///左小腿加速度计序号
#define LEGACCIND_SHANK_L (0)
///右小腿加速度计序号
#define LEGACCIND_SHANK_R (1)
///左足加速度计序号
#define LEGACCIND_FOOT_L  (2)
///右足加速度计序号
#define LEGACCIND_FOOT_R  (3)
///左大腿加速度计序号
#define LEGACCIND_THIGH_L (4)
///右大腿加速度计序号
#define LEGACCIND_THIGH_R (5)

/*!
 * @}
 */
#endif // PLATFORMDEFINE_H
