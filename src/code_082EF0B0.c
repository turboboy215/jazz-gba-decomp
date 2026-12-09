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

void sub_082EF0B0(struct Actor *a)
{
    if (a->unk8 != 3) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        sub_0800075C(&a->sprite, 65535);
        a->unk2E = 0;
        a->unk2F = 0;
        a->flagId = 255;
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 3);
    else
        sub_08000680(&a->sprite, 2);
    if (!sub_080006C4(&a->sprite))
        sub_082EA2C0(a);
}
