	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082FA37C
	.thumb_func
sub_082FA37C:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	sub sp, #16
	adds r5, r0, #0
	movs r7, #0
	ldr r0, [r5, #20]
	asrs r0, r0, #8
	ldr r4, [pc, #128]
	ldr r1, [r4, #32]
	cmp r0, r1
	bgt .L082FA39C
	adds r0, r5, #0
	bl sub_082F4B78
.L082FA39C:
	ldr r1, [r5, #20]
	asrs r1, r1, #8
	ldr r0, [r4, #24]
	adds r0, #240
	cmp r1, r0
	blt .L082FA3AE
	adds r0, r5, #0
	bl sub_082F4B78
.L082FA3AE:
	ldr r0, [r5, #20]
	ldr r1, [r5, #24]
	ldr r2, [r5, #28]
	movs r4, #1
	negs r4, r4
	str r4, [sp, #0]
	movs r6, #1
	str r6, [sp, #4]
	str r6, [sp, #8]
	adds r3, r4, #0
	bl sub_08000990
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082FA3D4
	movs r7, #1
	ldr r0, [r5, #28]
	negs r0, r0
	str r0, [r5, #28]
.L082FA3D4:
	ldr r0, [r5, #20]
	ldr r1, [r5, #24]
	ldr r2, [r5, #32]
	str r4, [sp, #0]
	str r6, [sp, #4]
	adds r3, r4, #0
	bl sub_08000900
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082FA440
	movs r7, #1
	ldr r0, [r5, #28]
	cmp r0, #0
	bne .L082FA436
	ldr r0, [r5, #20]
	ldr r1, [r5, #24]
	movs r2, #128
	lsls r2, r2, #4
	str r4, [sp, #0]
	str r7, [sp, #4]
	str r7, [sp, #8]
	adds r3, r4, #0
	bl sub_08000990
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082FA418
	ldr r0, [pc, #4]
	b .L082FA434
	subs r0, #204
	lsls r0, r0, #12
	.2byte 0xfb00 @ .raw
	.2byte 0xffff @ .raw
.L082FA418:
	ldr r0, [r5, #20]
	ldr r1, [r5, #24]
	ldr r2, [pc, #100]
	str r4, [sp, #0]
	str r7, [sp, #4]
	str r7, [sp, #8]
	adds r3, r4, #0
	bl sub_08000990
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082FA436
	movs r0, #160
	lsls r0, r0, #3
.L082FA434:
	str r0, [r5, #28]
.L082FA436:
	ldr r0, [r5, #32]
	cmp r0, #0
	bge .L082FA43E
	negs r0, r0
.L082FA43E:
	str r0, [r5, #32]
.L082FA440:
	ldr r0, [r5, #20]
	ldr r1, [r5, #28]
	adds r0, r0, r1
	str r0, [r5, #20]
	ldr r1, [r5, #24]
	movs r2, #128
	lsls r2, r2, #4
	adds r1, r1, r2
	movs r2, #0
	bl sub_08000A1C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082FA51E
	ldr r0, [r5, #20]
	asrs r0, r0, #8
	ldr r1, [r5, #24]
	asrs r1, r1, #8
	adds r1, #8
	bl sub_08000AF8
	cmp r0, #0
	beq .L082FA474
	cmp r0, #4
	beq .L082FA474
	movs r7, #1
.L082FA474:
	cmp r0, #2
	beq .L082FA4C0
	cmp r0, #2
	bhi .L082FA488
	cmp r0, #1
	beq .L082FA4A0
	b .L082FA51E
	movs r0, r0
	.2byte 0xf800 @ .raw
	.2byte 0xffff @ .raw
.L082FA488:
	cmp r0, #3
	beq .L082FA4E6
	cmp r0, #4
	bne .L082FA51E
	ldr r0, [r5, #24]
	ldr r3, [pc, #8]
	adds r0, r0, r3
	str r0, [r5, #24]
	b .L082FA51E
	movs r0, r0
	.2byte 0xf800 @ .raw
	.2byte 0xffff @ .raw
.L082FA4A0:
	ldr r0, [r5, #32]
	cmp r0, #0
	bne .L082FA4B4
	ldr r0, [r5, #24]
	ldr r1, [pc, #4]
	adds r0, r0, r1
	str r0, [r5, #24]
	b .L082FA51E
	.2byte 0xf800 @ .raw
	.2byte 0xffff @ .raw
.L082FA4B4:
	ldr r0, [pc, #4]
	str r0, [r5, #32]
	b .L082FA51E
	movs r0, r0
	.2byte 0xfb00 @ .raw
	.2byte 0xffff @ .raw
.L082FA4C0:
	ldr r0, [r5, #28]
	ldr r1, [r5, #32]
	cmp r0, #0
	ble .L082FA4CC
	cmp r1, #0
	bgt .L082FA4F2
.L082FA4CC:
	cmp r0, #0
	bne .L082FA4E0
	cmp r1, #0
	ble .L082FA4E0
	str r0, [r5, #32]
	ldr r0, [pc, #4]
	str r0, [r5, #28]
	b .L082FA51E
	.2byte 0xfb00 @ .raw
	.2byte 0xffff @ .raw
.L082FA4E0:
	cmp r0, #0
	ble .L082FA51E
	b .L082FA512
.L082FA4E6:
	ldr r0, [r5, #28]
	ldr r1, [r5, #32]
	cmp r0, #0
	bge .L082FA4FC
	cmp r1, #0
	ble .L082FA4FC
.L082FA4F2:
	negs r0, r0
	str r0, [r5, #28]
	negs r0, r1
	str r0, [r5, #32]
	b .L082FA51E
.L082FA4FC:
	cmp r0, #0
	bne .L082FA50E
	cmp r1, #0
	ble .L082FA50E
	str r0, [r5, #32]
	movs r0, #160
	lsls r0, r0, #3
	str r0, [r5, #28]
	b .L082FA51E
.L082FA50E:
	cmp r0, #0
	bge .L082FA51E
.L082FA512:
	ldr r1, [r5, #32]
	cmp r1, #0
	bne .L082FA51E
	ldr r0, [pc, #32]
	str r0, [r5, #32]
	str r1, [r5, #28]
.L082FA51E:
	ldr r0, [r5, #24]
	ldr r1, [r5, #32]
	adds r0, r0, r1
	str r0, [r5, #24]
	ldrb r0, [r5, #14]
	cmp r0, #0
	bne .L082FA540
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	movs r1, #1
	bl sub_08000680
	b .L082FA54C
	movs r0, r0
	.2byte 0xfb00 @ .raw
	.2byte 0xffff @ .raw
.L082FA540:
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	movs r1, #0
	bl sub_08000680
.L082FA54C:
	mov r8, r4
	mov r0, r8
	bl sub_08000704
	cmp r7, #0
	beq .L082FA5B8
	bl sub_08003490
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082FA57C
	ldr r0, [r5, #20]
	asrs r0, r0, #8
	ldr r1, [r5, #24]
	asrs r1, r1, #8
	bl sub_08302078
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082FA582
	movs r0, #36
	bl sub_083189D0
	b .L082FA582
.L082FA57C:
	movs r0, #36
	bl sub_083189D0
.L082FA582:
	movs r0, #1
	ldrb r2, [r5, #14]
	subs r0, r0, r2
	strb r0, [r5, #14]
	ldrh r0, [r5, #6]
	subs r0, #1
	strh r0, [r5, #6]
	lsls r0, r0, #16
	cmp r0, #0
	bgt .L082FA5B8
	adds r0, r5, #0
	adds r0, #140
	ldr r1, [pc, #20]
	str r1, [r0, #0]
	ldr r1, [pc, #20]
	mov r0, r8
	bl sub_080003FC
	mov r0, r8
	bl sub_080006AC
	b .L082FA758
	movs r0, r0
	add r7, pc, #452
	lsrs r7, r5, #32
	str r0, [r2, #120]
	lsrs r7, r2, #32
.L082FA5B8:
	bl sub_08003490
	lsls r0, r0, #24
	lsrs r4, r0, #24
	cmp r4, #0
	beq .L082FA67C
	movs r6, #0
	movs r3, #144
	adds r3, r3, r5
	mov r9, r3
	mov r7, r8
	ldr r4, [pc, #156]
.L082FA5D0:
	ldrb r0, [r4, #1]
	cmp r0, #0
	beq .L082FA624
	adds r0, r5, #0
	adds r1, r4, #0
	bl sub_0800104C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082FA624
	adds r1, r5, #0
	adds r1, #140
	ldr r0, [pc, #132]
	str r0, [r1, #0]
	adds r0, r7, #0
	ldr r1, [pc, #132]
	bl sub_080003FC
	adds r0, r7, #0
	bl sub_080006AC
	movs r0, #2
	str r0, [sp, #0]
	add r1, sp, #4
	movs r0, #1
	strb r0, [r1, #0]
	add r1, sp, #8
	movs r0, #0
	strb r0, [r1, #0]
	adds r0, r4, #0
	movs r1, #5
	movs r2, #30
	movs r3, #2
	bl sub_08306DD4
	ldr r1, [pc, #96]
	adds r1, r6, r1
	mov r2, r9
	ldr r0, [r2, #0]
	ldr r0, [r0, #16]
	ldrb r0, [r0, #0]
	strb r0, [r1, #0]
.L082FA624:
	adds r4, #248
	adds r6, #1
	cmp r6, #3
	bls .L082FA5D0
	ldr r0, [r5, #20]
	asrs r0, r0, #8
	ldr r1, [r5, #24]
	asrs r1, r1, #8
	mov r3, r9
	ldr r2, [r3, #0]
	ldr r3, [r2, #16]
	ldr r2, [r3, #52]
	asrs r2, r2, #8
	ldr r3, [r3, #56]
	asrs r3, r3, #8
	movs r4, #250
	lsls r4, r4, #1
	str r4, [sp, #0]
	bl sub_08000BB4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082FA710
	adds r0, r5, #0
	adds r0, #140
	ldr r1, [pc, #24]
	str r1, [r0, #0]
	ldr r1, [pc, #24]
	mov r0, r8
	bl sub_080003FC
	mov r0, r8
	bl sub_080006AC
	b .L082FA710
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
	add r7, pc, #452
	lsrs r7, r5, #32
	str r0, [r2, #120]
	lsrs r7, r2, #32
	ldr r4, [r5, r3]
	lsls r0, r0, #12
.L082FA67C:
	adds r0, r5, #0
	add r1, sp, #12
	bl sub_08001238
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082FA6C0
	adds r1, r5, #0
	adds r1, #140
	ldr r0, [pc, #36]
	str r0, [r1, #0]
	ldr r1, [pc, #36]
	mov r0, r8
	bl sub_080003FC
	mov r0, r8
	bl sub_080006AC
	ldr r0, [sp, #12]
	movs r1, #2
	str r1, [sp, #0]
	add r1, sp, #4
	strb r4, [r1, #0]
	add r1, sp, #8
	strb r4, [r1, #0]
	movs r1, #1
	movs r2, #6
	b .L082FA700
	movs r0, r0
	add r7, pc, #452
	lsrs r7, r5, #32
	str r0, [r2, #120]
	lsrs r7, r2, #32
.L082FA6C0:
	adds r6, r5, #0
	adds r6, #144
	ldr r0, [r6, #0]
	ldr r1, [r0, #16]
	adds r0, r5, #0
	bl sub_0800104C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082FA710
	adds r1, r5, #0
	adds r1, #140
	ldr r0, [pc, #44]
	str r0, [r1, #0]
	ldr r1, [pc, #44]
	mov r0, r8
	bl sub_080003FC
	mov r0, r8
	bl sub_080006AC
	ldr r0, [r6, #0]
	ldr r0, [r0, #16]
	movs r1, #45
	str r1, [sp, #0]
	add r2, sp, #4
	movs r1, #1
	strb r1, [r2, #0]
	add r1, sp, #8
	strb r4, [r1, #0]
	movs r1, #1
	movs r2, #15
.L082FA700:
	movs r3, #2
	bl sub_08306DD4
	b .L082FA758
	add r7, pc, #452
	lsrs r7, r5, #32
	str r0, [r2, #120]
	lsrs r7, r2, #32
.L082FA710:
	bl sub_08003490
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082FA732
	ldr r0, [r5, #20]
	asrs r0, r0, #8
	ldr r1, [r5, #24]
	asrs r1, r1, #8
	bl sub_08302078
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082FA732
	adds r0, r5, #0
	bl sub_082F4B78
.L082FA732:
	ldrh r1, [r5, #8]
	movs r2, #8
	ldrsh r0, [r5, r2]
	cmp r0, #0
	ble .L082FA742
	subs r0, r1, #1
	strh r0, [r5, #8]
	b .L082FA758
.L082FA742:
	adds r0, r5, #0
	adds r0, #140
	ldr r1, [pc, #32]
	str r1, [r0, #0]
	ldr r1, [pc, #32]
	mov r0, r8
	bl sub_080003FC
	mov r0, r8
	bl sub_080006AC
.L082FA758:
	add sp, #16
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x082FA771
	.4byte 0x08176790

	.thumb
	.align 1, 0
	.global sub_082FA770
	.thumb_func
sub_082FA770:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	sub sp, #16
	adds r5, r0, #0
	movs r1, #12
	ldrsh r0, [r5, r1]
	cmp r0, #0
	bne .L082FA78E
	movs r0, #1
	strh r0, [r5, #12]
	movs r0, #33
	bl sub_083189D0
.L082FA78E:
	bl sub_08003490
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082FA7C6
	adds r4, r5, #0
	adds r4, #40
	ldr r1, [r5, #20]
	asrs r1, r1, #8
	ldr r2, [r5, #24]
	asrs r2, r2, #8
	adds r0, r4, #0
	bl sub_083020A8
	lsls r0, r0, #24
	mov r9, r4
	cmp r0, #0
	beq .L082FA7DE
	movs r1, #12
	ldrsh r0, [r5, r1]
	cmp r0, #0
	bne .L082FA7DE
	movs r0, #1
	strh r0, [r5, #12]
	movs r0, #33
	bl sub_083189D0
	b .L082FA7DE
.L082FA7C6:
	movs r1, #12
	ldrsh r0, [r5, r1]
	movs r1, #40
	adds r1, r1, r5
	mov r9, r1
	cmp r0, #0
	bne .L082FA7DE
	movs r0, #1
	strh r0, [r5, #12]
	movs r0, #33
	bl sub_083189D0
.L082FA7DE:
	ldrb r0, [r5, #14]
	cmp r0, #0
	bne .L082FA7EE
	mov r0, r9
	movs r1, #1
	bl sub_08000680
	b .L082FA7F6
.L082FA7EE:
	mov r0, r9
	movs r1, #0
	bl sub_08000680
.L082FA7F6:
	movs r7, #1
	ldrh r1, [r5, #10]
	subs r0, r7, r1
	movs r4, #0
	strh r0, [r5, #10]
	lsls r0, r0, #16
	cmp r0, #0
	beq .L082FA8CC
	bl sub_08003490
	lsls r0, r0, #24
	lsrs r6, r0, #24
	cmp r6, #0
	beq .L082FA878
	movs r6, #0
	adds r7, r5, #0
	adds r7, #144
	mov r8, r6
.L082FA81A:
	ldr r0, [pc, #84]
	mov r1, r8
	adds r4, r1, r0
	ldr r0, [r7, #0]
	ldr r0, [r0, #16]
	cmp r4, r0
	beq .L082FA862
	ldrb r0, [r4, #1]
	cmp r0, #0
	beq .L082FA862
	adds r0, r5, #0
	adds r1, r4, #0
	bl sub_0800104C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082FA862
	movs r0, #2
	str r0, [sp, #0]
	add r0, sp, #4
	movs r1, #0
	strb r1, [r0, #0]
	add r0, sp, #8
	strb r1, [r0, #0]
	adds r0, r4, #0
	movs r1, #1
	movs r2, #1
	movs r3, #2
	bl sub_08306DD4
	ldr r1, [pc, #28]
	adds r1, r6, r1
	ldr r0, [r7, #0]
	ldr r0, [r0, #16]
	ldrb r0, [r0, #0]
	strb r0, [r1, #0]
.L082FA862:
	movs r0, #248
	add r8, r0
	adds r6, #1
	cmp r6, #3
	bls .L082FA81A
	b .L082FA8CC
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
	ldr r4, [r5, r3]
	lsls r0, r0, #12
.L082FA878:
	adds r0, r5, #0
	add r1, sp, #12
	bl sub_08001238
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082FA89E
	ldr r0, [sp, #12]
	str r6, [sp, #0]
	add r1, sp, #4
	strb r4, [r1, #0]
	add r1, sp, #8
	strb r4, [r1, #0]
	movs r1, #1
	movs r2, #3
	movs r3, #2
	bl sub_08306DD4
.L082FA89E:
	adds r6, r5, #0
	adds r6, #144
	ldr r0, [r6, #0]
	ldr r1, [r0, #16]
	adds r0, r5, #0
	bl sub_0800104C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082FA8CC
	ldr r0, [r6, #0]
	ldr r0, [r0, #16]
	movs r1, #2
	str r1, [sp, #0]
	add r1, sp, #4
	strb r7, [r1, #0]
	add r1, sp, #8
	strb r7, [r1, #0]
	movs r1, #1
	movs r2, #1
	movs r3, #2
	bl sub_08306DD4
.L082FA8CC:
	mov r0, r9
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082FA8DE
	adds r0, r5, #0
	bl sub_082F4B78
.L082FA8DE:
	add sp, #16
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
