/* ****************************************************
 * \copyright (C)2023,CETC。
 * \file b03rosinterface.cpp
 * \brief 运动控制软件配置项
 * \see R/RH170G001B03.SSD  软件概要设计说明 V0.0.0
 * \author Huanghao
 * \date 2023/12/16
 * \version 0.0.0 尚未正式提交
 * \history1
 * ***************************************************/
#include "ecighmaster.h"
#include <QDebug>

#include <time.h>

ECIghMaster::ECIghMaster()
{

}

bool ECIghMaster::loadCfg(ECNetCfg &a_ecNetCfg,uint8_t a_masterInd)
{
    if(a_masterInd<10){
        if(m_ecNetCfgs.count()<(a_masterInd+1)){
            m_ecNetCfgs.resize(a_masterInd+1);
        }
        m_ecNetCfgs[a_masterInd]=a_ecNetCfg;
    }
}


bool ECIghMaster::init()
{    
    m_masterCnt=m_ecNetCfgs.count();
    for(int h=0;h<m_ecNetCfgs.count();h++){
        //Step 1 compare slave info

        m_pMaster[h] = ecrt_request_master(h);

        if (!m_pMaster[h]) {
            fprintf(stderr, "Failed to request_master.\n");
            return -1;
        }else{
            printf("Mastar %d" ,h);
            printMasterInfo(m_pMaster[h]);
        }

        //Step 2 config EtherCAT net
        m_pDomain[h] = ecrt_master_create_domain(m_pMaster[h]);
        if (nullptr==m_pDomain[h]) {
            m_errStr="Fail to reate domain";
            return false;
        }


        QList<ec_pdo_entry_reg_t> t_entry=InitMasterNetwork(m_pMaster[h],h,m_pDomain[h],m_ecNetCfgs[h],m_slaveCfgList[h]);
        //Generate  slave regist domain
        //Step 3 start EtherCAT
        if (ecrt_master_activate(m_pMaster[h])) {
            m_errStr="Fail to actie Master";
            return false;
        }

        printMasterInfo(m_pMaster[h]);

        m_pDomainData[h]=ecrt_domain_data(m_pDomain[h]);
        if(nullptr==m_pDomainData[h]){
            m_errStr="Fail to get Domain data";
            return false;
        }
    }
    return true;
}

bool ECIghMaster::preLoop()
{
    for(int i=0;i<m_masterCnt;i++){

        clock_gettime(CLOCK_REALTIME,&m_curTime);

//        qDebug()<<"ECIghMaster loop gap : "<<m_curTime.tv_sec*1000000000+m_curTime.tv_nsec-m_lastTime.tv_sec*1000000000-m_lastTime.tv_nsec<<" ns";
        m_lastTime=m_curTime;

        ecrt_master_application_time(m_pMaster[i],m_curTime.tv_sec*1000000000+m_curTime.tv_nsec);

        ecrt_master_receive(m_pMaster[i]);

        ec_master_state_t t_ms;
        ecrt_master_state(m_pMaster[i],&t_ms);
        if(t_ms.al_states!=m_pMasterState[i].al_states){
            qDebug()<<"Ecrt master al_state"<< i << " : "<<t_ms.al_states;
        }
        m_pMasterState[i]=t_ms;

        ec_domain_state_t t_ds;
        ecrt_domain_state(m_pDomain[i], &(t_ds));
        ecrt_domain_process(m_pDomain[i]);

        if (t_ds.working_counter != m_domainState[i].working_counter) {
            //Data updated
        }
        if (t_ds.wc_state != m_domainState[i].wc_state) {
            //State changed
        }
        m_domainState[i]=t_ds;

        for(int j=0;j<m_slaveCfgList[i].count();j++){
            ec_slave_config_state_t t_ss;
            ecrt_slave_config_state(m_slaveCfgList[i][j],&t_ss);
            if(t_ss.online!=(m_slaveCfgStaList[i][j]).online){
                qDebug()<<"Ecrt slave online"<< i <<"-" << j<< " : "<<t_ss.online;
            }else if(t_ss.al_state!=(m_slaveCfgStaList[i][j]).al_state){
                qDebug()<<"Ecrt slave al_state"<< i <<"-" << j<< " : "<<t_ss.al_state;
            }else if(t_ss.operational!=(m_slaveCfgStaList[i][j]).operational){
                qDebug()<<"Ecrt slave operational"<< i <<"-" << j<< " : "<<t_ss.operational;
            }
            m_slaveCfgStaList[i][j]=t_ss;
        }
        m_ready=true;
        if(1!=m_pMasterState[i].link_up)m_ready= false;
        if(!(0x8&m_pMasterState[i].al_states)){
            m_ready=false;
//            qDebug()<<"Ecrt master al_state"<< i << " : "<<m_pMasterState[i].al_states;
        }
        for(int j=0;j<m_slaveCfgStaList[i].count();j++){
//            if(1!=m_slaveCfgStaList[i][j].online)return false;
            if(!(0x8&(m_slaveCfgStaList[i][j].al_state))){
                m_ready= false;
//                qDebug()<<"Ecrt slave al_state"<< i <<"-" << j<< " : "<<m_slaveCfgStaList[i][j].al_state;
            }
        }
    }
    return true;
}

