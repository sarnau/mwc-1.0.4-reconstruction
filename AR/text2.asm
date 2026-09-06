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
000046|move.l|a3, $4b4c.l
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
000068|move.l|#$4756, (a1)+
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
00009A|adda.l|$4b9e.l, a1
0000A0|move.l|d1, $4b9e.l
0000A6|movea.l|a1, a7
0000A8|move.l|a1, $4(a5)
0000AC|move.l|a5, -(a7)
0000AE|move.l|a0, $4720.l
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
0000DA|jsr|$37a2.l
0000E0|moveq|#$2, d0
0000E2|move.w|d0, (a7)
0000E4|clr.w|-(a7)
0000E6|jsr|$37a2.l
0000EC|move.w|d0, (a7)
0000EE|jsr|$37fa.l
0000F4|addq.w|#$4, a7
0000F6|suba.w|a6, a6
0000F8|jsr|$110.l
0000FE|adda.w|#$a, a7
000102|move.w|d0, -(a7)
000104|jsr|$35f4.l
00010A|move.w|#$4c, -(a7)
00010E|trap|#$1
000110|link.w|a6, #$fff8
000114|movem.l|d7/a5, (a7)
000118|cmpi.w|#$2, $8(a6)
00011E|bge.b|$126
000120|jsr|$184e.l
000126|movea.l|$a(a6), a0
00012A|move.l|$4(a0), -(a7)
00012E|jsr|$200.l
000134|addq.w|#$4, a7
000136|move.w|$8(a6), d0
00013A|subq.w|#$2, d0
00013C|move.w|d0, $4bf4.l
000142|move.l|$a(a6), d0
000146|move.l|d0, -(a7)
000148|move.w|#$8, d0
00014C|ext.l|d0
00014E|add.l|d0, (a7)
000150|move.l|(a7)+, d0
000152|move.l|d0, $4bf6.l
000158|moveq|#$2, d7
00015A|cmp.w|$8(a6), d7
00015E|bge.b|$1a6
000160|move.w|d7, d1
000162|ext.l|d1
000164|lsl.l|#$2, d1
000166|movea.l|d1, a0
000168|adda.l|$a(a6), a0
00016C|move.l|(a0), d0
00016E|movea.l|d0, a5
000170|tst.w|$47aa.l
000176|beq.b|$188
000178|tst.l|$4c06.l
00017E|bne.b|$188
000180|move.l|a5, $4c06.l
000186|bra.b|$196
000188|tst.l|$4c0a.l
00018E|bne.b|$1a2
000190|move.l|a5, $4c0a.l
000196|addq.l|#$4, $4bf6.l
00019C|subq.w|#$1, $4bf4.l
0001A2|addq.w|#$1, d7
0001A4|bra.b|$15a
0001A6|tst.l|$4c0a.l
0001AC|bne.b|$1b4
0001AE|jsr|$184e.l
0001B4|tst.w|$47aa.l
0001BA|beq.b|$1e0
0001BC|tst.l|$4c06.l
0001C2|bne.b|$1ca
0001C4|jsr|$184e.l
0001CA|cmpi.l|#$184e, $47ac.l
0001D4|bne.b|$1e0
0001D6|move.l|#$2e8, $47ac.l
0001E0|movea.l|$47ac.l, a0
0001E6|jsr|(a0)
0001E8|move.w|$47a8.l, -(a7)
0001EE|jsr|$1804.l
0001F4|addq.w|#$2, a7
0001F6|movem.l|-$8(a6), d7/a5
0001FC|unlk|a6
0001FE|rts|
000200|link.w|a6, #$fff8
000204|movem.l|d7/a5, (a7)
000208|movea.l|$8(a6), a5
00020C|move.b|(a5)+, d0
00020E|ext.w|d0
000210|move.w|d0, d7
000212|beq.w|$2de
000216|move.w|d7, d0
000218|subi.w|#$61, d0
00021C|cmpi.w|#$17, d0
000220|bhi.w|$2d4
000224|lsl.w|#$2, d0
000226|movea.w|d0, a0
000228|adda.l|#$4610, a0
00022E|movea.l|(a0), a0
000230|jmp|(a0)
000232|bra.b|$20c
000234|move.l|#$9c6, $47ac.l
00023E|bra.b|$20c
000240|move.l|#$2e8, $47ac.l
00024A|bra.b|$20c
00024C|move.l|#$ac0, $47ac.l
000256|bra.b|$20c
000258|move.l|#$c68, $47ac.l
000262|bra.b|$20c
000264|move.l|#$912, $47ac.l
00026E|bra.b|$20c
000270|move.l|#$72c, $47ac.l
00027A|bra.b|$20c
00027C|move.l|#$d9e, $47ac.l
000286|bra.b|$20c
000288|addq.w|#$1, $4bfa.l
00028E|bra.w|$20c
000292|addq.w|#$1, $4bfc.l
000298|bra.w|$20c
00029C|addq.w|#$1, $4bfe.l
0002A2|bra.w|$20c
0002A6|addq.w|#$1, $4c00.l
0002AC|bra.w|$20c
0002B0|addq.w|#$1, $4c02.l
0002B6|bra.w|$20c
0002BA|addq.w|#$1, $4c04.l
0002C0|bra.w|$20c
0002C4|moveq|#$2, d0
0002C6|move.w|d0, $47aa.l
0002CC|bra.w|$20c
0002D0|moveq|#$1, d0
0002D2|bra.b|$2c6
0002D4|jsr|$184e.l
0002DA|bra.w|$20c
0002DE|movem.l|-$8(a6), d7/a5
0002E4|unlk|a6
0002E6|rts|
0002E8|link.w|a6, #$fff0
0002EC|movem.l|d6-d7/a5, (a7)
0002F0|tst.w|$4bf4.l
0002F6|bne.b|$30a
0002F8|move.l|#$475a, -(a7)
0002FE|moveq|#$1, d0
000300|move.w|d0, -(a7)
000302|jsr|$173e.l
000308|addq.w|#$6, a7
00030A|moveq|#$1, d0
00030C|move.w|d0, -(a7)
00030E|jsr|$1360.l
000314|addq.w|#$2, a7
000316|jsr|$18bc.l
00031C|tst.w|$4c02.l
000322|beq.b|$382
000324|jsr|$618.l
00032A|clr.w|-(a7)
00032C|moveq|#$2, d0
00032E|move.l|d0, -(a7)
000330|move.l|$4bcc.l, -(a7)
000336|jsr|$2d6e.l
00033C|lea.l|$a(a7), a7
000340|tst.l|$4bd4.l
000346|beq.b|$382
000348|jsr|$11a0.l
00034E|move.l|#$479c, -(a7)
000354|jsr|$1300.l
00035A|addq.w|#$4, a7
00035C|tst.w|d0
00035E|beq.b|$36c
000360|moveq|#$1, d0
000362|move.w|d0, -(a7)
000364|move.l|$4bf0.l, -(a7)
00036A|bra.b|$372
00036C|clr.w|-(a7)
00036E|moveq|#$2, d0
000370|move.l|d0, -(a7)
000372|move.l|$4bcc.l, -(a7)
000378|jsr|$2d6e.l
00037E|lea.l|$a(a7), a7
000382|jsr|$152c.l
000388|jsr|$11a0.l
00038E|move.w|d0, d6
000390|beq.w|$506
000394|cmpi.w|#$1, $47aa.l
00039C|bne.b|$3cc
00039E|move.l|$4c06.l, -(a7)
0003A4|jsr|$1300.l
0003AA|addq.w|#$4, a7
0003AC|tst.w|d0
0003AE|beq.b|$3cc
0003B0|moveq|#$1, d0
0003B2|move.w|d0, -(a7)
0003B4|moveq|#$e4, d0
0003B6|move.l|d0, -(a7)
0003B8|move.l|$4bcc.l, -(a7)
0003BE|jsr|$2d6e.l
0003C4|lea.l|$a(a7), a7
0003C8|bra.w|$506
0003CC|tst.w|$47aa.l
0003D2|bne.w|$4dc
0003D6|clr.w|d7
0003D8|cmp.w|$4bf4.l, d7
0003DE|bge.b|$408
0003E0|move.w|d7, d0
0003E2|ext.l|d0
0003E4|lsl.l|#$2, d0
0003E6|movea.l|d0, a0
0003E8|adda.l|$4bf6.l, a0
0003EE|move.l|(a0), d1
0003F0|movea.l|d1, a5
0003F2|move.l|a5, d0
0003F4|beq.b|$404
0003F6|move.l|a5, -(a7)
0003F8|jsr|$1300.l
0003FE|addq.w|#$4, a7
000400|tst.w|d0
000402|bne.b|$408
000404|addq.w|#$1, d7
000406|bra.b|$3d8
000408|cmp.w|$4bf4.l, d7
00040E|beq.w|$4dc
000412|moveq|#$1, d0
000414|move.w|d0, -(a7)
000416|move.l|$4bf0.l, -(a7)
00041C|move.l|$4bcc.l, -(a7)
000422|jsr|$2d6e.l
000428|lea.l|$a(a7), a7
00042C|move.w|d7, d0
00042E|ext.l|d0
000430|lsl.l|#$2, d0
000432|movea.l|d0, a0
000434|adda.l|$4bf6.l, a0
00043A|clr.l|(a0)
00043C|move.l|a5, -(a7)
00043E|move.w|d7, -(a7)
000440|jsr|$1022.l
000446|addq.w|#$6, a7
000448|move.l|#$47c0, -(a7)
00044E|move.l|a5, -(a7)
000450|jsr|$2b96.l
000456|addq.w|#$8, a7
000458|move.l|d0, -$4(a6)
00045C|bne.b|$474
00045E|move.l|a5, -(a7)
000460|move.l|#$4768, -(a7)
000466|moveq|#$1, d0
000468|move.w|d0, -(a7)
00046A|jsr|$173e.l
000470|lea.l|$a(a7), a7
000474|move.l|-$4(a6), -(a7)
000478|move.l|a5, -(a7)
00047A|jsr|$efc.l
000480|addq.w|#$8, a7
000482|tst.w|$4c04.l
000488|beq.b|$49a
00048A|move.l|a5, -(a7)
00048C|move.l|#$47c3, -(a7)
000492|jsr|$2686.l
000498|addq.w|#$8, a7
00049A|jsr|$1256.l
0004A0|move.l|a5, -(a7)
0004A2|move.l|-$4(a6), -(a7)
0004A6|jsr|$1876.l
0004AC|addq.w|#$8, a7
0004AE|move.l|d0, -(a7)
0004B0|move.l|a5, -(a7)
0004B2|move.l|-$4(a6), -(a7)
0004B6|move.l|$4c0e.l, -(a7)
0004BC|move.l|$4bd0.l, -(a7)
0004C2|jsr|$10f2.l
0004C8|lea.l|$14(a7), a7
0004CC|move.l|-$4(a6), -(a7)
0004D0|jsr|$31f2.l
0004D6|addq.w|#$4, a7
0004D8|bra.w|$388
0004DC|clr.w|-(a7)
0004DE|jsr|$850.l
0004E4|addq.w|#$2, a7
0004E6|cmpi.w|#$2, $47aa.l
0004EE|bne.w|$388
0004F2|move.l|$4c06.l, -(a7)
0004F8|jsr|$1300.l
0004FE|addq.w|#$4, a7
000500|tst.w|d0
000502|beq.w|$388
000506|tst.w|d6
000508|bne.b|$52c
00050A|tst.w|$47aa.l
000510|beq.b|$52c
000512|move.l|$4c06.l, -(a7)
000518|move.l|#$47da, -(a7)
00051E|moveq|#$1, d0
000520|move.w|d0, -(a7)
000522|jsr|$173e.l
000528|lea.l|$a(a7), a7
00052C|clr.w|d7
00052E|cmp.w|$4bf4.l, d7
000534|bge.w|$5f2
000538|move.w|d7, d0
00053A|ext.l|d0
00053C|lsl.l|#$2, d0
00053E|movea.l|d0, a0
000540|adda.l|$4bf6.l, a0
000546|move.l|(a0), d1
000548|movea.l|d1, a5
00054A|move.l|a5, d0
00054C|bne.b|$552
00054E|addq.w|#$1, d7
000550|bra.b|$52e
000552|move.l|a5, -(a7)
000554|move.w|d7, -(a7)
000556|jsr|$1022.l
00055C|addq.w|#$6, a7
00055E|move.l|#$47ed, -(a7)
000564|move.l|a5, -(a7)
000566|jsr|$2b96.l
00056C|addq.w|#$8, a7
00056E|move.l|d0, -$4(a6)
000572|bne.b|$58a
000574|move.l|a5, -(a7)
000576|move.l|#$4768, -(a7)
00057C|moveq|#$1, d0
00057E|move.w|d0, -(a7)
000580|jsr|$173e.l
000586|lea.l|$a(a7), a7
00058A|move.l|-$4(a6), -(a7)
00058E|move.l|a5, -(a7)
000590|jsr|$efc.l
000596|addq.w|#$8, a7
000598|tst.w|$4c04.l
00059E|beq.b|$5b0
0005A0|move.l|a5, -(a7)
0005A2|move.l|#$47f0, -(a7)
0005A8|jsr|$2686.l
0005AE|addq.w|#$8, a7
0005B0|jsr|$1256.l
0005B6|move.l|a5, -(a7)
0005B8|move.l|-$4(a6), -(a7)
0005BC|jsr|$1876.l
0005C2|addq.w|#$8, a7
0005C4|move.l|d0, -(a7)
0005C6|move.l|a5, -(a7)
0005C8|move.l|-$4(a6), -(a7)
0005CC|move.l|$4c0e.l, -(a7)
0005D2|move.l|$4bd0.l, -(a7)
0005D8|jsr|$10f2.l
0005DE|lea.l|$14(a7), a7
0005E2|move.l|-$4(a6), -(a7)
0005E6|jsr|$31f2.l
0005EC|addq.w|#$4, a7
0005EE|bra.w|$54e
0005F2|jsr|$11a0.l
0005F8|tst.w|d0
0005FA|beq.b|$608
0005FC|clr.w|-(a7)
0005FE|jsr|$850.l
000604|addq.w|#$2, a7
000606|bra.b|$5f2
000608|jsr|$15e2.l
00060E|movem.l|-$10(a6), d6-d7/a5
000614|unlk|a6
000616|rts|
000618|link.w|a6, #$ffda
00061C|movem.l|d7/a5, (a7)
000620|jsr|$11a0.l
000626|tst.w|d0
000628|beq.w|$6e8
00062C|clr.w|d7
00062E|cmp.w|$4bf4.l, d7
000634|bge.w|$6ca
000638|move.w|d7, d1
00063A|ext.l|d1
00063C|lsl.l|#$2, d1
00063E|movea.l|d1, a0
000640|adda.l|$4bf6.l, a0
000646|move.l|(a0), d0
000648|movea.l|d0, a5
00064A|move.l|a5, d0
00064C|beq.b|$6c4
00064E|move.l|a5, -(a7)
000650|jsr|$1300.l
000656|addq.w|#$4, a7
000658|tst.w|d0
00065A|beq.b|$6c4
00065C|pea.l|-$1e(a6)
000660|move.l|a5, -(a7)
000662|jsr|$3adc.l
000668|addq.w|#$8, a7
00066A|tst.w|d0
00066C|bge.b|$684
00066E|move.l|a5, -(a7)
000670|move.l|#$47b0, -(a7)
000676|moveq|#$1, d0
000678|move.w|d0, -(a7)
00067A|jsr|$173e.l
000680|lea.l|$a(a7), a7
000684|move.l|$4be6.l, d0
00068A|cmp.l|-$8(a6), d0
00068E|blt.b|$6c4
000690|tst.w|$4c04.l
000696|beq.b|$6a8
000698|move.l|a5, -(a7)
00069A|move.l|#$47ff, -(a7)
0006A0|jsr|$2686.l
0006A6|addq.w|#$8, a7
0006A8|move.w|d7, d0
0006AA|ext.l|d0
0006AC|lsl.l|#$2, d0
0006AE|movea.l|d0, a0
0006B0|adda.l|$4bf6.l, a0
0006B6|clr.l|(a0)
0006B8|move.l|a5, -(a7)
0006BA|move.w|d7, -(a7)
0006BC|jsr|$1022.l
0006C2|addq.w|#$6, a7
0006C4|addq.w|#$1, d7
0006C6|bra.w|$62e
0006CA|moveq|#$1, d0
0006CC|move.w|d0, -(a7)
0006CE|move.l|$4bf0.l, -(a7)
0006D4|move.l|$4bcc.l, -(a7)
0006DA|jsr|$2d6e.l
0006E0|lea.l|$a(a7), a7
0006E4|bra.w|$620
0006E8|clr.w|d7
0006EA|cmp.w|$4bf4.l, d7
0006F0|bge.b|$708
0006F2|move.w|d7, d0
0006F4|ext.l|d0
0006F6|lsl.l|#$2, d0
0006F8|movea.l|d0, a0
0006FA|adda.l|$4bf6.l, a0
000700|tst.l|(a0)
000702|bne.b|$708
000704|addq.w|#$1, d7
000706|bra.b|$6ea
000708|cmp.w|$4bf4.l, d7
00070E|blt.b|$722
000710|move.l|#$475a, -(a7)
000716|moveq|#$1, d0
000718|move.w|d0, -(a7)
00071A|jsr|$173e.l
000720|addq.w|#$6, a7
000722|movem.l|-$26(a6), d7/a5
000728|unlk|a6
00072A|rts|
00072C|link.w|a6, #$fff8
000730|movem.l|d7, (a7)
000734|moveq|#$1, d0
000736|move.w|d0, -(a7)
000738|jsr|$1360.l
00073E|addq.w|#$2, a7
000740|jsr|$18bc.l
000746|jsr|$152c.l
00074C|jsr|$11a0.l
000752|move.w|d0, d7
000754|beq.b|$798
000756|cmpi.w|#$1, $47aa.l
00075E|bne.b|$772
000760|move.l|$4c06.l, -(a7)
000766|jsr|$1300.l
00076C|addq.w|#$4, a7
00076E|tst.w|d0
000770|bne.b|$798
000772|clr.w|-(a7)
000774|jsr|$850.l
00077A|addq.w|#$2, a7
00077C|cmpi.w|#$2, $47aa.l
000784|bne.b|$74c
000786|move.l|$4c06.l, -(a7)
00078C|jsr|$1300.l
000792|addq.w|#$4, a7
000794|tst.w|d0
000796|beq.b|$74c
000798|tst.w|d7
00079A|bne.b|$7be
00079C|tst.w|$47aa.l
0007A2|beq.b|$7be
0007A4|move.l|$4c06.l, -(a7)
0007AA|move.l|#$480f, -(a7)
0007B0|moveq|#$1, d0
0007B2|move.w|d0, -(a7)
0007B4|jsr|$173e.l
0007BA|lea.l|$a(a7), a7
0007BE|move.l|$4bcc.l, -(a7)
0007C4|jsr|$2ddc.l
0007CA|addq.w|#$4, a7
0007CC|move.l|d0, -$4(a6)
0007D0|cmpi.w|#$1, $47aa.l
0007D8|bne.b|$7e2
0007DA|subi.l|#$1c, -$4(a6)
0007E2|clr.w|-(a7)
0007E4|moveq|#$2, d0
0007E6|move.l|d0, -(a7)
0007E8|move.l|$4bcc.l, -(a7)
0007EE|jsr|$2d6e.l
0007F4|lea.l|$a(a7), a7
0007F8|jsr|$11a0.l
0007FE|tst.w|d0
000800|beq.b|$810
000802|moveq|#$1, d0
000804|move.w|d0, -(a7)
000806|jsr|$850.l
00080C|addq.w|#$2, a7
00080E|bra.b|$7f8
000810|tst.w|d7
000812|beq.b|$840
000814|clr.w|-(a7)
000816|move.l|-$4(a6), -(a7)
00081A|move.l|$4bcc.l, -(a7)
000820|jsr|$2d6e.l
000826|lea.l|$a(a7), a7
00082A|jsr|$11a0.l
000830|tst.w|d0
000832|beq.b|$840
000834|clr.w|-(a7)
000836|jsr|$850.l
00083C|addq.w|#$2, a7
00083E|bra.b|$82a
000840|jsr|$15e2.l
000846|movem.l|-$8(a6), d7
00084C|unlk|a6
00084E|rts|
000850|link.w|a6, #$fff0
000854|movem.l|d4-d7, (a7)
000858|move.w|$8(a6), d7
00085C|clr.w|d6
00085E|clr.w|d5
000860|cmp.w|$4bf4.l, d5
000866|bge.b|$88c
000868|move.w|d5, d0
00086A|ext.l|d0
00086C|lsl.l|#$2, d0
00086E|movea.l|d0, a0
000870|adda.l|$4bf6.l, a0
000876|move.l|(a0), -(a7)
000878|jsr|$1300.l
00087E|addq.w|#$4, a7
000880|tst.w|d0
000882|beq.b|$888
000884|addq.w|#$1, d6
000886|bra.b|$88c
000888|addq.w|#$1, d5
00088A|bra.b|$860
00088C|cmp.w|d7, d6
00088E|bne.b|$8d8
000890|tst.w|$4c04.l
000896|beq.b|$8a6
000898|move.l|#$4822, -(a7)
00089E|jsr|$178e.l
0008A4|addq.w|#$4, a7
0008A6|move.l|$4bf0.l, d4
0008AC|jsr|$1256.l
0008B2|move.l|d4, -(a7)
0008B4|move.l|$4c0a.l, -(a7)
0008BA|move.l|$4bcc.l, -(a7)
0008C0|move.l|$4c0e.l, -(a7)
0008C6|move.l|$4bd0.l, -(a7)
0008CC|jsr|$10f2.l
0008D2|lea.l|$14(a7), a7
0008D6|bra.b|$908
0008D8|tst.w|$4c04.l
0008DE|beq.b|$8ee
0008E0|move.l|#$4829, -(a7)
0008E6|jsr|$178e.l
0008EC|addq.w|#$4, a7
0008EE|moveq|#$1, d0
0008F0|move.w|d0, -(a7)
0008F2|move.l|$4bf0.l, -(a7)
0008F8|move.l|$4bcc.l, -(a7)
0008FE|jsr|$2d6e.l
000904|lea.l|$a(a7), a7
000908|movem.l|-$10(a6), d4-d7
00090E|unlk|a6
000910|rts|
000912|link.w|a6, #$0
000916|clr.w|-(a7)
000918|jsr|$1360.l
00091E|addq.w|#$2, a7
000920|jsr|$11a0.l
000926|tst.w|d0
000928|beq.b|$960
00092A|tst.w|$4bf4.l
000930|beq.b|$93c
000932|jsr|$fc6.l
000938|tst.w|d0
00093A|beq.b|$944
00093C|jsr|$97a.l
000942|bra.b|$920
000944|moveq|#$1, d0
000946|move.w|d0, -(a7)
000948|move.l|$4bf0.l, -(a7)
00094E|move.l|$4bcc.l, -(a7)
000954|jsr|$2d6e.l
00095A|lea.l|$a(a7), a7
00095E|bra.b|$920
000960|tst.w|$4bf4.l
000966|beq.b|$976
000968|move.l|#$4762, -(a7)
00096E|jsr|$107e.l
000974|addq.w|#$4, a7
000976|unlk|a6
000978|rts|
00097A|link.w|a6, #$fff2
00097E|movem.l|d7/a5, (a7)
000982|tst.w|$4c04.l
000988|beq.b|$994
00098A|clr.l|-(a7)
00098C|jsr|$178e.l
000992|addq.w|#$4, a7
000994|move.l|$4bf0.l, -(a7)
00099A|move.l|$4c0a.l, -(a7)
0009A0|move.l|$4bcc.l, -(a7)
0009A6|move.l|#$4831, -(a7)
0009AC|move.l|#$4ac8, -(a7)
0009B2|jsr|$10f2.l
0009B8|lea.l|$14(a7), a7
0009BC|movem.l|-$e(a6), d7/a5
0009C2|unlk|a6
0009C4|rts|
0009C6|link.w|a6, #$fffc
0009CA|movem.l|d7, (a7)
0009CE|tst.w|$4bf4.l
0009D4|bne.b|$9e8
0009D6|move.l|#$475a, -(a7)
0009DC|moveq|#$1, d0
0009DE|move.w|d0, -(a7)
0009E0|jsr|$173e.l
0009E6|addq.w|#$6, a7
0009E8|moveq|#$1, d0
0009EA|move.w|d0, -(a7)
0009EC|jsr|$1360.l
0009F2|addq.w|#$2, a7
0009F4|jsr|$18bc.l
0009FA|jsr|$152c.l
000A00|jsr|$11a0.l
000A06|tst.w|d0
000A08|beq.w|$a92
000A0C|jsr|$fc6.l
000A12|tst.w|d0
000A14|beq.b|$a48
000A16|tst.w|$4c04.l
000A1C|beq.b|$a2c
000A1E|move.l|#$4838, -(a7)
000A24|jsr|$178e.l
000A2A|addq.w|#$4, a7
000A2C|moveq|#$1, d0
000A2E|move.w|d0, -(a7)
000A30|move.l|$4bf0.l, -(a7)
000A36|move.l|$4bcc.l, -(a7)
000A3C|jsr|$2d6e.l
000A42|lea.l|$a(a7), a7
000A46|bra.b|$a00
000A48|tst.w|$4c04.l
000A4E|beq.b|$a5e
000A50|move.l|#$4840, -(a7)
000A56|jsr|$178e.l
000A5C|addq.w|#$4, a7
000A5E|move.l|$4bf0.l, d7
000A64|jsr|$1256.l
000A6A|move.l|d7, -(a7)
000A6C|move.l|$4c0a.l, -(a7)
000A72|move.l|$4bcc.l, -(a7)
000A78|move.l|$4c0e.l, -(a7)
000A7E|move.l|$4bd0.l, -(a7)
000A84|jsr|$10f2.l
000A8A|lea.l|$14(a7), a7
000A8E|bra.w|$a00
000A92|move.l|#$4847, -(a7)
000A98|jsr|$107e.l
000A9E|addq.w|#$4, a7
000AA0|tst.w|d0
000AA2|beq.b|$ab0
000AA4|moveq|#$2, d0
000AA6|move.w|d0, -(a7)
000AA8|jsr|$1804.l
000AAE|addq.w|#$2, a7
000AB0|jsr|$15e2.l
000AB6|movem.l|-$4(a6), d7
000ABC|unlk|a6
000ABE|rts|
000AC0|link.w|a6, #$fff4
000AC4|movem.l|d7/a4-a5, (a7)
000AC8|tst.w|$4bf4.l
000ACE|bne.b|$ae2
000AD0|move.l|#$475a, -(a7)
000AD6|moveq|#$1, d0
000AD8|move.w|d0, -(a7)
000ADA|jsr|$173e.l
000AE0|addq.w|#$6, a7
000AE2|moveq|#$1, d0
000AE4|move.w|d0, -(a7)
000AE6|jsr|$1360.l
000AEC|addq.w|#$2, a7
000AEE|moveq|#$2, d0
000AF0|move.w|d0, -(a7)
000AF2|clr.l|-(a7)
000AF4|move.l|$4bcc.l, -(a7)
000AFA|jsr|$2d6e.l
000B00|lea.l|$a(a7), a7
000B04|clr.w|d7
000B06|cmp.w|$4bf4.l, d7
000B0C|bge.w|$c5e
000B10|move.w|d7, d0
000B12|ext.l|d0
000B14|lsl.l|#$2, d0
000B16|movea.l|d0, a0
000B18|adda.l|$4bf6.l, a0
000B1E|move.l|(a0), d1
000B20|movea.l|d1, a5
000B22|move.l|a5, d0
000B24|bne.b|$b2a
000B26|addq.w|#$1, d7
000B28|bra.b|$b06
000B2A|move.l|a5, -(a7)
000B2C|move.w|d7, -(a7)
000B2E|jsr|$1022.l
000B34|addq.w|#$6, a7
000B36|move.l|#$484f, -(a7)
000B3C|move.l|a5, -(a7)
000B3E|jsr|$2b96.l
000B44|addq.w|#$8, a7
000B46|movea.l|d0, a4
000B48|move.l|a4, d0
000B4A|bne.b|$b62
000B4C|move.l|a5, -(a7)
000B4E|move.l|#$4768, -(a7)
000B54|moveq|#$1, d0
000B56|move.w|d0, -(a7)
000B58|jsr|$173e.l
000B5E|lea.l|$a(a7), a7
000B62|move.l|a4, -(a7)
000B64|move.l|a5, -(a7)
000B66|jsr|$efc.l
000B6C|addq.w|#$8, a7
000B6E|tst.w|$4c04.l
000B74|beq.b|$b86
000B76|move.l|a5, -(a7)
000B78|move.l|#$4852, -(a7)
000B7E|jsr|$2686.l
000B84|addq.w|#$8, a7
000B86|move.l|$4be6.l, -(a7)
000B8C|jsr|$36aa.l
000B92|addq.w|#$4, a7
000B94|move.l|d0, $4be6.l
000B9A|move.w|$4bea.l, -(a7)
000BA0|jsr|$36b8.l
000BA6|addq.w|#$2, a7
000BA8|move.w|d0, $4bea.l
000BAE|move.w|$4bec.l, -(a7)
000BB4|jsr|$36b8.l
000BBA|addq.w|#$2, a7
000BBC|move.w|d0, $4bec.l
000BC2|move.w|$4bee.l, -(a7)
000BC8|jsr|$36b8.l
000BCE|addq.w|#$2, a7
000BD0|move.w|d0, $4bee.l
000BD6|move.l|$4bf0.l, -(a7)
000BDC|jsr|$36aa.l
000BE2|addq.w|#$4, a7
000BE4|move.l|d0, $4bf0.l
000BEA|move.l|$4bcc.l, -(a7)
000BF0|moveq|#$1, d0
000BF2|move.w|d0, -(a7)
000BF4|moveq|#$1c, d0
000BF6|move.w|d0, -(a7)
000BF8|move.l|#$4bd8, -(a7)
000BFE|jsr|$2cd4.l
000C04|lea.l|$c(a7), a7
000C08|movea.l|$4bcc.l, a0
000C0E|move.b|$16(a0), d0
000C12|ext.w|d0
000C14|andi.w|#$80, d0
000C18|beq.b|$c28
000C1A|move.l|$4c0a.l, -(a7)
000C20|jsr|$182e.l
000C26|addq.w|#$4, a7
000C28|move.l|a5, -(a7)
000C2A|move.l|a4, -(a7)
000C2C|jsr|$1876.l
000C32|addq.w|#$8, a7
000C34|move.l|d0, -(a7)
000C36|move.l|a5, -(a7)
000C38|move.l|a4, -(a7)
000C3A|move.l|$4c0a.l, -(a7)
000C40|move.l|$4bcc.l, -(a7)
000C46|jsr|$10f2.l
000C4C|lea.l|$14(a7), a7
000C50|move.l|a4, -(a7)
000C52|jsr|$31f2.l
000C58|addq.w|#$4, a7
000C5A|bra.w|$b26
000C5E|movem.l|-$c(a6), d7/a4-a5
000C64|unlk|a6
000C66|rts|
000C68|link.w|a6, #$fff4
000C6C|movem.l|d6-d7/a5, (a7)
000C70|clr.w|-(a7)
000C72|jsr|$1360.l
000C78|addq.w|#$2, a7
000C7A|jsr|$11a0.l
000C80|tst.w|d0
000C82|beq.w|$d7e
000C86|tst.w|$4bf4.l
000C8C|beq.b|$c9a
000C8E|jsr|$fc6.l
000C94|tst.w|d0
000C96|beq.w|$d60
000C9A|clr.w|d6
000C9C|movea.l|#$4bd8, a5
000CA2|cmpi.w|#$e, d6
000CA6|bge.b|$cc4
000CA8|move.b|(a5)+, d0
000CAA|ext.w|d0
000CAC|move.w|d0, d7
000CAE|beq.b|$cc4
000CB0|move.l|#$4ac8, -(a7)
000CB6|move.w|d7, -(a7)
000CB8|jsr|$2b40.l
000CBE|addq.w|#$6, a7
000CC0|addq.w|#$1, d6
000CC2|bra.b|$ca2
000CC4|tst.w|$4c04.l
000CCA|beq.w|$d4e
000CCE|move.w|d6, d0
000CD0|addq.w|#$1, d6
000CD2|cmpi.w|#$f, d0
000CD6|bge.b|$cec
000CD8|move.l|#$4ac8, -(a7)
000CDE|moveq|#$20, d0
000CE0|move.w|d0, -(a7)
000CE2|jsr|$2b40.l
000CE8|addq.w|#$6, a7
000CEA|bra.b|$cce
000CEC|move.w|$4bec.l, -(a7)
000CF2|move.w|$4bea.l, -(a7)
000CF8|move.l|#$4865, -(a7)
000CFE|jsr|$2686.l
000D04|addq.w|#$8, a7
000D06|move.w|$4bee.l, -(a7)
000D0C|move.l|#$486e, -(a7)
000D12|jsr|$2686.l
000D18|addq.w|#$6, a7
000D1A|move.l|$4bf0.l, -(a7)
000D20|move.l|#$4874, -(a7)
000D26|jsr|$2686.l
000D2C|addq.w|#$8, a7
000D2E|move.l|#$4be6, -(a7)
000D34|jsr|$1f74.l
000D3A|addq.w|#$4, a7
000D3C|move.l|d0, -(a7)
000D3E|move.l|#$487b, -(a7)
000D44|jsr|$2686.l
000D4A|addq.w|#$8, a7
000D4C|bra.b|$d60
000D4E|move.l|#$4ac8, -(a7)
000D54|moveq|#$a, d0
000D56|move.w|d0, -(a7)
000D58|jsr|$2b40.l
000D5E|addq.w|#$6, a7
000D60|moveq|#$1, d0
000D62|move.w|d0, -(a7)
000D64|move.l|$4bf0.l, -(a7)
000D6A|move.l|$4bcc.l, -(a7)
000D70|jsr|$2d6e.l
000D76|lea.l|$a(a7), a7
000D7A|bra.w|$c7a
000D7E|tst.w|$4bf4.l
000D84|beq.b|$d94
000D86|move.l|#$4762, -(a7)
000D8C|jsr|$107e.l
000D92|addq.w|#$4, a7
000D94|movem.l|-$c(a6), d6-d7/a5
000D9A|unlk|a6
000D9C|rts|
000D9E|link.w|a6, #$ffd8
000DA2|movem.l|d7/a4-a5, (a7)
000DA6|clr.w|-(a7)
000DA8|jsr|$1360.l
000DAE|addq.w|#$2, a7
000DB0|jsr|$11a0.l
000DB6|tst.w|d0
000DB8|beq.w|$edc
000DBC|tst.w|$4bf4.l
000DC2|beq.b|$dce
000DC4|jsr|$fc6.l
000DCA|tst.w|d0
000DCC|beq.b|$e1c
000DCE|movea.l|#$4bd8, a5
000DD4|lea.l|-$10(a6), a4
000DD8|cmpa.l|#$4be6, a5
000DDE|bcc.b|$dec
000DE0|move.b|(a5)+, d0
000DE2|ext.w|d0
000DE4|move.w|d0, d7
000DE6|beq.b|$dec
000DE8|move.b|d7, (a4)+
000DEA|bra.b|$dd8
000DEC|clr.b|(a4)
000DEE|move.l|#$487e, -(a7)
000DF4|pea.l|-$10(a6)
000DF8|jsr|$2b96.l
000DFE|addq.w|#$8, a7
000E00|move.l|d0, -$14(a6)
000E04|bne.b|$e3a
000E06|pea.l|-$10(a6)
000E0A|move.l|#$4778, -(a7)
000E10|clr.w|-(a7)
000E12|jsr|$173e.l
000E18|lea.l|$a(a7), a7
000E1C|moveq|#$1, d0
000E1E|move.w|d0, -(a7)
000E20|move.l|$4bf0.l, -(a7)
000E26|move.l|$4bcc.l, -(a7)
000E2C|jsr|$2d6e.l
000E32|lea.l|$a(a7), a7
000E36|bra.w|$db0
000E3A|tst.w|$4c04.l
000E40|beq.b|$e50
000E42|move.l|#$4881, -(a7)
000E48|jsr|$178e.l
000E4E|addq.w|#$4, a7
000E50|move.l|$4bf0.l, -(a7)
000E56|move.l|$4c0a.l, -(a7)
000E5C|move.l|$4bcc.l, -(a7)
000E62|pea.l|-$10(a6)
000E66|move.l|-$14(a6), -(a7)
000E6A|jsr|$10f2.l
000E70|lea.l|$14(a7), a7
000E74|move.w|$4bee.l, -(a7)
000E7A|pea.l|-$10(a6)
000E7E|jsr|$36c0.l
000E84|addq.w|#$6, a7
000E86|move.l|-$14(a6), -(a7)
000E8A|jsr|$31f2.l
000E90|addq.w|#$4, a7
000E92|tst.w|$4bfc.l
000E98|beq.w|$db0
000E9C|pea.l|-$1c(a6)
000EA0|jsr|$3c76.l
000EA6|addq.w|#$4, a7
000EA8|move.l|$4be6.l, -$18(a6)
000EB0|pea.l|-$1c(a6)
000EB4|pea.l|-$10(a6)
000EB8|jsr|$3cbe.l
000EBE|addq.w|#$8, a7
000EC0|tst.w|d0
000EC2|bge.w|$db0
000EC6|pea.l|-$10(a6)
000ECA|move.l|#$488c, -(a7)
000ED0|clr.w|-(a7)
000ED2|jsr|$173e.l
000ED8|bra.w|$e32
000EDC|tst.w|$4bf4.l
000EE2|beq.b|$ef2
000EE4|move.l|#$4762, -(a7)
000EEA|jsr|$107e.l
000EF0|addq.w|#$4, a7
000EF2|movem.l|-$28(a6), d7/a4-a5
000EF8|unlk|a6
000EFA|rts|
000EFC|link.w|a6, #$ffd6
000F00|movem.l|d7/a4-a5, (a7)
000F04|movea.l|$8(a6), a5
000F08|tst.b|(a5)+
000F0A|bne.b|$f08
000F0C|cmpa.l|$8(a6), a5
000F10|bls.b|$f24
000F12|move.b|-$1(a5), d0
000F16|ext.w|d0
000F18|move.w|d0, d7
000F1A|cmpi.w|#$5c, d7
000F1E|beq.b|$f24
000F20|subq.l|#$1, a5
000F22|bra.b|$f0c
000F24|movea.l|#$4bd8, a4
000F2A|move.b|(a5)+, d0
000F2C|ext.w|d0
000F2E|move.w|d0, d7
000F30|beq.b|$f3e
000F32|cmpa.l|#$4be6, a4
000F38|bcc.b|$f2a
000F3A|move.b|d7, (a4)+
000F3C|bra.b|$f2a
000F3E|cmpa.l|#$4be6, a4
000F44|bcc.b|$f4a
000F46|clr.b|(a4)+
000F48|bra.b|$f3e
000F4A|pea.l|-$1e(a6)
000F4E|move.l|$8(a6), -(a7)
000F52|jsr|$3adc.l
000F58|addq.w|#$8, a7
000F5A|tst.w|d0
000F5C|bge.b|$f76
000F5E|move.l|$8(a6), -(a7)
000F62|move.l|#$47b0, -(a7)
000F68|moveq|#$1, d0
000F6A|move.w|d0, -(a7)
000F6C|jsr|$173e.l
000F72|lea.l|$a(a7), a7
000F76|tst.w|$4bfc.l
000F7C|beq.b|$f88
000F7E|move.l|-$8(a6), $4be6.l
000F86|bra.b|$f96
000F88|move.l|#$4be6, -(a7)
000F8E|jsr|$3c76.l
000F94|addq.w|#$4, a7
000F96|move.w|-$16(a6), $4bec.l
000F9E|move.w|-$14(a6), $4bea.l
000FA6|move.w|-$1a(a6), d0
000FAA|andi.w|#$1ff, d0
000FAE|move.w|d0, $4bee.l
000FB4|move.l|-$10(a6), $4bf0.l
000FBC|movem.l|-$2a(a6), d7/a4-a5
000FC2|unlk|a6
000FC4|rts|
000FC6|link.w|a6, #$fff4
000FCA|movem.l|d6-d7/a5, (a7)
000FCE|clr.w|d6
000FD0|clr.w|d7
000FD2|cmp.w|$4bf4.l, d7
000FD8|bge.b|$1016
000FDA|move.w|d7, d0
000FDC|ext.l|d0
000FDE|lsl.l|#$2, d0
000FE0|movea.l|d0, a0
000FE2|adda.l|$4bf6.l, a0
000FE8|move.l|(a0), d1
000FEA|movea.l|d1, a5
000FEC|move.l|a5, d0
000FEE|bne.b|$ff4
000FF0|addq.w|#$1, d7
000FF2|bra.b|$fd2
000FF4|move.l|a5, -(a7)
000FF6|jsr|$1300.l
000FFC|addq.w|#$4, a7
000FFE|tst.w|d0
001000|beq.b|$ff0
001002|addq.w|#$1, d6
001004|move.w|d7, d0
001006|ext.l|d0
001008|lsl.l|#$2, d0
00100A|movea.l|d0, a0
00100C|adda.l|$4bf6.l, a0
001012|clr.l|(a0)
001014|bra.b|$ff0
001016|move.w|d6, d0
001018|movem.l|-$c(a6), d6-d7/a5
00101E|unlk|a6
001020|rts|
001022|link.w|a6, #$fff4
001026|movem.l|d7/a4-a5, (a7)
00102A|move.w|$8(a6), d7
00102E|movea.l|$a(a6), a5
001032|addq.w|#$1, d7
001034|cmp.w|$4bf4.l, d7
00103A|bge.b|$1074
00103C|move.w|d7, d0
00103E|ext.l|d0
001040|lsl.l|#$2, d0
001042|movea.l|d0, a0
001044|adda.l|$4bf6.l, a0
00104A|move.l|(a0), d1
00104C|movea.l|d1, a4
00104E|move.l|a4, d0
001050|beq.b|$1032
001052|move.l|a4, -(a7)
001054|move.l|a5, -(a7)
001056|jsr|$256a.l
00105C|addq.w|#$8, a7
00105E|tst.w|d0
001060|bne.b|$1032
001062|move.w|d7, d0
001064|ext.l|d0
001066|lsl.l|#$2, d0
001068|movea.l|d0, a0
00106A|adda.l|$4bf6.l, a0
001070|clr.l|(a0)
001072|bra.b|$1032
001074|movem.l|-$c(a6), d7/a4-a5
00107A|unlk|a6
00107C|rts|
00107E|link.w|a6, #$fff4
001082|movem.l|d6-d7/a5, (a7)
001086|clr.w|d6
001088|clr.w|d7
00108A|cmp.w|$4bf4.l, d7
001090|bge.b|$10e6
001092|move.w|d7, d1
001094|ext.l|d1
001096|lsl.l|#$2, d1
001098|movea.l|d1, a0
00109A|adda.l|$4bf6.l, a0
0010A0|move.l|(a0), d0
0010A2|movea.l|d0, a5
0010A4|move.l|a5, d0
0010A6|beq.b|$10e2
0010A8|move.w|d6, d0
0010AA|addq.w|#$1, d6
0010AC|tst.w|d0
0010AE|bne.b|$10ca
0010B0|move.l|$8(a6), -(a7)
0010B4|move.l|#$48a6, -(a7)
0010BA|move.l|#$4ae2, -(a7)
0010C0|jsr|$26a0.l
0010C6|lea.l|$c(a7), a7
0010CA|move.l|a5, -(a7)
0010CC|move.l|#$48af, -(a7)
0010D2|move.l|#$4ae2, -(a7)
0010D8|jsr|$26a0.l
0010DE|lea.l|$c(a7), a7
0010E2|addq.w|#$1, d7
0010E4|bra.b|$108a
0010E6|move.w|d6, d0
0010E8|movem.l|-$c(a6), d6-d7/a5
0010EE|unlk|a6
0010F0|rts|
0010F2|link.w|a6, #$fffc
0010F6|movem.l|d7, (a7)
0010FA|tst.l|$4bd4.l
001100|beq.b|$1112
001102|move.l|$10(a6), -(a7)
001106|move.l|$8(a6), -(a7)
00110A|jsr|$1ab8.l
001110|addq.w|#$8, a7
001112|tst.l|$18(a6)
001116|beq.b|$1196
001118|cmpi.l|#$200, $18(a6)
001120|ble.b|$1128
001122|move.w|#$200, d0
001126|bra.b|$112c
001128|move.w|$1a(a6), d0
00112C|move.w|d0, d7
00112E|move.l|$10(a6), -(a7)
001132|move.w|d7, -(a7)
001134|moveq|#$1, d0
001136|move.w|d0, -(a7)
001138|move.l|#$4c12, -(a7)
00113E|jsr|$2c18.l
001144|lea.l|$c(a7), a7
001148|move.w|d0, d1
00114A|move.w|d7, d0
00114C|cmp.w|d1, d0
00114E|beq.b|$115c
001150|move.l|$14(a6), -(a7)
001154|jsr|$182e.l
00115A|addq.w|#$4, a7
00115C|move.l|$8(a6), -(a7)
001160|move.w|d7, -(a7)
001162|moveq|#$1, d0
001164|move.w|d0, -(a7)
001166|move.l|#$4c12, -(a7)
00116C|jsr|$2cd4.l
001172|lea.l|$c(a7), a7
001176|move.w|d0, d1
001178|move.w|d7, d0
00117A|cmp.w|d1, d0
00117C|beq.b|$118a
00117E|move.l|$c(a6), -(a7)
001182|jsr|$182e.l
001188|addq.w|#$4, a7
00118A|move.w|d7, d0
00118C|ext.l|d0
00118E|sub.l|d0, $18(a6)
001192|bra.w|$1112
001196|movem.l|-$4(a6), d7
00119C|unlk|a6
00119E|rts|
0011A0|link.w|a6, #$0
0011A4|move.l|$4bcc.l, -(a7)
0011AA|moveq|#$1, d0
0011AC|move.w|d0, -(a7)
0011AE|moveq|#$1c, d0
0011B0|move.w|d0, -(a7)
0011B2|move.l|#$4bd8, -(a7)
0011B8|jsr|$2c18.l
0011BE|lea.l|$c(a7), a7
0011C2|cmpi.w|#$1, d0
0011C6|beq.b|$11ec
0011C8|movea.l|$4bcc.l, a0
0011CE|move.b|$16(a0), d0
0011D2|ext.w|d0
0011D4|andi.w|#$80, d0
0011D8|beq.b|$11e8
0011DA|move.l|$4c0a.l, -(a7)
0011E0|jsr|$182e.l
0011E6|addq.w|#$4, a7
0011E8|clr.w|d0
0011EA|bra.b|$1252
0011EC|move.l|$4be6.l, -(a7)
0011F2|jsr|$36aa.l
0011F8|addq.w|#$4, a7
0011FA|move.l|d0, $4be6.l
001200|move.w|$4bea.l, -(a7)
001206|jsr|$36b8.l
00120C|addq.w|#$2, a7
00120E|move.w|d0, $4bea.l
001214|move.w|$4bec.l, -(a7)
00121A|jsr|$36b8.l
001220|addq.w|#$2, a7
001222|move.w|d0, $4bec.l
001228|move.w|$4bee.l, -(a7)
00122E|jsr|$36b8.l
001234|addq.w|#$2, a7
001236|move.w|d0, $4bee.l
00123C|move.l|$4bf0.l, -(a7)
001242|jsr|$36aa.l
001248|addq.w|#$4, a7
00124A|move.l|d0, $4bf0.l
001250|moveq|#$1, d0
001252|unlk|a6
001254|rts|
001256|link.w|a6, #$0
00125A|move.l|$4be6.l, -(a7)
001260|jsr|$36aa.l
001266|addq.w|#$4, a7
001268|move.l|d0, $4be6.l
00126E|move.w|$4bea.l, -(a7)
001274|jsr|$36b8.l
00127A|addq.w|#$2, a7
00127C|move.w|d0, $4bea.l
001282|move.w|$4bec.l, -(a7)
001288|jsr|$36b8.l
00128E|addq.w|#$2, a7
001290|move.w|d0, $4bec.l
001296|move.w|$4bee.l, -(a7)
00129C|jsr|$36b8.l
0012A2|addq.w|#$2, a7
0012A4|move.w|d0, $4bee.l
0012AA|move.l|$4bf0.l, -(a7)
0012B0|jsr|$36aa.l
0012B6|addq.w|#$4, a7
0012B8|move.l|d0, $4bf0.l
0012BE|move.l|$4bd0.l, -(a7)
0012C4|moveq|#$1, d0
0012C6|move.w|d0, -(a7)
0012C8|moveq|#$1c, d0
0012CA|move.w|d0, -(a7)
0012CC|move.l|#$4bd8, -(a7)
0012D2|jsr|$2cd4.l
0012D8|lea.l|$c(a7), a7
0012DC|movea.l|$4bd0.l, a0
0012E2|move.b|$16(a0), d0
0012E6|ext.w|d0
0012E8|andi.w|#$80, d0
0012EC|beq.b|$12fc
0012EE|move.l|$4c0e.l, -(a7)
0012F4|jsr|$182e.l
0012FA|addq.w|#$4, a7
0012FC|unlk|a6
0012FE|rts|
001300|link.w|a6, #$fff4
001304|movem.l|d7/a4-a5, (a7)
001308|movea.l|$8(a6), a5
00130C|move.l|a5, d0
00130E|beq.b|$1354
001310|tst.b|(a5)+
001312|bne.b|$1310
001314|cmpa.l|$8(a6), a5
001318|bls.b|$132c
00131A|move.b|-$1(a5), d0
00131E|ext.w|d0
001320|move.w|d0, d7
001322|cmpi.w|#$5c, d7
001326|beq.b|$132c
001328|subq.l|#$1, a5
00132A|bra.b|$1314
00132C|movea.l|#$4bd8, a4
001332|moveq|#$e, d7
001334|tst.w|d7
001336|beq.b|$1350
001338|move.b|(a4)+, d1
00133A|ext.w|d1
00133C|move.b|(a5), d0
00133E|ext.w|d0
001340|cmp.w|d1, d0
001342|bne.b|$1350
001344|tst.b|(a5)+
001346|bne.b|$134c
001348|moveq|#$1, d0
00134A|bra.b|$1356
00134C|subq.w|#$1, d7
00134E|bra.b|$1334
001350|tst.w|d7
001352|beq.b|$1348
001354|clr.w|d0
001356|movem.l|-$c(a6), d7/a4-a5
00135C|unlk|a6
00135E|rts|
001360|link.w|a6, #$fffe
001364|move.l|#$48b3, -(a7)
00136A|move.l|$4c0a.l, -(a7)
001370|jsr|$2b96.l
001376|addq.w|#$8, a7
001378|move.l|d0, $4bcc.l
00137E|bne.w|$1470
001382|tst.w|$8(a6)
001386|bne.b|$13a2
001388|move.l|$4c0a.l, -(a7)
00138E|move.l|#$4768, -(a7)
001394|moveq|#$1, d0
001396|move.w|d0, -(a7)
001398|jsr|$173e.l
00139E|lea.l|$a(a7), a7
0013A2|move.l|#$48b6, -(a7)
0013A8|move.l|$4c0a.l, -(a7)
0013AE|jsr|$2b96.l
0013B4|addq.w|#$8, a7
0013B6|move.l|d0, $4bcc.l
0013BC|beq.b|$13e2
0013BE|move.l|$4bcc.l, -(a7)
0013C4|move.l|#$48b9, -(a7)
0013CA|move.l|$4c0a.l, -(a7)
0013D0|jsr|$2bea.l
0013D6|lea.l|$c(a7), a7
0013DA|move.l|d0, $4bcc.l
0013E0|bne.b|$13fc
0013E2|move.l|$4c0a.l, -(a7)
0013E8|move.l|#$4778, -(a7)
0013EE|moveq|#$1, d0
0013F0|move.w|d0, -(a7)
0013F2|jsr|$173e.l
0013F8|lea.l|$a(a7), a7
0013FC|tst.w|$4bfa.l
001402|bne.b|$1418
001404|move.l|$4c0a.l, -(a7)
00140A|move.l|#$48bd, -(a7)
001410|jsr|$2686.l
001416|addq.w|#$8, a7
001418|move.w|#$ff5d, -$2(a6)
00141E|move.w|-$2(a6), -(a7)
001422|jsr|$36b8.l
001428|addq.w|#$2, a7
00142A|move.w|d0, -$2(a6)
00142E|move.l|$4bcc.l, -(a7)
001434|moveq|#$1, d0
001436|move.w|d0, -(a7)
001438|moveq|#$2, d0
00143A|move.w|d0, -(a7)
00143C|pea.l|-$2(a6)
001440|jsr|$2cd4.l
001446|lea.l|$c(a7), a7
00144A|movea.l|$4bcc.l, a0
001450|move.b|$16(a0), d0
001454|ext.w|d0
001456|andi.w|#$80, d0
00145A|beq.w|$1528
00145E|move.l|$4c0a.l, -(a7)
001464|jsr|$182e.l
00146A|addq.w|#$4, a7
00146C|bra.w|$1528
001470|tst.w|$8(a6)
001474|beq.b|$14ba
001476|move.l|$4bcc.l, -(a7)
00147C|jsr|$31f2.l
001482|addq.w|#$4, a7
001484|move.l|#$48cf, -(a7)
00148A|move.l|$4c0a.l, -(a7)
001490|jsr|$2b96.l
001496|addq.w|#$8, a7
001498|move.l|d0, $4bcc.l
00149E|bne.b|$14ba
0014A0|move.l|$4c0a.l, -(a7)
0014A6|move.l|#$4768, -(a7)
0014AC|moveq|#$1, d0
0014AE|move.w|d0, -(a7)
0014B0|jsr|$173e.l
0014B6|lea.l|$a(a7), a7
0014BA|move.l|$4bcc.l, -(a7)
0014C0|moveq|#$1, d0
0014C2|move.w|d0, -(a7)
0014C4|moveq|#$2, d0
0014C6|move.w|d0, -(a7)
0014C8|pea.l|-$2(a6)
0014CC|jsr|$2c18.l
0014D2|lea.l|$c(a7), a7
0014D6|movea.l|$4bcc.l, a0
0014DC|move.b|$16(a0), d0
0014E0|ext.w|d0
0014E2|andi.w|#$80, d0
0014E6|beq.b|$14f6
0014E8|move.l|$4c0a.l, -(a7)
0014EE|jsr|$182e.l
0014F4|addq.w|#$4, a7
0014F6|move.w|-$2(a6), -(a7)
0014FA|jsr|$36b8.l
001500|addq.w|#$2, a7
001502|move.w|d0, -$2(a6)
001506|cmpi.w|#$ff5d, -$2(a6)
00150C|beq.b|$1528
00150E|move.l|$4c0a.l, -(a7)
001514|move.l|#$48d3, -(a7)
00151A|moveq|#$1, d0
00151C|move.w|d0, -(a7)
00151E|jsr|$173e.l
001524|lea.l|$a(a7), a7
001528|unlk|a6
00152A|rts|
00152C|link.w|a6, #$fffe
001530|move.l|#$48e8, -(a7)
001536|tst.w|$4bfe.l
00153C|beq.b|$1546
00153E|move.l|#$48e6, -(a7)
001544|bra.b|$1548
001546|clr.l|-(a7)
001548|jsr|$25c4.l
00154E|addq.w|#$8, a7
001550|move.l|d0, $4c0e.l
001556|move.l|#$48ea, -(a7)
00155C|move.l|$4c0e.l, -(a7)
001562|jsr|$2b96.l
001568|addq.w|#$8, a7
00156A|move.l|d0, $4bd0.l
001570|bne.b|$158c
001572|move.l|$4c0e.l, -(a7)
001578|move.l|#$4778, -(a7)
00157E|moveq|#$1, d0
001580|move.w|d0, -(a7)
001582|jsr|$173e.l
001588|lea.l|$a(a7), a7
00158C|move.w|#$ff5d, -$2(a6)
001592|move.w|-$2(a6), -(a7)
001596|jsr|$36b8.l
00159C|addq.w|#$2, a7
00159E|move.w|d0, -$2(a6)
0015A2|move.l|$4bd0.l, -(a7)
0015A8|moveq|#$1, d0
0015AA|move.w|d0, -(a7)
0015AC|moveq|#$2, d0
0015AE|move.w|d0, -(a7)
0015B0|pea.l|-$2(a6)
0015B4|jsr|$2cd4.l
0015BA|lea.l|$c(a7), a7
0015BE|movea.l|$4bd0.l, a0
0015C4|move.b|$16(a0), d0
0015C8|ext.w|d0
0015CA|andi.w|#$80, d0
0015CE|beq.b|$15de
0015D0|move.l|$4c0e.l, -(a7)
0015D6|jsr|$182e.l
0015DC|addq.w|#$4, a7
0015DE|unlk|a6
0015E0|rts|
0015E2|link.w|a6, #$fffa
0015E6|movem.l|a5, (a7)
0015EA|move.l|$4bd0.l, -(a7)
0015F0|jsr|$31f2.l
0015F6|addq.w|#$4, a7
0015F8|clr.l|$4bd0.l
0015FE|move.l|$4bcc.l, -(a7)
001604|jsr|$31f2.l
00160A|addq.w|#$4, a7
00160C|move.l|#$48ed, -(a7)
001612|move.l|$4c0e.l, -(a7)
001618|jsr|$2b96.l
00161E|addq.w|#$8, a7
001620|movea.l|d0, a5
001622|move.l|a5, d0
001624|bne.b|$1640
001626|move.l|$4c0e.l, -(a7)
00162C|move.l|#$478a, -(a7)
001632|moveq|#$1, d0
001634|move.w|d0, -(a7)
001636|jsr|$173e.l
00163C|lea.l|$a(a7), a7
001640|move.l|#$48f0, -(a7)
001646|move.l|$4c0a.l, -(a7)
00164C|jsr|$2b96.l
001652|addq.w|#$8, a7
001654|move.l|d0, $4bcc.l
00165A|bne.b|$1676
00165C|move.l|$4c0a.l, -(a7)
001662|move.l|#$478a, -(a7)
001668|moveq|#$1, d0
00166A|move.w|d0, -(a7)
00166C|jsr|$173e.l
001672|lea.l|$a(a7), a7
001676|tst.w|$4c04.l
00167C|beq.b|$1692
00167E|move.l|$4c0a.l, -(a7)
001684|move.l|#$48f3, -(a7)
00168A|jsr|$2686.l
001690|addq.w|#$8, a7
001692|move.l|a5, -(a7)
001694|moveq|#$1, d0
001696|move.w|d0, -(a7)
001698|moveq|#$2, d0
00169A|move.w|d0, -(a7)
00169C|pea.l|-$2(a6)
0016A0|jsr|$2c18.l
0016A6|lea.l|$c(a7), a7
0016AA|cmpi.w|#$1, d0
0016AE|beq.b|$16be
0016B0|move.l|$4c0e.l, -(a7)
0016B6|jsr|$182e.l
0016BC|addq.w|#$4, a7
0016BE|move.l|$4bcc.l, -(a7)
0016C4|moveq|#$1, d0
0016C6|move.w|d0, -(a7)
0016C8|moveq|#$2, d0
0016CA|move.w|d0, -(a7)
0016CC|pea.l|-$2(a6)
0016D0|jsr|$2cd4.l
0016D6|lea.l|$c(a7), a7
0016DA|cmpi.w|#$1, d0
0016DE|beq.b|$16ee
0016E0|move.l|$4c0a.l, -(a7)
0016E6|jsr|$182e.l
0016EC|addq.w|#$4, a7
0016EE|tst.l|$4bd4.l
0016F4|beq.b|$16fc
0016F6|jsr|$1cc2.l
0016FC|move.l|$4c0e.l, -(a7)
001702|move.l|a5, -(a7)
001704|jsr|$1876.l
00170A|addq.w|#$8, a7
00170C|subq.l|#$2, d0
00170E|move.l|d0, -(a7)
001710|move.l|$4c0e.l, -(a7)
001716|move.l|a5, -(a7)
001718|move.l|$4c0a.l, -(a7)
00171E|move.l|$4bcc.l, -(a7)
001724|jsr|$10f2.l
00172A|lea.l|$14(a7), a7
00172E|move.l|a5, $4bd0.l
001734|movem.l|-$6(a6), a5
00173A|unlk|a6
00173C|rts|
00173E|link.w|a6, #$0
001742|pea.l|$a(a6)
001746|move.l|#$4903, -(a7)
00174C|move.l|#$4ae2, -(a7)
001752|jsr|$26a0.l
001758|lea.l|$c(a7), a7
00175C|move.l|#$4906, -(a7)
001762|move.l|#$4ae2, -(a7)
001768|jsr|$26a0.l
00176E|addq.w|#$8, a7
001770|tst.w|$8(a6)
001774|beq.b|$1782
001776|moveq|#$2, d0
001778|move.w|d0, -(a7)
00177A|jsr|$1804.l
001780|addq.w|#$2, a7
001782|moveq|#$1, d0
001784|move.w|d0, $47a8.l
00178A|unlk|a6
00178C|rts|
00178E|link.w|a6, #$fff8
001792|movem.l|d7/a5, (a7)
001796|movea.l|#$4bd8, a5
00179C|cmpa.l|#$4be6, a5
0017A2|bcc.b|$17be
0017A4|move.b|(a5)+, d0
0017A6|ext.w|d0
0017A8|move.w|d0, d7
0017AA|beq.b|$17be
0017AC|move.l|#$4ac8, -(a7)
0017B2|move.w|d7, -(a7)
0017B4|jsr|$2b40.l
0017BA|addq.w|#$6, a7
0017BC|bra.b|$179c
0017BE|move.l|#$4ac8, -(a7)
0017C4|moveq|#$3a, d0
0017C6|move.w|d0, -(a7)
0017C8|jsr|$2b40.l
0017CE|addq.w|#$6, a7
0017D0|tst.l|$8(a6)
0017D4|beq.b|$17e8
0017D6|move.l|$8(a6), -(a7)
0017DA|move.l|#$4909, -(a7)
0017E0|jsr|$2686.l
0017E6|addq.w|#$8, a7
0017E8|move.l|#$4ac8, -(a7)
0017EE|moveq|#$a, d0
0017F0|move.w|d0, -(a7)
0017F2|jsr|$2b40.l
0017F8|addq.w|#$6, a7
0017FA|movem.l|-$8(a6), d7/a5
001800|unlk|a6
001802|rts|
001804|link.w|a6, #$0
001808|tst.l|$4bd0.l
00180E|beq.b|$181e
001810|move.l|$4c0e.l, -(a7)
001816|jsr|$3c9c.l
00181C|addq.w|#$4, a7
00181E|move.w|$8(a6), -(a7)
001822|jsr|$35f4.l
001828|addq.w|#$2, a7
00182A|unlk|a6
00182C|rts|
00182E|link.w|a6, #$0
001832|move.l|$8(a6), -(a7)
001836|move.l|#$490e, -(a7)
00183C|moveq|#$1, d0
00183E|move.w|d0, -(a7)
001840|jsr|$173e.l
001846|lea.l|$a(a7), a7
00184A|unlk|a6
00184C|rts|
00184E|link.w|a6, #$0
001852|move.l|#$491c, -(a7)
001858|move.l|#$4ae2, -(a7)
00185E|jsr|$26a0.l
001864|addq.w|#$8, a7
001866|moveq|#$2, d0
001868|move.w|d0, -(a7)
00186A|jsr|$1804.l
001870|addq.w|#$2, a7
001872|unlk|a6
001874|rts|
001876|link.w|a6, #$ffde
00187A|movem.l|a5, (a7)
00187E|movea.l|$8(a6), a5
001882|pea.l|-$1e(a6)
001886|move.l|$c(a6), -(a7)
00188A|jsr|$3adc.l
001890|addq.w|#$8, a7
001892|tst.w|d0
001894|bge.b|$18ae
001896|move.l|$c(a6), -(a7)
00189A|move.l|#$47b0, -(a7)
0018A0|moveq|#$1, d0
0018A2|move.w|d0, -(a7)
0018A4|jsr|$173e.l
0018AA|lea.l|$a(a7), a7
0018AE|move.l|-$10(a6), d0
0018B2|movem.l|-$22(a6), a5
0018B8|unlk|a6
0018BA|rts|
0018BC|link.w|a6, #$0
0018C0|jsr|$11a0.l
0018C6|tst.w|d0
0018C8|beq.w|$1974
0018CC|move.l|#$479c, -(a7)
0018D2|jsr|$1300.l
0018D8|addq.w|#$4, a7
0018DA|tst.w|d0
0018DC|beq.b|$192e
0018DE|moveq|#$1, d0
0018E0|move.w|d0, -(a7)
0018E2|move.l|$4bf0.l, -(a7)
0018E8|move.l|$4bcc.l, -(a7)
0018EE|jsr|$2d6e.l
0018F4|lea.l|$a(a7), a7
0018F8|cmpi.l|#$9c6, $47ac.l
001902|bne.b|$1926
001904|jsr|$fc6.l
00190A|tst.w|d0
00190C|beq.b|$1926
00190E|tst.w|$4c04.l
001914|beq.b|$1974
001916|move.l|#$494b, -(a7)
00191C|jsr|$178e.l
001922|addq.w|#$4, a7
001924|bra.b|$1974
001926|addq.w|#$1, $4c00.l
00192C|bra.b|$1974
00192E|moveq|#$1, d0
001930|move.w|d0, -(a7)
001932|moveq|#$e4, d0
001934|move.l|d0, -(a7)
001936|move.l|$4bcc.l, -(a7)
00193C|jsr|$2d6e.l
001942|lea.l|$a(a7), a7
001946|tst.w|$4c00.l
00194C|beq.b|$1974
00194E|cmpi.l|#$9c6, $47ac.l
001958|bne.b|$1974
00195A|move.l|#$479c, -(a7)
001960|move.l|#$4bd8, -(a7)
001966|jsr|$25a2.l
00196C|addq.w|#$8, a7
00196E|jsr|$fc6.l
001974|tst.w|$4c00.l
00197A|beq.b|$19b2
00197C|move.l|#$4953, -(a7)
001982|move.l|#$479c, -(a7)
001988|jsr|$2b96.l
00198E|addq.w|#$8, a7
001990|move.l|d0, $4bd4.l
001996|bne.b|$19b2
001998|move.l|#$479c, -(a7)
00199E|move.l|#$4778, -(a7)
0019A4|moveq|#$1, d0
0019A6|move.w|d0, -(a7)
0019A8|jsr|$173e.l
0019AE|lea.l|$a(a7), a7
0019B2|unlk|a6
0019B4|rts|
0019B6|link.w|a6, #$0
0019BA|move.l|$4bd4.l, -(a7)
0019C0|moveq|#$1, d0
0019C2|move.w|d0, -(a7)
0019C4|moveq|#$10, d0
0019C6|move.w|d0, -(a7)
0019C8|move.l|#$4e42, -(a7)
0019CE|jsr|$2cd4.l
0019D4|lea.l|$c(a7), a7
0019D8|cmpi.w|#$1, d0
0019DC|bne.b|$1a02
0019DE|move.l|$4bd4.l, -(a7)
0019E4|moveq|#$1, d0
0019E6|move.w|d0, -(a7)
0019E8|moveq|#$4, d0
0019EA|move.w|d0, -(a7)
0019EC|move.l|#$4e68, -(a7)
0019F2|jsr|$2cd4.l
0019F8|lea.l|$c(a7), a7
0019FC|cmpi.w|#$1, d0
001A00|beq.b|$1a10
001A02|move.l|#$479c, -(a7)
001A08|jsr|$182e.l
001A0E|addq.w|#$4, a7
001A10|unlk|a6
001A12|rts|
001A14|link.w|a6, #$fff4
001A18|movem.l|d7/a5, (a7)
001A1C|movea.l|$8(a6), a5
001A20|move.w|$4e14.l, d0
001A26|andi.w|#$10, d0
001A2A|bne.b|$1a68
001A2C|move.l|a5, -(a7)
001A2E|moveq|#$1, d0
001A30|move.w|d0, -(a7)
001A32|moveq|#$14, d0
001A34|move.w|d0, -(a7)
001A36|move.l|#$4e42, -(a7)
001A3C|jsr|$2c18.l
001A42|lea.l|$c(a7), a7
001A46|move.w|d0, d7
001A48|move.l|$4e54.l, -$4(a6)
001A50|move.w|-$4(a6), -(a7)
001A54|jsr|$36b8.l
001A5A|addq.w|#$2, a7
001A5C|move.w|d0, -$4(a6)
001A60|clr.l|d0
001A62|move.w|-$4(a6), d0
001A66|bra.b|$1a92
001A68|move.l|a5, -(a7)
001A6A|moveq|#$1, d0
001A6C|move.w|d0, -(a7)
001A6E|moveq|#$16, d0
001A70|move.w|d0, -(a7)
001A72|move.l|#$4e42, -(a7)
001A78|jsr|$2c18.l
001A7E|lea.l|$c(a7), a7
001A82|move.w|d0, d7
001A84|move.l|$4e54.l, -(a7)
001A8A|jsr|$36aa.l
001A90|addq.w|#$4, a7
001A92|move.l|d0, $4e54.l
001A98|move.w|$4e52.l, -(a7)
001A9E|jsr|$36b8.l
001AA4|addq.w|#$2, a7
001AA6|move.w|d0, $4e52.l
001AAC|move.w|d7, d0
001AAE|movem.l|-$c(a6), d7/a5
001AB4|unlk|a6
001AB6|rts|
001AB8|link.w|a6, #$fff0
001ABC|movem.l|a3, (a7)
001AC0|move.l|$8(a6), -(a7)
001AC4|jsr|$2ddc.l
001ACA|addq.w|#$4, a7
001ACC|subi.l|#$1c, d0
001AD2|subq.l|#$2, d0
001AD4|move.l|d0, $4e68.l
001ADA|move.l|$4e68.l, -(a7)
001AE0|jsr|$36aa.l
001AE6|addq.w|#$4, a7
001AE8|move.l|d0, $4e68.l
001AEE|move.l|$c(a6), -(a7)
001AF2|jsr|$2ddc.l
001AF8|addq.w|#$4, a7
001AFA|move.l|d0, -$4(a6)
001AFE|clr.w|$4e12.l
001B04|move.l|$c(a6), -(a7)
001B08|moveq|#$1, d0
001B0A|move.w|d0, -(a7)
001B0C|moveq|#$30, d0
001B0E|move.w|d0, -(a7)
001B10|move.l|#$4e12, -(a7)
001B16|jsr|$2c18.l
001B1C|lea.l|$c(a7), a7
001B20|cmpi.w|#$1, d0
001B24|bne.w|$1ca4
001B28|move.w|$4e12.l, -(a7)
001B2E|jsr|$36b8.l
001B34|addq.w|#$2, a7
001B36|move.w|d0, $4e12.l
001B3C|cmpi.w|#$107, $4e12.l
001B44|bne.w|$1ca4
001B48|move.w|$4e14.l, -(a7)
001B4E|jsr|$36b8.l
001B54|addq.w|#$2, a7
001B56|move.w|d0, $4e14.l
001B5C|move.w|$4e14.l, d0
001B62|andi.w|#$10, d0
001B66|bne.b|$1b6c
001B68|moveq|#$2c, d0
001B6A|bra.b|$1b7a
001B6C|move.w|$4e18.l, -(a7)
001B72|jsr|$36b8.l
001B78|addq.w|#$2, a7
001B7A|move.w|d0, $4e18.l
001B80|move.w|$4e18.l, d0
001B86|subi.w|#$30, d0
001B8A|ext.l|d0
001B8C|move.l|d0, -$8(a6)
001B90|clr.w|-$a(a6)
001B94|cmpi.w|#$7, -$a(a6)
001B9A|bge.b|$1bf6
001B9C|cmpi.w|#$2, -$a(a6)
001BA2|beq.b|$1bac
001BA4|cmpi.w|#$5, -$a(a6)
001BAA|bne.b|$1bb2
001BAC|addq.w|#$1, -$a(a6)
001BB0|bra.b|$1b94
001BB2|move.w|-$a(a6), d0
001BB6|ext.l|d0
001BB8|lsl.l|#$2, d0
001BBA|movea.l|d0, a3
001BBC|adda.l|#$4e1a, a3
001BC2|move.w|-$a(a6), d0
001BC6|ext.l|d0
001BC8|lsl.l|#$2, d0
001BCA|movea.l|d0, a0
001BCC|adda.l|#$4e1a, a0
001BD2|move.l|(a0), -(a7)
001BD4|jsr|$36aa.l
001BDA|addq.w|#$4, a7
001BDC|move.l|d0, (a3)
001BDE|move.w|-$a(a6), d0
001BE2|ext.l|d0
001BE4|lsl.l|#$2, d0
001BE6|movea.l|d0, a0
001BE8|adda.l|#$4e1a, a0
001BEE|move.l|(a0), d0
001BF0|add.l|d0, -$8(a6)
001BF4|bra.b|$1bac
001BF6|moveq|#$1, d0
001BF8|move.w|d0, -(a7)
001BFA|move.l|-$8(a6), -(a7)
001BFE|move.l|$c(a6), -(a7)
001C02|jsr|$2d6e.l
001C08|lea.l|$a(a7), a7
001C0C|move.l|$4e36.l, -(a7)
001C12|jsr|$36aa.l
001C18|addq.w|#$4, a7
001C1A|move.l|d0, $4e36.l
001C20|move.w|$4e14.l, d0
001C26|andi.w|#$10, d0
001C2A|bne.b|$1c30
001C2C|moveq|#$14, d0
001C2E|bra.b|$1c32
001C30|moveq|#$16, d0
001C32|move.l|d0, -(a7)
001C34|move.l|$4e36.l, -(a7)
001C3A|jsr|$4014.l
001C40|addq.w|#$8, a7
001C42|move.w|d0, -$c(a6)
001C46|move.w|-$c(a6), d0
001C4A|subq.w|#$1, -$c(a6)
001C4E|tst.w|d0
001C50|beq.b|$1ca4
001C52|move.l|$c(a6), -(a7)
001C56|jsr|$1a14.l
001C5C|addq.w|#$4, a7
001C5E|tst.w|d0
001C60|bne.b|$1c80
001C62|move.l|#$4bd8, -(a7)
001C68|moveq|#$e, d0
001C6A|move.w|d0, -(a7)
001C6C|move.l|#$4956, -(a7)
001C72|moveq|#$1, d0
001C74|move.w|d0, -(a7)
001C76|jsr|$173e.l
001C7C|lea.l|$c(a7), a7
001C80|move.w|$4e52.l, d0
001C86|andi.w|#$10, d0
001C8A|beq.b|$1c46
001C8C|move.w|$4e52.l, d0
001C92|andi.w|#$f, d0
001C96|cmpi.w|#$a, d0
001C9A|beq.b|$1c46
001C9C|jsr|$19b6.l
001CA2|bra.b|$1c46
001CA4|clr.w|-(a7)
001CA6|move.l|-$4(a6), -(a7)
001CAA|move.l|$c(a6), -(a7)
001CAE|jsr|$2d6e.l
001CB4|lea.l|$a(a7), a7
001CB8|movem.l|-$10(a6), a3
001CBE|unlk|a6
001CC0|rts|
001CC2|link.w|a6, #$fffc
001CC6|movem.l|a5, (a7)
001CCA|move.l|$4bd4.l, -(a7)
001CD0|jsr|$31f2.l
001CD6|addq.w|#$4, a7
001CD8|clr.l|$4bd4.l
001CDE|move.l|#$496c, -(a7)
001CE4|move.l|#$479c, -(a7)
001CEA|jsr|$2b96.l
001CF0|addq.w|#$8, a7
001CF2|movea.l|d0, a5
001CF4|move.l|a5, d0
001CF6|bne.b|$1d12
001CF8|move.l|#$479c, -(a7)
001CFE|move.l|#$478a, -(a7)
001D04|moveq|#$1, d0
001D06|move.w|d0, -(a7)
001D08|jsr|$173e.l
001D0E|lea.l|$a(a7), a7
001D12|move.l|a5, -(a7)
001D14|move.l|#$479c, -(a7)
001D1A|jsr|$efc.l
001D20|addq.w|#$8, a7
001D22|move.l|#$4be6, -(a7)
001D28|jsr|$3c76.l
001D2E|addq.w|#$4, a7
001D30|addi.l|#$1e, $4be6.l
001D3A|move.l|$4bcc.l, $4bd0.l
001D44|jsr|$1256.l
001D4A|clr.l|$4bd0.l
001D50|move.l|#$479c, -(a7)
001D56|move.l|a5, -(a7)
001D58|jsr|$1876.l
001D5E|addq.w|#$8, a7
001D60|move.l|d0, -(a7)
001D62|move.l|#$479c, -(a7)
001D68|move.l|a5, -(a7)
001D6A|move.l|$4c0a.l, -(a7)
001D70|move.l|$4bcc.l, -(a7)
001D76|jsr|$10f2.l
001D7C|lea.l|$14(a7), a7
001D80|move.l|a5, -(a7)
001D82|jsr|$31f2.l
001D88|addq.w|#$4, a7
001D8A|move.l|#$479c, -(a7)
001D90|jsr|$3c9c.l
001D96|addq.w|#$4, a7
001D98|movem.l|-$4(a6), a5
001D9E|unlk|a6
001DA0|rts|
001DA2|link.w|a6, #$fff8
001DA6|movem.l|a4-a5, (a7)
001DAA|move.w|$4a3c.l, d0
001DB0|addq.w|#$1, $4a3c.l
001DB6|tst.w|d0
001DB8|bgt.w|$1e72
001DBC|move.l|#$4a3e, -(a7)
001DC2|jsr|$251e.l
001DC8|addq.w|#$4, a7
001DCA|movea.l|d0, a5
001DCC|move.l|a5, d0
001DCE|beq.w|$1e72
001DD2|clr.l|$4970.l
001DD8|movea.l|#$4974, a4
001DDE|tst.b|(a5)
001DE0|beq.b|$1df4
001DE2|cmpi.b|#$3a, (a5)
001DE6|beq.b|$1df4
001DE8|cmpa.l|#$4993, a4
001DEE|bcc.b|$1df4
001DF0|move.b|(a5)+, (a4)+
001DF2|bra.b|$1dde
001DF4|clr.b|(a4)+
001DF6|tst.b|(a5)
001DF8|beq.b|$1e00
001DFA|cmpi.b|#$3a, (a5)+
001DFE|bne.b|$1df6
001E00|moveq|#$3c, d0
001E02|move.l|d0, -(a7)
001E04|move.l|a5, -(a7)
001E06|jsr|$4174.l
001E0C|addq.w|#$4, a7
001E0E|ext.l|d0
001E10|move.l|d0, -(a7)
001E12|jsr|$405a.l
001E18|addq.w|#$8, a7
001E1A|move.l|d0, $4970.l
001E20|tst.b|(a5)
001E22|beq.b|$1e2a
001E24|cmpi.b|#$3a, (a5)+
001E28|bne.b|$1e20
001E2A|movea.l|#$4994, a4
001E30|tst.b|(a5)
001E32|beq.b|$1e46
001E34|cmpi.b|#$3a, (a5)
001E38|beq.b|$1e46
001E3A|cmpa.l|#$49b3, a4
001E40|bcc.b|$1e46
001E42|move.b|(a5)+, (a4)+
001E44|bra.b|$1e30
001E46|clr.b|(a4)+
001E48|tst.b|(a5)
001E4A|beq.b|$1e52
001E4C|cmpi.b|#$3a, (a5)+
001E50|bne.b|$1e48
001E52|tst.b|$4994.l
001E58|beq.b|$1e72
001E5A|move.l|#$49b4, -(a7)
001E60|jsr|$1e7c.l
001E66|addq.w|#$4, a7
001E68|move.l|a5, -(a7)
001E6A|jsr|$1e7c.l
001E70|addq.w|#$4, a7
001E72|movem.l|-$8(a6), a4-a5
001E78|unlk|a6
001E7A|rts|
001E7C|link.w|a6, #$fffc
001E80|movem.l|a5, (a7)
001E84|movea.l|$8(a6), a5
001E88|tst.b|(a5)
001E8A|beq.b|$1ede
001E8C|move.l|a5, -(a7)
001E8E|jsr|$4174.l
001E94|addq.w|#$4, a7
001E96|move.b|d0, $49d0.l
001E9C|tst.b|(a5)
001E9E|beq.b|$1ea6
001EA0|cmpi.b|#$2e, (a5)+
001EA4|bne.b|$1e9c
001EA6|move.l|a5, -(a7)
001EA8|jsr|$4174.l
001EAE|addq.w|#$4, a7
001EB0|subq.w|#$1, d0
001EB2|move.b|d0, $49cf.l
001EB8|tst.b|(a5)
001EBA|beq.b|$1ec2
001EBC|cmpi.b|#$2e, (a5)+
001EC0|bne.b|$1eb8
001EC2|move.l|a5, -(a7)
001EC4|jsr|$4174.l
001ECA|addq.w|#$4, a7
001ECC|subq.w|#$1, d0
001ECE|move.b|d0, $49ce.l
001ED4|tst.b|(a5)
001ED6|beq.b|$1ede
001ED8|cmpi.b|#$3a, (a5)+
001EDC|bne.b|$1ed4
001EDE|tst.b|(a5)
001EE0|beq.b|$1f34
001EE2|move.l|a5, -(a7)
001EE4|jsr|$4174.l
001EEA|addq.w|#$4, a7
001EEC|move.b|d0, $49d4.l
001EF2|tst.b|(a5)
001EF4|beq.b|$1efc
001EF6|cmpi.b|#$2e, (a5)+
001EFA|bne.b|$1ef2
001EFC|move.l|a5, -(a7)
001EFE|jsr|$4174.l
001F04|addq.w|#$4, a7
001F06|subq.w|#$1, d0
001F08|move.b|d0, $49d3.l
001F0E|tst.b|(a5)
001F10|beq.b|$1f18
001F12|cmpi.b|#$2e, (a5)+
001F16|bne.b|$1f0e
001F18|move.l|a5, -(a7)
001F1A|jsr|$4174.l
001F20|addq.w|#$4, a7
001F22|subq.w|#$1, d0
001F24|move.b|d0, $49d2.l
001F2A|tst.b|(a5)
001F2C|beq.b|$1f34
001F2E|cmpi.b|#$3a, (a5)+
001F32|bne.b|$1f2a
001F34|tst.b|(a5)
001F36|beq.b|$1f52
001F38|move.l|a5, -(a7)
001F3A|jsr|$4174.l
001F40|addq.w|#$4, a7
001F42|move.b|d0, $49d6.l
001F48|tst.b|(a5)
001F4A|beq.b|$1f52
001F4C|cmpi.b|#$3a, (a5)+
001F50|bne.b|$1f48
001F52|tst.b|(a5)
001F54|beq.b|$1f6a
001F56|move.l|a5, -(a7)
001F58|jsr|$4174.l
001F5E|addq.w|#$4, a7
001F60|muls.w|#$3c, d0
001F64|move.w|d0, $4a3a.l
001F6A|movem.l|-$4(a6), a5
001F70|unlk|a6
001F72|rts|
001F74|link.w|a6, #$0
001F78|move.l|$8(a6), -(a7)
001F7C|jsr|$1f92.l
001F82|addq.w|#$4, a7
001F84|move.l|d0, -(a7)
001F86|jsr|$2004.l
001F8C|addq.w|#$4, a7
001F8E|unlk|a6
001F90|rts|
001F92|link.w|a6, #$fffc
001F96|jsr|$1da2.l
001F9C|movea.l|$8(a6), a0
001FA0|move.l|(a0), d0
001FA2|sub.l|$4970.l, d0
001FA8|move.l|d0, -$4(a6)
001FAC|pea.l|-$4(a6)
001FB0|jsr|$21d2.l
001FB6|addq.w|#$4, a7
001FB8|jsr|$23d6.l
001FBE|tst.w|d0
001FC0|beq.b|$1ff4
001FC2|move.w|$4a3a.l, d1
001FC8|ext.l|d1
001FCA|movea.l|$8(a6), a0
001FCE|move.l|(a0), d0
001FD0|sub.l|$4970.l, d0
001FD6|add.l|d1, d0
001FD8|move.l|d0, -$4(a6)
001FDC|pea.l|-$4(a6)
001FE0|jsr|$21d2.l
001FE6|addq.w|#$4, a7
001FE8|move.w|$4a3a.l, $4e7c.l
001FF2|bra.b|$1ffa
001FF4|clr.w|$4e7c.l
001FFA|move.l|#$4e6c, d0
002000|unlk|a6
002002|rts|
002004|link.w|a6, #$fff4
002008|movem.l|d7/a4-a5, (a7)
00200C|movea.l|#$49d8, a5
002012|movea.l|$8(a6), a0
002016|move.w|$c(a0), d0
00201A|move.w|d0, d7
00201C|cmpi.w|#$7, d0
002020|bcs.b|$2024
002022|clr.w|d7
002024|move.w|d7, d0
002026|mulu.w|#$3, d0
00202A|swap|d0
00202C|clr.w|d0
00202E|swap|d0
002030|addi.l|#$49f2, d0
002036|movea.l|d0, a4
002038|move.b|(a4)+, (a5)+
00203A|move.b|(a4)+, (a5)+
00203C|move.b|(a4)+, (a5)+
00203E|moveq|#$20, d0
002040|move.b|d0, (a5)+
002042|movea.l|$8(a6), a0
002046|move.w|$8(a0), d0
00204A|move.w|d0, d7
00204C|cmpi.w|#$c, d0
002050|bcs.b|$2054
002052|clr.w|d7
002054|move.w|d7, d0
002056|mulu.w|#$3, d0
00205A|swap|d0
00205C|clr.w|d0
00205E|swap|d0
002060|addi.l|#$4a08, d0
002066|movea.l|d0, a4
002068|move.b|(a4)+, (a5)+
00206A|move.b|(a4)+, (a5)+
00206C|move.b|(a4)+, (a5)+
00206E|moveq|#$20, d0
002070|move.b|d0, (a5)+
002072|movea.l|$8(a6), a0
002076|move.w|$6(a0), d0
00207A|move.w|d0, d7
00207C|cmpi.w|#$a, d0
002080|bcs.b|$2094
002082|move.w|d7, d0
002084|andi.l|#$ffff, d0
00208A|divu.w|#$a, d0
00208E|addi.w|#$30, d0
002092|bra.b|$2096
002094|moveq|#$20, d0
002096|move.b|d0, (a5)+
002098|move.w|d7, d0
00209A|andi.l|#$ffff, d0
0020A0|divu.w|#$a, d0
0020A4|swap|d0
0020A6|addi.w|#$30, d0
0020AA|move.b|d0, (a5)+
0020AC|moveq|#$20, d0
0020AE|move.b|d0, (a5)+
0020B0|movea.l|$8(a6), a0
0020B4|move.w|$4(a0), d0
0020B8|move.w|d0, d7
0020BA|andi.l|#$ffff, d0
0020C0|divu.w|#$a, d0
0020C4|addi.w|#$30, d0
0020C8|move.b|d0, (a5)+
0020CA|move.w|d7, d0
0020CC|andi.l|#$ffff, d0
0020D2|divu.w|#$a, d0
0020D6|swap|d0
0020D8|addi.w|#$30, d0
0020DC|move.b|d0, (a5)+
0020DE|moveq|#$3a, d0
0020E0|move.b|d0, (a5)+
0020E2|movea.l|$8(a6), a0
0020E6|move.w|$2(a0), d0
0020EA|move.w|d0, d7
0020EC|andi.l|#$ffff, d0
0020F2|divu.w|#$a, d0
0020F6|addi.w|#$30, d0
0020FA|move.b|d0, (a5)+
0020FC|move.w|d7, d0
0020FE|andi.l|#$ffff, d0
002104|divu.w|#$a, d0
002108|swap|d0
00210A|addi.w|#$30, d0
00210E|move.b|d0, (a5)+
002110|moveq|#$3a, d0
002112|move.b|d0, (a5)+
002114|movea.l|$8(a6), a0
002118|move.w|(a0), d0
00211A|move.w|d0, d7
00211C|andi.l|#$ffff, d0
002122|divu.w|#$a, d0
002126|addi.w|#$30, d0
00212A|move.b|d0, (a5)+
00212C|move.w|d7, d0
00212E|andi.l|#$ffff, d0
002134|divu.w|#$a, d0
002138|swap|d0
00213A|addi.w|#$30, d0
00213E|move.b|d0, (a5)+
002140|moveq|#$20, d0
002142|move.b|d0, (a5)+
002144|movea.l|$8(a6), a0
002148|move.w|$a(a0), d0
00214C|addi.w|#$76c, d0
002150|move.w|d0, d7
002152|move.w|d7, d0
002154|andi.l|#$ffff, d0
00215A|divu.w|#$3e8, d0
00215E|addi.w|#$30, d0
002162|move.b|d0, (a5)+
002164|move.w|d7, d0
002166|andi.l|#$ffff, d0
00216C|divu.w|#$3e8, d0
002170|swap|d0
002172|move.w|d0, d7
002174|move.w|d7, d0
002176|andi.l|#$ffff, d0
00217C|divu.w|#$64, d0
002180|addi.w|#$30, d0
002184|move.b|d0, (a5)+
002186|move.w|d7, d0
002188|andi.l|#$ffff, d0
00218E|divu.w|#$64, d0
002192|swap|d0
002194|move.w|d0, d7
002196|move.w|d7, d0
002198|andi.l|#$ffff, d0
00219E|divu.w|#$a, d0
0021A2|addi.w|#$30, d0
0021A6|move.b|d0, (a5)+
0021A8|move.w|d7, d0
0021AA|andi.l|#$ffff, d0
0021B0|divu.w|#$a, d0
0021B4|swap|d0
0021B6|addi.w|#$30, d0
0021BA|move.b|d0, (a5)+
0021BC|moveq|#$a, d0
0021BE|move.b|d0, (a5)+
0021C0|clr.b|(a5)+
0021C2|move.l|#$49d8, d0
0021C8|movem.l|-$c(a6), d7/a4-a5
0021CE|unlk|a6
0021D0|rts|
0021D2|link.w|a6, #$ffec
0021D6|movem.l|a5, (a7)
0021DA|movea.l|$8(a6), a0
0021DE|move.l|(a0), d0
0021E0|move.l|d0, -$4(a6)
0021E4|bge.b|$21ea
0021E6|clr.l|-$4(a6)
0021EA|move.l|#$15180, -(a7)
0021F0|move.l|-$4(a6), -(a7)
0021F4|jsr|$4014.l
0021FA|addq.w|#$8, a7
0021FC|move.w|d0, -$6(a6)
002200|move.l|#$15180, -(a7)
002206|move.l|-$4(a6), -(a7)
00220A|jsr|$408e.l
002210|addq.w|#$8, a7
002212|move.l|d0, -$a(a6)
002216|move.l|#$e10, -(a7)
00221C|move.l|-$a(a6), -(a7)
002220|jsr|$4014.l
002226|addq.w|#$8, a7
002228|move.w|d0, $4e70.l
00222E|move.l|#$e10, -(a7)
002234|move.l|-$a(a6), -(a7)
002238|jsr|$408e.l
00223E|addq.w|#$8, a7
002240|move.l|d0, -$a(a6)
002244|moveq|#$3c, d0
002246|move.l|d0, -(a7)
002248|move.l|-$a(a6), -(a7)
00224C|jsr|$4014.l
002252|addq.w|#$8, a7
002254|move.w|d0, $4e6e.l
00225A|moveq|#$3c, d0
00225C|move.l|d0, -(a7)
00225E|move.l|-$a(a6), -(a7)
002262|jsr|$408e.l
002268|addq.w|#$8, a7
00226A|move.w|d0, $4e6c.l
002270|move.w|-$6(a6), d0
002274|addq.w|#$4, d0
002276|andi.l|#$ffff, d0
00227C|divu.w|#$7, d0
002280|swap|d0
002282|move.w|d0, -$10(a6)
002286|move.w|#$7b2, -$c(a6)
00228C|move.w|-$c(a6), -(a7)
002290|jsr|$234c.l
002296|addq.w|#$2, a7
002298|tst.w|d0
00229A|beq.b|$22a2
00229C|move.w|#$16e, d0
0022A0|bra.b|$22a6
0022A2|move.w|#$16d, d0
0022A6|move.w|d0, -$e(a6)
0022AA|move.w|-$6(a6), d0
0022AE|cmp.w|-$e(a6), d0
0022B2|bcs.b|$22c2
0022B4|addq.w|#$1, -$c(a6)
0022B8|move.w|-$e(a6), d0
0022BC|sub.w|d0, -$6(a6)
0022C0|bra.b|$228c
0022C2|move.w|-$c(a6), d0
0022C6|subi.w|#$76c, d0
0022CA|move.w|d0, $4e76.l
0022D0|move.w|-$6(a6), $4e7a.l
0022D8|move.w|-$10(a6), $4e78.l
0022E0|move.w|-$c(a6), -(a7)
0022E4|jsr|$234c.l
0022EA|addq.w|#$2, a7
0022EC|tst.w|d0
0022EE|beq.b|$22f4
0022F0|moveq|#$1d, d0
0022F2|bra.b|$22f6
0022F4|moveq|#$1c, d0
0022F6|move.b|d0, $4a2f.l
0022FC|movea.l|#$4a2e, a5
002302|cmpa.l|#$4a3a, a5
002308|bcc.b|$2322
00230A|move.b|(a5), d1
00230C|ext.w|d1
00230E|move.w|-$6(a6), d0
002312|cmp.w|d1, d0
002314|bcs.b|$2322
002316|move.b|(a5), d0
002318|ext.w|d0
00231A|sub.w|d0, -$6(a6)
00231E|addq.l|#$1, a5
002320|bra.b|$2302
002322|move.l|a5, d0
002324|subi.l|#$4a2e, d0
00232A|move.w|d0, $4e74.l
002330|move.w|-$6(a6), d0
002334|addq.w|#$1, d0
002336|move.w|d0, $4e72.l
00233C|move.l|#$4e6c, d0
002342|movem.l|-$14(a6), a5
002348|unlk|a6
00234A|rts|
00234C|link.w|a6, #$fffc
002350|movem.l|d7, (a7)
002354|move.w|$8(a6), d7
002358|move.w|d7, d0
00235A|ext.l|d0
00235C|divs.w|#$fa0, d0
002360|swap|d0
002362|tst.w|d0
002364|beq.b|$2394
002366|move.w|d7, d0
002368|ext.l|d0
00236A|divs.w|#$190, d0
00236E|swap|d0
002370|tst.w|d0
002372|beq.b|$2390
002374|move.w|d7, d0
002376|ext.l|d0
002378|divs.w|#$64, d0
00237C|swap|d0
00237E|tst.w|d0
002380|beq.b|$2394
002382|move.w|d7, d0
002384|ext.l|d0
002386|divs.w|#$4, d0
00238A|swap|d0
00238C|tst.w|d0
00238E|bne.b|$2394
002390|moveq|#$1, d0
002392|bra.b|$2396
002394|clr.w|d0
002396|movem.l|-$4(a6), d7
00239C|unlk|a6
00239E|rts|
0023A0|link.w|a6, #$0
0023A4|cmpi.w|#$1, $8(a6)
0023AA|bne.b|$23c4
0023AC|move.w|$a(a6), -(a7)
0023B0|jsr|$234c.l
0023B6|addq.w|#$2, a7
0023B8|tst.w|d0
0023BA|beq.b|$23c0
0023BC|moveq|#$1d, d0
0023BE|bra.b|$23d2
0023C0|moveq|#$1c, d0
0023C2|bra.b|$23d2
0023C4|movea.w|$8(a6), a0
0023C8|adda.l|#$4a2e, a0
0023CE|move.b|(a0), d0
0023D0|ext.w|d0
0023D2|unlk|a6
0023D4|rts|
0023D6|link.w|a6, #$fffc
0023DA|movem.l|d7, (a7)
0023DE|tst.b|$4994.l
0023E4|beq.w|$249e
0023E8|move.b|$49ce.l, d1
0023EE|ext.w|d1
0023F0|move.w|$4e74.l, d0
0023F6|cmp.w|d1, d0
0023F8|blt.w|$249e
0023FC|move.b|$49ce.l, d1
002402|ext.w|d1
002404|move.w|$4e74.l, d0
00240A|cmp.w|d1, d0
00240C|bne.b|$2446
00240E|move.l|#$49ce, -(a7)
002414|jsr|$24aa.l
00241A|addq.w|#$4, a7
00241C|move.w|d0, d7
00241E|cmp.w|$4e72.l, d7
002424|beq.b|$2432
002426|cmp.w|$4e72.l, d7
00242C|bge.b|$249e
00242E|moveq|#$1, d0
002430|bra.b|$24a0
002432|move.b|$49d6.l, d1
002438|ext.w|d1
00243A|move.w|$4e70.l, d0
002440|cmp.w|d1, d0
002442|blt.b|$249e
002444|bra.b|$242e
002446|move.b|$49d2.l, d1
00244C|ext.w|d1
00244E|move.w|$4e74.l, d0
002454|cmp.w|d1, d0
002456|blt.b|$242e
002458|move.b|$49d2.l, d1
00245E|ext.w|d1
002460|move.w|$4e74.l, d0
002466|cmp.w|d1, d0
002468|bne.b|$249e
00246A|move.l|#$49d2, -(a7)
002470|jsr|$24aa.l
002476|addq.w|#$4, a7
002478|move.w|d0, d7
00247A|cmp.w|$4e72.l, d7
002480|beq.b|$248c
002482|cmp.w|$4e72.l, d7
002488|ble.b|$249e
00248A|bra.b|$242e
00248C|move.b|$49d6.l, d0
002492|ext.w|d0
002494|subq.w|#$1, d0
002496|cmp.w|$4e70.l, d0
00249C|bgt.b|$242e
00249E|clr.w|d0
0024A0|movem.l|-$4(a6), d7
0024A6|unlk|a6
0024A8|rts|
0024AA|link.w|a6, #$fff4
0024AE|movem.l|d6-d7/a5, (a7)
0024B2|movea.l|$8(a6), a5
0024B6|move.b|$2(a5), d0
0024BA|ext.w|d0
0024BC|move.w|d0, d6
0024BE|bne.b|$24c8
0024C0|move.b|$1(a5), d0
0024C4|ext.w|d0
0024C6|bra.b|$2514
0024C8|move.b|$1(a5), d1
0024CC|ext.w|d1
0024CE|move.w|$4e72.l, d0
0024D4|sub.w|$4e78.l, d0
0024DA|add.w|d1, d0
0024DC|move.w|d0, d7
0024DE|tst.w|d6
0024E0|ble.b|$24f2
0024E2|tst.w|d7
0024E4|ble.b|$24ea
0024E6|subq.w|#$7, d7
0024E8|bra.b|$24e2
0024EA|addq.w|#$7, d7
0024EC|subq.w|#$1, d6
0024EE|bgt.b|$24ea
0024F0|bra.b|$2512
0024F2|movea.w|$4e74.l, a0
0024F8|adda.l|#$4a2e, a0
0024FE|move.b|(a0), d1
002500|ext.w|d1
002502|move.w|d7, d0
002504|cmp.w|d1, d0
002506|bge.b|$250c
002508|addq.w|#$7, d7
00250A|bra.b|$24f2
00250C|subq.w|#$7, d7
00250E|addq.w|#$1, d6
002510|blt.b|$250c
002512|move.w|d7, d0
002514|movem.l|-$c(a6), d6-d7/a5
00251A|unlk|a6
00251C|rts|
00251E|link.w|a6, #$fff4
002522|movem.l|a3-a5, (a7)
002526|movea.l|$4720.l, a3
00252C|move.l|a3, d0
00252E|beq.b|$255e
002530|movea.l|(a3)+, a5
002532|move.l|a5, d0
002534|beq.b|$255e
002536|movea.l|$8(a6), a4
00253A|move.b|(a5)+, d1
00253C|ext.w|d1
00253E|move.b|(a4), d0
002540|ext.w|d0
002542|cmp.w|d1, d0
002544|bne.b|$254e
002546|tst.b|(a4)
002548|beq.b|$254e
00254A|addq.l|#$1, a4
00254C|bra.b|$253a
00254E|tst.b|(a4)
002550|bne.b|$2530
002552|cmpi.b|#$3d, -$1(a5)
002558|bne.b|$2530
00255A|move.l|a5, d0
00255C|bra.b|$2560
00255E|clr.l|d0
002560|movem.l|-$c(a6), a3-a5
002566|unlk|a6
002568|rts|
00256A|link.w|a6, #$fff8
00256E|movem.l|a4-a5, (a7)
002572|movea.l|$8(a6), a5
002576|movea.l|$c(a6), a4
00257A|clr.w|d1
00257C|move.b|(a4)+, d1
00257E|clr.w|d0
002580|move.b|(a5), d0
002582|cmp.w|d1, d0
002584|bne.b|$258e
002586|tst.b|(a5)+
002588|bne.b|$257a
00258A|clr.w|d0
00258C|bra.b|$2598
00258E|clr.w|d1
002590|move.b|-(a4), d1
002592|clr.w|d0
002594|move.b|(a5), d0
002596|sub.w|d1, d0
002598|movem.l|-$8(a6), a4-a5
00259E|unlk|a6
0025A0|rts|
0025A2|link.w|a6, #$fff8
0025A6|movem.l|a4-a5, (a7)
0025AA|movea.l|$c(a6), a5
0025AE|movea.l|$8(a6), a4
0025B2|move.b|(a5)+, (a4)+
0025B4|bne.b|$25b2
0025B6|move.l|$8(a6), d0
0025BA|movem.l|-$8(a6), a4-a5
0025C0|unlk|a6
0025C2|rts|
0025C4|link.w|a6, #$fff8
0025C8|movem.l|a4-a5, (a7)
0025CC|moveq|#$40, d0
0025CE|move.w|d0, -(a7)
0025D0|jsr|$4388.l
0025D6|addq.w|#$2, a7
0025D8|movea.l|d0, a4
0025DA|move.l|a4, d0
0025DC|beq.w|$267a
0025E0|tst.l|$8(a6)
0025E4|bne.b|$2602
0025E6|move.l|#$4a48, -(a7)
0025EC|jsr|$251e.l
0025F2|addq.w|#$4, a7
0025F4|move.l|d0, $8(a6)
0025F8|bne.b|$2602
0025FA|move.l|#$4a4f, $8(a6)
002602|tst.l|$c(a6)
002606|bne.b|$2610
002608|move.l|#$4a54, $c(a6)
002610|movea.l|a4, a5
002612|move.l|$8(a6), -(a7)
002616|move.l|a5, -(a7)
002618|jsr|$25a2.l
00261E|addq.w|#$8, a7
002620|tst.b|(a5)
002622|beq.b|$2628
002624|addq.l|#$1, a5
002626|bra.b|$2620
002628|cmpa.l|a4, a5
00262A|bls.b|$2638
00262C|cmpi.b|#$5c, -$1(a5)
002632|beq.b|$2638
002634|moveq|#$5c, d0
002636|move.b|d0, (a5)+
002638|move.l|$c(a6), -(a7)
00263C|move.l|a5, -(a7)
00263E|jsr|$25a2.l
002644|addq.w|#$8, a7
002646|tst.b|(a5)
002648|beq.b|$264e
00264A|addq.l|#$1, a5
00264C|bra.b|$2646
00264E|move.l|#$4a56, -(a7)
002654|move.l|a5, -(a7)
002656|jsr|$25a2.l
00265C|addq.w|#$8, a7
00265E|move.l|a4, -(a7)
002660|jsr|$4406.l
002666|addq.w|#$4, a7
002668|clr.w|-(a7)
00266A|move.l|a4, -(a7)
00266C|jsr|$3662.l
002672|addq.w|#$6, a7
002674|cmpi.w|#$ffff, d0
002678|bne.b|$2610
00267A|move.l|a4, d0
00267C|movem.l|-$8(a6), a4-a5
002682|unlk|a6
002684|rts|
002686|link.w|a6, #$0
00268A|pea.l|$8(a6)
00268E|move.l|#$4ac8, -(a7)
002694|jsr|$26f4.l
00269A|addq.w|#$8, a7
00269C|unlk|a6
00269E|rts|
0026A0|link.w|a6, #$0
0026A4|pea.l|$c(a6)
0026A8|move.l|$8(a6), -(a7)
0026AC|jsr|$26f4.l
0026B2|addq.w|#$8, a7
0026B4|unlk|a6
0026B6|rts|
0026B8|link.w|a6, #$ffe6
0026BC|pea.l|-$1a(a6)
0026C0|move.w|#$8000, -(a7)
0026C4|move.l|$8(a6), -(a7)
0026C8|jsr|$2fca.l
0026CE|lea.l|$a(a7), a7
0026D2|pea.l|$c(a6)
0026D6|pea.l|-$1a(a6)
0026DA|jsr|$26f4.l
0026E0|addq.w|#$8, a7
0026E2|pea.l|-$1a(a6)
0026E6|clr.w|-(a7)
0026E8|jsr|$2b40.l
0026EE|addq.w|#$6, a7
0026F0|unlk|a6
0026F2|rts|
0026F4|link.w|a6, #$ff96
0026F8|movem.l|d7/a4-a5, (a7)
0026FC|move.l|$c(a6), -$4(a6)
002702|movea.l|-$4(a6), a0
002706|move.l|(a0), d0
002708|movea.l|d0, a4
00270A|addq.l|#$4, -$4(a6)
00270E|move.b|(a4)+, d0
002710|ext.w|d0
002712|move.w|d0, d7
002714|cmpi.w|#$25, d0
002718|beq.b|$2730
00271A|tst.w|d7
00271C|beq.w|$2a56
002720|move.l|$8(a6), -(a7)
002724|move.w|d7, -(a7)
002726|jsr|$2b40.l
00272C|addq.w|#$6, a7
00272E|bra.b|$270e
002730|moveq|#$20, d0
002732|move.w|d0, -$10(a6)
002736|moveq|#$ff, d0
002738|move.w|d0, -$14(a6)
00273C|moveq|#$ff, d0
00273E|move.w|d0, -$12(a6)
002742|move.b|(a4)+, d0
002744|ext.w|d0
002746|move.w|d0, d7
002748|cmpi.w|#$2d, d7
00274C|bne.b|$275c
00274E|moveq|#$1, d0
002750|move.w|d0, -$e(a6)
002754|move.b|(a4)+, d0
002756|ext.w|d0
002758|move.w|d0, d7
00275A|bra.b|$2760
00275C|clr.w|-$e(a6)
002760|cmpi.w|#$30, d7
002764|bne.b|$2772
002766|moveq|#$30, d0
002768|move.w|d0, -$10(a6)
00276C|move.b|(a4)+, d0
00276E|ext.w|d0
002770|move.w|d0, d7
002772|cmpi.w|#$2a, d7
002776|bne.b|$27a0
002778|movea.l|-$4(a6), a0
00277C|addq.l|#$2, -$4(a6)
002780|move.w|(a0), d0
002782|move.w|d0, -$14(a6)
002786|bge.b|$2798
002788|moveq|#$1, d0
00278A|move.w|d0, -$e(a6)
00278E|move.w|-$14(a6), d0
002792|neg.w|d0
002794|move.w|d0, -$14(a6)
002798|move.b|(a4)+, d0
00279A|ext.w|d0
00279C|move.w|d0, d7
00279E|bra.b|$27cc
0027A0|clr.w|-$14(a6)
0027A4|cmpi.w|#$30, d7
0027A8|blt.b|$27cc
0027AA|cmpi.w|#$39, d7
0027AE|bgt.b|$27cc
0027B0|move.w|-$14(a6), d1
0027B4|muls.w|#$a, d1
0027B8|move.w|d7, d0
0027BA|add.w|d1, d0
0027BC|subi.w|#$30, d0
0027C0|move.w|d0, -$14(a6)
0027C4|move.b|(a4)+, d0
0027C6|ext.w|d0
0027C8|move.w|d0, d7
0027CA|bra.b|$27a4
0027CC|cmpi.w|#$2e, d7
0027D0|bne.b|$2820
0027D2|move.b|(a4)+, d0
0027D4|ext.w|d0
0027D6|move.w|d0, d7
0027D8|cmpi.w|#$2a, d7
0027DC|bne.b|$27f4
0027DE|movea.l|-$4(a6), a0
0027E2|addq.l|#$2, -$4(a6)
0027E6|move.w|(a0), d0
0027E8|move.w|d0, -$12(a6)
0027EC|move.b|(a4)+, d0
0027EE|ext.w|d0
0027F0|move.w|d0, d7
0027F2|bra.b|$2820
0027F4|clr.w|-$12(a6)
0027F8|cmpi.w|#$30, d7
0027FC|blt.b|$2820
0027FE|cmpi.w|#$39, d7
002802|bgt.b|$2820
002804|move.w|-$12(a6), d1
002808|muls.w|#$a, d1
00280C|move.w|d7, d0
00280E|add.w|d1, d0
002810|subi.w|#$30, d0
002814|move.w|d0, -$12(a6)
002818|move.b|(a4)+, d0
00281A|ext.w|d0
00281C|move.w|d0, d7
00281E|bra.b|$27f8
002820|cmpi.w|#$6c, d7
002824|bne.b|$284c
002826|move.b|(a4)+, d0
002828|ext.w|d0
00282A|move.w|d0, d7
00282C|cmpi.w|#$64, d7
002830|beq.b|$2844
002832|cmpi.w|#$6f, d7
002836|beq.b|$2844
002838|cmpi.w|#$75, d7
00283C|beq.b|$2844
00283E|cmpi.w|#$78, d7
002842|bne.b|$284c
002844|move.w|d7, d0
002846|andi.w|#$ffdf, d0
00284A|move.w|d0, d7
00284C|move.l|a6, d0
00284E|move.l|d0, -(a7)
002850|move.w|#$5e, d0
002854|ext.l|d0
002856|sub.l|d0, (a7)
002858|move.l|(a7)+, d0
00285A|move.l|d0, -$c(a6)
00285E|movea.l|d0, a5
002860|move.w|d7, d0
002862|movea.l|#$4678, a0
002868|move.w|#$e, d1
00286C|bra.b|$2870
00286E|addq.w|#$4, a0
002870|cmp.w|(a0)+, d0
002872|dbeq|d1, $286e
002876|movea.l|(a0), a0
002878|jmp|(a0)
00287A|bra.w|$29ca
00287E|movea.l|-$4(a6), a0
002882|addq.l|#$2, -$4(a6)
002886|move.w|(a0), d0
002888|move.w|d0, -$1e(a6)
00288C|tst.w|-$1e(a6)
002890|bge.b|$28a0
002892|move.w|-$1e(a6), d0
002896|neg.w|d0
002898|move.w|d0, -$1e(a6)
00289C|moveq|#$2d, d0
00289E|move.b|d0, (a5)+
0028A0|moveq|#$a, d0
0028A2|move.w|d0, -(a7)
0028A4|move.w|-$1e(a6), -(a7)
0028A8|move.l|a5, -(a7)
0028AA|jsr|$2a60.l
0028B0|addq.w|#$8, a7
0028B2|movea.l|d0, a5
0028B4|bra.w|$29ca
0028B8|moveq|#$a, d0
0028BA|move.w|d0, -(a7)
0028BC|movea.l|-$4(a6), a0
0028C0|addq.l|#$2, -$4(a6)
0028C4|move.w|(a0), -(a7)
0028C6|bra.b|$28a8
0028C8|moveq|#$8, d0
0028CA|bra.b|$28ba
0028CC|moveq|#$10, d0
0028CE|bra.b|$28ba
0028D0|movea.l|-$4(a6), a0
0028D4|move.l|(a0), d0
0028D6|move.l|d0, -$1e(a6)
0028DA|addq.l|#$4, -$4(a6)
0028DE|tst.l|-$1e(a6)
0028E2|bge.b|$28f2
0028E4|move.l|-$1e(a6), d0
0028E8|neg.l|d0
0028EA|move.l|d0, -$1e(a6)
0028EE|moveq|#$2d, d0
0028F0|move.b|d0, (a5)+
0028F2|moveq|#$a, d0
0028F4|move.w|d0, -(a7)
0028F6|move.l|-$1e(a6), -(a7)
0028FA|move.l|a5, -(a7)
0028FC|jsr|$2ace.l
002902|lea.l|$a(a7), a7
002906|bra.b|$28b2
002908|moveq|#$a, d0
00290A|move.w|d0, -(a7)
00290C|movea.l|-$4(a6), a0
002910|move.l|(a0), -(a7)
002912|move.l|a5, -(a7)
002914|jsr|$2ace.l
00291A|lea.l|$a(a7), a7
00291E|movea.l|d0, a5
002920|addq.l|#$4, -$4(a6)
002924|bra.w|$29ca
002928|moveq|#$8, d0
00292A|bra.b|$290a
00292C|moveq|#$10, d0
00292E|bra.b|$290a
002930|movea.l|-$4(a6), a0
002934|move.l|(a0), d0
002936|move.l|$4(a0), d1
00293A|move.l|d0, -$1e(a6)
00293E|move.l|d1, -$1a(a6)
002942|addq.l|#$8, -$4(a6)
002946|move.l|a5, -(a7)
002948|move.w|-$12(a6), -(a7)
00294C|move.l|-$1a(a6), -(a7)
002950|move.l|-$1e(a6), -(a7)
002954|move.w|d7, -(a7)
002956|jsr|$360e.l
00295C|lea.l|$10(a7), a7
002960|bra.w|$28b2
002964|movea.l|-$4(a6), a0
002968|move.l|(a0), d0
00296A|move.l|d0, -$8(a6)
00296E|bne.b|$2978
002970|move.l|#$4670, -$8(a6)
002978|addq.l|#$4, -$4(a6)
00297C|move.l|-$8(a6), d0
002980|move.l|d0, -$c(a6)
002984|movea.l|d0, a5
002986|tst.b|(a5)+
002988|beq.b|$299c
00298A|tst.w|-$12(a6)
00298E|blt.b|$2986
002990|move.l|a5, d0
002992|sub.l|-$8(a6), d0
002996|cmp.w|-$12(a6), d0
00299A|ble.b|$2986
00299C|subq.l|#$1, a5
00299E|bra.b|$29ca
0029A0|movea.l|-$4(a6), a0
0029A4|addq.l|#$2, -$4(a6)
0029A8|move.w|(a0), d0
0029AA|move.b|d0, -$1e(a6)
0029AE|move.b|-$1e(a6), (a5)+
0029B2|bra.b|$29ca
0029B4|movea.l|-$4(a6), a0
0029B8|move.l|(a0), -(a7)
0029BA|move.l|$8(a6), -(a7)
0029BE|jsr|$26f4.l
0029C4|addq.w|#$8, a7
0029C6|bra.w|$2920
0029CA|move.l|-$c(a6), d0
0029CE|move.l|d0, -(a7)
0029D0|move.w|-$14(a6), d0
0029D4|ext.l|d0
0029D6|add.l|d0, (a7)
0029D8|move.l|(a7)+, d0
0029DA|sub.l|a5, d0
0029DC|move.w|d0, -$16(a6)
0029E0|bge.b|$29e6
0029E2|clr.w|-$16(a6)
0029E6|tst.w|-$e(a6)
0029EA|bne.b|$2a0a
0029EC|move.w|-$16(a6), d0
0029F0|subq.w|#$1, -$16(a6)
0029F4|tst.w|d0
0029F6|beq.b|$2a0a
0029F8|move.l|$8(a6), -(a7)
0029FC|move.w|-$10(a6), -(a7)
002A00|jsr|$2b40.l
002A06|addq.w|#$6, a7
002A08|bra.b|$29ec
002A0A|move.l|-$c(a6), d0
002A0E|cmp.l|a5, d0
002A10|bcc.b|$2a2e
002A12|move.l|$8(a6), -(a7)
002A16|movea.l|-$c(a6), a0
002A1A|addq.l|#$1, -$c(a6)
002A1E|move.b|(a0), d0
002A20|ext.w|d0
002A22|move.w|d0, -(a7)
002A24|jsr|$2b40.l
002A2A|addq.w|#$6, a7
002A2C|bra.b|$2a0a
002A2E|tst.w|-$e(a6)
002A32|beq.w|$270e
002A36|move.w|-$16(a6), d0
002A3A|subq.w|#$1, -$16(a6)
002A3E|tst.w|d0
002A40|beq.w|$270e
002A44|move.l|$8(a6), -(a7)
002A48|move.w|-$10(a6), -(a7)
002A4C|jsr|$2b40.l
002A52|addq.w|#$6, a7
002A54|bra.b|$2a36
002A56|movem.l|-$6a(a6), d7/a4-a5
002A5C|unlk|a6
002A5E|rts|
002A60|link.w|a6, #$ffea
002A64|movem.l|d6-d7/a5, (a7)
002A68|move.w|$c(a6), d7
002A6C|movea.l|a6, a5
002A6E|clr.b|-(a5)
002A70|move.w|d7, d0
002A72|andi.l|#$ffff, d0
002A78|divu.w|$e(a6), d0
002A7C|move.w|d0, d6
002A7E|beq.b|$2aa2
002A80|move.w|d7, d0
002A82|andi.l|#$ffff, d0
002A88|divu.w|$e(a6), d0
002A8C|swap|d0
002A8E|swap|d0
002A90|clr.w|d0
002A92|swap|d0
002A94|movea.l|d0, a0
002A96|adda.l|#$46d2, a0
002A9C|move.b|(a0), -(a5)
002A9E|move.w|d6, d7
002AA0|bra.b|$2a70
002AA2|move.w|d7, -(a7)
002AA4|clr.w|-(a7)
002AA6|movea.l|(a7)+, a0
002AA8|adda.l|#$46d2, a0
002AAE|move.b|(a0), -(a5)
002AB0|tst.b|(a5)
002AB2|beq.b|$2ac0
002AB4|movea.l|$8(a6), a0
002AB8|addq.l|#$1, $8(a6)
002ABC|move.b|(a5)+, (a0)
002ABE|bra.b|$2ab0
002AC0|move.l|$8(a6), d0
002AC4|movem.l|-$16(a6), d6-d7/a5
002ACA|unlk|a6
002ACC|rts|
002ACE|link.w|a6, #$ffe2
002AD2|movem.l|d7/a4-a5, (a7)
002AD6|movea.l|$8(a6), a5
002ADA|move.w|$10(a6), d7
002ADE|lea.l|-$1(a6), a4
002AE2|clr.b|-(a4)
002AE4|clr.l|d0
002AE6|move.w|d7, d0
002AE8|move.l|d0, -(a7)
002AEA|move.l|$c(a6), -(a7)
002AEE|jsr|$410c.l
002AF4|addq.w|#$8, a7
002AF6|move.l|d0, -$12(a6)
002AFA|beq.b|$2b20
002AFC|clr.l|d0
002AFE|move.w|d7, d0
002B00|move.l|d0, -(a7)
002B02|move.l|$c(a6), -(a7)
002B06|jsr|$4154.l
002B0C|addq.w|#$8, a7
002B0E|movea.l|d0, a0
002B10|adda.l|#$46d2, a0
002B16|move.b|(a0), -(a4)
002B18|move.l|-$12(a6), $c(a6)
002B1E|bra.b|$2ae4
002B20|movea.l|$c(a6), a0
002B24|adda.l|#$46d2, a0
002B2A|move.b|(a0), -(a4)
002B2C|tst.b|(a4)
002B2E|beq.b|$2b34
002B30|move.b|(a4)+, (a5)+
002B32|bra.b|$2b2c
002B34|move.l|a5, d0
002B36|movem.l|-$1e(a6), d7/a4-a5
002B3C|unlk|a6
002B3E|rts|
002B40|link.w|a6, #$fff8
002B44|movem.l|d7/a5, (a7)
002B48|move.w|$8(a6), d7
002B4C|movea.l|$a(a6), a5
002B50|cmpi.w|#$a, d7
002B54|bne.b|$2b70
002B56|move.b|$16(a5), d0
002B5A|ext.w|d0
002B5C|andi.w|#$8, d0
002B60|beq.b|$2b70
002B62|move.l|a5, -(a7)
002B64|moveq|#$d, d0
002B66|move.w|d0, -(a7)
002B68|jsr|$2b40.l
002B6E|addq.w|#$6, a7
002B70|subq.w|#$1, $c(a5)
002B74|bge.b|$2b84
002B76|move.l|a5, -(a7)
002B78|move.w|d7, -(a7)
002B7A|movea.l|$12(a5), a0
002B7E|jsr|(a0)
002B80|addq.w|#$6, a7
002B82|bra.b|$2b8c
002B84|movea.l|(a5), a0
002B86|addq.l|#$1, (a5)
002B88|move.w|d7, d0
002B8A|move.b|d0, (a0)
002B8C|movem.l|-$8(a6), d7/a5
002B92|unlk|a6
002B94|rts|
002B96|link.w|a6, #$fffc
002B9A|movem.l|a5, (a7)
002B9E|movea.l|#$4a5e, a5
002BA4|cmpa.l|#$4aae, a5
002BAA|bcc.b|$2bde
002BAC|tst.l|(a5)
002BAE|beq.b|$2bbe
002BB0|movea.l|(a5), a0
002BB2|move.b|$16(a0), d0
002BB6|ext.w|d0
002BB8|andi.w|#$1, d0
002BBC|bne.b|$2bda
002BBE|moveq|#$ff, d0
002BC0|move.w|d0, -(a7)
002BC2|move.l|(a5), -(a7)
002BC4|move.l|$c(a6), -(a7)
002BC8|move.l|$8(a6), -(a7)
002BCC|jsr|$2e2e.l
002BD2|lea.l|$e(a7), a7
002BD6|move.l|d0, (a5)
002BD8|bra.b|$2be0
002BDA|addq.l|#$4, a5
002BDC|bra.b|$2ba4
002BDE|clr.l|d0
002BE0|movem.l|-$4(a6), a5
002BE6|unlk|a6
002BE8|rts|
002BEA|link.w|a6, #$0
002BEE|move.l|$10(a6), -(a7)
002BF2|jsr|$31f2.l
002BF8|addq.w|#$4, a7
002BFA|moveq|#$ff, d0
002BFC|move.w|d0, -(a7)
002BFE|move.l|$10(a6), -(a7)
002C02|move.l|$c(a6), -(a7)
002C06|move.l|$8(a6), -(a7)
002C0A|jsr|$2e2e.l
002C10|lea.l|$e(a7), a7
002C14|unlk|a6
002C16|rts|
002C18|link.w|a6, #$fff2
002C1C|movem.l|d7/a4-a5, (a7)
002C20|movea.l|$8(a6), a5
002C24|movea.l|$10(a6), a4
002C28|move.w|$e(a6), d0
002C2C|muls.w|$c(a6), d0
002C30|move.w|d0, -$2(a6)
002C34|move.b|$16(a4), d0
002C38|ext.w|d0
002C3A|andi.w|#$4, d0
002C3E|beq.b|$2c50
002C40|move.l|a4, -(a7)
002C42|movea.l|$e(a4), a0
002C46|jsr|(a0)
002C48|addq.w|#$4, a7
002C4A|move.b|d0, (a5)+
002C4C|subq.w|#$1, -$2(a6)
002C50|tst.l|$8(a4)
002C54|bne.b|$2c62
002C56|move.b|$16(a4), d0
002C5A|ext.w|d0
002C5C|andi.w|#$2, d0
002C60|bne.b|$2c82
002C62|tst.w|-$2(a6)
002C66|beq.b|$2cb4
002C68|move.l|a4, -(a7)
002C6A|jsr|$44ce.l
002C70|addq.w|#$4, a7
002C72|move.w|d0, d7
002C74|cmpi.w|#$ffff, d0
002C78|beq.b|$2cb4
002C7A|move.b|d7, (a5)+
002C7C|subq.w|#$1, -$2(a6)
002C80|bra.b|$2c62
002C82|move.w|-$2(a6), -(a7)
002C86|move.l|a5, -(a7)
002C88|move.b|$17(a4), d0
002C8C|ext.w|d0
002C8E|move.w|d0, -(a7)
002C90|jsr|$3934.l
002C96|addq.w|#$8, a7
002C98|move.w|d0, d7
002C9A|ble.b|$2ca2
002C9C|sub.w|d7, -$2(a6)
002CA0|bra.b|$2cb4
002CA2|tst.w|d7
002CA4|bne.b|$2cae
002CA6|ori.b|#$40, $16(a4)
002CAC|bra.b|$2cb4
002CAE|ori.b|#$80, $16(a4)
002CB4|move.w|$e(a6), d0
002CB8|muls.w|$c(a6), d0
002CBC|sub.w|-$2(a6), d0
002CC0|andi.l|#$ffff, d0
002CC6|divu.w|$c(a6), d0
002CCA|movem.l|-$e(a6), d7/a4-a5
002CD0|unlk|a6
002CD2|rts|
002CD4|link.w|a6, #$fff4
002CD8|movem.l|d7/a4-a5, (a7)
002CDC|movea.l|$8(a6), a5
002CE0|movea.l|$10(a6), a4
002CE4|move.w|$e(a6), d0
002CE8|muls.w|$c(a6), d0
002CEC|move.w|d0, d7
002CEE|move.b|$16(a4), d0
002CF2|ext.w|d0
002CF4|andi.w|#$4, d0
002CF8|beq.b|$2d04
002CFA|move.l|a4, -(a7)
002CFC|movea.l|$e(a4), a0
002D00|jsr|(a0)
002D02|addq.w|#$4, a7
002D04|tst.l|$8(a4)
002D08|bne.b|$2d16
002D0A|move.b|$16(a4), d0
002D0E|ext.w|d0
002D10|andi.w|#$2, d0
002D14|bne.b|$2d3c
002D16|tst.w|d7
002D18|beq.b|$2d34
002D1A|move.l|a4, -(a7)
002D1C|clr.w|d0
002D1E|move.b|(a5)+, d0
002D20|move.w|d0, -(a7)
002D22|jsr|$2b40.l
002D28|addq.w|#$6, a7
002D2A|cmpi.w|#$ffff, d0
002D2E|beq.b|$2d34
002D30|subq.w|#$1, d7
002D32|bra.b|$2d16
002D34|tst.w|d7
002D36|beq.b|$2d60
002D38|clr.w|d0
002D3A|bra.b|$2d64
002D3C|move.w|d7, -(a7)
002D3E|move.l|a5, -(a7)
002D40|move.b|$17(a4), d0
002D44|ext.w|d0
002D46|move.w|d0, -(a7)
002D48|jsr|$3d40.l
002D4E|addq.w|#$8, a7
002D50|move.w|d0, d1
002D52|move.w|d7, d0
002D54|cmp.w|d1, d0
002D56|beq.b|$2d60
002D58|ori.b|#$80, $16(a4)
002D5E|bra.b|$2d38
002D60|move.w|$e(a6), d0
002D64|movem.l|-$c(a6), d7/a4-a5
002D6A|unlk|a6
002D6C|rts|
002D6E|link.w|a6, #$fffc
002D72|movem.l|a5, (a7)
002D76|movea.l|$8(a6), a5
002D7A|move.l|a5, -(a7)
002D7C|jsr|$3580.l
002D82|addq.w|#$4, a7
002D84|cmpi.w|#$ffff, d0
002D88|bne.b|$2d8e
002D8A|moveq|#$ff, d0
002D8C|bra.b|$2dd2
002D8E|move.w|$10(a6), -(a7)
002D92|move.l|$c(a6), -(a7)
002D96|move.b|$17(a5), d0
002D9A|ext.w|d0
002D9C|move.w|d0, -(a7)
002D9E|jsr|$387c.l
002DA4|addq.w|#$8, a7
002DA6|move.l|d0, $c(a6)
002DAA|cmpi.l|#$ffffffff, d0
002DB0|beq.b|$2d8a
002DB2|tst.l|$8(a5)
002DB6|beq.b|$2dd0
002DB8|move.w|$e(a6), d0
002DBC|andi.w|#$1ff, d0
002DC0|swap|d0
002DC2|clr.w|d0
002DC4|swap|d0
002DC6|add.l|$8(a5), d0
002DCA|move.l|d0, (a5)
002DCC|move.l|d0, $4(a5)
002DD0|clr.w|d0
002DD2|movem.l|-$4(a6), a5
002DD8|unlk|a6
002DDA|rts|
002DDC|link.w|a6, #$fff8
002DE0|movem.l|a5, (a7)
002DE4|movea.l|$8(a6), a5
002DE8|moveq|#$1, d0
002DEA|move.w|d0, -(a7)
002DEC|clr.l|-(a7)
002DEE|move.b|$17(a5), d0
002DF2|ext.w|d0
002DF4|move.w|d0, -(a7)
002DF6|jsr|$387c.l
002DFC|addq.w|#$8, a7
002DFE|move.l|d0, -$4(a6)
002E02|cmpi.l|#$ffffffff, d0
002E08|bne.b|$2e0e
002E0A|moveq|#$ff, d0
002E0C|bra.b|$2e24
002E0E|tst.l|$8(a5)
002E12|beq.b|$2e20
002E14|move.l|(a5), d0
002E16|sub.l|$4(a5), d0
002E1A|ext.l|d0
002E1C|add.l|d0, -$4(a6)
002E20|move.l|-$4(a6), d0
002E24|movem.l|-$8(a6), a5
002E2A|unlk|a6
002E2C|rts|
002E2E|link.w|a6, #$ffe8
002E32|movem.l|d5-d7/a5, (a7)
002E36|movea.l|$10(a6), a5
002E3A|move.w|$14(a6), d7
002E3E|moveq|#$1, d6
002E40|clr.w|-$2(a6)
002E44|clr.w|-$4(a6)
002E48|moveq|#$1, d0
002E4A|move.w|d0, -$6(a6)
002E4E|movea.l|$c(a6), a0
002E52|addq.l|#$1, $c(a6)
002E56|move.b|(a0), d5
002E58|moveq|#$72, d0
002E5A|move.b|d0, -$8(a6)
002E5E|move.b|d5, d0
002E60|ext.w|d0
002E62|cmpi.w|#$72, d0
002E66|bne.w|$2f7c
002E6A|clr.w|d6
002E6C|moveq|#$77, d0
002E6E|move.b|d0, -$8(a6)
002E72|movea.l|$c(a6), a0
002E76|move.b|(a0), d5
002E78|beq.b|$2ea6
002E7A|move.b|d5, d0
002E7C|ext.w|d0
002E7E|cmpi.w|#$62, d0
002E82|bne.w|$2fa0
002E86|clr.w|-$6(a6)
002E8A|addq.l|#$1, $c(a6)
002E8E|movea.l|$c(a6), a0
002E92|move.b|(a0), d5
002E94|beq.b|$2ea6
002E96|move.b|d5, d0
002E98|ext.w|d0
002E9A|cmpi.w|#$62, d0
002E9E|bne.w|$2fbe
002EA2|clr.w|-$6(a6)
002EA6|tst.w|d7
002EA8|bge.b|$2ec0
002EAA|tst.w|-$2(a6)
002EAE|bne.b|$2ec0
002EB0|move.w|d6, -(a7)
002EB2|move.l|$8(a6), -(a7)
002EB6|jsr|$38a8.l
002EBC|addq.w|#$6, a7
002EBE|move.w|d0, d7
002EC0|tst.w|d7
002EC2|bge.b|$2f04
002EC4|tst.w|-$2(a6)
002EC8|bne.b|$2ed0
002ECA|tst.w|-$4(a6)
002ECE|beq.b|$2f04
002ED0|move.w|#$1b6, -(a7)
002ED4|move.l|$8(a6), -(a7)
002ED8|jsr|$371a.l
002EDE|addq.w|#$6, a7
002EE0|move.w|d0, d7
002EE2|blt.b|$2f04
002EE4|cmpi.w|#$1, d6
002EE8|beq.b|$2f04
002EEA|move.w|d7, -(a7)
002EEC|jsr|$36ca.l
002EF2|addq.w|#$2, a7
002EF4|move.w|d6, -(a7)
002EF6|move.l|$8(a6), -(a7)
002EFA|jsr|$38a8.l
002F00|addq.w|#$6, a7
002F02|move.w|d0, d7
002F04|tst.w|d7
002F06|blt.w|$2fbe
002F0A|tst.w|-$4(a6)
002F0E|beq.b|$2f20
002F10|moveq|#$2, d0
002F12|move.w|d0, -(a7)
002F14|clr.l|-(a7)
002F16|move.w|d7, -(a7)
002F18|jsr|$387c.l
002F1E|addq.w|#$8, a7
002F20|move.l|a5, d0
002F22|bne.b|$2f42
002F24|moveq|#$1a, d0
002F26|move.w|d0, -(a7)
002F28|jsr|$4388.l
002F2E|addq.w|#$2, a7
002F30|movea.l|d0, a5
002F32|move.l|a5, d0
002F34|bne.b|$2f42
002F36|move.w|d7, -(a7)
002F38|jsr|$36ca.l
002F3E|addq.w|#$2, a7
002F40|bra.b|$2fbe
002F42|moveq|#$1, d0
002F44|move.b|d0, $16(a5)
002F48|tst.w|-$6(a6)
002F4C|beq.b|$2f54
002F4E|ori.b|#$8, $16(a5)
002F54|clr.l|d0
002F56|move.l|d0, $4(a5)
002F5A|move.l|d0, (a5)
002F5C|move.l|d0, $8(a5)
002F60|clr.w|$c(a5)
002F64|move.l|#$3166, $e(a5)
002F6C|move.l|#$3190, $12(a5)
002F74|move.b|d7, $17(a5)
002F78|move.l|a5, d0
002F7A|bra.b|$2fc0
002F7C|move.b|d5, d0
002F7E|ext.w|d0
002F80|cmpi.w|#$77, d0
002F84|bne.b|$2f8e
002F86|addq.w|#$1, -$2(a6)
002F8A|bra.w|$2e72
002F8E|move.b|d5, d0
002F90|ext.w|d0
002F92|cmpi.w|#$61, d0
002F96|bne.b|$2fbe
002F98|addq.w|#$1, -$4(a6)
002F9C|bra.w|$2e72
002FA0|move.b|d5, d0
002FA2|ext.w|d0
002FA4|cmpi.w|#$2b, d0
002FA8|beq.b|$2fb8
002FAA|move.b|-$8(a6), d1
002FAE|ext.w|d1
002FB0|move.b|d5, d0
002FB2|ext.w|d0
002FB4|cmp.w|d1, d0
002FB6|bne.b|$2fbe
002FB8|moveq|#$2, d6
002FBA|bra.w|$2e8a
002FBE|clr.l|d0
002FC0|movem.l|-$18(a6), d5-d7/a5
002FC6|unlk|a6
002FC8|rts|
002FCA|link.w|a6, #$fffc
002FCE|movem.l|a5, (a7)
002FD2|movea.l|$e(a6), a5
002FD6|move.l|$8(a6), d0
002FDA|move.l|d0, (a5)
002FDC|move.l|d0, $8(a5)
002FE0|move.l|#$343a, $e(a5)
002FE8|move.w|$c(a6), d0
002FEC|neg.w|d0
002FEE|move.w|d0, $c(a5)
002FF2|cmpi.w|#$8001, $c(a5)
002FF8|bge.b|$300a
002FFA|move.w|#$7fff, $c(a5)
003000|move.l|#$303a, $12(a5)
003008|bra.b|$3012
00300A|move.l|#$301e, $12(a5)
003012|move.l|a5, d0
003014|movem.l|-$4(a6), a5
00301A|unlk|a6
00301C|rts|
00301E|link.w|a6, #$fffc
003022|movem.l|a5, (a7)
003026|movea.l|$a(a6), a5
00302A|clr.w|$c(a5)
00302E|moveq|#$ff, d0
003030|movem.l|-$4(a6), a5
003036|unlk|a6
003038|rts|
00303A|link.w|a6, #$fffc
00303E|movem.l|a5, (a7)
003042|movea.l|$a(a6), a5
003046|move.w|#$7fff, $c(a5)
00304C|movea.l|(a5), a0
00304E|addq.l|#$1, (a5)
003050|move.w|$8(a6), d0
003054|move.b|d0, (a0)
003056|movem.l|-$4(a6), a5
00305C|unlk|a6
00305E|rts|
003060|link.w|a6, #$fff8
003064|movem.l|d7/a5, (a7)
003068|movea.l|$8(a6), a5
00306C|tst.l|$8(a5)
003070|bne.b|$30be
003072|move.b|$16(a5), d0
003076|ext.w|d0
003078|andi.w|#$2, d0
00307C|bne.b|$30ac
00307E|move.b|$17(a5), d0
003082|ext.w|d0
003084|move.w|d0, -(a7)
003086|jsr|$385c.l
00308C|addq.w|#$2, a7
00308E|move.w|d0, d7
003090|beq.b|$309a
003092|cmpa.l|#$4ac8, a5
003098|bne.b|$30ac
00309A|move.w|#$200, -(a7)
00309E|jsr|$4388.l
0030A4|addq.w|#$2, a7
0030A6|move.l|d0, $8(a5)
0030AA|bne.b|$30be
0030AC|move.l|#$33b6, $e(a5)
0030B4|move.l|#$34a2, $12(a5)
0030BC|bra.b|$311c
0030BE|move.b|$16(a5), d0
0030C2|ext.w|d0
0030C4|andi.w|#$2, d0
0030C8|bne.b|$30ec
0030CA|tst.w|d7
0030CC|beq.b|$30ec
0030CE|cmpa.l|#$4ac8, a5
0030D4|bne.b|$30ec
0030D6|move.l|#$32f0, $e(a5)
0030DE|move.l|#$351e, $12(a5)
0030E6|move.l|$8(a5), d0
0030EA|bra.b|$3112
0030EC|move.l|#$32f0, $e(a5)
0030F4|move.l|#$3456, $12(a5)
0030FC|move.b|$17(a5), d0
003100|ext.w|d0
003102|move.w|d0, -(a7)
003104|jsr|$3126.l
00310A|addq.w|#$2, a7
00310C|ext.l|d0
00310E|add.l|$8(a5), d0
003112|move.l|d0, (a5)
003114|move.l|d0, $4(a5)
003118|clr.w|$c(a5)
00311C|movem.l|-$8(a6), d7/a5
003122|unlk|a6
003124|rts|
003126|link.w|a6, #$fffc
00312A|movem.l|d7, (a7)
00312E|moveq|#$1, d0
003130|move.w|d0, -(a7)
003132|clr.l|-(a7)
003134|move.w|$8(a6), -(a7)
003138|jsr|$387c.l
00313E|addq.w|#$8, a7
003140|move.l|d0, d7
003142|cmpi.l|#$ffffffff, d0
003148|bne.b|$314e
00314A|clr.w|d0
00314C|bra.b|$315c
00314E|move.w|d7, d0
003150|andi.l|#$ffff, d0
003156|divu.w|#$200, d0
00315A|swap|d0
00315C|movem.l|-$4(a6), d7
003162|unlk|a6
003164|rts|
003166|link.w|a6, #$fffc
00316A|movem.l|a5, (a7)
00316E|movea.l|$8(a6), a5
003172|move.l|a5, -(a7)
003174|jsr|$3060.l
00317A|addq.w|#$4, a7
00317C|move.l|a5, -(a7)
00317E|movea.l|$e(a5), a0
003182|jsr|(a0)
003184|addq.w|#$4, a7
003186|movem.l|-$4(a6), a5
00318C|unlk|a6
00318E|rts|
003190|link.w|a6, #$fff8
003194|movem.l|d7/a5, (a7)
003198|move.w|$8(a6), d7
00319C|movea.l|$a(a6), a5
0031A0|move.l|a5, -(a7)
0031A2|jsr|$3060.l
0031A8|addq.w|#$4, a7
0031AA|move.l|a5, -(a7)
0031AC|move.w|d7, -(a7)
0031AE|movea.l|$12(a5), a0
0031B2|jsr|(a0)
0031B4|addq.w|#$6, a7
0031B6|movem.l|-$8(a6), d7/a5
0031BC|unlk|a6
0031BE|rts|
0031C0|link.w|a6, #$fffc
0031C4|movem.l|a5, (a7)
0031C8|movea.l|#$4aaa, a5
0031CE|cmpa.l|#$4a5e, a5
0031D4|bcs.b|$31e8
0031D6|tst.l|(a5)
0031D8|beq.b|$31e4
0031DA|move.l|(a5), -(a7)
0031DC|jsr|$31f2.l
0031E2|addq.w|#$4, a7
0031E4|subq.l|#$4, a5
0031E6|bra.b|$31ce
0031E8|movem.l|-$4(a6), a5
0031EE|unlk|a6
0031F0|rts|
0031F2|link.w|a6, #$fff8
0031F6|movem.l|d7/a5, (a7)
0031FA|movea.l|$8(a6), a5
0031FE|move.b|$16(a5), d0
003202|ext.w|d0
003204|andi.w|#$1, d0
003208|bne.b|$320e
00320A|moveq|#$ff, d0
00320C|bra.b|$324e
00320E|move.l|a5, -(a7)
003210|jsr|$3258.l
003216|addq.w|#$4, a7
003218|move.w|d0, d7
00321A|move.b|$17(a5), d0
00321E|ext.w|d0
003220|move.w|d0, -(a7)
003222|jsr|$36ca.l
003228|addq.w|#$2, a7
00322A|tst.l|$8(a5)
00322E|beq.b|$3248
003230|move.b|$16(a5), d0
003234|ext.w|d0
003236|andi.w|#$2, d0
00323A|bne.b|$3248
00323C|move.l|$8(a5), -(a7)
003240|jsr|$43a0.l
003246|addq.w|#$4, a7
003248|clr.b|$16(a5)
00324C|move.w|d7, d0
00324E|movem.l|-$8(a6), d7/a5
003254|unlk|a6
003256|rts|
003258|link.w|a6, #$fff8
00325C|movem.l|d7/a5, (a7)
003260|movea.l|$8(a6), a5
003264|clr.w|$c(a5)
003268|clr.w|$471e.l
00326E|move.b|$16(a5), d0
003272|ext.w|d0
003274|andi.w|#$80, d0
003278|bne.b|$32e4
00327A|move.l|(a5), d0
00327C|sub.l|$4(a5), d0
003280|move.w|d0, d7
003282|ble.b|$32b2
003284|move.w|d7, -(a7)
003286|move.l|$4(a5), -(a7)
00328A|move.b|$17(a5), d0
00328E|ext.w|d0
003290|move.w|d0, -(a7)
003292|jsr|$3d40.l
003298|addq.w|#$8, a7
00329A|move.w|d0, d1
00329C|move.w|d7, d0
00329E|cmp.w|d1, d0
0032A0|beq.b|$32b2
0032A2|move.w|$471e.l, d0
0032A8|ext.l|d0
0032AA|cmpi.l|#$20, d0
0032B0|bne.b|$32de
0032B2|tst.w|d7
0032B4|blt.b|$32da
0032B6|move.l|$8(a5), d0
0032BA|move.l|d0, -(a7)
0032BC|move.w|#$200, d0
0032C0|ext.l|d0
0032C2|add.l|d0, (a7)
0032C4|move.l|(a7)+, d0
0032C6|cmp.l|(a5), d0
0032C8|bne.b|$32d6
0032CA|move.l|$8(a5), d0
0032CE|move.l|d0, (a5)
0032D0|move.l|d0, $4(a5)
0032D4|bra.b|$32da
0032D6|move.l|(a5), $4(a5)
0032DA|clr.w|d0
0032DC|bra.b|$32e6
0032DE|ori.b|#$80, $16(a5)
0032E4|moveq|#$ff, d0
0032E6|movem.l|-$8(a6), d7/a5
0032EC|unlk|a6
0032EE|rts|
0032F0|link.w|a6, #$fffc
0032F4|movem.l|a5, (a7)
0032F8|movea.l|$8(a6), a5
0032FC|move.l|a5, -(a7)
0032FE|jsr|$3258.l
003304|addq.w|#$4, a7
003306|tst.w|d0
003308|beq.b|$3310
00330A|moveq|#$ff, d0
00330C|bra.w|$33ac
003310|cmpi.l|#$351e, $4ada.l
00331A|bne.b|$332a
00331C|move.l|#$4ac8, -(a7)
003322|jsr|$3258.l
003328|addq.w|#$4, a7
00332A|clr.w|$471e.l
003330|move.l|$8(a5), d0
003334|move.l|d0, -(a7)
003336|move.w|#$200, d0
00333A|ext.l|d0
00333C|add.l|d0, (a7)
00333E|move.l|(a7)+, d0
003340|sub.l|$4(a5), d0
003344|move.w|d0, -(a7)
003346|move.l|$4(a5), -(a7)
00334A|move.b|$17(a5), d0
00334E|ext.w|d0
003350|move.w|d0, -(a7)
003352|jsr|$3934.l
003358|addq.w|#$8, a7
00335A|neg.w|d0
00335C|move.w|d0, $c(a5)
003360|cmpi.w|#$1, d0
003364|bne.b|$3382
003366|move.w|$471e.l, d0
00336C|ext.l|d0
00336E|cmpi.l|#$20, d0
003374|beq.b|$337c
003376|ori.b|#$80, $16(a5)
00337C|clr.w|$c(a5)
003380|bra.b|$330a
003382|tst.w|$c(a5)
003386|bne.b|$3392
003388|ori.b|#$40, $16(a5)
00338E|bra.w|$330a
003392|move.w|$c(a5), d0
003396|addq.w|#$1, $c(a5)
00339A|movea.l|$4(a5), a0
00339E|suba.w|d0, a0
0033A0|move.l|a0, $4(a5)
0033A4|movea.l|(a5), a0
0033A6|addq.l|#$1, (a5)
0033A8|clr.w|d0
0033AA|move.b|(a0), d0
0033AC|movem.l|-$4(a6), a5
0033B2|unlk|a6
0033B4|rts|
0033B6|link.w|a6, #$fffa
0033BA|movem.l|a5, (a7)
0033BE|movea.l|$8(a6), a5
0033C2|cmpi.l|#$351e, $4ada.l
0033CC|bne.b|$33dc
0033CE|move.l|#$4ac8, -(a7)
0033D4|jsr|$3258.l
0033DA|addq.w|#$4, a7
0033DC|clr.w|$c(a5)
0033E0|clr.w|$471e.l
0033E6|moveq|#$1, d0
0033E8|move.w|d0, -(a7)
0033EA|pea.l|-$2(a6)
0033EE|move.b|$17(a5), d0
0033F2|ext.w|d0
0033F4|move.w|d0, -(a7)
0033F6|jsr|$3934.l
0033FC|addq.w|#$8, a7
0033FE|cmpi.w|#$ffff, d0
003402|beq.b|$3410
003404|tst.w|d0
003406|beq.b|$3428
003408|clr.w|d0
00340A|move.b|-$2(a6), d0
00340E|bra.b|$3430
003410|move.w|$471e.l, d0
003416|ext.l|d0
003418|cmpi.l|#$20, d0
00341E|beq.b|$342e
003420|ori.b|#$80, $16(a5)
003426|bra.b|$342e
003428|ori.b|#$40, $16(a5)
00342E|moveq|#$ff, d0
003430|movem.l|-$6(a6), a5
003436|unlk|a6
003438|rts|
00343A|link.w|a6, #$fffc
00343E|movem.l|a5, (a7)
003442|movea.l|$8(a6), a5
003446|clr.w|$c(a5)
00344A|moveq|#$ff, d0
00344C|movem.l|-$4(a6), a5
003452|unlk|a6
003454|rts|
003456|link.w|a6, #$fffc
00345A|movem.l|a5, (a7)
00345E|movea.l|$a(a6), a5
003462|move.l|a5, -(a7)
003464|jsr|$3580.l
00346A|addq.w|#$4, a7
00346C|tst.w|d0
00346E|beq.b|$3474
003470|moveq|#$ff, d0
003472|bra.b|$3498
003474|move.l|$8(a5), d0
003478|move.l|d0, -(a7)
00347A|move.w|#$200, d0
00347E|ext.l|d0
003480|add.l|d0, (a7)
003482|move.l|(a7)+, d0
003484|sub.l|$4(a5), d0
003488|subq.w|#$1, d0
00348A|move.w|d0, $c(a5)
00348E|movea.l|(a5), a0
003490|addq.l|#$1, (a5)
003492|move.w|$8(a6), d0
003496|move.b|d0, (a0)
003498|movem.l|-$4(a6), a5
00349E|unlk|a6
0034A0|rts|
0034A2|link.w|a6, #$fff6
0034A6|movem.l|d7/a5, (a7)
0034AA|move.w|$8(a6), d7
0034AE|movea.l|$a(a6), a5
0034B2|move.b|d7, -$2(a6)
0034B6|clr.w|$c(a5)
0034BA|clr.w|$471e.l
0034C0|move.b|$16(a5), d0
0034C4|ext.w|d0
0034C6|andi.w|#$80, d0
0034CA|bne.b|$3512
0034CC|move.l|a5, -(a7)
0034CE|jsr|$3580.l
0034D4|addq.w|#$4, a7
0034D6|tst.w|d0
0034D8|bne.b|$3512
0034DA|moveq|#$1, d0
0034DC|move.w|d0, -(a7)
0034DE|pea.l|-$2(a6)
0034E2|move.b|$17(a5), d0
0034E6|ext.w|d0
0034E8|move.w|d0, -(a7)
0034EA|jsr|$3d40.l
0034F0|addq.w|#$8, a7
0034F2|cmpi.w|#$1, d0
0034F6|bne.b|$34fc
0034F8|move.w|d7, d0
0034FA|bra.b|$3514
0034FC|move.w|$471e.l, d0
003502|ext.l|d0
003504|cmpi.l|#$20, d0
00350A|beq.b|$3512
00350C|ori.b|#$80, $16(a5)
003512|moveq|#$ff, d0
003514|movem.l|-$a(a6), d7/a5
00351A|unlk|a6
00351C|rts|
00351E|link.w|a6, #$fffc
003522|movem.l|a5, (a7)
003526|movea.l|$a(a6), a5
00352A|clr.w|$c(a5)
00352E|move.l|$8(a5), d0
003532|move.l|d0, -(a7)
003534|move.w|#$200, d0
003538|ext.l|d0
00353A|add.l|d0, (a7)
00353C|move.l|(a7)+, d0
00353E|cmp.l|(a5), d0
003540|bne.b|$3550
003542|move.l|a5, -(a7)
003544|jsr|$3258.l
00354A|addq.w|#$4, a7
00354C|tst.w|d0
00354E|bne.b|$356e
003550|movea.l|(a5), a0
003552|addq.l|#$1, (a5)
003554|move.w|$8(a6), d0
003558|move.b|d0, (a0)
00355A|cmpi.w|#$a, d0
00355E|bne.b|$3572
003560|move.l|a5, -(a7)
003562|jsr|$3258.l
003568|addq.w|#$4, a7
00356A|tst.w|d0
00356C|beq.b|$3572
00356E|moveq|#$ff, d0
003570|bra.b|$3576
003572|move.w|$8(a6), d0
003576|movem.l|-$4(a6), a5
00357C|unlk|a6
00357E|rts|
003580|link.w|a6, #$fffc
003584|movem.l|a5, (a7)
003588|movea.l|$8(a6), a5
00358C|move.b|$16(a5), d0
003590|ext.w|d0
003592|andi.w|#$4, d0
003596|beq.b|$35a2
003598|move.l|a5, -(a7)
00359A|movea.l|$e(a5), a0
00359E|jsr|(a0)
0035A0|addq.w|#$4, a7
0035A2|move.l|$4(a5), d0
0035A6|cmp.l|(a5), d0
0035A8|bhi.b|$35b6
0035AA|move.l|a5, -(a7)
0035AC|jsr|$3258.l
0035B2|addq.w|#$4, a7
0035B4|bra.b|$35ea
0035B6|moveq|#$1, d0
0035B8|move.w|d0, -(a7)
0035BA|move.l|(a5), d0
0035BC|sub.l|$4(a5), d0
0035C0|ext.l|d0
0035C2|move.l|d0, -(a7)
0035C4|move.b|$17(a5), d0
0035C8|ext.w|d0
0035CA|move.w|d0, -(a7)
0035CC|jsr|$387c.l
0035D2|addq.w|#$8, a7
0035D4|cmpi.l|#$ffffffff, d0
0035DA|bne.b|$35e0
0035DC|moveq|#$ff, d0
0035DE|bra.b|$35ea
0035E0|move.l|(a5), $4(a5)
0035E4|clr.w|$c(a5)
0035E8|clr.w|d0
0035EA|movem.l|-$4(a6), a5
0035F0|unlk|a6
0035F2|rts|
0035F4|link.w|a6, #$0
0035F8|jsr|$31c0.l
0035FE|move.w|$8(a6), -(a7)
003602|jsr|$364a.l
003608|addq.w|#$2, a7
00360A|unlk|a6
00360C|rts|
00360E|link.w|a6, #$0
003612|move.l|#$4afc, -(a7)
003618|move.l|#$4ae2, -(a7)
00361E|jsr|$26a0.l
003624|addq.w|#$8, a7
003626|move.l|#$4b1f, -(a7)
00362C|move.l|#$4ae2, -(a7)
003632|jsr|$26a0.l
003638|addq.w|#$8, a7
00363A|moveq|#$1, d0
00363C|move.w|d0, -(a7)
00363E|jsr|$35f4.l
003644|addq.w|#$2, a7
003646|unlk|a6
003648|rts|
00364A|link.w|a6, #$0
00364E|move.w|$8(a6), -(a7)
003652|moveq|#$4c, d0
003654|move.w|d0, -(a7)
003656|jsr|$3fee.l
00365C|addq.w|#$4, a7
00365E|unlk|a6
003660|rts|
003662|link.w|a6, #$ffe0
003666|pea.l|-$1e(a6)
00366A|move.l|$8(a6), -(a7)
00366E|jsr|$3adc.l
003674|addq.w|#$8, a7
003676|move.w|d0, -$20(a6)
00367A|blt.b|$3696
00367C|move.w|$c(a6), d0
003680|andi.w|#$2, d0
003684|beq.b|$3696
003686|move.w|-$1a(a6), d0
00368A|andi.w|#$1, d0
00368E|beq.b|$3696
003690|moveq|#$dc, d0
003692|move.w|d0, -$20(a6)
003696|move.w|-$20(a6), d0
00369A|ext.l|d0
00369C|move.l|d0, -(a7)
00369E|jsr|$3e6c.l
0036A4|addq.w|#$4, a7
0036A6|unlk|a6
0036A8|rts|
0036AA|move.l|$4(a7), d0
0036AE|swap|d0
0036B0|ror.w|#$8, d0
0036B2|swap|d0
0036B4|rol.w|#$8, d0
0036B6|rts|
0036B8|move.w|$4(a7), d0
0036BC|ror.w|#$8, d0
0036BE|rts|
0036C0|link.w|a6, #$0
0036C4|clr.w|d0
0036C6|unlk|a6
0036C8|rts|
0036CA|link.w|a6, #$0
0036CE|cmpi.w|#$5, $8(a6)
0036D4|bgt.b|$36e8
0036D6|move.w|$8(a6), -(a7)
0036DA|jsr|$3d70.l
0036E0|addq.w|#$2, a7
0036E2|cmpi.w|#$43, d0
0036E6|beq.b|$3714
0036E8|moveq|#$3f, d0
0036EA|move.w|d0, -(a7)
0036EC|move.w|$8(a6), -(a7)
0036F0|jsr|$3dca.l
0036F6|addq.w|#$4, a7
0036F8|move.w|$8(a6), -(a7)
0036FC|moveq|#$3e, d0
0036FE|move.w|d0, -(a7)
003700|jsr|$3fee.l
003706|addq.w|#$4, a7
003708|move.l|d0, -(a7)
00370A|jsr|$3e6c.l
003710|addq.w|#$4, a7
003712|bra.b|$3716
003714|clr.w|d0
003716|unlk|a6
003718|rts|
00371A|link.w|a6, #$ffde
00371E|movem.l|d7, (a7)
003722|clr.w|-(a7)
003724|move.l|$8(a6), -(a7)
003728|moveq|#$3c, d0
00372A|move.w|d0, -(a7)
00372C|jsr|$3fee.l
003732|addq.w|#$8, a7
003734|move.w|d0, d7
003736|bge.b|$377c
003738|cmpi.w|#$fffd, d7
00373C|blt.b|$3752
00373E|cmpi.w|#$ffff, d7
003742|bgt.b|$3752
003744|move.w|d7, -(a7)
003746|jsr|$3e00.l
00374C|addq.w|#$2, a7
00374E|move.w|d0, d7
003750|bra.b|$378a
003752|pea.l|-$1e(a6)
003756|move.l|$8(a6), -(a7)
00375A|jsr|$3adc.l
003760|addq.w|#$8, a7
003762|tst.w|d0
003764|blt.b|$378a
003766|clr.w|-(a7)
003768|move.l|$8(a6), -(a7)
00376C|moveq|#$3c, d0
00376E|move.w|d0, -(a7)
003770|jsr|$3fee.l
003776|addq.w|#$8, a7
003778|move.w|d0, d7
00377A|blt.b|$378a
00377C|moveq|#$46, d0
00377E|move.w|d0, -(a7)
003780|move.w|d7, -(a7)
003782|jsr|$3dca.l
003788|addq.w|#$4, a7
00378A|move.w|d7, d0
00378C|ext.l|d0
00378E|move.l|d0, -(a7)
003790|jsr|$3e6c.l
003796|addq.w|#$4, a7
003798|movem.l|-$22(a6), d7
00379E|unlk|a6
0037A0|rts|
0037A2|link.w|a6, #$fffc
0037A6|movem.l|d7, (a7)
0037AA|move.w|$8(a6), -(a7)
0037AE|moveq|#$45, d0
0037B0|move.w|d0, -(a7)
0037B2|jsr|$3fee.l
0037B8|addq.w|#$4, a7
0037BA|move.w|d0, d7
0037BC|bge.b|$37ce
0037BE|move.w|d7, d0
0037C0|ext.l|d0
0037C2|move.l|d0, -(a7)
0037C4|jsr|$3e6c.l
0037CA|addq.w|#$4, a7
0037CC|bra.b|$37f0
0037CE|move.w|$8(a6), -(a7)
0037D2|jsr|$3d70.l
0037D8|addq.w|#$2, a7
0037DA|move.w|d0, $8(a6)
0037DE|blt.b|$37ee
0037E0|move.w|$8(a6), -(a7)
0037E4|move.w|d7, -(a7)
0037E6|jsr|$3dca.l
0037EC|addq.w|#$4, a7
0037EE|move.w|d7, d0
0037F0|movem.l|-$4(a6), d7
0037F6|unlk|a6
0037F8|rts|
0037FA|link.w|a6, #$fffc
0037FE|movem.l|d7, (a7)
003802|move.w|$8(a6), -(a7)
003806|move.w|$a(a6), -(a7)
00380A|moveq|#$46, d1
00380C|move.w|d1, -(a7)
00380E|jsr|$3fee.l
003814|addq.w|#$6, a7
003816|move.w|d0, d7
003818|tst.w|d0
00381A|bne.b|$3844
00381C|move.w|$8(a6), -(a7)
003820|jsr|$3d70.l
003826|addq.w|#$2, a7
003828|move.w|d0, $8(a6)
00382C|blt.b|$3844
00382E|move.w|$8(a6), -(a7)
003832|move.w|$a(a6), -(a7)
003836|jsr|$3dca.l
00383C|addq.w|#$4, a7
00383E|move.w|$a(a6), d0
003842|bra.b|$3852
003844|move.w|d7, d0
003846|ext.l|d0
003848|move.l|d0, -(a7)
00384A|jsr|$3e6c.l
003850|addq.w|#$4, a7
003852|movem.l|-$4(a6), d7
003858|unlk|a6
00385A|rts|
00385C|link.w|a6, #$0
003860|move.w|$8(a6), -(a7)
003864|jsr|$3d70.l
00386A|addq.w|#$2, a7
00386C|cmpi.w|#$43, d0
003870|bne.b|$3876
003872|moveq|#$1, d0
003874|bra.b|$3878
003876|clr.w|d0
003878|unlk|a6
00387A|rts|
00387C|link.w|a6, #$0
003880|move.w|$e(a6), -(a7)
003884|move.w|$8(a6), -(a7)
003888|move.l|$a(a6), -(a7)
00388C|moveq|#$42, d0
00388E|move.w|d0, -(a7)
003890|jsr|$3fee.l
003896|lea.l|$a(a7), a7
00389A|move.l|d0, -(a7)
00389C|jsr|$3e6c.l
0038A2|addq.w|#$4, a7
0038A4|unlk|a6
0038A6|rts|
0038A8|link.w|a6, #$ffde
0038AC|movem.l|d7, (a7)
0038B0|move.w|$c(a6), -(a7)
0038B4|move.l|$8(a6), -(a7)
0038B8|moveq|#$3d, d0
0038BA|move.w|d0, -(a7)
0038BC|jsr|$3fee.l
0038C2|addq.w|#$8, a7
0038C4|move.w|d0, d7
0038C6|bge.b|$390e
0038C8|cmpi.w|#$fffd, d7
0038CC|blt.b|$38e2
0038CE|cmpi.w|#$ffff, d7
0038D2|bgt.b|$38e2
0038D4|move.w|d7, -(a7)
0038D6|jsr|$3e00.l
0038DC|addq.w|#$2, a7
0038DE|move.w|d0, d7
0038E0|bra.b|$391c
0038E2|pea.l|-$1e(a6)
0038E6|move.l|$8(a6), -(a7)
0038EA|jsr|$3adc.l
0038F0|addq.w|#$8, a7
0038F2|tst.w|d0
0038F4|blt.b|$391c
0038F6|move.w|$c(a6), -(a7)
0038FA|move.l|$8(a6), -(a7)
0038FE|moveq|#$3d, d0
003900|move.w|d0, -(a7)
003902|jsr|$3fee.l
003908|addq.w|#$8, a7
00390A|move.w|d0, d7
00390C|blt.b|$391c
00390E|moveq|#$46, d0
003910|move.w|d0, -(a7)
003912|move.w|d7, -(a7)
003914|jsr|$3dca.l
00391A|addq.w|#$4, a7
00391C|move.w|d7, d0
00391E|ext.l|d0
003920|move.l|d0, -(a7)
003922|jsr|$3e6c.l
003928|addq.w|#$4, a7
00392A|movem.l|-$22(a6), d7
003930|unlk|a6
003932|rts|
003934|link.w|a6, #$fff0
003938|movem.l|d5-d7/a5, (a7)
00393C|move.w|$8(a6), -(a7)
003940|jsr|$3d70.l
003946|addq.w|#$2, a7
003948|cmpi.w|#$43, d0
00394C|bne.w|$3a22
003950|clr.w|d6
003952|move.b|$4e7f.l, d0
003958|ext.w|d0
00395A|move.w|d0, d7
00395C|move.b|$4e7e.l, d0
003962|ext.w|d0
003964|ext.l|d0
003966|addi.l|#$4e7e, d0
00396C|movea.l|d0, a5
00396E|subq.w|#$1, $e(a6)
003972|blt.w|$3a0a
003976|subq.w|#$1, d7
003978|bge.b|$39e6
00397A|moveq|#$51, d0
00397C|move.b|d0, $4e7e.l
003982|clr.b|$4e7f.l
003988|move.l|#$4e7e, -(a7)
00398E|moveq|#$a, d0
003990|move.w|d0, -(a7)
003992|jsr|$3fee.l
003998|addq.w|#$6, a7
00399A|move.w|d0, d7
00399C|bge.b|$39a6
00399E|move.w|d7, d0
0039A0|ext.l|d0
0039A2|bra.w|$3a40
0039A6|moveq|#$a, d0
0039A8|move.w|d0, -(a7)
0039AA|moveq|#$2, d0
0039AC|move.w|d0, -(a7)
0039AE|moveq|#$3, d0
0039B0|move.w|d0, -(a7)
0039B2|jsr|$3ffe.l
0039B8|addq.w|#$6, a7
0039BA|moveq|#$2, d0
0039BC|move.b|d0, $4e7e.l
0039C2|move.b|$4e7f.l, d0
0039C8|ext.w|d0
0039CA|move.w|d0, d7
0039CC|move.b|$4e7e.l, d0
0039D2|ext.w|d0
0039D4|ext.l|d0
0039D6|addi.l|#$4e7e, d0
0039DC|movea.l|d0, a5
0039DE|movea.w|d7, a0
0039E0|adda.l|a5, a0
0039E2|moveq|#$a, d0
0039E4|move.b|d0, (a0)
0039E6|move.b|(a5)+, d0
0039E8|ext.w|d0
0039EA|move.w|d0, d5
0039EC|cmpi.w|#$1a, d5
0039F0|bne.b|$39f6
0039F2|clr.w|d7
0039F4|bra.b|$3a0a
0039F6|movea.l|$a(a6), a0
0039FA|addq.l|#$1, $a(a6)
0039FE|move.b|d5, (a0)
003A00|addq.w|#$1, d6
003A02|cmpi.w|#$a, d5
003A06|bne.w|$396e
003A0A|move.l|a5, d0
003A0C|subi.l|#$4e7e, d0
003A12|move.b|d0, $4e7e.l
003A18|move.b|d7, $4e7f.l
003A1E|move.w|d6, d0
003A20|bra.b|$3a4a
003A22|move.l|$a(a6), -(a7)
003A26|move.w|$e(a6), d0
003A2A|ext.l|d0
003A2C|move.l|d0, -(a7)
003A2E|move.w|$8(a6), -(a7)
003A32|moveq|#$3f, d0
003A34|move.w|d0, -(a7)
003A36|jsr|$3fee.l
003A3C|lea.l|$c(a7), a7
003A40|move.l|d0, -(a7)
003A42|jsr|$3e6c.l
003A48|addq.w|#$4, a7
003A4A|movem.l|-$10(a6), d5-d7/a5
003A50|unlk|a6
003A52|rts|
003A54|link.w|a6, #$fff8
003A58|movem.l|d7/a5, (a7)
003A5C|movea.l|$8(a6), a5
003A60|move.b|(a5)+, d0
003A62|ext.w|d0
003A64|ext.l|d0
003A66|move.l|d0, d7
003A68|cmpi.b|#$3a, (a5)
003A6C|beq.b|$3a72
003A6E|clr.w|d0
003A70|bra.b|$3ad2
003A72|subi.l|#$61, d7
003A78|move.l|d7, d0
003A7A|cmpi.l|#$18, d0
003A80|bcs.b|$3a92
003A82|addi.l|#$20, d7
003A88|move.l|d7, d0
003A8A|cmpi.l|#$18, d0
003A90|bcc.b|$3a6e
003A92|move.w|d7, d0
003A94|move.w|d0, $4ed6.l
003A9A|move.w|d7, d0
003A9C|moveq|#$1, d1
003A9E|lsl.l|d0, d1
003AA0|move.l|d1, d7
003AA2|tst.l|$4ed2.l
003AA8|bne.b|$3aca
003AAA|moveq|#$19, d0
003AAC|move.w|d0, -(a7)
003AAE|jsr|$3fee.l
003AB4|addq.w|#$2, a7
003AB6|move.w|d0, -(a7)
003AB8|moveq|#$e, d0
003ABA|move.w|d0, -(a7)
003ABC|jsr|$3fee.l
003AC2|addq.w|#$4, a7
003AC4|move.l|d0, $4ed2.l
003ACA|move.l|d7, d0
003ACC|and.l|$4ed2.l, d0
003AD2|movem.l|-$8(a6), d7/a5
003AD8|unlk|a6
003ADA|rts|
003ADC|link.w|a6, #$fff4
003AE0|movem.l|d6-d7/a5, (a7)
003AE4|movea.l|$c(a6), a5
003AE8|movea.l|#$4ed8, a1
003AEE|movea.l|a5, a0
003AF0|move.w|#$1e, d0
003AF4|bra.b|$3afc
003AF6|move.b|(a1), (a0)
003AF8|addq.w|#$1, a0
003AFA|addq.w|#$1, a1
003AFC|dbra|d0, $3af6
003B00|move.l|#$4ef6, -(a7)
003B06|moveq|#$1a, d0
003B08|move.w|d0, -(a7)
003B0A|jsr|$3fee.l
003B10|addq.w|#$6, a7
003B12|clr.w|d6
003B14|moveq|#$7f, d0
003B16|move.w|d0, -(a7)
003B18|move.l|$8(a6), -(a7)
003B1C|moveq|#$4e, d0
003B1E|move.w|d0, -(a7)
003B20|jsr|$3fee.l
003B26|addq.w|#$8, a7
003B28|move.w|d0, d7
003B2A|bge.w|$3c06
003B2E|tst.w|d6
003B30|bne.b|$3b98
003B32|move.l|$8(a6), -(a7)
003B36|jsr|$3a54.l
003B3C|addq.w|#$4, a7
003B3E|tst.w|d0
003B40|bne.b|$3b56
003B42|moveq|#$19, d0
003B44|move.w|d0, -(a7)
003B46|jsr|$3fee.l
003B4C|addq.w|#$2, a7
003B4E|move.w|d0, $4ed6.l
003B54|blt.b|$3b98
003B56|move.w|$4ed6.l, -(a7)
003B5C|moveq|#$9, d0
003B5E|move.w|d0, -(a7)
003B60|jsr|$3ffe.l
003B66|addq.w|#$4, a7
003B68|tst.l|d0
003B6A|ble.b|$3b98
003B6C|move.w|$4ed6.l, d0
003B72|addi.w|#$61, d0
003B76|move.b|d0, $4b44.l
003B7C|move.w|#$ff, -(a7)
003B80|move.l|#$4b44, -(a7)
003B86|moveq|#$4e, d0
003B88|move.w|d0, -(a7)
003B8A|jsr|$3fee.l
003B90|addq.w|#$8, a7
003B92|addq.w|#$1, d6
003B94|bra.w|$3b14
003B98|move.l|$8(a6), -(a7)
003B9C|jsr|$3a54.l
003BA2|addq.w|#$4, a7
003BA4|tst.w|d0
003BA6|beq.b|$3bb8
003BA8|movea.l|$8(a6), a0
003BAC|cmpi.b|#$5c, $2(a0)
003BB2|bne.b|$3bb8
003BB4|addq.l|#$2, $8(a6)
003BB8|movea.l|$8(a6), a0
003BBC|cmpi.b|#$5c, (a0)
003BC0|beq.b|$3bcc
003BC2|movea.l|$8(a6), a0
003BC6|cmpi.b|#$2e, (a0)
003BCA|bne.b|$3bf6
003BCC|movea.l|$8(a6), a0
003BD0|tst.b|$1(a0)
003BD4|beq.b|$3bec
003BD6|movea.l|$8(a6), a0
003BDA|cmpi.b|#$2e, $1(a0)
003BE0|bne.b|$3bf6
003BE2|movea.l|$8(a6), a0
003BE6|tst.b|$2(a0)
003BEA|bne.b|$3bf6
003BEC|moveq|#$10, d0
003BEE|move.w|d0, $4(a5)
003BF2|clr.w|d0
003BF4|bra.b|$3c6c
003BF6|move.w|d7, d0
003BF8|ext.l|d0
003BFA|move.l|d0, -(a7)
003BFC|jsr|$3e6c.l
003C02|addq.w|#$4, a7
003C04|bra.b|$3c6c
003C06|move.b|$4f0b.l, d0
003C0C|ext.w|d0
003C0E|move.w|d0, $4(a5)
003C12|move.l|$4f10.l, $e(a5)
003C1A|move.l|$4f0c.l, -(a7)
003C20|jsr|$3e8e.l
003C26|addq.w|#$4, a7
003C28|move.l|d0, $1a(a5)
003C2C|move.l|d0, $16(a5)
003C30|move.l|d0, $12(a5)
003C34|move.b|$4f0a.l, d1
003C3A|ext.w|d1
003C3C|andi.w|#$ff, d1
003C40|move.b|$4f09.l, d0
003C46|ext.w|d0
003C48|lsl.w|#$8, d0
003C4A|add.w|d1, d0
003C4C|move.w|d0, (a5)
003C4E|move.b|$4f06.l, d1
003C54|ext.w|d1
003C56|andi.w|#$ff, d1
003C5A|move.b|$4f05.l, d0
003C60|ext.w|d0
003C62|lsl.w|#$8, d0
003C64|add.w|d1, d0
003C66|move.w|d0, $2(a5)
003C6A|move.w|d7, d0
003C6C|movem.l|-$c(a6), d6-d7/a5
003C72|unlk|a6
003C74|rts|
003C76|link.w|a6, #$fff6
003C7A|pea.l|-$a(a6)
003C7E|jsr|$4514.l
003C84|addq.w|#$4, a7
003C86|tst.l|$8(a6)
003C8A|beq.b|$3c94
003C8C|movea.l|$8(a6), a0
003C90|move.l|-$a(a6), (a0)
003C94|move.l|-$a(a6), d0
003C98|unlk|a6
003C9A|rts|
003C9C|link.w|a6, #$0
003CA0|move.l|$8(a6), -(a7)
003CA4|moveq|#$41, d0
003CA6|move.w|d0, -(a7)
003CA8|jsr|$3fee.l
003CAE|addq.w|#$6, a7
003CB0|move.l|d0, -(a7)
003CB2|jsr|$3e6c.l
003CB8|addq.w|#$4, a7
003CBA|unlk|a6
003CBC|rts|
003CBE|link.w|a6, #$fff8
003CC2|movem.l|d6-d7, (a7)
003CC6|movea.l|$c(a6), a0
003CCA|move.l|$4(a0), -(a7)
003CCE|jsr|$3f8a.l
003CD4|addq.w|#$4, a7
003CD6|movea.l|$c(a6), a0
003CDA|move.l|d0, $4(a0)
003CDE|clr.w|-(a7)
003CE0|move.l|$8(a6), -(a7)
003CE4|moveq|#$3d, d0
003CE6|move.w|d0, -(a7)
003CE8|jsr|$3fee.l
003CEE|addq.w|#$8, a7
003CF0|move.w|d0, d7
003CF2|moveq|#$1, d0
003CF4|move.w|d0, -(a7)
003CF6|move.l|$c(a6), d0
003CFA|move.l|d0, -(a7)
003CFC|move.w|#$4, d0
003D00|ext.l|d0
003D02|add.l|d0, (a7)
003D04|move.l|(a7)+, d0
003D06|move.l|d0, -(a7)
003D08|move.w|d7, -(a7)
003D0A|moveq|#$57, d0
003D0C|move.w|d0, -(a7)
003D0E|jsr|$3fee.l
003D14|lea.l|$a(a7), a7
003D18|move.w|d0, d6
003D1A|move.w|d7, -(a7)
003D1C|moveq|#$3e, d0
003D1E|move.w|d0, -(a7)
003D20|jsr|$3fee.l
003D26|addq.w|#$4, a7
003D28|move.w|d6, d0
003D2A|ext.l|d0
003D2C|move.l|d0, -(a7)
003D2E|jsr|$3e6c.l
003D34|addq.w|#$4, a7
003D36|movem.l|-$8(a6), d6-d7
003D3C|unlk|a6
003D3E|rts|
003D40|link.w|a6, #$0
003D44|move.l|$a(a6), -(a7)
003D48|move.w|$e(a6), d0
003D4C|ext.l|d0
003D4E|move.l|d0, -(a7)
003D50|move.w|$8(a6), -(a7)
003D54|moveq|#$40, d0
003D56|move.w|d0, -(a7)
003D58|jsr|$3fee.l
003D5E|lea.l|$c(a7), a7
003D62|move.l|d0, -(a7)
003D64|jsr|$3e6c.l
003D6A|addq.w|#$4, a7
003D6C|unlk|a6
003D6E|rts|
003D70|link.w|a6, #$fff8
003D74|movem.l|d7/a5, (a7)
003D78|move.w|$8(a6), d7
003D7C|move.w|d7, d0
003D7E|addq.w|#$3, d0
003D80|cmpi.w|#$2, d0
003D84|bhi.b|$3da2
003D86|lsl.w|#$2, d0
003D88|movea.w|d0, a0
003D8A|adda.l|#$46e2, a0
003D90|movea.l|(a0), a0
003D92|jmp|(a0)
003D94|bra.b|$3dc0
003D96|moveq|#$50, d0
003D98|bra.b|$3dc0
003D9A|moveq|#$41, d0
003D9C|bra.b|$3dc0
003D9E|moveq|#$43, d0
003DA0|bra.b|$3dc0
003DA2|tst.w|d7
003DA4|blt.b|$3db4
003DA6|movea.l|$4b4c.l, a5
003DAC|subq.w|#$1, d7
003DAE|blt.b|$3db8
003DB0|tst.b|(a5)+
003DB2|bne.b|$3dac
003DB4|moveq|#$ff, d0
003DB6|bra.b|$3dc0
003DB8|tst.b|(a5)
003DBA|beq.b|$3db4
003DBC|move.b|(a5), d0
003DBE|ext.w|d0
003DC0|movem.l|-$8(a6), d7/a5
003DC6|unlk|a6
003DC8|rts|
003DCA|link.w|a6, #$fff8
003DCE|movem.l|d7/a5, (a7)
003DD2|move.w|$8(a6), d7
003DD6|tst.w|d7
003DD8|blt.b|$3de8
003DDA|movea.l|$4b4c.l, a5
003DE0|subq.w|#$1, d7
003DE2|blt.b|$3dec
003DE4|tst.b|(a5)+
003DE6|bne.b|$3de0
003DE8|moveq|#$ff, d0
003DEA|bra.b|$3df6
003DEC|tst.b|(a5)
003DEE|beq.b|$3de8
003DF0|move.w|$a(a6), d0
003DF4|move.b|d0, (a5)
003DF6|movem.l|-$8(a6), d7/a5
003DFC|unlk|a6
003DFE|rts|
003E00|link.w|a6, #$fff8
003E04|movem.l|d7/a5, (a7)
003E08|move.w|$8(a6), d7
003E0C|move.w|d7, d0
003E0E|addq.w|#$3, d0
003E10|cmpi.w|#$2, d0
003E14|bhi.b|$3e60
003E16|lsl.w|#$2, d0
003E18|movea.w|d0, a0
003E1A|adda.l|#$46ee, a0
003E20|movea.l|(a0), a0
003E22|jmp|(a0)
003E24|movea.l|$4b4c.l, a5
003E2A|move.b|(a5), d1
003E2C|ext.w|d1
003E2E|move.w|d7, d0
003E30|cmp.w|d1, d0
003E32|beq.b|$3e40
003E34|tst.b|(a5)
003E36|bne.b|$3e3c
003E38|moveq|#$dd, d0
003E3A|bra.b|$3e62
003E3C|addq.l|#$1, a5
003E3E|bra.b|$3e2a
003E40|move.l|a5, d0
003E42|sub.l|$4b4c.l, d0
003E48|move.w|d0, -(a7)
003E4A|jsr|$37a2.l
003E50|addq.w|#$2, a7
003E52|bra.b|$3e62
003E54|moveq|#$43, d7
003E56|bra.b|$3e24
003E58|moveq|#$41, d7
003E5A|bra.b|$3e24
003E5C|moveq|#$50, d7
003E5E|bra.b|$3e24
003E60|moveq|#$db, d0
003E62|movem.l|-$8(a6), d7/a5
003E68|unlk|a6
003E6A|rts|
003E6C|link.w|a6, #$0
003E70|tst.l|$8(a6)
003E74|bge.b|$3e86
003E76|move.l|$8(a6), d0
003E7A|neg.l|d0
003E7C|move.w|d0, $471e.l
003E82|moveq|#$ff, d0
003E84|bra.b|$3e8a
003E86|move.l|$8(a6), d0
003E8A|unlk|a6
003E8C|rts|
003E8E|link.w|a6, #$fff0
003E92|movem.l|d3/d5-d7, (a7)
003E96|move.l|$8(a6), d0
003E9A|andi.l|#$ffff, d0
003EA0|move.w|d0, d7
003EA2|move.w|d7, d0
003EA4|andi.w|#$fe00, d0
003EA8|lsr.w|#$8, d0
003EAA|lsr.w|#$1, d0
003EAC|addi.w|#$a, d0
003EB0|move.w|d0, d6
003EB2|move.l|#$1e13380, -(a7)
003EB8|clr.l|d0
003EBA|move.w|d6, d0
003EBC|move.l|d0, -(a7)
003EBE|jsr|$4132.l
003EC4|addq.w|#$8, a7
003EC6|move.l|d0, d5
003EC8|move.w|d7, d0
003ECA|andi.w|#$1e0, d0
003ECE|lsr.w|#$5, d0
003ED0|addi.w|#$ffff, d0
003ED4|swap|d0
003ED6|clr.w|d0
003ED8|swap|d0
003EDA|lsl.l|#$2, d0
003EDC|movea.l|d0, a0
003EDE|adda.l|#$4b6e, a0
003EE4|move.l|(a0), d0
003EE6|add.l|d0, d5
003EE8|move.l|#$15180, -(a7)
003EEE|addq.w|#$1, d6
003EF0|move.w|d6, d1
003EF2|lsr.w|#$2, d1
003EF4|move.w|d7, d0
003EF6|andi.w|#$1f, d0
003EFA|add.w|d1, d0
003EFC|addi.w|#$ffff, d0
003F00|swap|d0
003F02|clr.w|d0
003F04|swap|d0
003F06|move.l|d0, -(a7)
003F08|jsr|$4132.l
003F0E|addq.w|#$8, a7
003F10|add.l|d0, d5
003F12|addq.w|#$1, d6
003F14|move.w|d6, d0
003F16|andi.w|#$3, d0
003F1A|bne.b|$3f30
003F1C|move.w|d7, d0
003F1E|andi.w|#$1e0, d0
003F22|lsr.w|#$5, d0
003F24|cmpi.w|#$2, d0
003F28|bls.b|$3f30
003F2A|addi.l|#$15180, d5
003F30|move.l|$8(a6), d0
003F34|asr.l|#$8, d0
003F36|asr.l|#$8, d0
003F38|andi.l|#$ffff, d0
003F3E|move.w|d0, d7
003F40|move.w|d7, d0
003F42|andi.w|#$1f, d0
003F46|lsl.w|#$1, d0
003F48|move.w|d7, d3
003F4A|andi.w|#$7e0, d3
003F4E|lsr.w|#$5, d3
003F50|mulu.w|#$3c, d3
003F54|add.w|d0, d3
003F56|move.l|#$e10, -(a7)
003F5C|move.w|d7, d0
003F5E|andi.w|#$f800, d0
003F62|lsr.w|#$8, d0
003F64|lsr.w|#$3, d0
003F66|swap|d0
003F68|clr.w|d0
003F6A|swap|d0
003F6C|move.l|d0, -(a7)
003F6E|jsr|$4132.l
003F74|addq.w|#$8, a7
003F76|move.w|d3, -(a7)
003F78|clr.w|-(a7)
003F7A|add.l|(a7)+, d0
003F7C|add.l|d0, d5
003F7E|move.l|d5, d0
003F80|movem.l|-$10(a6), d3/d5-d7
003F86|unlk|a6
003F88|rts|
003F8A|link.w|a6, #$fff8
003F8E|movem.l|d7/a5, (a7)
003F92|pea.l|$8(a6)
003F96|jsr|$21d2.l
003F9C|addq.w|#$4, a7
003F9E|movea.l|d0, a5
003FA0|move.w|(a5), d2
003FA2|asr.w|#$1, d2
003FA4|move.w|$2(a5), d1
003FA8|lsl.w|#$5, d1
003FAA|move.w|$4(a5), d0
003FAE|lsl.w|#$8, d0
003FB0|lsl.w|#$3, d0
003FB2|add.w|d1, d0
003FB4|add.w|d2, d0
003FB6|ext.l|d0
003FB8|move.l|d0, d7
003FBA|moveq|#$10, d0
003FBC|move.l|d7, d1
003FBE|lsl.l|d0, d1
003FC0|move.l|d1, d7
003FC2|addq.w|#$1, $8(a5)
003FC6|move.w|$8(a5), d1
003FCA|lsl.w|#$5, d1
003FCC|move.w|$a(a5), d0
003FD0|subi.w|#$50, d0
003FD4|lsl.w|#$8, d0
003FD6|lsl.w|#$1, d0
003FD8|add.w|d1, d0
003FDA|add.w|$6(a5), d0
003FDE|ext.l|d0
003FE0|add.l|d0, d7
003FE2|move.l|d7, d0
003FE4|movem.l|-$8(a6), d7/a5
003FEA|unlk|a6
003FEC|rts|
003FEE|move.l|(a7)+, $4f22.l
003FF4|trap|#$1
003FF6|movea.l|$4f22.l, a0
003FFC|jmp|(a0)
003FFE|move.l|(a7)+, $4f26.l
004004|trap|#$d
004006|movea.l|$4f26.l, a0
00400C|jmp|(a0)
00400E|movea.l|$8(a7), a1
004012|bra.b|$4018
004014|lea.l|$8(a7), a1
004018|movem.l|d2-d3, -(a7)
00401C|move.l|$c(a7), d1
004020|bpl.b|$4024
004022|neg.l|d1
004024|move.l|(a1), d2
004026|bpl.b|$402a
004028|neg.l|d2
00402A|lea.l|$4034(pc), a0
00402E|jmp|$40be.l
004034|tst.b|$c(a7)
004038|bpl.b|$4046
00403A|tst.l|d1
00403C|beq.b|$4040
00403E|addq.l|#$1, d0
004040|tst.b|(a1)
004042|bmi.b|$404c
004044|bra.b|$404a
004046|tst.b|(a1)
004048|bpl.b|$404c
00404A|neg.l|d0
00404C|movem.l|(a7)+, d2-d3
004050|rts|
004052|movea.l|$8(a7), a0
004056|move.l|(a0), d1
004058|bra.b|$405e
00405A|move.l|$8(a7), d1
00405E|movem.l|d2-d4, -(a7)
004062|move.l|d1, d4
004064|bpl.b|$4068
004066|neg.l|d1
004068|move.l|$10(a7), d2
00406C|bpl.b|$4072
00406E|neg.l|d2
004070|not.l|d4
004072|lea.l|$407c(pc), a0
004076|jmp|$40e8.l
00407C|tst.l|d4
00407E|bpl.b|$4082
004080|neg.l|d0
004082|movem.l|(a7)+, d2-d4
004086|rts|
004088|movea.l|$8(a7), a1
00408C|bra.b|$4092
00408E|lea.l|$8(a7), a1
004092|movem.l|d2-d3, -(a7)
004096|move.l|(a1), d2
004098|bpl.b|$409c
00409A|neg.l|d2
00409C|move.l|$c(a7), d1
0040A0|lea.l|$40aa(pc), a0
0040A4|jmp|$40be.l
0040AA|move.l|d1, d0
0040AC|beq.b|$40b8
0040AE|tst.b|$c(a7)
0040B2|bpl.b|$40b8
0040B4|sub.l|d0, d2
0040B6|move.l|d2, d0
0040B8|movem.l|(a7)+, d2-d3
0040BC|rts|
0040BE|moveq|#$ff, d0
0040C0|tst.l|d2
0040C2|bne.b|$40ca
0040C4|moveq|#$0, d0
0040C6|jmp|(a0)
0040C8|lsr.l|#$1, d0
0040CA|lsl.l|#$1, d2
0040CC|bcc.b|$40c8
0040CE|roxr.l|#$1, d2
0040D0|cmp.l|d2, d1
0040D2|bcs.b|$40dc
0040D4|sub.l|d2, d1
0040D6|lsl.l|#$1, d0
0040D8|bcc.b|$40ce
0040DA|bra.b|$40e4
0040DC|ori.b|#$10, ccr
0040E0|roxl.l|#$1, d0
0040E2|bcc.b|$40ce
0040E4|not.l|d0
0040E6|jmp|(a0)
0040E8|move.w|d1, d0
0040EA|mulu.w|d2, d0
0040EC|move.l|d1, d3
0040EE|swap|d3
0040F0|mulu.w|d2, d3
0040F2|swap|d3
0040F4|clr.w|d3
0040F6|add.l|d3, d0
0040F8|move.l|d2, d3
0040FA|swap|d3
0040FC|mulu.w|d1, d3
0040FE|swap|d3
004100|clr.w|d3
004102|add.l|d3, d0
004104|jmp|(a0)
004106|movea.l|$8(a7), a1
00410A|bra.b|$4110
00410C|lea.l|$8(a7), a1
004110|movem.l|d2-d3, -(a7)
004114|move.l|$c(a7), d1
004118|move.l|(a1), d2
00411A|lea.l|$4124(pc), a0
00411E|jmp|$40be.l
004124|movem.l|(a7)+, d2-d3
004128|rts|
00412A|movea.l|$8(a7), a0
00412E|move.l|(a0), d1
004130|bra.b|$4136
004132|move.l|$8(a7), d1
004136|movem.l|d2-d3, -(a7)
00413A|move.l|$c(a7), d2
00413E|lea.l|$4148(pc), a0
004142|jmp|$40e8.l
004148|movem.l|(a7)+, d2-d3
00414C|rts|
00414E|movea.l|$8(a7), a1
004152|bra.b|$4158
004154|lea.l|$8(a7), a1
004158|movem.l|d2-d3, -(a7)
00415C|move.l|(a1), d2
00415E|move.l|$c(a7), d1
004162|lea.l|$416c(pc), a0
004166|jmp|$40be.l
00416C|move.l|d1, d0
00416E|movem.l|(a7)+, d2-d3
004172|rts|
004174|link.w|a6, #$fff0
004178|movem.l|d5-d7/a5, (a7)
00417C|movea.l|$8(a6), a5
004180|clr.w|d5
004182|clr.w|d7
004184|move.b|(a5), d0
004186|ext.w|d0
004188|move.w|d0, d6
00418A|cmpi.w|#$20, d0
00418E|beq.b|$4196
004190|cmpi.w|#$9, d6
004194|bne.b|$419a
004196|addq.l|#$1, a5
004198|bra.b|$4184
00419A|cmpi.w|#$2d, d6
00419E|bne.b|$41a4
0041A0|moveq|#$1, d5
0041A2|bra.b|$41aa
0041A4|cmpi.w|#$2b, d6
0041A8|bne.b|$41ac
0041AA|addq.l|#$1, a5
0041AC|move.b|(a5)+, d0
0041AE|ext.w|d0
0041B0|move.w|d0, d6
0041B2|cmpi.w|#$30, d0
0041B6|blt.b|$41d0
0041B8|cmpi.w|#$39, d6
0041BC|bgt.b|$41d0
0041BE|move.w|d6, d1
0041C0|subi.w|#$30, d1
0041C4|move.w|d7, d0
0041C6|muls.w|#$a, d0
0041CA|sub.w|d1, d0
0041CC|move.w|d0, d7
0041CE|bra.b|$41ac
0041D0|tst.w|d5
0041D2|bne.b|$41da
0041D4|move.w|d7, d0
0041D6|neg.w|d0
0041D8|move.w|d0, d7
0041DA|move.w|d7, d0
0041DC|movem.l|-$10(a6), d5-d7/a5
0041E2|unlk|a6
0041E4|rts|
0041E6|link.w|a6, #$fff0
0041EA|movem.l|d7/a3-a5, (a7)
0041EE|move.l|$8(a6), d7
0041F2|addq.l|#$8, d7
0041F4|cmpi.l|#$ffffe0, d7
0041FA|bhi.w|$4282
0041FE|cmpi.l|#$800, d7
004204|bcc.b|$420c
004206|move.l|#$800, d7
00420C|move.l|d7, -(a7)
00420E|jsr|$4592.l
004214|addq.w|#$4, a7
004216|movea.l|d0, a5
004218|cmpi.l|#$ffffffff, d0
00421E|beq.b|$4282
004220|tst.l|$4bc4.l
004226|bne.b|$423a
004228|movea.l|a5, a3
00422A|move.l|a3, d0
00422C|move.l|d0, $4ba6.l
004232|move.l|d0, $4ba2.l
004238|bra.b|$4262
00423A|move.l|$4bc4.l, d0
004240|cmp.l|a5, d0
004242|bne.b|$424e
004244|subq.l|#$8, a5
004246|addq.l|#$8, d7
004248|movea.l|$4(a5), a3
00424C|bra.b|$4262
00424E|movea.l|$4bc4.l, a4
004254|subq.l|#$8, a4
004256|movea.l|a4, a0
004258|move.l|$4(a0), d0
00425C|movea.l|d0, a3
00425E|move.l|a5, $4(a4)
004262|move.l|d7, d0
004264|subq.l|#$8, d0
004266|ori.w|#$1, d0
00426A|move.l|d0, (a5)
00426C|move.l|d7, d0
00426E|add.l|a5, d0
004270|move.l|d0, $4bc4.l
004276|movea.l|d0, a4
004278|subq.l|#$8, a4
00427A|movea.l|a4, a0
00427C|clr.l|(a0)
00427E|move.l|a3, $4(a4)
004282|movem.l|-$10(a6), d7/a3-a5
004288|unlk|a6
00428A|rts|
00428C|link.w|a6, #$fff0
004290|movem.l|d6-d7/a4-a5, (a7)
004294|clr.l|d7
004296|move.l|$8(a6), d0
00429A|addq.l|#$6, d0
00429C|subq.l|#$1, d0
00429E|andi.w|#$fffe, d0
0042A2|move.l|d0, d6
0042A4|cmp.l|$8(a6), d6
0042A8|bcc.b|$42b0
0042AA|clr.l|d0
0042AC|bra.w|$437e
0042B0|suba.l|a4, a4
0042B2|movea.l|$4ba2.l, a5
0042B8|move.l|a5, d0
0042BA|beq.b|$4338
0042BC|move.l|(a5), d0
0042BE|move.l|d0, d7
0042C0|andi.l|#$1, d0
0042C6|beq.b|$431a
0042C8|move.l|a4, d0
0042CA|beq.b|$42da
0042CC|move.l|d7, d0
0042CE|andi.w|#$fffe, d0
0042D2|add.l|d0, (a4)
0042D4|move.l|(a4), d0
0042D6|move.l|d0, d7
0042D8|movea.l|a4, a5
0042DA|movea.l|a5, a4
0042DC|cmp.l|d7, d6
0042DE|bcc.b|$431c
0042E0|sub.l|d6, d7
0042E2|move.l|d7, d0
0042E4|cmpi.l|#$4, d0
0042EA|bcc.b|$42f6
0042EC|move.l|(a5), d0
0042EE|andi.w|#$fffe, d0
0042F2|move.l|d0, (a5)
0042F4|bra.b|$430a
0042F6|move.l|d6, (a5)
0042F8|move.l|d6, d0
0042FA|add.l|a5, d0
0042FC|move.l|d0, $4ba2.l
004302|movea.l|$4ba2.l, a0
004308|move.l|d7, (a0)
00430A|move.l|a5, d0
00430C|move.l|d0, -(a7)
00430E|move.w|#$4, d0
004312|ext.l|d0
004314|add.l|d0, (a7)
004316|move.l|(a7)+, d0
004318|bra.b|$437e
00431A|suba.l|a4, a4
00431C|tst.l|d7
00431E|beq.b|$432c
004320|move.l|d7, d0
004322|andi.w|#$fffe, d0
004326|add.l|a5, d0
004328|movea.l|d0, a5
00432A|bra.b|$4330
00432C|movea.l|$4(a5), a5
004330|cmpa.l|$4ba2.l, a5
004336|bne.b|$42bc
004338|move.l|a4, d0
00433A|beq.b|$4342
00433C|move.l|a4, $4ba2.l
004342|addq.w|#$1, $4baa.l
004348|move.w|$4baa.l, d0
00434E|cmpi.w|#$2, d0
004352|bcs.b|$435e
004354|subq.w|#$1, $4baa.l
00435A|bra.w|$42aa
00435E|move.l|d6, -(a7)
004360|jsr|$41e6.l
004366|addq.w|#$4, a7
004368|move.l|$8(a6), -(a7)
00436C|jsr|$428c.l
004372|addq.w|#$4, a7
004374|movea.l|d0, a5
004376|subq.w|#$1, $4baa.l
00437C|move.l|a5, d0
00437E|movem.l|-$10(a6), d6-d7/a4-a5
004384|unlk|a6
004386|rts|
004388|link.w|a6, #$0
00438C|clr.l|d0
00438E|move.w|$8(a6), d0
004392|move.l|d0, -(a7)
004394|jsr|$428c.l
00439A|addq.w|#$4, a7
00439C|unlk|a6
00439E|rts|
0043A0|link.w|a6, #$fff8
0043A4|movem.l|d7/a5, (a7)
0043A8|move.l|$8(a6), d0
0043AC|move.l|d0, -(a7)
0043AE|move.w|#$4, d0
0043B2|ext.l|d0
0043B4|sub.l|d0, (a7)
0043B6|move.l|(a7)+, d0
0043B8|movea.l|d0, a5
0043BA|tst.l|(a5)
0043BC|bne.b|$43f6
0043BE|clr.w|d7
0043C0|movea.w|d7, a0
0043C2|adda.l|#$4bac, a0
0043C8|tst.b|(a0)
0043CA|beq.b|$43f0
0043CC|move.w|d7, d0
0043CE|addq.w|#$1, d7
0043D0|movea.w|d0, a0
0043D2|adda.l|#$4bac, a0
0043D8|move.b|(a0), d0
0043DA|ext.w|d0
0043DC|move.w|d0, -(a7)
0043DE|moveq|#$2, d0
0043E0|move.w|d0, -(a7)
0043E2|moveq|#$3, d0
0043E4|move.w|d0, -(a7)
0043E6|jsr|$3ffe.l
0043EC|addq.w|#$6, a7
0043EE|bra.b|$43c0
0043F0|jsr|$364a.l
0043F6|ori.l|#$1, (a5)
0043FC|movem.l|-$8(a6), d7/a5
004402|unlk|a6
004404|rts|
004406|link.w|a6, #$fff4
00440A|movem.l|d6-d7/a5, (a7)
00440E|movea.l|$8(a6), a5
004412|tst.b|(a5)
004414|beq.b|$441a
004416|addq.l|#$1, a5
004418|bra.b|$4412
00441A|move.b|$4bc8.l, d0
004420|ext.w|d0
004422|movea.l|#$46fa, a0
004428|move.w|#$5, d1
00442C|bra.b|$4430
00442E|addq.w|#$4, a0
004430|cmp.w|(a0)+, d0
004432|dbeq|d1, $442e
004436|movea.l|(a0), a0
004438|jmp|(a0)
00443A|bra.b|$4498
00443C|move.b|$4bc8.l, d0
004442|ext.w|d0
004444|move.b|d0, -(a5)
004446|moveq|#$41, d0
004448|move.b|d0, $4bc8.l
00444E|bra.b|$4498
004450|move.b|$4bc8.l, d0
004456|ext.w|d0
004458|move.b|d0, -(a5)
00445A|moveq|#$21, d0
00445C|bra.b|$4448
00445E|addq.b|#$1, $4bc8.l
004464|move.b|$4bc8.l, d0
00446A|ext.w|d0
00446C|move.b|d0, -(a5)
00446E|addq.b|#$1, $4bc8.l
004474|bra.b|$4498
004476|moveq|#$40, d0
004478|move.b|d0, $4bc8.l
00447E|bra.b|$4496
004480|moveq|#$61, d0
004482|move.b|d0, $4bc8.l
004488|move.b|$4bc8.l, d0
00448E|ext.w|d0
004490|addq.b|#$1, $4bc8.l
004496|move.b|d0, -(a5)
004498|jsr|$4562.l
00449E|move.w|d0, d6
0044A0|moveq|#$5, d7
0044A2|move.w|d6, d0
0044A4|ext.l|d0
0044A6|divs.w|#$a, d0
0044AA|swap|d0
0044AC|addi.w|#$30, d0
0044B0|move.b|d0, -(a5)
0044B2|move.w|d6, d0
0044B4|ext.l|d0
0044B6|divs.w|#$a, d0
0044BA|move.w|d0, d6
0044BC|subq.w|#$1, d7
0044BE|bne.b|$44a2
0044C0|move.l|$8(a6), d0
0044C4|movem.l|-$c(a6), d6-d7/a5
0044CA|unlk|a6
0044CC|rts|
0044CE|link.w|a6, #$fff8
0044D2|movem.l|d7/a5, (a7)
0044D6|movea.l|$8(a6), a5
0044DA|addq.w|#$1, $c(a5)
0044DE|ble.b|$44ec
0044E0|move.l|a5, -(a7)
0044E2|movea.l|$e(a5), a0
0044E6|jsr|(a0)
0044E8|addq.w|#$4, a7
0044EA|bra.b|$44f4
0044EC|movea.l|(a5), a0
0044EE|addq.l|#$1, (a5)
0044F0|clr.w|d0
0044F2|move.b|(a0), d0
0044F4|move.w|d0, d7
0044F6|cmpi.w|#$d, d0
0044FA|bne.b|$4508
0044FC|move.b|$16(a5), d0
004500|ext.w|d0
004502|andi.w|#$8, d0
004506|bne.b|$44da
004508|move.w|d7, d0
00450A|movem.l|-$8(a6), d7/a5
004510|unlk|a6
004512|rts|
004514|link.w|a6, #$fffc
004518|movem.l|a5, (a7)
00451C|movea.l|$8(a6), a5
004520|moveq|#$2c, d0
004522|move.w|d0, -(a7)
004524|jsr|$3fee.l
00452A|addq.w|#$2, a7
00452C|lsl.l|#$8, d0
00452E|lsl.l|#$8, d0
004530|move.l|d0, (a5)
004532|moveq|#$2a, d0
004534|move.w|d0, -(a7)
004536|jsr|$3fee.l
00453C|addq.w|#$2, a7
00453E|add.l|d0, (a5)
004540|move.l|(a5), -(a7)
004542|jsr|$3e8e.l
004548|addq.w|#$4, a7
00454A|move.l|d0, (a5)
00454C|clr.w|$4(a5)
004550|clr.w|$6(a5)
004554|clr.w|$8(a5)
004558|movem.l|-$4(a6), a5
00455E|unlk|a6
004560|rts|
004562|link.w|a6, #$0
004566|tst.w|$4bca.l
00456C|beq.b|$4576
00456E|move.w|$4bca.l, d0
004574|bra.b|$458e
004576|moveq|#$11, d0
004578|move.w|d0, -(a7)
00457A|jsr|$4600.l
004580|addq.w|#$2, a7
004582|andi.l|#$7fff, d0
004588|move.w|d0, $4bca.l
00458E|unlk|a6
004590|rts|
004592|link.w|a6, #$fff8
004596|movem.l|d6-d7, (a7)
00459A|move.l|$8(a6), d7
00459E|tst.l|d7
0045A0|bge.b|$45aa
0045A2|move.l|#$ffffffff, d0
0045A8|bra.b|$45de
0045AA|tst.l|d7
0045AC|bne.b|$45b6
0045AE|move.l|$ffffff04.l, d0
0045B4|bra.b|$45de
0045B6|addq.l|#$1, d7
0045B8|move.l|d7, d0
0045BA|andi.w|#$fffe, d0
0045BE|move.l|d0, d7
0045C0|move.l|d7, -(a7)
0045C2|moveq|#$48, d0
0045C4|move.w|d0, -(a7)
0045C6|jsr|$3fee.l
0045CC|addq.w|#$6, a7
0045CE|move.l|d0, d6
0045D0|beq.b|$45a2
0045D2|move.l|d7, d0
0045D4|add.l|d6, d0
0045D6|move.l|d0, $ffffff04.l
0045DC|move.l|d6, d0
0045DE|movem.l|-$8(a6), d6-d7
0045E4|unlk|a6
0045E6|rts|
0045E8|link.w|a6, #$0
0045EC|move.w|$8(a6), d0
0045F0|ext.l|d0
0045F2|move.l|d0, -(a7)
0045F4|jsr|$4592.l
0045FA|addq.w|#$4, a7
0045FC|unlk|a6
0045FE|rts|
004600|move.l|(a7)+, $4f2a.l
004606|trap|#$e
004608|movea.l|$4f2a.l, a0
00460E|jmp|(a0)