#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "main.h"
#include "regionb.h"
#include "gax.h"
void sub_082F78D8(struct Shot *s)
{
    u32 t;
    if (s->unk94 == NULL)
        goto free;
    if (s->unk94->unk30 == 0)
        sub_08000680(&s->sprite, 1);
    else
        sub_08000680(&s->sprite, 0);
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
        t = sub_08000798(&s->sprite);
        if (t == 0) {
            int f = sub_08000794(&s->sprite);
            if (f >= 3 && f <= 20)
                sub_08306DD4(s->unk94, 2, gUnk_083D6650[gUnk_02007566], 2, t, 0, 0);
        }
    } else {
        s->unk94->unk57 = 0;
        s->unk94 = NULL;
        sub_082F4B78(s);
    }
}

void sub_082F7A2C(struct Spawner *sp)
{
    struct Shot *s;
    u8 r = sub_082F4B44(&s);
    if (r == 1) {
        s->owner = sp;
        s->hasSprite = r;
        s->unk4 = r;
        s->unkE = sp->actor->unk30;
        s->unk10 = sp->actor->unk3C - 1;
        s->callback = (void *)0x082F7C01;
        s->unk1 = sp->unk2;
        s->y = sp->actor->y - 0x2000;
        s->x = sp->actor->x + 0x2000;
        if (sub_08000794(&sp->actor->sprite) == 0) {
            s->y = sp->actor->y - 0x1A00;
            if (s->unkE == 0)
                s->x = sp->actor->x + 0x1C00;
            else
                s->x = sp->actor->x - 0x1C00;
        } else if (sub_08000794(&sp->actor->sprite) == 1) {
            s->y = sp->actor->y - 0x2A00;
            if (s->unkE == 0)
                s->x = sp->actor->x + 0x2D00;
            else
                s->x = sp->actor->x - 0x2D00;
        } else if (sub_08000794(&sp->actor->sprite) == 2) {
            s->y = sp->actor->y - 0x3E00;
            if (s->unkE == 0)
                s->x = sp->actor->x + 0x3400;
            else
                s->x = sp->actor->x - 0x3400;
        } else if (sub_08000794(&sp->actor->sprite) == 3 || sub_08000794(&sp->actor->sprite) == 4
                   || sub_08000794(&sp->actor->sprite) == 5 || sub_08000794(&sp->actor->sprite) == 6
                   || sub_08000794(&sp->actor->sprite) == 7) {
            s->y = sp->actor->y - 0x5A00;
            if (s->unkE == 0)
                s->x = sp->actor->x + 0x2C00;
            else
                s->x = sp->actor->x - 0x2C00;
        }
        if (s->unkE == 0) {
            s->unk1C = 0x180;
            sub_080002E0(&s->sprite, (struct AnimBank *)0x080FA3D0, 1, 0);
        } else {
            s->unk1C = -0x180;
            sub_080002E0(&s->sprite, (struct AnimBank *)0x080FA3D0, 0, 0);
        }
        s->unk20 = 0;
    }
}

void sub_082F7C00(struct Shot *s)
{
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
    if ((u32)sub_08000794(&s->sprite) <= 10 && gPlayer_0300250C.active
        && sub_0800104C(s, &gPlayer_0300250C) && gPlayer_0300250C.unk57 <= 2) {
        s->unk10 = s->unk94->unk3C - 1;
        s->unk94 = &gPlayer_0300250C;
        gPlayer_0300250C.unk57++;
        s->callback = (void *)0x082F7CCD;
        s->timer = s->unk94->x >> 8;
        s->unk8 = s->unk94->y >> 8;
        sub_080006AC(&s->sprite);
    }
}
