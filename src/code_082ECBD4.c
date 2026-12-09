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

void sub_082ECBD4(struct Actor *a)
{
    char cVar1;
    if (a->unk8 != 6) {
        a->unk8 = 6;
        a->unk1E = 0;
        if (a->unk30 == 0)
            sub_08000680(&a->sprite, 11);
        else
            sub_08000680(&a->sprite, 10);
        sub_080006AC(&a->sprite);
    }
    if (++a->unk1C > 10) {
        sub_082F8A24(a, 16);
        sub_082FB9D0(a->unk60);
        a->unk1C = 0;
    }
    a->unk1E = a->unk1E + 1;
    cVar1 = sub_080006C4(&a->sprite);
    if ((cVar1 == 0) && (150 < a->unk1E))
        sub_082EC254(a, 1);
    if (sub_082EC1A0(a) == 1 && sub_082EC240(a) == 1)
        sub_082EC254(a, 15);
}
