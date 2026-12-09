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

void sub_082EBA20(struct Actor *a)
{
    if (a->unk8 != 2) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 1);
    else
        sub_08000680(&a->sprite, 0);
    if (!sub_08000704(&a->sprite)) {
        if (!(u8)sub_0831683C(23))
            sub_083189D0(23);
        if (a->unk20 > 0)
            a->unk20--;
        else
            sub_082EB4E0(a, 1);
    }
    if (!sub_08000798(&a->sprite))
        sub_082FB9D0(a->unk60);
    if (sub_08000794(&a->sprite) == 5)
        sub_08316FF8();
    if (sub_082EB3A8(a) == 1 && sub_082EB478(a) == 1)
        sub_082EB4E0(a, 7);
}
