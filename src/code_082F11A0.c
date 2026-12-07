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
void sub_082F11A0(struct Actor *a)
{
    if (a->unk8 != 6) {
        a->unk8 = a->unk7;
        if (a->unk30 == 0)
            sub_08000680(&a->sprite, 15);
        else
            sub_08000680(&a->sprite, 14);
        sub_080006AC(&a->sprite);
    }
    if (!sub_080006C4(&a->sprite)) {
        if (a->unk24 > 0)
            sub_082F0880(a, 15);
        else
            sub_082F0880(a, 16);
    }
    if (sub_08000A1C(a->x, a->y, 1)) {
        sub_08000A70(&a->x, &a->y, 1);
        a->unk44 = 0;
    }
    sub_082F066C(a);
    if (sub_082F086C(a) == 1)
        sub_082F0880(a, 5);
}

void sub_082F1240(struct Actor *a)
{
    if (a->unk8 != 7) {
        a->unk8 = a->unk7;
        if (a->unk30 == 0)
            sub_08000680(&a->sprite, 19);
        else
            sub_08000680(&a->sprite, 18);
        sub_080006AC(&a->sprite);
    }
    sub_08000704(&a->sprite);
    if (a->unkD8 != 31 && a->unkD8 != 32 && sub_082F0608(a, (a->unk24 >> 3) + 140, 32, 1))
        sub_082F0880(a, 4);
    if (sub_08000A1C(a->x, a->y, 1)) {
        sub_08000A70(&a->x, &a->y, 1);
        a->unk44 = 0;
    }
    sub_082F066C(a);
    if (sub_082F086C(a) == 1)
        sub_082F0880(a, 5);
}

extern u32 gUnk_03003F0C;
void sub_082F12E8(struct Actor *a)
{
    if (a->unk8 != 8) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
    }
    if (a->unk30 == 0) {
        sub_08000680(&a->sprite, 21);
        a->unk40 = 128;
    } else {
        sub_08000680(&a->sprite, 20);
        a->unk40 = -128;
    }
    sub_08000704(&a->sprite);
    if (!sub_08000990(a->x, a->y, a->unk40, -16, -32, 16, -16))
        a->x += a->unk40;
    if (sub_08000A1C(a->x, a->y, 1)) {
        sub_08000A70(&a->x, &a->y, 1);
        a->unk44 = 0;
    } else {
        a->x -= a->unk40;
    }
    if (a->unkD8 != 1 && a->unkD8 != 2)
        sub_082F0880(a, 15);
    sub_082F066C(a);
    if (sub_082F086C(a) == 1)
        sub_082F0880(a, 5);
}
