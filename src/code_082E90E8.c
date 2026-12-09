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
void sub_082E90E8(struct Actor *a)
{
    if (a->unk8 != 3) {
        a->unk8 = 3;
        sub_080006AC(&a->sprite);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 3);
    else
        sub_08000680(&a->sprite, 2);
    if (!sub_080006C4(&a->sprite)) {
        if (sub_082E8B30(a) == 1)
            sub_082E8B98(a, 4);
        else if (a->unkE2 == 1)
            sub_082E8B98(a, 7);
        else
            sub_082E8B98(a, 1);
    }
}

void sub_082E9168(struct Actor *a)
{
    if (a->unk8 != 4) {
        a->unk8 = 4;
        sub_080006AC(&a->sprite);
        sub_0800075C(&a->sprite, 65535);
        a->unk2E = 0;
        a->unk2F = 0;
        a->flagId = 255;
    }
    sub_0800075C(&a->sprite, 65535);
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 1);
    else
        sub_08000680(&a->sprite, 0);
    if (!sub_080006C4(&a->sprite))
        sub_082EA2C0(a);
}

void sub_082E91E0(struct Actor *a)
{
    if (a->unk8 != 5) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 9);
    else
        sub_08000680(&a->sprite, 8);
    sub_08000704(&a->sprite);
    if (a->unkD8 - 7U > 1) {
        if (a->unkE2 == 1)
            sub_082E8B98(a, 7);
        else
            sub_082E8B98(a, 1);
    }
}

void sub_082E9250(struct Actor *a)
{
    if (a->unk8 != 6) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
    }
    if (a->unk30 == 0) {
        sub_08000680(&a->sprite, 11);
        a->unk40 = 128;
    } else {
        sub_08000680(&a->sprite, 10);
        a->unk40 = -128;
    }
    sub_08000704(&a->sprite);
    if (!sub_08000990(a->x, a->y, a->unk40, -8, -32, 8, -16))
        a->x += a->unk40;
    if (sub_08000A1C(a->x, a->y, 1))
        sub_08000A70(&a->x, &a->y, 1);
    else
        a->x -= a->unk40;
    if (a->unkD8 != 1 && a->unkD8 != 2) {
        if (a->unkE2 == 1)
            sub_082E8B98(a, 7);
        else
            sub_082E8B98(a, 1);
    }
}
