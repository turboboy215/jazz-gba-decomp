#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "gax.h"
#include "regionb.h"
void sub_082F65C8(struct Spawner *sp)
{
    struct Shot *s;
    u8 r = sub_082F4B44(&s);
    if (r == 1) {
        s->owner = sp;
        s->hasSprite = r;
        s->unk4 = r;
        s->unkE = sp->actor->unk30;
        s->y = sp->actor->y - 0x2800;
        s->unk10 = sp->actor->unk3C + 1;
        s->callback = (void *)0x082F6681;
        if (s->unkE == 0) {
            s->unk1C = 0x400;
            s->x = sp->actor->x + 0x1000;
            sub_080002E0(&s->sprite, (struct AnimBank *)0x081F9F30, 0, 0);
        } else {
            s->unk1C = -0x400;
            s->x = sp->actor->x - 0x1000;
            sub_080002E0(&s->sprite, (struct AnimBank *)0x081F9F30, 7, 0);
        }
    }
}
