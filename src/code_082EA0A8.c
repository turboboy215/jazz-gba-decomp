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

void sub_082EA0A8(struct Actor *a)
{
    if (a->unk8 != 11) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 9);
    else
        sub_08000680(&a->sprite, 8);
    sub_08000A70(&a->x, &a->y, 1);
    if (!sub_080006C4(&a->sprite))
        sub_082E9620(a, 1);
    if (sub_082E952C(a) == 1 && sub_082E960C(a) == 1)
        sub_082E9620(a, 15);
}
