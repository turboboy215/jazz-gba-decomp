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

void sub_08309D50(struct Actor *a)
{
    a->active = 0;
    if (a->unk2 != 0)
        sub_080005D4(&a->sprite);
}
