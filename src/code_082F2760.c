#include "global.h"
#include "system.h"
#include "sprite.h"
#include "text.h"
#include "link.h"
#include "obj.h"
#include "resbank.h"
#include "gax.h"
#include "main.h"
#include "map.h"
#include "regionb.h"
#include "pickup.h"
#include "actor.h"
#include "trigger.h"
#include "scene.h"
void sub_082F2760(u32 i, u32 k)
{
    struct Actor *p = &gPlayers_0300250C[i];
    if (k == 2) {
        gUnk_03000D14[i] = 16;
        gUnk_03000D1C[i] = 16;
    }
    if (k == 1) {
        gUnk_03000D14[i] = 32;
        gUnk_03000D1C[i] = 32;
    }
    if (k == 8) {
        p->unk30 = 0;
        gUnk_03000D14[i] = 0;
        gUnk_03000D1C[i] = 0;
    }
    if (k == 7) {
        p->unk30 = 1;
        gUnk_03000D14[i] = 0;
        gUnk_03000D1C[i] = 0;
    }
    sub_082F234C(i);
}

void sub_082F27E8(u32 i)
{
    struct Actor *p = &gPlayers_0300250C[i];
    if (p->unk3 && sub_083020A8(&p->sprite, p->x >> 8, p->y >> 8)) {
        sub_08000604(&p->sprite);
        sub_08000684(&p->sprite, (p->x >> 8) - gUnk_030038CC.unk08, (p->y >> 8) - gUnk_030038CC.unk0C, p->unk3C);
    } else {
        sub_0800060C(&p->sprite);
    }
    sub_08000408(&p->sprite);
    sub_082FB850(i);
}
