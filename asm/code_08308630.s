	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_08308630
	.thumb_func
sub_08308630:
	push {r4, lr}
	adds r4, r0, #0
	movs r1, #160
	lsls r1, r1, #19
	movs r0, #0
	strh r0, [r1, #0]
	ldr r1, [pc, #32]
	movs r0, #1
	bl sub_08001FC8
	movs r0, #1
	bl sub_08001FA0
	ldr r2, [pc, #24]
	ldrh r0, [r2, #0]
	movs r1, #16
	orrs r0, r1
	strh r0, [r2, #0]
	adds r0, r4, #0
	bl sub_08309D50
	pop {r4}
	pop {r0}
	bx r0
	.4byte 0x030007F5
	.4byte 0x04000004

	.thumb
	.align 1, 0
	.global sub_08308668
	.thumb_func
sub_08308668:
	push {r4, lr}
	adds r4, r0, #0
	ldr r1, [r4, #64]
	ldr r0, [pc, #40]
	adds r1, r1, r0
	str r1, [r4, #64]
	ldr r2, [pc, #36]
	ldr r0, [r2, #8]
	lsls r0, r0, #8
	adds r1, r1, r0
	str r1, [r4, #52]
	ldr r1, [r2, #12]
	lsls r1, r1, #8
	ldr r0, [r4, #68]
	adds r0, r0, r1
	str r0, [r4, #56]
	ldrh r0, [r4, #12]
	cmp r0, #1
	bhi .L083086A0
	adds r0, r4, #0
	adds r0, #100
	bl sub_08000704
	b .L083086B4
	.2byte 0xfe00 @ .raw
	.2byte 0xffff @ .raw
	subs r0, #204
	lsls r0, r0, #12
.L083086A0:
	adds r0, r4, #0
	adds r0, #100
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L083086B4
	adds r0, r4, #0
	bl sub_08309D50
.L083086B4:
	ldr r1, [r4, #52]
	asrs r1, r1, #8
	ldr r0, [pc, #20]
	ldr r0, [r0, #8]
	subs r0, #16
	cmp r1, r0
	bge .L083086C8
	adds r0, r4, #0
	bl sub_08309D50
.L083086C8:
	pop {r4}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x030038CC

	.thumb
	.align 1, 0
	.global sub_083086D4
	.thumb_func
sub_083086D4:
	push {r4, r5, r6, lr}
	sub sp, #4
	adds r4, r0, #0
	adds r5, r1, #0
	adds r6, r2, #0
	mov r0, sp
	bl sub_08309CB0
	lsls r0, r0, #24
	lsrs r3, r0, #24
	cmp r3, #1
	bne .L08308756
	ldr r1, [sp, #0]
	movs r2, #0
	movs r0, #19
	strb r0, [r1, #5]
	ldr r0, [sp, #0]
	strb r3, [r0, #1]
	ldr r0, [sp, #0]
	strb r3, [r0, #2]
	ldr r0, [sp, #0]
	strb r3, [r0, #3]
	ldr r0, [sp, #0]
	adds r0, #46
	strb r2, [r0, #0]
	ldr r2, [sp, #0]
	ldr r1, [pc, #84]
	ldr r0, [r1, #8]
	lsls r0, r0, #8
	adds r0, r4, r0
	str r0, [r2, #52]
	ldr r2, [sp, #0]
	ldr r0, [r1, #12]
	lsls r0, r0, #8
	adds r0, r5, r0
	str r0, [r2, #56]
	ldr r0, [sp, #0]
	str r4, [r0, #64]
	ldr r0, [sp, #0]
	str r5, [r0, #68]
	ldr r0, [sp, #0]
	adds r0, #60
	movs r1, #160
	strb r1, [r0, #0]
	ldr r0, [sp, #0]
	adds r0, #200
	ldr r1, [pc, #48]
	str r1, [r0, #0]
	ldr r0, [sp, #0]
	adds r0, #212
	ldr r1, [pc, #44]
	str r1, [r0, #0]
	ldr r0, [sp, #0]
	adds r0, #224
	movs r1, #255
	strh r1, [r0, #0]
	ldr r0, [sp, #0]
	adds r0, #100
	ldr r1, [pc, #32]
	adds r2, r6, #0
	movs r3, #0
	bl sub_080002E0
	ldr r0, [sp, #0]
	strh r6, [r0, #12]
.L08308756:
	add sp, #4
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x030038CC
	.4byte 0x08308669
	.4byte 0x08309E79
	.4byte 0x080BDF00
	.4byte 0x22001C03
	.4byte 0x71582012
	.4byte 0x70DA709A
	.4byte 0x31D41C19
	.4byte 0x60084806
	.4byte 0x4806390C
	.4byte 0x1C186008
	.4byte 0x780030E2
	.4byte 0x849A8358
	.4byte 0x845A83DA
	.4byte 0x00004770
	.4byte 0x08309E79
	.4byte 0x083087A5
