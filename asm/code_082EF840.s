	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082EF840
	.thumb_func
sub_082EF840:
	strb r1, [r0, #7]
	cmp r1, #1
	beq .L082EF850
	cmp r1, #1
	bcc .L082EF85C
	cmp r1, #15
	beq .L082EF868
	b .L082EF870
.L082EF850:
	adds r1, r0, #0
	adds r1, #200
	ldr r0, [pc, #0]
	b .L082EF86E
	.2byte 0xfa1d @ .raw
	lsrs r6, r5, #32
.L082EF85C:
	adds r1, r0, #0
	adds r1, #200
	ldr r0, [pc, #0]
	b .L082EF86E
	.2byte 0xfb9d @ .raw
	lsrs r6, r5, #32
.L082EF868:
	adds r1, r0, #0
	adds r1, #200
	ldr r0, [pc, #4]
.L082EF86E:
	str r0, [r1, #0]
.L082EF870:
	bx lr
	.2byte 0x0000
	.4byte 0x082EFC95
