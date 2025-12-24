/* ****************************************************
 * \copyright (C)2023,CETC。
 * \file b03app.cpp
 * \brief 运动控制软件配置项
 * \see R/RH170G001B03.SSD  软件概要设计说明 V0.0.0
 * \author Huanghao
 * \date 2023/12/16
 * \version 0.0.0 尚未正式提交
 * \history1
 * ***************************************************/
#include "b03app.h"
#include <QThread>
#include <QDebug>
#include "time.h"
#include <QGamepadManager>
#include <QSerialPort>
#include <QCoreApplication>
#include <ncurses.h>

B03App::B03App(QObject *parent) : QObject(parent)
{
    connect(static_cast<QCoreApplication*>(parent),SIGNAL(aboutToQuit()),
            this,SLOT(on_sigaStopReceived()));
//    connect(&inputStream,SIGNAL())
}

B03App::~B03App()
{
//    m_imu.stop();
}

bool B03App::init()
{
    ECNetCfg t_cfg;
//    t_cfg.loadIghXml("/home/r/R_RH170G001/B03/XmlExample.xml");
    m_IghMaster.loadCfg(etherCatCfg()[0],0);
//    m_IghMaster.loadCfg(etherCatCfg()[0],0);

    if(!m_IghMaster.init()){
        printf("Error: EtherCAT Initalize fail, Terminate app.\n");
        sleep(1);
        exit(-1);
    }
    return true;
}

void B03App::timerEvent(QTimerEvent *event)
{
    Q_UNUSED(event)
    loop();
}

#define ELMOGOLDDRV_VID     (0x0000009a)
#define ELMOGOLDDRV_PID     (0x00030924)

#define YULIM8132_VID       (0x00000E53)
#define YULIM8132_PID       (0x00081231)

#define ETHERARM_VID        (0x0000CE7C)
#define ETHERARM_PID        (0x00001234)
#define ETHERDaWL_PID       (0x00000202)

