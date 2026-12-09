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

void sub_083087A4(struct Actor *a)
{
    if (a->unk1A <= 0) {
        sub_083086D4(gUnk_03005978[a->unk20], gUnk_03005998[a->unk1E], gUnk_0300595E[a->unk24]);
        a->unk1A = gUnk_0300596C[a->unk22];
        if (++a->unk20 > 7)
            a->unk20 = 0;
        if (++a->unk1E > 6)
            a->unk1E = 0;
        if (++a->unk22 > 9)
            a->unk22 = 0;
    } else
        a->unk1A--;
}
