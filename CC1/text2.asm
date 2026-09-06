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
000046|move.l|a3, $d42a.l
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
000068|move.l|#$a6ca, (a1)+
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
00009A|adda.l|$cf7e.l, a1
0000A0|move.l|d1, $cf7e.l
0000A6|movea.l|a1, a7
0000A8|move.l|a1, $4(a5)
0000AC|move.l|a5, -(a7)
0000AE|move.l|a0, $a686.l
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
0000DA|jsr|$8ec4.l
0000E0|moveq|#$2, d0
0000E2|move.w|d0, (a7)
0000E4|clr.w|-(a7)
0000E6|jsr|$8ec4.l
0000EC|move.w|d0, (a7)
0000EE|jsr|$8f1c.l
0000F4|addq.w|#$4, a7
0000F6|suba.w|a6, a6
0000F8|jsr|$110.l
0000FE|adda.w|#$a, a7
000102|move.w|d0, -(a7)
000104|jsr|$8d7e.l
00010A|move.w|#$4c, -(a7)
00010E|trap|#$1
000110|link.w|a6, #$0
000114|move.l|#$a6ce, $d2ac.l
00011E|cmpi.w|#$4, $8(a6)
000124|bge.b|$12c
000126|jsr|$204.l
00012C|movea.l|$a(a6), a0
000130|move.l|$4(a0), -(a7)
000134|jsr|$79f0.l
00013A|addq.w|#$4, a7
00013C|move.l|#$a6d2, -(a7)
000142|movea.l|$a(a6), a0
000146|move.l|$8(a0), -(a7)
00014A|jsr|$8564.l
000150|addq.w|#$8, a7
000152|move.l|d0, $d554.l
000158|bne.b|$184
00015A|movea.l|$a(a6), a0
00015E|move.l|$8(a0), -(a7)
000162|move.l|#$a6d5, -(a7)
000168|move.l|#$d3c0, -(a7)
00016E|jsr|$8028.l
000174|lea.l|$c(a7), a7
000178|moveq|#$1, d0
00017A|move.w|d0, -(a7)
00017C|jsr|$8d7e.l
000182|addq.w|#$2, a7
000184|move.l|#$a6e7, -(a7)
00018A|movea.l|$a(a6), a0
00018E|move.l|$c(a0), -(a7)
000192|jsr|$8564.l
000198|addq.w|#$8, a7
00019A|move.l|d0, $d558.l
0001A0|bne.b|$1cc
0001A2|movea.l|$a(a6), a0
0001A6|move.l|$c(a0), -(a7)
0001AA|move.l|#$a6ea, -(a7)
0001B0|move.l|#$d3c0, -(a7)
0001B6|jsr|$8028.l
0001BC|lea.l|$c(a7), a7
0001C0|moveq|#$1, d0
0001C2|move.w|d0, -(a7)
0001C4|jsr|$8d7e.l
0001CA|addq.w|#$2, a7
0001CC|move.w|#$2710, $d7f0.l
0001D4|moveq|#$ff, d0
0001D6|move.w|d0, $d292.l
0001DC|jsr|$22c.l
0001E2|tst.w|$d2aa.l
0001E8|beq.b|$1f6
0001EA|moveq|#$1, d0
0001EC|move.w|d0, -(a7)
0001EE|jsr|$8d7e.l
0001F4|addq.w|#$2, a7
0001F6|clr.w|-(a7)
0001F8|jsr|$8d7e.l
0001FE|addq.w|#$2, a7
000200|unlk|a6
000202|rts|
000204|link.w|a6, #$0
000208|move.l|#$a6fe, -(a7)
00020E|move.l|#$d3c0, -(a7)
000214|jsr|$8028.l
00021A|addq.w|#$8, a7
00021C|moveq|#$1, d0
00021E|move.w|d0, -(a7)
000220|jsr|$8d7e.l
000226|addq.w|#$2, a7
000228|unlk|a6
00022A|rts|
00022C|link.w|a6, #$ffe2
000230|movem.l|d3-d7/a3/a5, (a7)
000234|jsr|$5ac6.l
00023A|jsr|$74da.l
000240|move.w|d0, d6
000242|move.w|d6, d0
000244|addq.w|#$1, d0
000246|cmpi.w|#$1c, d0
00024A|bhi.w|$5d8
00024E|lsl.w|#$2, d0
000250|movea.w|d0, a0
000252|adda.l|#$a074, a0
000258|movea.l|(a0), a0
00025A|jmp|(a0)
00025C|bra.b|$23a
00025E|jsr|$757e.l
000264|move.w|d0, $d5dc.l
00026A|bra.b|$23a
00026C|moveq|#$1b, d0
00026E|move.w|d0, -(a7)
000270|jsr|$74f0.l
000276|addq.w|#$2, a7
000278|jsr|$74da.l
00027E|move.w|d0, -(a7)
000280|jsr|$76dc.l
000286|addq.w|#$2, a7
000288|bra.b|$23a
00028A|moveq|#$40, d0
00028C|move.w|d0, -(a7)
00028E|move.l|#$d59c, -(a7)
000294|jsr|$7680.l
00029A|addq.w|#$6, a7
00029C|move.w|d6, -(a7)
00029E|jsr|$74f0.l
0002A4|addq.w|#$2, a7
0002A6|move.l|#$d59c, -(a7)
0002AC|jsr|$76b2.l
0002B2|addq.w|#$4, a7
0002B4|bra.b|$23a
0002B6|moveq|#$40, d0
0002B8|move.w|d0, -(a7)
0002BA|move.l|#$d55c, -(a7)
0002C0|jsr|$7680.l
0002C6|addq.w|#$6, a7
0002C8|bra.w|$23a
0002CC|move.w|#$80, -(a7)
0002D0|move.l|#$d5de, -(a7)
0002D6|jsr|$7680.l
0002DC|addq.w|#$6, a7
0002DE|move.w|d6, -(a7)
0002E0|jsr|$74f0.l
0002E6|addq.w|#$2, a7
0002E8|move.l|#$d5de, -(a7)
0002EE|bra.b|$2ac
0002F0|move.w|d6, -(a7)
0002F2|jsr|$74f0.l
0002F8|addq.w|#$2, a7
0002FA|move.w|#$80, -(a7)
0002FE|move.l|#$d5de, -(a7)
000304|jsr|$7680.l
00030A|addq.w|#$6, a7
00030C|move.l|#$d5de, -(a7)
000312|jsr|$76b2.l
000318|addq.w|#$4, a7
00031A|jsr|$757e.l
000320|move.w|d0, -(a7)
000322|jsr|$75a6.l
000328|bra.w|$286
00032C|move.w|d6, -(a7)
00032E|jsr|$74f0.l
000334|addq.w|#$2, a7
000336|bra.b|$31a
000338|jsr|$757e.l
00033E|move.w|d0, -(a7)
000340|jsr|$4fe4.l
000346|bra.w|$286
00034A|jsr|$74da.l
000350|move.w|d0, -(a7)
000352|jsr|$7642.l
000358|bra.w|$286
00035C|jsr|$4f16.l
000362|bra.w|$23a
000366|moveq|#$7, d0
000368|move.w|d0, -(a7)
00036A|jsr|$74f0.l
000370|addq.w|#$2, a7
000372|jsr|$4eb8.l
000378|bra.w|$23a
00037C|moveq|#$14, d0
00037E|move.w|d0, -(a7)
000380|jsr|$74f0.l
000386|addq.w|#$2, a7
000388|jsr|$74da.l
00038E|move.w|d0, -(a7)
000390|jsr|$74f0.l
000396|bra.w|$286
00039A|jsr|$4ede.l
0003A0|moveq|#$8, d0
0003A2|bra.b|$38e
0003A4|clr.w|-(a7)
0003A6|jsr|$470c.l
0003AC|move.l|d0, -(a7)
0003AE|jsr|$918.l
0003B4|addq.w|#$6, a7
0003B6|movea.l|d0, a5
0003B8|clr.w|-(a7)
0003BA|clr.w|-(a7)
0003BC|clr.w|-(a7)
0003BE|move.l|a5, -(a7)
0003C0|jsr|$6de.l
0003C6|lea.l|$a(a7), a7
0003CA|bra.w|$23a
0003CE|jsr|$74da.l
0003D4|move.w|d0, -(a7)
0003D6|jsr|$5ace.l
0003DC|bra.w|$286
0003E0|jsr|$470c.l
0003E6|movea.l|d0, a5
0003E8|move.b|$2(a5), d0
0003EC|ext.w|d0
0003EE|move.w|d0, d3
0003F0|moveq|#$8, d0
0003F2|move.w|d0, -(a7)
0003F4|move.l|$12(a5), -(a7)
0003F8|jsr|$918.l
0003FE|addq.w|#$6, a7
000400|movea.l|d0, a5
000402|move.w|d3, -(a7)
000404|move.l|a5, -(a7)
000406|jsr|$5b06.l
00040C|bra.w|$2c6
000410|jsr|$757e.l
000416|move.w|d0, -$2(a6)
00041A|moveq|#$9, d0
00041C|move.w|d0, -(a7)
00041E|jsr|$470c.l
000424|move.l|d0, -(a7)
000426|jsr|$918.l
00042C|addq.w|#$6, a7
00042E|movea.l|d0, a5
000430|move.w|-$2(a6), -(a7)
000434|cmpi.w|#$15, d6
000438|bne.b|$440
00043A|moveq|#$1, d0
00043C|move.w|d0, -(a7)
00043E|bra.b|$442
000440|clr.w|-(a7)
000442|moveq|#$9, d0
000444|move.w|d0, -(a7)
000446|bra.w|$3be
00044A|moveq|#$6, d0
00044C|move.w|d0, -(a7)
00044E|jsr|$470c.l
000454|move.l|d0, -(a7)
000456|jsr|$918.l
00045C|addq.w|#$6, a7
00045E|movea.l|d0, a5
000460|clr.w|-(a7)
000462|clr.w|-(a7)
000464|moveq|#$6, d0
000466|bra.b|$444
000468|cmpi.w|#$a, $d764.l
000470|blt.b|$480
000472|move.l|#$a719, -(a7)
000478|jsr|$784c.l
00047E|addq.w|#$4, a7
000480|move.w|$d764.l, d0
000486|addq.w|#$1, $d764.l
00048C|ext.l|d0
00048E|lsl.l|#$1, d0
000490|movea.l|d0, a3
000492|adda.l|#$d766, a3
000498|jsr|$762e.l
00049E|move.w|d0, d4
0004A0|move.w|d0, (a3)
0004A2|moveq|#$7, d0
0004A4|move.w|d0, -(a7)
0004A6|jsr|$470c.l
0004AC|move.l|d0, -(a7)
0004AE|jsr|$918.l
0004B4|addq.w|#$6, a7
0004B6|movea.l|d0, a5
0004B8|clr.w|-(a7)
0004BA|clr.w|-(a7)
0004BC|moveq|#$7, d0
0004BE|move.w|d0, -(a7)
0004C0|move.l|a5, -(a7)
0004C2|jsr|$6de.l
0004C8|lea.l|$a(a7), a7
0004CC|move.w|d4, -(a7)
0004CE|bra.w|$340
0004D2|tst.w|$d764.l
0004D8|bgt.b|$4e8
0004DA|move.l|#$a729, -(a7)
0004E0|jsr|$79b6.l
0004E6|addq.w|#$4, a7
0004E8|subq.w|#$1, $d764.l
0004EE|move.w|$d764.l, d0
0004F4|ext.l|d0
0004F6|lsl.l|#$1, d0
0004F8|movea.l|d0, a0
0004FA|adda.l|#$d766, a0
000500|move.w|(a0), -(a7)
000502|jsr|$608.l
000508|addq.w|#$2, a7
00050A|jsr|$757e.l
000510|move.w|d0, d5
000512|jsr|$757e.l
000518|move.w|d0, d4
00051A|tst.w|d4
00051C|beq.b|$59c
00051E|move.w|d4, d0
000520|lsl.w|#$2, d0
000522|move.w|d0, -(a7)
000524|jsr|$7ccc.l
00052A|addq.w|#$2, a7
00052C|move.l|d0, $d77a.l
000532|tst.l|$d77a.l
000538|bne.b|$548
00053A|move.l|#$a73a, -(a7)
000540|jsr|$784c.l
000546|addq.w|#$4, a7
000548|clr.w|d7
00054A|cmp.w|d7, d4
00054C|ble.b|$580
00054E|move.w|d7, d0
000550|ext.l|d0
000552|lsl.l|#$2, d0
000554|movea.l|d0, a3
000556|adda.l|$d77a.l, a3
00055C|jsr|$757e.l
000562|move.w|d0, (a3)
000564|move.w|d7, d0
000566|ext.l|d0
000568|lsl.l|#$2, d0
00056A|movea.l|d0, a3
00056C|adda.l|$d77a.l, a3
000572|jsr|$757e.l
000578|move.w|d0, $2(a3)
00057C|addq.w|#$1, d7
00057E|bra.b|$54a
000580|move.l|#$5f4, -(a7)
000586|moveq|#$4, d0
000588|move.w|d0, -(a7)
00058A|move.w|d4, -(a7)
00058C|move.l|$d77a.l, -(a7)
000592|jsr|$7d4a.l
000598|lea.l|$c(a7), a7
00059C|move.w|d4, -(a7)
00059E|move.w|d5, -(a7)
0005A0|jsr|$502a.l
0005A6|addq.w|#$4, a7
0005A8|tst.w|d4
0005AA|beq.w|$23a
0005AE|move.l|$d77a.l, -(a7)
0005B4|jsr|$7ce4.l
0005BA|bra.w|$2b2
0005BE|move.w|d6, -(a7)
0005C0|jsr|$74f0.l
0005C6|addq.w|#$2, a7
0005C8|bra.b|$5ea
0005CA|move.l|#$a749, -(a7)
0005D0|jsr|$784c.l
0005D6|addq.w|#$4, a7
0005D8|move.w|d6, -(a7)
0005DA|move.l|#$a758, -(a7)
0005E0|jsr|$79b6.l
0005E6|bra.w|$2c6
0005EA|movem.l|-$1e(a6), d3-d7/a3/a5
0005F0|unlk|a6
0005F2|rts|
0005F4|link.w|a6, #$0
0005F8|movea.l|$c(a6), a1
0005FC|movea.l|$8(a6), a0
000600|move.w|(a0), d0
000602|sub.w|(a1), d0
000604|unlk|a6
000606|rts|
000608|link.w|a6, #$0
00060C|moveq|#$2, d0
00060E|move.w|d0, -(a7)
000610|jsr|$74f0.l
000616|addq.w|#$2, a7
000618|move.w|$8(a6), -(a7)
00061C|jsr|$75a6.l
000622|addq.w|#$2, a7
000624|unlk|a6
000626|rts|
000628|link.w|a6, #$fff0
00062C|movem.l|d6-d7/a4-a5, (a7)
000630|clr.w|d6
000632|movea.l|$8(a6), a4
000636|move.b|(a4)+, d0
000638|ext.w|d0
00063A|move.w|d0, d7
00063C|beq.b|$642
00063E|add.w|d7, d6
000640|bra.b|$636
000642|andi.w|#$3f, d6
000646|move.w|d6, d1
000648|ext.l|d1
00064A|lsl.l|#$2, d1
00064C|movea.l|d1, a0
00064E|adda.l|#$d664, a0
000654|move.l|(a0), d0
000656|movea.l|d0, a5
000658|move.l|a5, d0
00065A|beq.b|$674
00065C|pea.l|$4(a5)
000660|move.l|$8(a6), -(a7)
000664|jsr|$7f92.l
00066A|addq.w|#$8, a7
00066C|tst.w|d0
00066E|beq.b|$6d2
000670|movea.l|(a5), a5
000672|bra.b|$658
000674|move.l|$8(a6), -(a7)
000678|jsr|$7fec.l
00067E|addq.w|#$4, a7
000680|addq.w|#$5, d0
000682|move.w|d0, -(a7)
000684|jsr|$7ccc.l
00068A|addq.w|#$2, a7
00068C|movea.l|d0, a5
00068E|move.l|a5, d0
000690|bne.b|$6a0
000692|move.l|#$a776, -(a7)
000698|jsr|$79da.l
00069E|addq.w|#$4, a7
0006A0|move.w|d6, d1
0006A2|ext.l|d1
0006A4|lsl.l|#$2, d1
0006A6|movea.l|d1, a0
0006A8|adda.l|#$d664, a0
0006AE|move.l|(a0), d0
0006B0|move.l|d0, (a5)
0006B2|move.w|d6, d0
0006B4|ext.l|d0
0006B6|lsl.l|#$2, d0
0006B8|movea.l|d0, a0
0006BA|adda.l|#$d664, a0
0006C0|move.l|a5, (a0)
0006C2|move.l|$8(a6), -(a7)
0006C6|pea.l|$4(a5)
0006CA|jsr|$7fca.l
0006D0|addq.w|#$8, a7
0006D2|move.l|a5, d0
0006D4|movem.l|-$10(a6), d6-d7/a4-a5
0006DA|unlk|a6
0006DC|rts|
0006DE|link.w|a6, #$fff8
0006E2|movem.l|d7/a5, (a7)
0006E6|move.w|$e(a6), d7
0006EA|movea.l|$8(a6), a5
0006EE|move.l|#$4a8e, -(a7)
0006F4|move.l|a5, -(a7)
0006F6|jsr|$4840.l
0006FC|addq.w|#$8, a7
0006FE|cmpi.w|#$9, $c(a6)
000704|beq.b|$752
000706|moveq|#$12, d7
000708|cmpi.w|#$7, $c(a6)
00070E|bne.b|$718
000710|moveq|#$f, d7
000712|moveq|#$2, d0
000714|move.w|d0, $c(a6)
000718|cmpi.w|#$6, $c(a6)
00071E|bne.b|$752
000720|move.b|$2(a5), d0
000724|ext.w|d0
000726|muls.w|#$a, d0
00072A|movea.l|d0, a0
00072C|adda.l|#$d1c8, a0
000732|move.b|(a0), d0
000734|ext.w|d0
000736|move.w|d0, d7
000738|move.b|$2(a5), d0
00073C|ext.w|d0
00073E|muls.w|#$a, d0
000742|movea.l|d0, a0
000744|adda.l|#$d1c9, a0
00074A|move.b|(a0), d0
00074C|ext.w|d0
00074E|move.w|d0, $c(a6)
000752|move.w|$d7de.l, $d7e2.l
00075C|move.w|$d7e4.l, $d77e.l
000766|clr.w|$d780.l
00076C|clr.w|$d784.l
000772|move.w|d7, -(a7)
000774|move.w|$c(a6), -(a7)
000778|pea.l|$8(a6)
00077C|jsr|$7d6.l
000782|addq.w|#$8, a7
000784|tst.w|d0
000786|beq.b|$7a4
000788|movea.l|$8(a6), a5
00078C|move.w|$10(a6), -(a7)
000790|move.w|d7, -(a7)
000792|move.w|$c(a6), -(a7)
000796|move.l|a5, -(a7)
000798|jsr|$1f92.l
00079E|lea.l|$a(a7), a7
0007A2|bra.b|$7b0
0007A4|move.l|$8(a6), -(a7)
0007A8|jsr|$7ba.l
0007AE|addq.w|#$4, a7
0007B0|movem.l|-$8(a6), d7/a5
0007B6|unlk|a6
0007B8|rts|
0007BA|link.w|a6, #$0
0007BE|movea.l|$8(a6), a0
0007C2|move.w|(a0), -(a7)
0007C4|move.l|#$a77e, -(a7)
0007CA|jsr|$79b6.l
0007D0|addq.w|#$6, a7
0007D2|unlk|a6
0007D4|rts|
0007D6|link.w|a6, #$ffe8
0007DA|movem.l|d7/a5, (a7)
0007DE|movea.l|$8(a6), a0
0007E2|move.l|(a0), d0
0007E4|movea.l|d0, a5
0007E6|moveq|#$1, d0
0007E8|move.w|d0, -$2(a6)
0007EC|move.w|$d77e.l, -$4(a6)
0007F4|move.w|$d780.l, -$6(a6)
0007FC|move.w|$d784.l, -$8(a6)
000804|move.w|$e(a6), -(a7)
000808|move.w|$c(a6), -(a7)
00080C|move.l|a5, -(a7)
00080E|jsr|$2f40.l
000814|addq.w|#$8, a7
000816|tst.w|d0
000818|bne.b|$81e
00081A|clr.w|-$2(a6)
00081E|move.w|-$8(a6), d0
000822|cmp.w|$d784.l, d0
000828|bge.w|$8d0
00082C|move.w|$10(a5), -$a(a6)
000832|move.b|$f(a5), -$c(a6)
000838|move.b|$2(a5), d0
00083C|ext.w|d0
00083E|move.w|d0, -$e(a6)
000842|move.w|$8(a5), -$10(a6)
000848|move.w|-$8(a6), d7
00084C|cmp.w|$d784.l, d7
000852|bge.b|$8d0
000854|move.w|-$4(a6), $d77e.l
00085C|clr.w|$d780.l
000862|move.w|d7, d1
000864|ext.l|d1
000866|lsl.l|#$2, d1
000868|movea.l|d1, a0
00086A|adda.l|#$d786, a0
000870|move.l|(a0), d0
000872|movea.l|d0, a5
000874|moveq|#$12, d0
000876|move.w|d0, -(a7)
000878|clr.w|-(a7)
00087A|move.l|a5, -(a7)
00087C|jsr|$2f40.l
000882|addq.w|#$8, a7
000884|tst.w|d0
000886|bne.b|$88c
000888|clr.w|-$2(a6)
00088C|move.w|$10(a5), d0
000890|or.w|d0, -$a(a6)
000894|move.w|-$10(a6), -(a7)
000898|move.w|-$e(a6), -(a7)
00089C|move.l|a5, -(a7)
00089E|moveq|#$3d, d0
0008A0|move.w|d0, -(a7)
0008A2|jsr|$1d88.l
0008A8|lea.l|$a(a7), a7
0008AC|movea.l|d0, a5
0008AE|move.w|-$a(a6), $10(a5)
0008B4|move.b|-$c(a6), $f(a5)
0008BA|movea.l|$8(a6), a0
0008BE|move.l|(a0), d0
0008C0|move.l|d0, $16(a5)
0008C4|movea.l|$8(a6), a0
0008C8|move.l|a5, (a0)
0008CA|addq.w|#$1, d7
0008CC|bra.w|$84c
0008D0|move.w|$d7e2.l, d0
0008D6|cmp.w|$d7e0.l, d0
0008DC|ble.b|$8e8
0008DE|move.w|$d7e2.l, $d7e0.l
0008E8|move.w|$10(a5), d0
0008EC|or.w|d0, $d782.l
0008F2|move.w|-$4(a6), $d77e.l
0008FA|move.w|-$6(a6), $d780.l
000902|move.w|-$8(a6), $d784.l
00090A|move.w|-$2(a6), d0
00090E|movem.l|-$18(a6), d7/a5
000914|unlk|a6
000916|rts|
000918|link.w|a6, #$fffc
00091C|movem.l|a5, (a7)
000920|movea.l|$8(a6), a5
000924|clr.l|-(a7)
000926|move.w|$c(a6), -(a7)
00092A|move.l|a5, -(a7)
00092C|jsr|$978.l
000932|lea.l|$a(a7), a7
000936|movea.l|d0, a5
000938|move.l|#$6cd8, -(a7)
00093E|move.l|a5, -(a7)
000940|jsr|$4840.l
000946|addq.w|#$8, a7
000948|move.l|#$118a, -(a7)
00094E|move.l|a5, -(a7)
000950|jsr|$4840.l
000956|addq.w|#$8, a7
000958|clr.l|-(a7)
00095A|move.w|$c(a6), -(a7)
00095E|move.l|a5, -(a7)
000960|jsr|$198e.l
000966|lea.l|$a(a7), a7
00096A|movea.l|d0, a5
00096C|move.l|a5, d0
00096E|movem.l|-$4(a6), a5
000974|unlk|a6
000976|rts|
000978|link.w|a6, #$ffdc
00097C|movem.l|d3-d7/a3-a5, (a7)
000980|movea.l|$8(a6), a5
000984|move.w|$c(a6), d7
000988|cmpi.w|#$8, d7
00098C|beq.b|$99a
00098E|cmpi.w|#$6, d7
000992|beq.b|$99a
000994|cmpi.w|#$7, d7
000998|bne.b|$99c
00099A|moveq|#$2, d7
00099C|move.l|a5, -(a7)
00099E|jsr|$1298.l
0009A4|addq.w|#$4, a7
0009A6|movea.l|d0, a5
0009A8|move.w|(a5), d4
0009AA|cmpi.w|#$14, d4
0009AE|blt.w|$1058
0009B2|movea.l|$12(a5), a4
0009B6|suba.l|a3, a3
0009B8|cmpi.w|#$43, d4
0009BC|beq.b|$9c2
0009BE|movea.l|$16(a5), a3
0009C2|move.b|$2(a5), d0
0009C6|ext.w|d0
0009C8|move.w|d0, d3
0009CA|move.l|a4, -(a7)
0009CC|move.w|d4, -(a7)
0009CE|jsr|$11ea.l
0009D4|addq.w|#$6, a7
0009D6|tst.w|d0
0009D8|beq.b|$a14
0009DA|move.w|$8(a4), -(a7)
0009DE|move.b|$2(a4), d0
0009E2|ext.w|d0
0009E4|move.w|d0, -(a7)
0009E6|move.l|a4, -(a7)
0009E8|moveq|#$3d, d0
0009EA|move.w|d0, -(a7)
0009EC|jsr|$1d88.l
0009F2|lea.l|$a(a7), a7
0009F6|movea.l|d0, a4
0009F8|move.l|a5, $16(a4)
0009FC|movea.l|$12(a4), a0
000A00|move.l|$12(a0), -(a7)
000A04|jsr|$1d14.l
000A0A|addq.w|#$4, a7
000A0C|move.l|d0, $12(a5)
000A10|movea.l|a4, a5
000A12|bra.b|$99c
000A14|move.l|a3, -(a7)
000A16|move.w|d4, -(a7)
000A18|jsr|$11ea.l
000A1E|addq.w|#$6, a7
000A20|tst.w|d0
000A22|beq.b|$a60
000A24|move.w|$8(a3), -(a7)
000A28|move.b|$2(a3), d0
000A2C|ext.w|d0
000A2E|move.w|d0, -(a7)
000A30|move.l|a3, -(a7)
000A32|moveq|#$3d, d0
000A34|move.w|d0, -(a7)
000A36|jsr|$1d88.l
000A3C|lea.l|$a(a7), a7
000A40|movea.l|d0, a3
000A42|move.l|a5, $16(a3)
000A46|movea.l|$12(a3), a0
000A4A|move.l|$12(a0), -(a7)
000A4E|jsr|$1d14.l
000A54|addq.w|#$4, a7
000A56|move.l|d0, $16(a5)
000A5A|movea.l|a3, a5
000A5C|bra.w|$99c
000A60|move.w|d4, d0
000A62|subi.w|#$14, d0
000A66|cmpi.w|#$37, d0
000A6A|bhi.w|$104c
000A6E|lsl.w|#$2, d0
000A70|movea.w|d0, a0
000A72|adda.l|#$a0e8, a0
000A78|movea.l|(a0), a0
000A7A|jmp|(a0)
000A7C|bra.w|$104c
000A80|move.l|a5, -(a7)
000A82|moveq|#$2, d0
000A84|move.w|d0, -(a7)
000A86|move.l|a4, -(a7)
000A88|jsr|$978.l
000A8E|lea.l|$a(a7), a7
000A92|move.l|d0, $12(a5)
000A96|move.l|a5, -(a7)
000A98|moveq|#$2, d0
000A9A|bra.w|$103a
000A9E|move.w|d7, -(a7)
000AA0|move.l|a5, -(a7)
000AA2|jsr|$64d0.l
000AA8|addq.w|#$6, a7
000AAA|movea.l|d0, a5
000AAC|bra.w|$104c
000AB0|move.l|a5, -(a7)
000AB2|move.w|d7, -(a7)
000AB4|move.l|a4, -(a7)
000AB6|jsr|$978.l
000ABC|lea.l|$a(a7), a7
000AC0|move.l|d0, $12(a5)
000AC4|bra.w|$104c
000AC8|move.l|a5, -(a7)
000ACA|moveq|#$9, d0
000ACC|move.w|d0, -(a7)
000ACE|move.l|a4, -(a7)
000AD0|jsr|$978.l
000AD6|lea.l|$a(a7), a7
000ADA|move.l|d0, $12(a5)
000ADE|cmpi.w|#$38, (a3)
000AE2|beq.b|$af2
000AE4|move.l|#$a78e, -(a7)
000AEA|jsr|$79b6.l
000AF0|addq.w|#$4, a7
000AF2|move.l|a3, -(a7)
000AF4|move.w|d7, -(a7)
000AF6|move.l|$12(a3), -(a7)
000AFA|jsr|$978.l
000B00|lea.l|$a(a7), a7
000B04|move.l|d0, $12(a3)
000B08|move.l|a3, -(a7)
000B0A|move.w|d7, -(a7)
000B0C|move.l|$16(a3), -(a7)
000B10|jsr|$978.l
000B16|lea.l|$a(a7), a7
000B1A|move.l|d0, $16(a3)
000B1E|bra.w|$104c
000B22|move.l|#$a795, -(a7)
000B28|jsr|$77e4.l
000B2E|addq.w|#$4, a7
000B30|moveq|#$3d, d0
000B32|move.w|d0, (a5)
000B34|move.l|a4, -(a7)
000B36|jsr|$1e8e.l
000B3C|addq.w|#$4, a7
000B3E|tst.w|d0
000B40|bne.w|$a5a
000B44|cmpi.w|#$3, (a4)
000B48|beq.w|$a5a
000B4C|move.l|a5, -(a7)
000B4E|clr.w|-(a7)
000B50|move.l|a4, -(a7)
000B52|jsr|$978.l
000B58|lea.l|$a(a7), a7
000B5C|move.l|d0, $12(a5)
000B60|move.l|a5, -(a7)
000B62|move.w|d7, -(a7)
000B64|bra.w|$103c
000B68|cmpi.w|#$9, d7
000B6C|beq.b|$b7e
000B6E|move.l|a5, -(a7)
000B70|jsr|$1102.l
000B76|addq.w|#$4, a7
000B78|movea.l|d0, a5
000B7A|bra.w|$99c
000B7E|move.l|a5, -(a7)
000B80|moveq|#$9, d0
000B82|bra.b|$b94
000B84|move.l|a5, -(a7)
000B86|cmpi.w|#$8, $c(a6)
000B8C|bne.b|$b92
000B8E|moveq|#$8, d0
000B90|bra.b|$b94
000B92|moveq|#$2, d0
000B94|move.w|d0, -(a7)
000B96|move.l|a4, -(a7)
000B98|jsr|$978.l
000B9E|lea.l|$a(a7), a7
000BA2|movea.l|d0, a4
000BA4|cmp.w|(a4), d4
000BA6|bne.b|$bbc
000BA8|movea.l|$12(a4), a4
000BAC|move.b|$2(a5), $2(a4)
000BB2|move.w|$8(a5), $8(a4)
000BB8|bra.w|$a10
000BBC|move.l|a4, $12(a5)
000BC0|bra.w|$104c
000BC4|cmpi.w|#$3d, (a4)
000BC8|bne.b|$bf8
000BCA|movea.l|a4, a3
000BCC|move.b|$2(a5), $2(a3)
000BD2|movea.l|$16(a3), a0
000BD6|move.w|(a0), d0
000BD8|cmpi.w|#$3d, d0
000BDC|bne.b|$bea
000BDE|move.b|$2(a5), $2(a3)
000BE4|movea.l|$16(a3), a3
000BE8|bra.b|$bd2
000BEA|move.l|$16(a3), $12(a5)
000BF0|move.l|a5, $16(a3)
000BF4|bra.w|$a10
000BF8|cmpi.w|#$37, (a4)
000BFC|bne.b|$c38
000BFE|movea.l|a4, a3
000C00|move.b|$2(a5), $2(a3)
000C06|movea.l|$16(a3), a3
000C0A|move.b|$2(a5), $2(a3)
000C10|move.l|$12(a3), $12(a5)
000C16|move.l|a5, $12(a3)
000C1A|move.b|$2(a5), d0
000C1E|ext.w|d0
000C20|move.w|d0, -(a7)
000C22|move.l|$16(a3), -(a7)
000C26|move.w|(a5), -(a7)
000C28|jsr|$1d88.l
000C2E|addq.w|#$8, a7
000C30|move.l|d0, $16(a3)
000C34|bra.w|$a10
000C38|move.l|a5, -(a7)
000C3A|moveq|#$2, d0
000C3C|move.w|d0, -(a7)
000C3E|move.l|a4, -(a7)
000C40|jsr|$978.l
000C46|lea.l|$a(a7), a7
000C4A|movea.l|d0, a4
000C4C|move.b|$2(a4), d1
000C50|ext.w|d1
000C52|move.b|$2(a5), d0
000C56|ext.w|d0
000C58|cmp.w|d1, d0
000C5A|bne.w|$bbc
000C5E|move.w|$8(a5), d0
000C62|cmp.w|$8(a4), d0
000C66|bne.w|$bbc
000C6A|bra.w|$a10
000C6E|cmpi.w|#$9, d7
000C72|bne.w|$b6e
000C76|move.l|a5, -(a7)
000C78|moveq|#$9, d0
000C7A|move.w|d0, -(a7)
000C7C|move.l|a4, -(a7)
000C7E|jsr|$978.l
000C84|lea.l|$a(a7), a7
000C88|move.l|d0, $12(a5)
000C8C|move.l|a5, -(a7)
000C8E|moveq|#$9, d0
000C90|bra.w|$103a
000C94|tst.w|d7
000C96|bne.b|$c9a
000C98|subq.w|#$2, (a5)
000C9A|move.l|a5, -(a7)
000C9C|moveq|#$4, d0
000C9E|move.w|d0, -(a7)
000CA0|move.l|a4, -(a7)
000CA2|jsr|$978.l
000CA8|lea.l|$a(a7), a7
000CAC|move.l|d0, $12(a5)
000CB0|movea.w|d3, a0
000CB2|adda.l|#$d268, a0
000CB8|move.b|(a0), d0
000CBA|ext.w|d0
000CBC|andi.w|#$8, d0
000CC0|beq.b|$d26
000CC2|cmpi.w|#$39, d4
000CC6|beq.b|$cce
000CC8|cmpi.w|#$3b, d4
000CCC|bne.b|$cd2
000CCE|moveq|#$1e, d0
000CD0|bra.b|$cd4
000CD2|moveq|#$1f, d0
000CD4|move.w|d0, (a5)
000CD6|cmpi.w|#$3b, d4
000CDA|beq.b|$ce4
000CDC|cmpi.w|#$3c, d4
000CE0|bne.w|$99c
000CE4|move.l|a5, -(a7)
000CE6|jsr|$1d14.l
000CEC|addq.w|#$4, a7
000CEE|move.l|d0, $12(a5)
000CF2|moveq|#$7, d0
000CF4|move.w|d0, -(a7)
000CF6|moveq|#$1, d0
000CF8|move.w|d0, -(a7)
000CFA|jsr|$1c84.l
000D00|addq.w|#$2, a7
000D02|move.l|d0, -(a7)
000D04|moveq|#$42, d0
000D06|move.w|d0, -(a7)
000D08|jsr|$1d88.l
000D0E|addq.w|#$8, a7
000D10|move.l|d0, $16(a5)
000D14|cmpi.w|#$3b, d4
000D18|bne.b|$d1e
000D1A|moveq|#$15, d0
000D1C|bra.b|$d20
000D1E|moveq|#$14, d0
000D20|move.w|d0, (a5)
000D22|bra.w|$99c
000D26|move.l|a5, -(a7)
000D28|moveq|#$5, d0
000D2A|move.w|d0, -(a7)
000D2C|move.l|a3, -(a7)
000D2E|jsr|$1db8.l
000D34|addq.w|#$4, a7
000D36|move.l|d0, -(a7)
000D38|bra.w|$103e
000D3C|move.l|a5, -(a7)
000D3E|cmpi.w|#$8, $c(a6)
000D44|bne.b|$d4a
000D46|moveq|#$8, d0
000D48|bra.b|$d4c
000D4A|moveq|#$4, d0
000D4C|move.w|d0, -(a7)
000D4E|move.l|a4, -(a7)
000D50|jsr|$978.l
000D56|lea.l|$a(a7), a7
000D5A|movea.l|d0, a4
000D5C|cmpi.w|#$32, (a4)
000D60|bra.w|$ba6
000D64|move.l|a5, -(a7)
000D66|cmpi.w|#$8, $c(a6)
000D6C|bne.b|$d72
000D6E|moveq|#$8, d0
000D70|bra.b|$d74
000D72|moveq|#$5, d0
000D74|move.w|d0, -(a7)
000D76|move.l|a4, -(a7)
000D78|jsr|$978.l
000D7E|lea.l|$a(a7), a7
000D82|movea.l|d0, a4
000D84|cmpi.w|#$33, (a4)
000D88|bra.w|$ba6
000D8C|move.l|a5, -(a7)
000D8E|moveq|#$4, d0
000D90|bra.w|$a84
000D94|move.l|a5, -(a7)
000D96|move.w|d4, -(a7)
000D98|jsr|$1162.l
000D9E|addq.w|#$2, a7
000DA0|move.w|d0, -(a7)
000DA2|move.l|a4, -(a7)
000DA4|jsr|$978.l
000DAA|lea.l|$a(a7), a7
000DAE|movea.l|d0, a4
000DB0|move.l|a5, -(a7)
000DB2|moveq|#$5, d0
000DB4|move.w|d0, -(a7)
000DB6|move.l|a3, -(a7)
000DB8|jsr|$978.l
000DBE|lea.l|$a(a7), a7
000DC2|movea.l|d0, a3
000DC4|move.l|a3, -(a7)
000DC6|jsr|$123e.l
000DCC|addq.w|#$4, a7
000DCE|move.w|d0, d5
000DD0|blt.b|$e26
000DD2|tst.w|d5
000DD4|beq.b|$de8
000DD6|movea.w|d3, a0
000DD8|adda.l|#$d268, a0
000DDE|move.b|(a0), d0
000DE0|ext.w|d0
000DE2|andi.w|#$4, d0
000DE6|beq.b|$e26
000DE8|cmpi.w|#$17, d4
000DEC|beq.b|$df4
000DEE|cmpi.w|#$21, d4
000DF2|bne.b|$e06
000DF4|addq.w|#$6, (a5)
000DF6|move.l|a4, $12(a5)
000DFA|move.w|d5, -(a7)
000DFC|jsr|$1c84.l
000E02|addq.w|#$2, a7
000E04|bra.b|$e1e
000E06|addq.w|#$1, (a5)
000E08|move.l|a4, $12(a5)
000E0C|moveq|#$1, d0
000E0E|lsl.l|d5, d0
000E10|subq.l|#$1, d0
000E12|move.l|d0, -(a7)
000E14|move.w|d3, -(a7)
000E16|jsr|$1cdc.l
000E1C|addq.w|#$6, a7
000E1E|move.l|d0, $16(a5)
000E22|bra.w|$99c
000E26|move.l|a4, $12(a5)
000E2A|move.l|a3, $16(a5)
000E2E|bra.w|$104c
000E32|move.l|a5, -(a7)
000E34|move.w|d4, -(a7)
000E36|jsr|$1162.l
000E3C|addq.w|#$2, a7
000E3E|move.w|d0, -(a7)
000E40|move.l|a4, -(a7)
000E42|jsr|$978.l
000E48|lea.l|$a(a7), a7
000E4C|movea.l|d0, a4
000E4E|move.l|a5, -(a7)
000E50|moveq|#$5, d0
000E52|move.w|d0, -(a7)
000E54|move.l|a3, -(a7)
000E56|jsr|$978.l
000E5C|lea.l|$a(a7), a7
000E60|movea.l|d0, a3
000E62|move.l|a3, -(a7)
000E64|move.l|a4, -(a7)
000E66|move.l|a5, -(a7)
000E68|jsr|$1090.l
000E6E|lea.l|$c(a7), a7
000E72|move.l|d0, -$4(a6)
000E76|bne.b|$e94
000E78|cmpi.w|#$16, d4
000E7C|bne.b|$e26
000E7E|move.l|a4, -(a7)
000E80|move.l|a3, -(a7)
000E82|move.l|a5, -(a7)
000E84|jsr|$1090.l
000E8A|lea.l|$c(a7), a7
000E8E|move.l|d0, -$4(a6)
000E92|beq.b|$e26
000E94|movea.l|-$4(a6), a5
000E98|bra.w|$99c
000E9C|move.l|a5, -(a7)
000E9E|cmpi.w|#$8, $c(a6)
000EA4|bne.b|$eaa
000EA6|moveq|#$8, d0
000EA8|bra.b|$eac
000EAA|moveq|#$2, d0
000EAC|move.w|d0, -(a7)
000EAE|move.l|a4, -(a7)
000EB0|jsr|$978.l
000EB6|lea.l|$a(a7), a7
000EBA|movea.l|d0, a4
000EBC|move.l|a5, -(a7)
000EBE|cmpi.w|#$8, $c(a6)
000EC4|bne.b|$eca
000EC6|moveq|#$8, d0
000EC8|bra.b|$ecc
000ECA|moveq|#$5, d0
000ECC|move.w|d0, -(a7)
000ECE|move.l|a3, -(a7)
000ED0|jsr|$978.l
000ED6|lea.l|$a(a7), a7
000EDA|movea.l|d0, a3
000EDC|clr.w|-(a7)
000EDE|move.l|a3, -(a7)
000EE0|jsr|$1f1a.l
000EE6|addq.w|#$6, a7
000EE8|tst.w|d0
000EEA|beq.b|$f08
000EEC|cmpi.w|#$19, d4
000EF0|bne.b|$f00
000EF2|move.b|d3, $2(a3)
000EF6|move.w|$8(a5), $8(a3)
000EFC|bra.w|$a5a
000F00|move.b|d3, $2(a4)
000F04|bra.w|$bb2
000F08|cmpi.w|#$15, d4
000F0C|bne.w|$e26
000F10|cmpi.w|#$1, (a3)
000F14|bne.w|$e26
000F18|move.b|$2(a3), d0
000F1C|ext.w|d0
000F1E|movea.w|d0, a0
000F20|adda.l|#$d268, a0
000F26|move.b|(a0), d0
000F28|ext.w|d0
000F2A|andi.w|#$4, d0
000F2E|beq.b|$f38
000F30|tst.w|$12(a3)
000F34|blt.w|$e26
000F38|subq.w|#$1, (a5)
000F3A|moveq|#$2, d0
000F3C|move.b|d0, $2(a5)
000F40|move.w|$12(a3), d0
000F44|neg.w|d0
000F46|move.w|d0, $12(a3)
000F4A|move.l|a3, -(a7)
000F4C|jsr|$4a8e.l
000F52|addq.w|#$4, a7
000F54|move.l|a4, $12(a5)
000F58|move.l|a3, $16(a5)
000F5C|bra.w|$99c
000F60|move.l|a5, -(a7)
000F62|moveq|#$4, d0
000F64|move.w|d0, -(a7)
000F66|move.l|a4, -(a7)
000F68|jsr|$978.l
000F6E|lea.l|$a(a7), a7
000F72|movea.l|d0, a4
000F74|move.l|a5, -(a7)
000F76|moveq|#$5, d0
000F78|move.w|d0, -(a7)
000F7A|move.l|a3, -(a7)
000F7C|jsr|$978.l
000F82|lea.l|$a(a7), a7
000F86|movea.l|d0, a3
000F88|clr.w|-(a7)
000F8A|move.l|a3, -(a7)
000F8C|jsr|$1f1a.l
000F92|addq.w|#$6, a7
000F94|tst.w|d0
000F96|beq.w|$e26
000F9A|cmpi.w|#$23, d4
000F9E|bne.w|$f00
000FA2|moveq|#$45, d0
000FA4|move.w|d0, (a5)
000FA6|bra.b|$f54
000FA8|cmpi.w|#$9, d7
000FAC|bne.w|$b6e
000FB0|move.l|a4, -(a7)
000FB2|jsr|$1298.l
000FB8|addq.w|#$4, a7
000FBA|movea.l|d0, a4
000FBC|move.l|a3, -(a7)
000FBE|jsr|$1298.l
000FC4|addq.w|#$4, a7
000FC6|movea.l|d0, a3
000FC8|clr.w|-(a7)
000FCA|move.l|a4, -(a7)
000FCC|jsr|$1f1a.l
000FD2|addq.w|#$6, a7
000FD4|move.w|d0, d6
000FD6|bne.b|$fe8
000FD8|clr.w|-(a7)
000FDA|move.l|a3, -(a7)
000FDC|jsr|$1f1a.l
000FE2|addq.w|#$6, a7
000FE4|tst.w|d0
000FE6|beq.b|$101e
000FE8|tst.w|d6
000FEA|beq.b|$100c
000FEC|move.w|d4, d0
000FEE|subi.w|#$28, d0
000FF2|movea.w|d0, a0
000FF4|adda.l|#$d254, a0
000FFA|move.b|(a0), d0
000FFC|ext.w|d0
000FFE|move.w|d0, d4
001000|move.w|d0, (a5)
001002|move.l|a4, -$4(a6)
001006|movea.l|a3, a4
001008|movea.l|-$4(a6), a3
00100C|cmpi.w|#$28, d4
001010|beq.b|$1018
001012|cmpi.w|#$29, d4
001016|bne.b|$101e
001018|move.l|a5, -(a7)
00101A|moveq|#$9, d0
00101C|bra.b|$1022
00101E|move.l|a5, -(a7)
001020|moveq|#$2, d0
001022|move.w|d0, -(a7)
001024|move.l|a4, -(a7)
001026|jsr|$978.l
00102C|lea.l|$a(a7), a7
001030|movea.l|d0, a4
001032|move.l|a4, $12(a5)
001036|move.l|a5, -(a7)
001038|moveq|#$5, d0
00103A|move.w|d0, -(a7)
00103C|move.l|a3, -(a7)
00103E|jsr|$978.l
001044|lea.l|$a(a7), a7
001048|move.l|d0, $16(a5)
00104C|move.l|a5, -(a7)
00104E|jsr|$1298.l
001054|addq.w|#$4, a7
001056|movea.l|d0, a5
001058|move.l|#$4a8e, -(a7)
00105E|move.l|a5, -(a7)
001060|jsr|$4840.l
001066|addq.w|#$8, a7
001068|move.l|$e(a6), -(a7)
00106C|move.w|$c(a6), -(a7)
001070|move.l|a5, -(a7)
001072|jsr|$5e86.l
001078|lea.l|$a(a7), a7
00107C|move.l|d0, -$4(a6)
001080|bne.w|$e94
001084|move.l|a5, d0
001086|movem.l|-$24(a6), d3-d7/a3-a5
00108C|unlk|a6
00108E|rts|
001090|link.w|a6, #$fff0
001094|movem.l|d7/a3-a5, (a7)
001098|movea.l|$8(a6), a5
00109C|movea.l|$c(a6), a4
0010A0|movea.l|$10(a6), a3
0010A4|clr.w|-(a7)
0010A6|move.l|a3, -(a7)
0010A8|jsr|$1f1a.l
0010AE|addq.w|#$6, a7
0010B0|tst.w|d0
0010B2|beq.b|$10d2
0010B4|cmpi.w|#$20, (a5)
0010B8|bne.b|$10c2
0010BA|moveq|#$45, d0
0010BC|move.w|d0, (a5)
0010BE|move.l|a5, d0
0010C0|bra.b|$10f8
0010C2|move.b|$2(a5), $2(a3)
0010C8|move.w|$8(a5), $8(a3)
0010CE|move.l|a3, d0
0010D0|bra.b|$10f8
0010D2|move.l|a3, -(a7)
0010D4|jsr|$123e.l
0010DA|addq.w|#$4, a7
0010DC|move.w|d0, d7
0010DE|blt.b|$10f6
0010E0|addq.w|#$6, (a5)
0010E2|move.l|a4, $12(a5)
0010E6|move.w|d7, -(a7)
0010E8|jsr|$1c84.l
0010EE|addq.w|#$2, a7
0010F0|move.l|d0, $16(a5)
0010F4|bra.b|$10be
0010F6|clr.l|d0
0010F8|movem.l|-$10(a6), d7/a3-a5
0010FE|unlk|a6
001100|rts|
001102|link.w|a6, #$fff8
001106|movem.l|a4-a5, (a7)
00110A|movea.l|$8(a6), a5
00110E|moveq|#$1, d0
001110|move.w|d0, -(a7)
001112|jsr|$1c84.l
001118|addq.w|#$2, a7
00111A|movea.l|d0, a4
00111C|moveq|#$2, d0
00111E|move.w|d0, -(a7)
001120|move.l|a4, -(a7)
001122|moveq|#$38, d0
001124|move.w|d0, -(a7)
001126|jsr|$1d88.l
00112C|addq.w|#$8, a7
00112E|movea.l|d0, a4
001130|clr.w|-(a7)
001132|jsr|$1c84.l
001138|addq.w|#$2, a7
00113A|move.l|d0, $16(a4)
00113E|moveq|#$2, d0
001140|move.w|d0, -(a7)
001142|move.l|a5, -(a7)
001144|moveq|#$37, d0
001146|move.w|d0, -(a7)
001148|jsr|$1d88.l
00114E|addq.w|#$8, a7
001150|movea.l|d0, a5
001152|move.l|a4, $16(a5)
001156|move.l|a5, d0
001158|movem.l|-$8(a6), a4-a5
00115E|unlk|a6
001160|rts|
001162|link.w|a6, #$fffc
001166|movem.l|d7, (a7)
00116A|move.w|$8(a6), d7
00116E|cmpi.w|#$1e, d7
001172|blt.b|$117e
001174|cmpi.w|#$27, d7
001178|bgt.b|$117e
00117A|moveq|#$4, d0
00117C|bra.b|$1180
00117E|moveq|#$2, d0
001180|movem.l|-$4(a6), d7
001186|unlk|a6
001188|rts|
00118A|link.w|a6, #$fff8
00118E|movem.l|a4-a5, (a7)
001192|movea.l|$8(a6), a5
001196|cmpi.w|#$14, (a5)
00119A|beq.b|$11a2
00119C|cmpi.w|#$1e, (a5)
0011A0|bne.b|$11e0
0011A2|movea.l|$16(a5), a4
0011A6|cmpi.w|#$1, (a4)
0011AA|bne.b|$11e0
0011AC|move.b|$2(a4), d0
0011B0|ext.w|d0
0011B2|movea.w|d0, a0
0011B4|adda.l|#$d268, a0
0011BA|move.b|(a0), d0
0011BC|ext.w|d0
0011BE|andi.w|#$4, d0
0011C2|bne.b|$11e0
0011C4|tst.w|$12(a4)
0011C8|bge.b|$11e0
0011CA|addq.w|#$1, (a5)
0011CC|move.w|$12(a4), d0
0011D0|neg.w|d0
0011D2|move.w|d0, $12(a4)
0011D6|move.l|a4, -(a7)
0011D8|jsr|$4a8e.l
0011DE|addq.w|#$4, a7
0011E0|movem.l|-$8(a6), a4-a5
0011E6|unlk|a6
0011E8|rts|
0011EA|link.w|a6, #$fff4
0011EE|movem.l|d6-d7/a5, (a7)
0011F2|move.w|$8(a6), d7
0011F6|movea.l|$a(a6), a5
0011FA|cmpi.w|#$45, d7
0011FE|beq.b|$1210
001200|cmpi.w|#$14, d7
001204|blt.b|$120c
001206|cmpi.w|#$1d, d7
00120A|ble.b|$1210
00120C|clr.w|d0
00120E|bra.b|$1234
001210|move.l|a5, d0
001212|beq.b|$120c
001214|move.w|(a5), d6
001216|cmpi.w|#$45, d6
00121A|beq.b|$1228
00121C|cmpi.w|#$1e, d6
001220|blt.b|$120c
001222|cmpi.w|#$27, d6
001226|bgt.b|$120c
001228|move.w|d7, -(a7)
00122A|move.l|a5, -(a7)
00122C|jsr|$69b8.l
001232|addq.w|#$6, a7
001234|movem.l|-$c(a6), d6-d7/a5
00123A|unlk|a6
00123C|rts|
00123E|link.w|a6, #$fff4
001242|movem.l|d6-d7/a5, (a7)
001246|movea.l|$8(a6), a5
00124A|move.l|a5, -(a7)
00124C|jsr|$1e8e.l
001252|addq.w|#$4, a7
001254|tst.w|d0
001256|bne.b|$125c
001258|moveq|#$ff, d0
00125A|bra.b|$128e
00125C|move.l|a5, -(a7)
00125E|jsr|$1eba.l
001264|addq.w|#$4, a7
001266|move.l|d0, d6
001268|cmpi.l|#$1, d6
00126E|blt.b|$1258
001270|move.l|d6, d1
001272|subq.l|#$1, d1
001274|move.l|d6, d0
001276|and.l|d1, d0
001278|bne.b|$1258
00127A|clr.w|d7
00127C|move.l|d6, d0
00127E|andi.l|#$1, d0
001284|bne.b|$128c
001286|addq.w|#$1, d7
001288|asr.l|#$1, d6
00128A|bra.b|$127c
00128C|move.w|d7, d0
00128E|movem.l|-$c(a6), d6-d7/a5
001294|unlk|a6
001296|rts|
001298|link.w|a6, #$ff46
00129C|movem.l|a3-a5, (a7)
0012A0|movea.l|$8(a6), a5
0012A4|move.w|(a5), -$8(a6)
0012A8|cmpi.w|#$34, -$8(a6)
0012AE|bne.b|$12ca
0012B0|movea.l|$12(a5), a0
0012B4|move.w|(a0), d0
0012B6|cmpi.w|#$3, d0
0012BA|bne.b|$12ca
0012BC|movea.l|$12(a5), a5
0012C0|eori.b|#$80, $12(a5)
0012C6|bra.w|$151a
0012CA|cmpi.w|#$14, -$8(a6)
0012D0|blt.w|$151a
0012D4|move.b|$2(a5), d0
0012D8|ext.w|d0
0012DA|movea.w|d0, a0
0012DC|adda.l|#$d268, a0
0012E2|move.b|(a0), d0
0012E4|ext.w|d0
0012E6|andi.w|#$8, d0
0012EA|bne.w|$151a
0012EE|cmpi.w|#$42, -$8(a6)
0012F4|beq.b|$12fe
0012F6|cmpi.w|#$41, -$8(a6)
0012FC|bne.b|$136c
0012FE|movea.l|$12(a5), a4
001302|move.w|(a4), d0
001304|move.w|d0, -$a(a6)
001308|cmpi.w|#$1, d0
00130C|beq.b|$1316
00130E|cmpi.w|#$2, -$a(a6)
001314|bne.b|$136c
001316|move.l|a4, -(a7)
001318|jsr|$1eba.l
00131E|addq.w|#$4, a7
001320|move.l|d0, -$e(a6)
001324|move.b|$2(a5), d0
001328|ext.w|d0
00132A|movea.w|d0, a0
00132C|adda.l|#$d268, a0
001332|move.b|(a0), d0
001334|ext.w|d0
001336|andi.w|#$1, d0
00133A|beq.b|$134a
00133C|move.l|-$e(a6), -(a7)
001340|jsr|$1cb0.l
001346|addq.w|#$4, a7
001348|bra.b|$1358
00134A|move.w|-$c(a6), d0
00134E|move.w|d0, -(a7)
001350|jsr|$1c84.l
001356|addq.w|#$2, a7
001358|movea.l|d0, a4
00135A|move.b|$2(a5), $2(a4)
001360|move.w|$8(a5), $8(a4)
001366|move.l|a4, d0
001368|bra.w|$151c
00136C|cmpi.w|#$14, -$8(a6)
001372|beq.b|$13b4
001374|cmpi.w|#$16, -$8(a6)
00137A|beq.b|$13b4
00137C|cmpi.w|#$19, -$8(a6)
001382|beq.b|$13b4
001384|cmpi.w|#$1a, -$8(a6)
00138A|beq.b|$13b4
00138C|cmpi.w|#$1b, -$8(a6)
001392|beq.b|$13b4
001394|move.l|$16(a5), -(a7)
001398|move.l|$12(a5), -(a7)
00139C|move.w|-$8(a6), -(a7)
0013A0|jsr|$165e.l
0013A6|lea.l|$a(a7), a7
0013AA|movea.l|d0, a4
0013AC|move.l|a4, d0
0013AE|beq.w|$151a
0013B2|bra.b|$1366
0013B4|clr.w|-$4(a6)
0013B8|clr.w|-$6(a6)
0013BC|pea.l|-$5e(a6)
0013C0|pea.l|-$ae(a6)
0013C4|pea.l|-$4(a6)
0013C8|pea.l|-$6(a6)
0013CC|move.b|$2(a5), d0
0013D0|ext.w|d0
0013D2|move.w|d0, -(a7)
0013D4|move.w|-$8(a6), -(a7)
0013D8|move.l|a5, -(a7)
0013DA|jsr|$1526.l
0013E0|lea.l|$18(a7), a7
0013E4|subq.w|#$1, -$4(a6)
0013E8|move.w|-$4(a6), d0
0013EC|ext.l|d0
0013EE|lsl.l|#$2, d0
0013F0|add.l|a6, d0
0013F2|move.l|d0, -(a7)
0013F4|move.w|#$5e, d0
0013F8|ext.l|d0
0013FA|sub.l|d0, (a7)
0013FC|move.l|(a7)+, d0
0013FE|movea.l|d0, a3
001400|move.w|-$4(a6), -$2(a6)
001406|tst.w|-$2(a6)
00140A|ble.b|$1434
00140C|move.l|-$4(a3), -(a7)
001410|move.l|(a3), -(a7)
001412|move.w|-$8(a6), -(a7)
001416|jsr|$165e.l
00141C|lea.l|$a(a7), a7
001420|movea.l|d0, a4
001422|move.l|a4, d0
001424|beq.b|$1434
001426|subq.w|#$1, -$4(a6)
00142A|subq.l|#$4, a3
00142C|move.l|a4, (a3)
00142E|subq.w|#$1, -$2(a6)
001432|bra.b|$1406
001434|movea.l|(a3), a5
001436|cmpi.w|#$14, -$8(a6)
00143C|beq.b|$144e
00143E|cmpi.w|#$1a, -$8(a6)
001444|beq.b|$144e
001446|cmpi.w|#$1b, -$8(a6)
00144C|bne.b|$1476
00144E|tst.w|-$4(a6)
001452|ble.b|$1468
001454|clr.w|-(a7)
001456|move.l|a5, -(a7)
001458|jsr|$1f1a.l
00145E|addq.w|#$6, a7
001460|tst.w|d0
001462|beq.b|$1468
001464|subq.w|#$1, -$4(a6)
001468|tst.w|-$4(a6)
00146C|bgt.b|$1476
00146E|move.l|-$5e(a6), d0
001472|bra.w|$151c
001476|cmpi.w|#$16, -$8(a6)
00147C|beq.b|$1486
00147E|cmpi.w|#$19, -$8(a6)
001484|bne.b|$14bc
001486|clr.w|-(a7)
001488|move.l|a5, -(a7)
00148A|jsr|$1f1a.l
001490|addq.w|#$6, a7
001492|tst.w|d0
001494|bne.w|$151a
001498|cmpi.w|#$16, -$8(a6)
00149E|bne.b|$14bc
0014A0|tst.w|-$4(a6)
0014A4|ble.b|$14bc
0014A6|moveq|#$1, d0
0014A8|move.w|d0, -(a7)
0014AA|move.l|a5, -(a7)
0014AC|jsr|$1f1a.l
0014B2|addq.w|#$6, a7
0014B4|tst.w|d0
0014B6|beq.b|$14bc
0014B8|subq.w|#$1, -$4(a6)
0014BC|tst.w|-$4(a6)
0014C0|ble.b|$146e
0014C2|lea.l|-$5e(a6), a3
0014C6|movea.l|-$5e(a6), a5
0014CA|clr.w|-$2(a6)
0014CE|move.w|-$2(a6), d0
0014D2|cmp.w|-$4(a6), d0
0014D6|bge.b|$151a
0014D8|move.w|-$2(a6), d1
0014DC|ext.l|d1
0014DE|lsl.l|#$2, d1
0014E0|movea.l|d1, a0
0014E2|adda.l|a6, a0
0014E4|move.l|-$ae(a0), d0
0014E8|movea.l|d0, a4
0014EA|addq.l|#$4, a3
0014EC|movea.l|a3, a0
0014EE|move.l|(a0), d0
0014F0|move.l|d0, $16(a4)
0014F4|move.l|a5, $12(a4)
0014F8|movea.l|a4, a5
0014FA|cmpi.w|#$14, -$8(a6)
001500|bne.b|$1514
001502|cmpi.b|#$d, $2(a5)
001508|beq.b|$1514
00150A|move.l|a5, -(a7)
00150C|jsr|$6f68.l
001512|addq.w|#$4, a7
001514|addq.w|#$1, -$2(a6)
001518|bra.b|$14ce
00151A|move.l|a5, d0
00151C|movem.l|-$ba(a6), a3-a5
001522|unlk|a6
001524|rts|
001526|link.w|a6, #$ffe6
00152A|movem.l|d6-d7/a3-a5, (a7)
00152E|movea.l|$8(a6), a5
001532|movea.l|$18(a6), a4
001536|movea.l|$1c(a6), a3
00153A|move.w|(a5), d0
00153C|cmp.w|$c(a6), d0
001540|bne.w|$15cc
001544|move.b|$2(a5), d0
001548|ext.w|d0
00154A|cmp.w|$e(a6), d0
00154E|bne.b|$15cc
001550|movea.l|$10(a6), a0
001554|move.w|(a0), d0
001556|move.w|d0, -$2(a6)
00155A|movea.l|$10(a6), a0
00155E|move.w|(a0), d0
001560|addq.w|#$1, (a0)
001562|cmpi.w|#$14, d0
001566|blt.b|$1576
001568|move.l|#$a7ac, -(a7)
00156E|jsr|$784c.l
001574|addq.w|#$4, a7
001576|move.w|-$2(a6), d0
00157A|ext.l|d0
00157C|lsl.l|#$2, d0
00157E|movea.l|d0, a0
001580|adda.l|a4, a0
001582|move.l|a5, (a0)
001584|move.l|a3, -(a7)
001586|move.l|a4, -(a7)
001588|move.l|$14(a6), -(a7)
00158C|move.l|$10(a6), -(a7)
001590|move.w|$e(a6), -(a7)
001594|move.w|$c(a6), -(a7)
001598|move.l|$12(a5), -(a7)
00159C|jsr|$1526.l
0015A2|lea.l|$18(a7), a7
0015A6|move.l|a3, -(a7)
0015A8|move.l|a4, -(a7)
0015AA|move.l|$14(a6), -(a7)
0015AE|move.l|$10(a6), -(a7)
0015B2|move.w|$e(a6), -(a7)
0015B6|move.w|$c(a6), -(a7)
0015BA|move.l|$16(a5), -(a7)
0015BE|jsr|$1526.l
0015C4|lea.l|$18(a7), a7
0015C8|bra.w|$1654
0015CC|movea.l|$14(a6), a0
0015D0|move.w|(a0), d0
0015D2|move.w|d0, d6
0015D4|movea.l|$14(a6), a0
0015D8|move.w|(a0), d0
0015DA|addq.w|#$1, (a0)
0015DC|cmpi.w|#$14, d0
0015E0|blt.b|$15f0
0015E2|move.l|#$a7ac, -(a7)
0015E8|jsr|$784c.l
0015EE|addq.w|#$4, a7
0015F0|cmpi.w|#$5, (a5)
0015F4|bge.b|$15fa
0015F6|move.w|d6, d0
0015F8|bra.b|$164a
0015FA|move.w|d6, d7
0015FC|tst.w|d7
0015FE|ble.b|$1648
001600|move.w|d7, d1
001602|subq.w|#$1, d1
001604|ext.l|d1
001606|lsl.l|#$2, d1
001608|movea.l|d1, a0
00160A|adda.l|a3, a0
00160C|move.l|(a0), d0
00160E|move.l|d0, -$6(a6)
001612|cmpi.w|#$33, (a5)
001616|bne.b|$1624
001618|movea.l|-$6(a6), a0
00161C|move.w|(a0), d0
00161E|cmpi.w|#$5, d0
001622|bge.b|$1648
001624|cmpi.w|#$32, (a5)
001628|bne.b|$1636
00162A|movea.l|-$6(a6), a0
00162E|move.w|(a0), d0
001630|cmpi.w|#$32, d0
001634|beq.b|$1648
001636|move.w|d7, d0
001638|ext.l|d0
00163A|lsl.l|#$2, d0
00163C|movea.l|d0, a0
00163E|adda.l|a3, a0
001640|move.l|-$6(a6), (a0)
001644|subq.w|#$1, d7
001646|bra.b|$15fc
001648|move.w|d7, d0
00164A|ext.l|d0
00164C|lsl.l|#$2, d0
00164E|movea.l|d0, a0
001650|adda.l|a3, a0
001652|move.l|a5, (a0)
001654|movem.l|-$1a(a6), d6-d7/a3-a5
00165A|unlk|a6
00165C|rts|
00165E|link.w|a6, #$ffe8
001662|movem.l|d5-d7/a5, (a7)
001666|move.l|$e(a6), -(a7)
00166A|move.l|$a(a6), -(a7)
00166E|move.w|$8(a6), -(a7)
001672|jsr|$18d6.l
001678|lea.l|$a(a7), a7
00167C|movea.l|d0, a5
00167E|move.l|a5, d0
001680|beq.b|$1688
001682|move.l|a5, d0
001684|bra.w|$18cc
001688|clr.w|d6
00168A|movea.l|$a(a6), a0
00168E|move.w|(a0), d0
001690|move.w|d0, d7
001692|cmpi.w|#$1, d0
001696|beq.b|$16a0
001698|cmpi.w|#$2, d7
00169C|bne.w|$18ca
0016A0|move.l|$a(a6), -(a7)
0016A4|jsr|$1eba.l
0016AA|addq.w|#$4, a7
0016AC|move.l|d0, -$4(a6)
0016B0|movea.l|$a(a6), a0
0016B4|move.b|$2(a0), d0
0016B8|ext.w|d0
0016BA|move.w|d0, d5
0016BC|cmpi.w|#$2, d7
0016C0|bne.b|$16c4
0016C2|addq.w|#$1, d6
0016C4|cmpi.w|#$37, $8(a6)
0016CA|bne.b|$16ea
0016CC|tst.l|-$4(a6)
0016D0|beq.b|$16de
0016D2|movea.l|$e(a6), a0
0016D6|move.l|$12(a0), d0
0016DA|bra.w|$18cc
0016DE|movea.l|$e(a6), a0
0016E2|move.l|$16(a0), d0
0016E6|bra.w|$18cc
0016EA|tst.l|$e(a6)
0016EE|beq.b|$173a
0016F0|movea.l|$e(a6), a0
0016F4|move.w|(a0), d0
0016F6|move.w|d0, d7
0016F8|cmpi.w|#$1, d0
0016FC|beq.b|$1706
0016FE|cmpi.w|#$2, d7
001702|bne.w|$18ca
001706|move.l|$e(a6), -(a7)
00170A|jsr|$1eba.l
001710|addq.w|#$4, a7
001712|move.l|d0, -$8(a6)
001716|movea.l|$e(a6), a0
00171A|move.b|$2(a0), d1
00171E|ext.w|d1
001720|move.w|d5, d0
001722|cmp.w|d1, d0
001724|bge.b|$1732
001726|movea.l|$e(a6), a0
00172A|move.b|$2(a0), d0
00172E|ext.w|d0
001730|move.w|d0, d5
001732|cmpi.w|#$2, d7
001736|bne.b|$173a
001738|addq.w|#$1, d6
00173A|move.w|$8(a6), d0
00173E|subi.w|#$14, d0
001742|cmpi.w|#$2c, d0
001746|bhi.w|$18ca
00174A|lsl.w|#$2, d0
00174C|movea.w|d0, a0
00174E|adda.l|#$a1c8, a0
001754|movea.l|(a0), a0
001756|jmp|(a0)
001758|tst.w|d6
00175A|beq.b|$178a
00175C|cmpi.w|#$3f, $8(a6)
001762|beq.b|$178a
001764|cmpi.w|#$40, $8(a6)
00176A|beq.b|$178a
00176C|cmpi.w|#$28, $8(a6)
001772|blt.b|$177c
001774|cmpi.w|#$31, $8(a6)
00177A|ble.b|$178a
00177C|move.l|-$4(a6), -(a7)
001780|jsr|$1cb0.l
001786|addq.w|#$4, a7
001788|bra.b|$1798
00178A|move.w|-$2(a6), d0
00178E|move.w|d0, -(a7)
001790|jsr|$1c84.l
001796|addq.w|#$2, a7
001798|movea.l|d0, a5
00179A|move.b|d5, $2(a5)
00179E|bra.w|$1682
0017A2|move.l|-$4(a6), d0
0017A6|not.l|d0
0017A8|move.l|d0, -$4(a6)
0017AC|bra.b|$1758
0017AE|tst.l|-$4(a6)
0017B2|bne.w|$1868
0017B6|moveq|#$1, d0
0017B8|ext.l|d0
0017BA|bra.b|$17a8
0017BC|move.l|-$4(a6), d0
0017C0|neg.l|d0
0017C2|bra.b|$17a8
0017C4|move.l|-$8(a6), d0
0017C8|add.l|d0, -$4(a6)
0017CC|bra.b|$1758
0017CE|move.l|-$8(a6), d0
0017D2|sub.l|d0, -$4(a6)
0017D6|bra.b|$1758
0017D8|pea.l|-$8(a6)
0017DC|move.l|-$4(a6), -(a7)
0017E0|jsr|$9718.l
0017E6|addq.w|#$8, a7
0017E8|bra.b|$17a8
0017EA|tst.l|-$8(a6)
0017EE|beq.w|$18ca
0017F2|pea.l|-$8(a6)
0017F6|move.l|-$4(a6), -(a7)
0017FA|jsr|$96d4.l
001800|bra.b|$17e6
001802|tst.l|-$8(a6)
001806|beq.w|$18ca
00180A|pea.l|-$8(a6)
00180E|move.l|-$4(a6), -(a7)
001812|jsr|$974e.l
001818|bra.b|$17e6
00181A|move.l|-$8(a6), d0
00181E|and.l|d0, -$4(a6)
001822|bra.w|$1758
001826|move.l|-$8(a6), d0
00182A|or.l|d0, -$4(a6)
00182E|bra.w|$1758
001832|move.l|-$8(a6), d0
001836|eor.l|d0, -$4(a6)
00183A|bra.w|$1758
00183E|move.w|-$6(a6), d0
001842|move.l|-$4(a6), d1
001846|lsl.l|d0, d1
001848|move.l|d1, -$4(a6)
00184C|bra.w|$1758
001850|move.w|-$6(a6), d0
001854|move.l|-$4(a6), d1
001858|asr.l|d0, d1
00185A|bra.b|$1848
00185C|move.l|-$4(a6), d0
001860|cmp.l|-$8(a6), d0
001864|beq.w|$17b6
001868|clr.w|d0
00186A|bra.w|$17b8
00186E|move.l|-$4(a6), d0
001872|cmp.l|-$8(a6), d0
001876|beq.b|$1868
001878|bra.w|$17b6
00187C|move.l|-$4(a6), d0
001880|cmp.l|-$8(a6), d0
001884|bge.b|$1868
001886|bra.w|$17b6
00188A|move.l|-$4(a6), d0
00188E|cmp.l|-$8(a6), d0
001892|bgt.b|$1868
001894|bra.w|$17b6
001898|move.l|-$4(a6), d0
00189C|cmp.l|-$8(a6), d0
0018A0|ble.b|$1868
0018A2|bra.w|$17b6
0018A6|move.l|-$4(a6), d0
0018AA|cmp.l|-$8(a6), d0
0018AE|blt.b|$1868
0018B0|bra.w|$17b6
0018B4|tst.l|-$4(a6)
0018B8|beq.b|$1868
0018BA|tst.l|-$8(a6)
0018BE|bra.b|$1876
0018C0|tst.l|-$4(a6)
0018C4|bne.w|$17b6
0018C8|bra.b|$18ba
0018CA|clr.l|d0
0018CC|movem.l|-$18(a6), d5-d7/a5
0018D2|unlk|a6
0018D4|rts|
0018D6|link.w|a6, #$fff0
0018DA|movem.l|a3-a5, (a7)
0018DE|movea.l|$a(a6), a5
0018E2|movea.l|$e(a6), a4
0018E6|cmpi.w|#$14, $8(a6)
0018EC|beq.b|$18f8
0018EE|cmpi.w|#$15, $8(a6)
0018F4|bne.w|$1982
0018F8|cmpi.w|#$33, (a5)
0018FC|bne.b|$1946
0018FE|cmpi.w|#$2, (a4)
001902|beq.b|$190a
001904|cmpi.w|#$1, (a4)
001908|bne.b|$1946
00190A|movea.l|$12(a5), a3
00190E|cmpi.w|#$5, (a3)
001912|beq.b|$191a
001914|cmpi.w|#$6, (a3)
001918|bne.b|$1946
00191A|move.l|a4, -(a7)
00191C|jsr|$1eba.l
001922|addq.w|#$4, a7
001924|move.l|d0, -$4(a6)
001928|cmpi.w|#$14, $8(a6)
00192E|bne.b|$193a
001930|move.w|-$2(a6), d0
001934|add.w|d0, $12(a3)
001938|bra.b|$1942
00193A|move.w|-$2(a6), d0
00193E|sub.w|d0, $12(a3)
001942|move.l|a5, d0
001944|bra.b|$1984
001946|cmpi.w|#$14, $8(a6)
00194C|bne.b|$1982
00194E|cmpi.w|#$33, (a4)
001952|bne.b|$1982
001954|cmpi.w|#$2, (a5)
001958|beq.b|$1960
00195A|cmpi.w|#$1, (a5)
00195E|bne.b|$1982
001960|movea.l|$12(a4), a3
001964|cmpi.w|#$5, (a3)
001968|beq.b|$1970
00196A|cmpi.w|#$6, (a3)
00196E|bne.b|$1982
001970|move.l|a5, -(a7)
001972|jsr|$1eba.l
001978|addq.w|#$4, a7
00197A|add.w|d0, $12(a3)
00197E|move.l|a4, d0
001980|bra.b|$1984
001982|clr.l|d0
001984|movem.l|-$10(a6), a3-a5
00198A|unlk|a6
00198C|rts|
00198E|link.w|a6, #$ffdc
001992|movem.l|d6-d7/a5, (a7)
001996|movea.l|$8(a6), a5
00199A|move.w|$c(a6), d0
00199E|move.w|d0, -$e(a6)
0019A2|cmpi.w|#$8, d0
0019A6|beq.b|$19b8
0019A8|cmpi.w|#$6, -$e(a6)
0019AE|beq.b|$19b8
0019B0|cmpi.w|#$7, -$e(a6)
0019B6|bne.b|$19be
0019B8|moveq|#$2, d0
0019BA|move.w|d0, -$e(a6)
0019BE|move.w|(a5), -$12(a6)
0019C2|cmpi.w|#$28, -$12(a6)
0019C8|beq.b|$19d2
0019CA|cmpi.w|#$29, -$12(a6)
0019D0|bne.b|$1a1c
0019D2|clr.w|-(a7)
0019D4|move.l|$16(a5), -(a7)
0019D8|jsr|$1f1a.l
0019DE|addq.w|#$6, a7
0019E0|tst.w|d0
0019E2|beq.b|$1a1c
0019E4|move.l|$12(a5), -$4(a6)
0019EA|movea.l|-$4(a6), a0
0019EE|move.w|(a0), d0
0019F0|cmpi.w|#$49, d0
0019F4|bne.b|$1a04
0019F6|movea.l|-$4(a6), a0
0019FA|move.l|$12(a0), d0
0019FE|move.l|d0, -$4(a6)
001A02|bra.b|$19ea
001A04|moveq|#$9, d0
001A06|move.w|d0, -(a7)
001A08|move.l|-$4(a6), -(a7)
001A0C|jsr|$198e.l
001A12|addq.w|#$6, a7
001A14|move.l|d0, $12(a5)
001A18|bra.w|$1c78
001A1C|cmpi.w|#$14, -$12(a6)
001A22|blt.w|$1b1e
001A26|move.w|-$12(a6), d1
001A2A|subi.w|#$14, d1
001A2E|ext.l|d1
001A30|lsl.l|#$1, d1
001A32|movea.l|d1, a0
001A34|adda.l|#$cf82, a0
001A3A|move.w|(a0), d0
001A3C|move.w|d0, -$10(a6)
001A40|move.w|-$10(a6), d0
001A44|asr.w|#$5, d0
001A46|andi.w|#$1f, d0
001A4A|move.w|d0, d7
001A4C|cmpi.w|#$a, d0
001A50|bne.b|$1a58
001A52|move.w|-$e(a6), d7
001A56|bra.b|$1a6e
001A58|cmpi.w|#$c, d7
001A5C|bne.b|$1a6e
001A5E|move.w|-$e(a6), -(a7)
001A62|move.l|a5, -(a7)
001A64|jsr|$6ea2.l
001A6A|addq.w|#$6, a7
001A6C|move.w|d0, d7
001A6E|move.w|-$10(a6), d0
001A72|andi.w|#$1f, d0
001A76|move.w|d0, d6
001A78|cmpi.w|#$a, d0
001A7C|bne.b|$1a9a
001A7E|move.w|-$e(a6), d6
001A82|cmpi.w|#$37, -$12(a6)
001A88|bne.b|$1ab0
001A8A|cmpi.w|#$4, d6
001A8E|beq.b|$1a96
001A90|cmpi.w|#$5, d6
001A94|bne.b|$1ab0
001A96|moveq|#$2, d6
001A98|bra.b|$1ab0
001A9A|cmpi.w|#$c, d6
001A9E|bne.b|$1ab0
001AA0|move.w|-$e(a6), -(a7)
001AA4|move.l|a5, -(a7)
001AA6|jsr|$6ee6.l
001AAC|addq.w|#$6, a7
001AAE|move.w|d0, d6
001AB0|move.l|$12(a5), -$4(a6)
001AB6|movea.l|-$4(a6), a0
001ABA|move.w|(a0), d0
001ABC|cmpi.w|#$49, d0
001AC0|bne.b|$1ad0
001AC2|movea.l|-$4(a6), a0
001AC6|move.l|$12(a0), d0
001ACA|move.l|d0, -$4(a6)
001ACE|bra.b|$1ab6
001AD0|move.w|d7, -(a7)
001AD2|move.l|-$4(a6), -(a7)
001AD6|jsr|$198e.l
001ADC|addq.w|#$6, a7
001ADE|move.l|d0, $12(a5)
001AE2|cmpi.w|#$43, -$12(a6)
001AE8|beq.b|$1b1e
001AEA|move.l|$16(a5), -$4(a6)
001AF0|beq.b|$1b1e
001AF2|movea.l|-$4(a6), a0
001AF6|move.w|(a0), d0
001AF8|cmpi.w|#$49, d0
001AFC|bne.b|$1b0c
001AFE|movea.l|-$4(a6), a0
001B02|move.l|$12(a0), d0
001B06|move.l|d0, -$4(a6)
001B0A|bra.b|$1af2
001B0C|move.w|d6, -(a7)
001B0E|move.l|-$4(a6), -(a7)
001B12|jsr|$198e.l
001B18|addq.w|#$6, a7
001B1A|move.l|d0, $16(a5)
001B1E|cmpi.w|#$8, $c(a6)
001B24|beq.w|$1c78
001B28|cmpi.w|#$49, (a5)
001B2C|beq.w|$1c78
001B30|move.l|$a(a5), -$18(a6)
001B36|move.l|-$18(a6), d0
001B3A|andi.l|#$c01f801, d0
001B40|beq.w|$1c78
001B44|move.l|-$18(a6), d0
001B48|andi.l|#$c01f800, d0
001B4E|bne.w|$1c3a
001B52|move.l|a5, -(a7)
001B54|jsr|$4e14.l
001B5A|addq.w|#$4, a7
001B5C|move.l|d0, -$8(a6)
001B60|clr.w|-$14(a6)
001B64|move.l|a5, -$4(a6)
001B68|movea.l|-$4(a6), a0
001B6C|move.l|$16(a0), d0
001B70|move.l|d0, -$c(a6)
001B74|tst.l|-$c(a6)
001B78|beq.b|$1b9c
001B7A|movea.l|-$c(a6), a0
001B7E|move.b|$2(a0), d0
001B82|ext.w|d0
001B84|movea.w|d0, a0
001B86|adda.l|#$d268, a0
001B8C|move.b|(a0), d0
001B8E|ext.w|d0
001B90|andi.w|#$80, d0
001B94|beq.b|$1b9c
001B96|moveq|#$1, d0
001B98|move.w|d0, -$14(a6)
001B9C|movea.l|-$4(a6), a0
001BA0|move.l|$12(a0), d0
001BA4|move.l|d0, -$c(a6)
001BA8|move.l|-$c(a6), d0
001BAC|cmp.l|-$8(a6), d0
001BB0|beq.b|$1bba
001BB2|move.l|-$c(a6), -$4(a6)
001BB8|bra.b|$1b68
001BBA|movea.l|-$8(a6), a0
001BBE|move.l|$a(a0), d0
001BC2|move.l|d0, -$18(a6)
001BC6|move.l|-$18(a6), d0
001BCA|andi.l|#$c01f801, d0
001BD0|beq.b|$1c04
001BD2|movea.l|-$8(a6), a0
001BD6|move.w|(a0), d0
001BD8|cmpi.w|#$49, d0
001BDC|beq.b|$1c04
001BDE|move.l|-$8(a6), -(a7)
001BE2|jsr|$1f60.l
001BE8|addq.w|#$4, a7
001BEA|move.l|d0, -$8(a6)
001BEE|move.l|-$8(a6), -(a7)
001BF2|jsr|$4a8e.l
001BF8|addq.w|#$4, a7
001BFA|movea.l|-$4(a6), a0
001BFE|move.l|-$8(a6), $12(a0)
001C04|movea.l|-$8(a6), a0
001C08|move.w|(a0), d0
001C0A|cmpi.w|#$49, d0
001C0E|beq.b|$1c28
001C10|movea.l|-$8(a6), a0
001C14|move.w|(a0), d0
001C16|cmpi.w|#$42, d0
001C1A|beq.b|$1c28
001C1C|movea.l|-$8(a6), a0
001C20|move.w|(a0), d0
001C22|cmpi.w|#$41, d0
001C26|bne.b|$1c3a
001C28|tst.w|-$14(a6)
001C2C|bne.b|$1c3a
001C2E|move.l|-$8(a6), -(a7)
001C32|jsr|$6ff0.l
001C38|addq.w|#$4, a7
001C3A|cmpi.w|#$4, $c(a6)
001C40|beq.b|$1c78
001C42|cmpi.w|#$5, $c(a6)
001C48|beq.b|$1c78
001C4A|cmpi.w|#$49, (a5)
001C4E|beq.b|$1c78
001C50|move.l|a5, -(a7)
001C52|jsr|$1f60.l
001C58|addq.w|#$4, a7
001C5A|movea.l|d0, a5
001C5C|cmpi.w|#$3, $c(a6)
001C62|bne.b|$1c6e
001C64|move.l|a5, -(a7)
001C66|jsr|$4e78.l
001C6C|addq.w|#$4, a7
001C6E|move.l|a5, -(a7)
001C70|jsr|$4a8e.l
001C76|addq.w|#$4, a7
001C78|move.l|a5, d0
001C7A|movem.l|-$24(a6), d6-d7/a5
001C80|unlk|a6
001C82|rts|
001C84|link.w|a6, #$fffc
001C88|movem.l|a5, (a7)
001C8C|jsr|$1de6.l
001C92|movea.l|d0, a5
001C94|moveq|#$1, d0
001C96|move.w|d0, (a5)
001C98|moveq|#$2, d0
001C9A|move.b|d0, $2(a5)
001C9E|move.w|$8(a6), $12(a5)
001CA4|move.l|a5, d0
001CA6|movem.l|-$4(a6), a5
001CAC|unlk|a6
001CAE|rts|
001CB0|link.w|a6, #$fffc
001CB4|movem.l|a5, (a7)
001CB8|jsr|$1de6.l
001CBE|movea.l|d0, a5
001CC0|moveq|#$2, d0
001CC2|move.w|d0, (a5)
001CC4|moveq|#$4, d0
001CC6|move.b|d0, $2(a5)
001CCA|move.l|$8(a6), $12(a5)
001CD0|move.l|a5, d0
001CD2|movem.l|-$4(a6), a5
001CD8|unlk|a6
001CDA|rts|
001CDC|link.w|a6, #$0
001CE0|movea.w|$8(a6), a0
001CE4|adda.l|#$d268, a0
001CEA|move.b|(a0), d0
001CEC|ext.w|d0
001CEE|andi.w|#$1, d0
001CF2|beq.b|$1d02
001CF4|move.l|$a(a6), -(a7)
001CF8|jsr|$1cb0.l
001CFE|addq.w|#$4, a7
001D00|bra.b|$1d10
001D02|move.w|$c(a6), d0
001D06|move.w|d0, -(a7)
001D08|jsr|$1c84.l
001D0E|addq.w|#$2, a7
001D10|unlk|a6
001D12|rts|
001D14|link.w|a6, #$fffc
001D18|movem.l|a5, (a7)
001D1C|jsr|$1de6.l
001D22|movea.l|d0, a5
001D24|movea.l|$8(a6), a1
001D28|movea.l|a5, a0
001D2A|move.w|#$1a, d0
001D2E|bra.b|$1d36
001D30|move.b|(a1), (a0)
001D32|addq.w|#$1, a0
001D34|addq.w|#$1, a1
001D36|dbra|d0, $1d30
001D3A|move.l|a5, d0
001D3C|movem.l|-$4(a6), a5
001D42|unlk|a6
001D44|rts|
001D46|link.w|a6, #$fffc
001D4A|movem.l|a5, (a7)
001D4E|jsr|$1de6.l
001D54|movea.l|d0, a5
001D56|move.w|$8(a6), (a5)
001D5A|move.w|$a(a6), d0
001D5E|move.b|d0, $2(a5)
001D62|movea.w|$a(a6), a0
001D66|adda.l|#$d268, a0
001D6C|move.b|(a0), d0
001D6E|ext.w|d0
001D70|andi.w|#$40, d0
001D74|beq.b|$1d7c
001D76|move.w|$c(a6), $8(a5)
001D7C|move.l|a5, d0
001D7E|movem.l|-$4(a6), a5
001D84|unlk|a6
001D86|rts|
001D88|link.w|a6, #$fffc
001D8C|movem.l|a5, (a7)
001D90|move.w|$10(a6), -(a7)
001D94|move.w|$e(a6), -(a7)
001D98|move.w|$8(a6), -(a7)
001D9C|jsr|$1d46.l
001DA2|addq.w|#$6, a7
001DA4|movea.l|d0, a5
001DA6|move.l|$a(a6), $12(a5)
001DAC|move.l|a5, d0
001DAE|movem.l|-$4(a6), a5
001DB4|unlk|a6
001DB6|rts|
001DB8|link.w|a6, #$fff8
001DBC|movem.l|d7/a5, (a7)
001DC0|movea.l|$8(a6), a5
001DC4|move.w|(a5), d0
001DC6|move.w|d0, d7
001DC8|cmpi.w|#$42, d0
001DCC|beq.b|$1dd4
001DCE|cmpi.w|#$41, d7
001DD2|bne.b|$1dda
001DD4|movea.l|$12(a5), a5
001DD8|bra.b|$1dc4
001DDA|move.l|a5, d0
001DDC|movem.l|-$8(a6), d7/a5
001DE2|unlk|a6
001DE4|rts|
001DE6|link.w|a6, #$fff4
001DEA|movem.l|d7/a4-a5, (a7)
001DEE|move.l|$d7da.l, d1
001DF4|move.l|d1, -(a7)
001DF6|move.w|#$238c, d1
001DFA|ext.l|d1
001DFC|add.l|d1, (a7)
001DFE|move.l|(a7)+, d1
001E00|movea.l|$d7d6.l, a5
001E06|move.l|a5, d0
001E08|cmp.l|d1, d0
001E0A|bcs.b|$1e1a
001E0C|move.l|#$a7d0, -(a7)
001E12|jsr|$784c.l
001E18|addq.w|#$4, a7
001E1A|movea.l|$d7d6.l, a0
001E20|adda.w|#$1a, a0
001E24|move.l|a0, $d7d6.l
001E2A|movea.l|a5, a4
001E2C|moveq|#$1a, d7
001E2E|clr.b|(a4)+
001E30|subq.w|#$1, d7
001E32|bne.b|$1e2e
001E34|moveq|#$11, d0
001E36|move.b|d0, $e(a5)
001E3A|moveq|#$11, d0
001E3C|move.b|d0, $f(a5)
001E40|move.l|a5, d0
001E42|movem.l|-$c(a6), d7/a4-a5
001E48|unlk|a6
001E4A|rts|
001E4C|link.w|a6, #$0
001E50|tst.l|$d7da.l
001E56|bne.b|$1e80
001E58|move.w|#$238c, -(a7)
001E5C|jsr|$7ccc.l
001E62|addq.w|#$2, a7
001E64|move.l|d0, $d7da.l
001E6A|tst.l|$d7da.l
001E70|bne.b|$1e80
001E72|move.l|#$a7e7, -(a7)
001E78|jsr|$79da.l
001E7E|addq.w|#$4, a7
001E80|move.l|$d7da.l, $d7d6.l
001E8A|unlk|a6
001E8C|rts|
001E8E|link.w|a6, #$fffc
001E92|movem.l|d7, (a7)
001E96|movea.l|$8(a6), a0
001E9A|move.w|(a0), d0
001E9C|move.w|d0, d7
001E9E|cmpi.w|#$1, d0
001EA2|beq.b|$1eaa
001EA4|cmpi.w|#$2, d7
001EA8|bne.b|$1eae
001EAA|moveq|#$1, d0
001EAC|bra.b|$1eb0
001EAE|clr.w|d0
001EB0|movem.l|-$4(a6), d7
001EB6|unlk|a6
001EB8|rts|
001EBA|link.w|a6, #$fff8
001EBE|movem.l|d7/a5, (a7)
001EC2|movea.l|$8(a6), a5
001EC6|move.w|(a5), d7
001EC8|cmpi.w|#$1, d7
001ECC|bne.b|$1ef6
001ECE|move.b|$2(a5), d0
001ED2|ext.w|d0
001ED4|movea.w|d0, a0
001ED6|adda.l|#$d268, a0
001EDC|move.b|(a0), d0
001EDE|ext.w|d0
001EE0|andi.w|#$4, d0
001EE4|beq.b|$1eee
001EE6|clr.l|d0
001EE8|move.w|$12(a5), d0
001EEC|bra.b|$1f10
001EEE|move.w|$12(a5), d0
001EF2|ext.l|d0
001EF4|bra.b|$1f10
001EF6|cmpi.w|#$2, d7
001EFA|bne.b|$1f02
001EFC|move.l|$12(a5), d0
001F00|bra.b|$1f10
001F02|move.l|#$a7f1, -(a7)
001F08|jsr|$79b6.l
001F0E|addq.w|#$4, a7
001F10|movem.l|-$8(a6), d7/a5
001F16|unlk|a6
001F18|rts|
001F1A|link.w|a6, #$fff8
001F1E|movem.l|a5, (a7)
001F22|movea.l|$8(a6), a5
001F26|move.l|a5, -(a7)
001F28|jsr|$1e8e.l
001F2E|addq.w|#$4, a7
001F30|tst.w|d0
001F32|beq.b|$1f54
001F34|move.l|a5, -(a7)
001F36|jsr|$1eba.l
001F3C|addq.w|#$4, a7
001F3E|move.l|d0, -$4(a6)
001F42|move.w|$c(a6), d1
001F46|ext.l|d1
001F48|move.l|-$4(a6), d0
001F4C|cmp.l|d1, d0
001F4E|bne.b|$1f54
001F50|moveq|#$1, d0
001F52|bra.b|$1f56
001F54|clr.w|d0
001F56|movem.l|-$8(a6), a5
001F5C|unlk|a6
001F5E|rts|
001F60|link.w|a6, #$fffc
001F64|movem.l|a5, (a7)
001F68|movea.l|$8(a6), a5
001F6C|move.w|$8(a5), -(a7)
001F70|move.b|$2(a5), d0
001F74|ext.w|d0
001F76|move.w|d0, -(a7)
001F78|move.l|a5, -(a7)
001F7A|moveq|#$49, d0
001F7C|move.w|d0, -(a7)
001F7E|jsr|$1d88.l
001F84|lea.l|$a(a7), a7
001F88|movem.l|-$4(a6), a5
001F8E|unlk|a6
001F90|rts|
001F92|link.w|a6, #$ffee
001F96|movem.l|d7/a4-a5, (a7)
001F9A|movea.l|$8(a6), a5
001F9E|move.w|(a5), d0
001FA0|move.w|d0, d7
001FA2|cmpi.w|#$3d, d0
001FA6|bne.b|$1fc2
001FA8|clr.w|-(a7)
001FAA|clr.w|-(a7)
001FAC|clr.w|-(a7)
001FAE|move.l|$12(a5), -(a7)
001FB2|jsr|$1f92.l
001FB8|lea.l|$a(a7), a7
001FBC|movea.l|$16(a5), a5
001FC0|bra.b|$1f9e
001FC2|cmpi.w|#$37, d7
001FC6|bne.w|$2056
001FCA|jsr|$762e.l
001FD0|move.w|d0, -$2(a6)
001FD4|jsr|$762e.l
001FDA|move.w|d0, -$4(a6)
001FDE|move.w|-$2(a6), -(a7)
001FE2|clr.w|-(a7)
001FE4|moveq|#$9, d0
001FE6|move.w|d0, -(a7)
001FE8|move.l|$12(a5), -(a7)
001FEC|jsr|$1f92.l
001FF2|lea.l|$a(a7), a7
001FF6|movea.l|$16(a5), a4
001FFA|move.w|$10(a6), -(a7)
001FFE|move.w|$e(a6), -(a7)
002002|move.w|$c(a6), -(a7)
002006|move.l|$12(a4), -(a7)
00200A|jsr|$1f92.l
002010|lea.l|$a(a7), a7
002014|move.w|-$4(a6), -(a7)
002018|jsr|$4fe4.l
00201E|addq.w|#$2, a7
002020|move.w|-$2(a6), -(a7)
002024|jsr|$608.l
00202A|addq.w|#$2, a7
00202C|move.w|$10(a6), -(a7)
002030|move.w|$e(a6), -(a7)
002034|move.w|$c(a6), -(a7)
002038|move.l|$16(a4), -(a7)
00203C|jsr|$1f92.l
002042|lea.l|$a(a7), a7
002046|move.w|-$4(a6), -(a7)
00204A|jsr|$608.l
002050|addq.w|#$2, a7
002052|bra.w|$22de
002056|cmpi.w|#$9, $c(a6)
00205C|bne.w|$226e
002060|cmpi.w|#$36, d7
002064|bne.b|$207e
002066|tst.w|$e(a6)
00206A|bne.b|$2070
00206C|moveq|#$1, d0
00206E|bra.b|$2072
002070|clr.w|d0
002072|move.w|d0, $e(a6)
002076|movea.l|$12(a5), a5
00207A|bra.w|$1f9e
00207E|cmpi.w|#$49, d7
002082|bne.b|$20bc
002084|movea.l|$12(a5), a4
002088|cmpi.w|#$1, (a4)
00208C|beq.b|$2094
00208E|cmpi.w|#$2, (a4)
002092|bne.b|$20bc
002094|move.l|a4, -(a7)
002096|jsr|$1eba.l
00209C|addq.w|#$4, a7
00209E|tst.l|d0
0020A0|beq.b|$20a6
0020A2|moveq|#$1, d0
0020A4|bra.b|$20a8
0020A6|clr.w|d0
0020A8|cmp.w|$e(a6), d0
0020AC|bne.w|$22de
0020B0|move.w|$10(a6), -(a7)
0020B4|jsr|$4fe4.l
0020BA|bra.b|$2050
0020BC|cmpi.w|#$3f, d7
0020C0|beq.b|$20ca
0020C2|cmpi.w|#$40, d7
0020C6|bne.w|$2164
0020CA|cmpi.w|#$40, d7
0020CE|bne.b|$20d4
0020D0|moveq|#$1, d0
0020D2|bra.b|$20d6
0020D4|clr.w|d0
0020D6|cmp.w|$e(a6), d0
0020DA|bne.b|$2114
0020DC|move.w|$10(a6), -(a7)
0020E0|move.w|$e(a6), -(a7)
0020E4|moveq|#$9, d0
0020E6|move.w|d0, -(a7)
0020E8|move.l|$12(a5), -(a7)
0020EC|jsr|$1f92.l
0020F2|lea.l|$a(a7), a7
0020F6|move.w|$10(a6), -(a7)
0020FA|move.w|$e(a6), -(a7)
0020FE|moveq|#$9, d0
002100|move.w|d0, -(a7)
002102|move.l|$16(a5), -(a7)
002106|jsr|$1f92.l
00210C|lea.l|$a(a7), a7
002110|bra.w|$22de
002114|jsr|$762e.l
00211A|move.w|d0, -$2(a6)
00211E|move.w|-$2(a6), -(a7)
002122|tst.w|$e(a6)
002126|bne.b|$212e
002128|moveq|#$1, d0
00212A|move.w|d0, -(a7)
00212C|bra.b|$2130
00212E|clr.w|-(a7)
002130|moveq|#$9, d0
002132|move.w|d0, -(a7)
002134|move.l|$12(a5), -(a7)
002138|jsr|$1f92.l
00213E|lea.l|$a(a7), a7
002142|move.w|$10(a6), -(a7)
002146|move.w|$e(a6), -(a7)
00214A|moveq|#$9, d0
00214C|move.w|d0, -(a7)
00214E|move.l|$16(a5), -(a7)
002152|jsr|$1f92.l
002158|lea.l|$a(a7), a7
00215C|move.w|-$2(a6), -(a7)
002160|bra.w|$204a
002164|moveq|#$29, d0
002166|move.w|d0, -$6(a6)
00216A|cmpi.w|#$28, d7
00216E|blt.w|$2220
002172|cmpi.w|#$31, d7
002176|bgt.w|$2220
00217A|move.w|d7, -$6(a6)
00217E|clr.w|-(a7)
002180|move.l|$16(a5), -(a7)
002184|jsr|$1f1a.l
00218A|addq.w|#$6, a7
00218C|tst.w|d0
00218E|beq.w|$2220
002192|movea.l|$12(a5), a0
002196|move.w|(a0), d0
002198|cmpi.w|#$37, d0
00219C|beq.w|$2220
0021A0|cmpi.w|#$30, -$6(a6)
0021A6|bne.b|$21ac
0021A8|moveq|#$28, d0
0021AA|bra.b|$21b6
0021AC|cmpi.w|#$2e, -$6(a6)
0021B2|bne.b|$21ba
0021B4|moveq|#$29, d0
0021B6|move.w|d0, -$6(a6)
0021BA|movea.l|$12(a5), a5
0021BE|movea.l|a5, a4
0021C0|move.w|(a4), d0
0021C2|move.w|d0, d7
0021C4|cmpi.w|#$3d, d0
0021C8|bne.b|$21d0
0021CA|movea.l|$16(a4), a4
0021CE|bra.b|$21c0
0021D0|cmpi.w|#$28, d7
0021D4|blt.b|$21dc
0021D6|cmpi.w|#$31, d7
0021DA|ble.b|$21ee
0021DC|cmpi.w|#$36, d7
0021E0|beq.b|$21ee
0021E2|cmpi.w|#$3f, d7
0021E6|beq.b|$21ee
0021E8|cmpi.w|#$40, d7
0021EC|bne.b|$2220
0021EE|move.w|-$6(a6), d0
0021F2|subi.w|#$28, d0
0021F6|cmpi.w|#$8, d0
0021FA|bhi.b|$2220
0021FC|lsl.w|#$2, d0
0021FE|movea.w|d0, a0
002200|adda.l|#$a27c, a0
002206|movea.l|(a0), a0
002208|jmp|(a0)
00220A|bra.b|$2220
00220C|tst.w|$e(a6)
002210|bne.b|$2216
002212|moveq|#$1, d0
002214|bra.b|$2218
002216|clr.w|d0
002218|move.w|d0, $e(a6)
00221C|bra.w|$1f9e
002220|tst.w|$e(a6)
002224|bne.b|$223e
002226|move.w|-$6(a6), d0
00222A|subi.w|#$28, d0
00222E|movea.w|d0, a0
002230|adda.l|#$d25e, a0
002236|move.b|(a0), d0
002238|ext.w|d0
00223A|move.w|d0, -$6(a6)
00223E|move.w|(a5), d0
002240|move.w|d0, d7
002242|cmpi.w|#$3d, d0
002246|bne.b|$2262
002248|clr.w|-(a7)
00224A|clr.w|-(a7)
00224C|clr.w|-(a7)
00224E|move.l|$12(a5), -(a7)
002252|jsr|$1f92.l
002258|lea.l|$a(a7), a7
00225C|movea.l|$16(a5), a5
002260|bra.b|$223e
002262|move.w|-$6(a6), d0
002266|subi.w|#$1b, d0
00226A|move.w|d0, $c(a6)
00226E|cmpi.w|#$3e, d7
002272|bne.b|$2286
002274|move.w|$10(a6), -(a7)
002278|move.w|$c(a6), -(a7)
00227C|move.l|a5, -(a7)
00227E|jsr|$7002.l
002284|bra.b|$22dc
002286|cmpi.w|#$4a, d7
00228A|bne.b|$22cc
00228C|clr.w|-(a7)
00228E|clr.w|-(a7)
002290|moveq|#$2, d0
002292|move.w|d0, -(a7)
002294|move.l|$12(a5), -(a7)
002298|jsr|$1f92.l
00229E|lea.l|$a(a7), a7
0022A2|movea.l|$12(a5), a0
0022A6|moveq|#$7, d0
0022A8|move.w|d0, (a0)
0022AA|movea.l|$12(a5), a0
0022AE|move.b|$f(a0), d0
0022B2|ext.w|d0
0022B4|movea.l|$12(a5), a0
0022B8|move.w|d0, $12(a0)
0022BC|move.l|#$4a8e, -(a7)
0022C2|move.l|a5, -(a7)
0022C4|jsr|$4840.l
0022CA|addq.w|#$8, a7
0022CC|move.w|$10(a6), -(a7)
0022D0|move.w|$c(a6), -(a7)
0022D4|move.l|a5, -(a7)
0022D6|jsr|$22e8.l
0022DC|addq.w|#$8, a7
0022DE|movem.l|-$12(a6), d7/a4-a5
0022E4|unlk|a6
0022E6|rts|
0022E8|link.w|a6, #$ff9c
0022EC|movem.l|a3-a5, (a7)
0022F0|movea.l|$8(a6), a5
0022F4|move.l|$4(a5), -$4(a6)
0022FA|bne.b|$2330
0022FC|move.l|#$a7fa, -(a7)
002302|jsr|$800e.l
002308|addq.w|#$4, a7
00230A|move.l|a5, -(a7)
00230C|jsr|$4e5e.l
002312|addq.w|#$4, a7
002314|move.l|#$a800, -(a7)
00231A|jsr|$800e.l
002320|addq.w|#$4, a7
002322|move.l|#$a802, -(a7)
002328|jsr|$79b6.l
00232E|addq.w|#$4, a7
002330|movea.l|$12(a5), a4
002334|movea.l|a4, a0
002336|move.w|(a0), d0
002338|cmpi.w|#$43, d0
00233C|bne.b|$2364
00233E|move.b|$16(a4), d0
002342|ext.w|d0
002344|moveq|#$1, d1
002346|lsl.w|d0, d1
002348|addi.w|#$ffff, d1
00234C|move.w|d1, -$3e(a6)
002350|move.b|$17(a4), d0
002354|ext.w|d0
002356|move.w|-$3e(a6), d1
00235A|lsl.w|d0, d1
00235C|move.w|d1, -$3e(a6)
002360|movea.l|$12(a4), a4
002364|move.l|$a(a4), -$8(a6)
00236A|clr.l|-$10(a6)
00236E|movea.l|-$4(a6), a0
002372|tst.b|$6(a0)
002376|beq.b|$2396
002378|movea.l|-$4(a6), a0
00237C|move.b|$6(a0), d1
002380|ext.w|d1
002382|subq.w|#$1, d1
002384|ext.l|d1
002386|lsl.l|#$2, d1
002388|movea.l|d1, a0
00238A|adda.l|#$cec4, a0
002390|move.l|(a0), d0
002392|move.l|d0, -$10(a6)
002396|clr.l|-$14(a6)
00239A|clr.l|-$c(a6)
00239E|movea.l|$16(a5), a3
0023A2|move.l|a3, d0
0023A4|beq.b|$23d4
0023A6|move.l|$a(a3), -$c(a6)
0023AC|movea.l|-$4(a6), a0
0023B0|tst.b|$8(a0)
0023B4|beq.b|$23d4
0023B6|movea.l|-$4(a6), a0
0023BA|move.b|$8(a0), d1
0023BE|ext.w|d1
0023C0|subq.w|#$1, d1
0023C2|ext.l|d1
0023C4|lsl.l|#$2, d1
0023C6|movea.l|d1, a0
0023C8|adda.l|#$cec4, a0
0023CE|move.l|(a0), d0
0023D0|move.l|d0, -$14(a6)
0023D4|move.l|-$8(a6), -(a7)
0023D8|move.l|-$10(a6), -(a7)
0023DC|jsr|$3ad6.l
0023E2|addq.w|#$8, a7
0023E4|tst.w|d0
0023E6|beq.b|$241c
0023E8|move.l|-$10(a6), d0
0023EC|andi.l|#$c004004, d0
0023F2|cmpi.l|#$c004004, d0
0023F8|bne.b|$241c
0023FA|move.l|-$8(a6), d0
0023FE|andi.l|#$c004000, d0
002404|bne.b|$241c
002406|move.l|-$8(a6), d0
00240A|andi.l|#$8, d0
002410|bne.b|$241c
002412|move.l|a4, -(a7)
002414|jsr|$2ad8.l
00241A|addq.w|#$4, a7
00241C|move.l|-$c(a6), -(a7)
002420|move.l|-$14(a6), -(a7)
002424|jsr|$3ad6.l
00242A|addq.w|#$8, a7
00242C|tst.w|d0
00242E|beq.b|$2464
002430|move.l|-$14(a6), d0
002434|andi.l|#$c004004, d0
00243A|cmpi.l|#$c004004, d0
002440|bne.b|$2464
002442|move.l|-$c(a6), d0
002446|andi.l|#$c004000, d0
00244C|bne.b|$2464
00244E|move.l|-$c(a6), d0
002452|andi.l|#$8, d0
002458|bne.b|$2464
00245A|move.l|a3, -(a7)
00245C|jsr|$2ad8.l
002462|addq.w|#$4, a7
002464|move.l|-$8(a6), -(a7)
002468|move.l|-$10(a6), -(a7)
00246C|jsr|$3ad6.l
002472|addq.w|#$8, a7
002474|tst.w|d0
002476|beq.b|$24f4
002478|move.l|-$10(a6), d0
00247C|andi.l|#$c004004, d0
002482|cmpi.l|#$c004000, d0
002488|bne.b|$24f4
00248A|move.l|-$8(a6), d0
00248E|andi.l|#$c004000, d0
002494|bne.b|$24f4
002496|move.l|a4, -$18(a6)
00249A|move.l|-$8(a6), d0
00249E|andi.l|#$1, d0
0024A4|beq.b|$24b4
0024A6|move.l|a4, -(a7)
0024A8|jsr|$4e14.l
0024AE|addq.w|#$4, a7
0024B0|move.l|d0, -$18(a6)
0024B4|clr.w|-(a7)
0024B6|clr.w|-(a7)
0024B8|moveq|#$1, d0
0024BA|move.w|d0, -(a7)
0024BC|move.l|-$18(a6), -(a7)
0024C0|jsr|$1f92.l
0024C6|lea.l|$a(a7), a7
0024CA|movea.l|-$18(a6), a0
0024CE|moveq|#$7, d0
0024D0|move.w|d0, (a0)
0024D2|movea.l|-$18(a6), a0
0024D6|move.b|$f(a0), d0
0024DA|ext.w|d0
0024DC|movea.l|-$18(a6), a0
0024E0|move.w|d0, $12(a0)
0024E4|move.l|#$4a8e, -(a7)
0024EA|move.l|a4, -(a7)
0024EC|jsr|$4840.l
0024F2|addq.w|#$8, a7
0024F4|move.l|-$c(a6), -(a7)
0024F8|move.l|-$14(a6), -(a7)
0024FC|jsr|$3ad6.l
002502|addq.w|#$8, a7
002504|tst.w|d0
002506|beq.b|$2584
002508|move.l|-$14(a6), d0
00250C|andi.l|#$c004004, d0
002512|cmpi.l|#$c004000, d0
002518|bne.b|$2584
00251A|move.l|-$c(a6), d0
00251E|andi.l|#$c004000, d0
002524|bne.b|$2584
002526|move.l|a3, -$18(a6)
00252A|move.l|-$c(a6), d0
00252E|andi.l|#$1, d0
002534|beq.b|$2544
002536|move.l|a3, -(a7)
002538|jsr|$4e14.l
00253E|addq.w|#$4, a7
002540|move.l|d0, -$18(a6)
002544|clr.w|-(a7)
002546|clr.w|-(a7)
002548|moveq|#$1, d0
00254A|move.w|d0, -(a7)
00254C|move.l|-$18(a6), -(a7)
002550|jsr|$1f92.l
002556|lea.l|$a(a7), a7
00255A|movea.l|-$18(a6), a0
00255E|moveq|#$7, d0
002560|move.w|d0, (a0)
002562|movea.l|-$18(a6), a0
002566|move.b|$f(a0), d0
00256A|ext.w|d0
00256C|movea.l|-$18(a6), a0
002570|move.w|d0, $12(a0)
002574|move.l|#$4a8e, -(a7)
00257A|move.l|a3, -(a7)
00257C|jsr|$4840.l
002582|addq.w|#$8, a7
002584|move.l|-$14(a6), d0
002588|andi.l|#$2, d0
00258E|beq.b|$25a4
002590|clr.w|-(a7)
002592|clr.w|-(a7)
002594|moveq|#$2, d0
002596|move.w|d0, -(a7)
002598|move.l|a3, -(a7)
00259A|jsr|$1f92.l
0025A0|lea.l|$a(a7), a7
0025A4|move.l|-$10(a6), d0
0025A8|andi.l|#$2, d0
0025AE|beq.b|$25c4
0025B0|clr.w|-(a7)
0025B2|clr.w|-(a7)
0025B4|moveq|#$2, d0
0025B6|move.w|d0, -(a7)
0025B8|move.l|a4, -(a7)
0025BA|jsr|$1f92.l
0025C0|lea.l|$a(a7), a7
0025C4|move.l|-$8(a6), d0
0025C8|andi.l|#$8, d0
0025CE|beq.b|$25da
0025D0|move.l|a4, -(a7)
0025D2|jsr|$2ad8.l
0025D8|addq.w|#$4, a7
0025DA|move.l|-$c(a6), d0
0025DE|andi.l|#$8, d0
0025E4|beq.b|$25f0
0025E6|move.l|a3, -(a7)
0025E8|jsr|$2ad8.l
0025EE|addq.w|#$4, a7
0025F0|move.w|(a5), -$1a(a6)
0025F4|moveq|#$ff, d0
0025F6|move.w|d0, -$1e(a6)
0025FA|move.w|d0, -$1c(a6)
0025FE|clr.w|-$30(a6)
002602|clr.w|d0
002604|move.w|d0, -$32(a6)
002608|move.w|d0, -$2e(a6)
00260C|move.w|d0, -$2a(a6)
002610|move.w|d0, -$2c(a6)
002614|move.w|d0, -$26(a6)
002618|movea.l|-$4(a6), a0
00261C|move.l|$a(a0), d0
002620|move.l|d0, -$22(a6)
002624|movea.l|-$22(a6), a0
002628|addq.l|#$1, -$22(a6)
00262C|clr.w|d0
00262E|move.b|(a0), d0
002630|move.w|d0, -$24(a6)
002634|cmpi.w|#$c8, d0
002638|beq.w|$2ace
00263C|tst.w|-$26(a6)
002640|beq.b|$2668
002642|cmpi.w|#$de, -$24(a6)
002648|bne.b|$2650
00264A|clr.w|-$26(a6)
00264E|bra.b|$2624
002650|cmpi.w|#$f3, -$24(a6)
002656|beq.b|$2668
002658|cmpi.w|#$f5, -$24(a6)
00265E|beq.b|$2668
002660|cmpi.w|#$f4, -$24(a6)
002666|bne.b|$2624
002668|move.w|-$24(a6), d0
00266C|subi.w|#$c9, d0
002670|cmpi.w|#$2c, d0
002674|bhi.w|$2782
002678|lsl.w|#$2, d0
00267A|movea.w|d0, a0
00267C|adda.l|#$a2a0, a0
002682|movea.l|(a0), a0
002684|jmp|(a0)
002686|bra.b|$2624
002688|movea.l|-$22(a6), a0
00268C|clr.w|d0
00268E|move.b|(a0), d0
002690|move.w|d0, -$3c(a6)
002694|move.w|-$3c(a6), d0
002698|ext.l|d0
00269A|addi.l|#$a91e, d0
0026A0|bra.w|$2620
0026A4|movea.l|-$22(a6), a0
0026A8|clr.w|d1
0026AA|move.b|(a0), d1
0026AC|move.l|-$22(a6), d0
0026B0|subi.l|#$a91e, d0
0026B6|subq.w|#$1, d0
0026B8|sub.w|d1, d0
0026BA|bra.b|$2690
0026BC|movea.l|-$22(a6), a0
0026C0|clr.w|d1
0026C2|move.b|(a0), d1
0026C4|movea.l|-$22(a6), a0
0026C8|clr.w|d0
0026CA|move.b|$1(a0), d0
0026CE|lsl.w|#$8, d0
0026D0|add.w|d1, d0
0026D2|bra.b|$2690
0026D4|cmpi.w|#$1, $c(a6)
0026DA|beq.b|$26f4
0026DC|cmpi.w|#$2, $c(a6)
0026E2|beq.b|$26f4
0026E4|moveq|#$1, d0
0026E6|move.w|d0, -$26(a6)
0026EA|bra.w|$2624
0026EE|tst.w|$c(a6)
0026F2|bne.b|$26e4
0026F4|clr.w|d0
0026F6|bra.b|$26e6
0026F8|cmpi.w|#$d, $c(a6)
0026FE|bge.b|$26f4
002700|bra.b|$26e4
002702|move.w|-$24(a6), -$2a(a6)
002708|bra.w|$2624
00270C|move.w|-$24(a6), d1
002710|subi.w|#$c9, d1
002714|move.w|-$1a(a6), d0
002718|subi.w|#$14, d0
00271C|muls.w|#$3, d0
002720|move.l|d0, -(a7)
002722|move.w|d1, d0
002724|ext.l|d0
002726|add.l|d0, (a7)
002728|move.l|(a7)+, d0
00272A|movea.l|d0, a0
00272C|adda.l|#$d120, a0
002732|clr.w|d0
002734|move.b|(a0), d0
002736|move.w|d0, -$28(a6)
00273A|move.l|a5, -(a7)
00273C|move.w|-$28(a6), -(a7)
002740|move.w|-$2a(a6), -(a7)
002744|jsr|$73a8.l
00274A|addq.w|#$8, a7
00274C|move.w|d0, -$28(a6)
002750|moveq|#$c, d0
002752|move.w|d0, -(a7)
002754|jsr|$74f0.l
00275A|addq.w|#$2, a7
00275C|move.w|-$28(a6), -(a7)
002760|jsr|$74f0.l
002766|addq.w|#$2, a7
002768|clr.w|-$2a(a6)
00276C|clr.w|-$2c(a6)
002770|bra.w|$2624
002774|clr.w|-(a7)
002776|jsr|$7212.l
00277C|addq.w|#$2, a7
00277E|bra.w|$2624
002782|cmpi.w|#$c8, -$24(a6)
002788|bge.b|$2792
00278A|move.w|-$24(a6), -$28(a6)
002790|bra.b|$273a
002792|move.w|-$24(a6), -(a7)
002796|move.l|#$a80a, -(a7)
00279C|jsr|$79b6.l
0027A2|addq.w|#$6, a7
0027A4|addq.w|#$1, -$2e(a6)
0027A8|bra.w|$2624
0027AC|move.w|-$32(a6), d0
0027B0|addq.w|#$1, -$32(a6)
0027B4|movea.w|d0, a0
0027B6|adda.l|a6, a0
0027B8|move.w|-$24(a6), d0
0027BC|move.b|d0, -$3a(a0)
0027C0|bra.w|$2624
0027C4|addq.w|#$1, -$30(a6)
0027C8|bra.w|$2624
0027CC|move.l|a5, -$18(a6)
0027D0|tst.w|-$30(a6)
0027D4|beq.b|$27ee
0027D6|pea.l|-$3a(a6)
0027DA|move.w|-$32(a6), -(a7)
0027DE|move.w|-$2e(a6), -(a7)
0027E2|move.l|-$18(a6), -(a7)
0027E6|jsr|$4fa2.l
0027EC|bra.b|$2804
0027EE|pea.l|-$3a(a6)
0027F2|move.w|-$32(a6), -(a7)
0027F6|move.w|-$2e(a6), -(a7)
0027FA|move.l|-$18(a6), -(a7)
0027FE|jsr|$53ba.l
002804|lea.l|$c(a7), a7
002808|clr.w|-$30(a6)
00280C|clr.w|d0
00280E|move.w|d0, -$32(a6)
002812|move.w|d0, -$2e(a6)
002816|addq.w|#$1, -$2c(a6)
00281A|bra.w|$2624
00281E|move.l|a4, -$18(a6)
002822|bra.b|$27d0
002824|move.l|a3, -$18(a6)
002828|bra.b|$27d0
00282A|move.b|$e(a5), d0
00282E|ext.w|d0
002830|move.w|d0, -$46(a6)
002834|move.b|$2(a5), -$56(a6)
00283A|moveq|#$7, d0
00283C|move.w|d0, -$58(a6)
002840|lea.l|-$58(a6), a0
002844|move.l|a0, -$18(a6)
002848|bra.b|$27d0
00284A|move.b|$f(a4), d0
00284E|ext.w|d0
002850|move.w|d0, -$46(a6)
002854|move.b|$2(a4), -$56(a6)
00285A|bra.b|$283a
00285C|move.b|$f(a3), d0
002860|ext.w|d0
002862|move.w|d0, -$46(a6)
002866|move.b|$2(a3), -$56(a6)
00286C|bra.b|$283a
00286E|moveq|#$7, d0
002870|move.w|d0, -$58(a6)
002874|movea.l|-$22(a6), a0
002878|addq.l|#$1, -$22(a6)
00287C|clr.w|d0
00287E|move.b|(a0), d0
002880|move.w|d0, -$46(a6)
002884|bra.b|$2840
002886|movea.l|-$22(a6), a0
00288A|addq.l|#$1, -$22(a6)
00288E|clr.w|d0
002890|move.b|(a0), d0
002892|move.w|d0, -$24(a6)
002896|move.w|-$24(a6), d1
00289A|subq.w|#$1, d1
00289C|ext.l|d1
00289E|lsl.l|#$1, d1
0028A0|movea.l|d1, a0
0028A2|adda.l|#$cf34, a0
0028A8|move.w|(a0), d0
0028AA|move.w|d0, -$46(a6)
0028AE|moveq|#$1, d0
0028B0|move.w|d0, -$58(a6)
0028B4|moveq|#$2, d0
0028B6|move.b|d0, -$56(a6)
0028BA|bra.b|$2840
0028BC|move.w|$8(a5), -$46(a6)
0028C2|bra.b|$28ae
0028C4|move.w|$8(a5), d0
0028C8|addq.w|#$1, d0
0028CA|andi.w|#$fffe, d0
0028CE|bra.b|$28aa
0028D0|movea.l|-$22(a6), a0
0028D4|addq.l|#$1, -$22(a6)
0028D8|clr.w|d0
0028DA|move.b|(a0), d0
0028DC|move.w|d0, -$24(a6)
0028E0|move.w|-$24(a6), d1
0028E4|subq.w|#$1, d1
0028E6|ext.l|d1
0028E8|lsl.l|#$2, d1
0028EA|movea.l|d1, a0
0028EC|adda.l|#$cf3a, a0
0028F2|move.l|(a0), d0
0028F4|move.l|d0, -$46(a6)
0028F8|moveq|#$2, d0
0028FA|move.w|d0, -$58(a6)
0028FE|moveq|#$4, d0
002900|bra.b|$28b6
002902|clr.l|d0
002904|move.w|-$3e(a6), d0
002908|bra.b|$28f4
00290A|move.w|-$3e(a6), d0
00290E|not.w|d0
002910|swap|d0
002912|clr.w|d0
002914|swap|d0
002916|bra.b|$28f4
002918|movea.l|-$22(a6), a0
00291C|addq.l|#$1, -$22(a6)
002920|clr.w|d0
002922|move.b|(a0), d0
002924|move.w|d0, -$24(a6)
002928|moveq|#$6, d0
00292A|move.w|d0, -$58(a6)
00292E|move.w|-$24(a6), d0
002932|subq.w|#$1, d0
002934|ext.l|d0
002936|lsl.l|#$2, d0
002938|movea.l|d0, a0
00293A|adda.l|#$cf42, a0
002940|move.l|(a0), -(a7)
002942|jsr|$628.l
002948|addq.w|#$4, a7
00294A|move.l|d0, -$42(a6)
00294E|moveq|#$6, d0
002950|move.w|d0, -$44(a6)
002954|clr.w|-$46(a6)
002958|bra.w|$2840
00295C|move.l|a4, -(a7)
00295E|jsr|$2b2c.l
002964|addq.w|#$4, a7
002966|bra.w|$28aa
00296A|move.l|a3, -(a7)
00296C|bra.b|$295e
00296E|move.w|-$2c(a6), d0
002972|addq.w|#$1, -$2c(a6)
002976|move.w|d0, -(a7)
002978|move.w|-$28(a6), -(a7)
00297C|jsr|$4f5a.l
002982|addq.w|#$4, a7
002984|bra.w|$2624
002988|tst.w|-$1c(a6)
00298C|bge.b|$2998
00298E|jsr|$762e.l
002994|move.w|d0, -$1c(a6)
002998|move.w|-$1c(a6), -$42(a6)
00299E|moveq|#$5, d0
0029A0|move.w|d0, -$58(a6)
0029A4|bra.b|$294e
0029A6|tst.w|-$1e(a6)
0029AA|bge.b|$29b6
0029AC|jsr|$762e.l
0029B2|move.w|d0, -$1e(a6)
0029B6|move.w|-$1e(a6), -$42(a6)
0029BC|bra.b|$299e
0029BE|tst.w|-$1c(a6)
0029C2|bge.b|$29ce
0029C4|jsr|$762e.l
0029CA|move.w|d0, -$1c(a6)
0029CE|moveq|#$2, d0
0029D0|move.w|d0, -(a7)
0029D2|jsr|$74f0.l
0029D8|addq.w|#$2, a7
0029DA|move.w|-$1c(a6), -(a7)
0029DE|jsr|$75a6.l
0029E4|bra.w|$277c
0029E8|tst.w|-$1e(a6)
0029EC|bge.b|$29f8
0029EE|jsr|$762e.l
0029F4|move.w|d0, -$1e(a6)
0029F8|moveq|#$2, d0
0029FA|move.w|d0, -(a7)
0029FC|jsr|$74f0.l
002A02|addq.w|#$2, a7
002A04|move.w|-$1e(a6), -(a7)
002A08|bra.b|$29de
002A0A|move.w|$e(a6), -$42(a6)
002A10|bra.b|$299e
002A12|moveq|#$c, d0
002A14|move.w|d0, -(a7)
002A16|jsr|$74f0.l
002A1C|addq.w|#$2, a7
002A1E|move.w|-$24(a6), d1
002A22|subi.w|#$e8, d1
002A26|move.w|$c(a6), d0
002A2A|addq.w|#$7, d0
002A2C|muls.w|#$3, d0
002A30|move.l|d0, -(a7)
002A32|move.w|d1, d0
002A34|ext.l|d0
002A36|add.l|d0, (a7)
002A38|move.l|(a7)+, d0
002A3A|movea.l|d0, a0
002A3C|adda.l|#$d120, a0
002A42|clr.w|d0
002A44|move.b|(a0), d0
002A46|move.w|d0, -(a7)
002A48|jsr|$74f0.l
002A4E|addq.w|#$2, a7
002A50|bra.w|$276c
002A54|moveq|#$c, d0
002A56|move.w|d0, -(a7)
002A58|jsr|$74f0.l
002A5E|addq.w|#$2, a7
002A60|move.w|$c(a6), d0
002A64|addi.w|#$1b, d0
002A68|move.w|d0, -$28(a6)
002A6C|cmpi.w|#$ec, -$24(a6)
002A72|bne.b|$2a96
002A74|cmpi.w|#$2a, -$28(a6)
002A7A|blt.b|$2a88
002A7C|cmpi.w|#$2d, -$28(a6)
002A82|bgt.b|$2a88
002A84|addq.w|#$4, -$28(a6)
002A88|move.w|-$28(a6), d0
002A8C|subi.w|#$14, d0
002A90|muls.w|#$3, d0
002A94|bra.b|$2a3a
002A96|cmpi.w|#$eb, -$24(a6)
002A9C|bne.b|$2ab6
002A9E|move.w|-$28(a6), d0
002AA2|subi.w|#$28, d0
002AA6|movea.w|d0, a0
002AA8|adda.l|#$d254, a0
002AAE|move.b|(a0), d0
002AB0|ext.w|d0
002AB2|move.w|d0, -$28(a6)
002AB6|move.w|-$28(a6), d0
002ABA|subi.w|#$14, d0
002ABE|muls.w|#$3, d0
002AC2|movea.l|d0, a0
002AC4|adda.l|#$d122, a0
002ACA|bra.w|$2a42
002ACE|movem.l|-$64(a6), a3-a5
002AD4|unlk|a6
002AD6|rts|
002AD8|link.w|a6, #$fffc
002ADC|movem.l|a5, (a7)
002AE0|move.l|$8(a6), -(a7)
002AE4|jsr|$4e14.l
002AEA|addq.w|#$4, a7
002AEC|movea.l|d0, a5
002AEE|clr.w|-(a7)
002AF0|clr.w|-(a7)
002AF2|moveq|#$1, d0
002AF4|move.w|d0, -(a7)
002AF6|move.l|a5, -(a7)
002AF8|jsr|$1f92.l
002AFE|lea.l|$a(a7), a7
002B02|moveq|#$7, d0
002B04|move.w|d0, (a5)
002B06|move.b|$f(a5), d0
002B0A|ext.w|d0
002B0C|move.w|d0, $12(a5)
002B10|move.l|#$4a8e, -(a7)
002B16|move.l|$8(a6), -(a7)
002B1A|jsr|$4840.l
002B20|addq.w|#$8, a7
002B22|movem.l|-$4(a6), a5
002B28|unlk|a6
002B2A|rts|
002B2C|link.w|a6, #$fff4
002B30|movem.l|d6-d7/a5, (a7)
002B34|movea.l|$8(a6), a5
002B38|move.l|$a(a5), d0
002B3C|andi.l|#$3c0000, d0
002B42|bne.b|$2b52
002B44|move.l|#$a817, -(a7)
002B4A|jsr|$79b6.l
002B50|addq.w|#$4, a7
002B52|move.w|(a5), d0
002B54|move.w|d0, d6
002B56|cmpi.w|#$49, d0
002B5A|bne.b|$2b62
002B5C|movea.l|$12(a5), a5
002B60|bra.b|$2b52
002B62|cmpi.w|#$1, d6
002B66|bne.b|$2b6e
002B68|move.w|$12(a5), d7
002B6C|bra.b|$2b8a
002B6E|move.l|$a(a5), d0
002B72|andi.l|#$c0000, d0
002B78|beq.b|$2b84
002B7A|move.l|$12(a5), d0
002B7E|lsr.l|#$8, d0
002B80|lsr.l|#$8, d0
002B82|bra.b|$2b88
002B84|move.w|$14(a5), d0
002B88|move.w|d0, d7
002B8A|move.l|$a(a5), d0
002B8E|andi.l|#$280000, d0
002B94|beq.b|$2b9c
002B96|move.w|d7, d0
002B98|not.w|d0
002B9A|move.w|d0, d7
002B9C|clr.w|d6
002B9E|move.w|d7, d0
002BA0|andi.w|#$1, d0
002BA4|bne.b|$2bac
002BA6|asr.w|#$1, d7
002BA8|addq.w|#$1, d6
002BAA|bra.b|$2b9e
002BAC|move.w|d6, d0
002BAE|movem.l|-$c(a6), d6-d7/a5
002BB4|unlk|a6
002BB6|rts|
002BB8|link.w|a6, #$ffec
002BBC|movem.l|d5-d7/a4-a5, (a7)
002BC0|movea.l|$8(a6), a5
002BC4|move.w|(a5), d6
002BC6|cmpi.w|#$1, d6
002BCA|beq.b|$2bec
002BCC|cmpi.w|#$2, d6
002BD0|beq.b|$2bec
002BD2|cmpi.w|#$3, d6
002BD6|beq.b|$2bec
002BD8|cmpi.w|#$5, d6
002BDC|beq.b|$2bec
002BDE|cmpi.w|#$6, d6
002BE2|beq.b|$2bec
002BE4|cmpi.w|#$33, d6
002BE8|bne.w|$2d72
002BEC|movea.l|$a820.l, a4
002BF2|move.l|a4, d0
002BF4|beq.w|$2c82
002BF8|cmp.w|$4(a4), d6
002BFC|bne.b|$2c0e
002BFE|cmpi.w|#$1, d6
002C02|bne.b|$2c12
002C04|move.w|$8(a4), d0
002C08|cmp.w|$12(a5), d0
002C0C|beq.b|$2c82
002C0E|movea.l|(a4), a4
002C10|bra.b|$2bf2
002C12|cmpi.w|#$2, d6
002C16|bne.b|$2c22
002C18|move.l|$8(a4), d0
002C1C|cmp.l|$12(a5), d0
002C20|bra.b|$2c80
002C22|cmpi.w|#$3, d6
002C26|bne.b|$2c52
002C28|clr.w|d7
002C2A|cmpi.w|#$8, d7
002C2E|bge.b|$2c4c
002C30|movea.w|d7, a0
002C32|adda.l|a5, a0
002C34|move.b|$12(a0), d1
002C38|ext.w|d1
002C3A|movea.w|d7, a0
002C3C|adda.l|a4, a0
002C3E|move.b|$8(a0), d0
002C42|ext.w|d0
002C44|cmp.w|d1, d0
002C46|bne.b|$2c4c
002C48|addq.w|#$1, d7
002C4A|bra.b|$2c2a
002C4C|cmpi.w|#$8, d7
002C50|bra.b|$2c80
002C52|cmpi.w|#$5, d6
002C56|bne.b|$2c68
002C58|move.w|$8(a4), d0
002C5C|cmp.w|$16(a5), d0
002C60|bne.b|$2c0e
002C62|move.w|$a(a4), d0
002C66|bra.b|$2c7c
002C68|cmpi.w|#$6, d6
002C6C|bne.b|$2c0e
002C6E|move.l|$8(a4), d0
002C72|cmp.l|$16(a5), d0
002C76|bne.b|$2c0e
002C78|move.w|$c(a4), d0
002C7C|cmp.w|$12(a5), d0
002C80|bne.b|$2c0e
002C82|move.l|a4, d0
002C84|bne.w|$2d60
002C88|moveq|#$10, d0
002C8A|move.w|d0, -(a7)
002C8C|jsr|$7ccc.l
002C92|addq.w|#$2, a7
002C94|movea.l|d0, a4
002C96|move.l|a4, d0
002C98|beq.w|$2d60
002C9C|move.l|$a820.l, (a4)
002CA2|move.l|a4, $a820.l
002CA8|move.w|d6, $4(a4)
002CAC|jsr|$762e.l
002CB2|move.w|d0, $6(a4)
002CB6|cmpi.w|#$1, d6
002CBA|bne.b|$2cc4
002CBC|move.w|$12(a5), $8(a4)
002CC2|bra.b|$2d18
002CC4|cmpi.w|#$2, d6
002CC8|bne.b|$2cd2
002CCA|move.l|$12(a5), $8(a4)
002CD0|bra.b|$2d18
002CD2|cmpi.w|#$3, d6
002CD6|bne.b|$2cf2
002CD8|clr.w|d7
002CDA|cmpi.w|#$8, d7
002CDE|bge.b|$2d18
002CE0|movea.w|d7, a0
002CE2|adda.l|a4, a0
002CE4|movea.w|d7, a1
002CE6|adda.l|a5, a1
002CE8|move.b|$12(a1), $8(a0)
002CEE|addq.w|#$1, d7
002CF0|bra.b|$2cda
002CF2|cmpi.w|#$5, d6
002CF6|bne.b|$2d06
002CF8|move.w|$16(a5), $8(a4)
002CFE|move.w|$12(a5), $a(a4)
002D04|bra.b|$2d18
002D06|cmpi.w|#$6, d6
002D0A|bne.b|$2d18
002D0C|move.l|$16(a5), $8(a4)
002D12|move.w|$12(a5), $c(a4)
002D18|moveq|#$1, d0
002D1A|move.w|d0, -(a7)
002D1C|jsr|$7642.l
002D22|addq.w|#$2, a7
002D24|move.w|d0, d5
002D26|move.w|$6(a4), -(a7)
002D2A|jsr|$608.l
002D30|addq.w|#$2, a7
002D32|cmpi.w|#$5, d6
002D36|beq.b|$2d3e
002D38|cmpi.w|#$6, d6
002D3C|bne.b|$2d42
002D3E|moveq|#$8, d0
002D40|bra.b|$2d48
002D42|move.b|$2(a5), d0
002D46|ext.w|d0
002D48|move.w|d0, -(a7)
002D4A|move.l|a5, -(a7)
002D4C|jsr|$5b06.l
002D52|addq.w|#$6, a7
002D54|move.w|d5, -(a7)
002D56|jsr|$7642.l
002D5C|addq.w|#$2, a7
002D5E|bra.b|$2d80
002D60|move.l|a4, d0
002D62|bne.b|$2d80
002D64|move.l|#$a824, -(a7)
002D6A|jsr|$79da.l
002D70|bra.b|$2d7e
002D72|move.l|#$a830, -(a7)
002D78|jsr|$79b6.l
002D7E|addq.w|#$4, a7
002D80|moveq|#$5, d0
002D82|move.w|d0, (a5)
002D84|move.w|$6(a4), $16(a5)
002D8A|moveq|#$1, d0
002D8C|move.w|d0, $14(a5)
002D90|clr.w|$12(a5)
002D94|cmpi.w|#$33, d6
002D98|bne.b|$2daa
002D9A|move.l|(a4), $a820.l
002DA0|move.l|a4, -(a7)
002DA2|jsr|$7ce4.l
002DA8|addq.w|#$4, a7
002DAA|movem.l|-$14(a6), d5-d7/a4-a5
002DB0|unlk|a6
002DB2|rts|
002DB4|link.w|a6, #$0
002DB8|move.w|$8(a6), d0
002DBC|muls.w|#$c, d0
002DC0|movea.l|d0, a0
002DC2|adda.l|#$d007, a0
002DC8|move.b|(a0), d0
002DCA|ext.w|d0
002DCC|unlk|a6
002DCE|rts|
002DD0|link.w|a6, #$0
002DD4|move.w|$8(a6), d0
002DD8|muls.w|#$c, d0
002DDC|movea.l|d0, a0
002DDE|adda.l|#$d008, a0
002DE4|move.b|(a0), d0
002DE6|ext.w|d0
002DE8|unlk|a6
002DEA|rts|
002DEC|link.w|a6, #$0
002DF0|move.w|$8(a6), d0
002DF4|muls.w|#$c, d0
002DF8|movea.l|d0, a0
002DFA|adda.l|#$d006, a0
002E00|move.b|(a0), d0
002E02|ext.w|d0
002E04|unlk|a6
002E06|rts|
002E08|link.w|a6, #$0
002E0C|move.w|$8(a6), d0
002E10|muls.w|#$c, d0
002E14|movea.l|d0, a0
002E16|adda.l|#$d00a, a0
002E1C|move.w|$d77e.l, d0
002E22|and.w|(a0), d0
002E24|beq.b|$2e2a
002E26|moveq|#$1, d0
002E28|bra.b|$2e2c
002E2A|clr.w|d0
002E2C|unlk|a6
002E2E|rts|
002E30|link.w|a6, #$0
002E34|move.w|$8(a6), d0
002E38|muls.w|#$c, d0
002E3C|movea.l|d0, a0
002E3E|adda.l|#$d00a, a0
002E44|move.w|(a0), d0
002E46|or.w|d0, $d77e.l
002E4C|unlk|a6
002E4E|rts|
002E50|link.w|a6, #$0
002E54|move.w|$8(a6), d0
002E58|muls.w|#$c, d0
002E5C|movea.l|d0, a0
002E5E|adda.l|#$d00a, a0
002E64|move.w|(a0), d0
002E66|not.w|d0
002E68|and.w|d0, $d77e.l
002E6E|unlk|a6
002E70|rts|
002E72|link.w|a6, #$fff4
002E76|movem.l|d6-d7/a5, (a7)
002E7A|move.w|$c(a6), d7
002E7E|movea.l|$8(a6), a0
002E82|move.b|$2(a0), d1
002E86|ext.w|d1
002E88|muls.w|#$a, d1
002E8C|movea.l|d1, a0
002E8E|adda.l|#$d1ce, a0
002E94|move.w|(a0), d0
002E96|move.w|d0, d6
002E98|or.w|$d77e.l, d7
002E9E|cmpi.w|#$2, $e(a6)
002EA4|beq.b|$2eac
002EA6|or.w|$d780.l, d7
002EAC|movea.l|#$d0cc, a5
002EB2|suba.w|#$c, a5
002EB6|move.l|a5, d0
002EB8|cmpi.l|#$d018, d0
002EBE|bcs.b|$2eec
002EC0|move.w|d7, d0
002EC2|and.w|$a(a5), d0
002EC6|bne.b|$2eb2
002EC8|tst.w|$e(a6)
002ECC|bne.b|$2ed8
002ECE|move.w|d6, d0
002ED0|and.w|$2(a5), d0
002ED4|bne.b|$2ede
002ED6|bra.b|$2eb2
002ED8|move.w|d6, d0
002EDA|and.w|(a5), d0
002EDC|beq.b|$2eb2
002EDE|move.l|a5, d0
002EE0|subi.l|#$d000, d0
002EE6|divs.w|#$c, d0
002EEA|bra.b|$2eee
002EEC|moveq|#$ff, d0
002EEE|movem.l|-$c(a6), d6-d7/a5
002EF4|unlk|a6
002EF6|rts|
002EF8|link.w|a6, #$fff8
002EFC|movem.l|d6-d7, (a7)
002F00|move.w|$8(a6), d7
002F04|move.w|$a(a6), d6
002F08|cmpi.w|#$15, d7
002F0C|bne.b|$2f12
002F0E|move.w|d6, d7
002F10|bra.b|$2f34
002F12|cmpi.w|#$16, d7
002F16|bne.b|$2f22
002F18|move.w|d6, -(a7)
002F1A|jsr|$2dd0.l
002F20|bra.b|$2f30
002F22|cmpi.w|#$17, d7
002F26|bne.b|$2f34
002F28|move.w|d6, -(a7)
002F2A|jsr|$2db4.l
002F30|addq.w|#$2, a7
002F32|move.w|d0, d7
002F34|move.w|d7, d0
002F36|movem.l|-$8(a6), d6-d7
002F3C|unlk|a6
002F3E|rts|
002F40|link.w|a6, #$ffea
002F44|movem.l|d7/a3-a5, (a7)
002F48|movea.l|$8(a6), a5
002F4C|move.w|(a5), d7
002F4E|cmpi.w|#$3d, d7
002F52|bne.b|$2fb4
002F54|moveq|#$12, d0
002F56|move.w|d0, -(a7)
002F58|clr.w|-(a7)
002F5A|pea.l|$12(a5)
002F5E|jsr|$7d6.l
002F64|addq.w|#$8, a7
002F66|tst.w|d0
002F68|beq.b|$2f82
002F6A|move.w|$e(a6), -(a7)
002F6E|move.w|$c(a6), -(a7)
002F72|pea.l|$16(a5)
002F76|jsr|$7d6.l
002F7C|addq.w|#$8, a7
002F7E|tst.w|d0
002F80|bne.b|$2f88
002F82|clr.w|d0
002F84|bra.w|$3380
002F88|movea.l|$16(a5), a1
002F8C|movea.l|$12(a5), a0
002F90|move.w|$10(a0), d0
002F94|or.w|$10(a1), d0
002F98|move.w|d0, $10(a5)
002F9C|movea.l|$16(a5), a0
002FA0|move.b|$e(a0), $e(a5)
002FA6|movea.l|$16(a5), a0
002FAA|move.b|$f(a0), $f(a5)
002FB0|bra.w|$337e
002FB4|cmpi.w|#$37, d7
002FB8|bne.w|$306a
002FBC|clr.w|-(a7)
002FBE|moveq|#$9, d0
002FC0|move.w|d0, -(a7)
002FC2|pea.l|$12(a5)
002FC6|jsr|$7d6.l
002FCC|addq.w|#$8, a7
002FCE|tst.w|d0
002FD0|beq.b|$2f82
002FD2|movea.l|$16(a5), a4
002FD6|move.w|$e(a6), -(a7)
002FDA|move.w|$c(a6), -(a7)
002FDE|pea.l|$12(a4)
002FE2|jsr|$7d6.l
002FE8|addq.w|#$8, a7
002FEA|tst.w|d0
002FEC|beq.b|$2f82
002FEE|moveq|#$11, d0
002FF0|move.b|d0, $f(a4)
002FF4|cmpi.w|#$1, $c(a6)
002FFA|beq.b|$3004
002FFC|cmpi.w|#$2, $c(a6)
003002|bne.b|$301a
003004|movea.l|$12(a4), a0
003008|move.b|$f(a0), d0
00300C|ext.w|d0
00300E|move.w|d0, $e(a6)
003012|move.w|$e(a6), d0
003016|move.b|d0, $f(a4)
00301A|move.w|$e(a6), -(a7)
00301E|move.w|$c(a6), -(a7)
003022|pea.l|$16(a4)
003026|jsr|$7d6.l
00302C|addq.w|#$8, a7
00302E|tst.w|d0
003030|beq.w|$2f82
003034|moveq|#$11, d0
003036|move.b|d0, $e(a4)
00303A|movea.l|$16(a4), a1
00303E|movea.l|$12(a4), a0
003042|move.w|$10(a0), d0
003046|or.w|$10(a1), d0
00304A|move.w|d0, $10(a4)
00304E|move.b|$f(a4), $f(a5)
003054|moveq|#$11, d0
003056|move.b|d0, $e(a5)
00305A|movea.l|$12(a5), a0
00305E|move.w|$10(a0), d0
003062|or.w|$10(a4), d0
003066|bra.w|$337a
00306A|cmpi.w|#$9, $c(a6)
003070|bne.w|$3218
003074|cmpi.w|#$36, d7
003078|bne.b|$308e
00307A|tst.w|$e(a6)
00307E|bne.b|$3088
003080|moveq|#$1, d0
003082|move.w|d0, -(a7)
003084|bra.w|$335c
003088|clr.w|-(a7)
00308A|bra.w|$335c
00308E|cmpi.w|#$49, d7
003092|bne.b|$30a8
003094|movea.l|$12(a5), a4
003098|cmpi.w|#$1, (a4)
00309C|beq.w|$337e
0030A0|cmpi.w|#$2, (a4)
0030A4|beq.w|$337e
0030A8|cmpi.w|#$3f, d7
0030AC|beq.b|$30b6
0030AE|cmpi.w|#$40, d7
0030B2|bne.w|$3136
0030B6|move.w|$e(a6), -$6(a6)
0030BC|cmpi.w|#$40, d7
0030C0|bne.b|$30c6
0030C2|moveq|#$1, d0
0030C4|bra.b|$30c8
0030C6|clr.w|d0
0030C8|cmp.w|$e(a6), d0
0030CC|beq.b|$30de
0030CE|tst.w|-$6(a6)
0030D2|bne.b|$30d8
0030D4|moveq|#$1, d0
0030D6|bra.b|$30da
0030D8|clr.w|d0
0030DA|move.w|d0, -$6(a6)
0030DE|move.w|-$6(a6), -(a7)
0030E2|moveq|#$9, d0
0030E4|move.w|d0, -(a7)
0030E6|pea.l|$12(a5)
0030EA|jsr|$7d6.l
0030F0|addq.w|#$8, a7
0030F2|tst.w|d0
0030F4|beq.w|$2f82
0030F8|move.w|$e(a6), -(a7)
0030FC|moveq|#$9, d0
0030FE|move.w|d0, -(a7)
003100|pea.l|$16(a5)
003104|jsr|$7d6.l
00310A|addq.w|#$8, a7
00310C|tst.w|d0
00310E|beq.w|$2f82
003112|movea.l|$16(a5), a1
003116|movea.l|$12(a5), a0
00311A|move.w|$10(a0), d0
00311E|or.w|$10(a1), d0
003122|move.w|d0, $10(a5)
003126|moveq|#$11, d0
003128|move.b|d0, $f(a5)
00312C|moveq|#$11, d0
00312E|move.b|d0, $e(a5)
003132|bra.w|$337e
003136|moveq|#$29, d0
003138|move.w|d0, -$4(a6)
00313C|clr.w|-$2(a6)
003140|cmpi.w|#$28, d7
003144|blt.w|$31e0
003148|cmpi.w|#$31, d7
00314C|bgt.w|$31e0
003150|move.w|d7, -$4(a6)
003154|clr.w|-(a7)
003156|move.l|$16(a5), -(a7)
00315A|jsr|$1f1a.l
003160|addq.w|#$6, a7
003162|tst.w|d0
003164|beq.b|$31e0
003166|movea.l|$12(a5), a0
00316A|move.w|(a0), d0
00316C|cmpi.w|#$37, d0
003170|beq.b|$31e0
003172|cmpi.w|#$30, -$4(a6)
003178|bne.b|$317e
00317A|moveq|#$28, d0
00317C|bra.b|$3188
00317E|cmpi.w|#$2e, -$4(a6)
003184|bne.b|$318c
003186|moveq|#$29, d0
003188|move.w|d0, -$4(a6)
00318C|movea.l|$12(a5), a4
003190|moveq|#$1, d0
003192|move.w|d0, -$2(a6)
003196|move.w|(a4), d0
003198|move.w|d0, d7
00319A|cmpi.w|#$3d, d0
00319E|bne.b|$31a6
0031A0|movea.l|$16(a4), a4
0031A4|bra.b|$3196
0031A6|cmpi.w|#$28, d7
0031AA|blt.b|$31b2
0031AC|cmpi.w|#$31, d7
0031B0|ble.b|$31c4
0031B2|cmpi.w|#$36, d7
0031B6|beq.b|$31c4
0031B8|cmpi.w|#$3f, d7
0031BC|beq.b|$31c4
0031BE|cmpi.w|#$40, d7
0031C2|bne.b|$31e0
0031C4|move.w|-$4(a6), d0
0031C8|subi.w|#$28, d0
0031CC|cmpi.w|#$8, d0
0031D0|bhi.b|$31e0
0031D2|lsl.w|#$2, d0
0031D4|movea.w|d0, a0
0031D6|adda.l|#$a354, a0
0031DC|movea.l|(a0), a0
0031DE|jmp|(a0)
0031E0|tst.w|$e(a6)
0031E4|bne.b|$31fe
0031E6|move.w|-$4(a6), d0
0031EA|subi.w|#$28, d0
0031EE|movea.w|d0, a0
0031F0|adda.l|#$d25e, a0
0031F6|move.b|(a0), d0
0031F8|ext.w|d0
0031FA|move.w|d0, -$4(a6)
0031FE|move.w|-$4(a6), d0
003202|subi.w|#$1b, d0
003206|move.w|d0, $c(a6)
00320A|moveq|#$12, d0
00320C|move.w|d0, $e(a6)
003210|tst.w|-$2(a6)
003214|bne.w|$3358
003218|cmpi.w|#$3e, d7
00321C|bne.w|$32fc
003220|move.w|#$c707, $10(a5)
003226|tst.l|$16(a5)
00322A|beq.b|$324a
00322C|pea.l|$16(a5)
003230|jsr|$3458.l
003236|addq.w|#$4, a7
003238|tst.w|d0
00323A|beq.w|$2f82
00323E|movea.l|$16(a5), a0
003242|move.w|$10(a0), d0
003246|or.w|d0, $10(a5)
00324A|movea.l|$12(a5), a4
00324E|move.l|$a(a4), d0
003252|andi.l|#$c004000, d0
003258|bne.b|$32a0
00325A|move.l|$a(a4), d0
00325E|andi.l|#$1, d0
003264|bne.b|$3274
003266|move.l|#$a840, -(a7)
00326C|jsr|$79b6.l
003272|addq.w|#$4, a7
003274|move.l|a4, -(a7)
003276|jsr|$4e14.l
00327C|addq.w|#$4, a7
00327E|movea.l|d0, a4
003280|moveq|#$13, d0
003282|move.w|d0, -(a7)
003284|moveq|#$1, d0
003286|move.w|d0, -(a7)
003288|move.l|a4, -(a7)
00328A|jsr|$2f40.l
003290|addq.w|#$8, a7
003292|tst.w|d0
003294|beq.w|$2f82
003298|move.w|$10(a4), d0
00329C|or.w|d0, $10(a5)
0032A0|moveq|#$11, d0
0032A2|move.b|d0, $e(a5)
0032A6|move.b|$2(a5), d0
0032AA|ext.w|d0
0032AC|muls.w|#$a, d0
0032B0|movea.l|d0, a0
0032B2|adda.l|#$d1c8, a0
0032B8|move.b|(a0), $f(a5)
0032BC|cmpi.w|#$1, $c(a6)
0032C2|beq.b|$32cc
0032C4|cmpi.w|#$2, $c(a6)
0032CA|bne.b|$32e6
0032CC|cmpi.w|#$11, $e(a6)
0032D2|bge.w|$337e
0032D6|move.b|$f(a5), d1
0032DA|ext.w|d1
0032DC|move.w|$e(a6), d0
0032E0|cmp.w|d1, d0
0032E2|beq.w|$337e
0032E6|move.w|$e(a6), -(a7)
0032EA|move.w|$c(a6), -(a7)
0032EE|move.l|a5, -(a7)
0032F0|jsr|$338a.l
0032F6|addq.w|#$8, a7
0032F8|bra.w|$337e
0032FC|move.w|$e(a6), -(a7)
003300|move.w|$c(a6), -(a7)
003304|move.l|a5, -(a7)
003306|jsr|$3b5e.l
00330C|addq.w|#$8, a7
00330E|tst.w|d0
003310|beq.b|$3324
003312|cmpi.w|#$1, $c(a6)
003318|beq.b|$32cc
00331A|cmpi.w|#$2, $c(a6)
003320|bne.b|$337e
003322|bra.b|$32cc
003324|cmpi.w|#$2, $c(a6)
00332A|beq.w|$2f82
00332E|moveq|#$12, d0
003330|move.w|d0, -(a7)
003332|moveq|#$2, d0
003334|move.w|d0, -(a7)
003336|move.l|a5, -(a7)
003338|jsr|$3b5e.l
00333E|addq.w|#$8, a7
003340|tst.w|d0
003342|beq.w|$2f82
003346|bra.b|$32e6
003348|tst.w|$e(a6)
00334C|bne.b|$3352
00334E|moveq|#$1, d0
003350|bra.b|$3354
003352|clr.w|d0
003354|move.w|d0, $e(a6)
003358|move.w|$e(a6), -(a7)
00335C|move.w|$c(a6), -(a7)
003360|pea.l|$12(a5)
003364|jsr|$7d6.l
00336A|addq.w|#$8, a7
00336C|tst.w|d0
00336E|beq.w|$2f82
003372|movea.l|$12(a5), a0
003376|move.w|$10(a0), d0
00337A|move.w|d0, $10(a5)
00337E|moveq|#$1, d0
003380|movem.l|-$16(a6), d7/a3-a5
003386|unlk|a6
003388|rts|
00338A|link.w|a6, #$ffde
00338E|movem.l|a4-a5, (a7)
003392|movea.l|$8(a6), a5
003396|move.l|a5, -(a7)
003398|jsr|$1d14.l
00339E|addq.w|#$4, a7
0033A0|movea.l|d0, a4
0033A2|move.l|a5, -(a7)
0033A4|jsr|$4e78.l
0033AA|addq.w|#$4, a7
0033AC|moveq|#$7, d0
0033AE|move.w|d0, -$1a(a6)
0033B2|move.b|$2(a5), -$18(a6)
0033B8|move.w|$8(a5), -$12(a6)
0033BE|move.b|$f(a5), d0
0033C2|ext.w|d0
0033C4|move.w|d0, -$8(a6)
0033C8|moveq|#$4a, d0
0033CA|move.w|d0, (a5)
0033CC|lea.l|-$1a(a6), a0
0033D0|move.l|a0, $12(a5)
0033D4|clr.l|$16(a5)
0033D8|move.l|#$4a8e, -(a7)
0033DE|move.l|a5, -(a7)
0033E0|jsr|$4840.l
0033E6|addq.w|#$8, a7
0033E8|move.w|$e(a6), -(a7)
0033EC|move.w|$c(a6), -(a7)
0033F0|move.l|a5, -(a7)
0033F2|jsr|$2f40.l
0033F8|addq.w|#$8, a7
0033FA|tst.w|d0
0033FC|bne.b|$340c
0033FE|move.l|#$a84d, -(a7)
003404|jsr|$79b6.l
00340A|addq.w|#$4, a7
00340C|move.l|a4, $12(a5)
003410|move.w|$10(a4), $10(a5)
003416|cmpi.w|#$11, $e(a6)
00341C|bge.b|$342c
00341E|move.w|$e(a6), -(a7)
003422|move.l|a5, -(a7)
003424|jsr|$3436.l
00342A|addq.w|#$6, a7
00342C|movem.l|-$22(a6), a4-a5
003432|unlk|a6
003434|rts|
003436|link.w|a6, #$0
00343A|move.w|$c(a6), d0
00343E|muls.w|#$c, d0
003442|movea.l|d0, a0
003444|adda.l|#$d00a, a0
00344A|move.w|(a0), d0
00344C|movea.l|$8(a6), a0
003450|or.w|d0, $10(a0)
003454|unlk|a6
003456|rts|
003458|link.w|a6, #$fff8
00345C|movem.l|a4-a5, (a7)
003460|movea.l|$8(a6), a5
003464|movea.l|(a5), a4
003466|move.l|a4, d0
003468|bne.b|$346e
00346A|moveq|#$1, d0
00346C|bra.b|$34e4
00346E|cmpi.w|#$48, (a4)
003472|bne.b|$34c2
003474|pea.l|$12(a4)
003478|jsr|$3458.l
00347E|addq.w|#$4, a7
003480|tst.w|d0
003482|bne.b|$3488
003484|clr.w|d0
003486|bra.b|$34e4
003488|pea.l|$16(a4)
00348C|jsr|$3458.l
003492|addq.w|#$4, a7
003494|tst.w|d0
003496|beq.b|$3484
003498|clr.w|$10(a4)
00349C|tst.l|$12(a4)
0034A0|beq.b|$34ae
0034A2|movea.l|$12(a4), a0
0034A6|move.w|$10(a0), d0
0034AA|or.w|d0, $10(a4)
0034AE|tst.l|$16(a4)
0034B2|beq.b|$346a
0034B4|movea.l|$16(a4), a0
0034B8|move.w|$10(a0), d0
0034BC|or.w|d0, $10(a4)
0034C0|bra.b|$346a
0034C2|cmpi.b|#$d, $2(a4)
0034C8|bne.b|$34d2
0034CA|moveq|#$7, d0
0034CC|move.w|d0, -(a7)
0034CE|moveq|#$1, d0
0034D0|bra.b|$34d8
0034D2|moveq|#$12, d0
0034D4|move.w|d0, -(a7)
0034D6|moveq|#$3, d0
0034D8|move.w|d0, -(a7)
0034DA|move.l|a5, -(a7)
0034DC|jsr|$7d6.l
0034E2|addq.w|#$8, a7
0034E4|movem.l|-$8(a6), a4-a5
0034EA|unlk|a6
0034EC|rts|
0034EE|link.w|a6, #$ffec
0034F2|movem.l|d6-d7/a4-a5, (a7)
0034F6|moveq|#$1, d6
0034F8|movea.l|$8(a6), a5
0034FC|move.w|(a5), d7
0034FE|cmpi.w|#$42, d7
003502|beq.b|$3516
003504|cmpi.w|#$41, d7
003508|beq.b|$3516
00350A|cmpi.w|#$4a, d7
00350E|beq.b|$3516
003510|cmpi.w|#$49, d7
003514|bne.b|$3518
003516|moveq|#$2, d6
003518|tst.w|$c(a6)
00351C|beq.b|$3524
00351E|move.l|$16(a5), d0
003522|bra.b|$3528
003524|move.l|$12(a5), d0
003528|movea.l|d0, a5
00352A|move.l|$a(a5), d0
00352E|andi.l|#$10013800, d0
003534|beq.b|$3562
003536|movea.l|a5, a4
003538|cmpi.w|#$49, (a4)
00353C|bne.b|$3544
00353E|movea.l|$12(a4), a4
003542|bra.b|$3538
003544|move.l|a4, -(a7)
003546|jsr|$2bb8.l
00354C|addq.w|#$4, a7
00354E|move.l|#$4a8e, -(a7)
003554|move.l|a5, -(a7)
003556|jsr|$4840.l
00355C|addq.w|#$8, a7
00355E|bra.w|$365c
003562|move.l|$a(a5), d0
003566|andi.l|#$1, d0
00356C|beq.b|$35de
00356E|move.l|a5, -(a7)
003570|jsr|$4e14.l
003576|addq.w|#$4, a7
003578|movea.l|d0, a4
00357A|move.w|d6, -(a7)
00357C|movea.l|$8(a6), a0
003580|move.w|$10(a0), -(a7)
003584|move.l|a4, -(a7)
003586|jsr|$2e72.l
00358C|addq.w|#$8, a7
00358E|move.w|d0, -$4(a6)
003592|blt.b|$35de
003594|cmpi.w|#$1, d6
003598|bne.b|$35a6
00359A|move.w|-$4(a6), -(a7)
00359E|jsr|$2e30.l
0035A4|addq.w|#$2, a7
0035A6|move.w|-$4(a6), -(a7)
0035AA|moveq|#$1, d0
0035AC|move.w|d0, -(a7)
0035AE|move.l|a4, -(a7)
0035B0|jsr|$2f40.l
0035B6|addq.w|#$8, a7
0035B8|tst.w|d0
0035BA|beq.b|$35cc
0035BC|movea.l|$8(a6), a0
0035C0|move.w|$10(a4), d0
0035C4|or.w|d0, $10(a0)
0035C8|bra.w|$365c
0035CC|cmpi.w|#$1, d6
0035D0|bne.b|$35de
0035D2|move.w|-$4(a6), -(a7)
0035D6|jsr|$2e50.l
0035DC|addq.w|#$2, a7
0035DE|clr.w|-(a7)
0035E0|movea.l|$8(a6), a0
0035E4|move.w|$10(a0), -(a7)
0035E8|move.l|a5, -(a7)
0035EA|jsr|$2e72.l
0035F0|addq.w|#$8, a7
0035F2|move.w|d0, -$4(a6)
0035F6|blt.b|$3634
0035F8|move.w|-$4(a6), -(a7)
0035FC|jsr|$2e30.l
003602|addq.w|#$2, a7
003604|move.w|-$4(a6), -(a7)
003608|moveq|#$2, d0
00360A|move.w|d0, -(a7)
00360C|move.l|a5, -(a7)
00360E|jsr|$2f40.l
003614|addq.w|#$8, a7
003616|tst.w|d0
003618|beq.b|$3628
00361A|clr.l|$a(a5)
00361E|movea.l|$8(a6), a0
003622|move.w|$10(a5), d0
003626|bra.b|$35c4
003628|move.w|-$4(a6), -(a7)
00362C|jsr|$2e50.l
003632|addq.w|#$2, a7
003634|move.w|$c(a6), -(a7)
003638|move.l|$8(a6), -(a7)
00363C|jsr|$38c4.l
003642|addq.w|#$6, a7
003644|move.l|#$4a8e, -(a7)
00364A|move.l|a5, -(a7)
00364C|jsr|$4840.l
003652|addq.w|#$8, a7
003654|movea.l|$e(a6), a0
003658|moveq|#$1, d0
00365A|move.w|d0, (a0)
00365C|movem.l|-$14(a6), d6-d7/a4-a5
003662|unlk|a6
003664|rts|
003666|link.w|a6, #$fff2
00366A|movem.l|a3-a5, (a7)
00366E|tst.w|$e(a6)
003672|beq.b|$367e
003674|movea.l|$8(a6), a0
003678|move.l|$16(a0), d0
00367C|bra.b|$3686
00367E|movea.l|$8(a6), a0
003682|move.l|$12(a0), d0
003686|movea.l|d0, a5
003688|cmpi.w|#$43, (a5)
00368C|bne.b|$36bc
00368E|movea.l|$8(a6), a0
003692|move.w|$10(a0), d0
003696|move.w|d0, $10(a5)
00369A|move.l|$10(a6), -(a7)
00369E|clr.w|-(a7)
0036A0|move.w|$c(a6), -(a7)
0036A4|move.l|a5, -(a7)
0036A6|jsr|$3666.l
0036AC|lea.l|$c(a7), a7
0036B0|movea.l|$8(a6), a0
0036B4|move.w|$10(a5), d0
0036B8|bra.w|$38b6
0036BC|move.l|$a(a5), d0
0036C0|andi.l|#$1, d0
0036C6|bne.b|$36d6
0036C8|move.l|#$a85f, -(a7)
0036CE|jsr|$79b6.l
0036D4|addq.w|#$4, a7
0036D6|tst.w|$c(a6)
0036DA|bge.w|$3770
0036DE|move.l|a5, -(a7)
0036E0|jsr|$4e14.l
0036E6|addq.w|#$4, a7
0036E8|movea.l|d0, a4
0036EA|moveq|#$1, d0
0036EC|move.w|d0, -(a7)
0036EE|movea.l|$8(a6), a0
0036F2|move.w|$10(a0), -(a7)
0036F6|move.l|a4, -(a7)
0036F8|jsr|$2e72.l
0036FE|addq.w|#$8, a7
003700|move.w|d0, $c(a6)
003704|blt.b|$3748
003706|move.w|$c(a6), -(a7)
00370A|jsr|$2e30.l
003710|addq.w|#$2, a7
003712|move.w|$c(a6), -(a7)
003716|moveq|#$1, d0
003718|move.w|d0, -(a7)
00371A|move.l|a4, -(a7)
00371C|jsr|$2f40.l
003722|addq.w|#$8, a7
003724|tst.w|d0
003726|beq.b|$373c
003728|move.w|$10(a4), d0
00372C|or.w|d0, $10(a5)
003730|movea.l|$8(a6), a0
003734|move.w|$10(a4), d0
003738|bra.w|$38b6
00373C|move.w|$c(a6), -(a7)
003740|jsr|$2e50.l
003746|addq.w|#$2, a7
003748|clr.w|-(a7)
00374A|move.l|a5, -(a7)
00374C|jsr|$38c4.l
003752|addq.w|#$6, a7
003754|move.l|#$4a8e, -(a7)
00375A|move.l|a5, -(a7)
00375C|jsr|$4840.l
003762|addq.w|#$8, a7
003764|movea.l|$10(a6), a0
003768|moveq|#$1, d0
00376A|move.w|d0, (a0)
00376C|bra.w|$38ba
003770|move.l|a5, -(a7)
003772|jsr|$4e14.l
003778|addq.w|#$4, a7
00377A|movea.l|d0, a3
00377C|movea.l|a5, a4
00377E|move.l|$12(a4), d0
003782|cmp.l|a3, d0
003784|beq.b|$378c
003786|movea.l|$12(a4), a4
00378A|bra.b|$377e
00378C|move.l|$a(a3), d0
003790|andi.l|#$c004000, d0
003796|bne.w|$3854
00379A|move.w|$c(a6), d0
00379E|muls.w|#$c, d0
0037A2|movea.l|d0, a1
0037A4|adda.l|#$d00a, a1
0037AA|movea.l|$8(a6), a0
0037AE|move.w|$10(a0), d0
0037B2|and.w|(a1), d0
0037B4|bne.b|$37ce
0037B6|move.w|$c(a6), -(a7)
0037BA|moveq|#$1, d0
0037BC|move.w|d0, -(a7)
0037BE|move.l|a3, -(a7)
0037C0|jsr|$2f40.l
0037C6|addq.w|#$8, a7
0037C8|tst.w|d0
0037CA|bne.w|$38a6
0037CE|moveq|#$1, d0
0037D0|move.w|d0, -(a7)
0037D2|movea.l|$8(a6), a0
0037D6|move.w|$10(a0), -(a7)
0037DA|move.l|a3, -(a7)
0037DC|jsr|$2e72.l
0037E2|addq.w|#$8, a7
0037E4|move.w|d0, -$2(a6)
0037E8|blt.b|$3830
0037EA|move.w|-$2(a6), -(a7)
0037EE|jsr|$2e30.l
0037F4|addq.w|#$2, a7
0037F6|move.w|-$2(a6), -(a7)
0037FA|moveq|#$1, d0
0037FC|move.w|d0, -(a7)
0037FE|move.l|a3, -(a7)
003800|jsr|$2f40.l
003806|addq.w|#$8, a7
003808|tst.w|d0
00380A|beq.b|$3824
00380C|movea.l|$8(a6), a0
003810|move.w|$10(a3), d0
003814|or.w|d0, $10(a0)
003818|move.w|$10(a3), d0
00381C|or.w|d0, $10(a5)
003820|bra.w|$38ba
003824|move.w|-$2(a6), -(a7)
003828|jsr|$2e50.l
00382E|addq.w|#$2, a7
003830|clr.w|-(a7)
003832|move.l|a4, -(a7)
003834|jsr|$38c4.l
00383A|addq.w|#$6, a7
00383C|move.l|#$4a8e, -(a7)
003842|move.l|a5, -(a7)
003844|jsr|$4840.l
00384A|addq.w|#$8, a7
00384C|movea.l|$10(a6), a0
003850|moveq|#$1, d0
003852|move.w|d0, (a0)
003854|movea.l|$12(a4), a3
003858|cmpi.w|#$49, (a3)
00385C|beq.b|$387a
00385E|move.l|a3, -(a7)
003860|jsr|$1f60.l
003866|addq.w|#$4, a7
003868|movea.l|d0, a3
00386A|movea.l|$12(a4), a0
00386E|move.l|$a(a0), d0
003872|move.l|d0, $a(a3)
003876|move.l|a3, $12(a4)
00387A|move.w|$c(a6), -(a7)
00387E|moveq|#$1, d0
003880|move.w|d0, -(a7)
003882|move.l|a3, -(a7)
003884|jsr|$2f40.l
00388A|addq.w|#$8, a7
00388C|tst.w|d0
00388E|bne.b|$389e
003890|move.l|#$a871, -(a7)
003896|jsr|$79b6.l
00389C|addq.w|#$4, a7
00389E|ori.l|#$8, $a(a5)
0038A6|move.w|$10(a3), d0
0038AA|or.w|d0, $10(a5)
0038AE|movea.l|$8(a6), a0
0038B2|move.w|$10(a3), d0
0038B6|or.w|d0, $10(a0)
0038BA|movem.l|-$e(a6), a3-a5
0038C0|unlk|a6
0038C2|rts|
0038C4|link.w|a6, #$fff4
0038C8|movem.l|d7/a4-a5, (a7)
0038CC|cmpi.w|#$14, $d784.l
0038D4|blt.b|$38e8
0038D6|moveq|#$14, d0
0038D8|move.w|d0, -(a7)
0038DA|move.l|#$a877, -(a7)
0038E0|jsr|$79b6.l
0038E6|addq.w|#$6, a7
0038E8|moveq|#$5, d7
0038EA|movea.l|$8(a6), a0
0038EE|move.w|(a0), d0
0038F0|cmpi.w|#$39, d0
0038F4|blt.b|$3928
0038F6|movea.l|$8(a6), a0
0038FA|move.w|(a0), d0
0038FC|cmpi.w|#$3c, d0
003900|bgt.b|$3928
003902|tst.w|$c(a6)
003906|beq.b|$3916
003908|move.l|#$a88b, -(a7)
00390E|jsr|$79b6.l
003914|addq.w|#$4, a7
003916|move.l|$8(a6), -(a7)
00391A|jsr|$1d14.l
003920|addq.w|#$4, a7
003922|movea.l|d0, a4
003924|moveq|#$2, d7
003926|bra.b|$3942
003928|tst.w|$c(a6)
00392C|beq.b|$3938
00392E|movea.l|$8(a6), a0
003932|move.l|$16(a0), d0
003936|bra.b|$3940
003938|movea.l|$8(a6), a0
00393C|move.l|$12(a0), d0
003940|movea.l|d0, a4
003942|moveq|#$1, d0
003944|move.w|d0, -(a7)
003946|move.l|a4, -(a7)
003948|jsr|$49e2.l
00394E|addq.w|#$6, a7
003950|movea.l|d0, a5
003952|cmpi.w|#$2, d7
003956|bne.b|$3964
003958|move.l|a5, -(a7)
00395A|jsr|$1f60.l
003960|addq.w|#$4, a7
003962|movea.l|d0, a5
003964|move.l|#$4a8e, -(a7)
00396A|move.l|a5, -(a7)
00396C|jsr|$4840.l
003972|addq.w|#$8, a7
003974|cmpi.w|#$2, d7
003978|bne.b|$3992
00397A|movea.l|a5, a1
00397C|movea.l|$8(a6), a0
003980|move.w|#$1a, d0
003984|bra.b|$398c
003986|move.b|(a1), (a0)
003988|addq.w|#$1, a0
00398A|addq.w|#$1, a1
00398C|dbra|d0, $3986
003990|bra.b|$39aa
003992|tst.w|$c(a6)
003996|beq.b|$39a2
003998|movea.l|$8(a6), a0
00399C|move.l|a5, $16(a0)
0039A0|bra.b|$39aa
0039A2|movea.l|$8(a6), a0
0039A6|move.l|a5, $12(a0)
0039AA|move.l|$8(a6), -(a7)
0039AE|jsr|$4a8e.l
0039B4|addq.w|#$4, a7
0039B6|clr.w|-(a7)
0039B8|move.l|a4, -(a7)
0039BA|jsr|$49e2.l
0039C0|addq.w|#$6, a7
0039C2|movea.l|d0, a5
0039C4|move.w|$8(a5), -(a7)
0039C8|move.b|$2(a5), d0
0039CC|ext.w|d0
0039CE|move.w|d0, -(a7)
0039D0|move.l|a5, -(a7)
0039D2|moveq|#$45, d0
0039D4|move.w|d0, -(a7)
0039D6|jsr|$1d88.l
0039DC|lea.l|$a(a7), a7
0039E0|movea.l|d0, a5
0039E2|cmpi.w|#$49, (a4)
0039E6|bne.b|$39ee
0039E8|movea.l|$12(a4), a4
0039EC|bra.b|$39e2
0039EE|move.b|$2(a5), d1
0039F2|ext.w|d1
0039F4|move.b|$2(a4), d0
0039F8|ext.w|d0
0039FA|cmp.w|d1, d0
0039FC|beq.b|$3a1c
0039FE|move.w|$8(a5), -(a7)
003A02|move.b|$2(a5), d0
003A06|ext.w|d0
003A08|move.w|d0, -(a7)
003A0A|move.l|a4, -(a7)
003A0C|moveq|#$42, d0
003A0E|move.w|d0, -(a7)
003A10|jsr|$1d88.l
003A16|lea.l|$a(a7), a7
003A1A|bra.b|$3a32
003A1C|move.l|$a(a4), d0
003A20|andi.l|#$c01f801, d0
003A26|beq.b|$3a34
003A28|move.l|a4, -(a7)
003A2A|jsr|$1f60.l
003A30|addq.w|#$4, a7
003A32|movea.l|d0, a4
003A34|clr.w|-(a7)
003A36|move.l|a4, -(a7)
003A38|jsr|$3af4.l
003A3E|addq.w|#$6, a7
003A40|move.l|d0, $16(a5)
003A44|move.l|a5, -(a7)
003A46|jsr|$4e78.l
003A4C|addq.w|#$4, a7
003A4E|move.l|#$4a8e, -(a7)
003A54|move.l|a5, -(a7)
003A56|jsr|$4840.l
003A5C|addq.w|#$8, a7
003A5E|move.w|$d784.l, d0
003A64|addq.w|#$1, $d784.l
003A6A|ext.l|d0
003A6C|lsl.l|#$2, d0
003A6E|movea.l|d0, a0
003A70|adda.l|#$d786, a0
003A76|move.l|a5, (a0)
003A78|movem.l|-$c(a6), d7/a4-a5
003A7E|unlk|a6
003A80|rts|
003A82|link.w|a6, #$fff8
003A86|movem.l|a4-a5, (a7)
003A8A|movea.l|$8(a6), a5
003A8E|cmpi.w|#$42, (a5)
003A92|beq.b|$3a9e
003A94|cmpi.w|#$41, (a5)
003A98|beq.b|$3a9e
003A9A|clr.w|d0
003A9C|bra.b|$3acc
003A9E|movea.l|$12(a5), a4
003AA2|move.b|$2(a4), d0
003AA6|ext.w|d0
003AA8|movea.w|d0, a0
003AAA|adda.l|#$cff2, a0
003AB0|move.b|(a0), d1
003AB2|ext.w|d1
003AB4|move.b|$2(a5), d0
003AB8|ext.w|d0
003ABA|movea.w|d0, a0
003ABC|adda.l|#$cff2, a0
003AC2|move.b|(a0), d0
003AC4|ext.w|d0
003AC6|cmp.w|d1, d0
003AC8|blt.b|$3a9a
003ACA|moveq|#$1, d0
003ACC|movem.l|-$8(a6), a4-a5
003AD2|unlk|a6
003AD4|rts|
003AD6|link.w|a6, #$0
003ADA|move.l|$c(a6), d0
003ADE|and.l|$8(a6), d0
003AE2|andi.l|#$fffffffe, d0
003AE8|bne.b|$3aee
003AEA|moveq|#$1, d0
003AEC|bra.b|$3af0
003AEE|clr.w|d0
003AF0|unlk|a6
003AF2|rts|
003AF4|link.w|a6, #$fff8
003AF8|movem.l|d7/a5, (a7)
003AFC|movea.l|$8(a6), a5
003B00|move.w|(a5), d7
003B02|cmpi.w|#$14, d7
003B06|blt.b|$3b3c
003B08|move.w|$c(a6), -(a7)
003B0C|move.l|$12(a5), -(a7)
003B10|jsr|$3af4.l
003B16|addq.w|#$6, a7
003B18|move.l|d0, $12(a5)
003B1C|cmpi.w|#$43, d7
003B20|beq.b|$3b3c
003B22|tst.l|$16(a5)
003B26|beq.b|$3b3c
003B28|move.w|$c(a6), -(a7)
003B2C|move.l|$16(a5), -(a7)
003B30|jsr|$3af4.l
003B36|addq.w|#$6, a7
003B38|move.l|d0, $16(a5)
003B3C|cmpi.w|#$4a, d7
003B40|beq.b|$3b4e
003B42|cmpi.w|#$49, d7
003B46|bne.b|$3b52
003B48|tst.w|$c(a6)
003B4C|beq.b|$3b52
003B4E|movea.l|$12(a5), a5
003B52|move.l|a5, d0
003B54|movem.l|-$8(a6), d7/a5
003B5A|unlk|a6
003B5C|rts|
003B5E|link.w|a6, #$ffb2
003B62|movem.l|a3-a5, (a7)
003B66|cmpi.w|#$1, $c(a6)
003B6C|bne.b|$3ba8
003B6E|cmpi.w|#$11, $e(a6)
003B74|bge.b|$3ba8
003B76|move.w|$e(a6), d0
003B7A|muls.w|#$c, d0
003B7E|movea.l|d0, a1
003B80|adda.l|#$d000, a1
003B86|movea.l|$8(a6), a0
003B8A|move.b|$2(a0), d0
003B8E|ext.w|d0
003B90|muls.w|#$a, d0
003B94|movea.l|d0, a0
003B96|adda.l|#$d1ce, a0
003B9C|move.w|(a0), d0
003B9E|and.w|(a1), d0
003BA0|bne.b|$3ba8
003BA2|moveq|#$2, d0
003BA4|move.w|d0, $c(a6)
003BA8|move.w|$c(a6), d1
003BAC|ext.l|d1
003BAE|lsl.l|#$1, d1
003BB0|movea.l|d1, a0
003BB2|adda.l|#$a892, a0
003BB8|move.w|(a0), d0
003BBA|move.w|d0, -$22(a6)
003BBE|movea.l|$8(a6), a0
003BC2|move.b|$2(a0), d1
003BC6|ext.w|d1
003BC8|muls.w|#$a, d1
003BCC|movea.l|d1, a0
003BCE|adda.l|#$d1cc, a0
003BD4|move.w|(a0), d0
003BD6|move.w|d0, -$1e(a6)
003BDA|movea.l|$8(a6), a0
003BDE|move.w|(a0), d0
003BE0|cmpi.w|#$14, d0
003BE4|bge.b|$3bec
003BE6|clr.w|d0
003BE8|bra.w|$46b0
003BEC|movea.l|$8(a6), a0
003BF0|move.l|$12(a0), d0
003BF4|movea.l|d0, a5
003BF6|move.l|a5, -(a7)
003BF8|jsr|$3a82.l
003BFE|addq.w|#$4, a7
003C00|tst.w|d0
003C02|beq.b|$3c42
003C04|move.l|$12(a5), -$8(a6)
003C0A|movea.l|-$8(a6), a0
003C0E|move.w|(a0), d0
003C10|cmpi.w|#$14, d0
003C14|blt.b|$3c42
003C16|movea.l|$8(a6), a0
003C1A|move.l|-$8(a6), $12(a0)
003C20|move.w|$e(a6), -(a7)
003C24|move.w|$c(a6), -(a7)
003C28|move.l|$8(a6), -(a7)
003C2C|jsr|$3b5e.l
003C32|addq.w|#$8, a7
003C34|tst.w|d0
003C36|bne.w|$46ae
003C3A|movea.l|$8(a6), a0
003C3E|move.l|a5, $12(a0)
003C42|move.b|$2(a5), d1
003C46|ext.w|d1
003C48|muls.w|#$a, d1
003C4C|movea.l|d1, a0
003C4E|adda.l|#$d1cc, a0
003C54|move.w|(a0), d0
003C56|move.w|d0, -$1a(a6)
003C5A|cmpi.w|#$43, (a5)
003C5E|bne.b|$3c64
003C60|movea.l|$12(a5), a5
003C64|move.l|$a(a5), -$c(a6)
003C6A|clr.w|-$1c(a6)
003C6E|clr.l|-$10(a6)
003C72|movea.l|$8(a6), a0
003C76|move.w|(a0), d0
003C78|move.w|d0, -$3a(a6)
003C7C|cmpi.w|#$43, d0
003C80|beq.b|$3cfa
003C82|movea.l|$8(a6), a0
003C86|move.l|$16(a0), d0
003C8A|movea.l|d0, a4
003C8C|move.l|a4, d0
003C8E|beq.b|$3cfa
003C90|move.l|a4, -(a7)
003C92|jsr|$3a82.l
003C98|addq.w|#$4, a7
003C9A|tst.w|d0
003C9C|beq.b|$3cdc
003C9E|move.l|$12(a4), -$8(a6)
003CA4|movea.l|-$8(a6), a0
003CA8|move.w|(a0), d0
003CAA|cmpi.w|#$14, d0
003CAE|blt.b|$3cdc
003CB0|movea.l|$8(a6), a0
003CB4|move.l|-$8(a6), $16(a0)
003CBA|move.w|$e(a6), -(a7)
003CBE|move.w|$c(a6), -(a7)
003CC2|move.l|$8(a6), -(a7)
003CC6|jsr|$3b5e.l
003CCC|addq.w|#$8, a7
003CCE|tst.w|d0
003CD0|bne.w|$46ae
003CD4|movea.l|$8(a6), a0
003CD8|move.l|a4, $16(a0)
003CDC|move.b|$2(a4), d1
003CE0|ext.w|d1
003CE2|muls.w|#$a, d1
003CE6|movea.l|d1, a0
003CE8|adda.l|#$d1cc, a0
003CEE|move.w|(a0), d0
003CF0|move.w|d0, -$1c(a6)
003CF4|move.l|$a(a4), -$10(a6)
003CFA|move.w|-$3a(a6), d0
003CFE|subi.w|#$14, d0
003D02|muls.w|#$6, d0
003D06|addi.l|#$cce4, d0
003D0C|move.l|d0, -$4(a6)
003D10|movea.l|-$4(a6), a0
003D14|move.l|(a0), d0
003D16|move.l|d0, -(a7)
003D18|move.w|#$e, d0
003D1C|ext.l|d0
003D1E|sub.l|d0, (a7)
003D20|move.l|(a7)+, d0
003D22|movea.l|d0, a3
003D24|movea.l|-$4(a6), a0
003D28|move.w|$4(a0), d0
003D2C|move.w|d0, -$3c(a6)
003D30|move.w|$d77e.l, -$24(a6)
003D38|move.w|$d780.l, -$26(a6)
003D40|move.w|-$24(a6), $d77e.l
003D48|move.w|-$26(a6), $d780.l
003D50|movea.l|$8(a6), a0
003D54|clr.l|$4(a0)
003D58|subq.w|#$1, -$3c(a6)
003D5C|blt.w|$3be6
003D60|adda.w|#$e, a3
003D64|clr.w|-$20(a6)
003D68|tst.b|(a3)
003D6A|beq.b|$3d84
003D6C|move.b|(a3), d1
003D6E|ext.w|d1
003D70|subq.w|#$1, d1
003D72|ext.l|d1
003D74|lsl.l|#$1, d1
003D76|movea.l|d1, a0
003D78|adda.l|#$ce34, a0
003D7E|move.w|(a0), d0
003D80|move.w|d0, -$20(a6)
003D84|move.w|-$22(a6), d0
003D88|and.w|-$20(a6), d0
003D8C|beq.b|$3d40
003D8E|tst.b|$1(a3)
003D92|beq.b|$3db0
003D94|move.b|$1(a3), d0
003D98|ext.w|d0
003D9A|subq.w|#$1, d0
003D9C|ext.l|d0
003D9E|lsl.l|#$1, d0
003DA0|movea.l|d0, a0
003DA2|adda.l|#$ce7c, a0
003DA8|move.w|(a0), d0
003DAA|and.w|-$1e(a6), d0
003DAE|beq.b|$3d40
003DB0|tst.b|$7(a3)
003DB4|beq.b|$3dd4
003DB6|move.b|$7(a3), d0
003DBA|ext.w|d0
003DBC|subq.w|#$1, d0
003DBE|ext.l|d0
003DC0|lsl.l|#$1, d0
003DC2|movea.l|d0, a0
003DC4|adda.l|#$ce7c, a0
003DCA|move.w|(a0), d0
003DCC|and.w|-$1a(a6), d0
003DD0|beq.w|$3d40
003DD4|tst.b|$9(a3)
003DD8|beq.b|$3df8
003DDA|move.b|$9(a3), d0
003DDE|ext.w|d0
003DE0|subq.w|#$1, d0
003DE2|ext.l|d0
003DE4|lsl.l|#$1, d0
003DE6|movea.l|d0, a0
003DE8|adda.l|#$ce7c, a0
003DEE|move.w|(a0), d0
003DF0|and.w|-$1c(a6), d0
003DF4|beq.w|$3d40
003DF8|clr.l|-$14(a6)
003DFC|tst.b|$6(a3)
003E00|beq.b|$3e1c
003E02|move.b|$6(a3), d1
003E06|ext.w|d1
003E08|subq.w|#$1, d1
003E0A|ext.l|d1
003E0C|lsl.l|#$2, d1
003E0E|movea.l|d1, a0
003E10|adda.l|#$cec4, a0
003E16|move.l|(a0), d0
003E18|move.l|d0, -$14(a6)
003E1C|tst.l|-$14(a6)
003E20|beq.b|$3e5e
003E22|move.l|-$14(a6), d0
003E26|and.l|-$c(a6), d0
003E2A|bne.b|$3e5e
003E2C|move.l|-$14(a6), d0
003E30|andi.l|#$10, d0
003E36|bne.w|$3d40
003E3A|move.l|$8(a6), -(a7)
003E3E|jsr|$74d0.l
003E44|addq.w|#$4, a7
003E46|tst.w|d0
003E48|beq.b|$3e5e
003E4A|tst.l|-$c(a6)
003E4E|bne.b|$3e5e
003E50|move.l|-$14(a6), d0
003E54|andi.l|#$2, d0
003E5A|beq.w|$3d40
003E5E|clr.l|-$18(a6)
003E62|tst.b|$8(a3)
003E66|beq.b|$3e82
003E68|move.b|$8(a3), d1
003E6C|ext.w|d1
003E6E|subq.w|#$1, d1
003E70|ext.l|d1
003E72|lsl.l|#$2, d1
003E74|movea.l|d1, a0
003E76|adda.l|#$cec4, a0
003E7C|move.l|(a0), d0
003E7E|move.l|d0, -$18(a6)
003E82|tst.l|-$18(a6)
003E86|beq.b|$3ea0
003E88|move.l|-$18(a6), d0
003E8C|and.l|-$10(a6), d0
003E90|bne.b|$3ea0
003E92|move.l|-$18(a6), d0
003E96|andi.l|#$10, d0
003E9C|bne.w|$3d40
003EA0|movea.l|$8(a6), a0
003EA4|move.l|a3, $4(a0)
003EA8|movea.l|$8(a6), a0
003EAC|clr.w|$10(a0)
003EB0|moveq|#$11, d0
003EB2|move.w|d0, -$2a(a6)
003EB6|move.l|-$18(a6), d0
003EBA|andi.l|#$2, d0
003EC0|beq.b|$3f2e
003EC2|move.b|$4(a3), d0
003EC6|ext.w|d0
003EC8|move.w|d0, -$2a(a6)
003ECC|cmpi.w|#$11, -$2a(a6)
003ED2|bge.b|$3ee8
003ED4|move.w|-$2a(a6), -(a7)
003ED8|jsr|$2e08.l
003EDE|addq.w|#$2, a7
003EE0|tst.w|d0
003EE2|bne.w|$3d40
003EE6|bra.b|$3f1e
003EE8|move.l|-$14(a6), d0
003EEC|andi.l|#$2, d0
003EF2|beq.b|$3f2e
003EF4|move.w|-$20(a6), d0
003EF8|andi.w|#$8000, d0
003EFC|bne.b|$3f2e
003EFE|clr.w|-(a7)
003F00|movea.l|$8(a6), a0
003F04|move.w|$10(a0), -(a7)
003F08|move.l|a4, -(a7)
003F0A|jsr|$2e72.l
003F10|addq.w|#$8, a7
003F12|move.w|d0, -$2a(a6)
003F16|tst.w|-$2a(a6)
003F1A|blt.w|$3d40
003F1E|move.w|-$2a(a6), -(a7)
003F22|move.l|$8(a6), -(a7)
003F26|jsr|$3436.l
003F2C|addq.w|#$6, a7
003F2E|moveq|#$11, d0
003F30|move.w|d0, -$28(a6)
003F34|move.l|-$14(a6), d0
003F38|andi.l|#$2, d0
003F3E|beq.b|$3fac
003F40|move.b|$3(a3), d0
003F44|ext.w|d0
003F46|move.w|d0, -$28(a6)
003F4A|cmpi.w|#$11, -$28(a6)
003F50|bge.b|$3f66
003F52|move.w|-$28(a6), -(a7)
003F56|jsr|$2e08.l
003F5C|addq.w|#$2, a7
003F5E|tst.w|d0
003F60|bne.w|$3d40
003F64|bra.b|$3f9c
003F66|move.l|-$18(a6), d0
003F6A|andi.l|#$2, d0
003F70|beq.b|$3fac
003F72|move.w|-$20(a6), d0
003F76|andi.w|#$4000, d0
003F7A|bne.b|$3fac
003F7C|clr.w|-(a7)
003F7E|movea.l|$8(a6), a0
003F82|move.w|$10(a0), -(a7)
003F86|move.l|a5, -(a7)
003F88|jsr|$2e72.l
003F8E|addq.w|#$8, a7
003F90|move.w|d0, -$28(a6)
003F94|tst.w|-$28(a6)
003F98|blt.w|$3d40
003F9C|move.w|-$28(a6), -(a7)
003FA0|move.l|$8(a6), -(a7)
003FA4|jsr|$3436.l
003FAA|addq.w|#$6, a7
003FAC|move.b|$2(a3), d0
003FB0|ext.w|d0
003FB2|move.w|d0, -$2c(a6)
003FB6|cmpi.w|#$11, -$2c(a6)
003FBC|bge.b|$3fd4
003FBE|move.w|-$2c(a6), -(a7)
003FC2|jsr|$2e08.l
003FC8|addq.w|#$2, a7
003FCA|tst.w|d0
003FCC|beq.w|$40e4
003FD0|bra.w|$3d40
003FD4|cmpi.w|#$11, -$2c(a6)
003FDA|beq.w|$40e4
003FDE|cmpi.w|#$1, $c(a6)
003FE4|beq.b|$3ff0
003FE6|cmpi.w|#$2, $c(a6)
003FEC|bne.w|$4094
003FF0|cmpi.w|#$11, $e(a6)
003FF6|bge.w|$4094
003FFA|move.w|$e(a6), -$30(a6)
004000|clr.w|-$34(a6)
004004|cmpi.w|#$14, -$2c(a6)
00400A|bne.b|$4070
00400C|move.w|-$30(a6), -(a7)
004010|jsr|$2dec.l
004016|addq.w|#$2, a7
004018|move.w|d0, -$30(a6)
00401C|move.w|-$30(a6), -(a7)
004020|jsr|$2dd0.l
004026|addq.w|#$2, a7
004028|move.w|d0, -$36(a6)
00402C|cmp.w|$e(a6), d0
004030|beq.b|$4046
004032|move.w|-$36(a6), -(a7)
004036|jsr|$2e08.l
00403C|addq.w|#$2, a7
00403E|tst.w|d0
004040|beq.b|$4046
004042|addq.w|#$1, -$34(a6)
004046|move.w|-$30(a6), -(a7)
00404A|jsr|$2db4.l
004050|addq.w|#$2, a7
004052|move.w|d0, -$36(a6)
004056|cmp.w|$e(a6), d0
00405A|beq.b|$4070
00405C|move.w|-$36(a6), -(a7)
004060|jsr|$2e08.l
004066|addq.w|#$2, a7
004068|tst.w|d0
00406A|beq.b|$4070
00406C|addq.w|#$1, -$34(a6)
004070|tst.w|-$34(a6)
004074|bne.b|$4094
004076|move.w|-$30(a6), -(a7)
00407A|move.w|$c(a6), -(a7)
00407E|move.l|$8(a6), -(a7)
004082|jsr|$74b6.l
004088|addq.w|#$8, a7
00408A|tst.w|d0
00408C|beq.b|$4094
00408E|move.w|-$30(a6), -$2c(a6)
004094|cmpi.w|#$11, -$2c(a6)
00409A|blt.b|$40e4
00409C|cmpi.w|#$14, -$2c(a6)
0040A2|beq.b|$40c4
0040A4|cmpi.w|#$16, -$28(a6)
0040AA|beq.b|$40c4
0040AC|cmpi.w|#$17, -$28(a6)
0040B2|beq.b|$40c4
0040B4|cmpi.w|#$16, -$2a(a6)
0040BA|beq.b|$40c4
0040BC|cmpi.w|#$17, -$2a(a6)
0040C2|bne.b|$40e4
0040C4|moveq|#$1, d0
0040C6|move.w|d0, -(a7)
0040C8|move.w|-$2c(a6), -(a7)
0040CC|move.l|$8(a6), -(a7)
0040D0|jsr|$7424.l
0040D6|addq.w|#$8, a7
0040D8|move.w|d0, -$2c(a6)
0040DC|tst.w|-$2c(a6)
0040E0|blt.w|$3d40
0040E4|cmpi.w|#$11, -$2c(a6)
0040EA|bge.b|$40fc
0040EC|move.w|-$2c(a6), -(a7)
0040F0|move.l|$8(a6), -(a7)
0040F4|jsr|$3436.l
0040FA|addq.w|#$6, a7
0040FC|moveq|#$ff, d0
0040FE|move.w|d0, -$40(a6)
004102|move.w|d0, -$3e(a6)
004106|move.l|-$18(a6), d0
00410A|andi.l|#$c00400c, d0
004110|cmpi.l|#$c004004, d0
004116|bne.b|$4184
004118|move.l|-$10(a6), d0
00411C|andi.l|#$c004000, d0
004122|bne.b|$4184
004124|move.l|-$10(a6), d0
004128|andi.l|#$1, d0
00412E|bne.b|$413e
004130|move.l|#$a8c0, -(a7)
004136|jsr|$784c.l
00413C|addq.w|#$4, a7
00413E|move.l|a4, -(a7)
004140|jsr|$4e14.l
004146|addq.w|#$4, a7
004148|move.l|d0, -$8(a6)
00414C|moveq|#$2, d0
00414E|move.w|d0, -(a7)
004150|movea.l|$8(a6), a0
004154|move.w|$10(a0), -(a7)
004158|move.l|-$8(a6), -(a7)
00415C|jsr|$2e72.l
004162|addq.w|#$8, a7
004164|move.w|d0, -$40(a6)
004168|blt.w|$3d40
00416C|move.w|-$40(a6), d0
004170|muls.w|#$c, d0
004174|movea.l|d0, a0
004176|adda.l|#$d00a, a0
00417C|move.w|(a0), d0
00417E|or.w|d0, $d780.l
004184|move.l|-$14(a6), d0
004188|andi.l|#$c00400c, d0
00418E|cmpi.l|#$c004004, d0
004194|bne.b|$4202
004196|move.l|-$c(a6), d0
00419A|andi.l|#$c004000, d0
0041A0|bne.b|$4202
0041A2|move.l|-$c(a6), d0
0041A6|andi.l|#$1, d0
0041AC|bne.b|$41bc
0041AE|move.l|#$a8c8, -(a7)
0041B4|jsr|$784c.l
0041BA|addq.w|#$4, a7
0041BC|move.l|a5, -(a7)
0041BE|jsr|$4e14.l
0041C4|addq.w|#$4, a7
0041C6|move.l|d0, -$8(a6)
0041CA|moveq|#$2, d0
0041CC|move.w|d0, -(a7)
0041CE|movea.l|$8(a6), a0
0041D2|move.w|$10(a0), -(a7)
0041D6|move.l|-$8(a6), -(a7)
0041DA|jsr|$2e72.l
0041E0|addq.w|#$8, a7
0041E2|move.w|d0, -$3e(a6)
0041E6|blt.w|$3d40
0041EA|move.w|-$3e(a6), d0
0041EE|muls.w|#$c, d0
0041F2|movea.l|d0, a0
0041F4|adda.l|#$d00a, a0
0041FA|move.w|(a0), d0
0041FC|or.w|d0, $d780.l
004202|move.l|-$18(a6), d0
004206|andi.l|#$2, d0
00420C|beq.w|$4312
004210|move.w|-$20(a6), d0
004214|andi.w|#$8000, d0
004218|beq.b|$4252
00421A|cmpi.w|#$13, -$2a(a6)
004220|beq.b|$422a
004222|cmpi.w|#$12, -$2a(a6)
004228|bne.b|$4252
00422A|cmpi.w|#$11, $e(a6)
004230|bge.b|$4252
004232|move.w|$e(a6), -(a7)
004236|move.w|$c(a6), -(a7)
00423A|move.l|$8(a6), -(a7)
00423E|jsr|$74b6.l
004244|addq.w|#$8, a7
004246|tst.w|d0
004248|beq.b|$4252
00424A|move.w|$e(a6), -$2e(a6)
004250|bra.b|$4266
004252|move.w|-$2c(a6), -(a7)
004256|move.w|-$2a(a6), -(a7)
00425A|jsr|$2ef8.l
004260|addq.w|#$4, a7
004262|move.w|d0, -$2e(a6)
004266|move.w|-$2e(a6), -(a7)
00426A|move.w|$c(a6), -(a7)
00426E|jsr|$46ba.l
004274|addq.w|#$4, a7
004276|move.w|d0, -$32(a6)
00427A|move.w|-$2e(a6), -(a7)
00427E|move.w|-$32(a6), -(a7)
004282|move.l|a4, -(a7)
004284|jsr|$2f40.l
00428A|addq.w|#$8, a7
00428C|tst.w|d0
00428E|beq.w|$3d40
004292|movea.l|$8(a6), a0
004296|move.w|$10(a4), d0
00429A|or.w|d0, $10(a0)
00429E|move.w|-$20(a6), d0
0042A2|andi.w|#$8000, d0
0042A6|beq.b|$4302
0042A8|cmpi.w|#$13, -$2c(a6)
0042AE|beq.b|$42b8
0042B0|cmpi.w|#$12, -$2c(a6)
0042B6|bne.b|$42e0
0042B8|move.b|$f(a4), d0
0042BC|ext.w|d0
0042BE|move.w|d0, -(a7)
0042C0|move.w|$c(a6), -(a7)
0042C4|move.l|$8(a6), -(a7)
0042C8|jsr|$74b6.l
0042CE|addq.w|#$8, a7
0042D0|tst.w|d0
0042D2|beq.b|$42e0
0042D4|move.b|$f(a4), d0
0042D8|ext.w|d0
0042DA|move.w|d0, -$2c(a6)
0042DE|bra.b|$4312
0042E0|move.b|$4(a3), d1
0042E4|ext.w|d1
0042E6|move.b|$2(a3), d0
0042EA|ext.w|d0
0042EC|cmp.w|d1, d0
0042EE|bne.b|$4312
0042F0|move.b|$f(a4), d1
0042F4|ext.w|d1
0042F6|move.w|-$2c(a6), d0
0042FA|cmp.w|d1, d0
0042FC|beq.b|$4312
0042FE|bra.w|$3d40
004302|move.b|$f(a4), d0
004306|ext.w|d0
004308|move.w|d0, -(a7)
00430A|jsr|$2e30.l
004310|addq.w|#$2, a7
004312|move.l|-$14(a6), d0
004316|andi.l|#$2, d0
00431C|beq.w|$4422
004320|move.w|-$20(a6), d0
004324|andi.w|#$4000, d0
004328|beq.b|$4362
00432A|cmpi.w|#$13, -$28(a6)
004330|beq.b|$433a
004332|cmpi.w|#$12, -$28(a6)
004338|bne.b|$4362
00433A|cmpi.w|#$11, $e(a6)
004340|bge.b|$4362
004342|move.w|$e(a6), -(a7)
004346|move.w|$c(a6), -(a7)
00434A|move.l|$8(a6), -(a7)
00434E|jsr|$74b6.l
004354|addq.w|#$8, a7
004356|tst.w|d0
004358|beq.b|$4362
00435A|move.w|$e(a6), -$2e(a6)
004360|bra.b|$4376
004362|move.w|-$2c(a6), -(a7)
004366|move.w|-$28(a6), -(a7)
00436A|jsr|$2ef8.l
004370|addq.w|#$4, a7
004372|move.w|d0, -$2e(a6)
004376|move.w|-$2e(a6), -(a7)
00437A|move.w|$c(a6), -(a7)
00437E|jsr|$46ba.l
004384|addq.w|#$4, a7
004386|move.w|d0, -$32(a6)
00438A|move.w|-$2e(a6), -(a7)
00438E|move.w|-$32(a6), -(a7)
004392|move.l|a5, -(a7)
004394|jsr|$2f40.l
00439A|addq.w|#$8, a7
00439C|tst.w|d0
00439E|beq.w|$3d40
0043A2|movea.l|$8(a6), a0
0043A6|move.w|$10(a5), d0
0043AA|or.w|d0, $10(a0)
0043AE|move.w|-$20(a6), d0
0043B2|andi.w|#$4000, d0
0043B6|beq.b|$4412
0043B8|cmpi.w|#$13, -$2c(a6)
0043BE|beq.b|$43c8
0043C0|cmpi.w|#$12, -$2c(a6)
0043C6|bne.b|$43f0
0043C8|move.b|$f(a5), d0
0043CC|ext.w|d0
0043CE|move.w|d0, -(a7)
0043D0|move.w|$c(a6), -(a7)
0043D4|move.l|$8(a6), -(a7)
0043D8|jsr|$74b6.l
0043DE|addq.w|#$8, a7
0043E0|tst.w|d0
0043E2|beq.b|$43f0
0043E4|move.b|$f(a5), d0
0043E8|ext.w|d0
0043EA|move.w|d0, -$2c(a6)
0043EE|bra.b|$4422
0043F0|move.b|$3(a3), d1
0043F4|ext.w|d1
0043F6|move.b|$2(a3), d0
0043FA|ext.w|d0
0043FC|cmp.w|d1, d0
0043FE|bne.b|$4422
004400|move.b|$f(a5), d1
004404|ext.w|d1
004406|move.w|-$2c(a6), d0
00440A|cmp.w|d1, d0
00440C|beq.b|$4422
00440E|bra.w|$3d40
004412|move.b|$f(a5), d0
004416|ext.w|d0
004418|move.w|d0, -(a7)
00441A|jsr|$2e30.l
004420|addq.w|#$2, a7
004422|cmpi.w|#$11, -$2c(a6)
004428|blt.b|$4452
00442A|cmpi.w|#$11, -$2c(a6)
004430|beq.b|$4452
004432|moveq|#$1, d0
004434|move.w|d0, -(a7)
004436|move.w|-$2c(a6), -(a7)
00443A|move.l|$8(a6), -(a7)
00443E|jsr|$7424.l
004444|addq.w|#$8, a7
004446|move.w|d0, -$2c(a6)
00444A|tst.w|-$2c(a6)
00444E|blt.w|$3d40
004452|move.w|-$2c(a6), d0
004456|movea.l|$8(a6), a0
00445A|move.b|d0, $e(a0)
00445E|cmpi.w|#$11, -$2c(a6)
004464|beq.b|$447a
004466|move.l|a4, d0
004468|beq.b|$447a
00446A|move.w|-$2c(a6), -(a7)
00446E|move.l|$8(a6), -(a7)
004472|jsr|$3436.l
004478|addq.w|#$6, a7
00447A|move.l|-$14(a6), d0
00447E|andi.l|#$2, d0
004484|bne.b|$44a2
004486|cmpi.b|#$11, $3(a3)
00448C|bge.b|$44a2
00448E|move.b|$3(a3), d0
004492|ext.w|d0
004494|move.w|d0, -(a7)
004496|move.l|$8(a6), -(a7)
00449A|jsr|$3436.l
0044A0|addq.w|#$6, a7
0044A2|move.l|-$18(a6), d0
0044A6|andi.l|#$2, d0
0044AC|bne.b|$44ca
0044AE|cmpi.b|#$11, $4(a3)
0044B4|bge.b|$44ca
0044B6|move.b|$4(a3), d0
0044BA|ext.w|d0
0044BC|move.w|d0, -(a7)
0044BE|move.l|$8(a6), -(a7)
0044C2|jsr|$3436.l
0044C8|addq.w|#$6, a7
0044CA|clr.w|-$42(a6)
0044CE|move.l|-$10(a6), -(a7)
0044D2|move.l|-$18(a6), -(a7)
0044D6|jsr|$3ad6.l
0044DC|addq.w|#$8, a7
0044DE|tst.w|d0
0044E0|beq.b|$4516
0044E2|move.l|-$18(a6), d0
0044E6|andi.l|#$c004004, d0
0044EC|cmpi.l|#$c004000, d0
0044F2|bne.b|$4516
0044F4|move.l|-$10(a6), d0
0044F8|andi.l|#$c004000, d0
0044FE|bne.b|$4516
004500|pea.l|-$42(a6)
004504|moveq|#$1, d0
004506|move.w|d0, -(a7)
004508|move.l|$8(a6), -(a7)
00450C|jsr|$34ee.l
004512|lea.l|$a(a7), a7
004516|move.l|-$c(a6), -(a7)
00451A|move.l|-$14(a6), -(a7)
00451E|jsr|$3ad6.l
004524|addq.w|#$8, a7
004526|tst.w|d0
004528|beq.b|$455c
00452A|move.l|-$14(a6), d0
00452E|andi.l|#$c004004, d0
004534|cmpi.l|#$c004000, d0
00453A|bne.b|$455c
00453C|move.l|-$c(a6), d0
004540|andi.l|#$c004000, d0
004546|bne.b|$455c
004548|pea.l|-$42(a6)
00454C|clr.w|-(a7)
00454E|move.l|$8(a6), -(a7)
004552|jsr|$34ee.l
004558|lea.l|$a(a7), a7
00455C|move.l|-$10(a6), -(a7)
004560|move.l|-$18(a6), -(a7)
004564|jsr|$3ad6.l
00456A|addq.w|#$8, a7
00456C|tst.w|d0
00456E|beq.b|$45a8
004570|move.l|-$18(a6), d0
004574|andi.l|#$c004004, d0
00457A|cmpi.l|#$c004004, d0
004580|bne.b|$45a8
004582|move.l|-$10(a6), d0
004586|andi.l|#$c004000, d0
00458C|bne.b|$45a8
00458E|pea.l|-$42(a6)
004592|moveq|#$1, d0
004594|move.w|d0, -(a7)
004596|move.w|-$40(a6), -(a7)
00459A|move.l|$8(a6), -(a7)
00459E|jsr|$3666.l
0045A4|lea.l|$c(a7), a7
0045A8|move.l|-$c(a6), -(a7)
0045AC|move.l|-$14(a6), -(a7)
0045B0|jsr|$3ad6.l
0045B6|addq.w|#$8, a7
0045B8|tst.w|d0
0045BA|beq.b|$45f2
0045BC|move.l|-$14(a6), d0
0045C0|andi.l|#$c004004, d0
0045C6|cmpi.l|#$c004004, d0
0045CC|bne.b|$45f2
0045CE|move.l|-$c(a6), d0
0045D2|andi.l|#$c004000, d0
0045D8|bne.b|$45f2
0045DA|pea.l|-$42(a6)
0045DE|clr.w|-(a7)
0045E0|move.w|-$3e(a6), -(a7)
0045E4|move.l|$8(a6), -(a7)
0045E8|jsr|$3666.l
0045EE|lea.l|$c(a7), a7
0045F2|tst.w|-$42(a6)
0045F6|beq.b|$461e
0045F8|clr.w|-(a7)
0045FA|move.l|$8(a6), -(a7)
0045FE|jsr|$3af4.l
004604|addq.w|#$6, a7
004606|move.l|d0, $8(a6)
00460A|move.w|-$24(a6), $d77e.l
004612|move.w|-$26(a6), $d780.l
00461A|bra.w|$3ba8
00461E|cmpi.w|#$11, -$2c(a6)
004624|beq.b|$4636
004626|move.w|-$2c(a6), -(a7)
00462A|move.l|$8(a6), -(a7)
00462E|jsr|$3436.l
004634|addq.w|#$6, a7
004636|move.b|$5(a3), d0
00463A|ext.w|d0
00463C|move.w|d0, -$38(a6)
004640|cmpi.w|#$15, d0
004644|bne.b|$464e
004646|move.w|-$2c(a6), -$38(a6)
00464C|bra.b|$467a
00464E|cmpi.w|#$16, -$38(a6)
004654|bne.b|$4662
004656|move.w|-$2c(a6), -(a7)
00465A|jsr|$2dd0.l
004660|bra.b|$4674
004662|cmpi.w|#$17, -$38(a6)
004668|bne.b|$467a
00466A|move.w|-$2c(a6), -(a7)
00466E|jsr|$2db4.l
004674|addq.w|#$2, a7
004676|move.w|d0, -$38(a6)
00467A|move.w|-$38(a6), d0
00467E|movea.l|$8(a6), a0
004682|move.b|d0, $f(a0)
004686|cmpi.w|#$11, -$38(a6)
00468C|beq.b|$469e
00468E|move.w|-$38(a6), -(a7)
004692|move.l|$8(a6), -(a7)
004696|jsr|$3436.l
00469C|addq.w|#$6, a7
00469E|move.w|-$24(a6), $d77e.l
0046A6|move.w|-$26(a6), $d780.l
0046AE|moveq|#$1, d0
0046B0|movem.l|-$4e(a6), a3-a5
0046B6|unlk|a6
0046B8|rts|
0046BA|link.w|a6, #$fffc
0046BE|movem.l|d7, (a7)
0046C2|cmpi.w|#$11, $a(a6)
0046C8|bge.b|$46f2
0046CA|move.w|$a(a6), d1
0046CE|muls.w|#$c, d1
0046D2|movea.l|d1, a0
0046D4|adda.l|#$d004, a0
0046DA|move.w|(a0), d0
0046DC|move.w|d0, d7
0046DE|tst.w|d7
0046E0|bge.b|$4700
0046E2|move.l|#$a8d0, -(a7)
0046E8|jsr|$784c.l
0046EE|addq.w|#$4, a7
0046F0|bra.b|$4700
0046F2|cmpi.w|#$13, $a(a6)
0046F8|bne.b|$46fe
0046FA|moveq|#$1, d7
0046FC|bra.b|$4700
0046FE|moveq|#$2, d7
004700|move.w|d7, d0
004702|movem.l|-$4(a6), d7
004708|unlk|a6
00470A|rts|
00470C|link.w|a6, #$0
004710|jsr|$1e4c.l
004716|jsr|$4720.l
00471C|unlk|a6
00471E|rts|
004720|link.w|a6, #$fff8
004724|movem.l|d7/a5, (a7)
004728|jsr|$757e.l
00472E|move.w|d0, d7
004730|bne.b|$4738
004732|clr.l|d0
004734|bra.w|$4836
004738|jsr|$1de6.l
00473E|movea.l|d0, a5
004740|move.w|d7, (a5)
004742|jsr|$74da.l
004748|move.b|d0, $2(a5)
00474C|clr.w|$8(a5)
004750|cmpi.b|#$9, $2(a5)
004756|bne.b|$4762
004758|jsr|$757e.l
00475E|move.w|d0, $8(a5)
004762|move.w|d7, d0
004764|movea.l|#$a378, a0
00476A|move.w|#$9, d1
00476E|bra.b|$4772
004770|addq.w|#$4, a0
004772|cmp.w|(a0)+, d0
004774|dbeq|d1, $4770
004778|movea.l|(a0), a0
00477A|jmp|(a0)
00477C|bra.w|$4834
004780|jsr|$757e.l
004786|move.w|d0, $12(a5)
00478A|bra.w|$4834
00478E|jsr|$75d6.l
004794|move.l|d0, $12(a5)
004798|bra.w|$4834
00479C|pea.l|$12(a5)
0047A0|jsr|$7530.l
0047A6|addq.w|#$4, a7
0047A8|bra.w|$4834
0047AC|jsr|$757e.l
0047B2|move.w|d0, $12(a5)
0047B6|jsr|$74da.l
0047BC|move.w|d0, $14(a5)
0047C0|jsr|$757e.l
0047C6|move.w|d0, $16(a5)
0047CA|bra.b|$4834
0047CC|jsr|$757e.l
0047D2|move.w|d0, $12(a5)
0047D6|jsr|$74da.l
0047DC|move.w|d0, $14(a5)
0047E0|move.w|#$80, -(a7)
0047E4|move.l|#$d5de, -(a7)
0047EA|jsr|$7680.l
0047F0|addq.w|#$6, a7
0047F2|move.l|#$d5de, -(a7)
0047F8|jsr|$628.l
0047FE|addq.w|#$4, a7
004800|bra.b|$4830
004802|jsr|$74da.l
004808|move.b|d0, $16(a5)
00480C|jsr|$74da.l
004812|move.b|d0, $17(a5)
004816|jsr|$4720.l
00481C|bra.w|$4794
004820|jsr|$4720.l
004826|move.l|d0, $12(a5)
00482A|jsr|$4720.l
004830|move.l|d0, $16(a5)
004834|move.l|a5, d0
004836|movem.l|-$8(a6), d7/a5
00483C|unlk|a6
00483E|rts|
004840|link.w|a6, #$0
004844|move.l|$c(a6), -(a7)
004848|clr.l|-(a7)
00484A|move.l|$8(a6), -(a7)
00484E|jsr|$485c.l
004854|lea.l|$c(a7), a7
004858|unlk|a6
00485A|rts|
00485C|link.w|a6, #$fff8
004860|movem.l|a4-a5, (a7)
004864|movea.l|$8(a6), a5
004868|cmpi.w|#$14, (a5)
00486C|blt.b|$48a2
00486E|move.l|$10(a6), -(a7)
004872|move.l|a5, -(a7)
004874|move.l|$12(a5), -(a7)
004878|jsr|$485c.l
00487E|lea.l|$c(a7), a7
004882|cmpi.w|#$43, (a5)
004886|beq.b|$48a2
004888|movea.l|$16(a5), a4
00488C|move.l|a4, d0
00488E|beq.b|$48a2
004890|move.l|$10(a6), -(a7)
004894|move.l|a5, -(a7)
004896|move.l|a4, -(a7)
004898|jsr|$485c.l
00489E|lea.l|$c(a7), a7
0048A2|move.l|$c(a6), -(a7)
0048A6|move.l|a5, -(a7)
0048A8|movea.l|$10(a6), a0
0048AC|jsr|(a0)
0048AE|addq.w|#$8, a7
0048B0|movem.l|-$8(a6), a4-a5
0048B6|unlk|a6
0048B8|rts|
0048BA|link.w|a6, #$fff8
0048BE|movem.l|d7/a5, (a7)
0048C2|movea.l|$8(a6), a5
0048C6|move.l|a5, d0
0048C8|bne.b|$48d8
0048CA|clr.w|-(a7)
0048CC|jsr|$75a6.l
0048D2|addq.w|#$2, a7
0048D4|bra.w|$49d8
0048D8|move.w|(a5), d7
0048DA|move.w|d7, -(a7)
0048DC|jsr|$75a6.l
0048E2|addq.w|#$2, a7
0048E4|move.b|$2(a5), d0
0048E8|ext.w|d0
0048EA|move.w|d0, -(a7)
0048EC|jsr|$74f0.l
0048F2|addq.w|#$2, a7
0048F4|cmpi.b|#$9, $2(a5)
0048FA|bne.b|$4908
0048FC|move.w|$8(a5), -(a7)
004900|jsr|$75a6.l
004906|addq.w|#$2, a7
004908|move.w|d7, d0
00490A|movea.l|#$a3b4, a0
004910|move.w|#$9, d1
004914|bra.b|$4918
004916|addq.w|#$4, a0
004918|cmp.w|(a0)+, d0
00491A|dbeq|d1, $4916
00491E|movea.l|(a0), a0
004920|jmp|(a0)
004922|bra.w|$49d8
004926|move.w|$12(a5), -(a7)
00492A|bra.b|$48cc
00492C|move.l|$12(a5), -(a7)
004930|jsr|$75fe.l
004936|bra.w|$49d6
00493A|pea.l|$12(a5)
00493E|jsr|$7554.l
004944|bra.w|$49d6
004948|move.w|$12(a5), -(a7)
00494C|jsr|$75a6.l
004952|addq.w|#$2, a7
004954|move.w|$14(a5), -(a7)
004958|jsr|$74f0.l
00495E|addq.w|#$2, a7
004960|move.w|$16(a5), -(a7)
004964|bra.w|$48cc
004968|move.w|$12(a5), -(a7)
00496C|jsr|$75a6.l
004972|addq.w|#$2, a7
004974|move.w|$14(a5), -(a7)
004978|jsr|$74f0.l
00497E|addq.w|#$2, a7
004980|move.l|$16(a5), d0
004984|move.l|d0, -(a7)
004986|move.w|#$4, d0
00498A|ext.l|d0
00498C|add.l|d0, (a7)
00498E|move.l|(a7)+, d0
004990|move.l|d0, -(a7)
004992|jsr|$76b2.l
004998|bra.b|$49d6
00499A|move.b|$16(a5), d0
00499E|ext.w|d0
0049A0|move.w|d0, -(a7)
0049A2|jsr|$74f0.l
0049A8|addq.w|#$2, a7
0049AA|move.b|$17(a5), d0
0049AE|ext.w|d0
0049B0|move.w|d0, -(a7)
0049B2|jsr|$74f0.l
0049B8|addq.w|#$2, a7
0049BA|move.l|$12(a5), -(a7)
0049BE|bra.b|$49d0
0049C0|move.l|$12(a5), -(a7)
0049C4|jsr|$48ba.l
0049CA|addq.w|#$4, a7
0049CC|move.l|$16(a5), -(a7)
0049D0|jsr|$48ba.l
0049D6|addq.w|#$4, a7
0049D8|movem.l|-$8(a6), d7/a5
0049DE|unlk|a6
0049E0|rts|
0049E2|link.w|a6, #$fff0
0049E6|movem.l|d6-d7/a4-a5, (a7)
0049EA|movea.l|$8(a6), a5
0049EE|tst.w|$c(a6)
0049F2|beq.b|$4a10
0049F4|move.b|$2(a5), d0
0049F8|ext.w|d0
0049FA|muls.w|#$a, d0
0049FE|movea.l|d0, a0
004A00|adda.l|#$d1ca, a0
004A06|move.b|(a0), d0
004A08|ext.w|d0
004A0A|add.w|d0, $d7e2.l
004A10|moveq|#$8, d7
004A12|moveq|#$1, d6
004A14|move.b|d7, d0
004A16|ext.w|d0
004A18|move.w|d0, -(a7)
004A1A|moveq|#$7, d0
004A1C|move.w|d0, -(a7)
004A1E|jsr|$1d46.l
004A24|addq.w|#$4, a7
004A26|movea.l|d0, a4
004A28|move.w|d6, $12(a4)
004A2C|move.l|a4, -(a7)
004A2E|jsr|$1f60.l
004A34|addq.w|#$4, a7
004A36|movea.l|d0, a4
004A38|clr.w|-(a7)
004A3A|move.b|d7, d0
004A3C|ext.w|d0
004A3E|move.w|d0, -(a7)
004A40|move.l|a4, -(a7)
004A42|moveq|#$15, d0
004A44|move.w|d0, -(a7)
004A46|jsr|$1d88.l
004A4C|lea.l|$a(a7), a7
004A50|movea.l|d0, a4
004A52|move.w|$d7e2.l, -(a7)
004A58|jsr|$1c84.l
004A5E|addq.w|#$2, a7
004A60|move.l|d0, $16(a4)
004A64|move.w|$8(a5), -(a7)
004A68|move.b|$2(a5), d0
004A6C|ext.w|d0
004A6E|move.w|d0, -(a7)
004A70|move.l|a4, -(a7)
004A72|moveq|#$32, d0
004A74|move.w|d0, -(a7)
004A76|jsr|$1d88.l
004A7C|lea.l|$a(a7), a7
004A80|movea.l|d0, a4
004A82|move.l|a4, d0
004A84|movem.l|-$10(a6), d6-d7/a4-a5
004A8A|unlk|a6
004A8C|rts|
004A8E|link.w|a6, #$ffda
004A92|movem.l|d3-d7/a4-a5, (a7)
004A96|movea.l|$8(a6), a5
004A9A|move.w|(a5), d0
004A9C|move.w|d0, d6
004A9E|cmpi.w|#$49, d0
004AA2|bne.b|$4abe
004AA4|movea.l|$12(a5), a0
004AA8|move.l|$a(a0), d0
004AAC|move.l|d0, $a(a5)
004AB0|movea.l|$12(a5), a0
004AB4|move.b|$3(a0), $3(a5)
004ABA|bra.w|$4e0a
004ABE|clr.l|d5
004AC0|clr.b|d4
004AC2|cmpi.w|#$1, d6
004AC6|beq.b|$4ad0
004AC8|cmpi.w|#$2, d6
004ACC|bne.w|$4c14
004AD0|ori.l|#$800, d5
004AD6|move.l|a5, -(a7)
004AD8|jsr|$1eba.l
004ADE|addq.w|#$4, a7
004AE0|move.l|d0, -$4(a6)
004AE4|bne.b|$4aee
004AE6|ori.l|#$40, d5
004AEC|bra.b|$4b10
004AEE|cmpi.l|#$1, -$4(a6)
004AF6|bne.b|$4b00
004AF8|ori.l|#$80, d5
004AFE|bra.b|$4b10
004B00|cmpi.l|#$2, -$4(a6)
004B08|bne.b|$4b10
004B0A|ori.l|#$100, d5
004B10|cmpi.l|#$1, -$4(a6)
004B18|blt.b|$4b2a
004B1A|cmpi.l|#$8, -$4(a6)
004B22|bgt.b|$4b2a
004B24|ori.l|#$200, d5
004B2A|cmpi.l|#$ffffff80, -$4(a6)
004B32|blt.b|$4b50
004B34|cmpi.l|#$7f, -$4(a6)
004B3C|bgt.b|$4b50
004B3E|ori.l|#$400, d5
004B44|tst.l|-$4(a6)
004B48|blt.b|$4b50
004B4A|ori.l|#$10000000, d5
004B50|cmpi.w|#$2, d6
004B54|bne.b|$4bb2
004B56|move.l|-$4(a6), d0
004B5A|lsr.l|#$8, d0
004B5C|lsr.l|#$8, d0
004B5E|move.w|d0, d7
004B60|bne.b|$4b6a
004B62|ori.l|#$400000, d5
004B68|bra.b|$4b9e
004B6A|cmpi.w|#$ffff, d7
004B6E|bne.b|$4b78
004B70|ori.l|#$1000000, d5
004B76|bra.b|$4b9e
004B78|move.w|d7, d1
004B7A|subq.w|#$1, d1
004B7C|move.w|d7, d0
004B7E|and.w|d1, d0
004B80|bne.b|$4b8a
004B82|ori.l|#$40000, d5
004B88|bra.b|$4b9e
004B8A|move.w|d7, d1
004B8C|not.w|d1
004B8E|move.w|d7, d0
004B90|not.w|d0
004B92|subq.w|#$1, d0
004B94|and.w|d1, d0
004B96|bne.b|$4b9e
004B98|ori.l|#$80000, d5
004B9E|cmpi.l|#$ffff8000, -$4(a6)
004BA6|blt.b|$4bc4
004BA8|cmpi.l|#$7fff, -$4(a6)
004BB0|bgt.b|$4bc4
004BB2|ori.l|#$1000, d5
004BB8|tst.l|-$4(a6)
004BBC|blt.b|$4bc4
004BBE|ori.l|#$20000000, d5
004BC4|move.w|-$2(a6), d0
004BC8|move.w|d0, d7
004BCA|bne.b|$4bd6
004BCC|ori.l|#$800000, d5
004BD2|bra.w|$4dfe
004BD6|cmpi.w|#$ffff, d7
004BDA|bne.b|$4be6
004BDC|ori.l|#$2000000, d5
004BE2|bra.w|$4dfe
004BE6|move.w|d7, d1
004BE8|subq.w|#$1, d1
004BEA|move.w|d7, d0
004BEC|and.w|d1, d0
004BEE|bne.b|$4bfa
004BF0|ori.l|#$100000, d5
004BF6|bra.w|$4dfe
004BFA|move.w|d7, d1
004BFC|not.w|d1
004BFE|move.w|d7, d0
004C00|not.w|d0
004C02|subq.w|#$1, d0
004C04|and.w|d1, d0
004C06|bne.w|$4dfe
004C0A|ori.l|#$200000, d5
004C10|bra.w|$4dfe
004C14|cmpi.w|#$3, d6
004C18|bne.b|$4c52
004C1A|ori.l|#$10000, d5
004C20|clr.w|-$6(a6)
004C24|cmpi.w|#$8, -$6(a6)
004C2A|bge.b|$4c3e
004C2C|movea.l|a5, a0
004C2E|adda.w|-$6(a6), a0
004C32|tst.b|$12(a0)
004C36|bne.b|$4c3e
004C38|addq.w|#$1, -$6(a6)
004C3C|bra.b|$4c24
004C3E|cmpi.w|#$8, -$6(a6)
004C44|bne.w|$4dfe
004C48|ori.l|#$40, d5
004C4E|bra.w|$4dfe
004C52|cmpi.w|#$7, d6
004C56|bne.b|$4c74
004C58|cmpi.w|#$8, $12(a5)
004C5E|bge.b|$4c6a
004C60|ori.l|#$8000, d5
004C66|bra.w|$4dfe
004C6A|ori.l|#$4000, d5
004C70|bra.w|$4dfe
004C74|cmpi.w|#$33, d6
004C78|bne.b|$4c84
004C7A|ori.l|#$2000, d5
004C80|bra.w|$4dfe
004C84|cmpi.w|#$5, d6
004C88|beq.b|$4c90
004C8A|cmpi.w|#$6, d6
004C8E|bne.b|$4c9a
004C90|ori.l|#$8000000, d5
004C96|bra.w|$4dfe
004C9A|cmpi.w|#$14, d6
004C9E|beq.b|$4ca6
004CA0|cmpi.w|#$15, d6
004CA4|bne.b|$4cec
004CA6|move.b|$2(a5), d0
004CAA|ext.w|d0
004CAC|movea.w|d0, a0
004CAE|adda.l|#$d268, a0
004CB4|move.b|(a0), d0
004CB6|ext.w|d0
004CB8|andi.w|#$80, d0
004CBC|beq.b|$4cec
004CBE|movea.l|$16(a5), a0
004CC2|move.l|$a(a0), d0
004CC6|andi.l|#$1000, d0
004CCC|beq.w|$4dfe
004CD0|movea.l|$12(a5), a0
004CD4|move.l|$a(a0), d0
004CD8|andi.l|#$8000, d0
004CDE|beq.w|$4dfe
004CE2|ori.l|#$20000, d5
004CE8|bra.w|$4dfe
004CEC|cmpi.w|#$32, d6
004CF0|bne.w|$4da6
004CF4|movea.l|$12(a5), a4
004CF8|movea.l|a4, a0
004CFA|move.w|(a0), d0
004CFC|move.w|d0, d6
004CFE|cmpi.w|#$49, d0
004D02|bne.b|$4d0e
004D04|movea.l|$12(a4), a4
004D08|movea.l|a4, a0
004D0A|move.w|(a0), d0
004D0C|move.w|d0, d6
004D0E|cmpi.w|#$3b, d6
004D12|beq.b|$4d1a
004D14|cmpi.w|#$3a, d6
004D18|bne.b|$4d6e
004D1A|movea.l|$12(a4), a0
004D1E|move.l|$a(a0), d0
004D22|andi.l|#$8000, d0
004D28|beq.b|$4d6e
004D2A|movea.l|$16(a4), a0
004D2E|move.l|$a(a0), d0
004D32|andi.l|#$200, d0
004D38|beq.b|$4d6e
004D3A|move.b|$2(a5), d0
004D3E|ext.w|d0
004D40|muls.w|#$a, d0
004D44|movea.l|d0, a0
004D46|adda.l|#$d1cb, a0
004D4C|move.b|(a0), d0
004D4E|ext.w|d0
004D50|ext.l|d0
004D52|move.l|d0, -$a(a6)
004D56|move.l|$16(a4), -(a7)
004D5A|jsr|$1eba.l
004D60|addq.w|#$4, a7
004D62|cmp.l|-$a(a6), d0
004D66|bne.b|$4d6e
004D68|ori.l|#$4000000, d5
004D6E|cmpi.w|#$14, d6
004D72|beq.b|$4d7a
004D74|cmpi.w|#$15, d6
004D78|bne.b|$4d8c
004D7A|move.l|$a(a4), d0
004D7E|andi.l|#$20000, d0
004D84|beq.b|$4d8c
004D86|ori.l|#$8000000, d5
004D8C|move.l|$a(a4), d0
004D90|andi.l|#$8000, d0
004D96|beq.b|$4d9e
004D98|ori.l|#$8000000, d5
004D9E|ori.l|#$1, d5
004DA4|bra.b|$4dfe
004DA6|cmpi.w|#$34, d6
004DAA|beq.b|$4dca
004DAC|cmpi.w|#$35, d6
004DB0|beq.b|$4dca
004DB2|cmpi.w|#$42, d6
004DB6|beq.b|$4dca
004DB8|cmpi.w|#$4a, d6
004DBC|beq.b|$4dca
004DBE|cmpi.w|#$43, d6
004DC2|beq.b|$4dca
004DC4|cmpi.w|#$41, d6
004DC8|bne.b|$4dd0
004DCA|movea.l|$12(a5), a0
004DCE|bra.b|$4dfa
004DD0|cmpi.w|#$9, d6
004DD4|ble.b|$4dfe
004DD6|movea.l|$12(a5), a0
004DDA|move.b|$3(a0), d4
004DDE|tst.l|$16(a5)
004DE2|beq.b|$4dfe
004DE4|movea.l|$16(a5), a0
004DE8|move.b|$3(a0), d1
004DEC|ext.w|d1
004DEE|move.b|d4, d0
004DF0|ext.w|d0
004DF2|cmp.w|d1, d0
004DF4|bge.b|$4dfe
004DF6|movea.l|$16(a5), a0
004DFA|move.b|$3(a0), d4
004DFE|move.l|d5, $a(a5)
004E02|move.b|d4, d0
004E04|ext.w|d0
004E06|move.b|d0, $3(a5)
004E0A|movem.l|-$26(a6), d3-d7/a4-a5
004E10|unlk|a6
004E12|rts|
004E14|link.w|a6, #$fff8
004E18|movem.l|d6-d7, (a7)
004E1C|movea.l|$8(a6), a0
004E20|move.l|$12(a0), d0
004E24|move.l|d0, $8(a6)
004E28|movea.l|$8(a6), a0
004E2C|move.w|(a0), d0
004E2E|move.w|d0, d7
004E30|cmpi.w|#$14, d0
004E34|beq.b|$4e3c
004E36|cmpi.w|#$15, d7
004E3A|bne.b|$4e50
004E3C|movea.l|$8(a6), a1
004E40|movea.l|$16(a1), a0
004E44|move.l|$a(a0), d0
004E48|andi.l|#$1000, d0
004E4E|bne.b|$4e1c
004E50|move.l|$8(a6), d0
004E54|movem.l|-$8(a6), d6-d7
004E5A|unlk|a6
004E5C|rts|
004E5E|link.w|a6, #$0
004E62|move.l|$8(a6), -(a7)
004E66|move.l|#$a8d6, -(a7)
004E6C|jsr|$800e.l
004E72|addq.w|#$8, a7
004E74|unlk|a6
004E76|rts|
004E78|link.w|a6, #$fff8
004E7C|movem.l|d7/a5, (a7)
004E80|movea.l|$8(a6), a5
004E84|move.b|$2(a5), d0
004E88|ext.w|d0
004E8A|move.w|d0, d7
004E8C|tst.w|d7
004E8E|bne.b|$4e96
004E90|moveq|#$2, d0
004E92|move.b|d0, $2(a5)
004E96|cmpi.w|#$1, d7
004E9A|bne.b|$4ea2
004E9C|moveq|#$3, d0
004E9E|move.b|d0, $2(a5)
004EA2|cmpi.w|#$6, d7
004EA6|bne.b|$4eae
004EA8|moveq|#$7, d0
004EAA|move.b|d0, $2(a5)
004EAE|movem.l|-$8(a6), d7/a5
004EB4|unlk|a6
004EB6|rts|
004EB8|link.w|a6, #$0
004EBC|clr.w|$d7de.l
004EC2|clr.w|$d7e0.l
004EC8|clr.w|$d7ee.l
004ECE|clr.w|$d7e4.l
004ED4|clr.w|$d782.l
004EDA|unlk|a6
004EDC|rts|
004EDE|link.w|a6, #$0
004EE2|andi.w|#$38f8, $d782.l
004EEA|moveq|#$a, d0
004EEC|move.w|d0, -(a7)
004EEE|jsr|$74f0.l
004EF4|addq.w|#$2, a7
004EF6|move.w|$d7e0.l, -(a7)
004EFC|jsr|$75a6.l
004F02|addq.w|#$2, a7
004F04|move.w|$d782.l, -(a7)
004F0A|jsr|$75a6.l
004F10|addq.w|#$2, a7
004F12|unlk|a6
004F14|rts|
004F16|link.w|a6, #$0
004F1A|jsr|$757e.l
004F20|move.w|d0, $d7de.l
004F26|move.w|$d7de.l, d0
004F2C|cmp.w|$d7e0.l, d0
004F32|ble.b|$4f3e
004F34|move.w|$d7de.l, $d7e0.l
004F3E|jsr|$757e.l
004F44|move.w|d0, $d7e4.l
004F4A|move.w|$d7e4.l, d0
004F50|or.w|d0, $d782.l
004F56|unlk|a6
004F58|rts|
004F5A|link.w|a6, #$0
004F5E|move.w|$8(a6), d0
004F62|movea.l|#$a3f0, a0
004F68|move.w|#$6, d1
004F6C|bra.b|$4f70
004F6E|addq.w|#$4, a0
004F70|cmp.w|(a0)+, d0
004F72|dbeq|d1, $4f6e
004F76|movea.l|(a0), a0
004F78|jmp|(a0)
004F7A|bra.b|$4f9e
004F7C|moveq|#$27, d0
004F7E|bra.b|$4f94
004F80|moveq|#$17, d0
004F82|bra.b|$4f94
004F84|tst.w|$a(a6)
004F88|ble.b|$4f92
004F8A|bra.b|$4f7c
004F8C|tst.w|$a(a6)
004F90|bgt.b|$4f80
004F92|moveq|#$1f, d0
004F94|move.w|d0, -(a7)
004F96|jsr|$75a6.l
004F9C|addq.w|#$2, a7
004F9E|unlk|a6
004FA0|rts|
004FA2|link.w|a6, #$ffe6
004FA6|moveq|#$32, d0
004FA8|move.w|d0, -$1a(a6)
004FAC|moveq|#$8, d0
004FAE|move.b|d0, -$18(a6)
004FB2|move.l|$8(a6), -$8(a6)
004FB8|clr.l|-(a7)
004FBA|pea.l|-$1a(a6)
004FBE|jsr|$4a8e.l
004FC4|addq.w|#$8, a7
004FC6|move.l|$10(a6), -(a7)
004FCA|move.w|$e(a6), -(a7)
004FCE|move.w|$c(a6), -(a7)
004FD2|pea.l|-$1a(a6)
004FD6|jsr|$53ba.l
004FDC|lea.l|$c(a7), a7
004FE0|unlk|a6
004FE2|rts|
004FE4|link.w|a6, #$0
004FE8|move.w|$8(a6), -(a7)
004FEC|moveq|#$61, d0
004FEE|move.w|d0, -(a7)
004FF0|jsr|$5a12.l
004FF6|addq.w|#$4, a7
004FF8|unlk|a6
004FFA|rts|
004FFC|link.w|a6, #$0
005000|move.w|$a(a6), -(a7)
005004|move.w|$8(a6), d0
005008|subi.w|#$14, d0
00500C|muls.w|#$3, d0
005010|movea.l|d0, a0
005012|adda.l|#$d120, a0
005018|clr.w|d0
00501A|move.b|(a0), d0
00501C|move.w|d0, -(a7)
00501E|jsr|$5a12.l
005024|addq.w|#$4, a7
005026|unlk|a6
005028|rts|
00502A|link.w|a6, #$ffe6
00502E|movem.l|d5-d7, (a7)
005032|cmpi.w|#$3, $a(a6)
005038|bge.b|$50b2
00503A|clr.w|-$2(a6)
00503E|move.w|-$2(a6), d0
005042|cmp.w|$a(a6), d0
005046|bge.b|$50a4
005048|move.w|-$2(a6), d1
00504C|ext.l|d1
00504E|lsl.l|#$2, d1
005050|movea.l|d1, a0
005052|adda.l|$d77a.l, a0
005058|move.w|(a0), d0
00505A|move.w|d0, d7
00505C|bne.b|$506e
00505E|clr.w|-(a7)
005060|moveq|#$54, d0
005062|move.w|d0, -(a7)
005064|jsr|$7a56.l
00506A|addq.w|#$4, a7
00506C|bra.b|$507e
00506E|clr.w|-(a7)
005070|move.w|d7, -(a7)
005072|moveq|#$18, d0
005074|move.w|d0, -(a7)
005076|jsr|$5a82.l
00507C|addq.w|#$6, a7
00507E|move.w|-$2(a6), d0
005082|ext.l|d0
005084|lsl.l|#$2, d0
005086|movea.l|d0, a0
005088|adda.l|$d77a.l, a0
00508E|move.w|$2(a0), -(a7)
005092|moveq|#$28, d0
005094|move.w|d0, -(a7)
005096|jsr|$4ffc.l
00509C|addq.w|#$4, a7
00509E|addq.w|#$1, -$2(a6)
0050A2|bra.b|$503e
0050A4|move.w|$8(a6), -(a7)
0050A8|jsr|$4fe4.l
0050AE|bra.w|$53ae
0050B2|movea.l|$d77a.l, a0
0050B8|move.w|(a0), d0
0050BA|move.w|d0, d7
0050BC|move.w|$a(a6), d1
0050C0|subq.w|#$1, d1
0050C2|ext.l|d1
0050C4|lsl.l|#$2, d1
0050C6|movea.l|d1, a0
0050C8|adda.l|$d77a.l, a0
0050CE|move.w|(a0), d0
0050D0|move.w|d0, d5
0050D2|move.w|d5, d0
0050D4|sub.w|d7, d0
0050D6|move.w|d0, d6
0050D8|tst.w|d6
0050DA|ble.w|$5236
0050DE|move.w|$a(a6), d0
0050E2|muls.w|#$3, d0
0050E6|cmp.w|d6, d0
0050E8|blt.w|$5236
0050EC|move.w|d7, -$a(a6)
0050F0|beq.b|$512a
0050F2|move.l|#$d123, -$e(a6)
0050FA|tst.w|-$a(a6)
0050FE|bge.b|$5112
005100|move.l|#$d120, -$e(a6)
005108|move.w|-$a(a6), d0
00510C|neg.w|d0
00510E|move.w|d0, -$a(a6)
005112|clr.w|-(a7)
005114|move.w|-$a(a6), -(a7)
005118|movea.l|-$e(a6), a0
00511C|move.b|(a0), d0
00511E|ext.w|d0
005120|move.w|d0, -(a7)
005122|jsr|$5a82.l
005128|addq.w|#$6, a7
00512A|clr.w|-(a7)
00512C|move.w|d6, -(a7)
00512E|moveq|#$18, d0
005130|move.w|d0, -(a7)
005132|jsr|$5a82.l
005138|addq.w|#$6, a7
00513A|move.w|$8(a6), -(a7)
00513E|moveq|#$2e, d0
005140|move.w|d0, -(a7)
005142|jsr|$4ffc.l
005148|addq.w|#$4, a7
00514A|clr.w|-(a7)
00514C|moveq|#$2, d0
00514E|move.w|d0, -(a7)
005150|moveq|#$3c, d0
005152|move.w|d0, -(a7)
005154|jsr|$5a82.l
00515A|addq.w|#$6, a7
00515C|moveq|#$8, d0
00515E|move.w|d0, -(a7)
005160|clr.w|-(a7)
005162|moveq|#$27, d0
005164|move.w|d0, -(a7)
005166|jsr|$5a4a.l
00516C|addq.w|#$6, a7
00516E|jsr|$762e.l
005174|move.w|d0, -$4(a6)
005178|moveq|#$8, d0
00517A|move.w|d0, -(a7)
00517C|move.w|-$4(a6), -(a7)
005180|move.w|#$403c, -(a7)
005184|moveq|#$8, d0
005186|move.w|d0, -(a7)
005188|jsr|$7a82.l
00518E|addq.w|#$8, a7
005190|moveq|#$8, d0
005192|move.w|d0, -(a7)
005194|moveq|#$10, d0
005196|move.w|d0, -(a7)
005198|moveq|#$29, d0
00519A|move.w|d0, -(a7)
00519C|jsr|$5a4a.l
0051A2|addq.w|#$6, a7
0051A4|moveq|#$10, d0
0051A6|move.w|d0, -(a7)
0051A8|moveq|#$62, d0
0051AA|move.w|d0, -(a7)
0051AC|jsr|$7a56.l
0051B2|addq.w|#$4, a7
0051B4|moveq|#$2, d0
0051B6|move.w|d0, -(a7)
0051B8|jsr|$7642.l
0051BE|addq.w|#$2, a7
0051C0|moveq|#$14, d0
0051C2|move.w|d0, -(a7)
0051C4|jsr|$74f0.l
0051CA|addq.w|#$2, a7
0051CC|clr.w|-(a7)
0051CE|jsr|$74f0.l
0051D4|addq.w|#$2, a7
0051D6|move.w|-$4(a6), -(a7)
0051DA|jsr|$608.l
0051E0|addq.w|#$2, a7
0051E2|clr.w|-$2(a6)
0051E6|cmp.w|d7, d5
0051E8|blt.w|$53a6
0051EC|move.w|$8(a6), -$4(a6)
0051F2|move.w|-$2(a6), d0
0051F6|ext.l|d0
0051F8|lsl.l|#$2, d0
0051FA|movea.l|d0, a0
0051FC|adda.l|$d77a.l, a0
005202|cmp.w|(a0), d7
005204|bne.b|$5222
005206|move.w|-$2(a6), d1
00520A|addq.w|#$1, -$2(a6)
00520E|ext.l|d1
005210|lsl.l|#$2, d1
005212|movea.l|d1, a0
005214|adda.l|$d77a.l, a0
00521A|move.w|$2(a0), d0
00521E|move.w|d0, -$4(a6)
005222|move.w|-$4(a6), -(a7)
005226|moveq|#$76, d0
005228|move.w|d0, -(a7)
00522A|jsr|$5a12.l
005230|addq.w|#$4, a7
005232|addq.w|#$1, d7
005234|bra.b|$51e6
005236|jsr|$762e.l
00523C|move.w|d0, -$4(a6)
005240|moveq|#$8, d0
005242|move.w|d0, -(a7)
005244|move.w|-$4(a6), -(a7)
005248|move.w|#$403c, -(a7)
00524C|moveq|#$29, d0
00524E|move.w|d0, -(a7)
005250|jsr|$7a82.l
005256|addq.w|#$8, a7
005258|moveq|#$1, d0
00525A|move.w|d0, -(a7)
00525C|move.w|$a(a6), -(a7)
005260|moveq|#$21, d0
005262|move.w|d0, -(a7)
005264|jsr|$5a82.l
00526A|addq.w|#$6, a7
00526C|jsr|$762e.l
005272|move.w|d0, -$6(a6)
005276|move.w|d0, -(a7)
005278|jsr|$4fe4.l
00527E|addq.w|#$2, a7
005280|jsr|$762e.l
005286|move.w|d0, -$8(a6)
00528A|move.w|d0, -(a7)
00528C|jsr|$608.l
005292|addq.w|#$2, a7
005294|moveq|#$8, d0
005296|move.w|d0, -(a7)
005298|moveq|#$4, d0
00529A|move.w|d0, -(a7)
00529C|moveq|#$9, d0
00529E|move.w|d0, -(a7)
0052A0|jsr|$5a82.l
0052A6|addq.w|#$6, a7
0052A8|move.w|-$6(a6), -(a7)
0052AC|jsr|$608.l
0052B2|addq.w|#$2, a7
0052B4|clr.w|-(a7)
0052B6|moveq|#$18, d0
0052B8|move.w|d0, -(a7)
0052BA|moveq|#$18, d0
0052BC|move.w|d0, -(a7)
0052BE|jsr|$5a4a.l
0052C4|addq.w|#$6, a7
0052C6|move.w|-$8(a6), -(a7)
0052CA|moveq|#$78, d0
0052CC|move.w|d0, -(a7)
0052CE|jsr|$5a12.l
0052D4|addq.w|#$4, a7
0052D6|moveq|#$8, d0
0052D8|move.w|d0, -(a7)
0052DA|moveq|#$10, d0
0052DC|move.w|d0, -(a7)
0052DE|moveq|#$29, d0
0052E0|move.w|d0, -(a7)
0052E2|jsr|$5a4a.l
0052E8|addq.w|#$6, a7
0052EA|moveq|#$10, d0
0052EC|move.w|d0, -(a7)
0052EE|moveq|#$62, d0
0052F0|move.w|d0, -(a7)
0052F2|jsr|$7a56.l
0052F8|addq.w|#$4, a7
0052FA|moveq|#$2, d0
0052FC|move.w|d0, -(a7)
0052FE|jsr|$7642.l
005304|addq.w|#$2, a7
005306|moveq|#$14, d0
005308|move.w|d0, -(a7)
00530A|jsr|$74f0.l
005310|addq.w|#$2, a7
005312|clr.w|-(a7)
005314|jsr|$74f0.l
00531A|addq.w|#$2, a7
00531C|move.w|-$4(a6), -(a7)
005320|jsr|$608.l
005326|addq.w|#$2, a7
005328|clr.w|-$2(a6)
00532C|move.w|-$2(a6), d0
005330|cmp.w|$a(a6), d0
005334|bge.b|$537e
005336|move.w|-$2(a6), d0
00533A|ext.l|d0
00533C|lsl.l|#$2, d0
00533E|movea.l|d0, a0
005340|adda.l|$d77a.l, a0
005346|move.w|(a0), -(a7)
005348|move.w|#$1038, -(a7)
00534C|moveq|#$74, d0
00534E|move.w|d0, -(a7)
005350|jsr|$7a56.l
005356|addq.w|#$6, a7
005358|move.w|-$2(a6), d0
00535C|ext.l|d0
00535E|lsl.l|#$2, d0
005360|movea.l|d0, a0
005362|adda.l|$d77a.l, a0
005368|move.w|$2(a0), -(a7)
00536C|moveq|#$76, d0
00536E|move.w|d0, -(a7)
005370|jsr|$5a12.l
005376|addq.w|#$4, a7
005378|addq.w|#$1, -$2(a6)
00537C|bra.b|$532c
00537E|movea.l|$d77a.l, a0
005384|move.w|(a0), -(a7)
005386|move.w|#$1038, -(a7)
00538A|moveq|#$74, d0
00538C|move.w|d0, -(a7)
00538E|jsr|$7a56.l
005394|addq.w|#$6, a7
005396|move.w|$8(a6), -(a7)
00539A|moveq|#$76, d0
00539C|move.w|d0, -(a7)
00539E|jsr|$5a12.l
0053A4|addq.w|#$4, a7
0053A6|clr.w|-(a7)
0053A8|jsr|$7642.l
0053AE|addq.w|#$2, a7
0053B0|movem.l|-$1a(a6), d5-d7
0053B6|unlk|a6
0053B8|rts|
0053BA|link.w|a6, #$ffe0
0053BE|movem.l|d5-d7/a5, (a7)
0053C2|movea.l|$8(a6), a5
0053C6|move.w|(a5), d0
0053C8|move.w|d0, d7
0053CA|cmpi.w|#$49, d0
0053CE|bne.b|$53d6
0053D0|movea.l|$12(a5), a5
0053D4|bra.b|$53c6
0053D6|cmpi.w|#$7, d7
0053DA|bne.w|$546c
0053DE|move.w|$12(a5), d0
0053E2|move.w|d0, -$2(a6)
0053E6|cmpi.w|#$11, d0
0053EA|blt.b|$53fa
0053EC|move.l|$8(a6), -(a7)
0053F0|move.w|d7, -(a7)
0053F2|jsr|$59f8.l
0053F8|addq.w|#$6, a7
0053FA|move.w|$e(a6), d0
0053FE|subq.w|#$1, $e(a6)
005402|tst.w|d0
005404|beq.b|$5436
005406|movea.w|$e(a6), a0
00540A|adda.l|$10(a6), a0
00540E|clr.w|d0
005410|move.b|(a0), d0
005412|cmpi.w|#$d2, d0
005416|bne.b|$542a
005418|move.w|-$2(a6), -(a7)
00541C|jsr|$2dd0.l
005422|addq.w|#$2, a7
005424|move.w|d0, -$2(a6)
005428|bra.b|$53fa
00542A|move.w|-$2(a6), -(a7)
00542E|jsr|$2db4.l
005434|bra.b|$5422
005436|move.w|-$2(a6), d0
00543A|muls.w|#$c, d0
00543E|movea.l|d0, a0
005440|adda.l|#$d00a, a0
005446|move.w|(a0), d0
005448|or.w|d0, $d782.l
00544E|move.w|-$2(a6), d0
005452|not.w|d0
005454|andi.w|#$f, d0
005458|move.w|d0, -$2(a6)
00545C|move.w|-$2(a6), -(a7)
005460|jsr|$75a6.l
005466|addq.w|#$2, a7
005468|bra.w|$56d2
00546C|clr.l|-$c(a6)
005470|move.b|$2(a5), d0
005474|ext.w|d0
005476|movea.w|d0, a0
005478|adda.l|#$a8dc, a0
00547E|move.b|(a0), d0
005480|ext.w|d0
005482|move.w|d0, d6
005484|move.w|$e(a6), d5
005488|move.w|d5, d0
00548A|subq.w|#$1, d5
00548C|tst.w|d0
00548E|beq.b|$54ac
005490|movea.w|d5, a0
005492|adda.l|$10(a6), a0
005496|clr.w|d0
005498|move.b|(a0), d0
00549A|cmpi.w|#$d2, d0
00549E|bne.b|$54a8
0054A0|move.w|d6, d0
0054A2|ext.l|d0
0054A4|add.l|d0, -$c(a6)
0054A8|asr.w|#$1, d6
0054AA|bra.b|$5488
0054AC|cmpi.w|#$1, d7
0054B0|bne.b|$54c4
0054B2|move.w|#$103c, -(a7)
0054B6|jsr|$75a6.l
0054BC|addq.w|#$2, a7
0054BE|move.w|$12(a5), -(a7)
0054C2|bra.b|$5460
0054C4|cmpi.w|#$2, d7
0054C8|bne.b|$5534
0054CA|tst.w|$e(a6)
0054CE|beq.b|$551a
0054D0|cmpi.l|#$2, -$c(a6)
0054D8|bne.b|$54e2
0054DA|move.l|$12(a5), -$10(a6)
0054E0|bra.b|$5504
0054E2|tst.l|-$c(a6)
0054E6|bne.b|$54f6
0054E8|move.l|$12(a5), d0
0054EC|asr.l|#$8, d0
0054EE|asr.l|#$8, d0
0054F0|move.l|d0, -$10(a6)
0054F4|bra.b|$5504
0054F6|move.l|$8(a6), -(a7)
0054FA|move.w|d7, -(a7)
0054FC|jsr|$59f8.l
005502|addq.w|#$6, a7
005504|move.w|#$103c, -(a7)
005508|jsr|$75a6.l
00550E|addq.w|#$2, a7
005510|move.w|-$e(a6), d0
005514|move.w|d0, -(a7)
005516|bra.w|$5460
00551A|move.w|#$203c, -(a7)
00551E|jsr|$75a6.l
005524|addq.w|#$2, a7
005526|move.l|$12(a5), -(a7)
00552A|jsr|$75fe.l
005530|bra.w|$56d0
005534|cmpi.w|#$3, d7
005538|bne.w|$560c
00553C|tst.l|-$c(a6)
005540|bne.b|$55a8
005542|move.b|$12(a5), d0
005546|ext.w|d0
005548|ext.l|d0
00554A|andi.l|#$ff, d0
005550|lsl.l|#$8, d0
005552|lsl.l|#$8, d0
005554|lsl.l|#$8, d0
005556|move.l|d0, -$10(a6)
00555A|move.b|$13(a5), d0
00555E|ext.w|d0
005560|ext.l|d0
005562|andi.l|#$ff, d0
005568|lsl.l|#$8, d0
00556A|lsl.l|#$8, d0
00556C|or.l|d0, -$10(a6)
005570|move.b|$14(a5), d0
005574|ext.w|d0
005576|ext.l|d0
005578|andi.l|#$ff, d0
00557E|lsl.l|#$8, d0
005580|or.l|d0, -$10(a6)
005584|move.b|$15(a5), d0
005588|ext.w|d0
00558A|ext.l|d0
00558C|andi.l|#$ff, d0
005592|or.l|d0, -$10(a6)
005596|move.w|#$203c, -(a7)
00559A|jsr|$75a6.l
0055A0|addq.w|#$2, a7
0055A2|move.l|-$10(a6), -(a7)
0055A6|bra.b|$552a
0055A8|cmpi.l|#$4, -$c(a6)
0055B0|bne.b|$55fa
0055B2|move.b|$16(a5), d0
0055B6|ext.w|d0
0055B8|ext.l|d0
0055BA|andi.l|#$ff, d0
0055C0|lsl.l|#$8, d0
0055C2|lsl.l|#$8, d0
0055C4|lsl.l|#$8, d0
0055C6|move.l|d0, -$10(a6)
0055CA|move.b|$17(a5), d0
0055CE|ext.w|d0
0055D0|ext.l|d0
0055D2|andi.l|#$ff, d0
0055D8|lsl.l|#$8, d0
0055DA|lsl.l|#$8, d0
0055DC|or.l|d0, -$10(a6)
0055E0|move.b|$18(a5), d0
0055E4|ext.w|d0
0055E6|ext.l|d0
0055E8|andi.l|#$ff, d0
0055EE|lsl.l|#$8, d0
0055F0|or.l|d0, -$10(a6)
0055F4|move.b|$19(a5), d0
0055F8|bra.b|$5588
0055FA|move.l|$8(a6), -(a7)
0055FE|move.w|d7, -(a7)
005600|jsr|$59f8.l
005606|addq.w|#$6, a7
005608|bra.w|$56d2
00560C|moveq|#$39, d0
00560E|move.w|d0, -$2(a6)
005612|move.w|$c(a6), -(a7)
005616|clr.w|-(a7)
005618|pea.l|-$8(a6)
00561C|pea.l|-$4(a6)
005620|pea.l|-$c(a6)
005624|pea.l|-$2(a6)
005628|move.l|a5, -(a7)
00562A|jsr|$56dc.l
005630|lea.l|$18(a7), a7
005634|tst.w|d0
005636|bne.b|$5644
005638|move.l|a5, -(a7)
00563A|move.w|d7, -(a7)
00563C|jsr|$59f8.l
005642|addq.w|#$6, a7
005644|tst.l|-$c(a6)
005648|bne.b|$5658
00564A|move.w|-$2(a6), -(a7)
00564E|jsr|$75a6.l
005654|addq.w|#$2, a7
005656|bra.b|$569c
005658|move.w|-$a(a6), d0
00565C|ext.l|d0
00565E|cmp.l|-$c(a6), d0
005662|bne.b|$567e
005664|move.w|-$2(a6), d0
005668|ori.w|#$1000, d0
00566C|move.w|d0, -(a7)
00566E|jsr|$75a6.l
005674|addq.w|#$2, a7
005676|move.w|-$a(a6), d0
00567A|move.w|d0, -(a7)
00567C|bra.b|$564e
00567E|move.w|-$2(a6), d0
005682|ori.w|#$2000, d0
005686|move.w|d0, -(a7)
005688|jsr|$75a6.l
00568E|addq.w|#$2, a7
005690|move.l|-$c(a6), -(a7)
005694|jsr|$75fe.l
00569A|addq.w|#$4, a7
00569C|move.w|-$2(a6), d0
0056A0|andi.w|#$4000, d0
0056A4|beq.b|$56ae
0056A6|move.w|-$4(a6), -(a7)
0056AA|bra.w|$5460
0056AE|move.w|-$2(a6), d0
0056B2|andi.w|#$8000, d0
0056B6|beq.b|$56d2
0056B8|move.l|-$8(a6), d0
0056BC|move.l|d0, -(a7)
0056BE|move.w|#$4, d0
0056C2|ext.l|d0
0056C4|add.l|d0, (a7)
0056C6|move.l|(a7)+, d0
0056C8|move.l|d0, -(a7)
0056CA|jsr|$76b2.l
0056D0|addq.w|#$4, a7
0056D2|movem.l|-$20(a6), d5-d7/a5
0056D8|unlk|a6
0056DA|rts|
0056DC|link.w|a6, #$fff8
0056E0|movem.l|d6-d7, (a7)
0056E4|movea.l|$8(a6), a0
0056E8|move.w|(a0), d0
0056EA|move.w|d0, d7
0056EC|cmpi.w|#$49, d0
0056F0|bne.b|$5700
0056F2|movea.l|$8(a6), a0
0056F6|move.l|$12(a0), d0
0056FA|move.l|d0, $8(a6)
0056FE|bra.b|$56e4
005700|move.w|d7, d0
005702|movea.l|#$a43e, a0
005708|move.w|#$b, d1
00570C|bra.b|$5710
00570E|addq.w|#$4, a0
005710|cmp.w|(a0)+, d0
005712|dbeq|d1, $570e
005716|movea.l|(a0), a0
005718|jmp|(a0)
00571A|moveq|#$1, d0
00571C|bra.w|$59ee
005720|move.w|$1e(a6), -(a7)
005724|move.w|$1c(a6), -(a7)
005728|move.l|$18(a6), -(a7)
00572C|move.l|$14(a6), -(a7)
005730|move.l|$10(a6), -(a7)
005734|move.l|$c(a6), -(a7)
005738|movea.l|$8(a6), a0
00573C|move.l|$12(a0), -(a7)
005740|jsr|$56dc.l
005746|lea.l|$18(a7), a7
00574A|tst.w|d0
00574C|beq.w|$59ec
005750|tst.w|$1e(a6)
005754|bne.b|$571a
005756|movea.l|$c(a6), a0
00575A|andi.w|#$ffc0, (a0)
00575E|movea.l|$c(a6), a0
005762|ori.w|#$3c, (a0)
005766|bra.b|$571a
005768|move.w|$1e(a6), -(a7)
00576C|move.w|$1c(a6), -(a7)
005770|move.l|$18(a6), -(a7)
005774|move.l|$14(a6), -(a7)
005778|move.l|$10(a6), -(a7)
00577C|move.l|$c(a6), -(a7)
005780|movea.l|$8(a6), a0
005784|move.l|$12(a0), -(a7)
005788|jsr|$56dc.l
00578E|lea.l|$18(a7), a7
005792|tst.w|d0
005794|beq.w|$59ec
005798|movea.l|$c(a6), a0
00579C|move.w|(a0), d0
00579E|andi.w|#$3f, d0
0057A2|cmpi.w|#$39, d0
0057A6|bne.b|$57ba
0057A8|movea.l|$c(a6), a0
0057AC|move.w|(a0), d0
0057AE|andi.w|#$c000, d0
0057B2|beq.w|$571a
0057B6|bra.w|$59ec
0057BA|movea.l|$c(a6), a0
0057BE|move.w|(a0), d0
0057C0|andi.w|#$38, d0
0057C4|movea.l|#$a41a, a0
0057CA|move.w|#$5, d1
0057CE|bra.b|$57d2
0057D0|addq.w|#$4, a0
0057D2|cmp.w|(a0)+, d0
0057D4|dbeq|d1, $57d0
0057D8|bra.w|$5716
0057DC|movea.l|$10(a6), a0
0057E0|tst.l|(a0)
0057E2|bra.b|$57b2
0057E4|movea.l|$10(a6), a0
0057E8|tst.l|(a0)
0057EA|beq.w|$571a
0057EE|movea.l|$c(a6), a0
0057F2|andi.w|#$ffc7, (a0)
0057F6|movea.l|$c(a6), a0
0057FA|ori.w|#$28, (a0)
0057FE|bra.w|$571a
005802|movea.l|$10(a6), a0
005806|tst.l|(a0)
005808|bne.b|$57ee
00580A|movea.l|$c(a6), a0
00580E|andi.w|#$ffc7, (a0)
005812|movea.l|$c(a6), a0
005816|ori.w|#$10, (a0)
00581A|bra.w|$571a
00581E|move.w|$1e(a6), -(a7)
005822|move.w|$1c(a6), -(a7)
005826|move.l|$18(a6), -(a7)
00582A|move.l|$14(a6), -(a7)
00582E|move.l|$10(a6), -(a7)
005832|move.l|$c(a6), -(a7)
005836|movea.l|$8(a6), a0
00583A|move.l|$12(a0), -(a7)
00583E|jsr|$56dc.l
005844|lea.l|$18(a7), a7
005848|tst.w|d0
00584A|beq.w|$59ec
00584E|cmpi.w|#$15, d7
005852|bne.b|$5864
005854|tst.w|$1c(a6)
005858|bne.b|$585e
00585A|moveq|#$1, d0
00585C|bra.b|$5860
00585E|clr.w|d0
005860|move.w|d0, $1c(a6)
005864|move.w|$1e(a6), -(a7)
005868|move.w|$1c(a6), -(a7)
00586C|move.l|$18(a6), -(a7)
005870|move.l|$14(a6), -(a7)
005874|move.l|$10(a6), -(a7)
005878|move.l|$c(a6), -(a7)
00587C|movea.l|$8(a6), a0
005880|move.l|$16(a0), -(a7)
005884|jsr|$56dc.l
00588A|lea.l|$18(a7), a7
00588E|tst.w|d0
005890|bne.w|$571a
005894|bra.w|$59ec
005898|move.l|$8(a6), -(a7)
00589C|jsr|$1eba.l
0058A2|addq.w|#$4, a7
0058A4|move.l|d0, d6
0058A6|tst.w|$1c(a6)
0058AA|beq.b|$58b2
0058AC|move.l|d6, d0
0058AE|neg.l|d0
0058B0|move.l|d0, d6
0058B2|movea.l|$10(a6), a0
0058B6|add.l|d6, (a0)
0058B8|bra.w|$571a
0058BC|movea.l|$c(a6), a0
0058C0|move.w|(a0), d0
0058C2|andi.w|#$c000, d0
0058C6|bne.w|$59ec
0058CA|tst.w|$1c(a6)
0058CE|bne.w|$59ec
0058D2|movea.l|$c(a6), a0
0058D6|ori.w|#$4000, (a0)
0058DA|movea.l|$8(a6), a0
0058DE|move.w|$16(a0), d0
0058E2|movea.l|$14(a6), a0
0058E6|move.w|d0, (a0)
0058E8|bra.b|$5916
0058EA|movea.l|$c(a6), a0
0058EE|move.w|(a0), d0
0058F0|andi.w|#$c000, d0
0058F4|bne.w|$59ec
0058F8|tst.w|$1c(a6)
0058FC|bne.w|$59ec
005900|movea.l|$c(a6), a0
005904|ori.w|#$8000, (a0)
005908|movea.l|$8(a6), a0
00590C|move.l|$16(a0), d0
005910|movea.l|$18(a6), a0
005914|move.l|d0, (a0)
005916|movea.l|$8(a6), a0
00591A|move.w|$12(a0), d0
00591E|ext.l|d0
005920|movea.l|$10(a6), a0
005924|add.l|d0, (a0)
005926|bra.w|$571a
00592A|movea.l|$c(a6), a0
00592E|move.w|(a0), d0
005930|andi.w|#$3f, d0
005934|cmpi.w|#$39, d0
005938|bne.w|$59ec
00593C|tst.w|$1c(a6)
005940|bne.w|$59ec
005944|movea.l|$c(a6), a0
005948|andi.w|#$ffc0, (a0)
00594C|movea.l|$8(a6), a0
005950|move.w|$12(a0), d0
005954|not.w|d0
005956|andi.w|#$f, d0
00595A|movea.l|$c(a6), a0
00595E|or.w|d0, (a0)
005960|movea.l|$8(a6), a0
005964|move.w|$12(a0), d0
005968|muls.w|#$c, d0
00596C|movea.l|d0, a0
00596E|adda.l|#$d00a, a0
005974|move.w|(a0), d0
005976|or.w|d0, $d782.l
00597C|bra.w|$571a
005980|move.w|$1e(a6), -(a7)
005984|move.w|$1c(a6), -(a7)
005988|move.l|$18(a6), -(a7)
00598C|move.l|$14(a6), -(a7)
005990|move.l|$10(a6), -(a7)
005994|move.l|$c(a6), -(a7)
005998|movea.l|$8(a6), a0
00599C|move.l|$12(a0), -(a7)
0059A0|jsr|$56dc.l
0059A6|lea.l|$18(a7), a7
0059AA|tst.w|d0
0059AC|beq.b|$59ec
0059AE|movea.l|$c(a6), a0
0059B2|move.w|(a0), d0
0059B4|andi.w|#$38, d0
0059B8|cmpi.w|#$8, d0
0059BC|bne.b|$59ec
0059BE|movea.l|$c(a6), a0
0059C2|andi.w|#$ffc7, (a0)
0059C6|movea.l|$c(a6), a0
0059CA|ori.w|#$10, (a0)
0059CE|tst.w|$1e(a6)
0059D2|bne.w|$571a
0059D6|cmpi.w|#$3b, d7
0059DA|bne.b|$59e0
0059DC|moveq|#$8, d0
0059DE|bra.b|$59e2
0059E0|moveq|#$10, d0
0059E2|movea.l|$c(a6), a0
0059E6|add.w|d0, (a0)
0059E8|bra.w|$571a
0059EC|clr.w|d0
0059EE|movem.l|-$8(a6), d6-d7
0059F4|unlk|a6
0059F6|rts|
0059F8|link.w|a6, #$0
0059FC|move.w|$8(a6), -(a7)
005A00|move.l|#$a8ea, -(a7)
005A06|jsr|$784c.l
005A0C|addq.w|#$6, a7
005A0E|unlk|a6
005A10|rts|
005A12|link.w|a6, #$0
005A16|moveq|#$c, d0
005A18|move.w|d0, -(a7)
005A1A|jsr|$74f0.l
005A20|addq.w|#$2, a7
005A22|move.w|$8(a6), -(a7)
005A26|jsr|$74f0.l
005A2C|addq.w|#$2, a7
005A2E|move.w|#$4039, -(a7)
005A32|jsr|$75a6.l
005A38|addq.w|#$2, a7
005A3A|move.w|$a(a6), -(a7)
005A3E|jsr|$75a6.l
005A44|addq.w|#$2, a7
005A46|unlk|a6
005A48|rts|
005A4A|link.w|a6, #$0
005A4E|moveq|#$c, d0
005A50|move.w|d0, -(a7)
005A52|jsr|$74f0.l
005A58|addq.w|#$2, a7
005A5A|move.w|$8(a6), -(a7)
005A5E|jsr|$74f0.l
005A64|addq.w|#$2, a7
005A66|move.w|$a(a6), -(a7)
005A6A|jsr|$75a6.l
005A70|addq.w|#$2, a7
005A72|move.w|$c(a6), -(a7)
005A76|jsr|$75a6.l
005A7C|addq.w|#$2, a7
005A7E|unlk|a6
005A80|rts|
005A82|link.w|a6, #$0
005A86|moveq|#$c, d0
005A88|move.w|d0, -(a7)
005A8A|jsr|$74f0.l
005A90|addq.w|#$2, a7
005A92|move.w|$8(a6), -(a7)
005A96|jsr|$74f0.l
005A9C|addq.w|#$2, a7
005A9E|move.w|#$103c, -(a7)
005AA2|jsr|$75a6.l
005AA8|addq.w|#$2, a7
005AAA|move.w|$a(a6), -(a7)
005AAE|jsr|$75a6.l
005AB4|addq.w|#$2, a7
005AB6|move.w|$c(a6), -(a7)
005ABA|jsr|$75a6.l
005AC0|addq.w|#$2, a7
005AC2|unlk|a6
005AC4|rts|
005AC6|link.w|a6, #$0
005ACA|unlk|a6
005ACC|rts|
005ACE|link.w|a6, #$fffc
005AD2|movem.l|d7, (a7)
005AD6|move.w|$8(a6), d7
005ADA|move.w|d7, d0
005ADC|subq.w|#$1, d7
005ADE|tst.w|d0
005AE0|beq.b|$5afc
005AE2|jsr|$74da.l
005AE8|move.w|d0, -(a7)
005AEA|move.w|#$1038, -(a7)
005AEE|moveq|#$73, d0
005AF0|move.w|d0, -(a7)
005AF2|jsr|$7a56.l
005AF8|addq.w|#$6, a7
005AFA|bra.b|$5ada
005AFC|movem.l|-$4(a6), d7
005B02|unlk|a6
005B04|rts|
005B06|link.w|a6, #$ffe4
005B0A|movem.l|d5-d7/a4-a5, (a7)
005B0E|movea.l|$8(a6), a5
005B12|move.l|a5, -(a7)
005B14|jsr|$1db8.l
005B1A|addq.w|#$4, a7
005B1C|movea.l|d0, a5
005B1E|movea.w|$c(a6), a0
005B22|adda.l|#$d268, a0
005B28|move.b|(a0), d0
005B2A|ext.w|d0
005B2C|andi.w|#$8, d0
005B30|bne.b|$5b48
005B32|moveq|#$1, d0
005B34|move.w|d0, -(a7)
005B36|move.w|$c(a6), -(a7)
005B3A|move.l|a5, -(a7)
005B3C|jsr|$5bd2.l
005B42|addq.w|#$8, a7
005B44|bra.w|$5bc8
005B48|move.w|(a5), d0
005B4A|move.w|d0, d7
005B4C|cmpi.w|#$1, d0
005B50|beq.b|$5b58
005B52|cmpi.w|#$2, d7
005B56|bne.b|$5b74
005B58|lea.l|-$8(a6), a4
005B5C|move.l|a5, -(a7)
005B5E|jsr|$1eba.l
005B64|addq.w|#$4, a7
005B66|move.l|d0, -(a7)
005B68|move.l|a4, -(a7)
005B6A|jsr|$5d70.l
005B70|addq.w|#$8, a7
005B72|bra.b|$5b94
005B74|cmpi.w|#$3, d7
005B78|bne.b|$5b80
005B7A|lea.l|$12(a5), a4
005B7E|bra.b|$5b94
005B80|move.l|#$a906, -(a7)
005B86|jsr|$77e4.l
005B8C|addq.w|#$4, a7
005B8E|movea.l|#$d7e6, a4
005B94|moveq|#$8, d5
005B96|cmpi.w|#$6, $c(a6)
005B9C|bne.b|$5ba0
005B9E|moveq|#$4, d5
005BA0|clr.w|d6
005BA2|cmp.w|d6, d5
005BA4|ble.b|$5bc8
005BA6|movea.w|d6, a0
005BA8|adda.l|a4, a0
005BAA|move.b|(a0), d0
005BAC|ext.w|d0
005BAE|andi.w|#$ff, d0
005BB2|move.w|d0, -(a7)
005BB4|move.w|#$1038, -(a7)
005BB8|moveq|#$73, d0
005BBA|move.w|d0, -(a7)
005BBC|jsr|$7a56.l
005BC2|addq.w|#$6, a7
005BC4|addq.w|#$1, d6
005BC6|bra.b|$5ba2
005BC8|movem.l|-$1c(a6), d5-d7/a4-a5
005BCE|unlk|a6
005BD0|rts|
005BD2|link.w|a6, #$fff4
005BD6|movem.l|d6-d7/a5, (a7)
005BDA|movea.l|$8(a6), a5
005BDE|tst.w|$e(a6)
005BE2|beq.b|$5c5c
005BE4|cmpi.w|#$8, $c(a6)
005BEA|bne.b|$5bfc
005BEC|moveq|#$c, d0
005BEE|move.w|d0, -(a7)
005BF0|jsr|$74f0.l
005BF6|addq.w|#$2, a7
005BF8|moveq|#$77, d0
005BFA|bra.b|$5c52
005BFC|movea.w|$c(a6), a0
005C00|adda.l|#$d268, a0
005C06|move.b|(a0), d0
005C08|ext.w|d0
005C0A|andi.w|#$1, d0
005C0E|beq.b|$5c20
005C10|moveq|#$c, d0
005C12|move.w|d0, -(a7)
005C14|jsr|$74f0.l
005C1A|addq.w|#$2, a7
005C1C|moveq|#$75, d0
005C1E|bra.b|$5c52
005C20|movea.w|$c(a6), a0
005C24|adda.l|#$d268, a0
005C2A|move.b|(a0), d0
005C2C|ext.w|d0
005C2E|andi.w|#$20, d0
005C32|beq.b|$5c44
005C34|moveq|#$c, d0
005C36|move.w|d0, -(a7)
005C38|jsr|$74f0.l
005C3E|addq.w|#$2, a7
005C40|moveq|#$73, d0
005C42|bra.b|$5c52
005C44|moveq|#$c, d0
005C46|move.w|d0, -(a7)
005C48|jsr|$74f0.l
005C4E|addq.w|#$2, a7
005C50|moveq|#$74, d0
005C52|move.w|d0, -(a7)
005C54|jsr|$74f0.l
005C5A|addq.w|#$2, a7
005C5C|move.w|(a5), d7
005C5E|cmpi.w|#$33, d7
005C62|bne.w|$5d10
005C66|movea.l|$12(a5), a5
005C6A|move.w|(a5), d7
005C6C|cmpi.w|#$5, d7
005C70|bne.b|$5cb2
005C72|tst.w|$12(a5)
005C76|beq.b|$5c96
005C78|move.w|#$603c, -(a7)
005C7C|jsr|$75a6.l
005C82|addq.w|#$2, a7
005C84|move.w|$12(a5), d0
005C88|ext.l|d0
005C8A|move.l|d0, -(a7)
005C8C|jsr|$75fe.l
005C92|addq.w|#$4, a7
005C94|bra.b|$5ca2
005C96|move.w|#$403c, -(a7)
005C9A|jsr|$75a6.l
005CA0|addq.w|#$2, a7
005CA2|move.w|$16(a5), -(a7)
005CA6|jsr|$75a6.l
005CAC|addq.w|#$2, a7
005CAE|bra.w|$5d66
005CB2|cmpi.w|#$6, d7
005CB6|bne.b|$5d02
005CB8|tst.w|$12(a5)
005CBC|beq.b|$5cdc
005CBE|move.w|#$a03c, -(a7)
005CC2|jsr|$75a6.l
005CC8|addq.w|#$2, a7
005CCA|move.w|$12(a5), d0
005CCE|ext.l|d0
005CD0|move.l|d0, -(a7)
005CD2|jsr|$75fe.l
005CD8|addq.w|#$4, a7
005CDA|bra.b|$5ce8
005CDC|move.w|#$803c, -(a7)
005CE0|jsr|$75a6.l
005CE6|addq.w|#$2, a7
005CE8|move.l|$16(a5), d0
005CEC|move.l|d0, -(a7)
005CEE|move.w|#$4, d0
005CF2|ext.l|d0
005CF4|add.l|d0, (a7)
005CF6|move.l|(a7)+, d0
005CF8|move.l|d0, -(a7)
005CFA|jsr|$76b2.l
005D00|bra.b|$5d64
005D02|move.l|#$a906, -(a7)
005D08|jsr|$77e4.l
005D0E|bra.b|$5d64
005D10|cmpi.w|#$1, d7
005D14|beq.b|$5d1c
005D16|cmpi.w|#$2, d7
005D1A|bne.b|$5d02
005D1C|move.l|a5, -(a7)
005D1E|jsr|$1eba.l
005D24|addq.w|#$4, a7
005D26|move.l|d0, d6
005D28|movea.w|$c(a6), a0
005D2C|adda.l|#$d268, a0
005D32|move.b|(a0), d0
005D34|ext.w|d0
005D36|andi.w|#$22, d0
005D3A|beq.b|$5d50
005D3C|move.w|#$1038, -(a7)
005D40|jsr|$75a6.l
005D46|addq.w|#$2, a7
005D48|move.w|d6, d0
005D4A|move.w|d0, -(a7)
005D4C|bra.w|$5ca6
005D50|move.w|#$2039, -(a7)
005D54|jsr|$75a6.l
005D5A|addq.w|#$2, a7
005D5C|move.l|d6, -(a7)
005D5E|jsr|$75fe.l
005D64|addq.w|#$4, a7
005D66|movem.l|-$c(a6), d6-d7/a5
005D6C|unlk|a6
005D6E|rts|
005D70|link.w|a6, #$fff4
005D74|movem.l|d5-d7, (a7)
005D78|clr.w|d5
005D7A|cmpi.w|#$8, d5
005D7E|bge.b|$5d8e
005D80|move.w|d5, d0
005D82|addq.w|#$1, d5
005D84|movea.w|d0, a0
005D86|adda.l|$8(a6), a0
005D8A|clr.b|(a0)
005D8C|bra.b|$5d7a
005D8E|tst.l|$c(a6)
005D92|beq.w|$5e34
005D96|clr.w|d6
005D98|tst.l|$c(a6)
005D9C|bge.b|$5dac
005D9E|move.l|$c(a6), d0
005DA2|neg.l|d0
005DA4|move.l|d0, $c(a6)
005DA8|move.w|#$80, d6
005DAC|move.l|$c(a6), d0
005DB0|asr.l|#$8, d0
005DB2|asr.l|#$8, d0
005DB4|asr.l|#$8, d0
005DB6|movea.l|$8(a6), a0
005DBA|move.b|d0, $4(a0)
005DBE|move.l|$c(a6), d0
005DC2|asr.l|#$8, d0
005DC4|asr.l|#$8, d0
005DC6|movea.l|$8(a6), a0
005DCA|move.b|d0, $5(a0)
005DCE|move.l|$c(a6), d0
005DD2|asr.l|#$8, d0
005DD4|movea.l|$8(a6), a0
005DD8|move.b|d0, $6(a0)
005DDC|move.w|$e(a6), d0
005DE0|movea.l|$8(a6), a0
005DE4|move.b|d0, $7(a0)
005DE8|move.w|#$b8, d7
005DEC|subq.w|#$1, d7
005DEE|move.l|$8(a6), -(a7)
005DF2|jsr|$5e3e.l
005DF8|addq.w|#$4, a7
005DFA|movea.l|$8(a6), a0
005DFE|move.b|$1(a0), d0
005E02|ext.w|d0
005E04|andi.w|#$80, d0
005E08|beq.b|$5dec
005E0A|movea.l|$8(a6), a0
005E0E|andi.b|#$7f, $1(a0)
005E14|move.w|d7, d0
005E16|lsl.w|#$7, d0
005E18|andi.w|#$80, d0
005E1C|movea.l|$8(a6), a0
005E20|or.b|d0, $1(a0)
005E24|move.w|d7, d0
005E26|asr.w|#$1, d0
005E28|andi.w|#$7f, d0
005E2C|or.w|d6, d0
005E2E|movea.l|$8(a6), a0
005E32|move.b|d0, (a0)
005E34|movem.l|-$c(a6), d5-d7
005E3A|unlk|a6
005E3C|rts|
005E3E|link.w|a6, #$fff0
005E42|movem.l|d5-d7/a5, (a7)
005E46|movea.l|$8(a6), a5
005E4A|clr.w|d6
005E4C|moveq|#$7, d5
005E4E|tst.w|d5
005E50|blt.b|$5e7c
005E52|move.w|d6, d7
005E54|clr.w|d6
005E56|movea.w|d5, a0
005E58|adda.l|a5, a0
005E5A|move.b|(a0), d0
005E5C|ext.w|d0
005E5E|andi.w|#$80, d0
005E62|beq.b|$5e66
005E64|addq.w|#$1, d6
005E66|movea.w|d5, a0
005E68|adda.l|a5, a0
005E6A|move.b|(a0), d0
005E6C|ext.w|d0
005E6E|lsl.w|#$1, d0
005E70|move.b|d0, (a0)
005E72|movea.w|d5, a0
005E74|adda.l|a5, a0
005E76|or.b|d7, (a0)
005E78|subq.w|#$1, d5
005E7A|bra.b|$5e4e
005E7C|movem.l|-$10(a6), d5-d7/a5
005E82|unlk|a6
005E84|rts|
005E86|link.w|a6, #$ffd2
005E8A|movem.l|d3-d4/a3-a5, (a7)
005E8E|movea.l|$8(a6), a5
005E92|move.w|$c(a6), -$a(a6)
005E98|cmpi.w|#$6, -$a(a6)
005E9E|beq.b|$5eb0
005EA0|cmpi.w|#$7, -$a(a6)
005EA6|beq.b|$5eb0
005EA8|cmpi.w|#$8, -$a(a6)
005EAE|bne.b|$5eb6
005EB0|moveq|#$2, d0
005EB2|move.w|d0, -$a(a6)
005EB6|move.w|(a5), -$e(a6)
005EBA|cmpi.w|#$14, -$e(a6)
005EC0|bge.w|$601e
005EC4|cmpi.w|#$8, -$e(a6)
005ECA|beq.b|$5ed4
005ECC|cmpi.w|#$9, -$e(a6)
005ED2|bne.b|$5f38
005ED4|move.w|$12(a5), -$c(a6)
005EDA|moveq|#$32, d0
005EDC|move.w|d0, (a5)
005EDE|clr.l|$16(a5)
005EE2|moveq|#$8, d0
005EE4|move.w|d0, -(a7)
005EE6|moveq|#$14, d0
005EE8|move.w|d0, -(a7)
005EEA|jsr|$1d46.l
005EF0|addq.w|#$4, a7
005EF2|move.l|d0, -$4(a6)
005EF6|move.l|d0, $12(a5)
005EFA|moveq|#$8, d0
005EFC|move.w|d0, -(a7)
005EFE|moveq|#$7, d0
005F00|move.w|d0, -(a7)
005F02|jsr|$1d46.l
005F08|addq.w|#$4, a7
005F0A|move.l|d0, -$8(a6)
005F0E|movea.l|-$4(a6), a0
005F12|move.l|d0, $12(a0)
005F16|movea.l|-$8(a6), a0
005F1A|moveq|#$1, d0
005F1C|move.w|d0, $12(a0)
005F20|move.w|-$c(a6), -(a7)
005F24|jsr|$1c84.l
005F2A|addq.w|#$2, a7
005F2C|movea.l|-$4(a6), a0
005F30|move.l|d0, $16(a0)
005F34|bra.w|$640c
005F38|cmpi.b|#$9, $2(a5)
005F3E|bne.w|$6018
005F42|cmpi.w|#$6, $c(a6)
005F48|bne.w|$6018
005F4C|tst.w|$d7ee.l
005F52|bne.b|$5fa2
005F54|jsr|$762e.l
005F5A|move.w|d0, $d7ee.l
005F60|moveq|#$5, d0
005F62|move.w|d0, -(a7)
005F64|jsr|$7642.l
005F6A|addq.w|#$2, a7
005F6C|move.w|d0, -$c(a6)
005F70|move.w|$d7ee.l, -(a7)
005F76|jsr|$608.l
005F7C|addq.w|#$2, a7
005F7E|moveq|#$6, d0
005F80|move.w|d0, -(a7)
005F82|jsr|$74f0.l
005F88|addq.w|#$2, a7
005F8A|move.w|$8(a5), -(a7)
005F8E|jsr|$75a6.l
005F94|addq.w|#$2, a7
005F96|move.w|-$c(a6), -(a7)
005F9A|jsr|$7642.l
005FA0|addq.w|#$2, a7
005FA2|move.w|$8(a5), -(a7)
005FA6|moveq|#$9, d0
005FA8|move.w|d0, -(a7)
005FAA|moveq|#$5, d0
005FAC|move.w|d0, -(a7)
005FAE|jsr|$1d46.l
005FB4|addq.w|#$6, a7
005FB6|movea.l|d0, a4
005FB8|move.w|$d7ee.l, $16(a4)
005FC0|move.w|$8(a5), -(a7)
005FC4|move.l|a5, -(a7)
005FC6|move.l|a4, -(a7)
005FC8|jsr|$6442.l
005FCE|lea.l|$a(a7), a7
005FD2|movea.l|d0, a5
005FD4|moveq|#$8, d0
005FD6|move.w|d0, -(a7)
005FD8|move.l|a5, -(a7)
005FDA|moveq|#$3d, d0
005FDC|move.w|d0, -(a7)
005FDE|jsr|$1d88.l
005FE4|addq.w|#$8, a7
005FE6|movea.l|d0, a5
005FE8|moveq|#$8, d0
005FEA|move.w|d0, -(a7)
005FEC|moveq|#$5, d0
005FEE|move.w|d0, -(a7)
005FF0|jsr|$1d46.l
005FF6|addq.w|#$4, a7
005FF8|movea.l|d0, a4
005FFA|move.w|$d7ee.l, $16(a4)
006002|moveq|#$8, d0
006004|move.w|d0, -(a7)
006006|move.l|a4, -(a7)
006008|moveq|#$33, d0
00600A|move.w|d0, -(a7)
00600C|jsr|$1d88.l
006012|addq.w|#$8, a7
006014|bra.w|$6408
006018|clr.l|d0
00601A|bra.w|$640e
00601E|cmpi.w|#$45, -$e(a6)
006024|beq.b|$6046
006026|cmpi.w|#$1e, -$e(a6)
00602C|blt.b|$6036
00602E|cmpi.w|#$27, -$e(a6)
006034|ble.b|$6046
006036|cmpi.w|#$39, -$e(a6)
00603C|blt.b|$6070
00603E|cmpi.w|#$3c, -$e(a6)
006044|bgt.b|$6070
006046|movea.l|$12(a5), a0
00604A|move.w|(a0), d0
00604C|cmpi.w|#$43, d0
006050|bne.b|$6070
006052|movea.l|$12(a5), a0
006056|cmpi.b|#$a, $2(a0)
00605C|bge.b|$6070
00605E|move.w|-$a(a6), -(a7)
006062|move.l|a5, -(a7)
006064|jsr|$6a2e.l
00606A|addq.w|#$6, a7
00606C|bra.w|$640e
006070|move.b|$2(a5), d0
006074|ext.w|d0
006076|move.w|d0, -$10(a6)
00607A|movea.l|$12(a5), a4
00607E|move.l|a4, d0
006080|beq.b|$608c
006082|move.b|$2(a4), d0
006086|ext.w|d0
006088|move.w|d0, -$12(a6)
00608C|suba.l|a3, a3
00608E|cmpi.w|#$43, -$e(a6)
006094|beq.b|$60a8
006096|movea.l|$16(a5), a3
00609A|move.l|a3, d0
00609C|beq.b|$60a8
00609E|move.b|$2(a3), d0
0060A2|ext.w|d0
0060A4|move.w|d0, -$14(a6)
0060A8|clr.w|-$16(a6)
0060AC|movea.w|-$10(a6), a0
0060B0|adda.l|#$d268, a0
0060B6|move.b|(a0), d0
0060B8|ext.w|d0
0060BA|andi.w|#$1, d0
0060BE|beq.w|$61aa
0060C2|cmpi.w|#$16, -$e(a6)
0060C8|blt.b|$612a
0060CA|cmpi.w|#$18, -$e(a6)
0060D0|bgt.b|$612a
0060D2|cmpi.w|#$16, -$e(a6)
0060D8|bne.w|$6202
0060DC|cmpi.w|#$2, -$14(a6)
0060E2|bne.w|$6202
0060E6|movea.w|-$12(a6), a0
0060EA|adda.l|#$d268, a0
0060F0|move.b|(a0), d0
0060F2|ext.w|d0
0060F4|andi.w|#$1, d0
0060F8|beq.w|$6206
0060FC|moveq|#$2, d0
0060FE|move.w|d0, (a3)
006100|moveq|#$4, d0
006102|move.b|d0, $2(a3)
006106|move.w|$12(a3), -$c(a6)
00610C|move.w|-$c(a6), d0
006110|ext.l|d0
006112|move.l|d0, $12(a3)
006116|move.l|#$4a8e, -(a7)
00611C|move.l|a3, -(a7)
00611E|jsr|$4840.l
006124|addq.w|#$8, a7
006126|bra.w|$6202
00612A|cmpi.w|#$20, -$e(a6)
006130|blt.b|$6174
006132|cmpi.w|#$22, -$e(a6)
006138|bgt.b|$6174
00613A|movea.l|a5, a3
00613C|subi.w|#$a, (a3)
006140|move.w|$8(a3), -(a7)
006144|move.b|$2(a3), d0
006148|ext.w|d0
00614A|move.w|d0, -(a7)
00614C|move.l|a4, -(a7)
00614E|moveq|#$45, d0
006150|move.w|d0, -(a7)
006152|jsr|$1d88.l
006158|lea.l|$a(a7), a7
00615C|movea.l|d0, a5
00615E|move.l|a3, $16(a5)
006162|move.l|a4, -(a7)
006164|jsr|$6e46.l
00616A|addq.w|#$4, a7
00616C|move.l|d0, $12(a3)
006170|bra.w|$640c
006174|movea.w|-$12(a6), a0
006178|adda.l|#$d268, a0
00617E|move.b|(a0), d0
006180|ext.w|d0
006182|andi.w|#$8, d0
006186|beq.b|$6206
006188|cmpi.w|#$28, -$e(a6)
00618E|blt.b|$6198
006190|cmpi.w|#$31, -$e(a6)
006196|ble.b|$6202
006198|cmpi.w|#$42, -$e(a6)
00619E|beq.b|$6202
0061A0|cmpi.w|#$41, -$e(a6)
0061A6|bne.b|$6206
0061A8|bra.b|$6202
0061AA|movea.w|-$10(a6), a0
0061AE|adda.l|#$d268, a0
0061B4|move.b|(a0), d0
0061B6|ext.w|d0
0061B8|andi.w|#$8, d0
0061BC|beq.b|$6174
0061BE|cmpi.w|#$42, -$e(a6)
0061C4|beq.b|$61ce
0061C6|cmpi.w|#$41, -$e(a6)
0061CC|bne.b|$61e2
0061CE|movea.w|-$12(a6), a0
0061D2|adda.l|#$d268, a0
0061D8|move.b|(a0), d0
0061DA|ext.w|d0
0061DC|andi.w|#$8, d0
0061E0|bra.b|$61a6
0061E2|cmpi.w|#$14, -$e(a6)
0061E8|blt.b|$61f2
0061EA|cmpi.w|#$18, -$e(a6)
0061F0|ble.b|$6202
0061F2|cmpi.w|#$1e, -$e(a6)
0061F8|blt.b|$6206
0061FA|cmpi.w|#$22, -$e(a6)
006200|bgt.b|$6206
006202|addq.w|#$1, -$16(a6)
006206|tst.w|-$16(a6)
00620A|beq.b|$621a
00620C|move.l|a5, -(a7)
00620E|jsr|$6698.l
006214|addq.w|#$4, a7
006216|bra.w|$640e
00621A|move.w|-$e(a6), d0
00621E|movea.l|#$a486, a0
006224|move.w|#$b, d1
006228|bra.b|$622c
00622A|addq.w|#$4, a0
00622C|cmp.w|(a0)+, d0
00622E|dbeq|d1, $622a
006232|movea.l|(a0), a0
006234|jmp|(a0)
006236|bra.w|$5f38
00623A|cmpi.w|#$2, -$12(a6)
006240|bne.w|$5f38
006244|cmpi.w|#$2, -$14(a6)
00624A|bne.w|$5f38
00624E|cmpi.w|#$42, (a4)
006252|bne.b|$6260
006254|movea.l|$12(a4), a0
006258|cmpi.b|#$1, $2(a0)
00625E|beq.b|$6276
006260|cmpi.w|#$42, (a3)
006264|bne.w|$5f38
006268|movea.l|$12(a3), a0
00626C|cmpi.b|#$1, $2(a0)
006272|bne.w|$5f38
006276|addq.w|#$4, (a5)
006278|bra.w|$5f38
00627C|cmpi.w|#$4, -$a(a6)
006282|beq.w|$5f38
006286|moveq|#$1, d0
006288|move.w|d0, -(a7)
00628A|move.w|-$a(a6), -(a7)
00628E|move.l|a5, -(a7)
006290|move.l|$12(a5), -(a7)
006294|jsr|$6b6a.l
00629A|lea.l|$c(a7), a7
00629E|bra.w|$640e
0062A2|tst.w|-$a(a6)
0062A6|bne.b|$6304
0062A8|cmpi.w|#$45, (a3)
0062AC|bne.b|$6304
0062AE|clr.w|-(a7)
0062B0|move.l|$16(a3), -(a7)
0062B4|jsr|$1f1a.l
0062BA|addq.w|#$6, a7
0062BC|tst.w|d0
0062BE|beq.b|$6304
0062C0|move.l|a4, $12(a5)
0062C4|move.l|$16(a3), -(a7)
0062C8|jsr|$1d14.l
0062CE|addq.w|#$4, a7
0062D0|move.l|d0, $16(a5)
0062D4|move.w|$8(a3), -(a7)
0062D8|move.b|$2(a3), d0
0062DC|ext.w|d0
0062DE|move.w|d0, -(a7)
0062E0|move.l|a3, -(a7)
0062E2|moveq|#$3d, d0
0062E4|move.w|d0, -(a7)
0062E6|jsr|$1d88.l
0062EC|lea.l|$a(a7), a7
0062F0|move.l|d0, -$1a(a6)
0062F4|movea.l|-$1a(a6), a0
0062F8|move.l|a5, $16(a0)
0062FC|move.l|-$1a(a6), d0
006300|bra.w|$640e
006304|cmpi.w|#$9, -$10(a6)
00630A|bne.w|$5f38
00630E|move.l|$16(a5), -(a7)
006312|jsr|$6df4.l
006318|addq.w|#$4, a7
00631A|move.w|d0, d4
00631C|move.l|$12(a5), -(a7)
006320|jsr|$6df4.l
006326|addq.w|#$4, a7
006328|move.w|d0, d3
00632A|move.l|a5, -(a7)
00632C|jsr|$6df4.l
006332|addq.w|#$4, a7
006334|or.w|d3, d0
006336|or.w|d4, d0
006338|bne.w|$640c
00633C|move.w|$8(a5), -(a7)
006340|move.l|a3, -(a7)
006342|move.l|a4, -(a7)
006344|jsr|$6442.l
00634A|lea.l|$a(a7), a7
00634E|movea.l|d0, a5
006350|tst.w|-$a(a6)
006354|beq.w|$640c
006358|move.w|$8(a5), -(a7)
00635C|moveq|#$9, d0
00635E|move.w|d0, -(a7)
006360|move.l|a5, -(a7)
006362|moveq|#$32, d0
006364|move.w|d0, -(a7)
006366|jsr|$1d88.l
00636C|lea.l|$a(a7), a7
006370|movea.l|d0, a5
006372|bra.w|$640c
006376|move.b|$2(a4), d0
00637A|ext.w|d0
00637C|move.w|d0, -(a7)
00637E|jsr|$6418.l
006384|addq.w|#$2, a7
006386|move.w|d0, d3
006388|move.w|-$10(a6), -(a7)
00638C|jsr|$6418.l
006392|addq.w|#$2, a7
006394|cmp.w|d3, d0
006396|bne.w|$5f38
00639A|move.l|a4, d0
00639C|bra.b|$640e
00639E|cmpi.w|#$9, -$a(a6)
0063A4|bne.w|$5f38
0063A8|movea.l|$16(a5), a0
0063AC|move.l|$a(a0), d0
0063B0|andi.l|#$140000, d0
0063B6|beq.w|$5f38
0063BA|bra.w|$5f38
0063BE|cmpi.w|#$1, (a3)
0063C2|bne.w|$5f38
0063C6|move.w|$12(a3), d0
0063CA|move.w|d0, -$a(a6)
0063CE|cmpi.w|#$8, d0
0063D2|ble.w|$5f38
0063D6|clr.w|-(a7)
0063D8|move.b|$2(a5), d0
0063DC|ext.w|d0
0063DE|move.w|d0, -(a7)
0063E0|move.l|a5, -(a7)
0063E2|move.w|-$e(a6), -(a7)
0063E6|jsr|$1d88.l
0063EC|lea.l|$a(a7), a7
0063F0|movea.l|d0, a5
0063F2|moveq|#$8, d0
0063F4|move.w|d0, $12(a3)
0063F8|move.w|-$a(a6), d0
0063FC|subq.w|#$8, d0
0063FE|move.w|d0, -(a7)
006400|jsr|$1c84.l
006406|addq.w|#$2, a7
006408|move.l|d0, $16(a5)
00640C|move.l|a5, d0
00640E|movem.l|-$2e(a6), d3-d4/a3-a5
006414|unlk|a6
006416|rts|
006418|link.w|a6, #$fffc
00641C|movem.l|d7, (a7)
006420|move.w|$8(a6), d7
006424|cmpi.w|#$3, d7
006428|bne.b|$642e
00642A|moveq|#$2, d7
00642C|bra.b|$6436
00642E|cmpi.w|#$5, d7
006432|bne.b|$6436
006434|moveq|#$4, d7
006436|move.w|d7, d0
006438|movem.l|-$4(a6), d7
00643E|unlk|a6
006440|rts|
006442|link.w|a6, #$fff4
006446|movem.l|a3-a5, (a7)
00644A|movea.l|$8(a6), a5
00644E|movea.l|$c(a6), a4
006452|move.w|$10(a6), -(a7)
006456|moveq|#$d, d0
006458|move.w|d0, -(a7)
00645A|move.l|a4, -(a7)
00645C|moveq|#$33, d0
00645E|move.w|d0, -(a7)
006460|jsr|$1d88.l
006466|lea.l|$a(a7), a7
00646A|movea.l|d0, a4
00646C|moveq|#$2, d0
00646E|move.w|d0, -(a7)
006470|move.l|a4, -(a7)
006472|jsr|$978.l
006478|addq.w|#$6, a7
00647A|movea.l|d0, a4
00647C|move.w|$10(a6), -(a7)
006480|moveq|#$d, d0
006482|move.w|d0, -(a7)
006484|move.l|a5, -(a7)
006486|moveq|#$33, d0
006488|move.w|d0, -(a7)
00648A|jsr|$1d88.l
006490|lea.l|$a(a7), a7
006494|movea.l|d0, a5
006496|moveq|#$2, d0
006498|move.w|d0, -(a7)
00649A|move.l|a5, -(a7)
00649C|jsr|$978.l
0064A2|addq.w|#$6, a7
0064A4|movea.l|d0, a5
0064A6|move.w|$10(a6), -(a7)
0064AA|moveq|#$d, d0
0064AC|move.w|d0, -(a7)
0064AE|move.l|a5, -(a7)
0064B0|moveq|#$45, d0
0064B2|move.w|d0, -(a7)
0064B4|jsr|$1d88.l
0064BA|lea.l|$a(a7), a7
0064BE|movea.l|d0, a3
0064C0|move.l|a4, $16(a3)
0064C4|move.l|a3, d0
0064C6|movem.l|-$c(a6), a3-a5
0064CC|unlk|a6
0064CE|rts|
0064D0|link.w|a6, #$fff8
0064D4|movem.l|d7/a5, (a7)
0064D8|movea.l|$8(a6), a5
0064DC|clr.w|d7
0064DE|move.b|$d661.l, d0
0064E4|ext.w|d0
0064E6|andi.w|#$1, d0
0064EA|beq.b|$6508
0064EC|movea.l|$12(a5), a0
0064F0|move.w|(a0), d0
0064F2|cmpi.w|#$6, d0
0064F6|bne.b|$6508
0064F8|movea.l|$12(a5), a0
0064FC|move.w|$14(a0), d0
006500|cmpi.w|#$8, d0
006504|bne.b|$6508
006506|addq.w|#$1, d7
006508|moveq|#$4, d0
00650A|move.w|d0, -(a7)
00650C|move.l|$12(a5), -(a7)
006510|jsr|$978.l
006516|addq.w|#$6, a7
006518|move.l|d0, $12(a5)
00651C|move.w|d7, -(a7)
00651E|clr.l|-(a7)
006520|move.l|$16(a5), -(a7)
006524|jsr|$657e.l
00652A|lea.l|$a(a7), a7
00652E|move.l|d0, $16(a5)
006532|cmpi.b|#$9, $2(a5)
006538|bne.b|$6572
00653A|tst.w|d7
00653C|beq.b|$654c
00653E|move.l|a5, -(a7)
006540|jsr|$6df4.l
006546|addq.w|#$4, a7
006548|tst.w|d0
00654A|bne.b|$6572
00654C|moveq|#$8, d0
00654E|move.b|d0, $2(a5)
006552|tst.w|$c(a6)
006556|beq.b|$6572
006558|move.w|$8(a5), -(a7)
00655C|moveq|#$9, d0
00655E|move.w|d0, -(a7)
006560|move.l|a5, -(a7)
006562|moveq|#$32, d0
006564|move.w|d0, -(a7)
006566|jsr|$1d88.l
00656C|lea.l|$a(a7), a7
006570|movea.l|d0, a5
006572|move.l|a5, d0
006574|movem.l|-$8(a6), d7/a5
00657A|unlk|a6
00657C|rts|
00657E|link.w|a6, #$fff6
006582|movem.l|d7/a5, (a7)
006586|movea.l|$8(a6), a5
00658A|move.w|$10(a6), d7
00658E|move.l|a5, d0
006590|beq.w|$668c
006594|cmpi.w|#$48, (a5)
006598|bne.b|$65ca
00659A|move.w|d7, -(a7)
00659C|move.l|a5, -(a7)
00659E|move.l|$12(a5), -(a7)
0065A2|jsr|$657e.l
0065A8|lea.l|$a(a7), a7
0065AC|move.l|d0, $12(a5)
0065B0|move.w|d7, -(a7)
0065B2|move.l|a5, -(a7)
0065B4|move.l|$16(a5), -(a7)
0065B8|jsr|$657e.l
0065BE|lea.l|$a(a7), a7
0065C2|move.l|d0, $16(a5)
0065C6|bra.w|$668c
0065CA|cmpi.b|#$9, $2(a5)
0065D0|bne.w|$6676
0065D4|move.l|a5, -(a7)
0065D6|jsr|$6df4.l
0065DC|addq.w|#$4, a7
0065DE|tst.w|d0
0065E0|bne.w|$6676
0065E4|tst.w|d7
0065E6|beq.b|$6604
0065E8|moveq|#$8, d0
0065EA|move.w|d0, -(a7)
0065EC|move.l|a5, -(a7)
0065EE|moveq|#$33, d0
0065F0|move.w|d0, -(a7)
0065F2|jsr|$1d88.l
0065F8|addq.w|#$8, a7
0065FA|movea.l|d0, a5
0065FC|move.l|$c(a6), -(a7)
006600|moveq|#$2, d0
006602|bra.b|$667c
006604|move.w|$8(a5), -$2(a6)
00660A|moveq|#$8, d0
00660C|move.w|d0, -(a7)
00660E|move.l|a5, -(a7)
006610|moveq|#$33, d0
006612|move.w|d0, -(a7)
006614|jsr|$1d88.l
00661A|addq.w|#$8, a7
00661C|movea.l|d0, a5
00661E|moveq|#$8, d0
006620|move.w|d0, -(a7)
006622|move.l|a5, -(a7)
006624|moveq|#$14, d0
006626|move.w|d0, -(a7)
006628|jsr|$1d88.l
00662E|addq.w|#$8, a7
006630|movea.l|d0, a5
006632|move.w|-$2(a6), -(a7)
006636|jsr|$1c84.l
00663C|addq.w|#$2, a7
00663E|move.l|d0, $16(a5)
006642|move.w|-$2(a6), -(a7)
006646|moveq|#$9, d0
006648|move.w|d0, -(a7)
00664A|move.l|a5, -(a7)
00664C|moveq|#$32, d0
00664E|move.w|d0, -(a7)
006650|jsr|$1d88.l
006656|lea.l|$a(a7), a7
00665A|movea.l|d0, a5
00665C|move.w|-$2(a6), -(a7)
006660|moveq|#$d, d0
006662|move.w|d0, -(a7)
006664|move.l|a5, -(a7)
006666|moveq|#$33, d0
006668|move.w|d0, -(a7)
00666A|jsr|$1d88.l
006670|lea.l|$a(a7), a7
006674|bra.b|$65fa
006676|move.l|$c(a6), -(a7)
00667A|moveq|#$3, d0
00667C|move.w|d0, -(a7)
00667E|move.l|a5, -(a7)
006680|jsr|$978.l
006686|lea.l|$a(a7), a7
00668A|movea.l|d0, a5
00668C|move.l|a5, d0
00668E|movem.l|-$a(a6), d7/a5
006694|unlk|a6
006696|rts|
006698|link.w|a6, #$ffdc
00669C|movem.l|d4-d7/a3-a5, (a7)
0066A0|moveq|#$8, d0
0066A2|move.w|d0, -(a7)
0066A4|moveq|#$6, d0
0066A6|move.w|d0, -(a7)
0066A8|jsr|$1d46.l
0066AE|addq.w|#$4, a7
0066B0|move.l|d0, -$8(a6)
0066B4|movea.l|$8(a6), a0
0066B8|move.w|(a0), d0
0066BA|move.w|d0, d5
0066BC|movea.l|$8(a6), a0
0066C0|move.l|$12(a0), d0
0066C4|movea.l|d0, a5
0066C6|movea.l|$8(a6), a0
0066CA|move.l|$16(a0), d0
0066CE|movea.l|d0, a4
0066D0|movea.l|$8(a6), a0
0066D4|move.b|$2(a0), d0
0066D8|ext.w|d0
0066DA|move.w|d0, d7
0066DC|move.l|a5, d0
0066DE|beq.b|$66e8
0066E0|move.b|$2(a5), d0
0066E4|ext.w|d0
0066E6|move.w|d0, d6
0066E8|movea.l|#$d5de, a3
0066EE|cmpi.w|#$42, d5
0066F2|beq.b|$66fa
0066F4|cmpi.w|#$41, d5
0066F8|bne.b|$6728
0066FA|movea.w|d7, a0
0066FC|adda.l|#$b11a, a0
006702|move.b|(a0), (a3)+
006704|cmpi.w|#$6, d6
006708|bne.b|$6712
00670A|cmpi.w|#$7, d7
00670E|beq.b|$6712
006710|moveq|#$7, d6
006712|movea.w|d6, a0
006714|adda.l|#$b11a, a0
00671A|move.b|(a0), (a3)+
00671C|move.l|#$b150, -$4(a6)
006724|bra.w|$688a
006728|move.l|#$4a8e, -(a7)
00672E|move.l|$8(a6), -(a7)
006732|jsr|$4840.l
006738|addq.w|#$8, a7
00673A|movea.w|d7, a0
00673C|adda.l|#$b11a, a0
006742|move.b|(a0), (a3)+
006744|cmpi.w|#$14, d5
006748|beq.b|$675c
00674A|cmpi.w|#$16, d5
00674E|beq.b|$675c
006750|cmpi.w|#$28, d5
006754|blt.b|$67ac
006756|cmpi.w|#$31, d5
00675A|bgt.b|$67ac
00675C|move.l|$a(a5), d0
006760|andi.l|#$c01f801, d0
006766|beq.b|$6774
006768|move.l|$a(a4), d0
00676C|andi.l|#$c01f801, d0
006772|beq.b|$6780
006774|cmpi.w|#$3, (a5)
006778|bne.b|$67ac
00677A|cmpi.w|#$3, (a4)
00677E|beq.b|$67ac
006780|movea.l|a4, a5
006782|movea.l|$8(a6), a0
006786|move.l|$12(a0), d0
00678A|movea.l|d0, a4
00678C|cmpi.w|#$28, d5
006790|blt.b|$67ac
006792|cmpi.w|#$31, d5
006796|bgt.b|$67ac
006798|move.w|d5, d0
00679A|subi.w|#$28, d0
00679E|movea.w|d0, a0
0067A0|adda.l|#$d254, a0
0067A6|move.b|(a0), d0
0067A8|ext.w|d0
0067AA|move.w|d0, d5
0067AC|cmpi.w|#$1e, d5
0067B0|blt.b|$67fc
0067B2|cmpi.w|#$22, d5
0067B6|bgt.b|$67fc
0067B8|movea.w|d6, a0
0067BA|adda.l|#$b11a, a0
0067C0|move.b|(a0), (a3)+
0067C2|cmpi.w|#$32, (a5)
0067C6|beq.b|$67de
0067C8|moveq|#$8, d0
0067CA|move.w|d0, -(a7)
0067CC|move.l|a5, -(a7)
0067CE|moveq|#$33, d0
0067D0|move.w|d0, -(a7)
0067D2|jsr|$1d88.l
0067D8|addq.w|#$8, a7
0067DA|movea.l|d0, a5
0067DC|bra.b|$67e2
0067DE|movea.l|$12(a5), a5
0067E2|move.w|d5, d1
0067E4|subi.w|#$1e, d1
0067E8|ext.l|d1
0067EA|lsl.l|#$2, d1
0067EC|movea.l|d1, a0
0067EE|adda.l|#$b128, a0
0067F4|move.l|(a0), d0
0067F6|move.l|d0, -$4(a6)
0067FA|bra.b|$6834
0067FC|cmpi.w|#$28, d5
006800|blt.b|$6812
006802|cmpi.w|#$31, d5
006806|bgt.b|$6812
006808|move.l|#$b154, -$4(a6)
006810|bra.b|$6834
006812|cmpi.w|#$14, d5
006816|blt.b|$6826
006818|cmpi.w|#$18, d5
00681C|bgt.b|$6826
00681E|move.w|d5, d1
006820|subi.w|#$14, d1
006824|bra.b|$67e8
006826|move.l|#$b158, -(a7)
00682C|jsr|$784c.l
006832|addq.w|#$4, a7
006834|cmpi.w|#$3, (a4)
006838|bne.b|$684e
00683A|move.l|a4, -(a7)
00683C|jsr|$2bb8.l
006842|addq.w|#$4, a7
006844|move.w|d0, d4
006846|move.l|#$8000000, $a(a4)
00684E|move.l|a4, -(a7)
006850|move.w|d7, -(a7)
006852|move.w|d5, -(a7)
006854|jsr|$6966.l
00685A|addq.w|#$8, a7
00685C|tst.w|d0
00685E|beq.b|$6886
006860|moveq|#$6c, d0
006862|move.b|d0, (a3)+
006864|cmpi.w|#$32, (a4)
006868|beq.b|$6880
00686A|moveq|#$8, d0
00686C|move.w|d0, -(a7)
00686E|move.l|a4, -(a7)
006870|moveq|#$33, d0
006872|move.w|d0, -(a7)
006874|jsr|$1d88.l
00687A|addq.w|#$8, a7
00687C|movea.l|d0, a4
00687E|bra.b|$688a
006880|movea.l|$12(a4), a4
006884|bra.b|$688a
006886|moveq|#$72, d0
006888|move.b|d0, (a3)+
00688A|movea.l|-$4(a6), a0
00688E|addq.l|#$1, -$4(a6)
006892|move.b|(a0), (a3)+
006894|bne.b|$688a
006896|clr.b|(a3)
006898|move.l|#$d5de, -(a7)
00689E|jsr|$628.l
0068A4|addq.w|#$4, a7
0068A6|movea.l|-$8(a6), a0
0068AA|move.l|d0, $16(a0)
0068AE|cmpi.w|#$42, d5
0068B2|beq.b|$68d2
0068B4|cmpi.w|#$41, d5
0068B8|beq.b|$68d2
0068BA|moveq|#$8, d0
0068BC|move.w|d0, -(a7)
0068BE|move.l|a5, -(a7)
0068C0|moveq|#$48, d0
0068C2|move.w|d0, -(a7)
0068C4|jsr|$1d88.l
0068CA|addq.w|#$8, a7
0068CC|movea.l|d0, a5
0068CE|move.l|a4, $16(a5)
0068D2|movea.l|$8(a6), a0
0068D6|moveq|#$3e, d0
0068D8|move.w|d0, (a0)
0068DA|movea.l|$8(a6), a0
0068DE|move.l|-$8(a6), $12(a0)
0068E4|movea.l|$8(a6), a0
0068E8|move.l|a5, $16(a0)
0068EC|move.l|$8(a6), -(a7)
0068F0|jsr|$4e78.l
0068F6|addq.w|#$4, a7
0068F8|movea.l|$8(a6), a0
0068FC|move.b|$2(a0), d1
006900|ext.w|d1
006902|move.w|d7, d0
006904|cmp.w|d1, d0
006906|beq.b|$6924
006908|cmpi.w|#$6, d7
00690C|beq.b|$6924
00690E|move.w|d7, -(a7)
006910|move.l|$8(a6), -(a7)
006914|moveq|#$42, d0
006916|move.w|d0, -(a7)
006918|jsr|$1d88.l
00691E|addq.w|#$8, a7
006920|move.l|d0, $8(a6)
006924|cmpi.w|#$28, d5
006928|blt.b|$6958
00692A|cmpi.w|#$31, d5
00692E|bgt.b|$6958
006930|moveq|#$2, d0
006932|move.w|d0, -(a7)
006934|move.l|$8(a6), -(a7)
006938|move.w|d5, -(a7)
00693A|jsr|$1d88.l
006940|addq.w|#$8, a7
006942|move.l|d0, $8(a6)
006946|clr.w|-(a7)
006948|jsr|$1c84.l
00694E|addq.w|#$2, a7
006950|movea.l|$8(a6), a0
006954|move.l|d0, $16(a0)
006958|move.l|$8(a6), d0
00695C|movem.l|-$24(a6), d4-d7/a3-a5
006962|unlk|a6
006964|rts|
006966|link.w|a6, #$fffc
00696A|movem.l|a5, (a7)
00696E|movea.l|$c(a6), a5
006972|cmpi.w|#$28, $8(a6)
006978|blt.b|$69a0
00697A|cmpi.w|#$31, $8(a6)
006980|bgt.b|$69a0
006982|cmpi.b|#$7, $2(a5)
006988|bra.b|$69aa
00698A|cmpi.w|#$32, (a5)
00698E|beq.b|$699c
006990|move.l|$a(a5), d0
006994|andi.l|#$8000000, d0
00699A|beq.b|$69ac
00699C|moveq|#$1, d0
00699E|bra.b|$69ae
0069A0|move.b|$2(a5), d0
0069A4|ext.w|d0
0069A6|cmp.w|$a(a6), d0
0069AA|beq.b|$698a
0069AC|clr.w|d0
0069AE|movem.l|-$4(a6), a5
0069B4|unlk|a6
0069B6|rts|
0069B8|link.w|a6, #$fff8
0069BC|movem.l|d7/a5, (a7)
0069C0|movea.l|$8(a6), a5
0069C4|move.w|$c(a6), d7
0069C8|cmpi.w|#$7, (a5)
0069CC|beq.b|$69d2
0069CE|clr.w|d0
0069D0|bra.b|$6a24
0069D2|move.b|$2(a5), d0
0069D6|ext.w|d0
0069D8|movea.w|d0, a0
0069DA|adda.l|#$d268, a0
0069E0|move.b|(a0), d0
0069E2|ext.w|d0
0069E4|andi.w|#$80, d0
0069E8|beq.b|$69f8
0069EA|cmpi.w|#$14, d7
0069EE|beq.b|$6a22
0069F0|cmpi.w|#$15, d7
0069F4|bne.b|$69ce
0069F6|bra.b|$6a22
0069F8|cmpi.w|#$16, d7
0069FC|beq.b|$6a0a
0069FE|cmpi.w|#$17, d7
006A02|beq.b|$6a0a
006A04|cmpi.w|#$18, d7
006A08|bne.b|$6a22
006A0A|move.b|$2(a5), d0
006A0E|ext.w|d0
006A10|movea.w|d0, a0
006A12|adda.l|#$d268, a0
006A18|move.b|(a0), d0
006A1A|ext.w|d0
006A1C|andi.w|#$2, d0
006A20|beq.b|$69ce
006A22|moveq|#$1, d0
006A24|movem.l|-$8(a6), d7/a5
006A2A|unlk|a6
006A2C|rts|
006A2E|link.w|a6, #$ffe0
006A32|movem.l|d3-d7/a3-a5, (a7)
006A36|movea.l|$8(a6), a5
006A3A|move.w|(a5), d5
006A3C|move.b|$2(a5), d0
006A40|ext.w|d0
006A42|move.w|d0, d6
006A44|movea.l|$12(a5), a4
006A48|move.l|a4, d0
006A4A|beq.b|$6a54
006A4C|move.b|$2(a4), d0
006A50|ext.w|d0
006A52|move.w|d0, d7
006A54|cmpi.w|#$20, d5
006A58|beq.b|$6aa0
006A5A|cmpi.w|#$21, d5
006A5E|beq.b|$6aa0
006A60|cmpi.w|#$26, d5
006A64|beq.b|$6aa0
006A66|cmpi.w|#$27, d5
006A6A|beq.b|$6aa0
006A6C|movea.l|$16(a5), a3
006A70|move.b|$2(a3), d0
006A74|ext.w|d0
006A76|move.w|d0, -(a7)
006A78|move.l|a3, -(a7)
006A7A|moveq|#$1c, d0
006A7C|move.w|d0, -(a7)
006A7E|jsr|$1d88.l
006A84|addq.w|#$8, a7
006A86|movea.l|d0, a3
006A88|move.b|$17(a4), d0
006A8C|ext.w|d0
006A8E|move.w|d0, -(a7)
006A90|jsr|$1c84.l
006A96|addq.w|#$2, a7
006A98|move.l|d0, $16(a3)
006A9C|move.l|a3, $16(a5)
006AA0|cmpi.w|#$23, d5
006AA4|beq.b|$6ab8
006AA6|cmpi.w|#$24, d5
006AAA|beq.b|$6ab8
006AAC|cmpi.w|#$25, d5
006AB0|beq.b|$6ab8
006AB2|cmpi.w|#$45, d5
006AB6|bne.b|$6b12
006AB8|move.b|$16(a4), d0
006ABC|ext.w|d0
006ABE|moveq|#$1, d1
006AC0|lsl.w|d0, d1
006AC2|addi.w|#$ffff, d1
006AC6|move.w|d1, d3
006AC8|tst.b|$17(a4)
006ACC|beq.b|$6ada
006ACE|move.b|$17(a4), d0
006AD2|ext.w|d0
006AD4|move.w|d3, d1
006AD6|lsl.w|d0, d1
006AD8|move.w|d1, d3
006ADA|moveq|#$19, d4
006ADC|cmpi.w|#$23, d5
006AE0|bne.b|$6aea
006AE2|move.w|d3, d0
006AE4|not.w|d0
006AE6|move.w|d0, d3
006AE8|moveq|#$1a, d4
006AEA|move.b|$2(a3), d0
006AEE|ext.w|d0
006AF0|move.w|d0, -(a7)
006AF2|move.l|a3, -(a7)
006AF4|move.w|d4, -(a7)
006AF6|jsr|$1d88.l
006AFC|addq.w|#$8, a7
006AFE|movea.l|d0, a3
006B00|move.w|d3, -(a7)
006B02|jsr|$1c84.l
006B08|addq.w|#$2, a7
006B0A|move.l|d0, $16(a3)
006B0E|move.l|a3, $16(a5)
006B12|tst.w|$c(a6)
006B16|beq.b|$6b2e
006B18|clr.w|-(a7)
006B1A|move.w|$c(a6), -(a7)
006B1E|move.l|a4, -(a7)
006B20|move.l|a5, -(a7)
006B22|jsr|$6b6a.l
006B28|lea.l|$c(a7), a7
006B2C|movea.l|d0, a5
006B2E|movea.w|d7, a0
006B30|adda.l|#$d268, a0
006B36|move.b|(a0), d0
006B38|ext.w|d0
006B3A|andi.w|#$20, d0
006B3E|beq.b|$6b46
006B40|moveq|#$a, d0
006B42|move.b|d0, $2(a4)
006B46|movea.w|d7, a0
006B48|adda.l|#$d268, a0
006B4E|move.b|(a0), d0
006B50|ext.w|d0
006B52|andi.w|#$2, d0
006B56|beq.b|$6b5e
006B58|moveq|#$b, d0
006B5A|move.b|d0, $2(a4)
006B5E|move.l|a5, d0
006B60|movem.l|-$20(a6), d3-d7/a3-a5
006B66|unlk|a6
006B68|rts|
006B6A|link.w|a6, #$ffe8
006B6E|movem.l|d4-d7/a4-a5, (a7)
006B72|movea.l|$8(a6), a5
006B76|movea.l|$c(a6), a4
006B7A|moveq|#$10, d5
006B7C|move.b|$2(a5), d0
006B80|ext.w|d0
006B82|move.w|d0, d6
006B84|movea.w|d0, a0
006B86|adda.l|#$d268, a0
006B8C|move.b|(a0), d0
006B8E|ext.w|d0
006B90|andi.w|#$20, d0
006B94|beq.b|$6bbc
006B96|moveq|#$8, d5
006B98|move.w|d6, -(a7)
006B9A|move.l|a5, -(a7)
006B9C|moveq|#$42, d0
006B9E|move.w|d0, -(a7)
006BA0|jsr|$1d88.l
006BA6|addq.w|#$8, a7
006BA8|movea.l|d0, a5
006BAA|move.l|a5, -(a7)
006BAC|jsr|$4e78.l
006BB2|addq.w|#$4, a7
006BB4|move.b|$2(a5), d0
006BB8|ext.w|d0
006BBA|move.w|d0, d6
006BBC|cmpi.w|#$9, $10(a6)
006BC2|bne.b|$6bf8
006BC4|move.b|$16(a4), d0
006BC8|ext.w|d0
006BCA|moveq|#$1, d1
006BCC|lsl.w|d0, d1
006BCE|addi.w|#$ffff, d1
006BD2|move.w|d1, d4
006BD4|move.b|$17(a4), d0
006BD8|ext.w|d0
006BDA|move.w|d0, d7
006BDC|beq.b|$6be0
006BDE|lsl.w|d7, d4
006BE0|move.w|d6, -(a7)
006BE2|move.l|a5, -(a7)
006BE4|moveq|#$19, d0
006BE6|move.w|d0, -(a7)
006BE8|jsr|$1d88.l
006BEE|addq.w|#$8, a7
006BF0|movea.l|d0, a5
006BF2|move.w|d4, -(a7)
006BF4|bra.w|$6cc0
006BF8|movea.w|d6, a0
006BFA|adda.l|#$d268, a0
006C00|move.b|(a0), d0
006C02|ext.w|d0
006C04|andi.w|#$4, d0
006C08|beq.b|$6c68
006C0A|move.b|$17(a4), d0
006C0E|ext.w|d0
006C10|move.w|d0, d7
006C12|beq.b|$6c34
006C14|move.w|d6, -(a7)
006C16|move.l|a5, -(a7)
006C18|moveq|#$1d, d0
006C1A|move.w|d0, -(a7)
006C1C|jsr|$1d88.l
006C22|addq.w|#$8, a7
006C24|movea.l|d0, a5
006C26|move.w|d7, -(a7)
006C28|jsr|$1c84.l
006C2E|addq.w|#$2, a7
006C30|move.l|d0, $16(a5)
006C34|tst.w|$12(a6)
006C38|beq.w|$6ccc
006C3C|move.b|$16(a4), d1
006C40|ext.w|d1
006C42|move.w|d1, d7
006C44|move.w|d5, d0
006C46|cmp.w|d1, d0
006C48|ble.w|$6ccc
006C4C|move.w|d6, -(a7)
006C4E|move.l|a5, -(a7)
006C50|moveq|#$19, d0
006C52|move.w|d0, -(a7)
006C54|jsr|$1d88.l
006C5A|addq.w|#$8, a7
006C5C|movea.l|d0, a5
006C5E|moveq|#$1, d0
006C60|lsl.w|d7, d0
006C62|subq.w|#$1, d0
006C64|move.w|d0, d4
006C66|bra.b|$6bf2
006C68|move.b|$16(a4), d0
006C6C|ext.w|d0
006C6E|move.b|$17(a4), d1
006C72|ext.w|d1
006C74|add.w|d0, d1
006C76|move.w|d5, d0
006C78|sub.w|d1, d0
006C7A|move.w|d0, d7
006C7C|beq.b|$6c9e
006C7E|move.w|d6, -(a7)
006C80|move.l|a5, -(a7)
006C82|moveq|#$1c, d0
006C84|move.w|d0, -(a7)
006C86|jsr|$1d88.l
006C8C|addq.w|#$8, a7
006C8E|movea.l|d0, a5
006C90|move.w|d7, -(a7)
006C92|jsr|$1c84.l
006C98|addq.w|#$2, a7
006C9A|move.l|d0, $16(a5)
006C9E|move.b|$16(a4), d1
006CA2|ext.w|d1
006CA4|move.w|d5, d0
006CA6|sub.w|d1, d0
006CA8|move.w|d0, d7
006CAA|beq.b|$6ccc
006CAC|move.w|d6, -(a7)
006CAE|move.l|a5, -(a7)
006CB0|moveq|#$1d, d0
006CB2|move.w|d0, -(a7)
006CB4|jsr|$1d88.l
006CBA|addq.w|#$8, a7
006CBC|movea.l|d0, a5
006CBE|move.w|d7, -(a7)
006CC0|jsr|$1c84.l
006CC6|addq.w|#$2, a7
006CC8|move.l|d0, $16(a5)
006CCC|move.l|a5, d0
006CCE|movem.l|-$18(a6), d4-d7/a4-a5
006CD4|unlk|a6
006CD6|rts|
006CD8|link.w|a6, #$ffec
006CDC|movem.l|a3-a5, (a7)
006CE0|movea.l|$8(a6), a5
006CE4|move.w|(a5), d0
006CE6|subi.w|#$14, d0
006CEA|cmpi.w|#$1d, d0
006CEE|bhi.w|$6da4
006CF2|lsl.w|#$2, d0
006CF4|movea.w|d0, a0
006CF6|adda.l|#$a4ce, a0
006CFC|movea.l|(a0), a0
006CFE|jmp|(a0)
006D00|bra.w|$6da4
006D04|movea.l|$12(a5), a4
006D08|movea.l|$16(a5), a3
006D0C|cmpi.w|#$42, (a4)
006D10|beq.b|$6d18
006D12|cmpi.w|#$41, (a4)
006D16|bne.b|$6d26
006D18|movea.l|$12(a4), a0
006D1C|move.l|$a(a0), d0
006D20|move.l|d0, -$4(a6)
006D24|bra.b|$6d2c
006D26|move.l|$a(a4), -$4(a6)
006D2C|cmpi.w|#$42, (a3)
006D30|beq.b|$6d38
006D32|cmpi.w|#$41, (a3)
006D36|bne.b|$6d46
006D38|movea.l|$12(a3), a0
006D3C|move.l|$a(a0), d0
006D40|move.l|d0, -$8(a6)
006D44|bra.b|$6d4c
006D46|move.l|$a(a3), -$8(a6)
006D4C|tst.l|-$4(a6)
006D50|bne.b|$6d58
006D52|tst.l|-$8(a6)
006D56|beq.b|$6d8a
006D58|move.l|-$4(a6), d0
006D5C|andi.l|#$800, d0
006D62|bne.b|$6d9a
006D64|move.l|-$8(a6), d0
006D68|andi.l|#$4000, d0
006D6E|bne.b|$6d9a
006D70|move.l|-$8(a6), d0
006D74|andi.l|#$20000, d0
006D7A|bne.b|$6d9a
006D7C|tst.l|-$4(a6)
006D80|beq.b|$6da4
006D82|tst.l|-$8(a6)
006D86|bne.b|$6da4
006D88|bra.b|$6d9a
006D8A|move.b|$3(a3), d1
006D8E|ext.w|d1
006D90|move.b|$3(a4), d0
006D94|ext.w|d0
006D96|cmp.w|d1, d0
006D98|ble.b|$6da4
006D9A|move.l|a5, -(a7)
006D9C|jsr|$6dae.l
006DA2|addq.w|#$4, a7
006DA4|movem.l|-$14(a6), a3-a5
006DAA|unlk|a6
006DAC|rts|
006DAE|link.w|a6, #$fff4
006DB2|movem.l|d7/a4-a5, (a7)
006DB6|movea.l|$8(a6), a5
006DBA|movea.l|$12(a5), a4
006DBE|move.l|$16(a5), $12(a5)
006DC4|move.l|a4, $16(a5)
006DC8|move.w|(a5), d7
006DCA|cmpi.w|#$28, d7
006DCE|blt.b|$6dea
006DD0|cmpi.w|#$31, d7
006DD4|bgt.b|$6dea
006DD6|move.w|d7, d0
006DD8|subi.w|#$28, d0
006DDC|movea.w|d0, a0
006DDE|adda.l|#$d254, a0
006DE4|move.b|(a0), d0
006DE6|ext.w|d0
006DE8|move.w|d0, (a5)
006DEA|movem.l|-$c(a6), d7/a4-a5
006DF0|unlk|a6
006DF2|rts|
006DF4|link.w|a6, #$0
006DF8|movea.l|$8(a6), a0
006DFC|cmpi.b|#$9, $2(a0)
006E02|bne.b|$6e40
006E04|movea.l|$8(a6), a0
006E08|move.w|$8(a0), d0
006E0C|cmpi.w|#$4, d0
006E10|bgt.b|$6e40
006E12|movea.l|$8(a6), a0
006E16|tst.w|$8(a0)
006E1A|ble.b|$6e40
006E1C|movea.l|$8(a6), a0
006E20|move.w|$8(a0), d0
006E24|cmpi.w|#$2, d0
006E28|ble.b|$6e32
006E2A|movea.l|$8(a6), a0
006E2E|moveq|#$4, d0
006E30|bra.b|$6e38
006E32|movea.l|$8(a6), a0
006E36|moveq|#$2, d0
006E38|move.b|d0, $2(a0)
006E3C|moveq|#$1, d0
006E3E|bra.b|$6e42
006E40|clr.w|d0
006E42|unlk|a6
006E44|rts|
006E46|link.w|a6, #$fff8
006E4A|movem.l|a4-a5, (a7)
006E4E|movea.l|$8(a6), a5
006E52|move.l|a5, -(a7)
006E54|jsr|$1d14.l
006E5A|addq.w|#$4, a7
006E5C|movea.l|d0, a4
006E5E|cmpi.w|#$14, (a5)
006E62|blt.b|$6e96
006E64|tst.l|$12(a5)
006E68|beq.b|$6e7a
006E6A|move.l|$12(a5), -(a7)
006E6E|jsr|$6e46.l
006E74|addq.w|#$4, a7
006E76|move.l|d0, $12(a4)
006E7A|cmpi.w|#$43, (a5)
006E7E|beq.b|$6e96
006E80|tst.l|$16(a5)
006E84|beq.b|$6e96
006E86|move.l|$16(a5), -(a7)
006E8A|jsr|$6e46.l
006E90|addq.w|#$4, a7
006E92|move.l|d0, $16(a4)
006E96|move.l|a4, d0
006E98|movem.l|-$8(a6), a4-a5
006E9E|unlk|a6
006EA0|rts|
006EA2|link.w|a6, #$fffc
006EA6|movem.l|d7, (a7)
006EAA|movea.l|$8(a6), a0
006EAE|move.w|(a0), d0
006EB0|move.w|d0, d7
006EB2|cmpi.w|#$45, d7
006EB6|bne.b|$6ec8
006EB8|movea.l|$8(a6), a0
006EBC|cmpi.b|#$d, $2(a0)
006EC2|bne.b|$6eda
006EC4|moveq|#$1, d0
006EC6|bra.b|$6edc
006EC8|move.w|d7, -(a7)
006ECA|move.l|#$b160, -(a7)
006ED0|jsr|$784c.l
006ED6|addq.w|#$6, a7
006ED8|bra.b|$6edc
006EDA|moveq|#$4, d0
006EDC|movem.l|-$4(a6), d7
006EE2|unlk|a6
006EE4|rts|
006EE6|link.w|a6, #$fff4
006EEA|movem.l|d6-d7/a5, (a7)
006EEE|movea.l|$8(a6), a5
006EF2|move.w|(a5), d7
006EF4|movea.l|$16(a5), a5
006EF8|move.l|$a(a5), d6
006EFC|move.w|d7, d0
006EFE|subi.w|#$1b, d0
006F02|cmpi.w|#$12, d0
006F06|bhi.b|$6f4e
006F08|lsl.w|#$2, d0
006F0A|movea.w|d0, a0
006F0C|adda.l|#$a546, a0
006F12|movea.l|(a0), a0
006F14|jmp|(a0)
006F16|bra.b|$6f5e
006F18|move.l|d6, d0
006F1A|andi.l|#$10003800, d0
006F20|bne.b|$6f26
006F22|moveq|#$2, d0
006F24|bra.b|$6f5e
006F26|moveq|#$5, d0
006F28|bra.b|$6f5e
006F2A|move.l|d6, d0
006F2C|andi.l|#$4200, d0
006F32|bra.b|$6f20
006F34|move.b|$2(a5), d0
006F38|ext.w|d0
006F3A|movea.w|d0, a0
006F3C|adda.l|#$d268, a0
006F42|move.b|(a0), d0
006F44|ext.w|d0
006F46|andi.w|#$8, d0
006F4A|beq.b|$6f26
006F4C|bra.b|$6f22
006F4E|move.w|d7, -(a7)
006F50|move.l|#$b179, -(a7)
006F56|jsr|$784c.l
006F5C|addq.w|#$6, a7
006F5E|movem.l|-$c(a6), d6-d7/a5
006F64|unlk|a6
006F66|rts|
006F68|link.w|a6, #$fff4
006F6C|movem.l|d5-d7, (a7)
006F70|movea.l|$8(a6), a1
006F74|movea.l|$12(a1), a0
006F78|move.b|$2(a0), d0
006F7C|ext.w|d0
006F7E|move.w|d0, d6
006F80|movea.l|$8(a6), a1
006F84|movea.l|$16(a1), a0
006F88|move.b|$2(a0), d0
006F8C|ext.w|d0
006F8E|move.w|d0, d5
006F90|movea.w|d6, a0
006F92|adda.l|#$d268, a0
006F98|move.b|(a0), d0
006F9A|ext.w|d0
006F9C|andi.w|#$80, d0
006FA0|bne.b|$6fdc
006FA2|movea.w|d5, a0
006FA4|adda.l|#$d268, a0
006FAA|move.b|(a0), d0
006FAC|ext.w|d0
006FAE|andi.w|#$80, d0
006FB2|beq.b|$6fb8
006FB4|move.w|d5, d7
006FB6|bra.b|$6fde
006FB8|movea.w|d6, a0
006FBA|adda.l|#$d268, a0
006FC0|move.b|(a0), d0
006FC2|ext.w|d0
006FC4|andi.w|#$1, d0
006FC8|bne.b|$6fdc
006FCA|movea.w|d5, a0
006FCC|adda.l|#$d268, a0
006FD2|move.b|(a0), d0
006FD4|ext.w|d0
006FD6|andi.w|#$1, d0
006FDA|bne.b|$6fb4
006FDC|move.w|d6, d7
006FDE|movea.l|$8(a6), a0
006FE2|move.b|d7, $2(a0)
006FE6|movem.l|-$c(a6), d5-d7
006FEC|unlk|a6
006FEE|rts|
006FF0|link.w|a6, #$0
006FF4|movea.l|$8(a6), a0
006FF8|moveq|#$8, d0
006FFA|move.b|d0, $2(a0)
006FFE|unlk|a6
007000|rts|
007002|link.w|a6, #$fff0
007006|movem.l|d5-d7/a5, (a7)
00700A|movea.l|$8(a6), a5
00700E|clr.w|d5
007010|move.b|$d661.l, d0
007016|ext.w|d0
007018|andi.w|#$1, d0
00701C|beq.w|$70a2
007020|movea.l|$12(a5), a0
007024|move.w|(a0), d0
007026|cmpi.w|#$6, d0
00702A|bne.b|$70a2
00702C|movea.l|$12(a5), a0
007030|move.w|$14(a0), d0
007034|cmpi.w|#$8, d0
007038|bne.b|$70a2
00703A|moveq|#$1, d5
00703C|move.l|$12(a5), -(a7)
007040|jsr|$715e.l
007046|addq.w|#$4, a7
007048|move.b|$2(a5), d0
00704C|ext.w|d0
00704E|move.b|d0, d6
007050|cmpi.w|#$d, d0
007054|bne.b|$7066
007056|cmpi.w|#$2, $8(a5)
00705C|bgt.b|$7062
00705E|moveq|#$2, d0
007060|bra.b|$7082
007062|moveq|#$4, d0
007064|bra.b|$7082
007066|tst.b|d6
007068|bne.b|$706e
00706A|clr.w|d7
00706C|bra.b|$7084
00706E|move.b|d6, d0
007070|ext.w|d0
007072|muls.w|#$a, d0
007076|movea.l|d0, a0
007078|adda.l|#$d1ca, a0
00707E|move.b|(a0), d0
007080|ext.w|d0
007082|move.w|d0, d7
007084|move.w|d7, d0
007086|neg.w|d0
007088|move.w|d0, -(a7)
00708A|jsr|$71aa.l
007090|addq.w|#$2, a7
007092|move.w|d5, -(a7)
007094|move.l|$16(a5), -(a7)
007098|jsr|$7232.l
00709E|addq.w|#$6, a7
0070A0|bra.b|$70b2
0070A2|move.w|d5, -(a7)
0070A4|move.l|$16(a5), -(a7)
0070A8|jsr|$7232.l
0070AE|addq.w|#$6, a7
0070B0|move.w|d0, d7
0070B2|movea.l|$12(a5), a5
0070B6|move.l|$a(a5), d0
0070BA|andi.l|#$c004000, d0
0070C0|bne.b|$70de
0070C2|tst.w|d5
0070C4|beq.b|$70d4
0070C6|move.l|#$b192, -(a7)
0070CC|jsr|$784c.l
0070D2|addq.w|#$4, a7
0070D4|move.l|a5, -(a7)
0070D6|jsr|$2ad8.l
0070DC|addq.w|#$4, a7
0070DE|tst.w|d5
0070E0|beq.b|$712e
0070E2|moveq|#$c, d0
0070E4|move.w|d0, -(a7)
0070E6|jsr|$74f0.l
0070EC|addq.w|#$2, a7
0070EE|moveq|#$74, d0
0070F0|move.w|d0, -(a7)
0070F2|jsr|$74f0.l
0070F8|addq.w|#$2, a7
0070FA|clr.l|-(a7)
0070FC|clr.w|-(a7)
0070FE|clr.w|-(a7)
007100|move.l|a5, -(a7)
007102|jsr|$53ba.l
007108|lea.l|$c(a7), a7
00710C|tst.w|d7
00710E|beq.b|$7154
007110|clr.w|-(a7)
007112|moveq|#$1f, d0
007114|move.w|d0, -(a7)
007116|cmpi.w|#$2, d7
00711A|bne.b|$7120
00711C|moveq|#$21, d0
00711E|bra.b|$7122
007120|moveq|#$23, d0
007122|move.w|d0, -(a7)
007124|jsr|$5a4a.l
00712A|addq.w|#$6, a7
00712C|bra.b|$7154
00712E|clr.w|-(a7)
007130|jsr|$7212.l
007136|addq.w|#$2, a7
007138|clr.l|-(a7)
00713A|clr.w|-(a7)
00713C|clr.w|-(a7)
00713E|move.l|a5, -(a7)
007140|jsr|$53ba.l
007146|lea.l|$c(a7), a7
00714A|move.w|d7, -(a7)
00714C|jsr|$71aa.l
007152|addq.w|#$2, a7
007154|movem.l|-$10(a6), d5-d7/a5
00715A|unlk|a6
00715C|rts|
00715E|link.w|a6, #$fff8
007162|movem.l|a4-a5, (a7)
007166|movea.l|$8(a6), a0
00716A|move.l|$16(a0), d0
00716E|move.l|d0, -(a7)
007170|move.w|#$4, d0
007174|ext.l|d0
007176|add.l|d0, (a7)
007178|move.l|(a7)+, d0
00717A|movea.l|d0, a5
00717C|movea.l|#$d5de, a4
007182|move.b|(a5)+, (a4)+
007184|bne.b|$7182
007186|clr.b|-$2(a4)
00718A|move.l|#$d5de, -(a7)
007190|jsr|$628.l
007196|addq.w|#$4, a7
007198|movea.l|$8(a6), a0
00719C|move.l|d0, $16(a0)
0071A0|movem.l|-$8(a6), a4-a5
0071A6|unlk|a6
0071A8|rts|
0071AA|link.w|a6, #$0
0071AE|tst.w|$8(a6)
0071B2|ble.b|$71d0
0071B4|cmpi.w|#$8, $8(a6)
0071BA|bgt.b|$71d0
0071BC|moveq|#$f, d0
0071BE|move.w|d0, -(a7)
0071C0|move.w|$8(a6), -(a7)
0071C4|clr.w|-(a7)
0071C6|jsr|$5a82.l
0071CC|addq.w|#$6, a7
0071CE|bra.b|$720e
0071D0|tst.w|$8(a6)
0071D4|bge.b|$71f0
0071D6|cmpi.w|#$fff8, $8(a6)
0071DC|blt.b|$71f0
0071DE|moveq|#$f, d0
0071E0|move.w|d0, -(a7)
0071E2|move.w|$8(a6), d0
0071E6|neg.w|d0
0071E8|move.w|d0, -(a7)
0071EA|moveq|#$c, d0
0071EC|move.w|d0, -(a7)
0071EE|bra.b|$71c6
0071F0|tst.w|$8(a6)
0071F4|beq.b|$720e
0071F6|moveq|#$f, d0
0071F8|move.w|d0, -(a7)
0071FA|move.w|$8(a6), -(a7)
0071FE|move.w|#$102f, -(a7)
007202|moveq|#$69, d0
007204|move.w|d0, -(a7)
007206|jsr|$7a82.l
00720C|addq.w|#$8, a7
00720E|unlk|a6
007210|rts|
007212|link.w|a6, #$0
007216|moveq|#$c, d0
007218|move.w|d0, -(a7)
00721A|jsr|$74f0.l
007220|addq.w|#$2, a7
007222|moveq|#$64, d0
007224|move.w|d0, -(a7)
007226|jsr|$74f0.l
00722C|addq.w|#$2, a7
00722E|unlk|a6
007230|rts|
007232|link.w|a6, #$ffec
007236|movem.l|d4-d7/a5, (a7)
00723A|movea.l|$8(a6), a5
00723E|move.l|a5, d0
007240|bne.b|$7248
007242|clr.w|d0
007244|bra.w|$739e
007248|cmpi.w|#$48, (a5)
00724C|bne.b|$7298
00724E|clr.w|d7
007250|tst.w|$c(a6)
007254|beq.b|$7268
007256|move.w|$c(a6), -(a7)
00725A|move.l|$12(a5), -(a7)
00725E|jsr|$7232.l
007264|addq.w|#$6, a7
007266|add.w|d0, d7
007268|move.w|$c(a6), -(a7)
00726C|move.l|$16(a5), -(a7)
007270|jsr|$7232.l
007276|addq.w|#$6, a7
007278|add.w|d0, d7
00727A|tst.w|$c(a6)
00727E|bne.w|$739c
007282|move.w|$c(a6), -(a7)
007286|move.l|$12(a5), -(a7)
00728A|jsr|$7232.l
007290|addq.w|#$6, a7
007292|add.w|d0, d7
007294|bra.w|$739c
007298|move.b|$2(a5), d0
00729C|ext.w|d0
00729E|move.b|d0, d5
0072A0|cmpi.w|#$d, d0
0072A4|bne.w|$7372
0072A8|move.w|$8(a5), d7
0072AC|beq.b|$72c2
0072AE|clr.w|-(a7)
0072B0|clr.w|-(a7)
0072B2|moveq|#$2, d0
0072B4|move.w|d0, -(a7)
0072B6|move.l|a5, -(a7)
0072B8|jsr|$1f92.l
0072BE|lea.l|$a(a7), a7
0072C2|move.w|d7, d0
0072C4|lsr.w|#$1, d0
0072C6|move.w|d0, d6
0072C8|cmpi.w|#$8, d6
0072CC|bls.b|$7338
0072CE|clr.w|-(a7)
0072D0|move.w|d6, d0
0072D2|lsr.w|#$1, d0
0072D4|addi.w|#$ffff, d0
0072D8|move.w|d0, -(a7)
0072DA|moveq|#$21, d0
0072DC|move.w|d0, -(a7)
0072DE|jsr|$5a82.l
0072E4|addq.w|#$6, a7
0072E6|jsr|$762e.l
0072EC|move.w|d0, d4
0072EE|move.w|d0, -(a7)
0072F0|jsr|$608.l
0072F6|addq.w|#$2, a7
0072F8|moveq|#$27, d0
0072FA|move.w|d0, -(a7)
0072FC|moveq|#$20, d0
0072FE|move.w|d0, -(a7)
007300|moveq|#$23, d0
007302|move.w|d0, -(a7)
007304|jsr|$5a4a.l
00730A|addq.w|#$6, a7
00730C|move.w|d4, -(a7)
00730E|moveq|#$79, d0
007310|move.w|d0, -(a7)
007312|jsr|$5a12.l
007318|addq.w|#$4, a7
00731A|move.w|d6, d0
00731C|andi.w|#$1, d0
007320|beq.b|$739c
007322|moveq|#$27, d0
007324|move.w|d0, -(a7)
007326|moveq|#$20, d0
007328|move.w|d0, -(a7)
00732A|moveq|#$21, d0
00732C|move.w|d0, -(a7)
00732E|jsr|$5a4a.l
007334|addq.w|#$6, a7
007336|bra.b|$739c
007338|move.w|d6, d0
00733A|subq.w|#$1, d6
00733C|tst.w|d0
00733E|beq.b|$739c
007340|tst.w|d6
007342|beq.b|$735c
007344|moveq|#$27, d0
007346|move.w|d0, -(a7)
007348|moveq|#$20, d0
00734A|move.w|d0, -(a7)
00734C|moveq|#$23, d0
00734E|move.w|d0, -(a7)
007350|jsr|$5a4a.l
007356|addq.w|#$6, a7
007358|subq.w|#$1, d6
00735A|bra.b|$7338
00735C|moveq|#$27, d0
00735E|move.w|d0, -(a7)
007360|moveq|#$20, d0
007362|move.w|d0, -(a7)
007364|moveq|#$21, d0
007366|move.w|d0, -(a7)
007368|jsr|$5a4a.l
00736E|addq.w|#$6, a7
007370|bra.b|$7338
007372|move.b|d5, d0
007374|ext.w|d0
007376|muls.w|#$a, d0
00737A|movea.l|d0, a0
00737C|adda.l|#$d1ca, a0
007382|move.b|(a0), d0
007384|ext.w|d0
007386|move.w|d0, d7
007388|clr.w|-(a7)
00738A|clr.w|-(a7)
00738C|moveq|#$3, d0
00738E|move.w|d0, -(a7)
007390|move.l|a5, -(a7)
007392|jsr|$1f92.l
007398|lea.l|$a(a7), a7
00739C|move.w|d7, d0
00739E|movem.l|-$14(a6), d4-d7/a5
0073A4|unlk|a6
0073A6|rts|
0073A8|link.w|a6, #$fff4
0073AC|movem.l|d6-d7/a5, (a7)
0073B0|move.w|$a(a6), d7
0073B4|movea.l|$c(a6), a5
0073B8|cmpi.w|#$f1, $8(a6)
0073BE|bne.b|$7402
0073C0|movea.l|$12(a5), a5
0073C4|move.b|$2(a5), d0
0073C8|ext.w|d0
0073CA|move.w|d0, d6
0073CC|tst.w|d7
0073CE|blt.b|$7418
0073D0|cmpi.w|#$54, d7
0073D4|bgt.b|$7418
0073D6|movea.w|d6, a0
0073D8|adda.l|#$d268, a0
0073DE|move.b|(a0), d0
0073E0|ext.w|d0
0073E2|andi.w|#$20, d0
0073E6|beq.b|$73ec
0073E8|addq.w|#$1, d7
0073EA|bra.b|$7418
0073EC|movea.w|d6, a0
0073EE|adda.l|#$d268, a0
0073F4|move.b|(a0), d0
0073F6|ext.w|d0
0073F8|andi.w|#$2, d0
0073FC|bne.b|$7418
0073FE|addq.w|#$2, d7
007400|bra.b|$7418
007402|cmpi.w|#$f0, $8(a6)
007408|bne.b|$7410
00740A|movea.l|$16(a5), a5
00740E|bra.b|$73c4
007410|cmpi.w|#$ef, $8(a6)
007416|beq.b|$73c4
007418|move.w|d7, d0
00741A|movem.l|-$c(a6), d6-d7/a5
007420|unlk|a6
007422|rts|
007424|link.w|a6, #$fff0
007428|movem.l|d6-d7/a5, (a7)
00742C|tst.w|$e(a6)
007430|bne.b|$7438
007432|move.w|$c(a6), d0
007436|bra.b|$74ac
007438|movea.l|$8(a6), a0
00743C|move.b|$2(a0), d0
007440|ext.w|d0
007442|muls.w|#$a, d0
007446|addi.l|#$d1c8, d0
00744C|move.l|d0, -$4(a6)
007450|movea.l|-$4(a6), a0
007454|move.w|$6(a0), d0
007458|move.w|d0, d7
00745A|move.w|$d77e.l, d0
007460|or.w|$d780.l, d0
007466|move.w|d0, d6
007468|movea.l|#$d0cc, a5
00746E|suba.w|#$c, a5
007472|move.l|a5, d0
007474|cmpi.l|#$d018, d0
00747A|bcs.b|$74aa
00747C|move.w|d6, d0
00747E|and.w|$a(a5), d0
007482|bne.b|$746e
007484|cmpi.w|#$13, $c(a6)
00748A|bne.b|$7494
00748C|move.w|d7, d0
00748E|and.w|(a5), d0
007490|bne.b|$749c
007492|bra.b|$746e
007494|move.w|d7, d0
007496|and.w|$2(a5), d0
00749A|beq.b|$746e
00749C|move.l|a5, d0
00749E|subi.l|#$d000, d0
0074A4|divs.w|#$c, d0
0074A8|bra.b|$74ac
0074AA|moveq|#$ff, d0
0074AC|movem.l|-$10(a6), d6-d7/a5
0074B2|unlk|a6
0074B4|rts|
0074B6|link.w|a6, #$fff0
0074BA|movem.l|d4-d7, (a7)
0074BE|move.w|$e(a6), d7
0074C2|moveq|#$1, d4
0074C4|move.w|d4, d0
0074C6|movem.l|-$10(a6), d4-d7
0074CC|unlk|a6
0074CE|rts|
0074D0|link.w|a6, #$0
0074D4|clr.w|d0
0074D6|unlk|a6
0074D8|rts|
0074DA|link.w|a6, #$0
0074DE|move.l|$d554.l, -(a7)
0074E4|jsr|$84c8.l
0074EA|addq.w|#$4, a7
0074EC|unlk|a6
0074EE|rts|
0074F0|link.w|a6, #$fffc
0074F4|movem.l|d7, (a7)
0074F8|move.w|$8(a6), d0
0074FC|andi.w|#$ff, d0
007500|move.w|d0, d7
007502|move.l|$d558.l, -(a7)
007508|move.w|d7, -(a7)
00750A|jsr|$850e.l
007510|addq.w|#$6, a7
007512|cmpi.w|#$ffff, d0
007516|bne.b|$7526
007518|move.l|#$d276, -(a7)
00751E|jsr|$784c.l
007524|addq.w|#$4, a7
007526|movem.l|-$4(a6), d7
00752C|unlk|a6
00752E|rts|
007530|link.w|a6, #$fff8
007534|movem.l|d7/a5, (a7)
007538|movea.l|$8(a6), a5
00753C|moveq|#$8, d7
00753E|jsr|$74da.l
007544|move.b|d0, (a5)+
007546|subq.w|#$1, d7
007548|bne.b|$753e
00754A|movem.l|-$8(a6), d7/a5
007550|unlk|a6
007552|rts|
007554|link.w|a6, #$fff8
007558|movem.l|d7/a5, (a7)
00755C|movea.l|$8(a6), a5
007560|moveq|#$8, d7
007562|move.b|(a5)+, d0
007564|ext.w|d0
007566|move.w|d0, -(a7)
007568|jsr|$74f0.l
00756E|addq.w|#$2, a7
007570|subq.w|#$1, d7
007572|bne.b|$7562
007574|movem.l|-$8(a6), d7/a5
00757A|unlk|a6
00757C|rts|
00757E|link.w|a6, #$fff6
007582|movem.l|d7/a5, (a7)
007586|lea.l|-$2(a6), a5
00758A|moveq|#$2, d7
00758C|jsr|$74da.l
007592|move.b|d0, (a5)+
007594|subq.w|#$1, d7
007596|bne.b|$758c
007598|move.w|-$2(a6), d0
00759C|movem.l|-$a(a6), d7/a5
0075A2|unlk|a6
0075A4|rts|
0075A6|link.w|a6, #$fff6
0075AA|movem.l|d7/a5, (a7)
0075AE|move.w|$8(a6), -$2(a6)
0075B4|lea.l|-$2(a6), a5
0075B8|moveq|#$2, d7
0075BA|move.b|(a5)+, d0
0075BC|ext.w|d0
0075BE|move.w|d0, -(a7)
0075C0|jsr|$74f0.l
0075C6|addq.w|#$2, a7
0075C8|subq.w|#$1, d7
0075CA|bne.b|$75ba
0075CC|movem.l|-$a(a6), d7/a5
0075D2|unlk|a6
0075D4|rts|
0075D6|link.w|a6, #$fff4
0075DA|movem.l|d7/a5, (a7)
0075DE|lea.l|-$4(a6), a5
0075E2|moveq|#$4, d7
0075E4|jsr|$74da.l
0075EA|move.b|d0, (a5)+
0075EC|subq.w|#$1, d7
0075EE|bne.b|$75e4
0075F0|move.l|-$4(a6), d0
0075F4|movem.l|-$c(a6), d7/a5
0075FA|unlk|a6
0075FC|rts|
0075FE|link.w|a6, #$fff4
007602|movem.l|d7/a5, (a7)
007606|move.l|$8(a6), -$4(a6)
00760C|lea.l|-$4(a6), a5
007610|moveq|#$4, d7
007612|move.b|(a5)+, d0
007614|ext.w|d0
007616|move.w|d0, -(a7)
007618|jsr|$74f0.l
00761E|addq.w|#$2, a7
007620|subq.w|#$1, d7
007622|bne.b|$7612
007624|movem.l|-$c(a6), d7/a5
00762A|unlk|a6
00762C|rts|
00762E|link.w|a6, #$0
007632|addq.w|#$1, $d7f0.l
007638|move.w|$d7f0.l, d0
00763E|unlk|a6
007640|rts|
007642|link.w|a6, #$fffe
007646|move.w|$d292.l, -$2(a6)
00764E|move.w|$8(a6), $d292.l
007656|move.w|-$2(a6), d0
00765A|cmp.w|$8(a6), d0
00765E|beq.b|$7678
007660|moveq|#$17, d0
007662|move.w|d0, -(a7)
007664|jsr|$74f0.l
00766A|addq.w|#$2, a7
00766C|move.w|$8(a6), -(a7)
007670|jsr|$74f0.l
007676|addq.w|#$2, a7
007678|move.w|-$2(a6), d0
00767C|unlk|a6
00767E|rts|
007680|link.w|a6, #$fff4
007684|movem.l|d6-d7/a5, (a7)
007688|movea.l|$8(a6), a5
00768C|move.w|$c(a6), d7
007690|jsr|$74da.l
007696|move.w|d0, d6
007698|beq.b|$76a6
00769A|cmpi.w|#$1, d7
00769E|ble.b|$7690
0076A0|move.b|d6, (a5)+
0076A2|subq.w|#$1, d7
0076A4|bra.b|$7690
0076A6|clr.b|(a5)
0076A8|movem.l|-$c(a6), d6-d7/a5
0076AE|unlk|a6
0076B0|rts|
0076B2|link.w|a6, #$fff8
0076B6|movem.l|d7/a5, (a7)
0076BA|movea.l|$8(a6), a5
0076BE|move.b|(a5)+, d0
0076C0|ext.w|d0
0076C2|move.w|d0, d7
0076C4|move.w|d0, -(a7)
0076C6|jsr|$74f0.l
0076CC|addq.w|#$2, a7
0076CE|tst.w|d7
0076D0|bne.b|$76be
0076D2|movem.l|-$8(a6), d7/a5
0076D8|unlk|a6
0076DA|rts|
0076DC|link.w|a6, #$fff4
0076E0|movem.l|d5-d7, (a7)
0076E4|move.w|$8(a6), -(a7)
0076E8|jsr|$74f0.l
0076EE|addq.w|#$2, a7
0076F0|jsr|$77be.l
0076F6|move.w|d0, d6
0076F8|cmpi.w|#$1d, $8(a6)
0076FE|blt.b|$772a
007700|cmpi.w|#$1f, $8(a6)
007706|bge.b|$7710
007708|move.w|d6, $d5dc.l
00770E|bra.b|$772a
007710|cmpi.w|#$26, $8(a6)
007716|blt.b|$7724
007718|jsr|$7798.l
00771E|jsr|$7798.l
007724|jsr|$77be.l
00772A|jsr|$7798.l
007730|tst.w|d0
007732|bne.b|$772a
007734|jsr|$7798.l
00773A|move.w|d0, d5
00773C|jsr|$77be.l
007742|move.w|d0, d7
007744|move.w|d5, d0
007746|cmpi.w|#$13, d0
00774A|bhi.b|$777e
00774C|lsl.w|#$2, d0
00774E|movea.w|d0, a0
007750|adda.l|#$a592, a0
007756|movea.l|(a0), a0
007758|jmp|(a0)
00775A|bra.b|$778e
00775C|subq.w|#$1, d7
00775E|blt.b|$778e
007760|jsr|$74da.l
007766|move.w|d0, -(a7)
007768|jsr|$76dc.l
00776E|addq.w|#$2, a7
007770|bra.b|$775c
007772|jsr|$7798.l
007778|tst.w|d0
00777A|beq.b|$778e
00777C|bra.b|$7772
00777E|move.w|d7, -(a7)
007780|move.l|#$d294, -(a7)
007786|jsr|$784c.l
00778C|addq.w|#$6, a7
00778E|movem.l|-$c(a6), d5-d7
007794|unlk|a6
007796|rts|
007798|link.w|a6, #$fffc
00779C|movem.l|d7, (a7)
0077A0|jsr|$74da.l
0077A6|move.w|d0, d7
0077A8|move.w|d7, -(a7)
0077AA|jsr|$74f0.l
0077B0|addq.w|#$2, a7
0077B2|move.w|d7, d0
0077B4|movem.l|-$4(a6), d7
0077BA|unlk|a6
0077BC|rts|
0077BE|link.w|a6, #$fffc
0077C2|movem.l|d7, (a7)
0077C6|jsr|$757e.l
0077CC|move.w|d0, d7
0077CE|move.w|d7, -(a7)
0077D0|jsr|$75a6.l
0077D6|addq.w|#$2, a7
0077D8|move.w|d7, d0
0077DA|movem.l|-$4(a6), d7
0077E0|unlk|a6
0077E2|rts|
0077E4|link.w|a6, #$0
0077E8|clr.w|-(a7)
0077EA|clr.l|-(a7)
0077EC|pea.l|$c(a6)
0077F0|move.l|$8(a6), -(a7)
0077F4|jsr|$787c.l
0077FA|lea.l|$e(a7), a7
0077FE|addq.w|#$1, $d2aa.l
007804|unlk|a6
007806|rts|
007808|link.w|a6, #$0
00780C|clr.w|-(a7)
00780E|move.l|#$d2b0, -(a7)
007814|pea.l|$c(a6)
007818|move.l|$8(a6), -(a7)
00781C|jsr|$787c.l
007822|lea.l|$e(a7), a7
007826|unlk|a6
007828|rts|
00782A|link.w|a6, #$0
00782E|clr.w|-(a7)
007830|move.l|#$d2b8, -(a7)
007836|pea.l|$c(a6)
00783A|move.l|$8(a6), -(a7)
00783E|jsr|$787c.l
007844|lea.l|$e(a7), a7
007848|unlk|a6
00784A|rts|
00784C|link.w|a6, #$0
007850|moveq|#$1, d0
007852|move.w|d0, -(a7)
007854|move.l|#$d2bf, -(a7)
00785A|pea.l|$c(a6)
00785E|move.l|$8(a6), -(a7)
007862|jsr|$787c.l
007868|lea.l|$e(a7), a7
00786C|moveq|#$2, d0
00786E|move.w|d0, -(a7)
007870|jsr|$8d7e.l
007876|addq.w|#$2, a7
007878|unlk|a6
00787A|rts|
00787C|link.w|a6, #$fffc
007880|movem.l|d7, (a7)
007884|move.b|$d65f.l, d0
00788A|ext.w|d0
00788C|andi.w|#$40, d0
007890|bne.w|$79ac
007894|tst.w|$d5dc.l
00789A|beq.b|$78b0
00789C|move.w|$d5dc.l, -(a7)
0078A2|move.l|#$d2cb, -(a7)
0078A8|jsr|$800e.l
0078AE|addq.w|#$6, a7
0078B0|tst.b|$d55c.l
0078B6|beq.b|$78cc
0078B8|move.l|#$d55c, -(a7)
0078BE|move.l|#$d2d0, -(a7)
0078C4|jsr|$800e.l
0078CA|addq.w|#$8, a7
0078CC|tst.w|$14(a6)
0078D0|beq.b|$78ee
0078D2|tst.l|$d2ac.l
0078D8|beq.b|$78ee
0078DA|move.l|$d2ac.l, -(a7)
0078E0|move.l|#$d2d5, -(a7)
0078E6|jsr|$800e.l
0078EC|addq.w|#$8, a7
0078EE|tst.l|$10(a6)
0078F2|beq.b|$7906
0078F4|move.l|$10(a6), -(a7)
0078F8|move.l|#$d2dd, -(a7)
0078FE|jsr|$800e.l
007904|addq.w|#$8, a7
007906|movea.l|$8(a6), a0
00790A|addq.l|#$1, $8(a6)
00790E|move.b|(a0), d0
007910|ext.w|d0
007912|move.w|d0, d7
007914|beq.w|$799a
007918|cmpi.w|#$25, d7
00791C|beq.b|$7930
00791E|move.l|#$d3a6, -(a7)
007924|move.w|d7, -(a7)
007926|jsr|$850e.l
00792C|addq.w|#$6, a7
00792E|bra.b|$7906
007930|movea.l|$8(a6), a0
007934|addq.l|#$1, $8(a6)
007938|move.b|(a0), d0
00793A|ext.w|d0
00793C|move.w|d0, d7
00793E|move.w|d7, d0
007940|movea.l|#$a5e2, a0
007946|move.w|#$3, d1
00794A|bra.b|$794e
00794C|addq.w|#$4, a0
00794E|cmp.w|(a0)+, d0
007950|dbeq|d1, $794c
007954|movea.l|(a0), a0
007956|jmp|(a0)
007958|bra.b|$7906
00795A|movea.l|$c(a6), a0
00795E|addq.l|#$2, $c(a6)
007962|move.w|(a0), -(a7)
007964|move.l|#$d2e2, -(a7)
00796A|jsr|$800e.l
007970|bra.b|$792c
007972|movea.l|$c(a6), a0
007976|addq.l|#$4, $c(a6)
00797A|move.l|(a0), -(a7)
00797C|move.l|#$d2e5, -(a7)
007982|bra.w|$78fe
007986|movea.l|$c(a6), a0
00798A|addq.l|#$4, $c(a6)
00798E|move.l|(a0), -(a7)
007990|move.l|#$d2e8, -(a7)
007996|bra.w|$78fe
00799A|move.l|#$d3a6, -(a7)
0079A0|moveq|#$a, d0
0079A2|move.w|d0, -(a7)
0079A4|jsr|$850e.l
0079AA|addq.w|#$6, a7
0079AC|movem.l|-$4(a6), d7
0079B2|unlk|a6
0079B4|rts|
0079B6|link.w|a6, #$0
0079BA|move.l|$8(a6), d0
0079BE|subi.l|#$0, d0
0079C4|ext.l|d0
0079C6|move.l|d0, -(a7)
0079C8|move.l|#$d2ec, -(a7)
0079CE|jsr|$784c.l
0079D4|addq.w|#$8, a7
0079D6|unlk|a6
0079D8|rts|
0079DA|link.w|a6, #$0
0079DE|move.l|#$d308, -(a7)
0079E4|jsr|$784c.l
0079EA|addq.w|#$4, a7
0079EC|unlk|a6
0079EE|rts|
0079F0|link.w|a6, #$fff2
0079F4|movem.l|d6-d7/a5, (a7)
0079F8|movea.l|$8(a6), a5
0079FC|clr.w|d7
0079FE|cmpi.w|#$6, d7
007A02|bge.b|$7a4c
007A04|moveq|#$4, d6
007A06|tst.w|d6
007A08|blt.b|$7a48
007A0A|move.b|(a5)+, d0
007A0C|ext.w|d0
007A0E|move.w|d0, -$2(a6)
007A12|beq.b|$7a4c
007A14|subi.w|#$30, -$2(a6)
007A1A|move.w|-$2(a6), d0
007A1E|cmpi.w|#$a, d0
007A22|bcs.b|$7a34
007A24|addi.w|#$fff9, -$2(a6)
007A2A|move.w|-$2(a6), d0
007A2E|cmpi.w|#$10, d0
007A32|bcc.b|$7a4c
007A34|movea.w|d7, a0
007A36|adda.l|#$d65e, a0
007A3C|move.w|-$2(a6), d0
007A40|lsl.w|d6, d0
007A42|or.b|d0, (a0)
007A44|subq.w|#$4, d6
007A46|bra.b|$7a06
007A48|addq.w|#$1, d7
007A4A|bra.b|$79fe
007A4C|movem.l|-$e(a6), d6-d7/a5
007A52|unlk|a6
007A54|rts|
007A56|link.w|a6, #$0
007A5A|moveq|#$c, d0
007A5C|move.w|d0, -(a7)
007A5E|jsr|$74f0.l
007A64|addq.w|#$2, a7
007A66|move.w|$8(a6), -(a7)
007A6A|jsr|$74f0.l
007A70|addq.w|#$2, a7
007A72|pea.l|$a(a6)
007A76|jsr|$7ab8.l
007A7C|addq.w|#$4, a7
007A7E|unlk|a6
007A80|rts|
007A82|link.w|a6, #$0
007A86|moveq|#$c, d0
007A88|move.w|d0, -(a7)
007A8A|jsr|$74f0.l
007A90|addq.w|#$2, a7
007A92|move.w|$8(a6), -(a7)
007A96|jsr|$74f0.l
007A9C|addq.w|#$2, a7
007A9E|pea.l|$a(a6)
007AA2|jsr|$7ab8.l
007AA8|addq.w|#$4, a7
007AAA|move.l|d0, -(a7)
007AAC|jsr|$7ab8.l
007AB2|addq.w|#$4, a7
007AB4|unlk|a6
007AB6|rts|
007AB8|link.w|a6, #$fff8
007ABC|movem.l|d7/a5, (a7)
007AC0|movea.l|$8(a6), a5
007AC4|move.w|(a5)+, d0
007AC6|move.w|d0, d7
007AC8|move.w|d0, -(a7)
007ACA|jsr|$75a6.l
007AD0|addq.w|#$2, a7
007AD2|move.w|d7, d0
007AD4|andi.w|#$1000, d0
007AD8|beq.b|$7ae6
007ADA|move.w|(a5)+, -(a7)
007ADC|jsr|$75a6.l
007AE2|addq.w|#$2, a7
007AE4|bra.b|$7af8
007AE6|move.w|d7, d0
007AE8|andi.w|#$2000, d0
007AEC|beq.b|$7af8
007AEE|move.l|(a5)+, -(a7)
007AF0|jsr|$75fe.l
007AF6|addq.w|#$4, a7
007AF8|move.w|d7, d0
007AFA|andi.w|#$4000, d0
007AFE|beq.b|$7b0c
007B00|move.w|(a5)+, -(a7)
007B02|jsr|$75a6.l
007B08|addq.w|#$2, a7
007B0A|bra.b|$7b1e
007B0C|move.w|d7, d0
007B0E|andi.w|#$8000, d0
007B12|beq.b|$7b1e
007B14|move.l|(a5)+, -(a7)
007B16|jsr|$76b2.l
007B1C|addq.w|#$4, a7
007B1E|move.l|a5, d0
007B20|movem.l|-$8(a6), d7/a5
007B26|unlk|a6
007B28|rts|
007B2A|link.w|a6, #$fff0
007B2E|movem.l|d7/a3-a5, (a7)
007B32|move.l|$8(a6), d7
007B36|addq.l|#$8, d7
007B38|cmpi.l|#$ffffe0, d7
007B3E|bhi.w|$7bc6
007B42|cmpi.l|#$800, d7
007B48|bcc.b|$7b50
007B4A|move.l|#$800, d7
007B50|move.l|d7, -(a7)
007B52|jsr|$9176.l
007B58|addq.w|#$4, a7
007B5A|movea.l|d0, a5
007B5C|cmpi.l|#$ffffffff, d0
007B62|beq.b|$7bc6
007B64|tst.l|$d338.l
007B6A|bne.b|$7b7e
007B6C|movea.l|a5, a3
007B6E|move.l|a3, d0
007B70|move.l|d0, $d31a.l
007B76|move.l|d0, $d316.l
007B7C|bra.b|$7ba6
007B7E|move.l|$d338.l, d0
007B84|cmp.l|a5, d0
007B86|bne.b|$7b92
007B88|subq.l|#$8, a5
007B8A|addq.l|#$8, d7
007B8C|movea.l|$4(a5), a3
007B90|bra.b|$7ba6
007B92|movea.l|$d338.l, a4
007B98|subq.l|#$8, a4
007B9A|movea.l|a4, a0
007B9C|move.l|$4(a0), d0
007BA0|movea.l|d0, a3
007BA2|move.l|a5, $4(a4)
007BA6|move.l|d7, d0
007BA8|subq.l|#$8, d0
007BAA|ori.w|#$1, d0
007BAE|move.l|d0, (a5)
007BB0|move.l|d7, d0
007BB2|add.l|a5, d0
007BB4|move.l|d0, $d338.l
007BBA|movea.l|d0, a4
007BBC|subq.l|#$8, a4
007BBE|movea.l|a4, a0
007BC0|clr.l|(a0)
007BC2|move.l|a3, $4(a4)
007BC6|movem.l|-$10(a6), d7/a3-a5
007BCC|unlk|a6
007BCE|rts|
007BD0|link.w|a6, #$fff0
007BD4|movem.l|d6-d7/a4-a5, (a7)
007BD8|clr.l|d7
007BDA|move.l|$8(a6), d0
007BDE|addq.l|#$6, d0
007BE0|subq.l|#$1, d0
007BE2|andi.w|#$fffe, d0
007BE6|move.l|d0, d6
007BE8|cmp.l|$8(a6), d6
007BEC|bcc.b|$7bf4
007BEE|clr.l|d0
007BF0|bra.w|$7cc2
007BF4|suba.l|a4, a4
007BF6|movea.l|$d316.l, a5
007BFC|move.l|a5, d0
007BFE|beq.b|$7c7c
007C00|move.l|(a5), d0
007C02|move.l|d0, d7
007C04|andi.l|#$1, d0
007C0A|beq.b|$7c5e
007C0C|move.l|a4, d0
007C0E|beq.b|$7c1e
007C10|move.l|d7, d0
007C12|andi.w|#$fffe, d0
007C16|add.l|d0, (a4)
007C18|move.l|(a4), d0
007C1A|move.l|d0, d7
007C1C|movea.l|a4, a5
007C1E|movea.l|a5, a4
007C20|cmp.l|d7, d6
007C22|bcc.b|$7c60
007C24|sub.l|d6, d7
007C26|move.l|d7, d0
007C28|cmpi.l|#$4, d0
007C2E|bcc.b|$7c3a
007C30|move.l|(a5), d0
007C32|andi.w|#$fffe, d0
007C36|move.l|d0, (a5)
007C38|bra.b|$7c4e
007C3A|move.l|d6, (a5)
007C3C|move.l|d6, d0
007C3E|add.l|a5, d0
007C40|move.l|d0, $d316.l
007C46|movea.l|$d316.l, a0
007C4C|move.l|d7, (a0)
007C4E|move.l|a5, d0
007C50|move.l|d0, -(a7)
007C52|move.w|#$4, d0
007C56|ext.l|d0
007C58|add.l|d0, (a7)
007C5A|move.l|(a7)+, d0
007C5C|bra.b|$7cc2
007C5E|suba.l|a4, a4
007C60|tst.l|d7
007C62|beq.b|$7c70
007C64|move.l|d7, d0
007C66|andi.w|#$fffe, d0
007C6A|add.l|a5, d0
007C6C|movea.l|d0, a5
007C6E|bra.b|$7c74
007C70|movea.l|$4(a5), a5
007C74|cmpa.l|$d316.l, a5
007C7A|bne.b|$7c00
007C7C|move.l|a4, d0
007C7E|beq.b|$7c86
007C80|move.l|a4, $d316.l
007C86|addq.w|#$1, $d31e.l
007C8C|move.w|$d31e.l, d0
007C92|cmpi.w|#$2, d0
007C96|bcs.b|$7ca2
007C98|subq.w|#$1, $d31e.l
007C9E|bra.w|$7bee
007CA2|move.l|d6, -(a7)
007CA4|jsr|$7b2a.l
007CAA|addq.w|#$4, a7
007CAC|move.l|$8(a6), -(a7)
007CB0|jsr|$7bd0.l
007CB6|addq.w|#$4, a7
007CB8|movea.l|d0, a5
007CBA|subq.w|#$1, $d31e.l
007CC0|move.l|a5, d0
007CC2|movem.l|-$10(a6), d6-d7/a4-a5
007CC8|unlk|a6
007CCA|rts|
007CCC|link.w|a6, #$0
007CD0|clr.l|d0
007CD2|move.w|$8(a6), d0
007CD6|move.l|d0, -(a7)
007CD8|jsr|$7bd0.l
007CDE|addq.w|#$4, a7
007CE0|unlk|a6
007CE2|rts|
007CE4|link.w|a6, #$fff8
007CE8|movem.l|d7/a5, (a7)
007CEC|move.l|$8(a6), d0
007CF0|move.l|d0, -(a7)
007CF2|move.w|#$4, d0
007CF6|ext.l|d0
007CF8|sub.l|d0, (a7)
007CFA|move.l|(a7)+, d0
007CFC|movea.l|d0, a5
007CFE|tst.l|(a5)
007D00|bne.b|$7d3a
007D02|clr.w|d7
007D04|movea.w|d7, a0
007D06|adda.l|#$d320, a0
007D0C|tst.b|(a0)
007D0E|beq.b|$7d34
007D10|move.w|d7, d0
007D12|addq.w|#$1, d7
007D14|movea.w|d0, a0
007D16|adda.l|#$d320, a0
007D1C|move.b|(a0), d0
007D1E|ext.w|d0
007D20|move.w|d0, -(a7)
007D22|moveq|#$2, d0
007D24|move.w|d0, -(a7)
007D26|moveq|#$3, d0
007D28|move.w|d0, -(a7)
007D2A|jsr|$96c4.l
007D30|addq.w|#$6, a7
007D32|bra.b|$7d04
007D34|jsr|$8dd4.l
007D3A|ori.l|#$1, (a5)
007D40|movem.l|-$8(a6), d7/a5
007D46|unlk|a6
007D48|rts|
007D4A|link.w|a6, #$fff4
007D4E|movem.l|a3-a5, (a7)
007D52|movea.l|$8(a6), a5
007D56|movea.l|a5, a4
007D58|move.w|$c(a6), d0
007D5C|mulu.w|$e(a6), d0
007D60|swap|d0
007D62|clr.w|d0
007D64|swap|d0
007D66|add.l|a5, d0
007D68|movea.l|d0, a3
007D6A|cmpi.w|#$a, $c(a6)
007D70|bcc.b|$7d94
007D72|cmpi.w|#$1, $c(a6)
007D78|bls.w|$7e76
007D7C|move.l|$10(a6), -(a7)
007D80|move.w|$e(a6), -(a7)
007D84|move.w|$c(a6), -(a7)
007D88|move.l|a4, -(a7)
007D8A|jsr|$7f1e.l
007D90|bra.w|$7e72
007D94|move.w|$e(a6), -(a7)
007D98|move.l|a3, d0
007D9A|move.w|$e(a6), -(a7)
007D9E|clr.w|-(a7)
007DA0|sub.l|(a7)+, d0
007DA2|move.l|d0, -(a7)
007DA4|move.w|$c(a6), d0
007DA8|lsr.w|#$1, d0
007DAA|mulu.w|$e(a6), d0
007DAE|swap|d0
007DB0|clr.w|d0
007DB2|swap|d0
007DB4|add.l|a4, d0
007DB6|move.l|d0, -(a7)
007DB8|move.l|a4, -(a7)
007DBA|move.l|$10(a6), -(a7)
007DBE|jsr|$7eb6.l
007DC4|lea.l|$10(a7), a7
007DC8|move.l|d0, -(a7)
007DCA|move.l|a4, -(a7)
007DCC|jsr|$7e80.l
007DD2|lea.l|$a(a7), a7
007DD6|move.w|$e(a6), -(a7)
007DDA|clr.w|-(a7)
007DDC|adda.l|(a7)+, a4
007DDE|move.l|a4, d0
007DE0|move.l|d0, -(a7)
007DE2|move.l|a5, -(a7)
007DE4|movea.l|$10(a6), a0
007DE8|jsr|(a0)
007DEA|addq.w|#$8, a7
007DEC|tst.w|d0
007DEE|blt.b|$7df4
007DF0|cmpa.l|a3, a4
007DF2|bcs.b|$7dd6
007DF4|move.l|a5, -(a7)
007DF6|move.w|$e(a6), -(a7)
007DFA|clr.w|-(a7)
007DFC|suba.l|(a7)+, a3
007DFE|move.l|a3, d0
007E00|move.l|d0, -(a7)
007E02|movea.l|$10(a6), a0
007E06|jsr|(a0)
007E08|addq.w|#$8, a7
007E0A|tst.w|d0
007E0C|blt.b|$7e12
007E0E|cmpa.l|a5, a3
007E10|bhi.b|$7df4
007E12|cmpa.l|a3, a4
007E14|bcc.b|$7e1e
007E16|move.w|$e(a6), -(a7)
007E1A|move.l|a3, -(a7)
007E1C|bra.b|$7dca
007E1E|move.w|$e(a6), -(a7)
007E22|move.l|a5, -(a7)
007E24|move.l|a3, -(a7)
007E26|jsr|$7e80.l
007E2C|lea.l|$a(a7), a7
007E30|move.l|$10(a6), -(a7)
007E34|move.w|$e(a6), -(a7)
007E38|move.l|a3, d0
007E3A|sub.l|a5, d0
007E3C|ext.l|d0
007E3E|divs.w|$e(a6), d0
007E42|move.w|d0, -(a7)
007E44|move.l|a5, -(a7)
007E46|jsr|$7d4a.l
007E4C|lea.l|$c(a7), a7
007E50|move.l|$10(a6), -(a7)
007E54|move.w|$e(a6), -(a7)
007E58|move.l|a4, d1
007E5A|sub.l|a5, d1
007E5C|ext.l|d1
007E5E|divs.w|$e(a6), d1
007E62|move.w|$c(a6), d0
007E66|sub.w|d1, d0
007E68|move.w|d0, -(a7)
007E6A|move.l|a4, -(a7)
007E6C|jsr|$7d4a.l
007E72|lea.l|$c(a7), a7
007E76|movem.l|-$c(a6), a3-a5
007E7C|unlk|a6
007E7E|rts|
007E80|link.w|a6, #$fff2
007E84|movem.l|d7/a4-a5, (a7)
007E88|movea.l|$8(a6), a5
007E8C|movea.l|$c(a6), a4
007E90|move.w|$10(a6), d7
007E94|tst.w|d7
007E96|beq.b|$7eac
007E98|move.b|(a5), d0
007E9A|ext.w|d0
007E9C|move.w|d0, -$2(a6)
007EA0|move.b|(a4), (a5)+
007EA2|move.w|-$2(a6), d0
007EA6|move.b|d0, (a4)+
007EA8|subq.w|#$1, d7
007EAA|bne.b|$7e98
007EAC|movem.l|-$e(a6), d7/a4-a5
007EB2|unlk|a6
007EB4|rts|
007EB6|link.w|a6, #$fff8
007EBA|movem.l|a4-a5, (a7)
007EBE|move.l|$10(a6), -(a7)
007EC2|move.l|$c(a6), -(a7)
007EC6|movea.l|$8(a6), a0
007ECA|jsr|(a0)
007ECC|addq.w|#$8, a7
007ECE|tst.w|d0
007ED0|bge.b|$7edc
007ED2|movea.l|$c(a6), a5
007ED6|movea.l|$10(a6), a4
007EDA|bra.b|$7ee4
007EDC|movea.l|$10(a6), a5
007EE0|movea.l|$c(a6), a4
007EE4|move.l|$14(a6), -(a7)
007EE8|move.l|a4, -(a7)
007EEA|movea.l|$8(a6), a0
007EEE|jsr|(a0)
007EF0|addq.w|#$8, a7
007EF2|tst.w|d0
007EF4|bge.b|$7efa
007EF6|move.l|a4, d0
007EF8|bra.b|$7f14
007EFA|move.l|$14(a6), -(a7)
007EFE|move.l|a5, -(a7)
007F00|movea.l|$8(a6), a0
007F04|jsr|(a0)
007F06|addq.w|#$8, a7
007F08|tst.w|d0
007F0A|bge.b|$7f12
007F0C|move.l|$14(a6), d0
007F10|bra.b|$7f14
007F12|move.l|a5, d0
007F14|movem.l|-$8(a6), a4-a5
007F1A|unlk|a6
007F1C|rts|
007F1E|link.w|a6, #$fff2
007F22|movem.l|d7/a4-a5, (a7)
007F26|move.w|$c(a6), d7
007F2A|subq.w|#$1, d7
007F2C|move.w|d7, -$2(a6)
007F30|movea.l|$8(a6), a5
007F34|move.l|a5, d0
007F36|move.w|$e(a6), -(a7)
007F3A|clr.w|-(a7)
007F3C|add.l|(a7)+, d0
007F3E|movea.l|d0, a4
007F40|move.l|a5, -(a7)
007F42|move.l|a4, -(a7)
007F44|movea.l|$10(a6), a0
007F48|jsr|(a0)
007F4A|addq.w|#$8, a7
007F4C|tst.w|d0
007F4E|bge.b|$7f52
007F50|movea.l|a4, a5
007F52|move.w|$e(a6), -(a7)
007F56|clr.w|-(a7)
007F58|adda.l|(a7)+, a4
007F5A|subq.w|#$1, -$2(a6)
007F5E|bne.b|$7f40
007F60|move.w|$e(a6), -(a7)
007F64|move.l|$8(a6), -(a7)
007F68|move.l|a5, -(a7)
007F6A|jsr|$7e80.l
007F70|lea.l|$a(a7), a7
007F74|move.w|$e(a6), -(a7)
007F78|clr.w|-(a7)
007F7A|movea.l|$8(a6), a0
007F7E|adda.l|(a7)+, a0
007F80|move.l|a0, $8(a6)
007F84|subq.w|#$1, d7
007F86|bne.b|$7f2c
007F88|movem.l|-$e(a6), d7/a4-a5
007F8E|unlk|a6
007F90|rts|
007F92|link.w|a6, #$fff8
007F96|movem.l|a4-a5, (a7)
007F9A|movea.l|$8(a6), a5
007F9E|movea.l|$c(a6), a4
007FA2|clr.w|d1
007FA4|move.b|(a4)+, d1
007FA6|clr.w|d0
007FA8|move.b|(a5), d0
007FAA|cmp.w|d1, d0
007FAC|bne.b|$7fb6
007FAE|tst.b|(a5)+
007FB0|bne.b|$7fa2
007FB2|clr.w|d0
007FB4|bra.b|$7fc0
007FB6|clr.w|d1
007FB8|move.b|-(a4), d1
007FBA|clr.w|d0
007FBC|move.b|(a5), d0
007FBE|sub.w|d1, d0
007FC0|movem.l|-$8(a6), a4-a5
007FC6|unlk|a6
007FC8|rts|
007FCA|link.w|a6, #$fff8
007FCE|movem.l|a4-a5, (a7)
007FD2|movea.l|$c(a6), a5
007FD6|movea.l|$8(a6), a4
007FDA|move.b|(a5)+, (a4)+
007FDC|bne.b|$7fda
007FDE|move.l|$8(a6), d0
007FE2|movem.l|-$8(a6), a4-a5
007FE8|unlk|a6
007FEA|rts|
007FEC|link.w|a6, #$fff8
007FF0|movem.l|a4-a5, (a7)
007FF4|movea.l|$8(a6), a5
007FF8|movea.l|a5, a4
007FFA|tst.b|(a5)+
007FFC|bne.b|$7ffa
007FFE|move.l|a5, d0
008000|sub.l|a4, d0
008002|subq.w|#$1, d0
008004|movem.l|-$8(a6), a4-a5
00800A|unlk|a6
00800C|rts|
00800E|link.w|a6, #$0
008012|pea.l|$8(a6)
008016|move.l|#$d3a6, -(a7)
00801C|jsr|$807c.l
008022|addq.w|#$8, a7
008024|unlk|a6
008026|rts|
008028|link.w|a6, #$0
00802C|pea.l|$c(a6)
008030|move.l|$8(a6), -(a7)
008034|jsr|$807c.l
00803A|addq.w|#$8, a7
00803C|unlk|a6
00803E|rts|
008040|link.w|a6, #$ffe6
008044|pea.l|-$1a(a6)
008048|move.w|#$8000, -(a7)
00804C|move.l|$8(a6), -(a7)
008050|jsr|$8754.l
008056|lea.l|$a(a7), a7
00805A|pea.l|$c(a6)
00805E|pea.l|-$1a(a6)
008062|jsr|$807c.l
008068|addq.w|#$8, a7
00806A|pea.l|-$1a(a6)
00806E|clr.w|-(a7)
008070|jsr|$850e.l
008076|addq.w|#$6, a7
008078|unlk|a6
00807A|rts|
00807C|link.w|a6, #$ff96
008080|movem.l|d7/a4-a5, (a7)
008084|move.l|$c(a6), -$4(a6)
00808A|movea.l|-$4(a6), a0
00808E|move.l|(a0), d0
008090|movea.l|d0, a4
008092|addq.l|#$4, -$4(a6)
008096|move.b|(a4)+, d0
008098|ext.w|d0
00809A|move.w|d0, d7
00809C|cmpi.w|#$25, d0
0080A0|beq.b|$80b8
0080A2|tst.w|d7
0080A4|beq.w|$83de
0080A8|move.l|$8(a6), -(a7)
0080AC|move.w|d7, -(a7)
0080AE|jsr|$850e.l
0080B4|addq.w|#$6, a7
0080B6|bra.b|$8096
0080B8|moveq|#$20, d0
0080BA|move.w|d0, -$10(a6)
0080BE|moveq|#$ff, d0
0080C0|move.w|d0, -$14(a6)
0080C4|moveq|#$ff, d0
0080C6|move.w|d0, -$12(a6)
0080CA|move.b|(a4)+, d0
0080CC|ext.w|d0
0080CE|move.w|d0, d7
0080D0|cmpi.w|#$2d, d7
0080D4|bne.b|$80e4
0080D6|moveq|#$1, d0
0080D8|move.w|d0, -$e(a6)
0080DC|move.b|(a4)+, d0
0080DE|ext.w|d0
0080E0|move.w|d0, d7
0080E2|bra.b|$80e8
0080E4|clr.w|-$e(a6)
0080E8|cmpi.w|#$30, d7
0080EC|bne.b|$80fa
0080EE|moveq|#$30, d0
0080F0|move.w|d0, -$10(a6)
0080F4|move.b|(a4)+, d0
0080F6|ext.w|d0
0080F8|move.w|d0, d7
0080FA|cmpi.w|#$2a, d7
0080FE|bne.b|$8128
008100|movea.l|-$4(a6), a0
008104|addq.l|#$2, -$4(a6)
008108|move.w|(a0), d0
00810A|move.w|d0, -$14(a6)
00810E|bge.b|$8120
008110|moveq|#$1, d0
008112|move.w|d0, -$e(a6)
008116|move.w|-$14(a6), d0
00811A|neg.w|d0
00811C|move.w|d0, -$14(a6)
008120|move.b|(a4)+, d0
008122|ext.w|d0
008124|move.w|d0, d7
008126|bra.b|$8154
008128|clr.w|-$14(a6)
00812C|cmpi.w|#$30, d7
008130|blt.b|$8154
008132|cmpi.w|#$39, d7
008136|bgt.b|$8154
008138|move.w|-$14(a6), d1
00813C|muls.w|#$a, d1
008140|move.w|d7, d0
008142|add.w|d1, d0
008144|subi.w|#$30, d0
008148|move.w|d0, -$14(a6)
00814C|move.b|(a4)+, d0
00814E|ext.w|d0
008150|move.w|d0, d7
008152|bra.b|$812c
008154|cmpi.w|#$2e, d7
008158|bne.b|$81a8
00815A|move.b|(a4)+, d0
00815C|ext.w|d0
00815E|move.w|d0, d7
008160|cmpi.w|#$2a, d7
008164|bne.b|$817c
008166|movea.l|-$4(a6), a0
00816A|addq.l|#$2, -$4(a6)
00816E|move.w|(a0), d0
008170|move.w|d0, -$12(a6)
008174|move.b|(a4)+, d0
008176|ext.w|d0
008178|move.w|d0, d7
00817A|bra.b|$81a8
00817C|clr.w|-$12(a6)
008180|cmpi.w|#$30, d7
008184|blt.b|$81a8
008186|cmpi.w|#$39, d7
00818A|bgt.b|$81a8
00818C|move.w|-$12(a6), d1
008190|muls.w|#$a, d1
008194|move.w|d7, d0
008196|add.w|d1, d0
008198|subi.w|#$30, d0
00819C|move.w|d0, -$12(a6)
0081A0|move.b|(a4)+, d0
0081A2|ext.w|d0
0081A4|move.w|d0, d7
0081A6|bra.b|$8180
0081A8|cmpi.w|#$6c, d7
0081AC|bne.b|$81d4
0081AE|move.b|(a4)+, d0
0081B0|ext.w|d0
0081B2|move.w|d0, d7
0081B4|cmpi.w|#$64, d7
0081B8|beq.b|$81cc
0081BA|cmpi.w|#$6f, d7
0081BE|beq.b|$81cc
0081C0|cmpi.w|#$75, d7
0081C4|beq.b|$81cc
0081C6|cmpi.w|#$78, d7
0081CA|bne.b|$81d4
0081CC|move.w|d7, d0
0081CE|andi.w|#$ffdf, d0
0081D2|move.w|d0, d7
0081D4|move.l|a6, d0
0081D6|move.l|d0, -(a7)
0081D8|move.w|#$5e, d0
0081DC|ext.l|d0
0081DE|sub.l|d0, (a7)
0081E0|move.l|(a7)+, d0
0081E2|move.l|d0, -$c(a6)
0081E6|movea.l|d0, a5
0081E8|move.w|d7, d0
0081EA|movea.l|#$a602, a0
0081F0|move.w|#$e, d1
0081F4|bra.b|$81f8
0081F6|addq.w|#$4, a0
0081F8|cmp.w|(a0)+, d0
0081FA|dbeq|d1, $81f6
0081FE|movea.l|(a0), a0
008200|jmp|(a0)
008202|bra.w|$8352
008206|movea.l|-$4(a6), a0
00820A|addq.l|#$2, -$4(a6)
00820E|move.w|(a0), d0
008210|move.w|d0, -$1e(a6)
008214|tst.w|-$1e(a6)
008218|bge.b|$8228
00821A|move.w|-$1e(a6), d0
00821E|neg.w|d0
008220|move.w|d0, -$1e(a6)
008224|moveq|#$2d, d0
008226|move.b|d0, (a5)+
008228|moveq|#$a, d0
00822A|move.w|d0, -(a7)
00822C|move.w|-$1e(a6), -(a7)
008230|move.l|a5, -(a7)
008232|jsr|$83e8.l
008238|addq.w|#$8, a7
00823A|movea.l|d0, a5
00823C|bra.w|$8352
008240|moveq|#$a, d0
008242|move.w|d0, -(a7)
008244|movea.l|-$4(a6), a0
008248|addq.l|#$2, -$4(a6)
00824C|move.w|(a0), -(a7)
00824E|bra.b|$8230
008250|moveq|#$8, d0
008252|bra.b|$8242
008254|moveq|#$10, d0
008256|bra.b|$8242
008258|movea.l|-$4(a6), a0
00825C|move.l|(a0), d0
00825E|move.l|d0, -$1e(a6)
008262|addq.l|#$4, -$4(a6)
008266|tst.l|-$1e(a6)
00826A|bge.b|$827a
00826C|move.l|-$1e(a6), d0
008270|neg.l|d0
008272|move.l|d0, -$1e(a6)
008276|moveq|#$2d, d0
008278|move.b|d0, (a5)+
00827A|moveq|#$a, d0
00827C|move.w|d0, -(a7)
00827E|move.l|-$1e(a6), -(a7)
008282|move.l|a5, -(a7)
008284|jsr|$8456.l
00828A|lea.l|$a(a7), a7
00828E|bra.b|$823a
008290|moveq|#$a, d0
008292|move.w|d0, -(a7)
008294|movea.l|-$4(a6), a0
008298|move.l|(a0), -(a7)
00829A|move.l|a5, -(a7)
00829C|jsr|$8456.l
0082A2|lea.l|$a(a7), a7
0082A6|movea.l|d0, a5
0082A8|addq.l|#$4, -$4(a6)
0082AC|bra.w|$8352
0082B0|moveq|#$8, d0
0082B2|bra.b|$8292
0082B4|moveq|#$10, d0
0082B6|bra.b|$8292
0082B8|movea.l|-$4(a6), a0
0082BC|move.l|(a0), d0
0082BE|move.l|$4(a0), d1
0082C2|move.l|d0, -$1e(a6)
0082C6|move.l|d1, -$1a(a6)
0082CA|addq.l|#$8, -$4(a6)
0082CE|move.l|a5, -(a7)
0082D0|move.w|-$12(a6), -(a7)
0082D4|move.l|-$1a(a6), -(a7)
0082D8|move.l|-$1e(a6), -(a7)
0082DC|move.w|d7, -(a7)
0082DE|jsr|$8d98.l
0082E4|lea.l|$10(a7), a7
0082E8|bra.w|$823a
0082EC|movea.l|-$4(a6), a0
0082F0|move.l|(a0), d0
0082F2|move.l|d0, -$8(a6)
0082F6|bne.b|$8300
0082F8|move.l|#$a5fa, -$8(a6)
008300|addq.l|#$4, -$4(a6)
008304|move.l|-$8(a6), d0
008308|move.l|d0, -$c(a6)
00830C|movea.l|d0, a5
00830E|tst.b|(a5)+
008310|beq.b|$8324
008312|tst.w|-$12(a6)
008316|blt.b|$830e
008318|move.l|a5, d0
00831A|sub.l|-$8(a6), d0
00831E|cmp.w|-$12(a6), d0
008322|ble.b|$830e
008324|subq.l|#$1, a5
008326|bra.b|$8352
008328|movea.l|-$4(a6), a0
00832C|addq.l|#$2, -$4(a6)
008330|move.w|(a0), d0
008332|move.b|d0, -$1e(a6)
008336|move.b|-$1e(a6), (a5)+
00833A|bra.b|$8352
00833C|movea.l|-$4(a6), a0
008340|move.l|(a0), -(a7)
008342|move.l|$8(a6), -(a7)
008346|jsr|$807c.l
00834C|addq.w|#$8, a7
00834E|bra.w|$82a8
008352|move.l|-$c(a6), d0
008356|move.l|d0, -(a7)
008358|move.w|-$14(a6), d0
00835C|ext.l|d0
00835E|add.l|d0, (a7)
008360|move.l|(a7)+, d0
008362|sub.l|a5, d0
008364|move.w|d0, -$16(a6)
008368|bge.b|$836e
00836A|clr.w|-$16(a6)
00836E|tst.w|-$e(a6)
008372|bne.b|$8392
008374|move.w|-$16(a6), d0
008378|subq.w|#$1, -$16(a6)
00837C|tst.w|d0
00837E|beq.b|$8392
008380|move.l|$8(a6), -(a7)
008384|move.w|-$10(a6), -(a7)
008388|jsr|$850e.l
00838E|addq.w|#$6, a7
008390|bra.b|$8374
008392|move.l|-$c(a6), d0
008396|cmp.l|a5, d0
008398|bcc.b|$83b6
00839A|move.l|$8(a6), -(a7)
00839E|movea.l|-$c(a6), a0
0083A2|addq.l|#$1, -$c(a6)
0083A6|move.b|(a0), d0
0083A8|ext.w|d0
0083AA|move.w|d0, -(a7)
0083AC|jsr|$850e.l
0083B2|addq.w|#$6, a7
0083B4|bra.b|$8392
0083B6|tst.w|-$e(a6)
0083BA|beq.w|$8096
0083BE|move.w|-$16(a6), d0
0083C2|subq.w|#$1, -$16(a6)
0083C6|tst.w|d0
0083C8|beq.w|$8096
0083CC|move.l|$8(a6), -(a7)
0083D0|move.w|-$10(a6), -(a7)
0083D4|jsr|$850e.l
0083DA|addq.w|#$6, a7
0083DC|bra.b|$83be
0083DE|movem.l|-$6a(a6), d7/a4-a5
0083E4|unlk|a6
0083E6|rts|
0083E8|link.w|a6, #$ffea
0083EC|movem.l|d6-d7/a5, (a7)
0083F0|move.w|$c(a6), d7
0083F4|movea.l|a6, a5
0083F6|clr.b|-(a5)
0083F8|move.w|d7, d0
0083FA|andi.l|#$ffff, d0
008400|divu.w|$e(a6), d0
008404|move.w|d0, d6
008406|beq.b|$842a
008408|move.w|d7, d0
00840A|andi.l|#$ffff, d0
008410|divu.w|$e(a6), d0
008414|swap|d0
008416|swap|d0
008418|clr.w|d0
00841A|swap|d0
00841C|movea.l|d0, a0
00841E|adda.l|#$a65c, a0
008424|move.b|(a0), -(a5)
008426|move.w|d6, d7
008428|bra.b|$83f8
00842A|move.w|d7, -(a7)
00842C|clr.w|-(a7)
00842E|movea.l|(a7)+, a0
008430|adda.l|#$a65c, a0
008436|move.b|(a0), -(a5)
008438|tst.b|(a5)
00843A|beq.b|$8448
00843C|movea.l|$8(a6), a0
008440|addq.l|#$1, $8(a6)
008444|move.b|(a5)+, (a0)
008446|bra.b|$8438
008448|move.l|$8(a6), d0
00844C|movem.l|-$16(a6), d6-d7/a5
008452|unlk|a6
008454|rts|
008456|link.w|a6, #$ffe2
00845A|movem.l|d7/a4-a5, (a7)
00845E|movea.l|$8(a6), a5
008462|move.w|$10(a6), d7
008466|lea.l|-$1(a6), a4
00846A|clr.b|-(a4)
00846C|clr.l|d0
00846E|move.w|d7, d0
008470|move.l|d0, -(a7)
008472|move.l|$c(a6), -(a7)
008476|jsr|$97d2.l
00847C|addq.w|#$8, a7
00847E|move.l|d0, -$12(a6)
008482|beq.b|$84a8
008484|clr.l|d0
008486|move.w|d7, d0
008488|move.l|d0, -(a7)
00848A|move.l|$c(a6), -(a7)
00848E|jsr|$981a.l
008494|addq.w|#$8, a7
008496|movea.l|d0, a0
008498|adda.l|#$a65c, a0
00849E|move.b|(a0), -(a4)
0084A0|move.l|-$12(a6), $c(a6)
0084A6|bra.b|$846c
0084A8|movea.l|$c(a6), a0
0084AC|adda.l|#$a65c, a0
0084B2|move.b|(a0), -(a4)
0084B4|tst.b|(a4)
0084B6|beq.b|$84bc
0084B8|move.b|(a4)+, (a5)+
0084BA|bra.b|$84b4
0084BC|move.l|a5, d0
0084BE|movem.l|-$1e(a6), d7/a4-a5
0084C4|unlk|a6
0084C6|rts|
0084C8|link.w|a6, #$fff8
0084CC|movem.l|d7/a5, (a7)
0084D0|movea.l|$8(a6), a5
0084D4|addq.w|#$1, $c(a5)
0084D8|ble.b|$84e6
0084DA|move.l|a5, -(a7)
0084DC|movea.l|$e(a5), a0
0084E0|jsr|(a0)
0084E2|addq.w|#$4, a7
0084E4|bra.b|$84ee
0084E6|movea.l|(a5), a0
0084E8|addq.l|#$1, (a5)
0084EA|clr.w|d0
0084EC|move.b|(a0), d0
0084EE|move.w|d0, d7
0084F0|cmpi.w|#$d, d0
0084F4|bne.b|$8502
0084F6|move.b|$16(a5), d0
0084FA|ext.w|d0
0084FC|andi.w|#$8, d0
008500|bne.b|$84d4
008502|move.w|d7, d0
008504|movem.l|-$8(a6), d7/a5
00850A|unlk|a6
00850C|rts|
00850E|link.w|a6, #$fff8
008512|movem.l|d7/a5, (a7)
008516|move.w|$8(a6), d7
00851A|movea.l|$a(a6), a5
00851E|cmpi.w|#$a, d7
008522|bne.b|$853e
008524|move.b|$16(a5), d0
008528|ext.w|d0
00852A|andi.w|#$8, d0
00852E|beq.b|$853e
008530|move.l|a5, -(a7)
008532|moveq|#$d, d0
008534|move.w|d0, -(a7)
008536|jsr|$850e.l
00853C|addq.w|#$6, a7
00853E|subq.w|#$1, $c(a5)
008542|bge.b|$8552
008544|move.l|a5, -(a7)
008546|move.w|d7, -(a7)
008548|movea.l|$12(a5), a0
00854C|jsr|(a0)
00854E|addq.w|#$6, a7
008550|bra.b|$855a
008552|movea.l|(a5), a0
008554|addq.l|#$1, (a5)
008556|move.w|d7, d0
008558|move.b|d0, (a0)
00855A|movem.l|-$8(a6), d7/a5
008560|unlk|a6
008562|rts|
008564|link.w|a6, #$fffc
008568|movem.l|a5, (a7)
00856C|movea.l|#$d33c, a5
008572|cmpa.l|#$d38c, a5
008578|bcc.b|$85ac
00857A|tst.l|(a5)
00857C|beq.b|$858c
00857E|movea.l|(a5), a0
008580|move.b|$16(a0), d0
008584|ext.w|d0
008586|andi.w|#$1, d0
00858A|bne.b|$85a8
00858C|moveq|#$ff, d0
00858E|move.w|d0, -(a7)
008590|move.l|(a5), -(a7)
008592|move.l|$c(a6), -(a7)
008596|move.l|$8(a6), -(a7)
00859A|jsr|$85b8.l
0085A0|lea.l|$e(a7), a7
0085A4|move.l|d0, (a5)
0085A6|bra.b|$85ae
0085A8|addq.l|#$4, a5
0085AA|bra.b|$8572
0085AC|clr.l|d0
0085AE|movem.l|-$4(a6), a5
0085B4|unlk|a6
0085B6|rts|
0085B8|link.w|a6, #$ffe8
0085BC|movem.l|d5-d7/a5, (a7)
0085C0|movea.l|$10(a6), a5
0085C4|move.w|$14(a6), d7
0085C8|moveq|#$1, d6
0085CA|clr.w|-$2(a6)
0085CE|clr.w|-$4(a6)
0085D2|moveq|#$1, d0
0085D4|move.w|d0, -$6(a6)
0085D8|movea.l|$c(a6), a0
0085DC|addq.l|#$1, $c(a6)
0085E0|move.b|(a0), d5
0085E2|moveq|#$72, d0
0085E4|move.b|d0, -$8(a6)
0085E8|move.b|d5, d0
0085EA|ext.w|d0
0085EC|cmpi.w|#$72, d0
0085F0|bne.w|$8706
0085F4|clr.w|d6
0085F6|moveq|#$77, d0
0085F8|move.b|d0, -$8(a6)
0085FC|movea.l|$c(a6), a0
008600|move.b|(a0), d5
008602|beq.b|$8630
008604|move.b|d5, d0
008606|ext.w|d0
008608|cmpi.w|#$62, d0
00860C|bne.w|$872a
008610|clr.w|-$6(a6)
008614|addq.l|#$1, $c(a6)
008618|movea.l|$c(a6), a0
00861C|move.b|(a0), d5
00861E|beq.b|$8630
008620|move.b|d5, d0
008622|ext.w|d0
008624|cmpi.w|#$62, d0
008628|bne.w|$8748
00862C|clr.w|-$6(a6)
008630|tst.w|d7
008632|bge.b|$864a
008634|tst.w|-$2(a6)
008638|bne.b|$864a
00863A|move.w|d6, -(a7)
00863C|move.l|$8(a6), -(a7)
008640|jsr|$8fca.l
008646|addq.w|#$6, a7
008648|move.w|d0, d7
00864A|tst.w|d7
00864C|bge.b|$868e
00864E|tst.w|-$2(a6)
008652|bne.b|$865a
008654|tst.w|-$4(a6)
008658|beq.b|$868e
00865A|move.w|#$1b6, -(a7)
00865E|move.l|$8(a6), -(a7)
008662|jsr|$8e3c.l
008668|addq.w|#$6, a7
00866A|move.w|d0, d7
00866C|blt.b|$868e
00866E|cmpi.w|#$1, d6
008672|beq.b|$868e
008674|move.w|d7, -(a7)
008676|jsr|$8dec.l
00867C|addq.w|#$2, a7
00867E|move.w|d6, -(a7)
008680|move.l|$8(a6), -(a7)
008684|jsr|$8fca.l
00868A|addq.w|#$6, a7
00868C|move.w|d0, d7
00868E|tst.w|d7
008690|blt.w|$8748
008694|tst.w|-$4(a6)
008698|beq.b|$86aa
00869A|moveq|#$2, d0
00869C|move.w|d0, -(a7)
00869E|clr.l|-(a7)
0086A0|move.w|d7, -(a7)
0086A2|jsr|$8f9e.l
0086A8|addq.w|#$8, a7
0086AA|move.l|a5, d0
0086AC|bne.b|$86cc
0086AE|moveq|#$1a, d0
0086B0|move.w|d0, -(a7)
0086B2|jsr|$7ccc.l
0086B8|addq.w|#$2, a7
0086BA|movea.l|d0, a5
0086BC|move.l|a5, d0
0086BE|bne.b|$86cc
0086C0|move.w|d7, -(a7)
0086C2|jsr|$8dec.l
0086C8|addq.w|#$2, a7
0086CA|bra.b|$8748
0086CC|moveq|#$1, d0
0086CE|move.b|d0, $16(a5)
0086D2|tst.w|-$6(a6)
0086D6|beq.b|$86de
0086D8|ori.b|#$8, $16(a5)
0086DE|clr.l|d0
0086E0|move.l|d0, $4(a5)
0086E4|move.l|d0, (a5)
0086E6|move.l|d0, $8(a5)
0086EA|clr.w|$c(a5)
0086EE|move.l|#$88f0, $e(a5)
0086F6|move.l|#$891a, $12(a5)
0086FE|move.b|d7, $17(a5)
008702|move.l|a5, d0
008704|bra.b|$874a
008706|move.b|d5, d0
008708|ext.w|d0
00870A|cmpi.w|#$77, d0
00870E|bne.b|$8718
008710|addq.w|#$1, -$2(a6)
008714|bra.w|$85fc
008718|move.b|d5, d0
00871A|ext.w|d0
00871C|cmpi.w|#$61, d0
008720|bne.b|$8748
008722|addq.w|#$1, -$4(a6)
008726|bra.w|$85fc
00872A|move.b|d5, d0
00872C|ext.w|d0
00872E|cmpi.w|#$2b, d0
008732|beq.b|$8742
008734|move.b|-$8(a6), d1
008738|ext.w|d1
00873A|move.b|d5, d0
00873C|ext.w|d0
00873E|cmp.w|d1, d0
008740|bne.b|$8748
008742|moveq|#$2, d6
008744|bra.w|$8614
008748|clr.l|d0
00874A|movem.l|-$18(a6), d5-d7/a5
008750|unlk|a6
008752|rts|
008754|link.w|a6, #$fffc
008758|movem.l|a5, (a7)
00875C|movea.l|$e(a6), a5
008760|move.l|$8(a6), d0
008764|move.l|d0, (a5)
008766|move.l|d0, $8(a5)
00876A|move.l|#$8bc4, $e(a5)
008772|move.w|$c(a6), d0
008776|neg.w|d0
008778|move.w|d0, $c(a5)
00877C|cmpi.w|#$8001, $c(a5)
008782|bge.b|$8794
008784|move.w|#$7fff, $c(a5)
00878A|move.l|#$87c4, $12(a5)
008792|bra.b|$879c
008794|move.l|#$87a8, $12(a5)
00879C|move.l|a5, d0
00879E|movem.l|-$4(a6), a5
0087A4|unlk|a6
0087A6|rts|
0087A8|link.w|a6, #$fffc
0087AC|movem.l|a5, (a7)
0087B0|movea.l|$a(a6), a5
0087B4|clr.w|$c(a5)
0087B8|moveq|#$ff, d0
0087BA|movem.l|-$4(a6), a5
0087C0|unlk|a6
0087C2|rts|
0087C4|link.w|a6, #$fffc
0087C8|movem.l|a5, (a7)
0087CC|movea.l|$a(a6), a5
0087D0|move.w|#$7fff, $c(a5)
0087D6|movea.l|(a5), a0
0087D8|addq.l|#$1, (a5)
0087DA|move.w|$8(a6), d0
0087DE|move.b|d0, (a0)
0087E0|movem.l|-$4(a6), a5
0087E6|unlk|a6
0087E8|rts|
0087EA|link.w|a6, #$fff8
0087EE|movem.l|d7/a5, (a7)
0087F2|movea.l|$8(a6), a5
0087F6|tst.l|$8(a5)
0087FA|bne.b|$8848
0087FC|move.b|$16(a5), d0
008800|ext.w|d0
008802|andi.w|#$2, d0
008806|bne.b|$8836
008808|move.b|$17(a5), d0
00880C|ext.w|d0
00880E|move.w|d0, -(a7)
008810|jsr|$8f7e.l
008816|addq.w|#$2, a7
008818|move.w|d0, d7
00881A|beq.b|$8824
00881C|cmpa.l|#$d3a6, a5
008822|bne.b|$8836
008824|move.w|#$200, -(a7)
008828|jsr|$7ccc.l
00882E|addq.w|#$2, a7
008830|move.l|d0, $8(a5)
008834|bne.b|$8848
008836|move.l|#$8b40, $e(a5)
00883E|move.l|#$8c2c, $12(a5)
008846|bra.b|$88a6
008848|move.b|$16(a5), d0
00884C|ext.w|d0
00884E|andi.w|#$2, d0
008852|bne.b|$8876
008854|tst.w|d7
008856|beq.b|$8876
008858|cmpa.l|#$d3a6, a5
00885E|bne.b|$8876
008860|move.l|#$8a7a, $e(a5)
008868|move.l|#$8ca8, $12(a5)
008870|move.l|$8(a5), d0
008874|bra.b|$889c
008876|move.l|#$8a7a, $e(a5)
00887E|move.l|#$8be0, $12(a5)
008886|move.b|$17(a5), d0
00888A|ext.w|d0
00888C|move.w|d0, -(a7)
00888E|jsr|$88b0.l
008894|addq.w|#$2, a7
008896|ext.l|d0
008898|add.l|$8(a5), d0
00889C|move.l|d0, (a5)
00889E|move.l|d0, $4(a5)
0088A2|clr.w|$c(a5)
0088A6|movem.l|-$8(a6), d7/a5
0088AC|unlk|a6
0088AE|rts|
0088B0|link.w|a6, #$fffc
0088B4|movem.l|d7, (a7)
0088B8|moveq|#$1, d0
0088BA|move.w|d0, -(a7)
0088BC|clr.l|-(a7)
0088BE|move.w|$8(a6), -(a7)
0088C2|jsr|$8f9e.l
0088C8|addq.w|#$8, a7
0088CA|move.l|d0, d7
0088CC|cmpi.l|#$ffffffff, d0
0088D2|bne.b|$88d8
0088D4|clr.w|d0
0088D6|bra.b|$88e6
0088D8|move.w|d7, d0
0088DA|andi.l|#$ffff, d0
0088E0|divu.w|#$200, d0
0088E4|swap|d0
0088E6|movem.l|-$4(a6), d7
0088EC|unlk|a6
0088EE|rts|
0088F0|link.w|a6, #$fffc
0088F4|movem.l|a5, (a7)
0088F8|movea.l|$8(a6), a5
0088FC|move.l|a5, -(a7)
0088FE|jsr|$87ea.l
008904|addq.w|#$4, a7
008906|move.l|a5, -(a7)
008908|movea.l|$e(a5), a0
00890C|jsr|(a0)
00890E|addq.w|#$4, a7
008910|movem.l|-$4(a6), a5
008916|unlk|a6
008918|rts|
00891A|link.w|a6, #$fff8
00891E|movem.l|d7/a5, (a7)
008922|move.w|$8(a6), d7
008926|movea.l|$a(a6), a5
00892A|move.l|a5, -(a7)
00892C|jsr|$87ea.l
008932|addq.w|#$4, a7
008934|move.l|a5, -(a7)
008936|move.w|d7, -(a7)
008938|movea.l|$12(a5), a0
00893C|jsr|(a0)
00893E|addq.w|#$6, a7
008940|movem.l|-$8(a6), d7/a5
008946|unlk|a6
008948|rts|
00894A|link.w|a6, #$fffc
00894E|movem.l|a5, (a7)
008952|movea.l|#$d388, a5
008958|cmpa.l|#$d33c, a5
00895E|bcs.b|$8972
008960|tst.l|(a5)
008962|beq.b|$896e
008964|move.l|(a5), -(a7)
008966|jsr|$897c.l
00896C|addq.w|#$4, a7
00896E|subq.l|#$4, a5
008970|bra.b|$8958
008972|movem.l|-$4(a6), a5
008978|unlk|a6
00897A|rts|
00897C|link.w|a6, #$fff8
008980|movem.l|d7/a5, (a7)
008984|movea.l|$8(a6), a5
008988|move.b|$16(a5), d0
00898C|ext.w|d0
00898E|andi.w|#$1, d0
008992|bne.b|$8998
008994|moveq|#$ff, d0
008996|bra.b|$89d8
008998|move.l|a5, -(a7)
00899A|jsr|$89e2.l
0089A0|addq.w|#$4, a7
0089A2|move.w|d0, d7
0089A4|move.b|$17(a5), d0
0089A8|ext.w|d0
0089AA|move.w|d0, -(a7)
0089AC|jsr|$8dec.l
0089B2|addq.w|#$2, a7
0089B4|tst.l|$8(a5)
0089B8|beq.b|$89d2
0089BA|move.b|$16(a5), d0
0089BE|ext.w|d0
0089C0|andi.w|#$2, d0
0089C4|bne.b|$89d2
0089C6|move.l|$8(a5), -(a7)
0089CA|jsr|$7ce4.l
0089D0|addq.w|#$4, a7
0089D2|clr.b|$16(a5)
0089D6|move.w|d7, d0
0089D8|movem.l|-$8(a6), d7/a5
0089DE|unlk|a6
0089E0|rts|
0089E2|link.w|a6, #$fff8
0089E6|movem.l|d7/a5, (a7)
0089EA|movea.l|$8(a6), a5
0089EE|clr.w|$c(a5)
0089F2|clr.w|$a684.l
0089F8|move.b|$16(a5), d0
0089FC|ext.w|d0
0089FE|andi.w|#$80, d0
008A02|bne.b|$8a6e
008A04|move.l|(a5), d0
008A06|sub.l|$4(a5), d0
008A0A|move.w|d0, d7
008A0C|ble.b|$8a3c
008A0E|move.w|d7, -(a7)
008A10|move.l|$4(a5), -(a7)
008A14|move.b|$17(a5), d0
008A18|ext.w|d0
008A1A|move.w|d0, -(a7)
008A1C|jsr|$9406.l
008A22|addq.w|#$8, a7
008A24|move.w|d0, d1
008A26|move.w|d7, d0
008A28|cmp.w|d1, d0
008A2A|beq.b|$8a3c
008A2C|move.w|$a684.l, d0
008A32|ext.l|d0
008A34|cmpi.l|#$20, d0
008A3A|bne.b|$8a68
008A3C|tst.w|d7
008A3E|blt.b|$8a64
008A40|move.l|$8(a5), d0
008A44|move.l|d0, -(a7)
008A46|move.w|#$200, d0
008A4A|ext.l|d0
008A4C|add.l|d0, (a7)
008A4E|move.l|(a7)+, d0
008A50|cmp.l|(a5), d0
008A52|bne.b|$8a60
008A54|move.l|$8(a5), d0
008A58|move.l|d0, (a5)
008A5A|move.l|d0, $4(a5)
008A5E|bra.b|$8a64
008A60|move.l|(a5), $4(a5)
008A64|clr.w|d0
008A66|bra.b|$8a70
008A68|ori.b|#$80, $16(a5)
008A6E|moveq|#$ff, d0
008A70|movem.l|-$8(a6), d7/a5
008A76|unlk|a6
008A78|rts|
008A7A|link.w|a6, #$fffc
008A7E|movem.l|a5, (a7)
008A82|movea.l|$8(a6), a5
008A86|move.l|a5, -(a7)
008A88|jsr|$89e2.l
008A8E|addq.w|#$4, a7
008A90|tst.w|d0
008A92|beq.b|$8a9a
008A94|moveq|#$ff, d0
008A96|bra.w|$8b36
008A9A|cmpi.l|#$8ca8, $d3b8.l
008AA4|bne.b|$8ab4
008AA6|move.l|#$d3a6, -(a7)
008AAC|jsr|$89e2.l
008AB2|addq.w|#$4, a7
008AB4|clr.w|$a684.l
008ABA|move.l|$8(a5), d0
008ABE|move.l|d0, -(a7)
008AC0|move.w|#$200, d0
008AC4|ext.l|d0
008AC6|add.l|d0, (a7)
008AC8|move.l|(a7)+, d0
008ACA|sub.l|$4(a5), d0
008ACE|move.w|d0, -(a7)
008AD0|move.l|$4(a5), -(a7)
008AD4|move.b|$17(a5), d0
008AD8|ext.w|d0
008ADA|move.w|d0, -(a7)
008ADC|jsr|$9056.l
008AE2|addq.w|#$8, a7
008AE4|neg.w|d0
008AE6|move.w|d0, $c(a5)
008AEA|cmpi.w|#$1, d0
008AEE|bne.b|$8b0c
008AF0|move.w|$a684.l, d0
008AF6|ext.l|d0
008AF8|cmpi.l|#$20, d0
008AFE|beq.b|$8b06
008B00|ori.b|#$80, $16(a5)
008B06|clr.w|$c(a5)
008B0A|bra.b|$8a94
008B0C|tst.w|$c(a5)
008B10|bne.b|$8b1c
008B12|ori.b|#$40, $16(a5)
008B18|bra.w|$8a94
008B1C|move.w|$c(a5), d0
008B20|addq.w|#$1, $c(a5)
008B24|movea.l|$4(a5), a0
008B28|suba.w|d0, a0
008B2A|move.l|a0, $4(a5)
008B2E|movea.l|(a5), a0
008B30|addq.l|#$1, (a5)
008B32|clr.w|d0
008B34|move.b|(a0), d0
008B36|movem.l|-$4(a6), a5
008B3C|unlk|a6
008B3E|rts|
008B40|link.w|a6, #$fffa
008B44|movem.l|a5, (a7)
008B48|movea.l|$8(a6), a5
008B4C|cmpi.l|#$8ca8, $d3b8.l
008B56|bne.b|$8b66
008B58|move.l|#$d3a6, -(a7)
008B5E|jsr|$89e2.l
008B64|addq.w|#$4, a7
008B66|clr.w|$c(a5)
008B6A|clr.w|$a684.l
008B70|moveq|#$1, d0
008B72|move.w|d0, -(a7)
008B74|pea.l|-$2(a6)
008B78|move.b|$17(a5), d0
008B7C|ext.w|d0
008B7E|move.w|d0, -(a7)
008B80|jsr|$9056.l
008B86|addq.w|#$8, a7
008B88|cmpi.w|#$ffff, d0
008B8C|beq.b|$8b9a
008B8E|tst.w|d0
008B90|beq.b|$8bb2
008B92|clr.w|d0
008B94|move.b|-$2(a6), d0
008B98|bra.b|$8bba
008B9A|move.w|$a684.l, d0
008BA0|ext.l|d0
008BA2|cmpi.l|#$20, d0
008BA8|beq.b|$8bb8
008BAA|ori.b|#$80, $16(a5)
008BB0|bra.b|$8bb8
008BB2|ori.b|#$40, $16(a5)
008BB8|moveq|#$ff, d0
008BBA|movem.l|-$6(a6), a5
008BC0|unlk|a6
008BC2|rts|
008BC4|link.w|a6, #$fffc
008BC8|movem.l|a5, (a7)
008BCC|movea.l|$8(a6), a5
008BD0|clr.w|$c(a5)
008BD4|moveq|#$ff, d0
008BD6|movem.l|-$4(a6), a5
008BDC|unlk|a6
008BDE|rts|
008BE0|link.w|a6, #$fffc
008BE4|movem.l|a5, (a7)
008BE8|movea.l|$a(a6), a5
008BEC|move.l|a5, -(a7)
008BEE|jsr|$8d0a.l
008BF4|addq.w|#$4, a7
008BF6|tst.w|d0
008BF8|beq.b|$8bfe
008BFA|moveq|#$ff, d0
008BFC|bra.b|$8c22
008BFE|move.l|$8(a5), d0
008C02|move.l|d0, -(a7)
008C04|move.w|#$200, d0
008C08|ext.l|d0
008C0A|add.l|d0, (a7)
008C0C|move.l|(a7)+, d0
008C0E|sub.l|$4(a5), d0
008C12|subq.w|#$1, d0
008C14|move.w|d0, $c(a5)
008C18|movea.l|(a5), a0
008C1A|addq.l|#$1, (a5)
008C1C|move.w|$8(a6), d0
008C20|move.b|d0, (a0)
008C22|movem.l|-$4(a6), a5
008C28|unlk|a6
008C2A|rts|
008C2C|link.w|a6, #$fff6
008C30|movem.l|d7/a5, (a7)
008C34|move.w|$8(a6), d7
008C38|movea.l|$a(a6), a5
008C3C|move.b|d7, -$2(a6)
008C40|clr.w|$c(a5)
008C44|clr.w|$a684.l
008C4A|move.b|$16(a5), d0
008C4E|ext.w|d0
008C50|andi.w|#$80, d0
008C54|bne.b|$8c9c
008C56|move.l|a5, -(a7)
008C58|jsr|$8d0a.l
008C5E|addq.w|#$4, a7
008C60|tst.w|d0
008C62|bne.b|$8c9c
008C64|moveq|#$1, d0
008C66|move.w|d0, -(a7)
008C68|pea.l|-$2(a6)
008C6C|move.b|$17(a5), d0
008C70|ext.w|d0
008C72|move.w|d0, -(a7)
008C74|jsr|$9406.l
008C7A|addq.w|#$8, a7
008C7C|cmpi.w|#$1, d0
008C80|bne.b|$8c86
008C82|move.w|d7, d0
008C84|bra.b|$8c9e
008C86|move.w|$a684.l, d0
008C8C|ext.l|d0
008C8E|cmpi.l|#$20, d0
008C94|beq.b|$8c9c
008C96|ori.b|#$80, $16(a5)
008C9C|moveq|#$ff, d0
008C9E|movem.l|-$a(a6), d7/a5
008CA4|unlk|a6
008CA6|rts|
008CA8|link.w|a6, #$fffc
008CAC|movem.l|a5, (a7)
008CB0|movea.l|$a(a6), a5
008CB4|clr.w|$c(a5)
008CB8|move.l|$8(a5), d0
008CBC|move.l|d0, -(a7)
008CBE|move.w|#$200, d0
008CC2|ext.l|d0
008CC4|add.l|d0, (a7)
008CC6|move.l|(a7)+, d0
008CC8|cmp.l|(a5), d0
008CCA|bne.b|$8cda
008CCC|move.l|a5, -(a7)
008CCE|jsr|$89e2.l
008CD4|addq.w|#$4, a7
008CD6|tst.w|d0
008CD8|bne.b|$8cf8
008CDA|movea.l|(a5), a0
008CDC|addq.l|#$1, (a5)
008CDE|move.w|$8(a6), d0
008CE2|move.b|d0, (a0)
008CE4|cmpi.w|#$a, d0
008CE8|bne.b|$8cfc
008CEA|move.l|a5, -(a7)
008CEC|jsr|$89e2.l
008CF2|addq.w|#$4, a7
008CF4|tst.w|d0
008CF6|beq.b|$8cfc
008CF8|moveq|#$ff, d0
008CFA|bra.b|$8d00
008CFC|move.w|$8(a6), d0
008D00|movem.l|-$4(a6), a5
008D06|unlk|a6
008D08|rts|
008D0A|link.w|a6, #$fffc
008D0E|movem.l|a5, (a7)
008D12|movea.l|$8(a6), a5
008D16|move.b|$16(a5), d0
008D1A|ext.w|d0
008D1C|andi.w|#$4, d0
008D20|beq.b|$8d2c
008D22|move.l|a5, -(a7)
008D24|movea.l|$e(a5), a0
008D28|jsr|(a0)
008D2A|addq.w|#$4, a7
008D2C|move.l|$4(a5), d0
008D30|cmp.l|(a5), d0
008D32|bhi.b|$8d40
008D34|move.l|a5, -(a7)
008D36|jsr|$89e2.l
008D3C|addq.w|#$4, a7
008D3E|bra.b|$8d74
008D40|moveq|#$1, d0
008D42|move.w|d0, -(a7)
008D44|move.l|(a5), d0
008D46|sub.l|$4(a5), d0
008D4A|ext.l|d0
008D4C|move.l|d0, -(a7)
008D4E|move.b|$17(a5), d0
008D52|ext.w|d0
008D54|move.w|d0, -(a7)
008D56|jsr|$8f9e.l
008D5C|addq.w|#$8, a7
008D5E|cmpi.l|#$ffffffff, d0
008D64|bne.b|$8d6a
008D66|moveq|#$ff, d0
008D68|bra.b|$8d74
008D6A|move.l|(a5), $4(a5)
008D6E|clr.w|$c(a5)
008D72|clr.w|d0
008D74|movem.l|-$4(a6), a5
008D7A|unlk|a6
008D7C|rts|
008D7E|link.w|a6, #$0
008D82|jsr|$894a.l
008D88|move.w|$8(a6), -(a7)
008D8C|jsr|$8dd4.l
008D92|addq.w|#$2, a7
008D94|unlk|a6
008D96|rts|
008D98|link.w|a6, #$0
008D9C|move.l|#$d3da, -(a7)
008DA2|move.l|#$d3c0, -(a7)
008DA8|jsr|$8028.l
008DAE|addq.w|#$8, a7
008DB0|move.l|#$d3fd, -(a7)
008DB6|move.l|#$d3c0, -(a7)
008DBC|jsr|$8028.l
008DC2|addq.w|#$8, a7
008DC4|moveq|#$1, d0
008DC6|move.w|d0, -(a7)
008DC8|jsr|$8d7e.l
008DCE|addq.w|#$2, a7
008DD0|unlk|a6
008DD2|rts|
008DD4|link.w|a6, #$0
008DD8|move.w|$8(a6), -(a7)
008DDC|moveq|#$4c, d0
008DDE|move.w|d0, -(a7)
008DE0|jsr|$96b4.l
008DE6|addq.w|#$4, a7
008DE8|unlk|a6
008DEA|rts|
008DEC|link.w|a6, #$0
008DF0|cmpi.w|#$5, $8(a6)
008DF6|bgt.b|$8e0a
008DF8|move.w|$8(a6), -(a7)
008DFC|jsr|$9436.l
008E02|addq.w|#$2, a7
008E04|cmpi.w|#$43, d0
008E08|beq.b|$8e36
008E0A|moveq|#$3f, d0
008E0C|move.w|d0, -(a7)
008E0E|move.w|$8(a6), -(a7)
008E12|jsr|$9490.l
008E18|addq.w|#$4, a7
008E1A|move.w|$8(a6), -(a7)
008E1E|moveq|#$3e, d0
008E20|move.w|d0, -(a7)
008E22|jsr|$96b4.l
008E28|addq.w|#$4, a7
008E2A|move.l|d0, -(a7)
008E2C|jsr|$9532.l
008E32|addq.w|#$4, a7
008E34|bra.b|$8e38
008E36|clr.w|d0
008E38|unlk|a6
008E3A|rts|
008E3C|link.w|a6, #$ffde
008E40|movem.l|d7, (a7)
008E44|clr.w|-(a7)
008E46|move.l|$8(a6), -(a7)
008E4A|moveq|#$3c, d0
008E4C|move.w|d0, -(a7)
008E4E|jsr|$96b4.l
008E54|addq.w|#$8, a7
008E56|move.w|d0, d7
008E58|bge.b|$8e9e
008E5A|cmpi.w|#$fffd, d7
008E5E|blt.b|$8e74
008E60|cmpi.w|#$ffff, d7
008E64|bgt.b|$8e74
008E66|move.w|d7, -(a7)
008E68|jsr|$94c6.l
008E6E|addq.w|#$2, a7
008E70|move.w|d0, d7
008E72|bra.b|$8eac
008E74|pea.l|-$1e(a6)
008E78|move.l|$8(a6), -(a7)
008E7C|jsr|$926c.l
008E82|addq.w|#$8, a7
008E84|tst.w|d0
008E86|blt.b|$8eac
008E88|clr.w|-(a7)
008E8A|move.l|$8(a6), -(a7)
008E8E|moveq|#$3c, d0
008E90|move.w|d0, -(a7)
008E92|jsr|$96b4.l
008E98|addq.w|#$8, a7
008E9A|move.w|d0, d7
008E9C|blt.b|$8eac
008E9E|moveq|#$46, d0
008EA0|move.w|d0, -(a7)
008EA2|move.w|d7, -(a7)
008EA4|jsr|$9490.l
008EAA|addq.w|#$4, a7
008EAC|move.w|d7, d0
008EAE|ext.l|d0
008EB0|move.l|d0, -(a7)
008EB2|jsr|$9532.l
008EB8|addq.w|#$4, a7
008EBA|movem.l|-$22(a6), d7
008EC0|unlk|a6
008EC2|rts|
008EC4|link.w|a6, #$fffc
008EC8|movem.l|d7, (a7)
008ECC|move.w|$8(a6), -(a7)
008ED0|moveq|#$45, d0
008ED2|move.w|d0, -(a7)
008ED4|jsr|$96b4.l
008EDA|addq.w|#$4, a7
008EDC|move.w|d0, d7
008EDE|bge.b|$8ef0
008EE0|move.w|d7, d0
008EE2|ext.l|d0
008EE4|move.l|d0, -(a7)
008EE6|jsr|$9532.l
008EEC|addq.w|#$4, a7
008EEE|bra.b|$8f12
008EF0|move.w|$8(a6), -(a7)
008EF4|jsr|$9436.l
008EFA|addq.w|#$2, a7
008EFC|move.w|d0, $8(a6)
008F00|blt.b|$8f10
008F02|move.w|$8(a6), -(a7)
008F06|move.w|d7, -(a7)
008F08|jsr|$9490.l
008F0E|addq.w|#$4, a7
008F10|move.w|d7, d0
008F12|movem.l|-$4(a6), d7
008F18|unlk|a6
008F1A|rts|
008F1C|link.w|a6, #$fffc
008F20|movem.l|d7, (a7)
008F24|move.w|$8(a6), -(a7)
008F28|move.w|$a(a6), -(a7)
008F2C|moveq|#$46, d1
008F2E|move.w|d1, -(a7)
008F30|jsr|$96b4.l
008F36|addq.w|#$6, a7
008F38|move.w|d0, d7
008F3A|tst.w|d0
008F3C|bne.b|$8f66
008F3E|move.w|$8(a6), -(a7)
008F42|jsr|$9436.l
008F48|addq.w|#$2, a7
008F4A|move.w|d0, $8(a6)
008F4E|blt.b|$8f66
008F50|move.w|$8(a6), -(a7)
008F54|move.w|$a(a6), -(a7)
008F58|jsr|$9490.l
008F5E|addq.w|#$4, a7
008F60|move.w|$a(a6), d0
008F64|bra.b|$8f74
008F66|move.w|d7, d0
008F68|ext.l|d0
008F6A|move.l|d0, -(a7)
008F6C|jsr|$9532.l
008F72|addq.w|#$4, a7
008F74|movem.l|-$4(a6), d7
008F7A|unlk|a6
008F7C|rts|
008F7E|link.w|a6, #$0
008F82|move.w|$8(a6), -(a7)
008F86|jsr|$9436.l
008F8C|addq.w|#$2, a7
008F8E|cmpi.w|#$43, d0
008F92|bne.b|$8f98
008F94|moveq|#$1, d0
008F96|bra.b|$8f9a
008F98|clr.w|d0
008F9A|unlk|a6
008F9C|rts|
008F9E|link.w|a6, #$0
008FA2|move.w|$e(a6), -(a7)
008FA6|move.w|$8(a6), -(a7)
008FAA|move.l|$a(a6), -(a7)
008FAE|moveq|#$42, d0
008FB0|move.w|d0, -(a7)
008FB2|jsr|$96b4.l
008FB8|lea.l|$a(a7), a7
008FBC|move.l|d0, -(a7)
008FBE|jsr|$9532.l
008FC4|addq.w|#$4, a7
008FC6|unlk|a6
008FC8|rts|
008FCA|link.w|a6, #$ffde
008FCE|movem.l|d7, (a7)
008FD2|move.w|$c(a6), -(a7)
008FD6|move.l|$8(a6), -(a7)
008FDA|moveq|#$3d, d0
008FDC|move.w|d0, -(a7)
008FDE|jsr|$96b4.l
008FE4|addq.w|#$8, a7
008FE6|move.w|d0, d7
008FE8|bge.b|$9030
008FEA|cmpi.w|#$fffd, d7
008FEE|blt.b|$9004
008FF0|cmpi.w|#$ffff, d7
008FF4|bgt.b|$9004
008FF6|move.w|d7, -(a7)
008FF8|jsr|$94c6.l
008FFE|addq.w|#$2, a7
009000|move.w|d0, d7
009002|bra.b|$903e
009004|pea.l|-$1e(a6)
009008|move.l|$8(a6), -(a7)
00900C|jsr|$926c.l
009012|addq.w|#$8, a7
009014|tst.w|d0
009016|blt.b|$903e
009018|move.w|$c(a6), -(a7)
00901C|move.l|$8(a6), -(a7)
009020|moveq|#$3d, d0
009022|move.w|d0, -(a7)
009024|jsr|$96b4.l
00902A|addq.w|#$8, a7
00902C|move.w|d0, d7
00902E|blt.b|$903e
009030|moveq|#$46, d0
009032|move.w|d0, -(a7)
009034|move.w|d7, -(a7)
009036|jsr|$9490.l
00903C|addq.w|#$4, a7
00903E|move.w|d7, d0
009040|ext.l|d0
009042|move.l|d0, -(a7)
009044|jsr|$9532.l
00904A|addq.w|#$4, a7
00904C|movem.l|-$22(a6), d7
009052|unlk|a6
009054|rts|
009056|link.w|a6, #$fff0
00905A|movem.l|d5-d7/a5, (a7)
00905E|move.w|$8(a6), -(a7)
009062|jsr|$9436.l
009068|addq.w|#$2, a7
00906A|cmpi.w|#$43, d0
00906E|bne.w|$9144
009072|clr.w|d6
009074|move.b|$d7f3.l, d0
00907A|ext.w|d0
00907C|move.w|d0, d7
00907E|move.b|$d7f2.l, d0
009084|ext.w|d0
009086|ext.l|d0
009088|addi.l|#$d7f2, d0
00908E|movea.l|d0, a5
009090|subq.w|#$1, $e(a6)
009094|blt.w|$912c
009098|subq.w|#$1, d7
00909A|bge.b|$9108
00909C|moveq|#$51, d0
00909E|move.b|d0, $d7f2.l
0090A4|clr.b|$d7f3.l
0090AA|move.l|#$d7f2, -(a7)
0090B0|moveq|#$a, d0
0090B2|move.w|d0, -(a7)
0090B4|jsr|$96b4.l
0090BA|addq.w|#$6, a7
0090BC|move.w|d0, d7
0090BE|bge.b|$90c8
0090C0|move.w|d7, d0
0090C2|ext.l|d0
0090C4|bra.w|$9162
0090C8|moveq|#$a, d0
0090CA|move.w|d0, -(a7)
0090CC|moveq|#$2, d0
0090CE|move.w|d0, -(a7)
0090D0|moveq|#$3, d0
0090D2|move.w|d0, -(a7)
0090D4|jsr|$96c4.l
0090DA|addq.w|#$6, a7
0090DC|moveq|#$2, d0
0090DE|move.b|d0, $d7f2.l
0090E4|move.b|$d7f3.l, d0
0090EA|ext.w|d0
0090EC|move.w|d0, d7
0090EE|move.b|$d7f2.l, d0
0090F4|ext.w|d0
0090F6|ext.l|d0
0090F8|addi.l|#$d7f2, d0
0090FE|movea.l|d0, a5
009100|movea.w|d7, a0
009102|adda.l|a5, a0
009104|moveq|#$a, d0
009106|move.b|d0, (a0)
009108|move.b|(a5)+, d0
00910A|ext.w|d0
00910C|move.w|d0, d5
00910E|cmpi.w|#$1a, d5
009112|bne.b|$9118
009114|clr.w|d7
009116|bra.b|$912c
009118|movea.l|$a(a6), a0
00911C|addq.l|#$1, $a(a6)
009120|move.b|d5, (a0)
009122|addq.w|#$1, d6
009124|cmpi.w|#$a, d5
009128|bne.w|$9090
00912C|move.l|a5, d0
00912E|subi.l|#$d7f2, d0
009134|move.b|d0, $d7f2.l
00913A|move.b|d7, $d7f3.l
009140|move.w|d6, d0
009142|bra.b|$916c
009144|move.l|$a(a6), -(a7)
009148|move.w|$e(a6), d0
00914C|ext.l|d0
00914E|move.l|d0, -(a7)
009150|move.w|$8(a6), -(a7)
009154|moveq|#$3f, d0
009156|move.w|d0, -(a7)
009158|jsr|$96b4.l
00915E|lea.l|$c(a7), a7
009162|move.l|d0, -(a7)
009164|jsr|$9532.l
00916A|addq.w|#$4, a7
00916C|movem.l|-$10(a6), d5-d7/a5
009172|unlk|a6
009174|rts|
009176|link.w|a6, #$fff8
00917A|movem.l|d6-d7, (a7)
00917E|move.l|$8(a6), d7
009182|tst.l|d7
009184|bge.b|$918e
009186|move.l|#$ffffffff, d0
00918C|bra.b|$91c2
00918E|tst.l|d7
009190|bne.b|$919a
009192|move.l|$ffffff04.l, d0
009198|bra.b|$91c2
00919A|addq.l|#$1, d7
00919C|move.l|d7, d0
00919E|andi.w|#$fffe, d0
0091A2|move.l|d0, d7
0091A4|move.l|d7, -(a7)
0091A6|moveq|#$48, d0
0091A8|move.w|d0, -(a7)
0091AA|jsr|$96b4.l
0091B0|addq.w|#$6, a7
0091B2|move.l|d0, d6
0091B4|beq.b|$9186
0091B6|move.l|d7, d0
0091B8|add.l|d6, d0
0091BA|move.l|d0, $ffffff04.l
0091C0|move.l|d6, d0
0091C2|movem.l|-$8(a6), d6-d7
0091C8|unlk|a6
0091CA|rts|
0091CC|link.w|a6, #$0
0091D0|move.w|$8(a6), d0
0091D4|ext.l|d0
0091D6|move.l|d0, -(a7)
0091D8|jsr|$9176.l
0091DE|addq.w|#$4, a7
0091E0|unlk|a6
0091E2|rts|
0091E4|link.w|a6, #$fff8
0091E8|movem.l|d7/a5, (a7)
0091EC|movea.l|$8(a6), a5
0091F0|move.b|(a5)+, d0
0091F2|ext.w|d0
0091F4|ext.l|d0
0091F6|move.l|d0, d7
0091F8|cmpi.b|#$3a, (a5)
0091FC|beq.b|$9202
0091FE|clr.w|d0
009200|bra.b|$9262
009202|subi.l|#$61, d7
009208|move.l|d7, d0
00920A|cmpi.l|#$18, d0
009210|bcs.b|$9222
009212|addi.l|#$20, d7
009218|move.l|d7, d0
00921A|cmpi.l|#$18, d0
009220|bcc.b|$91fe
009222|move.w|d7, d0
009224|move.w|d0, $d84a.l
00922A|move.w|d7, d0
00922C|moveq|#$1, d1
00922E|lsl.l|d0, d1
009230|move.l|d1, d7
009232|tst.l|$d846.l
009238|bne.b|$925a
00923A|moveq|#$19, d0
00923C|move.w|d0, -(a7)
00923E|jsr|$96b4.l
009244|addq.w|#$2, a7
009246|move.w|d0, -(a7)
009248|moveq|#$e, d0
00924A|move.w|d0, -(a7)
00924C|jsr|$96b4.l
009252|addq.w|#$4, a7
009254|move.l|d0, $d846.l
00925A|move.l|d7, d0
00925C|and.l|$d846.l, d0
009262|movem.l|-$8(a6), d7/a5
009268|unlk|a6
00926A|rts|
00926C|link.w|a6, #$fff4
009270|movem.l|d6-d7/a5, (a7)
009274|movea.l|$c(a6), a5
009278|movea.l|#$d84c, a1
00927E|movea.l|a5, a0
009280|move.w|#$1e, d0
009284|bra.b|$928c
009286|move.b|(a1), (a0)
009288|addq.w|#$1, a0
00928A|addq.w|#$1, a1
00928C|dbra|d0, $9286
009290|move.l|#$d86a, -(a7)
009296|moveq|#$1a, d0
009298|move.w|d0, -(a7)
00929A|jsr|$96b4.l
0092A0|addq.w|#$6, a7
0092A2|clr.w|d6
0092A4|moveq|#$7f, d0
0092A6|move.w|d0, -(a7)
0092A8|move.l|$8(a6), -(a7)
0092AC|moveq|#$4e, d0
0092AE|move.w|d0, -(a7)
0092B0|jsr|$96b4.l
0092B6|addq.w|#$8, a7
0092B8|move.w|d0, d7
0092BA|bge.w|$9396
0092BE|tst.w|d6
0092C0|bne.b|$9328
0092C2|move.l|$8(a6), -(a7)
0092C6|jsr|$91e4.l
0092CC|addq.w|#$4, a7
0092CE|tst.w|d0
0092D0|bne.b|$92e6
0092D2|moveq|#$19, d0
0092D4|move.w|d0, -(a7)
0092D6|jsr|$96b4.l
0092DC|addq.w|#$2, a7
0092DE|move.w|d0, $d84a.l
0092E4|blt.b|$9328
0092E6|move.w|$d84a.l, -(a7)
0092EC|moveq|#$9, d0
0092EE|move.w|d0, -(a7)
0092F0|jsr|$96c4.l
0092F6|addq.w|#$4, a7
0092F8|tst.l|d0
0092FA|ble.b|$9328
0092FC|move.w|$d84a.l, d0
009302|addi.w|#$61, d0
009306|move.b|d0, $d422.l
00930C|move.w|#$ff, -(a7)
009310|move.l|#$d422, -(a7)
009316|moveq|#$4e, d0
009318|move.w|d0, -(a7)
00931A|jsr|$96b4.l
009320|addq.w|#$8, a7
009322|addq.w|#$1, d6
009324|bra.w|$92a4
009328|move.l|$8(a6), -(a7)
00932C|jsr|$91e4.l
009332|addq.w|#$4, a7
009334|tst.w|d0
009336|beq.b|$9348
009338|movea.l|$8(a6), a0
00933C|cmpi.b|#$5c, $2(a0)
009342|bne.b|$9348
009344|addq.l|#$2, $8(a6)
009348|movea.l|$8(a6), a0
00934C|cmpi.b|#$5c, (a0)
009350|beq.b|$935c
009352|movea.l|$8(a6), a0
009356|cmpi.b|#$2e, (a0)
00935A|bne.b|$9386
00935C|movea.l|$8(a6), a0
009360|tst.b|$1(a0)
009364|beq.b|$937c
009366|movea.l|$8(a6), a0
00936A|cmpi.b|#$2e, $1(a0)
009370|bne.b|$9386
009372|movea.l|$8(a6), a0
009376|tst.b|$2(a0)
00937A|bne.b|$9386
00937C|moveq|#$10, d0
00937E|move.w|d0, $4(a5)
009382|clr.w|d0
009384|bra.b|$93fc
009386|move.w|d7, d0
009388|ext.l|d0
00938A|move.l|d0, -(a7)
00938C|jsr|$9532.l
009392|addq.w|#$4, a7
009394|bra.b|$93fc
009396|move.b|$d87f.l, d0
00939C|ext.w|d0
00939E|move.w|d0, $4(a5)
0093A2|move.l|$d884.l, $e(a5)
0093AA|move.l|$d880.l, -(a7)
0093B0|jsr|$9554.l
0093B6|addq.w|#$4, a7
0093B8|move.l|d0, $1a(a5)
0093BC|move.l|d0, $16(a5)
0093C0|move.l|d0, $12(a5)
0093C4|move.b|$d87e.l, d1
0093CA|ext.w|d1
0093CC|andi.w|#$ff, d1
0093D0|move.b|$d87d.l, d0
0093D6|ext.w|d0
0093D8|lsl.w|#$8, d0
0093DA|add.w|d1, d0
0093DC|move.w|d0, (a5)
0093DE|move.b|$d87a.l, d1
0093E4|ext.w|d1
0093E6|andi.w|#$ff, d1
0093EA|move.b|$d879.l, d0
0093F0|ext.w|d0
0093F2|lsl.w|#$8, d0
0093F4|add.w|d1, d0
0093F6|move.w|d0, $2(a5)
0093FA|move.w|d7, d0
0093FC|movem.l|-$c(a6), d6-d7/a5
009402|unlk|a6
009404|rts|
009406|link.w|a6, #$0
00940A|move.l|$a(a6), -(a7)
00940E|move.w|$e(a6), d0
009412|ext.l|d0
009414|move.l|d0, -(a7)
009416|move.w|$8(a6), -(a7)
00941A|moveq|#$40, d0
00941C|move.w|d0, -(a7)
00941E|jsr|$96b4.l
009424|lea.l|$c(a7), a7
009428|move.l|d0, -(a7)
00942A|jsr|$9532.l
009430|addq.w|#$4, a7
009432|unlk|a6
009434|rts|
009436|link.w|a6, #$fff8
00943A|movem.l|d7/a5, (a7)
00943E|move.w|$8(a6), d7
009442|move.w|d7, d0
009444|addq.w|#$3, d0
009446|cmpi.w|#$2, d0
00944A|bhi.b|$9468
00944C|lsl.w|#$2, d0
00944E|movea.w|d0, a0
009450|adda.l|#$a66c, a0
009456|movea.l|(a0), a0
009458|jmp|(a0)
00945A|bra.b|$9486
00945C|moveq|#$50, d0
00945E|bra.b|$9486
009460|moveq|#$41, d0
009462|bra.b|$9486
009464|moveq|#$43, d0
009466|bra.b|$9486
009468|tst.w|d7
00946A|blt.b|$947a
00946C|movea.l|$d42a.l, a5
009472|subq.w|#$1, d7
009474|blt.b|$947e
009476|tst.b|(a5)+
009478|bne.b|$9472
00947A|moveq|#$ff, d0
00947C|bra.b|$9486
00947E|tst.b|(a5)
009480|beq.b|$947a
009482|move.b|(a5), d0
009484|ext.w|d0
009486|movem.l|-$8(a6), d7/a5
00948C|unlk|a6
00948E|rts|
009490|link.w|a6, #$fff8
009494|movem.l|d7/a5, (a7)
009498|move.w|$8(a6), d7
00949C|tst.w|d7
00949E|blt.b|$94ae
0094A0|movea.l|$d42a.l, a5
0094A6|subq.w|#$1, d7
0094A8|blt.b|$94b2
0094AA|tst.b|(a5)+
0094AC|bne.b|$94a6
0094AE|moveq|#$ff, d0
0094B0|bra.b|$94bc
0094B2|tst.b|(a5)
0094B4|beq.b|$94ae
0094B6|move.w|$a(a6), d0
0094BA|move.b|d0, (a5)
0094BC|movem.l|-$8(a6), d7/a5
0094C2|unlk|a6
0094C4|rts|
0094C6|link.w|a6, #$fff8
0094CA|movem.l|d7/a5, (a7)
0094CE|move.w|$8(a6), d7
0094D2|move.w|d7, d0
0094D4|addq.w|#$3, d0
0094D6|cmpi.w|#$2, d0
0094DA|bhi.b|$9526
0094DC|lsl.w|#$2, d0
0094DE|movea.w|d0, a0
0094E0|adda.l|#$a678, a0
0094E6|movea.l|(a0), a0
0094E8|jmp|(a0)
0094EA|movea.l|$d42a.l, a5
0094F0|move.b|(a5), d1
0094F2|ext.w|d1
0094F4|move.w|d7, d0
0094F6|cmp.w|d1, d0
0094F8|beq.b|$9506
0094FA|tst.b|(a5)
0094FC|bne.b|$9502
0094FE|moveq|#$dd, d0
009500|bra.b|$9528
009502|addq.l|#$1, a5
009504|bra.b|$94f0
009506|move.l|a5, d0
009508|sub.l|$d42a.l, d0
00950E|move.w|d0, -(a7)
009510|jsr|$8ec4.l
009516|addq.w|#$2, a7
009518|bra.b|$9528
00951A|moveq|#$43, d7
00951C|bra.b|$94ea
00951E|moveq|#$41, d7
009520|bra.b|$94ea
009522|moveq|#$50, d7
009524|bra.b|$94ea
009526|moveq|#$db, d0
009528|movem.l|-$8(a6), d7/a5
00952E|unlk|a6
009530|rts|
009532|link.w|a6, #$0
009536|tst.l|$8(a6)
00953A|bge.b|$954c
00953C|move.l|$8(a6), d0
009540|neg.l|d0
009542|move.w|d0, $a684.l
009548|moveq|#$ff, d0
00954A|bra.b|$9550
00954C|move.l|$8(a6), d0
009550|unlk|a6
009552|rts|
009554|link.w|a6, #$fff0
009558|movem.l|d3/d5-d7, (a7)
00955C|move.l|$8(a6), d0
009560|andi.l|#$ffff, d0
009566|move.w|d0, d7
009568|move.w|d7, d0
00956A|andi.w|#$fe00, d0
00956E|lsr.w|#$8, d0
009570|lsr.w|#$1, d0
009572|addi.w|#$a, d0
009576|move.w|d0, d6
009578|move.l|#$1e13380, -(a7)
00957E|clr.l|d0
009580|move.w|d6, d0
009582|move.l|d0, -(a7)
009584|jsr|$97f8.l
00958A|addq.w|#$8, a7
00958C|move.l|d0, d5
00958E|move.w|d7, d0
009590|andi.w|#$1e0, d0
009594|lsr.w|#$5, d0
009596|addi.w|#$ffff, d0
00959A|swap|d0
00959C|clr.w|d0
00959E|swap|d0
0095A0|lsl.l|#$2, d0
0095A2|movea.l|d0, a0
0095A4|adda.l|#$d44c, a0
0095AA|move.l|(a0), d0
0095AC|add.l|d0, d5
0095AE|move.l|#$15180, -(a7)
0095B4|addq.w|#$1, d6
0095B6|move.w|d6, d1
0095B8|lsr.w|#$2, d1
0095BA|move.w|d7, d0
0095BC|andi.w|#$1f, d0
0095C0|add.w|d1, d0
0095C2|addi.w|#$ffff, d0
0095C6|swap|d0
0095C8|clr.w|d0
0095CA|swap|d0
0095CC|move.l|d0, -(a7)
0095CE|jsr|$97f8.l
0095D4|addq.w|#$8, a7
0095D6|add.l|d0, d5
0095D8|addq.w|#$1, d6
0095DA|move.w|d6, d0
0095DC|andi.w|#$3, d0
0095E0|bne.b|$95f6
0095E2|move.w|d7, d0
0095E4|andi.w|#$1e0, d0
0095E8|lsr.w|#$5, d0
0095EA|cmpi.w|#$2, d0
0095EE|bls.b|$95f6
0095F0|addi.l|#$15180, d5
0095F6|move.l|$8(a6), d0
0095FA|asr.l|#$8, d0
0095FC|asr.l|#$8, d0
0095FE|andi.l|#$ffff, d0
009604|move.w|d0, d7
009606|move.w|d7, d0
009608|andi.w|#$1f, d0
00960C|lsl.w|#$1, d0
00960E|move.w|d7, d3
009610|andi.w|#$7e0, d3
009614|lsr.w|#$5, d3
009616|mulu.w|#$3c, d3
00961A|add.w|d0, d3
00961C|move.l|#$e10, -(a7)
009622|move.w|d7, d0
009624|andi.w|#$f800, d0
009628|lsr.w|#$8, d0
00962A|lsr.w|#$3, d0
00962C|swap|d0
00962E|clr.w|d0
009630|swap|d0
009632|move.l|d0, -(a7)
009634|jsr|$97f8.l
00963A|addq.w|#$8, a7
00963C|move.w|d3, -(a7)
00963E|clr.w|-(a7)
009640|add.l|(a7)+, d0
009642|add.l|d0, d5
009644|move.l|d5, d0
009646|movem.l|-$10(a6), d3/d5-d7
00964C|unlk|a6
00964E|rts|
009650|link.w|a6, #$fff8
009654|movem.l|d7/a5, (a7)
009658|pea.l|$8(a6)
00965C|jsr|$9c6a.l
009662|addq.w|#$4, a7
009664|movea.l|d0, a5
009666|move.w|(a5), d2
009668|asr.w|#$1, d2
00966A|move.w|$2(a5), d1
00966E|lsl.w|#$5, d1
009670|move.w|$4(a5), d0
009674|lsl.w|#$8, d0
009676|lsl.w|#$3, d0
009678|add.w|d1, d0
00967A|add.w|d2, d0
00967C|ext.l|d0
00967E|move.l|d0, d7
009680|moveq|#$10, d0
009682|move.l|d7, d1
009684|lsl.l|d0, d1
009686|move.l|d1, d7
009688|addq.w|#$1, $8(a5)
00968C|move.w|$8(a5), d1
009690|lsl.w|#$5, d1
009692|move.w|$a(a5), d0
009696|subi.w|#$50, d0
00969A|lsl.w|#$8, d0
00969C|lsl.w|#$1, d0
00969E|add.w|d1, d0
0096A0|add.w|$6(a5), d0
0096A4|ext.l|d0
0096A6|add.l|d0, d7
0096A8|move.l|d7, d0
0096AA|movem.l|-$8(a6), d7/a5
0096B0|unlk|a6
0096B2|rts|
0096B4|move.l|(a7)+, $d896.l
0096BA|trap|#$1
0096BC|movea.l|$d896.l, a0
0096C2|jmp|(a0)
0096C4|move.l|(a7)+, $d89a.l
0096CA|trap|#$d
0096CC|movea.l|$d89a.l, a0
0096D2|jmp|(a0)
0096D4|movea.l|$8(a7), a1
0096D8|bra.b|$96de
0096DA|lea.l|$8(a7), a1
0096DE|movem.l|d2-d3, -(a7)
0096E2|move.l|$c(a7), d1
0096E6|bpl.b|$96ea
0096E8|neg.l|d1
0096EA|move.l|(a1), d2
0096EC|bpl.b|$96f0
0096EE|neg.l|d2
0096F0|lea.l|$96fa(pc), a0
0096F4|jmp|$9784.l
0096FA|tst.b|$c(a7)
0096FE|bpl.b|$970c
009700|tst.l|d1
009702|beq.b|$9706
009704|addq.l|#$1, d0
009706|tst.b|(a1)
009708|bmi.b|$9712
00970A|bra.b|$9710
00970C|tst.b|(a1)
00970E|bpl.b|$9712
009710|neg.l|d0
009712|movem.l|(a7)+, d2-d3
009716|rts|
009718|movea.l|$8(a7), a0
00971C|move.l|(a0), d1
00971E|bra.b|$9724
009720|move.l|$8(a7), d1
009724|movem.l|d2-d4, -(a7)
009728|move.l|d1, d4
00972A|bpl.b|$972e
00972C|neg.l|d1
00972E|move.l|$10(a7), d2
009732|bpl.b|$9738
009734|neg.l|d2
009736|not.l|d4
009738|lea.l|$9742(pc), a0
00973C|jmp|$97ae.l
009742|tst.l|d4
009744|bpl.b|$9748
009746|neg.l|d0
009748|movem.l|(a7)+, d2-d4
00974C|rts|
00974E|movea.l|$8(a7), a1
009752|bra.b|$9758
009754|lea.l|$8(a7), a1
009758|movem.l|d2-d3, -(a7)
00975C|move.l|(a1), d2
00975E|bpl.b|$9762
009760|neg.l|d2
009762|move.l|$c(a7), d1
009766|lea.l|$9770(pc), a0
00976A|jmp|$9784.l
009770|move.l|d1, d0
009772|beq.b|$977e
009774|tst.b|$c(a7)
009778|bpl.b|$977e
00977A|sub.l|d0, d2
00977C|move.l|d2, d0
00977E|movem.l|(a7)+, d2-d3
009782|rts|
009784|moveq|#$ff, d0
009786|tst.l|d2
009788|bne.b|$9790
00978A|moveq|#$0, d0
00978C|jmp|(a0)
00978E|lsr.l|#$1, d0
009790|lsl.l|#$1, d2
009792|bcc.b|$978e
009794|roxr.l|#$1, d2
009796|cmp.l|d2, d1
009798|bcs.b|$97a2
00979A|sub.l|d2, d1
00979C|lsl.l|#$1, d0
00979E|bcc.b|$9794
0097A0|bra.b|$97aa
0097A2|ori.b|#$10, ccr
0097A6|roxl.l|#$1, d0
0097A8|bcc.b|$9794
0097AA|not.l|d0
0097AC|jmp|(a0)
0097AE|move.w|d1, d0
0097B0|mulu.w|d2, d0
0097B2|move.l|d1, d3
0097B4|swap|d3
0097B6|mulu.w|d2, d3
0097B8|swap|d3
0097BA|clr.w|d3
0097BC|add.l|d3, d0
0097BE|move.l|d2, d3
0097C0|swap|d3
0097C2|mulu.w|d1, d3
0097C4|swap|d3
0097C6|clr.w|d3
0097C8|add.l|d3, d0
0097CA|jmp|(a0)
0097CC|movea.l|$8(a7), a1
0097D0|bra.b|$97d6
0097D2|lea.l|$8(a7), a1
0097D6|movem.l|d2-d3, -(a7)
0097DA|move.l|$c(a7), d1
0097DE|move.l|(a1), d2
0097E0|lea.l|$97ea(pc), a0
0097E4|jmp|$9784.l
0097EA|movem.l|(a7)+, d2-d3
0097EE|rts|
0097F0|movea.l|$8(a7), a0
0097F4|move.l|(a0), d1
0097F6|bra.b|$97fc
0097F8|move.l|$8(a7), d1
0097FC|movem.l|d2-d3, -(a7)
009800|move.l|$c(a7), d2
009804|lea.l|$980e(pc), a0
009808|jmp|$97ae.l
00980E|movem.l|(a7)+, d2-d3
009812|rts|
009814|movea.l|$8(a7), a1
009818|bra.b|$981e
00981A|lea.l|$8(a7), a1
00981E|movem.l|d2-d3, -(a7)
009822|move.l|(a1), d2
009824|move.l|$c(a7), d1
009828|lea.l|$9832(pc), a0
00982C|jmp|$9784.l
009832|move.l|d1, d0
009834|movem.l|(a7)+, d2-d3
009838|rts|
00983A|link.w|a6, #$fff8
00983E|movem.l|a4-a5, (a7)
009842|move.w|$d548.l, d0
009848|addq.w|#$1, $d548.l
00984E|tst.w|d0
009850|bgt.w|$990a
009854|move.l|#$d54a, -(a7)
00985A|jsr|$9fb6.l
009860|addq.w|#$4, a7
009862|movea.l|d0, a5
009864|move.l|a5, d0
009866|beq.w|$990a
00986A|clr.l|$d47c.l
009870|movea.l|#$d480, a4
009876|tst.b|(a5)
009878|beq.b|$988c
00987A|cmpi.b|#$3a, (a5)
00987E|beq.b|$988c
009880|cmpa.l|#$d49f, a4
009886|bcc.b|$988c
009888|move.b|(a5)+, (a4)+
00988A|bra.b|$9876
00988C|clr.b|(a4)+
00988E|tst.b|(a5)
009890|beq.b|$9898
009892|cmpi.b|#$3a, (a5)+
009896|bne.b|$988e
009898|moveq|#$3c, d0
00989A|move.l|d0, -(a7)
00989C|move.l|a5, -(a7)
00989E|jsr|$a002.l
0098A4|addq.w|#$4, a7
0098A6|ext.l|d0
0098A8|move.l|d0, -(a7)
0098AA|jsr|$9720.l
0098B0|addq.w|#$8, a7
0098B2|move.l|d0, $d47c.l
0098B8|tst.b|(a5)
0098BA|beq.b|$98c2
0098BC|cmpi.b|#$3a, (a5)+
0098C0|bne.b|$98b8
0098C2|movea.l|#$d4a0, a4
0098C8|tst.b|(a5)
0098CA|beq.b|$98de
0098CC|cmpi.b|#$3a, (a5)
0098D0|beq.b|$98de
0098D2|cmpa.l|#$d4bf, a4
0098D8|bcc.b|$98de
0098DA|move.b|(a5)+, (a4)+
0098DC|bra.b|$98c8
0098DE|clr.b|(a4)+
0098E0|tst.b|(a5)
0098E2|beq.b|$98ea
0098E4|cmpi.b|#$3a, (a5)+
0098E8|bne.b|$98e0
0098EA|tst.b|$d4a0.l
0098F0|beq.b|$990a
0098F2|move.l|#$d4c0, -(a7)
0098F8|jsr|$9914.l
0098FE|addq.w|#$4, a7
009900|move.l|a5, -(a7)
009902|jsr|$9914.l
009908|addq.w|#$4, a7
00990A|movem.l|-$8(a6), a4-a5
009910|unlk|a6
009912|rts|
009914|link.w|a6, #$fffc
009918|movem.l|a5, (a7)
00991C|movea.l|$8(a6), a5
009920|tst.b|(a5)
009922|beq.b|$9976
009924|move.l|a5, -(a7)
009926|jsr|$a002.l
00992C|addq.w|#$4, a7
00992E|move.b|d0, $d4dc.l
009934|tst.b|(a5)
009936|beq.b|$993e
009938|cmpi.b|#$2e, (a5)+
00993C|bne.b|$9934
00993E|move.l|a5, -(a7)
009940|jsr|$a002.l
009946|addq.w|#$4, a7
009948|subq.w|#$1, d0
00994A|move.b|d0, $d4db.l
009950|tst.b|(a5)
009952|beq.b|$995a
009954|cmpi.b|#$2e, (a5)+
009958|bne.b|$9950
00995A|move.l|a5, -(a7)
00995C|jsr|$a002.l
009962|addq.w|#$4, a7
009964|subq.w|#$1, d0
009966|move.b|d0, $d4da.l
00996C|tst.b|(a5)
00996E|beq.b|$9976
009970|cmpi.b|#$3a, (a5)+
009974|bne.b|$996c
009976|tst.b|(a5)
009978|beq.b|$99cc
00997A|move.l|a5, -(a7)
00997C|jsr|$a002.l
009982|addq.w|#$4, a7
009984|move.b|d0, $d4e0.l
00998A|tst.b|(a5)
00998C|beq.b|$9994
00998E|cmpi.b|#$2e, (a5)+
009992|bne.b|$998a
009994|move.l|a5, -(a7)
009996|jsr|$a002.l
00999C|addq.w|#$4, a7
00999E|subq.w|#$1, d0
0099A0|move.b|d0, $d4df.l
0099A6|tst.b|(a5)
0099A8|beq.b|$99b0
0099AA|cmpi.b|#$2e, (a5)+
0099AE|bne.b|$99a6
0099B0|move.l|a5, -(a7)
0099B2|jsr|$a002.l
0099B8|addq.w|#$4, a7
0099BA|subq.w|#$1, d0
0099BC|move.b|d0, $d4de.l
0099C2|tst.b|(a5)
0099C4|beq.b|$99cc
0099C6|cmpi.b|#$3a, (a5)+
0099CA|bne.b|$99c2
0099CC|tst.b|(a5)
0099CE|beq.b|$99ea
0099D0|move.l|a5, -(a7)
0099D2|jsr|$a002.l
0099D8|addq.w|#$4, a7
0099DA|move.b|d0, $d4e2.l
0099E0|tst.b|(a5)
0099E2|beq.b|$99ea
0099E4|cmpi.b|#$3a, (a5)+
0099E8|bne.b|$99e0
0099EA|tst.b|(a5)
0099EC|beq.b|$9a02
0099EE|move.l|a5, -(a7)
0099F0|jsr|$a002.l
0099F6|addq.w|#$4, a7
0099F8|muls.w|#$3c, d0
0099FC|move.w|d0, $d546.l
009A02|movem.l|-$4(a6), a5
009A08|unlk|a6
009A0A|rts|
009A0C|link.w|a6, #$0
009A10|move.l|$8(a6), -(a7)
009A14|jsr|$9a2a.l
009A1A|addq.w|#$4, a7
009A1C|move.l|d0, -(a7)
009A1E|jsr|$9a9c.l
009A24|addq.w|#$4, a7
009A26|unlk|a6
009A28|rts|
009A2A|link.w|a6, #$fffc
009A2E|jsr|$983a.l
009A34|movea.l|$8(a6), a0
009A38|move.l|(a0), d0
009A3A|sub.l|$d47c.l, d0
009A40|move.l|d0, -$4(a6)
009A44|pea.l|-$4(a6)
009A48|jsr|$9c6a.l
009A4E|addq.w|#$4, a7
009A50|jsr|$9e6e.l
009A56|tst.w|d0
009A58|beq.b|$9a8c
009A5A|move.w|$d546.l, d1
009A60|ext.l|d1
009A62|movea.l|$8(a6), a0
009A66|move.l|(a0), d0
009A68|sub.l|$d47c.l, d0
009A6E|add.l|d1, d0
009A70|move.l|d0, -$4(a6)
009A74|pea.l|-$4(a6)
009A78|jsr|$9c6a.l
009A7E|addq.w|#$4, a7
009A80|move.w|$d546.l, $d8ae.l
009A8A|bra.b|$9a92
009A8C|clr.w|$d8ae.l
009A92|move.l|#$d89e, d0
009A98|unlk|a6
009A9A|rts|
009A9C|link.w|a6, #$fff4
009AA0|movem.l|d7/a4-a5, (a7)
009AA4|movea.l|#$d4e4, a5
009AAA|movea.l|$8(a6), a0
009AAE|move.w|$c(a0), d0
009AB2|move.w|d0, d7
009AB4|cmpi.w|#$7, d0
009AB8|bcs.b|$9abc
009ABA|clr.w|d7
009ABC|move.w|d7, d0
009ABE|mulu.w|#$3, d0
009AC2|swap|d0
009AC4|clr.w|d0
009AC6|swap|d0
009AC8|addi.l|#$d4fe, d0
009ACE|movea.l|d0, a4
009AD0|move.b|(a4)+, (a5)+
009AD2|move.b|(a4)+, (a5)+
009AD4|move.b|(a4)+, (a5)+
009AD6|moveq|#$20, d0
009AD8|move.b|d0, (a5)+
009ADA|movea.l|$8(a6), a0
009ADE|move.w|$8(a0), d0
009AE2|move.w|d0, d7
009AE4|cmpi.w|#$c, d0
009AE8|bcs.b|$9aec
009AEA|clr.w|d7
009AEC|move.w|d7, d0
009AEE|mulu.w|#$3, d0
009AF2|swap|d0
009AF4|clr.w|d0
009AF6|swap|d0
009AF8|addi.l|#$d514, d0
009AFE|movea.l|d0, a4
009B00|move.b|(a4)+, (a5)+
009B02|move.b|(a4)+, (a5)+
009B04|move.b|(a4)+, (a5)+
009B06|moveq|#$20, d0
009B08|move.b|d0, (a5)+
009B0A|movea.l|$8(a6), a0
009B0E|move.w|$6(a0), d0
009B12|move.w|d0, d7
009B14|cmpi.w|#$a, d0
009B18|bcs.b|$9b2c
009B1A|move.w|d7, d0
009B1C|andi.l|#$ffff, d0
009B22|divu.w|#$a, d0
009B26|addi.w|#$30, d0
009B2A|bra.b|$9b2e
009B2C|moveq|#$20, d0
009B2E|move.b|d0, (a5)+
009B30|move.w|d7, d0
009B32|andi.l|#$ffff, d0
009B38|divu.w|#$a, d0
009B3C|swap|d0
009B3E|addi.w|#$30, d0
009B42|move.b|d0, (a5)+
009B44|moveq|#$20, d0
009B46|move.b|d0, (a5)+
009B48|movea.l|$8(a6), a0
009B4C|move.w|$4(a0), d0
009B50|move.w|d0, d7
009B52|andi.l|#$ffff, d0
009B58|divu.w|#$a, d0
009B5C|addi.w|#$30, d0
009B60|move.b|d0, (a5)+
009B62|move.w|d7, d0
009B64|andi.l|#$ffff, d0
009B6A|divu.w|#$a, d0
009B6E|swap|d0
009B70|addi.w|#$30, d0
009B74|move.b|d0, (a5)+
009B76|moveq|#$3a, d0
009B78|move.b|d0, (a5)+
009B7A|movea.l|$8(a6), a0
009B7E|move.w|$2(a0), d0
009B82|move.w|d0, d7
009B84|andi.l|#$ffff, d0
009B8A|divu.w|#$a, d0
009B8E|addi.w|#$30, d0
009B92|move.b|d0, (a5)+
009B94|move.w|d7, d0
009B96|andi.l|#$ffff, d0
009B9C|divu.w|#$a, d0
009BA0|swap|d0
009BA2|addi.w|#$30, d0
009BA6|move.b|d0, (a5)+
009BA8|moveq|#$3a, d0
009BAA|move.b|d0, (a5)+
009BAC|movea.l|$8(a6), a0
009BB0|move.w|(a0), d0
009BB2|move.w|d0, d7
009BB4|andi.l|#$ffff, d0
009BBA|divu.w|#$a, d0
009BBE|addi.w|#$30, d0
009BC2|move.b|d0, (a5)+
009BC4|move.w|d7, d0
009BC6|andi.l|#$ffff, d0
009BCC|divu.w|#$a, d0
009BD0|swap|d0
009BD2|addi.w|#$30, d0
009BD6|move.b|d0, (a5)+
009BD8|moveq|#$20, d0
009BDA|move.b|d0, (a5)+
009BDC|movea.l|$8(a6), a0
009BE0|move.w|$a(a0), d0
009BE4|addi.w|#$76c, d0
009BE8|move.w|d0, d7
009BEA|move.w|d7, d0
009BEC|andi.l|#$ffff, d0
009BF2|divu.w|#$3e8, d0
009BF6|addi.w|#$30, d0
009BFA|move.b|d0, (a5)+
009BFC|move.w|d7, d0
009BFE|andi.l|#$ffff, d0
009C04|divu.w|#$3e8, d0
009C08|swap|d0
009C0A|move.w|d0, d7
009C0C|move.w|d7, d0
009C0E|andi.l|#$ffff, d0
009C14|divu.w|#$64, d0
009C18|addi.w|#$30, d0
009C1C|move.b|d0, (a5)+
009C1E|move.w|d7, d0
009C20|andi.l|#$ffff, d0
009C26|divu.w|#$64, d0
009C2A|swap|d0
009C2C|move.w|d0, d7
009C2E|move.w|d7, d0
009C30|andi.l|#$ffff, d0
009C36|divu.w|#$a, d0
009C3A|addi.w|#$30, d0
009C3E|move.b|d0, (a5)+
009C40|move.w|d7, d0
009C42|andi.l|#$ffff, d0
009C48|divu.w|#$a, d0
009C4C|swap|d0
009C4E|addi.w|#$30, d0
009C52|move.b|d0, (a5)+
009C54|moveq|#$a, d0
009C56|move.b|d0, (a5)+
009C58|clr.b|(a5)+
009C5A|move.l|#$d4e4, d0
009C60|movem.l|-$c(a6), d7/a4-a5
009C66|unlk|a6
009C68|rts|
009C6A|link.w|a6, #$ffec
009C6E|movem.l|a5, (a7)
009C72|movea.l|$8(a6), a0
009C76|move.l|(a0), d0
009C78|move.l|d0, -$4(a6)
009C7C|bge.b|$9c82
009C7E|clr.l|-$4(a6)
009C82|move.l|#$15180, -(a7)
009C88|move.l|-$4(a6), -(a7)
009C8C|jsr|$96da.l
009C92|addq.w|#$8, a7
009C94|move.w|d0, -$6(a6)
009C98|move.l|#$15180, -(a7)
009C9E|move.l|-$4(a6), -(a7)
009CA2|jsr|$9754.l
009CA8|addq.w|#$8, a7
009CAA|move.l|d0, -$a(a6)
009CAE|move.l|#$e10, -(a7)
009CB4|move.l|-$a(a6), -(a7)
009CB8|jsr|$96da.l
009CBE|addq.w|#$8, a7
009CC0|move.w|d0, $d8a2.l
009CC6|move.l|#$e10, -(a7)
009CCC|move.l|-$a(a6), -(a7)
009CD0|jsr|$9754.l
009CD6|addq.w|#$8, a7
009CD8|move.l|d0, -$a(a6)
009CDC|moveq|#$3c, d0
009CDE|move.l|d0, -(a7)
009CE0|move.l|-$a(a6), -(a7)
009CE4|jsr|$96da.l
009CEA|addq.w|#$8, a7
009CEC|move.w|d0, $d8a0.l
009CF2|moveq|#$3c, d0
009CF4|move.l|d0, -(a7)
009CF6|move.l|-$a(a6), -(a7)
009CFA|jsr|$9754.l
009D00|addq.w|#$8, a7
009D02|move.w|d0, $d89e.l
009D08|move.w|-$6(a6), d0
009D0C|addq.w|#$4, d0
009D0E|andi.l|#$ffff, d0
009D14|divu.w|#$7, d0
009D18|swap|d0
009D1A|move.w|d0, -$10(a6)
009D1E|move.w|#$7b2, -$c(a6)
009D24|move.w|-$c(a6), -(a7)
009D28|jsr|$9de4.l
009D2E|addq.w|#$2, a7
009D30|tst.w|d0
009D32|beq.b|$9d3a
009D34|move.w|#$16e, d0
009D38|bra.b|$9d3e
009D3A|move.w|#$16d, d0
009D3E|move.w|d0, -$e(a6)
009D42|move.w|-$6(a6), d0
009D46|cmp.w|-$e(a6), d0
009D4A|bcs.b|$9d5a
009D4C|addq.w|#$1, -$c(a6)
009D50|move.w|-$e(a6), d0
009D54|sub.w|d0, -$6(a6)
009D58|bra.b|$9d24
009D5A|move.w|-$c(a6), d0
009D5E|subi.w|#$76c, d0
009D62|move.w|d0, $d8a8.l
009D68|move.w|-$6(a6), $d8ac.l
009D70|move.w|-$10(a6), $d8aa.l
009D78|move.w|-$c(a6), -(a7)
009D7C|jsr|$9de4.l
009D82|addq.w|#$2, a7
009D84|tst.w|d0
009D86|beq.b|$9d8c
009D88|moveq|#$1d, d0
009D8A|bra.b|$9d8e
009D8C|moveq|#$1c, d0
009D8E|move.b|d0, $d53b.l
009D94|movea.l|#$d53a, a5
009D9A|cmpa.l|#$d546, a5
009DA0|bcc.b|$9dba
009DA2|move.b|(a5), d1
009DA4|ext.w|d1
009DA6|move.w|-$6(a6), d0
009DAA|cmp.w|d1, d0
009DAC|bcs.b|$9dba
009DAE|move.b|(a5), d0
009DB0|ext.w|d0
009DB2|sub.w|d0, -$6(a6)
009DB6|addq.l|#$1, a5
009DB8|bra.b|$9d9a
009DBA|move.l|a5, d0
009DBC|subi.l|#$d53a, d0
009DC2|move.w|d0, $d8a6.l
009DC8|move.w|-$6(a6), d0
009DCC|addq.w|#$1, d0
009DCE|move.w|d0, $d8a4.l
009DD4|move.l|#$d89e, d0
009DDA|movem.l|-$14(a6), a5
009DE0|unlk|a6
009DE2|rts|
009DE4|link.w|a6, #$fffc
009DE8|movem.l|d7, (a7)
009DEC|move.w|$8(a6), d7
009DF0|move.w|d7, d0
009DF2|ext.l|d0
009DF4|divs.w|#$fa0, d0
009DF8|swap|d0
009DFA|tst.w|d0
009DFC|beq.b|$9e2c
009DFE|move.w|d7, d0
009E00|ext.l|d0
009E02|divs.w|#$190, d0
009E06|swap|d0
009E08|tst.w|d0
009E0A|beq.b|$9e28
009E0C|move.w|d7, d0
009E0E|ext.l|d0
009E10|divs.w|#$64, d0
009E14|swap|d0
009E16|tst.w|d0
009E18|beq.b|$9e2c
009E1A|move.w|d7, d0
009E1C|ext.l|d0
009E1E|divs.w|#$4, d0
009E22|swap|d0
009E24|tst.w|d0
009E26|bne.b|$9e2c
009E28|moveq|#$1, d0
009E2A|bra.b|$9e2e
009E2C|clr.w|d0
009E2E|movem.l|-$4(a6), d7
009E34|unlk|a6
009E36|rts|
009E38|link.w|a6, #$0
009E3C|cmpi.w|#$1, $8(a6)
009E42|bne.b|$9e5c
009E44|move.w|$a(a6), -(a7)
009E48|jsr|$9de4.l
009E4E|addq.w|#$2, a7
009E50|tst.w|d0
009E52|beq.b|$9e58
009E54|moveq|#$1d, d0
009E56|bra.b|$9e6a
009E58|moveq|#$1c, d0
009E5A|bra.b|$9e6a
009E5C|movea.w|$8(a6), a0
009E60|adda.l|#$d53a, a0
009E66|move.b|(a0), d0
009E68|ext.w|d0
009E6A|unlk|a6
009E6C|rts|
009E6E|link.w|a6, #$fffc
009E72|movem.l|d7, (a7)
009E76|tst.b|$d4a0.l
009E7C|beq.w|$9f36
009E80|move.b|$d4da.l, d1
009E86|ext.w|d1
009E88|move.w|$d8a6.l, d0
009E8E|cmp.w|d1, d0
009E90|blt.w|$9f36
009E94|move.b|$d4da.l, d1
009E9A|ext.w|d1
009E9C|move.w|$d8a6.l, d0
009EA2|cmp.w|d1, d0
009EA4|bne.b|$9ede
009EA6|move.l|#$d4da, -(a7)
009EAC|jsr|$9f42.l
009EB2|addq.w|#$4, a7
009EB4|move.w|d0, d7
009EB6|cmp.w|$d8a4.l, d7
009EBC|beq.b|$9eca
009EBE|cmp.w|$d8a4.l, d7
009EC4|bge.b|$9f36
009EC6|moveq|#$1, d0
009EC8|bra.b|$9f38
009ECA|move.b|$d4e2.l, d1
009ED0|ext.w|d1
009ED2|move.w|$d8a2.l, d0
009ED8|cmp.w|d1, d0
009EDA|blt.b|$9f36
009EDC|bra.b|$9ec6
009EDE|move.b|$d4de.l, d1
009EE4|ext.w|d1
009EE6|move.w|$d8a6.l, d0
009EEC|cmp.w|d1, d0
009EEE|blt.b|$9ec6
009EF0|move.b|$d4de.l, d1
009EF6|ext.w|d1
009EF8|move.w|$d8a6.l, d0
009EFE|cmp.w|d1, d0
009F00|bne.b|$9f36
009F02|move.l|#$d4de, -(a7)
009F08|jsr|$9f42.l
009F0E|addq.w|#$4, a7
009F10|move.w|d0, d7
009F12|cmp.w|$d8a4.l, d7
009F18|beq.b|$9f24
009F1A|cmp.w|$d8a4.l, d7
009F20|ble.b|$9f36
009F22|bra.b|$9ec6
009F24|move.b|$d4e2.l, d0
009F2A|ext.w|d0
009F2C|subq.w|#$1, d0
009F2E|cmp.w|$d8a2.l, d0
009F34|bgt.b|$9ec6
009F36|clr.w|d0
009F38|movem.l|-$4(a6), d7
009F3E|unlk|a6
009F40|rts|
009F42|link.w|a6, #$fff4
009F46|movem.l|d6-d7/a5, (a7)
009F4A|movea.l|$8(a6), a5
009F4E|move.b|$2(a5), d0
009F52|ext.w|d0
009F54|move.w|d0, d6
009F56|bne.b|$9f60
009F58|move.b|$1(a5), d0
009F5C|ext.w|d0
009F5E|bra.b|$9fac
009F60|move.b|$1(a5), d1
009F64|ext.w|d1
009F66|move.w|$d8a4.l, d0
009F6C|sub.w|$d8aa.l, d0
009F72|add.w|d1, d0
009F74|move.w|d0, d7
009F76|tst.w|d6
009F78|ble.b|$9f8a
009F7A|tst.w|d7
009F7C|ble.b|$9f82
009F7E|subq.w|#$7, d7
009F80|bra.b|$9f7a
009F82|addq.w|#$7, d7
009F84|subq.w|#$1, d6
009F86|bgt.b|$9f82
009F88|bra.b|$9faa
009F8A|movea.w|$d8a6.l, a0
009F90|adda.l|#$d53a, a0
009F96|move.b|(a0), d1
009F98|ext.w|d1
009F9A|move.w|d7, d0
009F9C|cmp.w|d1, d0
009F9E|bge.b|$9fa4
009FA0|addq.w|#$7, d7
009FA2|bra.b|$9f8a
009FA4|subq.w|#$7, d7
009FA6|addq.w|#$1, d6
009FA8|blt.b|$9fa4
009FAA|move.w|d7, d0
009FAC|movem.l|-$c(a6), d6-d7/a5
009FB2|unlk|a6
009FB4|rts|
009FB6|link.w|a6, #$fff4
009FBA|movem.l|a3-a5, (a7)
009FBE|movea.l|$a686.l, a3
009FC4|move.l|a3, d0
009FC6|beq.b|$9ff6
009FC8|movea.l|(a3)+, a5
009FCA|move.l|a5, d0
009FCC|beq.b|$9ff6
009FCE|movea.l|$8(a6), a4
009FD2|move.b|(a5)+, d1
009FD4|ext.w|d1
009FD6|move.b|(a4), d0
009FD8|ext.w|d0
009FDA|cmp.w|d1, d0
009FDC|bne.b|$9fe6
009FDE|tst.b|(a4)
009FE0|beq.b|$9fe6
009FE2|addq.l|#$1, a4
009FE4|bra.b|$9fd2
009FE6|tst.b|(a4)
009FE8|bne.b|$9fc8
009FEA|cmpi.b|#$3d, -$1(a5)
009FF0|bne.b|$9fc8
009FF2|move.l|a5, d0
009FF4|bra.b|$9ff8
009FF6|clr.l|d0
009FF8|movem.l|-$c(a6), a3-a5
009FFE|unlk|a6
00A000|rts|
00A002|link.w|a6, #$fff0
00A006|movem.l|d5-d7/a5, (a7)
00A00A|movea.l|$8(a6), a5
00A00E|clr.w|d5
00A010|clr.w|d7
00A012|move.b|(a5), d0
00A014|ext.w|d0
00A016|move.w|d0, d6
00A018|cmpi.w|#$20, d0
00A01C|beq.b|$a024
00A01E|cmpi.w|#$9, d6
00A022|bne.b|$a028
00A024|addq.l|#$1, a5
00A026|bra.b|$a012
00A028|cmpi.w|#$2d, d6
00A02C|bne.b|$a032
00A02E|moveq|#$1, d5
00A030|bra.b|$a038
00A032|cmpi.w|#$2b, d6
00A036|bne.b|$a03a
00A038|addq.l|#$1, a5
00A03A|move.b|(a5)+, d0
00A03C|ext.w|d0
00A03E|move.w|d0, d6
00A040|cmpi.w|#$30, d0
00A044|blt.b|$a05e
00A046|cmpi.w|#$39, d6
00A04A|bgt.b|$a05e
00A04C|move.w|d6, d1
00A04E|subi.w|#$30, d1
00A052|move.w|d7, d0
00A054|muls.w|#$a, d0
00A058|sub.w|d1, d0
00A05A|move.w|d0, d7
00A05C|bra.b|$a03a
00A05E|tst.w|d5
00A060|bne.b|$a068
00A062|move.w|d7, d0
00A064|neg.w|d0
00A066|move.w|d0, d7
00A068|move.w|d7, d0
00A06A|movem.l|-$10(a6), d5-d7/a5
00A070|unlk|a6
00A072|rts|