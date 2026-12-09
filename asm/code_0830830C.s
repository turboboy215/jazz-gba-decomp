	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_0830830C
	.thumb_func
sub_0830830C:
	push {r4, lr}
	adds r4, r0, #0
	adds r0, #100
	bl sub_08000704
	ldr r0, [r4, #52]
	ldr r1, [r4, #64]
	subs r0, r0, r1
	str r0, [r4, #52]
	ldr r1, [r4, #56]
	movs r0, #128
	lsls r0, r0, #3
	adds r1, r1, r0
	str r1, [r4, #56]
	asrs r1, r1, #8
	ldr r0, [pc, #36]
	ldr r0, [r0, #28]
	adds r0, #200
	cmp r1, r0
	ble .L0830833A
	adds r0, r4, #0
	bl sub_08309D50
.L0830833A:
	ldr r0, [r4, #52]
	asrs r0, r0, #8
	cmp r0, #0
	bgt .L08308348
	adds r0, r4, #0
	bl sub_08309D50
.L08308348:
	pop {r4}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x030038CC
