#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "sprite.h"
#include "gax.h"
#include "map.h"
#include "main.h"
void sub_082F7738(struct Shot *s)
{
    if (!sub_080006C4(&s->sprite))
        sub_082F4B78(s);
}

void sub_082F7754(struct Spawner *sp)
{
    struct Shot *s;
    u8 r = sub_082F4B44(&s);
    if (r == 1) {
        s->owner = sp;
        s->hasSprite = r;
        s->unk4 = r;
        s->unkE = sp->actor->unk30;
        s->unk10 = 40;
        s->callback = (void *)0x082F7811;
        s->unk1 = sp->unk2;
        s->y = sp->actor->y - 0x2A00;
        if (s->unkE == 0) {
            s->unk1C = 0x200;
            s->x = sp->actor->x + 0x2800;
            sub_080002E0(&s->sprite, (struct AnimBank *)0x080FA3D0, 1, 0);
        } else {
            s->unk1C = -0x200;
            s->x = sp->actor->x - 0x2800;
            sub_080002E0(&s->sprite, (struct AnimBank *)0x080FA3D0, 0, 0);
        }
        s->unk20 = 0;
    }
}

void sub_082F7810(struct Shot *s)
{
    if (!sub_080006C4(&s->sprite)) {
        sub_082F4B78(s);
        return;
    }
    s->x += s->unk1C;
    s->y += s->unk20;
    s->unk20 -= 2;
    if (sub_08000794(&s->sprite) == 11 && sub_08000798(&s->sprite) == 0) {
        s->unk1C = 0;
    } else if (s->unkE == 0) {
        if (s->unk1C > 0)
            s->unk1C -= 4;
    } else {
        if (s->unk1C < 0)
            s->unk1C += 4;
    }
    if ((u32)sub_08000794(&s->sprite) <= 10 && gPlayer_0300250C.active
        && sub_0800104C(s, &gPlayer_0300250C) && gPlayer_0300250C.unk57 <= 2) {
        s->unk10 = 40;
        s->unk94 = &gPlayer_0300250C;
        gPlayer_0300250C.unk57++;
        s->callback = (void *)0x082F78D9;
        s->timer = s->unk94->x >> 8;
        s->unk8 = s->unk94->y >> 8;
        sub_080006AC(&s->sprite);
    }
}
