#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "map.h"
#include "regionb.h"
void sub_082F11A0(struct Actor *a)
{
    if (a->unk8 != 6) {
        a->unk8 = a->unk7;
        if (a->unk30 == 0)
            sub_08000680(&a->sprite, 15);
        else
            sub_08000680(&a->sprite, 14);
        sub_080006AC(&a->sprite);
    }
    if (!sub_080006C4(&a->sprite)) {
        if (a->unk24 > 0)
            sub_082F0880(a, 15);
        else
            sub_082F0880(a, 16);
    }
    if (sub_08000A1C(a->x, a->y, 1)) {
        sub_08000A70(&a->x, &a->y, 1);
        a->unk44 = 0;
    }
    sub_082F066C(a);
    if (sub_082F086C(a) == 1)
        sub_082F0880(a, 5);
}

void sub_082F1240(struct Actor *a)
{
    if (a->unk8 != 7) {
        a->unk8 = a->unk7;
        if (a->unk30 == 0)
            sub_08000680(&a->sprite, 19);
        else
            sub_08000680(&a->sprite, 18);
        sub_080006AC(&a->sprite);
    }
    sub_08000704(&a->sprite);
    if (a->unkD8 != 31 && a->unkD8 != 32 && sub_082F0608(a, (a->unk24 >> 3) + 140, 32, 1))
        sub_082F0880(a, 4);
    if (sub_08000A1C(a->x, a->y, 1)) {
        sub_08000A70(&a->x, &a->y, 1);
        a->unk44 = 0;
    }
    sub_082F066C(a);
    if (sub_082F086C(a) == 1)
        sub_082F0880(a, 5);
}
