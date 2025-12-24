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
#include "ecmaster.h"

ECMaster::ECMaster(QObject *parent) : QObject(parent)
{

}

bool ECMaster::loadCfg(QString a_CfgFileName, uint8_t a_devInd)
{
    Q_UNUSED(a_CfgFileName)
    Q_UNUSED(a_devInd)
    //Try to decode config file here
    return false;
}

bool ECMaster::loadCfg(ECNetCfg &a_ecNetCfg, uint8_t a_devInd)
{
    Q_UNUSED(a_ecNetCfg)
    Q_UNUSED(a_devInd)
    return false;
}

bool ECMaster::init()
{
    return false;
}

bool ECMaster::preLoop()
{
    return false;
}

bool ECMaster::aftLoop()
{
    return false;
}


void ECMaster::stop()
{

}

bool ECMaster::ready()
{
    return false;
}

QVariant ECMaster::readPdo(uint8_t a_masterId, uint8_t a_devInd, uint16_t a_objInd, uint16_t a_objSubInd)
{
    uint64_t t_ObjMapId=(uint64_t)(a_masterId)*0x100000000+
            (uint64_t)a_devInd*0x1000000+
            (uint64_t)a_objInd*0x100+
            (uint64_t)a_objSubInd;
    return readPdo(t_ObjMapId);
}

QVariant ECMaster::readPdo(uint64_t a_PdoId)
{
    Q_UNUSED(a_PdoId)
    QVariant t_retVal(QVariant::Invalid);
    return t_retVal;
}

bool ECMaster::writePdo(uint8_t a_masterId, uint8_t a_devInd, uint16_t a_objInd, uint16_t a_objSubInd,const QVariant &a_val)
{
    uint64_t t_ObjMapId=(uint64_t)(a_masterId)*0x100000000+
            (uint64_t)a_devInd*0x1000000+
            (uint64_t)a_objInd*0x100+
            (uint64_t)a_objSubInd;
    return writePdo(t_ObjMapId,a_val);
}

bool ECMaster::writePdo(uint64_t a_PdoId,const QVariant &a_val)
{
    Q_UNUSED(a_PdoId)
    Q_UNUSED(a_val)
    return false;
}

bool ECMaster::writeSdo(uint8_t a_masterId, uint16_t a_slaveInd,
                        uint16_t a_Index, uint16_t a_SubIndex,
                        ECODObj::Type a_type, QVariant a_val)
{
    Q_UNUSED(a_masterId)
    Q_UNUSED(a_slaveInd)
    Q_UNUSED(a_Index)
    Q_UNUSED(a_SubIndex)
    Q_UNUSED(a_type)
    Q_UNUSED(a_val)
    return false;
}

bool ECMaster::readSdo(uint8_t a_masterId, uint16_t a_slaveInd,
                       uint16_t a_Index, uint16_t a_SubIndex,
                       ECODObj::Type a_type, QVariant *a_destVal)
{
    Q_UNUSED(a_masterId)
    Q_UNUSED(a_slaveInd)
    Q_UNUSED(a_Index)
    Q_UNUSED(a_SubIndex)
    Q_UNUSED(a_type)
    Q_UNUSED(a_destVal)
     return false;
}
