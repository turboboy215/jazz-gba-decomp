#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "map.h"
#include "pickup.h"
#include "resbank.h"
#include "sprite.h"
#include "main.h"
#include "gax.h"
void sub_082F7580(struct Shot *s)
{
    if (!sub_080006C4(&s->sprite))
        sub_082F4B78(s);
}

void sub_082F759C(void *owner)
{
    struct Shot *s;
    if (sub_082F4B44(&s) == 1) {
        s->owner = owner;
        s->unk4 = 0;
        s->hasSprite = 0;
        s->callback = sub_082F75DC;
        s->timer = 5;
    }
}

void sub_082F75DC(struct Shot *s)
{
    if (s->timer == 0) {
        sub_082F4B78(s);
        return;
    }
    if (sub_08000D04(((struct Spawner *)s->owner)->actor, &gPlayer_0300250C, 1) && gPlayer_0300250C.unk2E == 1) {
        GAX_fx(34);
        if (gPlayer_0300250C.x < ((struct Spawner *)s->owner)->actor->x) {
            sub_08306DD4(&gPlayer_0300250C, 8, gUnk_083D6670[gUnk_02007566], 0, 75, 1, 1);
            s->unkE = 1;
        } else {
            sub_08306DD4(&gPlayer_0300250C, 8, gUnk_083D6670[gUnk_02007566], 1, 75, 1, 1);
            s->unkE = 0;
        }
        s->hasSprite = 1;
        s->unk4 = 1;
        s->unk10 = ((struct Spawner *)s->owner)->actor->unk3C + 1;
        s->y = gPlayer_0300250C.y;
        if (s->unkE == 0) {
            s->unk1C = 0x200;
            s->x = ((struct Spawner *)s->owner)->actor->x + 0x2300;
            sub_080002E0(&s->sprite, (struct AnimBank *)0x081D85F0, 0, 0);
            sub_08000680(&s->sprite, 1);
        } else {
            s->unk1C = -0x200;
            s->x = ((struct Spawner *)s->owner)->actor->x - 0x2300;
            sub_080002E0(&s->sprite, (struct AnimBank *)0x081D85F0, 1, 0);
            sub_08000680(&s->sprite, 0);
        }
        sub_080006AC(&s->sprite);
        s->callback = (void *)0x082F7739;
    }
    s->timer--;
}
