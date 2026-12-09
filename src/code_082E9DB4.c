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

void sub_082E9DB4(struct Actor *a)
{
    if (a->unk8 != 6) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        sub_083189D0(53);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 3);
    else
        sub_08000680(&a->sprite, 2);
    if (!sub_080006C4(&a->sprite))
        sub_082E9620(a, 7);
    if (sub_082E952C(a) == 1 && sub_082E960C(a) == 1)
        sub_082E9620(a, 15);
}

void sub_082E9E2C(struct Actor *a)
{
    if (a->unk8 != 7) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        a->unk1E = 0;
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 15);
    else
        sub_08000680(&a->sprite, 14);
    if (!sub_080006C4(&a->sprite)) {
        if (++a->unk1E > 4)
            sub_082E9620(a, 8);
        else
            sub_080006AC(&a->sprite);
    }
    if (sub_082E952C(a) == 1 && sub_082E960C(a) == 1)
        sub_082E9620(a, 15);
}