bool ECIghMaster::aftLoop()
{
    for(int i=0;i<m_masterCnt;i++){
        ecrt_domain_queue(m_pDomain[i]);
//        uint32_t ref_time=0;
//        ecrt_master_reference_clock_time(m_pMaster[i],&ref_time);
        ecrt_master_sync_slave_clocks(m_pMaster[i]);
        ecrt_master_send(m_pMaster[i]);
    }
    return true;
}

void ECIghMaster::stop()
{

}

bool ECIghMaster::ready()
{
    return m_ready;
}

QVariant ECIghMaster::readPdo(uint64_t a_PdoId)
{
    quint16 t_val;
    if(ObjMapList.contains(a_PdoId)){
        ObjMap* t_pMap=ObjMapList.value(a_PdoId);
        int t_domainInd=(a_PdoId>>32)&0xF;
        switch(t_pMap->type){
        case ECODObj::U64:
            return QVariant((quint64)EC_READ_U64(m_pDomainData[t_domainInd]+t_pMap->domain_offset));
            break;
        case ECODObj::U32:
            return QVariant((quint32)EC_READ_U32(m_pDomainData[t_domainInd]+t_pMap->domain_offset));
            break;
        case ECODObj::U16:
//            t_val=EC_READ_U16(m_pDomainData[t_domainInd]+t_pMap->domain_offset);
            return QVariant((quint16)EC_READ_U16(m_pDomainData[t_domainInd]+t_pMap->domain_offset));
            break;
        case ECODObj::U8:
            return QVariant((quint8)EC_READ_U8(m_pDomainData[t_domainInd]+t_pMap->domain_offset));
            break;
        case ECODObj::S64:
            return QVariant((qint64)EC_READ_S64(m_pDomainData[t_domainInd]+t_pMap->domain_offset));
            break;
        case ECODObj::S32:
            return QVariant((qint32)EC_READ_S32(m_pDomainData[t_domainInd]+t_pMap->domain_offset));
            break;
        case ECODObj::S16:
            return QVariant((qint16)EC_READ_S16(m_pDomainData[t_domainInd]+t_pMap->domain_offset));
            break;
        case ECODObj::S8:
            return QVariant((qint8)EC_READ_S8(m_pDomainData[t_domainInd]+t_pMap->domain_offset));
            break;
        case ECODObj::FLOAT:
            return QVariant((float)ecrt_read_real(m_pDomainData[t_domainInd]+t_pMap->domain_offset));
            break;
        case ECODObj::DOUBLE:
            return QVariant((double)ecrt_read_lreal(m_pDomainData[t_domainInd]+t_pMap->domain_offset));
            break;
        default:
            break;
        }
    }
    return QVariant(QVariant::Invalid);
}

