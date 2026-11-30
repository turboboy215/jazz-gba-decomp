	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082F12E8
	.thumb_func
sub_082F12E8:
	push {r4, r5, lr}
	sub sp, #12
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #8
	beq .L082F1300
	ldrb r0, [r5, #7]
	strb r0, [r5, #8]
	adds r0, r5, #0
	adds r0, #100
	bl sub_080006AC
.L082F1300:
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082F131A
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #21
	bl sub_08000680
	movs r0, #128
	b .L082F132A
.L082F131A:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #20
	bl sub_08000680
	movs r0, #128
	negs r0, r0
.L082F132A:
	str r0, [r5, #64]
	adds r0, r4, #0
	bl sub_08000704
	ldr r0, [r5, #52]
	ldr r1, [r5, #56]
	ldr r2, [r5, #64]
	movs r3, #16
	negs r3, r3
	movs r4, #32
	negs r4, r4
	str r4, [sp, #0]
	movs r4, #16
	str r4, [sp, #4]
	str r3, [sp, #8]
	bl sub_08000990
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082F135A
	ldr r0, [r5, #52]
	ldr r1, [r5, #64]
	adds r0, r0, r1
	str r0, [r5, #52]
.L082F135A:
	ldr r0, [r5, #52]
	ldr r1, [r5, #56]
	movs r2, #1
	bl sub_08000A1C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F137E
	adds r0, r5, #0
	adds r0, #52
	adds r1, r5, #0
	adds r1, #56
	movs r2, #1
	bl sub_08000A70
	movs r0, #0
	str r0, [r5, #68]
	b .L082F1386
.L082F137E:
	ldr r0, [r5, #52]
	ldr r1, [r5, #64]
	subs r0, r0, r1
	str r0, [r5, #52]
.L082F1386:
	adds r0, r5, #0
	adds r0, #216
	ldr r0, [r0, #0]
	subs r0, #1
	cmp r0, #1
	bls .L082F139A
	adds r0, r5, #0
	movs r1, #15
	bl sub_082F0880
.L082F139A:
	adds r0, r5, #0
	bl sub_082F066C
	adds r0, r5, #0
	bl sub_082F086C
	cmp r0, #1
	bne .L082F13B2
	adds r0, r5, #0
	movs r1, #5
	bl sub_082F0880
.L082F13B2:
	add sp, #12
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000

	.thumb
	.align 1, 0
	.global sub_082F13BC
	.thumb_func
sub_082F13BC:
	push {r4, lr}
	adds r4, r0, #0
	ldrb r0, [r4, #8]
	cmp r0, #9
	beq .L082F1404
	ldrb r0, [r4, #7]
	strb r0, [r4, #8]
	adds r0, r4, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082F13E0
	adds r0, r4, #0
	adds r0, #100
	movs r1, #23
	bl sub_08000680
	b .L082F13EA
.L082F13E0:
	adds r0, r4, #0
	adds r0, #100
	movs r1, #22
	bl sub_08000680
.L082F13EA:
	adds r0, r4, #0
	adds r0, #100
	bl sub_080006AC
	movs r0, #54
	bl sub_0831683C
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082F1404
	movs r0, #54
	bl sub_083189D0
.L082F1404:
	adds r0, r4, #0
	adds r0, #100
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082F142C
	movs r1, #36
	ldrsh r0, [r4, r1]
	cmp r0, #0
	ble .L082F1424
	adds r0, r4, #0
	movs r1, #15
	bl sub_082F0880
	b .L082F142C
.L082F1424:
	adds r0, r4, #0
	movs r1, #16
	bl sub_082F0880
.L082F142C:
	ldr r0, [r4, #52]
	ldr r1, [r4, #56]
	movs r2, #1
	bl sub_08000A1C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F144E
	adds r0, r4, #0
	adds r0, #52
	adds r1, r4, #0
	adds r1, #56
	movs r2, #1
	bl sub_08000A70
	movs r0, #0
	str r0, [r4, #68]
.L082F144E:
	adds r0, r4, #0
	bl sub_082F066C
	adds r0, r4, #0
	bl sub_082F086C
	cmp r0, #1
	bne .L082F1466
	adds r0, r4, #0
	movs r1, #5
	bl sub_082F0880
.L082F1466:
	pop {r4}
	pop {r0}
	bx r0

	.thumb
	.align 1, 0
	.global sub_082F146C
	.thumb_func
sub_082F146C:
	push {r4, r5, r6, lr}
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #10
	beq .L082F14C6
	ldrb r0, [r5, #7]
	movs r4, #0
	strb r0, [r5, #8]
	adds r6, r5, #0
	adds r6, #100
	adds r0, r6, #0
	bl sub_080006AC
	strh r4, [r5, #28]
	strh r4, [r5, #30]
	ldr r0, [r5, #96]
	bl sub_082FB9D0
	ldrh r1, [r5, #36]
	movs r2, #36
	ldrsh r0, [r5, r2]
	cmp r0, #127
	bgt .L082F149E
	adds r0, r1, #1
	strh r0, [r5, #36]
.L082F149E:
	movs r1, #36
	ldrsh r0, [r5, r1]
	cmp r0, #128
	ble .L082F14AA
	movs r0, #128
	strh r0, [r5, #36]
.L082F14AA:
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082F14BE
	adds r0, r6, #0
	movs r1, #25
	bl sub_08000680
	b .L082F14C6
.L082F14BE:
	adds r0, r6, #0
	movs r1, #24
	bl sub_08000680
.L082F14C6:
	adds r0, r5, #0
	adds r0, #100
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082F14DC
	adds r0, r5, #0
	movs r1, #15
	bl sub_082F0880
.L082F14DC:
	ldr r0, [r5, #52]
	ldr r1, [r5, #56]
	movs r2, #1
	bl sub_08000A1C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F14FE
	adds r0, r5, #0
	adds r0, #52
	adds r1, r5, #0
	adds r1, #56
	movs r2, #1
	bl sub_08000A70
	movs r0, #0
	str r0, [r5, #68]
.L082F14FE:
	adds r0, r5, #0
	bl sub_082F066C
	adds r0, r5, #0
	bl sub_082F086C
	cmp r0, #1
	bne .L082F1516
	adds r0, r5, #0
	movs r1, #5
	bl sub_082F0880
.L082F1516:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
