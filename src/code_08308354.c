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

void sub_08308354(struct Actor *a)
{
    a->unk5 = 8;
    a->unk3C = 38;
    a->unk2 = 0;
    a->unk3 = 0;
    a->unkD4 = sub_08309E78;
    a->unkC8 = sub_08308390;
    sub_08306E54();
    a->unk1A = (u16)a->unkE2;
}
