	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082F4ED0
	.thumb_func
sub_082F4ED0:
	push {r4, r5, r6, lr}
	sub sp, #12
	adds r4, r0, #0
	adds r5, r4, #0
	adds r5, #144
	ldr r0, [r5, #0]
	ldr r0, [r0, #16]
	ldr r6, [pc, #40]
	adds r1, r6, #0
	movs r2, #0
	bl sub_08000D04
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F4F44
	movs r3, #0
	ldr r0, [r5, #0]
	ldr r2, [r0, #16]
	adds r0, r2, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #1
	bne .L082F4F0C
	ldr r1, [r6, #52]
	ldr r0, [r2, #52]
	cmp r1, r0
	bge .L082F4F16
	b .L082F4F1A
	movs r5, #12
	lsls r0, r0, #12
.L082F4F0C:
	ldr r1, [r6, #52]
	ldr r0, [r2, #52]
	cmp r1, r0
	ble .L082F4F16
	movs r3, #1
.L082F4F16:
	cmp r3, #0
	beq .L082F4F44
.L082F4F1A:
	ldr r0, [pc, #96]
	ldr r2, [pc, #96]
	ldr r1, [pc, #100]
	ldrb r1, [r1, #0]
	lsls r1, r1, #1
	adds r1, r1, r2
	ldrh r2, [r1, #0]
	movs r1, #75
	str r1, [sp, #0]
	add r1, sp, #4
	movs r3, #1
	strb r3, [r1, #0]
	add r1, sp, #8
	strb r3, [r1, #0]
	movs r1, #1
	movs r3, #2
	bl sub_08306DD4
	adds r0, r4, #0
	bl sub_082F4B78
.L082F4F44:
	ldrh r0, [r4, #6]
	subs r0, #1
	strh r0, [r4, #6]
	lsls r0, r0, #16
	cmp r0, #0
	bne .L082F4F56
	adds r0, r4, #0
	bl sub_082F4B78
.L082F4F56:
	ldrb r0, [r4, #2]
	cmp r0, #0
	bne .L082F4F74
	ldr r0, [r4, #20]
	asrs r0, r0, #8
	ldr r1, [r4, #24]
	asrs r1, r1, #8
	bl sub_08302078
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F4F74
	movs r0, #40
	bl sub_083189D0
.L082F4F74:
	add sp, #12
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.4byte 0x0300250C
	.4byte 0x083D65D8
	.4byte 0x02007566
