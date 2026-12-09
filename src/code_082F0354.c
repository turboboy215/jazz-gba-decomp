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
void sub_082F0354(struct Actor *a)
{
    if (a->unk8 != 3) {
        a->unk8 = 3;
        sub_080006AC(&a->sprite);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 3);
    else
        sub_08000680(&a->sprite, 2);
    if (!sub_080006C4(&a->sprite)) {
        if (sub_082EFD94(a) == 1)
            sub_082EFE08(a, 4);
        else if (a->unkE2 == 1)
            sub_082EFE08(a, 8);
        else
            sub_082EFE08(a, 2);
    }
}

void sub_082F03D4(struct Actor *a)
{
    if (a->unk8 != 4) {
        a->unk8 = 4;
        sub_080006AC(&a->sprite);
        sub_0800075C(&a->sprite, 65535);
        a->unk2E = 0;
        a->unk2F = 0;
        a->flagId = 255;
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 1);
    else
        sub_08000680(&a->sprite, 0);
    if (!sub_080006C4(&a->sprite))
        sub_082EA2C0(a);
}

void sub_082F0448(struct Actor *a)
{
    if (a->unk8 != 5) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        a->unk2E = 0;
        a->unk2F = 0;
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 7);
    else
        sub_08000680(&a->sprite, 6);
    sub_08000704(&a->sprite);
    if (a->unkD8 - 9U > 1) {
        a->unk2E = 1;
        a->unk2F = 1;
        sub_082EFE08(a, 6);
    }
}

void sub_082F04BC(struct Actor *a)
{
    char cVar1;
    if (a->unk8 != 6) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 13);
    else
        sub_08000680(&a->sprite, 12);
    cVar1 = sub_080006C4(&a->sprite);
    if ((cVar1 == 0) && (1 < a->unkD8 - 0xbU))
        sub_082EFE08(a, 7);
}

void sub_082F051C(struct Actor *a)
{
    if (a->unk8 != 7) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        a->unk2E = 0;
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 9);
    else
        sub_08000680(&a->sprite, 8);
    sub_08000704(&a->sprite);
    if (a->unkD8 - 7U > 1) {
        a->unk2E = 1;
        a->unk2F = 1;
        if (a->unkE2 == 1)
            sub_082EFE08(a, 8);
        else
            sub_082EFE08(a, 2);
    }
}
