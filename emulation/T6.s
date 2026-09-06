/	module name t6

	.shri

	.globl ml_
ml_:
	link	a6, $0
	pea	8(a6)
	move.l	12(a6), -(a7)
	jsr	llmul
	addq	$8, a7
	unlk	a6
	rts
	.globl dl_
dl_:
	link	a6, $0
	pea	12(a6)
	move.l	8(a6), -(a7)
	jsr	lldiv
	addq	$8, a7
	unlk	a6
	rts
	.globl rl_
rl_:
	link	a6, $0
	pea	12(a6)
	move.l	8(a6), -(a7)
	jsr	llrem
	addq	$8, a7
	unlk	a6
	rts
	.globl al_
al_:
	link	a6, $0
	move.l	12(a6), d0
	add.l	8(a6), d0
	unlk	a6
	rts
	.globl sl_
sl_:
	link	a6, $0
	move.l	8(a6), d0
	sub.l	12(a6), d0
	unlk	a6
	rts
	.globl mu_
mu_:
	link	a6, $0
	pea	8(a6)
	move.l	12(a6), -(a7)
	jsr	vlmul
	addq	$8, a7
	unlk	a6
	rts
	.globl du_
du_:
	link	a6, $0
	pea	12(a6)
	move.l	8(a6), -(a7)
	jsr	vldiv
	addq	$8, a7
	unlk	a6
	rts
	.globl mc_
mc_:
	link	a6, $0
	moveq	$3, d0
	move.l	d0, -(a7)
	move.l	8(a6), -(a7)
	jsr	lrmul
	addq	$8, a7
	unlk	a6
	rts
	.globl fc_
fc_:
	link	a6, $0
	pea	16(a6)
	move.l	12(a6), -(a7)
	move.l	8(a6), -(a7)
	jsr	ilcmp
	lea	12(a7), a7
	tst	d0
	bge.s	L10001
	moveq	$1, d0
	bra.s	L9
L10001:
	clr	d0
L9:
	unlk	a6
	rts
	.globl fi_
fi_:
	link	a6, $0
	move.l	12(a6), -(a7)
	move.l	8(a6), -(a7)
	jsr	ldcvt
	addq	$8, a7
	unlk	a6
	rts
	.globl id_
id_:
	link	a6, $0
	move.l	8(a6), -(a7)
	jsr	dlcvt
	addq	$4, a7
	unlk	a6
	rts
	.globl ff_
ff_:
	link	a6, $0
	pea	16(a6)
	move.l	12(a6), -(a7)
	move.l	8(a6), -(a7)
	jsr	dladd
	lea	12(a7), a7
	unlk	a6
	rts
