	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082E8C30
	.thumb_func
sub_082E8C30:
	push {r4, r5, lr}
	adds r4, r0, #0
	adds r0, #216
	ldr r5, [r0, #0]
	cmp r5, #2
	beq .L082E8C72
	cmp r5, #2
	bgt .L082E8C46
	cmp r5, #1
	beq .L082E8C8A
	b .L082E8C9E
.L082E8C46:
	cmp r5, #7
	beq .L082E8C5A
	cmp r5, #8
	bne .L082E8C9E
	ldrb r0, [r4, #7]
	cmp r0, #5
	beq .L082E8C80
	adds r0, r4, #0
	movs r1, #5
	b .L082E8C7C
.L082E8C5A:
	ldrb r0, [r4, #7]
	cmp r0, #5
	beq .L082E8C68
	adds r0, r4, #0
	movs r1, #5
	bl sub_082E8B98
.L082E8C68:
	adds r1, r4, #0
	adds r1, #48
	movs r0, #1
	strb r0, [r1, #0]
	b .L082E8C9E
.L082E8C72:
	ldrb r0, [r4, #7]
	cmp r0, #6
	beq .L082E8C80
	adds r0, r4, #0
	movs r1, #6
.L082E8C7C:
	bl sub_082E8B98
.L082E8C80:
	adds r1, r4, #0
	adds r1, #48
	movs r0, #0
	strb r0, [r1, #0]
	b .L082E8C9E
.L082E8C8A:
	ldrb r0, [r4, #7]
	cmp r0, #6
	beq .L082E8C98
	adds r0, r4, #0
	movs r1, #6
	bl sub_082E8B98
.L082E8C98:
	adds r0, r4, #0
	adds r0, #48
	strb r5, [r0, #0]
.L082E8C9E:
	pop {r4, r5}
	pop {r0}
	bx r0

	.thumb
	.align 1, 0
	.global sub_082E8CA4
	.thumb_func
sub_082E8CA4:
	push {r4, r5, lr}
	adds r5, r0, #0
	movs r1, #0
	bl sub_082F8A24
	movs r2, #0
	movs r3, #1
	strb r3, [r5, #5]
	strb r2, [r5, #6]
	adds r0, r5, #0
	adds r0, #46
	strb r3, [r0, #0]
	adds r0, #1
	strb r3, [r0, #0]
	adds r0, #33
	movs r4, #0
	strh r2, [r0, #0]
	adds r1, r5, #0
	adds r1, #82
	ldr r0, [pc, #60]
	strh r0, [r1, #0]
	subs r1, #22
	movs r0, #50
	strb r0, [r1, #0]
	str r2, [r5, #68]
	movs r0, #128
	str r0, [r5, #64]
	movs r0, #128
	lsls r0, r0, #3
	str r0, [r5, #72]
	movs r0, #128
	lsls r0, r0, #4
	str r0, [r5, #76]
	adds r0, r5, #0
	adds r0, #87
	strb r4, [r0, #0]
	adds r0, #1
	strb r3, [r0, #0]
	subs r0, #2
	strb r4, [r0, #0]
	ldr r0, [pc, #20]
	ldrb r0, [r0, #0]
	cmp r0, #1
	beq .L082E8D22
	cmp r0, #1
	bgt .L082E8D10
	cmp r0, #0
	beq .L082E8D1A
	b .L082E8D3A
	movs r0, r0
	.2byte 0xffe0 @ .raw
	movs r0, r0
	strb r6, [r4, #21]
	lsls r0, r0, #8
.L082E8D10:
	cmp r0, #2
	beq .L082E8D2A
	cmp r0, #3
	beq .L082E8D32
	b .L082E8D3A
.L082E8D1A:
	adds r1, r5, #0
	adds r1, #90
	movs r0, #15
	b .L082E8D38
.L082E8D22:
	adds r1, r5, #0
	adds r1, #90
	movs r0, #20
	b .L082E8D38
.L082E8D2A:
	adds r1, r5, #0
	adds r1, #90
	movs r0, #30
	b .L082E8D38
.L082E8D32:
	adds r1, r5, #0
	adds r1, #90
	movs r0, #40
.L082E8D38:
	strh r0, [r1, #0]
.L082E8D3A:
	adds r1, r5, #0
	adds r1, #84
	movs r0, #250
	lsls r0, r0, #1
	strh r0, [r1, #0]
	adds r0, r5, #0
	adds r0, #226
	ldrb r0, [r0, #0]
	cmp r0, #1
	bne .L082E8D58
	adds r0, r5, #0
	movs r1, #7
	bl sub_082E8B98
	b .L082E8D60
.L082E8D58:
	adds r0, r5, #0
	movs r1, #1
	bl sub_082E8B98
.L082E8D60:
	adds r0, r5, #0
	adds r0, #227
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082E8D88
	adds r1, r5, #0
	adds r1, #48
	movs r0, #1
	strb r0, [r1, #0]
	adds r0, r5, #0
	adds r0, #100
	ldr r1, [pc, #12]
	movs r2, #8
	movs r3, #0
	bl sub_080002E0
	b .L082E8D9E
	movs r0, r0
	ldr r2, [pc, #256]
	lsrs r1, r2, #32
.L082E8D88:
	adds r1, r5, #0
	adds r1, #48
	movs r0, #0
	strb r0, [r1, #0]
	adds r0, r5, #0
	adds r0, #100
	ldr r1, [pc, #40]
	movs r2, #9
	movs r3, #0
	bl sub_080002E0
.L082E8D9E:
	adds r1, r5, #0
	adds r1, #229
	ldrb r0, [r1, #0]
	cmp r0, #0
	beq .L082E8DAC
	subs r1, #139
	strh r0, [r1, #0]
.L082E8DAC:
	adds r0, r5, #0
	adds r0, #220
	ldr r1, [pc, #16]
	str r1, [r0, #0]
	movs r0, #0
	strb r0, [r5, #8]
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x08114A40
	.4byte 0x082E8C31
