#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "map.h"
#include "regionb.h"
#include "system.h"
#include "text.h"
#include "link.h"
#include "obj.h"
#include "resbank.h"
#include "gax.h"
#include "main.h"
#include "pickup.h"
#include "trigger.h"

void sub_082EEFFC(struct Actor *a)
{
    if (a->unk8 != 2) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        sub_083189D0(37);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 5);
    else
        sub_08000680(&a->sprite, 4);
    if (sub_082EE918(a) == 1 && sub_082EE9AC(a) == 1)
        sub_082EE9E4(a, 3);
    if (!sub_080006C4(&a->sprite)) {
        if (gPlayer_0300250C.x < a->x)
            a->unk30 = 1;
        else
            a->unk30 = 0;
        if (sub_082EE9AC(a) == 1)
            sub_082EE9E4(a, 3);
        else {
            sub_082EE9E4(a, 0);
            a->unk1C = 15;
        }
    }
    if (a->unkE < 4)
        a->unkE += 2;
}
