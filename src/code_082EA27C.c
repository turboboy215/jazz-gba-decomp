#include "global.h"
#include "system.h"
#include "sprite.h"
#include "text.h"
#include "link.h"
#include "obj.h"
#include "resbank.h"
#include "gax.h"
#include "main.h"
#include "map.h"
#include "regionb.h"
#include "pickup.h"
#include "actor.h"
#include "trigger.h"
void sub_082EA27C(void)
{
    int i;
    for (i = 0; i != MAX_ACTORS; i++) {
        gUnk_02004400[i].unk5 = 1;
        gUnk_02004400[i].active = 0;
        gUnk_02004400[i].unk4 = 0;
        gUnk_02004400[i].unk0 = i;
    }
}

u8 sub_082EA29C(struct Actor **out)
{
    int i;
    for (i = 0; i != MAX_ACTORS; i++) {
        if (!gUnk_02004400[i].active) {
            *out = &gUnk_02004400[i];
            return 1;
        }
    }
    return 0;
}
