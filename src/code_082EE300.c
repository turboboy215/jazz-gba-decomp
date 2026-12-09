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

void sub_082EE300(struct Actor *a)
{
    char cVar1;
    int iVar2;
    if (a->unk8 != 2) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        sub_083189D0(13);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 5);
    else
        sub_08000680(&a->sprite, 4);
    if (!sub_080006C4(&a->sprite)) {
        if (a->unkD8 - 0x2eU < 2) {
            sub_083189D0(13);
            sub_080006AC(&a->sprite);
        } else {
            sub_082EDE68(a, 1);
            a->unk1C = 0;
        }
    }
    iVar2 = sub_082EDD64(a);
    if ((iVar2 == 1) && (cVar1 = sub_082EDE34(a), cVar1 == 1))
        sub_082EDE68(a, 8);
}
