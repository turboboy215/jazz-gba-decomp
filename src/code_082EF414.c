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

void sub_082EF414(struct Actor *a)
{
    if (a->unk8 != 2) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        a->unk2E = 0;
        sub_0800075C(&a->sprite, 65535);
        sub_083189D0(33);
        sub_082EF59C(a->x, a->y, a->unk30, a);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 1);
    else
        sub_08000680(&a->sprite, 0);
    if (!sub_080006C4(&a->sprite))
        sub_082EA2C0(a);
}

void sub_082EF494(struct Actor *a)
{
    char cVar1;
    int iVar2;
    if (a->unk8 != 0) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
    }
    if (a->unk1A < 200)
        a->unk1A = a->unk1A + 1;
    iVar2 = a->x - gPlayer_0300250C.x;
    if (iVar2 < 0)
        iVar2 = -iVar2;
    if (((iVar2 >> 8 < 160) && (70 < a->unk1A)) &&
    (cVar1 = sub_082EF124(a), cVar1 == 1))
    sub_082EF2C0(a, 1);
    if (sub_082EF204(a) == 1 && sub_082EF2AC(a) == 1)
        sub_082EF2C0(a, 2);
}

void sub_082EF510(struct Actor *a)
{
    struct Sprite *s;
    if (a->unk8 != 1) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 3);
    else
        sub_08000680(&a->sprite, 2);
    s = &a->sprite;
    if (!sub_080006C4(s))
        sub_082EF2C0(a, 0);
    if (sub_08000794(s) == 2 && sub_08000798(s) == 0)
        sub_082FB9D0(a->unk60);
    if (sub_082EF204(a) == 1 && sub_082EF2AC(a) == 1)
        sub_082EF2C0(a, 2);
}
