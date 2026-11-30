#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "regionb.h"
void sub_082EC924(struct Actor *a)
{
    if (a->unk8 != 4) {
        a->unk8 = 4;
        sub_080006AC(&a->sprite);
        if (a->unk30 == 0)
            sub_08000680(&a->sprite, 17);
        else
            sub_08000680(&a->sprite, 16);
    }
    if (sub_08000794(&a->sprite) == 1 && sub_08000798(&a->sprite) == 0 && a->unkA == 1) {
        sub_082F8A24(a, 13);
        sub_082FB9D0(a->unk60);
    }
    if (!sub_080006C4(&a->sprite)) {
        if (a->unkA == 0) {
            a->unkA = 1;
            if (a->unk30 == 0)
                sub_08000680(&a->sprite, 19);
            else
                sub_08000680(&a->sprite, 18);
            sub_080006AC(&a->sprite);
        } else if (a->unkA == 1) {
            a->unkA = 2;
            if (a->unk30 == 0)
                sub_08000680(&a->sprite, 15);
            else
                sub_08000680(&a->sprite, 14);
            sub_080006AC(&a->sprite);
        } else {
            sub_082EC254(a, 1);
        }
    }
    if (sub_082EC1A0(a) == 1 && sub_082EC240(a) == 1)
        sub_082EC254(a, 15);
}

void sub_082ECA0C(struct Actor *a)
{
    if (a->unk8 != 9) {
        a->unk8 = 9;
        sub_080006AC(&a->sprite);
        if (a->unk30 == 0)
            sub_08000680(&a->sprite, 17);
        else
            sub_08000680(&a->sprite, 16);
    }
    if (sub_08000794(&a->sprite) == 1 && sub_08000798(&a->sprite) == 0 && a->unkA == 1) {
        sub_082F8A24(a, 14);
        sub_082FB9D0(a->unk60);
    }
    if (!sub_080006C4(&a->sprite)) {
        if (a->unkA == 0) {
            a->unkA = 1;
            if (a->unk30 == 0)
                sub_08000680(&a->sprite, 19);
            else
                sub_08000680(&a->sprite, 18);
            sub_080006AC(&a->sprite);
        } else if (a->unkA == 1) {
            a->unkA = 2;
            if (a->unk30 == 0)
                sub_08000680(&a->sprite, 15);
            else
                sub_08000680(&a->sprite, 14);
            sub_080006AC(&a->sprite);
        } else {
            sub_082EC254(a, 1);
        }
    }
    if (sub_082EC1A0(a) == 1 && sub_082EC240(a) == 1)
        sub_082EC254(a, 15);
}
