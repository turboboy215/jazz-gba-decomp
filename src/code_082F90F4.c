#include "trigger.h"
#include "map.h"
#include "global.h"
#include "system.h"
#include "sprite.h"
#include "text.h"
#include "link.h"
#include "obj.h"
#include "resbank.h"
#include "gax.h"
#include "main.h"
#include "regionb.h"
#include "pickup.h"
#include "actor.h"

void sub_082F90F4(struct Shot *s)
{
    struct Actor *hit;
    u8 m;
    if ((s16)s->unkC == 0) {
        s->unkC = 1;
        GAX_fx(33);
    }
    if (s->unkE == 0)
        sub_08000680(&s->sprite, 1);
    else
        sub_08000680(&s->sprite, 0);
    if ((s->unkA = 1 - s->unkA) != 0) {
        m = sub_08003490();
        if (m) {
            u32 i;
            for (i = 0; i <= 3; i++) {
                if (gPlayers_0300250C[i].active && sub_0800104C(s, &gPlayers_0300250C[i])) {
                    sub_08306DD4(&gPlayers_0300250C[i], 1, 4, 2, 2, 1, 0);
                    gUnk_030058EC[i] = ((struct Actor *)s->owner)->unk0;
                }
            }
        } else {
            if (sub_08001238(s, &hit) == 1)
                sub_08306DD4(hit, 1, 4, 2, 0, 0, 0);
            if (sub_0800104C(s, ((struct Actor *)s->owner)))
                sub_08306DD4(((struct Actor *)s->owner), 1, 4, 2, 2, 1, 1);
        }
    }
    if (!sub_080006C4(&s->sprite))
        sub_082F4B78(s);
}
