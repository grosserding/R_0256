/**
 * @file chassis_driver.h
 * @author your name (you@domain.com)
 * @brief 单臂移动底盘通讯接口
 * @version 0.1
 * @date 2025-06-29
 *
 * @copyright Copyright (c) 2025
 *
 */

#include <stdio.h>
#include <stdint.h>
#include "ds402joint.h"

#define CHASSIS_MOTOR_NUM 2
#define RGBW_NUM 4

/**
 * @brief
 *
 */
class chassis_driver{
public:

    chassis_driver();

    struct motorDriverInputRegs{
        float refPos;
        float refVel;
        int16_t refCurr;
        uint8_t mode;
        uint32_t profAcc;
        uint32_t profVel;
    };
    motorDriverInputRegs motorInput[2];

    uint32_t a_RGBWInput[RGBW_NUM];///< RGBW Control

    uint16_t Contactor; ///< Charging Contactor


    struct motorDriverOutputRegs{

        float pos;
        float vel;
        int16_t curr;
        uint16_t err;
        uint16_t sta;
        uint16_t gpio;
    };
     motorDriverOutputRegs motorOutput[2];

    struct BMSOutputReg
    {
       union{
       uint8_t byte[4];
       uint32_t word;
       }batStus;
        int16_t current;
        uint16_t maxVol;
        uint16_t minVol;
        uint16_t totalVol;
        int8_t maxTemp;
        int8_t minTemp;
        uint16_t cycles;
        uint16_t curBattery;///<current battery
        uint16_t totalBattery;///<total battery
        uint8_t switchState;///
        uint8_t reserved;
    };

    BMSOutputReg BMS_Output;

    struct BMSLeadAcidOutputReg
    {
        uint8_t index;
        uint8_t curPctofBattary;
        uint16_t totalVol;
        uint32_t curBattary;
        uint32_t current;
        uint32_t leftTime;
    };
    BMSLeadAcidOutputReg bms_LeadAcidOutput;

    uint32_t a_RGBWOutput[RGBW_NUM];///< RGBW Status


    struct midMotorReg
    {
        float tgtVl;
        float tgtVr;
        float actVl;
        float actVr;
        float velScale;
    };
    midMotorReg midReg;

    uint16_t quickStop;///<急停标志
    uint16_t collisionF;///<碰撞条碰撞标志
    uint16_t collisionB;
    uint16_t inputBootKey;///<开机标志



    void init();

    void preLoop();
    void aftLoop();

    void end();
private:
    uint8_t initStep;
    uint8_t waitcnt;
};
