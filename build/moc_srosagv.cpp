/****************************************************************************
** Meta object code from reading C++ file 'srosagv.h'
**
** Created by: The Qt Meta Object Compiler version 67 (Qt 5.12.8)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../B03_DaWL/devices/srosagv.h"
#include <QtCore/qbytearray.h>
#include <QtCore/qmetatype.h>
#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'srosagv.h' doesn't include <QObject>."
#elif Q_MOC_OUTPUT_REVISION != 67
#error "This file was generated using the moc from 5.12.8. It"
#error "cannot be used with the include files from this version of Qt."
#error "(The moc has changed too much.)"
#endif

QT_BEGIN_MOC_NAMESPACE
QT_WARNING_PUSH
QT_WARNING_DISABLE_DEPRECATED
struct qt_meta_stringdata_SrosAgv_t {
    QByteArrayData data[7];
    char stringdata0[84];
};
#define QT_MOC_LITERAL(idx, ofs, len) \
    Q_STATIC_BYTE_ARRAY_DATA_HEADER_INITIALIZER_WITH_OFFSET(len, \
    qptrdiff(offsetof(qt_meta_stringdata_SrosAgv_t, stringdata0) + ofs \
        - idx * sizeof(QByteArrayData)) \
    )
static const qt_meta_stringdata_SrosAgv_t qt_meta_stringdata_SrosAgv = {
    {
QT_MOC_LITERAL(0, 0, 7), // "SrosAgv"
QT_MOC_LITERAL(1, 8, 10), // "on_reqInit"
QT_MOC_LITERAL(2, 19, 0), // ""
QT_MOC_LITERAL(3, 20, 21), // "on_mdbRequestFinished"
QT_MOC_LITERAL(4, 42, 16), // "on_mdbRequestErr"
QT_MOC_LITERAL(5, 59, 20), // "QModbusDevice::Error"
QT_MOC_LITERAL(6, 80, 3) // "err"

    },
    "SrosAgv\0on_reqInit\0\0on_mdbRequestFinished\0"
    "on_mdbRequestErr\0QModbusDevice::Error\0"
    "err"
};
#undef QT_MOC_LITERAL

static const uint qt_meta_data_SrosAgv[] = {

 // content:
       8,       // revision
       0,       // classname
       0,    0, // classinfo
       3,   14, // methods
       0,    0, // properties
       0,    0, // enums/sets
       0,    0, // constructors
       0,       // flags
       0,       // signalCount

 // slots: name, argc, parameters, tag, flags
       1,    0,   29,    2, 0x0a /* Public */,
       3,    0,   30,    2, 0x0a /* Public */,
       4,    1,   31,    2, 0x0a /* Public */,

 // slots: parameters
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void, 0x80000000 | 5,    6,

       0        // eod
};

void SrosAgv::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    if (_c == QMetaObject::InvokeMetaMethod) {
        auto *_t = static_cast<SrosAgv *>(_o);
        Q_UNUSED(_t)
        switch (_id) {
        case 0: _t->on_reqInit(); break;
        case 1: _t->on_mdbRequestFinished(); break;
        case 2: _t->on_mdbRequestErr((*reinterpret_cast< QModbusDevice::Error(*)>(_a[1]))); break;
        default: ;
        }
    }
}

QT_INIT_METAOBJECT const QMetaObject SrosAgv::staticMetaObject = { {
    &QObject::staticMetaObject,
    qt_meta_stringdata_SrosAgv.data,
    qt_meta_data_SrosAgv,
    qt_static_metacall,
    nullptr,
    nullptr
} };


const QMetaObject *SrosAgv::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *SrosAgv::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_meta_stringdata_SrosAgv.stringdata0))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int SrosAgv::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 3)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 3;
    } else if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 3)
            *reinterpret_cast<int*>(_a[0]) = -1;
        _id -= 3;
    }
    return _id;
}
QT_WARNING_POP
QT_END_MOC_NAMESPACE
