#include "global.h"
#include "actor.h"
#include "map.h"
#include "pickup.h"
#include "resbank.h"
#include "regionb.h"
#include "sprite.h"
#include "gax.h"
#include "scene.h"
void sub_082F9ABC(struct Shot *s)
{
    s->unk4 = 1;
    if (!sub_080006C4(&s->sprite))
        sub_082F4B78(s);
}

void sub_082F9AE0(struct Spawner *sp)
{
    struct Shot *s;
    u8 r = sub_082F4B44(&s);
    if (r == 1) {
        s->owner = sp;
        s->hasSprite = r;
        s->unk4 = r;
        s->unkE = sp->actor->unk30;
        s->unk10 = sp->actor->unk3C - 1;
        s->callback = (void *)0x082F9DB1;
        s->unk1 = sp->unk2;
        if (((struct Spawner *)s->owner)->actor->unk10 == 0) {
            if (((struct Spawner *)s->owner)->actor->unk7 == 7) {
                s->y = ((struct Spawner *)s->owner)->actor->y - 0x1200;
                if (s->unkE == 0) {
                    s->x = ((struct Spawner *)s->owner)->actor->x + 0x2400;
                    s->unk1C = 0x180;
                } else {
                    s->x = ((struct Spawner *)s->owner)->actor->x - 0x2400;
                    s->unk1C = -0x180;
                }
            } else {
                s->y = ((struct Spawner *)s->owner)->actor->y - 0x1E00;
                if (s->unkE == 0) {
                    s->x = ((struct Spawner *)s->owner)->actor->x + 0x1800;
                    s->unk1C = 0x180;
                } else {
                    s->x = ((struct Spawner *)s->owner)->actor->x - 0x1800;
                    s->unk1C = -0x180;
                }
            }
            s->unk20 = 0;
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 1) {
            s->y = ((struct Spawner *)s->owner)->actor->y - 0x3200;
            s->unk20 = -0x80;
            if (s->unkE == 0) {
                s->x = ((struct Spawner *)s->owner)->actor->x + 0xE00;
                s->unk1C = 0x180;
            } else {
                s->x = ((struct Spawner *)s->owner)->actor->x - 0xE00;
                s->unk1C = -0x180;
            }
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 3) {
            s->y = ((struct Spawner *)s->owner)->actor->y - 0x3E00;
            s->unk20 = -0x80;
            if (s->unkE == 0) {
                s->x = ((struct Spawner *)s->owner)->actor->x - 0xA00;
                s->unk1C = 0;
            } else {
                s->x = ((struct Spawner *)s->owner)->actor->x + 0xA00;
                s->unk1C = 0;
            }
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 2) {
            s->y = ((struct Spawner *)s->owner)->actor->y - 0x800;
            if (((struct Spawner *)s->owner)->actor->unk7 == 3 || ((struct Spawner *)s->owner)->actor->unk7 == 5)
                s->unk20 = 0x200;
            else
                s->unk20 = 0x100;
            if (s->unkE == 0) {
                s->x = ((struct Spawner *)s->owner)->actor->x + 0x2000;
                s->unk1C = 0x180;
            } else {
                s->x = ((struct Spawner *)s->owner)->actor->x - 0x2000;
                s->unk1C = -0x180;
            }
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 4) {
            s->y = ((struct Spawner *)s->owner)->actor->y;
            s->unk20 = 0x300;
            s->unk1C = 0;
            if (s->unkE == 0)
                s->x = ((struct Spawner *)s->owner)->actor->x + 0x400;
            else
                s->x = ((struct Spawner *)s->owner)->actor->x - 0x400;
        }
        s->unk1C += ((struct Spawner *)s->owner)->actor->unk40 >> 1;
        if (s->unkE == 0)
            sub_080002E0(&s->sprite, (struct AnimBank *)0x080FA3D0, 1, 0);
        else
            sub_080002E0(&s->sprite, (struct AnimBank *)0x080FA3D0, 0, 0);
        if (sub_08302078(s->x >> 8, s->y >> 8)
            && (gUnk_03000D1C[((struct Spawner *)s->owner)->actor->unk0] & 1))
            GAX_fx(9);
        s->unk8 = 6;
    }
}
