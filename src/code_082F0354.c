#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "map.h"
#include "regionb.h"
void sub_082F0354(struct Actor *a)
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
        if (sub_082EFD94(a) == 1)
            sub_082EFE08(a, 4);
        else if (a->unkE2 == 1)
            sub_082EFE08(a, 8);
        else
            sub_082EFE08(a, 2);
    }
}
