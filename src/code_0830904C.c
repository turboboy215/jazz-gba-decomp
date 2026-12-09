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

void sub_0830904C(struct Actor *a)
{
    u16 uVar1;
    a->unk5 = 0;
    a->unk2 = 0;
    a->unk3 = 0;
    a->unkD4 = sub_08309E78;
    a->unkC8 = sub_083090B0;
    sub_08001DC8(2, 0);
    sub_08001DC8(1, 0);
    sub_08001DC8(0, 0);
    uVar1 = sub_08001E18(0);
    a->unkA = uVar1 & 255;
    uVar1 = sub_08001E18(1);
    a->unkC = uVar1 & 255;
    uVar1 = sub_08001E18(2);
    a->unkE = uVar1 & 255;
}