QVector<ECNetCfg> B03App::etherCatCfg()
{
    QVector<ECNetCfg> t_netCfg;
    t_netCfg.resize(1);
    t_netCfg[0].useDC=true;
    t_netCfg[0].looptime=0.004;


    QVector<ECODObj> etharmRPDOS;
    QVector<ECODObj> etharmTPDOS;

    ECPdo etharmEntry1600;
    etharmEntry1600.index = 0x1600;
    etharmEntry1600.objs.resize(32);
    etharmEntry1600.objs[0] = ECODObj(0x7001, 0x01, ECODObj::S32);
    etharmEntry1600.objs[1] = ECODObj(0x7001, 0x02, ECODObj::S32);
    etharmEntry1600.objs[2] = ECODObj(0x7001, 0x03, ECODObj::S32);
    etharmEntry1600.objs[3] = ECODObj(0x7001, 0x04, ECODObj::S32);
    etharmEntry1600.objs[4] = ECODObj(0x7001, 0x05, ECODObj::S32);
    etharmEntry1600.objs[5] = ECODObj(0x7001, 0x06, ECODObj::S32);
    etharmEntry1600.objs[6] = ECODObj(0x7001, 0x07, ECODObj::S32);
    etharmEntry1600.objs[7] = ECODObj(0x7001, 0x08, ECODObj::S32);
    etharmEntry1600.objs[8] = ECODObj(0x7001, 0x09, ECODObj::S32);
    etharmEntry1600.objs[9] = ECODObj(0x7001, 0x0a, ECODObj::S32);
    etharmEntry1600.objs[10] = ECODObj(0x7001, 0x0b, ECODObj::S32);
    etharmEntry1600.objs[11] = ECODObj(0x7001, 0x0c, ECODObj::S32);
    etharmEntry1600.objs[12] = ECODObj(0x7001, 0x0d, ECODObj::S32);
    etharmEntry1600.objs[13] = ECODObj(0x7001, 0x0e, ECODObj::S32);
    etharmEntry1600.objs[14] = ECODObj(0x7001, 0x0f, ECODObj::S16);
    etharmEntry1600.objs[15] = ECODObj(0x7001, 0x10, ECODObj::S16);
    etharmEntry1600.objs[16] = ECODObj(0x7001, 0x11, ECODObj::S16);
    etharmEntry1600.objs[17] = ECODObj(0x7001, 0x12, ECODObj::S16);
    etharmEntry1600.objs[18] = ECODObj(0x7001, 0x13, ECODObj::S16);
    etharmEntry1600.objs[19] = ECODObj(0x7001, 0x14, ECODObj::S16);
    etharmEntry1600.objs[20] = ECODObj(0x7001, 0x15, ECODObj::S16);
    etharmEntry1600.objs[21] = ECODObj(0x7001, 0x16, ECODObj::U16);
    etharmEntry1600.objs[22] = ECODObj(0x7001, 0x17, ECODObj::U16);
    etharmEntry1600.objs[23] = ECODObj(0x7001, 0x18, ECODObj::U16);
    etharmEntry1600.objs[24] = ECODObj(0x7001, 0x19, ECODObj::U16);
    etharmEntry1600.objs[25] = ECODObj(0x7001, 0x1A, ECODObj::U16);
    etharmEntry1600.objs[26] = ECODObj(0x7001, 0x1B, ECODObj::U16);
    etharmEntry1600.objs[27] = ECODObj(0x7001, 0x1C, ECODObj::U16);
    etharmEntry1600.objs[28] = ECODObj(0x7012, 0x01, ECODObj::U16);
    etharmEntry1600.objs[29] = ECODObj(0x7013, 0x01, ECODObj::U16);
    etharmEntry1600.objs[30] = ECODObj(0x7014, 0x01, ECODObj::U16);
    etharmEntry1600.objs[31] = ECODObj(0x7015, 0x01, ECODObj::U16);

    ECPdo etharmEntry1601;
    etharmEntry1601.index = 0x1601;
    etharmEntry1601.objs.resize(32);
    etharmEntry1601.objs[0] = ECODObj(0x7101, 0x01, ECODObj::S32);
    etharmEntry1601.objs[1] = ECODObj(0x7101, 0x02, ECODObj::S32);
    etharmEntry1601.objs[2] = ECODObj(0x7101, 0x03, ECODObj::S32);
    etharmEntry1601.objs[3] = ECODObj(0x7101, 0x04, ECODObj::S32);
    etharmEntry1601.objs[4] = ECODObj(0x7101, 0x05, ECODObj::S32);
    etharmEntry1601.objs[5] = ECODObj(0x7101, 0x06, ECODObj::S32);
    etharmEntry1601.objs[6] = ECODObj(0x7101, 0x07, ECODObj::S32);
    etharmEntry1601.objs[7] = ECODObj(0x7101, 0x08, ECODObj::S32);
    etharmEntry1601.objs[8] = ECODObj(0x7101, 0x09, ECODObj::S32);
    etharmEntry1601.objs[9] = ECODObj(0x7101, 0x0a, ECODObj::S32);
    etharmEntry1601.objs[10] = ECODObj(0x7101, 0x0b, ECODObj::S32);
    etharmEntry1601.objs[11] = ECODObj(0x7101, 0x0c, ECODObj::S32);
    etharmEntry1601.objs[12] = ECODObj(0x7101, 0x0d, ECODObj::S32);
    etharmEntry1601.objs[13] = ECODObj(0x7101, 0x0e, ECODObj::S32);
    etharmEntry1601.objs[14] = ECODObj(0x7101, 0x0f, ECODObj::S16);
    etharmEntry1601.objs[15] = ECODObj(0x7101, 0x10, ECODObj::S16);
    etharmEntry1601.objs[16] = ECODObj(0x7101, 0x11, ECODObj::S16);
    etharmEntry1601.objs[17] = ECODObj(0x7101, 0x12, ECODObj::S16);
    etharmEntry1601.objs[18] = ECODObj(0x7101, 0x13, ECODObj::S16);
    etharmEntry1601.objs[19] = ECODObj(0x7101, 0x14, ECODObj::S16);
    etharmEntry1601.objs[20] = ECODObj(0x7101, 0x15, ECODObj::S16);
    etharmEntry1601.objs[21] = ECODObj(0x7101, 0x16, ECODObj::U16);
    etharmEntry1601.objs[22] = ECODObj(0x7101, 0x17, ECODObj::U16);
    etharmEntry1601.objs[23] = ECODObj(0x7101, 0x18, ECODObj::U16);
    etharmEntry1601.objs[24] = ECODObj(0x7101, 0x19, ECODObj::U16);
    etharmEntry1601.objs[25] = ECODObj(0x7101, 0x1A, ECODObj::U16);
    etharmEntry1601.objs[26] = ECODObj(0x7101, 0x1B, ECODObj::U16);
    etharmEntry1601.objs[27] = ECODObj(0x7101, 0x1C, ECODObj::U16);
    etharmEntry1601.objs[28] = ECODObj(0x7112, 0x01, ECODObj::U16);
    etharmEntry1601.objs[29] = ECODObj(0x7113, 0x01, ECODObj::U16);
    etharmEntry1601.objs[30] = ECODObj(0x7114, 0x01, ECODObj::U16);
    etharmEntry1601.objs[31] = ECODObj(0x7115, 0x01, ECODObj::U16);

    ECPdo etharmEntry1602;
    etharmEntry1602.index = 0x1602;
    etharmEntry1602.objs.resize(24);

    etharmEntry1602.objs[0] = ECODObj(0x7201, 0x01, ECODObj::FLOAT);
    etharmEntry1602.objs[1] = ECODObj(0x7201, 0x02, ECODObj::FLOAT);
    etharmEntry1602.objs[2] = ECODObj(0x7201, 0x03, ECODObj::FLOAT);
    etharmEntry1602.objs[3] = ECODObj(0x7201, 0x04, ECODObj::FLOAT);
    etharmEntry1602.objs[4] = ECODObj(0x7201, 0x05, ECODObj::FLOAT);
    etharmEntry1602.objs[5] = ECODObj(0x7201, 0x06, ECODObj::FLOAT);
    etharmEntry1602.objs[6] = ECODObj(0x7201, 0x07, ECODObj::FLOAT);
    etharmEntry1602.objs[7] = ECODObj(0x7201, 0x08, ECODObj::FLOAT);
    etharmEntry1602.objs[8] = ECODObj(0x7201, 0x09, ECODObj::S16);
    etharmEntry1602.objs[9] = ECODObj(0x7201, 0x0a, ECODObj::S16);
    etharmEntry1602.objs[10] = ECODObj(0x7201, 0x0b, ECODObj::S16);
    etharmEntry1602.objs[11] = ECODObj(0x7201, 0x0c, ECODObj::S16);
    etharmEntry1602.objs[12] = ECODObj(0x7201, 0x0d, ECODObj::S8);
    etharmEntry1602.objs[13] = ECODObj(0x7201, 0x0e, ECODObj::S8);
    etharmEntry1602.objs[14] = ECODObj(0x7201, 0x0f, ECODObj::S8);
    etharmEntry1602.objs[15] = ECODObj(0x7201, 0x10, ECODObj::S8);
    etharmEntry1602.objs[16] = ECODObj(0x7202, 0x1, ECODObj::U32);
    etharmEntry1602.objs[17] = ECODObj(0x7202, 0x2, ECODObj::U32);
    etharmEntry1602.objs[18] = ECODObj(0x7202, 0x3, ECODObj::U32);
    etharmEntry1602.objs[19] = ECODObj(0x7202, 0x4, ECODObj::U32);
    etharmEntry1602.objs[20] = ECODObj(0x7202, 0x5, ECODObj::U32);
    etharmEntry1602.objs[21] = ECODObj(0x7202, 0x6, ECODObj::U32);
    etharmEntry1602.objs[22] = ECODObj(0x7202, 0x7, ECODObj::U32);
    etharmEntry1602.objs[23] = ECODObj(0x7202, 0x8, ECODObj::U32);

    ECPdo etharmEntry1603;
    etharmEntry1603.index = 0x1603;
    etharmEntry1603.objs.resize(71);

    for(uint8_t i = 0; i < 70; i++ )
    {
       etharmEntry1603.objs[i] = ECODObj(0x7203, i + 0x01, ECODObj::U32);
    }
       etharmEntry1603.objs[70] = ECODObj(0x7204, 0x01, ECODObj::U16);

    ECPdo etharmEntry1A00;
    etharmEntry1A00.index = 0x1A00;
    etharmEntry1A00.objs.resize(46);

    etharmEntry1A00.objs[0] = ECODObj(0x6001, 0x01, ECODObj::S32);
    etharmEntry1A00.objs[1] = ECODObj(0x6001, 0x02, ECODObj::S32);
    etharmEntry1A00.objs[2] = ECODObj(0x6001, 0x03, ECODObj::S32);
    etharmEntry1A00.objs[3] = ECODObj(0x6001, 0x04, ECODObj::S32);
    etharmEntry1A00.objs[4] = ECODObj(0x6001, 0x05, ECODObj::S32);
    etharmEntry1A00.objs[5] = ECODObj(0x6001, 0x06, ECODObj::S32);
    etharmEntry1A00.objs[6] = ECODObj(0x6001, 0x07, ECODObj::S32);
    etharmEntry1A00.objs[7] = ECODObj(0x6001, 0x08, ECODObj::S32);
    etharmEntry1A00.objs[8] = ECODObj(0x6001, 0x09, ECODObj::S32);
    etharmEntry1A00.objs[9] = ECODObj(0x6001, 0x0a, ECODObj::S32);
    etharmEntry1A00.objs[10] = ECODObj(0x6001, 0x0b, ECODObj::S32);
    etharmEntry1A00.objs[11] = ECODObj(0x6001, 0x0c, ECODObj::S32);
    etharmEntry1A00.objs[12] = ECODObj(0x6001, 0x0d, ECODObj::S32);
    etharmEntry1A00.objs[13] = ECODObj(0x6001, 0x0e, ECODObj::S32);
    etharmEntry1A00.objs[14] = ECODObj(0x6001, 0x0f, ECODObj::S16);
    etharmEntry1A00.objs[15] = ECODObj(0x6001, 0x10, ECODObj::S16);
    etharmEntry1A00.objs[16] = ECODObj(0x6001, 0x11, ECODObj::S16);
    etharmEntry1A00.objs[17] = ECODObj(0x6001, 0x12, ECODObj::S16);
    etharmEntry1A00.objs[18] = ECODObj(0x6001, 0x13, ECODObj::S16);
    etharmEntry1A00.objs[19] = ECODObj(0x6001, 0x14, ECODObj::S16);
    etharmEntry1A00.objs[20] = ECODObj(0x6001, 0x15, ECODObj::S16);
    etharmEntry1A00.objs[21] = ECODObj(0x6001, 0x16, ECODObj::U16);
    etharmEntry1A00.objs[22] = ECODObj(0x6001, 0x17, ECODObj::U16);
    etharmEntry1A00.objs[23] = ECODObj(0x6001, 0x18, ECODObj::U16);
    etharmEntry1A00.objs[24] = ECODObj(0x6001, 0x19, ECODObj::U16);
    etharmEntry1A00.objs[25] = ECODObj(0x6001, 0x1A, ECODObj::U16);
    etharmEntry1A00.objs[26] = ECODObj(0x6001, 0x1B, ECODObj::U16);
    etharmEntry1A00.objs[27] = ECODObj(0x6001, 0x1C, ECODObj::U16);
    etharmEntry1A00.objs[28] = ECODObj(0x6001, 0x1D, ECODObj::U16);
    etharmEntry1A00.objs[29] = ECODObj(0x6001, 0x1E, ECODObj::U16);
    etharmEntry1A00.objs[30] = ECODObj(0x6001, 0x1F, ECODObj::U16);
    etharmEntry1A00.objs[31] = ECODObj(0x6001, 0x20, ECODObj::U16);
    etharmEntry1A00.objs[32] = ECODObj(0x6001, 0x21, ECODObj::U16);
    etharmEntry1A00.objs[33] = ECODObj(0x6001, 0x22, ECODObj::U16);
    etharmEntry1A00.objs[34] = ECODObj(0x6001, 0x23, ECODObj::U16);
    etharmEntry1A00.objs[35] = ECODObj(0x6011, 0x01, ECODObj::U32);
    etharmEntry1A00.objs[36] = ECODObj(0x6011, 0x02, ECODObj::U32);
    etharmEntry1A00.objs[37] = ECODObj(0x6011, 0x03, ECODObj::U32);
    etharmEntry1A00.objs[38] = ECODObj(0x6011, 0x04, ECODObj::U32);
    etharmEntry1A00.objs[39] = ECODObj(0x6011, 0x05, ECODObj::U32);
    etharmEntry1A00.objs[40] = ECODObj(0x6011, 0x06, ECODObj::U32);
    etharmEntry1A00.objs[41] = ECODObj(0x6011, 0x07, ECODObj::U32);
    etharmEntry1A00.objs[42] = ECODObj(0x6012, 0x01, ECODObj::U16);
    etharmEntry1A00.objs[43] = ECODObj(0x6013, 0x01, ECODObj::U16);
    etharmEntry1A00.objs[44] = ECODObj(0x6014, 0x01, ECODObj::U16);
    etharmEntry1A00.objs[45] = ECODObj(0x6015, 0x01, ECODObj::U16);


    ECPdo etharmEntry1A01;
    etharmEntry1A01.index = 0x1A01;
    etharmEntry1A01.objs.resize(46);
    etharmEntry1A01.objs[0] = ECODObj(0x6101, 0x01, ECODObj::S32);
    etharmEntry1A01.objs[1] = ECODObj(0x6101, 0x02, ECODObj::S32);
    etharmEntry1A01.objs[2] = ECODObj(0x6101, 0x03, ECODObj::S32);
    etharmEntry1A01.objs[3] = ECODObj(0x6101, 0x04, ECODObj::S32);
    etharmEntry1A01.objs[4] = ECODObj(0x6101, 0x05, ECODObj::S32);
    etharmEntry1A01.objs[5] = ECODObj(0x6101, 0x06, ECODObj::S32);
    etharmEntry1A01.objs[6] = ECODObj(0x6101, 0x07, ECODObj::S32);
    etharmEntry1A01.objs[7] = ECODObj(0x6101, 0x08, ECODObj::S32);
    etharmEntry1A01.objs[8] = ECODObj(0x6101, 0x09, ECODObj::S32);
    etharmEntry1A01.objs[9] = ECODObj(0x6101, 0x0a, ECODObj::S32);
    etharmEntry1A01.objs[10] = ECODObj(0x6101, 0x0b, ECODObj::S32);
    etharmEntry1A01.objs[11] = ECODObj(0x6101, 0x0c, ECODObj::S32);
    etharmEntry1A01.objs[12] = ECODObj(0x6101, 0x0d, ECODObj::S32);
    etharmEntry1A01.objs[13] = ECODObj(0x6101, 0x0e, ECODObj::S32);
    etharmEntry1A01.objs[14] = ECODObj(0x6101, 0x0f, ECODObj::S16);
    etharmEntry1A01.objs[15] = ECODObj(0x6101, 0x10, ECODObj::S16);
    etharmEntry1A01.objs[16] = ECODObj(0x6101, 0x11, ECODObj::S16);
    etharmEntry1A01.objs[17] = ECODObj(0x6101, 0x12, ECODObj::S16);
    etharmEntry1A01.objs[18] = ECODObj(0x6101, 0x13, ECODObj::S16);
    etharmEntry1A01.objs[19] = ECODObj(0x6101, 0x14, ECODObj::S16);
    etharmEntry1A01.objs[20] = ECODObj(0x6101, 0x15, ECODObj::S16);
    etharmEntry1A01.objs[21] = ECODObj(0x6101, 0x16, ECODObj::U16);
    etharmEntry1A01.objs[22] = ECODObj(0x6101, 0x17, ECODObj::U16);
    etharmEntry1A01.objs[23] = ECODObj(0x6101, 0x18, ECODObj::U16);
    etharmEntry1A01.objs[24] = ECODObj(0x6101, 0x19, ECODObj::U16);
    etharmEntry1A01.objs[25] = ECODObj(0x6101, 0x1A, ECODObj::U16);
    etharmEntry1A01.objs[26] = ECODObj(0x6101, 0x1B, ECODObj::U16);
    etharmEntry1A01.objs[27] = ECODObj(0x6101, 0x1C, ECODObj::U16);
    etharmEntry1A01.objs[28] = ECODObj(0x6101, 0x1D, ECODObj::U16);
    etharmEntry1A01.objs[29] = ECODObj(0x6101, 0x1E, ECODObj::U16);
    etharmEntry1A01.objs[30] = ECODObj(0x6101, 0x1F, ECODObj::U16);
    etharmEntry1A01.objs[31] = ECODObj(0x6101, 0x20, ECODObj::U16);
    etharmEntry1A01.objs[32] = ECODObj(0x6101, 0x21, ECODObj::U16);
    etharmEntry1A01.objs[33] = ECODObj(0x6101, 0x22, ECODObj::U16);
    etharmEntry1A01.objs[34] = ECODObj(0x6101, 0x23, ECODObj::U16);
    etharmEntry1A01.objs[35] = ECODObj(0x6111, 0x01, ECODObj::U32);
    etharmEntry1A01.objs[36] = ECODObj(0x6111, 0x02, ECODObj::FLOAT);
    etharmEntry1A01.objs[37] = ECODObj(0x6111, 0x03, ECODObj::FLOAT);
    etharmEntry1A01.objs[38] = ECODObj(0x6111, 0x04, ECODObj::FLOAT);
    etharmEntry1A01.objs[39] = ECODObj(0x6111, 0x05, ECODObj::FLOAT);
    etharmEntry1A01.objs[40] = ECODObj(0x6111, 0x06, ECODObj::FLOAT);
    etharmEntry1A01.objs[41] = ECODObj(0x6111, 0x07, ECODObj::FLOAT);
    etharmEntry1A01.objs[42] = ECODObj(0x6112, 0x01, ECODObj::U16);
    etharmEntry1A01.objs[43] = ECODObj(0x6113, 0x01, ECODObj::U16);
    etharmEntry1A01.objs[44] = ECODObj(0x6114, 0x01, ECODObj::U16);
    etharmEntry1A01.objs[45] = ECODObj(0x6115, 0x01, ECODObj::U16);

    ECPdo etharmEntry1A02;
    etharmEntry1A02.index = 0x1A02;
    etharmEntry1A02.objs.resize(24);
    etharmEntry1A02.objs[0] = ECODObj(0x6201, 0x01, ECODObj::FLOAT);
    etharmEntry1A02.objs[1] = ECODObj(0x6201, 0x02, ECODObj::FLOAT);
    etharmEntry1A02.objs[2] = ECODObj(0x6201, 0x03, ECODObj::FLOAT);
    etharmEntry1A02.objs[3] = ECODObj(0x6201, 0x04, ECODObj::FLOAT);
    etharmEntry1A02.objs[4] = ECODObj(0x6201, 0x05, ECODObj::FLOAT);
    etharmEntry1A02.objs[5] = ECODObj(0x6201, 0x06, ECODObj::FLOAT);
    etharmEntry1A02.objs[6] = ECODObj(0x6201, 0x07, ECODObj::FLOAT);
    etharmEntry1A02.objs[7] = ECODObj(0x6201, 0x08, ECODObj::FLOAT);
    etharmEntry1A02.objs[8] = ECODObj(0x6201, 0x09, ECODObj::S16);
    etharmEntry1A02.objs[9] = ECODObj(0x6201, 0x0a, ECODObj::S16);
    etharmEntry1A02.objs[10] = ECODObj(0x6201, 0x0b, ECODObj::S16);
    etharmEntry1A02.objs[11] = ECODObj(0x6201, 0x0c, ECODObj::S16);
    etharmEntry1A02.objs[12] = ECODObj(0x6201, 0x0d, ECODObj::U16);
    etharmEntry1A02.objs[13] = ECODObj(0x6201, 0x0e, ECODObj::U16);
    etharmEntry1A02.objs[14] = ECODObj(0x6201, 0x0f, ECODObj::U16);
    etharmEntry1A02.objs[15] = ECODObj(0x6201, 0x10, ECODObj::U16);
    etharmEntry1A02.objs[16] = ECODObj(0x6201, 0x11, ECODObj::U16);
    etharmEntry1A02.objs[17] = ECODObj(0x6201, 0x12, ECODObj::U16);
    etharmEntry1A02.objs[18] = ECODObj(0x6201, 0x13, ECODObj::U16);
    etharmEntry1A02.objs[19] = ECODObj(0x6201, 0x14, ECODObj::U16);
    etharmEntry1A02.objs[20] = ECODObj(0x6201, 0x15, ECODObj::U16);
    etharmEntry1A02.objs[21] = ECODObj(0x6201, 0x16, ECODObj::U16);
    etharmEntry1A02.objs[22] = ECODObj(0x6201, 0x17, ECODObj::U16);
    etharmEntry1A02.objs[23] = ECODObj(0x6201, 0x18, ECODObj::U16);


    ECPdo etharmEntry1A03;
    etharmEntry1A03.index = 0x1A03;
    etharmEntry1A03.objs.resize(5);
    etharmEntry1A03.objs[0] = ECODObj(0x6205, 0x01, ECODObj::U16);
    etharmEntry1A03.objs[1] = ECODObj(0x6205, 0x02, ECODObj::U16);
    etharmEntry1A03.objs[2] = ECODObj(0x6205, 0x03, ECODObj::U32);
    etharmEntry1A03.objs[3] = ECODObj(0x6205, 0x04, ECODObj::S32);
    etharmEntry1A03.objs[4] = ECODObj(0x6205, 0x05, ECODObj::U32);
//    etharmEntry1A03.objs[5] = ECODObj(0x6205, 0x06, ECODObj::S8);
//    etharmEntry1A03.objs[6] = ECODObj(0x6205, 0x07, ECODObj::S8);
//    etharmEntry1A03.objs[7] = ECODObj(0x6205, 0x08, ECODObj::U16);
//    etharmEntry1A03.objs[8] = ECODObj(0x6205, 0x09, ECODObj::U16);
//    etharmEntry1A03.objs[9] = ECODObj(0x6205, 0x0A, ECODObj::U16);
//    etharmEntry1A03.objs[10] = ECODObj(0x6205, 0x0B, ECODObj::U8);
//    etharmEntry1A03.objs[11] = ECODObj(0x6205, 0x0C, ECODObj::U8);


    ECPdo etharmEntry1A04;
    etharmEntry1A04.index = 0x1A04;
    etharmEntry1A04.objs.resize(73);

    for(uint8_t i= 0; i <70;i++ )
    {
        etharmEntry1A04.objs[i] = ECODObj(0x6203, i + 0x01, ECODObj::U32);
    }

    etharmEntry1A04.objs[70] = ECODObj(0x6204, 0x01, ECODObj::U16);
    etharmEntry1A04.objs[71] = ECODObj(0x6204, 0x02, ECODObj::U16);
    etharmEntry1A04.objs[72] = ECODObj(0x6204, 0x03, ECODObj::U16);

    ECSync slaves[1];
    for (int i = 0; i < 1; i++)
    {
        slaves[i].alias = 0;
        slaves[i].position = i;

        slaves[i].OutputEntrys.resize(4);
        slaves[i].OutputEntrys[0] = etharmEntry1600;
        slaves[i].OutputEntrys[1] = etharmEntry1601;
        slaves[i].OutputEntrys[2] = etharmEntry1602;
        slaves[i].OutputEntrys[3] = etharmEntry1603;

        slaves[i].InputEntrys.resize(5);
        slaves[i].InputEntrys[0] = etharmEntry1A00;
        slaves[i].InputEntrys[1] = etharmEntry1A01;
        slaves[i].InputEntrys[2] = etharmEntry1A02;
        slaves[i].InputEntrys[3] = etharmEntry1A03;
        slaves[i].InputEntrys[4] = etharmEntry1A04;

        slaves[i].VenderID = ETHERARM_VID;
        slaves[i].ProductorID = ETHERARM_PID;

        t_netCfg[0].slaves.append(slaves[i]);
    }
    return t_netCfg;
}

