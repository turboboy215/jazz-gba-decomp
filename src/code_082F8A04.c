#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "map.h"
#include "main.h"
#include "gax.h"
#include "regionb.h"
void sub_082F8A04(void)
{
    s32 i;
    for (i = 0; i != MAX_ACTORS; i++) {
        struct Actor *a = &gUnk_02004400[i];
        a->unk60 = (u8 *)&gUnk_02004BC0[i];
        gUnk_02004BC0[i].actor = a;
    }
}
