#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "gax.h"
#include "regionb.h"
#include "map.h"
#include "main.h"
void sub_082F5064(struct Spawner *sp)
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
        s->callback = (void *)0x082F5121;
        if (s->unkE == 0) {
            s->unk1C = 0x400;
            s->x = sp->actor->x + 0x4000;
            sub_080002E0(&s->sprite, (struct AnimBank *)0x08176520, 1, 0);
        } else {
            s->unk1C = -0x400;
            s->x = sp->actor->x - 0x4000;
            sub_080002E0(&s->sprite, (struct AnimBank *)0x08176520, 0, 0);
        }
        GAX_fx(40);
    }
}

void sub_082F5120(struct Shot *s)
{
    if (sub_08000990(s->x, s->y, s->unk1C, -8, -8, 8, 8)) {
        sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
        s->callback = (void *)0x082F5279;
        if (!(u8)sub_0831683C(33) && sub_08302078(s->x >> 8, s->y >> 8))
            GAX_fx(33);
        if (s->unkE == 0)
            sub_08000680(&s->sprite, 1);
        else
            sub_08000680(&s->sprite, 0);
        sub_080006AC(&s->sprite);
    } else {
        s->x += s->unk1C;
        if (!sub_08302078(s->x >> 8, s->y >> 8))
            sub_082F4B78(s);
        if (sub_0800104C(s, &gPlayer_0300250C)) {
            if (s->unkE == 0)
                sub_08000680(&s->sprite, 1);
            else
                sub_08000680(&s->sprite, 0);
            sub_080006AC(&s->sprite);
            sub_08306DD4(&gPlayer_0300250C, 1, gUnk_083D65E8[gUnk_02007566], 2, 90, 1, 1);
            sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
            s->callback = (void *)0x082F5279;
            if (!(u8)sub_0831683C(33) && sub_08302078(s->x >> 8, s->y >> 8))
                GAX_fx(33);
        } else {
            sub_08000704(&s->sprite);
        }
    }
}
