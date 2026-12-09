	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_08308FA0
	.thumb_func
sub_08308FA0:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	adds r4, r0, #0
	ldr r1, [pc, #80]
	ldr r0, [r1, #52]
	asrs r7, r0, #11
	ldr r0, [r1, #56]
	asrs r0, r0, #11
	mov ip, r0
	ldr r0, [r4, #52]
	mov r8, r0
	asrs r5, r0, #11
	ldr r1, [r4, #56]
	mov r9, r1
	asrs r6, r1, #11
	adds r1, r4, #0
	adds r1, #227
	adds r0, r4, #0
	adds r0, #228
	ldrb r2, [r0, #0]
	adds r0, #1
	ldrb r3, [r0, #0]
	ldrb r1, [r1, #0]
	subs r0, r5, r1
	cmp r7, r0
	blt .L08309014
	adds r0, r5, r2
	cmp r7, r0
	bgt .L08309014
	subs r0, r6, r3
	cmp ip, r0
	blt .L08309014
	cmp ip, r6
	bgt .L08309014
	adds r0, r4, #0
	adds r0, #226
	ldrb r1, [r0, #0]
	cmp r1, #0
	bne .L08309008
	ldr r0, [pc, #12]
	str r1, [r0, #0]
	ldr r0, [pc, #12]
	b .L08309012
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
	cmp r0, #244
	lsls r0, r0, #12
	cmp r0, #248
	lsls r0, r0, #12
.L08309008:
	ldr r0, [pc, #56]
	mov r1, r8
	str r1, [r0, #0]
	ldr r0, [pc, #56]
	mov r1, r9
.L08309012:
	str r1, [r0, #0]
.L08309014:
	ldr r0, [r4, #52]
	asrs r0, r0, #8
	ldr r1, [r4, #56]
	asrs r1, r1, #8
	bl sub_08302058
	lsls r0, r0, #24
	cmp r0, #0
	bne .L08309036
	adds r0, r4, #0
	adds r0, #224
	ldrh r0, [r0, #0]
	bl sub_08316920
	adds r0, r4, #0
	bl sub_08309D50
.L08309036:
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x030028F4
	.4byte 0x030028F8
