/* ****************************************************
 * \copyright (C)2023,CETC。
 * \file powerboardv1.h
 * \brief 电源板通讯，使用MODBUS-RTU主站类与电源板串口通讯
 * \see R/RH170G001B03.SSD  软件概要设计说明 V0.0.0
 * \author Huanghao
 * \date 2023/12/16
 * \version 0.0.0 尚未正式提交
 * \history1
 * ***************************************************/
#ifndef POWERBOARDV1_H
#define POWERBOARDV1_H

#include <QObject>
#include <QModbusRtuSerialMaster>
#include <QString>



/*!
 * \brief PowerBoardV1 类实现电源版通讯接口，通过MODBUS-RTU主站协议与电源板串口通讯
 */
class PowerBoardV1 : public QObject
{
    Q_OBJECT
public:
    /*!
     * \brief PowerBoardV1 QObject默认构造函数
     * \param parent QObject父对象指针
     */
    explicit PowerBoardV1(QObject *parent = nullptr);
    /*!
     * \brief Init 初始化
     * \return true - 成功， flase - 失败
     */
    bool Init();
    /*!
     * \brief loop 轮询
     */
    void loop();
    /*!
     * \brief StaReg1是从站对象字典内容，按位表示当前状态值
     */
    union StaReg1{
        uint16_t all;
        struct{
            uint16_t emgs:1;/*!< 急停按钮状态， 0 - 未按下 ，1 - 已按下 */
            uint16_t charging:1;/*!< 冲放电状态， 0 - 放电中 ，1 - 充电中 *///0-discharging,1-charging
            uint16_t modeSwitch:2;/*!< 工作模式， 0 - 就绪， 1 - 手动， 2- 自动 */
            uint16_t err_overcurrent:1;/*!< 电流过大报错 */
            uint16_t resvd0:11;
        };
    };
    /*!
     * \brief StaReg2是从站对象字典内容，按位表示当前状态值,预留不用
     */
    union StaReg2{
        uint16_t all;
        struct{
            uint16_t resvd0;
        };
    };
    /*!
     * \brief BitReg按位表示IO内容
     */
    union BitReg{
        uint16_t all;
        struct{
          uint16_t bit0:1;
          uint16_t bit1:1;
          uint16_t bit2:1;
          uint16_t bit3:1;
          uint16_t bit4:1;
          uint16_t bit5:1;
          uint16_t bit6:1;
          uint16_t bit7:1;
          uint16_t bit8:1;
          uint16_t bit9:1;
          uint16_t bit10:1;
          uint16_t bit11:1;
          uint16_t bit12:1;
          uint16_t bit13:1;
          uint16_t bit14:1;
          uint16_t bit15:1;
        };
    };
    /*!
     * \brief CmdReg1是从站对象字典内容，按位表示指令
     */
    union CmdReg1{
        uint16_t all;
        struct{
            uint16_t req_turnon_motionpwr:1; /*!< 请求开启动力电源 */
            uint16_t req_turnoff_motionpwr:1; /*!< 请求关闭动力电源 */
            uint16_t req_reseterr:1; /*!< 请求复位错误 */
            uint16_t req_setcfg:1; /*!< 请求写入配置 */
            uint16_t resvd0:12;
        };
    };

