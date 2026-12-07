	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082F0608
	.thumb_func
sub_082F0608:
	push {r4, r5, r6, lr}
	adds r4, r0, #0
	adds r6, r1, #0
	lsls r3, r3, #24
	cmp r3, #0
	beq .L082F0622
	ldrh r1, [r4, #32]
	movs r3, #32
	ldrsh r0, [r4, r3]
	cmp r0, #0
	ble .L082F0622
	subs r0, r1, #1
	b .L082F065A
.L082F0622:
	adds r0, r4, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #1
	bne .L082F0638
	ldr r5, [pc, #4]
	ldr r0, [r4, #52]
	ldr r1, [r5, #52]
	b .L082F063E
	movs r5, #12
	lsls r0, r0, #12
.L082F0638:
	ldr r5, [pc, #36]
	ldr r0, [r5, #52]
	ldr r1, [r4, #52]
.L082F063E:
	subs r0, r0, r1
	lsls r1, r6, #8
	cmp r0, r1
	bge .L082F0664
	lsls r2, r2, #8
	ldr r3, [r4, #56]
	subs r0, r3, r2
	ldr r1, [r5, #56]
	cmp r1, r0
	ble .L082F0664
	adds r0, r3, r2
	cmp r1, r0
	bge .L082F0664
	movs r0, #180
.L082F065A:
	strh r0, [r4, #32]
	movs r0, #1
	b .L082F0666
	movs r5, #12
	lsls r0, r0, #12
.L082F0664:
	movs r0, #0
.L082F0666:
	pop {r4, r5, r6}
	pop {r1}
	bx r1
