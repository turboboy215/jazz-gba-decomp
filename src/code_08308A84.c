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

void sub_08308A84(struct Actor *a)
{
    sub_08001FC8(1, gUnk_0300083D);
    sub_08001FA0(1);
    (*(vu16 *)0x04000004) = (*(vu16 *)0x04000004) | 16;
    sub_08309D50(a);
}