    /*!
     * \brief PowerBoardInput结构体表示该类的输入结构
     */
    struct PowerBoardInput{
        bool enable;/*!< 启用该类的标记 */
    };
    /*!
     * \brief PowerBoardOutput结构体表示该类的输出结构
     */
    struct PowerBoardOutput{
        bool online; /*!< 电源板在线标记 */
        bool isCtrlpwrOn;/*!< 控制电源开启标记 */
        bool isMotionpwrOn; /*!< 动力电源开启标记 */
        bool charging; /*!< 充电中标记 */
        bool error; /*!< 报错标记 */
        float bus_current; /*!< 电池电流 */
        float bus_voltage;/*!< 电池电压 */
    };
    /*!
     * \brief PowerBoardCfg结构体表示该类的配置结构
     */
    struct PowerBoardCfg{
        QString poartName="ttyACM1";/*!< 串口设备文件名 */
        float currentLmt=25;/*!< 电流限制值，A */
        int16_t ctrlpwr_autoon_time=1000;/*!< 控制电源的自动开启时间 */
        int16_t motionpwr_autoon_time=2500;/*!< 动力电源的自动开启时间 */
    };
    /*!
     * \brief PowerBoardRunStatus枚举表示模块的运行状态,以便自动配置电源板的参数。
     * 目前版本暂未作实现，电源板参数用其他上位机串口设置
     */
    enum PowerBoardRunStatus{
        Offline=0, /*!< 设备离线 */
        Uninitalized=1, /*!< 设备未初始化 */
        Running=2,/*!< 设备运行中 */
        Error=3/*!< 设备故障 */
    };
    /*!
     * \brief input输入缓冲区实例
     */
    PowerBoardInput input;
    /*!
     * \brief output输出缓冲区实例
     */
    PowerBoardOutput output;

private:
    /*!
     * \brief PowerBoardOD联合体表示MODBUS通讯对象字典
     */
    union PowerBoardOD{
        uint16_t data[128];/*!< 对象字典 */
        struct{
            uint16_t hdw_verison;   /*!< 0 - 硬件版本号 */
            uint16_t sftw_version;  /*!< 1 - 软件版本号 *///1
            uint16_t resvd0[6];/*!< 2～7 - 保留 */
            StaReg1 sta1;/*!< 8 - 状态1 */
            StaReg2 sta2;/*!< 9 - 状态2 */
            int16_t bus_current;/*!< 10 - 母线电流，0.01A */
            int16_t bus_voltage;/*!< 11 - 母线电压，0.1V */
            BitReg  in_port;/*!< 12 - 输入口状态 */
            int16_t current_lmt;/*!< 13 - 电流限制 */
            int16_t ctrlpwr_autoon_time;/*!< 14 - 控制电源自动开启时间 */
            int16_t motionpwr_autoon_time;/*!< 15 - 动力电源自动开启时间 */
            uint16_t resvd1[48];/*!< 16～63 - 保留 */
            CmdReg1 cmd1;/*!< 64 - 指令1 */
            uint16_t resvd2;/*!< 65 - 保留 */
            BitReg out_port;/*!< 66 - 输出口给定 */
            uint16_t resvd3;/*!< 67 - 保留 */
            uint16_t cfgpswd_0;/*!< 68 - 密码段1，12h为正确值 */
            uint16_t cfgpswd_1;/*!< 69 - 密码段2，34h为正确值 */
            uint16_t cfgpswd_2;/*!< 70 - 密码段3，56h为正确值 */
            uint16_t cfgpswd_3;/*!< 71 - 密码段4，78h为正确值 */
            int16_t tgt_current_lmt;/*!< 72 - 电流限制设置值，0.01A */
            int16_t tgt_ctrlpwr_autoon_time;/*!< 73 - 控制电源自动启动时间，ms */
            int16_t tgt_motionpwo_autoon_time;/*!< 74 - 动力电源自动启动时间，ms */
            uint16_t resvd4[53];/*!< 75~127 - 保留 */
        };
    };
    /*!
     * \brief m_od对象字典实例
     */
    PowerBoardOD m_od;
    /*!
     * \brief m_cfg配置内容实例
     */
    PowerBoardCfg m_cfg;
    /*!
     * \brief m_master MODBUS-RTU主站对象实例
     */
    QModbusRtuSerialMaster m_master;
    /*!
     * \brief m_lastReply 最后一帧通讯数据的应答实例指针
     */
    QModbusReply* m_lastReply;
    /*!
     * \brief m_status 电源板运行状态，暂未用到
     */
    PowerBoardRunStatus m_status=Offline;
    /*!
     * \brief m_needWriteData 有数据需要写入电源板的标记
     */
    bool m_needWriteData=false;
    /*!
     * \brief sendNewRequest 发送下一帧请求
     */
    void sendNewRequest();

    void timerEvent(QTimerEvent *event) override;
//    bool m_cfg_equ;
signals:

public slots:
    /*!
     * \brief on_mdbRequestFinished MODBUS主站请求完成事件回调
     */
    void on_mdbRequestFinished();
    /*!
     * \brief on_mdbRequestErr MODBUS主战通讯错误事件回调
     * \param err
     */
    void on_mdbRequestErr(QModbusDevice::Error err);

};

#endif // POWERBOARDV1_H
