	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082E9F28
	.thumb_func
sub_082E9F28:
	push {r4, r5, lr}
	sub sp, #12
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #9
	beq .L082E9F46
	ldrb r0, [r5, #7]
	strb r0, [r5, #8]
	adds r0, r5, #0
	adds r0, #100
	bl sub_080006AC
	movs r0, #15
	bl sub_083189D0
.L082E9F46:
	ldr r1, [r5, #68]
	movs r0, #1
	movs r2, #64
	bl sub_083170A0
	str r0, [r5, #68]
	ldr r1, [r5, #56]
	adds r4, r1, r0
	str r4, [r5, #56]
	ldr r2, [r5, #64]
	cmp r2, #0
	bge .L082E9F6E
	ldr r0, [r5, #52]
	movs r3, #75
	negs r3, r3
	movs r1, #32
	negs r1, r1
	str r1, [sp, #0]
	movs r1, #8
	b .L082E9F80
.L082E9F6E:
	cmp r2, #0
	ble .L082E9F9C
	ldr r0, [r5, #52]
	movs r3, #8
	negs r3, r3
	movs r1, #32
	negs r1, r1
	str r1, [sp, #0]
	movs r1, #75
.L082E9F80:
	str r1, [sp, #4]
	movs r1, #16
	negs r1, r1
	str r1, [sp, #8]
	adds r1, r4, #0
	bl sub_08000990
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082E9F9C
	ldr r0, [r5, #52]
	ldr r1, [r5, #64]
	adds r0, r0, r1
	str r0, [r5, #52]
.L082E9F9C:
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082E9FB4
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #11
	bl sub_08000680
	b .L082E9FC0
.L082E9FB4:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #10
	bl sub_08000680
.L082E9FC0:
	adds r0, r4, #0
	bl sub_080006C4
	ldr r0, [r5, #68]
	cmp r0, #0
	blt .L082E9FD4
	adds r0, r5, #0
	movs r1, #10
	bl sub_082E9620
.L082E9FD4:
	adds r0, r5, #0
	bl sub_082E952C
	add sp, #12
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000

	.thumb
	.align 1, 0
	.global sub_082E9FE4
	.thumb_func
sub_082E9FE4:
	push {r4, r5, lr}
	sub sp, #12
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #10
	beq .L082E9FFC
	ldrb r0, [r5, #7]
	strb r0, [r5, #8]
	adds r0, r5, #0
	adds r0, #100
	bl sub_080006AC
.L082E9FFC:
	ldr r1, [r5, #68]
	movs r0, #1
	movs r2, #64
	bl sub_083170A0
	str r0, [r5, #68]
	ldr r1, [r5, #56]
	adds r4, r1, r0
	str r4, [r5, #56]
	ldr r2, [r5, #64]
	cmp r2, #0
	bge .L082EA024
	ldr r0, [r5, #52]
	movs r3, #75
	negs r3, r3
	movs r1, #32
	negs r1, r1
	str r1, [sp, #0]
	movs r1, #8
	b .L082EA036
.L082EA024:
	cmp r2, #0
	ble .L082EA052
	ldr r0, [r5, #52]
	movs r3, #8
	negs r3, r3
	movs r1, #32
	negs r1, r1
	str r1, [sp, #0]
	movs r1, #75
.L082EA036:
	str r1, [sp, #4]
	movs r1, #16
	negs r1, r1
	str r1, [sp, #8]
	adds r1, r4, #0
	bl sub_08000990
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082EA052
	ldr r0, [r5, #52]
	ldr r1, [r5, #64]
	adds r0, r0, r1
	str r0, [r5, #52]
.L082EA052:
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082EA06A
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #7
	bl sub_08000680
	b .L082EA076
.L082EA06A:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #6
	bl sub_08000680
.L082EA076:
	adds r0, r4, #0
	bl sub_080006C4
	ldr r0, [r5, #52]
	ldr r1, [r5, #64]
	adds r0, r0, r1
	ldr r1, [r5, #56]
	movs r2, #1
	bl sub_08000A1C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082EA098
	adds r0, r5, #0
	movs r1, #11
	bl sub_082E9620
.L082EA098:
	adds r0, r5, #0
	bl sub_082E952C
	add sp, #12
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000
