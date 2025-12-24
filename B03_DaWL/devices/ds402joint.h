/* ****************************************************
 * \copyright (C)2023,CETC。
 * \file ds402joint.h
 * \brief CAN in Automation(CiA) Draft Standard Proposal 402(DS402) 驱动器抽象接口
 * \see R/RH170G001B03.SSD  软件概要设计说明 V0.0.0
 * \author Huanghao
 * \date 2023/12/16
 * \version 0.0.0 尚未正式提交
 * \history1
 * ***************************************************/

#ifndef DS402JOINT_H
#define DS402JOINT_H

#include "stdint.h"
/*!
 * \brief DS402Joint 类抽象表示CiA DS402类型驱动器
 */
class DS402Joint
{
public:
    DS402Joint();
    /*!
     * \enum DS402JointWorkMode 枚举表示关节工作模式
     */
    enum DS402JointWorkMode{
//        ProfilePositionMode=1,
//        DirectSyncPosition=18, /*!< d      */
        //以下为基本模式
        Encoder=-3,
        CyclicSyncPosition=8, /*!< 周期位置同步模式（上位主控做运行轨迹规划），默认打开S规划插补  */
        ProfilePosition=1,/*!< 轮廓位置模式（驱动器作运行轨迹规划）  */
        ProfileTorque=4,/*!< 力矩模式  */
        //以下为扩展模式
        MitMixMode=50,/*!< 仿Mit四足机器人力位混合控制  */
        NoInterplorCyclicSyncPosition=56/*!< 去除S规划的周期位置同步模式（上位主控做运行轨迹规划） */
    };
    /*!
     * \union Obj6040Ctrlword 联合体表示CiA DS402中的控制字结构，地址6040h-00h
     * \see <CiA Draft Standard Proposal 402 - Device Profile Drives and Motion
     * Control>
     */
    union Obj6040Ctrlword{
        uint16_t all=0;
        struct {
            uint16_t swit_on:1;
            uint16_t en_volt:1;
            uint16_t n_estop:1;
            uint16_t en_op:1;
            uint16_t en_intepl:1;
            uint16_t change_setpoint_imd:1;
            uint16_t relate_nAbs_move:1;
            uint16_t fault_reset:1;
            uint16_t halt:1;
            uint16_t change_setpoint:1;
            uint16_t resvd0:6;
        };
    };
    /*!
     * \brief Obj6041Staword 联合体表示CiA DS402中的状态字结构，地址6041h-00h
     * \see <CiA Draft Standard Proposal 402 - Device Profile Drives and Motion
     * Control>
     */
    union Obj6041Staword{
        uint16_t all=0;
        struct{
            uint16_t resdy2_switon:1;
            uint16_t swited_on:1;
            uint16_t op_enabled:1;
            uint16_t fault:1;
            uint16_t voltage_enabled:1;
            uint16_t estop:1;
            uint16_t switon_disabled:1;
            uint16_t warning:1;
            uint16_t resvd0:1;
            uint16_t remote:1;
            uint16_t resvd1:1;
            uint16_t internal_limit_act:1;
            uint16_t drv_follow_cmd_val:1;
            uint16_t following_err:1;
        uint16_t resvd2:2;
        };
    };
    /*!
     * \brief m_hasBeenEnabled 已被使能过一次的标记，用来防止不停重复使能电机
     */
    bool m_hasBeenEnabled=false;
    /*!
     * \brief DS402JointInput 结构体表示输入变量
     */
    struct DS402JointInput{
        //Command ref
        bool enable=0;/*!< 启用电机 */
        DS402JointWorkMode workMode=ProfileTorque;/*!< 目标工作模式*/
        float tgtPos=0; /*!< 目标位置 rad */
        float tgtVel=0; /*!< 目标速度 rad/s */
        float tgtTorq=0; /*!< 目标力矩 Nm */
        float kp=0;  /*!< 刚度系数 Nm/rad */
        float kd=0;  /*!< 阻尼系数 Nm/(rad/s) */

        //Com State
        bool comReady=false; /*!< 设备通讯通路正常标记 */

