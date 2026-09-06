/	module name factor

	.shri

	.globl main_
main_:
	link	a6, $-16
	movem.l	$12288, (a7)
	movea.l	10(a6), a5
	cmpi	$1, 8(a6)
	beq.s	L7
L4:
	addq.l	$4, a5
	movea.l	a5, a0
	move.l	(a0), d1
	movea.l	d1, a4
	move.l	a4, d0
	beq	L5
	clr	-(a7)
	jsr	dicvt
	addq	$2, a7
	move.l	d1, -(a7)
	move.l	d0, -(a7)
	move.l	a4, -(a7)
	jsr	atod_
	addq	$4, a7
	move.l	d0, -8(a6)
	move.l	d1, -4(a6)
	move.l	d1, -(a7)
	move.l	d0, -(a7)
	jsr	ircmp
	lea	16(a7), a7
	tst	d0
	beq.s	L5
	move.l	-4(a6), -(a7)
	move.l	-8(a6), -(a7)
	jsr	factor_
	addq	$8, a7
	bra.s	L4
L7:
	jsr	getnum_
	movea.l	d0, a4
	move.l	a4, d0
	beq.s	L5
	clr	-(a7)
	jsr	dicvt
	addq	$2, a7
	move.l	d1, -(a7)
	move.l	d0, -(a7)
	move.l	a4, -(a7)
	jsr	atod_
	addq	$4, a7
	move.l	d0, -8(a6)
	move.l	d1, -4(a6)
	move.l	d1, -(a7)
	move.l	d0, -(a7)
	jsr	ircmp
	lea	16(a7), a7
	tst	d0
	beq.s	L5
	move.l	-4(a6), -(a7)
	move.l	-8(a6), -(a7)
	jsr	factor_
	addq	$8, a7
	bra.s	L7
L5:
	clr	d0
	movem.l	-16(a6), $12288
	unlk	a6
	rts
	.globl die_
die_:

	.strn

L9:
	.byte	37
	.byte	114
	.byte	10
	.byte	0

	.shri

	link	a6, $0
	pea	8(a6)
	move.l	$L9, -(a7)
	move.l	$_stderr_, -(a7)
	jsr	fprintf_
	lea	12(a7), a7
	moveq	$1, d0
	move	d0, -(a7)
	jsr	exit_
	addq	$2, a7
	unlk	a6
	rts
	.globl usage_
usage_:

	.strn

L11:
	.byte	117
	.byte	115
	.byte	97
	.byte	103
	.byte	101
	.byte	58
	.byte	32
	.byte	102
	.byte	97
	.byte	99
	.byte	116
	.byte	111
	.byte	114
	.byte	32
	.byte	91
	.byte	110
	.byte	117
	.byte	109
	.byte	98
	.byte	101
	.byte	114
	.byte	32
	.byte	110
	.byte	117
	.byte	109
	.byte	98
	.byte	101
	.byte	114
	.byte	32
	.byte	46
	.byte	46
	.byte	46
	.byte	93
	.byte	0

	.shri

	link	a6, $0
	move.l	$L11, -(a7)
	jsr	die_
	addq	$4, a7
	unlk	a6
	rts
	.globl getnum_
getnum_:

	.bssd

	.even
L13:
	.blkb	0xC9

	.shri


	.strn

L23:
	.byte	78
	.byte	117
	.byte	109
	.byte	98
	.byte	101
	.byte	114
	.byte	32
	.byte	116
	.byte	111
	.byte	111
	.byte	32
	.byte	98
	.byte	105
	.byte	103
	.byte	0

	.shri

	link	a6, $-8
	movem.l	$8320, (a7)
L16:
	move.l	$_stdin_, -(a7)
	jsr	fgetc_
	addq	$4, a7
	move.b	d0, d7
	move.b	d7, d0
	ext	d0
	andi	$-128, d0
	bne.s	L14
	move.b	d7, d0
	ext	d0
	addq	$1, d0
	movea	d0, a0
	adda.l	$_ctype_, a0
	move.b	(a0), d0
	ext	d0
	andi	$16, d0
	bne.s	L16
