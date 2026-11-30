#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "sprite.h"
#include "gax.h"
#include "main.h"
void sub_082F551C(struct Shot *s)
{
    if (!sub_080006C4(&s->sprite))
        sub_082F4B78(s);
}

void sub_082F5538(struct Spawner *sp)
{
    struct Shot *s;
    if (sub_082F4B44(&s) == 1) {
        s->owner = sp;
        s->hasSprite = 0;
        s->unk4 = 0;
        s->unkE = sp->actor->unk30;
        s->callback = (void *)0x082F55ED;
        if (((struct Spawner *)s->owner)->actor->unk7 == 6)
            s->y = sp->actor->y - 0x500;
        else
            s->y = sp->actor->y - 0x2300;
        if (s->unkE == 0) {
            s->unk1C = 0xA00;
            s->x = sp->actor->x + 0x800;
        } else {
            s->unk1C = -0xA00;
            s->x = sp->actor->x - 0x1400;
        }
        if (!(u8)sub_0831683C(20))
            GAX_fx(20);
    }
}