void B03App::startThread()
{
    pThread3rd=new QThread(this);
    m_pAgv=new SrosAgv(this);
    QGamepadManager *t_pManger=QGamepadManager::instance();
    printf("Total %d GAMEPAD connected\n",t_pManger->connectedGamepads().count());
    if(t_pManger->connectedGamepads().count()>0){
        m_pGamePad=new QGamepad(t_pManger->connectedGamepads().at(0),this);
    }

//    m_pGamePad=new QGamepad(0,this);
//    m_pGamePad->moveToThread(pThread3rd);
    m_pAgv->moveToThread(pThread3rd);
    connect(pThread3rd,SIGNAL(finished()),this,SLOT(on_sigaStopReceived()));
    m_pThread3Timer=new QTimer();
//    m_pThread3Timer->moveToThread(pThread3rd);
    m_pThread3Timer->setInterval(50);

    connect(m_pThread3Timer,SIGNAL(timeout()),
            this,SLOT(on_loopThread3rd()));
//    m_pwrBrd.Init();
//    m_pwrBrd.moveToThread(pThread3rd);
    pThread3rd->start();
    emit m_pAgv->init();
//    if(t_pManger->connectedGamepads().count()>0){
        emit m_pThread3Timer->start();
//    }

    m_pLHandTool=new HandTools();
    m_pRHandTool=new HandTools();
//    SerialPortNameParameter,1747633513.619104: usbcan: ERR: unsigned int VCI_StartCAN(unsigned int, unsigned int, unsigned int)<1053>: device not opened

//    SerialParityParameter,
//    SerialBaudRateParameter,
//    SerialDataBitsParameter,
//    SerialStopBitsParameter,
//    m_lHandMdbMaster=new QModbusRtuSerialMaster();
//    m_lHandMdbMaster->setConnectionParameter(QModbusDevice::SerialPortNameParameter,"ttyACM1");
//    m_lHandMdbMaster->setConnectionParameter(QModbusDevice::SerialParityParameter,QSerialPort::NoParity);
//    m_lHandMdbMaster->setConnectionParameter(QModbusDevice::SerialBaudRateParameter,QSerialPort::Baud115200);
//    m_lHandMdbMaster->setConnectionParameter(QModbusDevice::SerialDataBitsParameter,QSerialPort::Data8);
//    m_lHandMdbMaster->setConnectionParameter(QModbusDevice::SerialStopBitsParameter,QSerialPort::OneStop);
//    m_lHandMdbMaster->connectDevice();

//    m_rHandMdbMaster=new QModbusRtuSerialMaster();
//    m_rHandMdbMaster->setConnectionParameter(QModbusDevice::SerialPortNameParameter,"ttyACM0");
//    m_rHandMdbMaster->setConnectionParameter(QModbusDevice::SerialParityParameter,QSerialPort::NoParity);
//    m_rHandMdbMaster->setConnectionParameter(QModbusDevice::SerialBaudRateParameter,QSerialPort::Baud115200);
//    m_rHandMdbMaster->setConnectionParameter(QModbusDevice::SerialDataBitsParameter,QSerialPort::Data8);
//    m_rHandMdbMaster->setConnectionParameter(QModbusDevice::SerialStopBitsParameter,QSerialPort::OneStop);
//    m_rHandMdbMaster->connectDevice();

//    m_pLHandTool->bindClient(m_lHandMdbMaster);
//    m_pRHandTool->bindClient(m_rHandMdbMaster);

    m_pLHandTool->bindSerialPort("ttyACM0");
    m_pRHandTool->bindSerialPort("ttyACM1");

//    m_pLHandTool->setToolType(HandTools::Hand);
//    m_pRHandTool->setToolType(HandTools::Hand);

    m_pLHandTool->start();
    m_pRHandTool->start();


    m_threadRunFlag=true;

    pthread_attr_t attr;
    pthread_attr_setschedpolicy(&attr,SCHED_FIFO);
    pthread_attr_setinheritsched(&attr, PTHREAD_EXPLICIT_SCHED);
    pthread_t thread=getpid();
    sched_param sched;
    sched.sched_priority = 50;

    RegistApp(this);
    pthread_create(&thread,NULL,B03App::Thread1st,NULL);
    pthread_setschedparam(thread, SCHED_FIFO, &sched);

    pthread_attr_t attr2;
    pthread_attr_setschedpolicy(&attr2,SCHED_FIFO);
    pthread_attr_setinheritsched(&attr2, PTHREAD_EXPLICIT_SCHED);
    pthread_t thread2=getpid();
    sched_param sched2;
    sched2.sched_priority = 50;

    pthread_create(&thread2,NULL,B03App::Thread2nd,NULL);
    pthread_setschedparam(thread2, SCHED_FIFO, &sched2);
}

