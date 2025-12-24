QT -= gui
QT += serialport serialbus gamepad
CONFIG += c++11 console
CONFIG -= app_bundle

# The following define makes your compiler emit warnings if you use
# any Qt feature that has been marked deprecated (the exact warnings
# depend on your compiler). Please consult the documentation of the
# deprecated API in order to know how to port your code away from it.
DEFINES += QT_DEPRECATED_WARNINGS

# You can also make your code fail to compile if it uses deprecated APIs.
# In order to do so, uncomment the following line.
# You can also select to disable deprecated APIs only up to a certain version of Qt.
#DEFINES += QT_DISABLE_DEPRECATED_BEFORE=0x060000    # disables all the APIs deprecated before Qt 6.0.0

SOURCES += \
        b03app.cpp \
        b03_dawl_rosinterface.cpp \
        devices/ds402joint.cpp \
        devices/ecighmaster.cpp \
        devices/ecmaster.cpp \
        devices/ecnetcfg.cpp \
        devices/handtools.cpp \
        devices/srosagv.cpp \
        main.cpp \
        devices/powerboardv1.cpp \
        devices/usbcandevs.cpp\
        devices/chassis_driver.cpp

INCLUDEPATH += ./devices

#INCLUDEPATH += /usr/local/include
#DEPENDPATH += /usr/local/include
#LIBS += -L/usr/local/lib/ -lethercat -lrt
INCLUDEPATH += /home/c/etherlab/include
DEPENDPATH += /home/c/etherlab/include
LIBS += -L/home/c/etherlab/lib/ -lethercat -lrt -lcurses


INCLUDEPATH += /opt/ros/noetic/include
DEPENDPATH += /opt/ros/noetic/include
LIBS += -L/opt/ros/noetic/lib -lroscpp -lroslib -lrosconsole -lroscpp_serialization -lrostime -lxmlrpcpp -lcpp_common -lrosconsole_log4cxx -lrosconsole_backend_interface

INCLUDEPATH +=../RosMsg/devel/include/
DEPENDPATH +=../RosMsg/devel/include/

INCLUDEPATH +=../RobotDef/include/

# Default rules for deployment.
qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target


HEADERS += \
    ../RobotDef/include/platformDefine.h \
    b03app.h \
    b03_dawl_rosinterface.h \
    devices/ds402joint.h \
    devices/ecighmaster.h \
    devices/ecmaster.h \
    devices/ecnetcfg.h \
    devices/handtools.h \
    devices/powerboardv1.h \
    devices/srosagv.h \
    devices/srosagvmdbod.h \
    devices/usbcandevs.h
    devices/chassis_driver.h

#Xsense library
#PRE_TARGETDEPS += /usr/local/xsens/public/xspublic/xscommon/libxscommon.a
#PRE_TARGETDEPS += /usr/local/xsens/public/xspublic/xstypes/libxstypes.a
#PRE_TARGETDEPS += /usr/local/xsens/public/xspublic/xscontroller/libxscontroller.a

#LIBS += -L/usr/local/xsens/public/xspublic/xscommon \
#        -L/usr/local/xsens/public/xspublic/xstypes \
#        -L/usr/local/xsens/public/xspublic/xscontroller
#LIBS += -lxscontroller -lxscommon -lxstypes -lpthread -lrt -ldl
#INCLUDEPATH += /usr/local/xsens/include
#DEPENDPATH += /usr/local/xsens/include

LIBS += -L$$PWD/thirdParty/ -lusbcan

INCLUDEPATH += $$PWD/thirdParty
DEPENDPATH += $$PWD/thirdParty
