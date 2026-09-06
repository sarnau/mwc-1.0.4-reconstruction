/	module name t2

	.shrd

	.globl rotab_
rotab_:
	.word	1
	.word	2
	.word	3
	.word	4

	.prvd

	.globl rwtab_
rwtab_:
	.word	5
	.word	6
	.word	7
	.word	8
	.comm	bsstab_, 8

	.shri

	.globl l2a_
l2a_:
	link	a6, $-2
	moveq	$7, d0
	move	d0, -2(a6)
	move	-2(a6), d0
	unlk	a6
	rts
	.globl l2b_
l2b_:

	.prvd

	.even
L3:
	.word	7

	.shri

	link	a6, $0
	move	L3, d0
	unlk	a6
	rts
	.globl l2c_
l2c_:
	link	a6, $0

	.shrd

	.even
L5:
	.word	9

	.shri

	move	L5, d0
	unlk	a6
	rts
