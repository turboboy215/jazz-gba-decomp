#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "sprite.h"
#include "gax.h"
void sub_082FA0A4(struct Spawner *sp)
{
    struct Shot *s;
    u8 r = sub_082F4B44(&s);
    if (r == 1) {
        GAX_fx(35);
        s->owner = sp;
        s->hasSprite = r;
        s->unk4 = r;
        s->unkE = sp->actor->unk30;
        s->unk10 = sp->actor->unk3C - 1;
        s->callback = (void *)0x082FA37D;
        s->unk1 = sp->unk2;
        s->unkA = 0;
        s->unkC = 0;
        if (((struct Spawner *)s->owner)->actor->unk10 == 0) {
            if (((struct Spawner *)s->owner)->actor->unk7 == 7)
                s->y = ((struct Spawner *)s->owner)->actor->y - 0xC00;
            else
                s->y = ((struct Spawner *)s->owner)->actor->y - 0x1C00;
            s->unk20 = 0;
            if (s->unkE == 0) {
                s->x = ((struct Spawner *)s->owner)->actor->x + 0x2000;
                s->unk1C = 0x500;
            } else {
                s->x = ((struct Spawner *)s->owner)->actor->x - 0x2000;
                s->unk1C = -0x500;
            }
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 1) {
            s->y = ((struct Spawner *)s->owner)->actor->y - 0x3000;
            s->unk20 = -0x500;
            if (s->unkE == 0) {
                s->x = ((struct Spawner *)s->owner)->actor->x + 0x1200;
                s->unk1C = 0x500;
            } else {
                s->x = ((struct Spawner *)s->owner)->actor->x - 0x1200;
                s->unk1C = -0x500;
            }
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 3) {
            if (s->unkE == 0)
                s->x = ((struct Spawner *)s->owner)->actor->x - 0x600;
            else
                s->x = ((struct Spawner *)s->owner)->actor->x + 0x600;
            s->y = ((struct Spawner *)s->owner)->actor->y - 0x3800;
            s->unk20 = -0x500;
            s->unk1C = 0;
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 2) {
            s->y = ((struct Spawner *)s->owner)->actor->y - 0x800;
            s->unk20 = 0x500;
            if (s->unkE == 0) {
                s->x = ((struct Spawner *)s->owner)->actor->x + 0x2000;
                s->unk1C = 0x500;
            } else {
                s->x = ((struct Spawner *)s->owner)->actor->x - 0x2000;
                s->unk1C = -0x500;
            }
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 4) {
            s->x = ((struct Spawner *)s->owner)->actor->x;
            s->y = ((struct Spawner *)s->owner)->actor->y + 0x800;
            s->unk20 = 0x500;
            s->unk1C = 0;
        }
        if (s->unkE == 0)
            sub_080002E0(&s->sprite, (struct AnimBank *)0x080FE2D0, 1, 0);
        else
            sub_080002E0(&s->sprite, (struct AnimBank *)0x080FE2D0, 0, 0);
        s->timer = 6;
        s->unk8 = 360;
        if (sub_08000990(s->x, s->y, s->unk1C, -1, -1, 1, 1)
            || sub_08000900(s->x, s->y, s->unk20, -1, -1, 1)) {
            s->callback = (void *)0x082FA771;
            sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
            sub_080006AC(&s->sprite);
        }
        if (sub_08003490()) {
            if (sub_08302078(s->x >> 8, s->y >> 8))
                GAX_fx(35);
        } else {
            GAX_fx(35);
        }
    }
}
