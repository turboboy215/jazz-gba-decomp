	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082EFDA8
	.thumb_func
sub_082EFDA8:
	push {r4, r5, lr}
	adds r4, r0, #0
	ldr r5, [pc, #60]
	ldr r2, [r4, #56]
	movs r1, #128
	lsls r1, r1, #5
	adds r0, r2, r1
	ldr r1, [r5, #56]
	cmp r1, r0
	bge .L082EFDFE
	ldr r3, [pc, #48]
	adds r0, r2, r3
	cmp r1, r0
	ble .L082EFDFE
	ldr r3, [r4, #52]
	asrs r1, r3, #8
	ldr r2, [r5, #52]
	asrs r0, r2, #8
	subs r1, r1, r0
	cmp r1, #0
	bge .L082EFDD4
	negs r1, r1
.L082EFDD4:
	cmp r1, #74
	bgt .L082EFDFE
	adds r0, r4, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082EFDF4
	movs r0, #0
	cmp r2, r3
	ble .L082EFE00
	movs r0, #1
	b .L082EFE00
	movs r5, #12
	lsls r0, r0, #12
	.2byte 0xc000 @ .raw stmia r0!, {}
	.2byte 0xffff @ .raw
.L082EFDF4:
	movs r0, #0
	cmp r2, r3
	bge .L082EFE00
	movs r0, #1
	b .L082EFE00
.L082EFDFE:
	movs r0, #0
.L082EFE00:
	pop {r4, r5}
	pop {r1}
	bx r1
	.2byte 0x0000
