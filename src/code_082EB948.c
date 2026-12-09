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

void sub_082EB948(struct Actor *a)
{
    if (a->unk8 != 8) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
    }
    if (a->unk30 == 0) {
        a->unk40 = 128;
        a->x += 128;
        sub_08000680(&a->sprite, 14);
    } else {
        a->unk40 = -128;
        a->x += a->unk40;
        sub_08000680(&a->sprite, 13);
    }
    if (!sub_08000704(&a->sprite)) {
        if (a->unk22 > 0)
            a->unk22--;
        else
            sub_082EB4E0(a, 1);
    }
    if (sub_082EB4AC(a) == 1)
        sub_082EB4E0(a, 1);
    if (sub_082EB3A8(a) == 1) {
        if (sub_082EB478(a) == 1)
            sub_082EB4E0(a, 7);
        else {
            if (gPlayer_0300250C.x < a->x)
                a->unk30 = 1;
            else
                a->unk30 = 0;
            sub_082EB4E0(a, 3);
        }
    }
}
