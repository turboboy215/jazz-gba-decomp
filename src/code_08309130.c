#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "map.h"
#include "regionb.h"
#include "system.h"
#include "text.h"
#include "link.h"
#include "obj.h"
#include "resbank.h"
#include "gax.h"
#include "main.h"
#include "pickup.h"
#include "trigger.h"

void sub_08309130(struct Actor *a)
{
    u16 uVar1;
    a->unk5 = 255;
    a->unk2 = 1;
    a->unk3 = 0;
    a->unkD4 = sub_08309E78;
    a->unkC8 = sub_0830919C;
    a->x = 0x16600;
    a->y = 0x1f800;
    a->unk3C = 39;
    a->unkA = 0;
    uVar1 = sub_08001E18(2);
    a->unkC = uVar1 & 255;
    a->unk1C = 0;
    sub_080002E0(&a->sprite, (void *)0x0810E140, 0, 0);
    a->unk2E = 1;
    a->unk2F = 0;
}

void sub_0830919C(struct Actor *a)
{
    char cVar1;
    u16 uVar2;
    u16 uVar3;
    a->unk3 = 0;
    a->unkA = 0;
    cVar1 = sub_08001E18(2);
    if ((cVar1 != 0) && (a->unkC == 0)) {
        a->unkC8 = sub_083091EC;
        a->unkA = 1;
        sub_080006AC(&a->sprite);
        uVar2 = sub_083189D0(8);
        a->unk28 = uVar2;
    }
    uVar3 = sub_08001E18(2);
    a->unkC = uVar3 & 255;
}
