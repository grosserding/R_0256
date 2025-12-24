/*! ****************************************************
 * copyright (C)2024,CETC.
 * file srosagvmdbod.h
 * brief 使用Standard Robots公司SROS-Modbus通讯协议的AGV通讯接口对象字典
 * author zhangzhen
 * date 2024.4.30
 * version 0.0.0
 * other 软件发布时应附带的开源软件Licence声明：Qt（LGPL）,Eigen(LGPL)
 * ***************************************************/
#ifndef SROSAGVMDBOD_H
#define SROSAGVMDBOD_H

#include <QVector>
#include <set>
#include "stdint.h"

#pragma pack(push)
#pragma pack(1)

/*!
 * \brief The SrosAgvMdbOd_0xStruct struct 按手册实现线圈状态（只写）对象字典
 */
struct SrosAgvMdbOd_0xStruct{
    uint16_t pause;            /*!< 00001，暂停运动，写入0xFF00使能 */
    uint16_t resume;           /*!< 00002，继续运动，写入0xFF00使能 */
    uint16_t stop;             /*!< 00003，停止运动（取消移动任务），写入0xFF00使能 */
    uint16_t resvd_1;          /*!< 00004 */
    uint16_t stop_pos;         /*!< 00005，停止定位，写入0xFF00使能 */
    uint16_t shield_obstacle;  /*!< 00006，屏蔽避障区域，0xFF00：开启屏蔽避障模式\n
                                                      0x0000：退出屏蔽避障模式\n */
    uint16_t trigger_stop;     /*!< 00007，出发急停，写入0xFF00使能 */
    uint16_t relieve_stop;     /*!< 00008，解除急停，写入0xFF00使能 */
    uint16_t start_charge;     /*!< 00009，启动充电，写入0xFF00使能 */
    uint16_t stop_charge;      /*!< 00010，停止充电，写入0xFF00使能 */
    uint16_t enter_lowpower;   /*!< 00011，进入低功耗模式，写入0xFF00使能 */
    uint16_t exit_lowpower;    /*!< 00012，退出低功耗模式，写入0xFF00使能 */
    uint16_t resvd_2;          /*!< 00013 */
    uint16_t sys_reset;        /*!< 00014，系统复位（重启），写入0xFF00使能 */
    uint16_t start_manual;     /*!< 00015，启动手动控制，写入0xFF00使能 */
    uint16_t stop_manual;      /*!< 00016，停止手动控制，写入0xFF00使能 */
    uint16_t move_forward;     /*!< 00017，以0.495m/s向前移动，(每设置一次移动100ms，
                                    此处是提供给开关专用，不支持速度配置，推荐使用
                                    40022-40024寄存器进行手动控制）写入0xFF00使能 */
    uint16_t move_back;        /*!< 00018，以0.495m/s向后移动(每设置一次移动100ms），写入0xFF00使能 */
    uint16_t move_left;        /*!< 00019，以0.389rad/s向左旋转(每设置一次移动100ms），写入0xFF00使能 */
    uint16_t move_right;       /*!< 00020，以0.389rad/s向右旋转(每设置一次移动100ms），写入0xFF00使能 */
    uint16_t resvd_3[12];      /*!< 00021 - 00032 */
    uint16_t DO_0;             /*!< 00033，DO 0，写入0xFF00使能 */
    uint16_t DO_1;             /*!< 00034，DO 1，写入0xFF00使能 */
    uint16_t DO_2;             /*!< 00035，DO 2，写入0xFF00使能 */
    uint16_t DO_3;             /*!< 00036，DO 3，写入0xFF00使能 */
    uint16_t DO_4;             /*!< 00037，DO 4，写入0xFF00使能 */
    uint16_t DO_5;             /*!< 00038，DO 5，写入0xFF00使能 */
    uint16_t DO_6;             /*!< 00039，DO 6，写入0xFF00使能 */
    uint16_t DO_7;             /*!< 00040，DO 7，写入0xFF00使能 */
    uint16_t resvd_4[8];       /*!< 00041 - 00048 */
    uint16_t release;          /*!< 00049，放行，即:发送此信号动作（131,0,0）会结束，写入0xFF00使能 */
    uint16_t resvd_5;          /*!< 00050 */
    uint16_t schedul_mode;     /*!< 00051，调度模式，写入0xFF00使能 */
    uint16_t resvd_6[45];      /*!< 00052 - 00096 */
    uint16_t suspend_mission;  /*!< 00097，暂停mission任务，写入0xFF00使能 */
    uint16_t continue_mission; /*!< 00098，继续mission任务，写入0xFF00使能 */
    uint16_t cancel_mission;   /*!< 00099，取消mission任务，写入0xFF00使能 */
};

/*!
 * \brief The SrosAgvMdbOd_1xStruct struct 按手册离散输入状态（只读）对象字典
 */
