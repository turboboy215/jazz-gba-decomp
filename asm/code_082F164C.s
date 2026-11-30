	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082F164C
	.thumb_func
sub_082F164C:
	push {r4, r5, lr}
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #13
	beq .L082F1684
	ldrb r0, [r5, #7]
	strb r0, [r5, #8]
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082F1672
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #31
	bl sub_08000680
	b .L082F167E
.L082F1672:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #30
	bl sub_08000680
.L082F167E:
	adds r0, r4, #0
	bl sub_080006AC
.L082F1684:
	adds r0, r5, #0
	adds r0, #216
	ldr r0, [r0, #0]
	subs r0, #7
	cmp r0, #1
	bls .L082F16AA
	movs r1, #36
	ldrsh r0, [r5, r1]
	cmp r0, #0
	ble .L082F16A2
	adds r0, r5, #0
	movs r1, #15
	bl sub_082F0880
	b .L082F16AA
.L082F16A2:
	adds r0, r5, #0
	movs r1, #16
	bl sub_082F0880
.L082F16AA:
	ldr r0, [r5, #52]
	ldr r1, [r5, #56]
	movs r2, #1
	bl sub_08000A1C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F16CC
	adds r0, r5, #0
	adds r0, #52
	adds r1, r5, #0
	adds r1, #56
	movs r2, #1
	bl sub_08000A70
	movs r0, #0
	str r0, [r5, #68]
.L082F16CC:
	adds r0, r5, #0
	bl sub_082F066C
	adds r0, r5, #0
	bl sub_082F086C
	cmp r0, #1
	bne .L082F16E4
	adds r0, r5, #0
	movs r1, #5
	bl sub_082F0880
.L082F16E4:
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000
