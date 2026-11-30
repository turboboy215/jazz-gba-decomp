#include "global.h"
#include "actor.h"
#include "regionb.h"
int sub_082ED378(struct Actor *a)
{
    return *(s16 *)((u8 *)a + 0x5A) == 0;
}