void B03App::stopThread()
{
    if(nullptr!=pThread3rd){
        pThread3rd->quit();
    }
    m_threadRunFlag=false;
}

bool B03App::eventFilter(QObject *watched, QEvent *event)
{
    if (event->type() == QEvent::KeyPress) {
        QKeyEvent *keyEvent = static_cast<QKeyEvent *>(event);
        if (keyEvent->key() == Qt::Key_C && keyEvent->modifiers() == Qt::ControlModifier) {
            // 处理Ctrl+C
            qDebug() << "Ctrl+C was pressed!";
            return true; // 返回true表示事件已处理，不再传递
        }
    }
    return QObject::eventFilter(watched,event);
}
static void set_latency_target(void)
{
    struct stats;
    int err;

    int latency_target_fd = open("/dev/cpu_dma_latency", O_RDWR);
    if (latency_target_fd == -1) {
        qDebug()<< "WARN: open /dev/cpu_dma_latency";
        return;
    }
    static int32_t latency_target_value = 0;
    err = write(latency_target_fd, &latency_target_value, 4);
    if (err < 1) {
        close(latency_target_fd);
        return;
    }
    printf("# /dev/cpu_dma_latency set to %dus\n", latency_target_value);
}
B03App* B03App::pRegApp=nullptr;
bool B03App::m_threadRunFlag=false;

