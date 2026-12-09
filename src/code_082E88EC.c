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
#include "scene.h"

void sub_082E88EC(struct Actor *a)
{
    if (a->unk8 != 4) {
        a->unk8 = 4;
        sub_080006AC(&a->sprite);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 3);
    else
        sub_08000680(&a->sprite, 2);
    sub_082E84D8(a);
    if (!sub_080006C4(&a->sprite)) {
        if (sub_082E85B0(a) == 1)
            sub_082E85E4(a, 5);
        else
            sub_082E85E4(a, 1);
    }
}

void sub_082E8960(struct Actor *a)
{
    if (a->unk8 != 2) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        a->unk1A = 0;
        a->unkA = 1;
        sub_082FB9D0(a->unk60);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 7);
    else
        sub_08000680(&a->sprite, 6);
    if (!sub_080006C4(&a->sprite))
        sub_082E85E4(a, 1);
}

void sub_082E89C4(struct Actor *a)
{
    if (a->unk8 != 3) {
        a->unk8 = 3;
        sub_080006AC(&a->sprite);
        a->unk1A = 0;
        a->unkA = 2;
        sub_082FB9D0(a->unk60);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 9);
    else
        sub_08000680(&a->sprite, 8);
    if (!sub_080006C4(&a->sprite))
        sub_082E85E4(a, 1);
}

void sub_082E8A28(struct Actor *a)
{
    if (a->unk8 != 5) {
        a->unk8 = 5;
        sub_080006AC(&a->sprite);
        sub_0800075C(&a->sprite, 65535);
        a->unk2E = 0;
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 1);
    else
        sub_08000680(&a->sprite, 0);
    if (!sub_080006C4(&a->sprite)) {
        sub_082EA2C0(a);
        sub_0831638C(sub_082FF964);
    }
}
