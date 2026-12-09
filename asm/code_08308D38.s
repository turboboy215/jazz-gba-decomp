	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_08308D38
	.thumb_func
sub_08308D38:
	push {r4, r5, r6, lr}
	adds r4, r0, #0
	movs r6, #0
	movs r0, #15
	strb r0, [r4, #5]
	adds r1, r4, #0
	adds r1, #60
	movs r0, #44
	strb r0, [r1, #0]
	movs r2, #1
	strb r2, [r4, #2]
	strb r2, [r4, #3]
	ldr r0, [r4, #52]
	asrs r0, r0, #8
	movs r1, #8
	negs r1, r1
	ands r0, r1
	lsls r0, r0, #8
	str r0, [r4, #52]
	ldr r0, [r4, #56]
	asrs r0, r0, #8
	ands r0, r1
	lsls r0, r0, #8
	str r0, [r4, #56]
	adds r0, r4, #0
	adds r0, #46
	strb r2, [r0, #0]
	adds r0, #1
	strb r6, [r0, #0]
	adds r1, r4, #0
	adds r1, #212
	ldr r0, [pc, #40]
	str r0, [r1, #0]
	subs r1, #12
	ldr r0, [pc, #36]
	str r0, [r1, #0]
	adds r0, r4, #0
	adds r0, #226
	ldrb r5, [r0, #0]
	cmp r5, #0
	beq .L08308DAC
	cmp r5, #1
	bne .L08308DDE
	adds r0, #1
	ldrb r0, [r0, #0]
	bl sub_08001E18
	lsls r0, r0, #24
	cmp r0, #0
	beq .L08308DA8
	strh r6, [r4, #10]
	b .L08308DDE
	ldr r6, [sp, #484]
	lsrs r0, r6, #32
	ldrh r1, [r2, #50]
	lsrs r0, r6, #32
.L08308DA8:
	strh r5, [r4, #10]
	b .L08308DDE
.L08308DAC:
	ldr r0, [pc, #28]
	adds r1, r4, #0
	adds r1, #228
	ldrb r1, [r1, #0]
	adds r0, r1, r0
	ldrb r0, [r0, #0]
	cmp r0, #2
	bne .L08308DD0
	strh r2, [r4, #10]
	adds r0, r4, #0
	adds r0, #227
	ldrb r0, [r0, #0]
	movs r1, #0
	bl sub_08001DC8
	b .L08308DDE
	cmp r0, #240
	lsls r0, r0, #12
.L08308DD0:
	strh r5, [r4, #10]
	adds r0, r4, #0
	adds r0, #227
	ldrb r0, [r0, #0]
	movs r1, #1
	bl sub_08001DC8
.L08308DDE:
	ldr r0, [pc, #28]
	ldr r0, [r0, #0]
	subs r0, #20
	cmp r0, #3
	bhi .L08308E14
	adds r0, r4, #0
	adds r0, #229
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L08308E04
	adds r0, r4, #0
	adds r0, #100
	ldr r1, [pc, #8]
	b .L08308E24
	movs r0, r0
	subs r7, #12
	lsls r0, r0, #12
	ldrh r0, [r4, #14]
	lsrs r3, r1, #32
.L08308E04:
	adds r0, r4, #0
	adds r0, #100
	ldr r1, [pc, #4]
	ldrh r2, [r4, #10]
	adds r2, #2
	b .L08308E26
	ldrh r0, [r4, #14]
	lsrs r3, r1, #32
.L08308E14:
	adds r0, r4, #0
	adds r0, #229
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L08308E34
	adds r0, r4, #0
	adds r0, #100
	ldr r1, [pc, #12]
.L08308E24:
	ldrh r2, [r4, #10]
.L08308E26:
	movs r3, #0
	bl sub_080002E0
	b .L08308E44
	movs r0, r0
	ldr r0, [r0, #0]
	lsrs r3, r1, #32
.L08308E34:
	adds r0, r4, #0
	adds r0, #100
	ldr r1, [pc, #16]
	ldrh r2, [r4, #10]
	adds r2, #2
	movs r3, #0
	bl sub_080002E0
.L08308E44:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x080B6800

	.thumb
	.align 1, 0
	.global sub_08308E50
	.thumb_func
sub_08308E50:
	push {r4, r5, r6, r7, lr}
	adds r5, r0, #0
	adds r0, #229
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L08308E6A
	adds r4, r5, #0
	adds r4, #100
	ldrh r1, [r5, #10]
	adds r0, r4, #0
	bl sub_08000680
	b .L08308E78
.L08308E6A:
	adds r4, r5, #0
	adds r4, #100
	ldrh r1, [r5, #10]
	adds r1, #2
	adds r0, r4, #0
	bl sub_08000680
.L08308E78:
	adds r0, r4, #0
	bl sub_080006AC
	adds r0, r5, #0
	adds r0, #226
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L08308EEC
	adds r0, r5, #0
	adds r0, #227
	ldrb r2, [r0, #0]
	movs r1, #0
	ldrh r0, [r5, #10]
	cmp r0, #0
	bne .L08308E98
	movs r1, #1
.L08308E98:
	adds r0, r2, #0
	bl sub_08001DC8
	ldrh r0, [r5, #10]
	cmp r0, #0
	bne .L08308F2C
	ldr r7, [pc, #56]
	adds r6, r5, #0
	adds r6, #228
	ldrb r1, [r6, #0]
	adds r0, r1, r7
	ldrb r4, [r0, #0]
	cmp r4, #1
	bne .L08308F2C
	ldr r0, [pc, #44]
	adds r1, r5, #0
	movs r2, #1
	bl sub_08000D04
	lsls r0, r0, #24
	cmp r0, #0
	beq .L08308F2C
	ldrb r6, [r6, #0]
	adds r1, r6, r7
	movs r0, #2
	strb r0, [r1, #0]
	strh r4, [r5, #10]
	adds r1, r5, #0
	adds r1, #200
	ldr r0, [pc, #20]
	str r0, [r1, #0]
	movs r0, #28
	bl sub_083189D0
	b .L08308F2C
	movs r0, r0
	cmp r0, #240
	lsls r0, r0, #12
	movs r5, #12
	lsls r0, r0, #12
	ldrh r1, [r3, #58]
	lsrs r0, r6, #32
.L08308EEC:
	adds r4, r5, #0
	adds r4, #227
	ldrb r0, [r4, #0]
	bl sub_08001E18
	lsls r0, r0, #24
	cmp r0, #0
	beq .L08308F04
	ldrh r0, [r5, #10]
	adds r1, r0, #0
	cmp r1, #1
	beq .L08308F18
.L08308F04:
	ldrb r0, [r4, #0]
	bl sub_08001E18
	lsls r0, r0, #24
	cmp r0, #0
	bne .L08308F2C
	ldrh r0, [r5, #10]
	adds r1, r0, #0
	cmp r1, #0
	bne .L08308F2C
.L08308F18:
	movs r0, #1
	subs r0, r0, r1
	strh r0, [r5, #10]
	adds r1, r5, #0
	adds r1, #200
	ldr r0, [pc, #48]
	str r0, [r1, #0]
	movs r0, #28
	bl sub_083189D0
.L08308F2C:
	ldr r0, [r5, #52]
	asrs r0, r0, #8
	ldr r1, [r5, #56]
	asrs r1, r1, #8
	bl sub_08302078
	lsls r0, r0, #24
	cmp r0, #0
	bne .L08308F4E
	adds r0, r5, #0
	adds r0, #224
	ldrh r0, [r0, #0]
	bl sub_08316920
	adds r0, r5, #0
	bl sub_08309D50
.L08308F4E:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.4byte 0x08308F59
