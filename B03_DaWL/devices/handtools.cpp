#include "handtools.h"
#include <QtDebug>

const quint8 MODBUS_READ_HOLDING_REGISTERS = 0x03;
const quint8 MODBUS_WRITE_SINGLE_REGISTER = 0x06;
const quint8 MODBUS_WRITE_MULTIPLE_REGISTERS = 0x10;

HandTools::HandTools(QObject *parent) : QObject(parent)
{

}

void HandTools::bindClient(QModbusClient *a_mdbClient)
{
    m_pClient=a_mdbClient;
}


void HandTools::bindSerialPort(QString a_PortName)
{
    m_serialPort.setPortName(a_PortName);// 设置串口名称
    m_serialPort.setDataBits(QSerialPort::Data8);// 设置数据位为8位
    m_serialPort.setStopBits(QSerialPort::OneStop);// 设置停止位为1位
    m_serialPort.setParity(QSerialPort::NoParity);// 设置校验位为无奇偶校验
    m_serialPort.setBaudRate(QSerialPort::Baud115200);// 设置波特率为115200
    m_serialPort.setFlowControl(QSerialPort::NoFlowControl);// 设置流控制为无流控制

//    m_serialPort.open(QSerialPort::ReadWrite);

    if (m_serialPort.open(QSerialPort::ReadWrite)) {// 尝试以读写模式打开串口
        qDebug() << "RS-485 serial port opened successfully on" << a_PortName;
    } else {
        qWarning() << "Failed to open RS-485 serial port on" << a_PortName;// 可以根据需要抛出异常或返回错误码
    }
    connect(&m_serialPort, &QSerialPort::errorOccurred, this, &HandTools::handleSerialPortError);// 连接串口的错误信号到错误处理函数
}

void HandTools::handleSerialPortError(QSerialPort::SerialPortError error)
{
    if (error == QSerialPort::NoError) {
        return;
    }

    qWarning() << "RS-485 serial port error occurred:" << m_serialPort.errorString();

    switch (error) {// 可以根据错误类型进行相应的处理
        case QSerialPort::DeviceNotFoundError:
            qWarning() << "Device not found.";
            break;
        case QSerialPort::PermissionError:
            qWarning() << "Permission denied.";
            break;
        case QSerialPort::OpenError:
            qWarning() << "Failed to open the device.";
            break;
        default:// 其他错误处理...
            qWarning() << "Unknown error occurred.";
            break;
    }

    m_serialPort.close();// 关闭串口
}


void HandTools::setToolType(HandTools::ToolTypeE a_toolType)
{
    m_type=a_toolType;
}

bool HandTools::start()
{
    switch(m_type){
    case None:
        return false;
        break;
    case Craw:
        return start_Craw();
        break;
    case Hand:
        return start_Hand();
        break;
    case Pump:
        return start_Pump();
        break;
    default:
        break;
    }
}

void HandTools::stop()
{
    switch(m_type){
    case None:
        break;
    case Craw:
        stop_Craw();
        break;
    case Hand:
        stop_Hand();
        break;
    case Pump:
        stop_Pump();
        break;
    default:
        break;
    }
}

void HandTools::loop()
{
    switch(m_type){
    case None:
        break;
    case Craw:
        loop_Craw();
        break;
    case Hand:
        loop_Hand();
        break;
    case Pump:
        loop_Pump();
        break;
    default:
        break;
    }
}

