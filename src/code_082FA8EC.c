#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "sprite.h"
#include "gax.h"
void sub_082FA8EC(struct Spawner *sp)
{
    struct Shot *s;
    int anim;
    u8 r = sub_082F4B44(&s);
    if (r == 1) {
        anim = 0;
        s->owner = sp;
        s->hasSprite = r;
        s->unk4 = r;
        s->unkE = sp->actor->unk30;
        s->unk10 = sp->actor->unk3C - 1;
        s->callback = (void *)0x082FAB1D;
        s->unk1 = sp->unk2;
        s->unk8 = 0;
        s->unkA = 0;
        if (((struct Spawner *)s->owner)->actor->unk10 == 0) {
            if (((struct Spawner *)s->owner)->actor->unk7 == 7)
                s->y = ((struct Spawner *)s->owner)->actor->y - 0xC00;
            else
                s->y = ((struct Spawner *)s->owner)->actor->y - 0x1C00;
            s->unk20 = 0;
            if (s->unkE == 0) {
                s->x = ((struct Spawner *)s->owner)->actor->x + 0x2000;
                s->unk1C = 0x380;
                anim = 1;
            } else {
                s->x = ((struct Spawner *)s->owner)->actor->x - 0x2000;
                s->unk1C = -0x380;
                anim = 0;
            }
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 1) {
            s->y = ((struct Spawner *)s->owner)->actor->y - 0x3000;
            s->unk20 = -0x380;
            if (s->unkE == 0) {
                s->x = ((struct Spawner *)s->owner)->actor->x + 0x1200;
                s->unk1C = 0x380;
                anim = 3;
            } else {
                s->x = ((struct Spawner *)s->owner)->actor->x - 0x1200;
                s->unk1C = -0x380;
                anim = 2;
            }
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 3) {
            if (s->unkE == 0) {
                s->x = ((struct Spawner *)s->owner)->actor->x - 0x600;
                anim = 7;
            } else {
                s->x = ((struct Spawner *)s->owner)->actor->x + 0x600;
                anim = 6;
            }
            s->y = ((struct Spawner *)s->owner)->actor->y - 0x3800;
            s->unk20 = -0x380;
            s->unk1C = 0;
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 2) {
            s->y = ((struct Spawner *)s->owner)->actor->y - 0x800;
            s->unk20 = 0x380;
            if (s->unkE == 0) {
                s->x = ((struct Spawner *)s->owner)->actor->x + 0x2000;
                s->unk1C = 0x380;
                anim = 5;
            } else {
                s->x = ((struct Spawner *)s->owner)->actor->x - 0x2000;
                s->unk1C = -0x380;
                anim = 4;
            }
        }
        if (s->unkE == 0)
            sub_080002E0(&s->sprite, (struct AnimBank *)0x08103500, anim, 0);
        else
            sub_080002E0(&s->sprite, (struct AnimBank *)0x08103500, anim, 0);
        if (sub_08302078(s->x >> 8, s->y >> 8))
            GAX_fx(40);
        s->timer = 240;
    }
}
