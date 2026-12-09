	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_083091EC
	.thumb_func
sub_083091EC:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	sub sp, #12
	adds r5, r0, #0
	movs r0, #1
	strb r0, [r5, #3]
	ldrh r0, [r5, #10]
	cmp r0, #1
	bne .L08309222
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #0
	bl sub_08000680
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	beq .L08309286
	movs r0, #2
	strh r0, [r5, #10]
	movs r0, #3
	strh r0, [r5, #26]
	b .L08309252
.L08309222:
	cmp r0, #2
	bne .L0830925A
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #1
	bl sub_08000680
	adds r0, r4, #0
	bl sub_08000704
	lsls r0, r0, #24
	cmp r0, #0
	bne .L08309286
	ldrh r1, [r5, #26]
	movs r2, #26
	ldrsh r0, [r5, r2]
	cmp r0, #0
	ble .L0830924E
	subs r0, r1, #1
	strh r0, [r5, #26]
	b .L08309286
.L0830924E:
	movs r0, #3
	strh r0, [r5, #10]
.L08309252:
	adds r0, r4, #0
	bl sub_080006AC
	b .L08309286
.L0830925A:
	cmp r0, #3
	bne .L08309286
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #2
	bl sub_08000680
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L08309286
	adds r0, r5, #0
	adds r0, #200
	ldr r1, [pc, #152]
	str r1, [r0, #0]
	movs r1, #40
	ldrsh r0, [r5, r1]
	bl sub_08319148
.L08309286:
	movs r0, #1
	ldrh r2, [r5, #28]
	subs r0, r0, r2
	strh r0, [r5, #28]
	lsls r0, r0, #16
	cmp r0, #0
	beq .L08309306
	movs r7, #0
	movs r0, #0
	mov r8, r0
	movs r6, #0
.L0830929C:
	ldr r0, [pc, #120]
	adds r4, r6, r0
	ldrb r0, [r4, #1]
	cmp r0, #0
	beq .L083092D2
	adds r0, r5, #0
	adds r1, r4, #0
	movs r2, #0
	bl sub_08000D04
	lsls r0, r0, #24
	cmp r0, #0
	beq .L083092D2
	mov r1, r8
	str r1, [sp, #0]
	add r0, sp, #4
	movs r1, #1
	strb r1, [r0, #0]
	add r0, sp, #8
	mov r2, r8
	strb r2, [r0, #0]
	adds r0, r4, #0
	movs r1, #6
	movs r2, #2
	movs r3, #2
	bl sub_08306DD4
.L083092D2:
	adds r6, #248
	adds r7, #1
	cmp r7, #7
	bls .L0830929C
	ldr r4, [pc, #64]
	adds r0, r5, #0
	adds r1, r4, #0
	movs r2, #0
	bl sub_08000D04
	lsls r0, r0, #24
	cmp r0, #0
	beq .L08309306
	movs r2, #0
	str r2, [sp, #0]
	add r1, sp, #4
	movs r0, #1
	strb r0, [r1, #0]
	add r0, sp, #8
	strb r2, [r0, #0]
	adds r0, r4, #0
	movs r1, #6
	movs r2, #2
	movs r3, #2
	bl sub_08306DD4
.L08309306:
	add sp, #12
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x0830919D
	.4byte 0x02004400
	.4byte 0x0300250C

	.thumb
	.align 1, 0
	.global sub_08309320
	.thumb_func
sub_08309320:
	push {r4, r5, lr}
	adds r5, r0, #0
	movs r0, #21
	strb r0, [r5, #5]
	adds r1, r5, #0
	adds r1, #60
	movs r0, #46
	strb r0, [r1, #0]
	movs r0, #1
	strb r0, [r5, #2]
	strb r0, [r5, #3]
	adds r0, r5, #0
	adds r0, #100
	ldr r1, [pc, #60]
	movs r2, #0
	movs r3, #0
	bl sub_080002E0
	ldr r0, [r5, #52]
	ldr r1, [r5, #56]
	movs r2, #1
	bl sub_08000A1C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L08309362
	adds r0, r5, #0
	adds r0, #52
	adds r1, r5, #0
	adds r1, #56
	movs r2, #1
	bl sub_08000A70
.L08309362:
	ldr r0, [pc, #24]
	ldr r0, [r0, #0]
	subs r0, #4
	cmp r0, #19
	bhi .L08309398
	lsls r0, r0, #2
	ldr r1, [pc, #16]
	adds r0, r0, r1
	ldr r0, [r0, #0]
	mov pc, r0
	movs r0, r0
	ldrb r0, [r2, r4]
	lsrs r7, r3, #32
	subs r7, #12
	lsls r0, r0, #12
	add sp, #304
	lsrs r5, r7, #32
	movs r0, #2
	b .L0830939E
	movs r0, #0
	b .L0830939E
	movs r0, #1
	b .L0830939E
	movs r0, #0
	b .L0830939E
	movs r0, #2
	b .L0830939E
.L08309398:
	adds r0, r5, #0
	adds r0, #226
	ldrb r0, [r0, #0]
.L0830939E:
	strh r0, [r5, #10]
	ldr r0, [pc, #28]
	ldr r1, [r0, #52]
	ldr r0, [r5, #52]
	cmp r1, r0
	ble .L083093C8
	adds r4, r5, #0
	adds r4, #100
	ldr r1, [pc, #20]
	ldrh r0, [r5, #10]
	lsls r2, r0, #1
	adds r2, #1
	adds r0, r4, #0
	movs r3, #0
	bl sub_080002E0
	b .L083093DA
	movs r5, #12
	lsls r0, r0, #12
	ldrb r0, [r2, r4]
	lsrs r7, r3, #32
.L083093C8:
	adds r4, r5, #0
	adds r4, #100
	ldr r1, [pc, #56]
	ldrh r0, [r5, #10]
	lsls r2, r0, #1
	adds r0, r4, #0
	movs r3, #0
	bl sub_080002E0
.L083093DA:
	ldr r0, [pc, #48]
	ldr r0, [r0, #0]
	cmp r0, #23
	bne .L083093F2
	adds r0, r4, #0
	movs r1, #8
	bl sub_0800075C
	adds r1, r5, #0
	adds r1, #60
	movs r0, #60
	strb r0, [r1, #0]
.L083093F2:
	adds r1, r5, #0
	adds r1, #212
	ldr r0, [pc, #24]
	str r0, [r1, #0]
	subs r1, #12
	ldr r0, [pc, #20]
	str r0, [r1, #0]
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x081F5D10
	.4byte 0x03003F0C
	.4byte 0x08309E79
	.4byte 0x08309419

	.thumb
	.align 1, 0
	.global sub_08309418
	.thumb_func
sub_08309418:
	push {r4, lr}
	adds r2, r0, #0
	ldr r0, [pc, #24]
	ldr r1, [r0, #52]
	ldr r0, [r2, #52]
	cmp r1, r0
	ble .L0830943C
	adds r4, r2, #0
	adds r4, #100
	ldrh r2, [r2, #10]
	lsls r1, r2, #1
	adds r1, #1
	adds r0, r4, #0
	bl sub_08000680
	b .L0830944A
	movs r5, #12
	lsls r0, r0, #12
.L0830943C:
	adds r4, r2, #0
	adds r4, #100
	ldrh r2, [r2, #10]
	lsls r1, r2, #1
	adds r0, r4, #0
	bl sub_08000680
.L0830944A:
	adds r0, r4, #0
	bl sub_08000704
	pop {r4}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x714121FF
	.4byte 0x70812100
	.4byte 0x1C0270C1
	.4byte 0x490332D4
	.4byte 0x30C86011
	.4byte 0x60014902
	.4byte 0x00004770
	.4byte 0x08309E79
	.4byte 0x0830947D

	.thumb
	.align 1, 0
	.global sub_0830947C
	.thumb_func
sub_0830947C:
	push {r4, r5, r6, r7, lr}
	mov r7, sl
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	sub sp, #60
	adds r5, r0, #0
	ldr r0, [pc, #16]
	ldr r0, [r0, #0]
	cmp r0, #9
	beq .L083094F4
	cmp r0, #9
	bhi .L083094A0
	cmp r0, #4
	beq .L083094AC
	b .L083096DA
	subs r7, #12
	lsls r0, r0, #12
.L083094A0:
	cmp r0, #14
	beq .L0830958A
	cmp r0, #19
	bne .L083094AA
	b .L08309646
.L083094AA:
	b .L083096DA
.L083094AC:
	movs r4, #11
	add r6, sp, #4
.L083094B0:
	adds r0, r4, #0
	mov r1, sp
	bl sub_08314AC4
	lsls r0, r0, #24
	cmp r0, #0
	beq .L083094C4
	adds r0, r5, #0
	bl sub_08309D50
.L083094C4:
	adds r0, r4, #0
	bl sub_08316910
	adds r4, #1
	cmp r4, #22
	bls .L083094B0
	movs r4, #30
.L083094D2:
	adds r0, r4, #0
	adds r1, r6, #0
	bl sub_08314AC4
	lsls r0, r0, #24
	cmp r0, #0
	beq .L083094E6
	adds r0, r5, #0
	bl sub_08309D50
.L083094E6:
	adds r0, r4, #0
	bl sub_08316910
	adds r4, #1
	cmp r4, #32
	bls .L083094D2
	b .L083096DA
.L083094F4:
	movs r4, #4
	add r6, sp, #8
	add r7, sp, #12
	add r0, sp, #16
	mov r8, r0
	add r0, sp, #20
	mov r9, r0
.L08309502:
	adds r0, r4, #0
	adds r1, r6, #0
	bl sub_08314AC4
	lsls r0, r0, #24
	cmp r0, #0
	beq .L08309516
	adds r0, r5, #0
	bl sub_08309D50
.L08309516:
	adds r0, r4, #0
	bl sub_08316910
	adds r4, #1
	cmp r4, #7
	bls .L08309502
	movs r4, #15
.L08309524:
	adds r0, r4, #0
	adds r1, r7, #0
	bl sub_08314AC4
	lsls r0, r0, #24
	cmp r0, #0
	beq .L08309538
	adds r0, r5, #0
	bl sub_08309D50
.L08309538:
	adds r0, r4, #0
	bl sub_08316910
	adds r4, #1
	cmp r4, #22
	bls .L08309524
	movs r4, #24
.L08309546:
	adds r0, r4, #0
	mov r1, r8
	bl sub_08309E38
	lsls r0, r0, #24
	cmp r0, #0
	beq .L0830955A
	ldr r0, [sp, #16]
	bl sub_08309D50
.L0830955A:
	adds r0, r4, #0
	bl sub_08316910
	adds r4, #1
	cmp r4, #28
	bls .L08309546
	movs r4, #31
.L08309568:
	adds r0, r4, #0
	mov r1, r9
	bl sub_08314AC4
	lsls r0, r0, #24
	cmp r0, #0
	beq .L0830957C
	adds r0, r5, #0
	bl sub_08309D50
.L0830957C:
	adds r0, r4, #0
	bl sub_08316910
	adds r4, #1
	cmp r4, #32
	bls .L08309568
	b .L083096DA
.L0830958A:
	movs r4, #4
	add r6, sp, #24
	add r7, sp, #28
	add r0, sp, #32
	mov r8, r0
	add r0, sp, #36
	mov r9, r0
	add r0, sp, #40
	mov sl, r0
.L0830959C:
	adds r0, r4, #0
	adds r1, r6, #0
	bl sub_08314AC4
	lsls r0, r0, #24
	cmp r0, #0
	beq .L083095B0
	adds r0, r5, #0
	bl sub_08309D50
.L083095B0:
	adds r0, r4, #0
	bl sub_08316910
	adds r4, #1
	cmp r4, #7
	bls .L0830959C
	movs r4, #11
.L083095BE:
	adds r0, r4, #0
	adds r1, r7, #0
	bl sub_08314AC4
	lsls r0, r0, #24
	cmp r0, #0
	beq .L083095D2
	adds r0, r5, #0
	bl sub_08309D50
.L083095D2:
	adds r0, r4, #0
	bl sub_08316910
	adds r4, #1
	cmp r4, #14
	bls .L083095BE
	movs r4, #19
.L083095E0:
	adds r0, r4, #0
	mov r1, r8
	bl sub_08314AC4
	lsls r0, r0, #24
	cmp r0, #0
	beq .L083095F4
	adds r0, r5, #0
	bl sub_08309D50
.L083095F4:
	adds r0, r4, #0
	bl sub_08316910
	adds r4, #1
	cmp r4, #22
	bls .L083095E0
	movs r4, #24
.L08309602:
	adds r0, r4, #0
	mov r1, r9
	bl sub_08309E38
	lsls r0, r0, #24
	cmp r0, #0
	beq .L08309616
	ldr r0, [sp, #36]
	bl sub_08309D50
.L08309616:
	adds r0, r4, #0
	bl sub_08316910
	adds r4, #1
	cmp r4, #28
	bls .L08309602
	movs r4, #30
.L08309624:
	adds r0, r4, #0
	mov r1, sl
	bl sub_08314AC4
	lsls r0, r0, #24
	cmp r0, #0
	beq .L08309638
	adds r0, r5, #0
	bl sub_08309D50
.L08309638:
	adds r0, r4, #0
	bl sub_08316910
	adds r4, #2
	cmp r4, #32
	bls .L08309624
	b .L083096DA
.L08309646:
	movs r4, #4
	add r6, sp, #44
	add r7, sp, #48
	add r0, sp, #52
	mov r8, r0
	add r0, sp, #56
	mov r9, r0
.L08309654:
	adds r0, r4, #0
	adds r1, r6, #0
	bl sub_08314AC4
	lsls r0, r0, #24
	cmp r0, #0
	beq .L08309668
	adds r0, r5, #0
	bl sub_08309D50
.L08309668:
	adds r0, r4, #0
	bl sub_08316910
	adds r4, #1
	cmp r4, #7
	bls .L08309654
	movs r4, #11
.L08309676:
	adds r0, r4, #0
	adds r1, r7, #0
	bl sub_08314AC4
	lsls r0, r0, #24
	cmp r0, #0
	beq .L0830968A
	adds r0, r5, #0
	bl sub_08309D50
.L0830968A:
	adds r0, r4, #0
	bl sub_08316910
	adds r4, #1
	cmp r4, #18
	bls .L08309676
	movs r4, #24
.L08309698:
	adds r0, r4, #0
	mov r1, r8
	bl sub_08309E38
	lsls r0, r0, #24
	cmp r0, #0
	beq .L083096AC
	ldr r0, [sp, #52]
	bl sub_08309D50
.L083096AC:
	adds r0, r4, #0
	bl sub_08316910
	adds r4, #1
	cmp r4, #28
	bls .L08309698
	movs r4, #30
.L083096BA:
	adds r0, r4, #0
	mov r1, r9
	bl sub_08314AC4
	lsls r0, r0, #24
	cmp r0, #0
	beq .L083096CE
	adds r0, r5, #0
	bl sub_08309D50
.L083096CE:
	adds r0, r4, #0
	bl sub_08316910
	adds r4, #1
	cmp r4, #31
	bls .L083096BA
.L083096DA:
	add sp, #60
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov sl, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x70812100
	.4byte 0x714170C1
	.4byte 0x32C81C02
	.4byte 0x60114902
	.4byte 0x490230D4
	.4byte 0x47706001
	.4byte 0x0830970D
	.4byte 0x08309E75