        //Ds402 feedback
        int32_t Obj606400PosActVal=0; /*!< CANOPEN 6064h-00h位置实际值 */
        int16_t Obj607700CurrActVal=0;/*!< CANOPEN 6077h-00h电流实际值 */
        uint16_t Obj604100Staword=0;/*!< CANOPEN 6041h-00h状态字 */
        int8_t Obj606100ModeOfOpDisp=0;/*!< CANOPEN 6061h-00h操作模式显示值 */
        int32_t Obj606CVelActVal=0;/*!< CANOPEN 604Ch-00h速度实际值 */
    };
    /*!
     * \brief DS402JointOutput 结构体表示输出变量
     */
    struct DS402JointOutput{
        //State
        bool ready=false; /*!< 设备就绪标记，就绪后可以输入运动控制指令 */
        float actPos=0; /*!< 关节实际位置 rad */
        float actVel=0; /*!< 关节实际速度 rad/s */
        float actTorq=0; /*!< 关节实际转距 Nm （根据Q轴电流计算值）*/

        //Ds402 command
        int32_t Obj607A00TgtPos=0; /*!< CANOPEN  607Ah-00h目标位置*/
        int32_t Obj60FF00TgtVel=0;/*!< CANOPEN  60FFh-00h目标速度*/
        int16_t Obj607100TgtTorq=0;/*!< CANOPEN  6071h-00h目标转距*/
        uint16_t Obj607200MaxTorq=0;/*!< CANOPEN  6072h-00h最大转距*/
        uint16_t Obj604000Ctrlword=0;/*!< CANOPEN  6040h-00h控制字*/
        int8_t  Obj606000ModeOfOp=4;/*!< CANOPEN  6060h-00h运行模式*/
//        uint32_t Obj608100ProfVel;
//        uint32_t Obj608200ProfEndVel;
//        uint32_t Obj608300ProfAcc;
//        uint32_t Obj608400ProfDec;
//        uint32_t Obj608500ProfStopDec;
    };
    /*!
     * \brief DS402JointCfg 结构体表示配置信息
     */
    struct DS402JointCfg{
        //Default param :Xiao xiang SETZ90-1ED
        float kT=36.0f/10.0f/16.0f;/*!< 电机转距系数，A/Nm*/
        float gearRatio=16.0f;/*!< 关节减速比，A/Nm*/
        float encReslo=131072;/*!< 电机编码器分辨率 cnt/r*/// 17 bit per rotation
        float drvContCurrent=4.24f;/*!< 驱动器连续堵转电流/额定电流 Amp*///Amp
//        float motRateCurrent=10.0f;/*!< 电机额定电流/Nm*/

        //Limitation
        float maxVel=50.0f/9.55f;/*!< 关节最大转速 rad/s */
        float maxTorq=160;/*!< 关节最大转距 Nm */
        float maxPos=10000;/*!< 关节位置上限 rad */
        float minPos=-10000;/*!< 关节位置下限 rad */
        float preMoveVel=1.0f;/*!< 初始化预移动时关节最大转速 rad/s */

        //Interploration
        float accLmt=100.0f;/*!< 关节加速度限制 rad/s^2 */
    };
    /*!
     * \brief input 输入变量实例
     */
    DS402JointInput input;
    /*!
     * \brief output 输出变量实例
     */
    DS402JointOutput output;
    /*!
     * \brief m_setPoint 轮廓位置模式下用于反复反转setPoint的变量
     */
    bool m_setPoint=false;
    /*!
     * \brief init初始化
     */
    void init();
    /*!
     * \brief aftLoop后置轮询
     */
    void aftLoop();
//    void cvtData_cmd2ds402();
    /*!
     * \brief preLoop 前置轮询
     */
    void preLoop();
    /*!
     * \brief loadCfg加载配置
     * \param a_cfg配置内容
     */
    void loadCfg(DS402JointCfg &a_cfg){m_cfg=a_cfg;};
protected:
    /*!
     * \brief m_ctrlword 控制字实例
     */
    Obj6040Ctrlword m_ctrlword;
    /*!
     * \brief m_staword 状态字实例
     */
    Obj6041Staword m_staword;

    /*!
     * \brief m_cfg 配置实例
     */
    DS402JointCfg m_cfg;
    /*!
     * \brief m_lastInput 上周期输入内容镜像
     */
    DS402JointInput m_lastInput;
    /*!
     * \brief m_workMode 当前工作模式（状态机状态）
     */
    DS402JointWorkMode m_workMode;

    /*!
     * \brief m_lastOutputPos 上周期输出的位置
     */
    float m_lastOutputPos;
    /*!
     * \brief m_lastVelPlan 上周期的速度规划
     */
    float m_lastVelPlan=0.0f;

    /*!
     * \brief m_dt 轮询时间间隔
     */
//    float m_dt=0.001f;
    float m_dt=0.0005f;
};


#endif // DS402JOINT_H
