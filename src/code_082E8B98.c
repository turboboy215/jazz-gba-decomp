#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "main.h"
void sub_082E8B98(struct Actor *a, int state)
{
    u8 prev = a->unk7;
    a->unk7 = state;
    switch (state) {
    case 1:
        a->unkC8 = (void *)0x082E8E75;
        break;
    case 7:
        a->unkC8 = (void *)0x082E8DC9;
        break;
    case 2:
        if ((s16)gPlayer_0300250C.unk5A == 0)
            a->unk7 = prev;
        else
            a->unkC8 = (void *)0x082E901D;
        break;
    case 3:
        a->unkC8 = (void *)0x082E90E9;
        break;
    case 4:
        a->unkC8 = (void *)0x082E9169;
        a->unk2E = 0;
        a->unk2F = 0;
        break;
    case 5:
        a->unkC8 = (void *)0x082E91E1;
        break;
    case 6:
        a->unkC8 = (void *)0x082E9251;
        break;
    }
}
