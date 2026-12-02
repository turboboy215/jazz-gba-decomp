#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "main.h"
#include "regionb.h"
#include "gax.h"
#include "map.h"
void sub_082F7CCC(struct Shot *s)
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

void sub_082F7E20(struct Spawner *sp)
{
    struct Shot *s;
    u8 r = sub_082F4B44(&s);
    if (r == 1) {
        s->owner = sp;
        s->hasSprite = r;
        s->unk4 = r;
        s->unkE = sp->actor->unk30;
        s->y = sp->actor->y - 0x2D00;
        s->unk10 = sp->actor->unk3C + 1;
        s->callback = (void *)0x082F7EFD;
        s->unk20 = 0;
        if (s->unkE == 0) {
            s->unk1C = 0x100;
            s->x = sp->actor->x + 0x3400;
            sub_080002E0(&s->sprite, (struct AnimBank *)0x081F9F30, 0, 0);
        } else {
            s->unk1C = -0x100;
            s->x = sp->actor->x - 0x3400;
            sub_080002E0(&s->sprite, (struct AnimBank *)0x081F9F30, 7, 0);
        }
        if (!(u8)sub_0831683C(40))
            GAX_fx(40);
        s->timer = 0;
        s->unk8 = 0;
    }
}

void sub_082F7EFC(struct Shot *s)
{
    s32 vx;
    if (s->unk8 < 200)
        s->unk8++;
    if (s->unk8 > 15) {
        if (s->x > gPlayer_0300250C.x + 0x1400) {
            if (s->unk1C > -400)
                s->unk1C -= 15;
        } else if (s->x < gPlayer_0300250C.x + 0xA00) {
            if (s->unk1C < 400)
                s->unk1C += 15;
        } else if (s->unk1C > -100 && s->unk1C < 100) {
            s->unk1C = 0;
        }
        if (s->y > gPlayer_0300250C.y - 0x500) {
            if (s->unk20 > -400)
                s->unk20 -= 15;
        } else if (s->y < gPlayer_0300250C.y - 0x1900) {
            if (s->unk20 < 400)
                s->unk20 += 15;
        } else {
            s->unk20 = 0;
        }
    }
    vx = s->unk1C;
    if (vx < 0 && s->unk20 > 0)
        sub_08000680(&s->sprite, 6);
    else if (vx > 0 && s->unk20 < 0)
        sub_08000680(&s->sprite, 2);
    else if (vx > 0 && s->unk20 > 0)
        sub_08000680(&s->sprite, 5);
    else if (vx < 0 && s->unk20 < 0)
        sub_08000680(&s->sprite, 3);
    else if (vx > 0)
        sub_08000680(&s->sprite, 0);
    else if (s->unk20 > 0)
        sub_08000680(&s->sprite, 4);
    else if (s->unk20 < 0)
        sub_08000680(&s->sprite, 1);
    else if (vx < 0)
        sub_08000680(&s->sprite, 7);
    s->timer++;
    if (sub_08000990(s->x, s->y, s->unk1C, -8, -8, 8, 8) || s->timer > 300) {
        sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
        s->callback = (void *)0x082F8159;
        if (s->unkE == 0)
            sub_08000680(&s->sprite, 0);
        else
            sub_08000680(&s->sprite, 1);
        sub_080006AC(&s->sprite);
    } else {
        s->x += s->unk1C;
        s->y += s->unk20;
        if (!sub_08302078(s->x >> 8, s->y >> 8))
            sub_082F4B78(s);
        if (sub_0800104C(s, &gPlayer_0300250C)) {
            if (s->unkE == 0)
                sub_08000680(&s->sprite, 0);
            else
                sub_08000680(&s->sprite, 1);
            sub_080006AC(&s->sprite);
            sub_08306DD4(&gPlayer_0300250C, 1, gUnk_083D6678[gUnk_02007566], 2, 90, 1, 1);
            sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
            s->callback = (void *)0x082F8159;
        } else {
            sub_08000704(&s->sprite);
        }
    }
}
