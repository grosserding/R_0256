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
#include <QCoreApplication>
#include "b03app.h"
#include "pthread.h"
#include "thread"
#include "QDebug"
#include "signal.h"
#include <ncurses.h>

void sigint_handler (int sig)
{
    printf("Received SIGINT signal...");

    exit(0);
}
int main(int argc, char *argv[])
{
//    pthread_attr_t attr;
//    initscr();
//    pthread_t thread;
//    pthread_attr_setschedpolicy(&attr,SCHED_FIFO);
//    pthread_attr_setinheritsched(&attr, PTHREAD_EXPLICIT_SCHED);
//    struct sched_param params;
//     WINDOW * win = initscr();              /* 开始curses模式  */
     initscr();

//    scrollok(win,FALSE);

    keypad(stdscr, TRUE);               /* 开启功能键响应模式 */
    noecho();
    fcntl(0,F_SETFL, O_NONBLOCK);//这句用于设置非阻塞模式。即在侦测键盘输入的同时，不影响getch后面语句的执行。本函数位于头文件fcntl.h中

    char ch = getch();
//    signal(SIGINT, sigint_handler);

    QCoreApplication a(argc,argv);
    sched_param sched;
    sched.sched_priority = 50;  //pos mode 8
    if(!pthread_setschedparam(pthread_self(), SCHED_RR, &sched)){
         qDebug()<<"thread priority set to "<< sched.sched_priority;
    }
    B03App *pApp=new B03App(&a);
////    pApp->init();
    pApp->startThread();

    while ('q'!=getch()) {
        usleep(500);
        a.processEvents();
    }
    pApp->stopThread();
    a.quit();
    endwin();
    return 1;
}

