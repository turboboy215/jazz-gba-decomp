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

void sub_082EB264(struct Actor *a)
{
    if (a->unk8 != 15) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        a->unk2F = 0;
        a->unk2E = 0;
        sub_0800075C(&a->sprite, 65535);
        sub_083081B0(a->x, a->y, 0);
        sub_083081B0(a->x + 2560, a->y + 0xFFFFEC00, 15);
        sub_083081B0(a->x + 0xFFFFF100, a->y + 0xFFFFC900,
        30);
        sub_083081B0(a->x + 5120, a->y + 0xFFFFE700, 45);
        sub_083081B0(a->x + 1280, a->y + 0xFFFFD300, 60);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 1);
    else
        sub_08000680(&a->sprite, 0);
    if (!sub_080006C4(&a->sprite))
        sub_0831638C(sub_082FBD24);
}
