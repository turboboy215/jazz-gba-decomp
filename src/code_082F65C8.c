#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "gax.h"
#include "regionb.h"
#include "map.h"
#include "main.h"
void sub_082F65C8(struct Spawner *sp)
{
    struct Shot *s;
    u8 r = sub_082F4B44(&s);
    if (r == 1) {
        s->owner = sp;
        s->hasSprite = r;
        s->unk4 = r;
        s->unkE = sp->actor->unk30;
        s->y = sp->actor->y - 0x2800;
        s->unk10 = sp->actor->unk3C + 1;
        s->callback = (void *)0x082F6681;
        if (s->unkE == 0) {
            s->unk1C = 0x400;
            s->x = sp->actor->x + 0x1000;
            sub_080002E0(&s->sprite, (struct AnimBank *)0x081F9F30, 0, 0);
        } else {
            s->unk1C = -0x400;
            s->x = sp->actor->x - 0x1000;
            sub_080002E0(&s->sprite, (struct AnimBank *)0x081F9F30, 7, 0);
        }
    }
}

void sub_082F6680(struct Shot *s)
{
    if (sub_08000990(s->x, s->y, s->unk1C, -8, -8, 8, 8)) {
        sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
        s->callback = (void *)0x082F67B5;
        if (!(u8)sub_0831683C(41))
            GAX_fx(41);
        if (s->unkE == 0)
            sub_08000680(&s->sprite, 0);
        else
            sub_08000680(&s->sprite, 1);
        sub_080006AC(&s->sprite);
    } else {
        s->x += s->unk1C;
        if (!sub_08302078(s->x >> 8, s->y >> 8))
            sub_082F4B78(s);
        if (sub_0800104C(s, &gPlayer_0300250C)) {
            if (s->unkE == 0)
                sub_08000680(&s->sprite, 0);
            else
                sub_08000680(&s->sprite, 7);
            sub_08306DD4(&gPlayer_0300250C, 1, gUnk_083D6638[gUnk_02007566], 2, 90, 1, 1);
            sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
            sub_080006AC(&s->sprite);
            s->callback = (void *)0x082F67B5;
            if (!(u8)sub_0831683C(41))
                GAX_fx(41);
        } else {
            sub_08000704(&s->sprite);
        }
    }
}
