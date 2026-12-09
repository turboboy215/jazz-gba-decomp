#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "system.h"
#include "sprite.h"
#include "text.h"
#include "link.h"
#include "obj.h"
#include "resbank.h"
#include "gax.h"
#include "main.h"
#include "map.h"
#include "pickup.h"
#include "trigger.h"
int sub_082EE9AC(struct Actor *a)
{
    return *(s16 *)((u8 *)a + 0x5A) == 0;
}

void sub_082EE9C0(struct Actor *a)
{
    if (a->x > gPlayer_0300250C.x)
        a->unk30 = 1;
    else
        a->unk30 = 0;
}
