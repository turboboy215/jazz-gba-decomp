#include "global.h"
#include "actor.h"
#include "regionb.h"
void sub_082F0880(struct Actor *a, int state)
{
    a->unk7 = state;
    switch (state) {
    case 0:
        a->unkC8 = (void *)0x082F0D31;
        break;
    case 1:
        a->unkC8 = (void *)0x082F0E31;
        break;
    case 2:
        a->unkC8 = (void *)0x082F0EBD;
        break;
    case 3:
        a->unkC8 = (void *)0x082F0F49;
        break;
    case 4:
        a->unkC8 = (void *)0x082F0FE9;
        break;
    case 5:
        a->unkC8 = (void *)0x082F1089;
        break;
    case 6:
        a->unkC8 = (void *)0x082F11A1;
        break;
    case 7:
        a->unkC8 = (void *)0x082F1241;
        break;
    case 8:
        a->unkC8 = (void *)0x082F12E9;
        break;
    case 9:
        a->unkC8 = (void *)0x082F13BD;
        break;
    case 10:
        a->unkC8 = (void *)0x082F146D;
        break;
    case 11:
        a->unkC8 = (void *)0x082F151D;
        break;
    case 12:
        a->unkC8 = (void *)0x082F15B5;
        break;
    case 13:
        a->unkC8 = (void *)0x082F164D;
        break;
    case 14:
        a->unkC8 = (void *)0x082F16ED;
        break;
    case 15:
        a->unkC8 = (void *)0x082F1795;
        break;
    case 16:
        a->unkC8 = (void *)0x082F1AF1;
        break;
    }
}
