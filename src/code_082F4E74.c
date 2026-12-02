#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "map.h"
#include "pickup.h"
#include "resbank.h"
#include "sprite.h"
#include "trigger.h"
#include "main.h"
#include "gax.h"
void sub_082F4E74(struct Shot *s)
{
    if (!sub_080006C4(&s->sprite))
        sub_082F4B78(s);
}

void sub_082F4E90(void *owner)
{
    struct Shot *s;
    if (sub_082F4B44(&s) == 1) {
        s->owner = owner;
        s->unk4 = 0;
        s->hasSprite = 0;
        s->callback = sub_082F4ED0;
        s->timer = 16;
    }
}

void sub_082F4ED0(struct Shot *s)
{
    if (sub_08000D04(((struct Spawner *)s->owner)->actor, &gPlayer_0300250C, 0)) {
        u8 hit = 0;
        struct Actor *a = ((struct Spawner *)s->owner)->actor;
        if (a->unk30 == 1) {
            if (gPlayer_0300250C.x < a->x)
                hit = 1;
        } else if (gPlayer_0300250C.x > a->x) {
            hit = 1;
        }
        if (hit) {
            sub_08306DD4(&gPlayer_0300250C, 1, gUnk_083D65D8[gUnk_02007566], 2, 75, 1, 1);
            sub_082F4B78(s);
        }
    }
    if (--s->timer == 0)
        sub_082F4B78(s);
    if (s->active == 0 && sub_08302078(s->x >> 8, s->y >> 8))
        GAX_fx(40);
}
