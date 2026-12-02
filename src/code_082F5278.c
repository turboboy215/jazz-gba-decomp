#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "sprite.h"
#include "gax.h"
#include "map.h"
#include "main.h"
void sub_082F5278(struct Shot *s)
{
    if (!sub_080006C4(&s->sprite))
        sub_082F4B78(s);
}

void sub_082F5294(struct Spawner *sp)
{
    struct Shot *s;
    u8 r = sub_082F4B44(&s);
    if (r == 1) {
        s->owner = sp;
        s->hasSprite = r;
        s->unk4 = r;
        s->unkE = sp->actor->unk30;
        s->y = sp->actor->y - 0x2300;
        s->unk10 = sp->actor->unk3C + 1;
        s->callback = (void *)0x082F5359;
        s->unk20 = -0x600;
        if (s->unkE == 0) {
            s->unk1C = 0x300;
            s->x = sp->actor->x + 0x1400;
            sub_080002E0(&s->sprite, (struct AnimBank *)0x08178480, 0, 0);
        } else {
            s->unk1C = -0x300;
            s->x = sp->actor->x - 0x1400;
            sub_080002E0(&s->sprite, (struct AnimBank *)0x08178480, 0, 0);
        }
    }
}

void sub_082F5358(struct Shot *s)
{
    if (sub_08000990(s->x, s->y, s->unk1C, -8, -8, 8, 8)) {
        sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
        s->callback = (void *)0x082F551D;
        if (!(u8)sub_0831683C(33) && sub_08302078(s->x >> 8, s->y >> 8))
            GAX_fx(33);
        if (s->unkE == 0)
            sub_08000680(&s->sprite, 0);
        else
            sub_08000680(&s->sprite, 0);
        sub_080006AC(&s->sprite);
    } else if (sub_08000A1C(s->x, s->y + 0xA00, 0)) {
        sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
        s->callback = (void *)0x082F551D;
        if (!(u8)sub_0831683C(33) && sub_08302078(s->x >> 8, s->y >> 8))
            GAX_fx(33);
        if (s->unkE == 0)
            sub_08000680(&s->sprite, 0);
        else
            sub_08000680(&s->sprite, 0);
        sub_080006AC(&s->sprite);
    } else {
        s->x += s->unk1C;
        s->y += s->unk20;
        s->unk20 += 64;
        if (!sub_08302078(s->x >> 8, s->y >> 8))
            sub_082F4B78(s);
        if (sub_0800104C(s, &gPlayer_0300250C)) {
            if (s->unkE == 0)
                sub_08000680(&s->sprite, 0);
            else
                sub_08000680(&s->sprite, 0);
            sub_080006AC(&s->sprite);
            sub_08306DD4(&gPlayer_0300250C, 1, gUnk_083D65F0[gUnk_02007566], 2, 90, 1, 1);
            sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
            s->callback = (void *)0x082F551D;
            if (!(u8)sub_0831683C(33) && sub_08302078(s->x >> 8, s->y >> 8))
                GAX_fx(33);
        } else {
            sub_08000704(&s->sprite);
        }
    }
}
