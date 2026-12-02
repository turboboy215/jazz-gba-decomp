#include "global.h"
#include "actor.h"
#include "regionb.h"
void sub_082EFE08(struct Actor *a, int state)
{
    a->unk7 = state;
    switch (state) {
    case 2:
        a->unkC8 = (void *)0x082F00FD;
        break;
    case 8:
        a->unkC8 = (void *)0x082F0051;
        break;
    case 1:
        a->unkC8 = (void *)0x082F02A1;
        break;
    case 3:
        a->unkC8 = (void *)0x082F0355;
        break;
    case 4:
        a->unkC8 = (void *)0x082F03D5;
        a->unk2F = 0;
        a->unk2E = 0;
        break;
    case 5:
        a->unkC8 = (void *)0x082F0449;
        break;
    case 6:
        a->unkC8 = (void *)0x082F04BD;
        break;
    case 7:
        a->unkC8 = (void *)0x082F051D;
        break;
    }
}
