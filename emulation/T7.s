/	module name t7

	.shri

	.globl f_
f_:
	link	a6, $0
	cmpi	$1, 8(a6)
	bne.s	L2
	jsr	g_
	jsr	g_
L20002:
	jsr	g_
	moveq	$7, d0
	bra.s	L1
L2:
	cmpi	$2, 8(a6)
	beq.s	L20002
	clr	d0
L1:
	unlk	a6
	rts
