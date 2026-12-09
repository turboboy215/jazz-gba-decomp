	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_08307D04
	.thumb_func
sub_08307D04:
	push {r4, r5, lr}
	adds r4, r0, #0
	movs r0, #2
	strb r0, [r4, #5]
	adds r1, r4, #0
	adds r1, #60
	movs r0, #42
	strb r0, [r1, #0]
	movs r0, #1
	strb r0, [r4, #2]
	strb r0, [r4, #3]
	subs r1, #14
	strb r0, [r1, #0]
	ldr r0, [pc, #16]
	ldr r0, [r0, #0]
	cmp r0, #21
	bhi .L08307D4C
	lsls r0, r0, #2
	ldr r1, [pc, #8]
	adds r0, r0, r1
	ldr r0, [r0, #0]
	mov pc, r0
	subs r7, #12
	lsls r0, r0, #12
	add r7, sp, #896
	lsrs r5, r7, #32
	movs r2, #3
	b .L08307D4E
	movs r2, #5
	b .L08307D4E
	movs r2, #4
	b .L08307D4E
	movs r2, #1
	b .L08307D4E
	movs r2, #6
	b .L08307D4E
.L08307D4C:
	movs r2, #0
.L08307D4E:
	adds r0, r4, #0
	adds r0, #100
	ldr r1, [pc, #56]
	movs r3, #0
	bl sub_080002E0
	adds r1, r4, #0
	adds r1, #220
	ldr r0, [pc, #48]
	str r0, [r1, #0]
	subs r1, #8
	ldr r0, [pc, #44]
	str r0, [r1, #0]
	adds r2, r4, #0
	adds r2, #200
	ldr r1, [pc, #40]
	adds r3, r4, #0
	adds r3, #226
	ldrb r5, [r3, #0]
	lsls r0, r5, #2
	adds r0, r0, r1
	ldr r0, [r0, #0]
	str r0, [r2, #0]
	ldrb r0, [r3, #0]
	cmp r0, #4
	bhi .L08307DFA
	lsls r0, r0, #2
	ldr r1, [pc, #20]
	adds r0, r0, r1
	ldr r0, [r0, #0]
	mov pc, r0
	add r3, pc, #576
	lsrs r3, r1, #32
	ldrb r5, [r3, #11]
	lsrs r0, r6, #32
	ldr r6, [sp, #484]
	lsrs r0, r6, #32
	sub sp, #480
	lsrs r5, r7, #32
	add sp, #224
	lsrs r5, r7, #32
	adds r0, r4, #0
	adds r0, #227
	ldrb r0, [r0, #0]
	lsls r0, r0, #24
	asrs r0, r0, #24
	lsls r0, r0, #2
	str r0, [r4, #64]
	adds r0, r4, #0
	adds r0, #228
	ldrb r0, [r0, #0]
	lsls r0, r0, #24
	asrs r0, r0, #24
	lsls r0, r0, #2
	str r0, [r4, #68]
	adds r0, r4, #0
	adds r0, #229
	ldrb r0, [r0, #0]
	lsls r0, r0, #6
	strh r0, [r4, #26]
	b .L08307DFA
	movs r0, #0
	strh r0, [r4, #26]
	ldr r1, [pc, #20]
	adds r0, r4, #0
	adds r0, #228
	ldrb r0, [r0, #0]
	lsls r0, r0, #2
	adds r0, r0, r1
	ldr r0, [r0, #0]
	ldr r0, [r0, #4]
	ldrh r0, [r0, #0]
	strh r0, [r4, #28]
	b .L08307DFA
	movs r0, r0
	ldr r0, [r0, r5]
	lsls r0, r0, #12
	movs r0, #0
	strh r0, [r4, #26]
	strh r0, [r4, #28]
	ldr r0, [r4, #52]
	asrs r0, r0, #8
	strh r0, [r4, #10]
	ldr r0, [r4, #56]
	asrs r0, r0, #8
	strh r0, [r4, #12]
.L08307DFA:
	pop {r4, r5}
	pop {r0}
	bx r0