struct SrosAgvMdbOd_1xStruct{
    uint16_t ifStop;                   /*!< 10001，急停是否触发，1表示有效，0表示无效 */
    uint16_t ifRecovery;               /*!< 10002，急停是否可恢复，1表示有效，0表示无效 */
    uint16_t ifHold_brake;             /*!< 10003，是否抱闸，1表示有效，0表示无效 */
    uint16_t ifCharge;                 /*!< 10004，是否正在充电，1表示有效，0表示无效 */
    uint16_t ifLowpower;               /*!< 10005，是否处于低功耗模式，1表示有效，0表示无效 */
    uint16_t ifObstacles_deceleration; /*!< 10006，是否遇到障碍物减速，1表示有效，0表示无效 */
    uint16_t ifObstacles_pause;        /*!< 10007，是否遇到障碍物暂停，1表示有效，0表示无效 */
    uint16_t resvd_1;                  /*!< 10008 */
    uint16_t ifMove_task;              /*!< 10009，当前是否可以运行移动任务，同时满足以下条件时有效。\n
                                            系统空闲、没有急停、没有解抱闸、不是低电量模式、定位成功、\n
                                            非手动控制模式、没有移动任务或是移动任务已经结束、雷达、\n
                                            VSC、MOTOR1、MOTOR2、SRC都正常，1表示有效，0表示无效 \n */
    uint16_t resvd_2[7];               /*!< 10010 -- 10016 */
    uint16_t DI_0;                     /*!< 10017，DI 0，1表示有效，0表示无效 */
    uint16_t DI_1;                     /*!< 10018，DI 1，1表示有效，0表示无效 */
    uint16_t DI_2;                     /*!< 10019，DI 2，1表示有效，0表示无效 */
    uint16_t DI_3;                     /*!< 10020，DI 3，1表示有效，0表示无效 */
    uint16_t DI_4;                     /*!< 10021，DI 4，1表示有效，0表示无效 */
    uint16_t DI_5;                     /*!< 10022，DI 5，1表示有效，0表示无效 */
    uint16_t DI_6;                     /*!< 10023，DI 6，1表示有效，0表示无效 */
    uint16_t DI_7;                     /*!< 10024，DI 7，1表示有效，0表示无效 */
    uint16_t resvd_3[8];               /*!< 10025 -- 100132 */
    uint16_t DO_0;                     /*!< 10033，DO 0，1表示有效，0表示无效 */
    uint16_t DO_1;                     /*!< 10034，DO 1，1表示有效，0表示无效 */
    uint16_t DO_2;                     /*!< 10035，DO 2，1表示有效，0表示无效 */
    uint16_t DO_3;                     /*!< 10036，DO 3，1表示有效，0表示无效 */
    uint16_t DO_4;                     /*!< 10037，DO 4，1表示有效，0表示无效 */
    uint16_t DO_5;                     /*!< 10038，DO 5，1表示有效，0表示无效 */
    uint16_t DO_6;                     /*!< 10039，DO 6，1表示有效，0表示无效 */
    uint16_t DO_7;                     /*!< 10040，DO 7，1表示有效，0表示无效 */
    uint16_t resvd_4[8];               /*!< 10041 -- 10048 */
    uint16_t release;                  /*!< 10049，放行，即：动作（131,0,0）会等待此信号，1表示有效，0表示无效 */
    uint16_t resvd_5;                  /*!< 10050 */
    uint16_t ifSchedul_mode;           /*!< 10051，是否处于调度模式，1表示有效，0表示无效 */
};

/*!
 * \brief The SysStaEnum Enum 输入寄存器30001的系统状态
*/
enum SysStaEnum{
    SysStaInit = 0x01,                    /*!< 0x01：系统正在初始化 */
    SysStaFree = 0x02,                    /*!< 0x02：系统空闲 */
    SysStaWrong = 0x03,                   /*!< 0x03：系统出错 */
    SysstaStartPos = 0x04,                /*!< 0x04：正在启动定位 */
    SysstaNavigationInit = 0x05,          /*!< 0x05：导航正在初始化 */
    sysstaNavigationPath = 0x06,          /*!< 0x06：导航正在寻路 */
    SysstaWaitReachLoca = 0x07,           /*!< 0x07：正在等待到达目标位置 */
    SysstaObstacleDecele = 0x08,          /*!< 0x08：检测到障碍，减速 */
    SysStaNavigationRedis = 0x09,         /*!< 0x09：导航正在重新寻路 */
    SysstaObstacleStopMove = 0x0A,        /*!< 0x0A：遇到障碍暂停运动 */
    SysstaUnableReachLoca =0x0B,          /*!< 0x0B：无法抵达目标位置 */
    SysstaInitExecutionPath = 0x0E,       /*!< 0x0E:正在初始化执行固定路径 */
    SysstaWaitExecutionEnd = 0x0F,        /*!< 0x0F:正在等待固定路径执行结束 */
    SysstaObstaclePathDecele = 0x10,      /*!< 0x10:执行固定路径检测到障碍,减速前进 */
    SysstaObstaclePathStopMove = 0x11,    /*!< 0x11:执行固定路径遇到障碍暂停运动 */
    SysStaUnaleTargetPos = 0x12           /*!< 0x12:无法检测到目标地点 */
};