void HandTools::loop_Pump()
{
    if(m_InitStep<2){
        if(m_InitStep==0){
            if(m_pLastReply==nullptr){
                //Send Write request
                QModbusDataUnit t_request(QModbusDataUnit::HoldingRegisters,0x3E8,1);
                QVector<uint16_t> t_data(1,0);
                t_data[0]=0x0000;
                t_request.setValues(t_data);
                m_pLastReply=m_pClient->sendWriteRequest(t_request,c_pumpSlaveId);
                if(m_pLastReply->isFinished()){
                   //Error
                   m_pLastReply->deleteLater();
                }else{

                }
            }else{
                //Wait responses
                if(m_pLastReply->isFinished()){
                    if(m_pLastReply->error()==QModbusDevice::NoError){
                        m_InitStep=1;
                    }else{
                    }
                    m_pLastReply->deleteLater();
                    m_pLastReply=nullptr;
                }
            }
        }else if(m_InitStep==1){
            if(m_pLastReply==nullptr){
                //Send Write request
                QModbusDataUnit t_request(QModbusDataUnit::HoldingRegisters,0x3E8,1);
                QVector<uint16_t> t_data(1,0);
                t_data[0]=0x0001;
                t_request.setValues(t_data);
                m_pLastReply=m_pClient->sendWriteRequest(t_request,c_pumpSlaveId);
                if(m_pLastReply->isFinished()){
                   //Error
                   m_pLastReply->deleteLater();
                }else{

                }
            }else{
                //Wait responses
                if(m_pLastReply->isFinished()){
                    if(m_pLastReply->error()==QModbusDevice::NoError){
                        m_InitStep=2;
                    }else{
                    }
                    m_pLastReply->deleteLater();
                    m_pLastReply=nullptr;
                }
            }
        }else{

        }
    }else if(m_lastInput.cmd!=input.cmd){
        if(input.cmd==Cmd_Grab){
            if(m_pLastReply==nullptr){
                //Send Write request
                QModbusDataUnit t_request(QModbusDataUnit::HoldingRegisters,0x3E8,1);
                QVector<uint16_t> t_data(1,0);
                t_data[0]=0x006D;
                t_request.setValues(t_data);
                m_pLastReply=m_pClient->sendWriteRequest(t_request,c_pumpSlaveId);
                if(m_pLastReply->isFinished()){
                   //Error
                   m_pLastReply->deleteLater();
                }else{
                }
            }else{
                //Wait responses
                if(m_pLastReply->isFinished()){
                    if(m_pLastReply->error()==QModbusDevice::NoError){
                        m_lastInput.cmd=input.cmd;
                    }else{

                    }
                    m_pLastReply->deleteLater();
                    m_pLastReply=nullptr;
                }
            }
        }else if(input.cmd==Cmd_Release){
            if(m_pLastReply==nullptr){
                //Send Write request
                QModbusDataUnit t_request(QModbusDataUnit::HoldingRegisters,0x3E8,1);
                QVector<uint16_t> t_data(1,0);
                t_data[0]=0x0025;
                t_request.setValues(t_data);
                m_pLastReply=m_pClient->sendWriteRequest(t_request,c_pumpSlaveId);
                if(m_pLastReply->isFinished()){
                   //Error
                   m_pLastReply->deleteLater();
                }else{
                }
            }else{
                //Wait responses
                if(m_pLastReply->isFinished()){
                    if(m_pLastReply->error()==QModbusDevice::NoError){
                        m_lastInput.cmd=input.cmd;
                    }else{

                    }
                    m_pLastReply->deleteLater();
                    m_pLastReply=nullptr;
                }
            }
        }
    }
}