void sigint_handler2 (int sig)
{
    printf("Received SIGINT signal2...");

    exit(0);
}
void *B03App::Thread1st(void *a_param)
{
    Q_UNUSED(a_param)

    signal(SIGINT, sigint_handler2);
    set_latency_target();
    pRegApp->init();
    timespec res;
    if (!clock_getres(CLOCK_REALTIME, &res)){
//        qDebug()<<"Clock resolution" <<1e12 * res.tv_sec + res.tv_nsec;
    }
    m_threadRunFlag=true;
    timespec wakeupTime;
    timespec sleepTime;
    timespec sleepDur;
    timespec tmpTime;
    uint64_t wakeupStamp,sleepStamp;
    static uint64_t wakeupCnt;
    static uint64_t lastWakeupStamp;
    static uint64_t firstStamp;
    static uint32_t loopCnt;
    static uint32_t loopFreq;
    static uint32_t maxStamp;
    static uint32_t minStamp;

    clock_gettime(CLOCK_REALTIME,&wakeupTime);
    wakeupStamp=wakeupTime.tv_sec*1000000000+wakeupTime.tv_nsec;
    lastWakeupStamp=wakeupStamp;
    loopCnt=0;
    minStamp=2000000;
    maxStamp=0;
    clock_gettime(CLOCK_REALTIME,&tmpTime);
    firstStamp=tmpTime.tv_sec*1000000000+tmpTime.tv_nsec;
    wakeupCnt=0;
    while(m_threadRunFlag){
        pRegApp->loop();

        clock_gettime(CLOCK_REALTIME,&sleepTime);
        sleepStamp=sleepTime.tv_sec*1000000000+sleepTime.tv_nsec;
        wakeupCnt++;

//        uint64_t sleepNsec=firstStamp+1000000*wakeupCnt-sleepStamp+500;
        uint64_t sleepNsec=firstStamp+500000*wakeupCnt-sleepStamp+500;
        sleepDur.tv_sec=0;
        sleepDur.tv_nsec=sleepNsec;
        int s=clock_nanosleep(CLOCK_REALTIME,0,&sleepDur,NULL);

        loopCnt++;
        clock_gettime(CLOCK_REALTIME,&wakeupTime);
        wakeupStamp=wakeupTime.tv_sec*1000000000+wakeupTime.tv_nsec;
        uint32_t sleepTimens=wakeupStamp-sleepStamp;


        if(sleepTimens>maxStamp){maxStamp=sleepTimens;}
        if(sleepTimens<minStamp){minStamp=sleepTimens;}
        if((wakeupStamp-lastWakeupStamp)>=1000000000){
            loopFreq=loopCnt;
//            printf("Thread 1st loop rate is %d,sleeptime %d,max %d ,min %d\n",
//                   loopFreq,int(wakeupStamp-sleepStamp),maxStamp,minStamp);
//            printf("wakeupStamp is %ld ,lastWakeupStamp is %ld\n",
//                   wakeupStamp,lastWakeupStamp);
            loopCnt=0;
            minStamp=2000000;
            maxStamp=0;
            lastWakeupStamp=wakeupStamp;
        }
    }
    return nullptr;
}
uint32_t loopStamp=0;
void *B03App::Thread2nd(void *a_param)
{
    Q_UNUSED(a_param)
    set_latency_target();
    timespec res;
    if (!clock_getres(CLOCK_REALTIME, &res)){
//        qDebug()<<"Clock resolution" <<1e12 * res.tv_sec + res.tv_nsec;
    }
//    pRegApp->m_imu.init();
    pRegApp->m_rosIf.init();
//    pRegApp->m_usbCanDev.init();
    m_threadRunFlag=true;
    timespec wakeupTime;
    timespec sleepTime;
    timespec sleepDur;
    timespec tmpTime;
    uint64_t wakeupStamp,sleepStamp;
    static uint64_t wakeupCnt;
    static uint64_t firstStamp;
    static uint32_t loopCnt;
    static uint64_t lastWakeupStamp;
    static uint32_t loopFreq;
    static uint32_t maxStamp;
    static uint32_t minStamp;
    clock_gettime(CLOCK_REALTIME,&wakeupTime);
    //Calculate loop frequency

    wakeupStamp=wakeupTime.tv_sec*1000000000+wakeupTime.tv_nsec;
    lastWakeupStamp=wakeupStamp;
    loopCnt=0;
    minStamp=2000000;
    maxStamp=0;
    clock_gettime(CLOCK_REALTIME,&tmpTime);
    firstStamp=tmpTime.tv_sec*1000000000+tmpTime.tv_nsec;
    wakeupCnt=0;

    while(m_threadRunFlag){
//        pRegApp->m_usbCanDev.preLoop();
//        pRegApp->m_imu.loop();
        if(!pRegApp->m_jointPdoConfigStep<4){
            //Check pdo configuration
//            switch(pRegApp->m_jointPdoConfigStep){

//            };
            //Config pdo
        }else{
            //Decode joint tpdo
//            for(int i=0;i<pRegApp->m_usbCanDev.output.framse.count();i++){
//                uint8_t jointId=pRegApp->m_usbCanDev.output.framse[i].frameId()&0x7F;
//                uint8_t pdoId=pRegApp->m_usbCanDev.output.framse[i].frameId()&0x780;
//                uint64_t payload=pRegApp->m_usbCanDev.output.framse[i].payload().toULongLong();
//                switch(pdoId){
//                case 180://TPDO1
//                    pRegApp->m_joints[jointId].input.Obj607700CurrActVal=payload&0xFFFF;
//                    pRegApp->m_joints[jointId].input.Obj604100Staword=(payload>>16)&0xFFFF;
//                    break;
//                case 280://TPDO2
//                    pRegApp->m_joints[jointId].input.Obj606400PosActVal=payload&0xFFFFFFFF;
//                    pRegApp->m_joints[jointId].input.Obj606CVelActVal=(payload>>32)&0xFFFFFFFFF;
//                    break;
//                default:
//                    break;
//                }
//            }
//            for(int i=0;i<4;i++){
//                pRegApp->m_joints[i].preLoop();
//                pRegApp->m_joints[i].aftLoop();
//                //Encode joint rpdo
//                QCanBusFrame t_Frame;
//                t_Frame.setFrameId(0x200+i);
//                quint64 t_data;
//                t_data=(((uint64_t)pRegApp->m_joints[i].output.Obj604000Ctrlword&0xFFFF)<<32)|
//                        ((uint64_t)pRegApp->m_joints[i].output.Obj607A00TgtPos&0xFFFFFFFF);
//                t_Frame.setPayload(QByteArray((char*)&t_data,8));
//                pRegApp->m_usbCanDev.input.frames.append(t_Frame);

//            }
        }

//        pRegApp->m_usbCanDev.aftLoop();


        pRegApp->m_rosIf.loop();
        clock_gettime(CLOCK_REALTIME,&sleepTime);
        sleepStamp=sleepTime.tv_sec*1000000000+sleepTime.tv_nsec;
        wakeupCnt++;

        uint64_t sleepNsec=firstStamp+1000000*wakeupCnt-sleepStamp+500;
        sleepDur.tv_sec=0;
        sleepDur.tv_nsec=sleepNsec;
        int s=clock_nanosleep(CLOCK_REALTIME,0,&sleepDur,NULL);

        clock_gettime(CLOCK_REALTIME,&wakeupTime);

        loopCnt++;
        loopStamp=wakeupCnt;
        wakeupStamp=wakeupTime.tv_sec*1000000000+wakeupTime.tv_nsec;

        uint32_t sleepTimens=wakeupStamp-sleepStamp;
        if(sleepTimens>maxStamp){maxStamp=sleepTimens;}
        if(sleepTimens<minStamp){minStamp=sleepTimens;}
        if((wakeupStamp-lastWakeupStamp)>=1000000000){
            loopFreq=loopCnt;
//            printf("Thread 2nd loop rate is %d,sleeptime %d,max %d ,min %d\n",
//                   loopFreq,int(wakeupStamp-sleepStamp),maxStamp,minStamp);
            loopCnt=0;
            minStamp=2000000;
            maxStamp=0;
            lastWakeupStamp=wakeupStamp;
        }
    }
    return nullptr;
}

