/	module name t8b

	.shri

	.globl f_
f_:
	link	a6, $-4
	clr	-4(a6)
	clr	-2(a6)
L4:
	move	-2(a6), d0
	cmp	10(a6), d0
	bge.s	L2
	cmpi	$1, 8(a6)
	bne.s	L5
L20003:
	jsr	g_
	jsr	g_
	addq	$1, -4(a6)
L3:
	addq	$1, -2(a6)
	bra.s	L4
L5:
	cmpi	$2, 8(a6)
	beq.s	L20003
	move	-4(a6), d0
	addq	$2, d0
	move	d0, -4(a6)
	bra.s	L3
L2:
	move	-4(a6), d0
	unlk	a6
	rts
