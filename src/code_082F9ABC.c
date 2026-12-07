#include "global.h"
#include "actor.h"
#include "map.h"
#include "pickup.h"
#include "resbank.h"
#include "regionb.h"
#include "sprite.h"
#include "gax.h"
#include "scene.h"
#include "trigger.h"
#include "system.h"
#include "text.h"
#include "link.h"
#include "obj.h"
#include "main.h"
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

void sub_082F9DB0(struct Shot *s)
{
    struct Actor *hit;
    if (!sub_080006C4(&s->sprite)) {
        sub_082F4B78(s);
        return;
    }
    s->x += s->unk1C;
    s->y += s->unk20;
    s->unk20 -= 12;
    if (sub_08000794(&s->sprite) == 11 && sub_08000798(&s->sprite) == 0) {
        s->unk1C = 0;
    } else if (s->unkE == 0) {
        if (s->unk1C > 0)
            s->unk1C -= 4;
    } else {
        if (s->unk1C < 0)
            s->unk1C += 4;
    }
    if (--s->unk8 > 0)
        return;
    s->unk8 = 6;
    if ((u32)sub_08000794(&s->sprite) > 10)
        return;
    if (sub_08003490()) {
        u32 i;
        for (i = 0; i <= 3; i++) {
            if (i != ((struct Spawner *)s->owner)->actor->unk0 && gPlayers_0300250C[i].active
                && sub_0800104C(s, &gPlayers_0300250C[i]) && gPlayers_0300250C[i].unk57 <= 2) {
                s->unk94 = &gPlayers_0300250C[i];
                gPlayers_0300250C[i].unk57++;
                s->callback = (void *)0x082F9F49;
                s->timer = s->unk94->x >> 8;
                s->unk8 = s->unk94->y >> 8;
                sub_080006AC(&s->sprite);
                if (s->unk94->unk30 == 0)
                    sub_08000680(&s->sprite, 3);
                else
                    sub_08000680(&s->sprite, 2);
                return;
            }
        }
    } else if (sub_08001238(s, &hit) == 1 && hit->unk57 <= 1) {
        s->unk94 = hit;
        hit->unk57++;
        s->callback = (void *)0x082F9F49;
        s->timer = s->unk94->x >> 8;
        s->unk8 = s->unk94->y >> 8;
        sub_080006AC(&s->sprite);
        if (s->unk94->unk30 == 0)
            sub_08000680(&s->sprite, 3);
        else
            sub_08000680(&s->sprite, 2);
    }
}

void sub_082F9F48(struct Shot *s)
{
    if (s->unk94 == NULL)
        goto free;
    if (!sub_080006C4(&s->sprite)) {
        if (s->unk94->active == 1)
            s->unk94->unk57--;
    free:
        sub_082F4B78(s);
        return;
    }
    if (s->y > s->unk94->y + (s->unk94->unk52 << 8))
        s->y -= 128;
    if (s->y < s->unk94->y + (s->unk94->unk52 << 8))
        s->y += 128;
    if (s->unk94->active == 1) {
        s32 dx = ((s->unk94->x >> 8) - s->timer) << 8;
        s32 dy = ((s->unk94->y >> 8) - s->unk8) << 8;
        s->x += dx;
        s->y += dy;
        if (s->x > s->unk94->x + (s->unk94->unk50 << 8))
            s->x -= 128;
        else if (s->x < s->unk94->x + (s->unk94->unk50 << 8))
            s->x += 128;
        s->timer = s->unk94->x >> 8;
        s->unk8 = s->unk94->y >> 8;
        if (sub_08000798(&s->sprite) == 0) {
            int f = sub_08000794(&s->sprite);
            if (f >= 3 && f <= 20) {
                int k = 2;
                if (sub_08003490()) {
                    k = 0;
                    sub_08306DD4(s->unk94, 2, 3, 2, k, 0, 0);
                    gUnk_030058EC[s->unk94->unk0] = ((struct Spawner *)s->owner)->actor->unk0;
                } else {
                    sub_08306DD4(s->unk94, 2, 2, 2, k, 0, 0);
                }
            }
        }
    } else {
        s->unk94->unk57 = 0;
        s->unk94 = NULL;
        sub_082F4B78(s);
    }
}
