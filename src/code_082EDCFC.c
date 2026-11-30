#include "global.h"
#include "regionb.h"
#include "actor.h"
#include "sprite.h"
#include "gax.h"
void sub_082EDCFC(void)
{
    gRngSeed_030058DC = *(vu16 *)0x04000006 | (*(vu16 *)0x04000006 << 8) | (*(vu16 *)0x04000006 << 16) | (*(vu16 *)0x04000006 << 24);
}

s32 sub_082EDD2C(void)
{
    gRngSeed_030058DC = gRngSeed_030058DC * 0x19660D + 0x3C6EF35F;
    return gRngSeed_030058DC;
}

int sub_082EDD64(struct Actor *a)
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
        s32 *type = &a->unkE8;
        s32 t = *type;
        u16 *ec = &a->unkEC;
        u16 *hp = &a->unk5A;
        if (t == 5) {
            if (a->unk1C > 4)
                sub_082EDE68(a, 7);
            if (*type == 5)
                *hp -= *ec;
        }
        *hp -= *ec;
        if (a->unk56 == 0)
            a->unk56 = 7;
        if ((s16)*hp <= 0)
            *hp = 0;
        if (!(u8)sub_0831683C(42))
            GAX_fx(42);
        sub_08306E28(a);
        return 1;
    }
    return 0;
}
