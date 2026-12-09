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

void sub_08308CC8(struct Actor *a)
{
    struct Actor *found;
    if (!sub_08316F04((u8)a->unkE3)) {
        if (!sub_082EA468((u8)a->unkE3, &found)) {
            if (a->unkA == 1) {
                a->x = a->unk1A << 8;
                a->y = (a->unk1C - 16) * 256;
                a->unk3 = 1;
            } else
                a->unk3 = 1;
            a->unkC8 = sub_08308C5C;
        } else {
            a->unkA = 1;
            a->unk1A = found->x >> 8;
            a->unk1C = found->y >> 8;
        }
    }
}
