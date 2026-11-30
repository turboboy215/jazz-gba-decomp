#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "map.h"
#include "regionb.h"
void sub_082F0F48(struct Actor *a)
{
    if (a->unk8 != 3) {
        a->unk8 = a->unk7;
        if (a->unk30 == 0)
            sub_08000680(&a->sprite, 7);
        else
            sub_08000680(&a->sprite, 6);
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

void sub_082F0FE8(struct Actor *a)
{
    if (a->unk8 != 4) {
        a->unk8 = a->unk7;
        if (a->unk30 == 0)
            sub_08000680(&a->sprite, 9);
        else
            sub_08000680(&a->sprite, 8);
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
