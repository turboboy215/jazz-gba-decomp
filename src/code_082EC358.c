#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "regionb.h"
void sub_082EC358(struct Actor *a)
{
    switch (a->unkD8) {
    case 1:
        if (a->unk7 != 2)
            sub_082EC254(a, 2);
        a->unk30 = 1;
        break;
    case 2:
        if (a->unk7 != 2)
            sub_082EC254(a, 2);
        a->unk30 = 0;
        break;
    case 33:
        if (a->unk7 != 15)
            sub_082EC254(a, 15);
        a->unk30 = 1;
        break;
    case 34:
        if (a->unk7 != 15)
            sub_082EC254(a, 15);
        a->unk30 = 0;
        break;
    }
}
