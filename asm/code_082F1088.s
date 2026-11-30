	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082F1088
	.thumb_func
sub_082F1088:
	push {r4, r5, r6, lr}
	adds r6, r0, #0
	ldrb r0, [r6, #8]
	cmp r0, #5
	beq .L082F1164
	movs r5, #0
	movs r0, #5
	strb r0, [r6, #8]
	adds r4, r6, #0
	adds r4, #100
	adds r0, r4, #0
	bl sub_080006AC
	adds r0, r6, #0
	adds r0, #46
	strb r5, [r0, #0]
	adds r0, #1
	strb r5, [r0, #0]
	ldr r1, [pc, #40]
	adds r0, r4, #0
	bl sub_0800075C
	movs r0, #52
	bl sub_0831683C
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082F10C6
	movs r0, #52
	bl sub_083189D0
.L082F10C6:
	ldr r0, [pc, #20]
	ldr r0, [r0, #0]
	cmp r0, #20
	beq .L082F1100
	cmp r0, #20
	bhi .L082F10E0
	cmp r0, #7
	beq .L082F10E6
	b .L082F1126
	.2byte 0xffff @ .raw
	movs r0, r0
	subs r7, #12
	lsls r0, r0, #12
.L082F10E0:
	cmp r0, #22
	beq .L082F1100
	b .L082F1126
.L082F10E6:
	adds r0, r6, #0
	adds r0, #228
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082F10FC
	adds r0, r4, #0
	movs r1, #1
	movs r2, #5
	bl sub_0800073C
	b .L082F115C
.L082F10FC:
	adds r0, r4, #0
	b .L082F110E
.L082F1100:
	adds r0, r6, #0
	adds r0, #228
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082F1118
	adds r0, r6, #0
	adds r0, #100
.L082F110E:
	movs r1, #1
	movs r2, #6
	bl sub_0800073C
	b .L082F115C
.L082F1118:
	adds r0, r6, #0
	adds r0, #100
	movs r1, #1
	movs r2, #7
	bl sub_0800073C
	b .L082F115C
.L082F1126:
	adds r5, r6, #0
	adds r5, #228
	ldrb r0, [r5, #0]
	cmp r0, #0
	bne .L082F113A
	adds r0, r4, #0
	movs r1, #1
	movs r2, #3
	bl sub_0800073C
.L082F113A:
	ldrb r0, [r5, #0]
	cmp r0, #1
	bne .L082F114A
	adds r0, r4, #0
	movs r1, #1
	movs r2, #4
	bl sub_0800073C
.L082F114A:
	ldrb r5, [r5, #0]
	cmp r5, #2
	bne .L082F115C
	adds r0, r6, #0
	adds r0, #100
	movs r1, #1
	movs r2, #5
	bl sub_0800073C
.L082F115C:
	adds r1, r6, #0
	adds r1, #224
	movs r0, #255
	strh r0, [r1, #0]
.L082F1164:
	adds r0, r6, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082F117C
	adds r4, r6, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #11
	bl sub_08000680
	b .L082F1188
.L082F117C:
	adds r4, r6, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #10
	bl sub_08000680
.L082F1188:
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082F119A
	adds r0, r6, #0
	bl sub_082EA2C0
.L082F119A:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
