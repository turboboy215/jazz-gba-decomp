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
void sub_082F0F48(struct Actor *a)
{
    if (a->unk8 != 3) {
        a->unk8 = a->unk7;
        if (a->unk30 == 0)
            sub_08000680(&a->sprite, 7);
        else
            sub_08000680(&a->sprite, 6);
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

void sub_082F0FE8(struct Actor *a)
{
    if (a->unk8 != 4) {
        a->unk8 = a->unk7;
        if (a->unk30 == 0)
            sub_08000680(&a->sprite, 9);
        else
            sub_08000680(&a->sprite, 8);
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

extern u32 gUnk_03003F0C;
void sub_082F1088(struct Actor *a)
{
    if (a->unk8 != 5) {
        a->unk8 = 5;
        sub_080006AC(&a->sprite);
        a->unk2E = 0;
        a->unk2F = 0;
        sub_0800075C(&a->sprite, 0xFFFF);
        if (!(u8)sub_0831683C(52))
            GAX_fx(52);
        switch (gUnk_03003F0C) {
        case 7:
            if (a->unkE4 == 0)
                sub_0800073C(&a->sprite, 1, 5);
            else
                sub_0800073C(&a->sprite, 1, 6);
            break;
        case 20:
        case 22:
            if (a->unkE4 == 0)
                sub_0800073C(&a->sprite, 1, 6);
            else
                sub_0800073C(&a->sprite, 1, 7);
            break;
        default:
            if (a->unkE4 == 0)
                sub_0800073C(&a->sprite, 1, 3);
            if (a->unkE4 == 1)
                sub_0800073C(&a->sprite, 1, 4);
            if (a->unkE4 == 2)
                sub_0800073C(&a->sprite, 1, 5);
            break;
        }
        a->flagId = 255;
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 11);
    else
        sub_08000680(&a->sprite, 10);
    if (!sub_080006C4(&a->sprite))
        sub_082EA2C0((u8 *)a);
}
