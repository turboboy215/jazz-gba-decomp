#include "global.h"
#include "regionb.h"
#include "actor.h"
#include "map.h"
#include "main.h"
void sub_082EA4A4(void)
{
    gRngSeed_030058BC = *(vu16 *)0x04000006 | (*(vu16 *)0x04000006 << 8) | (*(vu16 *)0x04000006 << 16) | (*(vu16 *)0x04000006 << 24);
}

s32 sub_082EA4D4(void)
{
    gRngSeed_030058BC = gRngSeed_030058BC * 0x19660D + 0x3C6EF35F;
    return gRngSeed_030058BC;
}

u8 sub_082EA50C(struct Actor *a, int behind)
{
    int x;
    struct Actor *p;
    s32 t;
    if (behind == 0) {
        if ((a->unk30 == 1 && (t = gPlayer_0300250C.x, p = &gPlayer_0300250C, t < a->x)) || (a->unk30 == 0 && (t = gPlayer_0300250C.x, p = &gPlayer_0300250C, t > a->x))) {
            if (p->y > a->y - 0x6C00 && p->y < a->y + 0x6C00) {
                if (a->unk30 == 0) {
                    x = a->x >> 8;
                    if (x < p->x >> 8) {
                        do {
                            if (sub_08000990(x << 8, a->y, 0x800, -1, -1, 1, 1))
                                return 0;
                            x += 8;
                        } while (x < gPlayer_0300250C.x >> 8);
                    }
                } else {
                    x = a->x >> 8;
                    if (x > p->x >> 8) {
                        do {
                            if (sub_08000990(x << 8, a->y, -0x800, -1, -1, 1, 1))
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
            if (p->y > a->y - 0x6C00 && p->y < a->y + 0x6C00) {
                if (a->unk30 == 1) {
                    x = a->x >> 8;
                    if (x < p->x >> 8) {
                        do {
                            if (sub_08000990(x << 8, a->y, 0x800, -1, -1, 1, 1))
                                return 0;
                            x += 8;
                        } while (x < gPlayer_0300250C.x >> 8);
                    }
                } else {
                    x = a->x >> 8;
                    if (x > p->x >> 8) {
                        do {
                            if (sub_08000990(x << 8, a->y, -0x800, -1, -1, 1, 1))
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
