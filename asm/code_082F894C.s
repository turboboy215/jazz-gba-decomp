	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082F894C
	.thumb_func
sub_082F894C:
	push {r4, r5, r6, r7, lr}
	sub sp, #12
	adds r4, r0, #0
	movs r1, #6
	ldrsh r0, [r4, r1]
	cmp r0, #0
	beq .L082F89E2
	adds r6, r4, #0
	adds r6, #144
	ldr r0, [r6, #0]
	ldr r0, [r0, #16]
	ldr r7, [pc, #76]
	adds r1, r7, #0
	movs r2, #1
	bl sub_08000D04
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F89F4
	adds r0, r7, #0
	adds r0, #46
	ldrb r5, [r0, #0]
	cmp r5, #1
	bne .L082F89F4
	ldr r0, [r6, #0]
	ldr r0, [r0, #16]
	ldr r1, [r7, #52]
	ldr r0, [r0, #52]
	cmp r1, r0
	bge .L082F89BC
	ldr r1, [pc, #40]
	ldr r0, [pc, #44]
	ldrb r0, [r0, #0]
	lsls r0, r0, #1
	adds r0, r0, r1
	ldrh r2, [r0, #0]
	movs r0, #75
	str r0, [sp, #0]
	add r0, sp, #4
	strb r5, [r0, #0]
	add r0, sp, #8
	strb r5, [r0, #0]
	adds r0, r7, #0
	movs r1, #1
	movs r3, #0
	bl sub_08306DD4
	strb r5, [r4, #14]
	b .L082F89E2
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
	str r0, [r2, #104]
	lsrs r5, r7, #32
	strb r6, [r4, #21]
	lsls r0, r0, #8
.L082F89BC:
	ldr r1, [pc, #44]
	ldr r0, [pc, #48]
	ldrb r0, [r0, #0]
	lsls r0, r0, #1
	adds r0, r0, r1
	ldrh r2, [r0, #0]
	movs r0, #75
	str r0, [sp, #0]
	add r0, sp, #4
	strb r5, [r0, #0]
	add r0, sp, #8
	strb r5, [r0, #0]
	adds r0, r7, #0
	movs r1, #1
	movs r3, #1
	bl sub_08306DD4
	movs r0, #0
	strb r0, [r4, #14]
.L082F89E2:
	adds r0, r4, #0
	bl sub_082F4B78
	b .L082F89FA
	movs r0, r0
	str r0, [r2, #104]
	lsrs r5, r7, #32
	strb r6, [r4, #21]
	lsls r0, r0, #8
.L082F89F4:
	ldrh r0, [r4, #6]
	subs r0, #1
	strh r0, [r4, #6]
.L082F89FA:
	add sp, #12
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.2byte 0x0000