/*!
 * \brief The PosStaEnum enum 输入寄存器30002的定位状态
 */
enum PosStaEnum{
    PosStaNoStart = 0x01,             /*!< 0x01：定位未启动 */
    PosstaInit = 0x02,                /*!< 0x02：定位正在初始化 */
    PosStaPosSuccess = 0x03,          /*!< 0x03：定位成功 */
    PosstaReposition = 0x04,          /*!< 0x04：正在重定位 */
    PosstaPosWrongRestart = 0x05      /*!< 0x05：定位错误，需要重新启动定位 */
};

/*!
 * \brief The MotionActStaEnum enum 输入寄存器30010的运动状态
 */
enum MotionActStaEnum{
    MotionActStaInvalid = 0x00,         /*!< 0x00：无效状态 */
    MotionActStaNotMotion = 0x01,       /*!< 0x01：未运动 */
    MotionActStaRunning = 0x02,         /*!< 0x02：正在正常运动中*/
    MotionActStaPause = 0x03,           /*!< 0x03：手动暂停 */
    MotionActStaObstaclesSlow = 0x04,   /*!< 0x04：遇到障碍物减速运行 */
    MotionActStaobstaclesPause = 0x05   /*!< 0x05：遇到障碍物暂停运动 */
};

/*!
 * \brief The NavigationStaEnum enum 输入寄存器30011的导航任务状态
 */
enum NavigationStaEnum{
    NavigationStaInvalid = 0x00,       /*!< 0x00：无效状态 */
    NavigationStaWaitStart = 0x02,     /*!< 0x02：等待开始执行 */
    NavigationStaRunning = 0x03,       /*!< 0x03：正在执行 */
    NavigationStaPause = 0x04,         /*!< 0x04：暂停执行 */
    NavigationStaEnd = 0x05,           /*!< 0x05：执行结束 */
    NavigationStaCancel = 0x06         /*!< 0x06：正在取消 */
};

/*!
 * \brief The ActionStaEnum enum 输入寄存器30012的动作任务状态
 */
enum ActionStaEnum{
     ActionStaInvalid = 0x00,       /*!< 0x00：无效状态 */
     ActionStaWaitStart = 0x02,     /*!< 0x02：等待开始执行 */
     ActionStaRunning = 0x03,       /*!< 0x03：正在执行 */
     ActionStaPause = 0x04,         /*!< 0x04：暂停执行 */
     ActionStaaEnd = 0x05,           /*!< 0x05：执行结束 */
     ActionStaCancel = 0x06         /*!< 0x06：正在取消 */
};

/*!
 * \brief The OperationStaEnum enum 输入寄存器30016的操作状态
 */
enum OperationStaEnum{
    OperationStaNoUsed = 0x00,        /*!< 0x00：状态不可用 */
    OperationstaAuto = 0x01,          /*!< 0x01：自动控制模式 */
    OperationStaMannul = 0x02         /*!< 0x02：手动控制模式 */
};

/*!
 * \brief The BatteryStaEnum enum 输入寄存器30038的当前电池状态
 */
enum BatteryStaEnum{
    BatteryStaInvalid = 0x00,         /*!< 0x00：无效状态 */
    BatteryStaCharge = 0x02,          /*!< 0x02：正在充电 */
    BatteryStaNotCharge = 0x03        /*!< 0x03：未充电 */
};

/*!
 * \brief The MissionRunstaEnum enum 输入寄存器30099的Mission运动状态
 */
enum MissionRunStaEnum{
    MissionRunStaInvalid = 0x00,         /*!< 0x00：无效状态 */
    MissionRunStaNotStart = 0x02,        /*!< 0x02：任务在队列中，但是又还没有启动的状态 */
    MissionRunStaExecute = 0x03,         /*!< 0x03：正在执行 */
    MissionRunStaPause = 0x04,           /*!< 0x04：暂停执行 */
    MissionRunStaEnd = 0x05,             /*!< 0x05：执行结束 */
    MissionRunStaCancel = 0x06           /*!< 0x06：正在取消 */
};

/*!
 * \brief The MissionRunResEnum enum 输入寄存器30100的Mission执行结果
 */
