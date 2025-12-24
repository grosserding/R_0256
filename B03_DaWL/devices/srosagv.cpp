#include "srosagv.h"
#include <QVariant>

SrosAgv::SrosAgv(QObject *parent) : QObject(parent)
{

}

bool SrosAgv::isReady()
{
    return (m_od_3x.operation_sta==0x02)&&
            (m_mdbClient.state()==QModbusClient::ConnectedState);
}

void SrosAgv::setMoveVel(float a_vel_x, float a_rot_z)
{
    //limit norm
    if(isReady()){
//        if((m_lastRefVelx!=a_vel_x)||(m_lastRefOmgz!=a_rot_z))refVelRfreshed=true;
        refVelRfreshed=true;
        m_od_4x.manual_control_vx=a_vel_x*1000.0f;
        m_od_4x.manual_control_w=a_rot_z*1000.0f;
    }
}


void SrosAgv::init()
{
    startTimer(20);
}

void SrosAgv::loop()
{
    if(m_mdbClient.state()==QModbusClient::UnconnectedState){
        m_mdbClient.setConnectionParameter(QModbusClient::NetworkAddressParameter, "192.168.71.50");
        m_mdbClient.setConnectionParameter(QModbusClient::NetworkPortParameter, 502);
        if(false==m_mdbClient.connectDevice()){
            //baocuo
            qDebug("Err:modbus connect");
        }
    }else if(m_mdbClient.state()==QModbusClient::ConnectedState){
        if(m_lastReply!=Q_NULLPTR){
            if(!m_lastReply->isFinished()){
                //Do nothing
                return;
            }
        }

        if(m_od_3x.operation_sta!=0x02){
            if(lastCmdIsSetManual==false){
                ///TODO : require manual operation
                QModbusDataUnit t_request(QModbusDataUnit::Coils,15,1);
                //Sync input
                QVector<uint16_t> t_data(1,0);
                t_data[0]=0x1;
                t_request.setValues(t_data);
                m_lastReply=m_mdbClient.sendWriteRequest(t_request,1);
                if(m_lastReply->isFinished()){
                   //Error
                   m_lastReply->deleteLater();
                }else{
                    connect(m_lastReply,SIGNAL(finished()),
                            this,SLOT(on_mdbRequestFinished()));
                    connect(m_lastReply,SIGNAL(errorOccurred(QModbusDevice::Error)),
                            this,SLOT(on_mdbRequestErr(QModbusDevice::Error)));
                }
                lastCmdIsSetManual=true;
            }else{
                QModbusDataUnit t_request(QModbusDataUnit::InputRegisters,30016,1);
                //Sync input
                QVector<uint16_t> t_data(1,0);
//                t_data[0]=0xFF00;
                t_request.setValues(t_data);
                m_lastReply=m_mdbClient.sendReadRequest(t_request,1);
                if(m_lastReply->isFinished()){
                   //Error
                   m_lastReply->deleteLater();
                }else{
                    connect(m_lastReply,SIGNAL(finished()),
                            this,SLOT(on_mdbRequestFinished()));
                    connect(m_lastReply,SIGNAL(errorOccurred(QModbusDevice::Error)),
                            this,SLOT(on_mdbRequestErr(QModbusDevice::Error)));
                }
                lastCmdIsSetManual=false;
            }
        }else if(refVelRfreshed){
            //TODO send write 4x register cmd
            refVelRfreshed=false;
            QModbusDataUnit t_request(QModbusDataUnit::HoldingRegisters,40022,3);
            QVector<uint16_t> t_data(3,0);
            t_data[0]=(quint16)m_od_4x.manual_control_vx;
            t_data[2]=(quint16)m_od_4x.manual_control_w;
            t_request.setValues(t_data);
            m_lastReply=m_mdbClient.sendWriteRequest(t_request,1);
            if(m_lastReply->isFinished()){
               //Error
               m_lastReply->deleteLater();
            }else{
                connect(m_lastReply,SIGNAL(finished()),
                        this,SLOT(on_mdbRequestFinished()));
                connect(m_lastReply,SIGNAL(errorOccurred(QModbusDevice::Error)),
                        this,SLOT(on_mdbRequestErr(QModbusDevice::Error)));
            }
        }else{
            //TODO: send read 3x register cmd
            QModbusDataUnit t_request(QModbusDataUnit::InputRegisters,30016,1);
            //Sync input
            QVector<uint16_t> t_data(1,0);
//                t_data[0]=0xFF00;
            t_request.setValues(t_data);
            m_lastReply=m_mdbClient.sendReadRequest(t_request,1);
            if(m_lastReply->isFinished()){
               //Error
               m_lastReply->deleteLater();
            }else{
                connect(m_lastReply,SIGNAL(finished()),
                        this,SLOT(on_mdbRequestFinished()));
                connect(m_lastReply,SIGNAL(errorOccurred(QModbusDevice::Error)),
                        this,SLOT(on_mdbRequestErr(QModbusDevice::Error)));
            }
            lastCmdIsSetManual=false;
        }
    }
}

void SrosAgv::timerEvent(QTimerEvent *event)
{
    loop();
}

void SrosAgv::on_reqInit()
{
    this->init();
}

void SrosAgv::on_mdbRequestFinished()
{
    //检查lastreply
    QModbusDataUnit t_result=m_lastReply->result();
    if(t_result.registerType()==QModbusDataUnit::InputRegisters){
        memcpy(((uint16_t*)&m_od_3x)+(t_result.startAddress()-30001),t_result.values().constData(),t_result.valueCount()*2);
    }else if(t_result.registerType()==QModbusDataUnit::DiscreteInputs){

    }
}

void SrosAgv::on_mdbRequestErr(QModbusDevice::Error err)
{
    qDebug("Errerr");
}
