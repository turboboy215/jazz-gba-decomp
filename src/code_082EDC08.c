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

void sub_082EDC08(struct Actor *a)
{
    if (a->unk8 != 7) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        a->unk2F = 0;
        a->unk2E = 0;
        sub_0800075C(&a->sprite, 65535);
        sub_083189D0(42);
        a->flagId = 255;
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 1);
    else
        sub_08000680(&a->sprite, 0);
    if (!sub_080006C4(&a->sprite))
        sub_082EA2C0(a);
}
