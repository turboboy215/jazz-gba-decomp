#include "global.h"
#include "actor.h"
#include "regionb.h"
int sub_082EA7F8(struct Actor *a)
{
    return *(s16 *)((u8 *)a + 0x5A) == 0;
}
