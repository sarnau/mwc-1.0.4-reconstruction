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
000046|move.l|a3, $9dfc.l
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
000068|move.l|#$9e4e, (a1)+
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
00009A|adda.l|$9e54.l, a1
0000A0|move.l|d1, $9e54.l
0000A6|movea.l|a1, a7
0000A8|move.l|a1, $4(a5)
0000AC|move.l|a5, -(a7)
0000AE|move.l|a0, $8742.l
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
0000DA|jsr|$7306.l
0000E0|moveq|#$2, d0
0000E2|move.w|d0, (a7)
0000E4|clr.w|-(a7)
0000E6|jsr|$7306.l
0000EC|move.w|d0, (a7)
0000EE|jsr|$735e.l
0000F4|addq.w|#$4, a7
0000F6|suba.w|a6, a6
0000F8|jsr|$1596.l
0000FE|adda.w|#$a, a7
000102|move.w|d0, -(a7)
000104|jsr|$7162.l
00010A|move.w|#$4c, -(a7)
00010E|trap|#$1
000110|link.w|a6, #$ffe8
000114|movem.l|d3-d7/a5, (a7)
000118|movea.l|$8(a6), a5
00011C|move.l|a5, d0
00011E|beq.b|$13a
000120|movea.l|a5, a1
000122|movea.l|#$9e58, a0
000128|move.w|#$30, d0
00012C|bra.b|$134
00012E|move.b|(a1), (a0)
000130|addq.w|#$1, a0
000132|addq.w|#$1, a1
000134|dbra|d0, $12e
000138|bra.b|$140
00013A|movea.l|#$9e58, a5
000140|clr.l|d6
000142|move.w|$6(a5), d0
000146|ext.l|d0
000148|move.l|d0, d7
00014A|move.w|$2(a5), d0
00014E|andi.w|#$100, d0
000152|beq.b|$156
000154|moveq|#$1c, d7
000156|move.l|$8(a5), d0
00015A|add.l|$c(a5), d0
00015E|move.l|d0, d5
000160|move.l|$10(a5), d4
000164|move.l|$14(a5), d0
000168|add.l|$18(a5), d0
00016C|move.l|d0, d3
00016E|clr.l|$a082.l
000174|clr.w|-(a7)
000176|move.l|#$48c6, -(a7)
00017C|move.l|#$4874, -(a7)
000182|move.l|d7, -(a7)
000184|move.l|d5, -(a7)
000186|move.l|d6, -(a7)
000188|clr.l|-(a7)
00018A|jsr|$1d86.l
000190|lea.l|$1a(a7), a7
000194|move.l|d0, $a086.l
00019A|clr.w|-(a7)
00019C|move.l|#$48c6, -(a7)
0001A2|move.l|#$4874, -(a7)
0001A8|move.l|d5, d0
0001AA|add.l|d7, d0
0001AC|move.l|d0, -(a7)
0001AE|move.l|d3, -(a7)
0001B0|move.l|d5, d1
0001B2|add.l|d6, d1
0001B4|move.l|d4, d0
0001B6|add.l|d1, d0
0001B8|move.l|d0, -(a7)
0001BA|move.l|$a086.l, -(a7)
0001C0|jsr|$1d86.l
0001C6|lea.l|$1a(a7), a7
0001CA|move.l|d0, $a086.l
0001D0|move.l|$a086.l, $a08a.l
0001DA|jsr|$264.l
0001E0|movem.l|-$18(a6), d3-d7/a5
0001E6|unlk|a6
0001E8|rts|
0001EA|link.w|a6, #$ffe6
0001EE|movem.l|d7, (a7)
0001F2|moveq|#$1, d0
0001F4|move.w|d0, -(a7)
0001F6|move.l|#$b40, -(a7)
0001FC|move.l|#$af6, -(a7)
000202|clr.l|-(a7)
000204|move.l|#$7fffffff, -(a7)
00020A|clr.l|-(a7)
00020C|clr.l|-(a7)
00020E|jsr|$1d86.l
000214|lea.l|$1a(a7), a7
000218|move.l|d0, $a08e.l
00021E|move.l|$a08e.l, d0
000224|move.l|d0, $a086.l
00022A|move.l|d0, $a08a.l
000230|jsr|$264.l
000236|movem.l|-$1a(a6), d7
00023C|unlk|a6
00023E|rts|
000240|link.w|a6, #$0
000244|move.l|$8(a6), -(a7)
000248|jsr|$1ea.l
00024E|addq.w|#$4, a7
000250|unlk|a6
000252|rts|
000254|link.w|a6, #$0
000258|moveq|#$1, d0
00025A|move.w|d0, $a276.l
000260|unlk|a6
000262|rts|
000264|link.w|a6, #$ff94
000268|moveq|#$6c, d0
00026A|move.w|d0, -(a7)
00026C|pea.l|-$6c(a6)
000270|move.l|#$380, -(a7)
000276|moveq|#$2, d0
000278|move.w|d0, -(a7)
00027A|jsr|$af6.l
000280|lea.l|$c(a7), a7
000284|move.l|-$68(a6), $9eb8.l
00028C|move.l|-$64(a6), $9ebc.l
000294|move.l|-$60(a6), $9ec0.l
00029C|move.l|-$5c(a6), $9ec4.l
0002A4|move.l|-$58(a6), $9ec8.l
0002AC|move.l|-$54(a6), $9ecc.l
0002B4|move.l|-$50(a6), $9ed0.l
0002BC|move.l|-$4c(a6), $9ed4.l
0002C4|move.l|-$48(a6), $9eb0.l
0002CC|move.l|-$44(a6), $9ed8.l
0002D4|move.l|-$40(a6), $9edc.l
0002DC|move.l|-$3c(a6), $9ee0.l
0002E4|move.l|-$38(a6), $9ee4.l
0002EC|move.l|-$34(a6), $9ee8.l
0002F4|move.l|-$30(a6), $9eec.l
0002FC|move.l|-$24(a6), $9eb4.l
000304|move.b|-$28(a6), $9ea6.l
00030C|move.l|-$2c(a6), $9ea2.l
000314|move.b|$9ea6.l, d0
00031A|ext.w|d0
00031C|cmpi.w|#$2, d0
000320|beq.b|$330
000322|move.b|$9ea6.l, d0
000328|ext.w|d0
00032A|cmpi.w|#$3, d0
00032E|bne.b|$35a
000330|move.w|-$18(a6), $9eae.l
000338|move.l|-$16(a6), $9eaa.l
000340|move.l|-$1e(a6), $9e9c.l
000348|move.w|-$20(a6), $9ea0.l
000350|move.w|-$1a(a6), $9e9a.l
000358|bra.b|$36a
00035A|move.l|-$1e(a6), $9eaa.l
000362|move.w|-$20(a6), $9eae.l
00036A|moveq|#$1, d0
00036C|move.w|d0, $a276.l
000372|unlk|a6
000374|rts|
000376|link.w|a6, #$fff4
00037A|movem.l|d6-d7/a5, (a7)
00037E|tst.w|$a276.l
000384|beq.w|$458
000388|movea.l|$8(a6), a5
00038C|move.b|(a5)+, d0
00038E|ext.w|d0
000390|move.w|d0, d7
000392|cmpi.w|#$70, d7
000396|bne.b|$3c0
000398|cmpi.b|#$63, (a5)
00039C|bne.b|$3c0
00039E|tst.b|$1(a5)
0003A2|bne.b|$3c0
0003A4|movea.l|$8(a6), a0
0003A8|move.l|#$9eaa, $12(a0)
0003B0|movea.l|$8(a6), a0
0003B4|moveq|#$b, d0
0003B6|move.w|d0, $10(a0)
0003BA|moveq|#$1, d0
0003BC|bra.w|$45a
0003C0|cmpi.w|#$73, d7
0003C4|bne.b|$3e0
0003C6|cmpi.b|#$70, (a5)
0003CA|bne.b|$3e0
0003CC|tst.b|$1(a5)
0003D0|bne.b|$3e0
0003D2|movea.l|$8(a6), a0
0003D6|move.l|#$9eb4, $12(a0)
0003DE|bra.b|$3b0
0003E0|cmpi.w|#$73, d7
0003E4|bne.b|$400
0003E6|cmpi.b|#$72, (a5)
0003EA|bne.b|$400
0003EC|tst.b|$1(a5)
0003F0|bne.b|$400
0003F2|movea.l|$8(a6), a0
0003F6|move.l|#$9eae, $12(a0)
0003FE|bra.b|$3b0
000400|cmpi.w|#$64, d7
000404|beq.b|$40c
000406|cmpi.w|#$61, d7
00040A|bne.b|$458
00040C|move.b|(a5)+, d0
00040E|ext.w|d0
000410|subi.w|#$30, d0
000414|move.w|d0, d6
000416|tst.w|d6
000418|blt.b|$458
00041A|cmpi.w|#$7, d6
00041E|bgt.b|$458
000420|tst.b|(a5)
000422|bne.b|$458
000424|cmpi.w|#$61, d7
000428|bne.b|$432
00042A|move.w|d6, d0
00042C|addq.w|#$8, d0
00042E|movea.w|d0, a0
000430|bra.b|$434
000432|movea.w|d6, a0
000434|adda.l|#$8746, a0
00043A|move.b|(a0), d0
00043C|ext.w|d0
00043E|move.w|d0, d6
000440|move.w|d6, d0
000442|ext.l|d0
000444|lsl.l|#$2, d0
000446|addi.l|#$9eb0, d0
00044C|movea.l|$8(a6), a0
000450|move.l|d0, $12(a0)
000454|bra.w|$3b0
000458|clr.w|d0
00045A|movem.l|-$c(a6), d6-d7/a5
000460|unlk|a6
000462|rts|
000464|link.w|a6, #$0
000468|move.l|$9eaa.l, d0
00046E|unlk|a6
000470|rts|
000472|link.w|a6, #$0
000476|move.l|$8(a6), $9eaa.l
00047E|unlk|a6
000480|rts|
000482|link.w|a6, #$0
000486|move.l|$9eec.l, d0
00048C|unlk|a6
00048E|rts|
000490|link.w|a6, #$fffc
000494|movem.l|d7, (a7)
000498|move.w|$9eae.l, -(a7)
00049E|move.l|$9eaa.l, -(a7)
0004A4|move.l|#$8756, -(a7)
0004AA|jsr|$4a46.l
0004B0|lea.l|$a(a7), a7
0004B4|move.l|$9ea2.l, -(a7)
0004BA|move.b|$9ea6.l, d0
0004C0|ext.w|d0
0004C2|move.w|d0, -(a7)
0004C4|move.l|#$876b, -(a7)
0004CA|jsr|$4a46.l
0004D0|lea.l|$a(a7), a7
0004D4|move.b|$9ea6.l, d0
0004DA|ext.w|d0
0004DC|cmpi.w|#$2, d0
0004E0|beq.b|$4f0
0004E2|move.b|$9ea6.l, d0
0004E8|ext.w|d0
0004EA|cmpi.w|#$3, d0
0004EE|bne.b|$512
0004F0|move.w|$9e9a.l, -(a7)
0004F6|move.l|$9e9c.l, -(a7)
0004FC|move.w|$9ea0.l, -(a7)
000502|move.l|#$8781, -(a7)
000508|jsr|$4a46.l
00050E|lea.l|$c(a7), a7
000512|move.l|#$9d72, -(a7)
000518|moveq|#$a, d0
00051A|move.w|d0, -(a7)
00051C|jsr|$66dc.l
000522|addq.w|#$6, a7
000524|move.l|#$879c, -(a7)
00052A|jsr|$4a46.l
000530|addq.w|#$4, a7
000532|clr.w|d7
000534|cmpi.w|#$7, d7
000538|bgt.b|$566
00053A|movea.w|d7, a0
00053C|adda.l|#$8746, a0
000542|move.b|(a0), d0
000544|ext.w|d0
000546|ext.l|d0
000548|lsl.l|#$2, d0
00054A|movea.l|d0, a0
00054C|adda.l|#$9eb0, a0
000552|move.l|(a0), -(a7)
000554|move.l|#$879f, -(a7)
00055A|jsr|$4a46.l
000560|addq.w|#$8, a7
000562|addq.w|#$1, d7
000564|bra.b|$534
000566|move.l|#$87a6, -(a7)
00056C|jsr|$4a46.l
000572|addq.w|#$4, a7
000574|moveq|#$8, d7
000576|cmpi.w|#$f, d7
00057A|bgt.b|$5a8
00057C|movea.w|d7, a0
00057E|adda.l|#$8746, a0
000584|move.b|(a0), d0
000586|ext.w|d0
000588|ext.l|d0
00058A|lsl.l|#$2, d0
00058C|movea.l|d0, a0
00058E|adda.l|#$9eb0, a0
000594|move.l|(a0), -(a7)
000596|move.l|#$87aa, -(a7)
00059C|jsr|$4a46.l
0005A2|addq.w|#$8, a7
0005A4|addq.w|#$1, d7
0005A6|bra.b|$576
0005A8|move.l|#$9d72, -(a7)
0005AE|moveq|#$a, d0
0005B0|move.w|d0, -(a7)
0005B2|jsr|$66dc.l
0005B8|addq.w|#$6, a7
0005BA|movem.l|-$4(a6), d7
0005C0|unlk|a6
0005C2|rts|
0005C4|link.w|a6, #$ffc8
0005C8|movem.l|d6-d7, (a7)
0005CC|moveq|#$1, d0
0005CE|move.l|d0, -$8(a6)
0005D2|move.l|#$87b1, -(a7)
0005D8|pea.l|-$30(a6)
0005DC|jsr|$60be.l
0005E2|addq.w|#$8, a7
0005E4|pea.l|-$30(a6)
0005E8|jsr|$466e.l
0005EE|addq.w|#$4, a7
0005F0|tst.w|d0
0005F2|beq.b|$5fa
0005F4|move.l|-$1e(a6), -$8(a6)
0005FA|move.l|$9eaa.l, d0
000600|move.l|d0, -$14(a6)
000604|move.l|d0, $a284.l
00060A|moveq|#$2, d0
00060C|move.w|d0, -(a7)
00060E|pea.l|-$1a(a6)
000612|moveq|#$1, d0
000614|move.w|d0, -(a7)
000616|jsr|$42ac.l
00061C|addq.w|#$8, a7
00061E|tst.w|d0
000620|bne.b|$634
000622|move.l|#$87b7, -(a7)
000628|jsr|$4a22.l
00062E|addq.w|#$4, a7
000630|bra.w|$894
000634|cmpi.w|#$4e56, -$1a(a6)
00063A|beq.b|$644
00063C|cmpi.w|#$4e75, -$1a(a6)
000642|bne.b|$656
000644|clr.w|-$2(a6)
000648|move.l|$9eb4.l, d0
00064E|subq.l|#$4, d0
000650|move.l|d0, -$c(a6)
000654|bra.b|$696
000656|cmpi.w|#$23df, -$1a(a6)
00065C|bne.b|$688
00065E|addq.l|#$4, $a284.l
000664|moveq|#$2, d0
000666|move.w|d0, -(a7)
000668|pea.l|-$1a(a6)
00066C|moveq|#$1, d0
00066E|move.w|d0, -(a7)
000670|jsr|$42ac.l
000676|addq.w|#$8, a7
000678|move.w|-$1a(a6), d0
00067C|andi.w|#$fff0, d0
000680|cmpi.w|#$4e40, d0
000684|bne.b|$696
000686|bra.b|$644
000688|moveq|#$1, d0
00068A|move.w|d0, -$2(a6)
00068E|move.l|$9eec.l, -$c(a6)
000696|clr.w|-$4(a6)
00069A|tst.w|-$4(a6)
00069E|bne.w|$894
0006A2|tst.l|-$c(a6)
0006A6|beq.w|$894
0006AA|move.l|-$c(a6), d0
0006AE|addq.l|#$4, d0
0006B0|move.l|d0, $a284.l
0006B6|moveq|#$4, d0
0006B8|move.w|d0, -(a7)
0006BA|pea.l|-$10(a6)
0006BE|clr.w|-(a7)
0006C0|jsr|$42ac.l
0006C6|addq.w|#$8, a7
0006C8|tst.w|d0
0006CA|beq.w|$894
0006CE|move.l|-$10(a6), $a284.l
0006D6|moveq|#$2, d0
0006D8|move.w|d0, -(a7)
0006DA|pea.l|-$1a(a6)
0006DE|moveq|#$1, d0
0006E0|move.w|d0, -(a7)
0006E2|jsr|$42ac.l
0006E8|addq.w|#$8, a7
0006EA|tst.w|d0
0006EC|beq.w|$894
0006F0|move.w|-$1a(a6), d0
0006F4|andi.w|#$f1ff, d0
0006F8|cmpi.w|#$504f, d0
0006FC|bne.b|$714
0006FE|move.w|-$1a(a6), d0
000702|andi.w|#$e00, d0
000706|asr.w|#$8, d0
000708|asr.w|#$1, d0
00070A|move.w|d0, d7
00070C|tst.w|d7
00070E|bne.b|$746
000710|moveq|#$8, d7
000712|bra.b|$746
000714|cmpi.w|#$4fef, -$1a(a6)
00071A|beq.b|$724
00071C|cmpi.w|#$defc, -$1a(a6)
000722|bne.b|$744
000724|moveq|#$2, d0
000726|move.w|d0, -(a7)
000728|pea.l|-$1a(a6)
00072C|moveq|#$1, d0
00072E|move.w|d0, -(a7)
000730|jsr|$42ac.l
000736|addq.w|#$8, a7
000738|tst.w|d0
00073A|beq.w|$894
00073E|move.w|-$1a(a6), d7
000742|bra.b|$746
000744|clr.w|d7
000746|asr.w|#$1, d7
000748|move.l|-$10(a6), d0
00074C|subq.l|#$6, d0
00074E|move.l|d0, $a284.l
000754|moveq|#$2, d0
000756|move.w|d0, -(a7)
000758|pea.l|-$1a(a6)
00075C|moveq|#$1, d0
00075E|move.w|d0, -(a7)
000760|jsr|$42ac.l
000766|addq.w|#$8, a7
000768|tst.w|d0
00076A|beq.w|$894
00076E|moveq|#$4, d0
000770|move.w|d0, -(a7)
000772|pea.l|-$18(a6)
000776|moveq|#$1, d0
000778|move.w|d0, -(a7)
00077A|jsr|$42ac.l
000780|addq.w|#$8, a7
000782|tst.w|d0
000784|beq.w|$894
000788|cmpi.w|#$4eb9, -$1a(a6)
00078E|bne.b|$7a0
000790|move.l|-$18(a6), d0
000794|cmp.l|-$8(a6), d0
000798|bne.b|$7a0
00079A|moveq|#$1, d0
00079C|move.w|d0, -$4(a6)
0007A0|move.l|-$c(a6), -(a7)
0007A4|move.l|#$87c2, -(a7)
0007AA|jsr|$4a46.l
0007B0|addq.w|#$8, a7
0007B2|move.l|#$87ca, -(a7)
0007B8|jsr|$4a46.l
0007BE|addq.w|#$4, a7
0007C0|move.w|#$7fff, -(a7)
0007C4|move.l|-$14(a6), -(a7)
0007C8|moveq|#$1, d0
0007CA|move.w|d0, -(a7)
0007CC|jsr|$4266.l
0007D2|addq.w|#$8, a7
0007D4|move.l|#$9d72, -(a7)
0007DA|moveq|#$28, d0
0007DC|move.w|d0, -(a7)
0007DE|jsr|$66dc.l
0007E4|addq.w|#$6, a7
0007E6|clr.w|d6
0007E8|move.l|-$c(a6), d0
0007EC|addq.l|#$8, d0
0007EE|move.l|d0, $a284.l
0007F4|move.w|d7, d0
0007F6|subq.w|#$1, d7
0007F8|tst.w|d0
0007FA|beq.b|$83c
0007FC|moveq|#$2, d0
0007FE|move.w|d0, -(a7)
000800|pea.l|-$1a(a6)
000804|clr.w|-(a7)
000806|jsr|$42ac.l
00080C|addq.w|#$8, a7
00080E|tst.w|d0
000810|beq.b|$83c
000812|move.w|d6, d0
000814|addq.w|#$1, d6
000816|tst.w|d0
000818|beq.b|$828
00081A|move.l|#$87cd, -(a7)
000820|jsr|$4a46.l
000826|addq.w|#$4, a7
000828|move.w|-$1a(a6), -(a7)
00082C|move.l|#$87d0, -(a7)
000832|jsr|$4a46.l
000838|addq.w|#$6, a7
00083A|bra.b|$7f4
00083C|move.l|#$87d7, -(a7)
000842|jsr|$4a46.l
000848|addq.w|#$4, a7
00084A|jsr|$19ae.l
000850|tst.w|d0
000852|bne.b|$894
000854|subq.w|#$1, $8(a6)
000858|beq.b|$894
00085A|tst.w|-$2(a6)
00085E|bne.b|$876
000860|addq.w|#$1, -$2(a6)
000864|move.l|$9eec.l, -$c(a6)
00086C|move.l|-$10(a6), -$14(a6)
000872|bra.w|$69a
000876|move.l|-$c(a6), $a284.l
00087E|moveq|#$4, d0
000880|move.w|d0, -(a7)
000882|pea.l|-$c(a6)
000886|clr.w|-(a7)
000888|jsr|$42ac.l
00088E|addq.w|#$8, a7
000890|tst.w|d0
000892|bne.b|$86c
000894|movem.l|-$38(a6), d6-d7
00089A|unlk|a6
00089C|rts|
00089E|link.w|a6, #$fff6
0008A2|movem.l|a4-a5, (a7)
0008A6|movea.l|$8(a6), a5
0008AA|movea.l|$c(a6), a4
0008AE|move.l|$9eaa.l, $a284.l
0008B8|moveq|#$2, d0
0008BA|move.w|d0, -(a7)
0008BC|pea.l|-$2(a6)
0008C0|moveq|#$1, d0
0008C2|move.w|d0, -(a7)
0008C4|jsr|$42ac.l
0008CA|addq.w|#$8, a7
0008CC|tst.w|d0
0008CE|beq.b|$926
0008D0|cmpi.w|#$4e56, -$2(a6)
0008D6|beq.b|$8e0
0008D8|cmpi.w|#$4e75, -$2(a6)
0008DE|bne.b|$908
0008E0|move.l|$9eb4.l, $a284.l
0008EA|move.l|$9eec.l, (a4)
0008F0|moveq|#$4, d0
0008F2|move.w|d0, -(a7)
0008F4|move.l|a5, -(a7)
0008F6|clr.w|-(a7)
0008F8|jsr|$42ac.l
0008FE|addq.w|#$8, a7
000900|tst.w|d0
000902|beq.b|$926
000904|moveq|#$1, d0
000906|bra.b|$928
000908|move.l|$9eec.l, $a284.l
000912|moveq|#$4, d0
000914|move.w|d0, -(a7)
000916|move.l|a4, -(a7)
000918|clr.w|-(a7)
00091A|jsr|$42ac.l
000920|addq.w|#$8, a7
000922|tst.w|d0
000924|bne.b|$8f0
000926|clr.w|d0
000928|movem.l|-$a(a6), a4-a5
00092E|unlk|a6
000930|rts|
000932|link.w|a6, #$0
000936|moveq|#$ff, d0
000938|move.w|d0, $9e90.l
00093E|tst.w|$9e92.l
000944|beq.b|$98a
000946|subq.l|#$2, $9eaa.l
00094C|move.l|$9eaa.l, $a284.l
000956|moveq|#$2, d0
000958|move.w|d0, -(a7)
00095A|move.l|#$9e94, -(a7)
000960|moveq|#$1, d0
000962|move.w|d0, -(a7)
000964|jsr|$42e6.l
00096A|addq.w|#$8, a7
00096C|tst.w|d0
00096E|bne.b|$982
000970|move.l|#$87da, -(a7)
000976|jsr|$49ee.l
00097C|addq.w|#$4, a7
00097E|clr.w|d0
000980|bra.b|$98c
000982|moveq|#$1, d0
000984|move.w|d0, $a266.l
00098A|moveq|#$1, d0
00098C|unlk|a6
00098E|rts|
000990|link.w|a6, #$fffe
000994|clr.w|$9e92.l
00099A|tst.w|$a266.l
0009A0|beq.w|$a3e
0009A4|move.l|$9eaa.l, $a284.l
0009AE|moveq|#$2, d0
0009B0|move.w|d0, -(a7)
0009B2|pea.l|-$2(a6)
0009B6|moveq|#$1, d0
0009B8|move.w|d0, -(a7)
0009BA|jsr|$42ac.l
0009C0|addq.w|#$8, a7
0009C2|tst.w|d0
0009C4|bne.b|$9d8
0009C6|move.l|#$87e9, -(a7)
0009CC|jsr|$49ee.l
0009D2|addq.w|#$4, a7
0009D4|clr.w|d0
0009D6|bra.b|$a40
0009D8|move.w|-$2(a6), d0
0009DC|andi.w|#$fff0, d0
0009E0|cmpi.w|#$4e40, d0
0009E4|bne.b|$a3e
0009E6|moveq|#$2, d0
0009E8|move.w|d0, -(a7)
0009EA|move.l|#$9e94, -(a7)
0009F0|moveq|#$1, d0
0009F2|move.w|d0, -(a7)
0009F4|jsr|$42ac.l
0009FA|addq.w|#$8, a7
0009FC|tst.w|d0
0009FE|bne.b|$a08
000A00|move.l|#$87f8, -(a7)
000A06|bra.b|$9cc
000A08|subq.l|#$2, $a284.l
000A0E|moveq|#$2, d0
000A10|move.w|d0, -(a7)
000A12|move.l|#$8866, -(a7)
000A18|moveq|#$1, d0
000A1A|move.w|d0, -(a7)
000A1C|jsr|$42e6.l
000A22|addq.w|#$8, a7
000A24|tst.w|d0
000A26|bne.b|$a30
000A28|move.l|#$880e, -(a7)
000A2E|bra.b|$9cc
000A30|clr.w|$a266.l
000A36|moveq|#$1, d0
000A38|move.w|d0, $9e92.l
000A3E|moveq|#$1, d0
000A40|unlk|a6
000A42|rts|
000A44|link.w|a6, #$fffe
000A48|move.l|$9eaa.l, $a284.l
000A52|moveq|#$2, d0
000A54|move.w|d0, -(a7)
000A56|pea.l|-$2(a6)
000A5A|moveq|#$1, d0
000A5C|move.w|d0, -(a7)
000A5E|jsr|$42ac.l
000A64|addq.w|#$8, a7
000A66|tst.w|d0
000A68|beq.b|$a7a
000A6A|cmpi.w|#$4eb9, -$2(a6)
000A70|bne.b|$a7a
000A72|moveq|#$3, d0
000A74|move.w|d0, $a282.l
000A7A|unlk|a6
000A7C|rts|
000A7E|link.w|a6, #$fffc
000A82|move.l|$9eb4.l, $a284.l
000A8C|moveq|#$4, d0
000A8E|move.w|d0, -(a7)
000A90|pea.l|-$4(a6)
000A94|clr.w|-(a7)
000A96|jsr|$42ac.l
000A9C|addq.w|#$8, a7
000A9E|tst.w|d0
000AA0|beq.b|$abc
000AA2|clr.l|-(a7)
000AA4|move.l|$9eec.l, -(a7)
000AAA|move.l|-$4(a6), -(a7)
000AAE|moveq|#$4, d0
000AB0|move.w|d0, -(a7)
000AB2|jsr|$3742.l
000AB8|lea.l|$e(a7), a7
000ABC|unlk|a6
000ABE|rts|
000AC0|link.w|a6, #$fffe
000AC4|move.l|$8(a6), $a284.l
000ACC|moveq|#$2, d0
000ACE|move.w|d0, -(a7)
000AD0|pea.l|-$2(a6)
000AD4|moveq|#$1, d0
000AD6|move.w|d0, -(a7)
000AD8|jsr|$42ac.l
000ADE|addq.w|#$8, a7
000AE0|tst.w|d0
000AE2|beq.b|$af0
000AE4|cmpi.w|#$4e4c, -$2(a6)
000AEA|bne.b|$af0
000AEC|moveq|#$1, d0
000AEE|bra.b|$af2
000AF0|clr.w|d0
000AF2|unlk|a6
000AF4|rts|
000AF6|link.w|a6, #$fff0
000AFA|movem.l|d7/a4-a5, (a7)
000AFE|movea.l|$a(a6), a5
000B02|movea.l|$e(a6), a4
000B06|move.w|$12(a6), d7
000B0A|clr.l|-(a7)
000B0C|moveq|#$20, d0
000B0E|move.w|d0, -(a7)
000B10|jsr|$7fc4.l
000B16|addq.w|#$6, a7
000B18|move.l|d0, -$4(a6)
000B1C|subq.w|#$1, d7
000B1E|blt.b|$b24
000B20|move.b|(a5)+, (a4)+
000B22|bra.b|$b1c
000B24|move.l|-$4(a6), -(a7)
000B28|moveq|#$20, d0
000B2A|move.w|d0, -(a7)
000B2C|jsr|$7fc4.l
000B32|addq.w|#$6, a7
000B34|moveq|#$1, d0
000B36|movem.l|-$10(a6), d7/a4-a5
000B3C|unlk|a6
000B3E|rts|
000B40|link.w|a6, #$fff0
000B44|movem.l|d7/a4-a5, (a7)
000B48|movea.l|$a(a6), a5
000B4C|movea.l|$e(a6), a4
000B50|move.w|$12(a6), d7
000B54|clr.l|-(a7)
000B56|moveq|#$20, d0
000B58|move.w|d0, -(a7)
000B5A|jsr|$7fc4.l
000B60|addq.w|#$6, a7
000B62|move.l|d0, -$4(a6)
000B66|subq.w|#$1, d7
000B68|blt.b|$b6e
000B6A|move.b|(a4)+, (a5)+
000B6C|bra.b|$b66
000B6E|move.l|-$4(a6), -(a7)
000B72|moveq|#$20, d0
000B74|move.w|d0, -(a7)
000B76|jsr|$7fc4.l
000B7C|addq.w|#$6, a7
000B7E|moveq|#$1, d0
000B80|movem.l|-$10(a6), d7/a4-a5
000B86|unlk|a6
000B88|rts|
000B8A|link.w|a6, #$fff2
000B8E|movem.l|a3-a5, (a7)
000B92|movea.l|$8(a6), a5
000B96|moveq|#$2, d0
000B98|move.w|d0, -(a7)
000B9A|pea.l|-$2(a6)
000B9E|move.w|$c(a6), -(a7)
000BA2|jsr|$42ac.l
000BA8|addq.w|#$8, a7
000BAA|tst.w|d0
000BAC|bne.b|$bb2
000BAE|clr.l|d0
000BB0|bra.b|$c20
000BB2|clr.w|$9e8a.l
000BB8|clr.w|$9e88.l
000BBE|movea.l|#$88e8, a4
000BC4|tst.l|$4(a4)
000BC8|beq.b|$bfc
000BCA|move.w|-$2(a6), d0
000BCE|and.w|$2(a4), d0
000BD2|cmp.w|(a4), d0
000BD4|bne.b|$bf8
000BD6|move.w|-$2(a6), -(a7)
000BDA|move.l|$4(a4), -(a7)
000BDE|move.w|$c(a6), -(a7)
000BE2|move.l|a5, -(a7)
000BE4|jsr|$c2a.l
000BEA|lea.l|$c(a7), a7
000BEE|movea.l|d0, a3
000BF0|move.l|a3, d0
000BF2|beq.b|$bf8
000BF4|move.l|a3, d0
000BF6|bra.b|$c20
000BF8|addq.l|#$8, a4
000BFA|bra.b|$bc4
000BFC|move.w|-$2(a6), -(a7)
000C00|move.l|#$8824, -(a7)
000C06|move.l|a5, -(a7)
000C08|jsr|$620e.l
000C0E|lea.l|$a(a7), a7
000C12|move.l|a5, d0
000C14|move.l|d0, -(a7)
000C16|move.w|#$e, d0
000C1A|ext.l|d0
000C1C|add.l|d0, (a7)
000C1E|move.l|(a7)+, d0
000C20|movem.l|-$e(a6), a3-a5
000C26|unlk|a6
000C28|rts|
000C2A|link.w|a6, #$ffd0
000C2E|movem.l|d3-d7/a3-a5, (a7)
000C32|movea.l|$8(a6), a5
000C36|move.w|$12(a6), d7
000C3A|move.l|a5, -$10(a6)
000C3E|movea.l|$e(a6), a4
000C42|clr.w|-$6(a6)
000C46|move.b|(a4)+, d0
000C48|ext.w|d0
000C4A|move.w|d0, d5
000C4C|beq.w|$d32
000C50|cmpi.w|#$3c, d5
000C54|bne.b|$c46
000C56|clr.w|-$4(a6)
000C5A|move.b|(a4)+, d0
000C5C|ext.w|d0
000C5E|move.w|d0, d5
000C60|cmpi.w|#$30, d5
000C64|blt.b|$c7c
000C66|cmpi.w|#$39, d5
000C6A|bgt.b|$c7c
000C6C|move.w|d5, d0
000C6E|subi.w|#$30, d0
000C72|move.w|d0, -$4(a6)
000C76|move.b|(a4)+, d0
000C78|ext.w|d0
000C7A|move.w|d0, d5
000C7C|cmpi.w|#$65, d5
000C80|bne.w|$d2c
000C84|tst.w|-$4(a6)
000C88|bne.b|$c98
000C8A|move.w|d7, d0
000C8C|lsr.w|#$3, d0
000C8E|andi.w|#$7, d0
000C92|move.w|d0, d4
000C94|move.w|d7, d0
000C96|bra.b|$ca8
000C98|move.w|d7, d0
000C9A|lsr.w|#$6, d0
000C9C|andi.w|#$7, d0
000CA0|move.w|d0, d4
000CA2|move.w|d7, d0
000CA4|lsr.w|#$8, d0
000CA6|lsr.w|#$1, d0
000CA8|andi.w|#$7, d0
000CAC|move.w|d0, d3
000CAE|cmpi.w|#$1, d4
000CB2|bne.b|$cba
000CB4|moveq|#$1, d0
000CB6|move.w|d0, -$6(a6)
000CBA|cmpi.w|#$7, d4
000CBE|bne.b|$ccc
000CC0|cmpi.w|#$4, d3
000CC4|bls.b|$ccc
000CC6|clr.l|d0
000CC8|bra.w|$14b0
000CCC|move.b|(a4)+, d0
000CCE|ext.w|d0
000CD0|move.w|d0, d5
000CD2|cmpi.w|#$3e, d0
000CD6|beq.w|$c46
000CDA|move.w|d5, d0
000CDC|movea.l|#$8260, a0
000CE2|move.w|#$6, d1
000CE6|bra.b|$cea
000CE8|addq.w|#$4, a0
000CEA|cmp.w|(a0)+, d0
000CEC|dbeq|d1, $ce8
000CF0|movea.l|(a0), a0
000CF2|jmp|(a0)
000CF4|bra.b|$ccc
000CF6|cmpi.w|#$7, d4
000CFA|bne.b|$d08
000CFC|cmpi.w|#$2, d3
000D00|beq.b|$cc6
000D02|cmpi.w|#$3, d3
000D06|beq.b|$cc6
000D08|cmpi.w|#$7, d4
000D0C|bne.b|$ccc
000D0E|cmpi.w|#$4, d3
000D12|bne.b|$ccc
000D14|bra.b|$cc6
000D16|cmpi.w|#$1, d4
000D1A|bra.b|$d12
000D1C|tst.w|d4
000D1E|bra.b|$d12
000D20|cmpi.w|#$3, d4
000D24|bra.b|$d12
000D26|cmpi.w|#$4, d4
000D2A|bra.b|$d12
000D2C|addq.l|#$1, a4
000D2E|bra.w|$c46
000D32|movea.l|$e(a6), a4
000D36|move.b|(a4)+, d0
000D38|ext.w|d0
000D3A|move.w|d0, d5
000D3C|beq.w|$14ae
000D40|cmpi.w|#$3c, d5
000D44|bne.w|$148e
000D48|clr.w|-$4(a6)
000D4C|move.b|(a4)+, d0
000D4E|ext.w|d0
000D50|move.w|d0, d5
000D52|cmpi.w|#$30, d5
000D56|blt.b|$d6e
000D58|cmpi.w|#$39, d5
000D5C|bgt.b|$d6e
000D5E|move.w|d5, d0
000D60|subi.w|#$30, d0
000D64|move.w|d0, -$4(a6)
000D68|move.b|(a4)+, d0
000D6A|ext.w|d0
000D6C|move.w|d0, d5
000D6E|move.w|d5, d0
000D70|subi.w|#$61, d0
000D74|cmpi.w|#$19, d0
000D78|bhi.w|$1484
000D7C|lsl.w|#$2, d0
000D7E|movea.w|d0, a0
000D80|adda.l|#$82f8, a0
000D86|movea.l|(a0), a0
000D88|jmp|(a0)
000D8A|bra.w|$1484
000D8E|move.w|d7, d6
000D90|tst.w|-$4(a6)
000D94|bne.b|$d9e
000D96|move.w|d6, d0
000D98|lsr.w|#$8, d0
000D9A|lsr.w|#$1, d0
000D9C|move.w|d0, d6
000D9E|andi.w|#$7, d6
000DA2|move.b|d5, (a5)+
000DA4|move.w|d6, d0
000DA6|addi.w|#$30, d0
000DAA|move.b|d0, (a5)+
000DAC|bra.w|$1484
000DB0|move.w|$c(a6), -(a7)
000DB4|jsr|$14ba.l
000DBA|addq.w|#$2, a7
000DBC|tst.w|d0
000DBE|bne.w|$cc6
000DC2|move.w|$9e88.l, d0
000DC8|andi.w|#$ff, d0
000DCC|swap|d0
000DCE|clr.w|d0
000DD0|swap|d0
000DD2|bra.w|$13ea
000DD6|move.w|d7, d0
000DD8|andi.w|#$20, d0
000DDC|beq.w|$13ce
000DE0|moveq|#$64, d5
000DE2|bra.b|$d8e
000DE4|tst.w|-$4(a6)
000DE8|bne.b|$df8
000DEA|move.w|d7, d0
000DEC|lsr.w|#$3, d0
000DEE|andi.w|#$7, d0
000DF2|move.w|d0, d4
000DF4|move.w|d7, d0
000DF6|bra.b|$e08
000DF8|move.w|d7, d0
000DFA|lsr.w|#$6, d0
000DFC|andi.w|#$7, d0
000E00|move.w|d0, d4
000E02|move.w|d7, d0
000E04|lsr.w|#$8, d0
000E06|lsr.w|#$1, d0
000E08|andi.w|#$7, d0
000E0C|move.w|d0, d3
000E0E|move.w|d4, d0
000E10|cmpi.w|#$7, d0
000E14|bhi.w|$1484
000E18|lsl.w|#$2, d0
000E1A|movea.w|d0, a0
000E1C|adda.l|#$829e, a0
000E22|bra.w|$d86
000E26|moveq|#$64, d0
000E28|move.b|d0, (a5)+
000E2A|move.w|d3, d0
000E2C|bra.w|$da6
000E30|moveq|#$61, d0
000E32|bra.b|$e28
000E34|moveq|#$28, d0
000E36|move.b|d0, (a5)+
000E38|moveq|#$61, d0
000E3A|move.b|d0, (a5)+
000E3C|move.w|d3, d0
000E3E|addi.w|#$30, d0
000E42|move.b|d0, (a5)+
000E44|moveq|#$29, d0
000E46|bra.w|$daa
000E4A|moveq|#$28, d0
000E4C|move.b|d0, (a5)+
000E4E|moveq|#$61, d0
000E50|move.b|d0, (a5)+
000E52|move.w|d3, d0
000E54|addi.w|#$30, d0
000E58|move.b|d0, (a5)+
000E5A|moveq|#$29, d0
000E5C|move.b|d0, (a5)+
000E5E|moveq|#$2b, d0
000E60|bra.w|$daa
000E64|moveq|#$2d, d0
000E66|move.b|d0, (a5)+
000E68|bra.b|$e34
000E6A|moveq|#$2, d0
000E6C|move.w|d0, -(a7)
000E6E|pea.l|-$8(a6)
000E72|move.w|$c(a6), -(a7)
000E76|jsr|$42ac.l
000E7C|addq.w|#$8, a7
000E7E|tst.w|d0
000E80|beq.w|$cc6
000E84|clr.l|d0
000E86|move.w|-$8(a6), d0
000E8A|move.l|d0, -$c(a6)
000E8E|move.l|-$c(a6), -(a7)
000E92|move.l|a5, -(a7)
000E94|jsr|$4ab4.l
000E9A|addq.w|#$8, a7
000E9C|movea.l|d0, a5
000E9E|bra.b|$e34
000EA0|moveq|#$2, d0
000EA2|move.w|d0, -(a7)
000EA4|pea.l|-$8(a6)
000EA8|move.w|$c(a6), -(a7)
000EAC|jsr|$42ac.l
000EB2|addq.w|#$8, a7
000EB4|tst.w|d0
000EB6|beq.w|$cc6
000EBA|move.w|-$8(a6), d0
000EBE|andi.w|#$ff, d0
000EC2|ext.l|d0
000EC4|move.l|d0, -$c(a6)
000EC8|cmpi.l|#$80, -$c(a6)
000ED0|bcs.b|$eda
000ED2|subi.l|#$100, -$c(a6)
000EDA|move.l|-$c(a6), -(a7)
000EDE|move.l|a5, -(a7)
000EE0|jsr|$4ab4.l
000EE6|addq.w|#$8, a7
000EE8|movea.l|d0, a5
000EEA|moveq|#$28, d0
000EEC|move.b|d0, (a5)+
000EEE|moveq|#$61, d0
000EF0|move.b|d0, (a5)+
000EF2|move.w|d3, d0
000EF4|addi.w|#$30, d0
000EF8|move.b|d0, (a5)+
000EFA|moveq|#$2c, d0
000EFC|move.b|d0, (a5)+
000EFE|move.w|-$8(a6), d0
000F02|andi.w|#$8000, d0
000F06|beq.w|$10ac
000F0A|moveq|#$61, d0
000F0C|move.b|d0, (a5)+
000F0E|move.w|-$8(a6), d0
000F12|lsr.w|#$8, d0
000F14|lsr.w|#$4, d0
000F16|andi.w|#$7, d0
000F1A|addi.w|#$30, d0
000F1E|move.b|d0, (a5)+
000F20|moveq|#$2e, d0
000F22|move.b|d0, (a5)+
000F24|move.w|-$8(a6), d0
000F28|andi.w|#$800, d0
000F2C|beq.b|$f34
000F2E|moveq|#$6c, d0
000F30|bra.w|$e42
000F34|moveq|#$77, d0
000F36|bra.w|$e42
000F3A|move.w|d3, d0
000F3C|cmpi.w|#$4, d0
000F40|bhi.w|$1484
000F44|lsl.w|#$2, d0
000F46|movea.w|d0, a0
000F48|adda.l|#$828a, a0
000F4E|bra.w|$d86
000F52|moveq|#$2, d0
000F54|move.w|d0, -(a7)
000F56|pea.l|-$8(a6)
000F5A|move.w|$c(a6), -(a7)
000F5E|jsr|$42ac.l
000F64|addq.w|#$8, a7
000F66|tst.w|d0
000F68|beq.w|$cc6
000F6C|clr.l|d0
000F6E|move.w|-$8(a6), d0
000F72|move.l|d0, -$c(a6)
000F76|move.w|#$7fff, -(a7)
000F7A|move.l|-$c(a6), -(a7)
000F7E|moveq|#$ff, d0
000F80|move.w|d0, -(a7)
000F82|move.l|a5, -(a7)
000F84|jsr|$45d2.l
000F8A|lea.l|$c(a7), a7
000F8E|movea.l|d0, a5
000F90|moveq|#$2e, d0
000F92|move.b|d0, (a5)+
000F94|moveq|#$77, d0
000F96|bra.w|$daa
000F9A|moveq|#$4, d0
000F9C|move.w|d0, -(a7)
000F9E|pea.l|-$c(a6)
000FA2|move.w|$c(a6), -(a7)
000FA6|jsr|$42ac.l
000FAC|addq.w|#$8, a7
000FAE|tst.w|d0
000FB0|beq.w|$cc6
000FB4|move.w|#$7fff, -(a7)
000FB8|move.l|-$c(a6), -(a7)
000FBC|moveq|#$ff, d0
000FBE|move.w|d0, -(a7)
000FC0|move.l|a5, -(a7)
000FC2|jsr|$45d2.l
000FC8|lea.l|$c(a7), a7
000FCC|movea.l|d0, a5
000FCE|moveq|#$2e, d0
000FD0|move.b|d0, (a5)+
000FD2|moveq|#$6c, d0
000FD4|bra.w|$daa
000FD8|moveq|#$2, d0
000FDA|move.w|d0, -(a7)
000FDC|pea.l|-$8(a6)
000FE0|move.w|$c(a6), -(a7)
000FE4|jsr|$42ac.l
000FEA|addq.w|#$8, a7
000FEC|tst.w|d0
000FEE|beq.w|$cc6
000FF2|clr.l|d0
000FF4|move.w|-$8(a6), d0
000FF8|move.l|d0, -$c(a6)
000FFC|move.l|$a284.l, d0
001002|subq.l|#$2, d0
001004|add.l|d0, -$c(a6)
001008|move.w|#$7fff, -(a7)
00100C|move.l|-$c(a6), -(a7)
001010|moveq|#$ff, d0
001012|move.w|d0, -(a7)
001014|move.l|a5, -(a7)
001016|jsr|$45d2.l
00101C|lea.l|$c(a7), a7
001020|movea.l|d0, a5
001022|moveq|#$28, d0
001024|move.b|d0, (a5)+
001026|moveq|#$70, d0
001028|move.b|d0, (a5)+
00102A|moveq|#$63, d0
00102C|bra.w|$e42
001030|moveq|#$2, d0
001032|move.w|d0, -(a7)
001034|pea.l|-$8(a6)
001038|move.w|$c(a6), -(a7)
00103C|jsr|$42ac.l
001042|addq.w|#$8, a7
001044|tst.w|d0
001046|beq.w|$cc6
00104A|move.w|-$8(a6), d0
00104E|andi.w|#$ff, d0
001052|ext.l|d0
001054|move.l|d0, -$c(a6)
001058|cmpi.l|#$80, -$c(a6)
001060|bcs.b|$106a
001062|subi.l|#$100, -$c(a6)
00106A|move.l|$a284.l, d0
001070|addq.l|#$2, d0
001072|add.l|d0, -$c(a6)
001076|move.w|#$7fff, -(a7)
00107A|move.l|-$c(a6), -(a7)
00107E|moveq|#$ff, d0
001080|move.w|d0, -(a7)
001082|move.l|a5, -(a7)
001084|jsr|$45d2.l
00108A|lea.l|$c(a7), a7
00108E|movea.l|d0, a5
001090|moveq|#$28, d0
001092|move.b|d0, (a5)+
001094|moveq|#$70, d0
001096|move.b|d0, (a5)+
001098|moveq|#$63, d0
00109A|move.b|d0, (a5)+
00109C|moveq|#$2c, d0
00109E|move.b|d0, (a5)+
0010A0|move.w|-$8(a6), d0
0010A4|andi.w|#$8000, d0
0010A8|bne.w|$f0a
0010AC|moveq|#$64, d0
0010AE|bra.w|$f0c
0010B2|tst.w|-$2(a6)
0010B6|beq.b|$10c0
0010B8|cmpi.w|#$1, -$2(a6)
0010BE|bne.b|$10fe
0010C0|moveq|#$2, d0
0010C2|move.w|d0, -(a7)
0010C4|pea.l|-$8(a6)
0010C8|move.w|$c(a6), -(a7)
0010CC|jsr|$42ac.l
0010D2|addq.w|#$8, a7
0010D4|tst.w|d0
0010D6|beq.w|$cc6
0010DA|tst.w|-$2(a6)
0010DE|bne.b|$10f4
0010E0|andi.w|#$ff, -$8(a6)
0010E6|cmpi.w|#$80, -$8(a6)
0010EC|bcs.b|$10f4
0010EE|subi.w|#$100, -$8(a6)
0010F4|clr.l|d0
0010F6|move.w|-$8(a6), d0
0010FA|bra.w|$13ea
0010FE|moveq|#$4, d0
001100|move.w|d0, -(a7)
001102|pea.l|-$c(a6)
001106|move.w|$c(a6), -(a7)
00110A|jsr|$42ac.l
001110|addq.w|#$8, a7
001112|tst.w|d0
001114|beq.w|$cc6
001118|moveq|#$24, d0
00111A|move.b|d0, (a5)+
00111C|clr.w|-(a7)
00111E|move.l|-$c(a6), -(a7)
001122|moveq|#$ff, d0
001124|move.w|d0, -(a7)
001126|move.l|a5, -(a7)
001128|jsr|$45d2.l
00112E|lea.l|$c(a7), a7
001132|movea.l|d0, a5
001134|bra.w|$1484
001138|move.w|$c(a6), -(a7)
00113C|jsr|$14ba.l
001142|addq.w|#$2, a7
001144|tst.w|d0
001146|bne.w|$cc6
00114A|move.w|$9e88.l, d0
001150|andi.w|#$fff, d0
001154|movea.l|#$82be, a0
00115A|move.w|#$4, d1
00115E|bra.b|$1162
001160|addq.w|#$4, a0
001162|cmp.w|(a0)+, d0
001164|dbeq|d1, $1160
001168|movea.l|(a0), a0
00116A|jmp|(a0)
00116C|bra.w|$147c
001170|movea.l|#$8833, a3
001176|bra.w|$147c
00117A|movea.l|#$8837, a3
001180|bra.w|$147c
001184|movea.l|#$883b, a3
00118A|bra.w|$147c
00118E|movea.l|#$883f, a3
001194|bra.w|$147c
001198|movea.l|#$8843, a3
00119E|bra.w|$147c
0011A2|move.w|$c(a6), -(a7)
0011A6|jsr|$14ba.l
0011AC|addq.w|#$2, a7
0011AE|tst.w|d0
0011B0|bne.w|$cc6
0011B4|clr.l|d0
0011B6|move.w|$9e88.l, d0
0011BC|bra.w|$13ea
0011C0|tst.w|-$4(a6)
0011C4|bne.b|$11f2
0011C6|move.w|d7, d0
0011C8|andi.w|#$ff, d0
0011CC|beq.b|$11f2
0011CE|move.w|d7, d0
0011D0|andi.w|#$ff, d0
0011D4|swap|d0
0011D6|clr.w|d0
0011D8|swap|d0
0011DA|move.l|d0, -$c(a6)
0011DE|cmpi.l|#$80, -$c(a6)
0011E6|bcs.b|$1218
0011E8|subi.l|#$100, -$c(a6)
0011F0|bra.b|$1218
0011F2|move.w|$c(a6), -(a7)
0011F6|jsr|$14ba.l
0011FC|addq.w|#$2, a7
0011FE|tst.w|d0
001200|bne.w|$cc6
001204|move.w|$9e88.l, d0
00120A|addi.w|#$fffe, d0
00120E|swap|d0
001210|clr.w|d0
001212|swap|d0
001214|move.l|d0, -$c(a6)
001218|move.l|$a284.l, d0
00121E|add.l|d0, -$c(a6)
001222|move.w|#$7fff, -(a7)
001226|bra.w|$111e
00122A|tst.w|-$4(a6)
00122E|beq.w|$13ce
001232|move.w|d7, d0
001234|andi.w|#$ff, d0
001238|swap|d0
00123A|clr.w|d0
00123C|swap|d0
00123E|move.l|d0, -$c(a6)
001242|cmpi.l|#$80, -$c(a6)
00124A|bcs.w|$13ee
00124E|subi.l|#$100, -$c(a6)
001256|bra.w|$13ee
00125A|move.w|$c(a6), -(a7)
00125E|jsr|$14ba.l
001264|addq.w|#$2, a7
001266|tst.w|d0
001268|bne.w|$cc6
00126C|clr.w|-$8(a6)
001270|clr.w|d6
001272|cmpi.w|#$10, d6
001276|bcc.w|$1484
00127A|cmpi.w|#$4, d4
00127E|bne.b|$1286
001280|moveq|#$f, d0
001282|sub.w|d6, d0
001284|bra.b|$1288
001286|move.w|d6, d0
001288|moveq|#$1, d1
00128A|lsl.w|d0, d1
00128C|and.w|$9e88.l, d1
001292|beq.b|$12c0
001294|tst.w|-$8(a6)
001298|beq.b|$12a0
00129A|moveq|#$2f, d0
00129C|move.b|d0, (a5)+
00129E|bra.b|$12a6
0012A0|moveq|#$1, d0
0012A2|move.w|d0, -$8(a6)
0012A6|cmpi.w|#$8, d6
0012AA|bcc.b|$12b0
0012AC|moveq|#$64, d0
0012AE|bra.b|$12b2
0012B0|moveq|#$61, d0
0012B2|move.b|d0, (a5)+
0012B4|move.w|d6, d0
0012B6|andi.w|#$7, d0
0012BA|addi.w|#$30, d0
0012BE|move.b|d0, (a5)+
0012C0|addq.w|#$1, d6
0012C2|bra.b|$1272
0012C4|move.w|-$4(a6), d0
0012C8|cmpi.w|#$6, d0
0012CC|bhi.w|$1372
0012D0|lsl.w|#$2, d0
0012D2|movea.w|d0, a0
0012D4|adda.l|#$82dc, a0
0012DA|movea.l|(a0), a0
0012DC|jmp|(a0)
0012DE|bra.w|$1372
0012E2|move.w|d7, d0
0012E4|lsr.w|#$6, d0
0012E6|andi.w|#$3, d0
0012EA|move.w|d0, -$2(a6)
0012EE|cmpi.w|#$3, -$2(a6)
0012F4|bne.b|$1372
0012F6|bra.w|$cc6
0012FA|move.w|d7, d0
0012FC|lsr.w|#$8, d0
0012FE|lsr.w|#$4, d0
001300|andi.w|#$3, d0
001304|addi.w|#$ffff, d0
001308|move.w|d0, -$2(a6)
00130C|cmpi.w|#$ffff, -$2(a6)
001312|beq.w|$cc6
001316|tst.w|-$2(a6)
00131A|beq.b|$1372
00131C|eori.w|#$3, -$2(a6)
001322|bra.b|$1372
001324|move.w|d7, d0
001326|lsr.w|#$6, d0
001328|andi.w|#$1, d0
00132C|addq.w|#$1, d0
00132E|bra.b|$136e
001330|move.w|d7, d0
001332|lsr.w|#$8, d0
001334|lsr.w|#$4, d0
001336|andi.w|#$1, d0
00133A|eori.w|#$1, d0
00133E|bra.b|$132c
001340|move.w|d7, d0
001342|lsr.w|#$6, d0
001344|andi.w|#$7, d0
001348|move.w|d0, -$2(a6)
00134C|cmpi.w|#$3, -$2(a6)
001352|beq.b|$136c
001354|cmpi.w|#$7, -$2(a6)
00135A|bne.w|$cc6
00135E|moveq|#$2, d0
001360|bra.b|$136e
001362|tst.w|d4
001364|beq.b|$135e
001366|clr.w|-$2(a6)
00136A|bra.b|$1372
00136C|moveq|#$1, d0
00136E|move.w|d0, -$2(a6)
001372|moveq|#$2e, d0
001374|move.b|d0, (a5)+
001376|movea.w|-$2(a6), a0
00137A|adda.l|#$8851, a0
001380|move.b|(a0), (a5)+
001382|tst.w|-$2(a6)
001386|bne.w|$1484
00138A|tst.w|-$6(a6)
00138E|beq.w|$1484
001392|bra.w|$cc6
001396|move.w|$c(a6), -(a7)
00139A|jsr|$14ba.l
0013A0|addq.w|#$2, a7
0013A2|tst.w|d0
0013A4|bra.b|$138e
0013A6|move.w|$c(a6), -(a7)
0013AA|jsr|$14ba.l
0013B0|addq.w|#$2, a7
0013B2|tst.w|d0
0013B4|bne.w|$cc6
0013B8|move.w|$9e88.l, d0
0013BE|andi.w|#$800, d0
0013C2|bra.b|$138e
0013C4|move.w|d7, d0
0013C6|andi.w|#$f, d0
0013CA|bra.w|$dcc
0013CE|move.w|d7, d0
0013D0|lsr.w|#$8, d0
0013D2|lsr.w|#$1, d0
0013D4|andi.w|#$7, d0
0013D8|swap|d0
0013DA|clr.w|d0
0013DC|swap|d0
0013DE|move.l|d0, -$c(a6)
0013E2|tst.l|-$c(a6)
0013E6|bne.b|$13ee
0013E8|moveq|#$8, d0
0013EA|move.l|d0, -$c(a6)
0013EE|moveq|#$24, d0
0013F0|move.b|d0, (a5)+
0013F2|move.l|-$c(a6), -(a7)
0013F6|move.l|a5, -(a7)
0013F8|jsr|$4ab4.l
0013FE|addq.w|#$8, a7
001400|bra.w|$1132
001404|move.w|$c(a6), -(a7)
001408|jsr|$14ba.l
00140E|addq.w|#$2, a7
001410|tst.w|d0
001412|bne.w|$cc6
001416|move.w|$9e88.l, d0
00141C|andi.w|#$8000, d0
001420|beq.b|$1426
001422|moveq|#$61, d0
001424|bra.b|$1428
001426|moveq|#$64, d0
001428|move.b|d0, (a5)+
00142A|move.w|$9e88.l, d0
001430|lsr.w|#$8, d0
001432|lsr.w|#$4, d0
001434|andi.w|#$7, d0
001438|bra.w|$da6
00143C|move.w|d7, d0
00143E|andi.w|#$100, d0
001442|bne.w|$fd2
001446|moveq|#$72, d0
001448|bra.w|$daa
00144C|move.w|d7, d0
00144E|lsr.w|#$8, d0
001450|andi.w|#$f, d0
001454|move.w|d0, d6
001456|cmpi.w|#$1, -$4(a6)
00145C|bne.b|$1466
00145E|cmpi.w|#$2, d6
001462|bcs.w|$cc6
001466|move.w|d6, d1
001468|swap|d1
00146A|clr.w|d1
00146C|swap|d1
00146E|lsl.l|#$2, d1
001470|movea.l|d1, a0
001472|adda.l|#$88a8, a0
001478|move.l|(a0), d0
00147A|movea.l|d0, a3
00147C|tst.b|(a3)
00147E|beq.b|$1484
001480|move.b|(a3)+, (a5)+
001482|bra.b|$147c
001484|cmpi.b|#$3e, (a4)+
001488|beq.w|$d36
00148C|bra.b|$1484
00148E|cmpi.w|#$9, d5
001492|bne.b|$14a8
001494|move.l|a5, d0
001496|sub.l|-$10(a6), d0
00149A|cmpi.w|#$a, d0
00149E|bge.w|$d36
0014A2|moveq|#$20, d0
0014A4|move.b|d0, (a5)+
0014A6|bra.b|$1494
0014A8|move.b|d5, (a5)+
0014AA|bra.w|$d36
0014AE|move.l|a5, d0
0014B0|movem.l|-$30(a6), d3-d7/a3-a5
0014B6|unlk|a6
0014B8|rts|
0014BA|link.w|a6, #$0
0014BE|tst.w|$9e8a.l
0014C4|bne.b|$14ec
0014C6|moveq|#$2, d0
0014C8|move.w|d0, -(a7)
0014CA|move.l|#$9e88, -(a7)
0014D0|move.w|$8(a6), -(a7)
0014D4|jsr|$42ac.l
0014DA|addq.w|#$8, a7
0014DC|tst.w|d0
0014DE|bne.b|$14e4
0014E0|moveq|#$2, d0
0014E2|bra.b|$14e6
0014E4|moveq|#$1, d0
0014E6|move.w|d0, $9e8a.l
0014EC|move.w|$9e8a.l, d0
0014F2|subq.w|#$1, d0
0014F4|unlk|a6
0014F6|rts|
0014F8|link.w|a6, #$fff0
0014FC|movem.l|d6-d7/a4-a5, (a7)
001500|move.w|$8(a6), d7
001504|move.w|$a(a6), d6
001508|cmpi.w|#$66, d7
00150C|beq.b|$1514
00150E|cmpi.w|#$46, d7
001512|bne.b|$151c
001514|move.l|#$8855, d0
00151A|bra.b|$158c
00151C|cmpi.w|#$68, d7
001520|bne.b|$1524
001522|moveq|#$77, d7
001524|move.w|d7, -(a7)
001526|movea.l|#$8858, a4
00152C|move.l|a4, d0
00152E|move.l|d0, -(a7)
001530|jsr|$5e00.l
001536|addq.w|#$6, a7
001538|movea.l|d0, a5
00153A|move.l|a5, d0
00153C|bne.b|$1546
00153E|move.l|#$885d, d0
001544|bra.b|$158c
001546|move.l|a5, d0
001548|sub.l|a4, d0
00154A|move.w|d0, d7
00154C|move.w|d6, -(a7)
00154E|movea.l|#$885f, a4
001554|move.l|a4, d0
001556|move.l|d0, -(a7)
001558|jsr|$5e00.l
00155E|addq.w|#$6, a7
001560|movea.l|d0, a5
001562|move.l|a5, d0
001564|bne.b|$156e
001566|move.l|#$8864, d0
00156C|bra.b|$158c
00156E|move.l|a5, d0
001570|sub.l|a4, d0
001572|move.w|d0, d6
001574|move.w|d6, d1
001576|ext.l|d1
001578|lsl.l|#$2, d1
00157A|move.w|d7, d0
00157C|ext.l|d0
00157E|lsl.l|#$4, d0
001580|add.l|d1, d0
001582|movea.l|d0, a0
001584|adda.l|#$8868, a0
00158A|move.l|(a0), d0
00158C|movem.l|-$10(a6), d6-d7/a4-a5
001592|unlk|a6
001594|rts|
001596|link.w|a6, #$0
00159A|jsr|$15f6.l
0015A0|move.l|$a(a6), -(a7)
0015A4|move.w|$8(a6), -(a7)
0015A8|jsr|$1650.l
0015AE|addq.w|#$6, a7
0015B0|move.l|#$19a0, -(a7)
0015B6|moveq|#$24, d0
0015B8|move.w|d0, -(a7)
0015BA|jsr|$768c.l
0015C0|addq.w|#$6, a7
0015C2|move.l|#$1, -(a7)
0015C8|moveq|#$25, d0
0015CA|move.w|d0, -(a7)
0015CC|jsr|$768c.l
0015D2|addq.w|#$6, a7
0015D4|jsr|$1e6e.l
0015DA|unlk|a6
0015DC|rts|
0015DE|link.w|a6, #$0
0015E2|jsr|$256a.l
0015E8|clr.w|-(a7)
0015EA|jsr|$7162.l
0015F0|addq.w|#$2, a7
0015F2|unlk|a6
0015F4|rts|
0015F6|link.w|a6, #$fffc
0015FA|movem.l|d7, (a7)
0015FE|clr.w|d7
001600|cmpi.w|#$3, d7
001604|bge.b|$1626
001606|move.l|#$93e8, -(a7)
00160C|move.w|d7, d0
00160E|ext.l|d0
001610|lsl.l|#$6, d0
001612|addi.l|#$a1a6, d0
001618|move.l|d0, -(a7)
00161A|jsr|$60be.l
001620|addq.w|#$8, a7
001622|addq.w|#$1, d7
001624|bra.b|$1600
001626|move.l|#$93eb, -(a7)
00162C|move.l|#$a1e6, -(a7)
001632|jsr|$60be.l
001638|addq.w|#$8, a7
00163A|jsr|$36be.l
001640|jsr|$4e78.l
001646|movem.l|-$4(a6), d7
00164C|unlk|a6
00164E|rts|
001650|link.w|a6, #$ffec
001654|movem.l|d4-d7/a5, (a7)
001658|clr.w|d6
00165A|clr.w|d4
00165C|cmpi.w|#$1, $8(a6)
001662|ble.b|$16d0
001664|movea.l|$a(a6), a0
001668|move.l|$4(a0), d0
00166C|movea.l|d0, a5
00166E|cmpi.b|#$2d, (a5)+
001672|bne.b|$16d0
001674|move.b|(a5)+, d0
001676|ext.w|d0
001678|move.w|d0, d7
00167A|beq.b|$16c6
00167C|move.w|d7, d0
00167E|subi.w|#$63, d0
001682|cmpi.w|#$11, d0
001686|bhi.b|$16be
001688|lsl.w|#$2, d0
00168A|movea.w|d0, a0
00168C|adda.l|#$8360, a0
001692|movea.l|(a0), a0
001694|jmp|(a0)
001696|bra.b|$1674
001698|tst.w|d6
00169A|beq.b|$16a2
00169C|jsr|$198a.l
0016A2|move.w|d7, d6
0016A4|bra.b|$1674
0016A6|moveq|#$1, d0
0016A8|move.w|d0, $a27a.l
0016AE|bra.b|$1674
0016B0|moveq|#$1, d0
0016B2|move.w|d0, $a27c.l
0016B8|bra.b|$1674
0016BA|moveq|#$1, d4
0016BC|bra.b|$1674
0016BE|jsr|$198a.l
0016C4|bra.b|$1674
0016C6|subq.w|#$1, $8(a6)
0016CA|addq.l|#$4, $a(a6)
0016CE|bra.b|$165c
0016D0|move.w|d6, d0
0016D2|movea.l|#$83d8, a0
0016D8|move.w|#$6, d1
0016DC|bra.b|$16e0
0016DE|addq.w|#$4, a0
0016E0|cmp.w|(a0)+, d0
0016E2|dbeq|d1, $16de
0016E6|movea.l|(a0), a0
0016E8|jmp|(a0)
0016EA|bra.w|$1916
0016EE|move.w|$8(a6), d0
0016F2|subq.w|#$1, d0
0016F4|cmpi.w|#$2, d0
0016F8|bhi.w|$1910
0016FC|lsl.w|#$2, d0
0016FE|movea.w|d0, a0
001700|adda.l|#$83a8, a0
001706|bra.b|$16e6
001708|moveq|#$3, d0
00170A|move.w|d0, -(a7)
00170C|move.l|#$939e, -(a7)
001712|jsr|$19ee.l
001718|addq.w|#$6, a7
00171A|move.l|#$93a4, -(a7)
001720|jsr|$1bb4.l
001726|addq.w|#$4, a7
001728|bra.w|$1916
00172C|moveq|#$3, d0
00172E|move.w|d0, -(a7)
001730|movea.l|$a(a6), a0
001734|move.l|$4(a0), -(a7)
001738|jsr|$19ee.l
00173E|addq.w|#$6, a7
001740|moveq|#$4, d0
001742|move.w|d0, -(a7)
001744|move.l|#$93a4, -(a7)
00174A|jsr|$71d0.l
001750|addq.w|#$6, a7
001752|tst.w|d0
001754|blt.w|$1916
001758|bra.b|$171a
00175A|moveq|#$3, d0
00175C|move.w|d0, -(a7)
00175E|movea.l|$a(a6), a0
001762|move.l|$4(a0), -(a7)
001766|jsr|$19ee.l
00176C|addq.w|#$6, a7
00176E|movea.l|$a(a6), a0
001772|move.l|$8(a0), -(a7)
001776|bra.b|$1720
001778|move.w|$8(a6), d0
00177C|subq.w|#$1, d0
00177E|cmpi.w|#$2, d0
001782|bhi.w|$1910
001786|lsl.w|#$2, d0
001788|movea.w|d0, a0
00178A|adda.l|#$83b4, a0
001790|bra.w|$16e6
001794|movea.l|$a(a6), a0
001798|move.l|$4(a0), -(a7)
00179C|bra.b|$1720
00179E|cmpi.w|#$2, $8(a6)
0017A4|bge.b|$17ac
0017A6|jsr|$198a.l
0017AC|moveq|#$3, d0
0017AE|move.w|d0, -(a7)
0017B0|movea.l|$a(a6), a0
0017B4|move.l|$4(a0), -(a7)
0017B8|jsr|$19ee.l
0017BE|addq.w|#$6, a7
0017C0|clr.w|-(a7)
0017C2|clr.l|-(a7)
0017C4|clr.l|-(a7)
0017C6|move.l|$a(a6), d0
0017CA|move.l|d0, -(a7)
0017CC|move.w|#$4, d0
0017D0|ext.l|d0
0017D2|add.l|d0, (a7)
0017D4|move.l|(a7)+, d0
0017D6|move.l|d0, -(a7)
0017D8|jsr|$23c0.l
0017DE|lea.l|$e(a7), a7
0017E2|tst.w|d0
0017E4|beq.b|$17f2
0017E6|jsr|$2544.l
0017EC|tst.w|d0
0017EE|bne.w|$1916
0017F2|jsr|$15de.l
0017F8|bra.w|$1916
0017FC|moveq|#$1, d0
0017FE|move.w|d0, $a298.l
001804|move.w|$8(a6), d0
001808|cmpi.w|#$2, d0
00180C|beq.b|$1818
00180E|cmpi.w|#$3, d0
001812|beq.b|$182a
001814|bra.w|$1910
001818|movea.l|$a(a6), a0
00181C|move.l|$4(a0), -(a7)
001820|jsr|$1caa.l
001826|bra.w|$1726
00182A|moveq|#$1, d0
00182C|move.w|d0, -(a7)
00182E|movea.l|$a(a6), a0
001832|move.l|$4(a0), -(a7)
001836|jsr|$19ee.l
00183C|addq.w|#$6, a7
00183E|movea.l|$a(a6), a0
001842|move.l|$8(a0), -(a7)
001846|bra.b|$1820
001848|move.w|$8(a6), d0
00184C|subq.w|#$1, d0
00184E|cmpi.w|#$2, d0
001852|bhi.w|$1910
001856|lsl.w|#$2, d0
001858|movea.w|d0, a0
00185A|adda.l|#$83c0, a0
001860|bra.w|$16e6
001864|moveq|#$1, d0
001866|move.w|d0, -(a7)
001868|move.l|#$93ee, -(a7)
00186E|jsr|$19ee.l
001874|addq.w|#$6, a7
001876|clr.l|-(a7)
001878|jsr|$1ea.l
00187E|bra.w|$1726
001882|movea.l|$a(a6), a0
001886|move.l|$4(a0), -(a7)
00188A|jsr|$19ee.l
001890|addq.w|#$4, a7
001892|bra.b|$1876
001894|moveq|#$1, d0
001896|move.w|d0, -(a7)
001898|movea.l|$a(a6), a0
00189C|move.l|$4(a0), -(a7)
0018A0|jsr|$19ee.l
0018A6|addq.w|#$6, a7
0018A8|movea.l|$a(a6), a0
0018AC|move.l|$8(a0), -(a7)
0018B0|bra.b|$1878
0018B2|move.w|$8(a6), d0
0018B6|subq.w|#$1, d0
0018B8|cmpi.w|#$2, d0
0018BC|bhi.b|$1910
0018BE|lsl.w|#$2, d0
0018C0|movea.w|d0, a0
0018C2|adda.l|#$83cc, a0
0018C8|bra.w|$16e6
0018CC|moveq|#$3, d0
0018CE|move.w|d0, -(a7)
0018D0|move.l|#$939e, -(a7)
0018D6|jsr|$19ee.l
0018DC|addq.w|#$6, a7
0018DE|bra.b|$1916
0018E0|moveq|#$3, d0
0018E2|move.w|d0, -(a7)
0018E4|movea.l|$a(a6), a0
0018E8|move.l|$4(a0), -(a7)
0018EC|bra.b|$18d6
0018EE|moveq|#$1, d0
0018F0|move.w|d0, -(a7)
0018F2|movea.l|$a(a6), a0
0018F6|move.l|$4(a0), -(a7)
0018FA|jsr|$19ee.l
001900|addq.w|#$6, a7
001902|moveq|#$2, d0
001904|move.w|d0, -(a7)
001906|movea.l|$a(a6), a0
00190A|move.l|$8(a0), -(a7)
00190E|bra.b|$18d6
001910|jsr|$198a.l
001916|tst.w|d4
001918|beq.b|$1980
00191A|moveq|#$2, d0
00191C|move.w|d0, -(a7)
00191E|move.l|#$93aa, -(a7)
001924|jsr|$7450.l
00192A|addq.w|#$6, a7
00192C|move.w|d0, d5
00192E|bge.b|$1944
001930|move.l|#$93aa, -(a7)
001936|move.l|#$93f6, -(a7)
00193C|jsr|$4966.l
001942|addq.w|#$8, a7
001944|move.b|$9d6f.l, d0
00194A|ext.w|d0
00194C|move.w|d0, -(a7)
00194E|move.w|d5, -(a7)
001950|jsr|$735e.l
001956|addq.w|#$4, a7
001958|move.b|$9d89.l, d0
00195E|ext.w|d0
001960|move.w|d0, -(a7)
001962|move.w|d5, -(a7)
001964|jsr|$735e.l
00196A|addq.w|#$4, a7
00196C|move.b|$9da3.l, d0
001972|ext.w|d0
001974|move.w|d0, -(a7)
001976|move.w|d5, -(a7)
001978|jsr|$735e.l
00197E|addq.w|#$4, a7
001980|movem.l|-$14(a6), d4-d7/a5
001986|unlk|a6
001988|rts|
00198A|link.w|a6, #$0
00198E|move.l|#$9405, -(a7)
001994|jsr|$4966.l
00199A|addq.w|#$4, a7
00199C|unlk|a6
00199E|rts|
0019A0|link.w|a6, #$0
0019A4|addq.w|#$1, $a26c.l
0019AA|unlk|a6
0019AC|rts|
0019AE|link.w|a6, #$fffc
0019B2|movem.l|d7, (a7)
0019B6|move.w|$a26c.l, d7
0019BC|beq.b|$19dc
0019BE|tst.w|$a280.l
0019C4|beq.b|$19ce
0019C6|moveq|#$1, d0
0019C8|move.w|d0, $a280.l
0019CE|move.l|#$9438, -(a7)
0019D4|jsr|$4a22.l
0019DA|addq.w|#$4, a7
0019DC|clr.w|$a26c.l
0019E2|move.w|d7, d0
0019E4|movem.l|-$4(a6), d7
0019EA|unlk|a6
0019EC|rts|
0019EE|link.w|a6, #$ffd0
0019F2|move.w|$c(a6), d0
0019F6|andi.w|#$2, d0
0019FA|beq.b|$1a04
0019FC|move.w|$a27a.l, -(a7)
001A02|bra.b|$1a08
001A04|moveq|#$1, d0
001A06|move.w|d0, -(a7)
001A08|move.l|$8(a6), -(a7)
001A0C|jsr|$1cfe.l
001A12|addq.w|#$6, a7
001A14|move.l|d0, $a074.l
001A1A|move.w|$c(a6), -(a7)
001A1E|pea.l|-$30(a6)
001A22|jsr|$4b2a.l
001A28|addq.w|#$6, a7
001A2A|tst.w|d0
001A2C|beq.b|$1a68
001A2E|move.w|$c(a6), -(a7)
001A32|pea.l|-$30(a6)
001A36|jsr|$4c70.l
001A3C|addq.w|#$6, a7
001A3E|tst.w|d0
001A40|beq.b|$1a68
001A42|move.w|$c(a6), -(a7)
001A46|pea.l|-$30(a6)
001A4A|jsr|$4c7a.l
001A50|addq.w|#$6, a7
001A52|tst.w|d0
001A54|beq.b|$1a68
001A56|move.l|$8(a6), -(a7)
001A5A|move.l|#$9442, -(a7)
001A60|jsr|$4966.l
001A66|addq.w|#$8, a7
001A68|movea.l|$a074.l, a0
001A6E|move.b|$16(a0), d0
001A72|ext.w|d0
001A74|andi.w|#$80, d0
001A78|beq.b|$1a8c
001A7A|move.l|$8(a6), -(a7)
001A7E|move.l|#$9455, -(a7)
001A84|jsr|$4966.l
001A8A|addq.w|#$8, a7
001A8C|moveq|#$1, d0
001A8E|move.w|d0, $a272.l
001A94|move.w|$c(a6), d0
001A98|andi.w|#$1, d0
001A9C|beq.b|$1ac6
001A9E|tst.l|$a294.l
001AA4|beq.b|$1ac6
001AA6|move.l|$a074.l, $a078.l
001AB0|move.w|-$2e(a6), $a07c.l
001AB8|tst.w|$a27c.l
001ABE|bne.b|$1ac6
001AC0|jsr|$1ae8.l
001AC6|move.w|$c(a6), d0
001ACA|andi.w|#$2, d0
001ACE|beq.b|$1ae4
001AD0|move.l|$8(a6), $a09a.l
001AD8|pea.l|-$30(a6)
001ADC|jsr|$110.l
001AE2|addq.w|#$4, a7
001AE4|unlk|a6
001AE6|rts|
001AE8|link.w|a6, #$ffe2
001AEC|movem.l|d7/a5, (a7)
001AF0|move.w|$a296.l, d0
001AF6|muls.w|#$6, d0
001AFA|move.w|d0, -(a7)
001AFC|jsr|$4932.l
001B02|addq.w|#$2, a7
001B04|move.l|d0, $a092.l
001B0A|beq.b|$1b76
001B0C|move.w|$a296.l, d0
001B12|move.w|d0, d7
001B14|movea.l|$a092.l, a5
001B1A|move.w|d7, d0
001B1C|subq.w|#$1, d7
001B1E|tst.w|d0
001B20|beq.b|$1b76
001B22|move.l|a5, d0
001B24|sub.l|$a092.l, d0
001B2A|divs.w|#$6, d0
001B2E|move.w|d0, -(a7)
001B30|pea.l|-$16(a6)
001B34|jsr|$4d70.l
001B3A|addq.w|#$6, a7
001B3C|tst.w|d0
001B3E|beq.b|$1b56
001B40|move.l|$a092.l, -(a7)
001B46|jsr|$6058.l
001B4C|addq.w|#$4, a7
001B4E|clr.l|$a092.l
001B54|bra.b|$1b76
001B56|pea.l|-$16(a6)
001B5A|jsr|$1b80.l
001B60|addq.w|#$4, a7
001B62|move.b|d0, (a5)
001B64|move.w|-$6(a6), d0
001B68|move.b|d0, $1(a5)
001B6C|move.l|-$4(a6), $2(a5)
001B72|addq.l|#$6, a5
001B74|bra.b|$1b1a
001B76|movem.l|-$1e(a6), d7/a5
001B7C|unlk|a6
001B7E|rts|
001B80|link.w|a6, #$fff4
001B84|movem.l|d6-d7/a5, (a7)
001B88|clr.w|d7
001B8A|moveq|#$10, d6
001B8C|movea.l|$8(a6), a5
001B90|cmpi.b|#$5f, (a5)
001B94|beq.b|$1b9c
001B96|move.b|(a5), d0
001B98|ext.w|d0
001B9A|add.w|d0, d7
001B9C|tst.b|(a5)+
001B9E|beq.b|$1ba4
001BA0|subq.w|#$1, d6
001BA2|bne.b|$1b90
001BA4|move.w|d7, d0
001BA6|andi.w|#$ff, d0
001BAA|movem.l|-$c(a6), d6-d7/a5
001BB0|unlk|a6
001BB2|rts|
001BB4|link.w|a6, #$0
001BB8|jsr|$1e06.l
001BBE|moveq|#$1, d0
001BC0|move.w|d0, -(a7)
001BC2|move.l|#$b40, -(a7)
001BC8|move.l|#$af6, -(a7)
001BCE|clr.l|-(a7)
001BD0|move.l|#$7fffffff, -(a7)
001BD6|clr.l|-(a7)
001BD8|clr.l|-(a7)
001BDA|jsr|$1d86.l
001BE0|lea.l|$1a(a7), a7
001BE4|move.l|d0, $a086.l
001BEA|clr.w|-(a7)
001BEC|move.l|#$b40, -(a7)
001BF2|move.l|#$af6, -(a7)
001BF8|clr.l|-(a7)
001BFA|move.l|#$7fffffff, -(a7)
001C00|clr.l|-(a7)
001C02|clr.l|-(a7)
001C04|jsr|$1d86.l
001C0A|lea.l|$1a(a7), a7
001C0E|move.l|d0, $a08a.l
001C14|moveq|#$2, d0
001C16|move.w|d0, -(a7)
001C18|move.l|#$b40, -(a7)
001C1E|move.l|#$af6, -(a7)
001C24|clr.l|-(a7)
001C26|move.l|#$7fffffff, -(a7)
001C2C|clr.l|-(a7)
001C2E|clr.l|-(a7)
001C30|jsr|$1d86.l
001C36|lea.l|$1a(a7), a7
001C3A|move.l|d0, $a08e.l
001C40|jsr|$254.l
001C46|jsr|$1c50.l
001C4C|unlk|a6
001C4E|rts|
001C50|link.w|a6, #$fffe
001C54|move.l|#$9472, $a0a2.l
001C5E|jsr|$4ef8.l
001C64|move.w|d0, -$2(a6)
001C68|tst.w|-$2(a6)
001C6C|ble.b|$1c76
001C6E|cmpi.w|#$30, -$2(a6)
001C74|ble.b|$1c88
001C76|move.l|#$9476, -(a7)
001C7C|jsr|$49ee.l
001C82|addq.w|#$4, a7
001C84|clr.w|d0
001C86|bra.b|$1ca6
001C88|move.w|-$2(a6), d1
001C8C|subq.w|#$1, d1
001C8E|ext.l|d1
001C90|lsl.l|#$2, d1
001C92|movea.l|d1, a0
001C94|adda.l|#$9aa4, a0
001C9A|move.l|(a0), d0
001C9C|move.l|d0, $a0a2.l
001CA2|move.w|-$2(a6), d0
001CA6|unlk|a6
001CA8|rts|
001CAA|link.w|a6, #$0
001CAE|move.w|$a27a.l, -(a7)
001CB4|move.l|$8(a6), -(a7)
001CB8|jsr|$1cfe.l
001CBE|addq.w|#$6, a7
001CC0|move.l|d0, $a074.l
001CC6|clr.w|-(a7)
001CC8|move.l|#$48c6, -(a7)
001CCE|move.l|#$4874, -(a7)
001CD4|clr.l|-(a7)
001CD6|move.l|#$7fffffff, -(a7)
001CDC|clr.l|-(a7)
001CDE|clr.l|-(a7)
001CE0|jsr|$1d86.l
001CE6|lea.l|$1a(a7), a7
001CEA|move.l|d0, $a086.l
001CF0|move.l|$a086.l, $a08a.l
001CFA|unlk|a6
001CFC|rts|
001CFE|link.w|a6, #$fffc
001D02|movem.l|a5, (a7)
001D06|tst.w|$c(a6)
001D0A|beq.b|$1d38
001D0C|move.l|#$9485, -(a7)
001D12|move.l|$8(a6), -(a7)
001D16|jsr|$6732.l
001D1C|addq.w|#$8, a7
001D1E|movea.l|d0, a5
001D20|move.l|a5, d0
001D22|bne.b|$1d7a
001D24|move.l|$8(a6), -(a7)
001D28|move.l|#$94a4, -(a7)
001D2E|jsr|$4966.l
001D34|addq.w|#$8, a7
001D36|bra.b|$1d7c
001D38|move.l|#$9488, -(a7)
001D3E|move.l|$8(a6), -(a7)
001D42|jsr|$6732.l
001D48|addq.w|#$8, a7
001D4A|movea.l|d0, a5
001D4C|move.l|a5, d0
001D4E|bne.b|$1d7a
001D50|move.l|#$948c, -(a7)
001D56|move.l|$8(a6), -(a7)
001D5A|jsr|$6732.l
001D60|addq.w|#$8, a7
001D62|movea.l|d0, a5
001D64|move.l|a5, d0
001D66|beq.b|$1d24
001D68|move.l|$8(a6), -(a7)
001D6C|move.l|#$948f, -(a7)
001D72|jsr|$49ee.l
001D78|addq.w|#$8, a7
001D7A|move.l|a5, d0
001D7C|movem.l|-$4(a6), a5
001D82|unlk|a6
001D84|rts|
001D86|link.w|a6, #$fffc
001D8A|movem.l|a5, (a7)
001D8E|moveq|#$1a, d0
001D90|move.w|d0, -(a7)
001D92|jsr|$4932.l
001D98|addq.w|#$2, a7
001D9A|movea.l|d0, a5
001D9C|move.l|$8(a6), (a5)
001DA0|move.l|$c(a6), $4(a5)
001DA6|move.l|$10(a6), d0
001DAA|add.l|$c(a6), d0
001DAE|move.l|d0, $8(a5)
001DB2|move.l|$14(a6), $c(a5)
001DB8|move.l|$18(a6), $10(a5)
001DBE|move.l|$1c(a6), $14(a5)
001DC4|move.w|$20(a6), $18(a5)
001DCA|move.l|a5, d0
001DCC|movem.l|-$4(a6), a5
001DD2|unlk|a6
001DD4|rts|
001DD6|link.w|a6, #$fff4
001DDA|movem.l|a3-a5, (a7)
001DDE|movea.l|$8(a6), a5
001DE2|movea.l|$c(a6), a4
001DE6|cmpa.l|a4, a5
001DE8|beq.b|$1dfa
001DEA|movea.l|(a5), a3
001DEC|move.l|a5, -(a7)
001DEE|jsr|$6058.l
001DF4|addq.w|#$4, a7
001DF6|movea.l|a3, a5
001DF8|bra.b|$1de6
001DFA|move.l|a5, d0
001DFC|movem.l|-$c(a6), a3-a5
001E02|unlk|a6
001E04|rts|
001E06|link.w|a6, #$fff8
001E0A|movem.l|d7/a3, (a7)
001E0E|clr.w|d7
001E10|move.l|$a086.l, d0
001E16|cmp.l|$a08a.l, d0
001E1C|bne.b|$1e30
001E1E|move.w|d7, d0
001E20|addq.w|#$1, d7
001E22|ext.l|d0
001E24|lsl.l|#$2, d0
001E26|movea.l|d0, a0
001E28|adda.l|#$a086, a0
001E2E|clr.l|(a0)
001E30|cmpi.w|#$3, d7
001E34|bge.b|$1e64
001E36|move.w|d7, d0
001E38|ext.l|d0
001E3A|lsl.l|#$2, d0
001E3C|movea.l|d0, a3
001E3E|adda.l|#$a086, a3
001E44|clr.l|-(a7)
001E46|move.w|d7, d0
001E48|ext.l|d0
001E4A|lsl.l|#$2, d0
001E4C|movea.l|d0, a0
001E4E|adda.l|#$a086, a0
001E54|move.l|(a0), -(a7)
001E56|jsr|$1dd6.l
001E5C|addq.w|#$8, a7
001E5E|move.l|d0, (a3)
001E60|addq.w|#$1, d7
001E62|bra.b|$1e30
001E64|movem.l|-$8(a6), d7/a3
001E6A|unlk|a6
001E6C|rts|
001E6E|link.w|a6, #$ffe6
001E72|movem.l|d3-d7/a5, (a7)
001E76|clr.w|d5
001E78|move.l|#$94b4, -(a7)
001E7E|jsr|$2640.l
001E84|addq.w|#$4, a7
001E86|clr.w|$a266.l
001E8C|clr.w|d6
001E8E|tst.w|$a282.l
001E94|beq.b|$1eb8
001E96|cmpi.w|#$4, $a282.l
001E9E|beq.b|$1eb8
001EA0|moveq|#$1, d0
001EA2|move.w|d0, $a266.l
001EA8|cmpi.w|#$2, $a282.l
001EB0|bne.b|$1eb8
001EB2|jsr|$a44.l
001EB8|jsr|$464.l
001EBE|move.l|d0, d4
001EC0|moveq|#$10, d7
001EC2|movea.l|#$9ef0, a5
001EC8|move.w|d7, d0
001ECA|subq.w|#$1, d7
001ECC|tst.w|d0
001ECE|beq.w|$1f5e
001ED2|tst.w|(a5)
001ED4|bne.b|$1edc
001ED6|adda.w|#$18, a5
001EDA|bra.b|$1ec8
001EDC|move.l|$2(a5), $a284.l
001EE4|moveq|#$2, d0
001EE6|move.w|d0, -(a7)
001EE8|pea.l|$16(a5)
001EEC|moveq|#$1, d0
001EEE|move.w|d0, -(a7)
001EF0|jsr|$42ac.l
001EF6|addq.w|#$8, a7
001EF8|tst.w|d0
001EFA|bne.b|$1f20
001EFC|move.l|#$94b8, -(a7)
001F02|move.l|#$9d8c, -(a7)
001F08|jsr|$61f6.l
001F0E|addq.w|#$8, a7
001F10|move.l|$2(a5), -(a7)
001F14|jsr|$49a6.l
001F1A|addq.w|#$4, a7
001F1C|bra.w|$2198
001F20|tst.w|d5
001F22|beq.b|$1f34
001F24|cmp.l|$2(a5), d4
001F28|bne.b|$1f34
001F2A|moveq|#$1, d0
001F2C|move.w|d0, $a266.l
001F32|bra.b|$1ed6
001F34|move.l|$2(a5), $a284.l
001F3C|moveq|#$2, d0
001F3E|move.w|d0, -(a7)
001F40|move.l|#$8866, -(a7)
001F46|moveq|#$1, d0
001F48|move.w|d0, -(a7)
001F4A|jsr|$42e6.l
001F50|addq.w|#$8, a7
001F52|tst.w|d0
001F54|bne.b|$1ed6
001F56|move.l|#$94c5, -(a7)
001F5C|bra.b|$1f02
001F5E|clr.w|d5
001F60|move.l|d4, -(a7)
001F62|jsr|$ac0.l
001F68|addq.w|#$4, a7
001F6A|tst.w|d0
001F6C|beq.b|$1f70
001F6E|moveq|#$1, d6
001F70|jsr|$990.l
001F76|tst.w|d0
001F78|beq.w|$2198
001F7C|clr.w|$8740.l
001F82|clr.w|-(a7)
001F84|move.l|#$1, -(a7)
001F8A|move.w|$a274.l, -(a7)
001F90|tst.w|$a266.l
001F96|beq.b|$1f9c
001F98|moveq|#$9, d0
001F9A|bra.b|$1f9e
001F9C|moveq|#$7, d0
001F9E|move.w|d0, -(a7)
001FA0|jsr|$537a.l
001FA6|lea.l|$a(a7), a7
001FAA|tst.w|$8740.l
001FB0|beq.b|$1fca
001FB2|move.w|$8740.l, -(a7)
001FB8|move.l|#$94d5, -(a7)
001FBE|jsr|$49ee.l
001FC4|addq.w|#$6, a7
001FC6|bra.w|$2198
001FCA|jsr|$25a8.l
001FD0|tst.w|d0
001FD2|beq.w|$2198
001FD6|jsr|$932.l
001FDC|tst.w|d0
001FDE|beq.w|$2198
001FE2|jsr|$254.l
001FE8|tst.w|d0
001FEA|beq.w|$2198
001FEE|jsr|$1c50.l
001FF4|move.w|d0, -$2(a6)
001FF8|beq.w|$2198
001FFC|moveq|#$10, d7
001FFE|movea.l|#$9ef0, a5
002004|move.w|d7, d0
002006|subq.w|#$1, d7
002008|tst.w|d0
00200A|beq.b|$2040
00200C|tst.w|(a5)
00200E|bne.b|$2016
002010|adda.w|#$18, a5
002014|bra.b|$2004
002016|move.l|$2(a5), $a284.l
00201E|moveq|#$2, d0
002020|move.w|d0, -(a7)
002022|pea.l|$16(a5)
002026|moveq|#$1, d0
002028|move.w|d0, -(a7)
00202A|jsr|$42e6.l
002030|addq.w|#$8, a7
002032|tst.w|d0
002034|bne.b|$2010
002036|move.l|#$94e7, -(a7)
00203C|bra.w|$1f02
002040|cmpi.w|#$2c, -$2(a6)
002046|beq.b|$2052
002048|move.l|#$94fd, -(a7)
00204E|bra.w|$1e7e
002052|jsr|$464.l
002058|subq.l|#$2, d0
00205A|move.l|d0, d4
00205C|tst.w|$a266.l
002062|beq.b|$2068
002064|tst.w|d6
002066|beq.b|$2094
002068|moveq|#$10, d7
00206A|movea.l|#$9ef0, a5
002070|move.w|d7, d0
002072|subq.w|#$1, d7
002074|tst.w|d0
002076|beq.b|$2094
002078|tst.w|(a5)
00207A|bne.b|$2082
00207C|adda.w|#$18, a5
002080|bra.b|$2070
002082|cmp.l|$2(a5), d4
002086|bne.b|$207c
002088|move.l|d4, -(a7)
00208A|jsr|$472.l
002090|addq.w|#$4, a7
002092|moveq|#$1, d5
002094|move.w|$a282.l, d0
00209A|subq.w|#$1, d0
00209C|cmpi.w|#$2, d0
0020A0|bhi.b|$20fc
0020A2|lsl.w|#$2, d0
0020A4|movea.w|d0, a0
0020A6|adda.l|#$8402, a0
0020AC|movea.l|(a0), a0
0020AE|jmp|(a0)
0020B0|bra.b|$20fc
0020B2|move.l|$a09e.l, -(a7)
0020B8|jsr|$2640.l
0020BE|addq.w|#$4, a7
0020C0|subq.w|#$1, $a280.l
0020C6|bne.w|$1e86
0020CA|move.l|#$9504, -(a7)
0020D0|bra.w|$1e7e
0020D4|clr.w|d7
0020D6|movea.l|#$9ef0, a5
0020DC|cmpi.w|#$10, d7
0020E0|bge.b|$20ee
0020E2|andi.w|#$fffb, (a5)
0020E6|addq.w|#$1, d7
0020E8|adda.w|#$18, a5
0020EC|bra.b|$20dc
0020EE|moveq|#$4, d0
0020F0|move.w|d0, $a282.l
0020F6|jsr|$a7e.l
0020FC|move.l|a5, d0
0020FE|bne.b|$2118
002100|tst.w|$a266.l
002106|beq.b|$210e
002108|tst.w|d6
00210A|beq.w|$1e86
00210E|move.l|#$9508, -(a7)
002114|bra.w|$1e7e
002118|jsr|$482.l
00211E|move.l|d0, d3
002120|move.w|(a5), d0
002122|andi.w|#$4, d0
002126|beq.b|$216c
002128|tst.l|$a(a5)
00212C|beq.b|$2134
00212E|cmp.l|$a(a5), d3
002132|bne.b|$216c
002134|andi.w|#$fffb, (a5)
002138|cmpi.w|#$4, $a282.l
002140|bne.b|$216c
002142|moveq|#$2, d0
002144|move.w|d0, $a282.l
00214A|move.l|$a09e.l, -(a7)
002150|jsr|$2640.l
002156|addq.w|#$4, a7
002158|subq.w|#$1, $a280.l
00215E|bne.w|$1e86
002162|move.l|#$950f, -(a7)
002168|bra.w|$1e7e
00216C|move.w|(a5), d0
00216E|andi.w|#$2, d0
002172|beq.b|$2186
002174|cmp.l|$6(a5), d3
002178|bne.b|$2186
00217A|andi.w|#$fffd, (a5)
00217E|move.l|$12(a5), -(a7)
002182|bra.w|$1e7e
002186|move.w|(a5), d0
002188|andi.w|#$1, d0
00218C|beq.w|$1e86
002190|move.l|$e(a5), -(a7)
002194|bra.w|$1e7e
002198|jsr|$256a.l
00219E|jsr|$21b8.l
0021A4|jsr|$36be.l
0021AA|bra.w|$1e76
0021AE|movem.l|-$1a(a6), d3-d7/a5
0021B4|unlk|a6
0021B6|rts|
0021B8|link.w|a6, #$ffd0
0021BC|jsr|$1e06.l
0021C2|clr.w|$a272.l
0021C8|clr.w|-(a7)
0021CA|clr.l|-(a7)
0021CC|move.l|$a074.l, -(a7)
0021D2|jsr|$68dc.l
0021D8|lea.l|$a(a7), a7
0021DC|clr.w|-(a7)
0021DE|pea.l|-$30(a6)
0021E2|jsr|$4b2a.l
0021E8|addq.w|#$6, a7
0021EA|tst.w|d0
0021EC|beq.b|$2220
0021EE|clr.w|-(a7)
0021F0|pea.l|-$30(a6)
0021F4|jsr|$4c70.l
0021FA|addq.w|#$6, a7
0021FC|tst.w|d0
0021FE|beq.b|$2220
002200|clr.w|-(a7)
002202|pea.l|-$30(a6)
002206|jsr|$4c7a.l
00220C|addq.w|#$6, a7
00220E|tst.w|d0
002210|beq.b|$2220
002212|move.l|#$9513, -(a7)
002218|jsr|$4966.l
00221E|addq.w|#$4, a7
002220|moveq|#$1, d0
002222|move.w|d0, $a272.l
002228|pea.l|-$30(a6)
00222C|jsr|$110.l
002232|addq.w|#$4, a7
002234|moveq|#$1, d0
002236|unlk|a6
002238|rts|
00223A|link.w|a6, #$ff96
00223E|movem.l|d7/a4-a5, (a7)
002242|jsr|$256a.l
002248|tst.w|$a272.l
00224E|bne.b|$2264
002250|move.l|#$952b, -(a7)
002256|jsr|$4a22.l
00225C|addq.w|#$4, a7
00225E|moveq|#$1, d0
002260|bra.w|$23b6
002264|clr.l|-$4(a6)
002268|clr.l|-$8(a6)
00226C|clr.w|-$5a(a6)
002270|clr.w|-$5c(a6)
002274|clr.w|-$5e(a6)
002278|movea.l|#$a0a6, a5
00227E|movea.l|#$a0a6, a4
002284|move.b|(a5)+, d0
002286|ext.w|d0
002288|move.w|d0, d7
00228A|cmpi.w|#$a, d7
00228E|beq.w|$2366
002292|move.w|d7, d0
002294|cmpi.w|#$3c, d0
002298|beq.b|$22c6
00229A|cmpi.w|#$3e, d0
00229E|beq.b|$22cc
0022A0|cmpi.w|#$13, -$5e(a6)
0022A6|blt.b|$22b0
0022A8|move.l|#$9539, -(a7)
0022AE|bra.b|$2256
0022B0|move.w|-$5e(a6), d0
0022B4|addq.w|#$1, -$5e(a6)
0022B8|ext.l|d0
0022BA|lsl.l|#$2, d0
0022BC|movea.l|d0, a0
0022BE|adda.l|a6, a0
0022C0|move.l|a4, -$58(a0)
0022C4|bra.b|$22e8
0022C6|move.l|a4, -$4(a6)
0022CA|bra.b|$22e2
0022CC|move.l|a4, -$8(a6)
0022D0|move.b|(a5)+, d0
0022D2|ext.w|d0
0022D4|move.w|d0, d7
0022D6|cmpi.w|#$3e, d0
0022DA|bne.b|$22e8
0022DC|moveq|#$1, d0
0022DE|move.w|d0, -$5c(a6)
0022E2|move.b|(a5)+, d0
0022E4|ext.w|d0
0022E6|move.w|d0, d7
0022E8|tst.w|-$5a(a6)
0022EC|bne.b|$230c
0022EE|move.w|d7, d0
0022F0|andi.w|#$ff80, d0
0022F4|bne.b|$230c
0022F6|move.w|d7, d0
0022F8|addq.w|#$1, d0
0022FA|movea.w|d0, a0
0022FC|adda.l|#$99fc, a0
002302|move.b|(a0), d0
002304|ext.w|d0
002306|andi.w|#$10, d0
00230A|bne.b|$2324
00230C|cmpi.w|#$a, d7
002310|beq.b|$2324
002312|cmpi.w|#$22, d7
002316|bne.b|$2320
002318|eori.w|#$1, -$5a(a6)
00231E|bra.b|$22e2
002320|move.b|d7, (a4)+
002322|bra.b|$22e2
002324|tst.w|-$5a(a6)
002328|beq.b|$2334
00232A|move.l|#$954c, -(a7)
002330|bra.w|$2256
002334|clr.b|(a4)+
002336|cmpi.w|#$a, d7
00233A|beq.b|$2366
00233C|move.w|d7, d0
00233E|andi.w|#$ff80, d0
002342|bne.w|$228a
002346|move.w|d7, d0
002348|addq.w|#$1, d0
00234A|movea.w|d0, a0
00234C|adda.l|#$99fc, a0
002352|move.b|(a0), d0
002354|ext.w|d0
002356|andi.w|#$10, d0
00235A|beq.w|$228a
00235E|move.b|(a5)+, d0
002360|ext.w|d0
002362|move.w|d0, d7
002364|bra.b|$233c
002366|tst.w|-$5e(a6)
00236A|bne.b|$2384
00236C|move.w|-$5e(a6), d0
002370|addq.w|#$1, -$5e(a6)
002374|ext.l|d0
002376|lsl.l|#$2, d0
002378|movea.l|d0, a0
00237A|adda.l|a6, a0
00237C|move.l|$a09a.l, -$58(a0)
002384|move.w|-$5e(a6), d0
002388|ext.l|d0
00238A|lsl.l|#$2, d0
00238C|movea.l|d0, a0
00238E|adda.l|a6, a0
002390|clr.l|-$58(a0)
002394|move.w|-$5c(a6), -(a7)
002398|move.l|-$8(a6), -(a7)
00239C|move.l|-$4(a6), -(a7)
0023A0|pea.l|-$58(a6)
0023A4|jsr|$23c0.l
0023AA|lea.l|$e(a7), a7
0023AE|tst.w|d0
0023B0|beq.w|$225e
0023B4|clr.w|d0
0023B6|movem.l|-$6a(a6), d7/a4-a5
0023BC|unlk|a6
0023BE|rts|
0023C0|link.w|a6, #$fffc
0023C4|movem.l|d7, (a7)
0023C8|tst.l|$c(a6)
0023CC|beq.b|$2408
0023CE|clr.w|-(a7)
0023D0|move.l|$c(a6), -(a7)
0023D4|jsr|$7450.l
0023DA|addq.w|#$6, a7
0023DC|move.w|d0, d7
0023DE|bge.b|$23f2
0023E0|move.l|$c(a6), -(a7)
0023E4|move.l|#$9556, -(a7)
0023EA|jsr|$4966.l
0023F0|addq.w|#$8, a7
0023F2|clr.w|-(a7)
0023F4|move.w|d7, -(a7)
0023F6|jsr|$735e.l
0023FC|addq.w|#$4, a7
0023FE|move.w|d7, -(a7)
002400|jsr|$722e.l
002406|addq.w|#$2, a7
002408|tst.l|$10(a6)
00240C|beq.b|$247c
00240E|moveq|#$ff, d7
002410|tst.w|$14(a6)
002414|beq.b|$243a
002416|moveq|#$1, d0
002418|move.w|d0, -(a7)
00241A|move.l|$10(a6), -(a7)
00241E|jsr|$7450.l
002424|addq.w|#$6, a7
002426|move.w|d0, d7
002428|blt.b|$243a
00242A|moveq|#$2, d0
00242C|move.w|d0, -(a7)
00242E|clr.l|-(a7)
002430|move.w|d7, -(a7)
002432|jsr|$7424.l
002438|addq.w|#$8, a7
00243A|tst.w|d7
00243C|bge.b|$2464
00243E|move.w|#$1a4, -(a7)
002442|move.l|$10(a6), -(a7)
002446|jsr|$727e.l
00244C|addq.w|#$6, a7
00244E|move.w|d0, d7
002450|bge.b|$2464
002452|move.l|$10(a6), -(a7)
002456|move.l|#$9565, -(a7)
00245C|jsr|$4966.l
002462|addq.w|#$8, a7
002464|moveq|#$1, d0
002466|move.w|d0, -(a7)
002468|move.w|d7, -(a7)
00246A|jsr|$735e.l
002470|addq.w|#$4, a7
002472|move.w|d7, -(a7)
002474|jsr|$722e.l
00247A|addq.w|#$2, a7
00247C|clr.w|-(a7)
00247E|clr.l|-(a7)
002480|clr.w|-(a7)
002482|clr.w|-(a7)
002484|jsr|$537a.l
00248A|lea.l|$a(a7), a7
00248E|move.l|$8(a6), -(a7)
002492|move.l|$a09a.l, -(a7)
002498|jsr|$5072.l
00249E|addq.w|#$8, a7
0024A0|jsr|$1e06.l
0024A6|moveq|#$1, d0
0024A8|move.w|d0, -(a7)
0024AA|move.l|#$b40, -(a7)
0024B0|move.l|#$af6, -(a7)
0024B6|clr.l|-(a7)
0024B8|move.l|#$7fffffff, -(a7)
0024BE|clr.l|-(a7)
0024C0|clr.l|-(a7)
0024C2|jsr|$1d86.l
0024C8|lea.l|$1a(a7), a7
0024CC|move.l|d0, $a086.l
0024D2|clr.w|-(a7)
0024D4|move.l|#$b40, -(a7)
0024DA|move.l|#$af6, -(a7)
0024E0|clr.l|-(a7)
0024E2|move.l|#$7fffffff, -(a7)
0024E8|clr.l|-(a7)
0024EA|clr.l|-(a7)
0024EC|jsr|$1d86.l
0024F2|lea.l|$1a(a7), a7
0024F6|move.l|d0, $a08a.l
0024FC|moveq|#$2, d0
0024FE|move.w|d0, -(a7)
002500|move.l|#$b40, -(a7)
002506|move.l|#$af6, -(a7)
00250C|clr.l|-(a7)
00250E|move.l|#$7fffffff, -(a7)
002514|clr.l|-(a7)
002516|clr.l|-(a7)
002518|jsr|$1d86.l
00251E|lea.l|$1a(a7), a7
002522|move.l|d0, $a08e.l
002528|moveq|#$1, d0
00252A|move.w|d0, $a26a.l
002530|moveq|#$1, d0
002532|move.w|d0, $a276.l
002538|moveq|#$1, d0
00253A|movem.l|-$4(a6), d7
002540|unlk|a6
002542|rts|
002544|link.w|a6, #$0
002548|jsr|$932.l
00254E|tst.w|d0
002550|bne.b|$2556
002552|clr.w|d0
002554|bra.b|$2566
002556|jsr|$254.l
00255C|tst.w|d0
00255E|beq.b|$2552
002560|jsr|$1c50.l
002566|unlk|a6
002568|rts|
00256A|link.w|a6, #$0
00256E|tst.w|$a26a.l
002574|beq.b|$2592
002576|clr.w|-(a7)
002578|clr.w|-(a7)
00257A|move.w|$a274.l, -(a7)
002580|moveq|#$8, d0
002582|move.w|d0, -(a7)
002584|jsr|$537a.l
00258A|addq.w|#$8, a7
00258C|jsr|$25a8.l
002592|clr.w|$a26a.l
002598|clr.w|$a276.l
00259E|clr.l|$a0a2.l
0025A4|unlk|a6
0025A6|rts|
0025A8|link.w|a6, #$fffa
0025AC|movem.l|d7, (a7)
0025B0|pea.l|-$2(a6)
0025B4|jsr|$538a.l
0025BA|addq.w|#$4, a7
0025BC|move.w|d0, d7
0025BE|cmp.w|$a274.l, d0
0025C4|beq.b|$2604
0025C6|tst.w|d7
0025C8|blt.b|$25dc
0025CA|move.w|d7, -(a7)
0025CC|move.l|#$9577, -(a7)
0025D2|jsr|$49ee.l
0025D8|addq.w|#$6, a7
0025DA|bra.b|$25b0
0025DC|tst.w|$a26c.l
0025E2|bne.b|$25fc
0025E4|clr.w|$a26a.l
0025EA|move.l|#$958a, -(a7)
0025F0|jsr|$49ee.l
0025F6|addq.w|#$4, a7
0025F8|clr.w|d0
0025FA|bra.b|$2636
0025FC|clr.w|$a26c.l
002602|bra.b|$25b0
002604|move.w|-$2(a6), d0
002608|andi.w|#$ff, d0
00260C|cmpi.w|#$7f, d0
002610|beq.b|$2634
002612|clr.w|$a26a.l
002618|move.w|-$2(a6), d0
00261C|asr.w|#$8, d0
00261E|andi.w|#$ff, d0
002622|move.w|d0, -(a7)
002624|move.l|#$959c, -(a7)
00262A|jsr|$49ee.l
002630|addq.w|#$6, a7
002632|bra.b|$25f8
002634|moveq|#$1, d0
002636|movem.l|-$6(a6), d7
00263C|unlk|a6
00263E|rts|
002640|link.w|a6, #$fffc
002644|movem.l|a5, (a7)
002648|movea.l|$a07e.l, a5
00264E|move.l|a5, d0
002650|beq.b|$2664
002652|move.l|(a5), $a07e.l
002658|move.l|a5, -(a7)
00265A|jsr|$6058.l
002660|addq.w|#$4, a7
002662|bra.b|$2648
002664|moveq|#$2, d0
002666|move.w|d0, $a270.l
00266C|clr.w|$a27e.l
002672|jsr|$464.l
002678|move.l|d0, $a288.l
00267E|clr.w|$a26e.l
002684|move.l|$8(a6), -(a7)
002688|jsr|$4138.l
00268E|addq.w|#$4, a7
002690|jsr|$26a6.l
002696|jsr|$19ae.l
00269C|movem.l|-$4(a6), a5
0026A2|unlk|a6
0026A4|rts|
0026A6|link.w|a6, #$ffb0
0026AA|movem.l|d4-d7/a5, (a7)
0026AE|jsr|$41a8.l
0026B4|move.w|d0, d7
0026B6|cmpi.w|#$ffff, d0
0026BA|beq.w|$291a
0026BE|cmpi.w|#$21, d7
0026C2|bne.b|$26cc
0026C4|jsr|$2a5e.l
0026CA|bra.b|$26ae
0026CC|cmpi.w|#$3f, d7
0026D0|bne.b|$2718
0026D2|jsr|$41a8.l
0026D8|move.w|d0, d7
0026DA|cmpi.w|#$a, d0
0026DE|beq.b|$26ea
0026E0|move.l|#$95bc, -(a7)
0026E6|bra.w|$2900
0026EA|tst.l|$a096.l
0026F0|bne.b|$2702
0026F2|move.l|#$95c9, -(a7)
0026F8|jsr|$4a46.l
0026FE|addq.w|#$4, a7
002700|bra.b|$26ae
002702|move.l|$a096.l, -(a7)
002708|move.l|#$95d3, -(a7)
00270E|jsr|$4a46.l
002714|addq.w|#$8, a7
002716|bra.b|$26ae
002718|move.w|d7, -(a7)
00271A|jsr|$4256.l
002720|addq.w|#$2, a7
002722|pea.l|-$3c(a6)
002726|jsr|$3b62.l
00272C|addq.w|#$4, a7
00272E|tst.w|d0
002730|beq.w|$2908
002734|jsr|$41a8.l
00273A|move.w|d0, d7
00273C|movea.l|#$840e, a0
002742|move.w|#$4, d1
002746|bra.b|$274a
002748|addq.w|#$4, a0
00274A|cmp.w|(a0)+, d0
00274C|dbeq|d1, $2748
002750|movea.l|(a0), a0
002752|jmp|(a0)
002754|bra.w|$2908
002758|clr.w|$a27e.l
00275E|pea.l|-$3c(a6)
002762|jsr|$317c.l
002768|addq.w|#$4, a7
00276A|tst.w|d0
00276C|bne.w|$26ae
002770|bra.w|$291a
002774|pea.l|-$3c(a6)
002778|jsr|$40bc.l
00277E|addq.w|#$4, a7
002780|tst.w|d0
002782|beq.b|$27ce
002784|tst.w|$a27e.l
00278A|beq.b|$27ce
00278C|tst.w|$a26a.l
002792|bne.b|$27aa
002794|clr.w|$a27e.l
00279A|move.l|#$95d7, -(a7)
0027A0|jsr|$4a22.l
0027A6|bra.w|$26fe
0027AA|move.w|$a27e.l, $a282.l
0027B4|moveq|#$1, d0
0027B6|move.l|d0, -(a7)
0027B8|pea.l|-$36(a6)
0027BC|jsr|$4092.l
0027C2|addq.w|#$8, a7
0027C4|move.w|d0, $a280.l
0027CA|bra.w|$291a
0027CE|move.w|d7, -(a7)
0027D0|jsr|$4256.l
0027D6|addq.w|#$2, a7
0027D8|clr.w|$a27e.l
0027DE|move.w|$a268.l, -(a7)
0027E4|pea.l|-$3c(a6)
0027E8|jsr|$403c.l
0027EE|addq.w|#$6, a7
0027F0|move.w|d0, d6
0027F2|jsr|$41a8.l
0027F8|move.w|d0, d7
0027FA|cmpi.w|#$3d, d0
0027FE|bne.b|$2856
002800|move.l|$a288.l, -(a7)
002806|pea.l|-$3c(a6)
00280A|jsr|$4068.l
002810|addq.w|#$8, a7
002812|move.l|d0, d5
002814|jsr|$41a8.l
00281A|move.w|d0, d7
00281C|cmpi.w|#$a, d0
002820|bne.b|$2836
002822|move.l|d5, -(a7)
002824|jsr|$4a60.l
00282A|addq.w|#$4, a7
00282C|move.l|#$95ea, -(a7)
002832|bra.w|$26f8
002836|move.w|d7, -(a7)
002838|jsr|$4256.l
00283E|addq.w|#$2, a7
002840|move.l|d5, -(a7)
002842|move.w|d6, -(a7)
002844|jsr|$2924.l
00284A|addq.w|#$6, a7
00284C|tst.w|d0
00284E|bne.w|$26ae
002852|bra.w|$2908
002856|cmpi.w|#$a, d7
00285A|beq.b|$2882
00285C|move.w|d6, d0
00285E|swap|d0
002860|clr.w|d0
002862|swap|d0
002864|lsl.l|#$6, d0
002866|addi.l|#$a1a6, d0
00286C|movea.l|d0, a5
00286E|cmpi.w|#$a, d7
002872|beq.b|$2880
002874|move.b|d7, (a5)+
002876|jsr|$41a8.l
00287C|move.w|d0, d7
00287E|bra.b|$286e
002880|clr.b|(a5)+
002882|move.l|$a288.l, d4
002888|move.l|$a28c.l, d5
00288E|move.l|$a28c.l, -(a7)
002894|pea.l|-$3c(a6)
002898|jsr|$4068.l
00289E|addq.w|#$8, a7
0028A0|move.l|d0, $a288.l
0028A6|moveq|#$1, d0
0028A8|move.l|d0, -(a7)
0028AA|pea.l|-$36(a6)
0028AE|jsr|$4092.l
0028B4|addq.w|#$8, a7
0028B6|move.w|d0, -(a7)
0028B8|move.w|d6, d0
0028BA|swap|d0
0028BC|clr.w|d0
0028BE|swap|d0
0028C0|lsl.l|#$6, d0
0028C2|addi.l|#$a1a6, d0
0028C8|move.l|d0, -(a7)
0028CA|move.w|d6, -(a7)
0028CC|jsr|$2aac.l
0028D2|addq.w|#$8, a7
0028D4|cmpi.w|#$2, d6
0028D8|beq.b|$28e4
0028DA|move.w|d6, $a268.l
0028E0|bra.w|$26ae
0028E4|move.l|d4, $a288.l
0028EA|move.l|d5, $a28c.l
0028F0|bra.w|$26ae
0028F4|clr.w|$a27e.l
0028FA|move.l|#$95ec, -(a7)
002900|jsr|$4a22.l
002906|addq.w|#$4, a7
002908|jsr|$41a8.l
00290E|move.w|d0, d7
002910|cmpi.w|#$a, d0
002914|beq.w|$26ae
002918|bra.b|$2908
00291A|movem.l|-$50(a6), d4-d7/a5
002920|unlk|a6
002922|rts|
002924|link.w|a6, #$ffac
002928|movem.l|d6-d7/a5, (a7)
00292C|pea.l|-$48(a6)
002930|jsr|$3b62.l
002936|addq.w|#$4, a7
002938|tst.w|d0
00293A|bne.b|$2942
00293C|clr.w|d0
00293E|bra.w|$2a54
002942|jsr|$41a8.l
002948|move.w|d0, d6
00294A|cmpi.w|#$a, d0
00294E|bne.b|$293c
002950|clr.w|d7
002952|cmpi.w|#$a, d7
002956|bge.w|$29f6
00295A|move.w|d7, d0
00295C|muls.w|#$6, d0
002960|add.l|a6, d0
002962|move.l|d0, -(a7)
002964|move.w|#$48, d0
002968|ext.l|d0
00296A|sub.l|d0, (a7)
00296C|move.l|(a7)+, d0
00296E|move.l|d0, -(a7)
002970|jsr|$40bc.l
002976|addq.w|#$4, a7
002978|tst.w|d0
00297A|beq.b|$298c
00297C|addq.w|#$1, d7
00297E|move.w|$a270.l, d0
002984|ext.l|d0
002986|add.l|d0, $a(a6)
00298A|bra.b|$2952
00298C|clr.l|-(a7)
00298E|move.w|d7, d0
002990|muls.w|#$6, d0
002994|add.l|a6, d0
002996|move.l|d0, -(a7)
002998|move.w|#$48, d0
00299C|ext.l|d0
00299E|sub.l|d0, (a7)
0029A0|move.l|(a7)+, d0
0029A2|move.l|d0, -(a7)
0029A4|jsr|$4092.l
0029AA|addq.w|#$8, a7
0029AC|move.l|d0, -$c(a6)
0029B0|move.w|$a270.l, d0
0029B6|subq.w|#$1, d0
0029B8|cmpi.w|#$3, d0
0029BC|bhi.w|$2a44
0029C0|lsl.w|#$2, d0
0029C2|movea.w|d0, a0
0029C4|adda.l|#$842c, a0
0029CA|movea.l|(a0), a0
0029CC|jmp|(a0)
0029CE|move.l|$a(a6), $a284.l
0029D6|move.w|$a270.l, -(a7)
0029DC|move.l|a5, -(a7)
0029DE|move.w|$8(a6), -(a7)
0029E2|jsr|$42e6.l
0029E8|addq.w|#$8, a7
0029EA|tst.w|d0
0029EC|bne.b|$297c
0029EE|move.l|#$9609, -(a7)
0029F4|bra.b|$2a4a
0029F6|cmpi.w|#$2, $8(a6)
0029FC|bne.b|$2a52
0029FE|jsr|$254.l
002A04|bra.b|$2a52
002A06|move.w|-$a(a6), d0
002A0A|move.b|d0, -$2(a6)
002A0E|lea.l|-$2(a6), a5
002A12|bra.b|$29ce
002A14|move.w|-$a(a6), d0
002A18|move.w|d0, -$8(a6)
002A1C|lea.l|-$8(a6), a5
002A20|bra.b|$29ce
002A22|moveq|#$1, d0
002A24|move.w|d0, -(a7)
002A26|pea.l|-$c(a6)
002A2A|pea.l|-$6(a6)
002A2E|jsr|$5e68.l
002A34|lea.l|$a(a7), a7
002A38|lea.l|-$6(a6), a5
002A3C|bra.b|$29ce
002A3E|lea.l|-$c(a6), a5
002A42|bra.b|$29ce
002A44|move.l|#$95f9, -(a7)
002A4A|jsr|$4a22.l
002A50|addq.w|#$4, a7
002A52|moveq|#$1, d0
002A54|movem.l|-$54(a6), d6-d7/a5
002A5A|unlk|a6
002A5C|rts|
002A5E|link.w|a6, #$fff8
002A62|movem.l|d7/a5, (a7)
002A66|movea.l|#$a0a6, a5
002A6C|jsr|$41a8.l
002A72|move.w|d0, d7
002A74|cmpi.w|#$a, d0
002A78|beq.b|$2a7e
002A7A|move.b|d7, (a5)+
002A7C|bra.b|$2a6c
002A7E|clr.b|(a5)+
002A80|move.l|#$a0a6, -(a7)
002A86|jsr|$613a.l
002A8C|addq.w|#$4, a7
002A8E|jsr|$19ae.l
002A94|move.l|#$961d, -(a7)
002A9A|jsr|$61dc.l
002AA0|addq.w|#$4, a7
002AA2|movem.l|-$8(a6), d7/a5
002AA8|unlk|a6
002AAA|rts|
002AAC|link.w|a6, #$ffd4
002AB0|movem.l|d3-d7/a3-a5, (a7)
002AB4|moveq|#$1, d6
002AB6|clr.w|d4
002AB8|move.l|$a288.l, $a284.l
002AC2|move.l|$a288.l, d3
002AC8|move.l|$a288.l, -$8(a6)
002AD0|move.l|$a288.l, -$c(a6)
002AD8|movea.l|#$a0a6, a5
002ADE|lea.l|$40(a5), a3
002AE2|move.w|$e(a6), d0
002AE6|subq.w|#$1, $e(a6)
002AEA|tst.w|d0
002AEC|beq.w|$2cda
002AF0|move.l|$a(a6), -$4(a6)
002AF6|movea.l|-$4(a6), a0
002AFA|addq.l|#$1, -$4(a6)
002AFE|move.b|(a0), d0
002B00|ext.w|d0
002B02|move.w|d0, d7
002B04|move.w|d7, d0
002B06|andi.w|#$ff80, d0
002B0A|bne.b|$2b66
002B0C|move.w|d7, d0
002B0E|addq.w|#$1, d0
002B10|movea.w|d0, a0
002B12|adda.l|#$99fc, a0
002B18|move.b|(a0), d0
002B1A|ext.w|d0
002B1C|andi.w|#$8, d0
002B20|beq.b|$2b66
002B22|clr.w|d6
002B24|move.w|d6, d1
002B26|muls.w|#$a, d1
002B2A|move.w|d7, d0
002B2C|add.w|d1, d0
002B2E|subi.w|#$30, d0
002B32|move.w|d0, d6
002B34|movea.l|-$4(a6), a0
002B38|addq.l|#$1, -$4(a6)
002B3C|move.b|(a0), d0
002B3E|ext.w|d0
002B40|move.w|d0, d7
002B42|move.w|d7, d0
002B44|andi.w|#$ff80, d0
002B48|bne.b|$2b60
002B4A|move.w|d7, d0
002B4C|addq.w|#$1, d0
002B4E|movea.w|d0, a0
002B50|adda.l|#$99fc, a0
002B56|move.b|(a0), d0
002B58|ext.w|d0
002B5A|andi.w|#$8, d0
002B5E|bne.b|$2b24
002B60|subq.l|#$1, -$4(a6)
002B64|bra.b|$2af6
002B66|move.w|d7, d0
002B68|movea.l|#$843c, a0
002B6E|move.w|#$a, d1
002B72|bra.b|$2b76
002B74|addq.w|#$4, a0
002B76|cmp.w|(a0)+, d0
002B78|dbeq|d1, $2b74
002B7C|movea.l|(a0), a0
002B7E|jmp|(a0)
002B80|bra.w|$2ccc
002B84|move.l|-$c(a6), $a284.l
002B8C|bra.w|$2af6
002B90|move.w|d6, d0
002B92|ext.l|d0
002B94|add.l|d0, $a284.l
002B9A|moveq|#$1, d6
002B9C|bra.w|$2af6
002BA0|move.w|d6, d0
002BA2|ext.l|d0
002BA4|sub.l|d0, $a284.l
002BAA|bra.b|$2b9a
002BAC|clr.b|(a5)
002BAE|move.l|d3, -(a7)
002BB0|jsr|$2cfa.l
002BB6|addq.w|#$4, a7
002BB8|movea.l|#$a0a6, a5
002BBE|move.l|$a284.l, d3
002BC4|bra.w|$2af6
002BC8|move.w|d7, d4
002BCA|bra.w|$2af6
002BCE|move.w|#$7fff, $95ba.l
002BD6|bra.w|$2af6
002BDA|moveq|#$ff, d0
002BDC|move.w|d0, $95ba.l
002BE2|bra.w|$2af6
002BE6|move.w|d7, d5
002BE8|tst.w|d5
002BEA|bne.b|$2bf2
002BEC|tst.w|d4
002BEE|beq.w|$2ccc
002BF2|tst.w|d5
002BF4|bne.b|$2bf8
002BF6|moveq|#$77, d5
002BF8|tst.w|d4
002BFA|bne.b|$2bfe
002BFC|moveq|#$78, d4
002BFE|move.l|$a284.l, -$c(a6)
002C06|move.w|d6, d0
002C08|subq.w|#$1, d6
002C0A|tst.w|d0
002C0C|beq.w|$2cc2
002C10|jsr|$19ae.l
002C16|tst.w|d0
002C18|bne.w|$2cee
002C1C|moveq|#$20, d0
002C1E|move.b|d0, (a5)+
002C20|move.l|$a284.l, -$8(a6)
002C28|move.l|#$42ac, -(a7)
002C2E|move.w|d4, -(a7)
002C30|move.w|d5, -(a7)
002C32|move.w|$8(a6), -(a7)
002C36|move.l|a5, -(a7)
002C38|jsr|$2d62.l
002C3E|lea.l|$e(a7), a7
002C42|movea.l|d0, a4
002C44|move.l|a4, d0
002C46|bne.b|$2c70
002C48|clr.b|-(a5)
002C4A|cmpa.l|#$a0a6, a5
002C50|beq.b|$2c5c
002C52|move.l|d3, -(a7)
002C54|jsr|$2cfa.l
002C5A|addq.w|#$4, a7
002C5C|move.l|#$9620, -(a7)
002C62|jsr|$4a22.l
002C68|addq.w|#$4, a7
002C6A|clr.w|d0
002C6C|bra.w|$2cf0
002C70|cmpa.l|a3, a4
002C72|bhi.b|$2c78
002C74|movea.l|a4, a5
002C76|bra.b|$2c9e
002C78|clr.b|-(a5)
002C7A|move.l|d3, -(a7)
002C7C|jsr|$2cfa.l
002C82|addq.w|#$4, a7
002C84|clr.b|(a4)
002C86|moveq|#$20, d0
002C88|move.b|d0, (a5)
002C8A|movea.l|a5, a4
002C8C|movea.l|#$a0a6, a5
002C92|tst.b|(a4)
002C94|beq.b|$2c9a
002C96|move.b|(a4)+, (a5)+
002C98|bra.b|$2c92
002C9A|move.l|-$8(a6), d3
002C9E|cmpi.w|#$69, d7
002CA2|bne.w|$2c06
002CA6|clr.b|(a5)+
002CA8|move.l|d3, -(a7)
002CAA|jsr|$2cfa.l
002CB0|addq.w|#$4, a7
002CB2|movea.l|#$a0a6, a5
002CB8|move.l|$a284.l, d3
002CBE|bra.w|$2c06
002CC2|moveq|#$1, d6
002CC4|clr.w|d4
002CC6|tst.w|d7
002CC8|bne.w|$2af6
002CCC|move.l|$a284.l, $a28c.l
002CD6|bra.w|$2ae2
002CDA|cmpa.l|#$a0a6, a5
002CE0|beq.b|$2cee
002CE2|clr.b|(a5)
002CE4|move.l|d3, -(a7)
002CE6|jsr|$2cfa.l
002CEC|addq.w|#$4, a7
002CEE|moveq|#$1, d0
002CF0|movem.l|-$2c(a6), d3-d7/a3-a5
002CF6|unlk|a6
002CF8|rts|
002CFA|link.w|a6, #$ffbc
002CFE|movem.l|d7, (a7)
002D02|move.l|$8(a6), d7
002D06|move.l|d7, $a288.l
002D0C|tst.w|$a298.l
002D12|beq.b|$2d24
002D14|move.l|d7, -(a7)
002D16|pea.l|-$40(a6)
002D1A|jsr|$4ab4.l
002D20|addq.w|#$8, a7
002D22|bra.b|$2d3e
002D24|move.w|$95ba.l, -(a7)
002D2A|move.l|d7, -(a7)
002D2C|moveq|#$ff, d0
002D2E|move.w|d0, -(a7)
002D30|pea.l|-$40(a6)
002D34|jsr|$45d2.l
002D3A|lea.l|$c(a7), a7
002D3E|move.l|#$a0a6, -(a7)
002D44|pea.l|-$40(a6)
002D48|move.l|#$9631, -(a7)
002D4E|jsr|$4a46.l
002D54|lea.l|$c(a7), a7
002D58|movem.l|-$44(a6), d7
002D5E|unlk|a6
002D60|rts|
002D62|link.w|a6, #$ffd8
002D66|movem.l|a4-a5, (a7)
002D6A|movea.l|$8(a6), a5
002D6E|move.w|$e(a6), d0
002D72|movea.l|#$847e, a0
002D78|move.w|#$e, d1
002D7C|bra.b|$2d80
002D7E|addq.w|#$4, a0
002D80|cmp.w|(a0)+, d0
002D82|dbeq|d1, $2d7e
002D86|movea.l|(a0), a0
002D88|jmp|(a0)
002D8A|tst.b|(a5)
002D8C|beq.b|$2d92
002D8E|addq.l|#$1, a5
002D90|bra.b|$2d8a
002D92|move.l|a5, d0
002D94|bra.w|$30a6
002D98|moveq|#$1, d0
002D9A|move.w|d0, -(a7)
002D9C|pea.l|-$2(a6)
002DA0|move.w|$c(a6), -(a7)
002DA4|movea.l|$12(a6), a0
002DA8|jsr|(a0)
002DAA|addq.w|#$8, a7
002DAC|tst.w|d0
002DAE|beq.w|$30a4
002DB2|moveq|#$1, d0
002DB4|move.w|d0, $a270.l
002DBA|cmpi.w|#$64, $10(a6)
002DC0|beq.b|$2dca
002DC2|clr.w|d0
002DC4|move.b|-$2(a6), d0
002DC8|bra.b|$2dd6
002DCA|move.b|-$2(a6), -$20(a6)
002DD0|move.b|-$20(a6), d0
002DD4|ext.w|d0
002DD6|move.w|d0, -$e(a6)
002DDA|move.w|-$e(a6), -(a7)
002DDE|move.w|$10(a6), -(a7)
002DE2|move.w|$e(a6), -(a7)
002DE6|jsr|$14f8.l
002DEC|addq.w|#$4, a7
002DEE|move.l|d0, -(a7)
002DF0|move.l|a5, -(a7)
002DF2|jsr|$620e.l
002DF8|lea.l|$a(a7), a7
002DFC|bra.b|$2d8a
002DFE|moveq|#$1, d0
002E00|move.w|d0, -(a7)
002E02|pea.l|-$2(a6)
002E06|move.w|$c(a6), -(a7)
002E0A|movea.l|$12(a6), a0
002E0E|jsr|(a0)
002E10|addq.w|#$8, a7
002E12|tst.w|d0
002E14|beq.w|$30a4
002E18|moveq|#$1, d0
002E1A|move.w|d0, $a270.l
002E20|clr.w|d0
002E22|move.b|-$2(a6), d0
002E26|move.w|d0, -(a7)
002E28|move.l|a5, -(a7)
002E2A|jsr|$30b0.l
002E30|addq.w|#$6, a7
002E32|movea.l|d0, a5
002E34|bra.w|$2d92
002E38|moveq|#$1, d0
002E3A|move.w|d0, -(a7)
002E3C|pea.l|-$2(a6)
002E40|move.w|$c(a6), -(a7)
002E44|movea.l|$12(a6), a0
002E48|jsr|(a0)
002E4A|addq.w|#$8, a7
002E4C|tst.w|d0
002E4E|beq.w|$30a4
002E52|moveq|#$1, d0
002E54|move.w|d0, $a270.l
002E5A|cmpi.b|#$20, -$2(a6)
002E60|bcs.b|$2e72
002E62|cmpi.b|#$7f, -$2(a6)
002E68|bcc.b|$2e72
002E6A|clr.w|d0
002E6C|move.b|-$2(a6), d0
002E70|bra.b|$2e74
002E72|moveq|#$2e, d0
002E74|move.b|d0, (a5)+
002E76|bra.w|$2d92
002E7A|moveq|#$4, d0
002E7C|move.w|d0, -(a7)
002E7E|pea.l|-$16(a6)
002E82|move.w|$c(a6), -(a7)
002E86|movea.l|$12(a6), a0
002E8A|jsr|(a0)
002E8C|addq.w|#$8, a7
002E8E|tst.w|d0
002E90|beq.w|$30a4
002E94|moveq|#$4, d0
002E96|move.w|d0, $a270.l
002E9C|move.l|-$16(a6), d0
002EA0|clr.l|d1
002EA2|move.l|d1, -(a7)
002EA4|move.l|d0, -(a7)
002EA6|move.w|$10(a6), -(a7)
002EAA|move.w|$e(a6), -(a7)
002EAE|jsr|$14f8.l
002EB4|addq.w|#$4, a7
002EB6|move.l|d0, -(a7)
002EB8|move.l|a5, -(a7)
002EBA|jsr|$620e.l
002EC0|lea.l|$10(a7), a7
002EC4|bra.w|$2d8a
002EC8|moveq|#$8, d0
002ECA|move.w|d0, -(a7)
002ECC|pea.l|-$1e(a6)
002ED0|move.w|$c(a6), -(a7)
002ED4|movea.l|$12(a6), a0
002ED8|jsr|(a0)
002EDA|addq.w|#$8, a7
002EDC|tst.w|d0
002EDE|beq.w|$30a4
002EE2|moveq|#$8, d0
002EE4|move.w|d0, $a270.l
002EEA|move.l|-$1a(a6), -(a7)
002EEE|move.l|-$1e(a6), -(a7)
002EF2|bra.b|$2ea6
002EF4|moveq|#$2, d0
002EF6|move.w|d0, -(a7)
002EF8|pea.l|-$8(a6)
002EFC|move.w|$c(a6), -(a7)
002F00|movea.l|$12(a6), a0
002F04|jsr|(a0)
002F06|addq.w|#$8, a7
002F08|tst.w|d0
002F0A|beq.w|$30a4
002F0E|moveq|#$2, d0
002F10|move.w|d0, $a270.l
002F16|cmpi.w|#$64, $10(a6)
002F1C|beq.b|$2f28
002F1E|move.w|-$8(a6), -$e(a6)
002F24|bra.w|$2dda
002F28|move.w|-$8(a6), -$20(a6)
002F2E|move.w|-$20(a6), -$e(a6)
002F34|bra.w|$2dda
002F38|move.w|$c(a6), -(a7)
002F3C|move.l|a5, -(a7)
002F3E|jsr|$b8a.l
002F44|addq.w|#$6, a7
002F46|movea.l|d0, a5
002F48|moveq|#$2, d0
002F4A|move.w|d0, $a270.l
002F50|bra.w|$2d92
002F54|moveq|#$4, d0
002F56|move.w|d0, -(a7)
002F58|pea.l|-$12(a6)
002F5C|move.w|$c(a6), -(a7)
002F60|movea.l|$12(a6), a0
002F64|jsr|(a0)
002F66|addq.w|#$8, a7
002F68|tst.w|d0
002F6A|beq.w|$30a4
002F6E|moveq|#$4, d0
002F70|move.w|d0, $a270.l
002F76|move.l|-$12(a6), -(a7)
002F7A|move.w|$10(a6), -(a7)
002F7E|move.w|$e(a6), -(a7)
002F82|jsr|$14f8.l
002F88|addq.w|#$4, a7
002F8A|move.l|d0, -(a7)
002F8C|move.l|a5, -(a7)
002F8E|jsr|$620e.l
002F94|lea.l|$c(a7), a7
002F98|bra.w|$2d8a
002F9C|moveq|#$4, d0
002F9E|move.w|d0, -(a7)
002FA0|pea.l|-$c(a6)
002FA4|move.w|$c(a6), -(a7)
002FA8|movea.l|$12(a6), a0
002FAC|jsr|(a0)
002FAE|addq.w|#$8, a7
002FB0|tst.w|d0
002FB2|beq.w|$30a4
002FB6|moveq|#$4, d0
002FB8|move.w|d0, $a270.l
002FBE|move.w|#$7fff, -(a7)
002FC2|move.l|-$c(a6), -(a7)
002FC6|moveq|#$ff, d0
002FC8|move.w|d0, -(a7)
002FCA|move.l|a5, -(a7)
002FCC|jsr|$45d2.l
002FD2|lea.l|$c(a7), a7
002FD6|bra.w|$2e32
002FDA|lea.l|$40(a5), a4
002FDE|clr.b|-$2(a6)
002FE2|moveq|#$1, d0
002FE4|move.w|d0, -(a7)
002FE6|pea.l|-$2(a6)
002FEA|move.w|$c(a6), -(a7)
002FEE|movea.l|$12(a6), a0
002FF2|jsr|(a0)
002FF4|addq.w|#$8, a7
002FF6|tst.w|d0
002FF8|beq.w|$30a4
002FFC|tst.b|-$2(a6)
003000|beq.w|$2f48
003004|cmpi.w|#$73, $e(a6)
00300A|bne.b|$3022
00300C|clr.w|d0
00300E|move.b|-$2(a6), d0
003012|move.w|d0, -(a7)
003014|move.l|a5, -(a7)
003016|jsr|$30b0.l
00301C|addq.w|#$6, a7
00301E|movea.l|d0, a5
003020|bra.b|$3026
003022|move.b|-$2(a6), (a5)+
003026|cmpa.l|a4, a5
003028|bls.b|$2fe2
00302A|bra.b|$30a4
00302C|moveq|#$3, d0
00302E|move.w|d0, -(a7)
003030|pea.l|-$6(a6)
003034|move.w|$c(a6), -(a7)
003038|movea.l|$12(a6), a0
00303C|jsr|(a0)
00303E|addq.w|#$8, a7
003040|tst.w|d0
003042|beq.b|$30a4
003044|moveq|#$3, d0
003046|move.w|d0, $a270.l
00304C|moveq|#$1, d0
00304E|move.w|d0, -(a7)
003050|pea.l|-$6(a6)
003054|pea.l|-$12(a6)
003058|jsr|$5e2e.l
00305E|lea.l|$a(a7), a7
003062|bra.w|$2f76
003066|moveq|#$2, d0
003068|move.w|d0, -(a7)
00306A|pea.l|-$e(a6)
00306E|move.w|$c(a6), -(a7)
003072|movea.l|$12(a6), a0
003076|jsr|(a0)
003078|addq.w|#$8, a7
00307A|tst.w|d0
00307C|beq.b|$30a4
00307E|moveq|#$2, d0
003080|move.w|d0, $a270.l
003086|bra.w|$2dda
00308A|move.l|$12(a6), -(a7)
00308E|move.w|$a268.l, -(a7)
003094|move.l|a5, -(a7)
003096|jsr|$3132.l
00309C|lea.l|$a(a7), a7
0030A0|bra.w|$2f46
0030A4|clr.l|d0
0030A6|movem.l|-$28(a6), a4-a5
0030AC|unlk|a6
0030AE|rts|
0030B0|link.w|a6, #$fff8
0030B4|movem.l|d7/a5, (a7)
0030B8|movea.l|$8(a6), a5
0030BC|move.w|$c(a6), d7
0030C0|moveq|#$5c, d0
0030C2|move.b|d0, (a5)+
0030C4|move.w|d7, d0
0030C6|movea.l|#$84d8, a0
0030CC|move.w|#$6, d1
0030D0|bra.b|$30d4
0030D2|addq.w|#$4, a0
0030D4|cmp.w|(a0)+, d0
0030D6|dbeq|d1, $30d2
0030DA|movea.l|(a0), a0
0030DC|jmp|(a0)
0030DE|bra.b|$3126
0030E0|moveq|#$30, d0
0030E2|move.b|d0, (a5)+
0030E4|bra.b|$3126
0030E6|moveq|#$62, d0
0030E8|bra.b|$30e2
0030EA|moveq|#$6e, d0
0030EC|bra.b|$30e2
0030EE|moveq|#$66, d0
0030F0|bra.b|$30e2
0030F2|moveq|#$72, d0
0030F4|bra.b|$30e2
0030F6|moveq|#$5c, d0
0030F8|bra.b|$30e2
0030FA|cmpi.w|#$20, d7
0030FE|blt.b|$3106
003100|cmpi.w|#$7f, d7
003104|blt.b|$3122
003106|move.w|d7, -(a7)
003108|move.l|#$963b, -(a7)
00310E|move.l|a5, -(a7)
003110|jsr|$620e.l
003116|lea.l|$a(a7), a7
00311A|tst.b|(a5)
00311C|beq.b|$3126
00311E|addq.l|#$1, a5
003120|bra.b|$311a
003122|move.b|d7, -$1(a5)
003126|move.l|a5, d0
003128|movem.l|-$8(a6), d7/a5
00312E|unlk|a6
003130|rts|
003132|link.w|a6, #$fff0
003136|movem.l|d7/a4-a5, (a7)
00313A|movea.l|$8(a6), a5
00313E|moveq|#$4, d0
003140|move.w|d0, -(a7)
003142|pea.l|-$4(a6)
003146|move.w|$c(a6), -(a7)
00314A|movea.l|$e(a6), a0
00314E|jsr|(a0)
003150|addq.w|#$8, a7
003152|tst.w|d0
003154|bne.b|$315a
003156|clr.l|d0
003158|bra.b|$3172
00315A|pea.l|-$4(a6)
00315E|jsr|$580a.l
003164|addq.w|#$4, a7
003166|movea.l|d0, a4
003168|moveq|#$18, d7
00316A|move.b|(a4)+, (a5)+
00316C|subq.w|#$1, d7
00316E|bne.b|$316a
003170|move.l|a5, d0
003172|movem.l|-$10(a6), d7/a4-a5
003178|unlk|a6
00317A|rts|
00317C|link.w|a6, #$fff4
003180|movem.l|d6-d7/a5, (a7)
003184|movea.l|$8(a6), a5
003188|jsr|$41a8.l
00318E|move.w|d0, d7
003190|movea.l|#$8526, a0
003196|move.w|#$12, d1
00319A|bra.b|$319e
00319C|addq.w|#$4, a0
00319E|cmp.w|(a0)+, d0
0031A0|dbeq|d1, $319c
0031A4|movea.l|(a0), a0
0031A6|jmp|(a0)
0031A8|move.l|#$96df, -(a7)
0031AE|jsr|$4a22.l
0031B4|addq.w|#$4, a7
0031B6|cmpi.w|#$a, d7
0031BA|beq.w|$364c
0031BE|jsr|$41a8.l
0031C4|move.w|d0, d7
0031C6|bra.b|$31b6
0031C8|jsr|$3658.l
0031CE|tst.w|d0
0031D0|beq.b|$31a8
0031D2|move.l|$a288.l, -(a7)
0031D8|move.l|a5, -(a7)
0031DA|jsr|$4092.l
0031E0|addq.w|#$8, a7
0031E2|move.l|d0, -(a7)
0031E4|move.l|#$9640, -(a7)
0031EA|jsr|$4a46.l
0031F0|addq.w|#$8, a7
0031F2|bra.w|$364c
0031F6|jsr|$3658.l
0031FC|tst.w|d0
0031FE|beq.b|$31a8
003200|tst.l|$a096.l
003206|beq.w|$364c
00320A|move.l|$a096.l, -(a7)
003210|move.l|#$9645, -(a7)
003216|bra.b|$31ea
003218|jsr|$3658.l
00321E|tst.w|d0
003220|beq.b|$31a8
003222|move.w|#$7fff, -(a7)
003226|move.l|$a288.l, -(a7)
00322C|move.l|a5, -(a7)
00322E|jsr|$4068.l
003234|addq.w|#$8, a7
003236|move.l|d0, -(a7)
003238|moveq|#$ff, d0
00323A|move.w|d0, -(a7)
00323C|move.l|a5, -(a7)
00323E|jsr|$403c.l
003244|addq.w|#$6, a7
003246|move.w|d0, -(a7)
003248|jsr|$4266.l
00324E|addq.w|#$8, a7
003250|move.l|#$9d72, -(a7)
003256|moveq|#$a, d0
003258|move.w|d0, -(a7)
00325A|jsr|$66dc.l
003260|addq.w|#$6, a7
003262|bra.w|$364c
003266|tst.w|$a272.l
00326C|beq.w|$31a8
003270|jsr|$41a8.l
003276|move.w|d0, d7
003278|cmpi.w|#$72, d0
00327C|beq.b|$328a
00327E|move.w|d7, -(a7)
003280|jsr|$4256.l
003286|addq.w|#$2, a7
003288|moveq|#$62, d7
00328A|move.l|#$9649, -(a7)
003290|jsr|$40d0.l
003296|addq.w|#$4, a7
003298|move.l|#$a0a6, -(a7)
00329E|move.l|$a288.l, -(a7)
0032A4|move.l|a5, -(a7)
0032A6|jsr|$4068.l
0032AC|addq.w|#$8, a7
0032AE|move.l|d0, -(a7)
0032B0|move.w|d7, -(a7)
0032B2|jsr|$36ec.l
0032B8|lea.l|$a(a7), a7
0032BC|move.w|d0, d6
0032BE|tst.w|d6
0032C0|bne.w|$364c
0032C4|move.l|#$9652, -(a7)
0032CA|bra.w|$3644
0032CE|jsr|$3658.l
0032D4|tst.w|d0
0032D6|beq.w|$31a8
0032DA|moveq|#$a, d7
0032DC|tst.w|$a26a.l
0032E2|beq.w|$31a8
0032E6|move.l|a5, -(a7)
0032E8|jsr|$40bc.l
0032EE|addq.w|#$4, a7
0032F0|tst.w|d0
0032F2|bne.b|$330a
0032F4|clr.l|-(a7)
0032F6|move.l|a5, -(a7)
0032F8|jsr|$4068.l
0032FE|addq.w|#$8, a7
003300|move.l|d0, -(a7)
003302|jsr|$472.l
003308|addq.w|#$4, a7
00330A|clr.w|$a282.l
003310|clr.w|d0
003312|bra.w|$364e
003316|tst.w|$a272.l
00331C|beq.w|$31a8
003320|jsr|$41a8.l
003326|move.w|d0, d7
003328|cmpi.w|#$72, d0
00332C|beq.b|$3346
00332E|cmpi.w|#$73, d7
003332|beq.b|$3346
003334|cmpi.w|#$61, d7
003338|beq.b|$3346
00333A|move.w|d7, -(a7)
00333C|jsr|$4256.l
003342|addq.w|#$2, a7
003344|moveq|#$62, d7
003346|jsr|$3658.l
00334C|tst.w|d0
00334E|beq.w|$31a8
003352|cmpi.w|#$61, d7
003356|bne.b|$3362
003358|jsr|$36be.l
00335E|bra.w|$364c
003362|move.l|$a288.l, -(a7)
003368|move.l|a5, -(a7)
00336A|jsr|$4068.l
003370|addq.w|#$8, a7
003372|move.l|d0, -(a7)
003374|move.w|d7, -(a7)
003376|jsr|$381e.l
00337C|addq.w|#$6, a7
00337E|tst.w|d0
003380|bne.w|$364c
003384|move.l|#$9668, -(a7)
00338A|bra.w|$3644
00338E|move.l|a5, -(a7)
003390|jsr|$40bc.l
003396|addq.w|#$4, a7
003398|tst.w|d0
00339A|bne.b|$33b2
00339C|clr.l|-(a7)
00339E|move.l|a5, -(a7)
0033A0|jsr|$4068.l
0033A6|addq.w|#$8, a7
0033A8|move.l|d0, -(a7)
0033AA|jsr|$472.l
0033B0|addq.w|#$4, a7
0033B2|move.l|#$9681, -(a7)
0033B8|jsr|$40d0.l
0033BE|addq.w|#$4, a7
0033C0|jsr|$223a.l
0033C6|bra.w|$364e
0033CA|jsr|$3658.l
0033D0|tst.w|d0
0033D2|beq.w|$31a8
0033D6|tst.l|$a0a2.l
0033DC|beq.b|$33e6
0033DE|move.l|$a0a2.l, -(a7)
0033E4|bra.b|$33ec
0033E6|move.l|#$9686, -(a7)
0033EC|move.l|#$9682, -(a7)
0033F2|bra.w|$31ea
0033F6|tst.w|$a26a.l
0033FC|beq.w|$31a8
003400|jsr|$3658.l
003406|tst.w|d0
003408|beq.w|$31a8
00340C|move.l|a5, -(a7)
00340E|jsr|$40bc.l
003414|addq.w|#$4, a7
003416|tst.w|d0
003418|beq.b|$3424
00341A|move.l|#$968f, -(a7)
003420|bra.w|$3644
003424|clr.l|-(a7)
003426|move.l|a5, -(a7)
003428|jsr|$4092.l
00342E|addq.w|#$8, a7
003430|move.w|d0, -(a7)
003432|move.l|#$96a3, -(a7)
003438|jsr|$49ee.l
00343E|bra.w|$3260
003442|jsr|$3658.l
003448|tst.w|d0
00344A|beq.w|$31a8
00344E|jsr|$39f0.l
003454|bra.w|$364c
003458|jsr|$3658.l
00345E|tst.w|d0
003460|beq.w|$31a8
003464|move.l|a5, -(a7)
003466|jsr|$40bc.l
00346C|addq.w|#$4, a7
00346E|tst.w|d0
003470|beq.b|$347c
003472|move.l|#$96b2, -(a7)
003478|bra.w|$3644
00347C|clr.l|-(a7)
00347E|move.l|a5, -(a7)
003480|jsr|$4092.l
003486|addq.w|#$8, a7
003488|subq.w|#$8, d0
00348A|cmpi.w|#$8, d0
00348E|bhi.w|$363e
003492|lsl.w|#$2, d0
003494|movea.w|d0, a0
003496|adda.l|#$8502, a0
00349C|movea.l|(a0), a0
00349E|jmp|(a0)
0034A0|bra.w|$364c
0034A4|jsr|$3658.l
0034AA|tst.w|d0
0034AC|beq.w|$31a8
0034B0|clr.l|-(a7)
0034B2|move.l|a5, -(a7)
0034B4|jsr|$4092.l
0034BA|addq.w|#$8, a7
0034BC|move.w|d0, $93b0.l
0034C2|bra.w|$364c
0034C6|jsr|$3658.l
0034CC|tst.w|d0
0034CE|beq.w|$31a8
0034D2|jsr|$38aa.l
0034D8|bra.w|$364c
0034DC|jsr|$3658.l
0034E2|tst.w|d0
0034E4|beq.w|$31a8
0034E8|moveq|#$1, d0
0034EA|move.l|d0, -(a7)
0034EC|move.l|a5, -(a7)
0034EE|jsr|$4092.l
0034F4|addq.w|#$8, a7
0034F6|tst.l|d0
0034F8|beq.w|$364c
0034FC|jsr|$15de.l
003502|bra.w|$364c
003506|jsr|$3658.l
00350C|tst.w|d0
00350E|beq.w|$31a8
003512|moveq|#$a, d7
003514|tst.w|$a276.l
00351A|beq.w|$31a8
00351E|jsr|$490.l
003524|bra.w|$364c
003528|tst.w|$a26a.l
00352E|beq.w|$31a8
003532|move.l|a5, -(a7)
003534|jsr|$40bc.l
00353A|addq.w|#$4, a7
00353C|tst.w|d0
00353E|bne.b|$3556
003540|clr.l|-(a7)
003542|move.l|a5, -(a7)
003544|jsr|$4068.l
00354A|addq.w|#$8, a7
00354C|move.l|d0, -(a7)
00354E|jsr|$472.l
003554|addq.w|#$4, a7
003556|moveq|#$1, d0
003558|move.l|d0, -(a7)
00355A|pea.l|$6(a5)
00355E|jsr|$4092.l
003564|addq.w|#$8, a7
003566|move.w|d0, $a280.l
00356C|moveq|#$2, d0
00356E|move.w|d0, $a282.l
003574|jsr|$41a8.l
00357A|move.w|d0, d7
00357C|cmpi.w|#$63, d0
003580|beq.b|$3594
003582|moveq|#$1, d0
003584|move.w|d0, $a282.l
00358A|move.w|d7, -(a7)
00358C|jsr|$4256.l
003592|addq.w|#$2, a7
003594|move.l|#$96d9, -(a7)
00359A|jsr|$40d0.l
0035A0|addq.w|#$4, a7
0035A2|move.l|#$a0a6, -(a7)
0035A8|move.l|$a09e.l, -(a7)
0035AE|jsr|$3672.l
0035B4|addq.w|#$8, a7
0035B6|move.l|d0, $a09e.l
0035BC|bra.w|$3310
0035C0|jsr|$3658.l
0035C6|tst.w|d0
0035C8|beq.w|$31a8
0035CC|moveq|#$a, d7
0035CE|tst.w|$a276.l
0035D4|beq.w|$31a8
0035D8|clr.l|-(a7)
0035DA|move.l|a5, -(a7)
0035DC|jsr|$4092.l
0035E2|addq.w|#$8, a7
0035E4|move.w|d0, -(a7)
0035E6|jsr|$5c4.l
0035EC|addq.w|#$2, a7
0035EE|bra.b|$364c
0035F0|jsr|$3658.l
0035F6|tst.w|d0
0035F8|beq.w|$31a8
0035FC|moveq|#$1, d0
0035FE|move.l|d0, -(a7)
003600|move.l|a5, -(a7)
003602|jsr|$4092.l
003608|addq.w|#$8, a7
00360A|tst.l|d0
00360C|beq.b|$364c
00360E|move.w|$a282.l, $a27e.l
003618|clr.w|$a282.l
00361E|move.l|#$9d58, -(a7)
003624|jsr|$4170.l
00362A|bra.b|$364a
00362C|moveq|#$8, d0
00362E|move.w|d0, $93b2.l
003634|bra.b|$364c
003636|moveq|#$a, d0
003638|bra.b|$362e
00363A|moveq|#$10, d0
00363C|bra.b|$362e
00363E|move.l|#$96ca, -(a7)
003644|jsr|$4a22.l
00364A|addq.w|#$4, a7
00364C|moveq|#$1, d0
00364E|movem.l|-$c(a6), d6-d7/a5
003654|unlk|a6
003656|rts|
003658|link.w|a6, #$0
00365C|jsr|$41a8.l
003662|cmpi.w|#$a, d0
003666|bne.b|$366c
003668|moveq|#$1, d0
00366A|bra.b|$366e
00366C|clr.w|d0
00366E|unlk|a6
003670|rts|
003672|link.w|a6, #$fff4
003676|movem.l|a3-a5, (a7)
00367A|movea.l|$8(a6), a5
00367E|movea.l|$c(a6), a4
003682|move.l|a5, d0
003684|bne.b|$3694
003686|move.w|#$80, -(a7)
00368A|jsr|$4932.l
003690|addq.w|#$2, a7
003692|movea.l|d0, a5
003694|movea.l|a5, a3
003696|tst.b|(a4)
003698|beq.b|$36b0
00369A|move.l|a5, d0
00369C|move.l|d0, -(a7)
00369E|move.w|#$7f, d0
0036A2|ext.l|d0
0036A4|add.l|d0, (a7)
0036A6|move.l|(a7)+, d0
0036A8|cmp.l|a3, d0
0036AA|bls.b|$36b0
0036AC|move.b|(a4)+, (a3)+
0036AE|bra.b|$3696
0036B0|clr.b|(a3)+
0036B2|move.l|a5, d0
0036B4|movem.l|-$c(a6), a3-a5
0036BA|unlk|a6
0036BC|rts|
0036BE|link.w|a6, #$fff8
0036C2|movem.l|d7/a5, (a7)
0036C6|moveq|#$10, d7
0036C8|movea.l|#$9ef0, a5
0036CE|subq.w|#$1, d7
0036D0|beq.b|$36e2
0036D2|clr.w|(a5)
0036D4|clr.l|$e(a5)
0036D8|clr.l|$12(a5)
0036DC|adda.w|#$18, a5
0036E0|bra.b|$36ce
0036E2|movem.l|-$8(a6), d7/a5
0036E8|unlk|a6
0036EA|rts|
0036EC|link.w|a6, #$fff4
0036F0|movem.l|d7, (a7)
0036F4|cmpi.w|#$62, $8(a6)
0036FA|bne.b|$370a
0036FC|move.l|$e(a6), -(a7)
003700|clr.l|-(a7)
003702|move.l|$a(a6), -(a7)
003706|moveq|#$1, d0
003708|bra.b|$3728
00370A|pea.l|-$8(a6)
00370E|pea.l|-$4(a6)
003712|jsr|$89e.l
003718|addq.w|#$8, a7
00371A|move.l|$e(a6), -(a7)
00371E|move.l|-$8(a6), -(a7)
003722|move.l|-$4(a6), -(a7)
003726|moveq|#$2, d0
003728|move.w|d0, -(a7)
00372A|jsr|$3742.l
003730|lea.l|$e(a7), a7
003734|move.w|d0, d7
003736|move.w|d7, d0
003738|movem.l|-$c(a6), d7
00373E|unlk|a6
003740|rts|
003742|link.w|a6, #$fff2
003746|movem.l|d6-d7/a5, (a7)
00374A|move.l|$a(a6), d7
00374E|move.l|d7, $a284.l
003754|moveq|#$2, d0
003756|move.w|d0, -(a7)
003758|pea.l|-$2(a6)
00375C|moveq|#$1, d0
00375E|move.w|d0, -(a7)
003760|jsr|$42ac.l
003766|addq.w|#$8, a7
003768|tst.w|d0
00376A|bne.b|$3772
00376C|clr.w|d0
00376E|bra.w|$3814
003772|moveq|#$10, d6
003774|movea.l|#$9ef0, a5
00377A|subq.w|#$1, d6
00377C|beq.b|$378e
00377E|tst.w|(a5)
003780|beq.b|$3788
003782|cmp.l|$2(a5), d7
003786|beq.b|$37a4
003788|adda.w|#$18, a5
00378C|bra.b|$377a
00378E|moveq|#$10, d6
003790|movea.l|#$9ef0, a5
003796|subq.w|#$1, d6
003798|beq.b|$376c
00379A|tst.w|(a5)
00379C|beq.b|$37a4
00379E|adda.w|#$18, a5
0037A2|bra.b|$3796
0037A4|cmpi.w|#$1, $8(a6)
0037AA|beq.b|$37b4
0037AC|move.w|(a5), d0
0037AE|and.w|$8(a6), d0
0037B2|bne.b|$376c
0037B4|move.w|$8(a6), d0
0037B8|or.w|d0, (a5)
0037BA|move.l|d7, $2(a5)
0037BE|move.w|$8(a6), d0
0037C2|subq.w|#$1, d0
0037C4|cmpi.w|#$3, d0
0037C8|bhi.b|$3812
0037CA|lsl.w|#$2, d0
0037CC|movea.w|d0, a0
0037CE|adda.l|#$8598, a0
0037D4|movea.l|(a0), a0
0037D6|jmp|(a0)
0037D8|bra.b|$3812
0037DA|move.l|$12(a6), -(a7)
0037DE|move.l|$e(a5), -(a7)
0037E2|jsr|$3672.l
0037E8|addq.w|#$8, a7
0037EA|move.l|d0, $e(a5)
0037EE|bra.b|$3812
0037F0|move.l|$e(a6), $6(a5)
0037F6|move.l|$12(a6), -(a7)
0037FA|move.l|$12(a5), -(a7)
0037FE|jsr|$3672.l
003804|addq.w|#$8, a7
003806|move.l|d0, $12(a5)
00380A|bra.b|$3812
00380C|move.l|$e(a6), $a(a5)
003812|moveq|#$1, d0
003814|movem.l|-$e(a6), d6-d7/a5
00381A|unlk|a6
00381C|rts|
00381E|link.w|a6, #$fffc
003822|movem.l|d7, (a7)
003826|move.w|$8(a6), d0
00382A|movea.l|#$85a8, a0
003830|move.w|#$3, d1
003834|bra.b|$3838
003836|addq.w|#$4, a0
003838|cmp.w|(a0)+, d0
00383A|dbeq|d1, $3836
00383E|movea.l|(a0), a0
003840|jmp|(a0)
003842|bra.b|$384e
003844|moveq|#$1, d7
003846|bra.b|$384e
003848|moveq|#$2, d7
00384A|bra.b|$384e
00384C|moveq|#$4, d7
00384E|move.l|$a(a6), -(a7)
003852|move.w|d7, -(a7)
003854|jsr|$3866.l
00385A|addq.w|#$6, a7
00385C|movem.l|-$4(a6), d7
003862|unlk|a6
003864|rts|
003866|link.w|a6, #$fff4
00386A|movem.l|d6-d7/a5, (a7)
00386E|move.w|$8(a6), d7
003872|moveq|#$10, d6
003874|movea.l|#$9ef0, a5
00387A|subq.w|#$1, d6
00387C|beq.b|$389e
00387E|move.w|d7, d0
003880|and.w|(a5), d0
003882|beq.b|$388e
003884|move.l|$2(a5), d0
003888|cmp.l|$a(a6), d0
00388C|beq.b|$3894
00388E|adda.w|#$18, a5
003892|bra.b|$387a
003894|move.w|d7, d0
003896|not.w|d0
003898|and.w|d0, (a5)
00389A|moveq|#$1, d0
00389C|bra.b|$38a0
00389E|clr.w|d0
0038A0|movem.l|-$c(a6), d6-d7/a5
0038A6|unlk|a6
0038A8|rts|
0038AA|link.w|a6, #$fff8
0038AE|movem.l|d7/a5, (a7)
0038B2|moveq|#$10, d7
0038B4|movea.l|#$9ef0, a5
0038BA|subq.w|#$1, d7
0038BC|beq.w|$3942
0038C0|jsr|$19ae.l
0038C6|tst.w|d0
0038C8|bne.b|$3942
0038CA|move.w|(a5), d0
0038CC|andi.w|#$1, d0
0038D0|beq.b|$38e8
0038D2|move.l|$e(a5), -(a7)
0038D6|move.l|$2(a5), -(a7)
0038DA|moveq|#$20, d0
0038DC|move.w|d0, -(a7)
0038DE|jsr|$394c.l
0038E4|lea.l|$a(a7), a7
0038E8|jsr|$19ae.l
0038EE|tst.w|d0
0038F0|bne.b|$3942
0038F2|move.w|(a5), d0
0038F4|andi.w|#$2, d0
0038F8|beq.b|$3910
0038FA|move.l|$12(a5), -(a7)
0038FE|move.l|$2(a5), -(a7)
003902|moveq|#$72, d0
003904|move.w|d0, -(a7)
003906|jsr|$394c.l
00390C|lea.l|$a(a7), a7
003910|jsr|$19ae.l
003916|tst.w|d0
003918|bne.b|$3942
00391A|move.w|(a5), d0
00391C|andi.w|#$4, d0
003920|beq.b|$393a
003922|move.l|#$96ef, -(a7)
003928|move.l|$2(a5), -(a7)
00392C|moveq|#$73, d0
00392E|move.w|d0, -(a7)
003930|jsr|$394c.l
003936|lea.l|$a(a7), a7
00393A|adda.w|#$18, a5
00393E|bra.w|$38ba
003942|movem.l|-$8(a6), d7/a5
003948|unlk|a6
00394A|rts|
00394C|link.w|a6, #$fff8
003950|movem.l|d7/a5, (a7)
003954|movea.l|$e(a6), a5
003958|move.l|$a(a6), -(a7)
00395C|move.l|#$96f0, -(a7)
003962|jsr|$4a46.l
003968|addq.w|#$8, a7
00396A|move.w|$8(a6), -(a7)
00396E|move.l|#$96f6, -(a7)
003974|jsr|$4a46.l
00397A|addq.w|#$6, a7
00397C|move.w|#$7fff, -(a7)
003980|move.l|$a(a6), -(a7)
003984|moveq|#$1, d0
003986|move.w|d0, -(a7)
003988|jsr|$4266.l
00398E|addq.w|#$8, a7
003990|move.l|#$96fb, -(a7)
003996|jsr|$4a46.l
00399C|addq.w|#$4, a7
00399E|move.b|(a5)+, d0
0039A0|ext.w|d0
0039A2|move.w|d0, d7
0039A4|beq.b|$39d4
0039A6|cmpi.w|#$a, d7
0039AA|bne.b|$39b4
0039AC|move.l|#$96fe, -(a7)
0039B2|bra.b|$3996
0039B4|cmpi.w|#$5c, d7
0039B8|bne.b|$39c2
0039BA|move.l|#$9701, -(a7)
0039C0|bra.b|$3996
0039C2|move.l|#$9d72, -(a7)
0039C8|move.w|d7, -(a7)
0039CA|jsr|$66dc.l
0039D0|addq.w|#$6, a7
0039D2|bra.b|$399e
0039D4|move.l|#$9d72, -(a7)
0039DA|moveq|#$a, d0
0039DC|move.w|d0, -(a7)
0039DE|jsr|$66dc.l
0039E4|addq.w|#$6, a7
0039E6|movem.l|-$8(a6), d7/a5
0039EC|unlk|a6
0039EE|rts|
0039F0|link.w|a6, #$fff8
0039F4|movem.l|d7/a5, (a7)
0039F8|clr.w|d7
0039FA|cmpi.w|#$3, d7
0039FE|bge.w|$3af0
003A02|move.w|d7, d0
003A04|ext.l|d0
003A06|lsl.l|#$2, d0
003A08|movea.l|d0, a0
003A0A|adda.l|#$a086, a0
003A10|move.l|(a0), d1
003A12|movea.l|d1, a5
003A14|move.l|a5, d0
003A16|bne.b|$3a1c
003A18|addq.w|#$1, d7
003A1A|bra.b|$39fa
003A1C|move.w|d7, d0
003A1E|ext.l|d0
003A20|lsl.l|#$2, d0
003A22|movea.l|d0, a0
003A24|adda.l|#$93b4, a0
003A2A|move.l|(a0), -(a7)
003A2C|move.l|#$9704, -(a7)
003A32|jsr|$4a46.l
003A38|addq.w|#$8, a7
003A3A|cmpi.w|#$2, d7
003A3E|bge.b|$3a70
003A40|move.w|d7, d0
003A42|addq.w|#$1, d0
003A44|ext.l|d0
003A46|lsl.l|#$2, d0
003A48|movea.l|d0, a0
003A4A|adda.l|#$a086, a0
003A50|move.l|(a0), d0
003A52|cmp.l|a5, d0
003A54|bne.b|$3a70
003A56|addq.w|#$1, d7
003A58|move.w|d7, d0
003A5A|ext.l|d0
003A5C|lsl.l|#$2, d0
003A5E|movea.l|d0, a0
003A60|adda.l|#$93b4, a0
003A66|move.l|(a0), -(a7)
003A68|move.l|#$9707, -(a7)
003A6E|bra.b|$3a32
003A70|move.l|#$970e, -(a7)
003A76|jsr|$4a46.l
003A7C|addq.w|#$4, a7
003A7E|move.l|a5, d0
003A80|beq.b|$3a18
003A82|move.l|#$9710, -(a7)
003A88|jsr|$4a46.l
003A8E|addq.w|#$4, a7
003A90|move.l|$4(a5), -(a7)
003A94|jsr|$3afa.l
003A9A|addq.w|#$4, a7
003A9C|move.l|#$9712, -(a7)
003AA2|jsr|$4a46.l
003AA8|addq.w|#$4, a7
003AAA|move.l|$8(a5), -(a7)
003AAE|jsr|$3afa.l
003AB4|addq.w|#$4, a7
003AB6|move.l|#$9715, -(a7)
003ABC|jsr|$4a46.l
003AC2|addq.w|#$4, a7
003AC4|move.l|$c(a5), -(a7)
003AC8|jsr|$3afa.l
003ACE|addq.w|#$4, a7
003AD0|move.w|$18(a5), -(a7)
003AD4|move.l|#$971b, -(a7)
003ADA|jsr|$4a46.l
003AE0|addq.w|#$6, a7
003AE2|jsr|$19ae.l
003AE8|tst.w|d0
003AEA|bne.b|$3af0
003AEC|movea.l|(a5), a5
003AEE|bra.b|$3a7e
003AF0|movem.l|-$8(a6), d7/a5
003AF6|unlk|a6
003AF8|rts|
003AFA|link.w|a6, #$fff8
003AFE|movem.l|d6-d7, (a7)
003B02|cmpi.l|#$80000000, $8(a6)
003B0A|beq.b|$3b2a
003B0C|cmpi.l|#$7fffffff, $8(a6)
003B14|beq.b|$3b2a
003B16|move.l|$8(a6), -(a7)
003B1A|move.l|#$9722, -(a7)
003B20|jsr|$4a46.l
003B26|addq.w|#$8, a7
003B28|bra.b|$3b58
003B2A|cmpi.l|#$80000000, $8(a6)
003B32|bne.b|$3b38
003B34|moveq|#$2d, d0
003B36|bra.b|$3b3a
003B38|moveq|#$2b, d0
003B3A|move.w|d0, d7
003B3C|moveq|#$8, d6
003B3E|move.w|d6, d0
003B40|subq.w|#$1, d6
003B42|tst.w|d0
003B44|beq.b|$3b58
003B46|move.l|#$9d72, -(a7)
003B4C|move.w|d7, -(a7)
003B4E|jsr|$66dc.l
003B54|addq.w|#$6, a7
003B56|bra.b|$3b3e
003B58|movem.l|-$8(a6), d6-d7
003B5E|unlk|a6
003B60|rts|
003B62|link.w|a6, #$fff4
003B66|movem.l|d6-d7/a5, (a7)
003B6A|movea.l|$8(a6), a5
003B6E|moveq|#$a, d6
003B70|clr.w|-(a7)
003B72|move.l|a5, -(a7)
003B74|jsr|$3bbe.l
003B7A|addq.w|#$6, a7
003B7C|tst.w|d0
003B7E|bge.b|$3b84
003B80|clr.w|d0
003B82|bra.b|$3bb4
003B84|addq.l|#$6, a5
003B86|subq.w|#$1, d6
003B88|jsr|$41a8.l
003B8E|move.w|d0, d7
003B90|cmpi.w|#$2c, d0
003B94|beq.b|$3b70
003B96|move.w|d7, -(a7)
003B98|jsr|$4256.l
003B9E|addq.w|#$2, a7
003BA0|move.w|d6, d0
003BA2|subq.w|#$1, d6
003BA4|tst.w|d0
003BA6|beq.b|$3bb2
003BA8|movea.l|a5, a0
003BAA|addq.l|#$6, a5
003BAC|moveq|#$1, d0
003BAE|move.b|d0, (a0)
003BB0|bra.b|$3ba0
003BB2|moveq|#$1, d0
003BB4|movem.l|-$c(a6), d6-d7/a5
003BBA|unlk|a6
003BBC|rts|
003BBE|link.w|a6, #$ffea
003BC2|movem.l|a4-a5, (a7)
003BC6|movea.l|$8(a6), a5
003BCA|lea.l|-$6(a6), a4
003BCE|move.l|a5, -(a7)
003BD0|jsr|$3e1c.l
003BD6|addq.w|#$4, a7
003BD8|move.w|d0, -$8(a6)
003BDC|cmpi.w|#$fffe, -$8(a6)
003BE2|beq.b|$3bf0
003BE4|cmpi.w|#$fffd, -$8(a6)
003BEA|bne.b|$3c32
003BEC|bra.w|$3e10
003BF0|clr.l|-(a7)
003BF2|jsr|$3e1c.l
003BF8|addq.w|#$4, a7
003BFA|move.w|d0, -$8(a6)
003BFE|move.w|-$8(a6), d0
003C02|andi.w|#$ff00, d0
003C06|cmp.w|$c(a6), d0
003C0A|bgt.w|$3d28
003C0E|move.w|-$8(a6), -(a7)
003C12|jsr|$3ef4.l
003C18|addq.w|#$2, a7
003C1A|moveq|#$1, d0
003C1C|bra.w|$3e12
003C20|tst.w|-$a(a6)
003C24|bne.w|$3e10
003C28|move.l|#$974b, -(a7)
003C2E|bra.w|$3e08
003C32|move.w|-$8(a6), d0
003C36|andi.w|#$ff, d0
003C3A|movea.l|#$85c0, a0
003C40|move.w|#$4, d1
003C44|bra.b|$3c48
003C46|addq.w|#$4, a0
003C48|cmp.w|(a0)+, d0
003C4A|dbeq|d1, $3c46
003C4E|movea.l|(a0), a0
003C50|jmp|(a0)
003C52|bra.b|$3bf0
003C54|move.w|#$400, -(a7)
003C58|move.l|a5, -(a7)
003C5A|jsr|$3bbe.l
003C60|addq.w|#$6, a7
003C62|tst.w|d0
003C64|ble.w|$3e10
003C68|move.l|$2(a5), d0
003C6C|not.l|d0
003C6E|move.l|d0, $2(a5)
003C72|bra.w|$3bf0
003C76|move.w|#$400, -(a7)
003C7A|move.l|a5, -(a7)
003C7C|jsr|$3bbe.l
003C82|addq.w|#$6, a7
003C84|tst.w|d0
003C86|ble.w|$3e10
003C8A|move.l|$2(a5), d0
003C8E|neg.l|d0
003C90|bra.b|$3c6e
003C92|move.w|#$400, -(a7)
003C96|move.l|a5, -(a7)
003C98|jsr|$3bbe.l
003C9E|addq.w|#$6, a7
003CA0|tst.w|d0
003CA2|ble.w|$3e10
003CA6|move.l|$2(a5), $a284.l
003CAE|moveq|#$4, d0
003CB0|move.w|d0, -(a7)
003CB2|pea.l|-$e(a6)
003CB6|clr.w|d0
003CB8|move.b|(a5), d0
003CBA|andi.w|#$2, d0
003CBE|beq.b|$3cca
003CC0|clr.w|d0
003CC2|move.b|$1(a5), d0
003CC6|move.w|d0, -(a7)
003CC8|bra.b|$3ccc
003CCA|clr.w|-(a7)
003CCC|jsr|$42ac.l
003CD2|addq.w|#$8, a7
003CD4|move.l|-$e(a6), $2(a5)
003CDA|moveq|#$2, d0
003CDC|move.b|d0, (a5)
003CDE|clr.b|$1(a5)
003CE2|bra.w|$3bf0
003CE6|clr.w|-(a7)
003CE8|move.l|a5, -(a7)
003CEA|jsr|$3bbe.l
003CF0|addq.w|#$6, a7
003CF2|tst.w|d0
003CF4|ble.w|$3e10
003CF8|clr.l|-(a7)
003CFA|jsr|$3e1c.l
003D00|addq.w|#$4, a7
003D02|move.w|d0, -$8(a6)
003D06|cmpi.w|#$29, d0
003D0A|bne.w|$3df6
003D0E|bra.w|$3bf0
003D12|move.w|-$8(a6), -(a7)
003D16|jsr|$3ef4.l
003D1C|addq.w|#$2, a7
003D1E|moveq|#$1, d0
003D20|move.b|d0, (a5)
003D22|clr.w|d0
003D24|bra.w|$3e12
003D28|move.w|-$8(a6), d0
003D2C|andi.w|#$ff, d0
003D30|subi.w|#$2a, d0
003D34|cmpi.w|#$5, d0
003D38|bhi.w|$3de2
003D3C|lsl.w|#$2, d0
003D3E|movea.w|d0, a0
003D40|adda.l|#$85de, a0
003D46|movea.l|(a0), a0
003D48|jmp|(a0)
003D4A|bra.w|$3c20
003D4E|move.w|#$200, -(a7)
003D52|move.l|a4, -(a7)
003D54|jsr|$3bbe.l
003D5A|addq.w|#$6, a7
003D5C|move.w|d0, -$a(a6)
003D60|ble.w|$3c20
003D64|pea.l|$2(a4)
003D68|move.l|$2(a5), -(a7)
003D6C|jsr|$8028.l
003D72|addq.w|#$8, a7
003D74|bra.w|$3c6e
003D78|move.w|#$200, -(a7)
003D7C|move.l|a4, -(a7)
003D7E|jsr|$3bbe.l
003D84|addq.w|#$6, a7
003D86|move.w|d0, -$a(a6)
003D8A|ble.w|$3c20
003D8E|pea.l|$2(a4)
003D92|move.l|$2(a5), -(a7)
003D96|jsr|$7fe4.l
003D9C|bra.b|$3d72
003D9E|move.w|#$100, -(a7)
003DA2|move.l|a4, -(a7)
003DA4|jsr|$3bbe.l
003DAA|addq.w|#$6, a7
003DAC|move.w|d0, -$a(a6)
003DB0|ble.w|$3c20
003DB4|move.l|$2(a4), d0
003DB8|add.l|d0, $2(a5)
003DBC|bra.w|$3bf0
003DC0|move.w|#$100, -(a7)
003DC4|move.l|a4, -(a7)
003DC6|jsr|$3bbe.l
003DCC|addq.w|#$6, a7
003DCE|move.w|d0, -$a(a6)
003DD2|ble.w|$3c20
003DD6|move.l|$2(a4), d0
003DDA|sub.l|d0, $2(a5)
003DDE|bra.w|$3bf0
003DE2|move.w|-$8(a6), -(a7)
003DE6|jsr|$3ef4.l
003DEC|addq.w|#$2, a7
003DEE|move.l|#$9734, -(a7)
003DF4|bra.b|$3e08
003DF6|move.w|-$8(a6), -(a7)
003DFA|jsr|$3ef4.l
003E00|addq.w|#$2, a7
003E02|move.l|#$9728, -(a7)
003E08|jsr|$4a22.l
003E0E|addq.w|#$4, a7
003E10|moveq|#$ff, d0
003E12|movem.l|-$16(a6), a4-a5
003E18|unlk|a6
003E1A|rts|
003E1C|link.w|a6, #$fffc
003E20|movem.l|d7, (a7)
003E24|jsr|$41a8.l
003E2A|move.w|d0, d7
003E2C|movea.l|#$85f6, a0
003E32|move.w|#$7, d1
003E36|bra.b|$3e3a
003E38|addq.w|#$4, a0
003E3A|cmp.w|(a0)+, d0
003E3C|dbeq|d1, $3e38
003E40|movea.l|(a0), a0
003E42|jmp|(a0)
003E44|bra.b|$3e24
003E46|tst.l|$8(a6)
003E4A|bne.b|$3e6a
003E4C|move.l|#$975b, -(a7)
003E52|jsr|$4a22.l
003E58|addq.w|#$4, a7
003E5A|move.w|d7, -(a7)
003E5C|jsr|$4256.l
003E62|addq.w|#$2, a7
003E64|moveq|#$fd, d0
003E66|bra.w|$3eea
003E6A|movea.l|$8(a6), a0
003E6E|moveq|#$2, d0
003E70|move.b|d0, (a0)
003E72|move.w|$a268.l, d0
003E78|movea.l|$8(a6), a0
003E7C|move.b|d0, $1(a0)
003E80|movea.l|$8(a6), a0
003E84|move.l|$a288.l, $2(a0)
003E8C|moveq|#$fe, d0
003E8E|bra.b|$3eea
003E90|move.w|d7, d0
003E92|ori.w|#$200, d0
003E96|bra.b|$3eea
003E98|move.w|d7, d0
003E9A|ori.w|#$100, d0
003E9E|bra.b|$3eea
003EA0|cmpi.w|#$30, d7
003EA4|blt.b|$3ebc
003EA6|cmpi.w|#$39, d7
003EAA|bgt.b|$3ebc
003EAC|move.w|d7, -(a7)
003EAE|move.l|$8(a6), -(a7)
003EB2|jsr|$3f1e.l
003EB8|addq.w|#$6, a7
003EBA|bra.b|$3eea
003EBC|cmpi.w|#$61, d7
003EC0|blt.b|$3ec8
003EC2|cmpi.w|#$7a, d7
003EC6|ble.b|$3eda
003EC8|cmpi.w|#$41, d7
003ECC|blt.b|$3ed4
003ECE|cmpi.w|#$5a, d7
003ED2|ble.b|$3eda
003ED4|cmpi.w|#$5f, d7
003ED8|bne.b|$3ee8
003EDA|move.w|d7, -(a7)
003EDC|move.l|$8(a6), -(a7)
003EE0|jsr|$3ffe.l
003EE6|bra.b|$3eb8
003EE8|move.w|d7, d0
003EEA|movem.l|-$4(a6), d7
003EF0|unlk|a6
003EF2|rts|
003EF4|link.w|a6, #$0
003EF8|cmpi.w|#$fffd, $8(a6)
003EFE|beq.b|$3f1a
003F00|cmpi.w|#$fffe, $8(a6)
003F06|beq.b|$3f1a
003F08|move.w|$8(a6), d0
003F0C|andi.w|#$ff, d0
003F10|move.w|d0, -(a7)
003F12|jsr|$4256.l
003F18|addq.w|#$2, a7
003F1A|unlk|a6
003F1C|rts|
003F1E|link.w|a6, #$fff0
003F22|movem.l|d4-d7, (a7)
003F26|move.w|$c(a6), d7
003F2A|clr.l|d6
003F2C|moveq|#$a, d4
003F2E|tst.l|$8(a6)
003F32|bne.b|$3f52
003F34|move.l|#$9772, -(a7)
003F3A|jsr|$4a22.l
003F40|addq.w|#$4, a7
003F42|move.w|d7, -(a7)
003F44|jsr|$4256.l
003F4A|addq.w|#$2, a7
003F4C|moveq|#$fd, d0
003F4E|bra.w|$3ff4
003F52|cmpi.w|#$30, d7
003F56|bne.b|$3f7e
003F58|jsr|$41a8.l
003F5E|move.w|d0, d7
003F60|cmpi.w|#$78, d0
003F64|bne.b|$3f6a
003F66|moveq|#$10, d4
003F68|bra.b|$3f88
003F6A|move.w|d7, -(a7)
003F6C|jsr|$4256.l
003F72|addq.w|#$2, a7
003F74|cmpi.w|#$7c, d7
003F78|beq.b|$3f88
003F7A|moveq|#$8, d4
003F7C|bra.b|$3f88
003F7E|move.w|d7, -(a7)
003F80|jsr|$4256.l
003F86|addq.w|#$2, a7
003F88|jsr|$41a8.l
003F8E|move.w|d0, d7
003F90|subi.w|#$57, d0
003F94|move.w|d0, d5
003F96|cmpi.w|#$a, d0
003F9A|bge.b|$3fba
003F9C|move.w|d7, d0
003F9E|subi.w|#$37, d0
003FA2|move.w|d0, d5
003FA4|cmpi.w|#$a, d0
003FA8|bge.b|$3fba
003FAA|move.w|d7, d0
003FAC|subi.w|#$30, d0
003FB0|move.w|d0, d5
003FB2|blt.b|$3fda
003FB4|cmpi.w|#$9, d5
003FB8|bgt.b|$3fda
003FBA|cmp.w|d5, d4
003FBC|ble.b|$3fda
003FBE|move.l|d6, -(a7)
003FC0|clr.l|d0
003FC2|move.w|d4, d0
003FC4|move.l|d0, -(a7)
003FC6|jsr|$8108.l
003FCC|addq.w|#$8, a7
003FCE|move.l|d0, d1
003FD0|clr.l|d0
003FD2|move.w|d5, d0
003FD4|add.l|d1, d0
003FD6|move.l|d0, d6
003FD8|bra.b|$3f88
003FDA|move.w|d7, -(a7)
003FDC|jsr|$4256.l
003FE2|addq.w|#$2, a7
003FE4|movea.l|$8(a6), a0
003FE8|clr.b|(a0)
003FEA|movea.l|$8(a6), a0
003FEE|move.l|d6, $2(a0)
003FF2|moveq|#$fe, d0
003FF4|movem.l|-$10(a6), d4-d7
003FFA|unlk|a6
003FFC|rts|
003FFE|link.w|a6, #$0
004002|move.w|$c(a6), -(a7)
004006|jsr|$4256.l
00400C|addq.w|#$2, a7
00400E|tst.l|$8(a6)
004012|bne.b|$4026
004014|move.l|#$978c, -(a7)
00401A|jsr|$4a22.l
004020|addq.w|#$4, a7
004022|moveq|#$fd, d0
004024|bra.b|$4038
004026|move.l|$8(a6), -(a7)
00402A|jsr|$4474.l
004030|addq.w|#$4, a7
004032|tst.w|d0
004034|beq.b|$4022
004036|moveq|#$fe, d0
004038|unlk|a6
00403A|rts|
00403C|link.w|a6, #$fffc
004040|movem.l|a5, (a7)
004044|movea.l|$8(a6), a5
004048|clr.w|d0
00404A|move.b|(a5), d0
00404C|andi.w|#$2, d0
004050|bne.b|$4058
004052|move.w|$c(a6), d0
004056|bra.b|$405e
004058|clr.w|d0
00405A|move.b|$1(a5), d0
00405E|movem.l|-$4(a6), a5
004064|unlk|a6
004066|rts|
004068|link.w|a6, #$fffc
00406C|movem.l|a5, (a7)
004070|movea.l|$8(a6), a5
004074|clr.w|d0
004076|move.b|(a5), d0
004078|andi.w|#$1, d0
00407C|beq.b|$4084
00407E|move.l|$c(a6), d0
004082|bra.b|$4088
004084|move.l|$2(a5), d0
004088|movem.l|-$4(a6), a5
00408E|unlk|a6
004090|rts|
004092|link.w|a6, #$fffc
004096|movem.l|a5, (a7)
00409A|movea.l|$8(a6), a5
00409E|clr.w|d0
0040A0|move.b|(a5), d0
0040A2|andi.w|#$1, d0
0040A6|beq.b|$40ae
0040A8|move.l|$c(a6), d0
0040AC|bra.b|$40b2
0040AE|move.l|$2(a5), d0
0040B2|movem.l|-$4(a6), a5
0040B8|unlk|a6
0040BA|rts|
0040BC|link.w|a6, #$0
0040C0|movea.l|$8(a6), a0
0040C4|clr.w|d0
0040C6|move.b|(a0), d0
0040C8|andi.w|#$1, d0
0040CC|unlk|a6
0040CE|rts|
0040D0|link.w|a6, #$fff4
0040D4|movem.l|d7/a4-a5, (a7)
0040D8|movea.l|$8(a6), a5
0040DC|movea.l|#$a0a6, a4
0040E2|jsr|$41a8.l
0040E8|move.w|d0, d7
0040EA|cmpi.w|#$a, d0
0040EE|beq.b|$4120
0040F0|cmpi.w|#$a, d7
0040F4|beq.b|$4128
0040F6|cmpi.w|#$5c, d7
0040FA|bne.b|$4114
0040FC|jsr|$41a8.l
004102|move.w|d0, d7
004104|cmpi.w|#$a, d0
004108|beq.b|$4114
00410A|cmpi.w|#$5c, d7
00410E|beq.b|$4114
004110|moveq|#$5c, d0
004112|move.b|d0, (a4)+
004114|move.b|d7, (a4)+
004116|jsr|$41a8.l
00411C|move.w|d0, d7
00411E|bra.b|$40f0
004120|tst.b|(a5)
004122|beq.b|$4128
004124|move.b|(a5)+, (a4)+
004126|bra.b|$4120
004128|moveq|#$a, d0
00412A|move.b|d0, (a4)+
00412C|clr.b|(a4)
00412E|movem.l|-$c(a6), d7/a4-a5
004134|unlk|a6
004136|rts|
004138|link.w|a6, #$fffc
00413C|movem.l|a5, (a7)
004140|moveq|#$a, d0
004142|move.w|d0, -(a7)
004144|jsr|$4932.l
00414A|addq.w|#$2, a7
00414C|movea.l|d0, a5
00414E|move.l|$a07e.l, (a5)
004154|moveq|#$2, d0
004156|move.w|d0, $4(a5)
00415A|move.l|$8(a6), $6(a5)
004160|move.l|a5, $a07e.l
004166|movem.l|-$4(a6), a5
00416C|unlk|a6
00416E|rts|
004170|link.w|a6, #$fffc
004174|movem.l|a5, (a7)
004178|moveq|#$a, d0
00417A|move.w|d0, -(a7)
00417C|jsr|$4932.l
004182|addq.w|#$2, a7
004184|movea.l|d0, a5
004186|move.l|$a07e.l, (a5)
00418C|moveq|#$1, d0
00418E|move.w|d0, $4(a5)
004192|move.l|$8(a6), $6(a5)
004198|move.l|a5, $a07e.l
00419E|movem.l|-$4(a6), a5
0041A4|unlk|a6
0041A6|rts|
0041A8|link.w|a6, #$fff8
0041AC|movem.l|d7/a5, (a7)
0041B0|tst.w|$a26e.l
0041B6|beq.b|$41ca
0041B8|move.w|$a26e.l, d7
0041BE|clr.w|$a26e.l
0041C4|move.w|d7, d0
0041C6|bra.w|$424c
0041CA|movea.l|$a07e.l, a5
0041D0|move.l|a5, d0
0041D2|beq.b|$424a
0041D4|move.w|$4(a5), d0
0041D8|cmpi.w|#$1, d0
0041DC|beq.b|$41f6
0041DE|cmpi.w|#$2, d0
0041E2|bne.b|$4230
0041E4|movea.l|$6(a5), a0
0041E8|addq.l|#$1, $6(a5)
0041EC|move.b|(a0), d0
0041EE|ext.w|d0
0041F0|move.w|d0, d7
0041F2|beq.b|$4230
0041F4|bra.b|$41c4
0041F6|move.l|$6(a5), -(a7)
0041FA|jsr|$6696.l
004200|addq.w|#$4, a7
004202|move.w|d0, d7
004204|cmpi.w|#$ffff, d0
004208|bne.b|$41c4
00420A|cmpi.l|#$9d58, $6(a5)
004212|bne.b|$4224
004214|jsr|$19ae.l
00421A|tst.w|d0
00421C|bne.b|$41ca
00421E|jsr|$15de.l
004224|move.l|$6(a5), -(a7)
004228|jsr|$6d60.l
00422E|addq.w|#$4, a7
004230|movea.l|$a07e.l, a0
004236|move.l|(a0), d0
004238|move.l|d0, $a07e.l
00423E|move.l|a5, -(a7)
004240|jsr|$6058.l
004246|addq.w|#$4, a7
004248|bra.b|$41ca
00424A|moveq|#$ff, d0
00424C|movem.l|-$8(a6), d7/a5
004252|unlk|a6
004254|rts|
004256|link.w|a6, #$0
00425A|move.w|$8(a6), $a26e.l
004262|unlk|a6
004264|rts|
004266|link.w|a6, #$fffc
00426A|movem.l|a5, (a7)
00426E|move.w|$e(a6), -(a7)
004272|move.l|$a(a6), -(a7)
004276|move.w|$8(a6), -(a7)
00427A|move.l|#$a0a6, -(a7)
004280|jsr|$45d2.l
004286|lea.l|$c(a7), a7
00428A|movea.l|d0, a5
00428C|clr.b|(a5)
00428E|move.l|#$a0a6, -(a7)
004294|move.l|#$97a6, -(a7)
00429A|jsr|$4a46.l
0042A0|addq.w|#$8, a7
0042A2|movem.l|-$4(a6), a5
0042A8|unlk|a6
0042AA|rts|
0042AC|link.w|a6, #$0
0042B0|clr.w|-(a7)
0042B2|move.w|$e(a6), -(a7)
0042B6|move.l|$a(a6), -(a7)
0042BA|move.w|$8(a6), -(a7)
0042BE|jsr|$4370.l
0042C4|lea.l|$a(a7), a7
0042C8|tst.w|d0
0042CA|bne.b|$42d0
0042CC|clr.w|d0
0042CE|bra.b|$42e2
0042D0|move.w|$e(a6), -(a7)
0042D4|move.l|$a(a6), -(a7)
0042D8|jsr|$4318.l
0042DE|addq.w|#$6, a7
0042E0|moveq|#$1, d0
0042E2|unlk|a6
0042E4|rts|
0042E6|link.w|a6, #$0
0042EA|move.w|$e(a6), -(a7)
0042EE|move.l|$a(a6), -(a7)
0042F2|jsr|$4318.l
0042F8|addq.w|#$6, a7
0042FA|moveq|#$1, d0
0042FC|move.w|d0, -(a7)
0042FE|move.w|$e(a6), -(a7)
004302|move.l|$a(a6), -(a7)
004306|move.w|$8(a6), -(a7)
00430A|jsr|$4370.l
004310|lea.l|$a(a7), a7
004314|unlk|a6
004316|rts|
004318|link.w|a6, #$fff4
00431C|movem.l|d6-d7/a5, (a7)
004320|movea.l|$8(a6), a5
004324|cmpi.w|#$1, $93b0.l
00432C|bne.b|$4366
00432E|move.w|$c(a6), d0
004332|andi.w|#$1, d0
004336|bne.b|$4366
004338|clr.w|d7
00433A|cmp.w|$c(a6), d7
00433E|bcc.b|$4366
004340|movea.w|d7, a0
004342|adda.l|a5, a0
004344|move.b|(a0), d0
004346|ext.w|d0
004348|move.w|d0, d6
00434A|movea.w|d7, a0
00434C|adda.l|a5, a0
00434E|move.w|d7, d0
004350|addq.w|#$1, d0
004352|movea.w|d0, a1
004354|adda.l|a5, a1
004356|move.b|(a1), (a0)
004358|move.w|d7, d0
00435A|addq.w|#$1, d0
00435C|movea.w|d0, a0
00435E|adda.l|a5, a0
004360|move.b|d6, (a0)
004362|addq.w|#$2, d7
004364|bra.b|$433a
004366|movem.l|-$c(a6), d6-d7/a5
00436C|unlk|a6
00436E|rts|
004370|link.w|a6, #$ffec
004374|movem.l|d6-d7/a4-a5, (a7)
004378|move.w|$e(a6), d6
00437C|move.l|$a284.l, -$4(a6)
004384|tst.w|d6
004386|beq.w|$4418
00438A|move.l|-$4(a6), -(a7)
00438E|move.w|$8(a6), -(a7)
004392|jsr|$4430.l
004398|addq.w|#$6, a7
00439A|movea.l|d0, a5
00439C|move.l|a5, d0
00439E|bne.b|$43a6
0043A0|clr.w|d0
0043A2|bra.w|$4426
0043A6|move.w|d6, d7
0043A8|clr.l|d0
0043AA|move.w|d7, d0
0043AC|add.l|-$4(a6), d0
0043B0|cmp.l|$8(a5), d0
0043B4|bls.b|$43c2
0043B6|move.l|$8(a5), d0
0043BA|sub.l|-$4(a6), d0
0043BE|addq.l|#$1, d0
0043C0|move.w|d0, d7
0043C2|tst.w|$10(a6)
0043C6|beq.b|$43ce
0043C8|move.l|$14(a5), d0
0043CC|bra.b|$43d2
0043CE|move.l|$10(a5), d0
0043D2|movea.l|d0, a4
0043D4|move.w|d7, -(a7)
0043D6|move.l|$a(a6), -(a7)
0043DA|tst.w|$a298.l
0043E0|move.l|-$4(a6), d0
0043E4|sub.l|$4(a5), d0
0043E8|add.l|$c(a5), d0
0043EC|move.l|d0, -(a7)
0043EE|move.w|$18(a5), -(a7)
0043F2|jsr|(a4)
0043F4|lea.l|$c(a7), a7
0043F8|tst.w|d0
0043FA|beq.b|$43a0
0043FC|move.w|d7, -(a7)
0043FE|clr.w|-(a7)
004400|movea.l|$a(a6), a0
004404|adda.l|(a7)+, a0
004406|move.l|a0, $a(a6)
00440A|clr.l|d0
00440C|move.w|d7, d0
00440E|add.l|d0, -$4(a6)
004412|sub.w|d7, d6
004414|bra.w|$4384
004418|clr.l|d0
00441A|move.w|$e(a6), d0
00441E|add.l|d0, $a284.l
004424|moveq|#$1, d0
004426|movem.l|-$14(a6), d6-d7/a4-a5
00442C|unlk|a6
00442E|rts|
004430|link.w|a6, #$fffc
004434|movem.l|a5, (a7)
004438|move.w|$8(a6), d1
00443C|ext.l|d1
00443E|lsl.l|#$2, d1
004440|movea.l|d1, a0
004442|adda.l|#$a086, a0
004448|move.l|(a0), d0
00444A|movea.l|d0, a5
00444C|move.l|a5, d0
00444E|beq.b|$4468
004450|move.l|$4(a5), d0
004454|cmp.l|$a(a6), d0
004458|bgt.b|$4464
00445A|move.l|$a(a6), d0
00445E|cmp.l|$8(a5), d0
004462|blt.b|$4468
004464|movea.l|(a5), a5
004466|bra.b|$444c
004468|move.l|a5, d0
00446A|movem.l|-$4(a6), a5
004470|unlk|a6
004472|rts|
004474|link.w|a6, #$ffe2
004478|movem.l|d6-d7, (a7)
00447C|clr.w|d7
00447E|jsr|$41a8.l
004484|move.w|d0, d6
004486|move.w|d6, d0
004488|andi.w|#$ff80, d0
00448C|bne.b|$44be
00448E|move.w|d6, d0
004490|addq.w|#$1, d0
004492|movea.w|d0, a0
004494|adda.l|#$99fc, a0
00449A|move.b|(a0), d0
00449C|ext.w|d0
00449E|andi.w|#$b, d0
0044A2|bne.b|$44aa
0044A4|cmpi.w|#$5f, d6
0044A8|bne.b|$44be
0044AA|cmpi.w|#$10, d7
0044AE|bge.b|$447e
0044B0|move.w|d7, d0
0044B2|addq.w|#$1, d7
0044B4|movea.w|d0, a0
0044B6|adda.l|a6, a0
0044B8|move.b|d6, -$16(a0)
0044BC|bra.b|$447e
0044BE|move.w|d6, -(a7)
0044C0|jsr|$4256.l
0044C6|addq.w|#$2, a7
0044C8|cmpi.w|#$10, d7
0044CC|bge.b|$44dc
0044CE|move.w|d7, d0
0044D0|addq.w|#$1, d7
0044D2|movea.w|d0, a0
0044D4|adda.l|a6, a0
0044D6|clr.b|-$16(a0)
0044DA|bra.b|$44c8
0044DC|pea.l|-$16(a6)
0044E0|jsr|$457e.l
0044E6|addq.w|#$4, a7
0044E8|tst.w|d0
0044EA|bne.b|$451e
0044EC|pea.l|-$16(a6)
0044F0|jsr|$376.l
0044F6|addq.w|#$4, a7
0044F8|tst.w|d0
0044FA|bne.b|$451e
0044FC|pea.l|-$16(a6)
004500|jsr|$466e.l
004506|addq.w|#$4, a7
004508|tst.w|d0
00450A|bne.b|$451e
00450C|move.l|#$97a9, -(a7)
004512|jsr|$4a22.l
004518|addq.w|#$4, a7
00451A|clr.w|d0
00451C|bra.b|$4574
00451E|move.w|-$6(a6), d0
004522|andi.w|#$f, d0
004526|cmpi.w|#$b, d0
00452A|bhi.b|$4568
00452C|lsl.w|#$2, d0
00452E|movea.w|d0, a0
004530|adda.l|#$8626, a0
004536|movea.l|(a0), a0
004538|jmp|(a0)
00453A|bra.b|$4568
00453C|movea.l|$8(a6), a0
004540|moveq|#$1, d0
004542|bra.b|$455c
004544|movea.l|$8(a6), a0
004548|clr.b|$1(a0)
00454C|bra.b|$4560
00454E|move.l|#$97ba, -(a7)
004554|bra.b|$4512
004556|movea.l|$8(a6), a0
00455A|moveq|#$2, d0
00455C|move.b|d0, $1(a0)
004560|movea.l|$8(a6), a0
004564|moveq|#$2, d0
004566|move.b|d0, (a0)
004568|movea.l|$8(a6), a0
00456C|move.l|-$4(a6), $2(a0)
004572|moveq|#$1, d0
004574|movem.l|-$1e(a6), d6-d7
00457A|unlk|a6
00457C|rts|
00457E|link.w|a6, #$fffc
004582|movem.l|a5, (a7)
004586|movea.l|$8(a6), a5
00458A|tst.b|$1(a5)
00458E|bne.b|$45c6
004590|move.b|(a5), d0
004592|ext.w|d0
004594|movea.l|#$8656, a0
00459A|move.w|#$3, d1
00459E|bra.b|$45a2
0045A0|addq.w|#$4, a0
0045A2|cmp.w|(a0)+, d0
0045A4|dbeq|d1, $45a0
0045A8|movea.l|(a0), a0
0045AA|jmp|(a0)
0045AC|clr.l|$12(a5)
0045B0|moveq|#$1, d0
0045B2|bra.b|$45c8
0045B4|moveq|#$3, d0
0045B6|move.w|d0, $10(a5)
0045BA|bra.b|$45ac
0045BC|clr.w|$10(a5)
0045C0|bra.b|$45ac
0045C2|moveq|#$b, d0
0045C4|bra.b|$45b6
0045C6|clr.w|d0
0045C8|movem.l|-$4(a6), a5
0045CE|unlk|a6
0045D0|rts|
0045D2|link.w|a6, #$ffe4
0045D6|movem.l|a5, (a7)
0045DA|movea.l|$8(a6), a5
0045DE|tst.w|$12(a6)
0045E2|blt.b|$4616
0045E4|pea.l|-$18(a6)
0045E8|move.l|$e(a6), -(a7)
0045EC|move.w|$c(a6), -(a7)
0045F0|jsr|$4798.l
0045F6|lea.l|$a(a7), a7
0045FA|tst.w|d0
0045FC|beq.b|$4616
0045FE|move.w|$10(a6), d0
004602|swap|d0
004604|clr.w|d0
004606|swap|d0
004608|sub.l|-$6(a6), d0
00460C|move.w|d0, -$2(a6)
004610|cmp.w|$12(a6), d0
004614|bls.b|$461c
004616|move.l|$e(a6), -(a7)
00461A|bra.b|$4650
00461C|pea.l|-$18(a6)
004620|moveq|#$10, d0
004622|move.w|d0, -(a7)
004624|move.l|#$97cd, -(a7)
00462A|move.l|a5, -(a7)
00462C|jsr|$620e.l
004632|lea.l|$e(a7), a7
004636|tst.b|(a5)
004638|beq.b|$463e
00463A|addq.l|#$1, a5
00463C|bra.b|$4636
00463E|tst.w|-$2(a6)
004642|beq.b|$465a
004644|moveq|#$2b, d0
004646|move.b|d0, (a5)+
004648|clr.l|d0
00464A|move.w|-$2(a6), d0
00464E|move.l|d0, -(a7)
004650|move.l|a5, -(a7)
004652|jsr|$4ab4.l
004658|addq.w|#$8, a7
00465A|tst.b|(a5)
00465C|beq.b|$4662
00465E|addq.l|#$1, a5
004660|bra.b|$465a
004662|move.l|a5, d0
004664|movem.l|-$1c(a6), a5
00466A|unlk|a6
00466C|rts|
00466E|link.w|a6, #$ffc0
004672|movem.l|d4-d7/a5, (a7)
004676|clr.w|d7
004678|move.l|$8(a6), -(a7)
00467C|jsr|$1b80.l
004682|addq.w|#$4, a7
004684|move.w|d0, d4
004686|move.l|$a294.l, d6
00468C|movea.l|$a092.l, a5
004692|move.l|d6, d0
004694|subq.l|#$1, d6
004696|tst.l|d0
004698|beq.w|$4720
00469C|tst.l|$a092.l
0046A2|beq.b|$46b2
0046A4|clr.w|d1
0046A6|move.b|(a5), d1
0046A8|move.w|d4, d0
0046AA|cmp.w|d1, d0
0046AC|beq.b|$46b2
0046AE|addq.l|#$6, a5
0046B0|bra.b|$4692
0046B2|move.l|a5, d0
0046B4|sub.l|$a092.l, d0
0046BA|divs.w|#$6, d0
0046BE|move.w|d0, -(a7)
0046C0|pea.l|-$16(a6)
0046C4|jsr|$4d70.l
0046CA|addq.w|#$6, a7
0046CC|tst.w|d0
0046CE|bne.b|$473e
0046D0|pea.l|-$16(a6)
0046D4|move.l|$8(a6), -(a7)
0046D8|jsr|$474a.l
0046DE|addq.w|#$8, a7
0046E0|move.w|d0, d5
0046E2|ble.b|$4700
0046E4|lea.l|-$16(a6), a1
0046E8|movea.l|$8(a6), a0
0046EC|move.w|#$16, d0
0046F0|bra.b|$46f8
0046F2|move.b|(a1), (a0)
0046F4|addq.w|#$1, a0
0046F6|addq.w|#$1, a1
0046F8|dbra|d0, $46f2
0046FC|moveq|#$1, d0
0046FE|bra.b|$4740
004700|tst.w|d5
004702|bge.b|$46ae
004704|lea.l|-$16(a6), a1
004708|lea.l|-$2c(a6), a0
00470C|move.w|#$16, d0
004710|bra.b|$4718
004712|move.b|(a1), (a0)
004714|addq.w|#$1, a0
004716|addq.w|#$1, a1
004718|dbra|d0, $4712
00471C|moveq|#$1, d7
00471E|bra.b|$46ae
004720|tst.w|d7
004722|beq.b|$473e
004724|lea.l|-$2c(a6), a1
004728|movea.l|$8(a6), a0
00472C|move.w|#$16, d0
004730|bra.b|$4738
004732|move.b|(a1), (a0)
004734|addq.w|#$1, a0
004736|addq.w|#$1, a1
004738|dbra|d0, $4732
00473C|bra.b|$46fc
00473E|clr.w|d0
004740|movem.l|-$40(a6), d4-d7/a5
004746|unlk|a6
004748|rts|
00474A|link.w|a6, #$fff4
00474E|movem.l|d7/a4-a5, (a7)
004752|moveq|#$10, d7
004754|movea.l|$8(a6), a5
004758|movea.l|$c(a6), a4
00475C|move.b|(a4)+, d1
00475E|ext.w|d1
004760|move.b|(a5), d0
004762|ext.w|d0
004764|cmp.w|d1, d0
004766|beq.b|$4784
004768|tst.b|(a4)
00476A|bne.b|$4772
00476C|cmpi.b|#$5f, -(a4)
004770|beq.b|$4776
004772|clr.w|d0
004774|bra.b|$478e
004776|tst.b|(a5)
004778|bne.b|$4772
00477A|cmpi.b|#$5f, -(a5)
00477E|beq.b|$4772
004780|moveq|#$ff, d0
004782|bra.b|$478e
004784|tst.b|(a5)+
004786|beq.b|$478c
004788|subq.w|#$1, d7
00478A|bne.b|$475c
00478C|moveq|#$1, d0
00478E|movem.l|-$c(a6), d7/a4-a5
004794|unlk|a6
004796|rts|
004798|link.w|a6, #$ffd2
00479C|movem.l|d3-d7/a5, (a7)
0047A0|moveq|#$10, d0
0047A2|move.w|d0, -(a7)
0047A4|move.l|#$97d2, -(a7)
0047AA|move.l|$e(a6), -(a7)
0047AE|jsr|$6102.l
0047B4|lea.l|$a(a7), a7
0047B8|tst.l|$a078.l
0047BE|beq.w|$4868
0047C2|clr.l|d3
0047C4|moveq|#$ff, d4
0047C6|clr.w|d7
0047C8|movea.l|$a092.l, a5
0047CE|move.w|d7, d0
0047D0|ext.l|d0
0047D2|cmp.l|$a294.l, d0
0047D8|bge.b|$484e
0047DA|tst.l|$a092.l
0047E0|beq.b|$47f0
0047E2|move.l|$2(a5), d6
0047E6|clr.w|d0
0047E8|move.b|$1(a5), d0
0047EC|move.w|d0, d5
0047EE|bra.b|$480a
0047F0|move.w|d7, -(a7)
0047F2|pea.l|-$16(a6)
0047F6|jsr|$4d70.l
0047FC|addq.w|#$6, a7
0047FE|tst.w|d0
004800|bne.b|$4868
004802|move.l|-$4(a6), d6
004806|move.w|-$6(a6), d5
00480A|move.w|d5, d0
00480C|andi.w|#$f, d0
004810|cmpi.w|#$5, d0
004814|bhi.b|$482c
004816|lsl.w|#$2, d0
004818|movea.w|d0, a0
00481A|adda.l|#$866e, a0
004820|movea.l|(a0), a0
004822|jmp|(a0)
004824|bra.b|$483a
004826|tst.w|$8(a6)
00482A|bne.b|$483a
00482C|addq.w|#$1, d7
00482E|addq.l|#$6, a5
004830|bra.b|$47ce
004832|cmpi.w|#$1, $8(a6)
004838|bra.b|$482a
00483A|cmp.l|$a(a6), d6
00483E|bgt.b|$482c
004840|tst.l|d3
004842|beq.b|$4848
004844|cmp.l|d6, d3
004846|bge.b|$482c
004848|move.l|d6, d3
00484A|move.w|d7, d4
00484C|bra.b|$482c
00484E|tst.w|d4
004850|blt.b|$4868
004852|move.w|d4, -(a7)
004854|move.l|$e(a6), -(a7)
004858|jsr|$4d70.l
00485E|addq.w|#$6, a7
004860|tst.w|d0
004862|bne.b|$4868
004864|moveq|#$1, d0
004866|bra.b|$486a
004868|clr.w|d0
00486A|movem.l|-$2e(a6), d3-d7/a5
004870|unlk|a6
004872|rts|
004874|link.w|a6, #$fffc
004878|movem.l|a5, (a7)
00487C|tst.w|$8(a6)
004880|beq.b|$488a
004882|move.l|$a070.l, d0
004888|bra.b|$4890
00488A|move.l|$a074.l, d0
004890|movea.l|d0, a5
004892|clr.w|-(a7)
004894|move.l|$a(a6), -(a7)
004898|move.l|a5, -(a7)
00489A|jsr|$68dc.l
0048A0|lea.l|$a(a7), a7
0048A4|move.l|a5, -(a7)
0048A6|moveq|#$1, d0
0048A8|move.w|d0, -(a7)
0048AA|move.w|$12(a6), -(a7)
0048AE|move.l|$e(a6), -(a7)
0048B2|jsr|$6786.l
0048B8|lea.l|$c(a7), a7
0048BC|movem.l|-$4(a6), a5
0048C2|unlk|a6
0048C4|rts|
0048C6|link.w|a6, #$fffc
0048CA|movem.l|a5, (a7)
0048CE|tst.w|$8(a6)
0048D2|beq.b|$48dc
0048D4|move.l|$a070.l, d0
0048DA|bra.b|$48e2
0048DC|move.l|$a074.l, d0
0048E2|movea.l|d0, a5
0048E4|clr.w|-(a7)
0048E6|move.l|$a(a6), -(a7)
0048EA|move.l|a5, -(a7)
0048EC|jsr|$68dc.l
0048F2|lea.l|$a(a7), a7
0048F6|move.l|a5, -(a7)
0048F8|moveq|#$1, d0
0048FA|move.w|d0, -(a7)
0048FC|move.w|$12(a6), -(a7)
004900|move.l|$e(a6), -(a7)
004904|jsr|$6842.l
00490A|lea.l|$c(a7), a7
00490E|tst.w|d0
004910|beq.b|$4926
004912|move.l|a5, -(a7)
004914|jsr|$6dc6.l
00491A|addq.w|#$4, a7
00491C|cmpi.w|#$ffff, d0
004920|beq.b|$4926
004922|moveq|#$1, d0
004924|bra.b|$4928
004926|clr.w|d0
004928|movem.l|-$4(a6), a5
00492E|unlk|a6
004930|rts|
004932|link.w|a6, #$fffc
004936|movem.l|a5, (a7)
00493A|move.w|$8(a6), -(a7)
00493E|jsr|$6040.l
004944|addq.w|#$2, a7
004946|movea.l|d0, a5
004948|move.l|a5, d0
00494A|bne.b|$495a
00494C|move.l|#$97d3, -(a7)
004952|jsr|$4966.l
004958|addq.w|#$4, a7
00495A|move.l|a5, d0
00495C|movem.l|-$4(a6), a5
004962|unlk|a6
004964|rts|
004966|link.w|a6, #$0
00496A|pea.l|$8(a6)
00496E|move.l|#$97dd, -(a7)
004974|move.l|#$9d8c, -(a7)
00497A|jsr|$61f6.l
004980|lea.l|$c(a7), a7
004984|move.l|#$9d8c, -(a7)
00498A|moveq|#$a, d0
00498C|move.w|d0, -(a7)
00498E|jsr|$66dc.l
004994|addq.w|#$6, a7
004996|moveq|#$1, d0
004998|move.w|d0, -(a7)
00499A|jsr|$7162.l
0049A0|addq.w|#$2, a7
0049A2|unlk|a6
0049A4|rts|
0049A6|link.w|a6, #$0
0049AA|move.l|#$97e0, -(a7)
0049B0|move.l|#$9d8c, -(a7)
0049B6|jsr|$61f6.l
0049BC|addq.w|#$8, a7
0049BE|move.l|$8(a6), -(a7)
0049C2|move.l|#$97f5, -(a7)
0049C8|move.l|#$9d8c, -(a7)
0049CE|jsr|$61f6.l
0049D4|lea.l|$c(a7), a7
0049D8|move.l|#$9d8c, -(a7)
0049DE|moveq|#$a, d0
0049E0|move.w|d0, -(a7)
0049E2|jsr|$66dc.l
0049E8|addq.w|#$6, a7
0049EA|unlk|a6
0049EC|rts|
0049EE|link.w|a6, #$0
0049F2|pea.l|$8(a6)
0049F6|move.l|#$97fb, -(a7)
0049FC|move.l|#$9d8c, -(a7)
004A02|jsr|$61f6.l
004A08|lea.l|$c(a7), a7
004A0C|move.l|#$9d8c, -(a7)
004A12|moveq|#$a, d0
004A14|move.w|d0, -(a7)
004A16|jsr|$66dc.l
004A1C|addq.w|#$6, a7
004A1E|unlk|a6
004A20|rts|
004A22|link.w|a6, #$0
004A26|move.l|$8(a6), $a096.l
004A2E|move.l|#$97fe, -(a7)
004A34|move.l|#$9d8c, -(a7)
004A3A|jsr|$61f6.l
004A40|addq.w|#$8, a7
004A42|unlk|a6
004A44|rts|
004A46|link.w|a6, #$0
004A4A|pea.l|$8(a6)
004A4E|move.l|#$9801, -(a7)
004A54|jsr|$61dc.l
004A5A|addq.w|#$8, a7
004A5C|unlk|a6
004A5E|rts|
004A60|link.w|a6, #$ffd8
004A64|move.l|$8(a6), -(a7)
004A68|pea.l|-$28(a6)
004A6C|jsr|$4ab4.l
004A72|addq.w|#$8, a7
004A74|pea.l|-$28(a6)
004A78|move.l|#$9804, -(a7)
004A7E|jsr|$4a46.l
004A84|addq.w|#$8, a7
004A86|unlk|a6
004A88|rts|
004A8A|link.w|a6, #$ffec
004A8E|move.l|$8(a6), -(a7)
004A92|pea.l|-$14(a6)
004A96|jsr|$4ab4.l
004A9C|addq.w|#$8, a7
004A9E|pea.l|-$14(a6)
004AA2|move.l|#$9807, -(a7)
004AA8|jsr|$4a46.l
004AAE|addq.w|#$8, a7
004AB0|unlk|a6
004AB2|rts|
004AB4|link.w|a6, #$fff8
004AB8|movem.l|d7/a5, (a7)
004ABC|movea.l|$8(a6), a5
004AC0|move.w|$93b2.l, d7
004AC6|tst.l|$c(a6)
004ACA|bge.b|$4ace
004ACC|moveq|#$a, d7
004ACE|move.w|d7, d0
004AD0|subq.w|#$8, d0
004AD2|cmpi.w|#$8, d0
004AD6|bhi.b|$4b16
004AD8|lsl.w|#$2, d0
004ADA|movea.w|d0, a0
004ADC|adda.l|#$8686, a0
004AE2|movea.l|(a0), a0
004AE4|jmp|(a0)
004AE6|bra.b|$4b16
004AE8|move.l|$c(a6), -(a7)
004AEC|move.l|#$980a, -(a7)
004AF2|bra.b|$4b0a
004AF4|move.l|$c(a6), -(a7)
004AF8|move.l|#$980f, -(a7)
004AFE|bra.b|$4b0a
004B00|move.l|$c(a6), -(a7)
004B04|move.l|#$9813, -(a7)
004B0A|move.l|a5, -(a7)
004B0C|jsr|$620e.l
004B12|lea.l|$c(a7), a7
004B16|addq.l|#$1, a5
004B18|movea.l|a5, a0
004B1A|tst.b|(a0)
004B1C|bne.b|$4b16
004B1E|move.l|a5, d0
004B20|movem.l|-$8(a6), d7/a5
004B26|unlk|a6
004B28|rts|
004B2A|link.w|a6, #$fff0
004B2E|movem.l|d6-d7/a3/a5, (a7)
004B32|movea.l|$8(a6), a5
004B36|move.l|$a074.l, -(a7)
004B3C|moveq|#$30, d0
004B3E|move.w|d0, -(a7)
004B40|moveq|#$1, d0
004B42|move.w|d0, -(a7)
004B44|move.l|a5, -(a7)
004B46|jsr|$6786.l
004B4C|lea.l|$c(a7), a7
004B50|move.w|(a5), -(a7)
004B52|jsr|$7226.l
004B58|addq.w|#$2, a7
004B5A|move.w|d0, (a5)
004B5C|move.w|$2(a5), -(a7)
004B60|jsr|$7226.l
004B66|addq.w|#$2, a7
004B68|move.w|d0, $2(a5)
004B6C|move.w|$4(a5), -(a7)
004B70|jsr|$7226.l
004B76|addq.w|#$2, a7
004B78|move.w|d0, $4(a5)
004B7C|cmpi.w|#$107, (a5)
004B80|beq.b|$4b88
004B82|moveq|#$1, d0
004B84|bra.w|$4c66
004B88|move.w|$2(a5), d0
004B8C|andi.w|#$10, d0
004B90|bne.b|$4bb4
004B92|move.w|$6(a5), -(a7)
004B96|jsr|$7226.l
004B9C|addq.w|#$2, a7
004B9E|move.w|d0, $6(a5)
004BA2|move.w|$6(a5), d0
004BA6|ext.l|d0
004BA8|move.l|d0, $2c(a5)
004BAC|moveq|#$2c, d0
004BAE|move.w|d0, $6(a5)
004BB2|bra.b|$4bd4
004BB4|move.w|$6(a5), -(a7)
004BB8|jsr|$7226.l
004BBE|addq.w|#$2, a7
004BC0|move.w|d0, $6(a5)
004BC4|move.l|$2c(a5), -(a7)
004BC8|jsr|$7218.l
004BCE|addq.w|#$4, a7
004BD0|move.l|d0, $2c(a5)
004BD4|move.w|$6(a5), d0
004BD8|ext.l|d0
004BDA|move.l|d0, d6
004BDC|clr.w|d7
004BDE|cmpi.w|#$9, d7
004BE2|bge.b|$4c2e
004BE4|move.w|d7, d0
004BE6|ext.l|d0
004BE8|lsl.l|#$2, d0
004BEA|movea.l|d0, a3
004BEC|adda.l|a5, a3
004BEE|move.w|d7, d0
004BF0|ext.l|d0
004BF2|lsl.l|#$2, d0
004BF4|movea.l|d0, a0
004BF6|adda.l|a5, a0
004BF8|move.l|$8(a0), -(a7)
004BFC|jsr|$7218.l
004C02|addq.w|#$4, a7
004C04|move.l|d0, $8(a3)
004C08|cmpi.w|#$7, d7
004C0C|bge.b|$4c2a
004C0E|cmpi.w|#$2, d7
004C12|beq.b|$4c2a
004C14|cmpi.w|#$5, d7
004C18|beq.b|$4c2a
004C1A|move.w|d7, d0
004C1C|ext.l|d0
004C1E|lsl.l|#$2, d0
004C20|movea.l|d0, a0
004C22|adda.l|a5, a0
004C24|move.l|$8(a0), d0
004C28|add.l|d0, d6
004C2A|addq.w|#$1, d7
004C2C|bra.b|$4bde
004C2E|move.w|$c(a6), d0
004C32|andi.w|#$1, d0
004C36|beq.b|$4c64
004C38|move.l|d6, $a290.l
004C3E|move.l|$24(a5), d6
004C42|move.w|$2(a5), d0
004C46|andi.w|#$10, d0
004C4A|beq.b|$4c50
004C4C|moveq|#$16, d0
004C4E|bra.b|$4c52
004C50|moveq|#$14, d0
004C52|move.l|d0, -(a7)
004C54|move.l|d6, -(a7)
004C56|jsr|$7fea.l
004C5C|addq.w|#$8, a7
004C5E|move.l|d0, $a294.l
004C64|clr.w|d0
004C66|movem.l|-$10(a6), d6-d7/a3/a5
004C6C|unlk|a6
004C6E|rts|
004C70|link.w|a6, #$0
004C74|moveq|#$1, d0
004C76|unlk|a6
004C78|rts|
004C7A|link.w|a6, #$ffd8
004C7E|movem.l|d6-d7/a5, (a7)
004C82|movea.l|$8(a6), a5
004C86|clr.w|-(a7)
004C88|clr.l|-(a7)
004C8A|move.l|$a074.l, -(a7)
004C90|jsr|$68dc.l
004C96|lea.l|$a(a7), a7
004C9A|move.l|$a074.l, -(a7)
004CA0|moveq|#$1c, d0
004CA2|move.w|d0, -(a7)
004CA4|moveq|#$1, d0
004CA6|move.w|d0, -(a7)
004CA8|pea.l|-$1c(a6)
004CAC|jsr|$6786.l
004CB2|lea.l|$c(a7), a7
004CB6|cmpi.w|#$601a, -$1c(a6)
004CBC|beq.b|$4cc4
004CBE|moveq|#$1, d0
004CC0|bra.w|$4d66
004CC4|move.l|-$1a(a6), d0
004CC8|add.l|-$16(a6), d0
004CCC|add.l|-$e(a6), d0
004CD0|addi.l|#$1c, d0
004CD6|move.l|d0, d7
004CD8|clr.w|-(a7)
004CDA|move.l|d7, -(a7)
004CDC|move.l|$a074.l, -(a7)
004CE2|jsr|$68dc.l
004CE8|lea.l|$a(a7), a7
004CEC|tst.w|-$2(a6)
004CF0|bne.b|$4d24
004CF2|moveq|#$1, d0
004CF4|move.w|d0, -(a7)
004CF6|moveq|#$4, d0
004CF8|move.l|d0, -(a7)
004CFA|move.l|$a074.l, -(a7)
004D00|jsr|$68dc.l
004D06|lea.l|$a(a7), a7
004D0A|move.l|$a074.l, -(a7)
004D10|jsr|$6696.l
004D16|addq.w|#$4, a7
004D18|move.w|d0, d6
004D1A|beq.b|$4d24
004D1C|cmpi.w|#$ffff, d6
004D20|bne.b|$4d0a
004D22|bra.b|$4cbe
004D24|move.l|$a074.l, -(a7)
004D2A|jsr|$694a.l
004D30|addq.w|#$4, a7
004D32|move.l|d0, d7
004D34|move.w|$c(a6), -(a7)
004D38|move.l|a5, -(a7)
004D3A|jsr|$4b2a.l
004D40|addq.w|#$6, a7
004D42|tst.w|d0
004D44|bne.w|$4cbe
004D48|move.w|$6(a5), d0
004D4C|ext.l|d0
004D4E|add.l|$20(a5), d0
004D52|add.l|d0, d7
004D54|move.w|$c(a6), d0
004D58|andi.w|#$1, d0
004D5C|beq.b|$4d64
004D5E|move.l|d7, $a290.l
004D64|clr.w|d0
004D66|movem.l|-$28(a6), d6-d7/a5
004D6C|unlk|a6
004D6E|rts|
004D70|link.w|a6, #$fff6
004D74|movem.l|d7/a5, (a7)
004D78|movea.l|$8(a6), a5
004D7C|move.w|$c(a6), d0
004D80|muls.w|#$16, d0
004D84|ext.l|d0
004D86|add.l|$a290.l, d0
004D8C|move.l|d0, d7
004D8E|move.w|$a07c.l, d0
004D94|andi.w|#$10, d0
004D98|bne.b|$4da4
004D9A|move.w|$c(a6), d0
004D9E|lsl.w|#$1, d0
004DA0|ext.l|d0
004DA2|sub.l|d0, d7
004DA4|move.l|$a078.l, -(a7)
004DAA|jsr|$694a.l
004DB0|addq.w|#$4, a7
004DB2|move.l|d0, d1
004DB4|move.l|d7, d0
004DB6|cmp.l|d1, d0
004DB8|beq.b|$4dce
004DBA|clr.w|-(a7)
004DBC|move.l|d7, -(a7)
004DBE|move.l|$a078.l, -(a7)
004DC4|jsr|$68dc.l
004DCA|lea.l|$a(a7), a7
004DCE|move.w|$a07c.l, d0
004DD4|andi.w|#$10, d0
004DD8|bne.b|$4e12
004DDA|move.l|$a078.l, -(a7)
004DE0|moveq|#$1, d0
004DE2|move.w|d0, -(a7)
004DE4|moveq|#$14, d0
004DE6|move.w|d0, -(a7)
004DE8|move.l|a5, -(a7)
004DEA|jsr|$6786.l
004DF0|lea.l|$c(a7), a7
004DF4|move.w|$12(a5), -$2(a6)
004DFA|move.w|-$2(a6), -(a7)
004DFE|jsr|$7226.l
004E04|addq.w|#$2, a7
004E06|move.w|d0, -$2(a6)
004E0A|clr.l|d0
004E0C|move.w|-$2(a6), d0
004E10|bra.b|$4e38
004E12|move.l|$a078.l, -(a7)
004E18|moveq|#$1, d0
004E1A|move.w|d0, -(a7)
004E1C|moveq|#$16, d0
004E1E|move.w|d0, -(a7)
004E20|move.l|a5, -(a7)
004E22|jsr|$6786.l
004E28|lea.l|$c(a7), a7
004E2C|move.l|$12(a5), -(a7)
004E30|jsr|$7218.l
004E36|addq.w|#$4, a7
004E38|move.l|d0, $12(a5)
004E3C|move.w|$10(a5), -(a7)
004E40|jsr|$7226.l
004E46|addq.w|#$2, a7
004E48|move.w|d0, $10(a5)
004E4C|tst.l|$a29a.l
004E52|beq.b|$4e6c
004E54|move.w|$10(a5), d0
004E58|andi.w|#$ffef, d0
004E5C|cmpi.w|#$5, d0
004E60|bgt.b|$4e6c
004E62|move.l|$a29a.l, d0
004E68|add.l|d0, $12(a5)
004E6C|clr.w|d0
004E6E|movem.l|-$a(a6), d7/a5
004E74|unlk|a6
004E76|rts|
004E78|link.w|a6, #$fff8
004E7C|movem.l|d7/a5, (a7)
004E80|move.b|$9d6f.l, d0
004E86|ext.w|d0
004E88|move.w|d0, -(a7)
004E8A|jsr|$7306.l
004E90|addq.w|#$2, a7
004E92|move.b|d0, $9d6f.l
004E98|move.b|$9d89.l, d0
004E9E|ext.w|d0
004EA0|move.w|d0, -(a7)
004EA2|jsr|$7306.l
004EA8|addq.w|#$2, a7
004EAA|move.b|d0, $9d89.l
004EB0|move.b|$9da3.l, d0
004EB6|ext.w|d0
004EB8|move.w|d0, -(a7)
004EBA|jsr|$7306.l
004EC0|addq.w|#$2, a7
004EC2|move.b|d0, $9da3.l
004EC8|movea.l|#$981a, a5
004ECE|move.w|(a5), d0
004ED0|ext.l|d0
004ED2|move.l|d0, d7
004ED4|cmpi.l|#$102, d0
004EDA|beq.b|$4eee
004EDC|move.l|d7, d0
004EDE|lsl.l|#$8, d0
004EE0|lsl.l|#$8, d0
004EE2|lsl.l|#$8, d0
004EE4|or.l|d0, $6(a5)
004EE8|adda.w|#$a, a5
004EEC|bra.b|$4ece
004EEE|movem.l|-$8(a6), d7/a5
004EF4|unlk|a6
004EF6|rts|
004EF8|link.w|a6, #$0
004EFC|cmpi.w|#$9, $a2a2.l
004F04|bne.b|$4f18
004F06|move.b|$9ea6.l, d0
004F0C|ext.w|d0
004F0E|cmpi.w|#$9, d0
004F12|bne.b|$4f18
004F14|moveq|#$2c, d0
004F16|bra.b|$4f20
004F18|move.b|$9ea6.l, d0
004F1E|ext.w|d0
004F20|unlk|a6
004F22|rts|
004F24|link.w|a6, #$fffc
004F28|movem.l|a5, (a7)
004F2C|tst.w|$8(a6)
004F30|beq.b|$4f58
004F32|movea.l|#$981a, a5
004F38|tst.w|(a5)
004F3A|beq.b|$4f7a
004F3C|move.l|$6(a5), -(a7)
004F40|move.w|(a5), -(a7)
004F42|moveq|#$5, d0
004F44|move.w|d0, -(a7)
004F46|jsr|$7fd4.l
004F4C|addq.w|#$8, a7
004F4E|move.l|d0, $2(a5)
004F52|adda.w|#$a, a5
004F56|bra.b|$4f38
004F58|movea.l|#$981a, a5
004F5E|tst.w|(a5)
004F60|beq.b|$4f7a
004F62|move.l|$2(a5), -(a7)
004F66|move.w|(a5), -(a7)
004F68|moveq|#$5, d0
004F6A|move.w|d0, -(a7)
004F6C|jsr|$7fd4.l
004F72|addq.w|#$8, a7
004F74|adda.w|#$a, a5
004F78|bra.b|$4f5e
004F7A|movem.l|-$4(a6), a5
004F80|unlk|a6
004F82|rts|
004F84|link.w|a6, #$0
004F88|move.l|#$9e96, $a458.l
004F92|move.l|#$a2a4, $a45c.l
004F9C|move.l|$c(a6), d0
004FA0|move.l|d0, -(a7)
004FA2|move.w|#$80, d0
004FA6|ext.l|d0
004FA8|add.l|d0, (a7)
004FAA|move.l|(a7)+, d0
004FAC|move.l|d0, -(a7)
004FAE|move.l|$c(a6), -(a7)
004FB2|move.l|$8(a6), -(a7)
004FB6|clr.w|-(a7)
004FB8|moveq|#$4b, d0
004FBA|move.w|d0, -(a7)
004FBC|jsr|$5628.l
004FC2|lea.l|$10(a7), a7
004FC6|ext.l|d0
004FC8|move.l|d0, $a29e.l
004FCE|move.l|#$a2fe, $a458.l
004FD8|move.l|#$a2a4, $a45c.l
004FE2|moveq|#$2c, d0
004FE4|move.w|d0, -(a7)
004FE6|clr.w|-(a7)
004FE8|jsr|$73e0.l
004FEE|addq.w|#$4, a7
004FF0|move.l|#$9900, -(a7)
004FF6|moveq|#$9, d0
004FF8|move.w|d0, -(a7)
004FFA|jsr|$7fc4.l
005000|addq.w|#$6, a7
005002|clr.w|-(a7)
005004|jsr|$4f24.l
00500A|addq.w|#$2, a7
00500C|moveq|#$1, d0
00500E|move.w|d0, -(a7)
005010|jsr|$7162.l
005016|addq.w|#$2, a7
005018|unlk|a6
00501A|rts|
00501C|link.w|a6, #$0
005020|tst.l|$a29a.l
005026|beq.b|$503c
005028|move.l|$a358.l, $ffffff7c.l
005032|move.l|$a35c.l, $ffffff78.l
00503C|unlk|a6
00503E|rts|
005040|link.w|a6, #$fff4
005044|movem.l|d7/a4-a5, (a7)
005048|movea.l|$8(a6), a5
00504C|movea.l|$c(a6), a4
005050|move.b|(a4)+, d0
005052|ext.w|d0
005054|move.w|d0, d7
005056|beq.b|$5066
005058|move.b|(a5)+, d1
00505A|ext.w|d1
00505C|move.w|d7, d0
00505E|cmp.w|d1, d0
005060|beq.b|$5050
005062|clr.w|d0
005064|bra.b|$5068
005066|moveq|#$1, d0
005068|movem.l|-$c(a6), d7/a4-a5
00506E|unlk|a6
005070|rts|
005072|link.w|a6, #$ffe0
005076|movem.l|d6-d7/a3-a5, (a7)
00507A|move.l|$9dfc.l, -(a7)
005080|jsr|$60e0.l
005086|addq.w|#$4, a7
005088|addi.w|#$87, d0
00508C|move.w|d0, d7
00508E|tst.l|$8742.l
005094|beq.b|$50c0
005096|movea.l|$8742.l, a3
00509C|movea.l|(a3), a5
00509E|move.l|a5, d0
0050A0|beq.b|$50c0
0050A2|move.l|#$98f6, -(a7)
0050A8|move.l|a5, -(a7)
0050AA|jsr|$5040.l
0050B0|addq.w|#$8, a7
0050B2|tst.w|d0
0050B4|bne.b|$50bc
0050B6|addq.w|#$1, d7
0050B8|tst.b|(a5)+
0050BA|bne.b|$50b6
0050BC|addq.l|#$4, a3
0050BE|bra.b|$509c
0050C0|movea.l|$c(a6), a3
0050C4|movea.l|(a3), a5
0050C6|move.l|a5, d0
0050C8|beq.b|$50d4
0050CA|addq.w|#$1, d7
0050CC|tst.b|(a5)+
0050CE|bne.b|$50ca
0050D0|addq.l|#$4, a3
0050D2|bra.b|$50c4
0050D4|move.w|d7, d0
0050D6|andi.w|#$1, d0
0050DA|add.w|d0, d7
0050DC|move.w|d7, -(a7)
0050DE|jsr|$6040.l
0050E4|addq.w|#$2, a7
0050E6|movea.l|d0, a4
0050E8|move.l|d0, -$4(a6)
0050EC|bne.b|$50f4
0050EE|moveq|#$ff, d0
0050F0|bra.w|$5326
0050F4|adda.w|#$80, a4
0050F8|tst.l|$8742.l
0050FE|beq.b|$5128
005100|movea.l|$8742.l, a3
005106|movea.l|(a3), a5
005108|move.l|a5, d0
00510A|beq.b|$5128
00510C|move.l|#$98f6, -(a7)
005112|move.l|a5, -(a7)
005114|jsr|$5040.l
00511A|addq.w|#$8, a7
00511C|tst.w|d0
00511E|bne.b|$5124
005120|move.b|(a5)+, (a4)+
005122|bne.b|$5120
005124|addq.l|#$4, a3
005126|bra.b|$5106
005128|movea.l|#$98f6, a5
00512E|move.b|(a5)+, (a4)+
005130|bne.b|$512e
005132|subq.l|#$1, a4
005134|movea.l|$9dfc.l, a5
00513A|move.b|(a5)+, d0
00513C|ext.w|d0
00513E|move.w|d0, d6
005140|beq.b|$5146
005142|move.b|d6, (a4)+
005144|bra.b|$513a
005146|move.b|d6, (a4)+
005148|move.l|a4, -$c(a6)
00514C|movea.l|$c(a6), a3
005150|movea.l|(a3), a5
005152|move.l|a5, d0
005154|beq.b|$515e
005156|move.b|(a5)+, (a4)+
005158|bne.b|$5156
00515A|addq.l|#$4, a3
00515C|bra.b|$5150
00515E|clr.b|(a4)+
005160|movea.l|-$4(a6), a4
005164|move.l|a4, d0
005166|move.l|d0, -$8(a6)
00516A|moveq|#$7f, d0
00516C|move.b|d0, (a4)+
00516E|movea.l|-$c(a6), a5
005172|tst.b|(a5)+
005174|bne.b|$5172
005176|tst.b|(a5)
005178|beq.b|$51a4
00517A|move.l|-$8(a6), d0
00517E|move.l|d0, -(a7)
005180|move.w|#$7f, d0
005184|ext.l|d0
005186|add.l|d0, (a7)
005188|move.l|(a7)+, d0
00518A|cmp.l|a4, d0
00518C|bls.b|$51a4
00518E|tst.b|(a5)
005190|beq.b|$5196
005192|move.b|(a5)+, (a4)+
005194|bra.b|$517a
005196|addq.l|#$1, a5
005198|movea.l|a5, a0
00519A|tst.b|(a0)
00519C|beq.b|$51a4
00519E|moveq|#$20, d0
0051A0|move.b|d0, (a4)+
0051A2|bra.b|$517a
0051A4|move.l|-$8(a6), d0
0051A8|move.l|d0, -(a7)
0051AA|move.w|#$80, d0
0051AE|ext.l|d0
0051B0|add.l|d0, (a7)
0051B2|move.l|(a7)+, d0
0051B4|cmp.l|a4, d0
0051B6|bls.b|$51bc
0051B8|clr.b|(a4)+
0051BA|bra.b|$51a4
0051BC|clr.l|$a284.l
0051C2|moveq|#$2, d0
0051C4|move.w|d0, -(a7)
0051C6|move.l|#$9e94, -(a7)
0051CC|moveq|#$1, d0
0051CE|move.w|d0, -(a7)
0051D0|jsr|$42ac.l
0051D6|addq.w|#$8, a7
0051D8|clr.l|$a284.l
0051DE|moveq|#$2, d0
0051E0|move.w|d0, -(a7)
0051E2|move.l|#$8866, -(a7)
0051E8|moveq|#$1, d0
0051EA|move.w|d0, -(a7)
0051EC|jsr|$42e6.l
0051F2|addq.w|#$8, a7
0051F4|movea.l|#$a458, a3
0051FA|move.l|-$4(a6), -(a3)
0051FE|move.l|$8(a6), -(a3)
005202|clr.l|-(a3)
005204|move.l|a3, $a31c.l
00520A|move.l|#$4f84, $a312.l
005214|move.w|#$300, $a316.l
00521C|move.l|#$a2a4, $a458.l
005226|move.l|#$a2fe, $a45c.l
005230|moveq|#$1, d0
005232|move.w|d0, -(a7)
005234|jsr|$4f24.l
00523A|addq.w|#$2, a7
00523C|moveq|#$2c, d0
00523E|move.w|d0, -(a7)
005240|clr.w|-(a7)
005242|jsr|$73e0.l
005248|addq.w|#$4, a7
00524A|clr.w|-(a7)
00524C|jsr|$4f24.l
005252|addq.w|#$2, a7
005254|move.l|-$4(a6), -(a7)
005258|jsr|$6058.l
00525E|addq.w|#$4, a7
005260|clr.l|$a284.l
005266|moveq|#$2, d0
005268|move.w|d0, -(a7)
00526A|move.l|#$9e94, -(a7)
005270|moveq|#$1, d0
005272|move.w|d0, -(a7)
005274|jsr|$42e6.l
00527A|addq.w|#$8, a7
00527C|cmpi.l|#$9e96, $a45c.l
005286|bne.w|$5324
00528A|movea.l|$9eb4.l, a3
005290|move.l|$4(a3), $9e96.l
005298|move.l|$ffffff7c.l, $a358.l
0052A2|move.l|$ffffff78.l, $a35c.l
0052AC|movea.w|#$602c, a0
0052B0|move.l|#$ffffff00, (a0)
0052B6|movea.l|$9e96.l, a0
0052BC|move.l|$8(a0), d0
0052C0|move.l|d0, $a29a.l
0052C6|moveq|#$2, d0
0052C8|move.w|d0, -(a7)
0052CA|move.l|#$9e94, -(a7)
0052D0|move.l|$a29a.l, -(a7)
0052D6|clr.w|-(a7)
0052D8|jsr|$b40.l
0052DE|lea.l|$c(a7), a7
0052E2|move.l|$a29a.l, -(a7)
0052E8|jsr|$5330.l
0052EE|addq.w|#$4, a7
0052F0|move.l|$a29a.l, $9eaa.l
0052FA|move.w|#$300, $9eae.l
005302|clr.b|$9ea6.l
005308|movea.l|#$9eb0, a3
00530E|cmpa.l|#$9ef0, a3
005314|bcc.b|$5324
005316|cmpa.l|#$9eb4, a3
00531C|beq.b|$5320
00531E|clr.l|(a3)
005320|addq.l|#$4, a3
005322|bra.b|$530e
005324|clr.w|d0
005326|movem.l|-$20(a6), d6-d7/a3-a5
00532C|unlk|a6
00532E|rts|
005330|link.w|a6, #$fff0
005334|movem.l|d6-d7/a4-a5, (a7)
005338|move.l|$8(a6), d7
00533C|move.w|$a296.l, d0
005342|move.w|d0, d6
005344|movea.l|$a092.l, a5
00534A|subq.w|#$1, d6
00534C|blt.b|$5356
00534E|add.l|d7, $2(a5)
005352|addq.l|#$6, a5
005354|bra.b|$534a
005356|moveq|#$10, d6
005358|movea.l|#$9ef0, a4
00535E|subq.w|#$1, d6
005360|blt.b|$5370
005362|tst.w|(a4)
005364|beq.b|$536a
005366|add.l|d7, $2(a4)
00536A|adda.w|#$18, a4
00536E|bra.b|$535e
005370|movem.l|-$10(a6), d6-d7/a4-a5
005376|unlk|a6
005378|rts|
00537A|link.w|a6, #$0
00537E|move.w|$8(a6), $a2a2.l
005386|unlk|a6
005388|rts|
00538A|link.w|a6, #$ffee
00538E|tst.l|$a29a.l
005394|bne.b|$53a0
005396|movea.l|$8(a6), a0
00539A|clr.w|(a0)
00539C|bra.w|$554e
0053A0|move.w|$a2a2.l, d0
0053A6|subq.w|#$7, d0
0053A8|cmpi.w|#$2, d0
0053AC|bhi.b|$53fa
0053AE|lsl.w|#$2, d0
0053B0|movea.w|d0, a0
0053B2|adda.l|#$86aa, a0
0053B8|movea.l|(a0), a0
0053BA|jmp|(a0)
0053BC|bra.b|$53fa
0053BE|andi.w|#$7fff, $9eae.l
0053C6|bra.b|$53fa
0053C8|move.l|$a29a.l, d0
0053CE|move.l|d0, $9eaa.l
0053D4|move.l|d0, $a284.l
0053DA|moveq|#$4, d0
0053DC|move.w|d0, -(a7)
0053DE|move.l|#$98fc, -(a7)
0053E4|moveq|#$1, d0
0053E6|move.w|d0, -(a7)
0053E8|jsr|$42e6.l
0053EE|addq.w|#$8, a7
0053F0|bra.b|$53be
0053F2|ori.w|#$8000, $9eae.l
0053FA|move.l|#$a2a4, $a458.l
005404|move.l|#$9e96, $a45c.l
00540E|movea.w|#$602c, a0
005412|move.l|$9e96.l, (a0)
005418|moveq|#$1, d0
00541A|move.w|d0, -(a7)
00541C|jsr|$4f24.l
005422|addq.w|#$2, a7
005424|moveq|#$2c, d0
005426|move.w|d0, -(a7)
005428|clr.w|-(a7)
00542A|jsr|$73e0.l
005430|addq.w|#$4, a7
005432|clr.w|-(a7)
005434|jsr|$4f24.l
00543A|addq.w|#$2, a7
00543C|movea.w|#$602c, a0
005440|move.l|#$ffffff00, (a0)
005446|cmpi.l|#$a2fe, $a45c.l
005450|bne.b|$54ca
005452|clr.w|-(a7)
005454|move.b|$9d6f.l, d0
00545A|ext.w|d0
00545C|move.w|d0, -(a7)
00545E|jsr|$735e.l
005464|addq.w|#$4, a7
005466|moveq|#$1, d0
005468|move.w|d0, -(a7)
00546A|move.b|$9d89.l, d0
005470|ext.w|d0
005472|move.w|d0, -(a7)
005474|jsr|$735e.l
00547A|addq.w|#$4, a7
00547C|moveq|#$2, d0
00547E|move.w|d0, -(a7)
005480|move.b|$9da3.l, d0
005486|ext.w|d0
005488|move.w|d0, -(a7)
00548A|jsr|$735e.l
005490|addq.w|#$4, a7
005492|move.l|$a29a.l, d0
005498|neg.l|d0
00549A|move.l|d0, -(a7)
00549C|jsr|$5330.l
0054A2|addq.w|#$4, a7
0054A4|clr.l|$a29a.l
0054AA|jsr|$1e06.l
0054B0|clr.l|-(a7)
0054B2|jsr|$110.l
0054B8|addq.w|#$4, a7
0054BA|move.l|$a29e.l, d0
0054C0|lsl.l|#$8, d0
0054C2|movea.l|$8(a6), a0
0054C6|bra.w|$554c
0054CA|move.b|$9ea6.l, d0
0054D0|ext.w|d0
0054D2|cmpi.w|#$2, d0
0054D6|beq.b|$54e6
0054D8|move.b|$9ea6.l, d0
0054DE|ext.w|d0
0054E0|cmpi.w|#$3, d0
0054E4|bne.b|$5546
0054E6|move.w|$9ea4.l, -$e(a6)
0054EE|move.w|$9eae.l, -$10(a6)
0054F6|move.w|$9ea2.l, -$12(a6)
0054FE|move.l|$9e9a.l, -$4(a6)
005506|move.l|$9e9e.l, -$8(a6)
00550E|move.l|$9eaa.l, -$c(a6)
005516|move.w|-$e(a6), $9e9a.l
00551E|move.w|-$10(a6), $9ea0.l
005526|move.w|-$12(a6), $9eae.l
00552E|move.l|-$4(a6), $9ea2.l
005536|move.l|-$8(a6), $9eaa.l
00553E|move.l|-$c(a6), $9e9c.l
005546|movea.l|$8(a6), a0
00554A|moveq|#$7f, d0
00554C|move.w|d0, (a0)
00554E|clr.w|d0
005550|unlk|a6
005552|rts|
005554|link.w|a6, #$fff8
005558|movem.l|d6-d7, (a7)
00555C|move.l|$8(a6), d7
005560|tst.l|d7
005562|bge.b|$556c
005564|move.l|#$ffffffff, d0
00556A|bra.b|$55a8
00556C|tst.l|d7
00556E|bne.b|$5578
005570|move.l|$ffffff04.l, d0
005576|bra.b|$55a8
005578|tst.l|$a29a.l
00557E|bne.b|$5564
005580|addq.l|#$1, d7
005582|move.l|d7, d0
005584|andi.w|#$fffe, d0
005588|move.l|d0, d7
00558A|move.l|d7, -(a7)
00558C|moveq|#$48, d0
00558E|move.w|d0, -(a7)
005590|jsr|$7fc4.l
005596|addq.w|#$6, a7
005598|move.l|d0, d6
00559A|beq.b|$5564
00559C|move.l|d7, d0
00559E|add.l|d6, d0
0055A0|move.l|d0, $ffffff04.l
0055A6|move.l|d6, d0
0055A8|movem.l|-$8(a6), d6-d7
0055AE|unlk|a6
0055B0|rts|
0055B2|link.w|a6, #$0
0055B6|move.w|$8(a6), d0
0055BA|ext.l|d0
0055BC|move.l|d0, -(a7)
0055BE|jsr|$5554.l
0055C4|addq.w|#$4, a7
0055C6|unlk|a6
0055C8|rts|
0055CA|move.l|a0, -(a7)
0055CC|movea.l|$a458.l, a0
0055D2|adda.w|#$5a, a0
0055D6|movem.l|d0-d7/a1-a6, -(a0)
0055DA|move|usp, a1
0055DC|move.l|a1, -(a0)
0055DE|move.l|(a7)+, -(a0)
0055E0|move.w|(a7)+, -(a0)
0055E2|move.l|(a7)+, -(a0)
0055E4|lea.l|$55ca(pc), a1
0055E8|move.l|a1, -(a0)
0055EA|move.b|(a0), d0
0055EC|subq.b|#$2, d0
0055EE|beq.b|$55f4
0055F0|subq.b|#$1, d0
0055F2|bne.b|$55f8
0055F4|move.l|(a7)+, -(a0)
0055F6|move.l|(a7)+, -(a0)
0055F8|move.l|a7, -(a0)
0055FA|movea.l|$a45c.l, a0
005600|movea.l|$a458.l, a1
005606|move.l|a1, $a45c.l
00560C|move.l|a0, $a458.l
005612|adda.w|#$14, a0
005616|move.l|(a0)+, -(a7)
005618|move.w|(a0)+, -(a7)
00561A|move.l|(a0)+, -(a7)
00561C|movea.l|(a0)+, a1
00561E|move|a1, usp
005620|movem.l|(a0)+, d0-d7/a1-a6
005624|movea.l|(a7)+, a0
005626|rte|
005628|move.l|(a7)+, $a460.l
00562E|trap|#$1
005630|movea.l|$a460.l, a0
005636|jmp|(a0)
005638|link.w|a6, #$fff8
00563C|movem.l|a4-a5, (a7)
005640|move.w|$99f0.l, d0
005646|addq.w|#$1, $99f0.l
00564C|tst.w|d0
00564E|bgt.w|$5708
005652|move.l|#$99f2, -(a7)
005658|jsr|$5db4.l
00565E|addq.w|#$4, a7
005660|movea.l|d0, a5
005662|move.l|a5, d0
005664|beq.w|$5708
005668|clr.l|$9924.l
00566E|movea.l|#$9928, a4
005674|tst.b|(a5)
005676|beq.b|$568a
005678|cmpi.b|#$3a, (a5)
00567C|beq.b|$568a
00567E|cmpa.l|#$9947, a4
005684|bcc.b|$568a
005686|move.b|(a5)+, (a4)+
005688|bra.b|$5674
00568A|clr.b|(a4)+
00568C|tst.b|(a5)
00568E|beq.b|$5696
005690|cmpi.b|#$3a, (a5)+
005694|bne.b|$568c
005696|moveq|#$3c, d0
005698|move.l|d0, -(a7)
00569A|move.l|a5, -(a7)
00569C|jsr|$814a.l
0056A2|addq.w|#$4, a7
0056A4|ext.l|d0
0056A6|move.l|d0, -(a7)
0056A8|jsr|$8030.l
0056AE|addq.w|#$8, a7
0056B0|move.l|d0, $9924.l
0056B6|tst.b|(a5)
0056B8|beq.b|$56c0
0056BA|cmpi.b|#$3a, (a5)+
0056BE|bne.b|$56b6
0056C0|movea.l|#$9948, a4
0056C6|tst.b|(a5)
0056C8|beq.b|$56dc
0056CA|cmpi.b|#$3a, (a5)
0056CE|beq.b|$56dc
0056D0|cmpa.l|#$9967, a4
0056D6|bcc.b|$56dc
0056D8|move.b|(a5)+, (a4)+
0056DA|bra.b|$56c6
0056DC|clr.b|(a4)+
0056DE|tst.b|(a5)
0056E0|beq.b|$56e8
0056E2|cmpi.b|#$3a, (a5)+
0056E6|bne.b|$56de
0056E8|tst.b|$9948.l
0056EE|beq.b|$5708
0056F0|move.l|#$9968, -(a7)
0056F6|jsr|$5712.l
0056FC|addq.w|#$4, a7
0056FE|move.l|a5, -(a7)
005700|jsr|$5712.l
005706|addq.w|#$4, a7
005708|movem.l|-$8(a6), a4-a5
00570E|unlk|a6
005710|rts|
005712|link.w|a6, #$fffc
005716|movem.l|a5, (a7)
00571A|movea.l|$8(a6), a5
00571E|tst.b|(a5)
005720|beq.b|$5774
005722|move.l|a5, -(a7)
005724|jsr|$814a.l
00572A|addq.w|#$4, a7
00572C|move.b|d0, $9984.l
005732|tst.b|(a5)
005734|beq.b|$573c
005736|cmpi.b|#$2e, (a5)+
00573A|bne.b|$5732
00573C|move.l|a5, -(a7)
00573E|jsr|$814a.l
005744|addq.w|#$4, a7
005746|subq.w|#$1, d0
005748|move.b|d0, $9983.l
00574E|tst.b|(a5)
005750|beq.b|$5758
005752|cmpi.b|#$2e, (a5)+
005756|bne.b|$574e
005758|move.l|a5, -(a7)
00575A|jsr|$814a.l
005760|addq.w|#$4, a7
005762|subq.w|#$1, d0
005764|move.b|d0, $9982.l
00576A|tst.b|(a5)
00576C|beq.b|$5774
00576E|cmpi.b|#$3a, (a5)+
005772|bne.b|$576a
005774|tst.b|(a5)
005776|beq.b|$57ca
005778|move.l|a5, -(a7)
00577A|jsr|$814a.l
005780|addq.w|#$4, a7
005782|move.b|d0, $9988.l
005788|tst.b|(a5)
00578A|beq.b|$5792
00578C|cmpi.b|#$2e, (a5)+
005790|bne.b|$5788
005792|move.l|a5, -(a7)
005794|jsr|$814a.l
00579A|addq.w|#$4, a7
00579C|subq.w|#$1, d0
00579E|move.b|d0, $9987.l
0057A4|tst.b|(a5)
0057A6|beq.b|$57ae
0057A8|cmpi.b|#$2e, (a5)+
0057AC|bne.b|$57a4
0057AE|move.l|a5, -(a7)
0057B0|jsr|$814a.l
0057B6|addq.w|#$4, a7
0057B8|subq.w|#$1, d0
0057BA|move.b|d0, $9986.l
0057C0|tst.b|(a5)
0057C2|beq.b|$57ca
0057C4|cmpi.b|#$3a, (a5)+
0057C8|bne.b|$57c0
0057CA|tst.b|(a5)
0057CC|beq.b|$57e8
0057CE|move.l|a5, -(a7)
0057D0|jsr|$814a.l
0057D6|addq.w|#$4, a7
0057D8|move.b|d0, $998a.l
0057DE|tst.b|(a5)
0057E0|beq.b|$57e8
0057E2|cmpi.b|#$3a, (a5)+
0057E6|bne.b|$57de
0057E8|tst.b|(a5)
0057EA|beq.b|$5800
0057EC|move.l|a5, -(a7)
0057EE|jsr|$814a.l
0057F4|addq.w|#$4, a7
0057F6|muls.w|#$3c, d0
0057FA|move.w|d0, $99ee.l
005800|movem.l|-$4(a6), a5
005806|unlk|a6
005808|rts|
00580A|link.w|a6, #$0
00580E|move.l|$8(a6), -(a7)
005812|jsr|$5828.l
005818|addq.w|#$4, a7
00581A|move.l|d0, -(a7)
00581C|jsr|$589a.l
005822|addq.w|#$4, a7
005824|unlk|a6
005826|rts|
005828|link.w|a6, #$fffc
00582C|jsr|$5638.l
005832|movea.l|$8(a6), a0
005836|move.l|(a0), d0
005838|sub.l|$9924.l, d0
00583E|move.l|d0, -$4(a6)
005842|pea.l|-$4(a6)
005846|jsr|$5a68.l
00584C|addq.w|#$4, a7
00584E|jsr|$5c6c.l
005854|tst.w|d0
005856|beq.b|$588a
005858|move.w|$99ee.l, d1
00585E|ext.l|d1
005860|movea.l|$8(a6), a0
005864|move.l|(a0), d0
005866|sub.l|$9924.l, d0
00586C|add.l|d1, d0
00586E|move.l|d0, -$4(a6)
005872|pea.l|-$4(a6)
005876|jsr|$5a68.l
00587C|addq.w|#$4, a7
00587E|move.w|$99ee.l, $a474.l
005888|bra.b|$5890
00588A|clr.w|$a474.l
005890|move.l|#$a464, d0
005896|unlk|a6
005898|rts|
00589A|link.w|a6, #$fff4
00589E|movem.l|d7/a4-a5, (a7)
0058A2|movea.l|#$998c, a5
0058A8|movea.l|$8(a6), a0
0058AC|move.w|$c(a0), d0
0058B0|move.w|d0, d7
0058B2|cmpi.w|#$7, d0
0058B6|bcs.b|$58ba
0058B8|clr.w|d7
0058BA|move.w|d7, d0
0058BC|mulu.w|#$3, d0
0058C0|swap|d0
0058C2|clr.w|d0
0058C4|swap|d0
0058C6|addi.l|#$99a6, d0
0058CC|movea.l|d0, a4
0058CE|move.b|(a4)+, (a5)+
0058D0|move.b|(a4)+, (a5)+
0058D2|move.b|(a4)+, (a5)+
0058D4|moveq|#$20, d0
0058D6|move.b|d0, (a5)+
0058D8|movea.l|$8(a6), a0
0058DC|move.w|$8(a0), d0
0058E0|move.w|d0, d7
0058E2|cmpi.w|#$c, d0
0058E6|bcs.b|$58ea
0058E8|clr.w|d7
0058EA|move.w|d7, d0
0058EC|mulu.w|#$3, d0
0058F0|swap|d0
0058F2|clr.w|d0
0058F4|swap|d0
0058F6|addi.l|#$99bc, d0
0058FC|movea.l|d0, a4
0058FE|move.b|(a4)+, (a5)+
005900|move.b|(a4)+, (a5)+
005902|move.b|(a4)+, (a5)+
005904|moveq|#$20, d0
005906|move.b|d0, (a5)+
005908|movea.l|$8(a6), a0
00590C|move.w|$6(a0), d0
005910|move.w|d0, d7
005912|cmpi.w|#$a, d0
005916|bcs.b|$592a
005918|move.w|d7, d0
00591A|andi.l|#$ffff, d0
005920|divu.w|#$a, d0
005924|addi.w|#$30, d0
005928|bra.b|$592c
00592A|moveq|#$20, d0
00592C|move.b|d0, (a5)+
00592E|move.w|d7, d0
005930|andi.l|#$ffff, d0
005936|divu.w|#$a, d0
00593A|swap|d0
00593C|addi.w|#$30, d0
005940|move.b|d0, (a5)+
005942|moveq|#$20, d0
005944|move.b|d0, (a5)+
005946|movea.l|$8(a6), a0
00594A|move.w|$4(a0), d0
00594E|move.w|d0, d7
005950|andi.l|#$ffff, d0
005956|divu.w|#$a, d0
00595A|addi.w|#$30, d0
00595E|move.b|d0, (a5)+
005960|move.w|d7, d0
005962|andi.l|#$ffff, d0
005968|divu.w|#$a, d0
00596C|swap|d0
00596E|addi.w|#$30, d0
005972|move.b|d0, (a5)+
005974|moveq|#$3a, d0
005976|move.b|d0, (a5)+
005978|movea.l|$8(a6), a0
00597C|move.w|$2(a0), d0
005980|move.w|d0, d7
005982|andi.l|#$ffff, d0
005988|divu.w|#$a, d0
00598C|addi.w|#$30, d0
005990|move.b|d0, (a5)+
005992|move.w|d7, d0
005994|andi.l|#$ffff, d0
00599A|divu.w|#$a, d0
00599E|swap|d0
0059A0|addi.w|#$30, d0
0059A4|move.b|d0, (a5)+
0059A6|moveq|#$3a, d0
0059A8|move.b|d0, (a5)+
0059AA|movea.l|$8(a6), a0
0059AE|move.w|(a0), d0
0059B0|move.w|d0, d7
0059B2|andi.l|#$ffff, d0
0059B8|divu.w|#$a, d0
0059BC|addi.w|#$30, d0
0059C0|move.b|d0, (a5)+
0059C2|move.w|d7, d0
0059C4|andi.l|#$ffff, d0
0059CA|divu.w|#$a, d0
0059CE|swap|d0
0059D0|addi.w|#$30, d0
0059D4|move.b|d0, (a5)+
0059D6|moveq|#$20, d0
0059D8|move.b|d0, (a5)+
0059DA|movea.l|$8(a6), a0
0059DE|move.w|$a(a0), d0
0059E2|addi.w|#$76c, d0
0059E6|move.w|d0, d7
0059E8|move.w|d7, d0
0059EA|andi.l|#$ffff, d0
0059F0|divu.w|#$3e8, d0
0059F4|addi.w|#$30, d0
0059F8|move.b|d0, (a5)+
0059FA|move.w|d7, d0
0059FC|andi.l|#$ffff, d0
005A02|divu.w|#$3e8, d0
005A06|swap|d0
005A08|move.w|d0, d7
005A0A|move.w|d7, d0
005A0C|andi.l|#$ffff, d0
005A12|divu.w|#$64, d0
005A16|addi.w|#$30, d0
005A1A|move.b|d0, (a5)+
005A1C|move.w|d7, d0
005A1E|andi.l|#$ffff, d0
005A24|divu.w|#$64, d0
005A28|swap|d0
005A2A|move.w|d0, d7
005A2C|move.w|d7, d0
005A2E|andi.l|#$ffff, d0
005A34|divu.w|#$a, d0
005A38|addi.w|#$30, d0
005A3C|move.b|d0, (a5)+
005A3E|move.w|d7, d0
005A40|andi.l|#$ffff, d0
005A46|divu.w|#$a, d0
005A4A|swap|d0
005A4C|addi.w|#$30, d0
005A50|move.b|d0, (a5)+
005A52|moveq|#$a, d0
005A54|move.b|d0, (a5)+
005A56|clr.b|(a5)+
005A58|move.l|#$998c, d0
005A5E|movem.l|-$c(a6), d7/a4-a5
005A64|unlk|a6
005A66|rts|
005A68|link.w|a6, #$ffec
005A6C|movem.l|a5, (a7)
005A70|movea.l|$8(a6), a0
005A74|move.l|(a0), d0
005A76|move.l|d0, -$4(a6)
005A7A|bge.b|$5a80
005A7C|clr.l|-$4(a6)
005A80|move.l|#$15180, -(a7)
005A86|move.l|-$4(a6), -(a7)
005A8A|jsr|$7fea.l
005A90|addq.w|#$8, a7
005A92|move.w|d0, -$6(a6)
005A96|move.l|#$15180, -(a7)
005A9C|move.l|-$4(a6), -(a7)
005AA0|jsr|$8064.l
005AA6|addq.w|#$8, a7
005AA8|move.l|d0, -$a(a6)
005AAC|move.l|#$e10, -(a7)
005AB2|move.l|-$a(a6), -(a7)
005AB6|jsr|$7fea.l
005ABC|addq.w|#$8, a7
005ABE|move.w|d0, $a468.l
005AC4|move.l|#$e10, -(a7)
005ACA|move.l|-$a(a6), -(a7)
005ACE|jsr|$8064.l
005AD4|addq.w|#$8, a7
005AD6|move.l|d0, -$a(a6)
005ADA|moveq|#$3c, d0
005ADC|move.l|d0, -(a7)
005ADE|move.l|-$a(a6), -(a7)
005AE2|jsr|$7fea.l
005AE8|addq.w|#$8, a7
005AEA|move.w|d0, $a466.l
005AF0|moveq|#$3c, d0
005AF2|move.l|d0, -(a7)
005AF4|move.l|-$a(a6), -(a7)
005AF8|jsr|$8064.l
005AFE|addq.w|#$8, a7
005B00|move.w|d0, $a464.l
005B06|move.w|-$6(a6), d0
005B0A|addq.w|#$4, d0
005B0C|andi.l|#$ffff, d0
005B12|divu.w|#$7, d0
005B16|swap|d0
005B18|move.w|d0, -$10(a6)
005B1C|move.w|#$7b2, -$c(a6)
005B22|move.w|-$c(a6), -(a7)
005B26|jsr|$5be2.l
005B2C|addq.w|#$2, a7
005B2E|tst.w|d0
005B30|beq.b|$5b38
005B32|move.w|#$16e, d0
005B36|bra.b|$5b3c
005B38|move.w|#$16d, d0
005B3C|move.w|d0, -$e(a6)
005B40|move.w|-$6(a6), d0
005B44|cmp.w|-$e(a6), d0
005B48|bcs.b|$5b58
005B4A|addq.w|#$1, -$c(a6)
005B4E|move.w|-$e(a6), d0
005B52|sub.w|d0, -$6(a6)
005B56|bra.b|$5b22
005B58|move.w|-$c(a6), d0
005B5C|subi.w|#$76c, d0
005B60|move.w|d0, $a46e.l
005B66|move.w|-$6(a6), $a472.l
005B6E|move.w|-$10(a6), $a470.l
005B76|move.w|-$c(a6), -(a7)
005B7A|jsr|$5be2.l
005B80|addq.w|#$2, a7
005B82|tst.w|d0
005B84|beq.b|$5b8a
005B86|moveq|#$1d, d0
005B88|bra.b|$5b8c
005B8A|moveq|#$1c, d0
005B8C|move.b|d0, $99e3.l
005B92|movea.l|#$99e2, a5
005B98|cmpa.l|#$99ee, a5
005B9E|bcc.b|$5bb8
005BA0|move.b|(a5), d1
005BA2|ext.w|d1
005BA4|move.w|-$6(a6), d0
005BA8|cmp.w|d1, d0
005BAA|bcs.b|$5bb8
005BAC|move.b|(a5), d0
005BAE|ext.w|d0
005BB0|sub.w|d0, -$6(a6)
005BB4|addq.l|#$1, a5
005BB6|bra.b|$5b98
005BB8|move.l|a5, d0
005BBA|subi.l|#$99e2, d0
005BC0|move.w|d0, $a46c.l
005BC6|move.w|-$6(a6), d0
005BCA|addq.w|#$1, d0
005BCC|move.w|d0, $a46a.l
005BD2|move.l|#$a464, d0
005BD8|movem.l|-$14(a6), a5
005BDE|unlk|a6
005BE0|rts|
005BE2|link.w|a6, #$fffc
005BE6|movem.l|d7, (a7)
005BEA|move.w|$8(a6), d7
005BEE|move.w|d7, d0
005BF0|ext.l|d0
005BF2|divs.w|#$fa0, d0
005BF6|swap|d0
005BF8|tst.w|d0
005BFA|beq.b|$5c2a
005BFC|move.w|d7, d0
005BFE|ext.l|d0
005C00|divs.w|#$190, d0
005C04|swap|d0
005C06|tst.w|d0
005C08|beq.b|$5c26
005C0A|move.w|d7, d0
005C0C|ext.l|d0
005C0E|divs.w|#$64, d0
005C12|swap|d0
005C14|tst.w|d0
005C16|beq.b|$5c2a
005C18|move.w|d7, d0
005C1A|ext.l|d0
005C1C|divs.w|#$4, d0
005C20|swap|d0
005C22|tst.w|d0
005C24|bne.b|$5c2a
005C26|moveq|#$1, d0
005C28|bra.b|$5c2c
005C2A|clr.w|d0
005C2C|movem.l|-$4(a6), d7
005C32|unlk|a6
005C34|rts|
005C36|link.w|a6, #$0
005C3A|cmpi.w|#$1, $8(a6)
005C40|bne.b|$5c5a
005C42|move.w|$a(a6), -(a7)
005C46|jsr|$5be2.l
005C4C|addq.w|#$2, a7
005C4E|tst.w|d0
005C50|beq.b|$5c56
005C52|moveq|#$1d, d0
005C54|bra.b|$5c68
005C56|moveq|#$1c, d0
005C58|bra.b|$5c68
005C5A|movea.w|$8(a6), a0
005C5E|adda.l|#$99e2, a0
005C64|move.b|(a0), d0
005C66|ext.w|d0
005C68|unlk|a6
005C6A|rts|
005C6C|link.w|a6, #$fffc
005C70|movem.l|d7, (a7)
005C74|tst.b|$9948.l
005C7A|beq.w|$5d34
005C7E|move.b|$9982.l, d1
005C84|ext.w|d1
005C86|move.w|$a46c.l, d0
005C8C|cmp.w|d1, d0
005C8E|blt.w|$5d34
005C92|move.b|$9982.l, d1
005C98|ext.w|d1
005C9A|move.w|$a46c.l, d0
005CA0|cmp.w|d1, d0
005CA2|bne.b|$5cdc
005CA4|move.l|#$9982, -(a7)
005CAA|jsr|$5d40.l
005CB0|addq.w|#$4, a7
005CB2|move.w|d0, d7
005CB4|cmp.w|$a46a.l, d7
005CBA|beq.b|$5cc8
005CBC|cmp.w|$a46a.l, d7
005CC2|bge.b|$5d34
005CC4|moveq|#$1, d0
005CC6|bra.b|$5d36
005CC8|move.b|$998a.l, d1
005CCE|ext.w|d1
005CD0|move.w|$a468.l, d0
005CD6|cmp.w|d1, d0
005CD8|blt.b|$5d34
005CDA|bra.b|$5cc4
005CDC|move.b|$9986.l, d1
005CE2|ext.w|d1
005CE4|move.w|$a46c.l, d0
005CEA|cmp.w|d1, d0
005CEC|blt.b|$5cc4
005CEE|move.b|$9986.l, d1
005CF4|ext.w|d1
005CF6|move.w|$a46c.l, d0
005CFC|cmp.w|d1, d0
005CFE|bne.b|$5d34
005D00|move.l|#$9986, -(a7)
005D06|jsr|$5d40.l
005D0C|addq.w|#$4, a7
005D0E|move.w|d0, d7
005D10|cmp.w|$a46a.l, d7
005D16|beq.b|$5d22
005D18|cmp.w|$a46a.l, d7
005D1E|ble.b|$5d34
005D20|bra.b|$5cc4
005D22|move.b|$998a.l, d0
005D28|ext.w|d0
005D2A|subq.w|#$1, d0
005D2C|cmp.w|$a468.l, d0
005D32|bgt.b|$5cc4
005D34|clr.w|d0
005D36|movem.l|-$4(a6), d7
005D3C|unlk|a6
005D3E|rts|
005D40|link.w|a6, #$fff4
005D44|movem.l|d6-d7/a5, (a7)
005D48|movea.l|$8(a6), a5
005D4C|move.b|$2(a5), d0
005D50|ext.w|d0
005D52|move.w|d0, d6
005D54|bne.b|$5d5e
005D56|move.b|$1(a5), d0
005D5A|ext.w|d0
005D5C|bra.b|$5daa
005D5E|move.b|$1(a5), d1
005D62|ext.w|d1
005D64|move.w|$a46a.l, d0
005D6A|sub.w|$a470.l, d0
005D70|add.w|d1, d0
005D72|move.w|d0, d7
005D74|tst.w|d6
005D76|ble.b|$5d88
005D78|tst.w|d7
005D7A|ble.b|$5d80
005D7C|subq.w|#$7, d7
005D7E|bra.b|$5d78
005D80|addq.w|#$7, d7
005D82|subq.w|#$1, d6
005D84|bgt.b|$5d80
005D86|bra.b|$5da8
005D88|movea.w|$a46c.l, a0
005D8E|adda.l|#$99e2, a0
005D94|move.b|(a0), d1
005D96|ext.w|d1
005D98|move.w|d7, d0
005D9A|cmp.w|d1, d0
005D9C|bge.b|$5da2
005D9E|addq.w|#$7, d7
005DA0|bra.b|$5d88
005DA2|subq.w|#$7, d7
005DA4|addq.w|#$1, d6
005DA6|blt.b|$5da2
005DA8|move.w|d7, d0
005DAA|movem.l|-$c(a6), d6-d7/a5
005DB0|unlk|a6
005DB2|rts|
005DB4|link.w|a6, #$fff4
005DB8|movem.l|a3-a5, (a7)
005DBC|movea.l|$8742.l, a3
005DC2|move.l|a3, d0
005DC4|beq.b|$5df4
005DC6|movea.l|(a3)+, a5
005DC8|move.l|a5, d0
005DCA|beq.b|$5df4
005DCC|movea.l|$8(a6), a4
005DD0|move.b|(a5)+, d1
005DD2|ext.w|d1
005DD4|move.b|(a4), d0
005DD6|ext.w|d0
005DD8|cmp.w|d1, d0
005DDA|bne.b|$5de4
005DDC|tst.b|(a4)
005DDE|beq.b|$5de4
005DE0|addq.l|#$1, a4
005DE2|bra.b|$5dd0
005DE4|tst.b|(a4)
005DE6|bne.b|$5dc6
005DE8|cmpi.b|#$3d, -$1(a5)
005DEE|bne.b|$5dc6
005DF0|move.l|a5, d0
005DF2|bra.b|$5df6
005DF4|clr.l|d0
005DF6|movem.l|-$c(a6), a3-a5
005DFC|unlk|a6
005DFE|rts|
005E00|link.w|a6, #$fff8
005E04|movem.l|d7/a5, (a7)
005E08|movea.l|$8(a6), a5
005E0C|move.w|$c(a6), d7
005E10|clr.w|d1
005E12|move.b|(a5), d1
005E14|move.w|d7, d0
005E16|cmp.w|d1, d0
005E18|bne.b|$5e1e
005E1A|move.l|a5, d0
005E1C|bra.b|$5e24
005E1E|tst.b|(a5)+
005E20|bne.b|$5e10
005E22|clr.l|d0
005E24|movem.l|-$8(a6), d7/a5
005E2A|unlk|a6
005E2C|rts|
005E2E|link.w|a6, #$fff0
005E32|movem.l|d7/a4-a5, (a7)
005E36|movea.l|$8(a6), a5
005E3A|movea.l|$c(a6), a4
005E3E|move.w|$10(a6), d7
005E42|tst.w|d7
005E44|beq.b|$5e5e
005E46|clr.b|-$4(a6)
005E4A|move.b|(a4)+, -$3(a6)
005E4E|move.b|(a4)+, -$1(a6)
005E52|move.b|(a4)+, -$2(a6)
005E56|move.l|-$4(a6), (a5)+
005E5A|subq.w|#$1, d7
005E5C|bne.b|$5e46
005E5E|movem.l|-$10(a6), d7/a4-a5
005E64|unlk|a6
005E66|rts|
005E68|link.w|a6, #$fff0
005E6C|movem.l|d7/a4-a5, (a7)
005E70|movea.l|$8(a6), a5
005E74|movea.l|$c(a6), a4
005E78|move.w|$10(a6), d7
005E7C|tst.w|d7
005E7E|beq.b|$5e94
005E80|move.l|(a4)+, -$4(a6)
005E84|move.b|-$3(a6), (a5)+
005E88|move.b|-$1(a6), (a5)+
005E8C|move.b|-$2(a6), (a5)+
005E90|subq.w|#$1, d7
005E92|bne.b|$5e80
005E94|movem.l|-$10(a6), d7/a4-a5
005E9A|unlk|a6
005E9C|rts|
005E9E|link.w|a6, #$fff0
005EA2|movem.l|d7/a3-a5, (a7)
005EA6|move.l|$8(a6), d7
005EAA|addq.l|#$8, d7
005EAC|cmpi.l|#$ffffe0, d7
005EB2|bhi.w|$5f3a
005EB6|cmpi.l|#$800, d7
005EBC|bcc.b|$5ec4
005EBE|move.l|#$800, d7
005EC4|move.l|d7, -(a7)
005EC6|jsr|$5554.l
005ECC|addq.w|#$4, a7
005ECE|movea.l|d0, a5
005ED0|cmpi.l|#$ffffffff, d0
005ED6|beq.b|$5f3a
005ED8|tst.l|$9aa0.l
005EDE|bne.b|$5ef2
005EE0|movea.l|a5, a3
005EE2|move.l|a3, d0
005EE4|move.l|d0, $9a82.l
005EEA|move.l|d0, $9a7e.l
005EF0|bra.b|$5f1a
005EF2|move.l|$9aa0.l, d0
005EF8|cmp.l|a5, d0
005EFA|bne.b|$5f06
005EFC|subq.l|#$8, a5
005EFE|addq.l|#$8, d7
005F00|movea.l|$4(a5), a3
005F04|bra.b|$5f1a
005F06|movea.l|$9aa0.l, a4
005F0C|subq.l|#$8, a4
005F0E|movea.l|a4, a0
005F10|move.l|$4(a0), d0
005F14|movea.l|d0, a3
005F16|move.l|a5, $4(a4)
005F1A|move.l|d7, d0
005F1C|subq.l|#$8, d0
005F1E|ori.w|#$1, d0
005F22|move.l|d0, (a5)
005F24|move.l|d7, d0
005F26|add.l|a5, d0
005F28|move.l|d0, $9aa0.l
005F2E|movea.l|d0, a4
005F30|subq.l|#$8, a4
005F32|movea.l|a4, a0
005F34|clr.l|(a0)
005F36|move.l|a3, $4(a4)
005F3A|movem.l|-$10(a6), d7/a3-a5
005F40|unlk|a6
005F42|rts|
005F44|link.w|a6, #$fff0
005F48|movem.l|d6-d7/a4-a5, (a7)
005F4C|clr.l|d7
005F4E|move.l|$8(a6), d0
005F52|addq.l|#$6, d0
005F54|subq.l|#$1, d0
005F56|andi.w|#$fffe, d0
005F5A|move.l|d0, d6
005F5C|cmp.l|$8(a6), d6
005F60|bcc.b|$5f68
005F62|clr.l|d0
005F64|bra.w|$6036
005F68|suba.l|a4, a4
005F6A|movea.l|$9a7e.l, a5
005F70|move.l|a5, d0
005F72|beq.b|$5ff0
005F74|move.l|(a5), d0
005F76|move.l|d0, d7
005F78|andi.l|#$1, d0
005F7E|beq.b|$5fd2
005F80|move.l|a4, d0
005F82|beq.b|$5f92
005F84|move.l|d7, d0
005F86|andi.w|#$fffe, d0
005F8A|add.l|d0, (a4)
005F8C|move.l|(a4), d0
005F8E|move.l|d0, d7
005F90|movea.l|a4, a5
005F92|movea.l|a5, a4
005F94|cmp.l|d7, d6
005F96|bcc.b|$5fd4
005F98|sub.l|d6, d7
005F9A|move.l|d7, d0
005F9C|cmpi.l|#$4, d0
005FA2|bcc.b|$5fae
005FA4|move.l|(a5), d0
005FA6|andi.w|#$fffe, d0
005FAA|move.l|d0, (a5)
005FAC|bra.b|$5fc2
005FAE|move.l|d6, (a5)
005FB0|move.l|d6, d0
005FB2|add.l|a5, d0
005FB4|move.l|d0, $9a7e.l
005FBA|movea.l|$9a7e.l, a0
005FC0|move.l|d7, (a0)
005FC2|move.l|a5, d0
005FC4|move.l|d0, -(a7)
005FC6|move.w|#$4, d0
005FCA|ext.l|d0
005FCC|add.l|d0, (a7)
005FCE|move.l|(a7)+, d0
005FD0|bra.b|$6036
005FD2|suba.l|a4, a4
005FD4|tst.l|d7
005FD6|beq.b|$5fe4
005FD8|move.l|d7, d0
005FDA|andi.w|#$fffe, d0
005FDE|add.l|a5, d0
005FE0|movea.l|d0, a5
005FE2|bra.b|$5fe8
005FE4|movea.l|$4(a5), a5
005FE8|cmpa.l|$9a7e.l, a5
005FEE|bne.b|$5f74
005FF0|move.l|a4, d0
005FF2|beq.b|$5ffa
005FF4|move.l|a4, $9a7e.l
005FFA|addq.w|#$1, $9a86.l
006000|move.w|$9a86.l, d0
006006|cmpi.w|#$2, d0
00600A|bcs.b|$6016
00600C|subq.w|#$1, $9a86.l
006012|bra.w|$5f62
006016|move.l|d6, -(a7)
006018|jsr|$5e9e.l
00601E|addq.w|#$4, a7
006020|move.l|$8(a6), -(a7)
006024|jsr|$5f44.l
00602A|addq.w|#$4, a7
00602C|movea.l|d0, a5
00602E|subq.w|#$1, $9a86.l
006034|move.l|a5, d0
006036|movem.l|-$10(a6), d6-d7/a4-a5
00603C|unlk|a6
00603E|rts|
006040|link.w|a6, #$0
006044|clr.l|d0
006046|move.w|$8(a6), d0
00604A|move.l|d0, -(a7)
00604C|jsr|$5f44.l
006052|addq.w|#$4, a7
006054|unlk|a6
006056|rts|
006058|link.w|a6, #$fff8
00605C|movem.l|d7/a5, (a7)
006060|move.l|$8(a6), d0
006064|move.l|d0, -(a7)
006066|move.w|#$4, d0
00606A|ext.l|d0
00606C|sub.l|d0, (a7)
00606E|move.l|(a7)+, d0
006070|movea.l|d0, a5
006072|tst.l|(a5)
006074|bne.b|$60ae
006076|clr.w|d7
006078|movea.w|d7, a0
00607A|adda.l|#$9a88, a0
006080|tst.b|(a0)
006082|beq.b|$60a8
006084|move.w|d7, d0
006086|addq.w|#$1, d7
006088|movea.w|d0, a0
00608A|adda.l|#$9a88, a0
006090|move.b|(a0), d0
006092|ext.w|d0
006094|move.w|d0, -(a7)
006096|moveq|#$2, d0
006098|move.w|d0, -(a7)
00609A|moveq|#$3, d0
00609C|move.w|d0, -(a7)
00609E|jsr|$7fd4.l
0060A4|addq.w|#$6, a7
0060A6|bra.b|$6078
0060A8|jsr|$71b8.l
0060AE|ori.l|#$1, (a5)
0060B4|movem.l|-$8(a6), d7/a5
0060BA|unlk|a6
0060BC|rts|
0060BE|link.w|a6, #$fff8
0060C2|movem.l|a4-a5, (a7)
0060C6|movea.l|$c(a6), a5
0060CA|movea.l|$8(a6), a4
0060CE|move.b|(a5)+, (a4)+
0060D0|bne.b|$60ce
0060D2|move.l|$8(a6), d0
0060D6|movem.l|-$8(a6), a4-a5
0060DC|unlk|a6
0060DE|rts|
0060E0|link.w|a6, #$fff8
0060E4|movem.l|a4-a5, (a7)
0060E8|movea.l|$8(a6), a5
0060EC|movea.l|a5, a4
0060EE|tst.b|(a5)+
0060F0|bne.b|$60ee
0060F2|move.l|a5, d0
0060F4|sub.l|a4, d0
0060F6|subq.w|#$1, d0
0060F8|movem.l|-$8(a6), a4-a5
0060FE|unlk|a6
006100|rts|
006102|link.w|a6, #$fff4
006106|movem.l|d7/a4-a5, (a7)
00610A|movea.l|$c(a6), a5
00610E|move.w|$10(a6), d7
006112|movea.l|$8(a6), a4
006116|tst.w|d7
006118|beq.b|$6120
00611A|subq.w|#$1, d7
00611C|move.b|(a5)+, (a4)+
00611E|bne.b|$6116
006120|move.w|d7, d0
006122|subq.w|#$1, d7
006124|tst.w|d0
006126|beq.b|$612c
006128|clr.b|(a4)+
00612A|bra.b|$6120
00612C|move.l|$8(a6), d0
006130|movem.l|-$c(a6), d7/a4-a5
006136|unlk|a6
006138|rts|
00613A|link.w|a6, #$fff8
00613E|movem.l|a4-a5, (a7)
006142|move.l|$8(a6), $9cc8.l
00614A|move.l|#$9ce5, -(a7)
006150|jsr|$5db4.l
006156|addq.w|#$4, a7
006158|move.l|d0, $9cc0.l
00615E|bne.b|$616a
006160|move.l|#$9ceb, $9cc0.l
00616A|move.l|#$9cf3, -(a7)
006170|jsr|$5db4.l
006176|addq.w|#$4, a7
006178|movea.l|d0, a5
00617A|move.l|a5, d0
00617C|bne.b|$6184
00617E|movea.l|#$9cf8, a5
006184|moveq|#$4, d0
006186|move.w|d0, -(a7)
006188|move.l|$9cc0.l, -(a7)
00618E|move.l|a5, -(a7)
006190|jsr|$81bc.l
006196|lea.l|$a(a7), a7
00619A|movea.l|d0, a4
00619C|move.l|a4, d0
00619E|beq.b|$61ba
0061A0|move.l|$8742.l, -(a7)
0061A6|move.l|#$9cc0, -(a7)
0061AC|move.l|a4, -(a7)
0061AE|jsr|$7918.l
0061B4|lea.l|$c(a7), a7
0061B8|bra.b|$61d2
0061BA|moveq|#$a, d0
0061BC|move.w|d0, -(a7)
0061BE|move.l|#$9cd0, -(a7)
0061C4|moveq|#$2, d0
0061C6|move.w|d0, -(a7)
0061C8|jsr|$7d16.l
0061CE|addq.w|#$8, a7
0061D0|moveq|#$ff, d0
0061D2|movem.l|-$8(a6), a4-a5
0061D8|unlk|a6
0061DA|rts|
0061DC|link.w|a6, #$0
0061E0|pea.l|$8(a6)
0061E4|move.l|#$9d72, -(a7)
0061EA|jsr|$624a.l
0061F0|addq.w|#$8, a7
0061F2|unlk|a6
0061F4|rts|
0061F6|link.w|a6, #$0
0061FA|pea.l|$c(a6)
0061FE|move.l|$8(a6), -(a7)
006202|jsr|$624a.l
006208|addq.w|#$8, a7
00620A|unlk|a6
00620C|rts|
00620E|link.w|a6, #$ffe6
006212|pea.l|-$1a(a6)
006216|move.w|#$8000, -(a7)
00621A|move.l|$8(a6), -(a7)
00621E|jsr|$6b38.l
006224|lea.l|$a(a7), a7
006228|pea.l|$c(a6)
00622C|pea.l|-$1a(a6)
006230|jsr|$624a.l
006236|addq.w|#$8, a7
006238|pea.l|-$1a(a6)
00623C|clr.w|-(a7)
00623E|jsr|$66dc.l
006244|addq.w|#$6, a7
006246|unlk|a6
006248|rts|
00624A|link.w|a6, #$ff96
00624E|movem.l|d7/a4-a5, (a7)
006252|move.l|$c(a6), -$4(a6)
006258|movea.l|-$4(a6), a0
00625C|move.l|(a0), d0
00625E|movea.l|d0, a4
006260|addq.l|#$4, -$4(a6)
006264|move.b|(a4)+, d0
006266|ext.w|d0
006268|move.w|d0, d7
00626A|cmpi.w|#$25, d0
00626E|beq.b|$6286
006270|tst.w|d7
006272|beq.w|$65ac
006276|move.l|$8(a6), -(a7)
00627A|move.w|d7, -(a7)
00627C|jsr|$66dc.l
006282|addq.w|#$6, a7
006284|bra.b|$6264
006286|moveq|#$20, d0
006288|move.w|d0, -$10(a6)
00628C|moveq|#$ff, d0
00628E|move.w|d0, -$14(a6)
006292|moveq|#$ff, d0
006294|move.w|d0, -$12(a6)
006298|move.b|(a4)+, d0
00629A|ext.w|d0
00629C|move.w|d0, d7
00629E|cmpi.w|#$2d, d7
0062A2|bne.b|$62b2
0062A4|moveq|#$1, d0
0062A6|move.w|d0, -$e(a6)
0062AA|move.b|(a4)+, d0
0062AC|ext.w|d0
0062AE|move.w|d0, d7
0062B0|bra.b|$62b6
0062B2|clr.w|-$e(a6)
0062B6|cmpi.w|#$30, d7
0062BA|bne.b|$62c8
0062BC|moveq|#$30, d0
0062BE|move.w|d0, -$10(a6)
0062C2|move.b|(a4)+, d0
0062C4|ext.w|d0
0062C6|move.w|d0, d7
0062C8|cmpi.w|#$2a, d7
0062CC|bne.b|$62f6
0062CE|movea.l|-$4(a6), a0
0062D2|addq.l|#$2, -$4(a6)
0062D6|move.w|(a0), d0
0062D8|move.w|d0, -$14(a6)
0062DC|bge.b|$62ee
0062DE|moveq|#$1, d0
0062E0|move.w|d0, -$e(a6)
0062E4|move.w|-$14(a6), d0
0062E8|neg.w|d0
0062EA|move.w|d0, -$14(a6)
0062EE|move.b|(a4)+, d0
0062F0|ext.w|d0
0062F2|move.w|d0, d7
0062F4|bra.b|$6322
0062F6|clr.w|-$14(a6)
0062FA|cmpi.w|#$30, d7
0062FE|blt.b|$6322
006300|cmpi.w|#$39, d7
006304|bgt.b|$6322
006306|move.w|-$14(a6), d1
00630A|muls.w|#$a, d1
00630E|move.w|d7, d0
006310|add.w|d1, d0
006312|subi.w|#$30, d0
006316|move.w|d0, -$14(a6)
00631A|move.b|(a4)+, d0
00631C|ext.w|d0
00631E|move.w|d0, d7
006320|bra.b|$62fa
006322|cmpi.w|#$2e, d7
006326|bne.b|$6376
006328|move.b|(a4)+, d0
00632A|ext.w|d0
00632C|move.w|d0, d7
00632E|cmpi.w|#$2a, d7
006332|bne.b|$634a
006334|movea.l|-$4(a6), a0
006338|addq.l|#$2, -$4(a6)
00633C|move.w|(a0), d0
00633E|move.w|d0, -$12(a6)
006342|move.b|(a4)+, d0
006344|ext.w|d0
006346|move.w|d0, d7
006348|bra.b|$6376
00634A|clr.w|-$12(a6)
00634E|cmpi.w|#$30, d7
006352|blt.b|$6376
006354|cmpi.w|#$39, d7
006358|bgt.b|$6376
00635A|move.w|-$12(a6), d1
00635E|muls.w|#$a, d1
006362|move.w|d7, d0
006364|add.w|d1, d0
006366|subi.w|#$30, d0
00636A|move.w|d0, -$12(a6)
00636E|move.b|(a4)+, d0
006370|ext.w|d0
006372|move.w|d0, d7
006374|bra.b|$634e
006376|cmpi.w|#$6c, d7
00637A|bne.b|$63a2
00637C|move.b|(a4)+, d0
00637E|ext.w|d0
006380|move.w|d0, d7
006382|cmpi.w|#$64, d7
006386|beq.b|$639a
006388|cmpi.w|#$6f, d7
00638C|beq.b|$639a
00638E|cmpi.w|#$75, d7
006392|beq.b|$639a
006394|cmpi.w|#$78, d7
006398|bne.b|$63a2
00639A|move.w|d7, d0
00639C|andi.w|#$ffdf, d0
0063A0|move.w|d0, d7
0063A2|move.l|a6, d0
0063A4|move.l|d0, -(a7)
0063A6|move.w|#$5e, d0
0063AA|ext.l|d0
0063AC|sub.l|d0, (a7)
0063AE|move.l|(a7)+, d0
0063B0|move.l|d0, -$c(a6)
0063B4|movea.l|d0, a5
0063B6|move.w|d7, d0
0063B8|movea.l|#$86be, a0
0063BE|move.w|#$e, d1
0063C2|bra.b|$63c6
0063C4|addq.w|#$4, a0
0063C6|cmp.w|(a0)+, d0
0063C8|dbeq|d1, $63c4
0063CC|movea.l|(a0), a0
0063CE|jmp|(a0)
0063D0|bra.w|$6520
0063D4|movea.l|-$4(a6), a0
0063D8|addq.l|#$2, -$4(a6)
0063DC|move.w|(a0), d0
0063DE|move.w|d0, -$1e(a6)
0063E2|tst.w|-$1e(a6)
0063E6|bge.b|$63f6
0063E8|move.w|-$1e(a6), d0
0063EC|neg.w|d0
0063EE|move.w|d0, -$1e(a6)
0063F2|moveq|#$2d, d0
0063F4|move.b|d0, (a5)+
0063F6|moveq|#$a, d0
0063F8|move.w|d0, -(a7)
0063FA|move.w|-$1e(a6), -(a7)
0063FE|move.l|a5, -(a7)
006400|jsr|$65b6.l
006406|addq.w|#$8, a7
006408|movea.l|d0, a5
00640A|bra.w|$6520
00640E|moveq|#$a, d0
006410|move.w|d0, -(a7)
006412|movea.l|-$4(a6), a0
006416|addq.l|#$2, -$4(a6)
00641A|move.w|(a0), -(a7)
00641C|bra.b|$63fe
00641E|moveq|#$8, d0
006420|bra.b|$6410
006422|moveq|#$10, d0
006424|bra.b|$6410
006426|movea.l|-$4(a6), a0
00642A|move.l|(a0), d0
00642C|move.l|d0, -$1e(a6)
006430|addq.l|#$4, -$4(a6)
006434|tst.l|-$1e(a6)
006438|bge.b|$6448
00643A|move.l|-$1e(a6), d0
00643E|neg.l|d0
006440|move.l|d0, -$1e(a6)
006444|moveq|#$2d, d0
006446|move.b|d0, (a5)+
006448|moveq|#$a, d0
00644A|move.w|d0, -(a7)
00644C|move.l|-$1e(a6), -(a7)
006450|move.l|a5, -(a7)
006452|jsr|$6624.l
006458|lea.l|$a(a7), a7
00645C|bra.b|$6408
00645E|moveq|#$a, d0
006460|move.w|d0, -(a7)
006462|movea.l|-$4(a6), a0
006466|move.l|(a0), -(a7)
006468|move.l|a5, -(a7)
00646A|jsr|$6624.l
006470|lea.l|$a(a7), a7
006474|movea.l|d0, a5
006476|addq.l|#$4, -$4(a6)
00647A|bra.w|$6520
00647E|moveq|#$8, d0
006480|bra.b|$6460
006482|moveq|#$10, d0
006484|bra.b|$6460
006486|movea.l|-$4(a6), a0
00648A|move.l|(a0), d0
00648C|move.l|$4(a0), d1
006490|move.l|d0, -$1e(a6)
006494|move.l|d1, -$1a(a6)
006498|addq.l|#$8, -$4(a6)
00649C|move.l|a5, -(a7)
00649E|move.w|-$12(a6), -(a7)
0064A2|move.l|-$1a(a6), -(a7)
0064A6|move.l|-$1e(a6), -(a7)
0064AA|move.w|d7, -(a7)
0064AC|jsr|$717c.l
0064B2|lea.l|$10(a7), a7
0064B6|bra.w|$6408
0064BA|movea.l|-$4(a6), a0
0064BE|move.l|(a0), d0
0064C0|move.l|d0, -$8(a6)
0064C4|bne.b|$64ce
0064C6|move.l|#$86b6, -$8(a6)
0064CE|addq.l|#$4, -$4(a6)
0064D2|move.l|-$8(a6), d0
0064D6|move.l|d0, -$c(a6)
0064DA|movea.l|d0, a5
0064DC|tst.b|(a5)+
0064DE|beq.b|$64f2
0064E0|tst.w|-$12(a6)
0064E4|blt.b|$64dc
0064E6|move.l|a5, d0
0064E8|sub.l|-$8(a6), d0
0064EC|cmp.w|-$12(a6), d0
0064F0|ble.b|$64dc
0064F2|subq.l|#$1, a5
0064F4|bra.b|$6520
0064F6|movea.l|-$4(a6), a0
0064FA|addq.l|#$2, -$4(a6)
0064FE|move.w|(a0), d0
006500|move.b|d0, -$1e(a6)
006504|move.b|-$1e(a6), (a5)+
006508|bra.b|$6520
00650A|movea.l|-$4(a6), a0
00650E|move.l|(a0), -(a7)
006510|move.l|$8(a6), -(a7)
006514|jsr|$624a.l
00651A|addq.w|#$8, a7
00651C|bra.w|$6476
006520|move.l|-$c(a6), d0
006524|move.l|d0, -(a7)
006526|move.w|-$14(a6), d0
00652A|ext.l|d0
00652C|add.l|d0, (a7)
00652E|move.l|(a7)+, d0
006530|sub.l|a5, d0
006532|move.w|d0, -$16(a6)
006536|bge.b|$653c
006538|clr.w|-$16(a6)
00653C|tst.w|-$e(a6)
006540|bne.b|$6560
006542|move.w|-$16(a6), d0
006546|subq.w|#$1, -$16(a6)
00654A|tst.w|d0
00654C|beq.b|$6560
00654E|move.l|$8(a6), -(a7)
006552|move.w|-$10(a6), -(a7)
006556|jsr|$66dc.l
00655C|addq.w|#$6, a7
00655E|bra.b|$6542
006560|move.l|-$c(a6), d0
006564|cmp.l|a5, d0
006566|bcc.b|$6584
006568|move.l|$8(a6), -(a7)
00656C|movea.l|-$c(a6), a0
006570|addq.l|#$1, -$c(a6)
006574|move.b|(a0), d0
006576|ext.w|d0
006578|move.w|d0, -(a7)
00657A|jsr|$66dc.l
006580|addq.w|#$6, a7
006582|bra.b|$6560
006584|tst.w|-$e(a6)
006588|beq.w|$6264
00658C|move.w|-$16(a6), d0
006590|subq.w|#$1, -$16(a6)
006594|tst.w|d0
006596|beq.w|$6264
00659A|move.l|$8(a6), -(a7)
00659E|move.w|-$10(a6), -(a7)
0065A2|jsr|$66dc.l
0065A8|addq.w|#$6, a7
0065AA|bra.b|$658c
0065AC|movem.l|-$6a(a6), d7/a4-a5
0065B2|unlk|a6
0065B4|rts|
0065B6|link.w|a6, #$ffea
0065BA|movem.l|d6-d7/a5, (a7)
0065BE|move.w|$c(a6), d7
0065C2|movea.l|a6, a5
0065C4|clr.b|-(a5)
0065C6|move.w|d7, d0
0065C8|andi.l|#$ffff, d0
0065CE|divu.w|$e(a6), d0
0065D2|move.w|d0, d6
0065D4|beq.b|$65f8
0065D6|move.w|d7, d0
0065D8|andi.l|#$ffff, d0
0065DE|divu.w|$e(a6), d0
0065E2|swap|d0
0065E4|swap|d0
0065E6|clr.w|d0
0065E8|swap|d0
0065EA|movea.l|d0, a0
0065EC|adda.l|#$8718, a0
0065F2|move.b|(a0), -(a5)
0065F4|move.w|d6, d7
0065F6|bra.b|$65c6
0065F8|move.w|d7, -(a7)
0065FA|clr.w|-(a7)
0065FC|movea.l|(a7)+, a0
0065FE|adda.l|#$8718, a0
006604|move.b|(a0), -(a5)
006606|tst.b|(a5)
006608|beq.b|$6616
00660A|movea.l|$8(a6), a0
00660E|addq.l|#$1, $8(a6)
006612|move.b|(a5)+, (a0)
006614|bra.b|$6606
006616|move.l|$8(a6), d0
00661A|movem.l|-$16(a6), d6-d7/a5
006620|unlk|a6
006622|rts|
006624|link.w|a6, #$ffe2
006628|movem.l|d7/a4-a5, (a7)
00662C|movea.l|$8(a6), a5
006630|move.w|$10(a6), d7
006634|lea.l|-$1(a6), a4
006638|clr.b|-(a4)
00663A|clr.l|d0
00663C|move.w|d7, d0
00663E|move.l|d0, -(a7)
006640|move.l|$c(a6), -(a7)
006644|jsr|$80e2.l
00664A|addq.w|#$8, a7
00664C|move.l|d0, -$12(a6)
006650|beq.b|$6676
006652|clr.l|d0
006654|move.w|d7, d0
006656|move.l|d0, -(a7)
006658|move.l|$c(a6), -(a7)
00665C|jsr|$812a.l
006662|addq.w|#$8, a7
006664|movea.l|d0, a0
006666|adda.l|#$8718, a0
00666C|move.b|(a0), -(a4)
00666E|move.l|-$12(a6), $c(a6)
006674|bra.b|$663a
006676|movea.l|$c(a6), a0
00667A|adda.l|#$8718, a0
006680|move.b|(a0), -(a4)
006682|tst.b|(a4)
006684|beq.b|$668a
006686|move.b|(a4)+, (a5)+
006688|bra.b|$6682
00668A|move.l|a5, d0
00668C|movem.l|-$1e(a6), d7/a4-a5
006692|unlk|a6
006694|rts|
006696|link.w|a6, #$fff8
00669A|movem.l|d7/a5, (a7)
00669E|movea.l|$8(a6), a5
0066A2|addq.w|#$1, $c(a5)
0066A6|ble.b|$66b4
0066A8|move.l|a5, -(a7)
0066AA|movea.l|$e(a5), a0
0066AE|jsr|(a0)
0066B0|addq.w|#$4, a7
0066B2|bra.b|$66bc
0066B4|movea.l|(a5), a0
0066B6|addq.l|#$1, (a5)
0066B8|clr.w|d0
0066BA|move.b|(a0), d0
0066BC|move.w|d0, d7
0066BE|cmpi.w|#$d, d0
0066C2|bne.b|$66d0
0066C4|move.b|$16(a5), d0
0066C8|ext.w|d0
0066CA|andi.w|#$8, d0
0066CE|bne.b|$66a2
0066D0|move.w|d7, d0
0066D2|movem.l|-$8(a6), d7/a5
0066D8|unlk|a6
0066DA|rts|
0066DC|link.w|a6, #$fff8
0066E0|movem.l|d7/a5, (a7)
0066E4|move.w|$8(a6), d7
0066E8|movea.l|$a(a6), a5
0066EC|cmpi.w|#$a, d7
0066F0|bne.b|$670c
0066F2|move.b|$16(a5), d0
0066F6|ext.w|d0
0066F8|andi.w|#$8, d0
0066FC|beq.b|$670c
0066FE|move.l|a5, -(a7)
006700|moveq|#$d, d0
006702|move.w|d0, -(a7)
006704|jsr|$66dc.l
00670A|addq.w|#$6, a7
00670C|subq.w|#$1, $c(a5)
006710|bge.b|$6720
006712|move.l|a5, -(a7)
006714|move.w|d7, -(a7)
006716|movea.l|$12(a5), a0
00671A|jsr|(a0)
00671C|addq.w|#$6, a7
00671E|bra.b|$6728
006720|movea.l|(a5), a0
006722|addq.l|#$1, (a5)
006724|move.w|d7, d0
006726|move.b|d0, (a0)
006728|movem.l|-$8(a6), d7/a5
00672E|unlk|a6
006730|rts|
006732|link.w|a6, #$fffc
006736|movem.l|a5, (a7)
00673A|movea.l|#$9d08, a5
006740|cmpa.l|#$9d58, a5
006746|bcc.b|$677a
006748|tst.l|(a5)
00674A|beq.b|$675a
00674C|movea.l|(a5), a0
00674E|move.b|$16(a0), d0
006752|ext.w|d0
006754|andi.w|#$1, d0
006758|bne.b|$6776
00675A|moveq|#$ff, d0
00675C|move.w|d0, -(a7)
00675E|move.l|(a5), -(a7)
006760|move.l|$c(a6), -(a7)
006764|move.l|$8(a6), -(a7)
006768|jsr|$699c.l
00676E|lea.l|$e(a7), a7
006772|move.l|d0, (a5)
006774|bra.b|$677c
006776|addq.l|#$4, a5
006778|bra.b|$6740
00677A|clr.l|d0
00677C|movem.l|-$4(a6), a5
006782|unlk|a6
006784|rts|
006786|link.w|a6, #$fff2
00678A|movem.l|d7/a4-a5, (a7)
00678E|movea.l|$8(a6), a5
006792|movea.l|$10(a6), a4
006796|move.w|$e(a6), d0
00679A|muls.w|$c(a6), d0
00679E|move.w|d0, -$2(a6)
0067A2|move.b|$16(a4), d0
0067A6|ext.w|d0
0067A8|andi.w|#$4, d0
0067AC|beq.b|$67be
0067AE|move.l|a4, -(a7)
0067B0|movea.l|$e(a4), a0
0067B4|jsr|(a0)
0067B6|addq.w|#$4, a7
0067B8|move.b|d0, (a5)+
0067BA|subq.w|#$1, -$2(a6)
0067BE|tst.l|$8(a4)
0067C2|bne.b|$67d0
0067C4|move.b|$16(a4), d0
0067C8|ext.w|d0
0067CA|andi.w|#$2, d0
0067CE|bne.b|$67f0
0067D0|tst.w|-$2(a6)
0067D4|beq.b|$6822
0067D6|move.l|a4, -(a7)
0067D8|jsr|$6696.l
0067DE|addq.w|#$4, a7
0067E0|move.w|d0, d7
0067E2|cmpi.w|#$ffff, d0
0067E6|beq.b|$6822
0067E8|move.b|d7, (a5)+
0067EA|subq.w|#$1, -$2(a6)
0067EE|bra.b|$67d0
0067F0|move.w|-$2(a6), -(a7)
0067F4|move.l|a5, -(a7)
0067F6|move.b|$17(a4), d0
0067FA|ext.w|d0
0067FC|move.w|d0, -(a7)
0067FE|jsr|$74dc.l
006804|addq.w|#$8, a7
006806|move.w|d0, d7
006808|ble.b|$6810
00680A|sub.w|d7, -$2(a6)
00680E|bra.b|$6822
006810|tst.w|d7
006812|bne.b|$681c
006814|ori.b|#$40, $16(a4)
00681A|bra.b|$6822
00681C|ori.b|#$80, $16(a4)
006822|move.w|$e(a6), d0
006826|muls.w|$c(a6), d0
00682A|sub.w|-$2(a6), d0
00682E|andi.l|#$ffff, d0
006834|divu.w|$c(a6), d0
006838|movem.l|-$e(a6), d7/a4-a5
00683E|unlk|a6
006840|rts|
006842|link.w|a6, #$fff4
006846|movem.l|d7/a4-a5, (a7)
00684A|movea.l|$8(a6), a5
00684E|movea.l|$10(a6), a4
006852|move.w|$e(a6), d0
006856|muls.w|$c(a6), d0
00685A|move.w|d0, d7
00685C|move.b|$16(a4), d0
006860|ext.w|d0
006862|andi.w|#$4, d0
006866|beq.b|$6872
006868|move.l|a4, -(a7)
00686A|movea.l|$e(a4), a0
00686E|jsr|(a0)
006870|addq.w|#$4, a7
006872|tst.l|$8(a4)
006876|bne.b|$6884
006878|move.b|$16(a4), d0
00687C|ext.w|d0
00687E|andi.w|#$2, d0
006882|bne.b|$68aa
006884|tst.w|d7
006886|beq.b|$68a2
006888|move.l|a4, -(a7)
00688A|clr.w|d0
00688C|move.b|(a5)+, d0
00688E|move.w|d0, -(a7)
006890|jsr|$66dc.l
006896|addq.w|#$6, a7
006898|cmpi.w|#$ffff, d0
00689C|beq.b|$68a2
00689E|subq.w|#$1, d7
0068A0|bra.b|$6884
0068A2|tst.w|d7
0068A4|beq.b|$68ce
0068A6|clr.w|d0
0068A8|bra.b|$68d2
0068AA|move.w|d7, -(a7)
0068AC|move.l|a5, -(a7)
0068AE|move.b|$17(a4), d0
0068B2|ext.w|d0
0068B4|move.w|d0, -(a7)
0068B6|jsr|$7d16.l
0068BC|addq.w|#$8, a7
0068BE|move.w|d0, d1
0068C0|move.w|d7, d0
0068C2|cmp.w|d1, d0
0068C4|beq.b|$68ce
0068C6|ori.b|#$80, $16(a4)
0068CC|bra.b|$68a6
0068CE|move.w|$e(a6), d0
0068D2|movem.l|-$c(a6), d7/a4-a5
0068D8|unlk|a6
0068DA|rts|
0068DC|link.w|a6, #$fffc
0068E0|movem.l|a5, (a7)
0068E4|movea.l|$8(a6), a5
0068E8|move.l|a5, -(a7)
0068EA|jsr|$70ee.l
0068F0|addq.w|#$4, a7
0068F2|cmpi.w|#$ffff, d0
0068F6|bne.b|$68fc
0068F8|moveq|#$ff, d0
0068FA|bra.b|$6940
0068FC|move.w|$10(a6), -(a7)
006900|move.l|$c(a6), -(a7)
006904|move.b|$17(a5), d0
006908|ext.w|d0
00690A|move.w|d0, -(a7)
00690C|jsr|$7424.l
006912|addq.w|#$8, a7
006914|move.l|d0, $c(a6)
006918|cmpi.l|#$ffffffff, d0
00691E|beq.b|$68f8
006920|tst.l|$8(a5)
006924|beq.b|$693e
006926|move.w|$e(a6), d0
00692A|andi.w|#$1ff, d0
00692E|swap|d0
006930|clr.w|d0
006932|swap|d0
006934|add.l|$8(a5), d0
006938|move.l|d0, (a5)
00693A|move.l|d0, $4(a5)
00693E|clr.w|d0
006940|movem.l|-$4(a6), a5
006946|unlk|a6
006948|rts|
00694A|link.w|a6, #$fff8
00694E|movem.l|a5, (a7)
006952|movea.l|$8(a6), a5
006956|moveq|#$1, d0
006958|move.w|d0, -(a7)
00695A|clr.l|-(a7)
00695C|move.b|$17(a5), d0
006960|ext.w|d0
006962|move.w|d0, -(a7)
006964|jsr|$7424.l
00696A|addq.w|#$8, a7
00696C|move.l|d0, -$4(a6)
006970|cmpi.l|#$ffffffff, d0
006976|bne.b|$697c
006978|moveq|#$ff, d0
00697A|bra.b|$6992
00697C|tst.l|$8(a5)
006980|beq.b|$698e
006982|move.l|(a5), d0
006984|sub.l|$4(a5), d0
006988|ext.l|d0
00698A|add.l|d0, -$4(a6)
00698E|move.l|-$4(a6), d0
006992|movem.l|-$8(a6), a5
006998|unlk|a6
00699A|rts|
00699C|link.w|a6, #$ffe8
0069A0|movem.l|d5-d7/a5, (a7)
0069A4|movea.l|$10(a6), a5
0069A8|move.w|$14(a6), d7
0069AC|moveq|#$1, d6
0069AE|clr.w|-$2(a6)
0069B2|clr.w|-$4(a6)
0069B6|moveq|#$1, d0
0069B8|move.w|d0, -$6(a6)
0069BC|movea.l|$c(a6), a0
0069C0|addq.l|#$1, $c(a6)
0069C4|move.b|(a0), d5
0069C6|moveq|#$72, d0
0069C8|move.b|d0, -$8(a6)
0069CC|move.b|d5, d0
0069CE|ext.w|d0
0069D0|cmpi.w|#$72, d0
0069D4|bne.w|$6aea
0069D8|clr.w|d6
0069DA|moveq|#$77, d0
0069DC|move.b|d0, -$8(a6)
0069E0|movea.l|$c(a6), a0
0069E4|move.b|(a0), d5
0069E6|beq.b|$6a14
0069E8|move.b|d5, d0
0069EA|ext.w|d0
0069EC|cmpi.w|#$62, d0
0069F0|bne.w|$6b0e
0069F4|clr.w|-$6(a6)
0069F8|addq.l|#$1, $c(a6)
0069FC|movea.l|$c(a6), a0
006A00|move.b|(a0), d5
006A02|beq.b|$6a14
006A04|move.b|d5, d0
006A06|ext.w|d0
006A08|cmpi.w|#$62, d0
006A0C|bne.w|$6b2c
006A10|clr.w|-$6(a6)
006A14|tst.w|d7
006A16|bge.b|$6a2e
006A18|tst.w|-$2(a6)
006A1C|bne.b|$6a2e
006A1E|move.w|d6, -(a7)
006A20|move.l|$8(a6), -(a7)
006A24|jsr|$7450.l
006A2A|addq.w|#$6, a7
006A2C|move.w|d0, d7
006A2E|tst.w|d7
006A30|bge.b|$6a72
006A32|tst.w|-$2(a6)
006A36|bne.b|$6a3e
006A38|tst.w|-$4(a6)
006A3C|beq.b|$6a72
006A3E|move.w|#$1b6, -(a7)
006A42|move.l|$8(a6), -(a7)
006A46|jsr|$727e.l
006A4C|addq.w|#$6, a7
006A4E|move.w|d0, d7
006A50|blt.b|$6a72
006A52|cmpi.w|#$1, d6
006A56|beq.b|$6a72
006A58|move.w|d7, -(a7)
006A5A|jsr|$722e.l
006A60|addq.w|#$2, a7
006A62|move.w|d6, -(a7)
006A64|move.l|$8(a6), -(a7)
006A68|jsr|$7450.l
006A6E|addq.w|#$6, a7
006A70|move.w|d0, d7
006A72|tst.w|d7
006A74|blt.w|$6b2c
006A78|tst.w|-$4(a6)
006A7C|beq.b|$6a8e
006A7E|moveq|#$2, d0
006A80|move.w|d0, -(a7)
006A82|clr.l|-(a7)
006A84|move.w|d7, -(a7)
006A86|jsr|$7424.l
006A8C|addq.w|#$8, a7
006A8E|move.l|a5, d0
006A90|bne.b|$6ab0
006A92|moveq|#$1a, d0
006A94|move.w|d0, -(a7)
006A96|jsr|$6040.l
006A9C|addq.w|#$2, a7
006A9E|movea.l|d0, a5
006AA0|move.l|a5, d0
006AA2|bne.b|$6ab0
006AA4|move.w|d7, -(a7)
006AA6|jsr|$722e.l
006AAC|addq.w|#$2, a7
006AAE|bra.b|$6b2c
006AB0|moveq|#$1, d0
006AB2|move.b|d0, $16(a5)
006AB6|tst.w|-$6(a6)
006ABA|beq.b|$6ac2
006ABC|ori.b|#$8, $16(a5)
006AC2|clr.l|d0
006AC4|move.l|d0, $4(a5)
006AC8|move.l|d0, (a5)
006ACA|move.l|d0, $8(a5)
006ACE|clr.w|$c(a5)
006AD2|move.l|#$6cd4, $e(a5)
006ADA|move.l|#$6cfe, $12(a5)
006AE2|move.b|d7, $17(a5)
006AE6|move.l|a5, d0
006AE8|bra.b|$6b2e
006AEA|move.b|d5, d0
006AEC|ext.w|d0
006AEE|cmpi.w|#$77, d0
006AF2|bne.b|$6afc
006AF4|addq.w|#$1, -$2(a6)
006AF8|bra.w|$69e0
006AFC|move.b|d5, d0
006AFE|ext.w|d0
006B00|cmpi.w|#$61, d0
006B04|bne.b|$6b2c
006B06|addq.w|#$1, -$4(a6)
006B0A|bra.w|$69e0
006B0E|move.b|d5, d0
006B10|ext.w|d0
006B12|cmpi.w|#$2b, d0
006B16|beq.b|$6b26
006B18|move.b|-$8(a6), d1
006B1C|ext.w|d1
006B1E|move.b|d5, d0
006B20|ext.w|d0
006B22|cmp.w|d1, d0
006B24|bne.b|$6b2c
006B26|moveq|#$2, d6
006B28|bra.w|$69f8
006B2C|clr.l|d0
006B2E|movem.l|-$18(a6), d5-d7/a5
006B34|unlk|a6
006B36|rts|
006B38|link.w|a6, #$fffc
006B3C|movem.l|a5, (a7)
006B40|movea.l|$e(a6), a5
006B44|move.l|$8(a6), d0
006B48|move.l|d0, (a5)
006B4A|move.l|d0, $8(a5)
006B4E|move.l|#$6fa8, $e(a5)
006B56|move.w|$c(a6), d0
006B5A|neg.w|d0
006B5C|move.w|d0, $c(a5)
006B60|cmpi.w|#$8001, $c(a5)
006B66|bge.b|$6b78
006B68|move.w|#$7fff, $c(a5)
006B6E|move.l|#$6ba8, $12(a5)
006B76|bra.b|$6b80
006B78|move.l|#$6b8c, $12(a5)
006B80|move.l|a5, d0
006B82|movem.l|-$4(a6), a5
006B88|unlk|a6
006B8A|rts|
006B8C|link.w|a6, #$fffc
006B90|movem.l|a5, (a7)
006B94|movea.l|$a(a6), a5
006B98|clr.w|$c(a5)
006B9C|moveq|#$ff, d0
006B9E|movem.l|-$4(a6), a5
006BA4|unlk|a6
006BA6|rts|
006BA8|link.w|a6, #$fffc
006BAC|movem.l|a5, (a7)
006BB0|movea.l|$a(a6), a5
006BB4|move.w|#$7fff, $c(a5)
006BBA|movea.l|(a5), a0
006BBC|addq.l|#$1, (a5)
006BBE|move.w|$8(a6), d0
006BC2|move.b|d0, (a0)
006BC4|movem.l|-$4(a6), a5
006BCA|unlk|a6
006BCC|rts|
006BCE|link.w|a6, #$fff8
006BD2|movem.l|d7/a5, (a7)
006BD6|movea.l|$8(a6), a5
006BDA|tst.l|$8(a5)
006BDE|bne.b|$6c2c
006BE0|move.b|$16(a5), d0
006BE4|ext.w|d0
006BE6|andi.w|#$2, d0
006BEA|bne.b|$6c1a
006BEC|move.b|$17(a5), d0
006BF0|ext.w|d0
006BF2|move.w|d0, -(a7)
006BF4|jsr|$73c0.l
006BFA|addq.w|#$2, a7
006BFC|move.w|d0, d7
006BFE|beq.b|$6c08
006C00|cmpa.l|#$9d72, a5
006C06|bne.b|$6c1a
006C08|move.w|#$200, -(a7)
006C0C|jsr|$6040.l
006C12|addq.w|#$2, a7
006C14|move.l|d0, $8(a5)
006C18|bne.b|$6c2c
006C1A|move.l|#$6f24, $e(a5)
006C22|move.l|#$7010, $12(a5)
006C2A|bra.b|$6c8a
006C2C|move.b|$16(a5), d0
006C30|ext.w|d0
006C32|andi.w|#$2, d0
006C36|bne.b|$6c5a
006C38|tst.w|d7
006C3A|beq.b|$6c5a
006C3C|cmpa.l|#$9d72, a5
006C42|bne.b|$6c5a
006C44|move.l|#$6e5e, $e(a5)
006C4C|move.l|#$708c, $12(a5)
006C54|move.l|$8(a5), d0
006C58|bra.b|$6c80
006C5A|move.l|#$6e5e, $e(a5)
006C62|move.l|#$6fc4, $12(a5)
006C6A|move.b|$17(a5), d0
006C6E|ext.w|d0
006C70|move.w|d0, -(a7)
006C72|jsr|$6c94.l
006C78|addq.w|#$2, a7
006C7A|ext.l|d0
006C7C|add.l|$8(a5), d0
006C80|move.l|d0, (a5)
006C82|move.l|d0, $4(a5)
006C86|clr.w|$c(a5)
006C8A|movem.l|-$8(a6), d7/a5
006C90|unlk|a6
006C92|rts|
006C94|link.w|a6, #$fffc
006C98|movem.l|d7, (a7)
006C9C|moveq|#$1, d0
006C9E|move.w|d0, -(a7)
006CA0|clr.l|-(a7)
006CA2|move.w|$8(a6), -(a7)
006CA6|jsr|$7424.l
006CAC|addq.w|#$8, a7
006CAE|move.l|d0, d7
006CB0|cmpi.l|#$ffffffff, d0
006CB6|bne.b|$6cbc
006CB8|clr.w|d0
006CBA|bra.b|$6cca
006CBC|move.w|d7, d0
006CBE|andi.l|#$ffff, d0
006CC4|divu.w|#$200, d0
006CC8|swap|d0
006CCA|movem.l|-$4(a6), d7
006CD0|unlk|a6
006CD2|rts|
006CD4|link.w|a6, #$fffc
006CD8|movem.l|a5, (a7)
006CDC|movea.l|$8(a6), a5
006CE0|move.l|a5, -(a7)
006CE2|jsr|$6bce.l
006CE8|addq.w|#$4, a7
006CEA|move.l|a5, -(a7)
006CEC|movea.l|$e(a5), a0
006CF0|jsr|(a0)
006CF2|addq.w|#$4, a7
006CF4|movem.l|-$4(a6), a5
006CFA|unlk|a6
006CFC|rts|
006CFE|link.w|a6, #$fff8
006D02|movem.l|d7/a5, (a7)
006D06|move.w|$8(a6), d7
006D0A|movea.l|$a(a6), a5
006D0E|move.l|a5, -(a7)
006D10|jsr|$6bce.l
006D16|addq.w|#$4, a7
006D18|move.l|a5, -(a7)
006D1A|move.w|d7, -(a7)
006D1C|movea.l|$12(a5), a0
006D20|jsr|(a0)
006D22|addq.w|#$6, a7
006D24|movem.l|-$8(a6), d7/a5
006D2A|unlk|a6
006D2C|rts|
006D2E|link.w|a6, #$fffc
006D32|movem.l|a5, (a7)
006D36|movea.l|#$9d54, a5
006D3C|cmpa.l|#$9d08, a5
006D42|bcs.b|$6d56
006D44|tst.l|(a5)
006D46|beq.b|$6d52
006D48|move.l|(a5), -(a7)
006D4A|jsr|$6d60.l
006D50|addq.w|#$4, a7
006D52|subq.l|#$4, a5
006D54|bra.b|$6d3c
006D56|movem.l|-$4(a6), a5
006D5C|unlk|a6
006D5E|rts|
006D60|link.w|a6, #$fff8
006D64|movem.l|d7/a5, (a7)
006D68|movea.l|$8(a6), a5
006D6C|move.b|$16(a5), d0
006D70|ext.w|d0
006D72|andi.w|#$1, d0
006D76|bne.b|$6d7c
006D78|moveq|#$ff, d0
006D7A|bra.b|$6dbc
006D7C|move.l|a5, -(a7)
006D7E|jsr|$6dc6.l
006D84|addq.w|#$4, a7
006D86|move.w|d0, d7
006D88|move.b|$17(a5), d0
006D8C|ext.w|d0
006D8E|move.w|d0, -(a7)
006D90|jsr|$722e.l
006D96|addq.w|#$2, a7
006D98|tst.l|$8(a5)
006D9C|beq.b|$6db6
006D9E|move.b|$16(a5), d0
006DA2|ext.w|d0
006DA4|andi.w|#$2, d0
006DA8|bne.b|$6db6
006DAA|move.l|$8(a5), -(a7)
006DAE|jsr|$6058.l
006DB4|addq.w|#$4, a7
006DB6|clr.b|$16(a5)
006DBA|move.w|d7, d0
006DBC|movem.l|-$8(a6), d7/a5
006DC2|unlk|a6
006DC4|rts|
006DC6|link.w|a6, #$fff8
006DCA|movem.l|d7/a5, (a7)
006DCE|movea.l|$8(a6), a5
006DD2|clr.w|$c(a5)
006DD6|clr.w|$8740.l
006DDC|move.b|$16(a5), d0
006DE0|ext.w|d0
006DE2|andi.w|#$80, d0
006DE6|bne.b|$6e52
006DE8|move.l|(a5), d0
006DEA|sub.l|$4(a5), d0
006DEE|move.w|d0, d7
006DF0|ble.b|$6e20
006DF2|move.w|d7, -(a7)
006DF4|move.l|$4(a5), -(a7)
006DF8|move.b|$17(a5), d0
006DFC|ext.w|d0
006DFE|move.w|d0, -(a7)
006E00|jsr|$7d16.l
006E06|addq.w|#$8, a7
006E08|move.w|d0, d1
006E0A|move.w|d7, d0
006E0C|cmp.w|d1, d0
006E0E|beq.b|$6e20
006E10|move.w|$8740.l, d0
006E16|ext.l|d0
006E18|cmpi.l|#$20, d0
006E1E|bne.b|$6e4c
006E20|tst.w|d7
006E22|blt.b|$6e48
006E24|move.l|$8(a5), d0
006E28|move.l|d0, -(a7)
006E2A|move.w|#$200, d0
006E2E|ext.l|d0
006E30|add.l|d0, (a7)
006E32|move.l|(a7)+, d0
006E34|cmp.l|(a5), d0
006E36|bne.b|$6e44
006E38|move.l|$8(a5), d0
006E3C|move.l|d0, (a5)
006E3E|move.l|d0, $4(a5)
006E42|bra.b|$6e48
006E44|move.l|(a5), $4(a5)
006E48|clr.w|d0
006E4A|bra.b|$6e54
006E4C|ori.b|#$80, $16(a5)
006E52|moveq|#$ff, d0
006E54|movem.l|-$8(a6), d7/a5
006E5A|unlk|a6
006E5C|rts|
006E5E|link.w|a6, #$fffc
006E62|movem.l|a5, (a7)
006E66|movea.l|$8(a6), a5
006E6A|move.l|a5, -(a7)
006E6C|jsr|$6dc6.l
006E72|addq.w|#$4, a7
006E74|tst.w|d0
006E76|beq.b|$6e7e
006E78|moveq|#$ff, d0
006E7A|bra.w|$6f1a
006E7E|cmpi.l|#$708c, $9d84.l
006E88|bne.b|$6e98
006E8A|move.l|#$9d72, -(a7)
006E90|jsr|$6dc6.l
006E96|addq.w|#$4, a7
006E98|clr.w|$8740.l
006E9E|move.l|$8(a5), d0
006EA2|move.l|d0, -(a7)
006EA4|move.w|#$200, d0
006EA8|ext.l|d0
006EAA|add.l|d0, (a7)
006EAC|move.l|(a7)+, d0
006EAE|sub.l|$4(a5), d0
006EB2|move.w|d0, -(a7)
006EB4|move.l|$4(a5), -(a7)
006EB8|move.b|$17(a5), d0
006EBC|ext.w|d0
006EBE|move.w|d0, -(a7)
006EC0|jsr|$74dc.l
006EC6|addq.w|#$8, a7
006EC8|neg.w|d0
006ECA|move.w|d0, $c(a5)
006ECE|cmpi.w|#$1, d0
006ED2|bne.b|$6ef0
006ED4|move.w|$8740.l, d0
006EDA|ext.l|d0
006EDC|cmpi.l|#$20, d0
006EE2|beq.b|$6eea
006EE4|ori.b|#$80, $16(a5)
006EEA|clr.w|$c(a5)
006EEE|bra.b|$6e78
006EF0|tst.w|$c(a5)
006EF4|bne.b|$6f00
006EF6|ori.b|#$40, $16(a5)
006EFC|bra.w|$6e78
006F00|move.w|$c(a5), d0
006F04|addq.w|#$1, $c(a5)
006F08|movea.l|$4(a5), a0
006F0C|suba.w|d0, a0
006F0E|move.l|a0, $4(a5)
006F12|movea.l|(a5), a0
006F14|addq.l|#$1, (a5)
006F16|clr.w|d0
006F18|move.b|(a0), d0
006F1A|movem.l|-$4(a6), a5
006F20|unlk|a6
006F22|rts|
006F24|link.w|a6, #$fffa
006F28|movem.l|a5, (a7)
006F2C|movea.l|$8(a6), a5
006F30|cmpi.l|#$708c, $9d84.l
006F3A|bne.b|$6f4a
006F3C|move.l|#$9d72, -(a7)
006F42|jsr|$6dc6.l
006F48|addq.w|#$4, a7
006F4A|clr.w|$c(a5)
006F4E|clr.w|$8740.l
006F54|moveq|#$1, d0
006F56|move.w|d0, -(a7)
006F58|pea.l|-$2(a6)
006F5C|move.b|$17(a5), d0
006F60|ext.w|d0
006F62|move.w|d0, -(a7)
006F64|jsr|$74dc.l
006F6A|addq.w|#$8, a7
006F6C|cmpi.w|#$ffff, d0
006F70|beq.b|$6f7e
006F72|tst.w|d0
006F74|beq.b|$6f96
006F76|clr.w|d0
006F78|move.b|-$2(a6), d0
006F7C|bra.b|$6f9e
006F7E|move.w|$8740.l, d0
006F84|ext.l|d0
006F86|cmpi.l|#$20, d0
006F8C|beq.b|$6f9c
006F8E|ori.b|#$80, $16(a5)
006F94|bra.b|$6f9c
006F96|ori.b|#$40, $16(a5)
006F9C|moveq|#$ff, d0
006F9E|movem.l|-$6(a6), a5
006FA4|unlk|a6
006FA6|rts|
006FA8|link.w|a6, #$fffc
006FAC|movem.l|a5, (a7)
006FB0|movea.l|$8(a6), a5
006FB4|clr.w|$c(a5)
006FB8|moveq|#$ff, d0
006FBA|movem.l|-$4(a6), a5
006FC0|unlk|a6
006FC2|rts|
006FC4|link.w|a6, #$fffc
006FC8|movem.l|a5, (a7)
006FCC|movea.l|$a(a6), a5
006FD0|move.l|a5, -(a7)
006FD2|jsr|$70ee.l
006FD8|addq.w|#$4, a7
006FDA|tst.w|d0
006FDC|beq.b|$6fe2
006FDE|moveq|#$ff, d0
006FE0|bra.b|$7006
006FE2|move.l|$8(a5), d0
006FE6|move.l|d0, -(a7)
006FE8|move.w|#$200, d0
006FEC|ext.l|d0
006FEE|add.l|d0, (a7)
006FF0|move.l|(a7)+, d0
006FF2|sub.l|$4(a5), d0
006FF6|subq.w|#$1, d0
006FF8|move.w|d0, $c(a5)
006FFC|movea.l|(a5), a0
006FFE|addq.l|#$1, (a5)
007000|move.w|$8(a6), d0
007004|move.b|d0, (a0)
007006|movem.l|-$4(a6), a5
00700C|unlk|a6
00700E|rts|
007010|link.w|a6, #$fff6
007014|movem.l|d7/a5, (a7)
007018|move.w|$8(a6), d7
00701C|movea.l|$a(a6), a5
007020|move.b|d7, -$2(a6)
007024|clr.w|$c(a5)
007028|clr.w|$8740.l
00702E|move.b|$16(a5), d0
007032|ext.w|d0
007034|andi.w|#$80, d0
007038|bne.b|$7080
00703A|move.l|a5, -(a7)
00703C|jsr|$70ee.l
007042|addq.w|#$4, a7
007044|tst.w|d0
007046|bne.b|$7080
007048|moveq|#$1, d0
00704A|move.w|d0, -(a7)
00704C|pea.l|-$2(a6)
007050|move.b|$17(a5), d0
007054|ext.w|d0
007056|move.w|d0, -(a7)
007058|jsr|$7d16.l
00705E|addq.w|#$8, a7
007060|cmpi.w|#$1, d0
007064|bne.b|$706a
007066|move.w|d7, d0
007068|bra.b|$7082
00706A|move.w|$8740.l, d0
007070|ext.l|d0
007072|cmpi.l|#$20, d0
007078|beq.b|$7080
00707A|ori.b|#$80, $16(a5)
007080|moveq|#$ff, d0
007082|movem.l|-$a(a6), d7/a5
007088|unlk|a6
00708A|rts|
00708C|link.w|a6, #$fffc
007090|movem.l|a5, (a7)
007094|movea.l|$a(a6), a5
007098|clr.w|$c(a5)
00709C|move.l|$8(a5), d0
0070A0|move.l|d0, -(a7)
0070A2|move.w|#$200, d0
0070A6|ext.l|d0
0070A8|add.l|d0, (a7)
0070AA|move.l|(a7)+, d0
0070AC|cmp.l|(a5), d0
0070AE|bne.b|$70be
0070B0|move.l|a5, -(a7)
0070B2|jsr|$6dc6.l
0070B8|addq.w|#$4, a7
0070BA|tst.w|d0
0070BC|bne.b|$70dc
0070BE|movea.l|(a5), a0
0070C0|addq.l|#$1, (a5)
0070C2|move.w|$8(a6), d0
0070C6|move.b|d0, (a0)
0070C8|cmpi.w|#$a, d0
0070CC|bne.b|$70e0
0070CE|move.l|a5, -(a7)
0070D0|jsr|$6dc6.l
0070D6|addq.w|#$4, a7
0070D8|tst.w|d0
0070DA|beq.b|$70e0
0070DC|moveq|#$ff, d0
0070DE|bra.b|$70e4
0070E0|move.w|$8(a6), d0
0070E4|movem.l|-$4(a6), a5
0070EA|unlk|a6
0070EC|rts|
0070EE|link.w|a6, #$fffc
0070F2|movem.l|a5, (a7)
0070F6|movea.l|$8(a6), a5
0070FA|move.b|$16(a5), d0
0070FE|ext.w|d0
007100|andi.w|#$4, d0
007104|beq.b|$7110
007106|move.l|a5, -(a7)
007108|movea.l|$e(a5), a0
00710C|jsr|(a0)
00710E|addq.w|#$4, a7
007110|move.l|$4(a5), d0
007114|cmp.l|(a5), d0
007116|bhi.b|$7124
007118|move.l|a5, -(a7)
00711A|jsr|$6dc6.l
007120|addq.w|#$4, a7
007122|bra.b|$7158
007124|moveq|#$1, d0
007126|move.w|d0, -(a7)
007128|move.l|(a5), d0
00712A|sub.l|$4(a5), d0
00712E|ext.l|d0
007130|move.l|d0, -(a7)
007132|move.b|$17(a5), d0
007136|ext.w|d0
007138|move.w|d0, -(a7)
00713A|jsr|$7424.l
007140|addq.w|#$8, a7
007142|cmpi.l|#$ffffffff, d0
007148|bne.b|$714e
00714A|moveq|#$ff, d0
00714C|bra.b|$7158
00714E|move.l|(a5), $4(a5)
007152|clr.w|$c(a5)
007156|clr.w|d0
007158|movem.l|-$4(a6), a5
00715E|unlk|a6
007160|rts|
007162|link.w|a6, #$0
007166|jsr|$6d2e.l
00716C|move.w|$8(a6), -(a7)
007170|jsr|$71b8.l
007176|addq.w|#$2, a7
007178|unlk|a6
00717A|rts|
00717C|link.w|a6, #$0
007180|move.l|#$9da6, -(a7)
007186|move.l|#$9d8c, -(a7)
00718C|jsr|$61f6.l
007192|addq.w|#$8, a7
007194|move.l|#$9dc9, -(a7)
00719A|move.l|#$9d8c, -(a7)
0071A0|jsr|$61f6.l
0071A6|addq.w|#$8, a7
0071A8|moveq|#$1, d0
0071AA|move.w|d0, -(a7)
0071AC|jsr|$7162.l
0071B2|addq.w|#$2, a7
0071B4|unlk|a6
0071B6|rts|
0071B8|link.w|a6, #$0
0071BC|move.w|$8(a6), -(a7)
0071C0|moveq|#$4c, d0
0071C2|move.w|d0, -(a7)
0071C4|jsr|$7fc4.l
0071CA|addq.w|#$4, a7
0071CC|unlk|a6
0071CE|rts|
0071D0|link.w|a6, #$ffe0
0071D4|pea.l|-$1e(a6)
0071D8|move.l|$8(a6), -(a7)
0071DC|jsr|$7b7c.l
0071E2|addq.w|#$8, a7
0071E4|move.w|d0, -$20(a6)
0071E8|blt.b|$7204
0071EA|move.w|$c(a6), d0
0071EE|andi.w|#$2, d0
0071F2|beq.b|$7204
0071F4|move.w|-$1a(a6), d0
0071F8|andi.w|#$1, d0
0071FC|beq.b|$7204
0071FE|moveq|#$dc, d0
007200|move.w|d0, -$20(a6)
007204|move.w|-$20(a6), d0
007208|ext.l|d0
00720A|move.l|d0, -(a7)
00720C|jsr|$7e42.l
007212|addq.w|#$4, a7
007214|unlk|a6
007216|rts|
007218|move.l|$4(a7), d0
00721C|swap|d0
00721E|ror.w|#$8, d0
007220|swap|d0
007222|rol.w|#$8, d0
007224|rts|
007226|move.w|$4(a7), d0
00722A|ror.w|#$8, d0
00722C|rts|
00722E|link.w|a6, #$0
007232|cmpi.w|#$5, $8(a6)
007238|bgt.b|$724c
00723A|move.w|$8(a6), -(a7)
00723E|jsr|$7d46.l
007244|addq.w|#$2, a7
007246|cmpi.w|#$43, d0
00724A|beq.b|$7278
00724C|moveq|#$3f, d0
00724E|move.w|d0, -(a7)
007250|move.w|$8(a6), -(a7)
007254|jsr|$7da0.l
00725A|addq.w|#$4, a7
00725C|move.w|$8(a6), -(a7)
007260|moveq|#$3e, d0
007262|move.w|d0, -(a7)
007264|jsr|$7fc4.l
00726A|addq.w|#$4, a7
00726C|move.l|d0, -(a7)
00726E|jsr|$7e42.l
007274|addq.w|#$4, a7
007276|bra.b|$727a
007278|clr.w|d0
00727A|unlk|a6
00727C|rts|
00727E|link.w|a6, #$ffde
007282|movem.l|d7, (a7)
007286|clr.w|-(a7)
007288|move.l|$8(a6), -(a7)
00728C|moveq|#$3c, d0
00728E|move.w|d0, -(a7)
007290|jsr|$7fc4.l
007296|addq.w|#$8, a7
007298|move.w|d0, d7
00729A|bge.b|$72e0
00729C|cmpi.w|#$fffd, d7
0072A0|blt.b|$72b6
0072A2|cmpi.w|#$ffff, d7
0072A6|bgt.b|$72b6
0072A8|move.w|d7, -(a7)
0072AA|jsr|$7dd6.l
0072B0|addq.w|#$2, a7
0072B2|move.w|d0, d7
0072B4|bra.b|$72ee
0072B6|pea.l|-$1e(a6)
0072BA|move.l|$8(a6), -(a7)
0072BE|jsr|$7b7c.l
0072C4|addq.w|#$8, a7
0072C6|tst.w|d0
0072C8|blt.b|$72ee
0072CA|clr.w|-(a7)
0072CC|move.l|$8(a6), -(a7)
0072D0|moveq|#$3c, d0
0072D2|move.w|d0, -(a7)
0072D4|jsr|$7fc4.l
0072DA|addq.w|#$8, a7
0072DC|move.w|d0, d7
0072DE|blt.b|$72ee
0072E0|moveq|#$46, d0
0072E2|move.w|d0, -(a7)
0072E4|move.w|d7, -(a7)
0072E6|jsr|$7da0.l
0072EC|addq.w|#$4, a7
0072EE|move.w|d7, d0
0072F0|ext.l|d0
0072F2|move.l|d0, -(a7)
0072F4|jsr|$7e42.l
0072FA|addq.w|#$4, a7
0072FC|movem.l|-$22(a6), d7
007302|unlk|a6
007304|rts|
007306|link.w|a6, #$fffc
00730A|movem.l|d7, (a7)
00730E|move.w|$8(a6), -(a7)
007312|moveq|#$45, d0
007314|move.w|d0, -(a7)
007316|jsr|$7fc4.l
00731C|addq.w|#$4, a7
00731E|move.w|d0, d7
007320|bge.b|$7332
007322|move.w|d7, d0
007324|ext.l|d0
007326|move.l|d0, -(a7)
007328|jsr|$7e42.l
00732E|addq.w|#$4, a7
007330|bra.b|$7354
007332|move.w|$8(a6), -(a7)
007336|jsr|$7d46.l
00733C|addq.w|#$2, a7
00733E|move.w|d0, $8(a6)
007342|blt.b|$7352
007344|move.w|$8(a6), -(a7)
007348|move.w|d7, -(a7)
00734A|jsr|$7da0.l
007350|addq.w|#$4, a7
007352|move.w|d7, d0
007354|movem.l|-$4(a6), d7
00735A|unlk|a6
00735C|rts|
00735E|link.w|a6, #$fffc
007362|movem.l|d7, (a7)
007366|move.w|$8(a6), -(a7)
00736A|move.w|$a(a6), -(a7)
00736E|moveq|#$46, d1
007370|move.w|d1, -(a7)
007372|jsr|$7fc4.l
007378|addq.w|#$6, a7
00737A|move.w|d0, d7
00737C|tst.w|d0
00737E|bne.b|$73a8
007380|move.w|$8(a6), -(a7)
007384|jsr|$7d46.l
00738A|addq.w|#$2, a7
00738C|move.w|d0, $8(a6)
007390|blt.b|$73a8
007392|move.w|$8(a6), -(a7)
007396|move.w|$a(a6), -(a7)
00739A|jsr|$7da0.l
0073A0|addq.w|#$4, a7
0073A2|move.w|$a(a6), d0
0073A6|bra.b|$73b6
0073A8|move.w|d7, d0
0073AA|ext.l|d0
0073AC|move.l|d0, -(a7)
0073AE|jsr|$7e42.l
0073B4|addq.w|#$4, a7
0073B6|movem.l|-$4(a6), d7
0073BC|unlk|a6
0073BE|rts|
0073C0|link.w|a6, #$0
0073C4|move.w|$8(a6), -(a7)
0073C8|jsr|$7d46.l
0073CE|addq.w|#$2, a7
0073D0|cmpi.w|#$43, d0
0073D4|bne.b|$73da
0073D6|moveq|#$1, d0
0073D8|bra.b|$73dc
0073DA|clr.w|d0
0073DC|unlk|a6
0073DE|rts|
0073E0|link.w|a6, #$fff8
0073E4|movem.l|a5, (a7)
0073E8|cmpi.w|#$23, $a(a6)
0073EE|blt.b|$7418
0073F0|cmpi.w|#$2c, $a(a6)
0073F6|bgt.b|$7418
0073F8|lea.l|-$4(a6), a5
0073FC|move.w|$a(a6), d0
007400|subi.w|#$20, d0
007404|ori.w|#$4e40, d0
007408|move.w|d0, -$4(a6)
00740C|move.w|#$4e75, -$2(a6)
007412|jsr|(a5)
007414|clr.w|d0
007416|bra.b|$741a
007418|moveq|#$ff, d0
00741A|movem.l|-$8(a6), a5
007420|unlk|a6
007422|rts|
007424|link.w|a6, #$0
007428|move.w|$e(a6), -(a7)
00742C|move.w|$8(a6), -(a7)
007430|move.l|$a(a6), -(a7)
007434|moveq|#$42, d0
007436|move.w|d0, -(a7)
007438|jsr|$7fc4.l
00743E|lea.l|$a(a7), a7
007442|move.l|d0, -(a7)
007444|jsr|$7e42.l
00744A|addq.w|#$4, a7
00744C|unlk|a6
00744E|rts|
007450|link.w|a6, #$ffde
007454|movem.l|d7, (a7)
007458|move.w|$c(a6), -(a7)
00745C|move.l|$8(a6), -(a7)
007460|moveq|#$3d, d0
007462|move.w|d0, -(a7)
007464|jsr|$7fc4.l
00746A|addq.w|#$8, a7
00746C|move.w|d0, d7
00746E|bge.b|$74b6
007470|cmpi.w|#$fffd, d7
007474|blt.b|$748a
007476|cmpi.w|#$ffff, d7
00747A|bgt.b|$748a
00747C|move.w|d7, -(a7)
00747E|jsr|$7dd6.l
007484|addq.w|#$2, a7
007486|move.w|d0, d7
007488|bra.b|$74c4
00748A|pea.l|-$1e(a6)
00748E|move.l|$8(a6), -(a7)
007492|jsr|$7b7c.l
007498|addq.w|#$8, a7
00749A|tst.w|d0
00749C|blt.b|$74c4
00749E|move.w|$c(a6), -(a7)
0074A2|move.l|$8(a6), -(a7)
0074A6|moveq|#$3d, d0
0074A8|move.w|d0, -(a7)
0074AA|jsr|$7fc4.l
0074B0|addq.w|#$8, a7
0074B2|move.w|d0, d7
0074B4|blt.b|$74c4
0074B6|moveq|#$46, d0
0074B8|move.w|d0, -(a7)
0074BA|move.w|d7, -(a7)
0074BC|jsr|$7da0.l
0074C2|addq.w|#$4, a7
0074C4|move.w|d7, d0
0074C6|ext.l|d0
0074C8|move.l|d0, -(a7)
0074CA|jsr|$7e42.l
0074D0|addq.w|#$4, a7
0074D2|movem.l|-$22(a6), d7
0074D8|unlk|a6
0074DA|rts|
0074DC|link.w|a6, #$fff0
0074E0|movem.l|d5-d7/a5, (a7)
0074E4|move.w|$8(a6), -(a7)
0074E8|jsr|$7d46.l
0074EE|addq.w|#$2, a7
0074F0|cmpi.w|#$43, d0
0074F4|bne.w|$75ca
0074F8|clr.w|d6
0074FA|move.b|$a477.l, d0
007500|ext.w|d0
007502|move.w|d0, d7
007504|move.b|$a476.l, d0
00750A|ext.w|d0
00750C|ext.l|d0
00750E|addi.l|#$a476, d0
007514|movea.l|d0, a5
007516|subq.w|#$1, $e(a6)
00751A|blt.w|$75b2
00751E|subq.w|#$1, d7
007520|bge.b|$758e
007522|moveq|#$51, d0
007524|move.b|d0, $a476.l
00752A|clr.b|$a477.l
007530|move.l|#$a476, -(a7)
007536|moveq|#$a, d0
007538|move.w|d0, -(a7)
00753A|jsr|$7fc4.l
007540|addq.w|#$6, a7
007542|move.w|d0, d7
007544|bge.b|$754e
007546|move.w|d7, d0
007548|ext.l|d0
00754A|bra.w|$75e8
00754E|moveq|#$a, d0
007550|move.w|d0, -(a7)
007552|moveq|#$2, d0
007554|move.w|d0, -(a7)
007556|moveq|#$3, d0
007558|move.w|d0, -(a7)
00755A|jsr|$7fd4.l
007560|addq.w|#$6, a7
007562|moveq|#$2, d0
007564|move.b|d0, $a476.l
00756A|move.b|$a477.l, d0
007570|ext.w|d0
007572|move.w|d0, d7
007574|move.b|$a476.l, d0
00757A|ext.w|d0
00757C|ext.l|d0
00757E|addi.l|#$a476, d0
007584|movea.l|d0, a5
007586|movea.w|d7, a0
007588|adda.l|a5, a0
00758A|moveq|#$a, d0
00758C|move.b|d0, (a0)
00758E|move.b|(a5)+, d0
007590|ext.w|d0
007592|move.w|d0, d5
007594|cmpi.w|#$1a, d5
007598|bne.b|$759e
00759A|clr.w|d7
00759C|bra.b|$75b2
00759E|movea.l|$a(a6), a0
0075A2|addq.l|#$1, $a(a6)
0075A6|move.b|d5, (a0)
0075A8|addq.w|#$1, d6
0075AA|cmpi.w|#$a, d5
0075AE|bne.w|$7516
0075B2|move.l|a5, d0
0075B4|subi.l|#$a476, d0
0075BA|move.b|d0, $a476.l
0075C0|move.b|d7, $a477.l
0075C6|move.w|d6, d0
0075C8|bra.b|$75f2
0075CA|move.l|$a(a6), -(a7)
0075CE|move.w|$e(a6), d0
0075D2|ext.l|d0
0075D4|move.l|d0, -(a7)
0075D6|move.w|$8(a6), -(a7)
0075DA|moveq|#$3f, d0
0075DC|move.w|d0, -(a7)
0075DE|jsr|$7fc4.l
0075E4|lea.l|$c(a7), a7
0075E8|move.l|d0, -(a7)
0075EA|jsr|$7e42.l
0075F0|addq.w|#$4, a7
0075F2|movem.l|-$10(a6), d5-d7/a5
0075F8|unlk|a6
0075FA|rts|
0075FC|link.w|a6, #$fff4
007600|movem.l|a3-a5, (a7)
007604|movea.w|#$602c, a0
007608|move.l|(a0), d0
00760A|movea.l|d0, a5
00760C|movea.l|$7c(a5), a4
007610|cmpa.l|#$ffffff00, a5
007616|bne.b|$765c
007618|movea.w|#$166a, a0
00761C|move.l|a4, d0
00761E|move.l|d0, -(a7)
007620|move.w|#$32, d0
007624|ext.l|d0
007626|add.l|d0, (a7)
007628|move.l|(a7)+, d0
00762A|cmp.l|(a0), d0
00762C|bne.b|$765c
00762E|move.l|$6(a4), d0
007632|subq.l|#$8, d0
007634|cmpi.l|#$7fc4, d0
00763A|bne.b|$765c
00763C|tst.w|$32(a4)
007640|beq.b|$765c
007642|cmpi.w|#$31, $32(a4)
007648|beq.b|$765c
00764A|cmpi.w|#$4c, $32(a4)
007650|beq.b|$765c
007652|movea.l|$a61a.l, a3
007658|move.l|a3, d0
00765A|bne.b|$7668
00765C|clr.w|-(a7)
00765E|jsr|$77d0.l
007664|addq.w|#$2, a7
007666|bra.b|$7682
007668|moveq|#$24, d0
00766A|move.w|d0, -(a7)
00766C|jsr|(a3)
00766E|addq.w|#$2, a7
007670|moveq|#$e0, d0
007672|move.l|d0, -(a7)
007674|move.l|#$1666, -(a7)
00767A|jsr|$78dc.l
007680|addq.w|#$8, a7
007682|movem.l|-$c(a6), a3-a5
007688|unlk|a6
00768A|rts|
00768C|link.w|a6, #$ffec
007690|movem.l|d6-d7/a4-a5, (a7)
007694|move.w|$8(a6), d7
007698|movea.l|$a(a6), a5
00769C|cmpi.w|#$2, d7
0076A0|blt.b|$76a8
0076A2|cmpi.w|#$30, d7
0076A6|blt.b|$76b2
0076A8|move.l|#$ffffffff, d0
0076AE|bra.w|$77c6
0076B2|tst.l|$a64a.l
0076B8|bne.b|$76d6
0076BA|move.l|#$75fc, -(a7)
0076C0|move.w|#$102, -(a7)
0076C4|moveq|#$5, d0
0076C6|move.w|d0, -(a7)
0076C8|jsr|$7fd4.l
0076CE|addq.w|#$8, a7
0076D0|move.l|d0, $a64a.l
0076D6|moveq|#$ff, d0
0076D8|move.l|d0, -(a7)
0076DA|move.w|d7, -(a7)
0076DC|moveq|#$5, d0
0076DE|move.w|d0, -(a7)
0076E0|jsr|$7fd4.l
0076E6|addq.w|#$8, a7
0076E8|movea.l|d0, a4
0076EA|move.w|d7, d0
0076EC|ext.l|d0
0076EE|lsl.l|#$2, d0
0076F0|movea.l|d0, a0
0076F2|adda.l|#$a4ca, a0
0076F8|tst.l|(a0)
0076FA|bne.b|$770e
0076FC|move.w|d7, d0
0076FE|ext.l|d0
007700|lsl.l|#$2, d0
007702|movea.l|d0, a0
007704|adda.l|#$a4ca, a0
00770A|move.l|a4, (a0)
00770C|bra.b|$7734
00770E|cmpa.l|#$7898, a4
007714|bne.b|$7734
007716|move.w|d7, d1
007718|ext.l|d1
00771A|lsl.l|#$2, d1
00771C|movea.l|d1, a0
00771E|adda.l|#$a58a, a0
007724|move.l|(a0), d0
007726|movea.l|d0, a4
007728|cmpa.l|#$78da, a4
00772E|bne.b|$7734
007730|movea.w|#$1, a4
007734|move.l|a5, d0
007736|bne.b|$7778
007738|move.w|d7, d0
00773A|ext.l|d0
00773C|lsl.l|#$2, d0
00773E|movea.l|d0, a0
007740|adda.l|#$a4ca, a0
007746|move.l|(a0), -(a7)
007748|move.w|d7, -(a7)
00774A|moveq|#$5, d0
00774C|move.w|d0, -(a7)
00774E|jsr|$7fd4.l
007754|addq.w|#$8, a7
007756|move.w|d7, d0
007758|ext.l|d0
00775A|lsl.l|#$2, d0
00775C|movea.l|d0, a0
00775E|adda.l|#$a4ca, a0
007764|clr.l|(a0)
007766|move.w|d7, d0
007768|ext.l|d0
00776A|lsl.l|#$2, d0
00776C|movea.l|d0, a0
00776E|adda.l|#$a58a, a0
007774|clr.l|(a0)
007776|bra.b|$77c4
007778|cmpa.l|#$1, a5
00777E|bne.b|$7786
007780|movea.l|#$78da, a5
007786|move.w|d7, d0
007788|ext.l|d0
00778A|lsl.l|#$8, d0
00778C|lsl.l|#$8, d0
00778E|lsl.l|#$8, d0
007790|move.l|d0, d6
007792|move.l|a5, -$4(a6)
007796|move.w|d7, d0
007798|ext.l|d0
00779A|lsl.l|#$2, d0
00779C|movea.l|d0, a0
00779E|adda.l|#$a58a, a0
0077A4|move.l|d6, d0
0077A6|or.l|-$4(a6), d0
0077AA|move.l|d0, (a0)
0077AC|move.l|d6, d0
0077AE|ori.l|#$7898, d0
0077B4|move.l|d0, -(a7)
0077B6|move.w|d7, -(a7)
0077B8|moveq|#$5, d0
0077BA|move.w|d0, -(a7)
0077BC|jsr|$7fd4.l
0077C2|addq.w|#$8, a7
0077C4|move.l|a4, d0
0077C6|movem.l|-$14(a6), d6-d7/a4-a5
0077CC|unlk|a6
0077CE|rts|
0077D0|link.w|a6, #$fff8
0077D4|movem.l|d6-d7, (a7)
0077D8|move.w|$8(a6), d7
0077DC|tst.w|d7
0077DE|bne.b|$7830
0077E0|tst.l|$a64a.l
0077E6|beq.b|$77fe
0077E8|move.l|$a64a.l, -(a7)
0077EE|move.w|#$102, -(a7)
0077F2|moveq|#$5, d0
0077F4|move.w|d0, -(a7)
0077F6|jsr|$7fd4.l
0077FC|addq.w|#$8, a7
0077FE|moveq|#$2, d7
007800|cmpi.w|#$30, d7
007804|bge.w|$788e
007808|move.w|d7, d1
00780A|ext.l|d1
00780C|lsl.l|#$2, d1
00780E|movea.l|d1, a0
007810|adda.l|#$a4ca, a0
007816|move.l|(a0), d0
007818|move.l|d0, d6
00781A|beq.b|$782c
00781C|move.l|d6, -(a7)
00781E|move.w|d7, -(a7)
007820|moveq|#$5, d0
007822|move.w|d0, -(a7)
007824|jsr|$7fd4.l
00782A|addq.w|#$8, a7
00782C|addq.w|#$1, d7
00782E|bra.b|$7800
007830|move.l|#$75fc, -(a7)
007836|move.w|#$102, -(a7)
00783A|moveq|#$5, d0
00783C|move.w|d0, -(a7)
00783E|jsr|$7fd4.l
007844|addq.w|#$8, a7
007846|move.l|d0, $a64a.l
00784C|move.l|#$7898, d0
007852|ori.l|#$2000000, d0
007858|move.l|d0, d6
00785A|moveq|#$2, d7
00785C|cmpi.w|#$30, d7
007860|bge.b|$788e
007862|move.w|d7, d0
007864|ext.l|d0
007866|lsl.l|#$2, d0
007868|movea.l|d0, a0
00786A|adda.l|#$a58a, a0
007870|tst.l|(a0)
007872|beq.b|$7884
007874|move.l|d6, -(a7)
007876|move.w|d7, -(a7)
007878|moveq|#$5, d0
00787A|move.w|d0, -(a7)
00787C|jsr|$7fd4.l
007882|addq.w|#$8, a7
007884|addi.l|#$1000000, d6
00788A|addq.w|#$1, d7
00788C|bra.b|$785c
00788E|movem.l|-$8(a6), d6-d7
007894|unlk|a6
007896|rts|
007898|movem.l|d0-d2/a0-a2, -(a7)
00789C|pea.l|$7898(pc)
0078A0|clr.l|d0
0078A2|move.b|(a7), d0
0078A4|move.w|d0, (a7)
0078A6|move.w|d0, $2(a7)
0078AA|lsl.l|#$2, d0
0078AC|addi.l|#$a58a, d0
0078B2|movea.l|d0, a0
0078B4|movea.l|(a0), a0
0078B6|move.l|a0, d0
0078B8|clr.w|d0
0078BA|rol.l|#$8, d0
0078BC|cmp.w|(a7), d0
0078BE|bne.b|$78c2
0078C0|jsr|(a0)
0078C2|move.l|(a7)+, d0
0078C4|subq.w|#$2, d0
0078C6|beq.b|$78d2
0078C8|subq.w|#$1, d0
0078CA|beq.b|$78d2
0078CC|movem.l|(a7)+, d0-d2/a0-a2
0078D0|rte|
0078D2|movem.l|(a7)+, d0-d2/a0-a2
0078D6|addq.w|#$8, a7
0078D8|rte|
0078DA|rts|
0078DC|move.l|$8(a7), d0
0078E0|movea.l|$4(a7), a7
0078E4|rts|
0078E6|link.w|a6, #$fff4
0078EA|movem.l|d7/a4-a5, (a7)
0078EE|movea.l|$8(a6), a5
0078F2|movea.l|$c(a6), a4
0078F6|move.b|(a4)+, d0
0078F8|ext.w|d0
0078FA|move.w|d0, d7
0078FC|beq.b|$790c
0078FE|move.b|(a5)+, d1
007900|ext.w|d1
007902|move.w|d7, d0
007904|cmp.w|d1, d0
007906|beq.b|$78f6
007908|clr.w|d0
00790A|bra.b|$790e
00790C|moveq|#$1, d0
00790E|movem.l|-$c(a6), d7/a4-a5
007914|unlk|a6
007916|rts|
007918|link.w|a6, #$ffc2
00791C|movem.l|d6-d7/a3-a5, (a7)
007920|move.l|$9dfc.l, -(a7)
007926|jsr|$60e0.l
00792C|addq.w|#$4, a7
00792E|addi.w|#$87, d0
007932|move.w|d0, d7
007934|tst.l|$10(a6)
007938|beq.b|$7962
00793A|movea.l|$10(a6), a3
00793E|movea.l|(a3), a5
007940|move.l|a5, d0
007942|beq.b|$7962
007944|move.l|#$9dee, -(a7)
00794A|move.l|a5, -(a7)
00794C|jsr|$78e6.l
007952|addq.w|#$8, a7
007954|tst.w|d0
007956|bne.b|$795e
007958|addq.w|#$1, d7
00795A|tst.b|(a5)+
00795C|bne.b|$7958
00795E|addq.l|#$4, a3
007960|bra.b|$793e
007962|movea.l|$c(a6), a3
007966|movea.l|(a3), a5
007968|move.l|a5, d0
00796A|beq.b|$7976
00796C|addq.w|#$1, d7
00796E|tst.b|(a5)+
007970|bne.b|$796c
007972|addq.l|#$4, a3
007974|bra.b|$7966
007976|move.w|d7, d0
007978|andi.w|#$1, d0
00797C|add.w|d0, d7
00797E|move.w|d7, d0
007980|ext.l|d0
007982|move.l|d0, -(a7)
007984|moveq|#$48, d0
007986|move.w|d0, -(a7)
007988|jsr|$7fc4.l
00798E|addq.w|#$6, a7
007990|movea.l|d0, a4
007992|move.l|d0, -$4(a6)
007996|bne.b|$799e
007998|moveq|#$ff, d0
00799A|bra.w|$7aea
00799E|tst.l|$10(a6)
0079A2|beq.b|$79ca
0079A4|movea.l|$10(a6), a3
0079A8|movea.l|(a3), a5
0079AA|move.l|a5, d0
0079AC|beq.b|$79ca
0079AE|move.l|#$9dee, -(a7)
0079B4|move.l|a5, -(a7)
0079B6|jsr|$78e6.l
0079BC|addq.w|#$8, a7
0079BE|tst.w|d0
0079C0|bne.b|$79c6
0079C2|move.b|(a5)+, (a4)+
0079C4|bne.b|$79c2
0079C6|addq.l|#$4, a3
0079C8|bra.b|$79a8
0079CA|movea.l|#$9dee, a5
0079D0|move.b|(a5)+, (a4)+
0079D2|bne.b|$79d0
0079D4|subq.l|#$1, a4
0079D6|movea.l|$9dfc.l, a5
0079DC|move.b|(a5)+, d0
0079DE|ext.w|d0
0079E0|move.w|d0, d6
0079E2|beq.b|$79e8
0079E4|move.b|d6, (a4)+
0079E6|bra.b|$79dc
0079E8|move.b|d6, (a4)+
0079EA|move.l|a4, -$c(a6)
0079EE|movea.l|$c(a6), a3
0079F2|movea.l|(a3), a5
0079F4|move.l|a5, d0
0079F6|beq.b|$7a00
0079F8|move.b|(a5)+, (a4)+
0079FA|bne.b|$79f8
0079FC|addq.l|#$4, a3
0079FE|bra.b|$79f2
007A00|clr.b|(a4)+
007A02|move.l|a4, d0
007A04|andi.l|#$1, d0
007A0A|beq.b|$7a0e
007A0C|addq.l|#$1, a4
007A0E|move.l|a4, -$8(a6)
007A12|moveq|#$7f, d0
007A14|move.b|d0, (a4)+
007A16|movea.l|-$c(a6), a5
007A1A|tst.b|(a5)+
007A1C|bne.b|$7a1a
007A1E|tst.b|(a5)
007A20|beq.b|$7a4c
007A22|move.l|-$8(a6), d0
007A26|move.l|d0, -(a7)
007A28|move.w|#$7f, d0
007A2C|ext.l|d0
007A2E|add.l|d0, (a7)
007A30|move.l|(a7)+, d0
007A32|cmp.l|a4, d0
007A34|bls.b|$7a4c
007A36|tst.b|(a5)
007A38|beq.b|$7a3e
007A3A|move.b|(a5)+, (a4)+
007A3C|bra.b|$7a22
007A3E|addq.l|#$1, a5
007A40|movea.l|a5, a0
007A42|tst.b|(a0)
007A44|beq.b|$7a4c
007A46|moveq|#$20, d0
007A48|move.b|d0, (a4)+
007A4A|bra.b|$7a22
007A4C|move.l|-$8(a6), d0
007A50|move.l|d0, -(a7)
007A52|move.w|#$80, d0
007A56|ext.l|d0
007A58|add.l|d0, (a7)
007A5A|move.l|(a7)+, d0
007A5C|cmp.l|a4, d0
007A5E|bls.b|$7a64
007A60|clr.b|(a4)+
007A62|bra.b|$7a4c
007A64|clr.w|-(a7)
007A66|jsr|$77d0.l
007A6C|addq.w|#$2, a7
007A6E|move.l|-$4(a6), -(a7)
007A72|move.l|-$8(a6), -(a7)
007A76|move.l|$8(a6), -(a7)
007A7A|clr.w|-(a7)
007A7C|moveq|#$4b, d0
007A7E|move.w|d0, -(a7)
007A80|jsr|$7fc4.l
007A86|lea.l|$10(a7), a7
007A8A|move.w|d0, d7
007A8C|bge.b|$7ac0
007A8E|pea.l|-$2a(a6)
007A92|move.l|$8(a6), -(a7)
007A96|jsr|$7b7c.l
007A9C|addq.w|#$8, a7
007A9E|tst.w|d0
007AA0|blt.b|$7ac0
007AA2|move.l|-$4(a6), -(a7)
007AA6|move.l|-$8(a6), -(a7)
007AAA|move.l|$8(a6), -(a7)
007AAE|clr.w|-(a7)
007AB0|moveq|#$4b, d0
007AB2|move.w|d0, -(a7)
007AB4|jsr|$7fc4.l
007ABA|lea.l|$10(a7), a7
007ABE|move.w|d0, d7
007AC0|moveq|#$1, d0
007AC2|move.w|d0, -(a7)
007AC4|jsr|$77d0.l
007ACA|addq.w|#$2, a7
007ACC|move.l|-$4(a6), -(a7)
007AD0|moveq|#$49, d0
007AD2|move.w|d0, -(a7)
007AD4|jsr|$7fc4.l
007ADA|addq.w|#$6, a7
007ADC|move.w|d7, d0
007ADE|ext.l|d0
007AE0|move.l|d0, -(a7)
007AE2|jsr|$7e42.l
007AE8|addq.w|#$4, a7
007AEA|movem.l|-$3e(a6), d6-d7/a3-a5
007AF0|unlk|a6
007AF2|rts|
007AF4|link.w|a6, #$fff8
007AF8|movem.l|d7/a5, (a7)
007AFC|movea.l|$8(a6), a5
007B00|move.b|(a5)+, d0
007B02|ext.w|d0
007B04|ext.l|d0
007B06|move.l|d0, d7
007B08|cmpi.b|#$3a, (a5)
007B0C|beq.b|$7b12
007B0E|clr.w|d0
007B10|bra.b|$7b72
007B12|subi.l|#$61, d7
007B18|move.l|d7, d0
007B1A|cmpi.l|#$18, d0
007B20|bcs.b|$7b32
007B22|addi.l|#$20, d7
007B28|move.l|d7, d0
007B2A|cmpi.l|#$18, d0
007B30|bcc.b|$7b0e
007B32|move.w|d7, d0
007B34|move.w|d0, $a652.l
007B3A|move.w|d7, d0
007B3C|moveq|#$1, d1
007B3E|lsl.l|d0, d1
007B40|move.l|d1, d7
007B42|tst.l|$a64e.l
007B48|bne.b|$7b6a
007B4A|moveq|#$19, d0
007B4C|move.w|d0, -(a7)
007B4E|jsr|$7fc4.l
007B54|addq.w|#$2, a7
007B56|move.w|d0, -(a7)
007B58|moveq|#$e, d0
007B5A|move.w|d0, -(a7)
007B5C|jsr|$7fc4.l
007B62|addq.w|#$4, a7
007B64|move.l|d0, $a64e.l
007B6A|move.l|d7, d0
007B6C|and.l|$a64e.l, d0
007B72|movem.l|-$8(a6), d7/a5
007B78|unlk|a6
007B7A|rts|
007B7C|link.w|a6, #$fff4
007B80|movem.l|d6-d7/a5, (a7)
007B84|movea.l|$c(a6), a5
007B88|movea.l|#$a654, a1
007B8E|movea.l|a5, a0
007B90|move.w|#$1e, d0
007B94|bra.b|$7b9c
007B96|move.b|(a1), (a0)
007B98|addq.w|#$1, a0
007B9A|addq.w|#$1, a1
007B9C|dbra|d0, $7b96
007BA0|move.l|#$a672, -(a7)
007BA6|moveq|#$1a, d0
007BA8|move.w|d0, -(a7)
007BAA|jsr|$7fc4.l
007BB0|addq.w|#$6, a7
007BB2|clr.w|d6
007BB4|moveq|#$7f, d0
007BB6|move.w|d0, -(a7)
007BB8|move.l|$8(a6), -(a7)
007BBC|moveq|#$4e, d0
007BBE|move.w|d0, -(a7)
007BC0|jsr|$7fc4.l
007BC6|addq.w|#$8, a7
007BC8|move.w|d0, d7
007BCA|bge.w|$7ca6
007BCE|tst.w|d6
007BD0|bne.b|$7c38
007BD2|move.l|$8(a6), -(a7)
007BD6|jsr|$7af4.l
007BDC|addq.w|#$4, a7
007BDE|tst.w|d0
007BE0|bne.b|$7bf6
007BE2|moveq|#$19, d0
007BE4|move.w|d0, -(a7)
007BE6|jsr|$7fc4.l
007BEC|addq.w|#$2, a7
007BEE|move.w|d0, $a652.l
007BF4|blt.b|$7c38
007BF6|move.w|$a652.l, -(a7)
007BFC|moveq|#$9, d0
007BFE|move.w|d0, -(a7)
007C00|jsr|$7fd4.l
007C06|addq.w|#$4, a7
007C08|tst.l|d0
007C0A|ble.b|$7c38
007C0C|move.w|$a652.l, d0
007C12|addi.w|#$61, d0
007C16|move.b|d0, $9df4.l
007C1C|move.w|#$ff, -(a7)
007C20|move.l|#$9df4, -(a7)
007C26|moveq|#$4e, d0
007C28|move.w|d0, -(a7)
007C2A|jsr|$7fc4.l
007C30|addq.w|#$8, a7
007C32|addq.w|#$1, d6
007C34|bra.w|$7bb4
007C38|move.l|$8(a6), -(a7)
007C3C|jsr|$7af4.l
007C42|addq.w|#$4, a7
007C44|tst.w|d0
007C46|beq.b|$7c58
007C48|movea.l|$8(a6), a0
007C4C|cmpi.b|#$5c, $2(a0)
007C52|bne.b|$7c58
007C54|addq.l|#$2, $8(a6)
007C58|movea.l|$8(a6), a0
007C5C|cmpi.b|#$5c, (a0)
007C60|beq.b|$7c6c
007C62|movea.l|$8(a6), a0
007C66|cmpi.b|#$2e, (a0)
007C6A|bne.b|$7c96
007C6C|movea.l|$8(a6), a0
007C70|tst.b|$1(a0)
007C74|beq.b|$7c8c
007C76|movea.l|$8(a6), a0
007C7A|cmpi.b|#$2e, $1(a0)
007C80|bne.b|$7c96
007C82|movea.l|$8(a6), a0
007C86|tst.b|$2(a0)
007C8A|bne.b|$7c96
007C8C|moveq|#$10, d0
007C8E|move.w|d0, $4(a5)
007C92|clr.w|d0
007C94|bra.b|$7d0c
007C96|move.w|d7, d0
007C98|ext.l|d0
007C9A|move.l|d0, -(a7)
007C9C|jsr|$7e42.l
007CA2|addq.w|#$4, a7
007CA4|bra.b|$7d0c
007CA6|move.b|$a687.l, d0
007CAC|ext.w|d0
007CAE|move.w|d0, $4(a5)
007CB2|move.l|$a68c.l, $e(a5)
007CBA|move.l|$a688.l, -(a7)
007CC0|jsr|$7e64.l
007CC6|addq.w|#$4, a7
007CC8|move.l|d0, $1a(a5)
007CCC|move.l|d0, $16(a5)
007CD0|move.l|d0, $12(a5)
007CD4|move.b|$a686.l, d1
007CDA|ext.w|d1
007CDC|andi.w|#$ff, d1
007CE0|move.b|$a685.l, d0
007CE6|ext.w|d0
007CE8|lsl.w|#$8, d0
007CEA|add.w|d1, d0
007CEC|move.w|d0, (a5)
007CEE|move.b|$a682.l, d1
007CF4|ext.w|d1
007CF6|andi.w|#$ff, d1
007CFA|move.b|$a681.l, d0
007D00|ext.w|d0
007D02|lsl.w|#$8, d0
007D04|add.w|d1, d0
007D06|move.w|d0, $2(a5)
007D0A|move.w|d7, d0
007D0C|movem.l|-$c(a6), d6-d7/a5
007D12|unlk|a6
007D14|rts|
007D16|link.w|a6, #$0
007D1A|move.l|$a(a6), -(a7)
007D1E|move.w|$e(a6), d0
007D22|ext.l|d0
007D24|move.l|d0, -(a7)
007D26|move.w|$8(a6), -(a7)
007D2A|moveq|#$40, d0
007D2C|move.w|d0, -(a7)
007D2E|jsr|$7fc4.l
007D34|lea.l|$c(a7), a7
007D38|move.l|d0, -(a7)
007D3A|jsr|$7e42.l
007D40|addq.w|#$4, a7
007D42|unlk|a6
007D44|rts|
007D46|link.w|a6, #$fff8
007D4A|movem.l|d7/a5, (a7)
007D4E|move.w|$8(a6), d7
007D52|move.w|d7, d0
007D54|addq.w|#$3, d0
007D56|cmpi.w|#$2, d0
007D5A|bhi.b|$7d78
007D5C|lsl.w|#$2, d0
007D5E|movea.w|d0, a0
007D60|adda.l|#$8728, a0
007D66|movea.l|(a0), a0
007D68|jmp|(a0)
007D6A|bra.b|$7d96
007D6C|moveq|#$50, d0
007D6E|bra.b|$7d96
007D70|moveq|#$41, d0
007D72|bra.b|$7d96
007D74|moveq|#$43, d0
007D76|bra.b|$7d96
007D78|tst.w|d7
007D7A|blt.b|$7d8a
007D7C|movea.l|$9dfc.l, a5
007D82|subq.w|#$1, d7
007D84|blt.b|$7d8e
007D86|tst.b|(a5)+
007D88|bne.b|$7d82
007D8A|moveq|#$ff, d0
007D8C|bra.b|$7d96
007D8E|tst.b|(a5)
007D90|beq.b|$7d8a
007D92|move.b|(a5), d0
007D94|ext.w|d0
007D96|movem.l|-$8(a6), d7/a5
007D9C|unlk|a6
007D9E|rts|
007DA0|link.w|a6, #$fff8
007DA4|movem.l|d7/a5, (a7)
007DA8|move.w|$8(a6), d7
007DAC|tst.w|d7
007DAE|blt.b|$7dbe
007DB0|movea.l|$9dfc.l, a5
007DB6|subq.w|#$1, d7
007DB8|blt.b|$7dc2
007DBA|tst.b|(a5)+
007DBC|bne.b|$7db6
007DBE|moveq|#$ff, d0
007DC0|bra.b|$7dcc
007DC2|tst.b|(a5)
007DC4|beq.b|$7dbe
007DC6|move.w|$a(a6), d0
007DCA|move.b|d0, (a5)
007DCC|movem.l|-$8(a6), d7/a5
007DD2|unlk|a6
007DD4|rts|
007DD6|link.w|a6, #$fff8
007DDA|movem.l|d7/a5, (a7)
007DDE|move.w|$8(a6), d7
007DE2|move.w|d7, d0
007DE4|addq.w|#$3, d0
007DE6|cmpi.w|#$2, d0
007DEA|bhi.b|$7e36
007DEC|lsl.w|#$2, d0
007DEE|movea.w|d0, a0
007DF0|adda.l|#$8734, a0
007DF6|movea.l|(a0), a0
007DF8|jmp|(a0)
007DFA|movea.l|$9dfc.l, a5
007E00|move.b|(a5), d1
007E02|ext.w|d1
007E04|move.w|d7, d0
007E06|cmp.w|d1, d0
007E08|beq.b|$7e16
007E0A|tst.b|(a5)
007E0C|bne.b|$7e12
007E0E|moveq|#$dd, d0
007E10|bra.b|$7e38
007E12|addq.l|#$1, a5
007E14|bra.b|$7e00
007E16|move.l|a5, d0
007E18|sub.l|$9dfc.l, d0
007E1E|move.w|d0, -(a7)
007E20|jsr|$7306.l
007E26|addq.w|#$2, a7
007E28|bra.b|$7e38
007E2A|moveq|#$43, d7
007E2C|bra.b|$7dfa
007E2E|moveq|#$41, d7
007E30|bra.b|$7dfa
007E32|moveq|#$50, d7
007E34|bra.b|$7dfa
007E36|moveq|#$db, d0
007E38|movem.l|-$8(a6), d7/a5
007E3E|unlk|a6
007E40|rts|
007E42|link.w|a6, #$0
007E46|tst.l|$8(a6)
007E4A|bge.b|$7e5c
007E4C|move.l|$8(a6), d0
007E50|neg.l|d0
007E52|move.w|d0, $8740.l
007E58|moveq|#$ff, d0
007E5A|bra.b|$7e60
007E5C|move.l|$8(a6), d0
007E60|unlk|a6
007E62|rts|
007E64|link.w|a6, #$fff0
007E68|movem.l|d3/d5-d7, (a7)
007E6C|move.l|$8(a6), d0
007E70|andi.l|#$ffff, d0
007E76|move.w|d0, d7
007E78|move.w|d7, d0
007E7A|andi.w|#$fe00, d0
007E7E|lsr.w|#$8, d0
007E80|lsr.w|#$1, d0
007E82|addi.w|#$a, d0
007E86|move.w|d0, d6
007E88|move.l|#$1e13380, -(a7)
007E8E|clr.l|d0
007E90|move.w|d6, d0
007E92|move.l|d0, -(a7)
007E94|jsr|$8108.l
007E9A|addq.w|#$8, a7
007E9C|move.l|d0, d5
007E9E|move.w|d7, d0
007EA0|andi.w|#$1e0, d0
007EA4|lsr.w|#$5, d0
007EA6|addi.w|#$ffff, d0
007EAA|swap|d0
007EAC|clr.w|d0
007EAE|swap|d0
007EB0|lsl.l|#$2, d0
007EB2|movea.l|d0, a0
007EB4|adda.l|#$9e1e, a0
007EBA|move.l|(a0), d0
007EBC|add.l|d0, d5
007EBE|move.l|#$15180, -(a7)
007EC4|addq.w|#$1, d6
007EC6|move.w|d6, d1
007EC8|lsr.w|#$2, d1
007ECA|move.w|d7, d0
007ECC|andi.w|#$1f, d0
007ED0|add.w|d1, d0
007ED2|addi.w|#$ffff, d0
007ED6|swap|d0
007ED8|clr.w|d0
007EDA|swap|d0
007EDC|move.l|d0, -(a7)
007EDE|jsr|$8108.l
007EE4|addq.w|#$8, a7
007EE6|add.l|d0, d5
007EE8|addq.w|#$1, d6
007EEA|move.w|d6, d0
007EEC|andi.w|#$3, d0
007EF0|bne.b|$7f06
007EF2|move.w|d7, d0
007EF4|andi.w|#$1e0, d0
007EF8|lsr.w|#$5, d0
007EFA|cmpi.w|#$2, d0
007EFE|bls.b|$7f06
007F00|addi.l|#$15180, d5
007F06|move.l|$8(a6), d0
007F0A|asr.l|#$8, d0
007F0C|asr.l|#$8, d0
007F0E|andi.l|#$ffff, d0
007F14|move.w|d0, d7
007F16|move.w|d7, d0
007F18|andi.w|#$1f, d0
007F1C|lsl.w|#$1, d0
007F1E|move.w|d7, d3
007F20|andi.w|#$7e0, d3
007F24|lsr.w|#$5, d3
007F26|mulu.w|#$3c, d3
007F2A|add.w|d0, d3
007F2C|move.l|#$e10, -(a7)
007F32|move.w|d7, d0
007F34|andi.w|#$f800, d0
007F38|lsr.w|#$8, d0
007F3A|lsr.w|#$3, d0
007F3C|swap|d0
007F3E|clr.w|d0
007F40|swap|d0
007F42|move.l|d0, -(a7)
007F44|jsr|$8108.l
007F4A|addq.w|#$8, a7
007F4C|move.w|d3, -(a7)
007F4E|clr.w|-(a7)
007F50|add.l|(a7)+, d0
007F52|add.l|d0, d5
007F54|move.l|d5, d0
007F56|movem.l|-$10(a6), d3/d5-d7
007F5C|unlk|a6
007F5E|rts|
007F60|link.w|a6, #$fff8
007F64|movem.l|d7/a5, (a7)
007F68|pea.l|$8(a6)
007F6C|jsr|$5a68.l
007F72|addq.w|#$4, a7
007F74|movea.l|d0, a5
007F76|move.w|(a5), d2
007F78|asr.w|#$1, d2
007F7A|move.w|$2(a5), d1
007F7E|lsl.w|#$5, d1
007F80|move.w|$4(a5), d0
007F84|lsl.w|#$8, d0
007F86|lsl.w|#$3, d0
007F88|add.w|d1, d0
007F8A|add.w|d2, d0
007F8C|ext.l|d0
007F8E|move.l|d0, d7
007F90|moveq|#$10, d0
007F92|move.l|d7, d1
007F94|lsl.l|d0, d1
007F96|move.l|d1, d7
007F98|addq.w|#$1, $8(a5)
007F9C|move.w|$8(a5), d1
007FA0|lsl.w|#$5, d1
007FA2|move.w|$a(a5), d0
007FA6|subi.w|#$50, d0
007FAA|lsl.w|#$8, d0
007FAC|lsl.w|#$1, d0
007FAE|add.w|d1, d0
007FB0|add.w|$6(a5), d0
007FB4|ext.l|d0
007FB6|add.l|d0, d7
007FB8|move.l|d7, d0
007FBA|movem.l|-$8(a6), d7/a5
007FC0|unlk|a6
007FC2|rts|
007FC4|move.l|(a7)+, $a69e.l
007FCA|trap|#$1
007FCC|movea.l|$a69e.l, a0
007FD2|jmp|(a0)
007FD4|move.l|(a7)+, $a6a2.l
007FDA|trap|#$d
007FDC|movea.l|$a6a2.l, a0
007FE2|jmp|(a0)
007FE4|movea.l|$8(a7), a1
007FE8|bra.b|$7fee
007FEA|lea.l|$8(a7), a1
007FEE|movem.l|d2-d3, -(a7)
007FF2|move.l|$c(a7), d1
007FF6|bpl.b|$7ffa
007FF8|neg.l|d1
007FFA|move.l|(a1), d2
007FFC|bpl.b|$8000
007FFE|neg.l|d2
008000|lea.l|$800a(pc), a0
008004|jmp|$8094.l
00800A|tst.b|$c(a7)
00800E|bpl.b|$801c
008010|tst.l|d1
008012|beq.b|$8016
008014|addq.l|#$1, d0
008016|tst.b|(a1)
008018|bmi.b|$8022
00801A|bra.b|$8020
00801C|tst.b|(a1)
00801E|bpl.b|$8022
008020|neg.l|d0
008022|movem.l|(a7)+, d2-d3
008026|rts|
008028|movea.l|$8(a7), a0
00802C|move.l|(a0), d1
00802E|bra.b|$8034
008030|move.l|$8(a7), d1
008034|movem.l|d2-d4, -(a7)
008038|move.l|d1, d4
00803A|bpl.b|$803e
00803C|neg.l|d1
00803E|move.l|$10(a7), d2
008042|bpl.b|$8048
008044|neg.l|d2
008046|not.l|d4
008048|lea.l|$8052(pc), a0
00804C|jmp|$80be.l
008052|tst.l|d4
008054|bpl.b|$8058
008056|neg.l|d0
008058|movem.l|(a7)+, d2-d4
00805C|rts|
00805E|movea.l|$8(a7), a1
008062|bra.b|$8068
008064|lea.l|$8(a7), a1
008068|movem.l|d2-d3, -(a7)
00806C|move.l|(a1), d2
00806E|bpl.b|$8072
008070|neg.l|d2
008072|move.l|$c(a7), d1
008076|lea.l|$8080(pc), a0
00807A|jmp|$8094.l
008080|move.l|d1, d0
008082|beq.b|$808e
008084|tst.b|$c(a7)
008088|bpl.b|$808e
00808A|sub.l|d0, d2
00808C|move.l|d2, d0
00808E|movem.l|(a7)+, d2-d3
008092|rts|
008094|moveq|#$ff, d0
008096|tst.l|d2
008098|bne.b|$80a0
00809A|moveq|#$0, d0
00809C|jmp|(a0)
00809E|lsr.l|#$1, d0
0080A0|lsl.l|#$1, d2
0080A2|bcc.b|$809e
0080A4|roxr.l|#$1, d2
0080A6|cmp.l|d2, d1
0080A8|bcs.b|$80b2
0080AA|sub.l|d2, d1
0080AC|lsl.l|#$1, d0
0080AE|bcc.b|$80a4
0080B0|bra.b|$80ba
0080B2|ori.b|#$10, ccr
0080B6|roxl.l|#$1, d0
0080B8|bcc.b|$80a4
0080BA|not.l|d0
0080BC|jmp|(a0)
0080BE|move.w|d1, d0
0080C0|mulu.w|d2, d0
0080C2|move.l|d1, d3
0080C4|swap|d3
0080C6|mulu.w|d2, d3
0080C8|swap|d3
0080CA|clr.w|d3
0080CC|add.l|d3, d0
0080CE|move.l|d2, d3
0080D0|swap|d3
0080D2|mulu.w|d1, d3
0080D4|swap|d3
0080D6|clr.w|d3
0080D8|add.l|d3, d0
0080DA|jmp|(a0)
0080DC|movea.l|$8(a7), a1
0080E0|bra.b|$80e6
0080E2|lea.l|$8(a7), a1
0080E6|movem.l|d2-d3, -(a7)
0080EA|move.l|$c(a7), d1
0080EE|move.l|(a1), d2
0080F0|lea.l|$80fa(pc), a0
0080F4|jmp|$8094.l
0080FA|movem.l|(a7)+, d2-d3
0080FE|rts|
008100|movea.l|$8(a7), a0
008104|move.l|(a0), d1
008106|bra.b|$810c
008108|move.l|$8(a7), d1
00810C|movem.l|d2-d3, -(a7)
008110|move.l|$c(a7), d2
008114|lea.l|$811e(pc), a0
008118|jmp|$80be.l
00811E|movem.l|(a7)+, d2-d3
008122|rts|
008124|movea.l|$8(a7), a1
008128|bra.b|$812e
00812A|lea.l|$8(a7), a1
00812E|movem.l|d2-d3, -(a7)
008132|move.l|(a1), d2
008134|move.l|$c(a7), d1
008138|lea.l|$8142(pc), a0
00813C|jmp|$8094.l
008142|move.l|d1, d0
008144|movem.l|(a7)+, d2-d3
008148|rts|
00814A|link.w|a6, #$fff0
00814E|movem.l|d5-d7/a5, (a7)
008152|movea.l|$8(a6), a5
008156|clr.w|d5
008158|clr.w|d7
00815A|move.b|(a5), d0
00815C|ext.w|d0
00815E|move.w|d0, d6
008160|cmpi.w|#$20, d0
008164|beq.b|$816c
008166|cmpi.w|#$9, d6
00816A|bne.b|$8170
00816C|addq.l|#$1, a5
00816E|bra.b|$815a
008170|cmpi.w|#$2d, d6
008174|bne.b|$817a
008176|moveq|#$1, d5
008178|bra.b|$8180
00817A|cmpi.w|#$2b, d6
00817E|bne.b|$8182
008180|addq.l|#$1, a5
008182|move.b|(a5)+, d0
008184|ext.w|d0
008186|move.w|d0, d6
008188|cmpi.w|#$30, d0
00818C|blt.b|$81a6
00818E|cmpi.w|#$39, d6
008192|bgt.b|$81a6
008194|move.w|d6, d1
008196|subi.w|#$30, d1
00819A|move.w|d7, d0
00819C|muls.w|#$a, d0
0081A0|sub.w|d1, d0
0081A2|move.w|d0, d7
0081A4|bra.b|$8182
0081A6|tst.w|d5
0081A8|bne.b|$81b0
0081AA|move.w|d7, d0
0081AC|neg.w|d0
0081AE|move.w|d0, d7
0081B0|move.w|d7, d0
0081B2|movem.l|-$10(a6), d5-d7/a5
0081B8|unlk|a6
0081BA|rts|
0081BC|link.w|a6, #$ffec
0081C0|movem.l|d6-d7/a3-a5, (a7)
0081C4|movea.l|$8(a6), a5
0081C8|move.l|a5, d0
0081CA|beq.w|$8254
0081CE|movea.l|#$a6a6, a4
0081D4|move.b|(a5)+, d0
0081D6|ext.w|d0
0081D8|move.w|d0, d7
0081DA|beq.b|$81ee
0081DC|cmpi.w|#$2c, d7
0081E0|beq.b|$81ee
0081E2|cmpa.l|#$a726, a4
0081E8|bcc.b|$81d4
0081EA|move.b|d7, (a4)+
0081EC|bra.b|$81d4
0081EE|cmpa.l|#$a6a6, a4
0081F4|bls.b|$820a
0081F6|cmpi.b|#$5c, -$1(a4)
0081FC|beq.b|$820a
0081FE|cmpa.l|#$a726, a4
008204|bcc.b|$820a
008206|moveq|#$5c, d0
008208|move.b|d0, (a4)+
00820A|movea.l|$c(a6), a3
00820E|move.l|a3, d0
008210|beq.b|$8254
008212|move.b|(a3)+, d0
008214|ext.w|d0
008216|move.w|d0, d6
008218|beq.b|$8226
00821A|cmpa.l|#$a726, a4
008220|bcc.b|$8212
008222|move.b|d6, (a4)+
008224|bra.b|$8212
008226|cmpa.l|#$a726, a4
00822C|bcc.b|$824e
00822E|clr.b|(a4)
008230|move.w|$10(a6), -(a7)
008234|move.l|#$a6a6, -(a7)
00823A|jsr|$71d0.l
008240|addq.w|#$6, a7
008242|tst.w|d0
008244|blt.b|$824e
008246|move.l|#$a6a6, d0
00824C|bra.b|$8256
00824E|tst.w|d7
008250|bne.w|$81ce
008254|clr.l|d0
008256|movem.l|-$14(a6), d6-d7/a3-a5
00825C|unlk|a6
00825E|rts|