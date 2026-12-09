	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082EC854
	.thumb_func
sub_082EC854:
	push {r4, r5, lr}
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #3
	beq .L082EC888
	movs r0, #3
	strb r0, [r5, #8]
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	bl sub_080006AC
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082EC880
	adds r0, r4, #0
	movs r1, #25
	bl sub_08000680
	b .L082EC888
.L082EC880:
	adds r0, r4, #0
	movs r1, #24
	bl sub_08000680
.L082EC888:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082EC900
	ldrh r0, [r5, #10]
	cmp r0, #0
	bne .L082EC8BC
	movs r0, #1
	strh r0, [r5, #10]
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082EC8B6
	adds r0, r4, #0
	movs r1, #29
	bl sub_08000680
	b .L082EC8E8
.L082EC8B6:
	adds r0, r4, #0
	movs r1, #28
	b .L082EC8E4
.L082EC8BC:
	cmp r0, #1
	bne .L082EC8F0
	adds r1, r5, #0
	adds r1, #48
	movs r0, #1
	ldrb r2, [r1, #0]
	subs r0, r0, r2
	strb r0, [r1, #0]
	movs r0, #2
	strh r0, [r5, #10]
	ldrb r0, [r1, #0]
	cmp r0, #0
	bne .L082EC8E0
	adds r0, r4, #0
	movs r1, #23
	bl sub_08000680
	b .L082EC8E8
.L082EC8E0:
	adds r0, r4, #0
	movs r1, #22
.L082EC8E4:
	bl sub_08000680
.L082EC8E8:
	adds r0, r4, #0
	bl sub_080006AC
	b .L082EC900
.L082EC8F0:
	ldr r0, [r5, #52]
	ldr r1, [r5, #64]
	subs r0, r0, r1
	str r0, [r5, #52]
	adds r0, r5, #0
	movs r1, #1
	bl sub_082EC254
.L082EC900:
	adds r0, r5, #0
	bl sub_082EC1A0
	cmp r0, #1
	bne .L082EC91C
	adds r0, r5, #0
	bl sub_082EC240
	cmp r0, #1
	bne .L082EC91C
	adds r0, r5, #0
	movs r1, #15
	bl sub_082EC254
.L082EC91C:
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000