enum MissionRunResEnum{
    MissionRunResInvalid = 0x00,     /*!< 0x00：无效状态 */
    MissionRunResSuccess = 0x01,     /*!< 0x01：任务执行成功 */
    MissionRunResCancel = 0x02,      /*!< 0x02：任务取消 */
    MissionRunResWrong = 0x03        /*!< 0x03：任务执行出错 */
};

/*!
 * \brief The MotionstaEnum enum 输入寄存器30113的运动状态
 */
enum MotionStaEnum{
    MotionStaInvalid = 0x00,        /*!< 0x00：无效状态 */
    MotionStaWaitExecute = 0x02,    /*!< 0x02：等待开始执行 */
    MotionStaExecute = 0x03,        /*!< 0x03：正在执行 */
    MotionStaPause = 0x04,          /*!< 0x04：暂停执行 */
    MotionStaRes = 0x05,            /*!< 0x05：执行结束 */
    MotionStaCancel = 0x06,         /*!< 0x06：正在取消 */
    MotionStaControl = 0x08         /*!< 0x08：交通管制 */
};

/*!
 * \brief The MobileTaskResEnum enum 输入寄存器30122的移动任务结果
 */
enum MobTaskResEnum{
    MobTaskResInvalid = 0x00,        /*!< 0x00：无效状态 */
    MobTaskResSuccess = 0x01,        /*!< 0x01：任务执行成功 */
    MobTaskResCancel = 0x02,         /*!< 0x02：任务取消 */
    MobTaskResWrong = 0x03           /*!< 0x03：任务执行出错 */
};

/*!
 * \brief The ActionTaskStaEnum enum 输入寄存器30129的动作任务状态
 */
enum ActionTaskStaEnum{
    ActionTaskStaInvalid = 0x00,        /*!< 0x00：无效状态 */
    ActionTaskStaWaitExecute = 0x02,    /*!< 0x02：等待开始执行 */
    ActionTaskStaExecute = 0x03,        /*!< 0x03：正在执行 */
    ActionTaskStaPause = 0x04,          /*!< 0x04：暂停执行 */
    ActionTaskStaRes = 0x05,            /*!< 0x05：执行结束 */
    ActionTaskStaCancel = 0x06          /*!< 0x06：正在取消 */
};

/*!
 * \brief The ActionTaskResEnum enum 输入寄存器30138的动作任务结果
 */
enum ActionTaskResEnum{
    ActionTaskResInvalid = 0x00,        /*!< 0x00：无效状态 */
    ActionTaskResSuccess = 0x01,        /*!< 0x01：任务执行成功 */
    ActionTaskResCancel = 0x02,         /*!< 0x02：任务取消 */
    ActionTaskResWrong = 0x03           /*!< 0x03：任务执行出错 */
};

//未使用该方法
struct B32DataType{
    uint16_t High16Bit;
    uint16_t Low16Bit;
    int32_t i32(){
        uint32_t val=High16Bit;
        val=val<<16;
        val+=Low16Bit;
        return (int32_t)val;
    };
    uint32_t u32(){
        uint32_t val=High16Bit;
        val=val<<16;
        val+=Low16Bit;
        return val;
    };
};

inline void handle32BitSwapFor3xStruct(QVector<uint16_t> &modbusValues, int offset = 0) {
    static const std::set<int> indicesOf32Bit = {
        2, 4, 6, 12, 24, 26, 40, 42, 44, 46, 56, 58, 60, 62, 65, 67,
        80, 82, 84, 86, 88, 96, 100, 113, 122, 129, 131, 133, 135, 138
    };

    for (int i = 0; i + 1 < modbusValues.size(); i += 2) {
        if (indicesOf32Bit.find(i + offset) != indicesOf32Bit.end()) {
            std::swap(modbusValues[i], modbusValues[i + 1]);
        }
    }
}

/*!
 * \brief The SrosAgvMdbOd_3xStruct struct 按手册实现输入寄存器（只读）对象字典
 */
