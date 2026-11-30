#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "gax.h"
#include "main.h"
#include "regionb.h"
void sub_082F8DEC(struct Actor *a, s32 vy)
{
    struct Shot *s;
    if (sub_082F4B44(&s)) {
        s->owner = a;
        s->hasSprite = 1;
        s->unk4 = 1;
        s->unkE = a->unk30;
        s->unk10 = a->unk3C - 1;
        s->unkA = 0;
        s->unk1 = 255;
        s->unk20 = vy;
        if (s->unkE == 0) {
            s->x = a->x + 0x1000;
            s->y = a->y - 0x2000;
            s->unk1C = 0x300;
            sub_080002E0(&s->sprite, (struct AnimBank *)0x080FE410, 1, 0);
        } else {
            s->x = a->x - 0x1000;
            s->y = a->y - 0x2000;
            s->unk1C = -0x300;
            sub_080002E0(&s->sprite, (struct AnimBank *)0x080FE410, 0, 0);
        }
        s->callback = (void *)0x082F8ED1;
        s->timer = 0;
        s->unk8 = 6;
        s->unkC = 0;
    }
}
