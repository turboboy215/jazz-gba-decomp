#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "gax.h"
#include "regionb.h"
int sub_082ED2D0(struct Actor *a)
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
        if (!(u8)sub_0831683C(42))
            GAX_fx(42);
        {
            u16 *ec = &a->unkEC;
            u16 *hp = &a->unk5A;
            if ((s16)(*hp -= *ec) <= 0)
                *hp = 0;
        }
        if (a->unk56 == 0)
            a->unk56 = 7;
        sub_08306E28(a);
        return 1;
    }
    return 0;
}
