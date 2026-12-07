#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "sprite.h"
#include "gax.h"
#include "map.h"
#include "system.h"
#include "text.h"
#include "link.h"
#include "obj.h"
#include "resbank.h"
#include "main.h"
#include "pickup.h"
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

void sub_082F9444(struct Shot *s)
{
    struct Actor *hit;
    u32 n = 0;
    do {
        if (sub_08000990(s->x, s->y, s->unk1C, -1, -1, 1, 1)
            || sub_08000900(s->x, s->y, s->unk20, -1, -1, 1)
            || sub_08000A1C(s->x, s->y, 0)) {
            s->callback = (void *)0x082F9675;
            return;
        }
        s->x += s->unk1C;
        s->y += s->unk20;
        if (sub_08003490()) {
            u32 i;

            for (i = 0; i <= 3; i++) {
                if (i != ((struct Spawner *)s->owner)->actor->unk0 && gPlayers_0300250C[i].active
                    && sub_0800104C(s, &gPlayers_0300250C[i])) {
                    if (s->unkE == 0)
                        sub_08000680(&s->sprite, 1);
                    else
                        sub_08000680(&s->sprite, 0);
                    s->x = gPlayers_0300250C[i].x + (gPlayers_0300250C[i].unk50 << 8);
                    s->callback = (void *)0x082F9675;
                    sub_08306DD4(&gPlayers_0300250C[i], 1, 15, 2, 2, 0, 0);
                    gUnk_030058EC[i] = ((struct Spawner *)s->owner)->actor->unk0;
                }
            }
        } else if (sub_08001238(s, &hit) == 1) {
            if (s->unkE == 0)
                sub_08000680(&s->sprite, 1);
            else
                sub_08000680(&s->sprite, 0);
            if (hit->unk58[0] != 0)
                s->x = hit->x + (hit->unk50 << 8);
            s->callback = (void *)0x082F9675;
            sub_08306DD4(hit, 1, 3, 2, 0, 0, 0);
            return;
        }
        if (sub_08003490()) {
            if (!sub_08000BB4(s->x >> 8, s->y >> 8, ((struct Spawner *)s->owner)->actor->x >> 8,
                              ((struct Spawner *)s->owner)->actor->y >> 8, 360)) {
                sub_082F4B78(s);
                return;
            }
        } else {
            if (!sub_08000BB4(s->x >> 8, s->y >> 8, ((struct Spawner *)s->owner)->actor->x >> 8,
                              ((struct Spawner *)s->owner)->actor->y >> 8, 240)) {
                sub_082F4B78(s);
                return;
            }
        }
        if (s->x < 0x800)
            sub_082F4B78(s);
        if (s->y < 0x800)
            sub_082F4B78(s);
    } while (++n < 2);
}
