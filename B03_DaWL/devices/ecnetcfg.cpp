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
#include "ecnetcfg.h"
#include "QFile"

//#include <QtXml/QDomDocument>
//#include <QtXml/QDomElement>
#include <QDebug>

uint8_t ECODObj::length(ECODObj::Type a_type)
{
    switch (a_type) {
    case U64:
        return 64;
        break;
    case U32:
        return 32;
        break;
    case U16:
        return 16;
        break;
    case U8:
        return 8;
        break;
    case S64:
        return 64;
        break;
    case S32:
        return 32;
        break;
    case S16:
        return 16;
        break;
    case S8:
        return 8;
        break;
    case FLOAT:
        return 32;
    break;
    case DOUBLE:
        return 64;
    break;
    default:
        return 0;
    break;
    }
}

bool ECNetCfg::loadIghXml(QString a_fileName)
{
    //Check file exist
    QFile t_cfgFile(a_fileName);
    if(!t_cfgFile.exists())return false;
    if(!t_cfgFile.open(QIODevice::ReadOnly))return false;

    //Read xml

    QXmlStreamReader xml;
    xml.setDevice(&t_cfgFile);

    QString tmpDbgStr;

    QVector<ECSync> t_slaveList;
//    while(!xml.isEndDocument()){
        while(xml.readNextStartElement()){
            if(xml.name()=="EtherCATInfoList"){
                while(xml.readNextStartElement()){
                    if(xml.name()=="EtherCATInfo"){
                            ECSync t_slave=readIghXmlSlave(xml);
                            t_slaveList.append(t_slave);
                    }else{
                        xml.skipCurrentElement();
                    }
                }
            }
        }
//    }
    this->slaves=t_slaveList;
    return  true;
}

ECSync ECNetCfg::readIghXmlSlave(QXmlStreamReader &a_xml)
{
    ECSync t_retVal;
    //Read comment
    a_xml.readNext();
    a_xml.readNext();
    if(a_xml.tokenType()==QXmlStreamReader::Comment){
        QString t_comment=a_xml.text().toString();
        QStringList t_commentLIst= t_comment.trimmed().split(" ");
        if(t_commentLIst.count()<2)return t_retVal;
        if(t_commentLIst[0]!="Slave")return t_retVal;
        t_retVal.position=t_commentLIst[1].toUInt();
    }
    qDebug()<<"Text:"<<a_xml.text().toString();

    while(a_xml.readNextStartElement()){
        qDebug()<<"Name:"<<a_xml.name().toString();
        if(a_xml.name()=="Vendor"){
            while(a_xml.readNextStartElement()){
                if(a_xml.name()=="Id"){
                    t_retVal.VenderID=a_xml.readElementText().toUInt(nullptr,10);
                }else{
                    a_xml.skipCurrentElement();
                }
            }
        }else if(a_xml.name()=="Descriptions"){
            while(a_xml.readNextStartElement()){
                if(a_xml.name()=="Devices"){
                    while(a_xml.readNextStartElement()){
                        if(a_xml.name()=="Device"){
                            ECSync t_dev=readIghXmlDevice(a_xml);
                            t_retVal.ProductorID=t_dev.ProductorID;
                            t_retVal.InputEntrys.append(t_dev.InputEntrys);
                            t_retVal.OutputEntrys.append(t_dev.OutputEntrys);
//                            t_retVal.ProductorID
                        }else{
                            a_xml.skipCurrentElement();
                        }
                    }
                }
            }
        }else{
            qDebug("%s",a_xml.name().toLocal8Bit().constData());
            a_xml.skipCurrentElement();
        }
    }
    return t_retVal;
}

ECSync ECNetCfg::readIghXmlDevice(QXmlStreamReader &a_xml)
{
    ECSync t_retSync;

    while(a_xml.readNextStartElement()){
        if(a_xml.name()=="Type"){
            QString t_pidStr= a_xml.attributes().value("ProductCode").toString().remove(0,2);
            t_retSync.ProductorID=t_pidStr.toUInt(nullptr,16);
            a_xml.skipCurrentElement();
        }else if(a_xml.name()=="Sm"){
            QString t_txt= a_xml.readElementText();
        }else if(a_xml.name()=="RxPdo"){
            ECPdo t_entry;
            QString txt=a_xml.text().toUtf8();
            while(a_xml.readNextStartElement()){
                if(a_xml.name()=="Index"){
                   QString t_entryIndStr=a_xml.readElementText().remove(0,2);
                   t_entry.index=t_entryIndStr.toUInt(nullptr,16);
                }else if(a_xml.name()=="Name"){
                    t_entry.name=a_xml.readElementText().toLocal8Bit();
                }else if(a_xml.name()=="Entry"){
                    ECODObj t_odObj;
                    while (a_xml.readNextStartElement()) {
                        if(a_xml.name()=="Index"){
                            QString t_indStr=a_xml.readElementText().remove(0,2);
                            t_odObj.index=t_indStr.toUInt(nullptr,16);
                        }else if(a_xml.name()=="SubIndex"){
                            QString t_subindStr=a_xml.readElementText().remove(0,2);
                            t_odObj.subIndex=t_subindStr.toUInt(nullptr,16);
                        }else if(a_xml.name()=="BitLen"){
                            QString t_bitStr=a_xml.readElementText().remove(0,2);
                        }else if(a_xml.name()=="DataType"){
                            t_odObj.type=ECODObj::Str2Type(a_xml.readElementText());
                        }else if(a_xml.name()=="Name"){
                            QString t_nameStr=a_xml.readElementText().remove(0,2);
                        }else{
                            a_xml.skipCurrentElement();
                        }
                    }
                    t_entry.objs.append(t_odObj);
                }else{
                    a_xml.skipCurrentElement();
                }
            }
            t_retSync.OutputEntrys.append(t_entry);
        }else if(a_xml.name()=="TxPdo"){
            ECPdo t_entry;
            QString txt=a_xml.text().toUtf8();
            while(a_xml.readNextStartElement()){
                if(a_xml.name()=="Index"){
                   QString t_entryIndStr=a_xml.readElementText().remove(0,2);
                   t_entry.index=t_entryIndStr.toUInt(nullptr,16);
                }else if(a_xml.name()=="Name"){
                    t_entry.name=a_xml.readElementText().toLocal8Bit();
                }else if(a_xml.name()=="Entry"){
                    ECODObj t_odObj;
                    while (a_xml.readNextStartElement()) {
                        if(a_xml.name()=="Index"){
                            QString t_indStr=a_xml.readElementText().remove(0,2);
                            t_odObj.index=t_indStr.toUInt(nullptr,16);
                        }else if(a_xml.name()=="SubIndex"){
                            QString t_subindStr=a_xml.readElementText().remove(0,2);
                            t_odObj.subIndex=t_subindStr.toUInt(nullptr,16);
                        }else if(a_xml.name()=="BitLen"){
                            QString t_bitStr=a_xml.readElementText().remove(0,2);
                        }else if(a_xml.name()=="DataType"){
                            t_odObj.type=ECODObj::Str2Type(a_xml.readElementText());
                        }else if(a_xml.name()=="Name"){
                            QString t_nameStr=a_xml.readElementText().remove(0,2);
                        }else{
                            a_xml.skipCurrentElement();
                        }
                    }
                    t_entry.objs.append(t_odObj);
                }else{
                    a_xml.skipCurrentElement();
                }
            }
            t_retSync.InputEntrys.append(t_entry);
        }else{
            a_xml.skipCurrentElement();
        }
    }
    return t_retSync;
}
