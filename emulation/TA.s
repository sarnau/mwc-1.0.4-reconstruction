/	module name ta

	.shri

	.globl f_
f_:
	link	a6, $0
	tst	8(a6)
	jsr	g_
	jsr	g_
	moveq	$5, d0
	unlk	a6
	rts
