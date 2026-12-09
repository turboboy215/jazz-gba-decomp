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

void sub_082EBBD4(struct Actor *a)
{
    if (a->unk8 != 4) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        a->unk1E = 40;
        sub_083189D0(39);
    }
    if (a->unk1E > 0) {
        a->unk1E = a->unk1E + -1;
        sub_08316FF8();
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 7);
    else
        sub_08000680(&a->sprite, 6);
    if (!sub_080006C4(&a->sprite))
        sub_082EB4E0(a, 8);
    if (sub_082EB3A8(a) == 1 && sub_082EB478(a) == 1)
        sub_082EB4E0(a, 7);
}
