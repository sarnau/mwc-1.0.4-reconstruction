/	module name t4b

	.shri

	.globl f_
f_:
	link	a6, $0
	cmpi	$1, 8(a6)
	beq.s	L3
	cmpi	$2, 8(a6)
	beq.s	L3
	move	8(a6), d0
	bra.s	L1
L3:
	jsr	g_
	clr	d0
L1:
	unlk	a6
	rts
