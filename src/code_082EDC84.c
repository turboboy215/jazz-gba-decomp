#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "regionb.h"
void sub_082EDC84(struct Actor *a)
{
    if (a->unk8 != 5) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 9);
    else
        sub_08000680(&a->sprite, 8);
    sub_08000704(&a->sprite);
    if (a->unkD8 != 7 && a->unkD8 != 8)
        sub_082ED38C(a, 1);
    if (sub_082ED2D0(a) == 1 && sub_082ED378(a) == 1)
        sub_082ED38C(a, 7);
}
