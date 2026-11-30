#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "map.h"
#include "regionb.h"
void sub_082F16EC(struct Actor *a)
{
    if (a->unk8 != 14) {
        a->unk8 = a->unk7;
        if (a->unk30 == 0)
            sub_08000680(&a->sprite, 33);
        else
            sub_08000680(&a->sprite, 32);
        sub_080006AC(&a->sprite);
    }
    sub_08000704(&a->sprite);
    if (a->unkD8 != 39 && a->unkD8 != 40 && sub_082F0608(a, (a->unk24 >> 3) + 140, 32, 1))
        sub_082F0880(a, 3);
    if (sub_08000A1C(a->x, a->y, 1)) {
        sub_08000A70(&a->x, &a->y, 1);
        a->unk44 = 0;
    }
    sub_082F066C(a);
    if (sub_082F086C(a) == 1)
        sub_082F0880(a, 5);
}
