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

void sub_08309B90(struct Actor *a, int a1, int a2)
{
    a->unk5 = 0;
    a->active = 1;
    a->unk2 = 1;
    a->unk3 = 1;
    a->unk3C = 51;
    a->unkD4 = sub_08309E78;
    a->unkC8 = sub_08309C70;
    a->x = a1;
    a->y = a2;
    sub_080002E0(&a->sprite, (void *)0x08200610, 0, 0);
    sub_0800078C(&a->sprite, 1);
}

void sub_08309BE0(struct Actor *a)
{
    struct Actor *found;
    a->unk5 = 0;
    a->unk2 = 1;
    a->unk3 = 1;
    a->unk3C = 50;
    a->unkD4 = sub_08309E78;
    a->unkC8 = sub_08309C3C;
    sub_080002E0(&a->sprite, (void *)0x081FE510, 0, 0);
    if (sub_08309CB0(&found))
        sub_08309B90(found, a->x, a->y);
}
