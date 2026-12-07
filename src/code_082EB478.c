#include "global.h"
#include "actor.h"
#include "map.h"
#include "pickup.h"
#include "resbank.h"
#include "regionb.h"
#include "system.h"
#include "sprite.h"
#include "text.h"
#include "link.h"
#include "obj.h"
#include "gax.h"
#include "main.h"
#include "trigger.h"
u8 sub_082EB478(struct Actor *a)
{
    if (sub_083020A8(&a->sprite, a->x >> 8, a->y >> 8))
        return *(s16 *)((u8 *)a + 0x5A) <= 0;
    return 0;
}

u8 sub_082EB4AC(struct Actor *a)
{
    if (a->unk30 == 0)
        return gPlayer_0300250C.x > a->x;
    else
        return gPlayer_0300250C.x < a->x;
}
