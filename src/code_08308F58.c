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

void sub_08308F58(struct Actor *a)
{
    if (!sub_080006C4(&a->sprite))
        a->unkC8 = sub_08308E50;
}

void sub_08308F7C(struct Actor *a)
{
    a->unk5 = 16;
    a->unk2 = 0;
    a->unk3 = 0;
    a->unkC8 = sub_08308FA0;
    a->unkD4 = sub_08309E74;
}
