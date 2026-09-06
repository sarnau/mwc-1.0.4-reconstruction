/	module name t

	.shri

	.globl t1_
t1_:
	link	a6, $0
	tst	8(a6)
	bne.s	L10001
	moveq	$1, d0
	bra.s	L1
L10001:
	clr	d0
L1:
	unlk	a6
	rts
	.globl t2_
t2_:
	link	a6, $0

	.shrd

	.even
L10004:
	.word	10
	.long	L5
	.word	50
	.long	L6
	.word	90
	.long	L4
	.word	10
	.long	L3

	.shri

	move	8(a6), d0
	movea.l	$L10004, a0
	move	$3, d1
	bra.s	L10005
L10006:
	addq	$4, a0
L10005:
	cmp	(a0)+, d0
	dbeq	d1,	L10006
	movea.l	(a0), a0
	jmp	(a0)
L3:
	clr	d0
	bra.s	L2
L4:
	moveq	$1, d0
	bra.s	L2
L5:
	moveq	$2, d0
	bra.s	L2
L6:
	moveq	$3, d0
L2:
	unlk	a6
	rts
	.globl t3a_
t3a_:

	.strn

L8:
	.byte	100
	.byte	117
	.byte	112
	.byte	0

	.shri

	link	a6, $0
	move.l	$L8, d0
	unlk	a6
	rts
	.globl t3b_
t3b_:

	.strn

L10:
	.byte	100
	.byte	117
	.byte	112
	.byte	0

	.shri

	link	a6, $0
	move.l	$L10, d0
	unlk	a6
	rts
	.globl t4f_
t4f_:
	link	a6, $-4
	clr	-2(a6)
	clr	-4(a6)
L14:
	move	-4(a6), d0
	cmp	8(a6), d0
	bge.s	L12
	move	-4(a6), d0
	add	d0, -2(a6)
	addq	$1, -4(a6)
	bra.s	L14
L12:
	move	-2(a6), d0
	unlk	a6
	rts
	.globl t4w_
t4w_:
	link	a6, $-4
	clr	-2(a6)
	clr	-4(a6)
L17:
	move	-4(a6), d0
	cmp	8(a6), d0
	bge.s	L16
	move	-4(a6), d0
	add	d0, -2(a6)
	addq	$1, -4(a6)
	bra.s	L17
L16:
	move	-2(a6), d0
	unlk	a6
	rts
