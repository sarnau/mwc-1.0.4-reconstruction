/	module name t5

	.shri

	.globl f_
f_:
	link	a6, $0
	tst	8(a6)
	bne.s	L4
	jsr	g_
	clr	d0
	bra.s	L1
L4:
	moveq	$2, d0
L1:
	unlk	a6
	rts
