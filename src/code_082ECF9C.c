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

void sub_082ECF9C(struct Actor *a)
{
    if (a->unk8 != 15) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        a->unk2F = 0;
        a->unk2E = 0;
        sub_0800075C(&a->sprite, 0xFFFF);
        sub_083081B0(a->x, a->y, 0);
        sub_083081B0(a->x + 0xA00, a->y + 0xA00, 15);
        sub_083081B0(a->x - 0xF00, a->y - 0x1900, 30);
        sub_083081B0(a->x + 0x1400, a->y + 0xF00, 45);
        sub_083081B0(a->x + 0x500, a->y - 0xF00, 60);
        sub_083081B0(a->x, a->y, 75);
        sub_083081B0(a->x + 0xA00, a->y + 0xA00, 90);
        sub_083081B0(a->x - 0xF00, a->y - 0x1900, 105);
        a->unk1E = 0;
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 1);
    else
        sub_08000680(&a->sprite, 0);
    sub_08000704(&a->sprite);
    a->unk1E++;
    if (!sub_080006C4(&a->sprite) && a->unk1E > 60)
        sub_082EA2C0(a);
}