L14:
	move.b	d7, d0
	ext	d0
	andi	$-128, d0
	bne.s	L10002
	move.b	d7, d0
	ext	d0
	move	d0, -(a7)
	jsr	todigit_
	addq	$2, a7
	cmpi	$16, d0
	bne.s	L17
L10002:
	clr.l	d0
	bra.s	L12
L17:
	movea.l	$L13, a5
L20:
	move.b	d7, d0
	ext	d0
	andi	$-128, d0
	bne.s	L18
	move.b	d7, d0
	ext	d0
	addq	$1, d0
	movea	d0, a0
	adda.l	$_ctype_, a0
	move.b	(a0), d0
	ext	d0
	andi	$16, d0
	bne.s	L18
	cmpa.l	$L13+200, a5
	bhs.s	L21
	move.b	d7, d0
	ext	d0
	move.b	d0, (a5)+
L21:
	move.l	$_stdin_, -(a7)
	jsr	fgetc_
	addq	$4, a7
	move.b	d0, d7
	bra.s	L20
L18:
	cmpa.l	$L13+200, a5
	blo.s	L22
	move.l	$L23, -(a7)
	jsr	die_
	addq	$4, a7
L22:
	clr.b	(a5)+
	move.l	$L13, d0
L12:
	movem.l	-8(a6), $8320
	unlk	a6
	rts
	.globl todigit_
todigit_:
	link	a6, $-4
	movem.l	$128, (a7)
	move	8(a6), d7
	move	d7, d0
	andi	$-128, d0
	bne.s	L20001
	move	d7, d0
	addq	$1, d0
	movea	d0, a0
	adda.l	$_ctype_, a0
	move.b	(a0), d0
	ext	d0
	andi	$8, d0
	beq.s	L26
	move	d7, d0
	subi	$48, d0
	bra.s	L24
L26:
	move	d7, d0
	addq	$1, d0
	movea	d0, a0
	adda.l	$_ctype_, a0
	move.b	(a0), d0
	ext	d0
	andi	$1, d0
	beq.s	L27
	move	d7, -(a7)
	jsr	tolower_
	addq	$2, a7
	move	d0, d7
L27:
	cmpi	$97, d7
	blt.s	L20001
	cmpi	$102, d7
	bgt.s	L20001
	move	d7, d0
	subi	$87, d0
	bra.s	L24
L20001:
	moveq	$16, d0
L24:
	movem.l	-4(a6), $128
	unlk	a6
	rts
	.globl factor_
factor_:

	.strn

L32:
	.byte	50
	.byte	32
	.byte	0

	.shri


	.strn

L40:
	.byte	37
	.byte	46
	.byte	48
	.byte	102
	.byte	32
	.byte	0

	.shri


	.strn

L42:
	.byte	37
	.byte	46
	.byte	48
	.byte	102
	.byte	0

	.shri

	link	a6, $-24
L31:
	pea	8(a6)
	moveq	$1, d0
	move	d0, -(a7)
	jsr	dicvt
	addq	$2, a7
	move.l	d1, -(a7)
	move.l	d0, -(a7)
	jsr	ilcmp
	lea	12(a7), a7
	tst	d0
	bge.s	L30
	clr	-(a7)
	jsr	dicvt
	addq	$2, a7
	move.l	d1, -(a7)
	move.l	d0, -(a7)
	pea	-8(a6)
	moveq	$2, d0
	move	d0, -(a7)
	jsr	dicvt
	addq	$2, a7
	move.l	d1, -(a7)
	move.l	d0, -(a7)
	move.l	12(a6), -(a7)
	move.l	8(a6), -(a7)
	jsr	drdiv
	lea	16(a7), a7
	move.l	d1, -(a7)
	move.l	d0, -(a7)
	jsr	modf_
	lea	12(a7), a7
	move.l	d1, -(a7)
	move.l	d0, -(a7)
	jsr	ircmp
	lea	16(a7), a7
	tst	d0
	bne.s	L30
	move.l	$L32, -(a7)
	jsr	printf_
	addq	$4, a7
	move.l	-8(a6), d0
	move.l	-4(a6), d1
	move.l	d0, 8(a6)
	move.l	d1, 12(a6)
	bra	L31
