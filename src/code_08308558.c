#include "global.h"
#include "actor.h"
#include "resbank.h"
#include "main.h"
#include "regionb.h"
extern u8 gTiles_0828D430[], gTiles_08279EF0[], gTiles_0825AB50[];
void sub_08308558(struct Actor *a)
{
    struct SlotCfg c;
    a->unk5 = 12;
    a->unk2 = 0;
    a->unk3 = 0;
    a->unkD4 = (void *)0x08309E75;
    a->unkC8 = (void *)0x08308619;
    sub_080012F4(&gBgBank_0300398C, 3, 1);
    sub_08001314(&gBgBank_0300398C, 3, gTiles_0828D430);
    c.a = 1;
    c.b = 1;
    c.c = 1;
    c.d = 2;
    sub_08001A48(&gBgBank_0300398C, 3, (u8 *)&c);
    *(vu16 *)0x0400000E = 0x1C82;
    *(vu16 *)0x04000000 |= 0x800;
    sub_08001720(&gBgBank_0300398C, 3, 0, 18);
    a->unk1A = 0;
}
