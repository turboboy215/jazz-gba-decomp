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

void sub_083070F8(struct Actor *a)
{
    a->unk5 = 4;
    a->unk3C = 50;
    a->unk2 = 1;
    a->unk3 = 1;
    sub_080002E0(&a->sprite, (void *)0x080B57A0, 0, 0);
    a->unkD4 = sub_08309E78;
    a->unkC8 = sub_08307160;
    if (a->unkE2 != 0) {
        if (!sub_08001E18((u8)a->unkE3))
            a->unk3 = 0;
        else
            a->unk3 = 1;
    }
}

void sub_08307160(struct Actor *a)
{
    if (a->unkE2 != 0) {
        if (!sub_08001E18((u8)a->unkE3)) {
            a->unk3 = 0;
            return;
        }
        a->unk3 = 1;
    }
    sub_08000704(&a->sprite);
    if (!sub_083020A8(&a->sprite, a->x >> 8, a->y >> 8)) {
        sub_08309D50(a);
        sub_08316920(a->flagId);
    }
}
