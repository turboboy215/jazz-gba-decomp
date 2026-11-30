#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "main.h"
#include "regionb.h"
void sub_082E8DC8(struct Actor *a)
{
    if (a->unk8 != 1) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
    }
    if (sub_082E8B44(a) && a->unk1A > 60) {
        sub_082E8B98(a, 2);
    } else {
        if (gPlayer_0300250C.x < a->x)
            a->unk30 = 1;
        else
            a->unk30 = 0;
        if (a->unk30 == 1)
            sub_08000680(&a->sprite, 8);
        else
            sub_08000680(&a->sprite, 9);
        sub_08000704(&a->sprite);
    }
    a->unk1A++;
    if (sub_082E8A9C(a) == 1 && sub_082E8B30(a) == 1)
        sub_082E8B98(a, 4);
}
