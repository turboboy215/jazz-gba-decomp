/*
 * Region B functions that are decompiled but do not yet match byte-for-byte (see region_a.c for the
 * conventions). The ROM is still built from asm/ for these; `make nonmatching` compiles this file.
 */
#include "global.h"
#include "system.h"
#include "sprite.h"
#include "text.h"
#include "link.h"
#include "obj.h"
#include "resbank.h"
#include "gax.h"
#include "main.h"
#include "regionb.h"
#include "pickup.h"
#include "actor.h"

/* ---- Save_Init 08315158 ---- 4 diff ops: the first loop's `buf + i` giv is "not worth while, 0 vs 7"
 * (OPT=-dL), so it stays indexed; the ROM strength-reduced it to a pointer whose init comes after the
 * hoisted 0x1FF and 0 (a reduced giv's place). A plain `*d++` puts the init before them (6 ops). */
void sub_08315158(void)
{
    u32 i, j, k;
    u8 *dd;
    const char *src;
    char c;

    sub_083151F0();
    if (sub_08315128() == 0) {
        for (i = 0; i <= 0x1FF; i++)
            gSaveBuf_030044DC[i] = 0;
        for (j = 0, dd = gSaveBuf_030044DC, src = gSaveMagic_083DF9BC; j <= 7; j++) {
            c = *src++;
            *dd++ = c;
        }
        for (k = 0; k <= 3; k++)
            sub_0831502C(k);
        sub_083151B4();
    }
}

/* ---- MainMenu 0830AAA8 ---- 23 diff ops: the down-key test reloads the keys into r4 (ROM r1) and the
 * item callback is addressed from the menu base plus cursor*40 + 68 (ROM: from the item pointer + 68,
 * the same r2 the key mask test used). */
void sub_0830AAA8(void)
{
    u8 i;

    for (;;) {
        if (sub_08003490()) {
            gLinkSend_03003C04.data[0] = 120;
            sub_08002F64(&gLinkSend_03003C04, gLinkRecv_03003BC4);
        }
        sub_0831A54C();
        sub_08002094(&gUnk_03000D10, &gUnk_03000D12);
        sub_08309F28();
        if (gUnk_03000D12 & 0x40) {
            GAX_fx(5);
            if (strcmp(gCurMenu_0200756C->title, gStr_083DB38C) == 0) {
                sub_0800060C(&gSprites_02007774[gCurMenu_0200756C->cursor]);
                sub_08000408(&gSprites_02007774[gCurMenu_0200756C->cursor]);
            }
            if (gCurMenu_0200756C->cursor == 0)
                gCurMenu_0200756C->cursor = gCurMenu_0200756C->count - 1;
            else
                gCurMenu_0200756C->cursor = gCurMenu_0200756C->cursor - 1;
            if (strcmp(gCurMenu_0200756C->title, gStr_083DB38C) == 0) {
                sub_08000604(&gSprites_02007774[gCurMenu_0200756C->cursor]);
                sub_08000408(&gSprites_02007774[gCurMenu_0200756C->cursor]);
            }
        }
        if (gUnk_03000D12 & 0x80) {
            GAX_fx(5);
            if (strcmp(gCurMenu_0200756C->title, gStr_083DB38C) == 0) {
                sub_0800060C(&gSprites_02007774[gCurMenu_0200756C->cursor]);
                sub_08000408(&gSprites_02007774[gCurMenu_0200756C->cursor]);
            }
            if (gCurMenu_0200756C->cursor < gCurMenu_0200756C->count - 1)
                gCurMenu_0200756C->cursor = gCurMenu_0200756C->cursor + 1;
            else
                gCurMenu_0200756C->cursor = 0;
            if (strcmp(gCurMenu_0200756C->title, gStr_083DB38C) == 0) {
                sub_08000604(&gSprites_02007774[gCurMenu_0200756C->cursor]);
                sub_08000408(&gSprites_02007774[gCurMenu_0200756C->cursor]);
            }
        }
        sub_08000684(&gCursorSprite_02007580, 11,
                     gCurMenu_0200756C->items[gCurMenu_0200756C->cursor].y * 8 + 8, 128);
        sub_08000408(&gCursorSprite_02007580);
        sub_080043B4();
        if ((gUnk_03000D12 & 2) && gCurMenu_0200756C->title != gPrevMenu_02007570->title) {
            if (strcmp(gPrevMenu_02007570->title, gStr_083DB350) == 0)
                sub_0830BFAC();
            if (strcmp(gPrevMenu_02007570->title, gStr_083DB3A0) == 0)
                sub_0830B634();
            if (strcmp(gPrevMenu_02007570->title, gStr_083DB3AC) == 0)
                sub_0830B704();
            if (strcmp(gPrevMenu_02007570->title, gStr_083DB3BC) == 0)
                sub_0830B9A4();
            if (strcmp(gPrevMenu_02007570->title, gStr_083DB3D0) == 0)
                sub_0830BB74();
            if (strcmp(gPrevMenu_02007570->title, gStr_083DB3DC) == 0)
                sub_0830BB74();
            if (strcmp(gPrevMenu_02007570->title, gStr_083DB3EC) == 0)
                sub_0830B94C();
            if (strcmp(gPrevMenu_02007570->title, gStr_083DB3F8) == 0)
                sub_0830B9FC();
            if (strcmp(gPrevMenu_02007570->title, gStr_083DB410) == 0)
                sub_0830BA54();
        }
        if (gUnk_03000D12 & gCurMenu_0200756C->items[gCurMenu_0200756C->cursor].keys)
            gCurMenu_0200756C->items[gCurMenu_0200756C->cursor].func();
        sub_08004914(1, 1, gCurMenu_0200756C->title);
        if (strcmp(gCurMenu_0200756C->title, gStr_083DB3A0) == 0)
            sub_08004914(6, 5, gStr_083DB428);
        if (strcmp(gCurMenu_0200756C->title, gStr_083DB440) == 0)
            sub_08004914(4, 5, gStr_083DB44C);
        if (strcmp(gPrevMenu_02007570->title, gCurMenu_0200756C->title) != 0) {
            sub_08004914(14, 19, gStr_083DB464);
            if (strcmp(gPrevMenu_02007570->title, gStr_083DB478) != 0)
                sub_08004914(12, 19, gStr_083DB384);
        }
        if (gCurMenu_0200756C->changeable)
            sub_08004914(0, 19, gStr_083DB488);
        strcmp(gCurMenu_0200756C->title, gStr_083DB38C);
        for (i = 0; i < gCurMenu_0200756C->count; i++)
            sub_08004914(gCurMenu_0200756C->items[i].x + 1, gCurMenu_0200756C->items[i].y,
                         gCurMenu_0200756C->items[i].label);
    }
}