bool ECIghMaster::writePdo(uint64_t a_PdoId,const QVariant &a_val)
{
    if(ObjMapList.contains(a_PdoId)){
        ObjMap* t_pMap=ObjMapList.value(a_PdoId);
        int t_domainInd=(a_PdoId>>32)&0xF;
        int t_val;
        switch(t_pMap->type){
        case ECODObj::U64:
            EC_WRITE_U64(m_pDomainData[t_domainInd]+t_pMap->domain_offset,(uint64_t)a_val.toULongLong());
            return true;
            break;
        case ECODObj::U32:
            EC_WRITE_U32(m_pDomainData[t_domainInd]+t_pMap->domain_offset,(uint32_t)a_val.toUInt());
            return true;
            break;
        case ECODObj::U16:
            EC_WRITE_U16(m_pDomainData[t_domainInd]+t_pMap->domain_offset,(uint16_t)a_val.toUInt());
            return true;
            break;
        case ECODObj::U8:
            EC_WRITE_U8(m_pDomainData[t_domainInd]+t_pMap->domain_offset,(uint8_t)a_val.toUInt());
            return true;
            break;
        case ECODObj::S64:
            EC_WRITE_S64(m_pDomainData[t_domainInd]+t_pMap->domain_offset,(int64_t)a_val.toLongLong());
            return true;
            break;
        case ECODObj::S32:
            EC_WRITE_S32(m_pDomainData[t_domainInd]+t_pMap->domain_offset,(int32_t)a_val.toInt());
            return true;
            break;
        case ECODObj::S16:
            EC_WRITE_S16(m_pDomainData[t_domainInd]+t_pMap->domain_offset,(int16_t)a_val.toInt());
            return true;
            break;
        case ECODObj::S8:
            t_val=(int8_t)a_val.toInt();
            EC_WRITE_S8(&t_val,(int8_t)a_val.toInt());
            EC_WRITE_S8(m_pDomainData[t_domainInd]+t_pMap->domain_offset,(int8_t)a_val.toInt());
            return true;
            break;
        case ECODObj::FLOAT:
            EC_WRITE_REAL(m_pDomainData[t_domainInd]+t_pMap->domain_offset,(float)a_val.toFloat());
            return true;
            break;
        case ECODObj::DOUBLE:
            EC_WRITE_LREAL(m_pDomainData[t_domainInd]+t_pMap->domain_offset,(double)a_val.toDouble());
            return true;
            break;
        default:
            break;
        }
    }
    return false;
}

bool ECIghMaster::readSdo(uint8_t a_masterId, uint16_t a_slaveInd,
                          uint16_t a_Index, uint16_t a_SubIndex,
                          ECODObj::Type a_type, QVariant *a_destVal)
{

    return true;
}

bool ECIghMaster::writeSdo(uint8_t a_masterId,uint16_t a_slaveInd, uint16_t a_Index, uint16_t a_SubIndex, ECODObj::Type a_type, QVariant a_val)
{
    if(a_masterId<m_masterCnt){
        if(a_slaveInd<m_slaveCfgList[a_masterId].count()){
            ec_sdo_request_t* pRequest=ecrt_slave_config_create_sdo_request(m_slaveCfgList[a_masterId][a_slaveInd],
                                                                            a_Index,a_SubIndex,ECODObj::length(a_type));

        }
    }
    return true;
}

