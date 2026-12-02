	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082E8B44
	.thumb_func
sub_082E8B44:
	push {r4, r5, lr}
	adds r2, r0, #0
	ldr r4, [pc, #44]
	ldr r3, [r2, #56]
	movs r1, #128
	lsls r1, r1, #5
	adds r0, r3, r1
	ldr r1, [r4, #56]
	cmp r1, r0
	bge .L082E8B90
	ldr r5, [pc, #32]
	adds r0, r3, r5
	cmp r1, r0
	ble .L082E8B90
	adds r0, r2, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082E8B80
	movs r3, #0
	ldr r1, [r4, #52]
	ldr r0, [r2, #52]
	cmp r1, r0
	ble .L082E8B8C
	b .L082E8B8A
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
	.2byte 0xc000 @ .raw stmia r0!, {}
	.2byte 0xffff @ .raw
.L082E8B80:
	movs r3, #0
	ldr r1, [r4, #52]
	ldr r0, [r2, #52]
	cmp r1, r0
	bge .L082E8B8C
.L082E8B8A:
	movs r3, #1
.L082E8B8C:
	adds r0, r3, #0
	b .L082E8B92
.L082E8B90:
	movs r0, #0
.L082E8B92:
	pop {r4, r5}
	pop {r1}
	bx r1
