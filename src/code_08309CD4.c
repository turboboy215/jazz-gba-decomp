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

void sub_08309CD4(void)
{
    u32 i;
    for (i = 0; i < 16; i++) {
        struct Actor *e = &gUnk_02004C80[i];
        if (e->active && !e->unk4) {
            if (e->unkD8)
                e->unkDC(e);
            e->unkC8(e);
        }
    }
}

void sub_08309D20(void)
{
    u32 i;
    for (i = 0; i < 16; i++) {
        struct Actor *e = &gUnk_02004C80[i];
        if (e->active)
            e->unkD4(e);
    }
}
