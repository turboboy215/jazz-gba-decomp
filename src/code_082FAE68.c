#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "sprite.h"
#include "gax.h"
void sub_082FAE68(struct Spawner *sp)
{
    struct Shot *s;
    u8 r = sub_082F4B44(&s);
    if (r == 1) {
        s->owner = sp;
        s->hasSprite = r;
        s->unk4 = 0;
        s->unkE = sp->actor->unk30;
        s->unk10 = sp->actor->unk3C - 1;
        s->callback = (void *)0x082FB095;
        s->unk1 = sp->unk2;
        s->unkA = 0;
        s->unk8 = 10;
        s->unkC = 280;
        if (((struct Spawner *)s->owner)->actor->unk10 == 0) {
            if (((struct Spawner *)s->owner)->actor->unk7 == 7)
                s->y = ((struct Spawner *)s->owner)->actor->y - 0x1200;
            else
                s->y = ((struct Spawner *)s->owner)->actor->y - 0x2200;
            s->unk20 = 0;
            if (s->unkE == 0) {
                s->x = ((struct Spawner *)s->owner)->actor->x + 0x2800;
                s->unk1C = 0x180;
            } else {
                s->x = ((struct Spawner *)s->owner)->actor->x - 0x2800;
                s->unk1C = -0x180;
            }
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 1) {
            s->y = ((struct Spawner *)s->owner)->actor->y - 0x3400;
            s->unk20 = -0x180;
            if (s->unkE == 0) {
                s->x = ((struct Spawner *)s->owner)->actor->x + 0x1200;
                s->unk1C = 0x180;
            } else {
                s->x = ((struct Spawner *)s->owner)->actor->x - 0x1200;
                s->unk1C = -0x180;
            }
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 3) {
            if (s->unkE == 0)
                s->x = ((struct Spawner *)s->owner)->actor->x - 0x600;
            else
                s->x = ((struct Spawner *)s->owner)->actor->x + 0x600;
            s->y = ((struct Spawner *)s->owner)->actor->y - 0x3800;
            s->unk20 = -0x180;
            s->unk1C = 0;
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 2) {
            s->y = ((struct Spawner *)s->owner)->actor->y - 0x800;
            s->unk20 = 0x180;
            if (s->unkE == 0) {
                s->x = ((struct Spawner *)s->owner)->actor->x + 0x2000;
                s->unk1C = 0x180;
            } else {
                s->x = ((struct Spawner *)s->owner)->actor->x - 0x2000;
                s->unk1C = -0x180;
            }
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 4) {
            s->x = ((struct Spawner *)s->owner)->actor->x;
            s->y = ((struct Spawner *)s->owner)->actor->y + 0x800;
            s->unk20 = 0x180;
            s->unk1C = 0;
        }
        if (s->unkE == 0)
            sub_080002E0(&s->sprite, (struct AnimBank *)0x08106C40, 1, 0);
        else
            sub_080002E0(&s->sprite, (struct AnimBank *)0x08106C40, 0, 0);
    }
    if (!(u8)sub_0831683C(34))
        GAX_fx(34);
}
