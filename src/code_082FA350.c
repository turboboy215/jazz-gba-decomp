#include "actor.h"
#include "gax.h"
#include "global.h"
#include "link.h"
#include "main.h"
#include "map.h"
#include "multi_sio.h"
#include "oam.h"
#include "obj.h"
#include "resbank.h"
#include "scene.h"
#include "sprite.h"
#include "system.h"
#include "text.h"
#include "regionb.h"
#include "trigger.h"
#include "pickup.h"
void sub_082FA350(struct Shot *s)
{
    s->callback = sub_082FA770;
    sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
    sub_080006AC(&s->sprite);
}

void sub_082FA37C(struct Shot *s)
{
    struct Actor *hit;
    u8 bounced = 0;
    u8 m;
    if ((s->x >> 8) <= gUnk_030038CC.unk20)
        sub_082F4B78(s);
    if ((s->x >> 8) >= gUnk_030038CC.unk18 + 240)
        sub_082F4B78(s);
    if (sub_08000990(s->x, s->y, s->unk1C, -1, -1, 1, 1)) {
        bounced = 1;
        s->unk1C = -s->unk1C;
    }
    if (sub_08000900(s->x, s->y, s->unk20, -1, -1, 1)) {
        bounced = 1;
        if (s->unk1C == 0) {
            if (sub_08000990(s->x, s->y, 0x800, -1, -1, 1, 1))
                s->unk1C = -0x500;
            else if (sub_08000990(s->x, s->y, -0x800, -1, -1, 1, 1))
                s->unk1C = 0x500;
        }
        s->unk20 = s->unk20 < 0 ? -s->unk20 : s->unk20;
    }
    s->x += s->unk1C;
    if (sub_08000A1C(s->x, s->y + 0x800, 0)) {
        u32 d = sub_08000AF8(s->x >> 8, (s->y >> 8) + 8);
        if (d != 0 && d != 4)
            bounced = 1;
        switch (d) {
        case 4:
            s->y -= 0x800;
            break;
        case 1:
            if (s->unk20 == 0)
                s->y -= 0x800;
            else
                s->unk20 = -0x500;
            break;
        case 2:
            if (s->unk1C > 0 && s->unk20 > 0) {
                s->unk1C = -s->unk1C;
                s->unk20 = -s->unk20;
            } else if (s->unk1C == 0 && s->unk20 > 0) {
                s->unk20 = 0;
                s->unk1C = -0x500;
            } else if (s->unk1C > 0 && s->unk20 == 0) {
                s->unk20 = -0x500;
                s->unk1C = 0;
            }
            break;
        case 3:
            if (s->unk1C < 0 && s->unk20 > 0) {
                s->unk1C = -s->unk1C;
                s->unk20 = -s->unk20;
            } else if (s->unk1C == 0 && s->unk20 > 0) {
                s->unk20 = 0;
                s->unk1C = 0x500;
            } else if (s->unk1C < 0 && s->unk20 == 0) {
                s->unk20 = -0x500;
                s->unk1C = 0;
            }
            break;
        }
    }
    s->y += s->unk20;
    if (s->unkE == 0)
        sub_08000680(&s->sprite, 1);
    else
        sub_08000680(&s->sprite, 0);
    sub_08000704(&s->sprite);
    if (bounced) {
        if (sub_08003490()) {
            if (sub_08302078(s->x >> 8, s->y >> 8))
                GAX_fx(36);
        } else {
            GAX_fx(36);
        }
        s->unkE = 1 - s->unkE;
        if (--s->timer <= 0) {
            s->callback = (void *)0x082FA771;
            sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
            sub_080006AC(&s->sprite);
            return;
        }
    }
    m = sub_08003490();
    if (m) {
        u32 i;
        struct Actor *p = gPlayers_0300250C;
        for (i = 0; i <= 3; i++) {
            if (p[i].active && sub_0800104C(s, &p[i])) {
                s->callback = (void *)0x082FA771;
                sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
                sub_080006AC(&s->sprite);
                sub_08306DD4(&p[i], 5, 30, 2, 2, 1, 0);
                gUnk_030058EC[i] = ((struct Spawner *)s->owner)->actor->unk0;
            }
        }
        if (!sub_08000BB4(s->x >> 8, s->y >> 8, ((struct Spawner *)s->owner)->actor->x >> 8,
                          ((struct Spawner *)s->owner)->actor->y >> 8, 500)) {
            s->callback = (void *)0x082FA771;
            sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
            sub_080006AC(&s->sprite);
        }
    } else if (sub_08001238(s, &hit) == 1) {
        s->callback = (void *)0x082FA771;
        sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
        sub_080006AC(&s->sprite);
        sub_08306DD4(hit, 1, 6, 2, 2, 0, 0);
        return;
    } else if (sub_0800104C(s, ((struct Spawner *)s->owner)->actor)) {
        s->callback = (void *)0x082FA771;
        sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
        sub_080006AC(&s->sprite);
        sub_08306DD4(((struct Spawner *)s->owner)->actor, 1, 15, 2, 45, 1, 0);
        return;
    }
    if (!sub_08003490() && !sub_08302078(s->x >> 8, s->y >> 8))
        sub_082F4B78(s);
    if (s->unk8 > 0) {
        s->unk8--;
    } else {
        s->callback = (void *)0x082FA771;
        sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
        sub_080006AC(&s->sprite);
    }
}

void sub_082FA770(struct Shot *s)
{
    struct Actor *hit;
    u8 m;
    if ((s16)s->unkC == 0) {
        s->unkC = 1;
        GAX_fx(33);
    }
    if (sub_08003490()) {
        if (sub_083020A8(&s->sprite, s->x >> 8, s->y >> 8) && (s16)s->unkC == 0) {
            s->unkC = 1;
            GAX_fx(33);
        }
    } else if ((s16)s->unkC == 0) {
        s->unkC = 1;
        GAX_fx(33);
    }
    if (s->unkE == 0)
        sub_08000680(&s->sprite, 1);
    else
        sub_08000680(&s->sprite, 0);
    if ((s->unkA = 1 - s->unkA) != 0) {
        m = sub_08003490();
        if (m) {
            u32 i;
            for (i = 0; i <= 3; i++) {
                if (&gPlayers_0300250C[i] != ((struct Spawner *)s->owner)->actor && gPlayers_0300250C[i].active
                    && sub_0800104C(s, &gPlayers_0300250C[i])) {
                    sub_08306DD4(&gPlayers_0300250C[i], 1, 1, 2, 2, 0, 0);
                    gUnk_030058EC[i] = ((struct Spawner *)s->owner)->actor->unk0;
                }
            }
        } else {
            if (sub_08001238(s, &hit) == 1)
                sub_08306DD4(hit, 1, 3, 2, 0, 0, 0);
            if (sub_0800104C(s, ((struct Spawner *)s->owner)->actor))
                sub_08306DD4(((struct Spawner *)s->owner)->actor, 1, 1, 2, 2, 1, 1);
        }
    }
    if (!sub_080006C4(&s->sprite))
        sub_082F4B78(s);
}
