#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "main.h"
#include "regionb.h"
void sub_082ED938(struct Actor *a)
{
    if (a->unk8 != 3) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        a->unk1A = 0;
        a->unk1E = 0;
        sub_082F8A24(a, 5);
        sub_082FB9D0(a->unk60);
    }
    if (gPlayer_0300250C.x < a->x)
        a->unk30 = 1;
    else
        a->unk30 = 0;
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 5);
    else
        sub_08000680(&a->sprite, 4);
    if (!sub_080006C4(&a->sprite)) {
        if (++a->unk1E > 7) {
            sub_082ED38C(a, 1);
        } else {
            sub_082FB9D0(a->unk60);
            sub_080006AC(&a->sprite);
        }
    }
    if (sub_082ED2D0(a) == 1 && sub_082ED378(a) == 1)
        sub_082ED38C(a, 7);
}

void sub_082ED9F4(struct Actor *a)
{
    if (a->unk8 != 6) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        a->unk1A = 0;
        a->unk1E = 0;
        sub_082F8A24(a, 5);
        sub_082FB9D0(a->unk60);
    }
    if (gPlayer_0300250C.x < a->x)
        a->unk30 = 1;
    else
        a->unk30 = 0;
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 7);
    else
        sub_08000680(&a->sprite, 6);
    if (!sub_080006C4(&a->sprite)) {
        if (++a->unk1E > 7) {
            sub_082ED38C(a, 1);
        } else {
            sub_082FB9D0(a->unk60);
            sub_080006AC(&a->sprite);
        }
    }
    if (sub_082ED2D0(a) == 1 && sub_082ED378(a) == 1)
        sub_082ED38C(a, 7);
}
