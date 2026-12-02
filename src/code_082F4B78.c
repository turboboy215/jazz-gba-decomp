#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "sprite.h"
#include "trigger.h"
#include "main.h"
#include "gax.h"
void sub_082F4B78(struct Shot *s)
{
    if (s->active) {
        s->active = 0;
        if (s->hasSprite)
            sub_080005D4(&s->sprite);
    }
}

void sub_082F4B98(void)
{
    struct Shot *s = gShots_030028FC;
    do {
        sub_082F4B78(s);
        s++;
    } while (s <= &gShots_030028FC[MAX_SHOTS - 1]);
}

void sub_082F4BBC(void)
{
    u32 i;
    for (i = 0; i < MAX_SHOTS; i++) {
        struct Shot *s = &gShots_030028FC[i];
        if (s->active == 1)
            s->callback(s);
    }
}

void sub_082F4BEC(void)
{
    u32 i;
    for (i = 0; i < MAX_SHOTS; i++) {
        struct Shot *s = &gShots_030028FC[i];
        if (s->active && s->hasSprite && s->unk4) {
            if (sub_08302058(s->x >> 8, s->y >> 8)) {
                sub_08000604(&s->sprite);
                sub_08000684(&s->sprite, (s->x >> 8) - gUnk_030038CC.unk08, (s->y >> 8) - gUnk_030038CC.unk0C, s->unk10);
            } else {
                sub_0800060C(&s->sprite);
            }
            sub_08000408(&s->sprite);
        }
    }
}
