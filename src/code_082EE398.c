#include "global.h"
#include "actor.h"
#include "gax.h"
#include "main.h"
#include "scene.h"
#include "sprite.h"
#include "link.h"
#include "regionb.h"
void sub_082EE398(struct Actor *a)
{
    if (a->unk8 != 0) {
        a->unk8 = a->unk7;
        sub_080006AC(&a->sprite);
    }
    if (a->unk30 == 0)
        sub_08000680(&a->sprite, 15);
    else
        sub_08000680(&a->sprite, 14);
    if (!sub_080006C4(&a->sprite))
        sub_082EDE68(a, 1);
    if (sub_082EDD64(a) == 1 && sub_082EDE34(a) == 1)
        sub_082EDE68(a, 8);
}
