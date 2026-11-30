#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "map.h"
#include "main.h"
#include "gax.h"
#include "regionb.h"
void sub_082F823C(struct Shot *s)
{
    if (sub_08000990(s->x, s->y, s->unk1C, -8, -8, 8, 8)) {
        sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
        s->callback = (void *)0x082F7399;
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
                sub_08000680(&s->sprite, 1);
            else
                sub_08000680(&s->sprite, 0);
            sub_080006AC(&s->sprite);
            sub_08306DD4(&gPlayer_0300250C, 1, gUnk_083D6660[gUnk_02007566], 2, 90, 1, 1);
            sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
            s->callback = (void *)0x082F8371;
            if (!(u8)sub_0831683C(41))
                GAX_fx(41);
        } else {
            sub_08000704(&s->sprite);
        }
    }
}
