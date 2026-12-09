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

/* ---- sub_082FAB1C 082FAB1C ---- 11 diff ops (link-play shot callback, session 14). Everything matches but
 * the register allocation after the loop setup: the ROM spills the `i * 248` giv to sp+16 and stores the
 * same zero register that set i (`movs r0, #0; mov r9, r0; ... str r0, [sp, #16]`); here loop.c emits the
 * giv's init as its own constant 0 (`movs r3, #0; str r3`) and the temporaries shift r1-r3. A second
 * counter (`o += 248`) is worse (20-25), as are `int i`, `i < 4`, a do-while and an `a = &p[i]` local. */
void sub_082FAB1C(struct Shot *s)
{
    struct Actor *hit;
    u8 m;
    if (sub_08000990(s->x, s->y, s->unk1C, -8, -8, 8, 8) || sub_08000A1C(s->x, s->y, 0)
        || sub_08000900(s->x, s->y, s->unk20, -8, 8, -8)) {
        s->callback = (void *)0x082FAD1D;
        sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
        sub_080006AC(&s->sprite);
        return;
    }
    s->x += s->unk1C;
    s->y += s->unk20;
    m = sub_08003490();
    if (m) {
        u32 i;
        for (i = 0; i <= 3; i++) {
            if (gPlayers_0300250C[i].active && &gPlayers_0300250C[i] != ((struct Spawner *)s->owner)->actor && sub_0800104C(s, &gPlayers_0300250C[i])) {
                s->callback = (void *)0x082FAD1D;
                sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
                sub_080006AC(&s->sprite);
                sub_08306DD4(&gPlayers_0300250C[i], 9, 128, 2, 2, 1, 0);
                gUnk_030058EC[i] = ((struct Spawner *)s->owner)->actor->unk0;
            }
            if (!sub_08000BB4(s->x >> 8, s->y >> 8, ((struct Spawner *)s->owner)->actor->x >> 8,
                              ((struct Spawner *)s->owner)->actor->y >> 8, 500)) {
                s->callback = (void *)0x082FA771;
                sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
                sub_080006AC(&s->sprite);
            }
        }
    } else if (sub_08001238(s, &hit) == 1) {
        s->callback = (void *)0x082FAD1D;
        sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
        sub_080006AC(&s->sprite);
        sub_08306DD4(hit, 9, 20, 2, 2, 0, 0);
        return;
    }
    if (s->timer > 0) {
        s->timer--;
    } else {
        s->callback = (void *)0x082FAD1D;
        sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
        sub_080006AC(&s->sprite);
    }
    sub_08000704(&s->sprite);
}

/* ---- sub_082F8ED0 082F8ED0 ---- 21 diff ops (bouncing shot whose owner is the actor itself, session 14):
 * global-alloc swaps the two &s->sprite pseudos (ROM: the outer one r8, the loop's copy r9; here 242 gets r9,
 * prio 0.148 < 0.167), and the not-hit path keeps unk8 in r4 instead of r6, so the two damage calls share one
 * insn more than in the ROM. A Sprite pointer local, `!s->unk8`, an `int`/`u32` ok flag and passing unk8 as
 * the zero argument are all worse or the same. */
void sub_082F8ED0(struct Shot *s)
{
    struct Actor *hit;
    u8 m;
    if (sub_08000990(s->x, s->y, s->unk1C, -6, -6, 6, 6)) {
        s->unkE = 1 - s->unkE;
        s->unk1C = -s->unk1C;
    }
    sub_08000704(&s->sprite);
    s->x += s->unk1C;
    if (sub_08000900(s->x, s->y, s->unk20, -6, -6, 6))
        s->unk20 = -s->unk20;
    s->y += s->unk20;
    s->unk20 += 64;
    m = sub_08003490();
    if (m) {
        u32 i;
        for (i = 0; i <= 3; i++) {
            if (gPlayers_0300250C[i].active && sub_0800104C(s, &gPlayers_0300250C[i])) {
                u8 ok = 1;
                if (((struct Actor *)s->owner) == &gPlayers_0300250C[i] && s->unk8 > 0) {
                    s->unk8--;
                    ok = 0;
                }
                if (ok) {
                    sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
                    sub_080006AC(&s->sprite);
                    s->callback = (void *)0x082F90F5;
                    sub_08306DD4(&gPlayers_0300250C[i], 5, 60, 2, 2, 1, 0);
                    gUnk_030058EC[i] = ((struct Actor *)s->owner)->unk0;
                }
            }
        }
    } else if (sub_08001238(s, &hit) == 1) {
        sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
        sub_080006AC(&s->sprite);
        s->callback = (void *)0x082F90F5;
        sub_08306DD4(hit, 5, 15, 2, 0, 0, 0);
        return;
    } else if (s->unk8 == 0) {
        if (sub_0800104C(s, ((struct Actor *)s->owner))) {
            sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
            sub_080006AC(&s->sprite);
            s->callback = (void *)0x082F90F5;
            sub_08306DD4(((struct Actor *)s->owner), 5, 15, 2, 45, 1, 0);
            return;
        }
    } else {
        s->unk8--;
    }
    if (sub_08000A1C(s->x, s->y + 0x600, 0) && s->unk20 >= 0) {
        if (s->timer != 0)
            goto kill;
        s->timer = 6;
        s->unk20 = -(s->unk20 >> 1);
        if (s->unk20 > -0x200)
            s->unk20 = -0x200;
    }
    if (s->timer != 0 && --s->timer == 0) {
    kill:
        sub_080003FC(&s->sprite, (struct AnimBank *)0x08176790);
        sub_080006AC(&s->sprite);
        s->callback = (void *)0x082F90F5;
    }
}

