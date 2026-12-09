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

void sub_08309EEC(struct Actor *a)
{
    if ((a->unk2 != 0) && (a->unk3 != 0)) {
        sub_08000604(&a->sprite);
        sub_08000684(&a->sprite, a->x >> 8, a->y >> 8,
        a->unk3C);
        sub_08000408(&a->sprite);
    }
}
