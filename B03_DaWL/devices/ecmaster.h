/* ****************************************************
 * \copyright (C)2023,CETC。
 * \file b03app.h
 * \brief EtherCAT主站抽象接口
 * \see R/RH170G001B03.SSD  软件概要设计说明 V0.0.0
 * \author Huanghao
 * \date 2023/12/16
 * \version 0.0.0 尚未正式提交
 * \history1
 * ***************************************************/
#ifndef ECMASTER_H
#define ECMASTER_H

#include <QObject>
#include <QString>
#include <QVariant>
#include <QMap>

#include "ecnetcfg.h"

/*!
 * \brief ECMaster 定义抽象EtherCAT主站提供的接口，以便于进一步通过Igh/SOEM/KPA等主站
 * 实现对应功能
 */
class ECMaster : public QObject
{
    Q_OBJECT
public:
    /*!
     * \brief ECMaster QObject默认构造函数
     * \param parent QObject的父节点对象
     */
    explicit ECMaster(QObject *parent = nullptr);

    /*!
     * \brief loadCfg 从文件加载配置
     * \param a_CfgFileName 配置文件名称（含路径）
     * \param a_devInd 对应的主站设备序号
     * \return true - 成功 ，false - 失败
     */
    virtual bool loadCfg(QString a_CfgFileName,uint8_t a_devInd);
    /*!
     * \brief loadCfg 从配置结构体加载配置
     * \param a_ecNetCfg 包含配置信息的结构体
     * \param a_devInd 对应的主站设备序号
     * \return true - 成功 ，false - 失败
     */
    virtual bool loadCfg(ECNetCfg& a_ecNetCfg,uint8_t a_devInd);

//    /*!
//     * \brief The MasterState enum
//     */
//    enum MasterState{
//        //Temply not use
//    };
//    /*!
//     * \brief SlaveState枚举表示从站状态
//     */
//    enum SlaveState{
//        Slave_Init, /*!< 初始化 */
//        Slave_PreOP,/*!< PreOP */
//        Slave_SafeOP,/*!< SafeOP */
//        Slave_OP/*!< OP */
//    };
//    /*!
//     * \brief SlaveIO struct
//     */
//    struct SlaveIO{
//        SlaveState state;
//    };
    /*!
     * \brief init初始化
     * \return true - 成功 , false - 失败
     */
    virtual bool init();

    /*!
     * \brief preLoop前置轮询
     * \return true - 正常工作， false - 报错
     */
    virtual bool preLoop();
    /*!
     * \brief aftLoop后置轮询
     * \return true - 正常工作， false - 报错
     */
    virtual bool aftLoop();
    /*!
     * \brief stop停止
     */
    virtual void stop();

    /*!
     * \brief ready主站就绪，已可以输入PDO通讯数据
     * \return true - 就绪 ， false - 未就绪
     */
    virtual bool ready();
    /*!
     * \brief errStr获取错误描述文字
     * \return 错误描述文字
     */
    virtual QString errStr(){return m_errStr;};
    /*!
     * \brief readPdo 根据主站序号、从站序号、Index和Subindex获取PDO数据数值
     * \param a_masterId 主站序号，0～9
     * \param a_devInd 从站序号
     * \param a_objInd Index
     * \param a_objSubInd Subindex
     * \return QVariant类型表示的数据值
     */
    virtual QVariant readPdo(uint8_t a_masterId,uint8_t a_devInd,uint16_t a_objInd,uint16_t a_objSubInd);
    /*!
     * \brief readPdo 根据主站序号、从站序号、Index和Subindex组合的索引获取PDO数据数值，
     * 索引的16进制表示为：[24位留空][8位主站序号][8位从站序号][16位Index][8位Subindex]\n
     * 例如：主站0第0个从站的607Ah-00h对象索引为0x0000 0000 0060 7A00.\n
     * 例如：主站1第4个从站的6040h-00h对象索引为0x0000 0001 0460 4000.\n
     * \param a_PdoId 索引值
     * \return QVariant类型表示的数据值
     */
    virtual QVariant readPdo(uint64_t a_PdoId);

    /*!
     * \brief writePdo 根据主站序号、从站序号、Index和Subindex写入PDO数据数值
     * \param a_masterId 主站序号，0～9
     * \param a_devInd 从站序号
     * \param a_objInd Index
     * \param a_objSubInd Subindex
     * \param a_val QVariant类型表示的数据值
     * \return true - 写入成功 , false - 写入失败
     */
    virtual bool writePdo(uint8_t a_masterId, uint8_t a_devInd,
                          uint16_t a_objInd, uint16_t a_objSubInd,
                          const QVariant &a_val);
    /*!
     * \brief writePdo 根据主站序号、从站序号、Index和Subindex组合的索引写入PDO数据数值，
     * 索引的16进制表示为：[24位留空][8位主站序号][8位从站序号][16位Index][8位Subindex]\n
     * 例如：主站0第0个从站的607Ah-00h对象索引为0x0000 0000 0060 7A00.\n
     * 例如：主站1第4个从站的6040h-00h对象索引为0x0000 0001 0460 4000.\n
     * \param a_PdoId 索引值
     * \param a_val QVariant类型表示的数据值
     * \return true - 写入成功 , false - 写入失败
     */
    virtual bool writePdo(uint64_t a_PdoId, const QVariant &a_val);

    /*!
     * \brief writeSdo 根据主站序号、从站序号、Index和Subindex、数据类型写入SDO数据数值，
     * 阻塞函数，建议仅在初始化和PREOP阶段调用
     * \param a_masterId 主站序号，0～9
     * \param a_slaveInd 从站序号
     * \param a_Index Index
     * \param a_SubIndex Subindex
     * \param a_type 数据类型
     * \param a_val QVariant类型表示的数据值
     * \return true - 写入成功 , false - 写入失败
     */
    virtual bool writeSdo(uint8_t a_masterId,uint16_t a_slaveInd,uint16_t a_Index,uint16_t a_SubIndex,ECODObj::Type a_type,QVariant a_val);
    /*!
     * \brief readSdo 根据主站序号、从站序号、Index和Subindex、数据类型读出SDO数据数值，
     * 阻塞函数，建议仅在初始化和PREOP阶段调用
     * \param a_masterId 主站序号，0～9
     * \param a_slaveInd 从站序号
     * \param a_Index Index
     * \param a_SubIndex Subindex
     * \param a_type 数据类型
     * \param a_destVal 指向读取后数据存储位置的QVariant类型指针
     * \return true - 读出成功 , false - 读出失败
     */
    virtual bool readSdo(uint8_t a_masterId,uint16_t a_slaveInd,uint16_t a_Index,uint16_t a_SubIndex,ECODObj::Type a_type,QVariant* a_destVal);

protected:
    QString m_errStr;
signals:

};
#endif // ECMASTER_H
