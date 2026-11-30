#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "gax.h"
#include "regionb.h"
#include "main.h"

void sub_082F56C4(void *owner)
{
    struct Shot *s;
    if (sub_082F4B44(&s) == 1) {
        s->owner = owner;
        s->hasSprite = 0;
        s->callback = (void *)0x082F56F9;
    }
}

extern const u16 gUnk_083D65E0[], gUnk_083D6600[], gUnk_083D6630[];
void sub_082F56F8(struct Shot *s)
{
    if (sub_08000D04(((struct Spawner *)s->owner)->actor, &gPlayer_0300250C, 0)) {
        struct Actor *a = ((struct Spawner *)s->owner)->actor;
        if (a->unk30 == 1) {
            if (gPlayer_0300250C.x < a->x)
                sub_08306DD4(&gPlayer_0300250C, 4, gUnk_083D6600[gUnk_02007566], 2, 7, 0, 1);
        } else if (gPlayer_0300250C.x > a->x) {
            sub_08306DD4(&gPlayer_0300250C, 4, gUnk_083D6600[gUnk_02007566], 2, 7, 0, 1);
        }
    }
    sub_082F4B78(s);
}
