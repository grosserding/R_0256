/* ****************************************************
 * \copyright (C)2023,CETC。
 * \file powerboardv1.cpp
 * \brief 运动控制软件配置项
 * \see R/RH170G001B03.SSD  软件概要设计说明 V0.0.0
 * \author Huanghao
 * \date 2023/12/16
 * \version 0.0.0 尚未正式提交
 * \history1
 * ***************************************************/
#include "powerboardv1.h"
#include <QVariant>
#include <QSerialPort>
PowerBoardV1::PowerBoardV1(QObject *parent) : QObject(parent)
{
    //Do noting
}

bool PowerBoardV1::Init()
{
    m_master.setConnectionParameter(QModbusDevice::SerialPortNameParameter,m_cfg.poartName);
    m_master.setConnectionParameter(QModbusDevice::SerialBaudRateParameter,QSerialPort::Baud9600);
    m_master.setConnectionParameter(QModbusDevice::SerialDataBitsParameter,QSerialPort::Data8);
    m_master.setConnectionParameter(QModbusDevice::SerialStopBitsParameter,QSerialPort::OneStop);
    m_master.setConnectionParameter(QModbusDevice::SerialParityParameter,QSerialPort::NoParity);

    //Check config
    bool succeed=m_master.connectDevice();
    if(succeed){
        printf("Open Powerboard COM %s succeed",m_cfg.poartName.toLocal8Bit().constData());
        startTimer(50);
    }else{
        printf("Open Powerboard COM %s failed",m_cfg.poartName.toLocal8Bit().constData());
    }
    return succeed;
}

void PowerBoardV1::loop()
{
    if(QModbusDevice::ConnectedState== m_master.state()){
        if(nullptr!= m_lastReply){
            if(m_lastReply->isFinished()){
                m_lastReply->deleteLater();
                sendNewRequest();
            }else{
                //Wait for reply
            }
        }else{
            sendNewRequest();
        }
    }else{
        m_status=Offline;
    }
}

void PowerBoardV1::sendNewRequest()
{
    if(m_needWriteData){
        QModbusDataUnit t_request(QModbusDataUnit::HoldingRegisters,64,64);
        //Sync input
        QVector<uint16_t> t_data(64,0);
        memcpy(t_data.data(),&m_od.data[64],64*sizeof(uint16_t));

        m_lastReply=m_master.sendWriteRequest(t_request,1);
        if(m_lastReply->isFinished()){
           //Error
           m_lastReply->deleteLater();
        }else{
            connect(m_lastReply,SIGNAL(finished()),
                    this,SLOT(on_mdbRequestFinished()));
            connect(m_lastReply,SIGNAL(errorOccurred()),
                    this,SLOT(on_mdbRequestErr));
        }
    }else{
        QModbusDataUnit t_request(QModbusDataUnit::HoldingRegisters,0,64);
        m_lastReply=m_master.sendReadRequest(t_request,1);
        if(m_lastReply->isFinished()){
           //Error
           m_lastReply->deleteLater();
        }else{
            connect(m_lastReply,SIGNAL(finished()),
                    this,SLOT(on_mdbRequestFinished()));
            connect(m_lastReply,SIGNAL(errorOccurred(QModbusDevice::Error)),
                    this,SLOT(on_mdbRequestErr(QModbusDevice::Error)));
        }
    }
}

void PowerBoardV1::timerEvent(QTimerEvent *event)
{
    loop();
}

void PowerBoardV1::on_mdbRequestFinished()
{
    if(QModbusDevice::NoError==m_lastReply->error()){
        if(m_lastReply->result().valueCount()>0){
            if((m_lastReply->result().startAddress()+m_lastReply->result().valueCount())<128){
                memcpy(&m_od.data[0],m_lastReply->result().values().constData(),
                        m_lastReply->result().valueCount()*sizeof(uint16_t));
            }
        }
        m_status=Running;
    }else{
         m_status=Error;
    }
}

void PowerBoardV1::on_mdbRequestErr(QModbusDevice::Error err)
{
    Q_UNUSED(err)
    if(!m_lastReply->isFinished()){
        m_lastReply->setFinished(true);
        m_status=Error;
    }
}
