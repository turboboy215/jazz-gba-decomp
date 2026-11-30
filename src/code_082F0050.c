#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "main.h"
#include "regionb.h"
void sub_082F0050(struct Actor *a)
{
    if (a->unk8 != 2) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
    }
    if (sub_082EFDA8(a) && a->unk1A > 60) {
        sub_082EFE08(a, 1);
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
    if (sub_082EFD00(a) == 1 && sub_082EFD94(a) == 1)
        sub_082EFE08(a, 4);
}