void *B03App::RegistApp(B03App *a_ptr)
{
    pRegApp=a_ptr;
    return nullptr;
}



uint32_t preloopCntr=0;
void B03App::loop()
{
     uint64_t t_EcatPosBase;
    //Read
    m_IghMaster.preLoop();

    for (int i = 0; i < CHASSIS_MOTOR_NUM; i++)// i presents the wheel joint num;
    {
            t_EcatPosBase = 0x620100 + i * 0x1 ;

            m_chassis_drivers.motorOutput[i].pos= m_IghMaster.readPdo(t_EcatPosBase + 0x01).toFloat();
            m_chassis_drivers.motorOutput[i].vel= m_IghMaster.readPdo(t_EcatPosBase + 0x05).toFloat();
            m_chassis_drivers.motorOutput[i].curr=m_IghMaster.readPdo(t_EcatPosBase + 0x09).toInt();
            m_chassis_drivers.motorOutput[i].err= m_IghMaster.readPdo(t_EcatPosBase + 0x0D).toUInt();
            m_chassis_drivers.motorOutput[i].sta= m_IghMaster.readPdo(t_EcatPosBase + 0x11).toUInt();
            m_chassis_drivers.motorOutput[i].gpio=m_IghMaster.readPdo(t_EcatPosBase + 0x15).toUInt();
    }

//            t_EcatPosBase = 0x620500;

//            m_chassis_drivers.BMS_Output.batStus.word = m_IghMaster.readPdo(t_EcatPosBase + 0x1).toUInt();
//            m_chassis_drivers.BMS_Output.current = (int16_t)m_IghMaster.readPdo(t_EcatPosBase + 0x2).toInt();
//            m_chassis_drivers.BMS_Output.maxVol = m_IghMaster.readPdo(t_EcatPosBase + 0x3).toUInt();
//            m_chassis_drivers.BMS_Output.minVol = m_IghMaster.readPdo(t_EcatPosBase + 0x4).toUInt();
//            m_chassis_drivers.BMS_Output.totalVol = m_IghMaster.readPdo(t_EcatPosBase + 0x5).toUInt();
//            m_chassis_drivers.BMS_Output.maxTemp = (int8_t)m_IghMaster.readPdo(t_EcatPosBase + 0x6).toInt();
//            m_chassis_drivers.BMS_Output.minTemp = (int8_t)m_IghMaster.readPdo(t_EcatPosBase + 0x7).toInt();
//            m_chassis_drivers.BMS_Output.cycles = m_IghMaster.readPdo(t_EcatPosBase + 0x8).toUInt();
//            m_chassis_drivers.BMS_Output.curBattery = m_IghMaster.readPdo(t_EcatPosBase + 0x9).toUInt();
//            m_chassis_drivers.BMS_Output.totalBattery = m_IghMaster.readPdo(t_EcatPosBase + 0x0A).toUInt();
//            m_chassis_drivers.BMS_Output.switchState = (uint8_t)m_IghMaster.readPdo(t_EcatPosBase + 0x0B).toUInt();
//            m_chassis_drivers.BMS_Output.reserved=0;

            t_EcatPosBase = 0x620500;

            m_chassis_drivers.bms_LeadAcidOutput.curPctofBattary = m_IghMaster.readPdo(t_EcatPosBase + 0x01).toUInt();
            m_chassis_drivers.bms_LeadAcidOutput.totalVol = m_IghMaster.readPdo(t_EcatPosBase + 0x02).toUInt();
            m_chassis_drivers.bms_LeadAcidOutput.curBattary = m_IghMaster.readPdo(t_EcatPosBase + 0x03).toUInt();
            m_chassis_drivers.bms_LeadAcidOutput.current = m_IghMaster.readPdo(t_EcatPosBase + 0x04).toUInt();
            m_chassis_drivers.bms_LeadAcidOutput.leftTime = m_IghMaster.readPdo(t_EcatPosBase + 0x05).toUInt();

            t_EcatPosBase = 0x620300;
            for(int i =0 ; i< RGBW_NUM ; i++)
            {
                m_chassis_drivers.a_RGBWOutput[i] =  m_IghMaster.readPdo(t_EcatPosBase + 0x1*i).toUInt();
            }

            t_EcatPosBase = 0x620400;


            m_chassis_drivers.quickStop =  m_IghMaster.readPdo(t_EcatPosBase + 0x1).toUInt();
//            m_chassis_drivers.collisionF =  m_IghMaster.readPdo(t_EcatPosBase + 0x2).toUInt();
            m_chassis_drivers.inputBootKey =  m_IghMaster.readPdo(t_EcatPosBase + 0x3).toUInt();

            t_EcatPosBase = 0x611400;
            m_chassis_drivers.collisionF= m_IghMaster.readPdo(t_EcatPosBase + 0x1).toUInt();


            t_EcatPosBase = 0x611500;
            m_chassis_drivers.collisionB = m_IghMaster.readPdo(t_EcatPosBase + 0x1).toUInt();

            m_chassis_drivers.preLoop();

    if(preloopCntr<200){
        preloopCntr++;
    }else{
        preloopCntr=0;
//        printf("----------------------\n");
    }

        //Ds402 joints
    if(m_IghMaster.ready()){

    }else{

    }

//    memcpy(&m_rosIf.i_staMsg.bms.batChargeStus, &m_chassis_drivers.BMS_Output.batStus.word, 4);
//    m_rosIf.i_staMsg.bms.curBattery = m_chassis_drivers.BMS_Output.curBattery;
//    m_rosIf.i_staMsg.bms.current = m_chassis_drivers.BMS_Output.current;
//    m_rosIf.i_staMsg.bms.maxTemp = m_chassis_drivers.BMS_Output.maxTemp;
//    m_rosIf.i_staMsg.bms.minTemp = m_chassis_drivers.BMS_Output.minTemp;
//    m_rosIf.i_staMsg.bms.maxVol = m_chassis_drivers.BMS_Output.maxVol;
//    m_rosIf.i_staMsg.bms.minVol = m_chassis_drivers.BMS_Output.minVol;
//    m_rosIf.i_staMsg.bms.cycles = m_chassis_drivers.BMS_Output.cycles;
//    m_rosIf.i_staMsg.bms.totalBattery = m_chassis_drivers.BMS_Output.totalBattery;
//    m_rosIf.i_staMsg.bms.totalVol = m_chassis_drivers.BMS_Output.totalVol;

    m_rosIf.i_staMsg.bmsLeadAcid.curPctofBattary = m_chassis_drivers.bms_LeadAcidOutput.curPctofBattary;//%
    m_rosIf.i_staMsg.bmsLeadAcid.totalVol = m_chassis_drivers.bms_LeadAcidOutput.totalVol * 0.01f;//V
    m_rosIf.i_staMsg.bmsLeadAcid.curBattary = m_chassis_drivers.bms_LeadAcidOutput.curBattary;//mAh
    if(m_chassis_drivers.bms_LeadAcidOutput.current >> 31)
    {
      m_rosIf.i_staMsg.bmsLeadAcid.current = (~((m_chassis_drivers.bms_LeadAcidOutput.current & 0x7FFF)-1)) | 0x8000;
    }else
     {
    m_rosIf.i_staMsg.bmsLeadAcid.current = m_chassis_drivers.bms_LeadAcidOutput.current;
    }

    m_rosIf.i_staMsg.bmsLeadAcid.leftTime =  m_chassis_drivers.bms_LeadAcidOutput.leftTime; //s


    //speed decode

    float R = 0.0825f; //wheel radius m/s
    float D = 0.50f;   //wheel distance m

    m_rosIf.i_staMsg.motorStaSpeed[0] = m_chassis_drivers.motorOutput[0].vel * R;
    m_rosIf.i_staMsg.motorStaSpeed[1] = m_chassis_drivers.motorOutput[1].vel * R ;

    m_rosIf.i_staMsg.motorPos[0] = m_chassis_drivers.motorOutput[0].pos *R;
    m_rosIf.i_staMsg.motorPos[1] = m_chassis_drivers.motorOutput[1].pos *R;

    m_rosIf.i_staMsg.speed = (m_chassis_drivers.motorOutput[1].vel + m_chassis_drivers.motorOutput[0].vel) *R/2.0 *1.000f;
    m_rosIf.i_staMsg.angularSpeed = (m_chassis_drivers.motorOutput[1].vel - m_chassis_drivers.motorOutput[0].vel)*R/2.0/(D/2.0)*1.000f;

    m_rosIf.i_staMsg.quickStop =  m_chassis_drivers.quickStop;
    m_rosIf.i_staMsg.collisionF =  m_chassis_drivers.collisionF;
    m_rosIf.i_staMsg.collisionB =  m_chassis_drivers.collisionB;


    m_chassis_drivers.motorInput[0].refVel=  (m_rosIf.o_tgtMsg.speed - m_rosIf.o_tgtMsg.angularSpeed*(D/2.0))/R ;
    m_chassis_drivers.motorInput[1].refVel=  (m_rosIf.o_tgtMsg.speed + m_rosIf.o_tgtMsg.angularSpeed*(D/2.0))/R ;

//    m_chassis_drivers.motorInput[0].profAcc = m_rosIf.o_tgtMsg.motorAcc[0];
//    m_chassis_drivers.motorInput[1].profAcc = m_rosIf.o_tgtMsg.motorAcc[1];
    m_chassis_drivers.motorInput[0].profAcc = 15.0f;
    m_chassis_drivers.motorInput[1].profAcc = 15.0f;

    memcpy(m_chassis_drivers.a_RGBWInput, &m_rosIf.o_tgtMsg.lambRgbw,sizeof(m_rosIf.o_tgtMsg.lambRgbw));


        t_EcatPosBase =  0x720100;
        for(int i = 0 ; i < CHASSIS_MOTOR_NUM ; i++)
        {

            m_IghMaster.writePdo(t_EcatPosBase + 0x01 + i*0x1, m_chassis_drivers.motorInput[i].refPos * 1.000f);
            m_IghMaster.writePdo(t_EcatPosBase + 0x05 + i*0x1, m_chassis_drivers.motorInput[i].refVel * 1.000f);
            m_IghMaster.writePdo(t_EcatPosBase + 0x09 + i*0x1, m_chassis_drivers.motorInput[i].refCurr);
            m_IghMaster.writePdo(t_EcatPosBase + 0x0D + i*0x1, m_chassis_drivers.motorInput[i].mode);
         }

        t_EcatPosBase =  0x720200;
        for(int i = 0 ; i < CHASSIS_MOTOR_NUM ; i++)
        {
            m_IghMaster.writePdo(t_EcatPosBase + 0x01 + i*0x1, m_chassis_drivers.motorInput[i].profAcc);
            m_IghMaster.writePdo(t_EcatPosBase + 0x05 + i*0x1, m_chassis_drivers.motorInput[i].profVel);
        }

        t_EcatPosBase = 0x720300;
        for(int i= 0; i< RGBW_NUM; i++)
        {
            m_IghMaster.writePdo(t_EcatPosBase + 0x01 + i*0x1, m_chassis_drivers.a_RGBWInput[i]);
        }

        t_EcatPosBase =  0x720400;
        m_IghMaster.writePdo(t_EcatPosBase + 0x01, m_rosIf.o_tgtMsg.contactor);

        t_EcatPosBase =  0x711200;
        m_IghMaster.writePdo(t_EcatPosBase + 0x01, m_rosIf.o_tgtMsg.rgbwCmdFlg);

        t_EcatPosBase =  0x711300;
        m_IghMaster.writePdo(t_EcatPosBase + 0x01, m_rosIf.o_tgtMsg.resetErr);

        t_EcatPosBase =  0x701400;
        m_IghMaster.writePdo(t_EcatPosBase + 0x01, m_rosIf.o_tgtMsg.alarmCmdFlag);

    m_IghMaster.aftLoop();

}

