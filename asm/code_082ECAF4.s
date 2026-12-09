	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082ECAF4
	.thumb_func
sub_082ECAF4:
	push {r4, r5, r6, lr}
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #5
	beq .L082ECB2C
	movs r4, #0
	movs r0, #5
	strb r0, [r5, #8]
	adds r6, r5, #0
	adds r6, #100
	adds r0, r6, #0
	bl sub_080006AC
	strh r4, [r5, #30]
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082ECB24
	adds r0, r6, #0
	movs r1, #11
	bl sub_08000680
	b .L082ECB2C
.L082ECB24:
	adds r0, r6, #0
	movs r1, #10
	bl sub_08000680
.L082ECB2C:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082ECBB0
	ldrh r0, [r5, #10]
	cmp r0, #0
	bne .L082ECB7C
	adds r0, r5, #0
	movs r1, #15
	bl sub_082F8A24
	ldr r0, [r5, #96]
	bl sub_082FB9D0
	ldrh r0, [r5, #30]
	adds r0, #1
	strh r0, [r5, #30]
	lsls r0, r0, #16
	asrs r0, r0, #16
	cmp r0, #4
	ble .L082ECB62
	movs r0, #1
	strh r0, [r5, #10]
.L082ECB62:
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082ECB76
	adds r0, r4, #0
	movs r1, #13
	bl sub_08000680
	b .L082ECBA0
.L082ECB76:
	adds r0, r4, #0
	movs r1, #12
	b .L082ECB9C
.L082ECB7C:
	cmp r0, #1
	bne .L082ECBA8
	movs r0, #2
	strh r0, [r5, #10]
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082ECB98
	adds r0, r4, #0
	movs r1, #9
	bl sub_08000680
	b .L082ECBA0
.L082ECB98:
	adds r0, r4, #0
	movs r1, #8
.L082ECB9C:
	bl sub_08000680
.L082ECBA0:
	adds r0, r4, #0
	bl sub_080006AC
	b .L082ECBB0
.L082ECBA8:
	adds r0, r5, #0
	movs r1, #1
	bl sub_082EC254
.L082ECBB0:
	adds r0, r5, #0
	bl sub_082EC1A0
	cmp r0, #1
	bne .L082ECBCC
	adds r0, r5, #0
	bl sub_082EC240
	cmp r0, #1
	bne .L082ECBCC
	adds r0, r5, #0
	movs r1, #15
	bl sub_082EC254
.L082ECBCC:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.2byte 0x0000
