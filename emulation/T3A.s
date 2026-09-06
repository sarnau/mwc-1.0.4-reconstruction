/	module name t3a

	.shri

	.globl f_
f_:
	link	a6, $0
	cmpi	$1, 8(a6)
	bne.s	L2
L20004:
	jsr	g_
	jsr	g_
	jsr	g_
	clr	d0
	bra.s	L1
L2:
	cmpi	$2, 8(a6)
	beq.s	L20004
	move	8(a6), d0
L1:
	unlk	a6
	rts
