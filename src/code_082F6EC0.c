#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "main.h"
#include "regionb.h"
void sub_082F6EC0(struct Shot *s)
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
