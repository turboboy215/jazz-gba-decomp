	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_08307E84
	.thumb_func
sub_08307E84:
	push {r4, r5, lr}
	adds r4, r0, #0
	ldr r5, [pc, #28]
	adds r0, r5, #0
	adds r1, r4, #0
	bl sub_08307E00
	lsls r0, r0, #24
	lsrs r1, r0, #24
	cmp r1, #0
	beq .L08307EAC
	adds r1, r5, #0
	adds r1, #204
	ldr r0, [r1, #0]
	cmp r0, r4
	beq .L08307EB8
	str r4, [r1, #0]
	b .L08307EB8
	movs r5, #12
	lsls r0, r0, #12
.L08307EAC:
	adds r2, r5, #0
	adds r2, #204
	ldr r0, [r2, #0]
	cmp r0, r4
	bne .L08307EB8
	str r1, [r2, #0]
.L08307EB8:
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000

	.thumb
	.align 1, 0
	.global sub_08307EC0
	.thumb_func
sub_08307EC0:
	adds r3, r1, #0
	ldr r2, [pc, #24]
	adds r1, r2, #0
	adds r1, #204
	ldr r1, [r1, #0]
	cmp r1, r0
	bne .L08307ED8
	ldr r0, [r2, #52]
	adds r0, r0, r3
	str r0, [r2, #52]
	ldr r0, [r1, #56]
	str r0, [r2, #56]
.L08307ED8:
	bx lr
	.2byte 0x0000
	.4byte 0x0300250C
