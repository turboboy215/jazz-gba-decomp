#include "global.h"
#include "regionb.h"
#include "actor.h"
#include "map.h"
#include "main.h"
#include "sprite.h"
#include "gax.h"
void sub_082EBF98(void)
{
    gRngSeed_030058CC = *(vu16 *)0x04000006 | (*(vu16 *)0x04000006 << 8) | (*(vu16 *)0x04000006 << 16) | (*(vu16 *)0x04000006 << 24);
}

s32 sub_082EBFC8(void)
{
    gRngSeed_030058CC = gRngSeed_030058CC * 0x19660D + 0x3C6EF35F;
    return gRngSeed_030058CC;
}

u8 sub_082EC000(struct Actor *a, int behind)
{
    int x;
    struct Actor *p;
    s32 t;
    if (behind == 0) {
        if ((a->unk30 == 1 && (t = gPlayer_0300250C.x, p = &gPlayer_0300250C, t < a->x)) || (a->unk30 == 0 && (t = gPlayer_0300250C.x, p = &gPlayer_0300250C, t > a->x))) {
            if (p->y > a->y - 0x4400 && p->y < a->y + 0x4400) {
                if (a->unk30 == 0) {
                    x = a->x >> 8;
                    if (x < p->x >> 8) {
                        do {
                            if (sub_08000990(x << 8, a->y, 8, -8, -8, 8, 8))
                                return 0;
                            x += 8;
                        } while (x < gPlayer_0300250C.x >> 8);
                    }
                } else {
                    x = a->x >> 8;
                    if (x > p->x >> 8) {
                        do {
                            if (sub_08000990(x << 8, a->y, -8, -8, -8, 8, 8))
                                return 0;
                            x -= 8;
                        } while (x > gPlayer_0300250C.x >> 8);
                    }
                }
                return 1;
            }
        }
    } else {
        if ((a->unk30 == 1 && (t = gPlayer_0300250C.x, p = &gPlayer_0300250C, t > a->x)) || (a->unk30 == 0 && (t = gPlayer_0300250C.x, p = &gPlayer_0300250C, t < a->x))) {
            if (p->y > a->y - 0x4400 && p->y < a->y + 0x4400) {
                if (a->unk30 == 1) {
                    x = a->x >> 8;
                    if (x < p->x >> 8) {
                        do {
                            if (sub_08000990(x << 8, a->y, 8, -8, -8, 8, 8))
                                return 0;
                            x += 8;
                        } while (x < gPlayer_0300250C.x >> 8);
                    }
                } else {
                    x = a->x >> 8;
                    if (x > p->x >> 8) {
                        do {
                            if (sub_08000990(x << 8, a->y, -8, -8, -8, 8, 8))
                                return 0;
                            x -= 8;
                        } while (x > gPlayer_0300250C.x >> 8);
                    }
                }
                return 1;
            }
        }
    }
    return 0;
}

int sub_082EC1A0(struct Actor *a)
{
    if (a->unk56 > 0) {
        if ((a->unk56 & 7) > 5)
            sub_0800075C(&a->sprite, 14);
        else
            sub_0800075C(&a->sprite, 0xFFFF);
        a->unk56--;
    } else {
        sub_0800075C(&a->sprite, 0xFFFF);
    }
    if (a->unkE6 == 1 && a->unkE8 != 2) {
        {
            u16 *ec = &a->unkEC;
            u16 *hp = &a->unk5A;
            if ((s16)(*hp -= *ec) <= 0)
                *hp = 0;
        }
        if (a->unk56 == 0)
            a->unk56 = 7;
        sub_08306E28(a);
        return 1;
    }
    return 0;
}
