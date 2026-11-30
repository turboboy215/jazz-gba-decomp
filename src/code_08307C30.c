#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "regionb.h"
struct Unk03005940 { u8 unk0[4]; u16 *unk4; };
extern struct Unk03005940 *gUnk_03005940[];
extern void (*const gUnk_083DB0F8[])(struct Actor *a);
void sub_08307C30(struct Actor *a)
{
    u16 zero = 0;
    a->unk5 = 2;
    a->unk3C = 42;
    a->unk2 = 1;
    a->unk3 = 1;
    a->unk2E = 1;
    sub_080002E0(&a->sprite, (struct AnimBank *)0x080BA390, 7, 0);
    a->unkDC = (void *)0x08307ADD;
    a->unkD4 = (void *)0x08309E79;
    a->unkC8 = gUnk_083DB0F8[a->unkE2];
    switch (a->unkE2) {
    case 1:
        a->unk40 = a->unkE3 << 2;
        a->unk44 = (s8)a->unkE4 << 2;
        a->unk1A = a->unkE5 << 6;
        break;
    case 2:
        a->unk1A = zero;
        a->unk1C = *gUnk_03005940[a->unkE4]->unk4;
        break;
    case 3:
        a->unk1A = zero;
        a->unk1C = zero;
    case 4:
        a->unkA = a->x >> 8;
        a->unkC = a->y >> 8;
        break;
    }
}
