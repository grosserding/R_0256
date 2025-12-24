/* ****************************************************
 * \copyright (C)2023,CETC。
 * \file ecnetcfg.h
 * \brief EtherCAT网络配置用结构体，类似Twincat生成的.eni文件，可加载igh主站通过ethercat
 *  xml 指令生成的信息文件
 * \see R/RH170G001B03.SSD  软件概要设计说明 V0.0.0
 * \author Huanghao
 * \date 2023/12/16
 * \version 0.0.0 尚未正式提交
 * \history1
 * ***************************************************/
#ifndef ECNETCFG_H
#define ECNETCFG_H

#include <QVector>
#include <QVariant>
#include <QMap>
#include <QXmlStreamReader>

/*!
 * \brief ECODObj类描述CAN Open对象字典内的单个对象模型
 * \see CAN in Automation(CiA) Draft Standard Proposal 301(DS301) \n
 * CAN in Automation(CiA) Draft Standard Proposal 402(DS402)
 */
class ECODObj{
  public:
    /*!
     * \brief Type枚举表示此对象的数据类型
     */
    enum Type{
        Unknown=0, /*!< 未知类型 */
        U64 =1, /*!< 64位无符号整型 */
        U32 =2, /*!< 32位无符号整型 */
        U16 =3, /*!< 16位无符号整型 */
        U8  =4, /*!< 8位无符号整型 */
        S64 =5, /*!< 64位有符号整型 */
        S32 =6, /*!< 32位有符号整型 */
        S16 =7, /*!< 16位有符号整型 */
        S8  =8, /*!< 8位有符号整型 */
        FLOAT =9, /*!< 32位浮点型 */
        DOUBLE =10 /*!< 64位浮点型 */
    };
    /*!
     * \brief Type2Str 根据数据类型返回对应的描述字符串
     * \param a_type 数据类型
     * \return 描述字符串
     */
    static QString Type2Str(const Type& a_type){
        switch (a_type) {
        case U64:return "UINT64";
        case U32:return "UINT32";
        case U16:return "UINT16";
        case U8:return "UINT8";
        case S64:return "INT64";
        case S32:return "INT32";
        case S16:return "INT16";
        case S8:return "INT8";
        case FLOAT:return "FLOAT";
        case DOUBLE:return "DOUBLE";
        default:return "Unknown";
        }
    }
    /*!
     * \brief Str2Type 根据描述字符串返回对应的数据类型a_PdoId
     * \param a_str 描述字符串
     * \return 数据类型
     */
    static Type Str2Type(const QString& a_str){
        if(a_str=="UINT64")return U64;
        if(a_str=="UINT32")return U32;
        if(a_str=="UINT16")return U16;
        if(a_str=="UINT8")return U8;
        if(a_str=="INT64")return U64;
        if(a_str=="INT32")return S32;
        if(a_str=="INT16")return S16;
        if(a_str=="INT8")return S8;
        if(a_str=="FLOAT")return FLOAT;
        if(a_str=="DOUBLE")return DOUBLE;
        return Unknown;
    }
    /*!
     * \brief ECODObj 默认构造函数
     */
    ECODObj(){
        value=0;
        index=0;
        subIndex=0;
        type=Unknown;
    }
    /*!
     * \brief ECODObj 构造同时写入对象Index/Subindex/Type的构造函数
     * \param a_index Index
     * \param a_subIndex Subindex
     * \param a_type Type
     */
    ECODObj(uint16_t a_index,uint8_t a_subIndex,Type a_type){
        value=0;
        index=a_index;
        subIndex=a_subIndex;
        type=a_type;
    }
    /*!
     * \brief length 根据数据类型返回占用位宽
     * \param a_type 数据类型
     * \return 占用位宽bit
     */
    static uint8_t length(Type a_type);
    /*!
     * \brief length 获得当前对象的占用位宽
     * \return 占用位宽bit
     */
    uint8_t length(){return length(type);};
    /*!
     * \brief type 数据类型
     */
    Type type;
    /*!
     * \brief index 当前对象的Index
     */
    uint16_t index;
    /*!
     * \brief subIndex 当前对象的Subindex
     */
    uint8_t subIndex;
    /*!
     * \brief value 当前对象值缓存，一般不使用
     */
    QVariant value;
};

