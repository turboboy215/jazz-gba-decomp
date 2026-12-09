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

void sub_08309770(struct Actor *a)
{
    a->unk2 = 0;
    a->unk3 = 0;
    a->unk5 = 0;
    a->unkC8 = sub_083097C0;
    a->unkD4 = sub_08309E74;
    sub_08001DC8(a->unkE2, 1);
    sub_08001DC8((u8)a->unkE3, 0);
    a->unk1A = a->unkE4 * 60;
}

void sub_083097C0(struct Actor *a)
{
    if (a->unk1A > 0)
        a->unk1A--;
    else {
        sub_08001DF4(a->unkE2);
        sub_08001DF4((u8)a->unkE3);
        sub_083189D0(5);
        a->unk1A = a->unkE4 * 60;
    }
    if (!sub_08000BB4(a->x >> 8, a->y >> 8, gPlayer_0300250C.x >> 8, gPlayer_0300250C.y >> 8, 700)) {
        sub_08309D50(a);
        sub_08316920(a->flagId);
    }
}
