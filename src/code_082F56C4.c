#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "gax.h"
#include "regionb.h"
#include "main.h"
#include "map.h"

void sub_082F56C4(void *owner)
{
    struct Shot *s;
    if (sub_082F4B44(&s) == 1) {
        s->owner = owner;
        s->hasSprite = 0;
        s->callback = (void *)0x082F56F9;
    }
}

extern const u16 gUnk_083D65E0[], gUnk_083D6600[], gUnk_083D6630[];
void sub_082F56F8(struct Shot *s)
{
    if (sub_08000D04(((struct Spawner *)s->owner)->actor, &gPlayer_0300250C, 0)) {
        struct Actor *a = ((struct Spawner *)s->owner)->actor;
        if (a->unk30 == 1) {
            if (gPlayer_0300250C.x < a->x)
                sub_08306DD4(&gPlayer_0300250C, 4, gUnk_083D6600[gUnk_02007566], 2, 7, 0, 1);
        } else if (gPlayer_0300250C.x > a->x) {
            sub_08306DD4(&gPlayer_0300250C, 4, gUnk_083D6600[gUnk_02007566], 2, 7, 0, 1);
        }
    }
    sub_082F4B78(s);
}

void sub_082F57A4(struct Spawner *sp)
{
    struct Shot *s;
    if (sub_082F4B44(&s) == 1) {
        s->owner = sp;
        s->hasSprite = 0;
        s->unk4 = 0;
        s->unkE = sp->actor->unk30;
        s->callback = (void *)0x082F58E5;
        switch (sp->actor->unk7) {
        case 11:
            if (s->unkE == 0) {
                s->unk1C = 0x800;
                s->x = sp->actor->x + 0x1000;
            } else {
                s->unk1C = -0x800;
                s->x = sp->actor->x - 0x1000;
            }
            s->y = sp->actor->y - 0x800;
            s->unk20 = 0x800;
            break;
        case 12:
            if (s->unkE == 0) {
                s->unk1C = 0x800;
                s->x = sp->actor->x + 0x1000;
            } else {
                s->unk1C = -0x800;
                s->x = sp->actor->x - 0x1000;
            }
            s->y = sp->actor->y - 0x600;
            s->unk20 = 0;
            break;
        case 10:
        default:
            if (s->unkE == 0) {
                s->unk1C = 0x800;
                s->x = sp->actor->x + 0x1000;
            } else {
                s->unk1C = -0x800;
                s->x = sp->actor->x - 0x1000;
            }
            s->y = sp->actor->y - 0x1800;
            s->unk20 = 0;
            break;
        }
    }
    if (!(u8)sub_0831683C(22))
        GAX_fx(22);
}

void sub_082F58E4(struct Shot *s)
{
    if (sub_08000990(s->x, s->y, s->unk1C, -8, -8, 8, 8)) {
        sub_082F4B78(s);
    } else {
        s->x += s->unk1C;
        if (sub_08000A1C(s->x, s->y, 0)) {
            sub_082F4B78(s);
        } else {
            s->y += s->unk20;
            if (!sub_08302078(s->x >> 8, s->y >> 8))
                sub_082F4B78(s);
            if (sub_08000C00(s->x >> 8, s->y >> 8, &gPlayer_0300250C)) {
                sub_08306DD4(&gPlayer_0300250C, 1,
                             (((struct Spawner *)s->owner)->actor->unkE4 + 1) * gUnk_083D6608[gUnk_02007566], 2, 1, 0, 0);
                if (s->unkE == 0)
                    sub_080002E0(&s->sprite, (struct AnimBank *)0x080F34C0, 2, 0);
                else
                    sub_080002E0(&s->sprite, (struct AnimBank *)0x080F34C0, 3, 0);
                s->x = gPlayer_0300250C.x + (gPlayer_0300250C.unk50 << 8);
                s->hasSprite = 1;
                s->unk4 = 1;
                sub_080006AC(&s->sprite);
                s->callback = (void *)0x082F5A01;
            }
        }
    }
}
