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

void sub_08309C3C(struct Actor *a)
{
    sub_08000704(&a->sprite);
    if (!sub_08302078(a->x >> 8, a->y >> 8)) {
        sub_08316920(a->flagId);
        sub_08309D50(a);
    }
}

void sub_08309C70(struct Actor *a)
{
    sub_08000704(&a->sprite);
    if (!sub_08302078(a->x >> 8, a->y >> 8))
        sub_08309D50(a);
}
