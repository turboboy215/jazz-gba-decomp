#include "global.h"
#include "regionb.h"
#include "actor.h"
#include "sprite.h"
#include "gax.h"
void sub_082EB340(void)
{
    gRngSeed_030058C4 = *(vu16 *)0x04000006 | (*(vu16 *)0x04000006 << 8) | (*(vu16 *)0x04000006 << 16) | (*(vu16 *)0x04000006 << 24);
}

s32 sub_082EB370(void)
{
    gRngSeed_030058C4 = gRngSeed_030058C4 * 0x19660D + 0x3C6EF35F;
    return gRngSeed_030058C4;
}

u8 sub_082EB3A8(struct Actor *a)
{
    if (a->unk56 > 0) {
        if ((a->unk56 & 7) > 5)
            sub_0800075C(&a->sprite, 14);
        else
            sub_0800075C(&a->sprite, 0xFFFF);
        a->unk56--;
    } else {
        sub_0800075C(&a->sprite, 0xFFFF);
    }
    if (a->unkE6 == 1) {
        u16 *ec = &a->unkEC;
        u16 *hp = &a->unk5A;
        if (a->unk7 == 4)
            *hp -= *ec;
        if (sub_083020A8(&a->sprite, a->x >> 8, a->y >> 8))
            *hp -= *ec >> 1;
        else
            *hp -= *ec >> 2;
        if ((s16)*hp <= 0)
            *hp = 0;
        if (a->unk56 == 0)
            a->unk56 = 7;
        sub_08306E28(a);
        return 1;
    }
    return 0;
}
