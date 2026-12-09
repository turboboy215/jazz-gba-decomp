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

void sub_08307478(struct Actor *a)
{
    struct Sprite *s;
    if (!sub_08000BB4(a->x >> 8, a->y >> 8, gPlayer_0300250C.x >> 8, gPlayer_0300250C.y >> 8, 360)) {
        sub_08316920(a->flagId);
        sub_08309D50(a);
    } else {
        s = &a->sprite;
        sub_08000680(s, sub_08001E18(a->unkE2));
        sub_080006AC(s);
    }
}

void sub_083074E0(struct Actor *a)
{
    if (!sub_080006C4(&a->sprite)) {
        if ((sub_08001E18(a->unkE2) && a->unkE5 == 0) || (!sub_08001E18(a->unkE2) && a->unkE5 == 1) || a->unkE5 == 2) {
            sub_083189D0(32);
            sub_08001DF4(a->unkE2);
            if (sub_08001E18(a->unkE2) == 1) {
                if ((u8)a->unkE3 != 0)
                    sub_0831638C(gScenes_083DB09C[(u8)a->unkE3]);
            } else if (a->unkE4 != 0)
                sub_0831638C(gScenes_083DB09C[a->unkE4]);
        }
        a->unkC8 = sub_08307478;
    }
}

u8 sub_0830758C(struct Actor *a)
{
    u32 i;
    for (i = 0; i < MAX_SHOTS; i++) {
        struct Shot *s = &gShots_030028FC[i];
        if (s->active && s->unk1 == 2 && sub_0800104C(s, a)) {
            sub_082FA350(s);
            return 1;
        }
    }
    return 0;
}
