	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082E8E74
	.thumb_func
sub_082E8E74:
	push {r4, r5, r6, r7, lr}
	sub sp, #12
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #1
	beq .L082E8E8C
	ldrb r0, [r5, #7]
	strb r0, [r5, #8]
	adds r0, r5, #0
	adds r0, #100
	bl sub_080006AC
.L082E8E8C:
	adds r0, r5, #0
	bl sub_082E8B44
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082E8EAA
	movs r1, #26
	ldrsh r0, [r5, r1]
	cmp r0, #60
	ble .L082E8EAA
	adds r0, r5, #0
	movs r1, #2
	bl sub_082E8B98
	b .L082E8FE8
.L082E8EAA:
	ldr r0, [pc, #20]
	ldr r1, [r0, #52]
	ldr r0, [r5, #52]
	cmp r1, r0
	bge .L082E8EC4
	adds r0, r5, #0
	adds r0, #48
	movs r1, #1
	strb r1, [r0, #0]
	subs r1, #129
	b .L082E8ECE
	movs r5, #12
	lsls r0, r0, #12
.L082E8EC4:
	adds r0, r5, #0
	adds r0, #48
	movs r1, #0
	strb r1, [r0, #0]
	movs r1, #128
.L082E8ECE:
	str r1, [r5, #64]
	adds r7, r0, #0
	ldr r0, [pc, #80]
	ldr r4, [r5, #52]
	ldr r0, [r0, #52]
	subs r0, r4, r0
	cmp r0, #0
	bge .L082E8EE0
	negs r0, r0
.L082E8EE0:
	asrs r0, r0, #8
	cmp r0, #60
	ble .L082E8F36
	ldr r1, [r5, #56]
	ldr r2, [r5, #64]
	movs r3, #8
	negs r3, r3
	movs r0, #32
	negs r0, r0
	str r0, [sp, #0]
	movs r0, #8
	str r0, [sp, #4]
	subs r0, #24
	str r0, [sp, #8]
	adds r0, r4, #0
	bl sub_08000990
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082E8F10
	ldr r0, [r5, #52]
	ldr r1, [r5, #64]
	adds r0, r0, r1
	str r0, [r5, #52]
.L082E8F10:
	ldrb r2, [r7, #0]
	cmp r2, #1
	bne .L082E8F28
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #10
	bl sub_08000680
	b .L082E8F56
	movs r5, #12
	lsls r0, r0, #12
.L082E8F28:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #11
	bl sub_08000680
	b .L082E8F56
.L082E8F36:
	ldrb r0, [r7, #0]
	cmp r0, #1
	bne .L082E8F4A
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #8
	bl sub_08000680
	b .L082E8F56
.L082E8F4A:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #9
	bl sub_08000680
.L082E8F56:
	ldrb r0, [r7, #0]
	ldr r6, [pc, #88]
	cmp r0, #0
	bne .L082E8F62
	movs r6, #128
	lsls r6, r6, #6
.L082E8F62:
	ldr r0, [r5, #52]
	adds r0, r0, r6
	ldr r1, [r5, #56]
	movs r2, #1
	bl sub_08000A1C
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082E8FA2
	ldr r0, [r5, #52]
	adds r0, r0, r6
	ldr r1, [r5, #56]
	movs r2, #128
	lsls r2, r2, #4
	adds r1, r1, r2
	movs r2, #1
	bl sub_08000A1C
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082E8FA2
	ldr r0, [r5, #52]
	adds r0, r0, r6
	ldr r1, [r5, #56]
	ldr r2, [pc, #36]
	adds r1, r1, r2
	movs r2, #1
	bl sub_08000A1C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082E8FBC
.L082E8FA2:
	adds r0, r5, #0
	adds r0, #52
	adds r1, r5, #0
	adds r1, #56
	movs r2, #1
	bl sub_08000A70
	b .L082E8FE2
	movs r0, r0
	b .L082E8FB8
	.2byte 0xffff @ .raw
.L082E8FB8:
	.2byte 0xf800 @ .raw
	.2byte 0xffff @ .raw
.L082E8FBC:
	ldr r0, [r5, #52]
	ldr r1, [r5, #64]
	subs r0, r0, r1
	str r0, [r5, #52]
	ldrb r7, [r7, #0]
	cmp r7, #1
	bne .L082E8FD4
	adds r0, r4, #0
	movs r1, #8
	bl sub_08000680
	b .L082E8FDC
.L082E8FD4:
	adds r0, r4, #0
	movs r1, #9
	bl sub_08000680
.L082E8FDC:
	adds r0, r4, #0
	bl sub_080006AC
.L082E8FE2:
	adds r0, r4, #0
	bl sub_08000704
.L082E8FE8:
	ldrh r0, [r5, #26]
	adds r0, #1
	strh r0, [r5, #26]
	adds r0, r5, #0
	bl sub_082E8A9C
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082E9012
	adds r0, r5, #0
	bl sub_082E8B30
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082E9012
	adds r0, r5, #0
	movs r1, #4
	bl sub_082E8B98
.L082E9012:
	add sp, #12
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.2byte 0x0000

	.thumb
	.align 1, 0
	.global sub_082E901C
	.thumb_func
sub_082E901C:
	push {r4, r5, lr}
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #2
	beq .L082E903C
	ldrb r0, [r5, #7]
	movs r4, #0
	strb r0, [r5, #8]
	adds r0, r5, #0
	adds r0, #100
	bl sub_080006AC
	strh r4, [r5, #26]
	movs r0, #11
	bl sub_083189D0
.L082E903C:
	ldr r0, [pc, #16]
	ldr r1, [r0, #52]
	ldr r0, [r5, #52]
	cmp r1, r0
	bge .L082E9054
	adds r1, r5, #0
	adds r1, #48
	movs r0, #1
	b .L082E905A
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
.L082E9054:
	adds r1, r5, #0
	adds r1, #48
	movs r0, #0
.L082E905A:
	strb r0, [r1, #0]
	ldrb r0, [r1, #0]
	cmp r0, #0
	bne .L082E9070
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #7
	bl sub_08000680
	b .L082E907C
.L082E9070:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #6
	bl sub_08000680
.L082E907C:
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082E90A4
	adds r0, r5, #0
	adds r0, #226
	ldrb r0, [r0, #0]
	cmp r0, #1
	bne .L082E909C
	adds r0, r5, #0
	movs r1, #7
	bl sub_082E8B98
	b .L082E90A4
.L082E909C:
	adds r0, r5, #0
	movs r1, #1
	bl sub_082E8B98
.L082E90A4:
	adds r0, r4, #0
	bl sub_08000794
	cmp r0, #2
	bne .L082E90BE
	adds r0, r4, #0
	bl sub_08000798
	cmp r0, #0
	bne .L082E90BE
	ldr r0, [r5, #96]
	bl sub_082FB9D0
.L082E90BE:
	adds r0, r5, #0
	bl sub_082E8A9C
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082E90E2
	adds r0, r5, #0
	bl sub_082E8B30
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082E90E2
	adds r0, r5, #0
	movs r1, #4
	bl sub_082E8B98
.L082E90E2:
	pop {r4, r5}
	pop {r0}
	bx r0
