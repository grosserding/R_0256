/* ****************************************************
 * \copyright (C)2023,CETC。
 * \file b03rosinterface.cpp
 * \brief 运动控制软件配置项
 * \see R/RH170G001B03.SSD  软件概要设计说明 V0.0.0
 * \author Huanghao
 * \date 2023/12/16
 * \version 0.0.0 尚未正式提交
 * \history1
 * ***************************************************/
#include "ds402joint.h"
#include "string.h"
#include <QDebug>
DS402Joint::DS402Joint()
{

}

void DS402Joint::init()
{
    memset(&input,0,sizeof(DS402JointInput));
    memset(&output,0,sizeof (DS402JointOutput));

    m_hasBeenEnabled=false;
}
#define M_PI (3.1415926f)
#define M_2PI (6.2831852f)

void DS402Joint::aftLoop()
{
    //Control effort
    m_staword.all=input.Obj604100Staword;
    float outputPos =input.Obj606400PosActVal/m_cfg.gearRatio/m_cfg.encReslo*M_2PI;
    float outputVel =input.tgtVel;
    float outputTorq = input.tgtTorq;

    output.actPos=input.Obj606400PosActVal/m_cfg.gearRatio/m_cfg.encReslo*M_2PI;
    output.actVel=input.Obj606CVelActVal/m_cfg.gearRatio/m_cfg.encReslo*M_2PI;
    output.actTorq=input.Obj607700CurrActVal*m_cfg.kT*m_cfg.gearRatio/1000.0f*m_cfg.drvContCurrent;

    //Limit norm
    if(input.tgtTorq>m_cfg.maxTorq){
        input.tgtTorq=m_cfg.maxTorq;
    }else if(input.tgtTorq<-m_cfg.maxTorq){
        input.tgtTorq=-m_cfg.maxTorq;
    }
    if(input.tgtPos>m_cfg.maxPos){
        input.tgtPos=m_cfg.maxPos;
    }else if(input.tgtPos<m_cfg.minPos){
        input.tgtPos=m_cfg.minPos;
    }
    if(input.tgtVel>m_cfg.maxVel){
        input.tgtVel=m_cfg.maxVel;
    }else if(input.tgtVel<-m_cfg.maxVel){
        input.tgtVel=-m_cfg.maxVel;
    }
    if(input.kd>1000.0f){
        input.kd=1000.0f;
    }else if(input.kd<-1000.0f){
        input.kd=-1000.0f;
    }
    if(input.kp>5000.0f){
        input.kp=5000.0f;
    }else if(input.kp<-5000.0f){
        input.kp=-5000.0f;
    }

    DS402JointWorkMode ds402Mode=Encoder;
    //扩展模式映射到ds402Mode普通模式
    switch(input.workMode){
        case MitMixMode:
        case ProfileTorque:
            ds402Mode=ProfileTorque;
            break;
        case NoInterplorCyclicSyncPosition:
        case CyclicSyncPosition:
            ds402Mode=CyclicSyncPosition;
            break;
        case ProfilePosition:
            ds402Mode=ProfilePosition;
            break;
        default:
            ds402Mode=Encoder;
            break;
    }

    //Check feedback position
    if((output.actPos>m_cfg.maxPos)||(output.actPos<m_cfg.minPos)){
        output.ready=false;
//        qDebug()<<"Joint position limitation triggered , disable driver";
        input.enable=false;
    }
    if(input.enable){
        if(m_staword.op_enabled||m_hasBeenEnabled){
//            enabled=true;
            //Operating
            m_ctrlword.all=0x0F;
            if(m_workMode!=ds402Mode){
                output.ready=false;
                output.Obj607A00TgtPos=input.Obj606400PosActVal;
                //Temply not use
//                output.Obj606000ModeOfOp=input.workMode;
            }
            if((ds402Mode==CyclicSyncPosition)||(ds402Mode==ProfilePosition)){
                //Position slope
                m_workMode=ds402Mode;
                if(output.ready){
                    if(input.workMode==CyclicSyncPosition){
                        //位置周期同步模式下，默认做S规划和插补，限制速度和加速度
                        //Vel limit
                        m_lastOutputPos=output.Obj607A00TgtPos/m_cfg.gearRatio/m_cfg.encReslo*M_2PI;
                        //Cal dec distence
//                         m_lastVelPlan=input.Obj606CVelActVal/m_cfg.gearRatio/m_cfg.encReslo*M_2PI;
                        float decDistence=1.0*m_lastVelPlan*m_lastVelPlan/m_cfg.accLmt;
                        if(input.tgtPos>(m_lastOutputPos+0.00001f)){
                            if(m_lastVelPlan>0){
                                if(input.tgtPos>(m_lastOutputPos+decDistence)){
                                    if(m_lastVelPlan<m_cfg.maxVel){
                                        m_lastVelPlan+=m_cfg.accLmt*m_dt;
                                    }
                                }else{
                                    m_lastVelPlan-=m_cfg.accLmt*m_dt;
                                }
                            }else if(m_lastVelPlan<=0){
                                m_lastVelPlan+=m_cfg.accLmt*m_dt;
                            }
                            outputPos=m_lastOutputPos+m_lastVelPlan*m_dt;
                        }else if(input.tgtPos<(m_lastOutputPos-0.00001f)){
                            if(m_lastVelPlan<0){
                                if(input.tgtPos<(m_lastOutputPos-decDistence)){
                                    if(m_lastVelPlan>-m_cfg.maxVel){
                                        m_lastVelPlan-=m_cfg.accLmt*m_dt;
                                    }
                                }else{
                                    m_lastVelPlan+=m_cfg.accLmt*m_dt;
                                }
                            }else if(m_lastVelPlan>=0){
                                m_lastVelPlan-=m_cfg.accLmt*m_dt;
                            }
                            outputPos=m_lastOutputPos+m_lastVelPlan*m_dt;
                        }else{
                            m_lastVelPlan=0;
                            outputPos=input.tgtPos;
                        }
                        if((m_lastVelPlan>0.01f)|(m_lastVelPlan<-0.01f)){
                            qDebug()<<"Vel plan is :"<<m_lastVelPlan  << "Dec distence :" <<decDistence;
                        }
                    }else{
                        //无需插补的位置周期同步模式和轮廓位置模式，未做速度和加速度限制
                        outputPos=input.tgtPos;
                        if(input.workMode==ProfilePosition){
                            m_ctrlword.change_setpoint_imd=1;
                            m_ctrlword.en_intepl=!m_ctrlword.en_intepl;
                        }
                    }
                }else{
                    //Vel limit pre move
                    m_lastOutputPos=output.Obj607A00TgtPos/m_cfg.gearRatio/m_cfg.encReslo*M_2PI;
                    //Cal dec distence
//                     m_lastVelPlan=input.Obj606CVelActVal/m_cfg.gearRatio/m_cfg.encReslo*M_2PI;
                    float decDistence=0.5*m_lastVelPlan*m_lastVelPlan/m_cfg.accLmt;
                    if(input.tgtPos>(m_lastOutputPos+0.0001f)){
                        if(m_lastVelPlan>0){
                            if(input.tgtPos>(m_lastOutputPos+decDistence)){
                                if(m_lastVelPlan<m_cfg.preMoveVel){
                                    m_lastVelPlan+=m_cfg.accLmt*m_dt;
                                }
                            }else{
                                m_lastVelPlan-=m_cfg.accLmt*m_dt;
                            }
                        }else if(m_lastVelPlan<=0){
                            m_lastVelPlan+=m_cfg.accLmt*m_dt;
                        }
                        outputPos=m_lastOutputPos+m_lastVelPlan*m_dt;
                    }else if(input.tgtPos<(m_lastOutputPos-0.0001f)){
                        if(m_lastVelPlan<0){
                            if(input.tgtPos<(m_lastOutputPos-decDistence)){
                                if(m_lastVelPlan>-m_cfg.preMoveVel){
                                    m_lastVelPlan-=m_cfg.accLmt*m_dt;
                                }
                            }else{
                                m_lastVelPlan+=m_cfg.accLmt*m_dt;
                            }
                        }else if(m_lastVelPlan>=0){
                            m_lastVelPlan-=m_cfg.accLmt*m_dt;
                        }
                        outputPos=m_lastOutputPos+m_lastVelPlan*m_dt;
                    }else{
                        m_lastVelPlan=0;
                        outputPos=input.tgtPos;
                        output.ready=true;
                    }
//                    qDebug()<<"Vel plan is :"<<m_lastVelPlan  << "Dec distence :" <<decDistence;
                }
                if(ds402Mode==ProfilePosition){
                    //Flip
                    m_setPoint=!m_setPoint;
                    m_ctrlword.all=m_setPoint?0x3F:0x0F;
                }
            }else if(ds402Mode==ProfileTorque){
                m_workMode=ds402Mode;
                if(input.workMode==ProfileTorque){
                    output.ready=true;
                    outputTorq=input.tgtTorq;
                    // m_workMode=ProfileTorque;
    //                output.Obj606000ModeOfOp=CyclicSyncTorque;
                }else if(input.workMode==MitMixMode){
                    output.ready=true;
                    outputTorq=input.tgtTorq+(input.tgtPos-output.actPos)*input.kp+(input.tgtVel-output.actVel)*input.kd;
    //                output.Obj606000ModeOfOp=CyclicSyncTorque;
                    // m_workMode=ProfileTorque;
                }
            }
        }else if(m_staword.fault){
            //State Transition 15
            output.ready=false;
            m_ctrlword.all=0;
            m_ctrlword.fault_reset=1;
        }else{
            output.ready=false;
            if(m_workMode!=ds402Mode){
                m_workMode=ds402Mode;
            }
            outputPos=input.Obj606400PosActVal/m_cfg.gearRatio/m_cfg.encReslo*M_2PI;
            //Driver enable control
            if(m_staword.swited_on){
                if((m_workMode==CyclicSyncPosition)||(m_workMode==ProfilePosition)){
                    //State Transition 4: SWITCHED ON => OPERATION ENABLE
                    m_ctrlword.all=0;
                    m_ctrlword.en_op=1;
                    m_ctrlword.en_volt=1;
                    m_ctrlword.swit_on=1;
                    m_ctrlword.n_estop=1;
                }else if(m_workMode==ProfileTorque){
                    m_ctrlword.all=0;
                    m_ctrlword.en_op=1;
                    m_ctrlword.en_volt=1;
                    m_ctrlword.swit_on=1;
                    m_ctrlword.n_estop=1;
                }
            }else if(m_staword.resdy2_switon){
                //State Transition 3: READY TO SWITCH ON => SWITCHED ON
                m_ctrlword.all=0;
                m_ctrlword.en_volt=1;
                m_ctrlword.n_estop=1;
                m_ctrlword.swit_on=1;
            }else if(m_staword.switon_disabled){
                //State Transition 2: SWITCH ON DISABLED => READY TO SWITCH ON
                m_ctrlword.all=0;
                m_ctrlword.en_volt=1;
                m_ctrlword.n_estop=1;
            }
        }
    }else{
//        qDebug()<<"Input disabled";
        m_ctrlword.all=0;
    }

    //Limit norm
    if(outputTorq>m_cfg.maxTorq){
        outputTorq=m_cfg.maxTorq;
    }else if(outputTorq<-m_cfg.maxTorq){
        outputTorq=-m_cfg.maxTorq;
    }
    if(outputPos>m_cfg.maxPos){
        outputPos=m_cfg.maxPos;
    }else if(outputPos<m_cfg.minPos){
        outputPos=m_cfg.minPos;
    }
    if(outputVel>m_cfg.maxVel){
        outputVel=m_cfg.maxVel;
    }else if(outputVel<-m_cfg.maxVel){
        outputVel=-m_cfg.maxVel;
    }

    m_lastOutputPos=outputPos;
    if(m_workMode==MitMixMode){
        output.Obj606000ModeOfOp=ProfileTorque;
    }else if((m_workMode==CyclicSyncPosition)||(m_workMode==ProfileTorque)){
        output.Obj606000ModeOfOp=m_workMode;
    }else{
        output.Obj606000ModeOfOp=0;
    }

    output.Obj607200MaxTorq=m_cfg.maxTorq/m_cfg.kT/m_cfg.gearRatio*1000.0f/m_cfg.drvContCurrent;
    output.Obj604000Ctrlword=m_ctrlword.all;
    output.Obj607100TgtTorq=outputTorq/m_cfg.kT/m_cfg.gearRatio*1000.0f/m_cfg.drvContCurrent;
    output.Obj60FF00TgtVel=outputVel*m_cfg.gearRatio*m_cfg.encReslo/M_2PI;
    output.Obj607A00TgtPos=outputPos*m_cfg.gearRatio*m_cfg.encReslo/M_2PI;

//    qDebug()<<"Com Ready"<<input.comReady<<"   OP Enable "<<m_staword.op_enabled<<"   Mode "<<input.Obj606100ModeOfOpDisp <<"  Target Mode "<<output.Obj606000ModeOfOp;
//    qDebug()<<"StaWord"<<input.Obj604100Staword<<"   CtrlWord"<<output.Obj604000Ctrlword<<"  Current Pos "<<input.Obj606400PosActVal<<"   Target Pos "<<output.Obj607A00TgtPos;
}

//void DS402Joint::cvtData_cmd2ds402()
//{

//}

void DS402Joint::preLoop()
{
    //Not convert here
    output.actPos=input.Obj606400PosActVal/m_cfg.gearRatio/m_cfg.encReslo*M_2PI;
    output.actVel=input.Obj606CVelActVal/m_cfg.gearRatio/m_cfg.encReslo*M_2PI;
    output.actTorq=input.Obj607700CurrActVal*m_cfg.kT*m_cfg.gearRatio/1000.0f*m_cfg.drvContCurrent;
}