/* ---- sub_082F0D30 082F0D30 ---- 2 diff ops (state 0 of the 082F0880 type, session 14): the ROM loads the
 * actor pool base after the hoisted `128` and &a->sprite, here before them. `e = &pool[i]` / `pool[i].unk24`
 * reduce to &unk24 instead (8 ops); a do-while, `(e->unk24 += 2) > 128` and other increment orders stay at 2. */
void sub_082F0D30(struct Actor *a)
{
    u32 i;
    struct Actor *e;
    if (a->unk8 != 0) {
        a->unk8 = a->unk7;
        if (a->unkD8 != 21 && a->unkD8 != 22) {
            if (gPlayer_0300250C.x < a->x)
                a->unk30 = 1;
            else
                a->unk30 = 0;
        }
        if (a->unk30 == 0)
            sub_08000680(&a->sprite, 1);
        else
            sub_08000680(&a->sprite, 0);
        sub_080006AC(&a->sprite);
    }
    if (!(u8)sub_0831683C(51))
        GAX_fx(51);
    for (i = 0, e = gUnk_02004400; i < MAX_ACTORS; e++, i++) {
        e->unk24 += 2;
        if (e->unk24 > 128)
            e->unk24 = 128;
    }
    if (!sub_080006C4(&a->sprite)) {
        if (a->unkD8 == 21 || a->unkD8 == 22)
            sub_080006AC(&a->sprite);
        if (a->unk24 > 0)
            sub_082F0880(a, 15);
    }
    if (sub_08000A1C(a->x, a->y, 1)) {
        sub_08000A70(&a->x, &a->y, 1);
        a->unk44 = 0;
    }
    sub_082F066C(a);
    if (sub_082F086C(a) == 1)
        sub_082F0880(a, 5);
}
/* ---- sub_08308C5C 08308C5C ---- 2 diff ops (collectible touched by the player, session 15): the ROM keeps
 * &gUnk_030028F0 in r0 and loads the pointer after the index (ldrb unkE2); every form tried loads it first. */
void sub_08308C5C(struct Actor *a)
{
    sub_08000704(&a->sprite);
    if (sub_08000D04(&gPlayer_0300250C, a, 1)) {
        sub_083189D0(31);
        { u8 *p = gUnk_030028F0; p[a->unkE2] = 1; }
        sub_08309D50(a);
    }
    if (!sub_083020A8(&a->sprite, a->x >> 8, a->y >> 8)) {
        sub_08309D50(a);
        sub_08316920(a->flagId);
    }
}

/* ---- sub_08309D6C 08309D6C ---- 3 diff ops (mark pool-2 actors by flagId, session 15): the ROM combines the
 * active (+1) and unk4 (+4) address givs into the element pointer (base pool, offsets 1 and 4); ours combines
 * them into the +1 giv (strb [r1, #3]). All loop forms tried; not the givcombine mode 8 case. */
void sub_08309D6C(u32 flagId)
{
    int i;
    for (i = 0; i != 16; i++) {
        struct Actor *e = &gUnk_02004C80[i];
        if (e->active && e->flagId == flagId)
            e->unk4 = 1;
    }
}

/* ---- sub_08309C98 08309C98 ---- 3 diff ops (clear the pool-2 active flags, session 15): the ROM's giv is
 * &pool->active (`ldr r0, =pool; movs r2, #0; adds r0, #1`, `strb r2, [r0]`); ours folds the +1 into the
 * store. Matches with tools/agbcc-givcombine-test.patch JZ_GIVLIFE=8 (docs/region_b.md, session 15). */
void sub_08309C98(void)
{
    u32 i;
    for (i = 0; i < 16; i++)
        gUnk_02004C80[i].active = 0;
}
