#ifndef HANDTOOLS_H
#define HANDTOOLS_H

#include <QObject>
#include <QModbusClient>
#include <QSerialPort>
#include <QSerialPortInfo>
#include <QByteArray>
#include <QVector>
#include <QDebug>

/*!
 * \brief The HandTools class  手部工具接口
 */
class HandTools : public QObject
{
    Q_OBJECT
public:
    explicit HandTools(QObject *parent = nullptr);


    /*!
     * \brief The ToolTypeE enum
     */
    enum ToolTypeE{
        None,
        Craw,
        Hand,
        Pump,
        Gpio
    };

    /*!
     * \brief bindClient
     * \param a_mdbClient
     */
    void bindClient(QModbusClient *a_mdbClient);

    /*!
     * \brief bindSerialPort
     * \param a_pPort
     */
//    void bindSerialPort(QSerialPort *a_pPort);

    /*!
     * \brief bindSerialPort
     * \param a_PortName
     */
    void bindSerialPort(QString a_PortName);
    /*!
     * \brief handleSerialPortError
     * \param error
     */
    void handleSerialPortError(QSerialPort::SerialPortError error);
    /*!
     * \brief setToolType
     * \param a_toolType
     */
    void setToolType(ToolTypeE a_toolType);

    enum HandToolCmdE{
        Cmd_Grab=1,
        Cmd_Release=2
    };

    /*!
     * \brief type
     * \return
     */
    ToolTypeE type();
    struct HandToolInputS{
        uint16_t cmd;
        float tgtPos[6];
    };
    struct HandToolOutputS{
        uint16_t statue;
        float currPos[6];
    };

    bool start();
    void stop();

    void loop();
    HandToolInputS input;
    HandToolOutputS output;
private:
    QSerialPort m_serialPort; // 串口对象
//    QSerialPort* m_pSerialPort; //当前串口对象
    uint16_t m_InitStep = 0;       // 初始化步骤
    QByteArray m_input;       // 当前输入命令
    QByteArray m_lastReply;   // 上一次接收的数据
    QByteArray m_Reply;   // 当前请求响应
    QByteArray response;

    QByteArray m_rxBuf;
    bool m_serialRequested=false;
    bool m_lastCmdIsRead=false;
    uint16_t m_overTimeCnt=0;

    void sendData(const QByteArray &data);
    void processResponse(const QByteArray &response);
    HandToolInputS m_lastInput;
    QModbusClient* m_pClient=nullptr;
    QModbusReply* m_pLastReply=nullptr;

    ToolTypeE m_type=None;
    const uint8_t c_crawSlaveId=9;
    const uint8_t c_pumpSlaveId=9;
    const uint8_t c_handSlaveId=11;

    void loop_Pump();
    void loop_Craw();
    void loop_Hand();

    bool start_Pump();
    bool start_Craw();
    bool start_Hand();

    void stop_Pump();
    void stop_Craw();
    void stop_Hand();


    void sendModbusRequest(const QByteArray& request);
    QByteArray readModbusResponse();
    bool checkModbusResponse(const QByteArray& response);

signals:

};

#endif // HANDTOOLS_H
