#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "regionb.h"
void sub_082EE40C(struct Actor *a)
{
    if (a->unk8 != 3) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        sub_082F8A24(a, 8);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 7);
    else
        sub_08000680(&a->sprite, 6);
    if (sub_08000794(&a->sprite) == 3 && sub_08000798(&a->sprite) == 0)
        sub_082FB9D0(a->unk60);
    if (!sub_080006C4(&a->sprite))
        sub_082EDE68(a, 1);
    if (sub_082EDD64(a) == 1 && sub_082EDE34(a) == 1)
        sub_082EDE68(a, 8);
}
