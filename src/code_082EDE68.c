#include "global.h"
#include "actor.h"
#include "regionb.h"
void sub_082EDE68(struct Actor *a, int state)
{
    a->unk7 = state;
    switch (state) {
    case 1:
        a->unkC8 = (void *)0x082EE079;
        break;
    case 0:
        a->unkC8 = (void *)0x082EE399;
        break;
    case 2:
        a->unkC8 = (void *)0x082EE301;
        break;
    case 3:
        a->unkC8 = (void *)0x082EE40D;
        break;
    case 4:
        a->unkC8 = (void *)0x082EE4A5;
        break;
    case 5:
        a->unkC8 = (void *)0x082EE539;
        break;
    case 6:
        a->unkC8 = (void *)0x082EE5ED;
        break;
    case 7:
        a->unkC8 = (void *)0x082EE685;
        break;
    case 8:
        a->unkC8 = (void *)0x082EE6F9;
        break;
    }
}
