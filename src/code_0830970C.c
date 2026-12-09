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

void sub_0830970C(struct Actor *a)
{
    u8 any = 0;
    int id;
    struct Actor *found;
    for (id = a->unkE2; id <= (u8)a->unkE3; id++) {
        if (sub_082EA468(id, &found) || sub_08316F04(id))
            any = 1;
    }
    if (any == 1)
        sub_08001DC8(a->unkE4, 0);
    else {
        sub_08001DC8(a->unkE4, 1);
        sub_08309D50(a);
    }
}
