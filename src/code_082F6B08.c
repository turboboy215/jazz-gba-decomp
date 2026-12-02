#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "sprite.h"
#include "gax.h"
#include "main.h"
#include "map.h"
void sub_082F6B08(struct Shot *s)
{
    if (!sub_080006C4(&s->sprite))
        sub_082F4B78(s);
}

void sub_082F6B24(struct Spawner *sp)
{
    struct Shot *s;
    u8 r = sub_082F4B44(&s);
    if (r == 1) {
        s->owner = sp;
        s->hasSprite = r;
        s->unk4 = 0;
        s->unkE = sp->actor->unk30;
        s->unk10 = sp->actor->unk3C + 1;
        s->callback = (void *)0x082F6BC9;
        s->y = sp->actor->y - 0x800;
        if (s->unkE == 0) {
            s->unk1C = 0xA00;
            s->x = sp->actor->x + 0x800;
        } else {
            s->unk1C = -0xA00;
            s->x = sp->actor->x - 0x1400;
        }
        if (!(u8)sub_0831683C(20))
            GAX_fx(20);
    }
}

void sub_082F6BC8(struct Shot *s)
{
    if (sub_08000990(s->x, s->y, s->unk1C, -8, -8, 8, 8)) {
        sub_082F4B78(s);
        return;
    }
    s->x += s->unk1C;
    if (!sub_08302078(s->x >> 8, s->y >> 8))
        sub_082F4B78(s);
    if (sub_08000C00(s->x >> 8, s->y >> 8, &gPlayer_0300250C)) {
        if (((struct Spawner *)s->owner)->actor->unk30 == 1)
            sub_08306DD4(&gPlayer_0300250C, 1, gUnk_083D6648[gUnk_02007566], 1, 1, 0, 0);
        else
            sub_08306DD4(&gPlayer_0300250C, 1, gUnk_083D6648[gUnk_02007566], 0, 1, 0, 0);
        if (s->unkE == 0)
            sub_080002E0(&s->sprite, (struct AnimBank *)0x080F34C0, 2, 0);
        else
            sub_080002E0(&s->sprite, (struct AnimBank *)0x080F34C0, 3, 0);
        s->x = gPlayer_0300250C.x + (gPlayer_0300250C.unk50 << 8);
        s->unk10 = gPlayer_0300250C.unk3C - 1;
        s->hasSprite = 1;
        s->unk4 = 1;
        sub_080006AC(&s->sprite);
        s->callback = (void *)0x082F6D05;
    }
}