L30:
	move.l	12(a6), -(a7)
	move.l	8(a6), -(a7)
	jsr	sqrt_
	addq	$8, a7
	move.l	d0, -16(a6)
	move.l	d1, -12(a6)
	moveq	$3, d0
	move	d0, -(a7)
	jsr	dicvt
	addq	$2, a7
	move.l	d0, -24(a6)
	move.l	d1, -20(a6)
L35:
	pea	-16(a6)
	move.l	-20(a6), -(a7)
	move.l	-24(a6), -(a7)
	jsr	ilcmp
	lea	12(a7), a7
	tst	d0
	bgt	L33
	clr	-(a7)
	jsr	dicvt
	addq	$2, a7
	move.l	d1, -(a7)
	move.l	d0, -(a7)
	pea	-8(a6)
	pea	-24(a6)
	move.l	12(a6), -(a7)
	move.l	8(a6), -(a7)
	jsr	dldiv
	lea	12(a7), a7
	move.l	d1, -(a7)
	move.l	d0, -(a7)
	jsr	modf_
	lea	12(a7), a7
	move.l	d1, -(a7)
	move.l	d0, -(a7)
	jsr	ircmp
	lea	16(a7), a7
	tst	d0
	beq.s	L39
L34:
	moveq	$2, d0
	move	d0, -(a7)
	jsr	dicvt
	addq	$2, a7
	move.l	d1, -(a7)
	move.l	d0, -(a7)
	pea	-24(a6)
	jsr	ddradd
	lea	12(a7), a7
	bra	L35
L39:
	move.l	-20(a6), -(a7)
	move.l	-24(a6), -(a7)
	move.l	$L40, -(a7)
	jsr	printf_
	lea	12(a7), a7
	move.l	-8(a6), d0
	move.l	-4(a6), d1
	move.l	d0, 8(a6)
	move.l	d1, 12(a6)
	clr	-(a7)
	jsr	dicvt
	addq	$2, a7
	move.l	d1, -(a7)
	move.l	d0, -(a7)
	pea	-8(a6)
	pea	-24(a6)
	move.l	12(a6), -(a7)
	move.l	8(a6), -(a7)
	jsr	dldiv
	lea	12(a7), a7
	move.l	d1, -(a7)
	move.l	d0, -(a7)
	jsr	modf_
	lea	12(a7), a7
	move.l	d1, -(a7)
	move.l	d0, -(a7)
	jsr	ircmp
	lea	16(a7), a7
	tst	d0
	beq.s	L39
	move.l	12(a6), -(a7)
	move.l	8(a6), -(a7)
	jsr	sqrt_
	addq	$8, a7
	move.l	d0, -16(a6)
	move.l	d1, -12(a6)
	bra	L34
L33:
	pea	8(a6)
	moveq	$1, d0
	move	d0, -(a7)
	jsr	dicvt
	addq	$2, a7
	move.l	d1, -(a7)
	move.l	d0, -(a7)
	jsr	ilcmp
	lea	12(a7), a7
	tst	d0
	bge.s	L41
	move.l	12(a6), -(a7)
	move.l	8(a6), -(a7)
	move.l	$L42, -(a7)
	jsr	printf_
	lea	12(a7), a7
L41:
	move.l	$_stdout_, -(a7)
	moveq	$10, d0
	move	d0, -(a7)
	jsr	fputc_
	addq	$6, a7
	unlk	a6
	rts
