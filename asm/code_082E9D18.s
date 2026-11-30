	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082E9D18
	.thumb_func
sub_082E9D18:
	push {r4, r5, lr}
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #5
	beq .L082E9D32
	ldrb r0, [r5, #7]
	movs r4, #0
	strb r0, [r5, #8]
	adds r0, r5, #0
	adds r0, #100
	bl sub_080006AC
	strh r4, [r5, #30]
.L082E9D32:
	movs r0, #54
	bl sub_0831683C
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082E9D44
	movs r0, #54
	bl sub_083189D0
.L082E9D44:
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082E9D5C
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #13
	bl sub_08000680
	b .L082E9D68
.L082E9D5C:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #12
	bl sub_08000680
.L082E9D68:
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082E9D92
	ldrh r0, [r5, #30]
	adds r0, #1
	strh r0, [r5, #30]
	lsls r0, r0, #16
	asrs r0, r0, #16
	cmp r0, #4
	ble .L082E9D8C
	adds r0, r5, #0
	movs r1, #1
	bl sub_082E9620
	b .L082E9D92
.L082E9D8C:
	adds r0, r4, #0
	bl sub_080006AC
.L082E9D92:
	adds r0, r5, #0
	bl sub_082E952C
	cmp r0, #1
	bne .L082E9DAE
	adds r0, r5, #0
	bl sub_082E960C
	cmp r0, #1
	bne .L082E9DAE
	adds r0, r5, #0
	movs r1, #15
	bl sub_082E9620
.L082E9DAE:
	pop {r4, r5}
	pop {r0}
	bx r0

	.thumb
	.align 1, 0
	.global sub_082E9DB4
	.thumb_func
sub_082E9DB4:
	push {r4, r5, lr}
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #6
	beq .L082E9DD0
	ldrb r0, [r5, #7]
	strb r0, [r5, #8]
	adds r0, r5, #0
	adds r0, #100
	bl sub_080006AC
	movs r0, #53
	bl sub_083189D0
.L082E9DD0:
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082E9DE8
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #3
	bl sub_08000680
	b .L082E9DF4
.L082E9DE8:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #2
	bl sub_08000680
.L082E9DF4:
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082E9E08
	adds r0, r5, #0
	movs r1, #7
	bl sub_082E9620
.L082E9E08:
	adds r0, r5, #0
	bl sub_082E952C
	cmp r0, #1
	bne .L082E9E24
	adds r0, r5, #0
	bl sub_082E960C
	cmp r0, #1
	bne .L082E9E24
	adds r0, r5, #0
	movs r1, #15
	bl sub_082E9620
.L082E9E24:
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000

	.thumb
	.align 1, 0
	.global sub_082E9E2C
	.thumb_func
sub_082E9E2C:
	push {r4, r5, lr}
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #7
	beq .L082E9E46
	ldrb r0, [r5, #7]
	movs r4, #0
	strb r0, [r5, #8]
	adds r0, r5, #0
	adds r0, #100
	bl sub_080006AC
	strh r4, [r5, #30]
.L082E9E46:
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082E9E5E
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #15
	bl sub_08000680
	b .L082E9E6A
.L082E9E5E:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #14
	bl sub_08000680
.L082E9E6A:
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082E9E94
	ldrh r0, [r5, #30]
	adds r0, #1
	strh r0, [r5, #30]
	lsls r0, r0, #16
	asrs r0, r0, #16
	cmp r0, #4
	ble .L082E9E8E
	adds r0, r5, #0
	movs r1, #8
	bl sub_082E9620
	b .L082E9E94
.L082E9E8E:
	adds r0, r4, #0
	bl sub_080006AC
.L082E9E94:
	adds r0, r5, #0
	bl sub_082E952C
	cmp r0, #1
	bne .L082E9EB0
	adds r0, r5, #0
	bl sub_082E960C
	cmp r0, #1
	bne .L082E9EB0
	adds r0, r5, #0
	movs r1, #15
	bl sub_082E9620
.L082E9EB0:
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000

	.thumb
	.align 1, 0
	.global sub_082E9EB8
	.thumb_func
sub_082E9EB8:
	push {r4, r5, lr}
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #8
	beq .L082E9ECE
	ldrb r0, [r5, #7]
	strb r0, [r5, #8]
	adds r0, r5, #0
	adds r0, #100
	bl sub_080006AC
.L082E9ECE:
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082E9EE6
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #27
	bl sub_08000680
	b .L082E9EF2
.L082E9EE6:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #26
	bl sub_08000680
.L082E9EF2:
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082E9F06
	adds r0, r5, #0
	movs r1, #1
	bl sub_082E9620
.L082E9F06:
	adds r0, r5, #0
	bl sub_082E952C
	cmp r0, #1
	bne .L082E9F22
	adds r0, r5, #0
	bl sub_082E960C
	cmp r0, #1
	bne .L082E9F22
	adds r0, r5, #0
	movs r1, #15
	bl sub_082E9620
.L082E9F22:
	pop {r4, r5}
	pop {r0}
	bx r0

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

	.thumb
	.align 1, 0
	.global sub_082EA0A8
	.thumb_func
sub_082EA0A8:
	push {r4, r5, lr}
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #11
	beq .L082EA0BE
	ldrb r0, [r5, #7]
	strb r0, [r5, #8]
	adds r0, r5, #0
	adds r0, #100
	bl sub_080006AC
.L082EA0BE:
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082EA0D6
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #9
	bl sub_08000680
	b .L082EA0E2
.L082EA0D6:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #8
	bl sub_08000680
.L082EA0E2:
	adds r0, r5, #0
	adds r0, #52
	adds r1, r5, #0
	adds r1, #56
	movs r2, #1
	bl sub_08000A70
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082EA104
	adds r0, r5, #0
	movs r1, #1
	bl sub_082E9620
.L082EA104:
	adds r0, r5, #0
	bl sub_082E952C
	cmp r0, #1
	bne .L082EA120
	adds r0, r5, #0
	bl sub_082E960C
	cmp r0, #1
	bne .L082EA120
	adds r0, r5, #0
	movs r1, #15
	bl sub_082E9620
.L082EA120:
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000
