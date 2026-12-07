#include "global.h"
#include "system.h"
#include "sprite.h"
#include "text.h"
#include "link.h"
#include "obj.h"
#include "resbank.h"
#include "gax.h"
#include "main.h"
#include "map.h"
#include "regionb.h"
#include "pickup.h"
#include "actor.h"
#include "trigger.h"
void sub_082F13BC(struct Actor *a)
{
    if (a->unk8 != 9) {
        a->unk8 = a->unk7;
        if (a->unk30 == 0)
            sub_08000680(&a->sprite, 23);
        else
            sub_08000680(&a->sprite, 22);
        sub_080006AC(&a->sprite);
        if (!(u8)sub_0831683C(54))
            GAX_fx(54);
    }
    if (!sub_080006C4(&a->sprite)) {
        if (a->unk24 > 0)
            sub_082F0880(a, 15);
        else
            sub_082F0880(a, 16);
    }
    if (sub_08000A1C(a->x, a->y, 1)) {
        sub_08000A70(&a->x, &a->y, 1);
        a->unk44 = 0;
    }
    sub_082F066C(a);
    if (sub_082F086C(a) == 1)
        sub_082F0880(a, 5);
}

void sub_082F146C(struct Actor *a)
{
    if (a->unk8 != 10) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        a->unk1C = 0;
        a->unk1E = 0;
        sub_082FB9D0(a->unk60);
        if (a->unk24 < 128)
            a->unk24++;
        if (a->unk24 > 128)
            a->unk24 = 128;
        if (a->unk30 == 0)
            sub_08000680(&a->sprite, 25);
        else
            sub_08000680(&a->sprite, 24);
    }
    if (!sub_080006C4(&a->sprite))
        sub_082F0880(a, 15);
    if (sub_08000A1C(a->x, a->y, 1)) {
        sub_08000A70(&a->x, &a->y, 1);
        a->unk44 = 0;
    }
    sub_082F066C(a);
    if (sub_082F086C(a) == 1)
        sub_082F0880(a, 5);
}
