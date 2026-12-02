#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "sprite.h"
#include "gax.h"
void sub_082F9214(struct Spawner *sp)
{
    struct Shot *s;
    u8 r = sub_082F4B44(&s);
    if (r == 1) {
        s->owner = sp;
        s->hasSprite = r;
        s->unkE = sp->actor->unk30;
        s->unk10 = sp->actor->unk3C - 1;
        s->callback = (void *)0x082F9445;
        s->unk1 = sp->unk2;
        if (((struct Spawner *)s->owner)->actor->unk10 == 0) {
            if (((struct Spawner *)s->owner)->actor->unk7 == 7) {
                s->y = ((struct Spawner *)s->owner)->actor->y - 0xF00;
                if (s->unkE == 0) {
                    s->x = ((struct Spawner *)s->owner)->actor->x + 0x1600;
                    s->unk1C = 0x800;
                } else {
                    s->x = ((struct Spawner *)s->owner)->actor->x - 0x1600;
                    s->unk1C = -0x800;
                }
            } else {
                s->y = ((struct Spawner *)s->owner)->actor->y - 0x1D00;
                if (s->unkE == 0) {
                    s->x = ((struct Spawner *)s->owner)->actor->x + 0x1600;
                    s->unk1C = 0x800;
                } else {
                    s->x = ((struct Spawner *)s->owner)->actor->x - 0x1600;
                    s->unk1C = -0x800;
                }
            }
            s->unk20 = 0;
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 1) {
            s->y = ((struct Spawner *)s->owner)->actor->y - 0x3400;
            s->unk20 = -0x800;
            if (s->unkE == 0) {
                s->x = ((struct Spawner *)s->owner)->actor->x + 0x1600;
                s->unk1C = 0x800;
            } else {
                s->x = ((struct Spawner *)s->owner)->actor->x - 0x1400;
                s->unk1C = -0x800;
            }
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 3) {
            s->x = ((struct Spawner *)s->owner)->actor->x;
            s->y = ((struct Spawner *)s->owner)->actor->y - 0x2000;
            s->unk20 = -0x800;
            s->unk1C = 0;
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 2) {
            s->y = ((struct Spawner *)s->owner)->actor->y - 0x800;
            s->unk20 = 0x800;
            if (s->unkE == 0) {
                s->x = ((struct Spawner *)s->owner)->actor->x + 0x2000;
                s->unk1C = 0x800;
            } else {
                s->x = ((struct Spawner *)s->owner)->actor->x - 0x2000;
                s->unk1C = -0x800;
            }
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 4) {
            s->x = ((struct Spawner *)s->owner)->actor->x;
            s->y = ((struct Spawner *)s->owner)->actor->y;
            s->unk20 = 0x800;
            s->unk1C = 0;
        }
        if (s->unkE == 0)
            sub_080002E0(&s->sprite, (struct AnimBank *)0x080F34C0, 4, 0);
        else
            sub_080002E0(&s->sprite, (struct AnimBank *)0x080F34C0, 5, 0);
        s->unk4 = 0;
        if (sub_08302078(s->x >> 8, s->y >> 8))
            GAX_fx(1);
    }
}
