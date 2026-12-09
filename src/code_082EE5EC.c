#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "regionb.h"
#include "gax.h"
#include "main.h"
#include "scene.h"
#include "link.h"
#include "map.h"
#include "system.h"
#include "text.h"
#include "obj.h"
#include "resbank.h"
#include "pickup.h"
#include "trigger.h"
void sub_082EE5EC(struct Actor *a)
{
    if (a->unk8 != 6) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
        sub_082F8A24(a, 9);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 13);
    else
        sub_08000680(&a->sprite, 12);
    if (sub_08000794(&a->sprite) == 3 && sub_08000798(&a->sprite) == 0)
        sub_082FB9D0(a->unk60);
    if (!sub_080006C4(&a->sprite))
        sub_082EDE68(a, 1);
    if (sub_082EDD64(a) == 1 && sub_082EDE34(a) == 1)
        sub_082EDE68(a, 8);
}

void sub_082EE684(struct Actor *a)
{
    if (a->unk8 != 7) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 3);
    else
        sub_08000680(&a->sprite, 2);
    if (!sub_080006C4(&a->sprite))
        sub_082EDE68(a, 2);
    if (sub_082EDD64(a) == 1 && sub_082EDE34(a) == 1)
        sub_082EDE68(a, 8);
}

void sub_082EE6F8(struct Actor *a)
{
    if (a->unk8 != 8) {
        a->unk8 = 8;
        sub_080006AC(&a->sprite);
        a->unk2F = 0;
        a->unk2E = 0;
        sub_0800075C(&a->sprite, 65535);
        sub_083189D0(13);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 1);
    else
        sub_08000680(&a->sprite, 0);
    if (!sub_080006C4(&a->sprite)) {
        sub_082EA2C0(a);
        sub_0831638C(sub_08300990);
    }
}