/* ---- Math_Friction 083170E8 ---- END=0831711C (MultiSioRecvBufChange, ARM, follows). 2 diff ops:
 * the ROM copies s (r6) back into r0 for the second call; we reuse r0. */
s32 sub_083170E8(s32 v, s32 step)
{
    s32 s = sub_08317090(v);
    if (v != 0 && step > 0) {
        v = sub_083170A0(s, v, -step);
        if (s != sub_08317090(v))
            v = 0;
    }
    return v;
}

/* ---- Shot_Alloc 082F4B44 ---- 2 diff ops: the ROM materializes the constant 1 (r4) before the
 * pool pointer, as if the pointer were a reduced giv of an index loop; an index loop is 18 ops. */
u8 sub_082F4B44(struct Shot **out)
{
    struct Shot *s = gShots_030028FC;
    u8 r;
    do {
        if (s->active == 0) {
            s->active = 1;
            *out = s;
            r = 1;
            goto done;
        }
        s++;
    } while (s <= &gShots_030028FC[MAX_SHOTS - 1]);
    r = 0;
done:
    return r;
}

/* ---- sub_082F9444 082F9444 ---- 63 diff ops (shot callback of spawner 082F9214: moves twice per frame,
 * hits other players in link play). Open: the player loop. The ROM keeps &gPlayer in r7 for the whole loop,
 * reduces `&p[i]` (r4), `&p[i].unk50` (sl) and `i * 248` (r9) as three givs and reads `p[i].x` as
 * `(r7 + 52) + r9`; this source combines x into r4's giv (and with `(&gPlayer_0300250C)[i]` instead of `p`
 * the base is reloaded each use, 103 ops). The pass counter `n` is in a stack slot in the ROM (r9 here).
 * Also: FindHit2 path loads `hit` into r0 before the other call args. */
void sub_082F9444(struct Shot *s)
{
    struct Actor *hit;
    u32 n = 0;
    do {
        if (sub_08000990(s->x, s->y, s->unk1C, -1, -1, 1, 1)
            || sub_08000900(s->x, s->y, s->unk20, -1, -1, 1)
            || sub_08000A1C(s->x, s->y, 0)) {
            s->callback = (void *)0x082F9675;
            return;
        }
        s->x += s->unk1C;
        s->y += s->unk20;
        if (sub_08003490()) {
            u32 i;
            struct Actor *p = &gPlayer_0300250C;
            for (i = 0; i <= 3; i++) {
                if (i != ((struct Spawner *)s->owner)->actor->unk0 && p[i].active
                    && sub_0800104C(s, &p[i])) {
                    if (s->unkE == 0)
                        sub_08000680(&s->sprite, 1);
                    else
                        sub_08000680(&s->sprite, 0);
                    s->x = p[i].x + (p[i].unk50 << 8);
                    s->callback = (void *)0x082F9675;
                    sub_08306DD4(&p[i], 1, 15, 2, 2, 0, 0);
                    gUnk_030058EC[i] = ((struct Spawner *)s->owner)->actor->unk0;
                }
            }
        } else if (sub_08001238(s, &hit) == 1) {
            if (s->unkE == 0)
                sub_08000680(&s->sprite, 1);
            else
                sub_08000680(&s->sprite, 0);
            if (hit->unk58[0] != 0)
                s->x = hit->x + (hit->unk50 << 8);
            s->callback = (void *)0x082F9675;
            sub_08306DD4(hit, 1, 3, 2, 0, 0, 0);
            return;
        }
        if (sub_08003490()) {
            if (!sub_08000BB4(s->x >> 8, s->y >> 8, ((struct Spawner *)s->owner)->actor->x >> 8,
                              ((struct Spawner *)s->owner)->actor->y >> 8, 360)) {
                sub_082F4B78(s);
                return;
            }
        } else {
            if (!sub_08000BB4(s->x >> 8, s->y >> 8, ((struct Spawner *)s->owner)->actor->x >> 8,
                              ((struct Spawner *)s->owner)->actor->y >> 8, 240)) {
                sub_082F4B78(s);
                return;
            }
        }
        if (s->x < 0x800)
            sub_082F4B78(s);
        if (s->y < 0x800)
            sub_082F4B78(s);
    } while (++n < 2);
}

