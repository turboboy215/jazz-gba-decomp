	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082F4BEC
	.thumb_func
sub_082F4BEC:
	push {r4, r5, r6, r7, lr}
	movs r6, #0
	ldr r7, [pc, #80]
.L082F4BF2:
	movs r0, #152
	adds r1, r6, #0
	muls r1, r0
	ldr r0, [pc, #76]
	adds r5, r1, r0
	ldrb r0, [r5, #2]
	cmp r0, #0
	beq .L082F4C5C
	ldrb r0, [r5, #3]
	cmp r0, #0
	beq .L082F4C5C
	ldrb r0, [r5, #4]
	cmp r0, #0
	beq .L082F4C5C
	ldr r0, [r5, #20]
	asrs r0, r0, #8
	ldr r1, [r5, #24]
	asrs r1, r1, #8
	bl sub_08302058
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F4C4C
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	bl sub_08000604
	ldr r1, [r5, #20]
	asrs r1, r1, #8
	ldr r0, [r7, #8]
	subs r1, r1, r0
	ldr r2, [r5, #24]
	asrs r2, r2, #8
	ldr r0, [r7, #12]
	subs r2, r2, r0
	ldrb r3, [r5, #16]
	adds r0, r4, #0
	bl sub_08000684
	b .L082F4C56
	subs r0, #204
	lsls r0, r0, #12
	cmp r0, #252
	lsls r0, r0, #12
.L082F4C4C:
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	bl sub_0800060C
.L082F4C56:
	adds r0, r4, #0
	bl Sprite_Draw
.L082F4C5C:
	adds r6, #1
	cmp r6, #19
	bls .L082F4BF2
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
