	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_08307F0C
	.thumb_func
sub_08307F0C:
	push {r4, r5, lr}
	sub sp, #4
	adds r5, r0, #0
	adds r0, #100
	bl sub_08000704
	adds r0, r5, #0
	bl sub_08307E84
	ldr r0, [r5, #52]
	ldr r1, [r5, #64]
	adds r0, r0, r1
	str r0, [r5, #52]
	ldr r0, [r5, #56]
	ldr r2, [r5, #68]
	adds r0, r0, r2
	str r0, [r5, #56]
	adds r0, r5, #0
	bl sub_08307EC0
	ldrh r1, [r5, #26]
	movs r2, #26
	ldrsh r0, [r5, r2]
	cmp r0, #0
	ble .L08307F42
	subs r0, r1, #1
	b .L08307F5A
.L08307F42:
	ldr r0, [r5, #64]
	negs r0, r0
	str r0, [r5, #64]
	ldr r0, [r5, #68]
	negs r0, r0
	str r0, [r5, #68]
	adds r1, r5, #0
	adds r1, #229
	ldrb r2, [r1, #0]
	lsls r0, r2, #4
	subs r0, r0, r2
	lsls r0, r0, #2
.L08307F5A:
	strh r0, [r5, #26]
	ldr r0, [r5, #52]
	asrs r0, r0, #8
	ldr r1, [r5, #56]
	asrs r1, r1, #8
	ldr r3, [pc, #48]
	ldr r2, [r3, #52]
	asrs r2, r2, #8
	ldr r3, [r3, #56]
	asrs r3, r3, #8
	movs r4, #180
	lsls r4, r4, #2
	str r4, [sp, #0]
	bl sub_08000BB4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L08307F8E
	adds r0, r5, #0
	adds r0, #224
	ldrh r0, [r0, #0]
	bl sub_08316920
	adds r0, r5, #0
	bl sub_08309D50
.L08307F8E:
	add sp, #4
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x0300250C

	.thumb
	.align 1, 0
	.global sub_08307F9C
	.thumb_func
sub_08307F9C:
	push {r4, r5, r6, lr}
	adds r5, r0, #0
	adds r0, #100
	bl sub_08000704
	movs r4, #0
	str r4, [r5, #64]
	str r4, [r5, #68]
	adds r0, r5, #0
	bl sub_08307E84
	adds r0, r5, #0
	adds r0, #216
	ldr r0, [r0, #0]
	cmp r0, #43
	beq .L0830806A
	adds r0, r5, #0
	adds r0, #227
	ldrb r0, [r0, #0]
	bl sub_08001E18
	lsls r0, r0, #24
	lsrs r0, r0, #24
	adds r2, r5, #0
	adds r2, #229
	ldrb r3, [r2, #0]
	negs r1, r3
	orrs r1, r3
	lsrs r1, r1, #31
	cmp r0, r1
	bne .L0830806A
	ldrh r6, [r5, #28]
	movs r1, #28
	ldrsh r0, [r5, r1]
	cmp r0, #0
	ble .L08308030
	ldr r4, [pc, #68]
	adds r3, r5, #0
	adds r3, #228
	ldrb r2, [r3, #0]
	lsls r0, r2, #2
	adds r0, r0, r4
	ldr r0, [r0, #0]
	movs r2, #26
	ldrsh r1, [r5, r2]
	ldr r2, [r0, #4]
	lsls r0, r1, #1
	adds r0, r0, r1
	lsls r0, r0, #2
	adds r0, r0, r2
	ldr r1, [r0, #4]
	str r1, [r5, #64]
	ldr r0, [r5, #52]
	adds r0, r0, r1
	str r0, [r5, #52]
	ldrb r3, [r3, #0]
	lsls r0, r3, #2
	adds r0, r0, r4
	ldr r0, [r0, #0]
	movs r3, #26
	ldrsh r1, [r5, r3]
	ldr r2, [r0, #4]
	lsls r0, r1, #1
	adds r0, r0, r1
	lsls r0, r0, #2
	adds r0, r0, r2
	ldr r1, [r5, #56]
	ldr r0, [r0, #8]
	adds r1, r1, r0
	str r1, [r5, #56]
	subs r0, r6, #1
	b .L08308068
	ldr r0, [r0, r5]
	lsls r0, r0, #12
.L08308030:
	ldrh r0, [r5, #26]
	adds r0, #1
	strh r0, [r5, #26]
	movs r6, #26
	ldrsh r1, [r5, r6]
	ldr r3, [pc, #60]
	adds r2, r5, #0
	adds r2, #228
	ldrb r6, [r2, #0]
	lsls r0, r6, #2
	adds r0, r0, r3
	ldr r0, [r0, #0]
	ldrb r0, [r0, #0]
	cmp r1, r0
	blt .L08308050
	strh r4, [r5, #26]
.L08308050:
	ldrb r2, [r2, #0]
	lsls r0, r2, #2
	adds r0, r0, r3
	ldr r0, [r0, #0]
	movs r2, #26
	ldrsh r1, [r5, r2]
	ldr r2, [r0, #4]
	lsls r0, r1, #1
	adds r0, r0, r1
	lsls r0, r0, #2
	adds r0, r0, r2
	ldrh r0, [r0, #0]
.L08308068:
	strh r0, [r5, #28]
.L0830806A:
	ldr r1, [r5, #64]
	adds r0, r5, #0
	bl sub_08307EC0
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.4byte 0x03005940

	.thumb
	.align 1, 0
	.global sub_0830807C
	.thumb_func
sub_0830807C:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	adds r7, r0, #0
	ldr r0, [r7, #52]
	mov r8, r0
	adds r0, r7, #0
	adds r0, #100
	bl sub_08000704
	movs r0, #0
	str r0, [r7, #64]
	str r0, [r7, #68]
	adds r0, r7, #0
	bl sub_08307E84
	adds r0, r7, #0
	adds r0, #216
	ldr r0, [r0, #0]
	cmp r0, #43
	beq .L08308112
	ldrh r1, [r7, #10]
	lsls r4, r1, #8
	adds r6, r7, #0
	adds r6, #227
	ldrb r2, [r6, #0]
	lsls r3, r2, #3
	ldr r2, [pc, #112]
	ldrh r5, [r7, #26]
	ldr r1, [pc, #112]
	adds r0, r1, #0
	ands r0, r5
	lsls r0, r0, #1
	adds r0, r0, r2
	movs r2, #0
	ldrsh r0, [r0, r2]
	muls r0, r3
	asrs r0, r0, #7
	adds r4, r4, r0
	str r4, [r7, #52]
	ldrh r0, [r7, #12]
	lsls r2, r0, #8
	ldrb r6, [r6, #0]
	lsls r6, r6, #3
	mov ip, r6
	ldr r0, [pc, #84]
	ldrh r3, [r7, #28]
	ands r1, r3
	lsls r1, r1, #1
	adds r1, r1, r0
	movs r6, #0
	ldrsh r0, [r1, r6]
	mov r1, ip
	muls r1, r0
	adds r0, r1, #0
	asrs r0, r0, #7
	adds r2, r2, r0
	str r2, [r7, #56]
	adds r0, r7, #0
	adds r0, #228
	ldrb r0, [r0, #0]
	lsls r0, r0, #24
	asrs r0, r0, #24
	subs r5, r5, r0
	strh r5, [r7, #26]
	adds r0, r7, #0
	adds r0, #229
	ldrb r0, [r0, #0]
	lsls r0, r0, #24
	asrs r0, r0, #24
	subs r3, r3, r0
	strh r3, [r7, #28]
	mov r2, r8
	subs r4, r4, r2
	str r4, [r7, #64]
.L08308112:
	ldr r1, [r7, #64]
	adds r0, r7, #0
	bl sub_08307EC0
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.4byte 0x083D532C
	.4byte 0x000003FF
	.4byte 0x083D5B2C

	.thumb
	.align 1, 0
	.global sub_08308130
	.thumb_func
sub_08308130:
	push {r4, r5, lr}
	sub sp, #4
	adds r5, r0, #0
	adds r0, #227
	ldrb r0, [r0, #0]
	bl sub_08001E18
	lsls r0, r0, #24
	lsrs r1, r0, #24
	cmp r1, #0
	beq .L08308162
	movs r0, #1
	strb r0, [r5, #3]
	adds r0, r5, #0
	adds r0, #100
	bl sub_08000704
	adds r0, r5, #0
	bl sub_08307E84
	adds r0, r5, #0
	movs r1, #0
	bl sub_08307EC0
	b .L08308172
.L08308162:
	ldr r0, [pc, #72]
	adds r2, r0, #0
	adds r2, #204
	ldr r0, [r2, #0]
	cmp r0, r5
	bne .L08308170
	str r1, [r2, #0]
.L08308170:
	strb r1, [r5, #3]
.L08308172:
	ldr r0, [r5, #52]
	asrs r0, r0, #8
	ldr r1, [r5, #56]
	asrs r1, r1, #8
	ldr r3, [pc, #48]
	ldr r2, [r3, #52]
	asrs r2, r2, #8
	ldr r3, [r3, #56]
	asrs r3, r3, #8
	movs r4, #180
	lsls r4, r4, #2
	str r4, [sp, #0]
	bl sub_08000BB4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L083081A4
	adds r0, r5, #0
	adds r0, #224
	ldrh r0, [r0, #0]
	bl sub_08316920
	adds r0, r5, #0
	bl sub_08309D50
.L083081A4:
	add sp, #4
	pop {r4, r5}
	pop {r0}
	bx r0
	.4byte 0x0300250C
