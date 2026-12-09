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

void sub_082EFB9C(struct Actor *a)
{
    if (a->unk8 != 0) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
    }
    if (a->unk30 == 0) {
        sub_08000680(&a->sprite, 3);
        a->unk40 = 128;
    } else {
        sub_08000680(&a->sprite, 2);
        a->unk40 = -128;
    }
    sub_08000704(&a->sprite);
    if (!sub_08000990(a->x, a->y, a->unk40, -8, -32, 8, -16))
        a->x += a->unk40;
    if (sub_08000A1C(a->x, a->y, 1)) {
        sub_08000A70(&a->x, &a->y, 1);
        a->unk44 = 0;
    } else
        a->x -= a->unk40;
    if (a->unkD8 != 1 && a->unkD8 != 2)
        sub_082EF840(a, 1);
    if (++a->unk1C > 4) {
        sub_082F8A24(a, 26);
        sub_082FB9D0(a->unk60);
        a->unk1C = 0;
    }
    if (sub_082EF798(a) == 1 && sub_082EF82C(a) == 1)
        sub_082EF840(a, 15);
}
