	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082F7A2C
	.thumb_func
sub_082F7A2C:
	push {r4, lr}
	sub sp, #4
	adds r4, r0, #0
	mov r0, sp
	bl sub_082F4B44
	lsls r0, r0, #24
	lsrs r1, r0, #24
	cmp r1, #1
	beq .L082F7A42
	b .L082F7BF0
.L082F7A42:
	ldr r0, [sp, #0]
	adds r0, #144
	str r4, [r0, #0]
	ldr r0, [sp, #0]
	strb r1, [r0, #3]
	ldr r0, [sp, #0]
	strb r1, [r0, #4]
	ldr r1, [sp, #0]
	ldr r0, [r4, #16]
	adds r0, #48
	ldrb r0, [r0, #0]
	strb r0, [r1, #14]
	ldr r1, [sp, #0]
	ldr r0, [r4, #16]
	adds r0, #60
	ldrb r0, [r0, #0]
	subs r0, #1
	strb r0, [r1, #16]
	ldr r0, [sp, #0]
	adds r0, #140
	ldr r1, [pc, #76]
	str r1, [r0, #0]
	ldr r1, [sp, #0]
	ldrb r0, [r4, #2]
	strb r0, [r1, #1]
	ldr r1, [sp, #0]
	ldr r0, [r4, #16]
	ldr r0, [r0, #56]
	ldr r2, [pc, #64]
	adds r0, r0, r2
	str r0, [r1, #24]
	ldr r1, [sp, #0]
	ldr r0, [r4, #16]
	ldr r0, [r0, #52]
	movs r2, #128
	lsls r2, r2, #6
	adds r0, r0, r2
	str r0, [r1, #20]
	ldr r0, [r4, #16]
	adds r0, #100
	bl sub_08000794
	cmp r0, #0
	bne .L082F7AD0
	ldr r1, [sp, #0]
	ldr r0, [r4, #16]
	ldr r0, [r0, #56]
	ldr r2, [pc, #28]
	adds r0, r0, r2
	str r0, [r1, #24]
	ldr r1, [sp, #0]
	ldrb r0, [r1, #14]
	cmp r0, #0
	bne .L082F7AC4
	ldr r0, [r4, #16]
	ldr r0, [r0, #52]
	movs r2, #224
	lsls r2, r2, #5
	b .L082F7BAE
	ldrb r1, [r0, #16]
	lsrs r7, r5, #32
	b .L082F7AC0
	.2byte 0xffff @ .raw
.L082F7AC0:
	.2byte 0xe600 @ b.n 0x82f76c4
	.2byte 0xffff @ .raw
.L082F7AC4:
	ldr r0, [r4, #16]
	ldr r0, [r0, #52]
	ldr r2, [pc, #0]
	b .L082F7BAE
	.2byte 0xe400 @ b.n 0x82f72d0
	.2byte 0xffff @ .raw
.L082F7AD0:
	ldr r0, [r4, #16]
	adds r0, #100
	bl sub_08000794
	cmp r0, #1
	bne .L082F7B0C
	ldr r1, [sp, #0]
	ldr r0, [r4, #16]
	ldr r0, [r0, #56]
	ldr r2, [pc, #24]
	adds r0, r0, r2
	str r0, [r1, #24]
	ldr r1, [sp, #0]
	ldrb r0, [r1, #14]
	cmp r0, #0
	bne .L082F7B00
	ldr r0, [r4, #16]
	ldr r0, [r0, #52]
	movs r2, #180
	lsls r2, r2, #6
	b .L082F7BAE
	movs r0, r0
	bvs .L082F7B00
	.2byte 0xffff @ .raw
.L082F7B00:
	ldr r0, [r4, #16]
	ldr r0, [r0, #52]
	ldr r2, [pc, #0]
	b .L082F7BAE
	bcc .L082F7B0C
	.2byte 0xffff @ .raw
.L082F7B0C:
	ldr r0, [r4, #16]
	adds r0, #100
	bl sub_08000794
	cmp r0, #2
	bne .L082F7B48
	ldr r1, [sp, #0]
	ldr r0, [r4, #16]
	ldr r0, [r0, #56]
	ldr r2, [pc, #24]
	adds r0, r0, r2
	str r0, [r1, #24]
	ldr r1, [sp, #0]
	ldrb r0, [r1, #14]
	cmp r0, #0
	bne .L082F7B3C
	ldr r0, [r4, #16]
	ldr r0, [r0, #52]
	movs r2, #208
	lsls r2, r2, #6
	b .L082F7BAE
	movs r0, r0
	.2byte 0xc200 @ .raw stmia r2!, {}
	.2byte 0xffff @ .raw
.L082F7B3C:
	ldr r0, [r4, #16]
	ldr r0, [r0, #52]
	ldr r2, [pc, #0]
	b .L082F7BAE
	.2byte 0xcc00 @ .raw ldmia r4!, {}
	.2byte 0xffff @ .raw
.L082F7B48:
	ldr r0, [r4, #16]
	adds r0, #100
	bl sub_08000794
	cmp r0, #3
	beq .L082F7B84
	ldr r0, [r4, #16]
	adds r0, #100
	bl sub_08000794
	cmp r0, #4
	beq .L082F7B84
	ldr r0, [r4, #16]
	adds r0, #100
	bl sub_08000794
	cmp r0, #5
	beq .L082F7B84
	ldr r0, [r4, #16]
	adds r0, #100
	bl sub_08000794
	cmp r0, #6
	beq .L082F7B84
	ldr r0, [r4, #16]
	adds r0, #100
	bl sub_08000794
	cmp r0, #7
	bne .L082F7BB2
.L082F7B84:
	ldr r1, [sp, #0]
	ldr r0, [r4, #16]
	ldr r0, [r0, #56]
	ldr r2, [pc, #24]
	adds r0, r0, r2
	str r0, [r1, #24]
	ldr r1, [sp, #0]
	ldrb r0, [r1, #14]
	cmp r0, #0
	bne .L082F7BA8
	ldr r0, [r4, #16]
	ldr r0, [r0, #52]
	movs r2, #176
	lsls r2, r2, #6
	b .L082F7BAE
	movs r0, r0
	add r6, pc, #0
	.2byte 0xffff @ .raw
.L082F7BA8:
	ldr r0, [r4, #16]
	ldr r0, [r0, #52]
	ldr r2, [pc, #32]
.L082F7BAE:
	adds r0, r0, r2
	str r0, [r1, #20]
.L082F7BB2:
	ldr r1, [sp, #0]
	ldrb r0, [r1, #14]
	cmp r0, #0
	bne .L082F7BD8
	movs r0, #192
	lsls r0, r0, #1
	str r0, [r1, #28]
	ldr r0, [sp, #0]
	adds r0, #40
	ldr r1, [pc, #12]
	movs r2, #1
	movs r3, #0
	bl sub_080002E0
	b .L082F7BEA
	bmi .L082F7BD4
	.2byte 0xffff @ .raw
.L082F7BD4:
	add r3, pc, #832
	lsrs r7, r1, #32
.L082F7BD8:
	ldr r0, [pc, #28]
	str r0, [r1, #28]
	ldr r0, [sp, #0]
	adds r0, #40
	ldr r1, [pc, #24]
	movs r2, #0
	movs r3, #0
	bl sub_080002E0
.L082F7BEA:
	ldr r1, [sp, #0]
	movs r0, #0
	str r0, [r1, #32]
.L082F7BF0:
	add sp, #4
	pop {r4}
	pop {r0}
	bx r0
	.4byte 0xFFFFFE80
	.4byte 0x080FA3D0

	.thumb
	.align 1, 0
	.global sub_082F7C00
	.thumb_func
sub_082F7C00:
	push {r4, r5, r6, lr}
	adds r4, r0, #0
	adds r5, r4, #0
	adds r5, #40
	adds r0, r5, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082F7C1C
	adds r0, r4, #0
	bl sub_082F4B78
	b .L082F7CBE
.L082F7C1C:
	ldr r0, [r4, #20]
	ldr r1, [r4, #28]
	adds r0, r0, r1
	str r0, [r4, #20]
	ldr r0, [r4, #24]
	ldr r1, [r4, #32]
	adds r0, r0, r1
	str r0, [r4, #24]
	subs r1, #12
	str r1, [r4, #32]
	adds r0, r5, #0
	bl sub_08000794
	cmp r0, #11
	bne .L082F7C44
	adds r0, r5, #0
	bl sub_08000798
	cmp r0, #0
	beq .L082F7C5C
.L082F7C44:
	ldrb r0, [r4, #14]
	cmp r0, #0
	bne .L082F7C54
	ldr r0, [r4, #28]
	cmp r0, #0
	ble .L082F7C5E
	subs r0, #4
	b .L082F7C5C
.L082F7C54:
	ldr r0, [r4, #28]
	cmp r0, #0
	bge .L082F7C5E
	adds r0, #4
.L082F7C5C:
	str r0, [r4, #28]
.L082F7C5E:
	adds r6, r4, #0
	adds r6, #40
	adds r0, r6, #0
	bl sub_08000794
	cmp r0, #10
	bhi .L082F7CBE
	ldr r5, [pc, #84]
	ldrb r0, [r5, #1]
	cmp r0, #0
	beq .L082F7CBE
	adds r0, r4, #0
	adds r1, r5, #0
	bl sub_0800104C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F7CBE
	adds r3, r5, #0
	adds r3, #87
	ldrb r1, [r3, #0]
	cmp r1, #2
	bhi .L082F7CBE
	adds r2, r4, #0
	adds r2, #148
	ldr r0, [r2, #0]
	adds r0, #60
	ldrb r0, [r0, #0]
	subs r0, #1
	strb r0, [r4, #16]
	str r5, [r2, #0]
	adds r0, r1, #1
	strb r0, [r3, #0]
	adds r1, r4, #0
	adds r1, #140
	ldr r0, [pc, #32]
	str r0, [r1, #0]
	ldr r0, [r2, #0]
	ldr r0, [r0, #52]
	asrs r0, r0, #8
	strh r0, [r4, #6]
	ldr r0, [r2, #0]
	ldr r0, [r0, #56]
	asrs r0, r0, #8
	strh r0, [r4, #8]
	adds r0, r6, #0
	bl sub_080006AC
.L082F7CBE:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.4byte 0x0300250C
	.4byte 0x082F7CCD
