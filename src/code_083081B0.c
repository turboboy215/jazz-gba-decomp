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

void sub_083081B0(s32 x, s32 y, s32 timer)
{
    struct Actor *e;
    if (sub_08309CB0(&e) == 1) {
        e->active = 1;
        e->unk2 = 1;
        e->unk3 = 1;
        e->x = x;
        e->y = y;
        e->unk3C = 45;
        e->unk1A = timer;
        e->unkC8 = sub_08308228;
        e->unkD4 = sub_08309E78;
        e->unk5 = 0;
        e->flagId = 255;
        sub_080002E0(&e->sprite, (void *)0x08176790, 0, 0);
    }
}

void sub_08308228(struct Actor *a)
{
    if (a->unk1A > 0) {
        a->unk1A--;
        a->unk3 = 0;
        if (a->unk1A == 0)
            sub_083189D0(33);
    }
    else {
        a->unk3 = 1;
        if (!sub_080006C4(&a->sprite))
            sub_08309D50(a);
    }
}

void sub_0830826C(s32 x, s32 y)
{
    struct Actor *e;
    if (sub_08309CB0(&e) == 1) {
        e->unk5 = 10;
        e->active = 1;
        e->unk2 = 1;
        e->unk3 = 1;
        e->unk2E = 0;
        e->x = x;
        e->y = y;
        e->unk3C = 101;
        e->unk40 = (sub_08306E84() & 255) + 768;
        e->unkC8 = sub_0830830C;
        e->unkD4 = sub_08309E78;
        e->flagId = 255;
        sub_080002E0(&e->sprite, (void *)0x080BEE20, sub_08306E84() & 1, 0);
        sub_0800078C(&e->sprite, 1);
    }
}