void B03App::loopSM()
{
    //State change condition
    switch (m_appState) {
    case Uninitalized:
//        if(init())swit2State(SelfChecking);
        swit2State(SelfChecking);
        break;
    case SelfChecking:
        if(m_rosIf.msg013online()&&
                m_rosIf.msg022online()&&
                m_IghMaster.ready()){
            if(m_rosIf.o_req_init_shot){
                swit2State(Running_Init);
                m_rosIf.o_req_init_shot=false;
            }
        }
        break;
    case Error:
        if(m_rosIf.o_req_init_shot){
            swit2State(Running_Init);
            m_rosIf.o_req_init_shot=false;
        }
        break;
    case Running_Init:
//        if(m_pwrBrd.output.isMotionpwrOn){
            swit2State(Running_Idle);
//        }
        //Check Error
        break;
    case Running_Idle:
        if(m_rosIf.o_motor_mode==DS402Joint::CyclicSyncPosition){
            swit2State(Running_PosPreMove);
        }else if(m_rosIf.o_motor_mode==DS402Joint::ProfileTorque){
            swit2State(Running_TorqMode);
        }else if(m_rosIf.o_motor_mode==DS402Joint::MitMixMode){
            swit2State(Running_MitMode);
        }
        break;
    case Running_TorqMode:
        if(m_rosIf.o_motor_mode!=DS402Joint::ProfileTorque){
            swit2State(Running_Idle);
        }
        break;
    case Running_VelMode:
//        if(m_rosIf.o_motor_mode!=DS402Joint::CyclicSyncTorque){
//            swit2State(Running_Idle);
//        }
        //Temply not use
        break;
    case Running_PosPreMove:
        if(m_rosIf.o_motor_mode!=DS402Joint::CyclicSyncPosition){
            swit2State(Running_Idle);
        }else {
            bool t_jointPremoveReady=true;
//            for(int i=0;i<TOTAL_JOINTCNT;i++){
////                if(!m_joints[i].output.ready)t_jointPremoveReady=false;
//            }
            if(t_jointPremoveReady)swit2State(Running_PosMode);
        }
        break;
    case Running_PosMode:
        if(m_rosIf.o_motor_mode!=DS402Joint::CyclicSyncPosition){
            swit2State(Running_Idle);
        }
        //Check error
        break;
    case Running_MitMode:
        if(m_rosIf.o_motor_mode!=DS402Joint::MitMixMode){
            swit2State(Running_Idle);
        }
        break;
    case Disabled:
        break;
    }
    //Du
    switch (m_appState) {
    case Uninitalized:
        break;
    case SelfChecking:

        break;
    case Error:
//        for(int i=0;i<TOTAL_JOINTCNT;i++){
////            m_joints[i].input.enable=false;
//        }
        break;
    case Running_Init:
        //Do nothing
        break;
    case Running_Idle:
        break;
    case Running_TorqMode:
        break;
    case Running_VelMode:
        break;
    case Running_PosPreMove:
        break;
    case Running_PosMode:
        break;
    case Running_MitMode:
        break;
    case Disabled:
//        for(int i=0;i<TOTAL_JOINTCNT;i++){
////            m_joints[i].input.enable=false;
//        }
        break;
    }
}

