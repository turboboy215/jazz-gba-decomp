#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "sprite.h"
#include "gax.h"
#include "main.h"
#include "map.h"
void sub_082F8370(struct Shot *s)
{
    if (!sub_080006C4(&s->sprite))
        sub_082F4B78(s);
}

void sub_082F838C(struct Spawner *sp)
{
    struct Shot *s;
    if (sub_082F4B44(&s) == 1) {
        s->owner = sp;
        s->hasSprite = 0;
        s->unk4 = 0;
        s->unk10 = 39;
        s->unkE = sp->actor->unk30;
        s->callback = (void *)0x082F8459;
        if (s->unkE == 0) {
            s->unk1C = 0x800;
            s->x = sp->actor->x + 0x1000;
        } else {
            s->unk1C = -0x800;
            s->x = sp->actor->x - 0x1000;
        }
        if (((struct Spawner *)s->owner)->actor->unk7 == 4) {
            s->timer = 1;
            s->y = sp->actor->y - 0x500;
        } else {
            s->timer = 0;
            s->y = sp->actor->y - 0x1800;
        }
        s->unk20 = 0;
        if (!(u8)sub_0831683C(20))
            GAX_fx(20);
    }
}

void sub_082F8458(struct Shot *s)
{
    if (sub_08000990(s->x, s->y, s->unk1C, -8, -8, 8, 8)) {
        sub_082F4B78(s);
    } else {
        s->x += s->unk1C;
        if (sub_08000A1C(s->x, s->y, 0)) {
            sub_082F4B78(s);
        } else {
            s->y += s->unk20;
            if (!sub_08302078(s->x >> 8, s->y >> 8))
                sub_082F4B78(s);
            if (sub_08000C00(s->x >> 8, s->y >> 8, &gPlayer_0300250C)) {
                sub_08306DD4(&gPlayer_0300250C, 1, gUnk_083D6680[gUnk_02007566], 2, 1, 0, 0);
                if (s->unkE == 0)
                    sub_080002E0(&s->sprite, (struct AnimBank *)0x080F34C0, 2, 0);
                else
                    sub_080002E0(&s->sprite, (struct AnimBank *)0x080F34C0, 3, 0);
                s->x = gPlayer_0300250C.x + (gPlayer_0300250C.unk50 << 8);
                if (s->timer == 1)
                    s->y -= 0xA00;
                s->hasSprite = 1;
                s->unk4 = 1;
                sub_080006AC(&s->sprite);
                s->callback = (void *)0x082F8575;
            }
        }
    }
}
