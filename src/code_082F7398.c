#include "global.h"
#include "actor.h"
#include "regionb.h"
#include "sprite.h"
#include "gax.h"
void sub_082F7398(struct Shot *s)
{
    if (!sub_080006C4(&s->sprite))
        sub_082F4B78(s);
}

void sub_082F73B4(struct Spawner *sp)
{
    struct Shot *s;
    u8 r = sub_082F4B44(&s);
    if (r == 1) {
        s->owner = sp;
        s->hasSprite = r;
        s->unk4 = r;
        s->unkE = sp->actor->unk30;
        s->y = sp->actor->y - 0x2E00;
        s->unk10 = sp->actor->unk3C + 1;
        s->callback = (void *)0x082F7471;
        if (s->unkE == 0) {
            s->unk1C = 0x300;
            s->x = sp->actor->x + 0x2300;
            sub_080002E0(&s->sprite, (struct AnimBank *)0x081D7F50, 1, 0);
        } else {
            s->unk1C = -0x300;
            s->x = sp->actor->x - 0x2300;
            sub_080002E0(&s->sprite, (struct AnimBank *)0x081D7F50, 0, 0);
        }
        GAX_fx(34);
    }
}
