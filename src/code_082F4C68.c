#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "gax.h"
#include "regionb.h"
void sub_082F4C68(struct Spawner *sp)
{
    struct Shot *s;
    u8 r = sub_082F4B44(&s);
    if (r == 1) {
        s->owner = sp;
        s->hasSprite = r;
        s->unk4 = r;
        s->unkE = sp->actor->unk30;
        s->y = sp->actor->y - 0x2000;
        s->unk10 = sp->actor->unk3C + 1;
        s->callback = (void *)0x082F4D45;
        if (s->unkE == 0) {
            s->unk1C = 0x400;
            s->x = sp->actor->x + 0x800;
            sub_080002E0(&s->sprite, (struct AnimBank *)0x08133300, 1, 0);
        } else {
            s->unk1C = -0x400;
            s->x = sp->actor->x - 0x800;
            sub_080002E0(&s->sprite, (struct AnimBank *)0x08133300, 0, 0);
        }
        if (!(u8)sub_0831683C(35) && sub_08302078(s->x >> 8, s->y >> 8))
            GAX_fx(35);
    }
}
