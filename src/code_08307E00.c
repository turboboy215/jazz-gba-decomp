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

u32 sub_08307E00(struct Actor *a, struct Actor *b)
{
    struct AnimCel *cel;
    s16 *box;
    int x, y;
    u32 r;
    if (a->unk44 < 0)
        r = 0;
    else {
        cel = sub_0800062C(&b->sprite, 0);
        box = sub_08000614(&b->sprite, 0);
        x = (b->x >> 8) - ((s16 *)cel)[0];
        y = (b->y >> 8) - ((s16 *)cel)[1];
        /* this TU called PointInRect without its u8 prototype (the result is not narrowed) */
        r = ((int (*)(int, int, int, int, int, int))sub_08000BDC)(a->x >> 8, a->y >> 8, x + box[2], y + box[3], x + box[4], y + box[5]);
    }
    return r;
}
