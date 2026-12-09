#include "global.h"
#include "system.h"
#include "sprite.h"
#include "text.h"
#include "link.h"
#include "obj.h"
#include "resbank.h"
#include "gax.h"
#include "main.h"
#include "map.h"
#include "regionb.h"
#include "pickup.h"
#include "actor.h"
#include "trigger.h"
extern u32 gUnk_03003F0C;

u8 sub_082F066C(struct Actor *a)
{
    if (a->unk56 > 0) {
        if ((a->unk56 & 7) > 5) {
            sub_0800075C(&a->sprite, 14);
        } else {
            sub_0800075C(&a->sprite, 0xFFFF);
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
        }
        a->unk56--;
    } else {
        sub_0800075C(&a->sprite, 0xFFFF);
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
    }
    if (a->unkE6 == 1) {
        if (a->unk56 == 0)
            a->unk56 = 7;
        a->unk20 = 180;
        if (a->unkE8 == 2) {
            a->unk24 -= 96;
            if (a->unk24 < 0)
                a->unk24 = 0;
        } else {
            if (a->unk24 > 0)
                a->unk24 -= 3;
            if (a->unk24 < 0)
                a->unk24 = 0;
        }
        if (gPlayer_0300250C.x < a->x)
            a->unk30 = 1;
        else
            a->unk30 = 0;
        {
            u16 *ec = &a->unkEC;
            u16 *hp = &a->unk5A;
            *hp -= *ec;
        }
        sub_08306E28(a);
        if (!(u8)sub_0831683C(53))
            GAX_fx(53);
        return 1;
    }
    return 0;
}

int sub_082F086C(struct Actor *a)
{
    return a->unk5A <= 0;
}
