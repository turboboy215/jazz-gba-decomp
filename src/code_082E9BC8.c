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
void sub_082E9BC8(struct Actor *a)
{
    if (a->unk8 != 3) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        sub_082F8A24(a, 25);
        sub_082FB9D0(a->unk60);
        a->unk1E = 0;
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 19);
    else
        sub_08000680(&a->sprite, 18);
    if (!sub_080006C4(&a->sprite)) {
        if (++a->unk1E > 4) {
            sub_082E9620(a, 1);
        } else {
            sub_082F8A24(a, 25);
            sub_082FB9D0(a->unk60);
            sub_080006AC(&a->sprite);
        }
    }
    if (sub_082E952C(a) == 1 && sub_082E960C(a) == 1)
        sub_082E9620(a, 15);
}

void sub_082E9C70(struct Actor *a)
{
    if (a->unk8 != 4) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        sub_082F8A24(a, 25);
        sub_082FB9D0(a->unk60);
        a->unk1E = 0;
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 21);
    else
        sub_08000680(&a->sprite, 20);
    if (!sub_080006C4(&a->sprite)) {
        if (++a->unk1E > 4) {
            sub_082E9620(a, 1);
        } else {
            sub_082F8A24(a, 25);
            sub_082FB9D0(a->unk60);
            sub_080006AC(&a->sprite);
        }
    }
    if (sub_082E952C(a) == 1 && sub_082E960C(a) == 1)
        sub_082E9620(a, 15);
}

void sub_082E9D18(struct Actor *a)
{
    if (a->unk8 != 5) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        a->unk1E = 0;
    }
    if (!(u8)sub_0831683C(54))
        sub_083189D0(54);
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 13);
    else
        sub_08000680(&a->sprite, 12);
    if (!sub_080006C4(&a->sprite)) {
        if (++a->unk1E > 4)
            sub_082E9620(a, 1);
        else
            sub_080006AC(&a->sprite);
    }
    if (sub_082E952C(a) == 1 && sub_082E960C(a) == 1)
        sub_082E9620(a, 15);
}
