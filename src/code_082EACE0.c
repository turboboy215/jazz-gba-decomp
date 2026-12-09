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

void sub_082EACE0(struct Actor *a)
{
    if (a->unk8 != 2) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
    }
    if (++a->unk1E > 4) {
        sub_082F8A24(a, 20);
        sub_082FB9D0(a->unk60);
        a->unk1E = 0;
    }
    if (a->unk30 == 0) {
        sub_08000680(&a->sprite, 17);
        a->unk40 = 128;
    } else {
        sub_08000680(&a->sprite, 16);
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
    if (sub_082EA6B4(a) == 1 && sub_082EA7F8(a) == 1)
        sub_082EA80C(a, 15);
}