struct SrosAgvMdbOd_3xStruct{
    uint16_t sys_sta;                 /*!< 30001，系统状态，对应enum SysStaEnum \n
                                        0x01：系统正在初始化\n
                                        0x02: 系统空闲\n
                                        0x03: 系统出错\n
                                        0x04: 正在启动定位\n
                                        0x05: 导航正在初始化\n
                                        0x06: 导航正在寻路\n
                                        0x07: 正在等待到达目标位置\n
                                        0x08: 检测到障碍,减速\n
                                        0x09: 导航正在重新寻路\n
                                        0x0A: 遇到障碍暂停运动\n
                                        0x0B: 无法抵达目标位置\n
                                        0x0E: 正在初始化执行固定路径\n
                                        0x0F: 正在等待固定路径执行结束\n
                                        0x10: 执行固定路径检测到障碍,减速前进\n
                                        0x11: 执行固定路径遇到障碍暂停运动\n
                                        0x12: 无法检测到目标站点\n */
    uint16_t pos_sta;                 /*!< 30002，定位状态，enum PosStaEnum \n
                                        0x01：定位未启动\n
                                        0x02：定位正在初始化\n
                                        0x03：定位成功\n
                                        0x04：正在重定位\n
                                        0x05：定位错误，需要重新启动定位\n */
    int32_t pos_x;                    /*!< 30003 - 30004，位姿x，单位（毫米）*/
    int32_t pos_y;                    /*!< 30005 - 30006，位姿y，单位（毫米）*/
    int32_t pos_yaw;                  /*!< 30007 - 30008，位姿yaw，单位（弧度*1000）*/
    uint16_t pos_lev;                 /*!< 30009，位姿置信度，单位0.01% */
    uint16_t motion;                  /*!< 30010，运动状态 */
    uint16_t navigation_status;       /*!< 30011，导航任务状态 */
    uint16_t action_status;           /*!< 30012，动作任务状态 */
    uint32_t action_result;           /*!< 30013 - 30014，动作任务结果值 */
    uint16_t station_num;             /*!< 30015，当前站点编号 */
    uint16_t operation_sta;           /*!< 30016，操作状态，enum OperationStaEnum \n
                                        0x00：状态不可用\n
                                        0x01：自动控制模式\n
                                        0x02：手动控制模式\n */
    int16_t speed_lineX;              /*!< 30017，x方向线速度，单位mm/s */
    int16_t speed_lineY;              /*!< 30018，y方向线速度，单位mm/s */
    int16_t speed_angular;            /*!< 30019，角速度，单位(1/1000)rad/s */
    uint16_t resvd_1;                 /*!< 30020 */
    uint16_t state_DI;                /*!< 30021，DI状态 */
    uint16_t state_DO;                /*!< 30022，DO状态 */
    uint16_t resvd_2[2];              /*!< 30023 - 30024 */
    uint32_t hardware_error;          /*!< 30025 - 30026，硬件错误码 */
    uint32_t lastsys_error;           /*!< 30027 - 30028，系统上一次错误 */
    uint16_t resvd_3[4];              /*!< 30029 - 30032 */
    uint16_t battery_voltage;         /*!< 30033，电池电压，单位mV */
    int16_t battery_current;          /*!< 30034，电池电流，单位mA（负数为充电电流） */
    int16_t battery_temp;             /*!< 30035，电池温度，单位°C */
    uint16_t battery_usedtime;        /*!< 30036，电池预计使用时间，单位分钟 */
    uint16_t battery_percentage;      /*!< 30037，当前电量百分比，[1,100] */
    uint16_t battery_state;           /*!< 30038，当前电池的状态，enum BatteryStaEnum \n
                                        0x00：无效状态\n
                                        0x02：正在充电\n
                                        0x03：未充电\n */
    uint16_t cycles_num;              /*!< 30039，电池循环次数，电池充放电循环使用了的次数 */
    uint16_t battery_capacity;        /*!< 30040，电池标称容量，单位mAh */
    uint32_t sport_mile;              /*!< 30041 - 30042，运动总里程，单位m */
    uint32_t total_time;              /*!< 30043 - 30044，开机总时间，单位s */
    uint32_t total_num;               /*!< 30045 - 30046，开机总次数，单位次 */
    uint32_t current_systime;         /*!< 30047 - 30048，系统当前时间，Linux时间戳 */
    uint16_t comm_ip_1;               /*!< 30049，IP.1，对外通信IP地址1 */
    uint16_t comm_ip_2;               /*!< 30050，IP.2，对外通信IP地址2 */
    uint16_t comm_ip_3;               /*!< 30051，IP.3，对外通信IP地址3 */
    uint16_t comm_ip_4;               /*!< 30052，IP.4，对外通信IP地址4 */
    uint16_t sys_major_ver_num;                /*!< 30053，系统主版本号 */
    uint16_t sys_minor_ver_num;                /*!< 30054，系统次版本号 */
    uint16_t sys_revision_num;                 /*!< 30055，系统修订版本号 */
    uint16_t resvd_4;                          /*!< 30056 */
    int32_t pgv_ID;                            /*!< 30057 - 30058，下视PGV扫描到的二维码ID \n
                                                    需有下视pgv*/
    int32_t pgv_x;                             /*!< 30059 - 30060，下视PGV扫描到的二维码x \n
                                                    需有下视pgv*/
    int32_t pgv_y;                             /*!< 30061 - 30062，下视PGV扫描到的二维码y \n
                                                    需有下视pgv*/
    int32_t pgv_yaw;                           /*!< 30063 - 30064，下视PGV扫描到的二维码yaw \n
                                                    需有下视pgv*/
    uint16_t encode_2byte_map_name;            /*!< 30065，当前地图名的前两个字节编码 */
    int32_t ob_cur_mobile_task_num;            /*!< 30066 - 30067，当前移动任务编号【废弃】 */
    int32_t ob_cur_action_task_num;            /*!< 30068 - 30069，当前动作任务编号【废弃】 */
    uint16_t sys_cur_volume;                   /*!< 30070，当前系统音量，1-100 */
    uint16_t resvd_5[10];                      /*!< 30071 - 30080 */
    uint32_t hardware_error_code_1;            /*!< 30081 - 30082，硬件错误码1 */
    uint32_t hardware_error_code_2;            /*!< 30083 - 30084，硬件错误码1 */
    uint32_t hardware_error_code_3;            /*!< 30085 - 30086，硬件错误码1 */
    uint32_t hardware_error_code_4;            /*!< 30087 - 30088，硬件错误码1 */
    uint32_t hardware_error_code_5;            /*!< 30089 - 30090，硬件错误码1 */
    uint16_t resvd_6[6];                       /*!< 30091 - 30096 */
    uint32_t cur_running_mission_ID;           /*!< 30097 - 30098，当前正在运行的mission id */
    uint16_t mission_state;                    /*!< 30099，Mission运行状态，enum MissionRunstaEnum \n
                                                    0x00：无效状态\n
                                                    0x02：任务在队列中，但是又还没有启动的状态\n
                                                    0x03：正在执行\n
                                                    0x04：暂停执行\n
                                                    0x05：执行结束\n
                                                    0x06：正在取消\n */
    uint16_t mission_result;                   /*!< 30100，Mission执行结果，enum MissionRunResEnum \n
                                                    0x00：无效状态\n
                                                    0x01：任务执行成功\n
                                                    0x02：任务取消\n
                                                    0x03：任务执行出错\n */
    uint32_t mission_error_code;               /*!< 30101 - 30102，Mission错误码 \n */
    uint16_t resvd_7[10];                      /*!< 30103 - 30112 */
    uint16_t motion_state;                     /*!< 30113，运动状态，enum MotionstaEnum \n
                                                    0x00：无效状态\n
                                                    0x02：等待开始执行\n
                                                    0x03：正在执行\n
                                                    0x04：暂停执行\n
                                                    0x05：执行结束\n
                                                    0x06：正在取消\n
                                                    0x08：交通管制\n */
    int32_t current_move_task_no;              /*!< 30114 - 30115，当前移动任务no */
    uint16_t current_move_task_target_site;    /*!< 30116，当前移动任务目标站点 */
    uint16_t current_path_number;              /*!< 30117，当前路径编号，移动任务运行过程中有效 */
    uint16_t resvd_8[4];                       /*!< 30118 - 30121 */
    uint16_t move_task_result;                 /*!< 30122，移动任务结果，enum MobileTaskResEnum \n
                                                    0x00：无效状态\n
                                                    0x01：任务执行成功\n
                                                    0x02：任务取消\n
                                                    0x03：任务执行出错\n */
    uint32_t move_task_result_value;           /*!< 30123 - 30124，移动任务结果值 \n */
    uint16_t resvd_9[4];                      /*!< 30125 - 30128 */
    uint16_t action_task_status;               /*!< 30129，动作任务状态，enum ActionTaskStaEnum \n
                                                    0x00：无效状态\n
                                                    0x02：等待开始执行\n
                                                    0x03：正在执行\n
                                                    0x04：暂停执行\n
                                                    0x05：执行结束\n
                                                    0x06：正在取消\n */
    int32_t current_action_task_no;            /*!< 30130 - 30131，当前动作任务no */
    int32_t current_action_task_id;            /*!< 30132 - 30133，当前动作任务ID */
    int32_t current_action_task_param0;        /*!< 30134 - 30135，当前动作任务参数0 */
    int32_t current_action_task_param1;        /*!< 30136 - 30137，当前动作任务参数1 */
    uint16_t action_task_result;               /*!< 30138，当前动作任务结果，enum ActionTaskResEnum \n
                                                    0x00：无效状态\n
                                                    0x01：任务执行成功\n
                                                    0x02：任务取消\n
                                                    0x03：任务执行出错\n */
    int32_t action_task_result_value;          /*!< 30139 - 30140，当前动作任务结果值 */
    uint16_t resvd_10[10];                 /*!< 30141 - 30150 */
    int16_t iron_top_lifting_mechanism_height; /*!< 30151，获取铁安顶升机构高度 */
};

