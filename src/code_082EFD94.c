#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "sprite.h"
#include "map.h"
#include "system.h"
#include "text.h"
#include "link.h"
#include "obj.h"
#include "resbank.h"
#include "gax.h"
#include "main.h"
#include "pickup.h"
#include "trigger.h"
u8 sub_082EFD94(struct Actor *a)
{
    return *(s16 *)((u8 *)a + 0x5A) == 0;
}

u8 sub_082EFDA8(struct Actor *a)
{
    int dx;
    if (gPlayer_0300250C.y < a->y + 0x1000 && gPlayer_0300250C.y > a->y - 0x4000) {
        dx = (a->x >> 8) - (gPlayer_0300250C.x >> 8);
        if (dx < 0)
            dx = -dx;
        if (dx < 75) {
            if (a->unk30 == 0)
                return gPlayer_0300250C.x > a->x;
            else
                return gPlayer_0300250C.x < a->x;
        }
    }
    return 0;
}
