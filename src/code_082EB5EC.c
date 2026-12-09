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

void sub_082EB5EC(struct Actor *a)
{
    switch (a->unkD8) {
    case 8:
        if (a->unk7)
            sub_082EB4E0(a, 0);
        a->unk30 = 0;
        break;
    case 7:
        if (a->unk7)
            sub_082EB4E0(a, 0);
        a->unk30 = 1;
        break;
    }
}
