/* ****************************************************
 * \copyright (C)2023,CETC。
 * \file b03app.h
 * \brief 硬件通讯软件配置项
 * \see R/RH170G001B03.SSD  软件概要设计说明 V0.0.0
 * \author Huanghao
 * \date 2023/12/16
 * \version 0.0.0 尚未正式提交
 * \history1
 * ***************************************************/
#ifndef B03APP_H
#define B03APP_H

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <stdarg.h>
#include <unistd.h>
#include <fcntl.h>
#include <getopt.h>
#include <pthread.h>
#include <signal.h>
#include <sched.h>
#include <string.h>
#include <time.h>
#include <errno.h>
#include <limits.h>
#include <sys/stat.h>
#include <sys/types.h>
#include <sys/time.h>
#include <sys/resource.h>
#include <sys/utsname.h>
#include <sys/mman.h>
#include <sys/syscall.h>

#include <QObject>
#include <QtGamepad/QGamepad>
#include <QTimer>
#include "ds402joint.h"
//#include "xsenseimu.h"
#include "usbcandevs.h"

#include "ecighmaster.h"
#include "b03_dawl_rosinterface.h"
#include "powerboardv1.h"
#include "srosagv.h"
//#include "platformDefine.h"
#include "qthread.h"
#include "handtools.h"
#include "chassis_driver.h"
#include <QTextStream>

/*!
 * \brief B03App 类集成EtherCAT通讯、ROS通讯、关节状态控制、IMU通讯、电源版通讯等功能，
 * 通过ROS接口提供整机硬件访问接口
 */
class B03App : public QObject
{
    Q_OBJECT
public:
    explicit B03App(QObject *parent = nullptr);
    virtual ~B03App();

    /*!
     * \brief init 初始化
     * \return true - 成功， false - 失败
     */
    bool init();
    /*!
     * \brief timerEvent QObject定时器事件回调函数，通过startTimer()启动定时器
     * \param event 事件信息
     */
    void timerEvent(QTimerEvent *event) override;

    /*!
     * \brief m_IghMaster 基于Igh的EtherCAT主站
     */
    ECIghMaster m_IghMaster;

    /*!
     * \brief etherCatCfg 获得默认的EtherCAT网络配置
     * \return 默认的EtherCAT网络配置
     */
    QVector<ECNetCfg> etherCatCfg();


    int m_jointPdoConfigStep=0;
    /*!
     * \brief m_imu Xsense Mti-300 ARHS 姿态传感器接口实例
     */
//    XsenseImu m_imu;
    /*!
     * \brief m_rosIf ROS通讯接口实例
     */
    B03RosInterFace m_rosIf;
    /*!
     * \brief m_pwrBrd 电源板通讯接口实例
     */
//    PowerBoardV1 m_pwrBrd;
    /*!
     * \brief m_usbCanDev USBCAN设备接口实例
     */
    UsbCanDevs m_usbCanDev;

    /*!
     * \brief m_pAgv
     */
    SrosAgv* m_pAgv;


    QGamepad* m_pGamePad;

    QTimer* m_pThread3Timer;

    HandTools* m_pLHandTool;
    HandTools* m_pRHandTool;

    QModbusRtuSerialMaster* m_lHandMdbMaster;
    QModbusRtuSerialMaster* m_rHandMdbMaster;

    chassis_driver m_chassis_drivers;

    /*!
     * \brief startThread启动所有工作线程
     */
    void startThread();

    /*!
     * \brief stopThread停止所有工作线程
     */
    void stopThread();

    bool eventFilter(QObject *watched, QEvent *event)override;
    /*!
     * \brief B03AppState 枚举表示硬件的运行模式状态
     */
    enum B03AppState{
        Uninitalized=0,     /*!< 尚未初始化 */
        SelfChecking=1,     /*!< 正在自检 */
        Error=2,            /*!< 发生错误 */
        Running=0x10,       /*!< 运行中 */
        Running_Init=0x10,  /*!< 运行中，驱动器初始化 */
        Running_Idle=0x11,  /*!< 运行中，驱动器空闲 */
        Running_TorqMode=0x12,  /*!< 运行中，驱动器工作在力矩模式下 */
        Running_VelMode=0x13,   /*!< 运行中，驱动器工作在速度模式下 */
        Running_PosPreMove=0x18,/*!< 运行中，驱动器工作在位置模式下，正在预移动到起始点 */
        Running_PosMode=0x14,   /*!< 运行中，驱动器工作在位置模式下 */
        Running_MitMode=0x15,   /*!< 运行中，驱动器工作在Mit模式下 */
        Disabled=-1         /*!< 已禁用 */
    };
    /*!
     * \brief Thread1st 第一工作线程，包含电机模式控制、EtherCAT主站通讯
     * \param a_param 传入参数，目前为空
     * \return 空指针
     */
    static void* Thread1st(void * a_param);
    /*!
     * \brief Thread2nd 第二工作线程，包含ROS通讯、电源板通讯、IMU通讯、其他CAN设备通讯
     * \param a_param 传入参数，目前为空
     * \return 空指针
     */
    static void* Thread2nd(void * a_param);
    /*!
     * \brief pThread3rd 指向第三工作线程的指针，包括电源版通讯。\n
     * 其他需要QObject/QThread上下文环境的内容也可以放在这个线程运行
     */
    QThread* pThread3rd=nullptr;

    /*!
     * \brief pRegApp 已注册的实时工作实例
     */
    static B03App* pRegApp;
    /*!
     * \brief RegistApp 注册实时工作实例
     * \param a_ptr 指向工作实例
     * \return 空指针
     */
    static void *RegistApp(B03App* a_ptr);

protected:
    /*!
     * \brief m_threadRunFlag 工作线程运行标记，当此位为false时，工作线程退出运行
     */
    static bool m_threadRunFlag;
private:
    /*!
     * \brief m_appState 当前硬件运行模式实例
     */
    B03AppState m_appState=Uninitalized;

//    float_t m_cJointOffset[TOTAL_JOINTCNT]={};
//    float_t m_cForceOffset[2][6]={};
//    bool m_runFlag=false;
    /*!
     * \brief loop 轮询函数
     */
    void loop();
    /*!
     * \brief loopSM 状态机轮询函数
     */
    void loopSM();
    /*!
     * \brief swit2State 状态机状态转换函数
     * \param a_destState 目标状态
     */
    void swit2State(B03AppState a_destState);

signals:

public slots:
    void on_loopThread3rd();
    void on_sigaStopReceived();
};

#endif // B03APP_H
