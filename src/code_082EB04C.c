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

void sub_082EB04C(struct Actor *a)
{
    struct Sprite *s;
    if (a->unk8 != 5) {
        a->unk8 = 5;
        s = &a->sprite;
        sub_080006AC(s);
        if (a->unk30 == 0)
            sub_08000680(s, 7);
        else
            sub_08000680(s, 6);
    }
    if (++a->unk1E > 4) {
        sub_082F8A24(a, 20);
        sub_082FB9D0(a->unk60);
        a->unk1E = 0;
    }
    if (!sub_080006C4(&a->sprite))
        sub_082EA80C(a, 1);
    if (sub_082EA6B4(a) == 1 && sub_082EA7F8(a) == 1)
        sub_082EA80C(a, 15);
}

void sub_082EB0D8(struct Actor *a)
{
    char cVar1;
    struct Sprite *s;
    if (a->unk8 != 6) {
        a->unk8 = 6;
        s = &a->sprite;
        sub_080006AC(s);
        a->unk20 = 0;
        if (a->unk30 == 0)
            sub_08000680(s, 3);
        else
            sub_08000680(s, 2);
        sub_082F8A24(a, 21);
    }
    if (++a->unk1E > 4) {
        sub_082F8A24(a, 20);
        sub_082FB9D0(a->unk60);
        a->unk1E = 0;
    }
    if (++a->unk1A > 10) {
        sub_082F8A24(a, 21);
        sub_082FB9D0(a->unk60);
        a->unk1A = 0;
    }
    a->unk20 = a->unk20 + 1;
    cVar1 = sub_080006C4(&a->sprite);
    if ((cVar1 == 0) && (150 < a->unk20))
        sub_082EA80C(a, 1);
    if (sub_082EA6B4(a) == 1 && sub_082EA7F8(a) == 1)
        sub_082EA80C(a, 15);
}

void sub_082EB19C(struct Actor *a)
{
    u32 uVar3;
    struct Sprite *s;
    if (a->unk8 != 7) {
        a->unk8 = 7;
        s = &a->sprite;
        sub_080006AC(s);
        a->unk20 = 0;
        if (a->unk30 == 0)
            sub_08000680(s, 5);
        else
            sub_08000680(s, 4);
        sub_082F8A24(a, 22);
    }
    if (++a->unk1E > 4) {
        sub_082F8A24(a, 20);
        sub_082FB9D0(a->unk60);
        a->unk1E = 0;
    }
    uVar3 = sub_08000794(&a->sprite);
    if (uVar3 < 8)
        a->unk1A = a->unk1A + 1;
    else
        a->unk1A = 0;
    if (a->unk1A > 10) {
        sub_082F8A24(a, 22);
        sub_082FB9D0(a->unk60);
        a->unk1A = 0;
    }
    if (!sub_080006C4(&a->sprite))
        sub_082EA80C(a, 1);
    if (sub_082EA6B4(a) == 1 && sub_082EA7F8(a) == 1)
        sub_082EA80C(a, 15);
}