void ECIghMaster::printMasterInfo(ec_master_t *a_pMaster)
{
    printf("<-----------EtherCAT Info------------>\n");
    ec_slave_info_t slaveInfo;

    ec_master_info_t masterInfo;
    if(!ecrt_master(a_pMaster,&masterInfo)){
        printf("SlaveCount[%u], LinkUp[%u], ScanBusy[%u] AppTime[%u].\n",
               masterInfo.slave_count,masterInfo.link_up,
               masterInfo.scan_busy,masterInfo.slave_count);
        for(uint32_t i=0;i<masterInfo.slave_count;i++){
            ecrt_master_get_slave(a_pMaster,i,&slaveInfo);
            printf("\tPos[%u], Name[%s],SyncCnt[%u]\n",
                   slaveInfo.position,slaveInfo.name,slaveInfo.sync_count);
            for(uint8_t j=0;j<slaveInfo.sync_count;j++){
                ec_sync_info_t syncInfo;
                ecrt_master_get_sync_manager(a_pMaster,i,j,&syncInfo);
                printf("\t\tSync[%u],PDOcnt[%u]\n",syncInfo.index,syncInfo.n_pdos);
                for(uint32_t k=0;k<syncInfo.n_pdos;k++){
                    ec_pdo_info_t pdoInfo;
                    ecrt_master_get_pdo(a_pMaster,i,j,k,&pdoInfo);
                    printf("\t\t\tPDO[0x%x], EntryCnt[%d]\n",pdoInfo.index,pdoInfo.n_entries);
                    for(uint32_t l=0;l<pdoInfo.n_entries;l++){
                        ec_pdo_entry_info_t entryInfo;
                        ecrt_master_get_pdo_entry(a_pMaster,i,j,k,l,&entryInfo);
                        printf("\t\t\t\tEntry[%u],Index[0x%x],SubIndex[0x%x],Bit[%u]\n",
                               l,
                               entryInfo.index,
                               entryInfo.subindex,
                               entryInfo.bit_length);
                    }
                }
            }
        }
    }
    printf("<---------EtherCAT Info End---------->\n");
}
unsigned int bitPos,Offset;
QList<ec_pdo_entry_reg_t> ECIghMaster::InitMasterNetwork(ec_master_t* a_pMaster,uint8_t a_masterInd, ec_domain_t *a_pDomain, ECNetCfg &a_cfg, QList<ec_slave_config_t *> &a_slaveList)
{
    uint16_t maxSlave=a_cfg.slaves.count();
    QList<ec_pdo_entry_reg_t> retVal;

    ec_master_state_t t_ms;
    ecrt_master_state(a_pMaster,&t_ms);
    if(!t_ms.link_up){
        m_errStr="Link Down";
        return retVal;
    }
    if(t_ms.slaves_responding!=maxSlave){
        m_errStr="Slave count err";
        return retVal;
    }
    m_slaveCfgStaList[a_masterInd].resize(maxSlave);
    for(int i=0;i<maxSlave;i++){
        ec_slave_config_t *slaveCfg=ecrt_master_slave_config(a_pMaster,
                                                             a_cfg.slaves[i].alias,
                                                        a_cfg.slaves[i].position,
                                                    a_cfg.slaves[i].VenderID,
                                                   a_cfg.slaves[i].ProductorID);

        if(slaveCfg==nullptr){
            m_errStr="Fail to config slave";
            return retVal;
        }else{
            //Generate entry
            uint16_t rpdoCnt=a_cfg.slaves[i].OutputEntrys.count();
            uint16_t tpdoCnt=a_cfg.slaves[i].InputEntrys.count();
            uint16_t totalEntryCnt=0;
            for(int j=0;j<a_cfg.slaves[i].OutputEntrys.count();j++){
                totalEntryCnt+=a_cfg.slaves[i].OutputEntrys[j].objs.count();
            }
            for(int j=0;j<a_cfg.slaves[i].InputEntrys.count();j++){
                totalEntryCnt+=a_cfg.slaves[i].InputEntrys[j].objs.count();
            }
            ec_pdo_entry_reg_t* pdoEntryVec=(ec_pdo_entry_reg_t*)malloc((totalEntryCnt+1)*sizeof(ec_pdo_entry_reg_t));
            memset(pdoEntryVec,0,(totalEntryCnt+1)*sizeof(ec_pdo_entry_reg_t));
            uint16_t entryWInd=0;

            //Output Syncs

            ec_pdo_info_t* rpdoVec=(ec_pdo_info_t*)malloc((rpdoCnt+1)*sizeof(ec_pdo_info_t));
            rpdoVec->index=3;
            rpdoVec->n_entries=rpdoCnt;
            for(int j=0;j<rpdoCnt;j++){
                ((rpdoVec)+j)->index=a_cfg.slaves[i].OutputEntrys[j].index;
                ((rpdoVec)+j)->n_entries=a_cfg.slaves[i].OutputEntrys[j].objs.count();
                uint16_t objCnt=a_cfg.slaves[i].OutputEntrys[j].objs.count();
                ec_pdo_entry_info_t* entryVec=(ec_pdo_entry_info_t*)malloc((objCnt+1)*sizeof (ec_pdo_entry_info_t));

                for(int k=0;k<objCnt;k++){
                    //Regist object

                    (entryVec+k)->index=a_cfg.slaves[i].OutputEntrys[j].objs[k].index;
                    (entryVec+k)->subindex=a_cfg.slaves[i].OutputEntrys[j].objs[k].subIndex;
                    (entryVec+k)->bit_length=a_cfg.slaves[i].OutputEntrys[j].objs[k].length();

                    if(0!=a_cfg.slaves[i].OutputEntrys[j].objs[k].index){
                        (pdoEntryVec+entryWInd)->alias=a_cfg.slaves[i].alias;
                        (pdoEntryVec+entryWInd)->position=a_cfg.slaves[i].position;
                        (pdoEntryVec+entryWInd)->vendor_id=a_cfg.slaves[i].VenderID;
                        (pdoEntryVec+entryWInd)->product_code=a_cfg.slaves[i].ProductorID;
                        (pdoEntryVec+entryWInd)->index=a_cfg.slaves[i].OutputEntrys[j].objs[k].index;
                        (pdoEntryVec+entryWInd)->subindex=a_cfg.slaves[i].OutputEntrys[j].objs[k].subIndex;

                        uint64_t t_ObjMapId=(uint64_t)(a_masterInd)*0x100000000+
                                (uint64_t)(pdoEntryVec+entryWInd)->position*0x1000000+
                                (uint64_t)((pdoEntryVec+entryWInd)->index)*0x100+
                                (uint64_t)((pdoEntryVec+entryWInd)->subindex);
                        ObjMap* t_pObj=new ObjMap();
                        t_pObj->type=a_cfg.slaves[i].OutputEntrys[j].objs[k].type;
                        ObjMapList.insert(t_ObjMapId,t_pObj);

                        (pdoEntryVec+entryWInd)->bit_position=&(t_pObj->domain_bitPos);
                        (pdoEntryVec+entryWInd)->offset=&(t_pObj->domain_offset);

                        entryWInd++;
                    }
                }
                (rpdoVec+j)->entries=entryVec;
            }

            //Iutput Syncs

            ec_pdo_info_t* tpdoVec=(ec_pdo_info_t*)malloc((tpdoCnt+1)*sizeof(ec_pdo_info_t));
            tpdoVec->index=2;
            tpdoVec->n_entries=tpdoCnt;
            for(int j=0;j<tpdoCnt;j++){
                ((tpdoVec)+j)->index=a_cfg.slaves[i].InputEntrys[j].index;
                ((tpdoVec)+j)->n_entries=a_cfg.slaves[i].InputEntrys[j].objs.count();
                uint16_t objCnt=a_cfg.slaves[i].InputEntrys[j].objs.count();
                ec_pdo_entry_info_t* entryVec=(ec_pdo_entry_info_t*)malloc((objCnt+1)*sizeof (ec_pdo_entry_info_t));
                for(int k=0;k<objCnt;k++){
                    (entryVec+k)->index=a_cfg.slaves[i].InputEntrys[j].objs[k].index;
                    (entryVec+k)->subindex=a_cfg.slaves[i].InputEntrys[j].objs[k].subIndex;
                    (entryVec+k)->bit_length=a_cfg.slaves[i].InputEntrys[j].objs[k].length();


                    if(0!=a_cfg.slaves[i].InputEntrys[j].objs[k].index){
                        (pdoEntryVec+entryWInd)->alias=a_cfg.slaves[i].alias;
                        (pdoEntryVec+entryWInd)->position=a_cfg.slaves[i].position;
                        (pdoEntryVec+entryWInd)->vendor_id=a_cfg.slaves[i].VenderID;
                        (pdoEntryVec+entryWInd)->product_code=a_cfg.slaves[i].ProductorID;
                        (pdoEntryVec+entryWInd)->index=a_cfg.slaves[i].InputEntrys[j].objs[k].index;
                        (pdoEntryVec+entryWInd)->subindex=a_cfg.slaves[i].InputEntrys[j].objs[k].subIndex;

                        uint64_t t_ObjMapId=(uint64_t)(a_masterInd)*0x100000000+
                                (uint64_t)(pdoEntryVec+entryWInd)->position*0x1000000+
                                (uint64_t)((pdoEntryVec+entryWInd)->index)*0x100+
                                (uint64_t)((pdoEntryVec+entryWInd)->subindex);
                        ObjMap* t_pObj=new ObjMap();
                        t_pObj->type=a_cfg.slaves[i].InputEntrys[j].objs[k].type;
                        ObjMapList.insert(t_ObjMapId,t_pObj);

                        (pdoEntryVec+entryWInd)->bit_position=&(t_pObj->domain_bitPos);
                        (pdoEntryVec+entryWInd)->offset=&(t_pObj->domain_offset);

                        entryWInd++;
                    }
                }
                (tpdoVec+j)->entries=entryVec;
            }
            (pdoEntryVec+entryWInd)->alias=0;
            (pdoEntryVec+entryWInd)->index=0;
            (pdoEntryVec+entryWInd)->vendor_id=0;
            (pdoEntryVec+entryWInd)->product_code=0;

            ec_sync_info_t* syncVec=(ec_sync_info_t*)malloc(5*sizeof(ec_sync_info_t));
            (syncVec+0)->index=0;
            (syncVec+0)->dir=EC_DIR_OUTPUT;
            (syncVec+0)->n_pdos=0;
            (syncVec+0)->pdos=NULL;
            (syncVec+0)->watchdog_mode=EC_WD_DISABLE;

            (syncVec+1)->index=1;
            (syncVec+1)->dir=EC_DIR_INPUT;
            (syncVec+1)->n_pdos=rpdoCnt;
            (syncVec+1)->pdos=NULL;
            (syncVec+0)->watchdog_mode=EC_WD_DISABLE;

            (syncVec+2)->index=2;
            (syncVec+2)->dir=EC_DIR_OUTPUT;
            (syncVec+2)->n_pdos=rpdoCnt;
            (syncVec+2)->pdos=rpdoVec;
            (syncVec+0)->watchdog_mode=EC_WD_ENABLE;

            (syncVec+3)->index=3;
            (syncVec+3)->dir=EC_DIR_INPUT;
            (syncVec+3)->n_pdos=tpdoCnt;
            (syncVec+3)->pdos=tpdoVec;
            (syncVec+0)->watchdog_mode=EC_WD_DISABLE;

            (syncVec+4)->index=0xFF;
            (syncVec+4)->dir=EC_DIR_INVALID;
            (syncVec+4)->pdos=nullptr;
            (syncVec+4)->n_pdos=0;
            (syncVec+4)->watchdog_mode=EC_WD_DISABLE;

            if (ecrt_slave_config_pdos(slaveCfg, EC_END, syncVec)) {
                m_errStr= "Failed to configure PDOs.\n";

                return retVal;
            }else{
                if (ecrt_domain_reg_pdo_entry_list(a_pDomain, pdoEntryVec)) {
                    m_errStr="PDO entry registration failed!\n";
                    return retVal;
                }else{
                    for(int j=0;j<(tpdoCnt+rpdoCnt);j++){
                        retVal.append(*(pdoEntryVec+j));
                    }
                }
            }
        }
        ecrt_slave_config_sdo16(slaveCfg,0x1C32,0x1,2);
        ecrt_slave_config_sdo16(slaveCfg,0x1C33,0x1,2);
        ecrt_slave_config_dc(slaveCfg,
                             0x0700,1000000,400000,500000,250000);
//        ecrt_slave_config_dc(slaveCfg,
//                             0x0700,500000,125000,0,0);

        a_slaveList.append(slaveCfg);

    }
    ecrt_master_select_reference_clock(a_pMaster,a_slaveList.first());

    return retVal;
}