void HandTools::loop_Craw()
{
    if(m_InitStep<3){
        if(m_InitStep==0){
            if(m_pLastReply==nullptr){
                //Send Write request
                QModbusDataUnit t_request(QModbusDataUnit::HoldingRegisters,0x3E8,1);
                QVector<uint16_t> t_data(1,0);
                t_data[0]=0x0000;
                t_request.setValues(t_data);
                m_pLastReply=m_pClient->sendWriteRequest(t_request,c_crawSlaveId);
                if(m_pLastReply->isFinished()){
                   //Error
                   m_pLastReply->deleteLater();
                }else{

                }
            }else{
                //Wait responses
                if(m_pLastReply->isFinished()){
                    if(m_pLastReply->error()==QModbusDevice::NoError){
                        m_InitStep=1;
                    }else{
                    }
                    m_pLastReply->deleteLater();
                    m_pLastReply=nullptr;
                }
            }
        }else if(m_InitStep==1){
            if(m_pLastReply==nullptr){
                //Send Write request
                QModbusDataUnit t_request(QModbusDataUnit::HoldingRegisters,0x3E8,1);
                QVector<uint16_t> t_data(1,0);
                t_data[0]=0x0001;
                t_request.setValues(t_data);
                m_pLastReply=m_pClient->sendWriteRequest(t_request,c_crawSlaveId);
                if(m_pLastReply->isFinished()){
                   //Error
                   m_pLastReply->deleteLater();
                }else{

                }
            }else{
                //Wait responses
                if(m_pLastReply->isFinished()){
                    if(m_pLastReply->error()==QModbusDevice::NoError){
                        m_InitStep=2;
                    }else{
                    }
                    m_pLastReply->deleteLater();
                    m_pLastReply=nullptr;
                }
            }
        }else if(m_InitStep==2){
            if(m_pLastReply==nullptr){
                //Send Write request
                QModbusDataUnit t_request(QModbusDataUnit::HoldingRegisters,0x7D0,1);
                QVector<uint16_t> t_data(1,0);
                t_request.setValues(t_data);
                m_pLastReply=m_pClient->sendReadRequest(t_request,c_crawSlaveId);
                if(m_pLastReply->isFinished()){
                   //Error
                   m_pLastReply->deleteLater();
                }else{

                }
            }else{
                //Wait responses
                if(m_pLastReply->isFinished()){
                    if(m_pLastReply->error()==QModbusDevice::NoError){
                        if(m_pLastReply->result().value(0)==0x31){
                            m_InitStep=3;
                        }
                    }else{

                    }
                    m_pLastReply->deleteLater();
                    m_pLastReply=nullptr;
                }
            }
        }
    }else if(m_lastInput.cmd!=input.cmd){
        if(input.cmd==Cmd_Grab){
            if(m_pLastReply==nullptr){
                //Send Write request
                QModbusDataUnit t_request(QModbusDataUnit::HoldingRegisters,0x3E8,1);
                QVector<uint16_t> t_data(1,0);
                t_data[0]=0x040B;
                t_request.setValues(t_data);
                m_pLastReply=m_pClient->sendWriteRequest(t_request,c_crawSlaveId);
                if(m_pLastReply->isFinished()){
                   //Error
                   m_pLastReply->deleteLater();
                }else{
                }
            }else{
                //Wait responses
                if(m_pLastReply->isFinished()){
                    if(m_pLastReply->error()==QModbusDevice::NoError){
                        m_lastInput.cmd=input.cmd;
                    }else{

                    }
                    m_pLastReply->deleteLater();
                    m_pLastReply=nullptr;
                }
            }
        }else if(input.cmd==Cmd_Release){
            if(m_pLastReply==nullptr){
                //Send Write request
                QModbusDataUnit t_request(QModbusDataUnit::HoldingRegisters,0x3E8,1);
                QVector<uint16_t> t_data(1,0);
                t_data[0]=0x030B;
                t_request.setValues(t_data);
                m_pLastReply=m_pClient->sendWriteRequest(t_request,c_crawSlaveId);
                if(m_pLastReply->isFinished()){
                   //Error
                   m_pLastReply->deleteLater();
                }else{
                }
            }else{
                //Wait responses
                if(m_pLastReply->isFinished()){
                    if(m_pLastReply->error()==QModbusDevice::NoError){
                        m_lastInput.cmd=input.cmd;
                    }else{

                    }
                    m_pLastReply->deleteLater();
                    m_pLastReply=nullptr;
                }
            }
        }
    }
}

//const uint8_t c_handGrabCmd[]={
//    0xEB,0x90,0x01,0x0F,0x12,0xCE,0x05,
//    0xC8,0x00,
//    0xC8,0x00,
//    0xC8,0x00,
//    0xC8,0x00,
//    0xC8,0x00,
//    0xF4,0x01,
//    0x70
//};
const uint8_t c_handGrabCmd[]={
    0xEB,0x90,0x01,0x0F,0x12,0xCE,0x05,
    0x64,0x00,
    0x64,0x00,
    0x64,0x00,
    0x64,0x00,
    0xE8,0x03,
    0x00,0x00,
    0x00
};
const uint8_t c_handReleaseCmd[]={
    0xEB,0x90,0x01,0x0F,0x12,0xCE,0x05,
    0xE8,0x03,
    0xE8,0x03,
    0xE8,0x03,
    0xE8,0x03,
    0xE8,0x03,
    0xE8,0x03,
    0x00
};
const uint8_t c_handReadPosCmd[]{
    0xEB,0x90,0x01,0x04,0x11,0x0A,0x06,0x0C,0x32
};

