#include "global.h"
#include "regionb.h"
#include "actor.h"
#include "sprite.h"
#include "gax.h"
void sub_082E8470(void)
{
    gRngSeed_030058AC = *(vu16 *)0x04000006 | (*(vu16 *)0x04000006 << 8) | (*(vu16 *)0x04000006 << 16) | (*(vu16 *)0x04000006 << 24);
}

s32 sub_082E84A0(void)
{
    gRngSeed_030058AC = gRngSeed_030058AC * 0x19660D + 0x3C6EF35F;
    return gRngSeed_030058AC;
}

int sub_082E84D8(struct Actor *a)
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
        if (a->unkE8 == 6) {
            u16 *ec = &a->unkEC;
            u16 *hp = &a->unk5A;
            if ((s16)(*hp -= *ec * 3) <= 0)
                *hp = 0;
            if (a->unk56 == 0)
                a->unk56 = 7;
            sub_08306E28(a);
            return 1;
        }
        if (a->unkE8 == 2) {
            u16 *ec = &a->unkEC;
            u16 *hp = &a->unk5A;
            if ((s16)(*hp -= *ec) <= 0)
                *hp = 0;
            if (a->unk56 == 0)
                a->unk56 = 7;
        }
        sub_08306E28(a);
    }
    return 0;
}
