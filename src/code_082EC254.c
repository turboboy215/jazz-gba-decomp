#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "main.h"
void sub_082EC254(struct Actor *a, int state)
{
    u8 prev = a->unk7;
    a->unk7 = state;
    switch (state) {
    case 1:
        a->unkC8 = (void *)0x082EC519;
        a->unk1A = 240;
        break;
    case 2:
        a->unkC8 = (void *)0x082EC77D;
        break;
    case 4:
        if ((s16)gPlayer_0300250C.unk5A == 0) {
            a->unk7 = prev;
        } else {
            a->unkA = 0;
            a->unkC8 = (void *)0x082EC925;
            a->unk1C = 0;
        }
        break;
    case 9:
        if ((s16)gPlayer_0300250C.unk5A == 0) {
            a->unk7 = prev;
        } else {
            a->unkA = 0;
            a->unkC8 = (void *)0x082ECA0D;
            a->unk1C = 0;
        }
        break;
    case 5:
        if ((s16)gPlayer_0300250C.unk5A == 0) {
            a->unk7 = prev;
        } else {
            a->unkA = 0;
            a->unkC8 = (void *)0x082ECAF5;
            a->unk1C = 0;
        }
        break;
    case 6:
        a->unkC8 = (void *)0x082ECBD5;
        a->unk1C = 0;
        break;
    case 7:
        a->unkA = 0;
        a->unkC8 = (void *)0x082ECC75;
        break;
    case 15:
        a->unkC8 = (void *)0x082ECF9D;
        break;
    case 3:
        a->unkA = 0;
        a->unkC8 = (void *)0x082EC855;
        a->unk1C = 0;
        break;
    case 8:
        a->unkA = 0;
        a->unkC8 = (void *)0x082ECDB9;
        a->unk44 = 0;
        break;
    }
}
