/* ****************************************************
 * \copyright (C)2023,CETC。
 * \file usbcandevs.h
 * \brief USB转CAN设备上所挂载设备的接口实现，包含颈部电机、腿部加速度计
 * \see R/RH170G001B03.SSD  软件概要设计说明 V0.0.0
 * \author Huanghao
 * \date 2023/12/16
 * \version 0.0.0 尚未正式提交
 * \history1
 * ***************************************************/
#ifndef USBCANDEVS_H
#define USBCANDEVS_H

#include <QObject>
#include "controlcan.h"
#include <QCanBusFrame>
#include <QVector>
//#include "platformDefine.h"

/*!
 * \brief UsbCanDevs类实现USB转CAN设备上所挂载设备的接口，包括颈部电机、腿部加速度计
 */
class UsbCanDevs : public QObject
{
    Q_OBJECT
public:
    explicit UsbCanDevs(QObject *parent = nullptr);


    /*!
     * \brief UsbCanDevsInput结构体表示该模块的输出信息，下标表示颈部关节编号.\n
     * 关节编号详见platformDefine.h
     */
    struct UsbCanDevsInput{
        QVector<QCanBusFrame> frames;
//        float neckMot_p[2]; /*!< 颈部电机目标位置 rad */
//        float neckMot_v[2]; /*!< 颈部电机目标速度 rad/s */
//        float neckMot_t[2]; /*!< 颈部电机目标力矩 Nm */
//        float neckMot_kp[2];/*!< 颈部电机刚度系数 Nm/rad */
//        float neckMot_kd[2];/*!< 颈部电机阻尼系数 Nm/(rad/s) */
    };
    /*!
    * \brief UsbCanDevOutput结构体表示该模块的输出信息，下标表示颈部关节编号.\n
    * 关节编号详见platformDefine.h
    */
    struct UsbCanDevOutput{
        QVector<QCanBusFrame> framse;
//        float neckMot_p[2]; /*!< 颈部电机当前位置 rad */
//        float neckMot_v[2]; /*!< 颈部电机当前速度 rad/s */
//        float neckMot_t[2]; /*!< 颈部电机当前力矩 Nm */
//        bool neckMot_online[2]; /*!< 颈部电机在线标记 */
//        float legAcc[6][3]; /*!< 腿部加速度计数值，第一下标表示加速度计编号，第二下标表示
// 加速度计 X Y Z轴数值 ，单位 m/s^2*/
//        bool legAcc_online[6]; /*!< 腿部加速度计在线标记 */
    };
    /*!
     * \brief UsbCanDevConfig结构体表示该模块的配置信息
     */
    struct UsbCanDevConfig{
//        bool enable_legAcc_Can; /*!< 腿部加速度计CAN总线使能 */
//        bool enable_neckMot_Can; /*!< 颈部关节CAN总线使能 */
//        uint16_t legAcc_CanInd; /*!< 腿部加速度计CAN总线ID */
//        uint16_t neckMot_CanInd; /*!< 颈部关节CAN总线ID */
//        float neckMot_MaxTorq; /*!< 颈部关节最大转距,通讯用 Nm */
//        float neckMot_MaxPos; /*!< 颈部关节最大位置，通讯用 rad */
//        float neckMot_MaxVel; /*!< 颈部关节最大转速，通讯用 rad/s */
//        float neckMot_MaxKp; /*!< 颈部关节最大刚度系数，通讯用 */
//        float neckMOt_MaxKd; /*!< 颈部关节最大阻尼系数，通讯用 */
    };
    /*!
     * \brief input输入缓冲区实例
     */
    UsbCanDevsInput input;
    /*!
     * \brief output输出缓冲区实例
     */
    UsbCanDevOutput output;
    /*!
     * \brief init初始化
     * \return true - 成功 ，false - 失败
     */
    bool init();
    /*!
     * \brief loop轮询
     */
//    void loop();
    void preLoop();
    void aftLoop();

private:
/*!
 * \def MAX_CANRXBUF_SIZE CAN报文接收缓冲区大小
 */
#define MAX_CANRXBUF_SIZE (512)
    /*!
     * \brief m_rxLine CAN总线接收缓冲区，下标表示不同的序号
     */
    VCI_CAN_OBJ m_rxLine[2][MAX_CANRXBUF_SIZE];
    /*!
     * \brief m_legAccCanSta腿部加速度计所在CAN总线的状态
     */
    VCI_CAN_STATUS m_legAccCanSta;
    /*!
     * \brief m_neckMotCanSta颈部电机所在CAN总线的状态
     */
    VCI_CAN_STATUS m_neckMotCanSta;
    /*!
     * \brief m_cfg配置参数实例
     */
    UsbCanDevConfig m_cfg;

//    /*!
//     * \brief loopLegAcc轮询腿部加速度计
//     */
//    void loopLegAcc();
//    /*!
//     * \brief loopNeckMot轮询颈部关节
//     */
//    void loopNeckMot();
    /*!
     * \brief decodeAccData解析加速度计数据
     * \param ind加速度计序号
     * \param pdata指向CAN总线报文数据域，最大长度8
     */
    void decodeAccData(uint8_t ind,uint8_t *pdata);
    /*!
     * \brief decodeMotData解析颈部关节数据
     * \param ind关节编号
     * \param pdata指向CAN总线报文数据域，最大长度8
     */
    void decodeMotData(uint8_t ind,uint8_t *pdata);
    /*!
     * \brief transmitMotData发送颈部关节数据
     */
    void transmitMotData();
signals:

};

#endif // USBCANDEVS_H
