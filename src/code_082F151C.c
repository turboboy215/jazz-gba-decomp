#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "map.h"
#include "regionb.h"
void sub_082F151C(struct Actor *a)
{
    if (a->unk8 != 11) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        a->unk1C = 0;
        a->unk1E = 0;
        sub_082FB9D0(a->unk60);
        if (a->unk30 == 0)
            sub_08000680(&a->sprite, 27);
        else
            sub_08000680(&a->sprite, 26);
    }
    if (!sub_080006C4(&a->sprite))
        sub_082F0880(a, 15);
    if (sub_08000A1C(a->x, a->y, 1)) {
        sub_08000A70(&a->x, &a->y, 1);
        a->unk44 = 0;
    }
    sub_082F066C(a);
    if (sub_082F086C(a) == 1)
        sub_082F0880(a, 5);
}

void sub_082F15B4(struct Actor *a)
{
    if (a->unk8 != 12) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        a->unk1C = 0;
        a->unk1E = 0;
        sub_082FB9D0(a->unk60);
        if (a->unk30 == 0)
            sub_08000680(&a->sprite, 29);
        else
            sub_08000680(&a->sprite, 28);
    }
    if (!sub_080006C4(&a->sprite))
        sub_082F0880(a, 15);
    if (sub_08000A1C(a->x, a->y, 1)) {
        sub_08000A70(&a->x, &a->y, 1);
        a->unk44 = 0;
    }
    sub_082F066C(a);
    if (sub_082F086C(a) == 1)
        sub_082F0880(a, 5);
}
