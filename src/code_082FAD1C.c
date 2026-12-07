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

void sub_082FAD1C(struct Shot *s)
{
    struct Actor *hit;
    u8 m;
    if (sub_08003490()) {
        if (sub_083020A8(&s->sprite, s->x >> 8, s->y >> 8) && (s16)s->unkA == 0) {
            s->unkA = 1;
            GAX_fx(41);
        }
    } else if ((s16)s->unkA == 0) {
        s->unkA = 1;
        GAX_fx(41);
    }
    if (s->unkE == 0)
        sub_08000680(&s->sprite, 1);
    else
        sub_08000680(&s->sprite, 0);
    if (!sub_080006C4(&s->sprite)) {
        sub_082F4B78(s);
        return;
    }
    if ((s->unk8 = 1 - s->unk8) == 0)
        return;
    m = sub_08003490();
    if (m) {
        u32 i;
        for (i = 0; i <= 3; i++) {
            if (gPlayers_0300250C[i].active && sub_0800104C(s, &gPlayers_0300250C[i])) {
                sub_08306DD4(&gPlayers_0300250C[i], 1, 4, 2, 2, 1, 0);
                gUnk_030058EC[i] = ((struct Spawner *)s->owner)->actor->unk0;
            }
        }
        return;
    }
    if (sub_08001238(s, &hit) == 1)
        sub_08306DD4(hit, 1, 4, 2, 0, 0, 0);
    if (sub_0800104C(s, ((struct Spawner *)s->owner)->actor))
        sub_08306DD4(((struct Spawner *)s->owner)->actor, 1, 2, 2, 2, 1, 1);
}