/* ---- sub_082F8A24 082F8A24 ---- 28 diff ops (per-type shot spawner setup, 28 cases; jump table 083D6698):
 * every case loads 0xFFFF into r1 and copies it to r3, where the ROM loads it straight into r3 (then
 * `adds r2, r3, #0` in the shared tail). Parameter types of sub_082FB9A8 (u16/int/s32) and `-1` do not
 * change it. Generated from the jump table (session 13). */
void sub_082F8A24(struct Actor *a, int type)
{
    switch (type) {
    case 0:
        sub_082FB978(0, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 10, 0xFFFF, 0xFFFF, (void *)0x082F4C69);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 1:
        sub_082FB978(1, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 11, 0xFFFF, 0xFFFF, (void *)0x082F4E91);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 2:
        sub_082FB978(2, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 12, 0xFFFF, 0xFFFF, (void *)0x082F4F89);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 3:
        sub_082FB978(3, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 13, 0xFFFF, 0xFFFF, (void *)0x082F5065);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 4:
        sub_082FB978(4, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 14, 0xFFFF, 0xFFFF, (void *)0x082F5295);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 5:
        sub_082FB978(5, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 15, 0xFFFF, 0xFFFF, (void *)0x082F5539);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 6:
        sub_082FB978(6, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 16, 0xFFFF, 0xFFFF, (void *)0x082F56C5);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 7:
        sub_082FB978(7, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 17, 0xFFFF, 0xFFFF, (void *)0x082F57A5);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 8:
        sub_082FB978(8, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 18, 0xFFFF, 0xFFFF, (void *)0x082F5A1D);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 9:
        sub_082FB978(9, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 19, 0xFFFF, 0xFFFF, (void *)0x082F5F8D);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 10:
        sub_082FB978(10, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 20, 0xFFFF, 0xFFFF, (void *)0x082F5C35);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 11:
        sub_082FB978(11, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 21, 0xFFFF, 0xFFFF, (void *)0x082F62D1);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 12:
        sub_082FB978(12, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 22, 0xFFFF, 0xFFFF, (void *)0x082F64C9);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 13:
        sub_082FB978(13, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 23, 0xFFFF, 0xFFFF, (void *)0x082F65C9);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 14:
        sub_082FB978(14, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 24, 0xFFFF, 0xFFFF, (void *)0x082F67D1);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 15:
        sub_082FB978(15, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 25, 0xFFFF, 0xFFFF, (void *)0x082F6B25);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 16:
        sub_082FB978(16, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 26, 0xFFFF, 0xFFFF, (void *)0x082F6D21);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 17:
        sub_082FB978(17, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 27, 0xFFFF, 0xFFFF, (void *)0x082F7015);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 18:
        sub_082FB978(18, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 28, 0xFFFF, 0xFFFF, (void *)0x082F70F1);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 19:
        sub_082FB978(19, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 29, 0xFFFF, 0xFFFF, (void *)0x082F73B5);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 20:
        sub_082FB978(20, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 30, 0xFFFF, 0xFFFF, (void *)0x082F759D);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 21:
        sub_082FB978(21, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 31, 0xFFFF, 0xFFFF, (void *)0x082F7755);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 22:
        sub_082FB978(22, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 32, 0xFFFF, 0xFFFF, (void *)0x082F7A2D);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 27:
        sub_082FB978(27, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 37, 0xFFFF, 0xFFFF, (void *)0x082F7E21);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 23:
        sub_082FB978(23, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 33, 0xFFFF, 0xFFFF, (void *)0x082F8175);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 24:
        sub_082FB978(24, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 34, 0xFFFF, 0xFFFF, (void *)0x082F8591);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 25:
        sub_082FB978(25, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 35, 0xFFFF, 0xFFFF, (void *)0x082F838D);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 26:
        sub_082FB978(26, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 36, 0xFFFF, 0xFFFF, (void *)0x082F890D);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    }
}
