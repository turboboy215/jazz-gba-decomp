#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "map.h"
#include "regionb.h"
#include "system.h"
#include "text.h"
#include "link.h"
#include "obj.h"
#include "resbank.h"
#include "gax.h"
#include "main.h"
#include "pickup.h"
#include "trigger.h"

void sub_0830983C(struct Actor *a)
{
    char *pcVar2;
    a->unk5 = 22;
    a->unk3C = 46;
    a->unk2 = 1;
    a->unk3 = 1;
    pcVar2 = (char *)(&a->unkE2);
    if (*pcVar2 == 0)
        sub_080002E0(&a->sprite, (void *)0x081F71C0, 0, 0);
    if (*pcVar2 == 1)
        sub_080002E0(&a->sprite, (void *)0x081F71C0, 2, 0);
    if (*pcVar2 == 2)
        sub_080002E0(&a->sprite, (void *)0x081F71C0, 4, 0);
    if (*pcVar2 == 3)
        sub_080002E0(&a->sprite, (void *)0x081F71C0, 6, 0);
    if (*pcVar2 == 4)
        sub_080002E0(&a->sprite, (void *)0x081F71C0, 8, 0);
    if (sub_08000A1C(a->x, a->y, 1))
        sub_08000A70(&a->x, &a->y, 1);
    a->unkD4 = sub_08309E78;
    a->unkC8 = sub_083098F8;
}