/*!
 * \brief The SetObsStraEnum enum 保持寄存器40016的设置避障策略
 * 注：设置避障策略只是暂时保存在modbus模块中，所有的移动任务都用这个避障策略。
 * 同理在Matrix上显示的避障策略也只是保存在Matrix上的，所以统一时刻两处的臂章策略可能不一样。
 */
enum SetObsStraEnum{
    SetObsStraPauseMove = 0x01,      /*!< 0x01：暂停运动直至障碍消失 */
    SetObsStraReplan = 0x02,         /*!< 0x02：重新规划路径绕过障碍 */
    SetObsStraNoavoid = 0x10         /*!< 0x10：不避障（可能导致事故，谨慎使用，自由导航有效 */
};

inline void handle32BitSwapFor4xStruct(QVector<uint16_t> &modbusValues, int offset = 0) {
    static const std::set<int> indicesOf32Bit = { 0, 2, 4, 8, 10, 12, 48, 50, 52, 56, 58, 60, 62, 65, 69, 71, 73, 75, 96 };

    for (int i = 0; i + 1 < modbusValues.size(); i += 2) {
        if (indicesOf32Bit.find(i + offset) != indicesOf32Bit.end()) {
            std::swap(modbusValues[i], modbusValues[i + 1]);
        }
    }
}