/*!
 * \brief ECPdo类描述一条EtherCAT或CANOpen 过程数据对象（PDO)映射
 */
class ECPdo{
public:
    /*!
     * \brief ECPdo 默认构造函数
     */
    ECPdo(){
        index=0;
    }
    /*!
     * \brief ECPdo 构造同时写入Index和对象列表的构造函数
     * \param a_index PDO编号，一般TPDO为16XXh，RPDO为1AXXh
     * \param a_objs PDO包含的对象列表
     */
    ECPdo(uint16_t a_index,QVector<ECODObj> a_objs){
        index=a_index;
        objs=a_objs;
    }
    /*!
     * \brief index PDO编号，一般TPDO为16XXh，RPDO为1AXXh
     */
    uint16_t index;
    /*!
     * \brief objs PDO包含的对象列表
     */
    QVector<ECODObj> objs;
    /*!
     * \brief name PDO名词，一般用来显示
     */
    QString name;
    //For rewrite
};

/*!
 * \brief ECSync 类描述一个EtherCAT从站的所有数据同步信息
 */
class ECSync{
public:
    /*!
     * \brief ECSync 默认构造函数
     */
    ECSync(){
        alias=0;
        position=0;
        VenderID=0;
        ProductorID=0;
    };
    /*!
     * \brief ~ECSync 默认析构函数
     */
    ~ECSync(){

    }
    /*!
     * \brief ECSync 拷贝构造函数
     * \param a_data 被拷贝的对象
     */
    inline ECSync(ECSync const &a_data){
        alias=a_data.alias;
        position=a_data.position;
        VenderID=a_data.VenderID;
        ProductorID=a_data.ProductorID;
        InputEntrys=a_data.InputEntrys;
        OutputEntrys=a_data.OutputEntrys;
    }
    /*!
     * \brief operator = 拷贝构造函数
     * \param a_data 被拷贝的对象
     * \return 拷贝后的对象
     */
    inline ECSync operator =(ECSync const &a_data){
        return ECSync(a_data);
    }
    /*!
     * \brief alias 别名，可以在连接顺序变化时识别特定的从站
     */
    uint16_t alias;
    /*!
     * \brief position 从站位置，由EtherCAT网络连接顺序确定
     */
    uint16_t position;
    /*!
     * \brief VenderID 生产商ID
     */
    uint32_t VenderID;
    /*!
     * \brief ProductorID 产品ID，一个生产商可以有多种产品
     */
    uint32_t ProductorID;
    /*!
     * \brief InputEntrys 输入接口(一般包含从站的TPDO)
     */
    QVector<ECPdo> InputEntrys;
    /*!
     * \brief OutputEntrys 输出接口(一般包含从站的RPDO)
     */
    QVector<ECPdo> OutputEntrys;
};

/*!
 * \brief ECNetCfg 类描述一个EtherCAT主站对应的网络配置文件。当有多个主站时，每个主站可对应
 * 一份网络配置文件
 */
class ECNetCfg
{
public:
    /*!
     * \brief ECNetCfg默认构造函数
     */
    ECNetCfg(){
        looptime=0.002f;
    }

    //Master Configuration
    /*!
     * \brief looptime主站循环周期，目前无效
     */
    float looptime;
    /*!
     * \brief useDC使用DC同步，目前无效
     */
    bool useDC;

    //Slave Configuration
    /*!
     * \brief slaves总线上各从站的配置
     */
    QVector<ECSync> slaves;
    /*!
     * \brief loadIghXml从Igh XML文件加载配置
     * \param a_fileName 文件名称（含路径）
     * \return true - 成功， false - 失败
     */
    bool loadIghXml(QString a_fileName);
    /*!
     * \brief readIghXmlSlave 读取XML文件中的Slave描述段
     * \param a_xml 已移动到Slave描述段的QXmlStreamReader对象
     * \return Slave配置信息
     */
    ECSync readIghXmlSlave(QXmlStreamReader& a_xml);
    /*!
     * \brief readIghXmlDevice 读取XML文件中的Device描述段
     * \param a_xml 已移动到Device描述段的QXmlStreamReader对象
     * \return Slave配置信息（未包含Slave段的其他信息）
     */
    ECSync readIghXmlDevice(QXmlStreamReader& a_xml);
};

#endif // ECNETCFG_H
