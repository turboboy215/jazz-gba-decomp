	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_08308B74
	.thumb_func
sub_08308B74:
	push {r4, r5, lr}
	adds r5, r0, #0
	ldr r1, [pc, #32]
	ldr r4, [pc, #36]
	ldr r0, [r4, #80]
	strh r0, [r1, #0]
	movs r1, #26
	ldrsh r0, [r5, r1]
	ldr r3, [r4, #104]
	subs r3, r3, r0
	adds r0, r4, #0
	movs r1, #3
	movs r2, #3
	bl sub_08001404
	ldr r0, [r4, #104]
	strh r0, [r5, #26]
	pop {r4, r5}
	pop {r0}
	bx r0
	.4byte 0x03003A18
	.4byte 0x0300398C

	.thumb
	.align 1, 0
	.global sub_08308BA4
	.thumb_func
sub_08308BA4:
	push {r4, r5, r6, r7, lr}
	sub sp, #4
	adds r4, r0, #0
	movs r7, #0
	movs r0, #14
	strb r0, [r4, #5]
	adds r1, r4, #0
	adds r1, #60
	movs r0, #42
	strb r0, [r1, #0]
	movs r6, #1
	strb r6, [r4, #2]
	adds r0, r4, #0
	adds r0, #46
	strb r6, [r0, #0]
	adds r0, #1
	strb r7, [r0, #0]
	adds r5, r4, #0
	adds r5, #227
	ldrb r0, [r5, #0]
	cmp r0, #0
	bne .L08308BD6
	strb r6, [r4, #3]
	adds r1, #140
	b .L08308BF6
.L08308BD6:
	ldrb r0, [r5, #0]
	bl sub_08316F04
	lsls r0, r0, #24
	cmp r0, #0
	bne .L08308C20
	ldrb r0, [r5, #0]
	mov r1, sp
	bl sub_082EA468
	lsls r0, r0, #24
	cmp r0, #0
	bne .L08308C00
	strb r6, [r4, #3]
	adds r1, r4, #0
	adds r1, #200
.L08308BF6:
	ldr r0, [pc, #4]
	str r0, [r1, #0]
	b .L08308C2C
	ldrh r5, [r3, #34]
	lsrs r0, r6, #32
.L08308C00:
	strb r7, [r4, #3]
	adds r1, r4, #0
	adds r1, #200
	ldr r0, [pc, #20]
	str r0, [r1, #0]
	strh r6, [r4, #10]
	ldr r1, [sp, #0]
	ldr r0, [r1, #52]
	asrs r0, r0, #8
	strh r0, [r4, #26]
	ldr r0, [r1, #56]
	asrs r0, r0, #8
	strh r0, [r4, #28]
	b .L08308C2C
	ldrh r1, [r1, #38]
	lsrs r0, r6, #32
.L08308C20:
	strb r7, [r4, #3]
	adds r1, r4, #0
	adds r1, #200
	ldr r0, [pc, #40]
	str r0, [r1, #0]
	strh r7, [r4, #10]
.L08308C2C:
	adds r0, r4, #0
	adds r0, #100
	ldr r1, [pc, #32]
	adds r2, r4, #0
	adds r2, #226
	ldrb r2, [r2, #0]
	movs r3, #0
	bl sub_080002E0
	adds r1, r4, #0
	adds r1, #212
	ldr r0, [pc, #20]
	str r0, [r1, #0]
	add sp, #4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x08308CC9
	.4byte 0x080B6430
	.4byte 0x08309E79

	.thumb
	.align 1, 0
	.global sub_08308C5C
	.thumb_func
sub_08308C5C:
	push {r4, r5, lr}
	adds r4, r0, #0
	adds r5, r4, #0
	adds r5, #100
	adds r0, r5, #0
	bl sub_08000704
	ldr r0, [pc, #84]
	adds r1, r4, #0
	movs r2, #1
	bl sub_08000D04
	lsls r0, r0, #24
	cmp r0, #0
	beq .L08308C94
	movs r0, #31
	bl sub_083189D0
	ldr r0, [pc, #64]
	adds r1, r4, #0
	adds r1, #226
	ldrb r1, [r1, #0]
	adds r0, r1, r0
	movs r1, #1
	strb r1, [r0, #0]
	adds r0, r4, #0
	bl sub_08309D50
.L08308C94:
	ldr r1, [r4, #52]
	asrs r1, r1, #8
	ldr r2, [r4, #56]
	asrs r2, r2, #8
	adds r0, r5, #0
	bl sub_083020A8
	lsls r0, r0, #24
	cmp r0, #0
	bne .L08308CB8
	adds r0, r4, #0
	bl sub_08309D50
	adds r0, r4, #0
	adds r0, #224
	ldrh r0, [r0, #0]
	bl sub_08316920
.L08308CB8:
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x0300250C
	.4byte 0x030028F0
