	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082EC3CC
	.thumb_func
sub_082EC3CC:
	push {r4, r5, lr}
	adds r5, r0, #0
	movs r2, #0
	movs r1, #1
	strb r1, [r5, #5]
	movs r0, #9
	strb r0, [r5, #6]
	adds r0, r5, #0
	adds r0, #46
	strb r1, [r0, #0]
	adds r0, #1
	strb r1, [r0, #0]
	adds r0, #33
	strh r2, [r0, #0]
	adds r1, r5, #0
	adds r1, #82
	ldr r0, [pc, #44]
	strh r0, [r1, #0]
	adds r0, r5, #0
	adds r0, #60
	movs r1, #50
	strb r1, [r0, #0]
	str r2, [r5, #68]
	str r2, [r5, #64]
	movs r0, #128
	lsls r0, r0, #3
	str r0, [r5, #72]
	movs r0, #192
	lsls r0, r0, #3
	str r0, [r5, #76]
	ldr r0, [pc, #20]
	ldrb r0, [r0, #0]
	cmp r0, #1
	beq .L082EC436
	cmp r0, #1
	bgt .L082EC424
	cmp r0, #0
	beq .L082EC42E
	b .L082EC44E
	movs r0, r0
	.2byte 0xfff8 @ .raw
	movs r0, r0
	strb r6, [r4, #21]
	lsls r0, r0, #8
.L082EC424:
	cmp r0, #2
	beq .L082EC43E
	cmp r0, #3
	beq .L082EC446
	b .L082EC44E
.L082EC42E:
	adds r0, r5, #0
	adds r0, #90
	strh r1, [r0, #0]
	b .L082EC44E
.L082EC436:
	adds r1, r5, #0
	adds r1, #90
	movs r0, #60
	b .L082EC44C
.L082EC43E:
	adds r1, r5, #0
	adds r1, #90
	movs r0, #70
	b .L082EC44C
.L082EC446:
	adds r1, r5, #0
	adds r1, #90
	movs r0, #80
.L082EC44C:
	strh r0, [r1, #0]
.L082EC44E:
	adds r0, r5, #0
	adds r0, #87
	movs r4, #0
	strb r4, [r0, #0]
	adds r0, #1
	strb r4, [r0, #0]
	subs r0, #2
	strb r4, [r0, #0]
	bl sub_082EBF98
	strh r4, [r5, #34]
	bl sub_082EBFC8
	movs r1, #100
	ands r0, r1
	adds r0, #100
	strh r0, [r5, #36]
	ldr r0, [r5, #52]
	ldr r1, [r5, #56]
	movs r2, #1
	bl sub_08000A1C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082EC48E
	adds r0, r5, #0
	adds r0, #52
	adds r1, r5, #0
	adds r1, #56
	movs r2, #1
	bl sub_08000A70
.L082EC48E:
	adds r0, r5, #0
	adds r0, #84
	movs r1, #250
	lsls r1, r1, #1
	strh r1, [r0, #0]
	adds r0, #143
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082EC4BC
	adds r0, r5, #0
	adds r0, #100
	ldr r1, [pc, #16]
	movs r2, #30
	movs r3, #0
	bl sub_080002E0
	adds r1, r5, #0
	adds r1, #48
	movs r0, #1
	b .L082EC4D0
	movs r0, r0
	str r0, [r2, #100]
	lsrs r3, r3, #32
.L082EC4BC:
	adds r0, r5, #0
	adds r0, #100
	ldr r1, [pc, #60]
	movs r2, #31
	movs r3, #0
	bl sub_080002E0
	adds r1, r5, #0
	adds r1, #48
	movs r0, #0
.L082EC4D0:
	strb r0, [r1, #0]
	adds r1, r5, #0
	adds r1, #229
	ldrb r0, [r1, #0]
	cmp r0, #0
	beq .L082EC4E0
	subs r1, #139
	strh r0, [r1, #0]
.L082EC4E0:
	adds r1, r5, #0
	adds r1, #220
	ldr r0, [pc, #28]
	str r0, [r1, #0]
	movs r0, #0
	strb r0, [r5, #8]
	adds r0, r5, #0
	adds r0, #226
	ldrb r0, [r0, #0]
	cmp r0, #0
	beq .L082EC508
	adds r0, r5, #0
	movs r1, #7
	bl sub_082EC254
	b .L082EC510
	str r0, [r2, #100]
	lsrs r3, r3, #32
	stmia r3!, {r0, r3, r4, r6}
	lsrs r6, r5, #32
.L082EC508:
	adds r0, r5, #0
	movs r1, #1
	bl sub_082EC254
.L082EC510:
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000

	.thumb
	.align 1, 0
	.global sub_082EC518
	.thumb_func
sub_082EC518:
	push {r4, r5, r6, lr}
	sub sp, #12
	adds r6, r0, #0
	ldrb r0, [r6, #8]
	cmp r0, #1
	beq .L082EC530
	ldrb r0, [r6, #7]
	strb r0, [r6, #8]
	adds r0, r6, #0
	adds r0, #100
	bl sub_080006AC
.L082EC530:
	ldr r0, [pc, #52]
	ldr r1, [r6, #52]
	ldr r0, [r0, #52]
	subs r0, r1, r0
	cmp r0, #0
	bge .L082EC53E
	negs r0, r0
.L082EC53E:
	asrs r0, r0, #8
	cmp r0, #79
	bgt .L082EC56C
	adds r0, r6, #0
	movs r1, #0
	bl sub_082EC000
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082EC56C
	movs r1, #28
	ldrsh r0, [r6, r1]
	cmp r0, #60
	ble .L082EC56C
	adds r0, r6, #0
	movs r1, #6
	bl sub_082EC254
	b .L082EC71E
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
.L082EC56C:
	ldr r0, [pc, #84]
	ldr r1, [r6, #52]
	ldr r0, [r0, #52]
	subs r0, r1, r0
	cmp r0, #0
	bge .L082EC57A
	negs r0, r0
.L082EC57A:
	asrs r0, r0, #8
	cmp r0, #149
	bgt .L082EC622
	adds r0, r6, #0
	movs r1, #0
	bl sub_082EC000
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082EC622
	movs r2, #28
	ldrsh r0, [r6, r2]
	cmp r0, #60
	ble .L082EC622
	adds r0, r6, #0
	adds r0, #228
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082EC5C8
	bl sub_082EBFC8
	movs r4, #2
	ands r0, r4
	lsls r0, r0, #24
	lsrs r5, r0, #24
	bl sub_082EBFC8
	ands r0, r4
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r5, #0
	beq .L082EC600
	cmp r0, #0
	beq .L082EC60E
	b .L082EC618
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
.L082EC5C8:
	cmp r0, #1
	bne .L082EC5E0
	bl sub_082EBFC8
	adds r5, r0, #0
	movs r0, #5
	ands r5, r0
	cmp r5, #2
	bls .L082EC600
	cmp r5, #3
	beq .L082EC618
	b .L082EC60E
.L082EC5E0:
	cmp r0, #2
	beq .L082EC5E6
	b .L082EC71E
.L082EC5E6:
	bl sub_082EBFC8
	movs r4, #2
	ands r0, r4
	lsls r0, r0, #24
	lsrs r5, r0, #24
	bl sub_082EBFC8
	ands r0, r4
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r5, #0
	bne .L082EC60A
.L082EC600:
	adds r0, r6, #0
	movs r1, #5
	bl sub_082EC254
	b .L082EC71E
.L082EC60A:
	cmp r0, #0
	bne .L082EC618
.L082EC60E:
	adds r0, r6, #0
	movs r1, #4
	bl sub_082EC254
	b .L082EC71E
.L082EC618:
	adds r0, r6, #0
	movs r1, #9
	bl sub_082EC254
	b .L082EC71E
.L082EC622:
	ldr r0, [pc, #48]
	ldr r1, [r6, #52]
	ldr r0, [r0, #52]
	subs r0, r1, r0
	cmp r0, #0
	bge .L082EC630
	negs r0, r0
.L082EC630:
	asrs r0, r0, #8
	cmp r0, #65
	ble .L082EC6F8
	adds r0, r6, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #1
	bne .L082EC658
	adds r4, r6, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #30
	bl sub_08000680
	movs r0, #64
	negs r0, r0
	b .L082EC666
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
.L082EC658:
	adds r4, r6, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #31
	bl sub_08000680
	movs r0, #64
.L082EC666:
	str r0, [r6, #64]
	adds r0, r4, #0
	bl sub_08000704
	ldr r4, [r6, #64]
	cmp r4, #0
	bge .L082EC6AC
	ldr r0, [r6, #52]
	ldr r1, [r6, #56]
	movs r3, #30
	negs r3, r3
	movs r2, #32
	negs r2, r2
	str r2, [sp, #0]
	movs r2, #8
	str r2, [sp, #4]
	subs r2, #24
	str r2, [sp, #8]
	adds r2, r4, #0
	bl sub_08000990
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082EC6EE
	ldr r0, [r6, #52]
	ldr r1, [r6, #64]
	adds r0, r0, r1
	ldr r1, [r6, #56]
	movs r2, #1
	bl sub_08000A1C
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082EC6E4
	b .L082EC6EE
.L082EC6AC:
	cmp r4, #0
	ble .L082EC71E
	ldr r0, [r6, #52]
	ldr r1, [r6, #56]
	movs r2, #32
	negs r2, r2
	str r2, [sp, #0]
	movs r2, #28
	str r2, [sp, #4]
	subs r2, #44
	str r2, [sp, #8]
	adds r2, r4, #0
	movs r3, #44
	bl sub_08000990
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082EC6EE
	ldr r0, [r6, #52]
	ldr r1, [r6, #64]
	adds r0, r0, r1
	ldr r1, [r6, #56]
	movs r2, #1
	bl sub_08000A1C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082EC6EE
.L082EC6E4:
	ldr r0, [r6, #52]
	ldr r1, [r6, #64]
	adds r0, r0, r1
	str r0, [r6, #52]
	b .L082EC71E
.L082EC6EE:
	adds r0, r6, #0
	movs r1, #3
	bl sub_082EC254
	b .L082EC71E
.L082EC6F8:
	adds r4, r6, #0
	adds r4, #100
	adds r0, r4, #0
	bl sub_080006AC
	adds r0, r6, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #1
	bne .L082EC716
	adds r0, r4, #0
	movs r1, #26
	bl sub_08000680
	b .L082EC71E
.L082EC716:
	adds r0, r4, #0
	movs r1, #27
	bl sub_08000680
.L082EC71E:
	movs r1, #32
	ldrsh r0, [r6, r1]
	cmp r0, #150
	ble .L082EC742
	adds r0, r6, #0
	movs r1, #1
	bl sub_082EC000
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082EC73E
	adds r0, r6, #0
	movs r1, #3
	bl sub_082EC254
.L082EC73E:
	movs r0, #0
	strh r0, [r6, #32]
.L082EC742:
	ldrh r0, [r6, #32]
	adds r0, #1
	strh r0, [r6, #32]
	ldrh r1, [r6, #28]
	movs r2, #28
	ldrsh r0, [r6, r2]
	cmp r0, #199
	bgt .L082EC756
	adds r0, r1, #1
	strh r0, [r6, #28]
.L082EC756:
	adds r0, r6, #0
	bl sub_082EC1A0
	cmp r0, #1
	bne .L082EC772
	adds r0, r6, #0
	bl sub_082EC240
	cmp r0, #1
	bne .L082EC772
	adds r0, r6, #0
	movs r1, #15
	bl sub_082EC254
.L082EC772:
	add sp, #12
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.2byte 0x0000

	.thumb
	.align 1, 0
	.global sub_082EC77C
	.thumb_func
sub_082EC77C:
	push {r4, r5, lr}
	sub sp, #12
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #2
	beq .L082EC794
	ldrb r0, [r5, #7]
	strb r0, [r5, #8]
	adds r0, r5, #0
	adds r0, #100
	bl sub_080006AC
.L082EC794:
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082EC7AE
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #31
	bl sub_08000680
	movs r0, #128
	b .L082EC7BE
.L082EC7AE:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #30
	bl sub_08000680
	movs r0, #128
	negs r0, r0
.L082EC7BE:
	str r0, [r5, #64]
	adds r0, r4, #0
	bl sub_08000704
	ldr r0, [r5, #52]
	ldr r1, [r5, #56]
	ldr r2, [r5, #64]
	movs r3, #8
	negs r3, r3
	movs r4, #32
	negs r4, r4
	str r4, [sp, #0]
	movs r4, #8
	str r4, [sp, #4]
	subs r4, #24
	str r4, [sp, #8]
	bl sub_08000990
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082EC7F0
	ldr r0, [r5, #52]
	ldr r1, [r5, #64]
	adds r0, r0, r1
	str r0, [r5, #52]
.L082EC7F0:
	ldr r0, [r5, #52]
	ldr r1, [r5, #56]
	movs r2, #1
	bl sub_08000A1C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082EC814
	adds r0, r5, #0
	adds r0, #52
	adds r1, r5, #0
	adds r1, #56
	movs r2, #1
	bl sub_08000A70
	movs r0, #0
	str r0, [r5, #68]
	b .L082EC81C
.L082EC814:
	ldr r0, [r5, #52]
	ldr r1, [r5, #64]
	subs r0, r0, r1
	str r0, [r5, #52]
.L082EC81C:
	adds r0, r5, #0
	adds r0, #216
	ldr r0, [r0, #0]
	subs r0, #1
	cmp r0, #1
	bls .L082EC830
	adds r0, r5, #0
	movs r1, #1
	bl sub_082EC254
.L082EC830:
	adds r0, r5, #0
	bl sub_082EC1A0
	cmp r0, #1
	bne .L082EC84C
	adds r0, r5, #0
	bl sub_082EC240
	cmp r0, #1
	bne .L082EC84C
	adds r0, r5, #0
	movs r1, #15
	bl sub_082EC254
.L082EC84C:
	add sp, #12
	pop {r4, r5}
	pop {r0}
	bx r0

	.thumb
	.align 1, 0
	.global sub_082EC854
	.thumb_func
sub_082EC854:
	push {r4, r5, lr}
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #3
	beq .L082EC888
	movs r0, #3
	strb r0, [r5, #8]
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	bl sub_080006AC
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082EC880
	adds r0, r4, #0
	movs r1, #25
	bl sub_08000680
	b .L082EC888
.L082EC880:
	adds r0, r4, #0
	movs r1, #24
	bl sub_08000680
.L082EC888:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082EC900
	ldrh r0, [r5, #10]
	cmp r0, #0
	bne .L082EC8BC
	movs r0, #1
	strh r0, [r5, #10]
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082EC8B6
	adds r0, r4, #0
	movs r1, #29
	bl sub_08000680
	b .L082EC8E8
.L082EC8B6:
	adds r0, r4, #0
	movs r1, #28
	b .L082EC8E4
.L082EC8BC:
	cmp r0, #1
	bne .L082EC8F0
	adds r1, r5, #0
	adds r1, #48
	movs r0, #1
	ldrb r2, [r1, #0]
	subs r0, r0, r2
	strb r0, [r1, #0]
	movs r0, #2
	strh r0, [r5, #10]
	ldrb r0, [r1, #0]
	cmp r0, #0
	bne .L082EC8E0
	adds r0, r4, #0
	movs r1, #23
	bl sub_08000680
	b .L082EC8E8
.L082EC8E0:
	adds r0, r4, #0
	movs r1, #22
.L082EC8E4:
	bl sub_08000680
.L082EC8E8:
	adds r0, r4, #0
	bl sub_080006AC
	b .L082EC900
.L082EC8F0:
	ldr r0, [r5, #52]
	ldr r1, [r5, #64]
	subs r0, r0, r1
	str r0, [r5, #52]
	adds r0, r5, #0
	movs r1, #1
	bl sub_082EC254
.L082EC900:
	adds r0, r5, #0
	bl sub_082EC1A0
	cmp r0, #1
	bne .L082EC91C
	adds r0, r5, #0
	bl sub_082EC240
	cmp r0, #1
	bne .L082EC91C
	adds r0, r5, #0
	movs r1, #15
	bl sub_082EC254
.L082EC91C:
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000
