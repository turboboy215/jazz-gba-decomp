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

void sub_083090B0(struct Actor *a)
{
    u32 i;
    struct Actor *found;
    if (sub_08001E18(2) == 1 && a->unkE == 0) {
        sub_08001DC8(0, 0);
        sub_08001DC8(1, 0);
        a->unkE = 1;
        i = 8;
        do {
            if (!sub_082EA468(i, &found))
                sub_08316920(i);
            i++;
        } while (i < 12);
        sub_08316920(12);
    }
    if (sub_08001E18(0) && sub_08001E18(1) && a->unkE == 1) {
        sub_08001DC8(2, 0);
        a->unkE = 0;
    }
}
