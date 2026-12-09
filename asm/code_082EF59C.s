	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082EF59C
	.thumb_func
sub_082EF59C:
	push {r4, r5, r6, r7, lr}
	sub sp, #4
	adds r5, r0, #0
	adds r6, r1, #0
	adds r7, r3, #0
	lsls r2, r2, #24
	lsrs r4, r2, #24
	mov r0, sp
	bl sub_082EA29C
	lsls r0, r0, #24
	lsrs r1, r0, #24
	cmp r1, #1
	bne .L082EF5F0
	ldr r0, [sp, #0]
	strb r1, [r0, #1]
	ldr r0, [sp, #0]
	str r5, [r0, #52]
	ldr r0, [sp, #0]
	str r6, [r0, #56]
	cmp r4, #0
	bne .L082EF5CE
	ldr r0, [sp, #0]
	adds r0, #227
	b .L082EF5D4
.L082EF5CE:
	ldr r0, [sp, #0]
	adds r0, #227
	movs r1, #0
.L082EF5D4:
	strb r1, [r0, #0]
	ldr r0, [sp, #0]
	adds r0, #229
	movs r1, #0
	strb r1, [r0, #0]
	ldr r0, [sp, #0]
	adds r1, r7, #0
	adds r1, #228
	ldrb r1, [r1, #0]
	adds r0, #228
	strb r1, [r0, #0]
	ldr r0, [sp, #0]
	bl sub_082ED478
.L082EF5F0:
	add sp, #4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
