#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "regionb.h"
void sub_082E9AA0(struct Actor *a)
{
    if (a->unk8 != 2) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 23);
    else
        sub_08000680(&a->sprite, 22);
    if (sub_08000794(&a->sprite) == 2 && sub_08000798(&a->sprite) == 0) {
        sub_082F8A24(a, 23);
        sub_082FB9D0(a->unk60);
    }
    if (!sub_080006C4(&a->sprite))
        sub_082E9620(a, 1);
    if (sub_082E952C(a) == 1 && sub_082E960C(a) == 1)
        sub_082E9620(a, 15);
}

void sub_082E9B34(struct Actor *a)
{
    if (a->unk8 != 12) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 23);
    else
        sub_08000680(&a->sprite, 22);
    if (sub_08000794(&a->sprite) == 2 && sub_08000798(&a->sprite) == 0) {
        sub_082F8A24(a, 24);
        sub_082FB9D0(a->unk60);
    }
    if (!sub_080006C4(&a->sprite))
        sub_082E9620(a, 5);
    if (sub_082E952C(a) == 1 && sub_082E960C(a) == 1)
        sub_082E9620(a, 15);
}
