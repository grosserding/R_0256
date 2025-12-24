/* ****************************************************
 * \copyright (C)2023,CETC。
 * \file ecighmaster.h
 * \brief 基于Igh开源主站实现ECMaster抽象主站接口
 * \see R/RH170G001B03.SSD  软件概要设计说明 V0.0.0
 * \author Huanghao
 * \date 2023/12/16
 * \version 0.0.0 尚未正式提交
 * \history1
 * ***************************************************/
#ifndef ECIGHMASTER_H
#define ECIGHMASTER_H

#include <QObject>
#include "ecmaster.h"
#include <QList>

#include "ecrt.h"

/*!
 * \brief ECIghMaster 基于Igh开源主站实现ECMaster抽象主站接口
 */
class ECIghMaster : public ECMaster
{
    Q_OBJECT
public:
    ECIghMaster();
    /*!
     * \brief loadCfg 从配置结构体加载配置
     * \param a_ecNetCfg 包含配置信息的结构体
     * \param a_devInd 对应的主站设备序号
     * \return true - 成功 ，false - 失败
     */
    virtual bool loadCfg(ECNetCfg& a_ecNetCfg, uint8_t a_devInd) override;

    /*!
     * \brief init初始化
     * \return true - 成功 , false - 失败
     */
    virtual bool init() override;

    /*!
     * \brief preLoop前置轮询
     * \return true - 正常工作， false - 报错
     */
    virtual bool preLoop() override;
    /*!
     * \brief aftLoop后置轮询
     * \return true - 正常工作， false - 报错
     */
    virtual bool aftLoop() override;

    /*!
     * \brief stop停止
     */
    virtual void stop() override;

    /*!
     * \brief ready主站就绪，已可以输入PDO通讯数据
     * \return true - 就绪 ， false - 未就绪
     */
    virtual bool ready() override;

    /*!
     * \brief readPdo 根据主站序号、从站序号、Index和Subindex组合的索引获取PDO数据数值，
     * 索引的16进制表示为：[24位留空][8位主站序号][8位从站序号][16位Index][8位Subindex]\n
     * 例如：主站0第0个从站的607Ah-00h对象索引为0x0000 0000 0060 7A00.\n
     * 例如：主站1第4个从站的6040h-00h对象索引为0x0000 0001 0460 4000.\n
     * \param a_PdoId 索引值
     * \return QVariant类型表示的数据值
     */
    virtual QVariant readPdo(uint64_t a_PdoId) override;
    /*!
     * \brief writePdo 根据主站序号、从站序号、Index和Subindex组合的索引写入PDO数据数值，
     * 索引的16进制表示为：[24位留空][8位主站序号][8位从站序号][16位Index][8位Subindex]\n
     * 例如：主站0第0个从站的607Ah-00h对象索引为0x0000 0000 0060 7A00.\n
     * 例如：主站1第4个从站的6040h-00h对象索引为0x0000 0001 0460 4000.\n
     * \param a_PdoId 索引值
     * \param a_val QVariant类型表示的数据值
     * \return true - 写入成功 , false - 写入失败
     */
    virtual bool writePdo(uint64_t a_PdoId,const QVariant &a_val) override;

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
    virtual bool readSdo(uint8_t a_masterId, uint16_t a_slaveInd,
                         uint16_t a_Index, uint16_t a_SubIndex,
                         ECODObj::Type a_type, QVariant* a_destVal) override;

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
    virtual bool writeSdo(uint8_t a_masterId,uint16_t a_slaveInd,
                          uint16_t a_Index, uint16_t a_SubIndex,
                          ECODObj::Type a_type, QVariant a_val) override;

protected:
    /*!
     * \brief ObjMap描述单个对象在Domain中的位置
     */
    struct ObjMap{
        ECODObj::Type type; /*!< 对象类型 */
        uint32_t domain_offset; /*!< 在Igh 主站 domain中的偏移地址，字节 */
        uint32_t domain_bitPos; /*!< 在Igh 主站 domain中对应地址下的偏移位，
只有位类型会有该参数 */
    };

    bool m_ready=false;
    timespec m_curTime,m_lastTime;
//    uint8_t m_masterId=0;
    QVector<ECNetCfg> m_ecNetCfgs;
    uint8_t m_masterCnt=0;
    ec_master_t* m_pMaster[10]={nullptr};
    ec_domain_t* m_pDomain[10]={nullptr};
    ec_domain_state_t m_domainState[10]={};
    QList<ec_slave_config_t*> m_slaveCfgList[10];
    QVector<ec_slave_config_state_t> m_slaveCfgStaList[10];
    QVector<ec_sdo_request_t*> m_slaveSdoChList[10];
    uint8_t* m_pDomainData[10];
    ec_master_state_t m_pMasterState[10];

    void printMasterInfo(ec_master_t* a_pMaster);
    QMap<uint64_t,ObjMap*> ObjMapList;
    QList<ec_pdo_entry_reg_t> InitMasterNetwork(ec_master_t* a_pMaster, uint8_t a_masterInd, ec_domain_t* a_pDomain, ECNetCfg &a_cfg, QList<ec_slave_config_t*> &a_slaveList);
};

#endif // ECIGHMASTER_H