/*!
 * \brief The SrosAgvMdbOd_4xStruct struct 按手册实现保持寄存器（只写）对象字典
 */
struct SrosAgvMdbOd_4xStruct{
    int32_t passpos_x;               /*!< 40001 - 40002，通过位姿定位x，单位（毫米），必须与40003/40005一次性设置 */
    int32_t passpos_y;               /*!< 40003 - 40004，通过位姿定位y，单位（毫米），必须与40001/40005一次性设置 */
    int32_t passpos_yaw;             /*!< 40005 - 40006，通过位姿定位yaw，单位（1/1000）rad，必须与40001/40003一次性设置 */
    uint16_t pass_station;           /*!< 40007，通过站点定位 */
    uint16_t resvd_1;                /*!< 40008 */
    int32_t auto_move_to_x;          /*!< 40009 - 40010, 自主导航到位姿x，与40011 -40014一次性设置 */
    int32_t auto_move_to_y;          /*!< 40011 - 40012, 自主导航到位姿y */
    int32_t auto_move_to_yaw;        /*!< 40013 - 40014, 自主导航到位姿yaw */
    uint16_t navigate_station;       /*!< 40015，自主导航到站点，此接口没有设置任务编号，默认ID为0 */
    int16_t set_obstacle_strategy;   /*!< 40016，设置避障策略\n
                                        0x00：暂停运动直至障碍消失\n
                                        0x02：重新规划路径绕过障碍\n
                                        0x10：不避障（可能导致事故，谨慎使用，自由导航有效）\n */

