#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "sprite.h"
#include "gax.h"
#include "trigger.h"
#include "map.h"
#include "system.h"
#include "text.h"
#include "link.h"
#include "obj.h"
#include "resbank.h"
#include "main.h"
#include "pickup.h"
void sub_082FAE68(struct Spawner *sp)
{
    struct Shot *s;
    u8 r = sub_082F4B44(&s);
    if (r == 1) {
        s->owner = sp;
        s->hasSprite = r;
        s->unk4 = 0;
        s->unkE = sp->actor->unk30;
        s->unk10 = sp->actor->unk3C - 1;
        s->callback = (void *)0x082FB095;
        s->unk1 = sp->unk2;
        s->unkA = 0;
        s->unk8 = 10;
        s->unkC = 280;
        if (((struct Spawner *)s->owner)->actor->unk10 == 0) {
            if (((struct Spawner *)s->owner)->actor->unk7 == 7)
                s->y = ((struct Spawner *)s->owner)->actor->y - 0x1200;
            else
                s->y = ((struct Spawner *)s->owner)->actor->y - 0x2200;
            s->unk20 = 0;
            if (s->unkE == 0) {
                s->x = ((struct Spawner *)s->owner)->actor->x + 0x2800;
                s->unk1C = 0x180;
            } else {
                s->x = ((struct Spawner *)s->owner)->actor->x - 0x2800;
                s->unk1C = -0x180;
            }
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 1) {
            s->y = ((struct Spawner *)s->owner)->actor->y - 0x3400;
            s->unk20 = -0x180;
            if (s->unkE == 0) {
                s->x = ((struct Spawner *)s->owner)->actor->x + 0x1200;
                s->unk1C = 0x180;
            } else {
                s->x = ((struct Spawner *)s->owner)->actor->x - 0x1200;
                s->unk1C = -0x180;
            }
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 3) {
            if (s->unkE == 0)
                s->x = ((struct Spawner *)s->owner)->actor->x - 0x600;
            else
                s->x = ((struct Spawner *)s->owner)->actor->x + 0x600;
            s->y = ((struct Spawner *)s->owner)->actor->y - 0x3800;
            s->unk20 = -0x180;
            s->unk1C = 0;
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 2) {
            s->y = ((struct Spawner *)s->owner)->actor->y - 0x800;
            s->unk20 = 0x180;
            if (s->unkE == 0) {
                s->x = ((struct Spawner *)s->owner)->actor->x + 0x2000;
                s->unk1C = 0x180;
            } else {
                s->x = ((struct Spawner *)s->owner)->actor->x - 0x2000;
                s->unk1C = -0x180;
            }
        } else if (((struct Spawner *)s->owner)->actor->unk10 == 4) {
            s->x = ((struct Spawner *)s->owner)->actor->x;
            s->y = ((struct Spawner *)s->owner)->actor->y + 0x800;
            s->unk20 = 0x180;
            s->unk1C = 0;
        }
        if (s->unkE == 0)
            sub_080002E0(&s->sprite, (struct AnimBank *)0x08106C40, 1, 0);
        else
            sub_080002E0(&s->sprite, (struct AnimBank *)0x08106C40, 0, 0);
    }
    if (!(u8)sub_0831683C(34))
        GAX_fx(34);
}

void sub_082FB094(struct Shot *s)
{
    struct Actor *hit;
    u8 m;
    if (s->unk8 > 0) {
        s->unk8--;
        return;
    }
    if ((s16)s->unkC <= 0 || (s->unkC--, s->unk4 = 1, sub_08000990(s->x, s->y, s->unk1C, -8, -8, 8, 8))
        || (s->x += s->unk1C, sub_08000A1C(s->x, s->y + 0x800, 0))) {
        s->callback = (void *)0x082FB201;
        return;
    }
    s->y += s->unk20;
    if (s->unkE == 0)
        sub_08000680(&s->sprite, 1);
    else
        sub_08000680(&s->sprite, 0);
    sub_08000704(&s->sprite);
    m = sub_08003490();
    if (m) {
        u32 i;
        for (i = 0; i <= 3; i++) {
            if (((struct Spawner *)s->owner)->actor != &gPlayers_0300250C[i] && gPlayers_0300250C[i].active
                && sub_0800104C(s, &gPlayers_0300250C[i])) {
                sub_08306DD4(&gPlayers_0300250C[i], 10, 10, 2, 2, 1, 0);
                gUnk_030058EC[i] = ((struct Spawner *)s->owner)->actor->unk0;
            }
        }
    } else if (sub_08001238(s, &hit) == 1) {
        sub_08306DD4(hit, 10, 5, 2, 2, 0, 0);
        return;
    }
    if (!sub_08003490() && !sub_08302078(s->x >> 8, s->y >> 8))
        sub_082F4B78(s);
}
