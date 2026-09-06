000000|movea.l|$4(a7), a5
000004|movea.l|$18(a5), a0
000008|adda.l|$1c(a5), a0
00000C|movea.l|$2c(a5), a2
000010|clr.l|d0
000012|movea.l|a0, a1
000014|move.l|a2, (a1)
000016|movea.l|a2, a3
000018|movea.l|(a1)+, a2
00001A|tst.b|(a2)+
00001C|bne.b|$1a
00001E|move.l|a2, (a1)
000020|tst.b|(a2)
000022|beq.b|$60
000024|cmpi.b|#$41, (a3)+
000028|bne.b|$16
00002A|cmpi.b|#$52, (a3)+
00002E|bne.b|$16
000030|cmpi.b|#$47, (a3)+
000034|bne.b|$16
000036|cmpi.b|#$56, (a3)+
00003A|bne.b|$16
00003C|cmpi.b|#$3d, (a3)+
000040|bne.b|$4c
000042|tst.b|(a3)
000044|beq.b|$4c
000046|move.l|a3, $8cd4.l
00004C|clr.l|(a1)+
00004E|move.l|a1, d0
000050|move.l|a2, (a1)
000052|movea.l|a2, a3
000054|movea.l|(a1)+, a2
000056|tst.b|(a2)+
000058|bne.b|$56
00005A|move.l|a2, (a1)
00005C|tst.b|(a2)
00005E|bne.b|$52
000060|clr.l|(a1)+
000062|move.l|d0, d3
000064|bne.b|$98
000066|move.l|a1, d0
000068|move.l|#$816c, (a1)+
00006E|lea.l|$80(a5), a2
000072|move.b|(a2)+, d2
000074|ext.w|d2
000076|clr.b|(a2, d2.w)
00007A|moveq|#$20, d1
00007C|move.b|(a2)+, d2
00007E|beq.b|$96
000080|cmp.b|d1, d2
000082|beq.b|$7c
000084|subq.w|#$1, a2
000086|move.l|a2, (a1)+
000088|move.b|(a2)+, d2
00008A|beq.b|$96
00008C|cmp.b|d1, d2
00008E|bne.b|$88
000090|clr.b|-$1(a2)
000094|bra.b|$7c
000096|clr.l|(a1)+
000098|move.l|a1, d1
00009A|adda.l|$8d26.l, a1
0000A0|move.l|d1, $8d26.l
0000A6|movea.l|a1, a7
0000A8|move.l|a1, $4(a5)
0000AC|move.l|a5, -(a7)
0000AE|move.l|a0, $812c.l
0000B4|move.l|a0, -(a7)
0000B6|move.l|d0, -(a7)
0000B8|sub.l|d0, d1
0000BA|asr.l|#$2, d1
0000BC|subq.w|#$1, d1
0000BE|move.w|d1, -(a7)
0000C0|suba.l|a5, a1
0000C2|move.l|a1, -(a7)
0000C4|move.l|a5, -(a7)
0000C6|clr.w|-(a7)
0000C8|move.w|#$4a, -(a7)
0000CC|trap|#$1
0000CE|adda.w|#$c, a7
0000D2|tst.l|d3
0000D4|bne.b|$f6
0000D6|moveq|#$2, d0
0000D8|move.w|d0, -(a7)
0000DA|jsr|$6bfe.l
0000E0|moveq|#$2, d0
0000E2|move.w|d0, (a7)
0000E4|clr.w|-(a7)
0000E6|jsr|$6bfe.l
0000EC|move.w|d0, (a7)
0000EE|jsr|$6c56.l
0000F4|addq.w|#$4, a7
0000F6|suba.w|a6, a6
0000F8|jsr|$2fd2.l
0000FE|adda.w|#$a, a7
000102|move.w|d0, -(a7)
000104|jsr|$6af4.l
00010A|move.w|#$4c, -(a7)
00010E|trap|#$1
000110|link.w|a6, #$0
000114|jsr|$4fcc.l
00011A|unlk|a6
00011C|rts|
00011E|link.w|a6, #$0
000122|movea.l|$8e1e.l, a0
000128|clr.w|$10(a0)
00012C|moveq|#$1, d0
00012E|unlk|a6
000130|rts|
000132|link.w|a6, #$fff8
000136|movem.l|d7/a5, (a7)
00013A|move.w|$a(a6), d7
00013E|tst.w|d7
000140|bge.b|$156
000142|move.w|d7, d0
000144|neg.w|d0
000146|move.w|d0, -(a7)
000148|move.w|$8(a6), -(a7)
00014C|jsr|$1ea.l
000152|addq.w|#$4, a7
000154|bra.b|$1be
000156|move.w|d7, d0
000158|subq.w|#$1, d7
00015A|tst.w|d0
00015C|beq.b|$1bc
00015E|movea.l|$8e1e.l, a0
000164|tst.w|$10(a0)
000168|bne.b|$1b0
00016A|movea.l|$8e1a.l, a2
000170|movea.l|$8e1e.l, a1
000176|movea.l|$c(a1), a0
00017A|move.l|$4(a0), d1
00017E|movea.l|d1, a5
000180|move.l|a5, d0
000182|cmp.l|$10(a2), d0
000186|bne.b|$18c
000188|clr.w|d0
00018A|bra.b|$1be
00018C|movea.l|$8e1e.l, a0
000192|move.l|a5, $c(a0)
000196|movea.l|$8e1e.l, a0
00019C|move.w|$a(a5), $10(a0)
0001A2|movea.l|$8e1e.l, a0
0001A8|ori.b|#$2, $1b(a0)
0001AE|bra.b|$156
0001B0|movea.l|$8e1e.l, a0
0001B6|subq.w|#$1, $10(a0)
0001BA|bra.b|$156
0001BC|moveq|#$1, d0
0001BE|movem.l|-$8(a6), d7/a5
0001C4|unlk|a6
0001C6|rts|
0001C8|link.w|a6, #$0
0001CC|movea.l|$8e1e.l, a1
0001D2|movea.l|$c(a1), a0
0001D6|move.w|$a(a0), d0
0001DA|movea.l|$8e1e.l, a0
0001E0|move.w|d0, $10(a0)
0001E4|moveq|#$1, d0
0001E6|unlk|a6
0001E8|rts|
0001EA|link.w|a6, #$fffc
0001EE|movem.l|d7, (a7)
0001F2|move.w|$a(a6), d7
0001F6|tst.w|d7
0001F8|bge.b|$20e
0001FA|move.w|d7, d0
0001FC|neg.w|d0
0001FE|move.w|d0, -(a7)
000200|move.w|$8(a6), -(a7)
000204|jsr|$132.l
00020A|addq.w|#$4, a7
00020C|bra.b|$286
00020E|move.w|d7, d0
000210|subq.w|#$1, d7
000212|tst.w|d0
000214|beq.b|$284
000216|movea.l|$8e1e.l, a0
00021C|movea.l|$c(a0), a1
000220|movea.l|$8e1e.l, a0
000226|move.w|$10(a0), d0
00022A|cmp.w|$a(a1), d0
00022E|bne.b|$278
000230|movea.l|$8e1a.l, a1
000236|movea.l|$8e1e.l, a0
00023C|move.l|$c(a0), d0
000240|cmp.l|$10(a1), d0
000244|bne.b|$24a
000246|clr.w|d0
000248|bra.b|$286
00024A|movea.l|$8e1e.l, a1
000250|movea.l|$c(a1), a0
000254|move.l|(a0), d0
000256|movea.l|$8e1e.l, a0
00025C|move.l|d0, $c(a0)
000260|movea.l|$8e1e.l, a0
000266|clr.w|$10(a0)
00026A|movea.l|$8e1e.l, a0
000270|ori.b|#$2, $1b(a0)
000276|bra.b|$20e
000278|movea.l|$8e1e.l, a0
00027E|addq.w|#$1, $10(a0)
000282|bra.b|$20e
000284|moveq|#$1, d0
000286|movem.l|-$4(a6), d7
00028C|unlk|a6
00028E|rts|
000290|link.w|a6, #$0
000294|movea.l|$8e1a.l, a1
00029A|movea.l|$10(a1), a0
00029E|move.l|(a0), d0
0002A0|movea.l|$8e1e.l, a0
0002A6|move.l|d0, $c(a0)
0002AA|movea.l|$8e1e.l, a0
0002B0|clr.w|$10(a0)
0002B4|movea.l|$8e1e.l, a0
0002BA|ori.b|#$8, $1b(a0)
0002C0|moveq|#$1, d0
0002C2|unlk|a6
0002C4|rts|
0002C6|link.w|a6, #$0
0002CA|movea.l|$8e1a.l, a0
0002D0|move.l|$10(a0), d0
0002D4|movea.l|$8e1e.l, a0
0002DA|move.l|d0, $c(a0)
0002DE|movea.l|$8e1e.l, a0
0002E4|clr.w|$10(a0)
0002E8|movea.l|$8e1e.l, a0
0002EE|ori.b|#$8, $1b(a0)
0002F4|moveq|#$1, d0
0002F6|unlk|a6
0002F8|rts|
0002FA|link.w|a6, #$fffc
0002FE|movem.l|a5, (a7)
000302|tst.w|$a(a6)
000306|bge.b|$31e
000308|move.w|$a(a6), d0
00030C|neg.w|d0
00030E|move.w|d0, -(a7)
000310|move.w|$8(a6), -(a7)
000314|jsr|$39a.l
00031A|addq.w|#$4, a7
00031C|bra.b|$390
00031E|move.w|$8e16.l, d0
000324|andi.w|#$1, d0
000328|bne.b|$334
00032A|move.w|$8e10.l, $8e18.l
000334|ori.w|#$1, $8e14.l
00033C|movea.l|$8e1e.l, a0
000342|move.l|$c(a0), d0
000346|movea.l|d0, a5
000348|move.w|$a(a6), d0
00034C|subq.w|#$1, $a(a6)
000350|tst.w|d0
000352|beq.b|$364
000354|movea.l|$8e1a.l, a0
00035A|cmpa.l|$10(a0), a5
00035E|beq.b|$364
000360|movea.l|(a5), a5
000362|bra.b|$348
000364|movea.l|$8e1e.l, a0
00036A|move.l|a5, $c(a0)
00036E|move.l|a5, -(a7)
000370|jsr|$440.l
000376|addq.w|#$4, a7
000378|movea.l|$8e1e.l, a0
00037E|move.w|d0, $10(a0)
000382|movea.l|$8e1e.l, a0
000388|ori.b|#$2, $1b(a0)
00038E|moveq|#$1, d0
000390|movem.l|-$4(a6), a5
000396|unlk|a6
000398|rts|
00039A|link.w|a6, #$fffc
00039E|movem.l|a5, (a7)
0003A2|tst.w|$a(a6)
0003A6|bge.b|$3be
0003A8|move.w|$a(a6), d0
0003AC|neg.w|d0
0003AE|move.w|d0, -(a7)
0003B0|move.w|$8(a6), -(a7)
0003B4|jsr|$2fa.l
0003BA|addq.w|#$4, a7
0003BC|bra.b|$436
0003BE|move.w|$8e16.l, d0
0003C4|andi.w|#$1, d0
0003C8|bne.b|$3d4
0003CA|move.w|$8e10.l, $8e18.l
0003D4|ori.w|#$1, $8e14.l
0003DC|movea.l|$8e1e.l, a0
0003E2|move.l|$c(a0), d0
0003E6|movea.l|d0, a5
0003E8|move.w|$a(a6), d0
0003EC|subq.w|#$1, $a(a6)
0003F0|tst.w|d0
0003F2|beq.b|$40a
0003F4|movea.l|$8e1a.l, a0
0003FA|move.l|$4(a5), d0
0003FE|cmp.l|$10(a0), d0
000402|beq.b|$40a
000404|movea.l|$4(a5), a5
000408|bra.b|$3e8
00040A|movea.l|$8e1e.l, a0
000410|move.l|a5, $c(a0)
000414|move.l|a5, -(a7)
000416|jsr|$440.l
00041C|addq.w|#$4, a7
00041E|movea.l|$8e1e.l, a0
000424|move.w|d0, $10(a0)
000428|movea.l|$8e1e.l, a0
00042E|ori.b|#$2, $1b(a0)
000434|moveq|#$1, d0
000436|movem.l|-$4(a6), a5
00043C|unlk|a6
00043E|rts|
000440|link.w|a6, #$ffec
000444|movem.l|d4-d7/a5, (a7)
000448|movea.l|$8(a6), a5
00044C|clr.w|d6
00044E|clr.w|d4
000450|cmp.w|$a(a5), d4
000454|beq.b|$492
000456|movea.w|d4, a0
000458|adda.l|a5, a0
00045A|move.b|$c(a0), d0
00045E|ext.w|d0
000460|andi.w|#$ff, d0
000464|move.w|d0, d7
000466|move.w|d6, d5
000468|cmpi.w|#$9, d7
00046C|bne.b|$474
00046E|ori.w|#$7, d5
000472|bra.b|$482
000474|cmpi.w|#$20, d7
000478|blt.b|$480
00047A|cmpi.w|#$7f, d7
00047E|bne.b|$482
000480|addq.w|#$1, d5
000482|addq.w|#$1, d5
000484|cmp.w|$8e18.l, d5
00048A|bgt.b|$492
00048C|move.w|d5, d6
00048E|addq.w|#$1, d4
000490|bra.b|$450
000492|move.w|d4, d0
000494|movem.l|-$14(a6), d4-d7/a5
00049A|unlk|a6
00049C|rts|
00049E|link.w|a6, #$fff8
0004A2|movem.l|d7/a5, (a7)
0004A6|move.w|$a(a6), d7
0004AA|tst.w|$8(a6)
0004AE|bne.b|$4c8
0004B0|movea.l|$8e1e.l, a0
0004B6|move.b|$19(a0), d0
0004BA|ext.w|d0
0004BC|subq.w|#$2, d0
0004BE|move.w|d0, d7
0004C0|tst.w|d7
0004C2|bgt.b|$4f2
0004C4|moveq|#$1, d7
0004C6|bra.b|$4f2
0004C8|tst.w|d7
0004CA|bge.b|$4e0
0004CC|move.w|d7, d0
0004CE|neg.w|d0
0004D0|move.w|d0, -(a7)
0004D2|move.w|$8(a6), -(a7)
0004D6|jsr|$54c.l
0004DC|addq.w|#$4, a7
0004DE|bra.b|$542
0004E0|movea.l|$8e1e.l, a0
0004E6|move.b|$19(a0), d1
0004EA|ext.w|d1
0004EC|move.w|d7, d0
0004EE|muls.w|d1, d0
0004F0|move.w|d0, d7
0004F2|movea.l|$8e1e.l, a0
0004F8|move.l|$8(a0), d0
0004FC|movea.l|d0, a5
0004FE|move.w|d7, d0
000500|subq.w|#$1, d7
000502|tst.w|d0
000504|beq.b|$516
000506|movea.l|$8e1a.l, a0
00050C|cmpa.l|$10(a0), a5
000510|beq.b|$516
000512|movea.l|(a5), a5
000514|bra.b|$4fe
000516|movea.l|$8e1e.l, a0
00051C|move.l|a5, $8(a0)
000520|movea.l|$8e1e.l, a0
000526|move.l|a5, $c(a0)
00052A|movea.l|$8e1e.l, a0
000530|clr.w|$10(a0)
000534|movea.l|$8e1e.l, a0
00053A|ori.b|#$8, $1b(a0)
000540|moveq|#$1, d0
000542|movem.l|-$8(a6), d7/a5
000548|unlk|a6
00054A|rts|
00054C|link.w|a6, #$fff8
000550|movem.l|d7/a5, (a7)
000554|move.w|$a(a6), d7
000558|tst.w|$8(a6)
00055C|bne.b|$576
00055E|movea.l|$8e1e.l, a0
000564|move.b|$19(a0), d0
000568|ext.w|d0
00056A|subq.w|#$2, d0
00056C|move.w|d0, d7
00056E|tst.w|d7
000570|bgt.b|$5a0
000572|moveq|#$1, d7
000574|bra.b|$5a0
000576|tst.w|d7
000578|bge.b|$58e
00057A|move.w|d7, d0
00057C|neg.w|d0
00057E|move.w|d0, -(a7)
000580|move.w|$8(a6), -(a7)
000584|jsr|$49e.l
00058A|addq.w|#$4, a7
00058C|bra.b|$5f6
00058E|movea.l|$8e1e.l, a0
000594|move.b|$19(a0), d1
000598|ext.w|d1
00059A|move.w|d7, d0
00059C|muls.w|d1, d0
00059E|move.w|d0, d7
0005A0|movea.l|$8e1e.l, a0
0005A6|move.l|$8(a0), d0
0005AA|movea.l|d0, a5
0005AC|move.w|d7, d0
0005AE|subq.w|#$1, d7
0005B0|tst.w|d0
0005B2|beq.b|$5ca
0005B4|movea.l|$8e1a.l, a0
0005BA|move.l|$4(a5), d0
0005BE|cmp.l|$10(a0), d0
0005C2|beq.b|$5ca
0005C4|movea.l|$4(a5), a5
0005C8|bra.b|$5ac
0005CA|movea.l|$8e1e.l, a0
0005D0|move.l|a5, $8(a0)
0005D4|movea.l|$8e1e.l, a0
0005DA|move.l|a5, $c(a0)
0005DE|movea.l|$8e1e.l, a0
0005E4|clr.w|$10(a0)
0005E8|movea.l|$8e1e.l, a0
0005EE|ori.b|#$8, $1b(a0)
0005F4|moveq|#$1, d0
0005F6|movem.l|-$8(a6), d7/a5
0005FC|unlk|a6
0005FE|rts|
000600|link.w|a6, #$0
000604|movea.l|$8e1e.l, a0
00060A|move.l|$c(a0), d0
00060E|movea.l|$8e1e.l, a0
000614|move.l|d0, $12(a0)
000618|movea.l|$8e1e.l, a0
00061E|move.w|$10(a0), d0
000622|movea.l|$8e1e.l, a0
000628|move.w|d0, $16(a0)
00062C|move.l|#$8170, -(a7)
000632|jsr|$19fc.l
000638|addq.w|#$4, a7
00063A|moveq|#$1, d0
00063C|unlk|a6
00063E|rts|
000640|link.w|a6, #$fff8
000644|movem.l|d7/a5, (a7)
000648|movea.l|$8e1e.l, a0
00064E|tst.l|$12(a0)
000652|bne.b|$666
000654|move.l|#$817b, -(a7)
00065A|jsr|$19fc.l
000660|addq.w|#$4, a7
000662|clr.w|d0
000664|bra.b|$6c8
000666|movea.l|$8e1e.l, a0
00066C|move.l|$c(a0), d0
000670|movea.l|d0, a5
000672|movea.l|$8e1e.l, a0
000678|move.w|$10(a0), d0
00067C|move.w|d0, d7
00067E|movea.l|$8e1e.l, a0
000684|move.l|$12(a0), d0
000688|movea.l|$8e1e.l, a0
00068E|move.l|d0, $c(a0)
000692|movea.l|$8e1e.l, a0
000698|move.w|$16(a0), d0
00069C|movea.l|$8e1e.l, a0
0006A2|move.w|d0, $10(a0)
0006A6|movea.l|$8e1e.l, a0
0006AC|move.l|a5, $12(a0)
0006B0|movea.l|$8e1e.l, a0
0006B6|move.w|d7, $16(a0)
0006BA|movea.l|$8e1e.l, a0
0006C0|ori.b|#$2, $1b(a0)
0006C6|moveq|#$1, d0
0006C8|movem.l|-$8(a6), d7/a5
0006CE|unlk|a6
0006D0|rts|
0006D2|link.w|a6, #$ffd4
0006D6|movem.l|d6-d7/a5, (a7)
0006DA|move.w|$a(a6), d7
0006DE|tst.w|$8(a6)
0006E2|bne.b|$716
0006E4|moveq|#$20, d0
0006E6|move.w|d0, -(a7)
0006E8|pea.l|-$20(a6)
0006EC|move.l|#$8192, -(a7)
0006F2|jsr|$1786.l
0006F8|lea.l|$a(a7), a7
0006FC|move.w|d0, d6
0006FE|cmpi.w|#$1, d0
000702|beq.b|$708
000704|move.w|d6, d0
000706|bra.b|$77c
000708|pea.l|-$20(a6)
00070C|jsr|$5f18.l
000712|addq.w|#$4, a7
000714|move.w|d0, d7
000716|tst.w|d7
000718|bgt.b|$72c
00071A|move.l|#$819e, -(a7)
000720|jsr|$19fc.l
000726|addq.w|#$4, a7
000728|clr.w|d0
00072A|bra.b|$77c
00072C|movea.l|$8e1a.l, a1
000732|movea.l|$10(a1), a0
000736|move.l|(a0), d0
000738|movea.l|d0, a5
00073A|cmpi.w|#$1, d7
00073E|beq.b|$75a
000740|movea.l|$8e1a.l, a0
000746|cmpa.l|$10(a0), a5
00074A|bne.b|$754
00074C|move.l|#$81a7, -(a7)
000752|bra.b|$720
000754|movea.l|(a5), a5
000756|subq.w|#$1, d7
000758|bra.b|$73a
00075A|movea.l|$8e1e.l, a0
000760|move.l|a5, $c(a0)
000764|movea.l|$8e1e.l, a0
00076A|clr.w|$10(a0)
00076E|movea.l|$8e1e.l, a0
000774|ori.b|#$2, $1b(a0)
00077A|moveq|#$1, d0
00077C|movem.l|-$2c(a6), d6-d7/a5
000782|unlk|a6
000784|rts|
000786|link.w|a6, #$ffe4
00078A|movem.l|d7/a4-a5, (a7)
00078E|moveq|#$10, d0
000790|move.w|d0, -(a7)
000792|pea.l|-$10(a6)
000796|move.l|#$81b6, -(a7)
00079C|jsr|$1786.l
0007A2|lea.l|$a(a7), a7
0007A6|move.w|d0, d7
0007A8|cmpi.w|#$1, d0
0007AC|beq.b|$7b4
0007AE|move.w|d7, d0
0007B0|bra.w|$8f4
0007B4|pea.l|-$10(a6)
0007B8|jsr|$3cd0.l
0007BE|addq.w|#$4, a7
0007C0|clr.w|-(a7)
0007C2|moveq|#$1, d0
0007C4|move.w|d0, -(a7)
0007C6|pea.l|-$10(a6)
0007CA|jsr|$d8c.l
0007D0|addq.w|#$8, a7
0007D2|movea.l|d0, a5
0007D4|move.l|a5, d0
0007D6|bne.b|$7de
0007D8|clr.w|d0
0007DA|bra.w|$8f4
0007DE|movea.l|$8e1a.l, a0
0007E4|subq.b|#$1, $14(a0)
0007E8|bne.b|$83a
0007EA|movea.l|$8e1e.l, a0
0007F0|move.l|$c(a0), d0
0007F4|movea.l|$8e1a.l, a0
0007FA|move.l|d0, $4(a0)
0007FE|movea.l|$8e1e.l, a0
000804|move.w|$10(a0), d0
000808|movea.l|$8e1a.l, a0
00080E|move.w|d0, $8(a0)
000812|movea.l|$8e1e.l, a0
000818|move.l|$12(a0), d0
00081C|movea.l|$8e1a.l, a0
000822|move.l|d0, $a(a0)
000826|movea.l|$8e1e.l, a0
00082C|move.w|$16(a0), d0
000830|movea.l|$8e1a.l, a0
000836|move.w|d0, $e(a0)
00083A|move.l|a5, $8e1a.l
000840|movea.l|$8e1e.l, a0
000846|move.l|a5, $4(a0)
00084A|movea.l|$8e1e.l, a0
000850|move.l|$10(a5), $8(a0)
000856|movea.l|$8e1e.l, a0
00085C|ori.b|#$19, $1b(a0)
000862|move.b|$14(a5), d0
000866|ext.w|d0
000868|addq.b|#$1, $14(a5)
00086C|tst.w|d0
00086E|bne.b|$8a2
000870|movea.l|$8e1e.l, a0
000876|move.l|$4(a5), $c(a0)
00087C|movea.l|$8e1e.l, a0
000882|move.w|$8(a5), $10(a0)
000888|movea.l|$8e1e.l, a0
00088E|move.l|$a(a5), $12(a0)
000894|movea.l|$8e1e.l, a0
00089A|move.w|$e(a5), $16(a0)
0008A0|bra.b|$8f2
0008A2|movea.l|$8e26.l, a4
0008A8|move.l|a4, d0
0008AA|beq.b|$8f2
0008AC|cmpa.l|$8e1e.l, a4
0008B2|beq.b|$8ee
0008B4|move.l|$4(a4), d0
0008B8|cmp.l|a5, d0
0008BA|bne.b|$8ee
0008BC|movea.l|$8e1e.l, a0
0008C2|move.l|$c(a4), $c(a0)
0008C8|movea.l|$8e1e.l, a0
0008CE|move.w|$10(a4), $10(a0)
0008D4|movea.l|$8e1e.l, a0
0008DA|move.l|$12(a4), $12(a0)
0008E0|movea.l|$8e1e.l, a0
0008E6|move.w|$16(a4), $16(a0)
0008EC|bra.b|$8f2
0008EE|movea.l|(a4), a4
0008F0|bra.b|$8a8
0008F2|moveq|#$1, d0
0008F4|movem.l|-$1c(a6), d7/a4-a5
0008FA|unlk|a6
0008FC|rts|
0008FE|link.w|a6, #$ffe0
000902|movem.l|d7/a3-a5, (a7)
000906|moveq|#$10, d0
000908|move.w|d0, -(a7)
00090A|pea.l|-$10(a6)
00090E|move.l|#$81c3, -(a7)
000914|jsr|$1786.l
00091A|lea.l|$a(a7), a7
00091E|move.w|d0, d7
000920|cmpi.w|#$1, d0
000924|beq.b|$92c
000926|move.w|d7, d0
000928|bra.w|$9b2
00092C|pea.l|-$10(a6)
000930|jsr|$3cd0.l
000936|addq.w|#$4, a7
000938|clr.w|-(a7)
00093A|clr.w|-(a7)
00093C|pea.l|-$10(a6)
000940|jsr|$d8c.l
000946|addq.w|#$8, a7
000948|movea.l|d0, a5
00094A|move.l|a5, d0
00094C|beq.b|$9b0
00094E|tst.b|$14(a5)
000952|beq.b|$966
000954|move.l|#$81d1, -(a7)
00095A|jsr|$19fc.l
000960|addq.w|#$4, a7
000962|clr.w|d0
000964|bra.b|$9b2
000966|move.l|a5, -(a7)
000968|jsr|$e6a.l
00096E|addq.w|#$4, a7
000970|move.w|d0, d7
000972|cmpi.w|#$1, d0
000976|bne.b|$926
000978|move.l|$10(a5), -(a7)
00097C|jsr|$6144.l
000982|addq.w|#$4, a7
000984|suba.l|a4, a4
000986|movea.l|$8e22.l, a3
00098C|cmpa.l|a5, a3
00098E|beq.b|$996
000990|movea.l|a3, a4
000992|movea.l|(a3), a3
000994|bra.b|$98c
000996|movea.l|(a3), a3
000998|move.l|a4, d0
00099A|bne.b|$9a4
00099C|move.l|a3, $8e22.l
0009A2|bra.b|$9a6
0009A4|move.l|a3, (a4)
0009A6|move.l|a5, -(a7)
0009A8|jsr|$6144.l
0009AE|addq.w|#$4, a7
0009B0|moveq|#$1, d0
0009B2|movem.l|-$20(a6), d7/a3-a5
0009B8|unlk|a6
0009BA|rts|
0009BC|link.w|a6, #$fff4
0009C0|movem.l|d7/a4-a5, (a7)
0009C4|jsr|$a82.l
0009CA|move.w|d0, d7
0009CC|cmpi.w|#$1, d0
0009D0|beq.b|$9d8
0009D2|move.w|d7, d0
0009D4|bra.w|$a78
0009D8|movea.l|$8e2a.l, a0
0009DE|tst.b|$14(a0)
0009E2|bne.b|$a2a
0009E4|jsr|$583a.l
0009EA|movea.l|d0, a5
0009EC|move.l|a5, d0
0009EE|bne.b|$9f6
0009F0|clr.w|d0
0009F2|bra.w|$a78
0009F6|movea.l|$4(a5), a4
0009FA|subq.b|#$1, $14(a4)
0009FE|bne.b|$a18
000A00|move.l|$c(a5), $4(a4)
000A06|move.w|$10(a5), $8(a4)
000A0C|move.l|$12(a5), $a(a4)
000A12|move.w|$16(a5), $e(a4)
000A18|move.l|$8e2a.l, $4(a5)
000A20|movea.l|$8e2a.l, a0
000A26|addq.b|#$1, $14(a0)
000A2A|movea.l|$8e26.l, a5
000A30|move.l|a5, d0
000A32|beq.b|$a76
000A34|move.l|$4(a5), d0
000A38|cmp.l|$8e2a.l, d0
000A3E|bne.b|$a72
000A40|movea.l|$8e2a.l, a1
000A46|movea.l|$10(a1), a0
000A4A|move.l|(a0), d0
000A4C|move.l|d0, $8(a5)
000A50|movea.l|$8e2a.l, a1
000A56|movea.l|$10(a1), a0
000A5A|move.l|(a0), d0
000A5C|move.l|d0, $c(a5)
000A60|clr.w|$10(a5)
000A64|clr.l|$12(a5)
000A68|clr.w|$16(a5)
000A6C|ori.b|#$18, $1b(a5)
000A72|movea.l|(a5), a5
000A74|bra.b|$a30
000A76|moveq|#$1, d0
000A78|movem.l|-$c(a6), d7/a4-a5
000A7E|unlk|a6
000A80|rts|
000A82|link.w|a6, #$ff5c
000A86|movem.l|d5-d7/a3-a5, (a7)
000A8A|movea.l|$8e2a.l, a0
000A90|andi.b|#$fd, $15(a0)
000A96|move.l|$8e2a.l, -(a7)
000A9C|jsr|$e6a.l
000AA2|addq.w|#$4, a7
000AA4|move.w|d0, d5
000AA6|cmpi.w|#$1, d0
000AAA|beq.b|$ab2
000AAC|move.w|d5, d0
000AAE|bra.w|$c1c
000AB2|move.l|#$81eb, -(a7)
000AB8|move.l|$8e2a.l, d0
000ABE|move.l|d0, -(a7)
000AC0|move.w|#$16, d0
000AC4|ext.l|d0
000AC6|add.l|d0, (a7)
000AC8|move.l|(a7)+, d0
000ACA|move.l|d0, -(a7)
000ACC|jsr|$620a.l
000AD2|addq.w|#$8, a7
000AD4|move.l|#$81ec, -(a7)
000ADA|jsr|$ca4.l
000AE0|addq.w|#$4, a7
000AE2|tst.w|d0
000AE4|beq.b|$af8
000AE6|move.l|#$8212, -(a7)
000AEC|jsr|$ca4.l
000AF2|addq.w|#$4, a7
000AF4|tst.w|d0
000AF6|bne.b|$afe
000AF8|clr.w|d0
000AFA|bra.w|$c1c
000AFE|movea.l|$8e22.l, a3
000B04|move.l|a3, d0
000B06|beq.w|$c1a
000B0A|move.b|$15(a3), d0
000B0E|ext.w|d0
000B10|andi.w|#$1, d0
000B14|beq.b|$b1a
000B16|movea.l|(a3), a3
000B18|bra.b|$b04
000B1A|lea.l|-$8c(a6), a5
000B1E|move.b|$15(a3), d0
000B22|ext.w|d0
000B24|andi.w|#$2, d0
000B28|beq.b|$b2e
000B2A|moveq|#$2a, d0
000B2C|bra.b|$b30
000B2E|moveq|#$20, d0
000B30|move.b|d0, (a5)+
000B32|moveq|#$20, d0
000B34|move.b|d0, (a5)+
000B36|clr.l|d6
000B38|clr.l|d7
000B3A|movea.l|$10(a3), a0
000B3E|move.l|(a0), d0
000B40|move.l|d0, -$4(a6)
000B44|move.l|-$4(a6), d0
000B48|cmp.l|$10(a3), d0
000B4C|beq.b|$b64
000B4E|addq.l|#$1, d7
000B50|movea.l|-$4(a6), a0
000B54|move.w|$a(a0), d0
000B58|addq.w|#$1, d0
000B5A|ext.l|d0
000B5C|add.l|d0, d6
000B5E|movea.l|-$4(a6), a0
000B62|bra.b|$b3e
000B64|move.l|d6, -(a7)
000B66|moveq|#$6, d0
000B68|move.w|d0, -(a7)
000B6A|pea.l|-$c(a6)
000B6E|jsr|$c26.l
000B74|lea.l|$a(a7), a7
000B78|lea.l|-$c(a6), a4
000B7C|move.b|(a4)+, d0
000B7E|ext.w|d0
000B80|move.w|d0, d5
000B82|beq.b|$b88
000B84|move.b|d5, (a5)+
000B86|bra.b|$b7c
000B88|moveq|#$20, d0
000B8A|move.b|d0, (a5)+
000B8C|move.l|d7, -(a7)
000B8E|moveq|#$6, d0
000B90|move.w|d0, -(a7)
000B92|pea.l|-$c(a6)
000B96|jsr|$c26.l
000B9C|lea.l|$a(a7), a7
000BA0|lea.l|-$c(a6), a4
000BA4|move.b|(a4)+, d0
000BA6|ext.w|d0
000BA8|move.w|d0, d5
000BAA|beq.b|$bb0
000BAC|move.b|d5, (a5)+
000BAE|bra.b|$ba4
000BB0|moveq|#$20, d0
000BB2|move.b|d0, (a5)+
000BB4|lea.l|$66(a3), a4
000BB8|move.b|(a4)+, d0
000BBA|ext.w|d0
000BBC|move.w|d0, d5
000BBE|beq.b|$bc4
000BC0|move.b|d5, (a5)+
000BC2|bra.b|$bb8
000BC4|lea.l|$16(a3), a4
000BC8|tst.b|(a4)
000BCA|beq.b|$c02
000BCC|move.l|a6, d0
000BCE|move.l|d0, -(a7)
000BD0|move.w|#$6b, d0
000BD4|ext.l|d0
000BD6|sub.l|d0, (a7)
000BD8|move.l|(a7)+, d0
000BDA|cmp.l|a5, d0
000BDC|bls.b|$be4
000BDE|moveq|#$20, d0
000BE0|move.b|d0, (a5)+
000BE2|bra.b|$bcc
000BE4|move.b|(a4)+, d0
000BE6|ext.w|d0
000BE8|move.w|d0, d5
000BEA|beq.b|$c02
000BEC|move.l|a6, d0
000BEE|move.l|d0, -(a7)
000BF0|move.w|#$d, d0
000BF4|ext.l|d0
000BF6|sub.l|d0, (a7)
000BF8|move.l|(a7)+, d0
000BFA|cmp.l|a5, d0
000BFC|bls.b|$be4
000BFE|move.b|d5, (a5)+
000C00|bra.b|$be4
000C02|clr.b|(a5)
000C04|pea.l|-$8c(a6)
000C08|jsr|$ca4.l
000C0E|addq.w|#$4, a7
000C10|tst.w|d0
000C12|bne.w|$b16
000C16|bra.w|$af8
000C1A|moveq|#$1, d0
000C1C|movem.l|-$a4(a6), d5-d7/a3-a5
000C22|unlk|a6
000C24|rts|
000C26|link.w|a6, #$fff0
000C2A|movem.l|d6-d7/a3/a5, (a7)
000C2E|movea.l|$8(a6), a5
000C32|move.w|$c(a6), d7
000C36|move.l|$e(a6), d6
000C3A|movea.w|d7, a0
000C3C|adda.l|a5, a0
000C3E|clr.b|(a0)
000C40|cmpi.l|#$a, d6
000C46|blt.b|$c78
000C48|subq.w|#$1, d7
000C4A|move.w|d7, d0
000C4C|movea.w|d0, a3
000C4E|adda.l|a5, a3
000C50|moveq|#$a, d0
000C52|move.l|d0, -(a7)
000C54|move.l|d6, -(a7)
000C56|jsr|$76a4.l
000C5C|addq.w|#$8, a7
000C5E|addi.l|#$30, d0
000C64|move.b|d0, (a3)
000C66|moveq|#$a, d0
000C68|move.l|d0, -(a7)
000C6A|move.l|d6, -(a7)
000C6C|jsr|$762a.l
000C72|addq.w|#$8, a7
000C74|move.l|d0, d6
000C76|bra.b|$c40
000C78|subq.w|#$1, d7
000C7A|move.w|d7, d0
000C7C|movea.w|d0, a0
000C7E|adda.l|a5, a0
000C80|move.l|d6, d0
000C82|addi.l|#$30, d0
000C88|move.b|d0, (a0)
000C8A|tst.w|d7
000C8C|beq.b|$c9a
000C8E|subq.w|#$1, d7
000C90|move.w|d7, d0
000C92|movea.w|d0, a0
000C94|adda.l|a5, a0
000C96|moveq|#$20, d0
000C98|bra.b|$c88
000C9A|movem.l|-$10(a6), d6-d7/a3/a5
000CA0|unlk|a6
000CA2|rts|
000CA4|link.w|a6, #$fff4
000CA8|movem.l|d6-d7/a5, (a7)
000CAC|move.l|$8(a6), -(a7)
000CB0|jsr|$622c.l
000CB6|addq.w|#$4, a7
000CB8|move.w|d0, d6
000CBA|move.w|d6, -(a7)
000CBC|jsr|$253e.l
000CC2|addq.w|#$2, a7
000CC4|movea.l|d0, a5
000CC6|move.l|a5, d0
000CC8|bne.b|$cce
000CCA|clr.w|d0
000CCC|bra.b|$d44
000CCE|clr.w|d7
000CD0|cmp.w|d7, d6
000CD2|ble.b|$ce6
000CD4|movea.w|d7, a0
000CD6|adda.l|a5, a0
000CD8|movea.w|d7, a1
000CDA|adda.l|$8(a6), a1
000CDE|move.b|(a1), $c(a0)
000CE2|addq.w|#$1, d7
000CE4|bra.b|$cd0
000CE6|movea.l|$8e2a.l, a0
000CEC|movea.l|$10(a0), a1
000CF0|movea.l|$4(a1), a0
000CF4|move.l|a5, (a0)
000CF6|movea.l|$8e2a.l, a1
000CFC|movea.l|$10(a1), a0
000D00|move.l|$4(a0), d0
000D04|move.l|d0, $4(a5)
000D08|movea.l|$8e2a.l, a1
000D0E|movea.l|$10(a1), a0
000D12|move.l|a5, $4(a0)
000D16|movea.l|$8e2a.l, a0
000D1C|move.l|$10(a0), d0
000D20|move.l|d0, (a5)
000D22|movea.l|$8e2a.l, a1
000D28|movea.l|$8e2a.l, a0
000D2E|move.l|$4(a0), d0
000D32|cmp.l|$10(a1), d0
000D36|bne.b|$d42
000D38|movea.l|$8e2a.l, a0
000D3E|move.l|a5, $4(a0)
000D42|moveq|#$1, d0
000D44|movem.l|-$c(a6), d6-d7/a5
000D4A|unlk|a6
000D4C|rts|
000D4E|link.w|a6, #$fffc
000D52|movem.l|a5, (a7)
000D56|movea.l|$8e22.l, a5
000D5C|move.l|a5, d0
000D5E|beq.b|$d80
000D60|move.b|$15(a5), d0
000D64|ext.w|d0
000D66|andi.w|#$1, d0
000D6A|bne.b|$d7c
000D6C|move.b|$15(a5), d0
000D70|ext.w|d0
000D72|andi.w|#$2, d0
000D76|beq.b|$d7c
000D78|moveq|#$1, d0
000D7A|bra.b|$d82
000D7C|movea.l|(a5), a5
000D7E|bra.b|$d5c
000D80|clr.w|d0
000D82|movem.l|-$4(a6), a5
000D88|unlk|a6
000D8A|rts|
000D8C|link.w|a6, #$fff4
000D90|movem.l|a3-a5, (a7)
000D94|movea.l|$8(a6), a5
000D98|movea.l|$8e22.l, a4
000D9E|move.l|a4, d0
000DA0|beq.b|$dda
000DA2|pea.l|$66(a4)
000DA6|move.l|a5, -(a7)
000DA8|jsr|$61d2.l
000DAE|addq.w|#$8, a7
000DB0|tst.w|d0
000DB2|bne.b|$dd6
000DB4|move.b|$15(a4), d0
000DB8|ext.w|d0
000DBA|andi.w|#$1, d0
000DBE|beq.w|$e5e
000DC2|move.l|#$8238, -(a7)
000DC8|jsr|$19fc.l
000DCE|addq.w|#$4, a7
000DD0|clr.l|d0
000DD2|bra.w|$e60
000DD6|movea.l|(a4), a4
000DD8|bra.b|$d9e
000DDA|tst.w|$c(a6)
000DDE|beq.b|$e5e
000DE0|moveq|#$76, d0
000DE2|move.w|d0, -(a7)
000DE4|jsr|$612c.l
000DEA|addq.w|#$2, a7
000DEC|movea.l|d0, a4
000DEE|move.l|a4, d0
000DF0|beq.b|$dd0
000DF2|clr.w|-(a7)
000DF4|jsr|$253e.l
000DFA|addq.w|#$2, a7
000DFC|movea.l|d0, a3
000DFE|move.l|a3, d0
000E00|bne.b|$e0c
000E02|move.l|a4, -(a7)
000E04|jsr|$6144.l
000E0A|bra.b|$dce
000E0C|move.l|$8e22.l, (a4)
000E12|move.l|a4, $8e22.l
000E18|move.l|a3, $4(a4)
000E1C|clr.w|$8(a4)
000E20|clr.l|$a(a4)
000E24|clr.w|$e(a4)
000E28|move.w|$e(a6), d0
000E2C|move.b|d0, $15(a4)
000E30|clr.b|$14(a4)
000E34|move.l|a3, $10(a4)
000E38|move.l|#$8255, -(a7)
000E3E|pea.l|$16(a4)
000E42|jsr|$620a.l
000E48|addq.w|#$8, a7
000E4A|move.l|a5, -(a7)
000E4C|pea.l|$66(a4)
000E50|jsr|$620a.l
000E56|addq.w|#$8, a7
000E58|move.l|a3, (a3)
000E5A|move.l|a3, $4(a3)
000E5E|move.l|a4, d0
000E60|movem.l|-$c(a6), a3-a5
000E66|unlk|a6
000E68|rts|
000E6A|link.w|a6, #$fff4
000E6E|movem.l|d7/a4-a5, (a7)
000E72|movea.l|$8(a6), a5
000E76|move.b|$15(a5), d0
000E7A|ext.w|d0
000E7C|andi.w|#$1, d0
000E80|bne.b|$ea8
000E82|move.b|$15(a5), d0
000E86|ext.w|d0
000E88|andi.w|#$2, d0
000E8C|beq.b|$ea8
000E8E|move.l|#$8256, -(a7)
000E94|jsr|$1706.l
000E9A|addq.w|#$4, a7
000E9C|move.w|d0, d7
000E9E|cmpi.w|#$1, d0
000EA2|beq.b|$ea8
000EA4|move.w|d7, d0
000EA6|bra.b|$ede
000EA8|andi.b|#$fd, $15(a5)
000EAE|movea.l|$10(a5), a0
000EB2|move.l|(a0), d1
000EB4|movea.l|d1, a4
000EB6|move.l|a4, d0
000EB8|cmp.l|$10(a5), d0
000EBC|beq.b|$eca
000EBE|move.l|a4, -(a7)
000EC0|jsr|$259a.l
000EC6|addq.w|#$4, a7
000EC8|bra.b|$eae
000ECA|move.l|$10(a5), $4(a5)
000ED0|clr.w|$8(a5)
000ED4|clr.l|$a(a5)
000ED8|clr.w|$e(a5)
000EDC|moveq|#$1, d0
000EDE|movem.l|-$c(a6), d7/a4-a5
000EE4|unlk|a6
000EE6|rts|
000EE8|link.w|a6, #$fff8
000EEC|movem.l|d7/a5, (a7)
000EF0|movea.l|$8aea.l, a0
000EF6|jsr|(a0)
000EF8|move.w|$8ae6.l, d0
000EFE|lsl.w|#$2, d0
000F00|move.w|d0, -(a7)
000F02|jsr|$612c.l
000F08|addq.w|#$2, a7
000F0A|move.l|d0, $8e02.l
000F10|tst.l|$8e02.l
000F16|bne.b|$f1e
000F18|jsr|$5e96.l
000F1E|move.w|$8ae6.l, d0
000F24|lsl.w|#$2, d0
000F26|move.w|d0, -(a7)
000F28|jsr|$612c.l
000F2E|addq.w|#$2, a7
000F30|move.l|d0, $8e06.l
000F36|tst.l|$8e06.l
000F3C|bne.b|$f44
000F3E|jsr|$5e96.l
000F44|clr.w|d7
000F46|cmp.w|$8ae6.l, d7
000F4C|bge.b|$fae
000F4E|move.w|$8ae8.l, d0
000F54|addq.w|#$2, d0
000F56|move.w|d0, -(a7)
000F58|jsr|$612c.l
000F5E|addq.w|#$2, a7
000F60|movea.l|d0, a5
000F62|move.l|a5, d0
000F64|bne.b|$f6c
000F66|jsr|$5e96.l
000F6C|move.w|d7, d0
000F6E|ext.l|d0
000F70|lsl.l|#$2, d0
000F72|movea.l|d0, a0
000F74|adda.l|$8e02.l, a0
000F7A|move.l|a5, (a0)
000F7C|move.w|$8ae8.l, d0
000F82|addq.w|#$2, d0
000F84|move.w|d0, -(a7)
000F86|jsr|$612c.l
000F8C|addq.w|#$2, a7
000F8E|movea.l|d0, a5
000F90|move.l|a5, d0
000F92|bne.b|$f9a
000F94|jsr|$5e96.l
000F9A|move.w|d7, d0
000F9C|ext.l|d0
000F9E|lsl.l|#$2, d0
000FA0|movea.l|d0, a0
000FA2|adda.l|$8e06.l, a0
000FA8|move.l|a5, (a0)
000FAA|addq.w|#$1, d7
000FAC|bra.b|$f46
000FAE|movem.l|-$8(a6), d7/a5
000FB4|unlk|a6
000FB6|rts|
000FB8|link.w|a6, #$0
000FBC|clr.w|-(a7)
000FBE|move.w|$8ae6.l, -(a7)
000FC4|jsr|$1696.l
000FCA|addq.w|#$4, a7
000FCC|movea.l|$8b02.l, a0
000FD2|jsr|(a0)
000FD4|movea.l|$8aee.l, a0
000FDA|jsr|(a0)
000FDC|unlk|a6
000FDE|rts|
000FE0|link.w|a6, #$0
000FE4|move.w|$8(a6), $826a.l
000FEC|move.w|$a(a6), $826c.l
000FF4|unlk|a6
000FF6|rts|
000FF8|link.w|a6, #$fff8
000FFC|movem.l|d7/a5, (a7)
001000|move.w|$8(a6), d7
001004|move.w|$826a.l, d1
00100A|ext.l|d1
00100C|lsl.l|#$2, d1
00100E|movea.l|d1, a0
001010|adda.l|$8e02.l, a0
001016|move.l|(a0), d0
001018|movea.l|d0, a5
00101A|move.w|$826c.l, d0
001020|cmp.w|$8ae8.l, d0
001026|blt.b|$103c
001028|move.w|$8ae8.l, d0
00102E|subq.w|#$1, d0
001030|movea.w|d0, a0
001032|adda.l|a5, a0
001034|moveq|#$24, d0
001036|move.b|d0, $2(a0)
00103A|bra.b|$109a
00103C|cmpi.w|#$9, d7
001040|bne.b|$105c
001042|moveq|#$20, d0
001044|move.w|d0, -(a7)
001046|jsr|$ff8.l
00104C|addq.w|#$2, a7
00104E|move.w|$826c.l, d0
001054|andi.w|#$7, d0
001058|bne.b|$1042
00105A|bra.b|$109a
00105C|cmpi.w|#$20, d7
001060|blt.b|$1068
001062|cmpi.w|#$7f, d7
001066|bne.b|$1086
001068|moveq|#$5e, d0
00106A|move.w|d0, -(a7)
00106C|jsr|$ff8.l
001072|addq.w|#$2, a7
001074|move.w|d7, d0
001076|eori.w|#$40, d0
00107A|move.w|d0, -(a7)
00107C|jsr|$ff8.l
001082|addq.w|#$2, a7
001084|bra.b|$109a
001086|move.w|$826c.l, d0
00108C|addq.w|#$1, $826c.l
001092|movea.w|d0, a0
001094|adda.l|a5, a0
001096|move.b|d7, $2(a0)
00109A|movem.l|-$8(a6), d7/a5
0010A0|unlk|a6
0010A2|rts|
0010A4|link.w|a6, #$fffc
0010A8|movem.l|a5, (a7)
0010AC|move.w|$826a.l, d1
0010B2|ext.l|d1
0010B4|lsl.l|#$2, d1
0010B6|movea.l|d1, a0
0010B8|adda.l|$8e02.l, a0
0010BE|move.l|(a0), d0
0010C0|movea.l|d0, a5
0010C2|move.w|$826c.l, d0
0010C8|cmp.w|$8ae8.l, d0
0010CE|bge.b|$10e8
0010D0|move.w|$826c.l, d0
0010D6|addq.w|#$1, $826c.l
0010DC|movea.w|d0, a0
0010DE|adda.l|a5, a0
0010E0|moveq|#$20, d0
0010E2|move.b|d0, $2(a0)
0010E6|bra.b|$10c2
0010E8|movem.l|-$4(a6), a5
0010EE|unlk|a6
0010F0|rts|
0010F2|link.w|a6, #$ffe4
0010F6|movem.l|d5-d7/a3-a5, (a7)
0010FA|movea.l|$8e26.l, a4
001100|move.l|a4, d0
001102|beq.w|$12c0
001106|tst.b|$1b(a4)
00110A|beq.w|$12ba
00110E|move.b|$1b(a4), d0
001112|ext.w|d0
001114|andi.w|#$1, d0
001118|bne.b|$1142
00111A|movea.l|$8(a4), a5
00111E|clr.w|d7
001120|move.b|$19(a4), d1
001124|ext.w|d1
001126|move.w|d7, d0
001128|cmp.w|d1, d0
00112A|bge.b|$1142
00112C|cmpa.l|$c(a4), a5
001130|beq.b|$11b0
001132|movea.l|$4(a4), a0
001136|cmpa.l|$10(a0), a5
00113A|beq.b|$1142
00113C|movea.l|(a5), a5
00113E|addq.w|#$1, d7
001140|bra.b|$1120
001142|move.b|$1a(a4), d0
001146|ext.w|d0
001148|move.w|d0, d7
00114A|tst.w|d7
00114C|ble.b|$1166
00114E|subq.w|#$1, d7
001150|move.b|$19(a4), d1
001154|ext.w|d1
001156|move.w|d7, d0
001158|cmp.w|d1, d0
00115A|blt.b|$1188
00115C|move.b|$19(a4), d0
001160|ext.w|d0
001162|subq.w|#$1, d0
001164|bra.b|$1186
001166|tst.w|d7
001168|bge.b|$117a
00116A|move.b|$19(a4), d0
00116E|ext.w|d0
001170|add.w|d0, d7
001172|tst.w|d7
001174|bge.b|$1188
001176|clr.w|d7
001178|bra.b|$1188
00117A|move.b|$19(a4), d0
00117E|ext.w|d0
001180|ext.l|d0
001182|divs.w|#$2, d0
001186|move.w|d0, d7
001188|movea.l|$c(a4), a5
00118C|tst.w|d7
00118E|beq.b|$11a6
001190|movea.l|$4(a4), a0
001194|move.l|$4(a5), d0
001198|cmp.l|$10(a0), d0
00119C|beq.b|$11a6
00119E|subq.w|#$1, d7
0011A0|movea.l|$4(a5), a5
0011A4|bra.b|$118c
0011A6|move.l|a5, $8(a4)
0011AA|ori.b|#$8, $1b(a4)
0011B0|movea.l|$8(a4), a5
0011B4|move.b|$18(a4), d0
0011B8|ext.w|d0
0011BA|move.w|d0, d7
0011BC|move.b|$1b(a4), d0
0011C0|ext.w|d0
0011C2|andi.w|#$ffef, d0
0011C6|cmpi.w|#$4, d0
0011CA|bne.b|$1224
0011CC|cmpa.l|$c(a4), a5
0011D0|beq.b|$11d8
0011D2|addq.w|#$1, d7
0011D4|movea.l|(a5), a5
0011D6|bra.b|$11cc
0011D8|move.w|d7, d0
0011DA|ext.l|d0
0011DC|lsl.l|#$2, d0
0011DE|movea.l|d0, a1
0011E0|adda.l|$8e02.l, a1
0011E6|movea.l|(a1), a0
0011E8|ori.w|#$1, (a0)
0011EC|clr.w|-(a7)
0011EE|move.w|d7, -(a7)
0011F0|jsr|$fe0.l
0011F6|addq.w|#$4, a7
0011F8|clr.w|d6
0011FA|cmp.w|$a(a5), d6
0011FE|bge.b|$121c
001200|movea.w|d6, a0
001202|adda.l|a5, a0
001204|move.b|$c(a0), d0
001208|ext.w|d0
00120A|andi.w|#$ff, d0
00120E|move.w|d0, -(a7)
001210|jsr|$ff8.l
001216|addq.w|#$2, a7
001218|addq.w|#$1, d6
00121A|bra.b|$11fa
00121C|jsr|$10a4.l
001222|bra.b|$129c
001224|move.b|$1b(a4), d0
001228|ext.w|d0
00122A|andi.w|#$c, d0
00122E|beq.b|$129c
001230|move.b|$18(a4), d1
001234|ext.w|d1
001236|move.b|$19(a4), d0
00123A|ext.w|d0
00123C|add.w|d1, d0
00123E|cmp.w|d7, d0
001240|ble.b|$129c
001242|move.w|d7, d0
001244|ext.l|d0
001246|lsl.l|#$2, d0
001248|movea.l|d0, a1
00124A|adda.l|$8e02.l, a1
001250|movea.l|(a1), a0
001252|ori.w|#$1, (a0)
001256|clr.w|-(a7)
001258|move.w|d7, -(a7)
00125A|jsr|$fe0.l
001260|addq.w|#$4, a7
001262|movea.l|$4(a4), a0
001266|cmpa.l|$10(a0), a5
00126A|beq.b|$1292
00126C|clr.w|d6
00126E|cmp.w|$a(a5), d6
001272|bge.b|$1290
001274|movea.w|d6, a0
001276|adda.l|a5, a0
001278|move.b|$c(a0), d0
00127C|ext.w|d0
00127E|andi.w|#$ff, d0
001282|move.w|d0, -(a7)
001284|jsr|$ff8.l
00128A|addq.w|#$2, a7
00128C|addq.w|#$1, d6
00128E|bra.b|$126e
001290|movea.l|(a5), a5
001292|jsr|$10a4.l
001298|addq.w|#$1, d7
00129A|bra.b|$1230
00129C|move.b|$1b(a4), d0
0012A0|ext.w|d0
0012A2|andi.w|#$10, d0
0012A6|beq.b|$12b2
0012A8|move.l|a4, -(a7)
0012AA|jsr|$1588.l
0012B0|addq.w|#$4, a7
0012B2|clr.b|$1b(a4)
0012B6|clr.b|$1a(a4)
0012BA|movea.l|(a4), a4
0012BC|bra.w|$1100
0012C0|movea.l|$8e1e.l, a0
0012C6|move.l|$8(a0), d0
0012CA|movea.l|d0, a5
0012CC|movea.l|$8e1e.l, a0
0012D2|move.b|$18(a0), d0
0012D6|ext.w|d0
0012D8|move.w|d0, $8e0e.l
0012DE|movea.l|$8e1e.l, a0
0012E4|cmpa.l|$c(a0), a5
0012E8|beq.b|$12f4
0012EA|addq.w|#$1, $8e0e.l
0012F0|movea.l|(a5), a5
0012F2|bra.b|$12de
0012F4|clr.w|$8e10.l
0012FA|clr.w|d7
0012FC|movea.l|$8e1e.l, a0
001302|cmp.w|$10(a0), d7
001306|bge.b|$1346
001308|move.w|d7, d0
00130A|addq.w|#$1, d7
00130C|movea.w|d0, a0
00130E|adda.l|a5, a0
001310|move.b|$c(a0), d0
001314|ext.w|d0
001316|andi.w|#$ff, d0
00131A|move.w|d0, d5
00131C|cmpi.w|#$9, d5
001320|bne.b|$132c
001322|ori.w|#$7, $8e10.l
00132A|bra.b|$133e
00132C|cmpi.w|#$20, d5
001330|blt.b|$1338
001332|cmpi.w|#$7f, d5
001336|bne.b|$133e
001338|addq.w|#$1, $8e10.l
00133E|addq.w|#$1, $8e10.l
001344|bra.b|$12fc
001346|move.w|$8e10.l, d0
00134C|cmp.w|$8ae8.l, d0
001352|blt.b|$1362
001354|move.w|$8ae8.l, d0
00135A|subq.w|#$1, d0
00135C|move.w|d0, $8e10.l
001362|tst.w|$8266.l
001368|beq.b|$13d6
00136A|clr.w|d7
00136C|cmp.w|$8ae6.l, d7
001372|bge.b|$13b6
001374|move.w|d7, d0
001376|ext.l|d0
001378|lsl.l|#$2, d0
00137A|movea.l|d0, a1
00137C|adda.l|$8e02.l, a1
001382|movea.l|(a1), a0
001384|ori.w|#$1, (a0)
001388|move.w|d7, d1
00138A|ext.l|d1
00138C|lsl.l|#$2, d1
00138E|movea.l|d1, a0
001390|adda.l|$8e06.l, a0
001396|move.l|(a0), d0
001398|movea.l|d0, a3
00139A|clr.w|d6
00139C|cmp.w|$8ae8.l, d6
0013A2|bge.b|$13b2
0013A4|movea.w|d6, a0
0013A6|adda.l|a3, a0
0013A8|moveq|#$20, d0
0013AA|move.b|d0, $2(a0)
0013AE|addq.w|#$1, d6
0013B0|bra.b|$139c
0013B2|addq.w|#$1, d7
0013B4|bra.b|$136c
0013B6|clr.w|-(a7)
0013B8|clr.w|-(a7)
0013BA|jsr|$1696.l
0013C0|addq.w|#$4, a7
0013C2|movea.l|$8b06.l, a0
0013C8|jsr|(a0)
0013CA|clr.w|$8266.l
0013D0|clr.w|$8268.l
0013D6|clr.w|d7
0013D8|cmp.w|$8ae6.l, d7
0013DE|bge.b|$1438
0013E0|move.w|d7, d1
0013E2|ext.l|d1
0013E4|lsl.l|#$2, d1
0013E6|movea.l|d1, a0
0013E8|adda.l|$8e02.l, a0
0013EE|move.l|(a0), d0
0013F0|movea.l|d0, a3
0013F2|move.w|(a3), d0
0013F4|andi.w|#$1, d0
0013F8|beq.b|$1434
0013FA|andi.w|#$fffe, (a3)
0013FE|move.w|d7, d1
001400|ext.l|d1
001402|lsl.l|#$2, d1
001404|movea.l|d1, a0
001406|adda.l|$8e06.l, a0
00140C|move.l|(a0), d0
00140E|move.l|d0, -$4(a6)
001412|move.l|-$4(a6), d0
001416|move.l|d0, -(a7)
001418|move.w|#$2, d0
00141C|ext.l|d0
00141E|add.l|d0, (a7)
001420|move.l|(a7)+, d0
001422|move.l|d0, -(a7)
001424|pea.l|$2(a3)
001428|move.w|d7, -(a7)
00142A|jsr|$145e.l
001430|lea.l|$a(a7), a7
001434|addq.w|#$1, d7
001436|bra.b|$13d8
001438|move.w|$8e10.l, -(a7)
00143E|move.w|$8e0e.l, -(a7)
001444|jsr|$1696.l
00144A|addq.w|#$4, a7
00144C|movea.l|$8afa.l, a0
001452|jsr|(a0)
001454|movem.l|-$1c(a6), d5-d7/a3-a5
00145A|unlk|a6
00145C|rts|
00145E|link.w|a6, #$ffe8
001462|movem.l|d7/a3-a5, (a7)
001466|movea.l|$a(a6), a5
00146A|movea.l|$e(a6), a4
00146E|move.l|$a(a6), d0
001472|move.l|d0, -(a7)
001474|move.w|$8ae8.l, d0
00147A|ext.l|d0
00147C|add.l|d0, (a7)
00147E|move.l|(a7)+, d0
001480|cmp.l|a5, d0
001482|beq.b|$1496
001484|move.b|(a4), d1
001486|ext.w|d1
001488|move.b|(a5), d0
00148A|ext.w|d0
00148C|cmp.w|d1, d0
00148E|bne.b|$1496
001490|addq.l|#$1, a5
001492|addq.l|#$1, a4
001494|bra.b|$146e
001496|move.l|$a(a6), d0
00149A|move.l|d0, -(a7)
00149C|move.w|$8ae8.l, d0
0014A2|ext.l|d0
0014A4|add.l|d0, (a7)
0014A6|move.l|(a7)+, d0
0014A8|cmp.l|a5, d0
0014AA|beq.w|$157e
0014AE|clr.w|d7
0014B0|move.l|$a(a6), d0
0014B4|move.l|d0, -(a7)
0014B6|move.w|$8ae8.l, d0
0014BC|ext.l|d0
0014BE|add.l|d0, (a7)
0014C0|move.l|(a7)+, d0
0014C2|movea.l|d0, a3
0014C4|move.l|$e(a6), d0
0014C8|move.l|d0, -(a7)
0014CA|move.w|$8ae8.l, d0
0014D0|ext.l|d0
0014D2|add.l|d0, (a7)
0014D4|move.l|(a7)+, d0
0014D6|move.l|d0, -$4(a6)
0014DA|movea.l|-$4(a6), a0
0014DE|move.b|-$1(a0), d1
0014E2|ext.w|d1
0014E4|move.b|-$1(a3), d0
0014E8|ext.w|d0
0014EA|cmp.w|d1, d0
0014EC|bne.b|$14fe
0014EE|subq.l|#$1, a3
0014F0|subq.l|#$1, -$4(a6)
0014F4|cmpi.b|#$20, (a3)
0014F8|beq.b|$14da
0014FA|moveq|#$1, d7
0014FC|bra.b|$14da
0014FE|move.l|a3, -$8(a6)
001502|tst.w|d7
001504|bne.b|$1530
001506|move.l|-$8(a6), d0
00150A|cmp.l|a5, d0
00150C|beq.b|$1520
00150E|movea.l|-$8(a6), a0
001512|cmpi.b|#$20, -$1(a0)
001518|bne.b|$1520
00151A|subq.l|#$1, -$8(a6)
00151E|bra.b|$1506
001520|move.l|a3, d0
001522|sub.l|-$8(a6), d0
001526|cmpi.w|#$3, d0
00152A|bgt.b|$1530
00152C|move.l|a3, -$8(a6)
001530|movea.l|a5, a0
001532|suba.l|$a(a6), a0
001536|move.l|a0, d0
001538|move.w|d0, -(a7)
00153A|move.w|$8(a6), -(a7)
00153E|jsr|$1696.l
001544|addq.w|#$4, a7
001546|cmpa.l|-$8(a6), a5
00154A|beq.b|$1566
00154C|move.b|(a5), d0
00154E|ext.w|d0
001550|move.w|d0, -(a7)
001552|movea.l|$8af6.l, a0
001558|jsr|(a0)
00155A|addq.w|#$2, a7
00155C|addq.w|#$1, $8270.l
001562|move.b|(a5)+, (a4)+
001564|bra.b|$1546
001566|move.l|-$8(a6), d0
00156A|cmp.l|a3, d0
00156C|beq.b|$157e
00156E|movea.l|$8b02.l, a0
001574|jsr|(a0)
001576|cmpa.l|a3, a5
001578|beq.b|$157e
00157A|move.b|(a5)+, (a4)+
00157C|bra.b|$1576
00157E|movem.l|-$18(a6), d7/a3-a5
001584|unlk|a6
001586|rts|
001588|link.w|a6, #$ffec
00158C|movem.l|d6-d7/a3-a5, (a7)
001590|movea.l|$8(a6), a5
001594|move.b|$19(a5), d1
001598|ext.w|d1
00159A|move.b|$18(a5), d0
00159E|ext.w|d0
0015A0|add.w|d1, d0
0015A2|move.w|d0, d6
0015A4|move.w|d6, d0
0015A6|ext.l|d0
0015A8|lsl.l|#$2, d0
0015AA|movea.l|d0, a1
0015AC|adda.l|$8e02.l, a1
0015B2|movea.l|(a1), a0
0015B4|ori.w|#$1, (a0)
0015B8|clr.w|-(a7)
0015BA|move.w|d6, -(a7)
0015BC|jsr|$fe0.l
0015C2|addq.w|#$4, a7
0015C4|moveq|#$2d, d0
0015C6|move.w|d0, -(a7)
0015C8|jsr|$ff8.l
0015CE|addq.w|#$2, a7
0015D0|movea.l|$4(a5), a3
0015D4|move.b|$15(a3), d0
0015D8|ext.w|d0
0015DA|andi.w|#$2, d0
0015DE|beq.b|$15e4
0015E0|moveq|#$2a, d0
0015E2|bra.b|$15e6
0015E4|moveq|#$2d, d0
0015E6|move.w|d0, -(a7)
0015E8|jsr|$ff8.l
0015EE|addq.w|#$2, a7
0015F0|moveq|#$2, d6
0015F2|movea.l|#$8284, a4
0015F8|move.b|(a4)+, d0
0015FA|ext.w|d0
0015FC|move.w|d0, d7
0015FE|beq.b|$160e
001600|move.w|d7, -(a7)
001602|jsr|$ff8.l
001608|addq.w|#$2, a7
00160A|addq.w|#$1, d6
00160C|bra.b|$15f8
00160E|lea.l|$66(a3), a4
001612|move.b|(a4)+, d0
001614|ext.w|d0
001616|move.w|d0, d7
001618|beq.b|$1628
00161A|move.w|d7, -(a7)
00161C|jsr|$ff8.l
001622|addq.w|#$2, a7
001624|addq.w|#$1, d6
001626|bra.b|$1612
001628|moveq|#$20, d0
00162A|move.w|d0, -(a7)
00162C|jsr|$ff8.l
001632|addq.w|#$2, a7
001634|addq.w|#$1, d6
001636|tst.b|$16(a3)
00163A|beq.b|$1680
00163C|movea.l|#$829c, a4
001642|move.b|(a4)+, d0
001644|ext.w|d0
001646|move.w|d0, d7
001648|beq.b|$1658
00164A|move.w|d7, -(a7)
00164C|jsr|$ff8.l
001652|addq.w|#$2, a7
001654|addq.w|#$1, d6
001656|bra.b|$1642
001658|lea.l|$16(a3), a4
00165C|move.b|(a4)+, d0
00165E|ext.w|d0
001660|move.w|d0, d7
001662|beq.b|$1672
001664|move.w|d7, -(a7)
001666|jsr|$ff8.l
00166C|addq.w|#$2, a7
00166E|addq.w|#$1, d6
001670|bra.b|$165c
001672|moveq|#$20, d0
001674|move.w|d0, -(a7)
001676|jsr|$ff8.l
00167C|addq.w|#$2, a7
00167E|addq.w|#$1, d6
001680|cmp.w|$8ae8.l, d6
001686|bge.b|$168c
001688|moveq|#$2d, d0
00168A|bra.b|$1674
00168C|movem.l|-$14(a6), d6-d7/a3-a5
001692|unlk|a6
001694|rts|
001696|link.w|a6, #$0
00169A|move.w|$8(a6), d0
00169E|cmp.w|$826e.l, d0
0016A4|bne.b|$16b2
0016A6|move.w|$a(a6), d0
0016AA|cmp.w|$8270.l, d0
0016B0|beq.b|$16d4
0016B2|move.w|$8(a6), $826e.l
0016BA|move.w|$a(a6), $8270.l
0016C2|move.w|$a(a6), -(a7)
0016C6|move.w|$8(a6), -(a7)
0016CA|movea.l|$8afe.l, a0
0016D0|jsr|(a0)
0016D2|addq.w|#$4, a7
0016D4|unlk|a6
0016D6|rts|
0016D8|link.w|a6, #$0
0016DC|clr.w|-(a7)
0016DE|move.w|$8ae6.l, -(a7)
0016E4|jsr|$1696.l
0016EA|addq.w|#$4, a7
0016EC|movea.l|$8b02.l, a0
0016F2|jsr|(a0)
0016F4|movea.l|$8afa.l, a0
0016FA|jsr|(a0)
0016FC|clr.w|$8268.l
001702|unlk|a6
001704|rts|
001706|link.w|a6, #$ffbc
00170A|movem.l|d7, (a7)
00170E|move.l|$8(a6), -(a7)
001712|pea.l|-$40(a6)
001716|jsr|$620a.l
00171C|addq.w|#$8, a7
00171E|move.l|#$82a6, -(a7)
001724|pea.l|-$40(a6)
001728|jsr|$61aa.l
00172E|addq.w|#$8, a7
001730|moveq|#$40, d0
001732|move.w|d0, -(a7)
001734|pea.l|-$40(a6)
001738|pea.l|-$40(a6)
00173C|jsr|$1786.l
001742|lea.l|$a(a7), a7
001746|move.w|d0, d7
001748|cmpi.w|#$2, d7
00174C|bne.b|$1752
00174E|moveq|#$2, d0
001750|bra.b|$177c
001752|tst.w|d7
001754|beq.b|$170e
001756|cmpi.b|#$79, -$40(a6)
00175C|beq.b|$1766
00175E|cmpi.b|#$59, -$40(a6)
001764|bne.b|$176a
001766|moveq|#$1, d0
001768|bra.b|$177c
00176A|cmpi.b|#$6e, -$40(a6)
001770|beq.b|$177a
001772|cmpi.b|#$4e, -$40(a6)
001778|bne.b|$170e
00177A|clr.w|d0
00177C|movem.l|-$44(a6), d7
001782|unlk|a6
001784|rts|
001786|link.w|a6, #$fff4
00178A|movem.l|d5-d7, (a7)
00178E|clr.w|d7
001790|tst.l|$8e32.l
001796|beq.b|$17d4
001798|movea.l|$8e32.l, a0
00179E|addq.l|#$2, $8e32.l
0017A4|move.w|(a0), d0
0017A6|move.w|d0, d5
0017A8|beq.b|$17b8
0017AA|move.w|d7, d0
0017AC|addq.w|#$1, d7
0017AE|movea.w|d0, a0
0017B0|adda.l|$c(a6), a0
0017B4|move.b|d5, (a0)
0017B6|bra.b|$1798
0017B8|movea.w|d7, a0
0017BA|adda.l|$c(a6), a0
0017BE|clr.b|(a0)
0017C0|movea.l|$c(a6), a0
0017C4|tst.b|(a0)
0017C6|bne.b|$17ce
0017C8|clr.w|d0
0017CA|bra.w|$19f2
0017CE|moveq|#$1, d0
0017D0|bra.w|$19f2
0017D4|move.l|$8(a6), -(a7)
0017D8|jsr|$19fc.l
0017DE|addq.w|#$4, a7
0017E0|movea.l|$8af2.l, a0
0017E6|jsr|(a0)
0017E8|move.w|d0, d5
0017EA|move.w|d5, d0
0017EC|movea.l|#$7ff4, a0
0017F2|move.w|#$5, d1
0017F6|bra.b|$17fa
0017F8|addq.w|#$4, a0
0017FA|cmp.w|(a0)+, d0
0017FC|dbeq|d1, $17f8
001800|movea.l|(a0), a0
001802|jmp|(a0)
001804|bra.b|$17e0
001806|move.w|d7, d0
001808|addq.w|#$1, d7
00180A|movea.w|d0, a0
00180C|adda.l|$c(a6), a0
001810|clr.b|(a0)
001812|tst.l|$8e2e.l
001818|beq.b|$186a
00181A|move.w|d7, d0
00181C|ext.l|d0
00181E|lsl.l|#$1, d0
001820|add.l|$8e2e.l, d0
001826|cmpi.l|#$8632, d0
00182C|bls.b|$1848
00182E|clr.w|-(a7)
001830|clr.w|-(a7)
001832|jsr|$35bc.l
001838|addq.w|#$4, a7
00183A|movea.l|$8afa.l, a0
001840|jsr|(a0)
001842|moveq|#$2, d0
001844|bra.w|$19f2
001848|clr.w|d6
00184A|cmp.w|d6, d7
00184C|ble.b|$186a
00184E|movea.l|$8e2e.l, a1
001854|addq.l|#$2, $8e2e.l
00185A|movea.w|d6, a0
00185C|adda.l|$c(a6), a0
001860|move.b|(a0), d0
001862|ext.w|d0
001864|move.w|d0, (a1)
001866|addq.w|#$1, d6
001868|bra.b|$184a
00186A|moveq|#$d, d0
00186C|move.w|d0, -(a7)
00186E|movea.l|$8af6.l, a0
001874|jsr|(a0)
001876|addq.w|#$2, a7
001878|clr.w|$8270.l
00187E|movea.l|$8afa.l, a0
001884|jsr|(a0)
001886|bra.w|$17c0
00188A|moveq|#$5e, d0
00188C|move.w|d0, -(a7)
00188E|movea.l|$8af6.l, a0
001894|jsr|(a0)
001896|addq.w|#$2, a7
001898|moveq|#$47, d0
00189A|move.w|d0, -(a7)
00189C|movea.l|$8af6.l, a0
0018A2|jsr|(a0)
0018A4|addq.w|#$2, a7
0018A6|addq.w|#$2, $8270.l
0018AC|bra.b|$182e
0018AE|tst.w|d7
0018B0|beq.w|$17e0
0018B4|moveq|#$8, d0
0018B6|move.w|d0, -(a7)
0018B8|movea.l|$8af6.l, a0
0018BE|jsr|(a0)
0018C0|addq.w|#$2, a7
0018C2|moveq|#$20, d0
0018C4|move.w|d0, -(a7)
0018C6|movea.l|$8af6.l, a0
0018CC|jsr|(a0)
0018CE|addq.w|#$2, a7
0018D0|moveq|#$8, d0
0018D2|move.w|d0, -(a7)
0018D4|movea.l|$8af6.l, a0
0018DA|jsr|(a0)
0018DC|addq.w|#$2, a7
0018DE|subq.w|#$1, $8270.l
0018E4|subq.w|#$1, d7
0018E6|move.w|d7, d0
0018E8|movea.w|d0, a0
0018EA|adda.l|$c(a6), a0
0018EE|cmpi.b|#$20, (a0)
0018F2|bge.b|$1924
0018F4|moveq|#$8, d0
0018F6|move.w|d0, -(a7)
0018F8|movea.l|$8af6.l, a0
0018FE|jsr|(a0)
001900|addq.w|#$2, a7
001902|moveq|#$20, d0
001904|move.w|d0, -(a7)
001906|movea.l|$8af6.l, a0
00190C|jsr|(a0)
00190E|addq.w|#$2, a7
001910|moveq|#$8, d0
001912|move.w|d0, -(a7)
001914|movea.l|$8af6.l, a0
00191A|jsr|(a0)
00191C|addq.w|#$2, a7
00191E|subq.w|#$1, $8270.l
001924|movea.l|$8afa.l, a0
00192A|jsr|(a0)
00192C|bra.w|$17e0
001930|tst.w|d7
001932|beq.b|$1924
001934|moveq|#$8, d0
001936|move.w|d0, -(a7)
001938|movea.l|$8af6.l, a0
00193E|jsr|(a0)
001940|addq.w|#$2, a7
001942|moveq|#$20, d0
001944|move.w|d0, -(a7)
001946|movea.l|$8af6.l, a0
00194C|jsr|(a0)
00194E|addq.w|#$2, a7
001950|moveq|#$8, d0
001952|move.w|d0, -(a7)
001954|movea.l|$8af6.l, a0
00195A|jsr|(a0)
00195C|addq.w|#$2, a7
00195E|subq.w|#$1, $8270.l
001964|subq.w|#$1, d7
001966|move.w|d7, d0
001968|movea.w|d0, a0
00196A|adda.l|$c(a6), a0
00196E|cmpi.b|#$20, (a0)
001972|bge.b|$1930
001974|moveq|#$8, d0
001976|move.w|d0, -(a7)
001978|movea.l|$8af6.l, a0
00197E|jsr|(a0)
001980|addq.w|#$2, a7
001982|moveq|#$20, d0
001984|move.w|d0, -(a7)
001986|movea.l|$8af6.l, a0
00198C|jsr|(a0)
00198E|addq.w|#$2, a7
001990|moveq|#$8, d0
001992|move.w|d0, -(a7)
001994|movea.l|$8af6.l, a0
00199A|jsr|(a0)
00199C|addq.w|#$2, a7
00199E|subq.w|#$1, $8270.l
0019A4|bra.b|$1930
0019A6|move.w|$10(a6), d0
0019AA|subq.w|#$1, d0
0019AC|cmp.w|d7, d0
0019AE|ble.w|$17e0
0019B2|move.w|d7, d0
0019B4|addq.w|#$1, d7
0019B6|movea.w|d0, a0
0019B8|adda.l|$c(a6), a0
0019BC|move.b|d5, (a0)
0019BE|cmpi.w|#$20, d5
0019C2|bge.b|$19dc
0019C4|moveq|#$5e, d0
0019C6|move.w|d0, -(a7)
0019C8|movea.l|$8af6.l, a0
0019CE|jsr|(a0)
0019D0|addq.w|#$2, a7
0019D2|addq.w|#$1, $8270.l
0019D8|eori.w|#$40, d5
0019DC|move.w|d5, -(a7)
0019DE|movea.l|$8af6.l, a0
0019E4|jsr|(a0)
0019E6|addq.w|#$2, a7
0019E8|addq.w|#$1, $8270.l
0019EE|bra.w|$1924
0019F2|movem.l|-$c(a6), d5-d7
0019F8|unlk|a6
0019FA|rts|
0019FC|link.w|a6, #$fff8
001A00|movem.l|d7/a5, (a7)
001A04|clr.w|-(a7)
001A06|move.w|$8ae6.l, -(a7)
001A0C|jsr|$1696.l
001A12|addq.w|#$4, a7
001A14|lea.l|$c(a6), a5
001A18|movea.l|$8(a6), a0
001A1C|addq.l|#$1, $8(a6)
001A20|move.b|(a0), d0
001A22|ext.w|d0
001A24|move.w|d0, d7
001A26|beq.b|$1aa4
001A28|cmpi.w|#$25, d7
001A2C|beq.b|$1a42
001A2E|move.w|d7, -(a7)
001A30|movea.l|$8af6.l, a0
001A36|jsr|(a0)
001A38|addq.w|#$2, a7
001A3A|addq.w|#$1, $8270.l
001A40|bra.b|$1a18
001A42|movea.l|$8(a6), a0
001A46|addq.l|#$1, $8(a6)
001A4A|move.b|(a0), d0
001A4C|ext.w|d0
001A4E|move.w|d0, d7
001A50|move.w|d7, d0
001A52|movea.l|#$8018, a0
001A58|move.w|#$5, d1
001A5C|bra.b|$1a60
001A5E|addq.w|#$4, a0
001A60|cmp.w|(a0)+, d0
001A62|dbeq|d1, $1a5e
001A66|movea.l|(a0), a0
001A68|jmp|(a0)
001A6A|bra.b|$1a18
001A6C|moveq|#$a, d0
001A6E|move.w|d0, -(a7)
001A70|move.w|(a5), -(a7)
001A72|jsr|$1af8.l
001A78|addq.w|#$4, a7
001A7A|addq.l|#$2, a5
001A7C|bra.b|$1a18
001A7E|moveq|#$8, d0
001A80|bra.b|$1a6e
001A82|moveq|#$10, d0
001A84|bra.b|$1a6e
001A86|moveq|#$a, d0
001A88|move.w|d0, -(a7)
001A8A|move.l|(a5), -(a7)
001A8C|jsr|$1b70.l
001A92|addq.w|#$6, a7
001A94|addq.l|#$4, a5
001A96|bra.b|$1a18
001A98|move.l|(a5), -(a7)
001A9A|jsr|$1ac6.l
001AA0|addq.w|#$4, a7
001AA2|bra.b|$1a94
001AA4|movea.l|$8b02.l, a0
001AAA|jsr|(a0)
001AAC|movea.l|$8afa.l, a0
001AB2|jsr|(a0)
001AB4|moveq|#$1, d0
001AB6|move.w|d0, $8268.l
001ABC|movem.l|-$8(a6), d7/a5
001AC2|unlk|a6
001AC4|rts|
001AC6|link.w|a6, #$fff8
001ACA|movem.l|d7/a5, (a7)
001ACE|movea.l|$8(a6), a5
001AD2|move.b|(a5)+, d0
001AD4|ext.w|d0
001AD6|move.w|d0, d7
001AD8|beq.b|$1aee
001ADA|move.w|d7, -(a7)
001ADC|movea.l|$8af6.l, a0
001AE2|jsr|(a0)
001AE4|addq.w|#$2, a7
001AE6|addq.w|#$1, $8270.l
001AEC|bra.b|$1ad2
001AEE|movem.l|-$8(a6), d7/a5
001AF4|unlk|a6
001AF6|rts|
001AF8|link.w|a6, #$fffc
001AFC|movem.l|d7, (a7)
001B00|tst.w|$8(a6)
001B04|bge.b|$1b1e
001B06|move.w|$8(a6), d0
001B0A|neg.w|d0
001B0C|move.w|d0, $8(a6)
001B10|moveq|#$2d, d0
001B12|move.w|d0, -(a7)
001B14|movea.l|$8af6.l, a0
001B1A|jsr|(a0)
001B1C|addq.w|#$2, a7
001B1E|move.w|$8(a6), d0
001B22|ext.l|d0
001B24|divs.w|$a(a6), d0
001B28|move.w|d0, d7
001B2A|tst.w|d7
001B2C|beq.b|$1b3c
001B2E|move.w|$a(a6), -(a7)
001B32|move.w|d7, -(a7)
001B34|jsr|$1af8.l
001B3A|addq.w|#$4, a7
001B3C|move.w|$8(a6), d0
001B40|ext.l|d0
001B42|divs.w|$a(a6), d0
001B46|swap|d0
001B48|movea.w|d0, a0
001B4A|adda.l|#$8272, a0
001B50|move.b|(a0), d0
001B52|ext.w|d0
001B54|move.w|d0, -(a7)
001B56|movea.l|$8af6.l, a0
001B5C|jsr|(a0)
001B5E|addq.w|#$2, a7
001B60|addq.w|#$1, $8270.l
001B66|movem.l|-$4(a6), d7
001B6C|unlk|a6
001B6E|rts|
001B70|link.w|a6, #$fffc
001B74|movem.l|d7, (a7)
001B78|tst.l|$8(a6)
001B7C|bge.b|$1b96
001B7E|move.l|$8(a6), d0
001B82|neg.l|d0
001B84|move.l|d0, $8(a6)
001B88|moveq|#$2d, d0
001B8A|move.w|d0, -(a7)
001B8C|movea.l|$8af6.l, a0
001B92|jsr|(a0)
001B94|addq.w|#$2, a7
001B96|move.w|$c(a6), d0
001B9A|ext.l|d0
001B9C|move.l|d0, -(a7)
001B9E|move.l|$8(a6), -(a7)
001BA2|jsr|$762a.l
001BA8|addq.w|#$8, a7
001BAA|move.l|d0, d7
001BAC|tst.l|d7
001BAE|beq.b|$1bbe
001BB0|move.w|$c(a6), -(a7)
001BB4|move.l|d7, -(a7)
001BB6|jsr|$1b70.l
001BBC|addq.w|#$6, a7
001BBE|move.w|$c(a6), d0
001BC2|ext.l|d0
001BC4|move.l|d0, -(a7)
001BC6|move.l|$8(a6), -(a7)
001BCA|jsr|$76a4.l
001BD0|addq.w|#$8, a7
001BD2|addi.w|#$30, d0
001BD6|move.w|d0, -(a7)
001BD8|movea.l|$8af6.l, a0
001BDE|jsr|(a0)
001BE0|addq.w|#$2, a7
001BE2|addq.w|#$1, $8270.l
001BE8|movem.l|-$4(a6), d7
001BEE|unlk|a6
001BF0|rts|
001BF2|link.w|a6, #$ffac
001BF6|movem.l|d7, (a7)
001BFA|moveq|#$50, d0
001BFC|move.w|d0, -(a7)
001BFE|pea.l|-$50(a6)
001C02|move.l|#$82b0, -(a7)
001C08|jsr|$1786.l
001C0E|lea.l|$a(a7), a7
001C12|move.w|d0, d7
001C14|cmpi.w|#$1, d0
001C18|beq.b|$1c1e
001C1A|move.w|d7, d0
001C1C|bra.b|$1c36
001C1E|pea.l|-$50(a6)
001C22|jsr|$3cd0.l
001C28|addq.w|#$4, a7
001C2A|pea.l|-$50(a6)
001C2E|jsr|$1f38.l
001C34|addq.w|#$4, a7
001C36|movem.l|-$54(a6), d7
001C3C|unlk|a6
001C3E|rts|
001C40|link.w|a6, #$ff8c
001C44|movem.l|d6-d7/a3-a5, (a7)
001C48|moveq|#$50, d0
001C4A|move.w|d0, -(a7)
001C4C|pea.l|-$60(a6)
001C50|move.l|#$82bc, -(a7)
001C56|jsr|$1786.l
001C5C|lea.l|$a(a7), a7
001C60|move.w|d0, d6
001C62|cmpi.w|#$1, d0
001C66|beq.b|$1c6e
001C68|move.w|d6, d0
001C6A|bra.w|$1f2e
001C6E|pea.l|-$60(a6)
001C72|jsr|$3cd0.l
001C78|addq.w|#$4, a7
001C7A|movea.l|$8e22.l, a5
001C80|move.l|a5, d0
001C82|beq.w|$1e14
001C86|move.b|$15(a5), d0
001C8A|ext.w|d0
001C8C|andi.w|#$1, d0
001C90|bne.w|$1e0e
001C94|pea.l|-$60(a6)
001C98|pea.l|$16(a5)
001C9C|jsr|$61d2.l
001CA2|addq.w|#$8, a7
001CA4|tst.w|d0
001CA6|bne.w|$1e0e
001CAA|movea.l|$8e1a.l, a0
001CB0|subq.b|#$1, $14(a0)
001CB4|bne.b|$1d06
001CB6|movea.l|$8e1e.l, a0
001CBC|move.l|$c(a0), d0
001CC0|movea.l|$8e1a.l, a0
001CC6|move.l|d0, $4(a0)
001CCA|movea.l|$8e1e.l, a0
001CD0|move.w|$10(a0), d0
001CD4|movea.l|$8e1a.l, a0
001CDA|move.w|d0, $8(a0)
001CDE|movea.l|$8e1e.l, a0
001CE4|move.l|$12(a0), d0
001CE8|movea.l|$8e1a.l, a0
001CEE|move.l|d0, $a(a0)
001CF2|movea.l|$8e1e.l, a0
001CF8|move.w|$16(a0), d0
001CFC|movea.l|$8e1a.l, a0
001D02|move.w|d0, $e(a0)
001D06|move.l|a5, $8e1a.l
001D0C|movea.l|$8e1e.l, a0
001D12|move.l|a5, $4(a0)
001D16|move.b|$14(a5), d0
001D1A|ext.w|d0
001D1C|addq.b|#$1, $14(a5)
001D20|tst.w|d0
001D22|bne.b|$1d56
001D24|movea.l|$8e1e.l, a0
001D2A|move.l|$4(a5), $c(a0)
001D30|movea.l|$8e1e.l, a0
001D36|move.w|$8(a5), $10(a0)
001D3C|movea.l|$8e1e.l, a0
001D42|move.l|$a(a5), $12(a0)
001D48|movea.l|$8e1e.l, a0
001D4E|move.w|$e(a5), $16(a0)
001D54|bra.b|$1da6
001D56|movea.l|$8e26.l, a4
001D5C|move.l|a4, d0
001D5E|beq.b|$1da6
001D60|cmpa.l|$8e1e.l, a4
001D66|beq.b|$1da2
001D68|move.l|$4(a4), d0
001D6C|cmp.l|a5, d0
001D6E|bne.b|$1da2
001D70|movea.l|$8e1e.l, a0
001D76|move.l|$c(a4), $c(a0)
001D7C|movea.l|$8e1e.l, a0
001D82|move.w|$10(a4), $10(a0)
001D88|movea.l|$8e1e.l, a0
001D8E|move.l|$12(a4), $12(a0)
001D94|movea.l|$8e1e.l, a0
001D9A|move.w|$16(a4), $16(a0)
001DA0|bra.b|$1da6
001DA2|movea.l|(a4), a4
001DA4|bra.b|$1d5c
001DA6|movea.l|$8e1e.l, a0
001DAC|move.l|$c(a0), d0
001DB0|movea.l|d0, a3
001DB2|movea.l|$8e1e.l, a0
001DB8|move.b|$19(a0), d0
001DBC|ext.w|d0
001DBE|ext.l|d0
001DC0|divs.w|#$2, d0
001DC4|move.w|d0, d7
001DC6|move.w|d7, d0
001DC8|subq.w|#$1, d7
001DCA|tst.w|d0
001DCC|beq.b|$1de4
001DCE|movea.l|$8e1a.l, a0
001DD4|move.l|$4(a3), d0
001DD8|cmp.l|$10(a0), d0
001DDC|beq.b|$1de4
001DDE|movea.l|$4(a3), a3
001DE2|bra.b|$1dc6
001DE4|movea.l|$8e1e.l, a0
001DEA|move.l|a3, $8(a0)
001DEE|movea.l|$8e1e.l, a0
001DF4|ori.b|#$18, $1b(a0)
001DFA|move.l|#$82c9, -(a7)
001E00|jsr|$19fc.l
001E06|addq.w|#$4, a7
001E08|moveq|#$1, d0
001E0A|bra.w|$1f2e
001E0E|movea.l|(a5), a5
001E10|bra.w|$1c80
001E14|pea.l|-$60(a6)
001E18|pea.l|-$10(a6)
001E1C|jsr|$20f6.l
001E22|addq.w|#$8, a7
001E24|clr.w|-(a7)
001E26|clr.w|-(a7)
001E28|pea.l|-$10(a6)
001E2C|jsr|$d8c.l
001E32|addq.w|#$8, a7
001E34|movea.l|d0, a5
001E36|move.l|a5, d0
001E38|beq.b|$1e7c
001E3A|moveq|#$10, d0
001E3C|move.w|d0, -(a7)
001E3E|pea.l|-$10(a6)
001E42|move.l|#$82d6, -(a7)
001E48|jsr|$1786.l
001E4E|lea.l|$a(a7), a7
001E52|move.w|d0, d6
001E54|pea.l|-$10(a6)
001E58|jsr|$3cd0.l
001E5E|addq.w|#$4, a7
001E60|cmpi.w|#$2, d6
001E64|beq.w|$1c68
001E68|tst.w|d6
001E6A|bne.b|$1e24
001E6C|pea.l|-$60(a6)
001E70|pea.l|-$10(a6)
001E74|jsr|$20f6.l
001E7A|addq.w|#$8, a7
001E7C|move.l|a5, d0
001E7E|bne.b|$1eac
001E80|clr.w|-(a7)
001E82|moveq|#$1, d0
001E84|move.w|d0, -(a7)
001E86|pea.l|-$10(a6)
001E8A|jsr|$d8c.l
001E90|addq.w|#$8, a7
001E92|movea.l|d0, a5
001E94|move.l|a5, d0
001E96|bne.b|$1eac
001E98|move.l|#$82e4, -(a7)
001E9E|jsr|$19fc.l
001EA4|addq.w|#$4, a7
001EA6|clr.w|d0
001EA8|bra.w|$1f2e
001EAC|movea.l|$8e1a.l, a0
001EB2|subq.b|#$1, $14(a0)
001EB6|bne.b|$1f08
001EB8|movea.l|$8e1e.l, a0
001EBE|move.l|$c(a0), d0
001EC2|movea.l|$8e1a.l, a0
001EC8|move.l|d0, $4(a0)
001ECC|movea.l|$8e1e.l, a0
001ED2|move.w|$10(a0), d0
001ED6|movea.l|$8e1a.l, a0
001EDC|move.w|d0, $8(a0)
001EE0|movea.l|$8e1e.l, a0
001EE6|move.l|$12(a0), d0
001EEA|movea.l|$8e1a.l, a0
001EF0|move.l|d0, $a(a0)
001EF4|movea.l|$8e1e.l, a0
001EFA|move.w|$16(a0), d0
001EFE|movea.l|$8e1a.l, a0
001F04|move.w|d0, $e(a0)
001F08|move.l|a5, $8e1a.l
001F0E|movea.l|$8e1e.l, a0
001F14|move.l|a5, $4(a0)
001F18|movea.l|$8e1a.l, a0
001F1E|addq.b|#$1, $14(a0)
001F22|pea.l|-$60(a6)
001F26|jsr|$1f38.l
001F2C|addq.w|#$4, a7
001F2E|movem.l|-$74(a6), d6-d7/a3-a5
001F34|unlk|a6
001F36|rts|
001F38|link.w|a6, #$fee0
001F3C|movem.l|d4-d7/a3-a5, (a7)
001F40|move.l|#$82f9, -(a7)
001F46|jsr|$19fc.l
001F4C|addq.w|#$4, a7
001F4E|move.l|$8e1a.l, -$4(a6)
001F56|move.l|-$4(a6), -(a7)
001F5A|jsr|$e6a.l
001F60|addq.w|#$4, a7
001F62|move.w|d0, d6
001F64|cmpi.w|#$1, d0
001F68|beq.b|$1f70
001F6A|move.w|d6, d0
001F6C|bra.w|$20ec
001F70|movea.l|-$4(a6), a0
001F74|andi.b|#$fc, $15(a0)
001F7A|move.l|$8(a6), -(a7)
001F7E|move.l|-$4(a6), d0
001F82|move.l|d0, -(a7)
001F84|move.w|#$16, d0
001F88|ext.l|d0
001F8A|add.l|d0, (a7)
001F8C|move.l|(a7)+, d0
001F8E|move.l|d0, -(a7)
001F90|jsr|$620a.l
001F96|addq.w|#$8, a7
001F98|move.l|$8(a6), -(a7)
001F9C|jsr|$23be.l
001FA2|addq.w|#$4, a7
001FA4|move.w|d0, d6
001FA6|cmpi.w|#$3, d0
001FAA|beq.w|$2094
001FAE|cmpi.w|#$1, d6
001FB2|bne.b|$1fc6
001FB4|move.l|#$82fb, -(a7)
001FBA|jsr|$19fc.l
001FC0|addq.w|#$4, a7
001FC2|bra.w|$2094
001FC6|move.l|#$8306, -(a7)
001FCC|jsr|$19fc.l
001FD2|addq.w|#$4, a7
001FD4|clr.w|d4
001FD6|move.w|#$100, -(a7)
001FDA|pea.l|-$104(a6)
001FDE|jsr|$24aa.l
001FE4|addq.w|#$6, a7
001FE6|move.w|d0, d6
001FE8|bne.b|$2068
001FEA|pea.l|-$104(a6)
001FEE|jsr|$622c.l
001FF4|addq.w|#$4, a7
001FF6|move.w|d0, d5
001FF8|move.w|d5, -(a7)
001FFA|jsr|$253e.l
002000|addq.w|#$2, a7
002002|movea.l|d0, a5
002004|move.l|a5, d0
002006|bne.b|$201a
002008|move.l|#$8315, -(a7)
00200E|jsr|$19fc.l
002014|addq.w|#$4, a7
002016|moveq|#$3, d6
002018|bra.b|$2068
00201A|movea.l|$8e1a.l, a1
002020|movea.l|$10(a1), a0
002024|move.l|$4(a0), d0
002028|movea.l|d0, a4
00202A|move.l|a5, (a4)
00202C|movea.l|$8e1a.l, a0
002032|move.l|$10(a0), d0
002036|move.l|d0, (a5)
002038|move.l|a4, $4(a5)
00203C|movea.l|$8e1a.l, a1
002042|movea.l|$10(a1), a0
002046|move.l|a5, $4(a0)
00204A|clr.w|d7
00204C|cmp.w|d7, d5
00204E|ble.b|$2062
002050|movea.w|d7, a0
002052|adda.l|a5, a0
002054|movea.w|d7, a1
002056|adda.l|a6, a1
002058|move.b|-$104(a1), $c(a0)
00205E|addq.w|#$1, d7
002060|bra.b|$204c
002062|addq.w|#$1, d4
002064|bra.w|$1fd6
002068|jsr|$241c.l
00206E|cmpi.w|#$2, d6
002072|bne.b|$2094
002074|cmpi.w|#$1, d4
002078|bne.b|$2084
00207A|move.l|#$833a, -(a7)
002080|bra.w|$1fba
002084|move.w|d4, -(a7)
002086|move.l|#$8348, -(a7)
00208C|jsr|$19fc.l
002092|addq.w|#$6, a7
002094|movea.l|$8e26.l, a3
00209A|move.l|a3, d0
00209C|beq.b|$20e0
00209E|move.l|$4(a3), d0
0020A2|cmp.l|$8e1a.l, d0
0020A8|bne.b|$20dc
0020AA|movea.l|$8e1a.l, a1
0020B0|movea.l|$10(a1), a0
0020B4|move.l|(a0), d0
0020B6|move.l|d0, $8(a3)
0020BA|movea.l|$8e1a.l, a1
0020C0|movea.l|$10(a1), a0
0020C4|move.l|(a0), d0
0020C6|move.l|d0, $c(a3)
0020CA|clr.w|$10(a3)
0020CE|clr.l|$12(a3)
0020D2|clr.w|$16(a3)
0020D6|ori.b|#$18, $1b(a3)
0020DC|movea.l|(a3), a3
0020DE|bra.b|$209a
0020E0|cmpi.w|#$3, d6
0020E4|bne.b|$20ea
0020E6|clr.w|d0
0020E8|bra.b|$20ec
0020EA|moveq|#$1, d0
0020EC|movem.l|-$120(a6), d4-d7/a3-a5
0020F2|unlk|a6
0020F4|rts|
0020F6|link.w|a6, #$fff8
0020FA|movem.l|a4-a5, (a7)
0020FE|movea.l|$c(a6), a5
002102|tst.b|(a5)
002104|beq.b|$210a
002106|addq.l|#$1, a5
002108|bra.b|$2102
00210A|cmpa.l|$c(a6), a5
00210E|beq.b|$2124
002110|cmpi.b|#$3a, -$1(a5)
002116|beq.b|$2124
002118|cmpi.b|#$5c, -$1(a5)
00211E|beq.b|$2124
002120|subq.l|#$1, a5
002122|bra.b|$210a
002124|movea.l|$8(a6), a4
002128|move.l|$8(a6), d0
00212C|move.l|d0, -(a7)
00212E|move.w|#$f, d0
002132|ext.l|d0
002134|add.l|d0, (a7)
002136|move.l|(a7)+, d0
002138|cmp.l|a4, d0
00213A|beq.b|$214a
00213C|tst.b|(a5)
00213E|beq.b|$214a
002140|cmpi.b|#$3b, (a5)
002144|beq.b|$214a
002146|move.b|(a5)+, (a4)+
002148|bra.b|$2128
00214A|clr.b|(a4)
00214C|movem.l|-$8(a6), a4-a5
002152|unlk|a6
002154|rts|
002156|link.w|a6, #$ffa8
00215A|movem.l|d7/a5, (a7)
00215E|moveq|#$50, d0
002160|move.w|d0, -(a7)
002162|pea.l|-$50(a6)
002166|move.l|#$8358, -(a7)
00216C|jsr|$1786.l
002172|lea.l|$a(a7), a7
002176|move.w|d0, d7
002178|cmpi.w|#$1, d0
00217C|bne.b|$21ea
00217E|pea.l|-$50(a6)
002182|jsr|$3cd0.l
002188|addq.w|#$4, a7
00218A|pea.l|-$50(a6)
00218E|jsr|$228e.l
002194|addq.w|#$4, a7
002196|move.w|d0, d7
002198|cmpi.w|#$1, d0
00219C|bne.b|$21ea
00219E|pea.l|-$50(a6)
0021A2|move.l|$8e1a.l, d0
0021A8|move.l|d0, -(a7)
0021AA|move.w|#$16, d0
0021AE|ext.l|d0
0021B0|add.l|d0, (a7)
0021B2|move.l|(a7)+, d0
0021B4|move.l|d0, -(a7)
0021B6|jsr|$620a.l
0021BC|addq.w|#$8, a7
0021BE|movea.l|$8e1a.l, a0
0021C4|andi.b|#$fd, $15(a0)
0021CA|movea.l|$8e26.l, a5
0021D0|move.l|a5, d0
0021D2|beq.b|$21ea
0021D4|move.l|$4(a5), d0
0021D8|cmp.l|$8e1a.l, d0
0021DE|bne.b|$21e6
0021E0|ori.b|#$10, $1b(a5)
0021E6|movea.l|(a5), a5
0021E8|bra.b|$21d0
0021EA|move.w|d7, d0
0021EC|movem.l|-$58(a6), d7/a5
0021F2|unlk|a6
0021F4|rts|
0021F6|link.w|a6, #$fff8
0021FA|movem.l|d7/a5, (a7)
0021FE|movea.l|$8e1a.l, a0
002204|move.b|$15(a0), d0
002208|ext.w|d0
00220A|andi.w|#$2, d0
00220E|bne.b|$2214
002210|moveq|#$1, d0
002212|bra.b|$2284
002214|movea.l|$8e1a.l, a0
00221A|tst.b|$16(a0)
00221E|bne.b|$2232
002220|move.l|#$8365, -(a7)
002226|jsr|$19fc.l
00222C|addq.w|#$4, a7
00222E|clr.w|d0
002230|bra.b|$2284
002232|move.l|$8e1a.l, d0
002238|move.l|d0, -(a7)
00223A|move.w|#$16, d0
00223E|ext.l|d0
002240|add.l|d0, (a7)
002242|move.l|(a7)+, d0
002244|move.l|d0, -(a7)
002246|jsr|$228e.l
00224C|addq.w|#$4, a7
00224E|move.w|d0, d7
002250|cmpi.w|#$1, d0
002254|bne.b|$2282
002256|movea.l|$8e1a.l, a0
00225C|andi.b|#$fd, $15(a0)
002262|movea.l|$8e26.l, a5
002268|move.l|a5, d0
00226A|beq.b|$2282
00226C|move.l|$4(a5), d0
002270|cmp.l|$8e1a.l, d0
002276|bne.b|$227e
002278|ori.b|#$10, $1b(a5)
00227E|movea.l|(a5), a5
002280|bra.b|$2268
002282|move.w|d7, d0
002284|movem.l|-$8(a6), d7/a5
00228A|unlk|a6
00228C|rts|
00228E|link.w|a6, #$fff4
002292|movem.l|d6-d7/a5, (a7)
002296|move.l|$8(a6), -(a7)
00229A|jsr|$23e6.l
0022A0|addq.w|#$4, a7
0022A2|move.w|d0, d7
0022A4|beq.b|$22aa
0022A6|clr.w|d0
0022A8|bra.b|$2324
0022AA|movea.l|$8e1a.l, a1
0022B0|movea.l|$10(a1), a0
0022B4|move.l|(a0), d0
0022B6|movea.l|d0, a5
0022B8|clr.w|d6
0022BA|movea.l|$8e1a.l, a0
0022C0|cmpa.l|$10(a0), a5
0022C4|beq.b|$22e0
0022C6|move.w|$a(a5), -(a7)
0022CA|pea.l|$c(a5)
0022CE|jsr|$2434.l
0022D4|addq.w|#$6, a7
0022D6|move.w|d0, d7
0022D8|bne.b|$22e0
0022DA|addq.w|#$1, d6
0022DC|movea.l|(a5), a5
0022DE|bra.b|$22ba
0022E0|tst.w|d7
0022E2|bne.b|$2318
0022E4|jsr|$241c.l
0022EA|move.w|d0, d7
0022EC|tst.w|d7
0022EE|bne.b|$231e
0022F0|cmpi.w|#$1, d6
0022F4|bne.b|$2306
0022F6|move.l|#$8372, -(a7)
0022FC|jsr|$19fc.l
002302|addq.w|#$4, a7
002304|bra.b|$231e
002306|move.w|d6, -(a7)
002308|move.l|#$8381, -(a7)
00230E|jsr|$19fc.l
002314|addq.w|#$6, a7
002316|bra.b|$231e
002318|jsr|$241c.l
00231E|tst.w|d7
002320|bne.b|$22a6
002322|moveq|#$1, d0
002324|movem.l|-$c(a6), d6-d7/a5
00232A|unlk|a6
00232C|rts|
00232E|link.w|a6, #$ffa8
002332|movem.l|d7/a5, (a7)
002336|moveq|#$50, d0
002338|move.w|d0, -(a7)
00233A|pea.l|-$50(a6)
00233E|move.l|#$8392, -(a7)
002344|jsr|$1786.l
00234A|lea.l|$a(a7), a7
00234E|move.w|d0, d7
002350|cmpi.w|#$2, d0
002354|bne.b|$235a
002356|move.w|d7, d0
002358|bra.b|$23b4
00235A|pea.l|-$50(a6)
00235E|jsr|$3cd0.l
002364|addq.w|#$4, a7
002366|tst.w|d7
002368|bne.b|$2372
00236A|move.l|#$8399, -(a7)
002370|bra.b|$2376
002372|pea.l|-$50(a6)
002376|move.l|$8e1a.l, d0
00237C|move.l|d0, -(a7)
00237E|move.w|#$16, d0
002382|ext.l|d0
002384|add.l|d0, (a7)
002386|move.l|(a7)+, d0
002388|move.l|d0, -(a7)
00238A|jsr|$620a.l
002390|addq.w|#$8, a7
002392|movea.l|$8e26.l, a5
002398|move.l|a5, d0
00239A|beq.b|$23b2
00239C|move.l|$4(a5), d0
0023A0|cmp.l|$8e1a.l, d0
0023A6|bne.b|$23ae
0023A8|ori.b|#$10, $1b(a5)
0023AE|movea.l|(a5), a5
0023B0|bra.b|$2398
0023B2|moveq|#$1, d0
0023B4|movem.l|-$58(a6), d7/a5
0023BA|unlk|a6
0023BC|rts|
0023BE|link.w|a6, #$0
0023C2|move.l|#$839a, -(a7)
0023C8|move.l|$8(a6), -(a7)
0023CC|jsr|$638c.l
0023D2|addq.w|#$8, a7
0023D4|move.l|d0, $8e0a.l
0023DA|bne.b|$23e0
0023DC|moveq|#$1, d0
0023DE|bra.b|$23e2
0023E0|clr.w|d0
0023E2|unlk|a6
0023E4|rts|
0023E6|link.w|a6, #$0
0023EA|move.l|#$839c, -(a7)
0023F0|move.l|$8(a6), -(a7)
0023F4|jsr|$638c.l
0023FA|addq.w|#$8, a7
0023FC|move.l|d0, $8e0a.l
002402|bne.b|$2416
002404|move.l|#$839e, -(a7)
00240A|jsr|$19fc.l
002410|addq.w|#$4, a7
002412|moveq|#$3, d0
002414|bra.b|$2418
002416|clr.w|d0
002418|unlk|a6
00241A|rts|
00241C|link.w|a6, #$0
002420|move.l|$8e0a.l, -(a7)
002426|jsr|$670e.l
00242C|addq.w|#$4, a7
00242E|clr.w|d0
002430|unlk|a6
002432|rts|
002434|link.w|a6, #$fff8
002438|movem.l|d7/a5, (a7)
00243C|movea.l|$8(a6), a5
002440|clr.w|d7
002442|cmp.w|$c(a6), d7
002446|bge.b|$2468
002448|move.l|$8e0a.l, -(a7)
00244E|movea.w|d7, a0
002450|adda.l|a5, a0
002452|move.b|(a0), d0
002454|ext.w|d0
002456|andi.w|#$ff, d0
00245A|move.w|d0, -(a7)
00245C|jsr|$6336.l
002462|addq.w|#$6, a7
002464|addq.w|#$1, d7
002466|bra.b|$2442
002468|move.l|$8e0a.l, -(a7)
00246E|moveq|#$a, d0
002470|move.w|d0, -(a7)
002472|jsr|$6336.l
002478|addq.w|#$6, a7
00247A|movea.l|$8e0a.l, a0
002480|move.b|$16(a0), d0
002484|ext.w|d0
002486|andi.w|#$80, d0
00248A|beq.b|$249e
00248C|move.l|#$83bb, -(a7)
002492|jsr|$19fc.l
002498|addq.w|#$4, a7
00249A|moveq|#$3, d0
00249C|bra.b|$24a0
00249E|clr.w|d0
0024A0|movem.l|-$8(a6), d7/a5
0024A6|unlk|a6
0024A8|rts|
0024AA|link.w|a6, #$fff4
0024AE|movem.l|d6-d7/a5, (a7)
0024B2|movea.l|$8(a6), a5
0024B6|clr.w|d6
0024B8|move.l|$8e0a.l, -(a7)
0024BE|jsr|$62f0.l
0024C4|addq.w|#$4, a7
0024C6|move.w|d0, d7
0024C8|cmpi.w|#$ffff, d0
0024CC|beq.b|$24fc
0024CE|cmpi.w|#$a, d7
0024D2|beq.b|$24fc
0024D4|move.w|$c(a6), d0
0024D8|subq.w|#$1, d0
0024DA|cmp.w|d6, d0
0024DC|bgt.b|$24f0
0024DE|move.l|#$83cb, -(a7)
0024E4|jsr|$19fc.l
0024EA|addq.w|#$4, a7
0024EC|moveq|#$3, d0
0024EE|bra.b|$2534
0024F0|move.w|d6, d0
0024F2|addq.w|#$1, d6
0024F4|movea.w|d0, a0
0024F6|adda.l|a5, a0
0024F8|move.b|d7, (a0)
0024FA|bra.b|$24b8
0024FC|cmpi.w|#$ffff, d7
002500|bne.b|$252c
002502|movea.l|$8e0a.l, a0
002508|move.b|$16(a0), d0
00250C|ext.w|d0
00250E|andi.w|#$80, d0
002512|beq.b|$251c
002514|move.l|#$83de, -(a7)
00251A|bra.b|$24e4
00251C|tst.w|d6
00251E|beq.b|$2528
002520|move.l|#$83ee, -(a7)
002526|bra.b|$24e4
002528|moveq|#$2, d0
00252A|bra.b|$2534
00252C|movea.w|d6, a0
00252E|adda.l|a5, a0
002530|clr.b|(a0)
002532|clr.w|d0
002534|movem.l|-$c(a6), d6-d7/a5
00253A|unlk|a6
00253C|rts|
00253E|link.w|a6, #$fff4
002542|movem.l|d6-d7/a5, (a7)
002546|move.w|$8(a6), d7
00254A|move.w|d7, d0
00254C|addi.w|#$f, d0
002550|andi.w|#$fff0, d0
002554|move.w|d0, d6
002556|tst.w|d6
002558|bne.b|$255c
00255A|moveq|#$10, d6
00255C|move.w|d6, d0
00255E|addi.w|#$c, d0
002562|move.w|d0, -(a7)
002564|jsr|$612c.l
00256A|addq.w|#$2, a7
00256C|movea.l|d0, a5
00256E|move.l|a5, d0
002570|bne.b|$2586
002572|move.w|d6, -(a7)
002574|move.l|#$8412, -(a7)
00257A|jsr|$19fc.l
002580|addq.w|#$6, a7
002582|clr.l|d0
002584|bra.b|$2590
002586|move.w|d6, $8(a5)
00258A|move.w|d7, $a(a5)
00258E|move.l|a5, d0
002590|movem.l|-$c(a6), d6-d7/a5
002596|unlk|a6
002598|rts|
00259A|link.w|a6, #$fff4
00259E|movem.l|a3-a5, (a7)
0025A2|movea.l|$8(a6), a5
0025A6|movea.l|$8e26.l, a3
0025AC|move.l|a3, d0
0025AE|beq.b|$25e0
0025B0|move.l|$8(a3), d0
0025B4|cmp.l|a5, d0
0025B6|bne.b|$25bc
0025B8|move.l|(a5), $8(a3)
0025BC|move.l|$c(a3), d0
0025C0|cmp.l|a5, d0
0025C2|bne.b|$25cc
0025C4|move.l|(a5), $c(a3)
0025C8|clr.w|$10(a3)
0025CC|move.l|$12(a3), d0
0025D0|cmp.l|a5, d0
0025D2|bne.b|$25dc
0025D4|move.l|(a5), $12(a3)
0025D8|clr.w|$16(a3)
0025DC|movea.l|(a3), a3
0025DE|bra.b|$25ac
0025E0|movea.l|$8e22.l, a4
0025E6|move.l|a4, d0
0025E8|beq.b|$2614
0025EA|tst.b|$14(a4)
0025EE|bne.b|$2610
0025F0|move.l|$4(a4), d0
0025F4|cmp.l|a5, d0
0025F6|bne.b|$2600
0025F8|move.l|(a5), $4(a4)
0025FC|clr.w|$8(a4)
002600|move.l|$a(a4), d0
002604|cmp.l|a5, d0
002606|bne.b|$2610
002608|move.l|(a5), $a(a4)
00260C|clr.w|$e(a4)
002610|movea.l|(a4), a4
002612|bra.b|$25e6
002614|movea.l|$4(a5), a0
002618|move.l|(a5), (a0)
00261A|movea.l|(a5), a0
00261C|move.l|$4(a5), $4(a0)
002622|move.l|a5, -(a7)
002624|jsr|$6144.l
00262A|addq.w|#$4, a7
00262C|movem.l|-$c(a6), a3-a5
002632|unlk|a6
002634|rts|
002636|link.w|a6, #$fff8
00263A|movem.l|d7/a5, (a7)
00263E|move.w|$8(a6), d7
002642|movea.l|$8e1a.l, a0
002648|cmpi.b|#$1, $14(a0)
00264E|beq.b|$2652
002650|moveq|#$8, d7
002652|movea.l|$8e1a.l, a0
002658|move.b|$15(a0), d0
00265C|ext.w|d0
00265E|andi.w|#$2, d0
002662|bne.b|$2674
002664|ori.w|#$10, d7
002668|movea.l|$8e1a.l, a0
00266E|ori.b|#$2, $15(a0)
002674|movea.l|$8e26.l, a5
00267A|move.l|a5, d0
00267C|beq.b|$2692
00267E|move.l|$4(a5), d0
002682|cmp.l|$8e1a.l, d0
002688|bne.b|$268e
00268A|or.b|d7, $1b(a5)
00268E|movea.l|(a5), a5
002690|bra.b|$267a
002692|movem.l|-$8(a6), d7/a5
002698|unlk|a6
00269A|rts|
00269C|link.w|a6, #$ffe0
0026A0|movem.l|d6-d7/a3-a5, (a7)
0026A4|moveq|#$4, d0
0026A6|move.w|d0, -(a7)
0026A8|jsr|$2636.l
0026AE|addq.w|#$2, a7
0026B0|movea.l|$8e1e.l, a0
0026B6|move.l|$c(a0), d0
0026BA|movea.l|d0, a3
0026BC|movea.l|$8e1a.l, a0
0026C2|cmpa.l|$10(a0), a3
0026C6|bne.w|$2756
0026CA|movea.l|$8e1e.l, a0
0026D0|tst.w|$10(a0)
0026D4|beq.b|$26ea
0026D6|move.l|#$842b, -(a7)
0026DC|jsr|$19fc.l
0026E2|addq.w|#$4, a7
0026E4|clr.w|d0
0026E6|bra.w|$291c
0026EA|move.w|$8(a6), -(a7)
0026EE|jsr|$253e.l
0026F4|addq.w|#$2, a7
0026F6|move.l|d0, -$4(a6)
0026FA|beq.b|$26e4
0026FC|move.l|$4(a3), -$8(a6)
002702|movea.l|-$8(a6), a0
002706|move.l|-$4(a6), (a0)
00270A|movea.l|-$4(a6), a0
00270E|move.l|a3, (a0)
002710|move.l|-$4(a6), $4(a3)
002716|movea.l|-$4(a6), a0
00271A|move.l|-$8(a6), $4(a0)
002720|clr.w|d6
002722|cmp.w|$8(a6), d6
002726|bge.b|$273a
002728|movea.w|d6, a0
00272A|adda.l|-$4(a6), a0
00272E|move.w|$a(a6), d0
002732|move.b|d0, $c(a0)
002736|addq.w|#$1, d6
002738|bra.b|$2722
00273A|movea.l|$8e1e.l, a0
002740|move.l|-$4(a6), $c(a0)
002746|movea.l|$8e1e.l, a0
00274C|move.w|$8(a6), $10(a0)
002752|bra.w|$291a
002756|movea.l|$8e1e.l, a0
00275C|move.w|$10(a0), d0
002760|move.w|d0, d7
002762|move.w|$a(a3), d0
002766|add.w|$8(a6), d0
00276A|cmp.w|$8(a3), d0
00276E|ble.w|$280e
002772|move.w|$8(a6), d0
002776|add.w|$a(a3), d0
00277A|move.w|d0, -(a7)
00277C|jsr|$253e.l
002782|addq.w|#$2, a7
002784|move.l|d0, -$4(a6)
002788|beq.w|$26e4
00278C|lea.l|$c(a3), a5
002790|move.l|-$4(a6), d0
002794|move.l|d0, -(a7)
002796|move.w|#$c, d0
00279A|ext.l|d0
00279C|add.l|d0, (a7)
00279E|move.l|(a7)+, d0
0027A0|movea.l|d0, a4
0027A2|move.w|d7, d0
0027A4|ext.l|d0
0027A6|add.l|a3, d0
0027A8|move.l|d0, -(a7)
0027AA|move.w|#$c, d0
0027AE|ext.l|d0
0027B0|add.l|d0, (a7)
0027B2|move.l|(a7)+, d0
0027B4|cmp.l|a5, d0
0027B6|beq.b|$27bc
0027B8|move.b|(a5)+, (a4)+
0027BA|bra.b|$27a2
0027BC|adda.w|$8(a6), a4
0027C0|move.l|a3, d0
0027C2|move.l|d0, -(a7)
0027C4|move.w|$a(a3), d0
0027C8|ext.l|d0
0027CA|add.l|d0, (a7)
0027CC|move.l|(a7)+, d0
0027CE|move.l|d0, -(a7)
0027D0|move.w|#$c, d0
0027D4|ext.l|d0
0027D6|add.l|d0, (a7)
0027D8|move.l|(a7)+, d0
0027DA|cmp.l|a5, d0
0027DC|beq.b|$27e2
0027DE|move.b|(a5)+, (a4)+
0027E0|bra.b|$27c0
0027E2|movea.l|$4(a3), a0
0027E6|move.l|-$4(a6), (a0)
0027EA|movea.l|-$4(a6), a0
0027EE|move.l|(a3), (a0)
0027F0|movea.l|(a3), a0
0027F2|move.l|-$4(a6), $4(a0)
0027F8|movea.l|-$4(a6), a0
0027FC|move.l|$4(a3), $4(a0)
002802|move.l|a3, -(a7)
002804|jsr|$6144.l
00280A|addq.w|#$4, a7
00280C|bra.b|$2864
00280E|move.l|a3, -$4(a6)
002812|movea.l|-$4(a6), a0
002816|move.w|$8(a6), d0
00281A|add.w|d0, $a(a0)
00281E|move.l|a3, d0
002820|move.l|d0, -(a7)
002822|move.w|$a(a3), d0
002826|ext.l|d0
002828|add.l|d0, (a7)
00282A|move.l|(a7)+, d0
00282C|move.l|d0, -(a7)
00282E|move.w|#$c, d0
002832|ext.l|d0
002834|add.l|d0, (a7)
002836|move.l|(a7)+, d0
002838|movea.l|d0, a4
00283A|move.l|a4, d0
00283C|move.l|d0, -(a7)
00283E|move.w|$8(a6), d0
002842|ext.l|d0
002844|sub.l|d0, (a7)
002846|move.l|(a7)+, d0
002848|movea.l|d0, a5
00284A|move.w|d7, d0
00284C|ext.l|d0
00284E|add.l|a3, d0
002850|move.l|d0, -(a7)
002852|move.w|#$c, d0
002856|ext.l|d0
002858|add.l|d0, (a7)
00285A|move.l|(a7)+, d0
00285C|cmp.l|a5, d0
00285E|beq.b|$2864
002860|move.b|-(a5), -(a4)
002862|bra.b|$284a
002864|clr.w|d6
002866|cmp.w|$8(a6), d6
00286A|bge.b|$2882
00286C|move.w|d7, d0
00286E|add.w|d6, d0
002870|movea.w|d0, a0
002872|adda.l|-$4(a6), a0
002876|move.w|$a(a6), d0
00287A|move.b|d0, $c(a0)
00287E|addq.w|#$1, d6
002880|bra.b|$2866
002882|move.l|$8e26.l, -$c(a6)
00288A|tst.l|-$c(a6)
00288E|beq.w|$291a
002892|movea.l|-$c(a6), a0
002896|move.l|$8(a0), d0
00289A|cmp.l|a3, d0
00289C|bne.b|$28a8
00289E|movea.l|-$c(a6), a0
0028A2|move.l|-$4(a6), $8(a0)
0028A8|movea.l|-$c(a6), a0
0028AC|move.l|$c(a0), d0
0028B0|cmp.l|a3, d0
0028B2|bne.b|$28e0
0028B4|movea.l|-$c(a6), a0
0028B8|move.l|-$4(a6), $c(a0)
0028BE|move.l|-$c(a6), d0
0028C2|cmp.l|$8e1e.l, d0
0028C8|beq.b|$28d4
0028CA|movea.l|-$c(a6), a0
0028CE|cmp.w|$10(a0), d7
0028D2|bge.b|$28e0
0028D4|movea.l|-$c(a6), a0
0028D8|move.w|$8(a6), d0
0028DC|add.w|d0, $10(a0)
0028E0|movea.l|-$c(a6), a0
0028E4|move.l|$12(a0), d0
0028E8|cmp.l|a3, d0
0028EA|bne.b|$290c
0028EC|movea.l|-$c(a6), a0
0028F0|move.l|-$4(a6), $12(a0)
0028F6|movea.l|-$c(a6), a0
0028FA|cmp.w|$16(a0), d7
0028FE|bge.b|$290c
002900|movea.l|-$c(a6), a0
002904|move.w|$8(a6), d0
002908|add.w|d0, $16(a0)
00290C|movea.l|-$c(a6), a0
002910|move.l|(a0), d0
002912|move.l|d0, -$c(a6)
002916|bra.w|$288a
00291A|moveq|#$1, d0
00291C|movem.l|-$20(a6), d6-d7/a3-a5
002922|unlk|a6
002924|rts|
002926|link.w|a6, #$ffe8
00292A|movem.l|d7/a3-a5, (a7)
00292E|moveq|#$8, d0
002930|move.w|d0, -(a7)
002932|jsr|$2636.l
002938|addq.w|#$2, a7
00293A|movea.l|$8e1e.l, a0
002940|move.l|$c(a0), d0
002944|movea.l|d0, a3
002946|movea.l|$8e1e.l, a0
00294C|move.w|$10(a0), d0
002950|move.w|d0, d7
002952|move.w|d7, -(a7)
002954|jsr|$253e.l
00295A|addq.w|#$2, a7
00295C|move.l|d0, -$4(a6)
002960|bne.b|$2968
002962|clr.w|d0
002964|bra.w|$2a6a
002968|lea.l|$c(a3), a5
00296C|move.l|-$4(a6), d0
002970|move.l|d0, -(a7)
002972|move.w|#$c, d0
002976|ext.l|d0
002978|add.l|d0, (a7)
00297A|move.l|(a7)+, d0
00297C|movea.l|d0, a4
00297E|move.w|d7, d0
002980|ext.l|d0
002982|add.l|a3, d0
002984|move.l|d0, -(a7)
002986|move.w|#$c, d0
00298A|ext.l|d0
00298C|add.l|d0, (a7)
00298E|move.l|(a7)+, d0
002990|cmp.l|a5, d0
002992|beq.b|$2998
002994|move.b|(a5)+, (a4)+
002996|bra.b|$297e
002998|lea.l|$c(a3), a4
00299C|move.l|a3, d0
00299E|move.l|d0, -(a7)
0029A0|move.w|$a(a3), d0
0029A4|ext.l|d0
0029A6|add.l|d0, (a7)
0029A8|move.l|(a7)+, d0
0029AA|move.l|d0, -(a7)
0029AC|move.w|#$c, d0
0029B0|ext.l|d0
0029B2|add.l|d0, (a7)
0029B4|move.l|(a7)+, d0
0029B6|cmp.l|a5, d0
0029B8|beq.b|$29be
0029BA|move.b|(a5)+, (a4)+
0029BC|bra.b|$299c
0029BE|sub.w|d7, $a(a3)
0029C2|movea.l|-$4(a6), a0
0029C6|move.l|$4(a3), $4(a0)
0029CC|move.l|-$4(a6), $4(a3)
0029D2|movea.l|-$4(a6), a1
0029D6|movea.l|$4(a1), a0
0029DA|move.l|-$4(a6), (a0)
0029DE|movea.l|-$4(a6), a0
0029E2|move.l|a3, (a0)
0029E4|move.l|$8e26.l, -$8(a6)
0029EC|tst.l|-$8(a6)
0029F0|beq.b|$2a68
0029F2|movea.l|-$8(a6), a0
0029F6|move.l|$8(a0), d0
0029FA|cmp.l|a3, d0
0029FC|bne.b|$2a08
0029FE|movea.l|-$8(a6), a0
002A02|move.l|-$4(a6), $8(a0)
002A08|movea.l|-$8(a6), a0
002A0C|move.l|$c(a0), d0
002A10|cmp.l|a3, d0
002A12|bne.b|$2a32
002A14|movea.l|-$8(a6), a0
002A18|cmp.w|$10(a0), d7
002A1C|ble.b|$2a2a
002A1E|movea.l|-$8(a6), a0
002A22|move.l|-$4(a6), $c(a0)
002A28|bra.b|$2a32
002A2A|movea.l|-$8(a6), a0
002A2E|sub.w|d7, $10(a0)
002A32|movea.l|-$8(a6), a0
002A36|move.l|$12(a0), d0
002A3A|cmp.l|a3, d0
002A3C|bne.b|$2a5c
002A3E|movea.l|-$8(a6), a0
002A42|cmp.w|$16(a0), d7
002A46|ble.b|$2a54
002A48|movea.l|-$8(a6), a0
002A4C|move.l|-$4(a6), $12(a0)
002A52|bra.b|$2a5c
002A54|movea.l|-$8(a6), a0
002A58|sub.w|d7, $16(a0)
002A5C|movea.l|-$8(a6), a0
002A60|move.l|(a0), d0
002A62|move.l|d0, -$8(a6)
002A66|bra.b|$29ec
002A68|moveq|#$1, d0
002A6A|movem.l|-$18(a6), d7/a3-a5
002A70|unlk|a6
002A72|rts|
002A74|link.w|a6, #$ffe8
002A78|movem.l|d6-d7/a3-a5, (a7)
002A7C|tst.w|$8(a6)
002A80|beq.w|$2bfc
002A84|movea.l|$8e1e.l, a0
002A8A|move.l|$c(a0), d0
002A8E|movea.l|d0, a3
002A90|movea.l|$8e1e.l, a0
002A96|move.w|$10(a0), d0
002A9A|move.w|d0, d7
002A9C|movea.l|$8e1a.l, a0
002AA2|cmpa.l|$10(a0), a3
002AA6|bne.b|$2aae
002AA8|clr.w|d0
002AAA|bra.w|$2bfe
002AAE|move.w|$a(a3), d0
002AB2|sub.w|d7, d0
002AB4|move.w|d0, d6
002AB6|cmp.w|$8(a6), d6
002ABA|ble.b|$2ac0
002ABC|move.w|$8(a6), d6
002AC0|tst.w|d6
002AC2|bne.b|$2af6
002AC4|moveq|#$8, d0
002AC6|move.w|d0, -(a7)
002AC8|jsr|$2636.l
002ACE|addq.w|#$2, a7
002AD0|jsr|$2c08.l
002AD6|tst.w|d0
002AD8|beq.b|$2aa8
002ADA|tst.w|$a(a6)
002ADE|beq.b|$2af0
002AE0|moveq|#$a, d0
002AE2|move.w|d0, -(a7)
002AE4|jsr|$2f0e.l
002AEA|addq.w|#$2, a7
002AEC|tst.w|d0
002AEE|beq.b|$2aa8
002AF0|subq.w|#$1, $8(a6)
002AF4|bra.b|$2a7c
002AF6|moveq|#$4, d0
002AF8|move.w|d0, -(a7)
002AFA|jsr|$2636.l
002B00|addq.w|#$2, a7
002B02|move.w|d7, d0
002B04|ext.l|d0
002B06|add.l|a3, d0
002B08|move.l|d0, -(a7)
002B0A|move.w|#$c, d0
002B0E|ext.l|d0
002B10|add.l|d0, (a7)
002B12|move.l|(a7)+, d0
002B14|movea.l|d0, a5
002B16|move.w|d6, d0
002B18|ext.l|d0
002B1A|add.l|a5, d0
002B1C|movea.l|d0, a4
002B1E|tst.w|$a(a6)
002B22|beq.b|$2b54
002B24|cmpa.l|a4, a5
002B26|beq.b|$2b40
002B28|move.b|(a5), d0
002B2A|ext.w|d0
002B2C|move.w|d0, -(a7)
002B2E|jsr|$2f0e.l
002B34|addq.w|#$2, a7
002B36|tst.w|d0
002B38|beq.w|$2aa8
002B3C|addq.l|#$1, a5
002B3E|bra.b|$2b24
002B40|move.w|d7, d0
002B42|ext.l|d0
002B44|add.l|a3, d0
002B46|move.l|d0, -(a7)
002B48|move.w|#$c, d0
002B4C|ext.l|d0
002B4E|add.l|d0, (a7)
002B50|move.l|(a7)+, d0
002B52|movea.l|d0, a5
002B54|move.l|a3, d0
002B56|move.l|d0, -(a7)
002B58|move.w|$a(a3), d0
002B5C|ext.l|d0
002B5E|add.l|d0, (a7)
002B60|move.l|(a7)+, d0
002B62|move.l|d0, -(a7)
002B64|move.w|#$c, d0
002B68|ext.l|d0
002B6A|add.l|d0, (a7)
002B6C|move.l|(a7)+, d0
002B6E|cmp.l|a4, d0
002B70|beq.b|$2b76
002B72|move.b|(a4)+, (a5)+
002B74|bra.b|$2b54
002B76|sub.w|d6, $a(a3)
002B7A|move.l|$8e26.l, -$4(a6)
002B82|tst.l|-$4(a6)
002B86|beq.b|$2bf4
002B88|movea.l|-$4(a6), a0
002B8C|move.l|$c(a0), d0
002B90|cmp.l|a3, d0
002B92|bne.b|$2bb8
002B94|movea.l|-$4(a6), a0
002B98|cmp.w|$10(a0), d7
002B9C|bgt.b|$2bb8
002B9E|movea.l|-$4(a6), a0
002BA2|sub.w|d6, $10(a0)
002BA6|movea.l|-$4(a6), a0
002BAA|cmp.w|$10(a0), d7
002BAE|ble.b|$2bb8
002BB0|movea.l|-$4(a6), a0
002BB4|move.w|d7, $10(a0)
002BB8|movea.l|-$4(a6), a0
002BBC|move.l|$12(a0), d0
002BC0|cmp.l|a3, d0
002BC2|bne.b|$2be8
002BC4|movea.l|-$4(a6), a0
002BC8|cmp.w|$16(a0), d7
002BCC|bgt.b|$2be8
002BCE|movea.l|-$4(a6), a0
002BD2|sub.w|d6, $16(a0)
002BD6|movea.l|-$4(a6), a0
002BDA|cmp.w|$16(a0), d7
002BDE|ble.b|$2be8
002BE0|movea.l|-$4(a6), a0
002BE4|move.w|d7, $16(a0)
002BE8|movea.l|-$4(a6), a0
002BEC|move.l|(a0), d0
002BEE|move.l|d0, -$4(a6)
002BF2|bra.b|$2b82
002BF4|sub.w|d6, $8(a6)
002BF8|bra.w|$2a7c
002BFC|moveq|#$1, d0
002BFE|movem.l|-$18(a6), d6-d7/a3-a5
002C04|unlk|a6
002C06|rts|
002C08|link.w|a6, #$ffe8
002C0C|movem.l|a3-a5, (a7)
002C10|movea.l|$8e1e.l, a0
002C16|move.l|$c(a0), d0
002C1A|movea.l|d0, a3
002C1C|move.l|(a3), -$4(a6)
002C20|movea.l|$8e1a.l, a0
002C26|move.l|-$4(a6), d0
002C2A|cmp.l|$10(a0), d0
002C2E|bne.b|$2c44
002C30|tst.w|$a(a3)
002C34|bne.w|$2ed2
002C38|move.l|a3, -(a7)
002C3A|jsr|$259a.l
002C40|bra.w|$2ed0
002C44|movea.l|-$4(a6), a0
002C48|move.w|$8(a3), d0
002C4C|sub.w|$a(a3), d0
002C50|cmp.w|$a(a0), d0
002C54|blt.w|$2d44
002C58|move.l|a3, d0
002C5A|move.l|d0, -(a7)
002C5C|move.w|$a(a3), d0
002C60|ext.l|d0
002C62|add.l|d0, (a7)
002C64|move.l|(a7)+, d0
002C66|move.l|d0, -(a7)
002C68|move.w|#$c, d0
002C6C|ext.l|d0
002C6E|add.l|d0, (a7)
002C70|move.l|(a7)+, d0
002C72|movea.l|d0, a5
002C74|move.l|-$4(a6), d0
002C78|move.l|d0, -(a7)
002C7A|move.w|#$c, d0
002C7E|ext.l|d0
002C80|add.l|d0, (a7)
002C82|move.l|(a7)+, d0
002C84|movea.l|d0, a4
002C86|movea.l|-$4(a6), a0
002C8A|move.l|-$4(a6), d0
002C8E|move.l|d0, -(a7)
002C90|move.w|$a(a0), d0
002C94|ext.l|d0
002C96|add.l|d0, (a7)
002C98|move.l|(a7)+, d0
002C9A|move.l|d0, -(a7)
002C9C|move.w|#$c, d0
002CA0|ext.l|d0
002CA2|add.l|d0, (a7)
002CA4|move.l|(a7)+, d0
002CA6|cmp.l|a4, d0
002CA8|beq.b|$2cae
002CAA|move.b|(a4)+, (a5)+
002CAC|bra.b|$2c86
002CAE|move.l|$8e26.l, -$c(a6)
002CB6|tst.l|-$c(a6)
002CBA|beq.b|$2d22
002CBC|movea.l|-$c(a6), a0
002CC0|move.l|$8(a0), d0
002CC4|cmp.l|-$4(a6), d0
002CC8|bne.b|$2cd2
002CCA|movea.l|-$c(a6), a0
002CCE|move.l|a3, $8(a0)
002CD2|movea.l|-$c(a6), a0
002CD6|move.l|$c(a0), d0
002CDA|cmp.l|-$4(a6), d0
002CDE|bne.b|$2cf4
002CE0|movea.l|-$c(a6), a0
002CE4|move.l|a3, $c(a0)
002CE8|movea.l|-$c(a6), a0
002CEC|move.w|$a(a3), d0
002CF0|add.w|d0, $10(a0)
002CF4|movea.l|-$c(a6), a0
002CF8|move.l|$12(a0), d0
002CFC|cmp.l|-$4(a6), d0
002D00|bne.b|$2d16
002D02|movea.l|-$c(a6), a0
002D06|move.l|a3, $12(a0)
002D0A|movea.l|-$c(a6), a0
002D0E|move.w|$a(a3), d0
002D12|add.w|d0, $16(a0)
002D16|movea.l|-$c(a6), a0
002D1A|move.l|(a0), d0
002D1C|move.l|d0, -$c(a6)
002D20|bra.b|$2cb6
002D22|movea.l|-$4(a6), a0
002D26|move.w|$a(a0), d0
002D2A|add.w|d0, $a(a3)
002D2E|movea.l|-$4(a6), a0
002D32|move.l|(a0), d0
002D34|move.l|d0, (a3)
002D36|movea.l|-$4(a6), a1
002D3A|movea.l|(a1), a0
002D3C|move.l|a3, $4(a0)
002D40|bra.w|$2ec6
002D44|movea.l|-$4(a6), a0
002D48|move.w|$a(a3), d0
002D4C|add.w|$a(a0), d0
002D50|move.w|d0, -(a7)
002D52|jsr|$253e.l
002D58|addq.w|#$2, a7
002D5A|move.l|d0, -$8(a6)
002D5E|bne.b|$2d66
002D60|clr.w|d0
002D62|bra.w|$2ed4
002D66|lea.l|$c(a3), a5
002D6A|move.l|-$8(a6), d0
002D6E|move.l|d0, -(a7)
002D70|move.w|#$c, d0
002D74|ext.l|d0
002D76|add.l|d0, (a7)
002D78|move.l|(a7)+, d0
002D7A|movea.l|d0, a4
002D7C|move.l|a3, d0
002D7E|move.l|d0, -(a7)
002D80|move.w|$a(a3), d0
002D84|ext.l|d0
002D86|add.l|d0, (a7)
002D88|move.l|(a7)+, d0
002D8A|move.l|d0, -(a7)
002D8C|move.w|#$c, d0
002D90|ext.l|d0
002D92|add.l|d0, (a7)
002D94|move.l|(a7)+, d0
002D96|cmp.l|a5, d0
002D98|beq.b|$2d9e
002D9A|move.b|(a5)+, (a4)+
002D9C|bra.b|$2d7c
002D9E|move.l|-$4(a6), d0
002DA2|move.l|d0, -(a7)
002DA4|move.w|#$c, d0
002DA8|ext.l|d0
002DAA|add.l|d0, (a7)
002DAC|move.l|(a7)+, d0
002DAE|movea.l|d0, a5
002DB0|movea.l|-$4(a6), a0
002DB4|move.l|-$4(a6), d0
002DB8|move.l|d0, -(a7)
002DBA|move.w|$a(a0), d0
002DBE|ext.l|d0
002DC0|add.l|d0, (a7)
002DC2|move.l|(a7)+, d0
002DC4|move.l|d0, -(a7)
002DC6|move.w|#$c, d0
002DCA|ext.l|d0
002DCC|add.l|d0, (a7)
002DCE|move.l|(a7)+, d0
002DD0|cmp.l|a5, d0
002DD2|beq.b|$2dd8
002DD4|move.b|(a5)+, (a4)+
002DD6|bra.b|$2db0
002DD8|movea.l|$4(a3), a0
002DDC|move.l|-$8(a6), (a0)
002DE0|movea.l|-$4(a6), a0
002DE4|move.l|(a0), d0
002DE6|movea.l|-$8(a6), a0
002DEA|move.l|d0, (a0)
002DEC|movea.l|-$4(a6), a1
002DF0|movea.l|(a1), a0
002DF2|move.l|-$8(a6), $4(a0)
002DF8|movea.l|-$8(a6), a0
002DFC|move.l|$4(a3), $4(a0)
002E02|move.l|$8e26.l, -$c(a6)
002E0A|tst.l|-$c(a6)
002E0E|beq.w|$2ebc
002E12|movea.l|-$c(a6), a0
002E16|move.l|$8(a0), d0
002E1A|cmp.l|a3, d0
002E1C|beq.b|$2e2c
002E1E|movea.l|-$c(a6), a0
002E22|move.l|$8(a0), d0
002E26|cmp.l|-$4(a6), d0
002E2A|bne.b|$2e36
002E2C|movea.l|-$c(a6), a0
002E30|move.l|-$8(a6), $8(a0)
002E36|movea.l|-$c(a6), a0
002E3A|move.l|$c(a0), d0
002E3E|cmp.l|a3, d0
002E40|bne.b|$2e4e
002E42|movea.l|-$c(a6), a0
002E46|move.l|-$8(a6), $c(a0)
002E4C|bra.b|$2e72
002E4E|movea.l|-$c(a6), a0
002E52|move.l|$c(a0), d0
002E56|cmp.l|-$4(a6), d0
002E5A|bne.b|$2e72
002E5C|movea.l|-$c(a6), a0
002E60|move.l|-$8(a6), $c(a0)
002E66|movea.l|-$c(a6), a0
002E6A|move.w|$a(a3), d0
002E6E|add.w|d0, $10(a0)
002E72|movea.l|-$c(a6), a0
002E76|move.l|$12(a0), d0
002E7A|cmp.l|a3, d0
002E7C|bne.b|$2e8a
002E7E|movea.l|-$c(a6), a0
002E82|move.l|-$8(a6), $12(a0)
002E88|bra.b|$2eae
002E8A|movea.l|-$c(a6), a0
002E8E|move.l|$12(a0), d0
002E92|cmp.l|-$4(a6), d0
002E96|bne.b|$2eae
002E98|movea.l|-$c(a6), a0
002E9C|move.l|-$8(a6), $12(a0)
002EA2|movea.l|-$c(a6), a0
002EA6|move.w|$a(a3), d0
002EAA|add.w|d0, $16(a0)
002EAE|movea.l|-$c(a6), a0
002EB2|move.l|(a0), d0
002EB4|move.l|d0, -$c(a6)
002EB8|bra.w|$2e0a
002EBC|move.l|a3, -(a7)
002EBE|jsr|$6144.l
002EC4|addq.w|#$4, a7
002EC6|move.l|-$4(a6), -(a7)
002ECA|jsr|$6144.l
002ED0|addq.w|#$4, a7
002ED2|moveq|#$1, d0
002ED4|movem.l|-$18(a6), a3-a5
002EDA|unlk|a6
002EDC|rts|
002EDE|link.w|a6, #$0
002EE2|tst.l|$840a.l
002EE8|beq.b|$2f0a
002EEA|move.l|$840a.l, -(a7)
002EF0|jsr|$6144.l
002EF6|addq.w|#$4, a7
002EF8|clr.l|$840a.l
002EFE|clr.w|$840e.l
002F04|clr.w|$8410.l
002F0A|unlk|a6
002F0C|rts|
002F0E|link.w|a6, #$fff8
002F12|movem.l|d7/a5, (a7)
002F16|move.w|$840e.l, d0
002F1C|cmp.w|$8410.l, d0
002F22|bne.b|$2f82
002F24|move.w|$8410.l, d0
002F2A|addi.w|#$100, d0
002F2E|move.w|d0, -(a7)
002F30|jsr|$612c.l
002F36|addq.w|#$2, a7
002F38|movea.l|d0, a5
002F3A|move.l|a5, d0
002F3C|bne.b|$2f42
002F3E|clr.w|d0
002F40|bra.b|$2f9e
002F42|clr.w|d7
002F44|cmp.w|$8410.l, d7
002F4A|bge.b|$2f5e
002F4C|movea.w|d7, a0
002F4E|adda.l|a5, a0
002F50|movea.w|d7, a1
002F52|adda.l|$840a.l, a1
002F58|move.b|(a1), (a0)
002F5A|addq.w|#$1, d7
002F5C|bra.b|$2f44
002F5E|tst.l|$840a.l
002F64|beq.b|$2f74
002F66|move.l|$840a.l, -(a7)
002F6C|jsr|$6144.l
002F72|addq.w|#$4, a7
002F74|move.l|a5, $840a.l
002F7A|addi.w|#$100, $8410.l
002F82|move.w|$840e.l, d0
002F88|addq.w|#$1, $840e.l
002F8E|movea.w|d0, a0
002F90|adda.l|$840a.l, a0
002F96|move.w|$8(a6), d0
002F9A|move.b|d0, (a0)
002F9C|moveq|#$1, d0
002F9E|movem.l|-$8(a6), d7/a5
002FA4|unlk|a6
002FA6|rts|
002FA8|link.w|a6, #$0
002FAC|move.w|$8(a6), d0
002FB0|cmp.w|$840e.l, d0
002FB6|blt.b|$2fbc
002FB8|moveq|#$ff, d0
002FBA|bra.b|$2fce
002FBC|movea.l|$840a.l, a0
002FC2|adda.w|$8(a6), a0
002FC6|move.b|(a0), d0
002FC8|ext.w|d0
002FCA|andi.w|#$ff, d0
002FCE|unlk|a6
002FD0|rts|
002FD2|link.w|a6, #$ffe0
002FD6|movem.l|d4-d7, (a7)
002FDA|move.l|#$87f4, -(a7)
002FE0|pea.l|-$10(a6)
002FE4|jsr|$620a.l
002FEA|addq.w|#$8, a7
002FEC|cmpi.w|#$1, $8(a6)
002FF2|ble.b|$3018
002FF4|movea.l|$a(a6), a0
002FF8|move.l|$4(a0), -(a7)
002FFC|jsr|$3cd0.l
003002|addq.w|#$4, a7
003004|movea.l|$a(a6), a0
003008|move.l|$4(a0), -(a7)
00300C|pea.l|-$10(a6)
003010|jsr|$20f6.l
003016|addq.w|#$8, a7
003018|pea.l|-$10(a6)
00301C|jsr|$31aa.l
003022|addq.w|#$4, a7
003024|jsr|$ee8.l
00302A|cmpi.w|#$1, $8(a6)
003030|ble.b|$3048
003032|jsr|$10f2.l
003038|movea.l|$a(a6), a0
00303C|move.l|$4(a0), -(a7)
003040|jsr|$1f38.l
003046|addq.w|#$4, a7
003048|clr.w|$8e16.l
00304E|jsr|$10f2.l
003054|jsr|$3338.l
00305A|move.w|d0, d7
00305C|tst.w|$8268.l
003062|beq.b|$3076
003064|jsr|$16d8.l
00306A|jsr|$10f2.l
003070|cmpi.w|#$20, d7
003074|beq.b|$304e
003076|clr.w|d6
003078|moveq|#$1, d5
00307A|cmpi.w|#$155, d7
00307E|bne.w|$3122
003082|moveq|#$1, d6
003084|moveq|#$4, d5
003086|clr.w|d4
003088|move.l|#$87f9, -(a7)
00308E|jsr|$19fc.l
003094|addq.w|#$4, a7
003096|jsr|$3338.l
00309C|move.w|d0, d7
00309E|cmpi.w|#$30, d0
0030A2|blt.b|$30aa
0030A4|cmpi.w|#$39, d7
0030A8|ble.b|$30b6
0030AA|cmpi.w|#$155, d7
0030AE|beq.b|$30b6
0030B0|cmpi.w|#$2d, d7
0030B4|bne.b|$3110
0030B6|cmpi.w|#$155, d7
0030BA|bne.b|$30c2
0030BC|move.w|d5, d0
0030BE|lsl.w|#$2, d0
0030C0|bra.b|$30e8
0030C2|cmpi.w|#$2d, d7
0030C6|bne.b|$30d2
0030C8|tst.w|d4
0030CA|bne.b|$3110
0030CC|clr.w|d5
0030CE|moveq|#$ff, d4
0030D0|bra.b|$30ea
0030D2|tst.w|d4
0030D4|bne.b|$30da
0030D6|clr.w|d5
0030D8|moveq|#$1, d4
0030DA|move.w|d5, d1
0030DC|muls.w|#$a, d1
0030E0|move.w|d7, d0
0030E2|add.w|d1, d0
0030E4|subi.w|#$30, d0
0030E8|move.w|d0, d5
0030EA|tst.w|d4
0030EC|blt.b|$30f2
0030EE|move.w|d5, -(a7)
0030F0|bra.b|$3100
0030F2|tst.w|d5
0030F4|beq.b|$30fc
0030F6|move.w|d5, d0
0030F8|neg.w|d0
0030FA|bra.b|$30fe
0030FC|moveq|#$ff, d0
0030FE|move.w|d0, -(a7)
003100|move.l|#$8800, -(a7)
003106|jsr|$19fc.l
00310C|addq.w|#$6, a7
00310E|bra.b|$3096
003110|cmpi.w|#$ffff, d4
003114|bne.b|$3122
003116|tst.w|d5
003118|bne.b|$311c
00311A|addq.w|#$1, d5
00311C|move.w|d5, d0
00311E|neg.w|d0
003120|move.w|d0, d5
003122|cmpi.w|#$158, d7
003126|bne.b|$3134
003128|jsr|$33ae.l
00312E|ori.w|#$400, d0
003132|move.w|d0, d7
003134|tst.l|$8e2e.l
00313A|beq.b|$318e
00313C|cmpi.w|#$429, d7
003140|beq.b|$315e
003142|cmpi.l|#$862c, $8e2e.l
00314C|bls.b|$315e
00314E|clr.w|-(a7)
003150|clr.w|-(a7)
003152|jsr|$35bc.l
003158|addq.w|#$4, a7
00315A|bra.w|$304e
00315E|tst.w|d6
003160|beq.b|$3180
003162|movea.l|$8e2e.l, a0
003168|addq.l|#$2, $8e2e.l
00316E|move.w|#$155, (a0)
003172|movea.l|$8e2e.l, a0
003178|addq.l|#$2, $8e2e.l
00317E|move.w|d5, (a0)
003180|movea.l|$8e2e.l, a0
003186|addq.l|#$2, $8e2e.l
00318C|move.w|d7, (a0)
00318E|move.w|d5, -(a7)
003190|move.w|d6, -(a7)
003192|move.w|d7, -(a7)
003194|jsr|$3260.l
00319A|addq.w|#$6, a7
00319C|bra.w|$304e
0031A0|movem.l|-$20(a6), d4-d7
0031A6|unlk|a6
0031A8|rts|
0031AA|link.w|a6, #$fff8
0031AE|movem.l|a4-a5, (a7)
0031B2|clr.w|-(a7)
0031B4|moveq|#$1, d0
0031B6|move.w|d0, -(a7)
0031B8|move.l|$8(a6), -(a7)
0031BC|jsr|$d8c.l
0031C2|addq.w|#$8, a7
0031C4|movea.l|d0, a5
0031C6|moveq|#$1, d0
0031C8|move.w|d0, -(a7)
0031CA|moveq|#$1, d0
0031CC|move.w|d0, -(a7)
0031CE|move.l|#$8808, -(a7)
0031D4|jsr|$d8c.l
0031DA|addq.w|#$8, a7
0031DC|move.l|d0, $8e2a.l
0031E2|moveq|#$1c, d0
0031E4|move.w|d0, -(a7)
0031E6|jsr|$612c.l
0031EC|addq.w|#$2, a7
0031EE|movea.l|d0, a4
0031F0|move.l|a5, d0
0031F2|beq.b|$3200
0031F4|move.l|a4, d0
0031F6|beq.b|$3200
0031F8|tst.l|$8e2a.l
0031FE|bne.b|$3206
003200|jsr|$5e96.l
003206|move.l|a5, $8e1a.l
00320C|move.l|a4, $8e26.l
003212|move.l|a4, $8e1e.l
003218|clr.l|(a4)
00321A|move.l|a5, $4(a4)
00321E|moveq|#$1, d0
003220|move.b|d0, $14(a5)
003224|move.l|$10(a5), $8(a4)
00322A|move.l|$10(a5), $c(a4)
003230|clr.w|$10(a4)
003234|clr.l|$12(a4)
003238|clr.w|$16(a4)
00323C|clr.b|$18(a4)
003240|move.w|$8ae6.l, d0
003246|subq.w|#$1, d0
003248|move.b|d0, $19(a4)
00324C|clr.b|$1a(a4)
003250|moveq|#$18, d0
003252|move.b|d0, $1b(a4)
003256|movem.l|-$8(a6), a4-a5
00325C|unlk|a6
00325E|rts|
003260|link.w|a6, #$fff8
003264|movem.l|d7/a5, (a7)
003268|movea.l|#$8638, a5
00326E|cmpa.l|#$87f4, a5
003274|bcc.b|$32aa
003276|move.w|(a5), d0
003278|cmp.w|$8(a6), d0
00327C|bne.b|$32a6
00327E|clr.w|$8e14.l
003284|move.w|$c(a6), -(a7)
003288|move.w|$a(a6), -(a7)
00328C|movea.l|$2(a5), a0
003290|jsr|(a0)
003292|addq.w|#$4, a7
003294|move.w|d0, d7
003296|move.w|$8e14.l, $8e16.l
0032A0|move.w|d7, d0
0032A2|bra.w|$332e
0032A6|addq.l|#$6, a5
0032A8|bra.b|$326e
0032AA|cmpi.w|#$20, $8(a6)
0032B0|bne.b|$32d8
0032B2|tst.w|$8e12.l
0032B8|ble.b|$32d8
0032BA|tst.w|$c(a6)
0032BE|blt.b|$32d8
0032C0|clr.w|-(a7)
0032C2|jsr|$35e4.l
0032C8|addq.w|#$2, a7
0032CA|cmp.w|$8e12.l, d0
0032D0|ble.b|$32d8
0032D2|jsr|$5882.l
0032D8|cmpi.w|#$20, $8(a6)
0032DE|blt.b|$32e8
0032E0|cmpi.w|#$7e, $8(a6)
0032E6|ble.b|$32f8
0032E8|cmpi.w|#$a0, $8(a6)
0032EE|blt.b|$3326
0032F0|cmpi.w|#$fe, $8(a6)
0032F6|bgt.b|$3326
0032F8|tst.w|$c(a6)
0032FC|bgt.b|$330e
0032FE|clr.w|$8e16.l
003304|tst.w|$c(a6)
003308|blt.b|$332c
00330A|moveq|#$1, d0
00330C|bra.b|$332e
00330E|clr.w|$8e14.l
003314|move.w|$8(a6), -(a7)
003318|move.w|$c(a6), -(a7)
00331C|jsr|$269c.l
003322|bra.w|$3292
003326|clr.w|$8e16.l
00332C|clr.w|d0
00332E|movem.l|-$8(a6), d7/a5
003334|unlk|a6
003336|rts|
003338|link.w|a6, #$fffc
00333C|movem.l|d7, (a7)
003340|movea.l|$8af2.l, a0
003346|jsr|(a0)
003348|move.w|d0, d7
00334A|cmpi.w|#$1b, d7
00334E|bne.b|$3360
003350|jsr|$33ae.l
003356|move.w|d0, d7
003358|move.w|d7, d0
00335A|ori.w|#$200, d0
00335E|bra.b|$33a4
003360|cmpi.w|#$1e, d7
003364|bne.b|$3376
003366|jsr|$33ae.l
00336C|move.w|d0, d7
00336E|move.w|d7, d0
003370|ori.w|#$100, d0
003374|bra.b|$33a4
003376|cmpi.w|#$1c, d7
00337A|bne.b|$338c
00337C|jsr|$33ae.l
003382|move.w|d0, d7
003384|move.w|d7, d0
003386|ori.w|#$300, d0
00338A|bra.b|$33a4
00338C|tst.w|d7
00338E|blt.b|$33a2
003390|cmpi.w|#$1f, d7
003394|bgt.b|$33a2
003396|move.w|d7, d0
003398|addi.w|#$40, d0
00339C|ori.w|#$100, d0
0033A0|move.w|d0, d7
0033A2|move.w|d7, d0
0033A4|movem.l|-$4(a6), d7
0033AA|unlk|a6
0033AC|rts|
0033AE|link.w|a6, #$fffc
0033B2|movem.l|d7, (a7)
0033B6|movea.l|$8af2.l, a0
0033BC|jsr|(a0)
0033BE|move.w|d0, d7
0033C0|cmpi.w|#$61, d7
0033C4|blt.b|$33d0
0033C6|cmpi.w|#$7a, d7
0033CA|bgt.b|$33d0
0033CC|subi.w|#$20, d7
0033D0|tst.w|d7
0033D2|blt.b|$33e6
0033D4|cmpi.w|#$1f, d7
0033D8|bgt.b|$33e6
0033DA|move.w|d7, d0
0033DC|addi.w|#$40, d0
0033E0|ori.w|#$100, d0
0033E4|move.w|d0, d7
0033E6|move.w|d7, d0
0033E8|movem.l|-$4(a6), d7
0033EE|unlk|a6
0033F0|rts|
0033F2|link.w|a6, #$0
0033F6|movea.l|$8e1a.l, a0
0033FC|move.b|$15(a0), d0
003400|ext.w|d0
003402|andi.w|#$2, d0
003406|beq.b|$342a
003408|movea.l|$8e1a.l, a0
00340E|move.b|$15(a0), d0
003412|ext.w|d0
003414|andi.w|#$1, d0
003418|bne.b|$342a
00341A|move.w|$a(a6), -(a7)
00341E|move.w|$8(a6), -(a7)
003422|jsr|$21f6.l
003428|addq.w|#$4, a7
00342A|move.w|$a(a6), -(a7)
00342E|move.w|$8(a6), -(a7)
003432|jsr|$343e.l
003438|addq.w|#$4, a7
00343A|unlk|a6
00343C|rts|
00343E|link.w|a6, #$fffc
003442|movem.l|d7, (a7)
003446|tst.w|$8(a6)
00344A|bne.b|$346c
00344C|jsr|$d4e.l
003452|tst.w|d0
003454|beq.b|$346c
003456|move.l|#$880f, -(a7)
00345C|jsr|$1706.l
003462|addq.w|#$4, a7
003464|move.w|d0, d7
003466|cmpi.w|#$1, d0
00346A|bne.b|$347c
00346C|jsr|$fb8.l
003472|clr.w|-(a7)
003474|jsr|$6af4.l
00347A|addq.w|#$2, a7
00347C|move.w|d7, d0
00347E|movem.l|-$4(a6), d7
003484|unlk|a6
003486|rts|
003488|link.w|a6, #$0
00348C|tst.l|$8e2e.l
003492|bne.b|$349c
003494|tst.l|$8e32.l
00349A|beq.b|$34ae
00349C|move.l|#$8814, -(a7)
0034A2|jsr|$19fc.l
0034A8|addq.w|#$4, a7
0034AA|clr.w|d0
0034AC|bra.b|$34c8
0034AE|move.l|#$881c, -(a7)
0034B4|jsr|$19fc.l
0034BA|addq.w|#$4, a7
0034BC|move.l|#$8438, $8e2e.l
0034C6|moveq|#$1, d0
0034C8|unlk|a6
0034CA|rts|
0034CC|link.w|a6, #$0
0034D0|tst.l|$8e2e.l
0034D6|bne.b|$34ea
0034D8|move.l|#$882a, -(a7)
0034DE|jsr|$19fc.l
0034E4|addq.w|#$4, a7
0034E6|clr.w|d0
0034E8|bra.b|$3500
0034EA|move.l|#$8832, -(a7)
0034F0|jsr|$19fc.l
0034F6|addq.w|#$4, a7
0034F8|clr.l|$8e2e.l
0034FE|moveq|#$1, d0
003500|unlk|a6
003502|rts|
003504|link.w|a6, #$fff0
003508|movem.l|d4-d7, (a7)
00350C|tst.l|$8e2e.l
003512|bne.b|$351c
003514|tst.l|$8e32.l
00351A|beq.b|$3530
00351C|move.l|#$883e, -(a7)
003522|jsr|$19fc.l
003528|addq.w|#$4, a7
00352A|clr.w|d0
00352C|bra.w|$35b2
003530|tst.w|$a(a6)
003534|bgt.b|$353a
003536|moveq|#$1, d0
003538|bra.b|$35b2
00353A|move.l|#$8438, $8e32.l
003544|clr.w|d6
003546|moveq|#$1, d5
003548|movea.l|$8e32.l, a0
00354E|addq.l|#$2, $8e32.l
003554|move.w|(a0), d0
003556|move.w|d0, d7
003558|cmpi.w|#$155, d0
00355C|bne.b|$3580
00355E|moveq|#$1, d6
003560|movea.l|$8e32.l, a0
003566|addq.l|#$2, $8e32.l
00356C|move.w|(a0), d0
00356E|move.w|d0, d5
003570|movea.l|$8e32.l, a0
003576|addq.l|#$2, $8e32.l
00357C|move.w|(a0), d0
00357E|move.w|d0, d7
003580|moveq|#$1, d4
003582|cmpi.w|#$429, d7
003586|beq.b|$359e
003588|move.w|d5, -(a7)
00358A|move.w|d6, -(a7)
00358C|move.w|d7, -(a7)
00358E|jsr|$3260.l
003594|addq.w|#$6, a7
003596|move.w|d0, d4
003598|cmpi.w|#$1, d0
00359C|beq.b|$3544
00359E|clr.l|$8e32.l
0035A4|cmpi.w|#$1, d4
0035A8|bne.b|$35b0
0035AA|subq.w|#$1, $a(a6)
0035AE|bne.b|$353a
0035B0|move.w|d4, d0
0035B2|movem.l|-$10(a6), d4-d7
0035B8|unlk|a6
0035BA|rts|
0035BC|link.w|a6, #$0
0035C0|movea.l|$8b0a.l, a0
0035C6|jsr|(a0)
0035C8|tst.l|$8e2e.l
0035CE|beq.b|$35de
0035D0|move.w|#$429, $8438.l
0035D8|clr.l|$8e2e.l
0035DE|moveq|#$2, d0
0035E0|unlk|a6
0035E2|rts|
0035E4|link.w|a6, #$fff0
0035E8|movem.l|d5-d7/a5, (a7)
0035EC|clr.w|d5
0035EE|movea.l|$8e1e.l, a5
0035F4|clr.w|d6
0035F6|cmp.w|$10(a5), d6
0035FA|bge.b|$3640
0035FC|movea.w|d6, a0
0035FE|adda.l|$c(a5), a0
003602|move.b|$c(a0), d0
003606|ext.w|d0
003608|andi.w|#$ff, d0
00360C|move.w|d0, d7
00360E|cmpi.w|#$20, d7
003612|beq.b|$3620
003614|cmpi.w|#$9, d7
003618|beq.b|$3620
00361A|tst.w|$8(a6)
00361E|bne.b|$3640
003620|cmpi.w|#$9, d7
003624|bne.b|$362c
003626|ori.w|#$7, d5
00362A|bra.b|$363a
00362C|cmpi.w|#$20, d7
003630|blt.b|$3638
003632|cmpi.w|#$7f, d7
003636|bne.b|$363a
003638|addq.w|#$1, d5
00363A|addq.w|#$1, d5
00363C|addq.w|#$1, d6
00363E|bra.b|$35f6
003640|move.w|d5, d0
003642|movem.l|-$10(a6), d5-d7/a5
003648|unlk|a6
00364A|rts|
00364C|link.w|a6, #$fffc
003650|movem.l|d7, (a7)
003654|move.w|$a(a6), d7
003658|cmpi.w|#$2, d7
00365C|bge.b|$366a
00365E|clr.w|-(a7)
003660|jsr|$35e4.l
003666|addq.w|#$2, a7
003668|bra.b|$366e
00366A|move.w|d7, d0
00366C|subq.w|#$1, d0
00366E|move.w|d0, $8e12.l
003674|move.w|$8e12.l, d0
00367A|addq.w|#$1, d0
00367C|move.w|d0, -(a7)
00367E|move.l|#$8846, -(a7)
003684|jsr|$19fc.l
00368A|addq.w|#$6, a7
00368C|moveq|#$1, d0
00368E|movem.l|-$4(a6), d7
003694|unlk|a6
003696|rts|
003698|link.w|a6, #$ffe2
00369C|movem.l|d3-d7/a5, (a7)
0036A0|clr.l|d7
0036A2|clr.w|d5
0036A4|moveq|#$1, d4
0036A6|clr.w|-$2(a6)
0036AA|movea.l|$8e1a.l, a1
0036B0|movea.l|$10(a1), a0
0036B4|move.l|(a0), d0
0036B6|movea.l|d0, a5
0036B8|movea.l|$8e1e.l, a0
0036BE|cmpa.l|$c(a0), a5
0036C2|bne.b|$36f0
0036C4|movea.l|$8e1e.l, a0
0036CA|cmp.w|$10(a0), d5
0036CE|bne.b|$36f0
0036D0|move.w|d4, -$2(a6)
0036D4|move.l|d7, d6
0036D6|cmp.w|$a(a5), d5
0036DA|bne.b|$36e0
0036DC|moveq|#$a, d3
0036DE|bra.b|$36f0
0036E0|movea.w|d5, a0
0036E2|adda.l|a5, a0
0036E4|move.b|$c(a0), d0
0036E8|ext.w|d0
0036EA|andi.w|#$ff, d0
0036EE|move.w|d0, d3
0036F0|cmp.w|$a(a5), d5
0036F4|bne.b|$370a
0036F6|movea.l|$8e1a.l, a0
0036FC|cmpa.l|$10(a0), a5
003700|beq.b|$3710
003702|movea.l|(a5), a5
003704|addq.w|#$1, d4
003706|clr.w|d5
003708|bra.b|$370c
00370A|addq.w|#$1, d5
00370C|addq.l|#$1, d7
00370E|bra.b|$36b8
003710|clr.w|-(a7)
003712|jsr|$35e4.l
003718|addq.w|#$2, a7
00371A|addq.w|#$1, d0
00371C|move.w|d0, -$6(a6)
003720|clr.w|-$4(a6)
003724|tst.l|d7
003726|beq.b|$3746
003728|move.l|d7, -(a7)
00372A|moveq|#$64, d0
00372C|move.l|d0, -(a7)
00372E|move.l|d6, -(a7)
003730|jsr|$7670.l
003736|addq.w|#$8, a7
003738|move.l|d0, -(a7)
00373A|jsr|$762a.l
003740|addq.w|#$8, a7
003742|move.w|d0, -$4(a6)
003746|move.w|d4, -(a7)
003748|move.w|-$2(a6), -(a7)
00374C|move.l|d7, -(a7)
00374E|move.w|-$4(a6), -(a7)
003752|move.l|d6, -(a7)
003754|move.w|d3, -(a7)
003756|move.w|$8e0e.l, d0
00375C|addq.w|#$1, d0
00375E|move.w|d0, -(a7)
003760|move.w|-$6(a6), -(a7)
003764|move.l|#$885a, -(a7)
00376A|jsr|$19fc.l
003770|lea.l|$18(a7), a7
003774|moveq|#$1, d0
003776|movem.l|-$1e(a6), d3-d7/a5
00377C|unlk|a6
00377E|rts|
003780|link.w|a6, #$ffec
003784|movem.l|d5-d7/a4-a5, (a7)
003788|movea.l|$8e1e.l, a5
00378E|movea.l|$c(a5), a4
003792|move.w|$10(a5), d7
003796|cmp.w|$a(a4), d7
00379A|bne.b|$37a4
00379C|subq.w|#$1, d7
00379E|bge.b|$37a4
0037A0|clr.w|d0
0037A2|bra.b|$37ea
0037A4|movea.w|d7, a0
0037A6|adda.l|a4, a0
0037A8|move.b|$c(a0), d0
0037AC|ext.w|d0
0037AE|andi.w|#$ff, d0
0037B2|move.w|d0, d5
0037B4|subq.w|#$1, d7
0037B6|blt.b|$37a0
0037B8|movea.w|d7, a0
0037BA|adda.l|a4, a0
0037BC|move.b|$c(a0), d0
0037C0|ext.w|d0
0037C2|andi.w|#$ff, d0
0037C6|move.w|d0, d6
0037C8|movea.w|d7, a0
0037CA|adda.l|a4, a0
0037CC|move.b|d5, $c(a0)
0037D0|move.w|d7, d0
0037D2|addq.w|#$1, d0
0037D4|movea.w|d0, a0
0037D6|adda.l|a4, a0
0037D8|move.b|d6, $c(a0)
0037DC|moveq|#$4, d0
0037DE|move.w|d0, -(a7)
0037E0|jsr|$2636.l
0037E6|addq.w|#$2, a7
0037E8|moveq|#$1, d0
0037EA|movem.l|-$14(a6), d5-d7/a4-a5
0037F0|unlk|a6
0037F2|rts|
0037F4|link.w|a6, #$fff4
0037F8|movem.l|d5-d7, (a7)
0037FC|move.w|$a(a6), d7
003800|movea.l|$8af2.l, a0
003806|jsr|(a0)
003808|move.w|d0, d5
00380A|tst.w|d7
00380C|bge.b|$3812
00380E|clr.w|d0
003810|bra.b|$3842
003812|tst.w|d7
003814|bne.b|$381a
003816|moveq|#$1, d0
003818|bra.b|$3842
00381A|cmpi.w|#$a, d5
00381E|bne.b|$3836
003820|jsr|$2926.l
003826|move.w|d0, d6
003828|cmpi.w|#$1, d6
00382C|bne.b|$3832
00382E|subq.w|#$1, d7
003830|bne.b|$3820
003832|move.w|d6, d0
003834|bra.b|$3842
003836|move.w|d5, -(a7)
003838|move.w|d7, -(a7)
00383A|jsr|$269c.l
003840|addq.w|#$4, a7
003842|movem.l|-$c(a6), d5-d7
003848|unlk|a6
00384A|rts|
00384C|link.w|a6, #$fffc
003850|movem.l|d7, (a7)
003854|move.w|$a(a6), d7
003858|tst.w|d7
00385A|bge.b|$3860
00385C|clr.w|d0
00385E|bra.b|$38b0
003860|tst.w|d7
003862|beq.b|$386a
003864|cmpi.w|#$1, d7
003868|ble.b|$3874
00386A|move.w|d7, $8e86.l
003870|moveq|#$1, d0
003872|bra.b|$38b0
003874|tst.w|$8e86.l
00387A|bne.b|$3884
00387C|moveq|#$9, d0
00387E|move.w|d0, -(a7)
003880|moveq|#$1, d0
003882|bra.b|$38a6
003884|moveq|#$20, d0
003886|move.w|d0, -(a7)
003888|clr.w|-(a7)
00388A|jsr|$35e4.l
003890|addq.w|#$2, a7
003892|move.w|d0, d1
003894|ext.l|d1
003896|divs.w|$8e86.l, d1
00389C|swap|d1
00389E|move.w|$8e86.l, d0
0038A4|sub.w|d1, d0
0038A6|move.w|d0, -(a7)
0038A8|jsr|$269c.l
0038AE|addq.w|#$4, a7
0038B0|movem.l|-$4(a6), d7
0038B6|unlk|a6
0038B8|rts|
0038BA|link.w|a6, #$fff4
0038BE|movem.l|d5-d7, (a7)
0038C2|move.w|$a(a6), d7
0038C6|tst.w|d7
0038C8|bge.b|$38ce
0038CA|clr.w|d0
0038CC|bra.b|$3902
0038CE|tst.w|d7
0038D0|bne.b|$38d6
0038D2|moveq|#$1, d0
0038D4|bra.b|$3902
0038D6|move.w|d7, d6
0038D8|jsr|$2926.l
0038DE|move.w|d0, d5
0038E0|cmpi.w|#$1, d5
0038E4|bne.b|$38ea
0038E6|subq.w|#$1, d6
0038E8|bne.b|$38d8
0038EA|cmpi.w|#$1, d5
0038EE|bne.b|$3900
0038F0|move.w|d7, -(a7)
0038F2|move.w|$8(a6), -(a7)
0038F6|jsr|$132.l
0038FC|addq.w|#$4, a7
0038FE|move.w|d0, d5
003900|move.w|d5, d0
003902|movem.l|-$c(a6), d5-d7
003908|unlk|a6
00390A|rts|
00390C|link.w|a6, #$fff4
003910|movem.l|d6-d7/a5, (a7)
003914|move.w|$a(a6), d7
003918|tst.w|d7
00391A|bge.b|$3920
00391C|clr.w|d0
00391E|bra.b|$397c
003920|move.w|d7, d0
003922|subq.w|#$1, d7
003924|tst.w|d0
003926|beq.b|$397a
003928|movea.l|$8e1e.l, a0
00392E|move.l|$c(a0), d0
003932|movea.l|d0, a5
003934|movea.l|$8e1e.l, a0
00393A|move.w|$a(a5), d0
00393E|cmp.w|$10(a0), d0
003942|bne.b|$3972
003944|movea.l|$8e1a.l, a0
00394A|cmpa.l|$10(a0), a5
00394E|beq.b|$3972
003950|movea.l|(a5), a0
003952|tst.w|$a(a0)
003956|bne.b|$3972
003958|moveq|#$1, d0
00395A|move.w|d0, -(a7)
00395C|clr.w|-(a7)
00395E|jsr|$1ea.l
003964|addq.w|#$4, a7
003966|move.w|d0, d6
003968|cmpi.w|#$1, d0
00396C|beq.b|$3920
00396E|move.w|d6, d0
003970|bra.b|$397c
003972|jsr|$2926.l
003978|bra.b|$3966
00397A|moveq|#$1, d0
00397C|movem.l|-$c(a6), d6-d7/a5
003982|unlk|a6
003984|rts|
003986|link.w|a6, #$fff0
00398A|movem.l|d7/a3-a5, (a7)
00398E|movea.l|$8e1e.l, a3
003994|movea.l|$c(a3), a5
003998|tst.w|$a(a5)
00399C|bne.b|$39b4
00399E|movea.l|$8e1a.l, a0
0039A4|movea.l|$4(a5), a4
0039A8|move.l|a4, d0
0039AA|cmp.l|$10(a0), d0
0039AE|beq.b|$39b4
0039B0|movea.l|a4, a5
0039B2|bra.b|$3998
0039B4|movea.l|a5, a4
0039B6|clr.w|d7
0039B8|movea.l|$8e1a.l, a0
0039BE|movea.l|(a4), a4
0039C0|move.l|a4, d0
0039C2|cmp.l|$10(a0), d0
0039C6|beq.b|$39d2
0039C8|tst.w|$a(a4)
0039CC|bne.b|$39d2
0039CE|addq.w|#$1, d7
0039D0|bra.b|$39b8
0039D2|tst.w|d7
0039D4|bne.b|$39da
0039D6|moveq|#$1, d0
0039D8|bra.b|$39ec
0039DA|move.l|(a5), $c(a3)
0039DE|clr.w|$10(a3)
0039E2|move.w|d7, -(a7)
0039E4|jsr|$2a74.l
0039EA|addq.w|#$2, a7
0039EC|movem.l|-$10(a6), d7/a3-a5
0039F2|unlk|a6
0039F4|rts|
0039F6|link.w|a6, #$fff4
0039FA|movem.l|d5-d7, (a7)
0039FE|tst.w|$a(a6)
003A02|bge.b|$3a0a
003A04|clr.w|d0
003A06|bra.w|$3ab4
003A0A|move.w|$a(a6), d0
003A0E|subq.w|#$1, $a(a6)
003A12|tst.w|d0
003A14|beq.w|$3ab2
003A18|clr.w|d7
003A1A|clr.w|d5
003A1C|movea.l|$8e1e.l, a1
003A22|movea.l|$c(a1), a0
003A26|cmp.w|$a(a0), d5
003A2A|bge.b|$3a60
003A2C|movea.l|$8e1e.l, a1
003A32|movea.w|d5, a0
003A34|adda.l|$c(a1), a0
003A38|move.b|$c(a0), d0
003A3C|ext.w|d0
003A3E|andi.w|#$ff, d0
003A42|move.w|d0, d6
003A44|cmpi.w|#$20, d6
003A48|beq.b|$3a50
003A4A|cmpi.w|#$9, d6
003A4E|bne.b|$3a60
003A50|cmpi.w|#$9, d6
003A54|bne.b|$3a5a
003A56|ori.w|#$7, d7
003A5A|addq.w|#$1, d7
003A5C|addq.w|#$1, d5
003A5E|bra.b|$3a1c
003A60|jsr|$2926.l
003A66|tst.w|d0
003A68|beq.b|$3a04
003A6A|move.w|d7, d0
003A6C|ext.l|d0
003A6E|divs.w|#$8, d0
003A72|move.w|d0, d5
003A74|beq.b|$3a8a
003A76|moveq|#$9, d0
003A78|move.w|d0, -(a7)
003A7A|move.w|d5, -(a7)
003A7C|jsr|$269c.l
003A82|addq.w|#$4, a7
003A84|tst.w|d0
003A86|beq.w|$3a04
003A8A|move.w|d7, d0
003A8C|ext.l|d0
003A8E|divs.w|#$8, d0
003A92|swap|d0
003A94|move.w|d0, d5
003A96|beq.w|$3a0a
003A9A|moveq|#$20, d0
003A9C|move.w|d0, -(a7)
003A9E|move.w|d5, -(a7)
003AA0|jsr|$269c.l
003AA6|addq.w|#$4, a7
003AA8|tst.w|d0
003AAA|bne.w|$3a0a
003AAE|bra.w|$3a04
003AB2|moveq|#$1, d0
003AB4|movem.l|-$c(a6), d5-d7
003ABA|unlk|a6
003ABC|rts|
003ABE|link.w|a6, #$0
003AC2|tst.w|$a(a6)
003AC6|bge.b|$3adc
003AC8|move.w|$a(a6), d0
003ACC|neg.w|d0
003ACE|move.w|d0, -(a7)
003AD0|move.w|$8(a6), -(a7)
003AD4|jsr|$3b10.l
003ADA|bra.b|$3b0a
003ADC|tst.w|$8(a6)
003AE0|beq.b|$3afc
003AE2|move.w|$8e16.l, d0
003AE8|andi.w|#$2, d0
003AEC|bne.b|$3af4
003AEE|jsr|$2ede.l
003AF4|ori.w|#$2, $8e14.l
003AFC|move.w|$8(a6), -(a7)
003B00|move.w|$a(a6), -(a7)
003B04|jsr|$2a74.l
003B0A|addq.w|#$4, a7
003B0C|unlk|a6
003B0E|rts|
003B10|link.w|a6, #$fffc
003B14|movem.l|d7, (a7)
003B18|tst.w|$a(a6)
003B1C|bge.b|$3b34
003B1E|move.w|$a(a6), d0
003B22|neg.w|d0
003B24|move.w|d0, -(a7)
003B26|move.w|$8(a6), -(a7)
003B2A|jsr|$3abe.l
003B30|addq.w|#$4, a7
003B32|bra.b|$3b80
003B34|tst.w|$8(a6)
003B38|beq.b|$3b54
003B3A|move.w|$8e16.l, d0
003B40|andi.w|#$2, d0
003B44|bne.b|$3b4c
003B46|jsr|$2ede.l
003B4C|ori.w|#$2, $8e14.l
003B54|move.w|$a(a6), -(a7)
003B58|move.w|$8(a6), -(a7)
003B5C|jsr|$132.l
003B62|addq.w|#$4, a7
003B64|move.w|d0, d7
003B66|cmpi.w|#$1, d0
003B6A|bne.b|$3b7e
003B6C|move.w|$8(a6), -(a7)
003B70|move.w|$a(a6), -(a7)
003B74|jsr|$2a74.l
003B7A|addq.w|#$4, a7
003B7C|move.w|d0, d7
003B7E|move.w|d7, d0
003B80|movem.l|-$4(a6), d7
003B86|unlk|a6
003B88|rts|
003B8A|link.w|a6, #$fff8
003B8E|movem.l|d7/a5, (a7)
003B92|move.w|$8e16.l, d0
003B98|andi.w|#$2, d0
003B9C|bne.b|$3ba4
003B9E|jsr|$2ede.l
003BA4|ori.w|#$2, $8e14.l
003BAC|tst.w|$8(a6)
003BB0|bne.b|$3be2
003BB2|movea.l|$8e1e.l, a2
003BB8|movea.l|$8e1e.l, a1
003BBE|movea.l|$c(a1), a0
003BC2|move.w|$a(a0), d0
003BC6|sub.w|$10(a2), d0
003BCA|move.w|d0, d7
003BCC|tst.w|d7
003BCE|bne.b|$3bd2
003BD0|moveq|#$1, d7
003BD2|moveq|#$1, d0
003BD4|move.w|d0, -(a7)
003BD6|move.w|d7, -(a7)
003BD8|jsr|$2a74.l
003BDE|addq.w|#$4, a7
003BE0|bra.b|$3c5e
003BE2|tst.w|$a(a6)
003BE6|bne.b|$3c00
003BE8|movea.l|$8e1e.l, a0
003BEE|move.w|$10(a0), d0
003BF2|move.w|d0, d7
003BF4|movea.l|$8e1e.l, a0
003BFA|clr.w|$10(a0)
003BFE|bra.b|$3bd2
003C00|tst.w|$a(a6)
003C04|ble.b|$3c4e
003C06|movea.l|$8e1e.l, a2
003C0C|movea.l|$8e1e.l, a1
003C12|movea.l|$c(a1), a0
003C16|move.w|$a(a0), d0
003C1A|sub.w|$10(a2), d0
003C1E|addq.w|#$1, d0
003C20|move.w|d0, d7
003C22|movea.l|$8e1e.l, a1
003C28|movea.l|$c(a1), a0
003C2C|move.l|(a0), d0
003C2E|movea.l|d0, a5
003C30|subq.w|#$1, $a(a6)
003C34|beq.b|$3bd2
003C36|movea.l|$8e1a.l, a0
003C3C|cmpa.l|$10(a0), a5
003C40|beq.b|$3c5c
003C42|move.w|$a(a5), d0
003C46|addq.w|#$1, d0
003C48|add.w|d0, d7
003C4A|movea.l|(a5), a5
003C4C|bra.b|$3c30
003C4E|move.l|#$888c, -(a7)
003C54|jsr|$19fc.l
003C5A|addq.w|#$4, a7
003C5C|clr.w|d0
003C5E|movem.l|-$8(a6), d7/a5
003C64|unlk|a6
003C66|rts|
003C68|link.w|a6, #$fff8
003C6C|movem.l|d6-d7, (a7)
003C70|tst.w|$a(a6)
003C74|blt.b|$3cc4
003C76|move.w|$a(a6), d0
003C7A|subq.w|#$1, $a(a6)
003C7E|tst.w|d0
003C80|beq.b|$3cae
003C82|clr.w|d6
003C84|move.w|d6, -(a7)
003C86|jsr|$2fa8.l
003C8C|addq.w|#$2, a7
003C8E|move.w|d0, d7
003C90|blt.b|$3c76
003C92|cmpi.w|#$a, d7
003C96|bne.b|$3cb2
003C98|moveq|#$1, d0
003C9A|move.w|d0, -(a7)
003C9C|clr.w|-(a7)
003C9E|jsr|$390c.l
003CA4|addq.w|#$4, a7
003CA6|tst.w|d0
003CA8|beq.b|$3cc4
003CAA|addq.w|#$1, d6
003CAC|bra.b|$3c84
003CAE|moveq|#$1, d0
003CB0|bra.b|$3cc6
003CB2|move.w|d7, -(a7)
003CB4|moveq|#$1, d0
003CB6|move.w|d0, -(a7)
003CB8|jsr|$269c.l
003CBE|addq.w|#$4, a7
003CC0|tst.w|d0
003CC2|bne.b|$3caa
003CC4|clr.w|d0
003CC6|movem.l|-$8(a6), d6-d7
003CCC|unlk|a6
003CCE|rts|
003CD0|link.w|a6, #$fff8
003CD4|movem.l|d7/a5, (a7)
003CD8|movea.l|$8(a6), a5
003CDC|clr.w|d0
003CDE|move.b|(a5), d0
003CE0|move.w|d0, d7
003CE2|beq.b|$3cfe
003CE4|cmpi.w|#$41, d7
003CE8|bcs.b|$3cfa
003CEA|cmpi.w|#$5a, d7
003CEE|bhi.b|$3cfa
003CF0|move.w|d7, d0
003CF2|ori.w|#$20, d0
003CF6|move.b|d0, (a5)+
003CF8|bra.b|$3cdc
003CFA|addq.l|#$1, a5
003CFC|bra.b|$3cdc
003CFE|movem.l|-$8(a6), d7/a5
003D04|unlk|a6
003D06|rts|
003D08|link.w|a6, #$fff4
003D0C|movem.l|d7, (a7)
003D10|pea.l|-$8(a6)
003D14|jsr|$3f1e.l
003D1A|addq.w|#$4, a7
003D1C|move.w|d0, d7
003D1E|cmpi.w|#$1, d0
003D22|beq.b|$3d28
003D24|move.w|d7, d0
003D26|bra.b|$3d6a
003D28|move.w|$8e16.l, d0
003D2E|andi.w|#$2, d0
003D32|bne.b|$3d3a
003D34|jsr|$2ede.l
003D3A|ori.w|#$2, $8e14.l
003D42|movea.l|$8e1e.l, a0
003D48|move.l|-$8(a6), $c(a0)
003D4E|movea.l|$8e1e.l, a0
003D54|move.w|-$4(a6), $10(a0)
003D5A|moveq|#$1, d0
003D5C|move.w|d0, -(a7)
003D5E|move.w|-$2(a6), -(a7)
003D62|jsr|$2a74.l
003D68|addq.w|#$4, a7
003D6A|movem.l|-$c(a6), d7
003D70|unlk|a6
003D72|rts|
003D74|link.w|a6, #$ffec
003D78|movem.l|d6-d7/a5, (a7)
003D7C|pea.l|-$8(a6)
003D80|jsr|$3f1e.l
003D86|addq.w|#$4, a7
003D88|move.w|d0, d6
003D8A|cmpi.w|#$1, d0
003D8E|beq.b|$3d94
003D90|move.w|d6, d0
003D92|bra.b|$3e08
003D94|move.w|$8e16.l, d0
003D9A|andi.w|#$2, d0
003D9E|bne.b|$3da6
003DA0|jsr|$2ede.l
003DA6|ori.w|#$2, $8e14.l
003DAE|movea.l|-$8(a6), a5
003DB2|move.w|-$4(a6), d7
003DB6|move.w|-$2(a6), d0
003DBA|subq.w|#$1, -$2(a6)
003DBE|tst.w|d0
003DC0|beq.b|$3e06
003DC2|cmp.w|$a(a5), d7
003DC6|bne.b|$3de2
003DC8|moveq|#$a, d0
003DCA|move.w|d0, -(a7)
003DCC|jsr|$2f0e.l
003DD2|addq.w|#$2, a7
003DD4|move.w|d0, d6
003DD6|cmpi.w|#$1, d0
003DDA|bne.b|$3d90
003DDC|movea.l|(a5), a5
003DDE|clr.w|d7
003DE0|bra.b|$3db6
003DE2|movea.w|d7, a0
003DE4|adda.l|a5, a0
003DE6|move.b|$c(a0), d0
003DEA|ext.w|d0
003DEC|andi.w|#$ff, d0
003DF0|move.w|d0, -(a7)
003DF2|jsr|$2f0e.l
003DF8|addq.w|#$2, a7
003DFA|move.w|d0, d6
003DFC|cmpi.w|#$1, d0
003E00|bne.b|$3d90
003E02|addq.w|#$1, d7
003E04|bra.b|$3db6
003E06|moveq|#$1, d0
003E08|movem.l|-$14(a6), d6-d7/a5
003E0E|unlk|a6
003E10|rts|
003E12|link.w|a6, #$ffe8
003E16|movem.l|d5-d7/a5, (a7)
003E1A|pea.l|-$8(a6)
003E1E|jsr|$3f1e.l
003E24|addq.w|#$4, a7
003E26|move.w|d0, d5
003E28|cmpi.w|#$1, d0
003E2C|beq.b|$3e32
003E2E|move.w|d5, d0
003E30|bra.b|$3e8e
003E32|moveq|#$8, d0
003E34|move.w|d0, -(a7)
003E36|jsr|$2636.l
003E3C|addq.w|#$2, a7
003E3E|movea.l|-$8(a6), a5
003E42|move.w|-$4(a6), d7
003E46|move.w|-$2(a6), d0
003E4A|subq.w|#$1, -$2(a6)
003E4E|tst.w|d0
003E50|beq.b|$3e8c
003E52|cmp.w|$a(a5), d7
003E56|bne.b|$3e5e
003E58|movea.l|(a5), a5
003E5A|clr.w|d7
003E5C|bra.b|$3e46
003E5E|movea.w|d7, a0
003E60|adda.l|a5, a0
003E62|move.b|$c(a0), d0
003E66|ext.w|d0
003E68|andi.w|#$ff, d0
003E6C|move.w|d0, d6
003E6E|cmpi.w|#$41, d6
003E72|blt.b|$3e88
003E74|cmpi.w|#$5a, d6
003E78|bgt.b|$3e88
003E7A|movea.w|d7, a0
003E7C|adda.l|a5, a0
003E7E|move.w|d6, d0
003E80|addi.w|#$20, d0
003E84|move.b|d0, $c(a0)
003E88|addq.w|#$1, d7
003E8A|bra.b|$3e46
003E8C|moveq|#$1, d0
003E8E|movem.l|-$18(a6), d5-d7/a5
003E94|unlk|a6
003E96|rts|
003E98|link.w|a6, #$ffe8
003E9C|movem.l|d5-d7/a5, (a7)
003EA0|pea.l|-$8(a6)
003EA4|jsr|$3f1e.l
003EAA|addq.w|#$4, a7
003EAC|move.w|d0, d5
003EAE|cmpi.w|#$1, d0
003EB2|beq.b|$3eb8
003EB4|move.w|d5, d0
003EB6|bra.b|$3f14
003EB8|moveq|#$8, d0
003EBA|move.w|d0, -(a7)
003EBC|jsr|$2636.l
003EC2|addq.w|#$2, a7
003EC4|movea.l|-$8(a6), a5
003EC8|move.w|-$4(a6), d7
003ECC|move.w|-$2(a6), d0
003ED0|subq.w|#$1, -$2(a6)
003ED4|tst.w|d0
003ED6|beq.b|$3f12
003ED8|cmp.w|$a(a5), d7
003EDC|bne.b|$3ee4
003EDE|movea.l|(a5), a5
003EE0|clr.w|d7
003EE2|bra.b|$3ecc
003EE4|movea.w|d7, a0
003EE6|adda.l|a5, a0
003EE8|move.b|$c(a0), d0
003EEC|ext.w|d0
003EEE|andi.w|#$ff, d0
003EF2|move.w|d0, d6
003EF4|cmpi.w|#$61, d6
003EF8|blt.b|$3f0e
003EFA|cmpi.w|#$7a, d6
003EFE|bgt.b|$3f0e
003F00|movea.w|d7, a0
003F02|adda.l|a5, a0
003F04|move.w|d6, d0
003F06|subi.w|#$20, d0
003F0A|move.b|d0, $c(a0)
003F0E|addq.w|#$1, d7
003F10|bra.b|$3ecc
003F12|moveq|#$1, d0
003F14|movem.l|-$18(a6), d5-d7/a5
003F1A|unlk|a6
003F1C|rts|
003F1E|link.w|a6, #$ffec
003F22|movem.l|d6-d7/a3-a5, (a7)
003F26|movea.l|$8(a6), a5
003F2A|movea.l|$8e1e.l, a0
003F30|tst.l|$12(a0)
003F34|bne.b|$3f40
003F36|move.l|#$8896, -(a7)
003F3C|bra.w|$40b8
003F40|movea.l|$8e1e.l, a1
003F46|movea.l|$8e1e.l, a0
003F4C|move.l|$c(a0), d0
003F50|cmp.l|$12(a1), d0
003F54|bne.b|$3fc8
003F56|movea.l|$8e1e.l, a0
003F5C|move.l|$c(a0), d0
003F60|move.l|d0, (a5)
003F62|movea.l|$8e1e.l, a1
003F68|movea.l|$8e1e.l, a0
003F6E|move.w|$10(a0), d0
003F72|cmp.w|$16(a1), d0
003F76|bge.b|$3f9c
003F78|movea.l|$8e1e.l, a0
003F7E|move.w|$10(a0), d0
003F82|move.w|d0, $4(a5)
003F86|movea.l|$8e1e.l, a1
003F8C|movea.l|$8e1e.l, a0
003F92|move.w|$16(a0), d0
003F96|sub.w|$10(a1), d0
003F9A|bra.b|$3fbe
003F9C|movea.l|$8e1e.l, a0
003FA2|move.w|$16(a0), d0
003FA6|move.w|d0, $4(a5)
003FAA|movea.l|$8e1e.l, a1
003FB0|movea.l|$8e1e.l, a0
003FB6|move.w|$10(a0), d0
003FBA|sub.w|$16(a1), d0
003FBE|move.w|d0, $6(a5)
003FC2|moveq|#$1, d0
003FC4|bra.w|$40c2
003FC8|movea.l|$8e1e.l, a0
003FCE|move.l|$c(a0), d0
003FD2|movea.l|d0, a3
003FD4|movea.l|$8e1e.l, a0
003FDA|move.w|$10(a0), d0
003FDE|move.w|d0, d6
003FE0|movea.l|$8e1e.l, a0
003FE6|move.l|$c(a0), d0
003FEA|movea.l|d0, a4
003FEC|movea.l|$8e1e.l, a0
003FF2|move.w|$a(a4), d0
003FF6|sub.w|$10(a0), d0
003FFA|addq.w|#$1, d0
003FFC|move.w|d0, d7
003FFE|movea.l|$8e1a.l, a0
004004|cmpa.l|$10(a0), a4
004008|bne.b|$401c
00400A|movea.l|$8e1a.l, a0
004010|move.l|$4(a3), d0
004014|cmp.l|$10(a0), d0
004018|beq.w|$40b2
00401C|movea.l|$8e1a.l, a0
004022|cmpa.l|$10(a0), a4
004026|beq.b|$4068
004028|movea.l|(a4), a4
00402A|movea.l|$8e1e.l, a0
004030|cmpa.l|$12(a0), a4
004034|bne.b|$4060
004036|movea.l|$8e1e.l, a0
00403C|move.l|$c(a0), d0
004040|move.l|d0, (a5)
004042|movea.l|$8e1e.l, a0
004048|move.w|$10(a0), d0
00404C|move.w|d0, $4(a5)
004050|movea.l|$8e1e.l, a0
004056|move.w|d7, d0
004058|add.w|$16(a0), d0
00405C|bra.w|$3fbe
004060|move.w|$a(a4), d0
004064|addq.w|#$1, d0
004066|add.w|d0, d7
004068|movea.l|$8e1a.l, a0
00406E|move.l|$4(a3), d0
004072|cmp.l|$10(a0), d0
004076|beq.b|$3ffe
004078|movea.l|$4(a3), a3
00407C|move.w|$a(a3), d0
004080|addq.w|#$1, d0
004082|add.w|d0, d6
004084|movea.l|$8e1e.l, a0
00408A|cmpa.l|$12(a0), a3
00408E|bne.w|$3ffe
004092|move.l|a3, (a5)
004094|movea.l|$8e1e.l, a0
00409A|move.w|$16(a0), d0
00409E|move.w|d0, $4(a5)
0040A2|movea.l|$8e1e.l, a0
0040A8|move.w|d6, d0
0040AA|sub.w|$16(a0), d0
0040AE|bra.w|$3fbe
0040B2|move.l|#$88b1, -(a7)
0040B8|jsr|$19fc.l
0040BE|addq.w|#$4, a7
0040C0|clr.w|d0
0040C2|movem.l|-$14(a6), d6-d7/a3-a5
0040C8|unlk|a6
0040CA|rts|
0040CC|link.w|a6, #$fffc
0040D0|movem.l|d7, (a7)
0040D4|move.l|#$88c2, -(a7)
0040DA|jsr|$4e26.l
0040E0|addq.w|#$4, a7
0040E2|move.w|d0, d7
0040E4|cmpi.w|#$1, d0
0040E8|beq.b|$40ee
0040EA|move.w|d7, d0
0040EC|bra.b|$4114
0040EE|jsr|$4bda.l
0040F4|tst.w|d0
0040F6|bne.b|$410a
0040F8|move.l|#$88c9, -(a7)
0040FE|jsr|$19fc.l
004104|addq.w|#$4, a7
004106|clr.w|d0
004108|bra.b|$4114
00410A|moveq|#$ff, d0
00410C|move.w|d0, $88c0.l
004112|moveq|#$1, d0
004114|movem.l|-$4(a6), d7
00411A|unlk|a6
00411C|rts|
00411E|link.w|a6, #$fffc
004122|movem.l|d7, (a7)
004126|move.l|#$88d3, -(a7)
00412C|jsr|$4e26.l
004132|addq.w|#$4, a7
004134|move.w|d0, d7
004136|cmpi.w|#$1, d0
00413A|beq.b|$4140
00413C|move.w|d7, d0
00413E|bra.b|$4166
004140|jsr|$4cc6.l
004146|tst.w|d0
004148|bne.b|$415c
00414A|move.l|#$88e2, -(a7)
004150|jsr|$19fc.l
004156|addq.w|#$4, a7
004158|clr.w|d0
00415A|bra.b|$4166
00415C|moveq|#$fe, d0
00415E|move.w|d0, $88c0.l
004164|moveq|#$1, d0
004166|movem.l|-$4(a6), d7
00416C|unlk|a6
00416E|rts|
004170|link.w|a6, #$0
004174|cmpi.w|#$ffff, $88c0.l
00417C|bne.b|$4194
00417E|jsr|$4bda.l
004184|tst.w|d0
004186|bne.b|$4190
004188|move.l|#$88ec, -(a7)
00418E|bra.b|$41b6
004190|moveq|#$1, d0
004192|bra.b|$41c0
004194|cmpi.w|#$fffe, $88c0.l
00419C|bne.b|$41b0
00419E|jsr|$4cc6.l
0041A4|tst.w|d0
0041A6|bne.b|$4190
0041A8|move.l|#$88f6, -(a7)
0041AE|bra.b|$41b6
0041B0|move.l|#$8900, -(a7)
0041B6|jsr|$19fc.l
0041BC|addq.w|#$4, a7
0041BE|clr.w|d0
0041C0|unlk|a6
0041C2|rts|
0041C4|link.w|a6, #$0
0041C8|moveq|#$ff, d0
0041CA|move.w|d0, -(a7)
0041CC|jsr|$41ec.l
0041D2|addq.w|#$2, a7
0041D4|unlk|a6
0041D6|rts|
0041D8|link.w|a6, #$0
0041DC|moveq|#$fe, d0
0041DE|move.w|d0, -(a7)
0041E0|jsr|$41ec.l
0041E6|addq.w|#$2, a7
0041E8|unlk|a6
0041EA|rts|
0041EC|link.w|a6, #$fff4
0041F0|clr.w|$9288.l
0041F6|cmpi.w|#$80, $9288.l
0041FE|bge.b|$421e
004200|move.w|$9288.l, d0
004206|ext.l|d0
004208|lsl.l|#$3, d0
00420A|movea.l|d0, a0
00420C|adda.l|#$8e88, a0
004212|moveq|#$fb, d0
004214|move.w|d0, (a0)
004216|addq.w|#$1, $9288.l
00421C|bra.b|$41f6
00421E|clr.w|$9288.l
004224|moveq|#$ff, d0
004226|move.w|d0, -$4(a6)
00422A|movea.l|$8e1e.l, a0
004230|move.l|$c(a0), d0
004234|move.l|d0, -$8(a6)
004238|movea.l|$8e1e.l, a0
00423E|move.w|$10(a0), d0
004242|move.w|d0, -$a(a6)
004246|jsr|$4560.l
00424C|clr.w|-(a7)
00424E|jsr|$451e.l
004254|addq.w|#$2, a7
004256|moveq|#$1, d0
004258|move.w|d0, -$c(a6)
00425C|move.w|-$c(a6), -(a7)
004260|moveq|#$1, d0
004262|move.w|d0, -(a7)
004264|move.w|$8(a6), -(a7)
004268|jsr|$47ca.l
00426E|addq.w|#$6, a7
004270|jsr|$10f2.l
004276|jsr|$4ffc.l
00427C|move.w|d0, -$2(a6)
004280|movea.l|#$803c, a0
004286|move.w|#$f, d1
00428A|bra.b|$428e
00428C|addq.w|#$4, a0
00428E|cmp.w|(a0)+, d0
004290|dbeq|d1, $428c
004294|movea.l|(a0), a0
004296|jmp|(a0)
004298|bra.b|$4270
00429A|move.w|$8(a6), $88c0.l
0042A2|move.l|#$890f, -(a7)
0042A8|jsr|$19fc.l
0042AE|addq.w|#$4, a7
0042B0|moveq|#$1, d0
0042B2|bra.w|$451a
0042B6|movea.l|$8e1e.l, a0
0042BC|move.l|-$8(a6), $c(a0)
0042C2|movea.l|$8e1e.l, a0
0042C8|move.w|-$a(a6), $10(a0)
0042CE|movea.l|$8e1e.l, a0
0042D4|ori.b|#$2, $1b(a0)
0042DA|move.w|$8(a6), $88c0.l
0042E2|move.l|#$8916, -(a7)
0042E8|jsr|$19fc.l
0042EE|addq.w|#$4, a7
0042F0|clr.w|d0
0042F2|bra.w|$451a
0042F6|cmpi.w|#$fffe, $8(a6)
0042FC|bne.b|$431c
0042FE|moveq|#$ff, d0
004300|move.w|d0, $8(a6)
004304|jsr|$4560.l
00430A|moveq|#$ff, d0
00430C|move.w|d0, -(a7)
00430E|jsr|$451e.l
004314|addq.w|#$2, a7
004316|moveq|#$1, d0
004318|move.w|d0, -$c(a6)
00431C|tst.w|-$c(a6)
004320|bne.b|$432c
004322|cmpi.w|#$ffff, $8(a6)
004328|beq.w|$4270
00432C|jsr|$4560.l
004332|moveq|#$1, d0
004334|move.w|d0, -(a7)
004336|clr.w|-(a7)
004338|jsr|$1ea.l
00433E|addq.w|#$4, a7
004340|moveq|#$fc, d0
004342|move.w|d0, -(a7)
004344|jsr|$4724.l
00434A|addq.w|#$2, a7
00434C|tst.w|d0
00434E|beq.b|$4370
004350|moveq|#$fc, d0
004352|move.w|d0, -(a7)
004354|jsr|$451e.l
00435A|addq.w|#$2, a7
00435C|move.l|#$8e36, -(a7)
004362|jsr|$622c.l
004368|addq.w|#$4, a7
00436A|move.w|d0, -$4(a6)
00436E|bra.b|$438a
004370|moveq|#$1, d0
004372|move.w|d0, -(a7)
004374|clr.w|-(a7)
004376|jsr|$132.l
00437C|addq.w|#$4, a7
00437E|movea.l|$8b0a.l, a0
004384|jsr|(a0)
004386|clr.w|-$c(a6)
00438A|move.w|-$c(a6), -(a7)
00438E|clr.w|-(a7)
004390|bra.w|$4264
004394|cmpi.w|#$ffff, $8(a6)
00439A|bne.b|$43ba
00439C|moveq|#$fe, d0
00439E|move.w|d0, $8(a6)
0043A2|jsr|$4560.l
0043A8|moveq|#$fe, d0
0043AA|move.w|d0, -(a7)
0043AC|jsr|$451e.l
0043B2|addq.w|#$2, a7
0043B4|moveq|#$1, d0
0043B6|move.w|d0, -$c(a6)
0043BA|tst.w|-$c(a6)
0043BE|bne.b|$43ca
0043C0|cmpi.w|#$fffe, $8(a6)
0043C6|beq.w|$4270
0043CA|jsr|$4560.l
0043D0|moveq|#$1, d0
0043D2|move.w|d0, -(a7)
0043D4|clr.w|-(a7)
0043D6|jsr|$132.l
0043DC|addq.w|#$4, a7
0043DE|moveq|#$fd, d0
0043E0|move.w|d0, -(a7)
0043E2|jsr|$4724.l
0043E8|addq.w|#$2, a7
0043EA|tst.w|d0
0043EC|beq.b|$43f4
0043EE|moveq|#$fd, d0
0043F0|bra.w|$4352
0043F4|moveq|#$1, d0
0043F6|move.w|d0, -(a7)
0043F8|clr.w|-(a7)
0043FA|jsr|$1ea.l
004400|bra.w|$437c
004404|pea.l|$8(a6)
004408|pea.l|-$4(a6)
00440C|jsr|$4688.l
004412|addq.w|#$8, a7
004414|cmpi.w|#$1, d0
004418|beq.b|$4420
00441A|moveq|#$2, d0
00441C|bra.w|$451a
004420|jsr|$465a.l
004426|cmpi.w|#$fffa, d0
00442A|beq.w|$438a
00442E|moveq|#$1, d0
004430|move.w|d0, -$c(a6)
004434|bra.w|$438a
004438|jsr|$4ffc.l
00443E|move.w|d0, -$2(a6)
004442|cmpi.w|#$ffff, -$4(a6)
004448|bne.b|$444e
00444A|clr.w|-$4(a6)
00444E|tst.w|-$4(a6)
004452|bne.b|$445a
004454|moveq|#$1, d0
004456|move.w|d0, -$c(a6)
00445A|move.w|-$4(a6), d0
00445E|addq.w|#$1, -$4(a6)
004462|movea.w|d0, a0
004464|adda.l|#$8e36, a0
00446A|move.w|-$2(a6), d0
00446E|move.b|d0, (a0)
004470|cmpi.w|#$50, -$4(a6)
004476|bne.b|$4494
004478|move.l|#$891f, -(a7)
00447E|jsr|$19fc.l
004484|addq.w|#$4, a7
004486|clr.w|-(a7)
004488|clr.w|-(a7)
00448A|jsr|$35bc.l
004490|addq.w|#$4, a7
004492|bra.b|$441a
004494|movea.w|-$4(a6), a0
004498|adda.l|#$8e36, a0
00449E|clr.b|(a0)
0044A0|jsr|$4560.l
0044A6|tst.w|-$c(a6)
0044AA|beq.b|$44ce
0044AC|move.w|$8(a6), -(a7)
0044B0|jsr|$4724.l
0044B6|addq.w|#$2, a7
0044B8|tst.w|d0
0044BA|beq.b|$44c2
0044BC|move.w|-$2(a6), -(a7)
0044C0|bra.b|$44d2
0044C2|clr.w|-$c(a6)
0044C6|movea.l|$8b0a.l, a0
0044CC|jsr|(a0)
0044CE|moveq|#$fa, d0
0044D0|move.w|d0, -(a7)
0044D2|jsr|$451e.l
0044D8|addq.w|#$2, a7
0044DA|bra.w|$438a
0044DE|cmpi.w|#$20, -$2(a6)
0044E4|bge.w|$4442
0044E8|addi.w|#$40, -$2(a6)
0044EE|ori.w|#$100, -$2(a6)
0044F4|moveq|#$1, d0
0044F6|move.w|d0, -(a7)
0044F8|clr.w|-(a7)
0044FA|move.w|-$2(a6), -(a7)
0044FE|jsr|$3260.l
004504|addq.w|#$6, a7
004506|move.w|d0, -$c(a6)
00450A|movea.l|$8e1e.l, a0
004510|ori.b|#$2, $1b(a0)
004516|move.w|-$c(a6), d0
00451A|unlk|a6
00451C|rts|
00451E|link.w|a6, #$fffc
004522|movem.l|d7, (a7)
004526|move.w|$8(a6), d7
00452A|addq.w|#$1, $9288.l
004530|move.w|$9288.l, d0
004536|cmpi.w|#$80, d0
00453A|blt.b|$4542
00453C|clr.w|$9288.l
004542|move.w|$9288.l, d0
004548|ext.l|d0
00454A|lsl.l|#$3, d0
00454C|movea.l|d0, a0
00454E|adda.l|#$8e88, a0
004554|move.w|d7, (a0)
004556|movem.l|-$4(a6), d7
00455C|unlk|a6
00455E|rts|
004560|link.w|a6, #$fffc
004564|movem.l|d7, (a7)
004568|move.w|$9288.l, d0
00456E|addq.w|#$1, d0
004570|move.w|d0, d7
004572|cmpi.w|#$80, d7
004576|blt.b|$457a
004578|clr.w|d7
00457A|move.w|d7, d0
00457C|ext.l|d0
00457E|lsl.l|#$3, d0
004580|movea.l|d0, a0
004582|adda.l|#$8e88, a0
004588|moveq|#$fb, d0
00458A|move.w|d0, (a0)
00458C|move.w|d7, d1
00458E|ext.l|d1
004590|lsl.l|#$3, d1
004592|movea.l|d1, a1
004594|adda.l|#$8e8e, a1
00459A|movea.l|$8e1e.l, a0
0045A0|move.w|$10(a0), d0
0045A4|move.w|d0, (a1)
0045A6|move.w|d7, d1
0045A8|ext.l|d1
0045AA|lsl.l|#$3, d1
0045AC|movea.l|d1, a1
0045AE|adda.l|#$8e8a, a1
0045B4|movea.l|$8e1e.l, a0
0045BA|move.l|$c(a0), d0
0045BE|move.l|d0, (a1)
0045C0|movem.l|-$4(a6), d7
0045C6|unlk|a6
0045C8|rts|
0045CA|link.w|a6, #$0
0045CE|move.w|$9288.l, d1
0045D4|ext.l|d1
0045D6|lsl.l|#$3, d1
0045D8|movea.l|d1, a0
0045DA|adda.l|#$8e88, a0
0045E0|move.w|(a0), d0
0045E2|cmpi.w|#$fffb, d0
0045E6|beq.b|$4646
0045E8|move.w|$9288.l, d1
0045EE|ext.l|d1
0045F0|lsl.l|#$3, d1
0045F2|movea.l|d1, a0
0045F4|adda.l|#$8e8e, a0
0045FA|move.w|(a0), d0
0045FC|movea.l|$8e1e.l, a0
004602|move.w|d0, $10(a0)
004606|move.w|$9288.l, d1
00460C|ext.l|d1
00460E|lsl.l|#$3, d1
004610|movea.l|d1, a0
004612|adda.l|#$8e8a, a0
004618|move.l|(a0), d0
00461A|movea.l|$8e1e.l, a0
004620|move.l|d0, $c(a0)
004624|movea.l|$8e1e.l, a0
00462A|ori.b|#$2, $1b(a0)
004630|move.w|$9288.l, d0
004636|ext.l|d0
004638|lsl.l|#$3, d0
00463A|movea.l|d0, a0
00463C|adda.l|#$8e88, a0
004642|moveq|#$fb, d0
004644|move.w|d0, (a0)
004646|subq.w|#$1, $9288.l
00464C|bgt.b|$4656
00464E|moveq|#$7f, d0
004650|move.w|d0, $9288.l
004656|unlk|a6
004658|rts|
00465A|link.w|a6, #$0
00465E|tst.w|$9288.l
004664|bne.b|$466e
004666|move.w|$9280.l, d0
00466C|bra.b|$4684
00466E|move.w|$9288.l, d0
004674|subq.w|#$1, d0
004676|ext.l|d0
004678|lsl.l|#$3, d0
00467A|movea.l|d0, a0
00467C|adda.l|#$8e88, a0
004682|move.w|(a0), d0
004684|unlk|a6
004686|rts|
004688|link.w|a6, #$fff8
00468C|movem.l|a4-a5, (a7)
004690|movea.l|$8(a6), a5
004694|movea.l|$c(a6), a4
004698|move.w|$9288.l, d0
00469E|ext.l|d0
0046A0|lsl.l|#$3, d0
0046A2|movea.l|d0, a0
0046A4|adda.l|#$8e88, a0
0046AA|move.w|(a0), d0
0046AC|addq.w|#$6, d0
0046AE|cmpi.w|#$6, d0
0046B2|bhi.b|$46f4
0046B4|lsl.w|#$2, d0
0046B6|movea.w|d0, a0
0046B8|adda.l|#$809c, a0
0046BE|movea.l|(a0), a0
0046C0|jmp|(a0)
0046C2|bra.b|$4712
0046C4|cmpi.w|#$fffe, (a4)
0046C8|bne.b|$46dc
0046CA|move.l|#$8930, -(a7)
0046D0|jsr|$19fc.l
0046D6|addq.w|#$4, a7
0046D8|clr.w|d0
0046DA|bra.b|$471a
0046DC|moveq|#$fe, d0
0046DE|move.w|d0, (a4)
0046E0|bra.b|$4712
0046E2|cmpi.w|#$ffff, (a4)
0046E6|bne.b|$46f0
0046E8|move.l|#$895a, -(a7)
0046EE|bra.b|$46d0
0046F0|moveq|#$ff, d0
0046F2|bra.b|$46de
0046F4|tst.w|(a5)
0046F6|bne.b|$4700
0046F8|move.l|#$8984, -(a7)
0046FE|bra.b|$46d0
004700|subq.w|#$1, (a5)
004702|tst.w|(a5)
004704|bge.b|$4708
004706|clr.w|(a5)
004708|movea.w|(a5), a0
00470A|adda.l|#$8e36, a0
004710|clr.b|(a0)
004712|jsr|$45ca.l
004718|moveq|#$1, d0
00471A|movem.l|-$8(a6), a4-a5
004720|unlk|a6
004722|rts|
004724|link.w|a6, #$fff8
004728|movem.l|d6-d7, (a7)
00472C|move.w|$8(a6), d7
004730|move.l|#$8e36, -(a7)
004736|jsr|$622c.l
00473C|addq.w|#$4, a7
00473E|move.w|d0, d6
004740|tst.w|d6
004742|beq.b|$47be
004744|cmpi.w|#$ffff, d7
004748|beq.b|$4750
00474A|cmpi.w|#$fffc, d7
00474E|bne.b|$4776
004750|move.w|d6, -(a7)
004752|clr.w|-(a7)
004754|jsr|$132.l
00475A|addq.w|#$4, a7
00475C|jsr|$4bda.l
004762|tst.w|d0
004764|bne.b|$4772
004766|move.w|d6, -(a7)
004768|clr.w|-(a7)
00476A|jsr|$1ea.l
004770|bra.b|$47bc
004772|moveq|#$1, d0
004774|bra.b|$47c0
004776|cmpi.w|#$fffe, d7
00477A|beq.b|$4782
00477C|cmpi.w|#$fffd, d7
004780|bne.b|$47a4
004782|move.w|d6, -(a7)
004784|clr.w|-(a7)
004786|jsr|$1ea.l
00478C|addq.w|#$4, a7
00478E|jsr|$4cc6.l
004794|tst.w|d0
004796|bne.b|$4772
004798|move.w|d6, -(a7)
00479A|clr.w|-(a7)
00479C|jsr|$132.l
0047A2|bra.b|$47bc
0047A4|move.l|#$89ad, -(a7)
0047AA|jsr|$19fc.l
0047B0|addq.w|#$4, a7
0047B2|clr.w|-(a7)
0047B4|clr.w|-(a7)
0047B6|jsr|$35bc.l
0047BC|addq.w|#$4, a7
0047BE|clr.w|d0
0047C0|movem.l|-$8(a6), d6-d7
0047C6|unlk|a6
0047C8|rts|
0047CA|link.w|a6, #$0
0047CE|cmpi.w|#$ffff, $8(a6)
0047D4|bne.b|$47f4
0047D6|tst.w|$c(a6)
0047DA|beq.b|$47e8
0047DC|move.w|$a(a6), -(a7)
0047E0|move.l|#$89c4, -(a7)
0047E6|bra.b|$4818
0047E8|move.w|$a(a6), -(a7)
0047EC|move.l|#$89d5, -(a7)
0047F2|bra.b|$4818
0047F4|cmpi.w|#$fffe, $8(a6)
0047FA|bne.b|$4820
0047FC|tst.w|$c(a6)
004800|beq.b|$480e
004802|move.w|$a(a6), -(a7)
004806|move.l|#$89ee, -(a7)
00480C|bra.b|$4818
00480E|move.w|$a(a6), -(a7)
004812|move.l|#$8a00, -(a7)
004818|jsr|$4824.l
00481E|addq.w|#$6, a7
004820|unlk|a6
004822|rts|
004824|link.w|a6, #$ff86
004828|movem.l|d7/a4-a5, (a7)
00482C|lea.l|-$6e(a6), a5
004830|movea.l|$8(a6), a4
004834|move.b|(a4)+, d0
004836|ext.w|d0
004838|move.w|d0, d7
00483A|beq.b|$4840
00483C|move.b|d7, (a5)+
00483E|bra.b|$4834
004840|tst.w|$c(a6)
004844|beq.b|$484e
004846|moveq|#$20, d0
004848|move.b|d0, (a5)+
00484A|moveq|#$5b, d0
00484C|bra.b|$4854
00484E|moveq|#$3a, d0
004850|move.b|d0, (a5)+
004852|moveq|#$20, d0
004854|move.b|d0, (a5)+
004856|movea.l|#$8e36, a4
00485C|move.b|(a4)+, d0
00485E|ext.w|d0
004860|move.w|d0, d7
004862|beq.b|$4898
004864|move.l|a6, d0
004866|move.l|d0, -(a7)
004868|move.w|#$e, d0
00486C|ext.l|d0
00486E|sub.l|d0, (a7)
004870|move.l|(a7)+, d0
004872|cmp.l|a5, d0
004874|bls.b|$485c
004876|cmpi.w|#$20, d7
00487A|blt.b|$4882
00487C|cmpi.w|#$7f, d7
004880|bne.b|$488c
004882|moveq|#$5e, d0
004884|move.b|d0, (a5)+
004886|eori.w|#$40, d7
00488A|bra.b|$4894
00488C|cmpi.w|#$25, d7
004890|bne.b|$4894
004892|move.b|d7, (a5)+
004894|move.b|d7, (a5)+
004896|bra.b|$485c
004898|tst.w|$c(a6)
00489C|beq.b|$48a2
00489E|moveq|#$5d, d0
0048A0|move.b|d0, (a5)+
0048A2|clr.b|(a5)
0048A4|pea.l|-$6e(a6)
0048A8|jsr|$19fc.l
0048AE|addq.w|#$4, a7
0048B0|movem.l|-$7a(a6), d7/a4-a5
0048B6|unlk|a6
0048B8|rts|
0048BA|link.w|a6, #$ff9c
0048BE|movem.l|d5-d7, (a7)
0048C2|move.l|#$8a1a, -(a7)
0048C8|jsr|$4e26.l
0048CE|addq.w|#$4, a7
0048D0|move.w|d0, d7
0048D2|cmpi.w|#$1, d0
0048D6|beq.b|$48de
0048D8|move.w|d7, d0
0048DA|bra.w|$4a54
0048DE|moveq|#$50, d0
0048E0|move.w|d0, -(a7)
0048E2|pea.l|-$50(a6)
0048E6|move.l|#$8a25, -(a7)
0048EC|jsr|$1786.l
0048F2|lea.l|$a(a7), a7
0048F6|move.w|d0, d7
0048F8|cmpi.w|#$2, d0
0048FC|beq.b|$48d8
0048FE|tst.w|d7
004900|bne.b|$4906
004902|clr.b|-$50(a6)
004906|pea.l|-$50(a6)
00490A|move.l|#$8e36, -(a7)
004910|move.l|#$8a32, -(a7)
004916|jsr|$19fc.l
00491C|lea.l|$c(a7), a7
004920|movea.l|$8e1e.l, a0
004926|move.l|$c(a0), d0
00492A|move.l|d0, -$54(a6)
00492E|movea.l|$8e1e.l, a0
004934|move.w|$10(a0), d0
004938|move.w|d0, -$56(a6)
00493C|clr.w|-$58(a6)
004940|moveq|#$1, d6
004942|clr.w|d5
004944|cmpi.w|#$1, d6
004948|bne.w|$49f0
00494C|jsr|$4bda.l
004952|cmpi.w|#$1, d0
004956|bne.w|$49f0
00495A|cmpi.w|#$1, d5
00495E|beq.b|$4986
004960|jsr|$10f2.l
004966|jsr|$4ffc.l
00496C|movea.l|#$80b8, a0
004972|move.w|#$6, d1
004976|bra.b|$497a
004978|addq.w|#$4, a0
00497A|cmp.w|(a0)+, d0
00497C|dbeq|d1, $4978
004980|movea.l|(a0), a0
004982|jmp|(a0)
004984|bra.b|$4944
004986|move.w|$8(a6), -(a7)
00498A|pea.l|-$50(a6)
00498E|jsr|$4a5e.l
004994|addq.w|#$6, a7
004996|addq.w|#$1, -$58(a6)
00499A|bra.b|$4944
00499C|move.w|$8(a6), -(a7)
0049A0|pea.l|-$50(a6)
0049A4|jsr|$4a5e.l
0049AA|addq.w|#$6, a7
0049AC|addq.w|#$1, -$58(a6)
0049B0|clr.w|d6
0049B2|bra.b|$4944
0049B4|moveq|#$2, d6
0049B6|clr.w|-(a7)
0049B8|clr.w|-(a7)
0049BA|jsr|$35bc.l
0049C0|addq.w|#$4, a7
0049C2|bra.b|$4944
0049C4|move.w|$8(a6), -(a7)
0049C8|pea.l|-$50(a6)
0049CC|jsr|$4a5e.l
0049D2|addq.w|#$6, a7
0049D4|addq.w|#$1, -$58(a6)
0049D8|moveq|#$1, d5
0049DA|bra.w|$4944
0049DE|move.l|#$8a4f, -(a7)
0049E4|jsr|$19fc.l
0049EA|addq.w|#$4, a7
0049EC|bra.w|$4960
0049F0|movea.l|$8e1e.l, a0
0049F6|move.l|-$54(a6), $c(a0)
0049FC|movea.l|$8e1e.l, a0
004A02|move.w|-$56(a6), $10(a0)
004A08|movea.l|$8e1e.l, a0
004A0E|moveq|#$8, d0
004A10|move.b|d0, $1b(a0)
004A14|jsr|$10f2.l
004A1A|tst.w|-$58(a6)
004A1E|bne.b|$4a30
004A20|move.l|#$8a94, -(a7)
004A26|jsr|$19fc.l
004A2C|addq.w|#$4, a7
004A2E|bra.b|$4a52
004A30|cmpi.w|#$1, -$58(a6)
004A36|bne.b|$4a40
004A38|move.l|#$8aab, -(a7)
004A3E|bra.b|$4a26
004A40|move.w|-$58(a6), -(a7)
004A44|move.l|#$8ac0, -(a7)
004A4A|jsr|$19fc.l
004A50|addq.w|#$6, a7
004A52|moveq|#$1, d0
004A54|movem.l|-$64(a6), d5-d7
004A5A|unlk|a6
004A5C|rts|
004A5E|link.w|a6, #$fff0
004A62|movem.l|d5-d7/a5, (a7)
004A66|move.l|#$8e36, -(a7)
004A6C|jsr|$622c.l
004A72|addq.w|#$4, a7
004A74|move.w|d0, d7
004A76|move.w|d7, -(a7)
004A78|moveq|#$1, d0
004A7A|move.w|d0, -(a7)
004A7C|jsr|$132.l
004A82|addq.w|#$4, a7
004A84|movea.l|$8e1e.l, a0
004A8A|move.l|$c(a0), d0
004A8E|movea.l|$8e1e.l, a1
004A94|movea.l|d0, a0
004A96|adda.w|$10(a1), a0
004A9A|move.b|$c(a0), d0
004A9E|ext.w|d0
004AA0|andi.w|#$ff, d0
004AA4|move.w|d0, d5
004AA6|clr.w|d6
004AA8|cmpi.w|#$41, d5
004AAC|blt.b|$4b04
004AAE|cmpi.w|#$5a, d5
004AB2|bgt.b|$4b04
004AB4|moveq|#$1, d6
004AB6|movea.l|$8e1e.l, a0
004ABC|movea.l|$c(a0), a1
004AC0|movea.l|$8e1e.l, a0
004AC6|move.w|$10(a0), d0
004ACA|addq.w|#$1, d0
004ACC|cmp.w|$a(a1), d0
004AD0|beq.b|$4b04
004AD2|movea.l|$8e1e.l, a1
004AD8|movea.l|$8e1e.l, a0
004ADE|move.w|$10(a0), d0
004AE2|addq.w|#$1, d0
004AE4|movea.w|d0, a0
004AE6|adda.l|$c(a1), a0
004AEA|move.b|$c(a0), d0
004AEE|ext.w|d0
004AF0|andi.w|#$ff, d0
004AF4|move.w|d0, d5
004AF6|cmpi.w|#$41, d5
004AFA|blt.b|$4b04
004AFC|cmpi.w|#$5a, d5
004B00|bgt.b|$4b04
004B02|moveq|#$2, d6
004B04|clr.w|-(a7)
004B06|move.w|d7, -(a7)
004B08|jsr|$2a74.l
004B0E|addq.w|#$4, a7
004B10|movea.l|$8(a6), a5
004B14|tst.w|$c(a6)
004B18|beq.b|$4b34
004B1A|tst.b|(a5)
004B1C|beq.w|$4bc4
004B20|move.b|(a5)+, d0
004B22|ext.w|d0
004B24|move.w|d0, -(a7)
004B26|moveq|#$1, d0
004B28|move.w|d0, -(a7)
004B2A|jsr|$269c.l
004B30|addq.w|#$4, a7
004B32|bra.b|$4b1a
004B34|move.w|d6, d0
004B36|cmpi.w|#$2, d0
004B3A|bhi.w|$4bc4
004B3E|lsl.w|#$2, d0
004B40|movea.w|d0, a0
004B42|adda.l|#$80e2, a0
004B48|movea.l|(a0), a0
004B4A|jmp|(a0)
004B4C|bra.b|$4bc4
004B4E|tst.b|(a5)
004B50|beq.b|$4bc4
004B52|move.b|(a5)+, d0
004B54|ext.w|d0
004B56|move.w|d0, -(a7)
004B58|moveq|#$1, d0
004B5A|move.w|d0, -(a7)
004B5C|jsr|$269c.l
004B62|addq.w|#$4, a7
004B64|bra.b|$4b4e
004B66|tst.b|(a5)
004B68|beq.b|$4b8c
004B6A|cmpi.b|#$61, (a5)
004B6E|blt.b|$4b90
004B70|cmpi.b|#$7a, (a5)
004B74|bgt.b|$4b90
004B76|move.b|(a5)+, d0
004B78|ext.w|d0
004B7A|subi.w|#$20, d0
004B7E|move.w|d0, -(a7)
004B80|moveq|#$1, d0
004B82|move.w|d0, -(a7)
004B84|jsr|$269c.l
004B8A|addq.w|#$4, a7
004B8C|tst.b|(a5)
004B8E|beq.b|$4bc4
004B90|move.b|(a5)+, d0
004B92|ext.w|d0
004B94|bra.b|$4b7e
004B96|tst.b|(a5)
004B98|beq.b|$4bc4
004B9A|cmpi.b|#$61, (a5)
004B9E|blt.b|$4bbe
004BA0|cmpi.b|#$7a, (a5)
004BA4|bgt.b|$4bbe
004BA6|move.b|(a5)+, d0
004BA8|ext.w|d0
004BAA|subi.w|#$20, d0
004BAE|move.w|d0, -(a7)
004BB0|moveq|#$1, d0
004BB2|move.w|d0, -(a7)
004BB4|jsr|$269c.l
004BBA|addq.w|#$4, a7
004BBC|bra.b|$4b96
004BBE|move.b|(a5)+, d0
004BC0|ext.w|d0
004BC2|bra.b|$4bae
004BC4|movea.l|$8e1e.l, a0
004BCA|ori.b|#$8, $1b(a0)
004BD0|movem.l|-$10(a6), d5-d7/a5
004BD6|unlk|a6
004BD8|rts|
004BDA|link.w|a6, #$ffe8
004BDE|movem.l|d5-d7/a3-a5, (a7)
004BE2|movea.l|$8e1e.l, a0
004BE8|move.l|$c(a0), d0
004BEC|movea.l|d0, a5
004BEE|movea.l|$8e1e.l, a0
004BF4|move.w|$10(a0), d0
004BF8|move.w|d0, d7
004BFA|movea.l|$8e1a.l, a0
004C00|cmpa.l|$10(a0), a5
004C04|beq.w|$4cba
004C08|cmp.w|$a(a5), d7
004C0C|bne.b|$4c16
004C0E|movea.l|(a5), a5
004C10|clr.w|d7
004C12|moveq|#$a, d5
004C14|bra.b|$4c2a
004C16|move.w|d7, d0
004C18|addq.w|#$1, d7
004C1A|movea.w|d0, a0
004C1C|adda.l|a5, a0
004C1E|move.b|$c(a0), d0
004C22|ext.w|d0
004C24|andi.w|#$ff, d0
004C28|move.w|d0, d5
004C2A|move.b|$8e36.l, d0
004C30|ext.w|d0
004C32|move.w|d0, -(a7)
004C34|move.w|d5, -(a7)
004C36|jsr|$4de2.l
004C3C|addq.w|#$4, a7
004C3E|tst.w|d0
004C40|beq.b|$4bfa
004C42|movea.l|a5, a4
004C44|move.w|d7, d6
004C46|movea.l|#$8e37, a3
004C4C|tst.b|(a3)
004C4E|beq.b|$4c96
004C50|movea.l|$8e1a.l, a0
004C56|cmpa.l|$10(a0), a4
004C5A|beq.b|$4bfa
004C5C|cmp.w|$a(a4), d6
004C60|bne.b|$4c6a
004C62|movea.l|(a4), a4
004C64|clr.w|d6
004C66|moveq|#$a, d5
004C68|bra.b|$4c7e
004C6A|move.w|d6, d0
004C6C|addq.w|#$1, d6
004C6E|movea.w|d0, a0
004C70|adda.l|a4, a0
004C72|move.b|$c(a0), d0
004C76|ext.w|d0
004C78|andi.w|#$ff, d0
004C7C|move.w|d0, d5
004C7E|move.b|(a3)+, d0
004C80|ext.w|d0
004C82|move.w|d0, -(a7)
004C84|move.w|d5, -(a7)
004C86|jsr|$4de2.l
004C8C|addq.w|#$4, a7
004C8E|tst.w|d0
004C90|bne.b|$4c4c
004C92|bra.w|$4bfa
004C96|movea.l|$8e1e.l, a0
004C9C|move.l|a4, $c(a0)
004CA0|movea.l|$8e1e.l, a0
004CA6|move.w|d6, $10(a0)
004CAA|movea.l|$8e1e.l, a0
004CB0|ori.b|#$2, $1b(a0)
004CB6|moveq|#$1, d0
004CB8|bra.b|$4cbc
004CBA|clr.w|d0
004CBC|movem.l|-$18(a6), d5-d7/a3-a5
004CC2|unlk|a6
004CC4|rts|
004CC6|link.w|a6, #$ffe4
004CCA|movem.l|d5-d7/a3-a5, (a7)
004CCE|movea.l|#$8e36, a3
004CD4|tst.b|$1(a3)
004CD8|beq.b|$4cde
004CDA|addq.l|#$1, a3
004CDC|bra.b|$4cd4
004CDE|movea.l|$8e1e.l, a0
004CE4|move.l|$c(a0), d0
004CE8|movea.l|d0, a5
004CEA|movea.l|$8e1e.l, a0
004CF0|move.w|$10(a0), d0
004CF4|move.w|d0, d7
004CF6|tst.w|d7
004CF8|bne.b|$4d18
004CFA|movea.l|$4(a5), a5
004CFE|movea.l|$8e1a.l, a0
004D04|cmpa.l|$10(a0), a5
004D08|bne.b|$4d10
004D0A|clr.w|d0
004D0C|bra.w|$4dd8
004D10|move.w|$a(a5), d0
004D14|addq.w|#$1, d0
004D16|move.w|d0, d7
004D18|subq.w|#$1, d7
004D1A|move.w|d7, d0
004D1C|cmp.w|$a(a5), d0
004D20|bne.b|$4d26
004D22|moveq|#$a, d5
004D24|bra.b|$4d36
004D26|movea.w|d7, a0
004D28|adda.l|a5, a0
004D2A|move.b|$c(a0), d0
004D2E|ext.w|d0
004D30|andi.w|#$ff, d0
004D34|move.w|d0, d5
004D36|move.b|(a3), d0
004D38|ext.w|d0
004D3A|move.w|d0, -(a7)
004D3C|move.w|d5, -(a7)
004D3E|jsr|$4de2.l
004D44|addq.w|#$4, a7
004D46|tst.w|d0
004D48|beq.b|$4cf6
004D4A|movea.l|a5, a4
004D4C|move.w|d7, d6
004D4E|move.l|a3, -$4(a6)
004D52|cmpi.l|#$8e36, -$4(a6)
004D5A|beq.b|$4db6
004D5C|tst.w|d6
004D5E|bne.b|$4d78
004D60|movea.l|$4(a4), a4
004D64|movea.l|$8e1a.l, a0
004D6A|cmpa.l|$10(a0), a4
004D6E|beq.b|$4cf6
004D70|move.w|$a(a4), d0
004D74|addq.w|#$1, d0
004D76|move.w|d0, d6
004D78|subq.w|#$1, d6
004D7A|move.w|d6, d0
004D7C|cmp.w|$a(a4), d0
004D80|bne.b|$4d86
004D82|moveq|#$a, d5
004D84|bra.b|$4d96
004D86|movea.w|d6, a0
004D88|adda.l|a4, a0
004D8A|move.b|$c(a0), d0
004D8E|ext.w|d0
004D90|andi.w|#$ff, d0
004D94|move.w|d0, d5
004D96|subq.l|#$1, -$4(a6)
004D9A|movea.l|-$4(a6), a0
004D9E|move.b|(a0), d0
004DA0|ext.w|d0
004DA2|move.w|d0, -(a7)
004DA4|move.w|d5, -(a7)
004DA6|jsr|$4de2.l
004DAC|addq.w|#$4, a7
004DAE|tst.w|d0
004DB0|bne.b|$4d52
004DB2|bra.w|$4cf6
004DB6|movea.l|$8e1e.l, a0
004DBC|move.l|a4, $c(a0)
004DC0|movea.l|$8e1e.l, a0
004DC6|move.w|d6, $10(a0)
004DCA|movea.l|$8e1e.l, a0
004DD0|ori.b|#$2, $1b(a0)
004DD6|moveq|#$1, d0
004DD8|movem.l|-$1c(a6), d5-d7/a3-a5
004DDE|unlk|a6
004DE0|rts|
004DE2|link.w|a6, #$fff8
004DE6|movem.l|d6-d7, (a7)
004DEA|move.w|$8(a6), d7
004DEE|move.w|$a(a6), d6
004DF2|cmpi.w|#$61, d7
004DF6|blt.b|$4e02
004DF8|cmpi.w|#$7a, d7
004DFC|bgt.b|$4e02
004DFE|subi.w|#$20, d7
004E02|cmpi.w|#$61, d6
004E06|blt.b|$4e12
004E08|cmpi.w|#$7a, d6
004E0C|bgt.b|$4e12
004E0E|subi.w|#$20, d6
004E12|cmp.w|d7, d6
004E14|bne.b|$4e1a
004E16|moveq|#$1, d0
004E18|bra.b|$4e1c
004E1A|clr.w|d0
004E1C|movem.l|-$8(a6), d6-d7
004E22|unlk|a6
004E24|rts|
004E26|link.w|a6, #$ff8c
004E2A|movem.l|d6-d7/a4-a5, (a7)
004E2E|lea.l|-$64(a6), a5
004E32|movea.l|$8(a6), a4
004E36|move.b|(a4)+, d0
004E38|ext.w|d0
004E3A|move.w|d0, d7
004E3C|beq.b|$4e42
004E3E|move.b|d7, (a5)+
004E40|bra.b|$4e36
004E42|tst.b|$8e36.l
004E48|beq.b|$4e98
004E4A|moveq|#$20, d0
004E4C|move.b|d0, (a5)+
004E4E|moveq|#$5b, d0
004E50|move.b|d0, (a5)+
004E52|movea.l|#$8e36, a4
004E58|move.b|(a4)+, d0
004E5A|ext.w|d0
004E5C|move.w|d0, d7
004E5E|beq.b|$4e94
004E60|move.l|a6, d0
004E62|move.l|d0, -(a7)
004E64|move.w|#$6, d0
004E68|ext.l|d0
004E6A|sub.l|d0, (a7)
004E6C|move.l|(a7)+, d0
004E6E|cmp.l|a5, d0
004E70|bls.b|$4e58
004E72|cmpi.w|#$20, d7
004E76|blt.b|$4e7e
004E78|cmpi.w|#$7f, d7
004E7C|bne.b|$4e88
004E7E|moveq|#$5e, d0
004E80|move.b|d0, (a5)+
004E82|eori.w|#$40, d7
004E86|bra.b|$4e90
004E88|cmpi.w|#$25, d7
004E8C|bne.b|$4e90
004E8E|move.b|d7, (a5)+
004E90|move.b|d7, (a5)+
004E92|bra.b|$4e58
004E94|moveq|#$5d, d0
004E96|move.b|d0, (a5)+
004E98|moveq|#$3a, d0
004E9A|move.b|d0, (a5)+
004E9C|moveq|#$20, d0
004E9E|move.b|d0, (a5)+
004EA0|clr.b|(a5)+
004EA2|moveq|#$50, d0
004EA4|move.w|d0, -(a7)
004EA6|pea.l|-$64(a6)
004EAA|pea.l|-$64(a6)
004EAE|jsr|$1786.l
004EB4|lea.l|$a(a7), a7
004EB8|move.w|d0, d6
004EBA|cmpi.w|#$1, d6
004EBE|bne.b|$4ed4
004EC0|pea.l|-$64(a6)
004EC4|move.l|#$8e36, -(a7)
004ECA|jsr|$620a.l
004ED0|addq.w|#$8, a7
004ED2|bra.b|$4ee2
004ED4|tst.w|d6
004ED6|bne.b|$4ee2
004ED8|tst.b|$8e36.l
004EDE|beq.b|$4ee2
004EE0|moveq|#$1, d6
004EE2|move.w|d6, d0
004EE4|movem.l|-$74(a6), d6-d7/a4-a5
004EEA|unlk|a6
004EEC|rts|
004EEE|link.w|a6, #$0
004EF2|clr.w|-(a7)
004EF4|move.w|$8ae6.l, -(a7)
004EFA|jsr|$1696.l
004F00|addq.w|#$4, a7
004F02|movea.l|$8afa.l, a0
004F08|jsr|(a0)
004F0A|jsr|$4fd4.l
004F10|move.l|#$8ad8, -(a7)
004F16|jsr|$624e.l
004F1C|addq.w|#$4, a7
004F1E|moveq|#$1, d0
004F20|move.w|d0, $8266.l
004F26|jsr|$4fcc.l
004F2C|moveq|#$1, d0
004F2E|unlk|a6
004F30|rts|
004F32|link.w|a6, #$fefc
004F36|movem.l|d7, (a7)
004F3A|move.w|#$100, -(a7)
004F3E|pea.l|-$100(a6)
004F42|move.l|#$8adc, -(a7)
004F48|jsr|$1786.l
004F4E|lea.l|$a(a7), a7
004F52|move.w|d0, d7
004F54|cmpi.w|#$1, d0
004F58|beq.b|$4f5e
004F5A|move.w|d7, d0
004F5C|bra.b|$4fc2
004F5E|moveq|#$a, d0
004F60|move.w|d0, -(a7)
004F62|movea.l|$8af6.l, a0
004F68|jsr|(a0)
004F6A|addq.w|#$2, a7
004F6C|movea.l|$8afa.l, a0
004F72|jsr|(a0)
004F74|jsr|$4fd4.l
004F7A|pea.l|-$100(a6)
004F7E|jsr|$624e.l
004F84|addq.w|#$4, a7
004F86|jsr|$4fcc.l
004F8C|move.l|#$8adf, -(a7)
004F92|jsr|$1ac6.l
004F98|addq.w|#$4, a7
004F9A|movea.l|$8afa.l, a0
004FA0|jsr|(a0)
004FA2|movea.l|$8af2.l, a0
004FA8|jsr|(a0)
004FAA|move.w|d0, d7
004FAC|cmpi.w|#$d, d0
004FB0|beq.b|$4fb8
004FB2|cmpi.w|#$20, d7
004FB6|bne.b|$4fa2
004FB8|moveq|#$1, d0
004FBA|move.w|d0, $8266.l
004FC0|moveq|#$1, d0
004FC2|movem.l|-$104(a6), d7
004FC8|unlk|a6
004FCA|rts|
004FCC|link.w|a6, #$0
004FD0|unlk|a6
004FD2|rts|
004FD4|link.w|a6, #$0
004FD8|unlk|a6
004FDA|rts|
004FDC|link.w|a6, #$0
004FE0|move.w|$8(a6), -(a7)
004FE4|moveq|#$6, d0
004FE6|move.w|d0, -(a7)
004FE8|jsr|$7604.l
004FEE|addq.w|#$4, a7
004FF0|unlk|a6
004FF2|rts|
004FF4|link.w|a6, #$0
004FF8|unlk|a6
004FFA|rts|
004FFC|link.w|a6, #$fffc
005000|movem.l|d7, (a7)
005004|moveq|#$7, d0
005006|move.w|d0, -(a7)
005008|jsr|$7604.l
00500E|addq.w|#$2, a7
005010|move.l|d0, d7
005012|move.l|d7, d0
005014|asr.l|#$8, d0
005016|asr.l|#$8, d0
005018|subi.w|#$48, d0
00501C|cmpi.w|#$8, d0
005020|bhi.b|$5042
005022|lsl.w|#$2, d0
005024|movea.w|d0, a0
005026|adda.l|#$80ee, a0
00502C|movea.l|(a0), a0
00502E|jmp|(a0)
005030|bra.b|$5044
005032|moveq|#$10, d0
005034|bra.b|$5044
005036|moveq|#$e, d0
005038|bra.b|$5044
00503A|moveq|#$6, d0
00503C|bra.b|$5044
00503E|moveq|#$2, d0
005040|bra.b|$5044
005042|move.w|d7, d0
005044|movem.l|-$4(a6), d7
00504A|unlk|a6
00504C|rts|
00504E|link.w|a6, #$0
005052|moveq|#$1b, d0
005054|move.w|d0, -(a7)
005056|jsr|$4fdc.l
00505C|addq.w|#$2, a7
00505E|moveq|#$59, d0
005060|move.w|d0, -(a7)
005062|jsr|$4fdc.l
005068|addq.w|#$2, a7
00506A|move.w|$8(a6), d0
00506E|addi.w|#$20, d0
005072|move.w|d0, -(a7)
005074|jsr|$4fdc.l
00507A|addq.w|#$2, a7
00507C|move.w|$a(a6), d0
005080|addi.w|#$20, d0
005084|move.w|d0, -(a7)
005086|jsr|$4fdc.l
00508C|addq.w|#$2, a7
00508E|unlk|a6
005090|rts|
005092|link.w|a6, #$0
005096|moveq|#$1b, d0
005098|move.w|d0, -(a7)
00509A|jsr|$4fdc.l
0050A0|addq.w|#$2, a7
0050A2|moveq|#$4b, d0
0050A4|move.w|d0, -(a7)
0050A6|jsr|$4fdc.l
0050AC|addq.w|#$2, a7
0050AE|unlk|a6
0050B0|rts|
0050B2|link.w|a6, #$0
0050B6|moveq|#$1b, d0
0050B8|move.w|d0, -(a7)
0050BA|jsr|$4fdc.l
0050C0|addq.w|#$2, a7
0050C2|moveq|#$4a, d0
0050C4|move.w|d0, -(a7)
0050C6|jsr|$4fdc.l
0050CC|addq.w|#$2, a7
0050CE|unlk|a6
0050D0|rts|
0050D2|link.w|a6, #$0
0050D6|moveq|#$7, d0
0050D8|move.w|d0, -(a7)
0050DA|jsr|$4fdc.l
0050E0|addq.w|#$2, a7
0050E2|jsr|$4ff4.l
0050E8|unlk|a6
0050EA|rts|
0050EC|link.w|a6, #$0
0050F0|jsr|$4fcc.l
0050F6|unlk|a6
0050F8|rts|
0050FA|link.w|a6, #$0
0050FE|move.w|$a(a6), d0
005102|movea.l|$8e1e.l, a0
005108|move.b|d0, $1a(a0)
00510C|movea.l|$8e1e.l, a0
005112|ori.b|#$1, $1b(a0)
005118|moveq|#$1, d0
00511A|unlk|a6
00511C|rts|
00511E|link.w|a6, #$0
005122|tst.w|$8(a6)
005126|bne.b|$5132
005128|moveq|#$1, d0
00512A|move.w|d0, $8266.l
005130|bra.b|$5148
005132|movea.l|$8e1e.l, a0
005138|clr.b|$1a(a0)
00513C|movea.l|$8e1e.l, a0
005142|ori.b|#$1, $1b(a0)
005148|moveq|#$1, d0
00514A|unlk|a6
00514C|rts|
00514E|link.w|a6, #$fffc
005152|movem.l|a5, (a7)
005156|movea.l|$8e1e.l, a0
00515C|move.l|(a0), d1
00515E|movea.l|d1, a5
005160|move.l|a5, d0
005162|bne.b|$516a
005164|movea.l|$8e26.l, a5
00516A|move.l|a5, $8e1e.l
005170|move.l|$4(a5), $8e1a.l
005178|moveq|#$1, d0
00517A|movem.l|-$4(a6), a5
005180|unlk|a6
005182|rts|
005184|link.w|a6, #$fff8
005188|movem.l|a4-a5, (a7)
00518C|movea.l|$8e26.l, a5
005192|movea.l|$8e1e.l, a4
005198|cmpa.l|a4, a5
00519A|bne.b|$519e
00519C|suba.l|a4, a4
00519E|move.l|(a5), d0
0051A0|cmp.l|a4, d0
0051A2|beq.b|$51a8
0051A4|movea.l|(a5), a5
0051A6|bra.b|$519e
0051A8|move.l|a5, $8e1e.l
0051AE|move.l|$4(a5), $8e1a.l
0051B6|moveq|#$1, d0
0051B8|movem.l|-$8(a6), a4-a5
0051BE|unlk|a6
0051C0|rts|
0051C2|link.w|a6, #$fffc
0051C6|movem.l|d7, (a7)
0051CA|move.w|$a(a6), d7
0051CE|move.w|d7, d0
0051D0|neg.w|d0
0051D2|move.w|d0, -(a7)
0051D4|move.w|$8(a6), -(a7)
0051D8|jsr|$51ea.l
0051DE|addq.w|#$4, a7
0051E0|movem.l|-$4(a6), d7
0051E6|unlk|a6
0051E8|rts|
0051EA|link.w|a6, #$fff4
0051EE|movem.l|d6-d7/a5, (a7)
0051F2|move.w|$a(a6), d7
0051F6|movea.l|$8e1e.l, a0
0051FC|move.l|$8(a0), d0
005200|movea.l|d0, a5
005202|tst.w|d7
005204|bge.b|$521e
005206|move.w|d7, d0
005208|addq.w|#$1, d7
00520A|tst.w|d0
00520C|beq.b|$523c
00520E|movea.l|$8e1a.l, a0
005214|cmpa.l|$10(a0), a5
005218|beq.b|$523c
00521A|movea.l|(a5), a5
00521C|bra.b|$5206
00521E|move.w|d7, d0
005220|subq.w|#$1, d7
005222|tst.w|d0
005224|beq.b|$523c
005226|movea.l|$8e1a.l, a0
00522C|move.l|$4(a5), d0
005230|cmp.l|$10(a0), d0
005234|beq.b|$523c
005236|movea.l|$4(a5), a5
00523A|bra.b|$521e
00523C|movea.l|$8e1e.l, a0
005242|move.l|a5, $8(a0)
005246|movea.l|$8e1e.l, a0
00524C|ori.b|#$8, $1b(a0)
005252|clr.w|d6
005254|movea.l|$8e1e.l, a0
00525A|move.b|$19(a0), d1
00525E|ext.w|d1
005260|move.w|d6, d0
005262|cmp.w|d1, d0
005264|bge.b|$5284
005266|movea.l|$8e1e.l, a0
00526C|cmpa.l|$c(a0), a5
005270|beq.b|$52d0
005272|movea.l|$8e1a.l, a0
005278|cmpa.l|$10(a0), a5
00527C|beq.b|$5284
00527E|movea.l|(a5), a5
005280|addq.w|#$1, d6
005282|bra.b|$5254
005284|movea.l|$8e1e.l, a0
00528A|move.l|$8(a0), d0
00528E|movea.l|d0, a5
005290|movea.l|$8e1e.l, a0
005296|move.b|$19(a0), d0
00529A|ext.w|d0
00529C|ext.l|d0
00529E|divs.w|#$2, d0
0052A2|move.w|d0, d6
0052A4|move.w|d6, d0
0052A6|subq.w|#$1, d6
0052A8|tst.w|d0
0052AA|beq.b|$52bc
0052AC|movea.l|$8e1a.l, a0
0052B2|cmpa.l|$10(a0), a5
0052B6|beq.b|$52bc
0052B8|movea.l|(a5), a5
0052BA|bra.b|$52a4
0052BC|movea.l|$8e1e.l, a0
0052C2|move.l|a5, $c(a0)
0052C6|movea.l|$8e1e.l, a0
0052CC|clr.w|$10(a0)
0052D0|moveq|#$1, d0
0052D2|movem.l|-$c(a6), d6-d7/a5
0052D8|unlk|a6
0052DA|rts|
0052DC|link.w|a6, #$fff4
0052E0|movem.l|d7/a4-a5, (a7)
0052E4|move.l|$8e26.l, d0
0052EA|cmp.l|$8e1e.l, d0
0052F0|beq.b|$533c
0052F2|movea.l|$8e26.l, a5
0052F8|move.l|(a5), $8e26.l
0052FE|movea.l|$4(a5), a0
005302|subq.b|#$1, $14(a0)
005306|bne.b|$5330
005308|movea.l|$4(a5), a0
00530C|move.l|$c(a5), $4(a0)
005312|movea.l|$4(a5), a0
005316|move.w|$10(a5), $8(a0)
00531C|movea.l|$4(a5), a0
005320|move.l|$12(a5), $a(a0)
005326|movea.l|$4(a5), a0
00532A|move.w|$16(a5), $e(a0)
005330|move.l|a5, -(a7)
005332|jsr|$6144.l
005338|addq.w|#$4, a7
00533A|bra.b|$52e4
00533C|movea.l|$8e1e.l, a0
005342|tst.l|(a0)
005344|beq.b|$5396
005346|movea.l|$8e1e.l, a0
00534C|move.l|(a0), d0
00534E|movea.l|d0, a5
005350|movea.l|$8e1e.l, a0
005356|move.l|(a5), (a0)
005358|movea.l|$4(a5), a0
00535C|subq.b|#$1, $14(a0)
005360|bne.b|$538a
005362|movea.l|$4(a5), a0
005366|move.l|$c(a5), $4(a0)
00536C|movea.l|$4(a5), a0
005370|move.w|$10(a5), $8(a0)
005376|movea.l|$4(a5), a0
00537A|move.l|$12(a5), $a(a0)
005380|movea.l|$4(a5), a0
005384|move.w|$16(a5), $e(a0)
00538A|move.l|a5, -(a7)
00538C|jsr|$6144.l
005392|addq.w|#$4, a7
005394|bra.b|$533c
005396|movea.l|$8e1e.l, a0
00539C|move.l|$8(a0), d0
0053A0|movea.l|d0, a4
0053A2|movea.l|$8e1e.l, a0
0053A8|move.b|$18(a0), d0
0053AC|ext.w|d0
0053AE|move.w|d0, d7
0053B0|tst.w|d7
0053B2|beq.b|$53cc
0053B4|movea.l|$8e1a.l, a0
0053BA|move.l|$4(a4), d0
0053BE|cmp.l|$10(a0), d0
0053C2|beq.b|$53cc
0053C4|subq.w|#$1, d7
0053C6|movea.l|$4(a4), a4
0053CA|bra.b|$53b0
0053CC|movea.l|$8e1e.l, a0
0053D2|clr.b|$18(a0)
0053D6|move.w|$8ae6.l, d0
0053DC|subq.w|#$1, d0
0053DE|movea.l|$8e1e.l, a0
0053E4|move.b|d0, $19(a0)
0053E8|movea.l|$8e1e.l, a0
0053EE|move.l|a4, $8(a0)
0053F2|movea.l|$8e1e.l, a0
0053F8|ori.b|#$18, $1b(a0)
0053FE|moveq|#$1, d0
005400|movem.l|-$c(a6), d7/a4-a5
005406|unlk|a6
005408|rts|
00540A|link.w|a6, #$ffe4
00540E|movem.l|d5-d7/a3-a5, (a7)
005412|movea.l|$8e1e.l, a0
005418|cmpi.b|#$3, $19(a0)
00541E|bge.b|$5442
005420|movea.l|$8e1e.l, a0
005426|move.b|$19(a0), d0
00542A|ext.w|d0
00542C|move.w|d0, -(a7)
00542E|move.l|#$8b0e, -(a7)
005434|jsr|$19fc.l
00543A|addq.w|#$6, a7
00543C|clr.w|d0
00543E|bra.w|$55da
005442|moveq|#$1c, d0
005444|move.w|d0, -(a7)
005446|jsr|$612c.l
00544C|addq.w|#$2, a7
00544E|movea.l|d0, a5
005450|move.l|a5, d0
005452|bne.b|$5464
005454|move.l|#$8b2c, -(a7)
00545A|jsr|$19fc.l
005460|addq.w|#$4, a7
005462|bra.b|$543c
005464|movea.l|$8e1a.l, a0
00546A|addq.b|#$1, $14(a0)
00546E|move.l|$8e1a.l, $4(a5)
005476|movea.l|$8e1e.l, a0
00547C|move.l|$c(a0), d0
005480|move.l|d0, $c(a5)
005484|movea.l|$8e1e.l, a0
00548A|move.w|$10(a0), d0
00548E|move.w|d0, $10(a5)
005492|movea.l|$8e1e.l, a0
005498|move.l|$12(a0), d0
00549C|move.l|d0, $12(a5)
0054A0|movea.l|$8e1e.l, a0
0054A6|move.w|$16(a0), d0
0054AA|move.w|d0, $16(a5)
0054AE|clr.b|$1b(a5)
0054B2|clr.b|$1a(a5)
0054B6|movea.l|$8e1e.l, a0
0054BC|move.b|$19(a0), d0
0054C0|ext.w|d0
0054C2|subq.w|#$1, d0
0054C4|ext.l|d0
0054C6|divs.w|#$2, d0
0054CA|move.w|d0, d7
0054CC|movea.l|$8e1e.l, a0
0054D2|move.b|$19(a0), d0
0054D6|ext.w|d0
0054D8|subq.w|#$1, d0
0054DA|sub.w|d7, d0
0054DC|move.w|d0, d6
0054DE|movea.l|$8e1e.l, a0
0054E4|move.l|$8(a0), d0
0054E8|movea.l|d0, a4
0054EA|clr.w|d5
0054EC|movea.l|$8e1e.l, a0
0054F2|cmpa.l|$c(a0), a4
0054F6|beq.b|$54fe
0054F8|addq.w|#$1, d5
0054FA|movea.l|(a4), a4
0054FC|bra.b|$54ec
0054FE|movea.l|$8e1e.l, a0
005504|move.l|$8(a0), d0
005508|movea.l|d0, a4
00550A|cmp.w|d5, d7
00550C|blt.b|$554c
00550E|cmp.w|d5, d7
005510|bne.b|$5514
005512|movea.l|(a4), a4
005514|movea.l|$8e1e.l, a0
00551A|move.b|d7, $19(a0)
00551E|movea.l|$8e1e.l, a0
005524|move.l|(a0), d0
005526|move.l|d0, (a5)
005528|movea.l|$8e1e.l, a0
00552E|move.l|a5, (a0)
005530|movea.l|$8e1e.l, a0
005536|move.b|$18(a0), d1
00553A|ext.w|d1
00553C|move.w|d7, d0
00553E|add.w|d1, d0
005540|addq.w|#$1, d0
005542|move.b|d0, $18(a5)
005546|move.b|d6, $19(a5)
00554A|bra.b|$55b8
00554C|suba.l|a3, a3
00554E|move.l|$8e26.l, -$4(a6)
005556|move.l|-$4(a6), d0
00555A|cmp.l|$8e1e.l, d0
005560|beq.b|$5572
005562|movea.l|-$4(a6), a3
005566|movea.l|-$4(a6), a0
00556A|move.l|(a0), d0
00556C|move.l|d0, -$4(a6)
005570|bra.b|$5556
005572|move.l|a3, d0
005574|bne.b|$557e
005576|move.l|a5, $8e26.l
00557C|bra.b|$5580
00557E|move.l|a5, (a3)
005580|move.l|$8e1e.l, (a5)
005586|movea.l|$8e1e.l, a0
00558C|move.b|$18(a0), $18(a5)
005592|move.b|d7, $19(a5)
005596|addq.w|#$1, d7
005598|movea.l|$8e1e.l, a0
00559E|add.b|d7, $18(a0)
0055A2|movea.l|$8e1e.l, a0
0055A8|move.b|d6, $19(a0)
0055AC|move.w|d7, d0
0055AE|subq.w|#$1, d7
0055B0|tst.w|d0
0055B2|beq.b|$55b8
0055B4|movea.l|(a4), a4
0055B6|bra.b|$55ac
0055B8|movea.l|$8e1e.l, a0
0055BE|move.l|a4, $8(a0)
0055C2|move.l|a4, $8(a5)
0055C6|movea.l|$8e1e.l, a0
0055CC|ori.b|#$18, $1b(a0)
0055D2|ori.b|#$18, $1b(a5)
0055D8|moveq|#$1, d0
0055DA|movem.l|-$1c(a6), d5-d7/a3-a5
0055E0|unlk|a6
0055E2|rts|
0055E4|link.w|a6, #$fff4
0055E8|movem.l|d7/a4-a5, (a7)
0055EC|tst.w|$a(a6)
0055F0|bge.b|$560a
0055F2|move.w|$a(a6), d0
0055F6|neg.w|d0
0055F8|move.w|d0, -(a7)
0055FA|move.w|$8(a6), -(a7)
0055FE|jsr|$570c.l
005604|addq.w|#$4, a7
005606|bra.w|$5702
00560A|movea.l|$8e26.l, a0
005610|tst.l|(a0)
005612|bne.b|$5628
005614|move.l|#$8b49, -(a7)
00561A|jsr|$19fc.l
005620|addq.w|#$4, a7
005622|clr.w|d0
005624|bra.w|$5702
005628|movea.l|$8e1e.l, a0
00562E|move.l|(a0), d1
005630|movea.l|d1, a5
005632|move.l|a5, d0
005634|bne.b|$564a
005636|movea.l|$8e26.l, a5
00563C|move.l|(a5), d0
00563E|cmp.l|$8e1e.l, d0
005644|beq.b|$564a
005646|movea.l|(a5), a5
005648|bra.b|$563c
00564A|move.b|$19(a5), d0
00564E|ext.w|d0
005650|cmp.w|$a(a6), d0
005654|bgt.b|$565e
005656|move.l|#$8b59, -(a7)
00565C|bra.b|$561a
00565E|movea.l|$8e1e.l, a0
005664|move.l|(a0), d0
005666|cmp.l|a5, d0
005668|bne.b|$5694
00566A|movea.l|$8(a5), a4
00566E|clr.w|d7
005670|cmp.w|$a(a6), d7
005674|bge.b|$5686
005676|movea.l|$4(a5), a0
00567A|cmpa.l|$10(a0), a4
00567E|beq.b|$5686
005680|movea.l|(a4), a4
005682|addq.w|#$1, d7
005684|bra.b|$5670
005686|move.l|a4, $8(a5)
00568A|move.w|$a(a6), d0
00568E|add.b|d0, $18(a5)
005692|bra.b|$56d8
005694|movea.l|$8e1e.l, a0
00569A|move.l|$8(a0), d0
00569E|movea.l|d0, a4
0056A0|clr.w|d7
0056A2|cmp.w|$a(a6), d7
0056A6|bge.b|$56c0
0056A8|movea.l|$8e1a.l, a0
0056AE|move.l|$4(a4), d0
0056B2|cmp.l|$10(a0), d0
0056B6|beq.b|$56c0
0056B8|movea.l|$4(a4), a4
0056BC|addq.w|#$1, d7
0056BE|bra.b|$56a2
0056C0|movea.l|$8e1e.l, a0
0056C6|move.l|a4, $8(a0)
0056CA|movea.l|$8e1e.l, a0
0056D0|move.w|$a(a6), d0
0056D4|sub.b|d0, $18(a0)
0056D8|movea.l|$8e1e.l, a0
0056DE|move.w|$a(a6), d0
0056E2|add.b|d0, $19(a0)
0056E6|move.w|$a(a6), d0
0056EA|sub.b|d0, $19(a5)
0056EE|movea.l|$8e1e.l, a0
0056F4|ori.b|#$18, $1b(a0)
0056FA|ori.b|#$18, $1b(a5)
005700|moveq|#$1, d0
005702|movem.l|-$c(a6), d7/a4-a5
005708|unlk|a6
00570A|rts|
00570C|link.w|a6, #$fff4
005710|movem.l|d7/a4-a5, (a7)
005714|tst.w|$a(a6)
005718|bge.b|$5732
00571A|move.w|$a(a6), d0
00571E|neg.w|d0
005720|move.w|d0, -(a7)
005722|move.w|$8(a6), -(a7)
005726|jsr|$55e4.l
00572C|addq.w|#$4, a7
00572E|bra.w|$5830
005732|movea.l|$8e26.l, a0
005738|tst.l|(a0)
00573A|bne.b|$5750
00573C|move.l|#$8b6b, -(a7)
005742|jsr|$19fc.l
005748|addq.w|#$4, a7
00574A|clr.w|d0
00574C|bra.w|$5830
005750|movea.l|$8e1e.l, a0
005756|move.l|(a0), d1
005758|movea.l|d1, a5
00575A|move.l|a5, d0
00575C|bne.b|$5772
00575E|movea.l|$8e26.l, a5
005764|move.l|(a5), d0
005766|cmp.l|$8e1e.l, d0
00576C|beq.b|$5772
00576E|movea.l|(a5), a5
005770|bra.b|$5764
005772|movea.l|$8e1e.l, a0
005778|move.b|$19(a0), d0
00577C|ext.w|d0
00577E|cmp.w|$a(a6), d0
005782|bgt.b|$578c
005784|move.l|#$8b7b, -(a7)
00578A|bra.b|$5742
00578C|movea.l|$8e1e.l, a0
005792|move.l|(a0), d0
005794|cmp.l|a5, d0
005796|bne.b|$57c8
005798|movea.l|$8(a5), a4
00579C|clr.w|d7
00579E|cmp.w|$a(a6), d7
0057A2|bge.b|$57ba
0057A4|movea.l|$4(a5), a0
0057A8|move.l|$4(a4), d0
0057AC|cmp.l|$10(a0), d0
0057B0|beq.b|$57ba
0057B2|movea.l|$4(a4), a4
0057B6|addq.w|#$1, d7
0057B8|bra.b|$579e
0057BA|move.l|a4, $8(a5)
0057BE|move.w|$a(a6), d0
0057C2|sub.b|d0, $18(a5)
0057C6|bra.b|$5806
0057C8|movea.l|$8e1e.l, a0
0057CE|move.l|$8(a0), d0
0057D2|movea.l|d0, a4
0057D4|clr.w|d7
0057D6|cmp.w|$a(a6), d7
0057DA|bge.b|$57ee
0057DC|movea.l|$8e1a.l, a0
0057E2|cmpa.l|$10(a0), a4
0057E6|beq.b|$57ee
0057E8|movea.l|(a4), a4
0057EA|addq.w|#$1, d7
0057EC|bra.b|$57d6
0057EE|movea.l|$8e1e.l, a0
0057F4|move.l|a4, $8(a0)
0057F8|movea.l|$8e1e.l, a0
0057FE|move.w|$a(a6), d0
005802|add.b|d0, $18(a0)
005806|movea.l|$8e1e.l, a0
00580C|move.w|$a(a6), d0
005810|sub.b|d0, $19(a0)
005814|move.w|$a(a6), d0
005818|add.b|d0, $19(a5)
00581C|movea.l|$8e1e.l, a0
005822|ori.b|#$18, $1b(a0)
005828|ori.b|#$18, $1b(a5)
00582E|moveq|#$1, d0
005830|movem.l|-$c(a6), d7/a4-a5
005836|unlk|a6
005838|rts|
00583A|link.w|a6, #$fffc
00583E|movem.l|a5, (a7)
005842|movea.l|$8e26.l, a0
005848|tst.l|(a0)
00584A|bne.b|$5860
00584C|clr.w|-(a7)
00584E|clr.w|-(a7)
005850|jsr|$540a.l
005856|addq.w|#$4, a7
005858|tst.w|d0
00585A|bne.b|$5860
00585C|clr.l|d0
00585E|bra.b|$5878
005860|movea.l|$8e26.l, a5
005866|move.l|a5, d0
005868|beq.b|$5876
00586A|cmpa.l|$8e1e.l, a5
005870|bne.b|$5876
005872|movea.l|(a5), a5
005874|bra.b|$5866
005876|move.l|a5, d0
005878|movem.l|-$4(a6), a5
00587E|unlk|a6
005880|rts|
005882|link.w|a6, #$fff8
005886|movem.l|d7, (a7)
00588A|movea.l|$8e1e.l, a0
005890|move.l|$c(a0), d0
005894|move.l|d0, -$4(a6)
005898|moveq|#$ff, d7
00589A|addq.w|#$1, d7
00589C|moveq|#$1, d0
00589E|move.w|d0, -(a7)
0058A0|clr.w|-(a7)
0058A2|jsr|$132.l
0058A8|addq.w|#$4, a7
0058AA|tst.w|d0
0058AC|beq.w|$5934
0058B0|jsr|$5e0c.l
0058B6|tst.w|d0
0058B8|beq.b|$589a
0058BA|moveq|#$1, d0
0058BC|move.w|d0, -(a7)
0058BE|clr.w|-(a7)
0058C0|jsr|$5940.l
0058C6|addq.w|#$4, a7
0058C8|tst.w|d0
0058CA|beq.b|$5934
0058CC|movea.l|$8e1e.l, a0
0058D2|move.l|-$4(a6), d0
0058D6|cmp.l|$c(a0), d0
0058DA|bne.b|$590c
0058DC|movea.l|$8e1e.l, a0
0058E2|tst.w|$10(a0)
0058E6|beq.b|$590c
0058E8|moveq|#$1, d0
0058EA|move.w|d0, -(a7)
0058EC|clr.w|-(a7)
0058EE|jsr|$3b10.l
0058F4|addq.w|#$4, a7
0058F6|tst.w|d0
0058F8|beq.b|$5934
0058FA|moveq|#$1, d0
0058FC|move.w|d0, -(a7)
0058FE|clr.w|-(a7)
005900|jsr|$390c.l
005906|addq.w|#$4, a7
005908|tst.w|d0
00590A|beq.b|$5934
00590C|moveq|#$1, d0
00590E|move.w|d0, -(a7)
005910|clr.w|-(a7)
005912|jsr|$59ce.l
005918|addq.w|#$4, a7
00591A|tst.w|d0
00591C|beq.b|$5934
00591E|moveq|#$1, d0
005920|move.w|d0, -(a7)
005922|clr.w|-(a7)
005924|jsr|$1c8.l
00592A|addq.w|#$4, a7
00592C|tst.w|d0
00592E|beq.b|$5934
005930|moveq|#$1, d0
005932|bra.b|$5936
005934|clr.w|d0
005936|movem.l|-$8(a6), d7
00593C|unlk|a6
00593E|rts|
005940|link.w|a6, #$0
005944|tst.w|$a(a6)
005948|bge.b|$595e
00594A|move.w|$a(a6), d0
00594E|neg.w|d0
005950|move.w|d0, -(a7)
005952|move.w|$8(a6), -(a7)
005956|jsr|$59ce.l
00595C|bra.b|$59c8
00595E|moveq|#$1, d0
005960|move.w|d0, -(a7)
005962|clr.w|-(a7)
005964|jsr|$132.l
00596A|addq.w|#$4, a7
00596C|tst.w|d0
00596E|bne.b|$5974
005970|clr.w|d0
005972|bra.b|$59ca
005974|move.w|$a(a6), d0
005978|subq.w|#$1, $a(a6)
00597C|tst.w|d0
00597E|beq.b|$59bc
005980|jsr|$5e0c.l
005986|tst.w|d0
005988|bne.b|$599e
00598A|moveq|#$1, d0
00598C|move.w|d0, -(a7)
00598E|clr.w|-(a7)
005990|jsr|$132.l
005996|addq.w|#$4, a7
005998|tst.w|d0
00599A|bne.b|$5980
00599C|bra.b|$5970
00599E|jsr|$5e0c.l
0059A4|tst.w|d0
0059A6|beq.b|$5974
0059A8|moveq|#$1, d0
0059AA|move.w|d0, -(a7)
0059AC|clr.w|-(a7)
0059AE|jsr|$132.l
0059B4|addq.w|#$4, a7
0059B6|tst.w|d0
0059B8|bne.b|$599e
0059BA|bra.b|$5970
0059BC|moveq|#$1, d0
0059BE|move.w|d0, -(a7)
0059C0|clr.w|-(a7)
0059C2|jsr|$1ea.l
0059C8|addq.w|#$4, a7
0059CA|unlk|a6
0059CC|rts|
0059CE|link.w|a6, #$0
0059D2|tst.w|$a(a6)
0059D6|bge.b|$59ee
0059D8|move.w|$a(a6), d0
0059DC|neg.w|d0
0059DE|move.w|d0, -(a7)
0059E0|move.w|$8(a6), -(a7)
0059E4|jsr|$5940.l
0059EA|addq.w|#$4, a7
0059EC|bra.b|$5a3a
0059EE|move.w|$a(a6), d0
0059F2|subq.w|#$1, $a(a6)
0059F6|tst.w|d0
0059F8|beq.b|$5a38
0059FA|jsr|$5e0c.l
005A00|tst.w|d0
005A02|bne.b|$5a1a
005A04|moveq|#$1, d0
005A06|move.w|d0, -(a7)
005A08|clr.w|-(a7)
005A0A|jsr|$1ea.l
005A10|addq.w|#$4, a7
005A12|tst.w|d0
005A14|bne.b|$59fa
005A16|clr.w|d0
005A18|bra.b|$5a3a
005A1A|jsr|$5e0c.l
005A20|tst.w|d0
005A22|beq.b|$59ee
005A24|moveq|#$1, d0
005A26|move.w|d0, -(a7)
005A28|clr.w|-(a7)
005A2A|jsr|$1ea.l
005A30|addq.w|#$4, a7
005A32|tst.w|d0
005A34|bne.b|$5a1a
005A36|bra.b|$5a16
005A38|moveq|#$1, d0
005A3A|unlk|a6
005A3C|rts|
005A3E|link.w|a6, #$fffc
005A42|movem.l|d7, (a7)
005A46|tst.w|$a(a6)
005A4A|bge.b|$5a52
005A4C|clr.w|d0
005A4E|bra.w|$5af8
005A52|move.w|$a(a6), d0
005A56|subq.w|#$1, $a(a6)
005A5A|tst.w|d0
005A5C|beq.w|$5af6
005A60|jsr|$5e0c.l
005A66|tst.w|d0
005A68|bne.b|$5a7e
005A6A|moveq|#$1, d0
005A6C|move.w|d0, -(a7)
005A6E|clr.w|-(a7)
005A70|jsr|$1ea.l
005A76|addq.w|#$4, a7
005A78|tst.w|d0
005A7A|bne.b|$5a60
005A7C|bra.b|$5a4c
005A7E|jsr|$5e0c.l
005A84|tst.w|d0
005A86|beq.b|$5a52
005A88|movea.l|$8e1e.l, a0
005A8E|move.l|$c(a0), d0
005A92|movea.l|$8e1e.l, a1
005A98|movea.l|d0, a0
005A9A|adda.w|$10(a1), a0
005A9E|move.b|$c(a0), d0
005AA2|ext.w|d0
005AA4|andi.w|#$ff, d0
005AA8|move.w|d0, d7
005AAA|cmpi.w|#$61, d7
005AAE|blt.b|$5ae0
005AB0|cmpi.w|#$7a, d7
005AB4|bgt.b|$5ae0
005AB6|subi.w|#$20, d7
005ABA|movea.l|$8e1e.l, a0
005AC0|move.l|$c(a0), d0
005AC4|movea.l|$8e1e.l, a1
005ACA|movea.l|d0, a0
005ACC|adda.w|$10(a1), a0
005AD0|move.b|d7, $c(a0)
005AD4|moveq|#$8, d0
005AD6|move.w|d0, -(a7)
005AD8|jsr|$2636.l
005ADE|addq.w|#$2, a7
005AE0|moveq|#$1, d0
005AE2|move.w|d0, -(a7)
005AE4|clr.w|-(a7)
005AE6|jsr|$1ea.l
005AEC|addq.w|#$4, a7
005AEE|tst.w|d0
005AF0|bne.b|$5a7e
005AF2|bra.w|$5a4c
005AF6|moveq|#$1, d0
005AF8|movem.l|-$4(a6), d7
005AFE|unlk|a6
005B00|rts|
005B02|link.w|a6, #$fffc
005B06|movem.l|d7, (a7)
005B0A|tst.w|$a(a6)
005B0E|bge.b|$5b16
005B10|clr.w|d0
005B12|bra.w|$5bbc
005B16|move.w|$a(a6), d0
005B1A|subq.w|#$1, $a(a6)
005B1E|tst.w|d0
005B20|beq.w|$5bba
005B24|jsr|$5e0c.l
005B2A|tst.w|d0
005B2C|bne.b|$5b42
005B2E|moveq|#$1, d0
005B30|move.w|d0, -(a7)
005B32|clr.w|-(a7)
005B34|jsr|$1ea.l
005B3A|addq.w|#$4, a7
005B3C|tst.w|d0
005B3E|bne.b|$5b24
005B40|bra.b|$5b10
005B42|jsr|$5e0c.l
005B48|tst.w|d0
005B4A|beq.b|$5b16
005B4C|movea.l|$8e1e.l, a0
005B52|move.l|$c(a0), d0
005B56|movea.l|$8e1e.l, a1
005B5C|movea.l|d0, a0
005B5E|adda.w|$10(a1), a0
005B62|move.b|$c(a0), d0
005B66|ext.w|d0
005B68|andi.w|#$ff, d0
005B6C|move.w|d0, d7
005B6E|cmpi.w|#$41, d7
005B72|blt.b|$5ba4
005B74|cmpi.w|#$5a, d7
005B78|bgt.b|$5ba4
005B7A|addi.w|#$20, d7
005B7E|movea.l|$8e1e.l, a0
005B84|move.l|$c(a0), d0
005B88|movea.l|$8e1e.l, a1
005B8E|movea.l|d0, a0
005B90|adda.w|$10(a1), a0
005B94|move.b|d7, $c(a0)
005B98|moveq|#$8, d0
005B9A|move.w|d0, -(a7)
005B9C|jsr|$2636.l
005BA2|addq.w|#$2, a7
005BA4|moveq|#$1, d0
005BA6|move.w|d0, -(a7)
005BA8|clr.w|-(a7)
005BAA|jsr|$1ea.l
005BB0|addq.w|#$4, a7
005BB2|tst.w|d0
005BB4|bne.b|$5b42
005BB6|bra.w|$5b10
005BBA|moveq|#$1, d0
005BBC|movem.l|-$4(a6), d7
005BC2|unlk|a6
005BC4|rts|
005BC6|link.w|a6, #$fffc
005BCA|movem.l|d7, (a7)
005BCE|tst.w|$a(a6)
005BD2|bge.b|$5bda
005BD4|clr.w|d0
005BD6|bra.w|$5cbe
005BDA|move.w|$a(a6), d0
005BDE|subq.w|#$1, $a(a6)
005BE2|tst.w|d0
005BE4|beq.w|$5cbc
005BE8|jsr|$5e0c.l
005BEE|tst.w|d0
005BF0|bne.b|$5c06
005BF2|moveq|#$1, d0
005BF4|move.w|d0, -(a7)
005BF6|clr.w|-(a7)
005BF8|jsr|$1ea.l
005BFE|addq.w|#$4, a7
005C00|tst.w|d0
005C02|bne.b|$5be8
005C04|bra.b|$5bd4
005C06|jsr|$5e0c.l
005C0C|tst.w|d0
005C0E|beq.b|$5bda
005C10|movea.l|$8e1e.l, a0
005C16|move.l|$c(a0), d0
005C1A|movea.l|$8e1e.l, a1
005C20|movea.l|d0, a0
005C22|adda.w|$10(a1), a0
005C26|move.b|$c(a0), d0
005C2A|ext.w|d0
005C2C|andi.w|#$ff, d0
005C30|move.w|d0, d7
005C32|cmpi.w|#$61, d7
005C36|blt.b|$5c68
005C38|cmpi.w|#$7a, d7
005C3C|bgt.b|$5c68
005C3E|subi.w|#$20, d7
005C42|movea.l|$8e1e.l, a0
005C48|move.l|$c(a0), d0
005C4C|movea.l|$8e1e.l, a1
005C52|movea.l|d0, a0
005C54|adda.w|$10(a1), a0
005C58|move.b|d7, $c(a0)
005C5C|moveq|#$8, d0
005C5E|move.w|d0, -(a7)
005C60|jsr|$2636.l
005C66|addq.w|#$2, a7
005C68|moveq|#$1, d0
005C6A|move.w|d0, -(a7)
005C6C|clr.w|-(a7)
005C6E|jsr|$1ea.l
005C74|addq.w|#$4, a7
005C76|tst.w|d0
005C78|beq.w|$5bd4
005C7C|jsr|$5e0c.l
005C82|tst.w|d0
005C84|beq.w|$5bda
005C88|movea.l|$8e1e.l, a0
005C8E|move.l|$c(a0), d0
005C92|movea.l|$8e1e.l, a1
005C98|movea.l|d0, a0
005C9A|adda.w|$10(a1), a0
005C9E|move.b|$c(a0), d0
005CA2|ext.w|d0
005CA4|andi.w|#$ff, d0
005CA8|move.w|d0, d7
005CAA|cmpi.w|#$41, d7
005CAE|blt.b|$5c68
005CB0|cmpi.w|#$5a, d7
005CB4|bgt.b|$5c68
005CB6|addi.w|#$20, d7
005CBA|bra.b|$5c42
005CBC|moveq|#$1, d0
005CBE|movem.l|-$4(a6), d7
005CC4|unlk|a6
005CC6|rts|
005CC8|link.w|a6, #$fff4
005CCC|movem.l|d6-d7/a5, (a7)
005CD0|tst.w|$a(a6)
005CD4|bge.b|$5cdc
005CD6|clr.w|d0
005CD8|bra.w|$5d64
005CDC|movea.l|$8e1e.l, a0
005CE2|move.l|$c(a0), d0
005CE6|movea.l|d0, a5
005CE8|movea.l|$8e1e.l, a0
005CEE|move.w|$10(a0), d0
005CF2|move.w|d0, d6
005CF4|clr.w|d7
005CF6|move.w|$a(a6), d0
005CFA|subq.w|#$1, $a(a6)
005CFE|tst.w|d0
005D00|beq.b|$5d42
005D02|jsr|$5e0c.l
005D08|tst.w|d0
005D0A|bne.b|$5d22
005D0C|moveq|#$1, d0
005D0E|move.w|d0, -(a7)
005D10|clr.w|-(a7)
005D12|jsr|$1ea.l
005D18|addq.w|#$4, a7
005D1A|tst.w|d0
005D1C|beq.b|$5cd6
005D1E|addq.w|#$1, d7
005D20|bra.b|$5d02
005D22|jsr|$5e0c.l
005D28|tst.w|d0
005D2A|beq.b|$5cf6
005D2C|moveq|#$1, d0
005D2E|move.w|d0, -(a7)
005D30|clr.w|-(a7)
005D32|jsr|$1ea.l
005D38|addq.w|#$4, a7
005D3A|tst.w|d0
005D3C|beq.b|$5cd6
005D3E|addq.w|#$1, d7
005D40|bra.b|$5d22
005D42|movea.l|$8e1e.l, a0
005D48|move.l|a5, $c(a0)
005D4C|movea.l|$8e1e.l, a0
005D52|move.w|d6, $10(a0)
005D56|moveq|#$1, d0
005D58|move.w|d0, -(a7)
005D5A|move.w|d7, -(a7)
005D5C|jsr|$2a74.l
005D62|addq.w|#$4, a7
005D64|movem.l|-$c(a6), d6-d7/a5
005D6A|unlk|a6
005D6C|rts|
005D6E|link.w|a6, #$fffc
005D72|movem.l|d7, (a7)
005D76|tst.w|$a(a6)
005D7A|bge.b|$5d82
005D7C|clr.w|d0
005D7E|bra.w|$5e02
005D82|moveq|#$1, d0
005D84|move.w|d0, -(a7)
005D86|clr.w|-(a7)
005D88|jsr|$132.l
005D8E|addq.w|#$4, a7
005D90|tst.w|d0
005D92|beq.b|$5d7c
005D94|clr.w|d7
005D96|move.w|$a(a6), d0
005D9A|subq.w|#$1, $a(a6)
005D9E|tst.w|d0
005DA0|beq.b|$5de2
005DA2|jsr|$5e0c.l
005DA8|tst.w|d0
005DAA|bne.b|$5dc2
005DAC|moveq|#$1, d0
005DAE|move.w|d0, -(a7)
005DB0|clr.w|-(a7)
005DB2|jsr|$132.l
005DB8|addq.w|#$4, a7
005DBA|tst.w|d0
005DBC|beq.b|$5d7c
005DBE|addq.w|#$1, d7
005DC0|bra.b|$5da2
005DC2|jsr|$5e0c.l
005DC8|tst.w|d0
005DCA|beq.b|$5d96
005DCC|moveq|#$1, d0
005DCE|move.w|d0, -(a7)
005DD0|clr.w|-(a7)
005DD2|jsr|$132.l
005DD8|addq.w|#$4, a7
005DDA|tst.w|d0
005DDC|beq.b|$5d7c
005DDE|addq.w|#$1, d7
005DE0|bra.b|$5dc2
005DE2|moveq|#$1, d0
005DE4|move.w|d0, -(a7)
005DE6|clr.w|-(a7)
005DE8|jsr|$1ea.l
005DEE|addq.w|#$4, a7
005DF0|tst.w|d0
005DF2|beq.b|$5d7c
005DF4|moveq|#$1, d0
005DF6|move.w|d0, -(a7)
005DF8|move.w|d7, -(a7)
005DFA|jsr|$2a74.l
005E00|addq.w|#$4, a7
005E02|movem.l|-$4(a6), d7
005E08|unlk|a6
005E0A|rts|
005E0C|link.w|a6, #$fffc
005E10|movem.l|d7, (a7)
005E14|movea.l|$8e1e.l, a0
005E1A|movea.l|$c(a0), a1
005E1E|movea.l|$8e1e.l, a0
005E24|move.w|$10(a0), d0
005E28|cmp.w|$a(a1), d0
005E2C|beq.b|$5e8a
005E2E|movea.l|$8e1e.l, a0
005E34|move.l|$c(a0), d0
005E38|movea.l|$8e1e.l, a1
005E3E|movea.l|d0, a0
005E40|adda.w|$10(a1), a0
005E44|move.b|$c(a0), d0
005E48|ext.w|d0
005E4A|andi.w|#$ff, d0
005E4E|move.w|d0, d7
005E50|cmpi.w|#$61, d7
005E54|blt.b|$5e60
005E56|cmpi.w|#$7a, d7
005E5A|bgt.b|$5e60
005E5C|moveq|#$1, d0
005E5E|bra.b|$5e8c
005E60|cmpi.w|#$41, d7
005E64|blt.b|$5e6c
005E66|cmpi.w|#$5a, d7
005E6A|ble.b|$5e5c
005E6C|cmpi.w|#$30, d7
005E70|blt.b|$5e78
005E72|cmpi.w|#$39, d7
005E76|ble.b|$5e5c
005E78|cmpi.w|#$24, d7
005E7C|beq.b|$5e5c
005E7E|cmpi.w|#$5f, d7
005E82|beq.b|$5e5c
005E84|cmpi.w|#$5c, d7
005E88|beq.b|$5e5c
005E8A|clr.w|d0
005E8C|movem.l|-$4(a6), d7
005E92|unlk|a6
005E94|rts|
005E96|link.w|a6, #$fff8
005E9A|movem.l|d6-d7, (a7)
005E9E|move.l|$4(a6), d0
005EA2|subi.l|#$0, d0
005EA8|move.l|d0, d7
005EAA|moveq|#$15, d6
005EAC|tst.l|d7
005EAE|beq.b|$5ed0
005EB0|movea.w|d6, a0
005EB2|adda.l|#$8ba0, a0
005EB8|move.l|d7, d0
005EBA|andi.l|#$f, d0
005EC0|movea.l|d0, a1
005EC2|adda.l|#$8b8e, a1
005EC8|move.b|(a1), (a0)
005ECA|asr.l|#$4, d7
005ECC|subq.w|#$1, d6
005ECE|bra.b|$5eac
005ED0|clr.w|d6
005ED2|movea.w|d6, a0
005ED4|adda.l|#$8ba0, a0
005EDA|tst.b|(a0)
005EDC|beq.b|$5f02
005EDE|move.w|d6, d0
005EE0|addq.w|#$1, d6
005EE2|movea.w|d0, a0
005EE4|adda.l|#$8ba0, a0
005EEA|move.b|(a0), d0
005EEC|ext.w|d0
005EEE|move.w|d0, -(a7)
005EF0|moveq|#$2, d0
005EF2|move.w|d0, -(a7)
005EF4|moveq|#$3, d0
005EF6|move.w|d0, -(a7)
005EF8|jsr|$7614.l
005EFE|addq.w|#$6, a7
005F00|bra.b|$5ed2
005F02|moveq|#$1, d0
005F04|move.w|d0, -(a7)
005F06|jsr|$6b0e.l
005F0C|addq.w|#$2, a7
005F0E|movem.l|-$8(a6), d6-d7
005F14|unlk|a6
005F16|rts|
005F18|link.w|a6, #$fff0
005F1C|movem.l|d5-d7/a5, (a7)
005F20|movea.l|$8(a6), a5
005F24|clr.w|d5
005F26|clr.w|d7
005F28|move.b|(a5), d0
005F2A|ext.w|d0
005F2C|move.w|d0, d6
005F2E|cmpi.w|#$20, d0
005F32|beq.b|$5f3a
005F34|cmpi.w|#$9, d6
005F38|bne.b|$5f3e
005F3A|addq.l|#$1, a5
005F3C|bra.b|$5f28
005F3E|cmpi.w|#$2d, d6
005F42|bne.b|$5f48
005F44|moveq|#$1, d5
005F46|bra.b|$5f4e
005F48|cmpi.w|#$2b, d6
005F4C|bne.b|$5f50
005F4E|addq.l|#$1, a5
005F50|move.b|(a5)+, d0
005F52|ext.w|d0
005F54|move.w|d0, d6
005F56|cmpi.w|#$30, d0
005F5A|blt.b|$5f74
005F5C|cmpi.w|#$39, d6
005F60|bgt.b|$5f74
005F62|move.w|d6, d1
005F64|subi.w|#$30, d1
005F68|move.w|d7, d0
005F6A|muls.w|#$a, d0
005F6E|sub.w|d1, d0
005F70|move.w|d0, d7
005F72|bra.b|$5f50
005F74|tst.w|d5
005F76|bne.b|$5f7e
005F78|move.w|d7, d0
005F7A|neg.w|d0
005F7C|move.w|d0, d7
005F7E|move.w|d7, d0
005F80|movem.l|-$10(a6), d5-d7/a5
005F86|unlk|a6
005F88|rts|
005F8A|link.w|a6, #$fff0
005F8E|movem.l|d7/a3-a5, (a7)
005F92|move.l|$8(a6), d7
005F96|addq.l|#$8, d7
005F98|cmpi.l|#$ffffe0, d7
005F9E|bhi.w|$6026
005FA2|cmpi.l|#$800, d7
005FA8|bcc.b|$5fb0
005FAA|move.l|#$800, d7
005FB0|move.l|d7, -(a7)
005FB2|jsr|$6eb0.l
005FB8|addq.w|#$4, a7
005FBA|movea.l|d0, a5
005FBC|cmpi.l|#$ffffffff, d0
005FC2|beq.b|$6026
005FC4|tst.l|$8bdc.l
005FCA|bne.b|$5fde
005FCC|movea.l|a5, a3
005FCE|move.l|a3, d0
005FD0|move.l|d0, $8bbe.l
005FD6|move.l|d0, $8bba.l
005FDC|bra.b|$6006
005FDE|move.l|$8bdc.l, d0
005FE4|cmp.l|a5, d0
005FE6|bne.b|$5ff2
005FE8|subq.l|#$8, a5
005FEA|addq.l|#$8, d7
005FEC|movea.l|$4(a5), a3
005FF0|bra.b|$6006
005FF2|movea.l|$8bdc.l, a4
005FF8|subq.l|#$8, a4
005FFA|movea.l|a4, a0
005FFC|move.l|$4(a0), d0
006000|movea.l|d0, a3
006002|move.l|a5, $4(a4)
006006|move.l|d7, d0
006008|subq.l|#$8, d0
00600A|ori.w|#$1, d0
00600E|move.l|d0, (a5)
006010|move.l|d7, d0
006012|add.l|a5, d0
006014|move.l|d0, $8bdc.l
00601A|movea.l|d0, a4
00601C|subq.l|#$8, a4
00601E|movea.l|a4, a0
006020|clr.l|(a0)
006022|move.l|a3, $4(a4)
006026|movem.l|-$10(a6), d7/a3-a5
00602C|unlk|a6
00602E|rts|
006030|link.w|a6, #$fff0
006034|movem.l|d6-d7/a4-a5, (a7)
006038|clr.l|d7
00603A|move.l|$8(a6), d0
00603E|addq.l|#$6, d0
006040|subq.l|#$1, d0
006042|andi.w|#$fffe, d0
006046|move.l|d0, d6
006048|cmp.l|$8(a6), d6
00604C|bcc.b|$6054
00604E|clr.l|d0
006050|bra.w|$6122
006054|suba.l|a4, a4
006056|movea.l|$8bba.l, a5
00605C|move.l|a5, d0
00605E|beq.b|$60dc
006060|move.l|(a5), d0
006062|move.l|d0, d7
006064|andi.l|#$1, d0
00606A|beq.b|$60be
00606C|move.l|a4, d0
00606E|beq.b|$607e
006070|move.l|d7, d0
006072|andi.w|#$fffe, d0
006076|add.l|d0, (a4)
006078|move.l|(a4), d0
00607A|move.l|d0, d7
00607C|movea.l|a4, a5
00607E|movea.l|a5, a4
006080|cmp.l|d7, d6
006082|bcc.b|$60c0
006084|sub.l|d6, d7
006086|move.l|d7, d0
006088|cmpi.l|#$4, d0
00608E|bcc.b|$609a
006090|move.l|(a5), d0
006092|andi.w|#$fffe, d0
006096|move.l|d0, (a5)
006098|bra.b|$60ae
00609A|move.l|d6, (a5)
00609C|move.l|d6, d0
00609E|add.l|a5, d0
0060A0|move.l|d0, $8bba.l
0060A6|movea.l|$8bba.l, a0
0060AC|move.l|d7, (a0)
0060AE|move.l|a5, d0
0060B0|move.l|d0, -(a7)
0060B2|move.w|#$4, d0
0060B6|ext.l|d0
0060B8|add.l|d0, (a7)
0060BA|move.l|(a7)+, d0
0060BC|bra.b|$6122
0060BE|suba.l|a4, a4
0060C0|tst.l|d7
0060C2|beq.b|$60d0
0060C4|move.l|d7, d0
0060C6|andi.w|#$fffe, d0
0060CA|add.l|a5, d0
0060CC|movea.l|d0, a5
0060CE|bra.b|$60d4
0060D0|movea.l|$4(a5), a5
0060D4|cmpa.l|$8bba.l, a5
0060DA|bne.b|$6060
0060DC|move.l|a4, d0
0060DE|beq.b|$60e6
0060E0|move.l|a4, $8bba.l
0060E6|addq.w|#$1, $8bc2.l
0060EC|move.w|$8bc2.l, d0
0060F2|cmpi.w|#$2, d0
0060F6|bcs.b|$6102
0060F8|subq.w|#$1, $8bc2.l
0060FE|bra.w|$604e
006102|move.l|d6, -(a7)
006104|jsr|$5f8a.l
00610A|addq.w|#$4, a7
00610C|move.l|$8(a6), -(a7)
006110|jsr|$6030.l
006116|addq.w|#$4, a7
006118|movea.l|d0, a5
00611A|subq.w|#$1, $8bc2.l
006120|move.l|a5, d0
006122|movem.l|-$10(a6), d6-d7/a4-a5
006128|unlk|a6
00612A|rts|
00612C|link.w|a6, #$0
006130|clr.l|d0
006132|move.w|$8(a6), d0
006136|move.l|d0, -(a7)
006138|jsr|$6030.l
00613E|addq.w|#$4, a7
006140|unlk|a6
006142|rts|
006144|link.w|a6, #$fff8
006148|movem.l|d7/a5, (a7)
00614C|move.l|$8(a6), d0
006150|move.l|d0, -(a7)
006152|move.w|#$4, d0
006156|ext.l|d0
006158|sub.l|d0, (a7)
00615A|move.l|(a7)+, d0
00615C|movea.l|d0, a5
00615E|tst.l|(a5)
006160|bne.b|$619a
006162|clr.w|d7
006164|movea.w|d7, a0
006166|adda.l|#$8bc4, a0
00616C|tst.b|(a0)
00616E|beq.b|$6194
006170|move.w|d7, d0
006172|addq.w|#$1, d7
006174|movea.w|d0, a0
006176|adda.l|#$8bc4, a0
00617C|move.b|(a0), d0
00617E|ext.w|d0
006180|move.w|d0, -(a7)
006182|moveq|#$2, d0
006184|move.w|d0, -(a7)
006186|moveq|#$3, d0
006188|move.w|d0, -(a7)
00618A|jsr|$7614.l
006190|addq.w|#$6, a7
006192|bra.b|$6164
006194|jsr|$6b0e.l
00619A|ori.l|#$1, (a5)
0061A0|movem.l|-$8(a6), d7/a5
0061A6|unlk|a6
0061A8|rts|
0061AA|link.w|a6, #$fff8
0061AE|movem.l|a4-a5, (a7)
0061B2|movea.l|$c(a6), a5
0061B6|movea.l|$8(a6), a4
0061BA|tst.b|(a4)+
0061BC|bne.b|$61ba
0061BE|subq.l|#$1, a4
0061C0|move.b|(a5)+, (a4)+
0061C2|bne.b|$61c0
0061C4|move.l|$8(a6), d0
0061C8|movem.l|-$8(a6), a4-a5
0061CE|unlk|a6
0061D0|rts|
0061D2|link.w|a6, #$fff8
0061D6|movem.l|a4-a5, (a7)
0061DA|movea.l|$8(a6), a5
0061DE|movea.l|$c(a6), a4
0061E2|clr.w|d1
0061E4|move.b|(a4)+, d1
0061E6|clr.w|d0
0061E8|move.b|(a5), d0
0061EA|cmp.w|d1, d0
0061EC|bne.b|$61f6
0061EE|tst.b|(a5)+
0061F0|bne.b|$61e2
0061F2|clr.w|d0
0061F4|bra.b|$6200
0061F6|clr.w|d1
0061F8|move.b|-(a4), d1
0061FA|clr.w|d0
0061FC|move.b|(a5), d0
0061FE|sub.w|d1, d0
006200|movem.l|-$8(a6), a4-a5
006206|unlk|a6
006208|rts|
00620A|link.w|a6, #$fff8
00620E|movem.l|a4-a5, (a7)
006212|movea.l|$c(a6), a5
006216|movea.l|$8(a6), a4
00621A|move.b|(a5)+, (a4)+
00621C|bne.b|$621a
00621E|move.l|$8(a6), d0
006222|movem.l|-$8(a6), a4-a5
006228|unlk|a6
00622A|rts|
00622C|link.w|a6, #$fff8
006230|movem.l|a4-a5, (a7)
006234|movea.l|$8(a6), a5
006238|movea.l|a5, a4
00623A|tst.b|(a5)+
00623C|bne.b|$623a
00623E|move.l|a5, d0
006240|sub.l|a4, d0
006242|subq.w|#$1, d0
006244|movem.l|-$8(a6), a4-a5
00624A|unlk|a6
00624C|rts|
00624E|link.w|a6, #$fff8
006252|movem.l|a4-a5, (a7)
006256|move.l|$8(a6), $8be8.l
00625E|move.l|#$8c05, -(a7)
006264|jsr|$7ebc.l
00626A|addq.w|#$4, a7
00626C|move.l|d0, $8be0.l
006272|bne.b|$627e
006274|move.l|#$8c0b, $8be0.l
00627E|move.l|#$8c13, -(a7)
006284|jsr|$7ebc.l
00628A|addq.w|#$4, a7
00628C|movea.l|d0, a5
00628E|move.l|a5, d0
006290|bne.b|$6298
006292|movea.l|#$8c18, a5
006298|moveq|#$4, d0
00629A|move.w|d0, -(a7)
00629C|move.l|$8be0.l, -(a7)
0062A2|move.l|a5, -(a7)
0062A4|jsr|$7f08.l
0062AA|lea.l|$a(a7), a7
0062AE|movea.l|d0, a4
0062B0|move.l|a4, d0
0062B2|beq.b|$62ce
0062B4|move.l|$812c.l, -(a7)
0062BA|move.l|#$8be0, -(a7)
0062C0|move.l|a4, -(a7)
0062C2|jsr|$6f50.l
0062C8|lea.l|$c(a7), a7
0062CC|bra.b|$62e6
0062CE|moveq|#$a, d0
0062D0|move.w|d0, -(a7)
0062D2|move.l|#$8bf0, -(a7)
0062D8|moveq|#$2, d0
0062DA|move.w|d0, -(a7)
0062DC|jsr|$7356.l
0062E2|addq.w|#$8, a7
0062E4|moveq|#$ff, d0
0062E6|movem.l|-$8(a6), a4-a5
0062EC|unlk|a6
0062EE|rts|
0062F0|link.w|a6, #$fff8
0062F4|movem.l|d7/a5, (a7)
0062F8|movea.l|$8(a6), a5
0062FC|addq.w|#$1, $c(a5)
006300|ble.b|$630e
006302|move.l|a5, -(a7)
006304|movea.l|$e(a5), a0
006308|jsr|(a0)
00630A|addq.w|#$4, a7
00630C|bra.b|$6316
00630E|movea.l|(a5), a0
006310|addq.l|#$1, (a5)
006312|clr.w|d0
006314|move.b|(a0), d0
006316|move.w|d0, d7
006318|cmpi.w|#$d, d0
00631C|bne.b|$632a
00631E|move.b|$16(a5), d0
006322|ext.w|d0
006324|andi.w|#$8, d0
006328|bne.b|$62fc
00632A|move.w|d7, d0
00632C|movem.l|-$8(a6), d7/a5
006332|unlk|a6
006334|rts|
006336|link.w|a6, #$fff8
00633A|movem.l|d7/a5, (a7)
00633E|move.w|$8(a6), d7
006342|movea.l|$a(a6), a5
006346|cmpi.w|#$a, d7
00634A|bne.b|$6366
00634C|move.b|$16(a5), d0
006350|ext.w|d0
006352|andi.w|#$8, d0
006356|beq.b|$6366
006358|move.l|a5, -(a7)
00635A|moveq|#$d, d0
00635C|move.w|d0, -(a7)
00635E|jsr|$6336.l
006364|addq.w|#$6, a7
006366|subq.w|#$1, $c(a5)
00636A|bge.b|$637a
00636C|move.l|a5, -(a7)
00636E|move.w|d7, -(a7)
006370|movea.l|$12(a5), a0
006374|jsr|(a0)
006376|addq.w|#$6, a7
006378|bra.b|$6382
00637A|movea.l|(a5), a0
00637C|addq.l|#$1, (a5)
00637E|move.w|d7, d0
006380|move.b|d0, (a0)
006382|movem.l|-$8(a6), d7/a5
006388|unlk|a6
00638A|rts|
00638C|link.w|a6, #$fffc
006390|movem.l|a5, (a7)
006394|movea.l|#$8c28, a5
00639A|cmpa.l|#$8c78, a5
0063A0|bcc.b|$63d4
0063A2|tst.l|(a5)
0063A4|beq.b|$63b4
0063A6|movea.l|(a5), a0
0063A8|move.b|$16(a0), d0
0063AC|ext.w|d0
0063AE|andi.w|#$1, d0
0063B2|bne.b|$63d0
0063B4|moveq|#$ff, d0
0063B6|move.w|d0, -(a7)
0063B8|move.l|(a5), -(a7)
0063BA|move.l|$c(a6), -(a7)
0063BE|move.l|$8(a6), -(a7)
0063C2|jsr|$63e0.l
0063C8|lea.l|$e(a7), a7
0063CC|move.l|d0, (a5)
0063CE|bra.b|$63d6
0063D0|addq.l|#$4, a5
0063D2|bra.b|$639a
0063D4|clr.l|d0
0063D6|movem.l|-$4(a6), a5
0063DC|unlk|a6
0063DE|rts|
0063E0|link.w|a6, #$ffe8
0063E4|movem.l|d5-d7/a5, (a7)
0063E8|movea.l|$10(a6), a5
0063EC|move.w|$14(a6), d7
0063F0|moveq|#$1, d6
0063F2|clr.w|-$2(a6)
0063F6|clr.w|-$4(a6)
0063FA|moveq|#$1, d0
0063FC|move.w|d0, -$6(a6)
006400|movea.l|$c(a6), a0
006404|addq.l|#$1, $c(a6)
006408|move.b|(a0), d5
00640A|moveq|#$72, d0
00640C|move.b|d0, -$8(a6)
006410|move.b|d5, d0
006412|ext.w|d0
006414|cmpi.w|#$72, d0
006418|bne.w|$652e
00641C|clr.w|d6
00641E|moveq|#$77, d0
006420|move.b|d0, -$8(a6)
006424|movea.l|$c(a6), a0
006428|move.b|(a0), d5
00642A|beq.b|$6458
00642C|move.b|d5, d0
00642E|ext.w|d0
006430|cmpi.w|#$62, d0
006434|bne.w|$6552
006438|clr.w|-$6(a6)
00643C|addq.l|#$1, $c(a6)
006440|movea.l|$c(a6), a0
006444|move.b|(a0), d5
006446|beq.b|$6458
006448|move.b|d5, d0
00644A|ext.w|d0
00644C|cmpi.w|#$62, d0
006450|bne.w|$6570
006454|clr.w|-$6(a6)
006458|tst.w|d7
00645A|bge.b|$6472
00645C|tst.w|-$2(a6)
006460|bne.b|$6472
006462|move.w|d6, -(a7)
006464|move.l|$8(a6), -(a7)
006468|jsr|$6d04.l
00646E|addq.w|#$6, a7
006470|move.w|d0, d7
006472|tst.w|d7
006474|bge.b|$64b6
006476|tst.w|-$2(a6)
00647A|bne.b|$6482
00647C|tst.w|-$4(a6)
006480|beq.b|$64b6
006482|move.w|#$1b6, -(a7)
006486|move.l|$8(a6), -(a7)
00648A|jsr|$6b76.l
006490|addq.w|#$6, a7
006492|move.w|d0, d7
006494|blt.b|$64b6
006496|cmpi.w|#$1, d6
00649A|beq.b|$64b6
00649C|move.w|d7, -(a7)
00649E|jsr|$6b26.l
0064A4|addq.w|#$2, a7
0064A6|move.w|d6, -(a7)
0064A8|move.l|$8(a6), -(a7)
0064AC|jsr|$6d04.l
0064B2|addq.w|#$6, a7
0064B4|move.w|d0, d7
0064B6|tst.w|d7
0064B8|blt.w|$6570
0064BC|tst.w|-$4(a6)
0064C0|beq.b|$64d2
0064C2|moveq|#$2, d0
0064C4|move.w|d0, -(a7)
0064C6|clr.l|-(a7)
0064C8|move.w|d7, -(a7)
0064CA|jsr|$6cd8.l
0064D0|addq.w|#$8, a7
0064D2|move.l|a5, d0
0064D4|bne.b|$64f4
0064D6|moveq|#$1a, d0
0064D8|move.w|d0, -(a7)
0064DA|jsr|$612c.l
0064E0|addq.w|#$2, a7
0064E2|movea.l|d0, a5
0064E4|move.l|a5, d0
0064E6|bne.b|$64f4
0064E8|move.w|d7, -(a7)
0064EA|jsr|$6b26.l
0064F0|addq.w|#$2, a7
0064F2|bra.b|$6570
0064F4|moveq|#$1, d0
0064F6|move.b|d0, $16(a5)
0064FA|tst.w|-$6(a6)
0064FE|beq.b|$6506
006500|ori.b|#$8, $16(a5)
006506|clr.l|d0
006508|move.l|d0, $4(a5)
00650C|move.l|d0, (a5)
00650E|move.l|d0, $8(a5)
006512|clr.w|$c(a5)
006516|move.l|#$6682, $e(a5)
00651E|move.l|#$66ac, $12(a5)
006526|move.b|d7, $17(a5)
00652A|move.l|a5, d0
00652C|bra.b|$6572
00652E|move.b|d5, d0
006530|ext.w|d0
006532|cmpi.w|#$77, d0
006536|bne.b|$6540
006538|addq.w|#$1, -$2(a6)
00653C|bra.w|$6424
006540|move.b|d5, d0
006542|ext.w|d0
006544|cmpi.w|#$61, d0
006548|bne.b|$6570
00654A|addq.w|#$1, -$4(a6)
00654E|bra.w|$6424
006552|move.b|d5, d0
006554|ext.w|d0
006556|cmpi.w|#$2b, d0
00655A|beq.b|$656a
00655C|move.b|-$8(a6), d1
006560|ext.w|d1
006562|move.b|d5, d0
006564|ext.w|d0
006566|cmp.w|d1, d0
006568|bne.b|$6570
00656A|moveq|#$2, d6
00656C|bra.w|$643c
006570|clr.l|d0
006572|movem.l|-$18(a6), d5-d7/a5
006578|unlk|a6
00657A|rts|
00657C|link.w|a6, #$fff8
006580|movem.l|d7/a5, (a7)
006584|movea.l|$8(a6), a5
006588|tst.l|$8(a5)
00658C|bne.b|$65da
00658E|move.b|$16(a5), d0
006592|ext.w|d0
006594|andi.w|#$2, d0
006598|bne.b|$65c8
00659A|move.b|$17(a5), d0
00659E|ext.w|d0
0065A0|move.w|d0, -(a7)
0065A2|jsr|$6cb8.l
0065A8|addq.w|#$2, a7
0065AA|move.w|d0, d7
0065AC|beq.b|$65b6
0065AE|cmpa.l|#$8c92, a5
0065B4|bne.b|$65c8
0065B6|move.w|#$200, -(a7)
0065BA|jsr|$612c.l
0065C0|addq.w|#$2, a7
0065C2|move.l|d0, $8(a5)
0065C6|bne.b|$65da
0065C8|move.l|#$68d2, $e(a5)
0065D0|move.l|#$69a2, $12(a5)
0065D8|bra.b|$6638
0065DA|move.b|$16(a5), d0
0065DE|ext.w|d0
0065E0|andi.w|#$2, d0
0065E4|bne.b|$6608
0065E6|tst.w|d7
0065E8|beq.b|$6608
0065EA|cmpa.l|#$8c92, a5
0065F0|bne.b|$6608
0065F2|move.l|#$680c, $e(a5)
0065FA|move.l|#$6a1e, $12(a5)
006602|move.l|$8(a5), d0
006606|bra.b|$662e
006608|move.l|#$680c, $e(a5)
006610|move.l|#$6956, $12(a5)
006618|move.b|$17(a5), d0
00661C|ext.w|d0
00661E|move.w|d0, -(a7)
006620|jsr|$6642.l
006626|addq.w|#$2, a7
006628|ext.l|d0
00662A|add.l|$8(a5), d0
00662E|move.l|d0, (a5)
006630|move.l|d0, $4(a5)
006634|clr.w|$c(a5)
006638|movem.l|-$8(a6), d7/a5
00663E|unlk|a6
006640|rts|
006642|link.w|a6, #$fffc
006646|movem.l|d7, (a7)
00664A|moveq|#$1, d0
00664C|move.w|d0, -(a7)
00664E|clr.l|-(a7)
006650|move.w|$8(a6), -(a7)
006654|jsr|$6cd8.l
00665A|addq.w|#$8, a7
00665C|move.l|d0, d7
00665E|cmpi.l|#$ffffffff, d0
006664|bne.b|$666a
006666|clr.w|d0
006668|bra.b|$6678
00666A|move.w|d7, d0
00666C|andi.l|#$ffff, d0
006672|divu.w|#$200, d0
006676|swap|d0
006678|movem.l|-$4(a6), d7
00667E|unlk|a6
006680|rts|
006682|link.w|a6, #$fffc
006686|movem.l|a5, (a7)
00668A|movea.l|$8(a6), a5
00668E|move.l|a5, -(a7)
006690|jsr|$657c.l
006696|addq.w|#$4, a7
006698|move.l|a5, -(a7)
00669A|movea.l|$e(a5), a0
00669E|jsr|(a0)
0066A0|addq.w|#$4, a7
0066A2|movem.l|-$4(a6), a5
0066A8|unlk|a6
0066AA|rts|
0066AC|link.w|a6, #$fff8
0066B0|movem.l|d7/a5, (a7)
0066B4|move.w|$8(a6), d7
0066B8|movea.l|$a(a6), a5
0066BC|move.l|a5, -(a7)
0066BE|jsr|$657c.l
0066C4|addq.w|#$4, a7
0066C6|move.l|a5, -(a7)
0066C8|move.w|d7, -(a7)
0066CA|movea.l|$12(a5), a0
0066CE|jsr|(a0)
0066D0|addq.w|#$6, a7
0066D2|movem.l|-$8(a6), d7/a5
0066D8|unlk|a6
0066DA|rts|
0066DC|link.w|a6, #$fffc
0066E0|movem.l|a5, (a7)
0066E4|movea.l|#$8c74, a5
0066EA|cmpa.l|#$8c28, a5
0066F0|bcs.b|$6704
0066F2|tst.l|(a5)
0066F4|beq.b|$6700
0066F6|move.l|(a5), -(a7)
0066F8|jsr|$670e.l
0066FE|addq.w|#$4, a7
006700|subq.l|#$4, a5
006702|bra.b|$66ea
006704|movem.l|-$4(a6), a5
00670A|unlk|a6
00670C|rts|
00670E|link.w|a6, #$fff8
006712|movem.l|d7/a5, (a7)
006716|movea.l|$8(a6), a5
00671A|move.b|$16(a5), d0
00671E|ext.w|d0
006720|andi.w|#$1, d0
006724|bne.b|$672a
006726|moveq|#$ff, d0
006728|bra.b|$676a
00672A|move.l|a5, -(a7)
00672C|jsr|$6774.l
006732|addq.w|#$4, a7
006734|move.w|d0, d7
006736|move.b|$17(a5), d0
00673A|ext.w|d0
00673C|move.w|d0, -(a7)
00673E|jsr|$6b26.l
006744|addq.w|#$2, a7
006746|tst.l|$8(a5)
00674A|beq.b|$6764
00674C|move.b|$16(a5), d0
006750|ext.w|d0
006752|andi.w|#$2, d0
006756|bne.b|$6764
006758|move.l|$8(a5), -(a7)
00675C|jsr|$6144.l
006762|addq.w|#$4, a7
006764|clr.b|$16(a5)
006768|move.w|d7, d0
00676A|movem.l|-$8(a6), d7/a5
006770|unlk|a6
006772|rts|
006774|link.w|a6, #$fff8
006778|movem.l|d7/a5, (a7)
00677C|movea.l|$8(a6), a5
006780|clr.w|$c(a5)
006784|clr.w|$812a.l
00678A|move.b|$16(a5), d0
00678E|ext.w|d0
006790|andi.w|#$80, d0
006794|bne.b|$6800
006796|move.l|(a5), d0
006798|sub.l|$4(a5), d0
00679C|move.w|d0, d7
00679E|ble.b|$67ce
0067A0|move.w|d7, -(a7)
0067A2|move.l|$4(a5), -(a7)
0067A6|move.b|$17(a5), d0
0067AA|ext.w|d0
0067AC|move.w|d0, -(a7)
0067AE|jsr|$7356.l
0067B4|addq.w|#$8, a7
0067B6|move.w|d0, d1
0067B8|move.w|d7, d0
0067BA|cmp.w|d1, d0
0067BC|beq.b|$67ce
0067BE|move.w|$812a.l, d0
0067C4|ext.l|d0
0067C6|cmpi.l|#$20, d0
0067CC|bne.b|$67fa
0067CE|tst.w|d7
0067D0|blt.b|$67f6
0067D2|move.l|$8(a5), d0
0067D6|move.l|d0, -(a7)
0067D8|move.w|#$200, d0
0067DC|ext.l|d0
0067DE|add.l|d0, (a7)
0067E0|move.l|(a7)+, d0
0067E2|cmp.l|(a5), d0
0067E4|bne.b|$67f2
0067E6|move.l|$8(a5), d0
0067EA|move.l|d0, (a5)
0067EC|move.l|d0, $4(a5)
0067F0|bra.b|$67f6
0067F2|move.l|(a5), $4(a5)
0067F6|clr.w|d0
0067F8|bra.b|$6802
0067FA|ori.b|#$80, $16(a5)
006800|moveq|#$ff, d0
006802|movem.l|-$8(a6), d7/a5
006808|unlk|a6
00680A|rts|
00680C|link.w|a6, #$fffc
006810|movem.l|a5, (a7)
006814|movea.l|$8(a6), a5
006818|move.l|a5, -(a7)
00681A|jsr|$6774.l
006820|addq.w|#$4, a7
006822|tst.w|d0
006824|beq.b|$682c
006826|moveq|#$ff, d0
006828|bra.w|$68c8
00682C|cmpi.l|#$6a1e, $8ca4.l
006836|bne.b|$6846
006838|move.l|#$8c92, -(a7)
00683E|jsr|$6774.l
006844|addq.w|#$4, a7
006846|clr.w|$812a.l
00684C|move.l|$8(a5), d0
006850|move.l|d0, -(a7)
006852|move.w|#$200, d0
006856|ext.l|d0
006858|add.l|d0, (a7)
00685A|move.l|(a7)+, d0
00685C|sub.l|$4(a5), d0
006860|move.w|d0, -(a7)
006862|move.l|$4(a5), -(a7)
006866|move.b|$17(a5), d0
00686A|ext.w|d0
00686C|move.w|d0, -(a7)
00686E|jsr|$6d90.l
006874|addq.w|#$8, a7
006876|neg.w|d0
006878|move.w|d0, $c(a5)
00687C|cmpi.w|#$1, d0
006880|bne.b|$689e
006882|move.w|$812a.l, d0
006888|ext.l|d0
00688A|cmpi.l|#$20, d0
006890|beq.b|$6898
006892|ori.b|#$80, $16(a5)
006898|clr.w|$c(a5)
00689C|bra.b|$6826
00689E|tst.w|$c(a5)
0068A2|bne.b|$68ae
0068A4|ori.b|#$40, $16(a5)
0068AA|bra.w|$6826
0068AE|move.w|$c(a5), d0
0068B2|addq.w|#$1, $c(a5)
0068B6|movea.l|$4(a5), a0
0068BA|suba.w|d0, a0
0068BC|move.l|a0, $4(a5)
0068C0|movea.l|(a5), a0
0068C2|addq.l|#$1, (a5)
0068C4|clr.w|d0
0068C6|move.b|(a0), d0
0068C8|movem.l|-$4(a6), a5
0068CE|unlk|a6
0068D0|rts|
0068D2|link.w|a6, #$fffa
0068D6|movem.l|a5, (a7)
0068DA|movea.l|$8(a6), a5
0068DE|cmpi.l|#$6a1e, $8ca4.l
0068E8|bne.b|$68f8
0068EA|move.l|#$8c92, -(a7)
0068F0|jsr|$6774.l
0068F6|addq.w|#$4, a7
0068F8|clr.w|$c(a5)
0068FC|clr.w|$812a.l
006902|moveq|#$1, d0
006904|move.w|d0, -(a7)
006906|pea.l|-$2(a6)
00690A|move.b|$17(a5), d0
00690E|ext.w|d0
006910|move.w|d0, -(a7)
006912|jsr|$6d90.l
006918|addq.w|#$8, a7
00691A|cmpi.w|#$ffff, d0
00691E|beq.b|$692c
006920|tst.w|d0
006922|beq.b|$6944
006924|clr.w|d0
006926|move.b|-$2(a6), d0
00692A|bra.b|$694c
00692C|move.w|$812a.l, d0
006932|ext.l|d0
006934|cmpi.l|#$20, d0
00693A|beq.b|$694a
00693C|ori.b|#$80, $16(a5)
006942|bra.b|$694a
006944|ori.b|#$40, $16(a5)
00694A|moveq|#$ff, d0
00694C|movem.l|-$6(a6), a5
006952|unlk|a6
006954|rts|
006956|link.w|a6, #$fffc
00695A|movem.l|a5, (a7)
00695E|movea.l|$a(a6), a5
006962|move.l|a5, -(a7)
006964|jsr|$6a80.l
00696A|addq.w|#$4, a7
00696C|tst.w|d0
00696E|beq.b|$6974
006970|moveq|#$ff, d0
006972|bra.b|$6998
006974|move.l|$8(a5), d0
006978|move.l|d0, -(a7)
00697A|move.w|#$200, d0
00697E|ext.l|d0
006980|add.l|d0, (a7)
006982|move.l|(a7)+, d0
006984|sub.l|$4(a5), d0
006988|subq.w|#$1, d0
00698A|move.w|d0, $c(a5)
00698E|movea.l|(a5), a0
006990|addq.l|#$1, (a5)
006992|move.w|$8(a6), d0
006996|move.b|d0, (a0)
006998|movem.l|-$4(a6), a5
00699E|unlk|a6
0069A0|rts|
0069A2|link.w|a6, #$fff6
0069A6|movem.l|d7/a5, (a7)
0069AA|move.w|$8(a6), d7
0069AE|movea.l|$a(a6), a5
0069B2|move.b|d7, -$2(a6)
0069B6|clr.w|$c(a5)
0069BA|clr.w|$812a.l
0069C0|move.b|$16(a5), d0
0069C4|ext.w|d0
0069C6|andi.w|#$80, d0
0069CA|bne.b|$6a12
0069CC|move.l|a5, -(a7)
0069CE|jsr|$6a80.l
0069D4|addq.w|#$4, a7
0069D6|tst.w|d0
0069D8|bne.b|$6a12
0069DA|moveq|#$1, d0
0069DC|move.w|d0, -(a7)
0069DE|pea.l|-$2(a6)
0069E2|move.b|$17(a5), d0
0069E6|ext.w|d0
0069E8|move.w|d0, -(a7)
0069EA|jsr|$7356.l
0069F0|addq.w|#$8, a7
0069F2|cmpi.w|#$1, d0
0069F6|bne.b|$69fc
0069F8|move.w|d7, d0
0069FA|bra.b|$6a14
0069FC|move.w|$812a.l, d0
006A02|ext.l|d0
006A04|cmpi.l|#$20, d0
006A0A|beq.b|$6a12
006A0C|ori.b|#$80, $16(a5)
006A12|moveq|#$ff, d0
006A14|movem.l|-$a(a6), d7/a5
006A1A|unlk|a6
006A1C|rts|
006A1E|link.w|a6, #$fffc
006A22|movem.l|a5, (a7)
006A26|movea.l|$a(a6), a5
006A2A|clr.w|$c(a5)
006A2E|move.l|$8(a5), d0
006A32|move.l|d0, -(a7)
006A34|move.w|#$200, d0
006A38|ext.l|d0
006A3A|add.l|d0, (a7)
006A3C|move.l|(a7)+, d0
006A3E|cmp.l|(a5), d0
006A40|bne.b|$6a50
006A42|move.l|a5, -(a7)
006A44|jsr|$6774.l
006A4A|addq.w|#$4, a7
006A4C|tst.w|d0
006A4E|bne.b|$6a6e
006A50|movea.l|(a5), a0
006A52|addq.l|#$1, (a5)
006A54|move.w|$8(a6), d0
006A58|move.b|d0, (a0)
006A5A|cmpi.w|#$a, d0
006A5E|bne.b|$6a72
006A60|move.l|a5, -(a7)
006A62|jsr|$6774.l
006A68|addq.w|#$4, a7
006A6A|tst.w|d0
006A6C|beq.b|$6a72
006A6E|moveq|#$ff, d0
006A70|bra.b|$6a76
006A72|move.w|$8(a6), d0
006A76|movem.l|-$4(a6), a5
006A7C|unlk|a6
006A7E|rts|
006A80|link.w|a6, #$fffc
006A84|movem.l|a5, (a7)
006A88|movea.l|$8(a6), a5
006A8C|move.b|$16(a5), d0
006A90|ext.w|d0
006A92|andi.w|#$4, d0
006A96|beq.b|$6aa2
006A98|move.l|a5, -(a7)
006A9A|movea.l|$e(a5), a0
006A9E|jsr|(a0)
006AA0|addq.w|#$4, a7
006AA2|move.l|$4(a5), d0
006AA6|cmp.l|(a5), d0
006AA8|bhi.b|$6ab6
006AAA|move.l|a5, -(a7)
006AAC|jsr|$6774.l
006AB2|addq.w|#$4, a7
006AB4|bra.b|$6aea
006AB6|moveq|#$1, d0
006AB8|move.w|d0, -(a7)
006ABA|move.l|(a5), d0
006ABC|sub.l|$4(a5), d0
006AC0|ext.l|d0
006AC2|move.l|d0, -(a7)
006AC4|move.b|$17(a5), d0
006AC8|ext.w|d0
006ACA|move.w|d0, -(a7)
006ACC|jsr|$6cd8.l
006AD2|addq.w|#$8, a7
006AD4|cmpi.l|#$ffffffff, d0
006ADA|bne.b|$6ae0
006ADC|moveq|#$ff, d0
006ADE|bra.b|$6aea
006AE0|move.l|(a5), $4(a5)
006AE4|clr.w|$c(a5)
006AE8|clr.w|d0
006AEA|movem.l|-$4(a6), a5
006AF0|unlk|a6
006AF2|rts|
006AF4|link.w|a6, #$0
006AF8|jsr|$66dc.l
006AFE|move.w|$8(a6), -(a7)
006B02|jsr|$6b0e.l
006B08|addq.w|#$2, a7
006B0A|unlk|a6
006B0C|rts|
006B0E|link.w|a6, #$0
006B12|move.w|$8(a6), -(a7)
006B16|moveq|#$4c, d0
006B18|move.w|d0, -(a7)
006B1A|jsr|$7604.l
006B20|addq.w|#$4, a7
006B22|unlk|a6
006B24|rts|
006B26|link.w|a6, #$0
006B2A|cmpi.w|#$5, $8(a6)
006B30|bgt.b|$6b44
006B32|move.w|$8(a6), -(a7)
006B36|jsr|$7386.l
006B3C|addq.w|#$2, a7
006B3E|cmpi.w|#$43, d0
006B42|beq.b|$6b70
006B44|moveq|#$3f, d0
006B46|move.w|d0, -(a7)
006B48|move.w|$8(a6), -(a7)
006B4C|jsr|$73e0.l
006B52|addq.w|#$4, a7
006B54|move.w|$8(a6), -(a7)
006B58|moveq|#$3e, d0
006B5A|move.w|d0, -(a7)
006B5C|jsr|$7604.l
006B62|addq.w|#$4, a7
006B64|move.l|d0, -(a7)
006B66|jsr|$7482.l
006B6C|addq.w|#$4, a7
006B6E|bra.b|$6b72
006B70|clr.w|d0
006B72|unlk|a6
006B74|rts|
006B76|link.w|a6, #$ffde
006B7A|movem.l|d7, (a7)
006B7E|clr.w|-(a7)
006B80|move.l|$8(a6), -(a7)
006B84|moveq|#$3c, d0
006B86|move.w|d0, -(a7)
006B88|jsr|$7604.l
006B8E|addq.w|#$8, a7
006B90|move.w|d0, d7
006B92|bge.b|$6bd8
006B94|cmpi.w|#$fffd, d7
006B98|blt.b|$6bae
006B9A|cmpi.w|#$ffff, d7
006B9E|bgt.b|$6bae
006BA0|move.w|d7, -(a7)
006BA2|jsr|$7416.l
006BA8|addq.w|#$2, a7
006BAA|move.w|d0, d7
006BAC|bra.b|$6be6
006BAE|pea.l|-$1e(a6)
006BB2|move.l|$8(a6), -(a7)
006BB6|jsr|$71bc.l
006BBC|addq.w|#$8, a7
006BBE|tst.w|d0
006BC0|blt.b|$6be6
006BC2|clr.w|-(a7)
006BC4|move.l|$8(a6), -(a7)
006BC8|moveq|#$3c, d0
006BCA|move.w|d0, -(a7)
006BCC|jsr|$7604.l
006BD2|addq.w|#$8, a7
006BD4|move.w|d0, d7
006BD6|blt.b|$6be6
006BD8|moveq|#$46, d0
006BDA|move.w|d0, -(a7)
006BDC|move.w|d7, -(a7)
006BDE|jsr|$73e0.l
006BE4|addq.w|#$4, a7
006BE6|move.w|d7, d0
006BE8|ext.l|d0
006BEA|move.l|d0, -(a7)
006BEC|jsr|$7482.l
006BF2|addq.w|#$4, a7
006BF4|movem.l|-$22(a6), d7
006BFA|unlk|a6
006BFC|rts|
006BFE|link.w|a6, #$fffc
006C02|movem.l|d7, (a7)
006C06|move.w|$8(a6), -(a7)
006C0A|moveq|#$45, d0
006C0C|move.w|d0, -(a7)
006C0E|jsr|$7604.l
006C14|addq.w|#$4, a7
006C16|move.w|d0, d7
006C18|bge.b|$6c2a
006C1A|move.w|d7, d0
006C1C|ext.l|d0
006C1E|move.l|d0, -(a7)
006C20|jsr|$7482.l
006C26|addq.w|#$4, a7
006C28|bra.b|$6c4c
006C2A|move.w|$8(a6), -(a7)
006C2E|jsr|$7386.l
006C34|addq.w|#$2, a7
006C36|move.w|d0, $8(a6)
006C3A|blt.b|$6c4a
006C3C|move.w|$8(a6), -(a7)
006C40|move.w|d7, -(a7)
006C42|jsr|$73e0.l
006C48|addq.w|#$4, a7
006C4A|move.w|d7, d0
006C4C|movem.l|-$4(a6), d7
006C52|unlk|a6
006C54|rts|
006C56|link.w|a6, #$fffc
006C5A|movem.l|d7, (a7)
006C5E|move.w|$8(a6), -(a7)
006C62|move.w|$a(a6), -(a7)
006C66|moveq|#$46, d1
006C68|move.w|d1, -(a7)
006C6A|jsr|$7604.l
006C70|addq.w|#$6, a7
006C72|move.w|d0, d7
006C74|tst.w|d0
006C76|bne.b|$6ca0
006C78|move.w|$8(a6), -(a7)
006C7C|jsr|$7386.l
006C82|addq.w|#$2, a7
006C84|move.w|d0, $8(a6)
006C88|blt.b|$6ca0
006C8A|move.w|$8(a6), -(a7)
006C8E|move.w|$a(a6), -(a7)
006C92|jsr|$73e0.l
006C98|addq.w|#$4, a7
006C9A|move.w|$a(a6), d0
006C9E|bra.b|$6cae
006CA0|move.w|d7, d0
006CA2|ext.l|d0
006CA4|move.l|d0, -(a7)
006CA6|jsr|$7482.l
006CAC|addq.w|#$4, a7
006CAE|movem.l|-$4(a6), d7
006CB4|unlk|a6
006CB6|rts|
006CB8|link.w|a6, #$0
006CBC|move.w|$8(a6), -(a7)
006CC0|jsr|$7386.l
006CC6|addq.w|#$2, a7
006CC8|cmpi.w|#$43, d0
006CCC|bne.b|$6cd2
006CCE|moveq|#$1, d0
006CD0|bra.b|$6cd4
006CD2|clr.w|d0
006CD4|unlk|a6
006CD6|rts|
006CD8|link.w|a6, #$0
006CDC|move.w|$e(a6), -(a7)
006CE0|move.w|$8(a6), -(a7)
006CE4|move.l|$a(a6), -(a7)
006CE8|moveq|#$42, d0
006CEA|move.w|d0, -(a7)
006CEC|jsr|$7604.l
006CF2|lea.l|$a(a7), a7
006CF6|move.l|d0, -(a7)
006CF8|jsr|$7482.l
006CFE|addq.w|#$4, a7
006D00|unlk|a6
006D02|rts|
006D04|link.w|a6, #$ffde
006D08|movem.l|d7, (a7)
006D0C|move.w|$c(a6), -(a7)
006D10|move.l|$8(a6), -(a7)
006D14|moveq|#$3d, d0
006D16|move.w|d0, -(a7)
006D18|jsr|$7604.l
006D1E|addq.w|#$8, a7
006D20|move.w|d0, d7
006D22|bge.b|$6d6a
006D24|cmpi.w|#$fffd, d7
006D28|blt.b|$6d3e
006D2A|cmpi.w|#$ffff, d7
006D2E|bgt.b|$6d3e
006D30|move.w|d7, -(a7)
006D32|jsr|$7416.l
006D38|addq.w|#$2, a7
006D3A|move.w|d0, d7
006D3C|bra.b|$6d78
006D3E|pea.l|-$1e(a6)
006D42|move.l|$8(a6), -(a7)
006D46|jsr|$71bc.l
006D4C|addq.w|#$8, a7
006D4E|tst.w|d0
006D50|blt.b|$6d78
006D52|move.w|$c(a6), -(a7)
006D56|move.l|$8(a6), -(a7)
006D5A|moveq|#$3d, d0
006D5C|move.w|d0, -(a7)
006D5E|jsr|$7604.l
006D64|addq.w|#$8, a7
006D66|move.w|d0, d7
006D68|blt.b|$6d78
006D6A|moveq|#$46, d0
006D6C|move.w|d0, -(a7)
006D6E|move.w|d7, -(a7)
006D70|jsr|$73e0.l
006D76|addq.w|#$4, a7
006D78|move.w|d7, d0
006D7A|ext.l|d0
006D7C|move.l|d0, -(a7)
006D7E|jsr|$7482.l
006D84|addq.w|#$4, a7
006D86|movem.l|-$22(a6), d7
006D8C|unlk|a6
006D8E|rts|
006D90|link.w|a6, #$fff0
006D94|movem.l|d5-d7/a5, (a7)
006D98|move.w|$8(a6), -(a7)
006D9C|jsr|$7386.l
006DA2|addq.w|#$2, a7
006DA4|cmpi.w|#$43, d0
006DA8|bne.w|$6e7e
006DAC|clr.w|d6
006DAE|move.b|$928b.l, d0
006DB4|ext.w|d0
006DB6|move.w|d0, d7
006DB8|move.b|$928a.l, d0
006DBE|ext.w|d0
006DC0|ext.l|d0
006DC2|addi.l|#$928a, d0
006DC8|movea.l|d0, a5
006DCA|subq.w|#$1, $e(a6)
006DCE|blt.w|$6e66
006DD2|subq.w|#$1, d7
006DD4|bge.b|$6e42
006DD6|moveq|#$51, d0
006DD8|move.b|d0, $928a.l
006DDE|clr.b|$928b.l
006DE4|move.l|#$928a, -(a7)
006DEA|moveq|#$a, d0
006DEC|move.w|d0, -(a7)
006DEE|jsr|$7604.l
006DF4|addq.w|#$6, a7
006DF6|move.w|d0, d7
006DF8|bge.b|$6e02
006DFA|move.w|d7, d0
006DFC|ext.l|d0
006DFE|bra.w|$6e9c
006E02|moveq|#$a, d0
006E04|move.w|d0, -(a7)
006E06|moveq|#$2, d0
006E08|move.w|d0, -(a7)
006E0A|moveq|#$3, d0
006E0C|move.w|d0, -(a7)
006E0E|jsr|$7614.l
006E14|addq.w|#$6, a7
006E16|moveq|#$2, d0
006E18|move.b|d0, $928a.l
006E1E|move.b|$928b.l, d0
006E24|ext.w|d0
006E26|move.w|d0, d7
006E28|move.b|$928a.l, d0
006E2E|ext.w|d0
006E30|ext.l|d0
006E32|addi.l|#$928a, d0
006E38|movea.l|d0, a5
006E3A|movea.w|d7, a0
006E3C|adda.l|a5, a0
006E3E|moveq|#$a, d0
006E40|move.b|d0, (a0)
006E42|move.b|(a5)+, d0
006E44|ext.w|d0
006E46|move.w|d0, d5
006E48|cmpi.w|#$1a, d5
006E4C|bne.b|$6e52
006E4E|clr.w|d7
006E50|bra.b|$6e66
006E52|movea.l|$a(a6), a0
006E56|addq.l|#$1, $a(a6)
006E5A|move.b|d5, (a0)
006E5C|addq.w|#$1, d6
006E5E|cmpi.w|#$a, d5
006E62|bne.w|$6dca
006E66|move.l|a5, d0
006E68|subi.l|#$928a, d0
006E6E|move.b|d0, $928a.l
006E74|move.b|d7, $928b.l
006E7A|move.w|d6, d0
006E7C|bra.b|$6ea6
006E7E|move.l|$a(a6), -(a7)
006E82|move.w|$e(a6), d0
006E86|ext.l|d0
006E88|move.l|d0, -(a7)
006E8A|move.w|$8(a6), -(a7)
006E8E|moveq|#$3f, d0
006E90|move.w|d0, -(a7)
006E92|jsr|$7604.l
006E98|lea.l|$c(a7), a7
006E9C|move.l|d0, -(a7)
006E9E|jsr|$7482.l
006EA4|addq.w|#$4, a7
006EA6|movem.l|-$10(a6), d5-d7/a5
006EAC|unlk|a6
006EAE|rts|
006EB0|link.w|a6, #$fff8
006EB4|movem.l|d6-d7, (a7)
006EB8|move.l|$8(a6), d7
006EBC|tst.l|d7
006EBE|bge.b|$6ec8
006EC0|move.l|#$ffffffff, d0
006EC6|bra.b|$6efc
006EC8|tst.l|d7
006ECA|bne.b|$6ed4
006ECC|move.l|$ffffff04.l, d0
006ED2|bra.b|$6efc
006ED4|addq.l|#$1, d7
006ED6|move.l|d7, d0
006ED8|andi.w|#$fffe, d0
006EDC|move.l|d0, d7
006EDE|move.l|d7, -(a7)
006EE0|moveq|#$48, d0
006EE2|move.w|d0, -(a7)
006EE4|jsr|$7604.l
006EEA|addq.w|#$6, a7
006EEC|move.l|d0, d6
006EEE|beq.b|$6ec0
006EF0|move.l|d7, d0
006EF2|add.l|d6, d0
006EF4|move.l|d0, $ffffff04.l
006EFA|move.l|d6, d0
006EFC|movem.l|-$8(a6), d6-d7
006F02|unlk|a6
006F04|rts|
006F06|link.w|a6, #$0
006F0A|move.w|$8(a6), d0
006F0E|ext.l|d0
006F10|move.l|d0, -(a7)
006F12|jsr|$6eb0.l
006F18|addq.w|#$4, a7
006F1A|unlk|a6
006F1C|rts|
006F1E|link.w|a6, #$fff4
006F22|movem.l|d7/a4-a5, (a7)
006F26|movea.l|$8(a6), a5
006F2A|movea.l|$c(a6), a4
006F2E|move.b|(a4)+, d0
006F30|ext.w|d0
006F32|move.w|d0, d7
006F34|beq.b|$6f44
006F36|move.b|(a5)+, d1
006F38|ext.w|d1
006F3A|move.w|d7, d0
006F3C|cmp.w|d1, d0
006F3E|beq.b|$6f2e
006F40|clr.w|d0
006F42|bra.b|$6f46
006F44|moveq|#$1, d0
006F46|movem.l|-$c(a6), d7/a4-a5
006F4C|unlk|a6
006F4E|rts|
006F50|link.w|a6, #$ffc2
006F54|movem.l|d6-d7/a3-a5, (a7)
006F58|move.l|$8cd4.l, -(a7)
006F5E|jsr|$622c.l
006F64|addq.w|#$4, a7
006F66|addi.w|#$87, d0
006F6A|move.w|d0, d7
006F6C|tst.l|$10(a6)
006F70|beq.b|$6f9a
006F72|movea.l|$10(a6), a3
006F76|movea.l|(a3), a5
006F78|move.l|a5, d0
006F7A|beq.b|$6f9a
006F7C|move.l|#$8cc6, -(a7)
006F82|move.l|a5, -(a7)
006F84|jsr|$6f1e.l
006F8A|addq.w|#$8, a7
006F8C|tst.w|d0
006F8E|bne.b|$6f96
006F90|addq.w|#$1, d7
006F92|tst.b|(a5)+
006F94|bne.b|$6f90
006F96|addq.l|#$4, a3
006F98|bra.b|$6f76
006F9A|movea.l|$c(a6), a3
006F9E|movea.l|(a3), a5
006FA0|move.l|a5, d0
006FA2|beq.b|$6fae
006FA4|addq.w|#$1, d7
006FA6|tst.b|(a5)+
006FA8|bne.b|$6fa4
006FAA|addq.l|#$4, a3
006FAC|bra.b|$6f9e
006FAE|move.w|d7, d0
006FB0|andi.w|#$1, d0
006FB4|add.w|d0, d7
006FB6|move.w|d7, d0
006FB8|ext.l|d0
006FBA|move.l|d0, -(a7)
006FBC|moveq|#$48, d0
006FBE|move.w|d0, -(a7)
006FC0|jsr|$7604.l
006FC6|addq.w|#$6, a7
006FC8|movea.l|d0, a4
006FCA|move.l|d0, -$4(a6)
006FCE|bne.b|$6fd6
006FD0|moveq|#$ff, d0
006FD2|bra.w|$7122
006FD6|tst.l|$10(a6)
006FDA|beq.b|$7002
006FDC|movea.l|$10(a6), a3
006FE0|movea.l|(a3), a5
006FE2|move.l|a5, d0
006FE4|beq.b|$7002
006FE6|move.l|#$8cc6, -(a7)
006FEC|move.l|a5, -(a7)
006FEE|jsr|$6f1e.l
006FF4|addq.w|#$8, a7
006FF6|tst.w|d0
006FF8|bne.b|$6ffe
006FFA|move.b|(a5)+, (a4)+
006FFC|bne.b|$6ffa
006FFE|addq.l|#$4, a3
007000|bra.b|$6fe0
007002|movea.l|#$8cc6, a5
007008|move.b|(a5)+, (a4)+
00700A|bne.b|$7008
00700C|subq.l|#$1, a4
00700E|movea.l|$8cd4.l, a5
007014|move.b|(a5)+, d0
007016|ext.w|d0
007018|move.w|d0, d6
00701A|beq.b|$7020
00701C|move.b|d6, (a4)+
00701E|bra.b|$7014
007020|move.b|d6, (a4)+
007022|move.l|a4, -$c(a6)
007026|movea.l|$c(a6), a3
00702A|movea.l|(a3), a5
00702C|move.l|a5, d0
00702E|beq.b|$7038
007030|move.b|(a5)+, (a4)+
007032|bne.b|$7030
007034|addq.l|#$4, a3
007036|bra.b|$702a
007038|clr.b|(a4)+
00703A|move.l|a4, d0
00703C|andi.l|#$1, d0
007042|beq.b|$7046
007044|addq.l|#$1, a4
007046|move.l|a4, -$8(a6)
00704A|moveq|#$7f, d0
00704C|move.b|d0, (a4)+
00704E|movea.l|-$c(a6), a5
007052|tst.b|(a5)+
007054|bne.b|$7052
007056|tst.b|(a5)
007058|beq.b|$7084
00705A|move.l|-$8(a6), d0
00705E|move.l|d0, -(a7)
007060|move.w|#$7f, d0
007064|ext.l|d0
007066|add.l|d0, (a7)
007068|move.l|(a7)+, d0
00706A|cmp.l|a4, d0
00706C|bls.b|$7084
00706E|tst.b|(a5)
007070|beq.b|$7076
007072|move.b|(a5)+, (a4)+
007074|bra.b|$705a
007076|addq.l|#$1, a5
007078|movea.l|a5, a0
00707A|tst.b|(a0)
00707C|beq.b|$7084
00707E|moveq|#$20, d0
007080|move.b|d0, (a4)+
007082|bra.b|$705a
007084|move.l|-$8(a6), d0
007088|move.l|d0, -(a7)
00708A|move.w|#$80, d0
00708E|ext.l|d0
007090|add.l|d0, (a7)
007092|move.l|(a7)+, d0
007094|cmp.l|a4, d0
007096|bls.b|$709c
007098|clr.b|(a4)+
00709A|bra.b|$7084
00709C|clr.w|-(a7)
00709E|jsr|$712c.l
0070A4|addq.w|#$2, a7
0070A6|move.l|-$4(a6), -(a7)
0070AA|move.l|-$8(a6), -(a7)
0070AE|move.l|$8(a6), -(a7)
0070B2|clr.w|-(a7)
0070B4|moveq|#$4b, d0
0070B6|move.w|d0, -(a7)
0070B8|jsr|$7604.l
0070BE|lea.l|$10(a7), a7
0070C2|move.w|d0, d7
0070C4|bge.b|$70f8
0070C6|pea.l|-$2a(a6)
0070CA|move.l|$8(a6), -(a7)
0070CE|jsr|$71bc.l
0070D4|addq.w|#$8, a7
0070D6|tst.w|d0
0070D8|blt.b|$70f8
0070DA|move.l|-$4(a6), -(a7)
0070DE|move.l|-$8(a6), -(a7)
0070E2|move.l|$8(a6), -(a7)
0070E6|clr.w|-(a7)
0070E8|moveq|#$4b, d0
0070EA|move.w|d0, -(a7)
0070EC|jsr|$7604.l
0070F2|lea.l|$10(a7), a7
0070F6|move.w|d0, d7
0070F8|moveq|#$1, d0
0070FA|move.w|d0, -(a7)
0070FC|jsr|$712c.l
007102|addq.w|#$2, a7
007104|move.l|-$4(a6), -(a7)
007108|moveq|#$49, d0
00710A|move.w|d0, -(a7)
00710C|jsr|$7604.l
007112|addq.w|#$6, a7
007114|move.w|d7, d0
007116|ext.l|d0
007118|move.l|d0, -(a7)
00711A|jsr|$7482.l
007120|addq.w|#$4, a7
007122|movem.l|-$3e(a6), d6-d7/a3-a5
007128|unlk|a6
00712A|rts|
00712C|link.w|a6, #$0
007130|unlk|a6
007132|rts|
007134|link.w|a6, #$fff8
007138|movem.l|d7/a5, (a7)
00713C|movea.l|$8(a6), a5
007140|move.b|(a5)+, d0
007142|ext.w|d0
007144|ext.l|d0
007146|move.l|d0, d7
007148|cmpi.b|#$3a, (a5)
00714C|beq.b|$7152
00714E|clr.w|d0
007150|bra.b|$71b2
007152|subi.l|#$61, d7
007158|move.l|d7, d0
00715A|cmpi.l|#$18, d0
007160|bcs.b|$7172
007162|addi.l|#$20, d7
007168|move.l|d7, d0
00716A|cmpi.l|#$18, d0
007170|bcc.b|$714e
007172|move.w|d7, d0
007174|move.w|d0, $92e2.l
00717A|move.w|d7, d0
00717C|moveq|#$1, d1
00717E|lsl.l|d0, d1
007180|move.l|d1, d7
007182|tst.l|$92de.l
007188|bne.b|$71aa
00718A|moveq|#$19, d0
00718C|move.w|d0, -(a7)
00718E|jsr|$7604.l
007194|addq.w|#$2, a7
007196|move.w|d0, -(a7)
007198|moveq|#$e, d0
00719A|move.w|d0, -(a7)
00719C|jsr|$7604.l
0071A2|addq.w|#$4, a7
0071A4|move.l|d0, $92de.l
0071AA|move.l|d7, d0
0071AC|and.l|$92de.l, d0
0071B2|movem.l|-$8(a6), d7/a5
0071B8|unlk|a6
0071BA|rts|
0071BC|link.w|a6, #$fff4
0071C0|movem.l|d6-d7/a5, (a7)
0071C4|movea.l|$c(a6), a5
0071C8|movea.l|#$92e4, a1
0071CE|movea.l|a5, a0
0071D0|move.w|#$1e, d0
0071D4|bra.b|$71dc
0071D6|move.b|(a1), (a0)
0071D8|addq.w|#$1, a0
0071DA|addq.w|#$1, a1
0071DC|dbra|d0, $71d6
0071E0|move.l|#$9302, -(a7)
0071E6|moveq|#$1a, d0
0071E8|move.w|d0, -(a7)
0071EA|jsr|$7604.l
0071F0|addq.w|#$6, a7
0071F2|clr.w|d6
0071F4|moveq|#$7f, d0
0071F6|move.w|d0, -(a7)
0071F8|move.l|$8(a6), -(a7)
0071FC|moveq|#$4e, d0
0071FE|move.w|d0, -(a7)
007200|jsr|$7604.l
007206|addq.w|#$8, a7
007208|move.w|d0, d7
00720A|bge.w|$72e6
00720E|tst.w|d6
007210|bne.b|$7278
007212|move.l|$8(a6), -(a7)
007216|jsr|$7134.l
00721C|addq.w|#$4, a7
00721E|tst.w|d0
007220|bne.b|$7236
007222|moveq|#$19, d0
007224|move.w|d0, -(a7)
007226|jsr|$7604.l
00722C|addq.w|#$2, a7
00722E|move.w|d0, $92e2.l
007234|blt.b|$7278
007236|move.w|$92e2.l, -(a7)
00723C|moveq|#$9, d0
00723E|move.w|d0, -(a7)
007240|jsr|$7614.l
007246|addq.w|#$4, a7
007248|tst.l|d0
00724A|ble.b|$7278
00724C|move.w|$92e2.l, d0
007252|addi.w|#$61, d0
007256|move.b|d0, $8ccc.l
00725C|move.w|#$ff, -(a7)
007260|move.l|#$8ccc, -(a7)
007266|moveq|#$4e, d0
007268|move.w|d0, -(a7)
00726A|jsr|$7604.l
007270|addq.w|#$8, a7
007272|addq.w|#$1, d6
007274|bra.w|$71f4
007278|move.l|$8(a6), -(a7)
00727C|jsr|$7134.l
007282|addq.w|#$4, a7
007284|tst.w|d0
007286|beq.b|$7298
007288|movea.l|$8(a6), a0
00728C|cmpi.b|#$5c, $2(a0)
007292|bne.b|$7298
007294|addq.l|#$2, $8(a6)
007298|movea.l|$8(a6), a0
00729C|cmpi.b|#$5c, (a0)
0072A0|beq.b|$72ac
0072A2|movea.l|$8(a6), a0
0072A6|cmpi.b|#$2e, (a0)
0072AA|bne.b|$72d6
0072AC|movea.l|$8(a6), a0
0072B0|tst.b|$1(a0)
0072B4|beq.b|$72cc
0072B6|movea.l|$8(a6), a0
0072BA|cmpi.b|#$2e, $1(a0)
0072C0|bne.b|$72d6
0072C2|movea.l|$8(a6), a0
0072C6|tst.b|$2(a0)
0072CA|bne.b|$72d6
0072CC|moveq|#$10, d0
0072CE|move.w|d0, $4(a5)
0072D2|clr.w|d0
0072D4|bra.b|$734c
0072D6|move.w|d7, d0
0072D8|ext.l|d0
0072DA|move.l|d0, -(a7)
0072DC|jsr|$7482.l
0072E2|addq.w|#$4, a7
0072E4|bra.b|$734c
0072E6|move.b|$9317.l, d0
0072EC|ext.w|d0
0072EE|move.w|d0, $4(a5)
0072F2|move.l|$931c.l, $e(a5)
0072FA|move.l|$9318.l, -(a7)
007300|jsr|$74a4.l
007306|addq.w|#$4, a7
007308|move.l|d0, $1a(a5)
00730C|move.l|d0, $16(a5)
007310|move.l|d0, $12(a5)
007314|move.b|$9316.l, d1
00731A|ext.w|d1
00731C|andi.w|#$ff, d1
007320|move.b|$9315.l, d0
007326|ext.w|d0
007328|lsl.w|#$8, d0
00732A|add.w|d1, d0
00732C|move.w|d0, (a5)
00732E|move.b|$9312.l, d1
007334|ext.w|d1
007336|andi.w|#$ff, d1
00733A|move.b|$9311.l, d0
007340|ext.w|d0
007342|lsl.w|#$8, d0
007344|add.w|d1, d0
007346|move.w|d0, $2(a5)
00734A|move.w|d7, d0
00734C|movem.l|-$c(a6), d6-d7/a5
007352|unlk|a6
007354|rts|
007356|link.w|a6, #$0
00735A|move.l|$a(a6), -(a7)
00735E|move.w|$e(a6), d0
007362|ext.l|d0
007364|move.l|d0, -(a7)
007366|move.w|$8(a6), -(a7)
00736A|moveq|#$40, d0
00736C|move.w|d0, -(a7)
00736E|jsr|$7604.l
007374|lea.l|$c(a7), a7
007378|move.l|d0, -(a7)
00737A|jsr|$7482.l
007380|addq.w|#$4, a7
007382|unlk|a6
007384|rts|
007386|link.w|a6, #$fff8
00738A|movem.l|d7/a5, (a7)
00738E|move.w|$8(a6), d7
007392|move.w|d7, d0
007394|addq.w|#$3, d0
007396|cmpi.w|#$2, d0
00739A|bhi.b|$73b8
00739C|lsl.w|#$2, d0
00739E|movea.w|d0, a0
0073A0|adda.l|#$8112, a0
0073A6|movea.l|(a0), a0
0073A8|jmp|(a0)
0073AA|bra.b|$73d6
0073AC|moveq|#$50, d0
0073AE|bra.b|$73d6
0073B0|moveq|#$41, d0
0073B2|bra.b|$73d6
0073B4|moveq|#$43, d0
0073B6|bra.b|$73d6
0073B8|tst.w|d7
0073BA|blt.b|$73ca
0073BC|movea.l|$8cd4.l, a5
0073C2|subq.w|#$1, d7
0073C4|blt.b|$73ce
0073C6|tst.b|(a5)+
0073C8|bne.b|$73c2
0073CA|moveq|#$ff, d0
0073CC|bra.b|$73d6
0073CE|tst.b|(a5)
0073D0|beq.b|$73ca
0073D2|move.b|(a5), d0
0073D4|ext.w|d0
0073D6|movem.l|-$8(a6), d7/a5
0073DC|unlk|a6
0073DE|rts|
0073E0|link.w|a6, #$fff8
0073E4|movem.l|d7/a5, (a7)
0073E8|move.w|$8(a6), d7
0073EC|tst.w|d7
0073EE|blt.b|$73fe
0073F0|movea.l|$8cd4.l, a5
0073F6|subq.w|#$1, d7
0073F8|blt.b|$7402
0073FA|tst.b|(a5)+
0073FC|bne.b|$73f6
0073FE|moveq|#$ff, d0
007400|bra.b|$740c
007402|tst.b|(a5)
007404|beq.b|$73fe
007406|move.w|$a(a6), d0
00740A|move.b|d0, (a5)
00740C|movem.l|-$8(a6), d7/a5
007412|unlk|a6
007414|rts|
007416|link.w|a6, #$fff8
00741A|movem.l|d7/a5, (a7)
00741E|move.w|$8(a6), d7
007422|move.w|d7, d0
007424|addq.w|#$3, d0
007426|cmpi.w|#$2, d0
00742A|bhi.b|$7476
00742C|lsl.w|#$2, d0
00742E|movea.w|d0, a0
007430|adda.l|#$811e, a0
007436|movea.l|(a0), a0
007438|jmp|(a0)
00743A|movea.l|$8cd4.l, a5
007440|move.b|(a5), d1
007442|ext.w|d1
007444|move.w|d7, d0
007446|cmp.w|d1, d0
007448|beq.b|$7456
00744A|tst.b|(a5)
00744C|bne.b|$7452
00744E|moveq|#$dd, d0
007450|bra.b|$7478
007452|addq.l|#$1, a5
007454|bra.b|$7440
007456|move.l|a5, d0
007458|sub.l|$8cd4.l, d0
00745E|move.w|d0, -(a7)
007460|jsr|$6bfe.l
007466|addq.w|#$2, a7
007468|bra.b|$7478
00746A|moveq|#$43, d7
00746C|bra.b|$743a
00746E|moveq|#$41, d7
007470|bra.b|$743a
007472|moveq|#$50, d7
007474|bra.b|$743a
007476|moveq|#$db, d0
007478|movem.l|-$8(a6), d7/a5
00747E|unlk|a6
007480|rts|
007482|link.w|a6, #$0
007486|tst.l|$8(a6)
00748A|bge.b|$749c
00748C|move.l|$8(a6), d0
007490|neg.l|d0
007492|move.w|d0, $812a.l
007498|moveq|#$ff, d0
00749A|bra.b|$74a0
00749C|move.l|$8(a6), d0
0074A0|unlk|a6
0074A2|rts|
0074A4|link.w|a6, #$fff0
0074A8|movem.l|d3/d5-d7, (a7)
0074AC|move.l|$8(a6), d0
0074B0|andi.l|#$ffff, d0
0074B6|move.w|d0, d7
0074B8|move.w|d7, d0
0074BA|andi.w|#$fe00, d0
0074BE|lsr.w|#$8, d0
0074C0|lsr.w|#$1, d0
0074C2|addi.w|#$a, d0
0074C6|move.w|d0, d6
0074C8|move.l|#$1e13380, -(a7)
0074CE|clr.l|d0
0074D0|move.w|d6, d0
0074D2|move.l|d0, -(a7)
0074D4|jsr|$7724.l
0074DA|addq.w|#$8, a7
0074DC|move.l|d0, d5
0074DE|move.w|d7, d0
0074E0|andi.w|#$1e0, d0
0074E4|lsr.w|#$5, d0
0074E6|addi.w|#$ffff, d0
0074EA|swap|d0
0074EC|clr.w|d0
0074EE|swap|d0
0074F0|lsl.l|#$2, d0
0074F2|movea.l|d0, a0
0074F4|adda.l|#$8cf6, a0
0074FA|move.l|(a0), d0
0074FC|add.l|d0, d5
0074FE|move.l|#$15180, -(a7)
007504|addq.w|#$1, d6
007506|move.w|d6, d1
007508|lsr.w|#$2, d1
00750A|move.w|d7, d0
00750C|andi.w|#$1f, d0
007510|add.w|d1, d0
007512|addi.w|#$ffff, d0
007516|swap|d0
007518|clr.w|d0
00751A|swap|d0
00751C|move.l|d0, -(a7)
00751E|jsr|$7724.l
007524|addq.w|#$8, a7
007526|add.l|d0, d5
007528|addq.w|#$1, d6
00752A|move.w|d6, d0
00752C|andi.w|#$3, d0
007530|bne.b|$7546
007532|move.w|d7, d0
007534|andi.w|#$1e0, d0
007538|lsr.w|#$5, d0
00753A|cmpi.w|#$2, d0
00753E|bls.b|$7546
007540|addi.l|#$15180, d5
007546|move.l|$8(a6), d0
00754A|asr.l|#$8, d0
00754C|asr.l|#$8, d0
00754E|andi.l|#$ffff, d0
007554|move.w|d0, d7
007556|move.w|d7, d0
007558|andi.w|#$1f, d0
00755C|lsl.w|#$1, d0
00755E|move.w|d7, d3
007560|andi.w|#$7e0, d3
007564|lsr.w|#$5, d3
007566|mulu.w|#$3c, d3
00756A|add.w|d0, d3
00756C|move.l|#$e10, -(a7)
007572|move.w|d7, d0
007574|andi.w|#$f800, d0
007578|lsr.w|#$8, d0
00757A|lsr.w|#$3, d0
00757C|swap|d0
00757E|clr.w|d0
007580|swap|d0
007582|move.l|d0, -(a7)
007584|jsr|$7724.l
00758A|addq.w|#$8, a7
00758C|move.w|d3, -(a7)
00758E|clr.w|-(a7)
007590|add.l|(a7)+, d0
007592|add.l|d0, d5
007594|move.l|d5, d0
007596|movem.l|-$10(a6), d3/d5-d7
00759C|unlk|a6
00759E|rts|
0075A0|link.w|a6, #$fff8
0075A4|movem.l|d7/a5, (a7)
0075A8|pea.l|$8(a6)
0075AC|jsr|$7b70.l
0075B2|addq.w|#$4, a7
0075B4|movea.l|d0, a5
0075B6|move.w|(a5), d2
0075B8|asr.w|#$1, d2
0075BA|move.w|$2(a5), d1
0075BE|lsl.w|#$5, d1
0075C0|move.w|$4(a5), d0
0075C4|lsl.w|#$8, d0
0075C6|lsl.w|#$3, d0
0075C8|add.w|d1, d0
0075CA|add.w|d2, d0
0075CC|ext.l|d0
0075CE|move.l|d0, d7
0075D0|moveq|#$10, d0
0075D2|move.l|d7, d1
0075D4|lsl.l|d0, d1
0075D6|move.l|d1, d7
0075D8|addq.w|#$1, $8(a5)
0075DC|move.w|$8(a5), d1
0075E0|lsl.w|#$5, d1
0075E2|move.w|$a(a5), d0
0075E6|subi.w|#$50, d0
0075EA|lsl.w|#$8, d0
0075EC|lsl.w|#$1, d0
0075EE|add.w|d1, d0
0075F0|add.w|$6(a5), d0
0075F4|ext.l|d0
0075F6|add.l|d0, d7
0075F8|move.l|d7, d0
0075FA|movem.l|-$8(a6), d7/a5
007600|unlk|a6
007602|rts|
007604|move.l|(a7)+, $932e.l
00760A|trap|#$1
00760C|movea.l|$932e.l, a0
007612|jmp|(a0)
007614|move.l|(a7)+, $9332.l
00761A|trap|#$d
00761C|movea.l|$9332.l, a0
007622|jmp|(a0)
007624|movea.l|$8(a7), a1
007628|bra.b|$762e
00762A|lea.l|$8(a7), a1
00762E|movem.l|d2-d3, -(a7)
007632|move.l|$c(a7), d1
007636|bpl.b|$763a
007638|neg.l|d1
00763A|move.l|(a1), d2
00763C|bpl.b|$7640
00763E|neg.l|d2
007640|lea.l|$764a(pc), a0
007644|jmp|$76d4.l
00764A|tst.b|$c(a7)
00764E|bpl.b|$765c
007650|tst.l|d1
007652|beq.b|$7656
007654|addq.l|#$1, d0
007656|tst.b|(a1)
007658|bmi.b|$7662
00765A|bra.b|$7660
00765C|tst.b|(a1)
00765E|bpl.b|$7662
007660|neg.l|d0
007662|movem.l|(a7)+, d2-d3
007666|rts|
007668|movea.l|$8(a7), a0
00766C|move.l|(a0), d1
00766E|bra.b|$7674
007670|move.l|$8(a7), d1
007674|movem.l|d2-d4, -(a7)
007678|move.l|d1, d4
00767A|bpl.b|$767e
00767C|neg.l|d1
00767E|move.l|$10(a7), d2
007682|bpl.b|$7688
007684|neg.l|d2
007686|not.l|d4
007688|lea.l|$7692(pc), a0
00768C|jmp|$76fe.l
007692|tst.l|d4
007694|bpl.b|$7698
007696|neg.l|d0
007698|movem.l|(a7)+, d2-d4
00769C|rts|
00769E|movea.l|$8(a7), a1
0076A2|bra.b|$76a8
0076A4|lea.l|$8(a7), a1
0076A8|movem.l|d2-d3, -(a7)
0076AC|move.l|(a1), d2
0076AE|bpl.b|$76b2
0076B0|neg.l|d2
0076B2|move.l|$c(a7), d1
0076B6|lea.l|$76c0(pc), a0
0076BA|jmp|$76d4.l
0076C0|move.l|d1, d0
0076C2|beq.b|$76ce
0076C4|tst.b|$c(a7)
0076C8|bpl.b|$76ce
0076CA|sub.l|d0, d2
0076CC|move.l|d2, d0
0076CE|movem.l|(a7)+, d2-d3
0076D2|rts|
0076D4|moveq|#$ff, d0
0076D6|tst.l|d2
0076D8|bne.b|$76e0
0076DA|moveq|#$0, d0
0076DC|jmp|(a0)
0076DE|lsr.l|#$1, d0
0076E0|lsl.l|#$1, d2
0076E2|bcc.b|$76de
0076E4|roxr.l|#$1, d2
0076E6|cmp.l|d2, d1
0076E8|bcs.b|$76f2
0076EA|sub.l|d2, d1
0076EC|lsl.l|#$1, d0
0076EE|bcc.b|$76e4
0076F0|bra.b|$76fa
0076F2|ori.b|#$10, ccr
0076F6|roxl.l|#$1, d0
0076F8|bcc.b|$76e4
0076FA|not.l|d0
0076FC|jmp|(a0)
0076FE|move.w|d1, d0
007700|mulu.w|d2, d0
007702|move.l|d1, d3
007704|swap|d3
007706|mulu.w|d2, d3
007708|swap|d3
00770A|clr.w|d3
00770C|add.l|d3, d0
00770E|move.l|d2, d3
007710|swap|d3
007712|mulu.w|d1, d3
007714|swap|d3
007716|clr.w|d3
007718|add.l|d3, d0
00771A|jmp|(a0)
00771C|movea.l|$8(a7), a0
007720|move.l|(a0), d1
007722|bra.b|$7728
007724|move.l|$8(a7), d1
007728|movem.l|d2-d3, -(a7)
00772C|move.l|$c(a7), d2
007730|lea.l|$773a(pc), a0
007734|jmp|$76fe.l
00773A|movem.l|(a7)+, d2-d3
00773E|rts|
007740|link.w|a6, #$fff8
007744|movem.l|a4-a5, (a7)
007748|move.w|$8df6.l, d0
00774E|addq.w|#$1, $8df6.l
007754|tst.w|d0
007756|bgt.w|$7810
00775A|move.l|#$8df8, -(a7)
007760|jsr|$7ebc.l
007766|addq.w|#$4, a7
007768|movea.l|d0, a5
00776A|move.l|a5, d0
00776C|beq.w|$7810
007770|clr.l|$8d2a.l
007776|movea.l|#$8d2e, a4
00777C|tst.b|(a5)
00777E|beq.b|$7792
007780|cmpi.b|#$3a, (a5)
007784|beq.b|$7792
007786|cmpa.l|#$8d4d, a4
00778C|bcc.b|$7792
00778E|move.b|(a5)+, (a4)+
007790|bra.b|$777c
007792|clr.b|(a4)+
007794|tst.b|(a5)
007796|beq.b|$779e
007798|cmpi.b|#$3a, (a5)+
00779C|bne.b|$7794
00779E|moveq|#$3c, d0
0077A0|move.l|d0, -(a7)
0077A2|move.l|a5, -(a7)
0077A4|jsr|$5f18.l
0077AA|addq.w|#$4, a7
0077AC|ext.l|d0
0077AE|move.l|d0, -(a7)
0077B0|jsr|$7670.l
0077B6|addq.w|#$8, a7
0077B8|move.l|d0, $8d2a.l
0077BE|tst.b|(a5)
0077C0|beq.b|$77c8
0077C2|cmpi.b|#$3a, (a5)+
0077C6|bne.b|$77be
0077C8|movea.l|#$8d4e, a4
0077CE|tst.b|(a5)
0077D0|beq.b|$77e4
0077D2|cmpi.b|#$3a, (a5)
0077D6|beq.b|$77e4
0077D8|cmpa.l|#$8d6d, a4
0077DE|bcc.b|$77e4
0077E0|move.b|(a5)+, (a4)+
0077E2|bra.b|$77ce
0077E4|clr.b|(a4)+
0077E6|tst.b|(a5)
0077E8|beq.b|$77f0
0077EA|cmpi.b|#$3a, (a5)+
0077EE|bne.b|$77e6
0077F0|tst.b|$8d4e.l
0077F6|beq.b|$7810
0077F8|move.l|#$8d6e, -(a7)
0077FE|jsr|$781a.l
007804|addq.w|#$4, a7
007806|move.l|a5, -(a7)
007808|jsr|$781a.l
00780E|addq.w|#$4, a7
007810|movem.l|-$8(a6), a4-a5
007816|unlk|a6
007818|rts|
00781A|link.w|a6, #$fffc
00781E|movem.l|a5, (a7)
007822|movea.l|$8(a6), a5
007826|tst.b|(a5)
007828|beq.b|$787c
00782A|move.l|a5, -(a7)
00782C|jsr|$5f18.l
007832|addq.w|#$4, a7
007834|move.b|d0, $8d8a.l
00783A|tst.b|(a5)
00783C|beq.b|$7844
00783E|cmpi.b|#$2e, (a5)+
007842|bne.b|$783a
007844|move.l|a5, -(a7)
007846|jsr|$5f18.l
00784C|addq.w|#$4, a7
00784E|subq.w|#$1, d0
007850|move.b|d0, $8d89.l
007856|tst.b|(a5)
007858|beq.b|$7860
00785A|cmpi.b|#$2e, (a5)+
00785E|bne.b|$7856
007860|move.l|a5, -(a7)
007862|jsr|$5f18.l
007868|addq.w|#$4, a7
00786A|subq.w|#$1, d0
00786C|move.b|d0, $8d88.l
007872|tst.b|(a5)
007874|beq.b|$787c
007876|cmpi.b|#$3a, (a5)+
00787A|bne.b|$7872
00787C|tst.b|(a5)
00787E|beq.b|$78d2
007880|move.l|a5, -(a7)
007882|jsr|$5f18.l
007888|addq.w|#$4, a7
00788A|move.b|d0, $8d8e.l
007890|tst.b|(a5)
007892|beq.b|$789a
007894|cmpi.b|#$2e, (a5)+
007898|bne.b|$7890
00789A|move.l|a5, -(a7)
00789C|jsr|$5f18.l
0078A2|addq.w|#$4, a7
0078A4|subq.w|#$1, d0
0078A6|move.b|d0, $8d8d.l
0078AC|tst.b|(a5)
0078AE|beq.b|$78b6
0078B0|cmpi.b|#$2e, (a5)+
0078B4|bne.b|$78ac
0078B6|move.l|a5, -(a7)
0078B8|jsr|$5f18.l
0078BE|addq.w|#$4, a7
0078C0|subq.w|#$1, d0
0078C2|move.b|d0, $8d8c.l
0078C8|tst.b|(a5)
0078CA|beq.b|$78d2
0078CC|cmpi.b|#$3a, (a5)+
0078D0|bne.b|$78c8
0078D2|tst.b|(a5)
0078D4|beq.b|$78f0
0078D6|move.l|a5, -(a7)
0078D8|jsr|$5f18.l
0078DE|addq.w|#$4, a7
0078E0|move.b|d0, $8d90.l
0078E6|tst.b|(a5)
0078E8|beq.b|$78f0
0078EA|cmpi.b|#$3a, (a5)+
0078EE|bne.b|$78e6
0078F0|tst.b|(a5)
0078F2|beq.b|$7908
0078F4|move.l|a5, -(a7)
0078F6|jsr|$5f18.l
0078FC|addq.w|#$4, a7
0078FE|muls.w|#$3c, d0
007902|move.w|d0, $8df4.l
007908|movem.l|-$4(a6), a5
00790E|unlk|a6
007910|rts|
007912|link.w|a6, #$0
007916|move.l|$8(a6), -(a7)
00791A|jsr|$7930.l
007920|addq.w|#$4, a7
007922|move.l|d0, -(a7)
007924|jsr|$79a2.l
00792A|addq.w|#$4, a7
00792C|unlk|a6
00792E|rts|
007930|link.w|a6, #$fffc
007934|jsr|$7740.l
00793A|movea.l|$8(a6), a0
00793E|move.l|(a0), d0
007940|sub.l|$8d2a.l, d0
007946|move.l|d0, -$4(a6)
00794A|pea.l|-$4(a6)
00794E|jsr|$7b70.l
007954|addq.w|#$4, a7
007956|jsr|$7d74.l
00795C|tst.w|d0
00795E|beq.b|$7992
007960|move.w|$8df4.l, d1
007966|ext.l|d1
007968|movea.l|$8(a6), a0
00796C|move.l|(a0), d0
00796E|sub.l|$8d2a.l, d0
007974|add.l|d1, d0
007976|move.l|d0, -$4(a6)
00797A|pea.l|-$4(a6)
00797E|jsr|$7b70.l
007984|addq.w|#$4, a7
007986|move.w|$8df4.l, $9346.l
007990|bra.b|$7998
007992|clr.w|$9346.l
007998|move.l|#$9336, d0
00799E|unlk|a6
0079A0|rts|
0079A2|link.w|a6, #$fff4
0079A6|movem.l|d7/a4-a5, (a7)
0079AA|movea.l|#$8d92, a5
0079B0|movea.l|$8(a6), a0
0079B4|move.w|$c(a0), d0
0079B8|move.w|d0, d7
0079BA|cmpi.w|#$7, d0
0079BE|bcs.b|$79c2
0079C0|clr.w|d7
0079C2|move.w|d7, d0
0079C4|mulu.w|#$3, d0
0079C8|swap|d0
0079CA|clr.w|d0
0079CC|swap|d0
0079CE|addi.l|#$8dac, d0
0079D4|movea.l|d0, a4
0079D6|move.b|(a4)+, (a5)+
0079D8|move.b|(a4)+, (a5)+
0079DA|move.b|(a4)+, (a5)+
0079DC|moveq|#$20, d0
0079DE|move.b|d0, (a5)+
0079E0|movea.l|$8(a6), a0
0079E4|move.w|$8(a0), d0
0079E8|move.w|d0, d7
0079EA|cmpi.w|#$c, d0
0079EE|bcs.b|$79f2
0079F0|clr.w|d7
0079F2|move.w|d7, d0
0079F4|mulu.w|#$3, d0
0079F8|swap|d0
0079FA|clr.w|d0
0079FC|swap|d0
0079FE|addi.l|#$8dc2, d0
007A04|movea.l|d0, a4
007A06|move.b|(a4)+, (a5)+
007A08|move.b|(a4)+, (a5)+
007A0A|move.b|(a4)+, (a5)+
007A0C|moveq|#$20, d0
007A0E|move.b|d0, (a5)+
007A10|movea.l|$8(a6), a0
007A14|move.w|$6(a0), d0
007A18|move.w|d0, d7
007A1A|cmpi.w|#$a, d0
007A1E|bcs.b|$7a32
007A20|move.w|d7, d0
007A22|andi.l|#$ffff, d0
007A28|divu.w|#$a, d0
007A2C|addi.w|#$30, d0
007A30|bra.b|$7a34
007A32|moveq|#$20, d0
007A34|move.b|d0, (a5)+
007A36|move.w|d7, d0
007A38|andi.l|#$ffff, d0
007A3E|divu.w|#$a, d0
007A42|swap|d0
007A44|addi.w|#$30, d0
007A48|move.b|d0, (a5)+
007A4A|moveq|#$20, d0
007A4C|move.b|d0, (a5)+
007A4E|movea.l|$8(a6), a0
007A52|move.w|$4(a0), d0
007A56|move.w|d0, d7
007A58|andi.l|#$ffff, d0
007A5E|divu.w|#$a, d0
007A62|addi.w|#$30, d0
007A66|move.b|d0, (a5)+
007A68|move.w|d7, d0
007A6A|andi.l|#$ffff, d0
007A70|divu.w|#$a, d0
007A74|swap|d0
007A76|addi.w|#$30, d0
007A7A|move.b|d0, (a5)+
007A7C|moveq|#$3a, d0
007A7E|move.b|d0, (a5)+
007A80|movea.l|$8(a6), a0
007A84|move.w|$2(a0), d0
007A88|move.w|d0, d7
007A8A|andi.l|#$ffff, d0
007A90|divu.w|#$a, d0
007A94|addi.w|#$30, d0
007A98|move.b|d0, (a5)+
007A9A|move.w|d7, d0
007A9C|andi.l|#$ffff, d0
007AA2|divu.w|#$a, d0
007AA6|swap|d0
007AA8|addi.w|#$30, d0
007AAC|move.b|d0, (a5)+
007AAE|moveq|#$3a, d0
007AB0|move.b|d0, (a5)+
007AB2|movea.l|$8(a6), a0
007AB6|move.w|(a0), d0
007AB8|move.w|d0, d7
007ABA|andi.l|#$ffff, d0
007AC0|divu.w|#$a, d0
007AC4|addi.w|#$30, d0
007AC8|move.b|d0, (a5)+
007ACA|move.w|d7, d0
007ACC|andi.l|#$ffff, d0
007AD2|divu.w|#$a, d0
007AD6|swap|d0
007AD8|addi.w|#$30, d0
007ADC|move.b|d0, (a5)+
007ADE|moveq|#$20, d0
007AE0|move.b|d0, (a5)+
007AE2|movea.l|$8(a6), a0
007AE6|move.w|$a(a0), d0
007AEA|addi.w|#$76c, d0
007AEE|move.w|d0, d7
007AF0|move.w|d7, d0
007AF2|andi.l|#$ffff, d0
007AF8|divu.w|#$3e8, d0
007AFC|addi.w|#$30, d0
007B00|move.b|d0, (a5)+
007B02|move.w|d7, d0
007B04|andi.l|#$ffff, d0
007B0A|divu.w|#$3e8, d0
007B0E|swap|d0
007B10|move.w|d0, d7
007B12|move.w|d7, d0
007B14|andi.l|#$ffff, d0
007B1A|divu.w|#$64, d0
007B1E|addi.w|#$30, d0
007B22|move.b|d0, (a5)+
007B24|move.w|d7, d0
007B26|andi.l|#$ffff, d0
007B2C|divu.w|#$64, d0
007B30|swap|d0
007B32|move.w|d0, d7
007B34|move.w|d7, d0
007B36|andi.l|#$ffff, d0
007B3C|divu.w|#$a, d0
007B40|addi.w|#$30, d0
007B44|move.b|d0, (a5)+
007B46|move.w|d7, d0
007B48|andi.l|#$ffff, d0
007B4E|divu.w|#$a, d0
007B52|swap|d0
007B54|addi.w|#$30, d0
007B58|move.b|d0, (a5)+
007B5A|moveq|#$a, d0
007B5C|move.b|d0, (a5)+
007B5E|clr.b|(a5)+
007B60|move.l|#$8d92, d0
007B66|movem.l|-$c(a6), d7/a4-a5
007B6C|unlk|a6
007B6E|rts|
007B70|link.w|a6, #$ffec
007B74|movem.l|a5, (a7)
007B78|movea.l|$8(a6), a0
007B7C|move.l|(a0), d0
007B7E|move.l|d0, -$4(a6)
007B82|bge.b|$7b88
007B84|clr.l|-$4(a6)
007B88|move.l|#$15180, -(a7)
007B8E|move.l|-$4(a6), -(a7)
007B92|jsr|$762a.l
007B98|addq.w|#$8, a7
007B9A|move.w|d0, -$6(a6)
007B9E|move.l|#$15180, -(a7)
007BA4|move.l|-$4(a6), -(a7)
007BA8|jsr|$76a4.l
007BAE|addq.w|#$8, a7
007BB0|move.l|d0, -$a(a6)
007BB4|move.l|#$e10, -(a7)
007BBA|move.l|-$a(a6), -(a7)
007BBE|jsr|$762a.l
007BC4|addq.w|#$8, a7
007BC6|move.w|d0, $933a.l
007BCC|move.l|#$e10, -(a7)
007BD2|move.l|-$a(a6), -(a7)
007BD6|jsr|$76a4.l
007BDC|addq.w|#$8, a7
007BDE|move.l|d0, -$a(a6)
007BE2|moveq|#$3c, d0
007BE4|move.l|d0, -(a7)
007BE6|move.l|-$a(a6), -(a7)
007BEA|jsr|$762a.l
007BF0|addq.w|#$8, a7
007BF2|move.w|d0, $9338.l
007BF8|moveq|#$3c, d0
007BFA|move.l|d0, -(a7)
007BFC|move.l|-$a(a6), -(a7)
007C00|jsr|$76a4.l
007C06|addq.w|#$8, a7
007C08|move.w|d0, $9336.l
007C0E|move.w|-$6(a6), d0
007C12|addq.w|#$4, d0
007C14|andi.l|#$ffff, d0
007C1A|divu.w|#$7, d0
007C1E|swap|d0
007C20|move.w|d0, -$10(a6)
007C24|move.w|#$7b2, -$c(a6)
007C2A|move.w|-$c(a6), -(a7)
007C2E|jsr|$7cea.l
007C34|addq.w|#$2, a7
007C36|tst.w|d0
007C38|beq.b|$7c40
007C3A|move.w|#$16e, d0
007C3E|bra.b|$7c44
007C40|move.w|#$16d, d0
007C44|move.w|d0, -$e(a6)
007C48|move.w|-$6(a6), d0
007C4C|cmp.w|-$e(a6), d0
007C50|bcs.b|$7c60
007C52|addq.w|#$1, -$c(a6)
007C56|move.w|-$e(a6), d0
007C5A|sub.w|d0, -$6(a6)
007C5E|bra.b|$7c2a
007C60|move.w|-$c(a6), d0
007C64|subi.w|#$76c, d0
007C68|move.w|d0, $9340.l
007C6E|move.w|-$6(a6), $9344.l
007C76|move.w|-$10(a6), $9342.l
007C7E|move.w|-$c(a6), -(a7)
007C82|jsr|$7cea.l
007C88|addq.w|#$2, a7
007C8A|tst.w|d0
007C8C|beq.b|$7c92
007C8E|moveq|#$1d, d0
007C90|bra.b|$7c94
007C92|moveq|#$1c, d0
007C94|move.b|d0, $8de9.l
007C9A|movea.l|#$8de8, a5
007CA0|cmpa.l|#$8df4, a5
007CA6|bcc.b|$7cc0
007CA8|move.b|(a5), d1
007CAA|ext.w|d1
007CAC|move.w|-$6(a6), d0
007CB0|cmp.w|d1, d0
007CB2|bcs.b|$7cc0
007CB4|move.b|(a5), d0
007CB6|ext.w|d0
007CB8|sub.w|d0, -$6(a6)
007CBC|addq.l|#$1, a5
007CBE|bra.b|$7ca0
007CC0|move.l|a5, d0
007CC2|subi.l|#$8de8, d0
007CC8|move.w|d0, $933e.l
007CCE|move.w|-$6(a6), d0
007CD2|addq.w|#$1, d0
007CD4|move.w|d0, $933c.l
007CDA|move.l|#$9336, d0
007CE0|movem.l|-$14(a6), a5
007CE6|unlk|a6
007CE8|rts|
007CEA|link.w|a6, #$fffc
007CEE|movem.l|d7, (a7)
007CF2|move.w|$8(a6), d7
007CF6|move.w|d7, d0
007CF8|ext.l|d0
007CFA|divs.w|#$fa0, d0
007CFE|swap|d0
007D00|tst.w|d0
007D02|beq.b|$7d32
007D04|move.w|d7, d0
007D06|ext.l|d0
007D08|divs.w|#$190, d0
007D0C|swap|d0
007D0E|tst.w|d0
007D10|beq.b|$7d2e
007D12|move.w|d7, d0
007D14|ext.l|d0
007D16|divs.w|#$64, d0
007D1A|swap|d0
007D1C|tst.w|d0
007D1E|beq.b|$7d32
007D20|move.w|d7, d0
007D22|ext.l|d0
007D24|divs.w|#$4, d0
007D28|swap|d0
007D2A|tst.w|d0
007D2C|bne.b|$7d32
007D2E|moveq|#$1, d0
007D30|bra.b|$7d34
007D32|clr.w|d0
007D34|movem.l|-$4(a6), d7
007D3A|unlk|a6
007D3C|rts|
007D3E|link.w|a6, #$0
007D42|cmpi.w|#$1, $8(a6)
007D48|bne.b|$7d62
007D4A|move.w|$a(a6), -(a7)
007D4E|jsr|$7cea.l
007D54|addq.w|#$2, a7
007D56|tst.w|d0
007D58|beq.b|$7d5e
007D5A|moveq|#$1d, d0
007D5C|bra.b|$7d70
007D5E|moveq|#$1c, d0
007D60|bra.b|$7d70
007D62|movea.w|$8(a6), a0
007D66|adda.l|#$8de8, a0
007D6C|move.b|(a0), d0
007D6E|ext.w|d0
007D70|unlk|a6
007D72|rts|
007D74|link.w|a6, #$fffc
007D78|movem.l|d7, (a7)
007D7C|tst.b|$8d4e.l
007D82|beq.w|$7e3c
007D86|move.b|$8d88.l, d1
007D8C|ext.w|d1
007D8E|move.w|$933e.l, d0
007D94|cmp.w|d1, d0
007D96|blt.w|$7e3c
007D9A|move.b|$8d88.l, d1
007DA0|ext.w|d1
007DA2|move.w|$933e.l, d0
007DA8|cmp.w|d1, d0
007DAA|bne.b|$7de4
007DAC|move.l|#$8d88, -(a7)
007DB2|jsr|$7e48.l
007DB8|addq.w|#$4, a7
007DBA|move.w|d0, d7
007DBC|cmp.w|$933c.l, d7
007DC2|beq.b|$7dd0
007DC4|cmp.w|$933c.l, d7
007DCA|bge.b|$7e3c
007DCC|moveq|#$1, d0
007DCE|bra.b|$7e3e
007DD0|move.b|$8d90.l, d1
007DD6|ext.w|d1
007DD8|move.w|$933a.l, d0
007DDE|cmp.w|d1, d0
007DE0|blt.b|$7e3c
007DE2|bra.b|$7dcc
007DE4|move.b|$8d8c.l, d1
007DEA|ext.w|d1
007DEC|move.w|$933e.l, d0
007DF2|cmp.w|d1, d0
007DF4|blt.b|$7dcc
007DF6|move.b|$8d8c.l, d1
007DFC|ext.w|d1
007DFE|move.w|$933e.l, d0
007E04|cmp.w|d1, d0
007E06|bne.b|$7e3c
007E08|move.l|#$8d8c, -(a7)
007E0E|jsr|$7e48.l
007E14|addq.w|#$4, a7
007E16|move.w|d0, d7
007E18|cmp.w|$933c.l, d7
007E1E|beq.b|$7e2a
007E20|cmp.w|$933c.l, d7
007E26|ble.b|$7e3c
007E28|bra.b|$7dcc
007E2A|move.b|$8d90.l, d0
007E30|ext.w|d0
007E32|subq.w|#$1, d0
007E34|cmp.w|$933a.l, d0
007E3A|bgt.b|$7dcc
007E3C|clr.w|d0
007E3E|movem.l|-$4(a6), d7
007E44|unlk|a6
007E46|rts|
007E48|link.w|a6, #$fff4
007E4C|movem.l|d6-d7/a5, (a7)
007E50|movea.l|$8(a6), a5
007E54|move.b|$2(a5), d0
007E58|ext.w|d0
007E5A|move.w|d0, d6
007E5C|bne.b|$7e66
007E5E|move.b|$1(a5), d0
007E62|ext.w|d0
007E64|bra.b|$7eb2
007E66|move.b|$1(a5), d1
007E6A|ext.w|d1
007E6C|move.w|$933c.l, d0
007E72|sub.w|$9342.l, d0
007E78|add.w|d1, d0
007E7A|move.w|d0, d7
007E7C|tst.w|d6
007E7E|ble.b|$7e90
007E80|tst.w|d7
007E82|ble.b|$7e88
007E84|subq.w|#$7, d7
007E86|bra.b|$7e80
007E88|addq.w|#$7, d7
007E8A|subq.w|#$1, d6
007E8C|bgt.b|$7e88
007E8E|bra.b|$7eb0
007E90|movea.w|$933e.l, a0
007E96|adda.l|#$8de8, a0
007E9C|move.b|(a0), d1
007E9E|ext.w|d1
007EA0|move.w|d7, d0
007EA2|cmp.w|d1, d0
007EA4|bge.b|$7eaa
007EA6|addq.w|#$7, d7
007EA8|bra.b|$7e90
007EAA|subq.w|#$7, d7
007EAC|addq.w|#$1, d6
007EAE|blt.b|$7eaa
007EB0|move.w|d7, d0
007EB2|movem.l|-$c(a6), d6-d7/a5
007EB8|unlk|a6
007EBA|rts|
007EBC|link.w|a6, #$fff4
007EC0|movem.l|a3-a5, (a7)
007EC4|movea.l|$812c.l, a3
007ECA|move.l|a3, d0
007ECC|beq.b|$7efc
007ECE|movea.l|(a3)+, a5
007ED0|move.l|a5, d0
007ED2|beq.b|$7efc
007ED4|movea.l|$8(a6), a4
007ED8|move.b|(a5)+, d1
007EDA|ext.w|d1
007EDC|move.b|(a4), d0
007EDE|ext.w|d0
007EE0|cmp.w|d1, d0
007EE2|bne.b|$7eec
007EE4|tst.b|(a4)
007EE6|beq.b|$7eec
007EE8|addq.l|#$1, a4
007EEA|bra.b|$7ed8
007EEC|tst.b|(a4)
007EEE|bne.b|$7ece
007EF0|cmpi.b|#$3d, -$1(a5)
007EF6|bne.b|$7ece
007EF8|move.l|a5, d0
007EFA|bra.b|$7efe
007EFC|clr.l|d0
007EFE|movem.l|-$c(a6), a3-a5
007F04|unlk|a6
007F06|rts|
007F08|link.w|a6, #$ffec
007F0C|movem.l|d6-d7/a3-a5, (a7)
007F10|movea.l|$8(a6), a5
007F14|move.l|a5, d0
007F16|beq.w|$7fa0
007F1A|movea.l|#$9348, a4
007F20|move.b|(a5)+, d0
007F22|ext.w|d0
007F24|move.w|d0, d7
007F26|beq.b|$7f3a
007F28|cmpi.w|#$2c, d7
007F2C|beq.b|$7f3a
007F2E|cmpa.l|#$93c8, a4
007F34|bcc.b|$7f20
007F36|move.b|d7, (a4)+
007F38|bra.b|$7f20
007F3A|cmpa.l|#$9348, a4
007F40|bls.b|$7f56
007F42|cmpi.b|#$5c, -$1(a4)
007F48|beq.b|$7f56
007F4A|cmpa.l|#$93c8, a4
007F50|bcc.b|$7f56
007F52|moveq|#$5c, d0
007F54|move.b|d0, (a4)+
007F56|movea.l|$c(a6), a3
007F5A|move.l|a3, d0
007F5C|beq.b|$7fa0
007F5E|move.b|(a3)+, d0
007F60|ext.w|d0
007F62|move.w|d0, d6
007F64|beq.b|$7f72
007F66|cmpa.l|#$93c8, a4
007F6C|bcc.b|$7f5e
007F6E|move.b|d6, (a4)+
007F70|bra.b|$7f5e
007F72|cmpa.l|#$93c8, a4
007F78|bcc.b|$7f9a
007F7A|clr.b|(a4)
007F7C|move.w|$10(a6), -(a7)
007F80|move.l|#$9348, -(a7)
007F86|jsr|$7fac.l
007F8C|addq.w|#$6, a7
007F8E|tst.w|d0
007F90|blt.b|$7f9a
007F92|move.l|#$9348, d0
007F98|bra.b|$7fa2
007F9A|tst.w|d7
007F9C|bne.w|$7f1a
007FA0|clr.l|d0
007FA2|movem.l|-$14(a6), d6-d7/a3-a5
007FA8|unlk|a6
007FAA|rts|
007FAC|link.w|a6, #$ffe0
007FB0|pea.l|-$1e(a6)
007FB4|move.l|$8(a6), -(a7)
007FB8|jsr|$71bc.l
007FBE|addq.w|#$8, a7
007FC0|move.w|d0, -$20(a6)
007FC4|blt.b|$7fe0
007FC6|move.w|$c(a6), d0
007FCA|andi.w|#$2, d0
007FCE|beq.b|$7fe0
007FD0|move.w|-$1a(a6), d0
007FD4|andi.w|#$1, d0
007FD8|beq.b|$7fe0
007FDA|moveq|#$dc, d0
007FDC|move.w|d0, -$20(a6)
007FE0|move.w|-$20(a6), d0
007FE4|ext.l|d0
007FE6|move.l|d0, -(a7)
007FE8|jsr|$7482.l
007FEE|addq.w|#$4, a7
007FF0|unlk|a6
007FF2|rts|