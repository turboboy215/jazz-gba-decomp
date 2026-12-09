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

void sub_083073FC(struct Actor *a)
{
    a->unk5 = 3;
    a->unk3C = 42;
    a->unk2 = 1;
    a->unk3 = 1;
    a->unk2E = 1;
    a->unk2F = 1;
    sub_080002E0(&a->sprite, (void *)0x080BE790, sub_08001E18(a->unkE2), 0);
    a->unkD4 = sub_08309E78;
    a->unkC8 = sub_08307478;
    if (sub_08000A1C(a->x, a->y, 1))
        sub_08000A70(&a->x, &a->y, 1);
}
