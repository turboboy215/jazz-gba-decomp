#ifndef GUARD_ACTOR_H
#define GUARD_ACTOR_H

#include "global.h"
#include "sprite.h"

/* Game object with a position and an animated sprite (248 bytes). Fields named so far come
 * from the region A collision code (08000C00-08001280). */
struct Actor {
    u8 unk0;
    u8 active;              /* +0x01 */
    u8 unk2;                /* +0x02 */
    u8 unk3;                /* +0x03 */
    u8 unk4;                /* +0x04 */
    u8 unk5;                /* +0x05 */
    u8 unk6;                /* +0x06 */
    u8 unk7;                /* +0x07 state (set by the per-type SetState, e.g. sub_082F0880) */
    u8 unk8;                /* +0x08 previous state */
    u8 unk9;
    u16 unkA;               /* +0x0A sub-state */
    u16 unkC;               /* +0x0C */
    u16 unkE;               /* +0x0E */
    u16 unk10;              /* +0x10 attack pattern? (picks the shot offsets in 082F9214) */
    s16 unk12;              /* +0x12 */
    u8 unk14[0x1A - 0x14];
    s16 unk1A;              /* +0x1A timer */
    s16 unk1C;              /* +0x1C */
    s16 unk1E;              /* +0x1E counter */
    s16 unk20;              /* +0x20 (set to 180 when hit) */
    s16 unk22;              /* +0x22 */
    s16 unk24;              /* +0x24 */
    s16 unk26;              /* +0x26 */
    s16 unk28;              /* +0x28 */
    u8 unk2A[0x2E - 0x2A];
    u8 unk2E;               /* +0x2E */
    u8 unk2F;               /* +0x2F */
    u8 unk30;               /* +0x30 */
    u8 unk31[3];
    s32 x;                  /* +0x34 24.8 fixed point */
    s32 y;                  /* +0x38 */
    u8 unk3C;               /* +0x3C */
    u8 unk3D[3];
    s32 unk40;              /* +0x40 (added to x by sub_08307EE0: x velocity?) */
    s32 unk44;              /* +0x44 (added to y: y velocity?) */
    s32 unk48;              /* +0x48 */
    s32 unk4C;              /* +0x4C */
    s16 unk50;              /* +0x50 x offset (pixels) for attached shots */
    s16 unk52;              /* +0x52 y offset */
    u16 unk54;              /* +0x54 */
    s8 unk56;               /* +0x56 */
    u8 unk57;               /* +0x57 count of attached shots? */
    u8 unk58;               /* +0x58 */
    u8 unk59;
    s16 unk5A;              /* +0x5A */
    u8 unk5C;               /* +0x5C (saved in SaveSlot.unkF for the player) */
    u8 unk5D;               /* +0x5D */
    u8 unk5E[2];
    u8 *unk60;              /* +0x60 */
    struct Sprite sprite;   /* +0x64 */
    void (*unkC8)(struct Actor *a);   /* +0xC8 */
    s32 unkCC;              /* +0xCC */
    s32 unkD0;              /* +0xD0 */
    void (*unkD4)(struct Actor *a);   /* +0xD4 */
    s32 unkD8;              /* +0xD8 */
    void (*unkDC)(struct Actor *a);   /* +0xDC */
    u16 flagId;             /* +0xE0 index into gUnk_0300571C (set when the actor goes away) */
    u8 unkE2;               /* +0xE2 */
    s8 unkE3;               /* +0xE3 */
    u8 unkE4;               /* +0xE4 */
    u8 unkE5;               /* +0xE5 */
    u8 unkE6;               /* +0xE6 */
    u8 unkE7;
    s32 unkE8;              /* +0xE8 */
    u16 unkEC;              /* +0xEC */
    u8 unkEE[2];
    s32 unkF0;              /* +0xF0 */
    u8 unkF4;               /* +0xF4 */
    u8 unkF5;               /* +0xF5 */
    u8 unkF6;               /* +0xF6 */
    u8 unkF7;
};

/* Smaller object with a single-layer sprite (Actor_HitShot 08000ECC / Actor_HitShot2 0800104C;
 * probably projectiles). */
struct Shot {
    u8 unk0;
    u8 unk1;                /* +0x01 (some spawners: the spawner's unk2) */
    u8 active;              /* +0x02 slot in use (Shot_Alloc / Shot_Free) */
    u8 hasSprite;           /* +0x03 Shot_Free releases the sprite's OBJs */
    u8 unk4;                /* +0x04 */
    u8 unk5;
    s16 timer;              /* +0x06 (attached shots: owner x in pixels) */
    s16 unk8;               /* +0x08 (attached shots: owner y in pixels) */
    u16 unkA;               /* +0x0A */
    u16 unkC;               /* +0x0C */
    u8 unkE;                /* +0x0E direction (0/1: picks the anim) */
    u8 unkF;
    u8 unk10;               /* +0x10 (spawners: owner's unk3C + 1) */
    u8 unk11[3];
    s32 x;                  /* +0x14 24.8 fixed point */
    s32 y;                  /* +0x18 */
    s32 unk1C;              /* +0x1C x velocity */
    s32 unk20;              /* +0x20 y velocity */
    u8 unk24[0x28 - 0x24];
    struct Sprite sprite;   /* +0x28 */
    void (*callback)(struct Shot *s);  /* +0x8C */
    void *owner;            /* +0x90 */
    struct Actor *unk94;    /* +0x94 actor the shot follows */
};  /* 0x98 bytes; pool of 20 at 030028FC */
#define MAX_SHOTS 20
extern struct Shot gShots_030028FC[MAX_SHOTS];
u8 sub_082F4B44(struct Shot **out);   /* Shot_Alloc: first free slot, 1 if found */
void sub_082F4B78(struct Shot *s);    /* Shot_Free */

#define MAX_ACTORS 8
extern struct Actor gUnk_02004400[MAX_ACTORS];
extern struct Actor gUnk_02004C80[16];  /* second actor pool, 16 entries */

u8 sub_08000D04(struct Actor *a, struct Actor *b, u8 mode);
u8 sub_08000ECC(struct Shot *s, struct Actor *a);
u8 sub_0800104C(struct Shot *s, struct Actor *a);
u8 sub_080011F0(struct Actor *a, struct Actor **hit);
u8 sub_08001238(struct Shot *s, struct Actor **hit);
u8 sub_08000C00(int px, int py, struct Actor *a);   /* Actor_HitPoint */
u8 sub_08000BB4(int x1, int y1, int x2, int y2, int r);   /* InBox */

#endif
