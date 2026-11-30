#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "map.h"
#include "regionb.h"
void sub_082E90E8(struct Actor *a)
{
    if (a->unk8 != 3) {
        a->unk8 = 3;
        sub_080006AC(&a->sprite);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 3);
    else
        sub_08000680(&a->sprite, 2);
    if (!sub_080006C4(&a->sprite)) {
        if (sub_082E8B30(a) == 1)
            sub_082E8B98(a, 4);
        else if (a->unkE2 == 1)
            sub_082E8B98(a, 7);
        else
            sub_082E8B98(a, 1);
    }
}
