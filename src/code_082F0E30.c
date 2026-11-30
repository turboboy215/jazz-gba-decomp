#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "map.h"
#include "regionb.h"
void sub_082F0E30(struct Actor *a)
{
    if (a->unk8 != 1) {
        a->unk8 = a->unk7;
        if (a->unk30 == 0)
            sub_08000680(&a->sprite, 3);
        else
            sub_08000680(&a->sprite, 2);
        sub_080006AC(&a->sprite);
    }
    if (!sub_080006C4(&a->sprite))
        sub_082F0880(a, 14);
    if (sub_08000A1C(a->x, a->y, 1)) {
        sub_08000A70(&a->x, &a->y, 1);
        a->unk44 = 0;
    }
    sub_082F066C(a);
    if (sub_082F086C(a) == 1)
        sub_082F0880(a, 5);
}

void sub_082F0EBC(struct Actor *a)
{
    if (a->unk8 != 2) {
        a->unk8 = a->unk7;
        if (a->unk30 == 0)
            sub_08000680(&a->sprite, 5);
        else
            sub_08000680(&a->sprite, 4);
        sub_080006AC(&a->sprite);
    }
    if (!sub_080006C4(&a->sprite))
        sub_082F0880(a, 7);
    if (sub_08000A1C(a->x, a->y, 1)) {
        sub_08000A70(&a->x, &a->y, 1);
        a->unk44 = 0;
    }
    sub_082F066C(a);
    if (sub_082F086C(a) == 1)
        sub_082F0880(a, 5);
}