void HandTools::loop_Hand() {
    if(m_serialRequested){
        if(m_lastCmdIsRead){
            m_rxBuf.append(m_serialPort.readAll());
            if(m_rxBuf.length()>=20){
                for(int i=0;i<6;i++){
                    uint16_t t_rawVal=(uint8_t)(m_rxBuf[2*i+8])*0x100+(uint8_t)(m_rxBuf[2*i+7]);
                    if(t_rawVal>1000)t_rawVal=1000;
                    output.currPos[i]=(float)(1000-t_rawVal)/900.0f;
                }
                m_serialRequested=false;
                m_overTimeCnt=0;
                m_rxBuf.clear();
            }else{
                m_overTimeCnt++;
                if(m_overTimeCnt>20){
                    m_serialRequested=false;
                }
            }
        }else{
            QByteArray response =m_serialPort.readAll();
            if(response.length()>=9){
                m_serialRequested=false;
                m_lastInput= input;
                m_overTimeCnt=0;
            }else{
                m_overTimeCnt++;
                if(m_overTimeCnt>20){
                    m_serialRequested=false;
                }
            }
        }
    }else if((input.cmd!=m_lastInput.cmd)||
             (input.tgtPos[0]!=m_lastInput.tgtPos[0])||
             (input.tgtPos[1]!=m_lastInput.tgtPos[1])||
             (input.tgtPos[2]!=m_lastInput.tgtPos[2])||
             (input.tgtPos[3]!=m_lastInput.tgtPos[3])||
             (input.tgtPos[4]!=m_lastInput.tgtPos[4])||
             (input.tgtPos[5]!=m_lastInput.tgtPos[5])){

        QByteArray t_request;
        t_request.append((char*)c_handGrabCmd,20);
        uint8_t t_checkSum=0;
        uint16_t t_val;

        for(int i=0;i<6;i++){
            float t_posVal;
            if(input.tgtPos[i]>1.0f){
                t_posVal=1.0f;
            }else if(input.tgtPos[i]<0.0f){
                t_posVal=0.0f;
            }else{
                t_posVal=input.tgtPos[i];
            }
            t_val=1000-900*t_posVal;
            t_request[2*i+7]=t_val&0xFF;
            t_request[2*i+8]=(t_val>>8)&0xFF;
        }

        for(int i=2;i<(t_request.count()-1);i++){
            t_checkSum+=(uint8_t)(t_request.at(i));
        }
        t_request[t_request.count()-1]=t_checkSum&0xFF;

        m_serialPort.write(t_request);
        m_serialRequested=true;
        m_lastCmdIsRead=false;
    }else{
        QByteArray t_request;
        t_request.append((char *)c_handReadPosCmd,9);
        m_serialPort.write(t_request);
        m_serialRequested=true;
        m_lastCmdIsRead=true;
    }
}

bool HandTools::start_Pump()
{
    if(m_pClient==nullptr){
        return false;
    }
    if(m_pClient->state()!=QModbusClient::ConnectedState){
        return m_pClient->connectDevice();
    }
    m_InitStep=0;
    return true;
}

bool HandTools::start_Craw()
{
    if(m_pClient==nullptr){
        return false;
    }
    if(m_pClient->state()!=QModbusClient::ConnectedState){
        return m_pClient->connectDevice();
    }
    m_InitStep=0;
    return true;
}

bool HandTools::start_Hand()
{
    if(!m_serialPort.isOpen()){
        if(m_serialPort.open(QSerialPort::ReadWrite)){
            return true;
        }else{
            return false;
        }

    }
    m_InitStep=0;
    return true;
}

void HandTools::stop_Pump()
{
    if(m_pClient==nullptr){
        return;
    }
    m_pClient->disconnectDevice();
}

void HandTools::stop_Craw()
{
    if(m_pClient==nullptr){
        return;
    }
    m_pClient->disconnectDevice();
}

void HandTools::stop_Hand()
{

    m_serialPort.close();
}
