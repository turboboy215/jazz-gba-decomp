#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "gax.h"
#include "regionb.h"
#include "main.h"

void sub_082F4F88(void *owner)
{
    struct Shot *s;
    if (sub_082F4B44(&s) == 1) {
        s->owner = owner;
        s->hasSprite = 0;
        s->callback = (void *)0x082F4FC9;
        s->timer = 25;
        GAX_fx(3);
    }
}

extern const u16 gUnk_083D65E0[], gUnk_083D6630[];
void sub_082F4FC8(struct Shot *s)
{
    if (s->timer == 0) {
        sub_082F4B78(s);
        return;
    }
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
            sub_08306DD4(&gPlayer_0300250C, 1, gUnk_083D65E0[gUnk_02007566], 2, 60, 1, 1);
            sub_082F4B78(s);
            return;
        }
    }
    s->timer--;
}
