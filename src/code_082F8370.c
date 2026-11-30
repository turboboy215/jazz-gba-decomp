#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "sprite.h"
#include "gax.h"
#include "main.h"
void sub_082F8370(struct Shot *s)
{
    if (!sub_080006C4(&s->sprite))
        sub_082F4B78(s);
}

void sub_082F838C(struct Spawner *sp)
{
    struct Shot *s;
    if (sub_082F4B44(&s) == 1) {
        s->owner = sp;
        s->hasSprite = 0;
        s->unk4 = 0;
        s->unk10 = 39;
        s->unkE = sp->actor->unk30;
        s->callback = (void *)0x082F8459;
        if (s->unkE == 0) {
            s->unk1C = 0x800;
            s->x = sp->actor->x + 0x1000;
        } else {
            s->unk1C = -0x800;
            s->x = sp->actor->x - 0x1000;
        }
        if (((struct Spawner *)s->owner)->actor->unk7 == 4) {
            s->timer = 1;
            s->y = sp->actor->y - 0x500;
        } else {
            s->timer = 0;
            s->y = sp->actor->y - 0x1800;
        }
        s->unk20 = 0;
        if (!(u8)sub_0831683C(20))
            GAX_fx(20);
    }
}
