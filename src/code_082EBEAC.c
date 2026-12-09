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

void sub_082EBEAC(struct Actor *a)
{
    if (a->unk8 != 6) {
        a->unk8 = 6;
        sub_080006AC(&a->sprite);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 9);
    else
        sub_08000680(&a->sprite, 8);
    if (!sub_080006C4(&a->sprite)) {
        if (sub_082EB478(a) == 1)
            sub_082EB4E0(a, 7);
        else
            sub_082EB4E0(a, 1);
    }
}

void sub_082EBF18(struct Actor *a)
{
    if (a->unk8 != 7) {
        sub_0800075C(&a->sprite, 65535);
        a->unk8 = 7;
        sub_080006AC(&a->sprite);
        a->unk2E = 0;
        a->unk2F = 0;
        sub_083189D0(12);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 5);
    else
        sub_08000680(&a->sprite, 4);
    if (!sub_080006C4(&a->sprite)) {
        sub_082EA2C0(a);
        sub_0831638C(sub_082FE3C0);
    }
}
