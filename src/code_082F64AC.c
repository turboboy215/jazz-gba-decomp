#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "sprite.h"
#include "gax.h"
#include "main.h"
void sub_082F64AC(struct Shot *s)
{
    if (!sub_080006C4(&s->sprite))
        sub_082F4B78(s);
}

void sub_082F64C8(void *owner)
{
    struct Shot *s;
    if (sub_082F4B44(&s) == 1) {
        s->owner = owner;
        s->unk4 = 0;
        s->hasSprite = 0;
        s->callback = (void *)0x082F650D;
        s->timer = 24;
        GAX_fx(44);
    }
}

extern const u16 gUnk_083D65E0[], gUnk_083D6630[];
void sub_082F650C(struct Shot *s)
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
            u16 sub = ((struct Spawner *)s->owner)->actor->unkA;
            int type = 7;
            u8 dir;
            if (sub == 1)
                type = 8;
            if (gPlayer_0300250C.x < ((struct Spawner *)s->owner)->actor->x)
                dir = 0;
            else
                dir = 1;
            sub_08306DD4(&gPlayer_0300250C, type, gUnk_083D6630[gUnk_02007566], dir, 75, 1, 1);
            sub_082F4B78(s);
            return;
        }
    }
    if (s->timer == 0)
        sub_082F4B78(s);
    else
        s->timer--;
}
