#include "global.h"
#include "actor.h"
#include "regionb.h"
void sub_082E9620(struct Actor *a, int state)
{
    a->unk7 = state;
    switch (state) {
    case 1:
        a->unkC8 = (void *)0x082E987D;
        break;
    case 2:
        a->unkC8 = (void *)0x082E9AA1;
        a->unk1A = 0;
        break;
    case 12:
        a->unkC8 = (void *)0x082E9B35;
        a->unk1A = 0;
        break;
    case 3:
        a->unkC8 = (void *)0x082E9BC9;
        a->unk1A = 0;
        break;
    case 4:
        a->unkC8 = (void *)0x082E9C71;
        a->unk1A = 0;
        break;
    case 5:
        a->unkC8 = (void *)0x082E9D19;
        break;
    case 6:
        a->unkC8 = (void *)0x082E9DB5;
        break;
    case 7:
        a->unkC8 = (void *)0x082E9E2D;
        break;
    case 8:
        a->unkC8 = (void *)0x082E9EB9;
        break;
    case 9:
        a->unkC8 = (void *)0x082E9F29;
        break;
    case 10:
        a->unkC8 = (void *)0x082E9FE5;
        break;
    case 11:
        a->unkC8 = (void *)0x082EA0A9;
        break;
    case 15:
        a->unkC8 = (void *)0x082EA1A1;
        break;
    case 13:
        a->unkC8 = (void *)0x082EA129;
        break;
    }
}