    uint16_t action_task_id_deprecated;         /*!< 40017，执行动作任务ID【废弃】 \n
                                                     必须一次性设置（此接口没有设置任务编号所以默认ID为0） */
    uint16_t action_task_param0_deprecated;     /*!< 40018，执行动作任务参数0【废弃】 \n
                                                     必须一次性设置（此接口没有设置任务编号所以默认ID为0） */
    uint16_t action_task_param1_deprecated;     /*!< 40019，执行动作任务参数1【废弃】 \n
                                                     必须一次性设置（此接口没有设置任务编号所以默认ID为0） */
    uint16_t resvd_2[2];                        /*!< 40020 - 40021 */
    int16_t manual_control_vx;                  /*!< 40022，手动控制车辆以Vx线速度运行，int16_t \n
                                                     单位mm/s（前进为正，后退为负）\n
                                                     必须一次性设置；\n
                                                     需要在手动模式才生效；\n
                                                     每次只执行100ms，若要连续运行需要不间断发送 */
    int16_t manual_control_vy_reserved;         /*!< 40023，手动控制车辆以Vy线速度运行（保留），单位mm/s \n
                                                     单位mm/s（前进为正，后退为负）\n
                                                     必须一次性设置；\n
                                                     需要在手动模式才生效；\n
                                                     每次只执行100ms，若要连续运行需要不间断发送 */
    int16_t manual_control_w;                   /*!< 40024，手动控制车辆以w角速度运行，单位(1/1000)rad/s（向左边为正，向右为负） \n
                                                     单位mm/s（前进为正，后退为负）\n
                                                     必须一次性设置；\n
                                                     需要在手动模式才生效；\n
                                                     每次只执行100ms，若要连续运行需要不间断发送 */
    uint16_t resvd_3;                           /*!< 40025 */
    uint16_t speed_level;                       /*!< 40026，设置速度级别，范围：[1, 100] */
    uint16_t current_station;                   /*!< 40027，设置当前站点 */
    uint16_t speaker_volume;                    /*!< 40028，设置扬声器音量，范围：[1, 100] */
    uint16_t current_map;                       /*!< 40029，设置当前地图 \n
                                                     1. 取需要设置地图名称字符串的前两个字节 \n
                                                     2. 若存在多张地图字符串的前两个字节相同，则按照字符排序，取第一张地图 \n
                                                     3. 建议用此功能时将地图名称都命名为纯ASCII字符形式 \n
                                                     例如：\n
                                                     1. 需要将当前地图设置为：“12楼地图”，此处设置的值为：0x3132 \n
                                                     2. 若存在两张地图名分别为：“55a”和“55aa”，当设置0x3535时，设置的当前地图为：“55a” */
    uint16_t gpio_output_value;                 /*!< 40030，设置GPIO output的值，必须一次性设置 */
    uint16_t gpio_output_mask;                  /*!< 40031，设置GPIO output的掩码，硬件暂时不支持掩码，所以掩码被强制设置为0xFFFF，必须一次性设置 */
    uint16_t resvd_4;                           /*!< 40032 */
    uint16_t mission_general_register_0;        /*!< 40033，mission中的通用寄存器0 */
    uint16_t mission_general_register_1;        /*!< 40034，mission中的通用寄存器1 */
    uint16_t mission_general_register_2;        /*!< 40035，mission中的通用寄存器2 */
    uint16_t mission_general_register_3;        /*!< 40036，mission中的通用寄存器3 */
    uint16_t mission_general_register_4;        /*!< 40037，mission中的通用寄存器4 */
    uint16_t mission_general_register_5;        /*!< 40038，mission中的通用寄存器5 */
    uint16_t mission_general_register_6;        /*!< 40039，mission中的通用寄存器6 */
    uint16_t mission_general_register_7;        /*!< 40040，mission中的通用寄存器7 */
    uint16_t resvd_5[8];                        /*!< 40041 - 40048 */
    int32_t force_pose_x;                       /*!< 40049 - 40050，通过位姿强制定位x，单位（毫米），必须一次性设置 */
    int32_t force_pose_y;                       /*!< 40051 - 40052，通过位姿强制定位y，单位（毫米），必须一次性设置 */
    int32_t force_pose_yaw;                     /*!< 40053 - 40054，通过位姿强制定位yaw，单位(1/1000)rad，必须一次性设置 */
    uint16_t resvd_6[2];                        /*!< 40055 - 40056 */
    int32_t nav_move_to_pose_task_num;          /*!< 40057 - 40058，自主导航移动到位姿任务编号，必须一次性设置（和40009的效果是一样的，但是这个接口可以设置任务编号） */
    int32_t nav_move_to_pose_x;                 /*!< 40059 - 40060，自主导航移动到位姿x，单位（毫米），必须一次性设置（和40009的效果是一样的，但是这个接口可以设置任务编号） */
    int32_t nav_move_to_pose_y;                 /*!< 40061 - 40062，自主导航移动到位姿y，单位（毫米），必须一次性设置（和40009的效果是一样的，但是这个接口可以设置任务编号） */
    int32_t nav_move_to_pose_yaw;               /*!< 40063 - 40064，自主导航移动到位姿yaw，单位(1/1000)rad，必须一次性设置（和40009的效果是一样的，但是这个接口可以设置任务编号） */
    uint16_t resvd_7;                           /*!< 40065 */
    int32_t nav_move_to_station_task_id;        /*!< 40066 - 40067，自主导航移动到站点任务编号，必须一次性设置（和40015的效果是一样的，但是这个接口可以设置任务编号）*/
    uint16_t nav_move_to_station;               /*!< 40068，自主导航移动到站点，必须一次性设置（和40015的效果是一样的，但是这个接口可以设置任务编号）*/
    uint16_t resvd_8;                           /*!< 40069 */
    int32_t execute_action_task_num;            /*!< 40070 - 40071，执行动作任务编号，必须一次性设置（和40017的效果是一样的，但是这个接口可以设置任务编号） */
    int32_t execute_action_task_ID;             /*!< 40072 - 40073，执行动作任务ID，必须一次性设置（和40017的效果是一样的，但是这个接口可以设置任务编号） */
    int32_t execute_action_param0;              /*!< 40074 - 40075，执行动作任务参数0，必须一次性设置（和40017的效果是一样的，但是这个接口可以设置任务编号） */
    int32_t execute_action_param1;              /*!< 40076 - 40077，执行动作任务参数1，必须一次性设置（和40017的效果是一样的，但是这个接口可以设置任务编号） */
    uint16_t resvd_9[19];                       /*!< 40078 - 40096 */
    uint32_t execute_mission_task;              /*!< 40097 - 40098，执行mission任务 \n
                                                     Matrix上能看到mission对应的ID \n
                                                     写一次此寄存器，将会将一个任务加入mission队列，推荐modbus用户mission队列不要超过1，若超过1个时，\n
                                                     modbus拿不到mission的结果，因为上一个结果会被覆盖掉。 */
};

#pragma pack(pop)


#endif // SROSAGVMDBOD_H
