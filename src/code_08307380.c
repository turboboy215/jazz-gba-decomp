#include "global.h"
#include "actor.h"
#include "map.h"
#include "pickup.h"
#include "resbank.h"
#include "regionb.h"
#include "sprite.h"
#include "system.h"
#include "text.h"
#include "link.h"
#include "obj.h"
#include "gax.h"
#include "main.h"
#include "trigger.h"
void sub_08307380(struct Actor *a)
{
    sub_080006C4(&a->sprite);
    if (!sub_083020A8(&a->sprite, a->x >> 8, a->y >> 8)) {
        sub_08309D50(a);
        sub_08316920(a->flagId);
    }
}

s32 sub_083073B8(struct Actor *a)
{
    /* GetFlag without its u8 prototype in this TU: the result is returned unnarrowed (tip T458) */
    return ((int (*)(int))sub_08001E18)(a->unkE2);
}
