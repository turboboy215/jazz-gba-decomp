#include "global.h"
#include "actor.h"
#include "regionb.h"
int sub_082EF82C(struct Actor *a)
{
    return *(s16 *)((u8 *)a + 0x5A) == 0;
}

void sub_082EF840(struct Actor *a, u32 state)
{
    a->unk7 = state;
    switch (state) {
    case 1:
        a->unkC8 = (void *)0x082EFA1D;
        break;
    case 0:
        a->unkC8 = (void *)0x082EFB9D;
        break;
    case 15:
        a->unkC8 = (void *)0x082EFC95;
        break;
    }
}
