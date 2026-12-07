	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082F2860
	.thumb_func
sub_082F2860:
	push {r4, r5, lr}
	sub sp, #4
	adds r4, r0, #0
	movs r5, #0
	bl sub_08003490
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F2874
	b .L082F2980
.L082F2874:
	adds r0, r4, #0
	adds r0, #230
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082F2880
	b .L082F29D8
.L082F2880:
	adds r0, r4, #0
	adds r0, #232
	ldr r0, [r0, #0]
	cmp r0, #4
	beq .L082F2900
	cmp r0, #4
	bgt .L082F2894
	cmp r0, #3
	beq .L082F289E
	b .L082F292C
.L082F2894:
	cmp r0, #7
	beq .L082F2900
	cmp r0, #8
	beq .L082F2918
	b .L082F292C
.L082F289E:
	ldrb r0, [r4, #7]
	cmp r0, #14
	beq .L082F292C
	adds r0, r4, #0
	movs r1, #14
	bl sub_082F1CC0
	adds r0, r4, #0
	adds r0, #240
	ldr r0, [r0, #0]
	cmp r0, #0
	bne .L082F28BE
	adds r0, r4, #0
	adds r0, #48
	strb r5, [r0, #0]
	b .L082F28C6
.L082F28BE:
	adds r1, r4, #0
	adds r1, #48
	movs r0, #1
	strb r0, [r1, #0]
.L082F28C6:
	movs r0, #2
	mov r1, sp
	bl sub_082EA468
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F28F2
	ldr r1, [sp, #0]
	adds r0, r1, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082F28EA
	ldr r0, [r1, #52]
	movs r1, #184
	lsls r1, r1, #6
	adds r0, r0, r1
	b .L082F28F0
.L082F28EA:
	ldr r0, [r1, #52]
	ldr r3, [pc, #12]
	adds r0, r0, r3
.L082F28F0:
	str r0, [r4, #52]
.L082F28F2:
	adds r0, r4, #0
	bl sub_08306E28
	movs r0, #0
	b .L082F29DA
	bcs .L082F2900
	.2byte 0xffff @ .raw
.L082F2900:
	ldrb r0, [r4, #7]
	cmp r0, #3
	beq .L082F292C
	cmp r0, #5
	beq .L082F292C
	cmp r0, #8
	beq .L082F292C
	adds r0, r4, #0
	movs r1, #10
	bl sub_082F1CC0
	b .L082F292C
.L082F2918:
	adds r0, r4, #0
	adds r0, #240
	ldr r0, [r0, #0]
	cmp r0, #1
	bne .L082F2928
	movs r0, #128
	lsls r0, r0, #4
	b .L082F292A
.L082F2928:
	ldr r0, [pc, #68]
.L082F292A:
	str r0, [r4, #64]
.L082F292C:
	ldrh r0, [r4, #14]
	cmp r0, #0
	bne .L082F2938
	adds r0, r4, #0
	adds r0, #244
	ldrb r5, [r0, #0]
.L082F2938:
	adds r0, r4, #0
	adds r0, #245
	ldrb r0, [r0, #0]
	cmp r0, #0
	beq .L082F294E
	adds r1, r4, #0
	adds r1, #46
	movs r0, #0
	strb r0, [r1, #0]
	adds r1, #1
	strb r0, [r1, #0]
.L082F294E:
	adds r0, r4, #0
	adds r0, #246
	ldrb r0, [r0, #0]
	strh r0, [r4, #28]
	adds r0, r4, #0
	adds r0, #236
	ldrh r2, [r0, #0]
	adds r1, r4, #0
	adds r1, #90
	movs r3, #0
	ldrsh r0, [r1, r3]
	subs r0, r0, r2
	cmp r0, #0
	blt .L082F2974
	ldrh r3, [r1, #0]
	subs r0, r3, r2
	b .L082F2976
	.2byte 0xf800 @ .raw
	.2byte 0xffff @ .raw
.L082F2974:
	movs r0, #0
.L082F2976:
	strh r0, [r1, #0]
	adds r0, r4, #0
	bl sub_08306E28
	b .L082F29D8
.L082F2980:
	adds r0, r4, #0
	adds r0, #230
	ldrb r0, [r0, #0]
	cmp r0, #0
	beq .L082F29D8
	ldrh r0, [r4, #14]
	cmp r0, #0
	bne .L082F2996
	adds r0, r4, #0
	adds r0, #244
	ldrb r5, [r0, #0]
.L082F2996:
	adds r0, r4, #0
	adds r0, #245
	ldrb r0, [r0, #0]
	cmp r0, #0
	beq .L082F29AC
	adds r1, r4, #0
	adds r1, #46
	movs r0, #0
	strb r0, [r1, #0]
	adds r1, #1
	strb r0, [r1, #0]
.L082F29AC:
	adds r0, r4, #0
	adds r0, #246
	ldrb r0, [r0, #0]
	strh r0, [r4, #28]
	adds r0, r4, #0
	adds r0, #236
	ldrh r2, [r0, #0]
	adds r1, r4, #0
	adds r1, #90
	movs r3, #0
	ldrsh r0, [r1, r3]
	subs r0, r0, r2
	cmp r0, #0
	blt .L082F29CE
	ldrh r3, [r1, #0]
	subs r0, r3, r2
	b .L082F29D0
.L082F29CE:
	movs r0, #0
.L082F29D0:
	strh r0, [r1, #0]
	adds r0, r4, #0
	bl sub_08306E28
.L082F29D8:
	adds r0, r5, #0
.L082F29DA:
	add sp, #4
	pop {r4, r5}
	pop {r1}
	bx r1
	.2byte 0x0000
