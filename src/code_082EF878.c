#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "regionb.h"
void sub_082EF878(struct Actor *a)
{
    switch (a->unkD8) {
    case 1:
        if (a->unk7 != 0)
            sub_082EF840(a, 0);
        a->unk30 = 1;
        break;
    case 2:
        if (a->unk7 != 0)
            sub_082EF840(a, 0);
        a->unk30 = 0;
        break;
    case 33:
        if (a->unk7 != 15)
            sub_082EF840(a, 15);
        a->unk30 = 1;
        break;
    case 34:
        if (a->unk7 != 15)
            sub_082EF840(a, 15);
        a->unk30 = 0;
        break;
    }
}
