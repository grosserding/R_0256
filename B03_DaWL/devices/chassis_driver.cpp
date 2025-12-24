#include "chassis_driver.h"

inline uint64_t scale(float a_max,float a_min,uint8_t bit,float a_val){
    uint64_t range=(0x1<<bit)-1;
    if(a_val>a_max){
        a_val=a_max;
    }else if(a_val<a_min){
        a_val=a_min;
    }
    return ((float)range)*(a_val-a_min)/(a_max-a_min);
}
inline float invScale(float a_max,float a_min,uint8_t bit,uint64_t a_val){
    uint64_t range=(0x1<<bit)-1;
    if(a_val>range){
        a_val=range;
    }
    return ((float)a_val)/range*(a_max-a_min)+a_min;
}

chassis_driver::chassis_driver(){   
    midReg.actVl = 0;
    midReg.actVr = 0;
    midReg.tgtVl = 0;
    midReg.tgtVr = 0;
    midReg.velScale =  26076.0;
}

void chassis_driver::init(){


}

void chassis_driver::preLoop(){



}

void chassis_driver::aftLoop(){


}
void chassis_driver::end(){

}
