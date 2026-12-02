	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082F9DB0
	.thumb_func
sub_082F9DB0:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	sub sp, #8
	adds r5, r0, #0
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082F9DD4
	adds r0, r5, #0
	bl sub_082F4B78
	b .L082F9F3A
.L082F9DD4:
	ldr r0, [r5, #20]
	ldr r1, [r5, #28]
	adds r0, r0, r1
	str r0, [r5, #20]
	ldr r0, [r5, #24]
	ldr r1, [r5, #32]
	adds r0, r0, r1
	str r0, [r5, #24]
	subs r1, #12
	str r1, [r5, #32]
	adds r0, r4, #0
	bl sub_08000794
	cmp r0, #11
	bne .L082F9DFC
	adds r0, r4, #0
	bl sub_08000798
	cmp r0, #0
	beq .L082F9E14
.L082F9DFC:
	ldrb r0, [r5, #14]
	cmp r0, #0
	bne .L082F9E0C
	ldr r0, [r5, #28]
	cmp r0, #0
	ble .L082F9E16
	subs r0, #4
	b .L082F9E14
.L082F9E0C:
	ldr r0, [r5, #28]
	cmp r0, #0
	bge .L082F9E16
	adds r0, #4
.L082F9E14:
	str r0, [r5, #28]
.L082F9E16:
	ldrh r0, [r5, #8]
	subs r0, #1
	strh r0, [r5, #8]
	lsls r0, r0, #16
	cmp r0, #0
	ble .L082F9E24
	b .L082F9F3A
.L082F9E24:
	movs r0, #6
	strh r0, [r5, #8]
	adds r6, r5, #0
	adds r6, #40
	adds r0, r6, #0
	bl sub_08000794
	mov r8, r6
	cmp r0, #10
	bls .L082F9E3A
	b .L082F9F3A
.L082F9E3A:
	bl sub_08003490
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F9ECE
	movs r7, #0
	movs r0, #144
	adds r0, r0, r5
	mov r9, r0
	adds r6, #108
	movs r2, #0
.L082F9E50:
	mov r1, r9
	ldr r0, [r1, #0]
	ldr r0, [r0, #16]
	ldrb r0, [r0, #0]
	cmp r7, r0
	beq .L082F9EC4
	ldr r0, [pc, #92]
	adds r4, r2, r0
	ldrb r0, [r4, #1]
	cmp r0, #0
	beq .L082F9EC4
	adds r0, r5, #0
	adds r1, r4, #0
	str r2, [sp, #4]
	bl sub_0800104C
	lsls r0, r0, #24
	ldr r2, [sp, #4]
	cmp r0, #0
	beq .L082F9EC4
	adds r1, r4, #0
	adds r1, #87
	ldrb r0, [r1, #0]
	cmp r0, #2
	bhi .L082F9EC4
	str r4, [r6, #0]
	ldrb r0, [r1, #0]
	adds r0, #1
	strb r0, [r1, #0]
	adds r1, r5, #0
	adds r1, #140
	ldr r0, [pc, #48]
	str r0, [r1, #0]
	ldr r0, [r6, #0]
	ldr r0, [r0, #52]
	asrs r0, r0, #8
	strh r0, [r5, #6]
	ldr r0, [r6, #0]
	ldr r0, [r0, #56]
	asrs r0, r0, #8
	strh r0, [r5, #8]
	mov r0, r8
	bl sub_080006AC
	ldr r0, [r6, #0]
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	beq .L082F9F28
	mov r0, r8
	movs r1, #2
	bl sub_08000680
	b .L082F9F3A
	movs r5, #12
	lsls r0, r0, #12
	ldr r7, [sp, #292]
	lsrs r7, r5, #32
.L082F9EC4:
	adds r2, #248
	adds r7, #1
	cmp r7, #3
	bls .L082F9E50
	b .L082F9F3A
.L082F9ECE:
	adds r0, r5, #0
	mov r1, sp
	bl sub_08001238
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082F9F3A
	ldr r0, [sp, #0]
	adds r1, r0, #0
	adds r1, #87
	ldrb r2, [r1, #0]
	cmp r2, #1
	bhi .L082F9F3A
	adds r4, r5, #0
	adds r4, #148
	str r0, [r4, #0]
	ldrb r0, [r1, #0]
	adds r0, #1
	strb r0, [r1, #0]
	adds r1, r5, #0
	adds r1, #140
	ldr r0, [pc, #40]
	str r0, [r1, #0]
	ldr r0, [r4, #0]
	ldr r0, [r0, #52]
	asrs r0, r0, #8
	strh r0, [r5, #6]
	ldr r0, [r4, #0]
	ldr r0, [r0, #56]
	asrs r0, r0, #8
	strh r0, [r5, #8]
	adds r0, r6, #0
	bl sub_080006AC
	ldr r0, [r4, #0]
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082F9F32
	adds r0, r6, #0
	b .L082F9F2A
	movs r0, r0
	ldr r7, [sp, #292]
	lsrs r7, r5, #32
.L082F9F28:
	mov r0, r8
.L082F9F2A:
	movs r1, #3
	bl sub_08000680
	b .L082F9F3A
.L082F9F32:
	adds r0, r6, #0
	movs r1, #2
	bl sub_08000680
.L082F9F3A:
	add sp, #8
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0

	.thumb
	.align 1, 0
	.global sub_082F9F48
	.thumb_func
sub_082F9F48:
	push {r4, r5, r6, r7, lr}
	sub sp, #12
	adds r5, r0, #0
	adds r6, r5, #0
	adds r6, #148
	ldr r0, [r6, #0]
	cmp r0, #0
	beq .L082F9F7A
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082F9F82
	ldr r0, [r6, #0]
	ldrb r1, [r0, #1]
	cmp r1, #1
	bne .L082F9F7A
	adds r1, r0, #0
	adds r1, #87
	ldrb r0, [r1, #0]
	subs r0, #1
	strb r0, [r1, #0]
.L082F9F7A:
	adds r0, r5, #0
	bl sub_082F4B78
	b .L082FA09C
.L082F9F82:
	ldr r0, [r6, #0]
	adds r1, r0, #0
	adds r1, #82
	movs r2, #0
	ldrsh r1, [r1, r2]
	lsls r1, r1, #8
	ldr r0, [r0, #56]
	adds r0, r0, r1
	ldr r1, [r5, #24]
	cmp r1, r0
	ble .L082F9F9E
	adds r0, r1, #0
	subs r0, #128
	str r0, [r5, #24]
.L082F9F9E:
	ldr r0, [r6, #0]
	adds r1, r0, #0
	adds r1, #82
	movs r3, #0
	ldrsh r1, [r1, r3]
	lsls r1, r1, #8
	ldr r0, [r0, #56]
	adds r0, r0, r1
	ldr r1, [r5, #24]
	cmp r1, r0
	bge .L082F9FBA
	adds r0, r1, #0
	adds r0, #128
	str r0, [r5, #24]
.L082F9FBA:
	ldr r2, [r6, #0]
	ldrb r0, [r2, #1]
	cmp r0, #1
	bne .L082FA08C
	ldr r0, [r2, #52]
	asrs r0, r0, #8
	movs r3, #6
	ldrsh r1, [r5, r3]
	subs r0, r0, r1
	lsls r0, r0, #8
	ldr r1, [r2, #56]
	asrs r1, r1, #8
	movs r3, #8
	ldrsh r2, [r5, r3]
	subs r1, r1, r2
	lsls r1, r1, #8
	ldr r2, [r5, #20]
	adds r2, r2, r0
	str r2, [r5, #20]
	ldr r0, [r5, #24]
	adds r0, r0, r1
	str r0, [r5, #24]
	ldr r1, [r6, #0]
	adds r0, r1, #0
	adds r0, #80
	movs r3, #0
	ldrsh r0, [r0, r3]
	lsls r0, r0, #8
	ldr r1, [r1, #52]
	adds r0, r1, r0
	cmp r2, r0
	ble .L082FA000
	adds r0, r2, #0
	subs r0, #128
	b .L082FA008
.L082FA000:
	cmp r2, r0
	bge .L082FA00A
	adds r0, r2, #0
	adds r0, #128
.L082FA008:
	str r0, [r5, #20]
.L082FA00A:
	adds r6, r5, #0
	adds r6, #148
	ldr r0, [r6, #0]
	ldr r0, [r0, #52]
	asrs r0, r0, #8
	movs r7, #0
	strh r0, [r5, #6]
	ldr r0, [r6, #0]
	ldr r0, [r0, #56]
	asrs r0, r0, #8
	strh r0, [r5, #8]
	adds r0, r4, #0
	bl sub_08000798
	cmp r0, #0
	bne .L082FA09C
	adds r0, r4, #0
	bl sub_08000794
	subs r0, #3
	cmp r0, #17
	bhi .L082FA09C
	movs r4, #2
	bl sub_08003490
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082FA074
	movs r4, #0
	ldr r0, [r6, #0]
	str r4, [sp, #0]
	add r1, sp, #4
	strb r7, [r1, #0]
	add r1, sp, #8
	strb r7, [r1, #0]
	movs r1, #2
	movs r2, #3
	movs r3, #2
	bl sub_08306DD4
	ldr r1, [pc, #20]
	ldr r0, [r6, #0]
	ldrb r0, [r0, #0]
	adds r1, r0, r1
	adds r0, r5, #0
	adds r0, #144
	ldr r0, [r0, #0]
	ldr r0, [r0, #16]
	ldrb r0, [r0, #0]
	strb r0, [r1, #0]
	b .L082FA09C
	ldr r4, [r5, r3]
	lsls r0, r0, #12
.L082FA074:
	ldr r0, [r6, #0]
	str r4, [sp, #0]
	add r1, sp, #4
	strb r7, [r1, #0]
	add r1, sp, #8
	strb r7, [r1, #0]
	movs r1, #2
	movs r2, #2
	movs r3, #2
	bl sub_08306DD4
	b .L082FA09C
.L082FA08C:
	adds r1, r2, #0
	adds r1, #87
	movs r0, #0
	strb r0, [r1, #0]
	str r0, [r6, #0]
	adds r0, r5, #0
	bl sub_082F4B78
.L082FA09C:
	add sp, #12
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
