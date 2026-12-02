#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "sprite.h"
#include "gax.h"
#include "map.h"
#include "main.h"
void sub_082F8574(struct Shot *s)
{
    if (!sub_080006C4(&s->sprite))
        sub_082F4B78(s);
}

void sub_082F8590(struct Spawner *sp)
{
    struct Shot *s;
    u8 r = sub_082F4B44(&s);
    if (r == 1) {
        s->owner = sp;
        s->hasSprite = r;
        s->unk4 = r;
        s->unkE = sp->actor->unk30;
        s->y = sp->actor->y - 0x1E00;
        s->unk10 = sp->actor->unk3C + 1;
        s->callback = (void *)0x082F866D;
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

void sub_082F866C(struct Shot *s)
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
        s->callback = (void *)0x082F88F1;
        if (!(u8)sub_0831683C(41))
            GAX_fx(41);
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
            sub_08306DD4(&gPlayer_0300250C, 1, gUnk_083D6688[gUnk_02007566], 2, 90, 1, 1);
            sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
            s->callback = (void *)0x082F88F1;
            if (!(u8)sub_0831683C(41))
                GAX_fx(41);
        } else {
            sub_08000704(&s->sprite);
        }
    }
}
