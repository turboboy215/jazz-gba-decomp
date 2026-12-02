#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "main.h"
void sub_082ED38C(struct Actor *a, int state)
{
    u8 prev = a->unk7;
    a->unk7 = state;
    switch (state) {
    case 1:
        a->unkC8 = (void *)0x082ED5B9;
        break;
    case 3:
        if ((s16)gPlayer_0300250C.unk5A == 0)
            a->unk7 = prev;
        else
            a->unkC8 = (void *)0x082ED939;
        break;
    case 6:
        if ((s16)gPlayer_0300250C.unk5A == 0)
            a->unk7 = prev;
        else
            a->unkC8 = (void *)0x082ED9F5;
        break;
    case 5:
        a->unkC8 = (void *)0x082EDAB1;
        break;
    case 4:
        if ((s16)gPlayer_0300250C.unk5A == 0)
            a->unk7 = prev;
        else
            a->unkC8 = (void *)0x082EDB59;
        break;
    case 7:
        a->unkC8 = (void *)0x082EDC09;
        break;
    case 2:
        a->unkC8 = (void *)0x082EDC85;
        break;
    }
}