void B03App::swit2State(B03App::B03AppState a_destState)
{
    if(m_appState==a_destState)return;
    //Ex
    switch (m_appState) {
    case Uninitalized:
        break;
    case SelfChecking:
        break;
    case Error:
        break;
    case Running_Init:
        break;
    case Running_Idle:
        break;
    case Running_TorqMode:
        break;
    case Running_VelMode:
        break;
    case Running_PosPreMove:
        break;
    case Running_PosMode:
        break;
    case Running_MitMode:
        break;
    case Disabled:
        break;
    }

    //En
    switch (m_appState) {
    case Uninitalized:
        break;
    case SelfChecking:
        break;
    case Error:
        break;
    case Running_Init:
        break;
    case Running_Idle:
        break;
    case Running_TorqMode:
        break;
    case Running_VelMode:
        break;
    case Running_PosPreMove:
        break;
    case Running_PosMode:
        break;
    case Running_MitMode:
        break;
    case Disabled:
        break;
    }
}

void B03App::on_loopThread3rd()
{
    //Deadarea
//    float moveFb,rotateLR;
//    if(m_pGamePad->axisLeftY()>0.1f){
//        moveFb=-(m_pGamePad->axisLeftY()-0.1f);
//    }else if(m_pGamePad->axisLeftY()<-0.1f){
//        moveFb=-(m_pGamePad->axisLeftY()+0.1f);
//    }else{
//        moveFb=0;
//    }
//    if(m_pGamePad->axisLeftX()>0.1f){
//        rotateLR=-(m_pGamePad->axisLeftX()-0.1f);
//    }else if(m_pGamePad->axisLeftX()<-0.1f){
//        rotateLR=-(m_pGamePad->axisLeftX()+0.1f);
//    }else{
//        rotateLR=0;
//    }
//    m_pAgv->setMoveVel(m_rosIf.o_tgtMsg.agvVelX,m_rosIf.o_tgtMsg.agvRotZ);
//    m_pAgv->setMoveVel(moveFb*0.2,rotateLR*0.2);

//    m_pLHandTool->input.cmd=m_rosIf.o_tgtMsg.hands.lHandCmd;
//    m_pRHandTool->input.cmd=m_rosIf.o_tgtMsg.hands.rHandCmd;
//    for(int i=0;i<6;i++){
//        m_pLHandTool->input.tgtPos[i]=m_rosIf.o_tgtMsg.lHandAngle[i];
//        m_pRHandTool->input.tgtPos[i]=m_rosIf.o_tgtMsg.rHandAngle[i];
//    }
//    m_pLHandTool->loop();
//    m_pRHandTool->loop();

//    for(int i=0;i<6;i++){
//        m_rosIf.i_staMsg.lHandAngle[i]=m_pLHandTool->output.currPos[i];
//        m_rosIf.i_staMsg.rHandAngle[i]=m_pRHandTool->output.currPos[i];
    //    }
}

void B03App::on_sigaStopReceived()
{
    this->stopThread();
}

