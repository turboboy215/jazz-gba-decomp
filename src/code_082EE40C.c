#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "regionb.h"
#include "map.h"
#include "system.h"
#include "text.h"
#include "link.h"
#include "obj.h"
#include "resbank.h"
#include "gax.h"
#include "main.h"
#include "pickup.h"
#include "trigger.h"
void sub_082EE40C(struct Actor *a)
{
    if (a->unk8 != 3) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        sub_082F8A24(a, 8);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 7);
    else
        sub_08000680(&a->sprite, 6);
    if (sub_08000794(&a->sprite) == 3 && sub_08000798(&a->sprite) == 0)
        sub_082FB9D0(a->unk60);
    if (!sub_080006C4(&a->sprite))
        sub_082EDE68(a, 1);
    if (sub_082EDD64(a) == 1 && sub_082EDE34(a) == 1)
        sub_082EDE68(a, 8);
}

void sub_082EE4A4(struct Actor *a)
{
    char cVar1;
    int iVar2;
    if (a->unk8 != 4) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        sub_082F8A24(a, 10);
    }
    iVar2 = sub_08000794(&a->sprite);
    if ((iVar2 == 3) && (iVar2 = sub_08000798(&a->sprite), iVar2 == 0))
        sub_082FB9D0(a->unk60);
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 9);
    else
        sub_08000680(&a->sprite, 8);
    if (!sub_080006C4(&a->sprite))
        sub_082EDE68(a, 1);
    iVar2 = sub_082EDD64(a);
    if ((iVar2 == 1) && (cVar1 = sub_082EDE34(a), cVar1 == 1))
        sub_082EDE68(a, 8);
}

void sub_082EE538(struct Actor *a)
{
    if (a->unk8 != 5) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        a->unk1E = 0;
        sub_082F8A24(a, 11);
    }
    if (sub_08000794(&a->sprite) == 1 && sub_08000798(&a->sprite) == 0)
        sub_082FB9D0(a->unk60);
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 11);
    else
        sub_08000680(&a->sprite, 10);
    if (!sub_080006C4(&a->sprite)) {
        if (++a->unk1E > 7)
            sub_082EDE68(a, 1);
        else {
            sub_082FB9D0(a->unk60);
            sub_080006AC(&a->sprite);
        }
    }
    if (sub_082EDD64(a) == 1 && sub_082EDE34(a) == 1)
        sub_082EDE68(a, 8);
}
