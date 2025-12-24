#ifndef SROSAGV_H
#define SROSAGV_H

#include <QObject>
#include <QModbusTcpClient>
#include "srosagvmdbod.h"

/*!
 * \brief The SrosAgv class
 */
class SrosAgv : public QObject
{
    Q_OBJECT
public:
    explicit SrosAgv(QObject *parent = nullptr);

    /*!
     * \brief isReady
     * \return
     */
    bool isReady();

    /*!
     * \brief setMoveVel shezhi dipan yidong  sudu
     * \param a_vel_x x zhou sudu ,mm/s
     * \param a_rot_z z zhou jiaosudu , rad/s
     */
    void setMoveVel(float a_vel_x,float a_rot_z);

    /*!
     * \brief getMoveVelx
     * \return
     */
    float getMoveVelx();

    /*!
     * \brief getRotVelz
     * \return
     */
    float getRotVelz();


    void init();
    void loop();

    void timerEvent(QTimerEvent *event);

private:

    QModbusTcpClient m_mdbClient;
    QModbusReply *m_lastReply;
    SrosAgvMdbOd_0xStruct m_od_0x;
    SrosAgvMdbOd_3xStruct m_od_3x;
    SrosAgvMdbOd_4xStruct m_od_4x;

    float m_lastRefVelx,m_lastRefOmgz;
    bool lastCmdIsSetManual=false;
    bool refVelRfreshed=false;
signals:

public slots:
    void on_reqInit();
    void on_mdbRequestFinished();
    void on_mdbRequestErr(QModbusDevice::Error err);
};


#endif // SROSAGV_H
