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
#include "scene.h"
void sub_082EA128(struct Actor *a)
{
    if (a->unk8 != 13) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 25);
    else
        sub_08000680(&a->sprite, 24);
    sub_08000704(&a->sprite);
    if (a->unkD8 != 7 && a->unkD8 != 8)
        sub_082E9620(a, 1);
    if (sub_082E952C(a) == 1 && sub_082E960C(a) == 1)
        sub_082E9620(a, 15);
}

void sub_082EA1A0(struct Actor *a)
{
    if (a->unk8 != 15) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        a->unk2F = 0;
        a->unk2E = 0;
        sub_0800075C(&a->sprite, 65535);
        sub_083081B0(a->x, a->y, 0);
        sub_083081B0(a->x + 1280, a->y + 2560, 15);
        sub_083081B0(a->x + 0xFFFFFB00, a->y + 0xFFFFE700,
        30);
        sub_083081B0(a->x + 2304, a->y + 3840, 45);
        sub_083081B0(a->x + 2304, a->y + 0xFFFFF100, 60);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 1);
    else
        sub_08000680(&a->sprite, 0);
    if (!sub_080006C4(&a->sprite)) {
        sub_082EA2C0(a);
        sub_0831638C(sub_082FC650);
    }
}
