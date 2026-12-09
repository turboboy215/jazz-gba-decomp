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

void sub_08309A04(struct Actor *a)
{
    a->unk5 = 0;
    a->unk2 = 1;
    a->unk3 = 1;
    a->unk3C = 0;
    a->unkD4 = sub_08309EEC;
    a->unkC8 = sub_08309A68;
    a->unk1A = gUnk_030058F0;
    sub_08311500(25, 18, gUnk_030058F0);
    sub_080002E0(&a->sprite, (void *)0x080BD530, 7, 0);
    a->x = 49152;
    a->y = 38912;
}

void sub_08309A68(struct Actor *a)
{
    if (gUnk_030058F0 != (u16)a->unk1A || gUnk_030059DC) {
        sub_080049D4(25, 18, 5, 1);
        sub_08311500(25, 18, gUnk_030058F0);
    }
    a->unk1A = gUnk_030058F0;
}

void sub_08309AA8(struct Actor *a)
{
    if (a->unk1E <= 0) {
        int m = 7;   /* one register for the reload value and the & 7 masks */
        a->unk1E = m;
        a->unk1C = (a->unk1C + 1) & m;
        a->unk20 = (a->unk20 - 1) & m;
        *(vu16 *)0x04000052 = gUnk_083DB10C[a->unk20] | (gUnk_083DB10C[a->unk1C] << 8);
    } else
        a->unk1E--;
}
