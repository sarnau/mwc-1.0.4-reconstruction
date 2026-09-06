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
000046|move.l|a3, $97fe.l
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
000068|move.l|#$647c, (a1)+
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
00009A|adda.l|$9850.l, a1
0000A0|move.l|d1, $9850.l
0000A6|movea.l|a1, a7
0000A8|move.l|a1, $4(a5)
0000AC|move.l|a5, -(a7)
0000AE|move.l|a0, $643a.l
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
0000DA|jsr|$50c4.l
0000E0|moveq|#$2, d0
0000E2|move.w|d0, (a7)
0000E4|clr.w|-(a7)
0000E6|jsr|$50c4.l
0000EC|move.w|d0, (a7)
0000EE|jsr|$511c.l
0000F4|addq.w|#$4, a7
0000F6|suba.w|a6, a6
0000F8|jsr|$21e8.l
0000FE|adda.w|#$a, a7
000102|move.w|d0, -(a7)
000104|jsr|$4f68.l
00010A|move.w|#$4c, -(a7)
00010E|trap|#$1
000110|link.w|a6, #$ffde
000114|movem.l|d6-d7/a5, (a7)
000118|movea.l|$8(a6), a5
00011C|move.l|a5, -(a7)
00011E|jsr|$354.l
000124|addq.w|#$4, a7
000126|jsr|$a40.l
00012C|move.w|d0, d7
00012E|movea.w|d7, a0
000130|adda.l|#$648c, a0
000136|cmpi.b|#$1, (a0)
00013A|bne.w|$31a
00013E|cmpi.w|#$7c, d7
000142|bne.b|$148
000144|moveq|#$a, d6
000146|bra.b|$154
000148|cmpi.w|#$2a, d7
00014C|bne.b|$152
00014E|moveq|#$9, d6
000150|bra.b|$154
000152|moveq|#$8, d6
000154|cmp.w|$c(a6), d6
000158|ble.w|$31a
00015C|move.w|d6, -(a7)
00015E|pea.l|-$16(a6)
000162|jsr|$110.l
000168|addq.w|#$6, a7
00016A|move.b|$1(a5), d0
00016E|ext.w|d0
000170|move.w|d0, -$a(a6)
000174|move.l|$2(a5), -$4(a6)
00017A|move.b|-$15(a6), d0
00017E|ext.w|d0
000180|move.w|d0, -$c(a6)
000184|move.l|-$14(a6), -$8(a6)
00018A|cmpi.w|#$7c, d7
00018E|bne.b|$1d2
000190|tst.w|-$c(a6)
000194|beq.b|$19c
000196|jsr|$3c34.l
00019C|move.w|-$a(a6), d0
0001A0|tst.w|d0
0001A2|beq.b|$1b2
0001A4|cmpi.w|#$2, d0
0001A8|beq.b|$1c2
0001AA|jsr|$3c34.l
0001B0|bra.b|$1c8
0001B2|moveq|#$1, d0
0001B4|move.b|d0, $1(a5)
0001B8|move.w|-$2(a6), d0
0001BC|move.w|d0, $6(a5)
0001C0|bra.b|$1c8
0001C2|moveq|#$5, d0
0001C4|move.b|d0, $1(a5)
0001C8|move.l|-$8(a6), $2(a5)
0001CE|bra.w|$126
0001D2|cmpi.w|#$5e, d7
0001D6|bne.b|$214
0001D8|move.w|-$c(a6), d0
0001DC|move.b|d0, $1(a5)
0001E0|cmpi.w|#$3, d0
0001E4|bne.b|$1f0
0001E6|move.l|-$10(a6), $6(a5)
0001EC|bra.w|$126
0001F0|cmpi.w|#$2, -$c(a6)
0001F6|beq.b|$1e6
0001F8|cmpi.w|#$5, -$c(a6)
0001FE|beq.b|$1e6
000200|cmpi.w|#$1, -$c(a6)
000206|bne.w|$126
00020A|move.w|-$10(a6), $6(a5)
000210|bra.w|$126
000214|cmpi.w|#$2b, d7
000218|bne.b|$272
00021A|tst.w|-$a(a6)
00021E|bne.b|$25a
000220|move.w|-$c(a6), d0
000224|move.b|d0, $1(a5)
000228|cmpi.w|#$1, -$c(a6)
00022E|bne.b|$238
000230|move.w|-$10(a6), $6(a5)
000236|bra.b|$266
000238|cmpi.w|#$3, -$c(a6)
00023E|bne.b|$248
000240|move.l|-$10(a6), $6(a5)
000246|bra.b|$266
000248|cmpi.w|#$2, -$c(a6)
00024E|beq.b|$240
000250|cmpi.w|#$5, -$c(a6)
000256|bne.b|$266
000258|bra.b|$240
00025A|tst.w|-$c(a6)
00025E|beq.b|$266
000260|jsr|$3c20.l
000266|move.l|-$8(a6), d0
00026A|add.l|d0, $2(a5)
00026E|bra.w|$126
000272|cmpi.w|#$2d, d7
000276|bne.b|$2c2
000278|tst.w|-$a(a6)
00027C|bne.b|$28c
00027E|tst.w|-$c(a6)
000282|beq.b|$2b6
000284|jsr|$3c20.l
00028A|bra.b|$2b6
00028C|tst.w|-$c(a6)
000290|beq.b|$2b6
000292|cmpi.w|#$3, -$a(a6)
000298|bne.b|$2ac
00029A|cmpi.w|#$3, -$c(a6)
0002A0|bne.b|$2ac
0002A2|move.l|$6(a5), d0
0002A6|cmp.l|-$10(a6), d0
0002AA|beq.b|$2b2
0002AC|jsr|$3c20.l
0002B2|clr.b|$1(a5)
0002B6|move.l|-$8(a6), d0
0002BA|sub.l|d0, $2(a5)
0002BE|bra.w|$126
0002C2|cmpi.w|#$2a, d7
0002C6|bne.b|$2f2
0002C8|tst.w|-$a(a6)
0002CC|bne.b|$2d4
0002CE|tst.w|-$c(a6)
0002D2|beq.b|$2da
0002D4|jsr|$3c34.l
0002DA|pea.l|-$8(a6)
0002DE|move.l|$2(a5), -(a7)
0002E2|jsr|$58d4.l
0002E8|addq.w|#$8, a7
0002EA|move.l|d0, $2(a5)
0002EE|bra.w|$126
0002F2|move.w|d7, -(a7)
0002F4|move.l|#$6512, -(a7)
0002FA|move.l|#$9794, -(a7)
000300|jsr|$4030.l
000306|lea.l|$a(a7), a7
00030A|moveq|#$1, d0
00030C|move.w|d0, -(a7)
00030E|jsr|$4f68.l
000314|addq.w|#$2, a7
000316|bra.w|$126
00031A|move.w|d7, -(a7)
00031C|jsr|$ac2.l
000322|addq.w|#$2, a7
000324|movem.l|-$22(a6), d6-d7/a5
00032A|unlk|a6
00032C|rts|
00032E|link.w|a6, #$fff6
000332|clr.w|-(a7)
000334|pea.l|-$a(a6)
000338|jsr|$110.l
00033E|addq.w|#$6, a7
000340|pea.l|-$a(a6)
000344|jsr|$69a.l
00034A|addq.w|#$4, a7
00034C|move.l|-$8(a6), d0
000350|unlk|a6
000352|rts|
000354|link.w|a6, #$ffd8
000358|movem.l|d7/a5, (a7)
00035C|movea.l|$8(a6), a5
000360|jsr|$a40.l
000366|move.w|d0, d7
000368|cmpi.w|#$5b, d0
00036C|bne.b|$38c
00036E|clr.w|-(a7)
000370|move.l|a5, -(a7)
000372|jsr|$110.l
000378|addq.w|#$6, a7
00037A|jsr|$a40.l
000380|cmpi.w|#$5d, d0
000384|beq.w|$632
000388|bra.w|$62c
00038C|cmpi.w|#$2d, d7
000390|bne.b|$3b8
000392|moveq|#$64, d0
000394|move.w|d0, -(a7)
000396|move.l|a5, -(a7)
000398|jsr|$110.l
00039E|addq.w|#$6, a7
0003A0|move.l|a5, -(a7)
0003A2|jsr|$69a.l
0003A8|addq.w|#$4, a7
0003AA|move.l|$2(a5), d0
0003AE|neg.l|d0
0003B0|move.l|d0, $2(a5)
0003B4|bra.w|$632
0003B8|cmpi.w|#$7e, d7
0003BC|bne.b|$3de
0003BE|moveq|#$64, d0
0003C0|move.w|d0, -(a7)
0003C2|move.l|a5, -(a7)
0003C4|jsr|$110.l
0003CA|addq.w|#$6, a7
0003CC|move.l|a5, -(a7)
0003CE|jsr|$69a.l
0003D4|addq.w|#$4, a7
0003D6|move.l|$2(a5), d0
0003DA|not.l|d0
0003DC|bra.b|$3b0
0003DE|cmpi.w|#$27, d7
0003E2|bne.b|$3f8
0003E4|clr.b|$1(a5)
0003E8|moveq|#$ff, d0
0003EA|move.w|d0, -(a7)
0003EC|jsr|$ad6.l
0003F2|addq.w|#$2, a7
0003F4|ext.l|d0
0003F6|bra.b|$3b0
0003F8|clr.b|$1(a5)
0003FC|clr.l|$2(a5)
000400|clr.w|$6(a5)
000404|cmpi.w|#$7b, d7
000408|bne.b|$422
00040A|move.l|a5, -(a7)
00040C|jsr|$6c0.l
000412|addq.w|#$4, a7
000414|jsr|$a40.l
00041A|cmpi.w|#$7d, d0
00041E|bra.w|$384
000422|movea.w|d7, a0
000424|adda.l|#$648c, a0
00042A|tst.b|(a0)
00042C|bne.w|$550
000430|moveq|#$a, d0
000432|move.w|d0, -$1e(a6)
000436|cmpi.w|#$30, d7
00043A|bne.b|$476
00043C|moveq|#$8, d0
00043E|move.w|d0, -$1e(a6)
000442|movea.l|$9962.l, a0
000448|move.b|(a0), d0
00044A|ext.w|d0
00044C|move.w|d0, d7
00044E|beq.b|$456
000450|addq.l|#$1, $9962.l
000456|cmpi.w|#$78, d7
00045A|bne.b|$476
00045C|moveq|#$10, d0
00045E|move.w|d0, -$1e(a6)
000462|movea.l|$9962.l, a0
000468|move.b|(a0), d0
00046A|ext.w|d0
00046C|move.w|d0, d7
00046E|beq.b|$476
000470|addq.l|#$1, $9962.l
000476|clr.l|-$4(a6)
00047A|move.w|-$1e(a6), -(a7)
00047E|move.w|d7, -(a7)
000480|jsr|$63c.l
000486|addq.w|#$4, a7
000488|move.w|d0, -$20(a6)
00048C|blt.b|$4c8
00048E|pea.l|-$4(a6)
000492|move.w|-$1e(a6), d0
000496|ext.l|d0
000498|move.l|d0, -(a7)
00049A|jsr|$58d4.l
0004A0|addq.w|#$8, a7
0004A2|move.l|d0, -(a7)
0004A4|move.w|-$20(a6), d0
0004A8|ext.l|d0
0004AA|add.l|d0, (a7)
0004AC|move.l|(a7)+, d0
0004AE|move.l|d0, -$4(a6)
0004B2|movea.l|$9962.l, a0
0004B8|move.b|(a0), d0
0004BA|ext.w|d0
0004BC|move.w|d0, d7
0004BE|beq.b|$47a
0004C0|addq.l|#$1, $9962.l
0004C6|bra.b|$47a
0004C8|cmpi.w|#$66, d7
0004CC|beq.b|$4d4
0004CE|cmpi.w|#$62, d7
0004D2|bne.b|$53c
0004D4|cmpi.l|#$a, -$4(a6)
0004DC|bge.b|$52c
0004DE|cmpi.w|#$66, d7
0004E2|bne.b|$4f4
0004E4|move.l|-$4(a6), d1
0004E8|lsl.l|#$4, d1
0004EA|movea.l|d1, a0
0004EC|adda.l|#$9aaa, a0
0004F2|bra.b|$502
0004F4|move.l|-$4(a6), d1
0004F8|lsl.l|#$4, d1
0004FA|movea.l|d1, a0
0004FC|adda.l|#$9aae, a0
000502|move.l|(a0), d0
000504|move.l|d0, -$1c(a6)
000508|tst.l|-$1c(a6)
00050C|beq.b|$52c
00050E|moveq|#$3, d0
000510|move.b|d0, $1(a5)
000514|movea.l|-$1c(a6), a0
000518|move.l|$4(a0), d0
00051C|move.l|d0, $6(a5)
000520|movea.l|-$1c(a6), a0
000524|move.l|$8(a0), d0
000528|bra.w|$3b0
00052C|moveq|#$75, d0
00052E|move.w|d0, -(a7)
000530|jsr|$3b18.l
000536|addq.w|#$2, a7
000538|bra.w|$632
00053C|tst.w|d7
00053E|beq.b|$546
000540|subq.l|#$1, $9962.l
000546|move.l|-$4(a6), $2(a5)
00054C|bra.w|$632
000550|movea.w|d7, a0
000552|adda.l|#$648c, a0
000558|cmpi.b|#$ff, (a0)
00055C|bne.w|$62c
000560|move.w|d7, -(a7)
000562|pea.l|-$14(a6)
000566|jsr|$85e.l
00056C|addq.w|#$6, a7
00056E|move.w|$9946.l, -(a7)
000574|pea.l|-$14(a6)
000578|jsr|$938.l
00057E|addq.w|#$6, a7
000580|move.l|d0, -$18(a6)
000584|beq.b|$5b0
000586|movea.l|-$18(a6), a0
00058A|tst.b|$14(a0)
00058E|bne.b|$5be
000590|movea.l|-$18(a6), a0
000594|move.b|$15(a0), d0
000598|ext.w|d0
00059A|andi.w|#$1, d0
00059E|beq.b|$5b0
0005A0|moveq|#$2, d0
0005A2|move.b|d0, $1(a5)
0005A6|move.l|-$18(a6), $6(a5)
0005AC|bra.w|$632
0005B0|pea.l|-$14(a6)
0005B4|jsr|$3ba6.l
0005BA|addq.w|#$4, a7
0005BC|bra.b|$632
0005BE|movea.l|-$18(a6), a0
0005C2|move.w|$16(a0), d0
0005C6|move.b|d0, $1(a5)
0005CA|movea.l|-$18(a6), a0
0005CE|move.l|$18(a0), d0
0005D2|move.l|d0, $2(a5)
0005D6|movea.l|-$18(a6), a0
0005DA|move.w|$16(a0), d0
0005DE|cmpi.w|#$1, d0
0005E2|bne.b|$5f2
0005E4|movea.l|-$18(a6), a0
0005E8|move.w|$20(a0), d0
0005EC|move.w|d0, $6(a5)
0005F0|bra.b|$632
0005F2|movea.l|-$18(a6), a0
0005F6|move.w|$16(a0), d0
0005FA|cmpi.w|#$3, d0
0005FE|bne.b|$60e
000600|movea.l|-$18(a6), a0
000604|move.l|$20(a0), d0
000608|move.l|d0, $6(a5)
00060C|bra.b|$632
00060E|movea.l|-$18(a6), a0
000612|move.w|$16(a0), d0
000616|cmpi.w|#$2, d0
00061A|beq.b|$600
00061C|movea.l|-$18(a6), a0
000620|move.w|$16(a0), d0
000624|cmpi.w|#$5, d0
000628|bne.b|$632
00062A|bra.b|$600
00062C|jsr|$3c48.l
000632|movem.l|-$28(a6), d7/a5
000638|unlk|a6
00063A|rts|
00063C|link.w|a6, #$fff8
000640|movem.l|d6-d7, (a7)
000644|move.w|$8(a6), d7
000648|move.w|$a(a6), d6
00064C|cmpi.w|#$10, d6
000650|bne.b|$67a
000652|cmpi.w|#$41, d7
000656|blt.b|$666
000658|cmpi.w|#$46, d7
00065C|bgt.b|$666
00065E|move.w|d7, d0
000660|subi.w|#$37, d0
000664|bra.b|$690
000666|cmpi.w|#$61, d7
00066A|blt.b|$67a
00066C|cmpi.w|#$66, d7
000670|bgt.b|$67a
000672|move.w|d7, d0
000674|subi.w|#$57, d0
000678|bra.b|$690
00067A|cmpi.w|#$30, d7
00067E|blt.b|$68e
000680|cmpi.w|#$39, d7
000684|bgt.b|$68e
000686|move.w|d7, d0
000688|subi.w|#$30, d0
00068C|bra.b|$690
00068E|moveq|#$ff, d0
000690|movem.l|-$8(a6), d6-d7
000696|unlk|a6
000698|rts|
00069A|link.w|a6, #$fffc
00069E|movem.l|a5, (a7)
0006A2|movea.l|$8(a6), a5
0006A6|tst.b|$1(a5)
0006AA|beq.b|$6b6
0006AC|jsr|$3c20.l
0006B2|clr.b|$1(a5)
0006B6|movem.l|-$4(a6), a5
0006BC|unlk|a6
0006BE|rts|
0006C0|link.w|a6, #$ffea
0006C4|movem.l|d5-d7/a5, (a7)
0006C8|movea.l|$8(a6), a5
0006CC|clr.w|d7
0006CE|jsr|$7f0.l
0006D4|move.w|d0, d6
0006D6|bge.b|$6e2
0006D8|jsr|$3c34.l
0006DE|bra.w|$796
0006E2|jsr|$a40.l
0006E8|move.b|d0, -$6(a6)
0006EC|cmpi.w|#$2c, d0
0006F0|bne.b|$754
0006F2|clr.w|-$4(a6)
0006F6|jsr|$7f0.l
0006FC|move.w|d0, d5
0006FE|blt.b|$6d8
000700|tst.w|-$4(a6)
000704|beq.b|$73a
000706|cmp.w|d6, d5
000708|bge.b|$70e
00070A|moveq|#$1, d0
00070C|bra.b|$710
00070E|clr.w|d0
000710|move.w|d0, -$2(a6)
000714|tst.w|-$2(a6)
000718|beq.b|$72a
00071A|cmp.w|d6, d5
00071C|bge.b|$740
00071E|move.w|d6, d0
000720|subq.w|#$1, d6
000722|moveq|#$1, d1
000724|lsl.w|d0, d1
000726|or.w|d1, d7
000728|bra.b|$71a
00072A|cmp.w|d6, d5
00072C|ble.b|$740
00072E|move.w|d6, d0
000730|addq.w|#$1, d6
000732|moveq|#$1, d1
000734|lsl.w|d0, d1
000736|or.w|d1, d7
000738|bra.b|$72a
00073A|moveq|#$1, d1
00073C|lsl.w|d6, d1
00073E|or.w|d1, d7
000740|move.w|d5, d6
000742|jsr|$a40.l
000748|move.b|d0, -$6(a6)
00074C|cmpi.w|#$2c, d0
000750|bne.b|$76a
000752|bra.b|$6f2
000754|cmpi.b|#$2d, -$6(a6)
00075A|bne.b|$764
00075C|moveq|#$1, d0
00075E|move.w|d0, -$4(a6)
000762|bra.b|$6f6
000764|clr.w|-$2(a6)
000768|bra.b|$772
00076A|cmpi.b|#$2d, -$6(a6)
000770|beq.b|$75c
000772|move.b|-$6(a6), d0
000776|ext.w|d0
000778|move.w|d0, -(a7)
00077A|jsr|$ac2.l
000780|addq.w|#$2, a7
000782|moveq|#$1, d1
000784|lsl.w|d6, d1
000786|or.w|d1, d7
000788|clr.l|d0
00078A|move.w|d7, d0
00078C|move.l|d0, $2(a5)
000790|moveq|#$1, d0
000792|move.w|d0, $6(a5)
000796|movem.l|-$16(a6), d5-d7/a5
00079C|unlk|a6
00079E|rts|
0007A0|link.w|a6, #$ffea
0007A4|movem.l|d4-d7/a5, (a7)
0007A8|movea.l|$8(a6), a5
0007AC|move.w|#$8000, d7
0007B0|clr.w|d5
0007B2|moveq|#$1, d4
0007B4|tst.w|$6(a5)
0007B8|beq.b|$7e6
0007BA|move.w|$4(a5), d0
0007BE|move.w|d0, d6
0007C0|clr.w|-$2(a6)
0007C4|cmpi.w|#$10, -$2(a6)
0007CA|bge.b|$7de
0007CC|move.w|d6, d0
0007CE|and.w|d4, d0
0007D0|beq.b|$7d4
0007D2|or.w|d7, d5
0007D4|lsr.w|#$1, d7
0007D6|lsl.w|#$1, d4
0007D8|addq.w|#$1, -$2(a6)
0007DC|bra.b|$7c4
0007DE|clr.l|d0
0007E0|move.w|d5, d0
0007E2|move.l|d0, $2(a5)
0007E6|movem.l|-$16(a6), d4-d7/a5
0007EC|unlk|a6
0007EE|rts|
0007F0|link.w|a6, #$fff8
0007F4|movem.l|d6-d7, (a7)
0007F8|jsr|$a40.l
0007FE|move.w|d0, d6
000800|cmpi.w|#$64, d0
000804|bne.b|$83e
000806|clr.w|d7
000808|jsr|$a40.l
00080E|move.w|d0, d6
000810|cmpi.w|#$30, d0
000814|bcs.b|$81c
000816|cmpi.w|#$37, d6
00081A|bls.b|$834
00081C|move.w|d6, -(a7)
00081E|jsr|$ac2.l
000824|addq.w|#$2, a7
000826|move.w|d6, -(a7)
000828|jsr|$ac2.l
00082E|addq.w|#$2, a7
000830|moveq|#$fe, d0
000832|bra.b|$854
000834|move.w|d6, d0
000836|add.w|d7, d0
000838|addi.w|#$ffd0, d0
00083C|bra.b|$854
00083E|cmpi.w|#$61, d6
000842|bne.b|$848
000844|moveq|#$8, d7
000846|bra.b|$808
000848|move.w|d6, -(a7)
00084A|jsr|$ac2.l
000850|addq.w|#$2, a7
000852|moveq|#$ff, d0
000854|movem.l|-$8(a6), d6-d7
00085A|unlk|a6
00085C|rts|
00085E|link.w|a6, #$fff4
000862|movem.l|d7/a4-a5, (a7)
000866|move.w|$c(a6), d7
00086A|tst.w|d7
00086C|bge.b|$8a0
00086E|movea.l|$9962.l, a0
000874|move.b|(a0), d0
000876|ext.w|d0
000878|move.w|d0, d7
00087A|beq.b|$882
00087C|addq.l|#$1, $9962.l
000882|cmpi.w|#$20, d7
000886|beq.b|$86e
000888|cmpi.w|#$9, d7
00088C|beq.b|$86e
00088E|movea.w|d7, a0
000890|adda.l|#$648c, a0
000896|tst.b|(a0)
000898|blt.b|$8a0
00089A|jsr|$3c48.l
0008A0|movea.l|$8(a6), a4
0008A4|lea.l|$10(a4), a5
0008A8|cmpa.l|a5, a4
0008AA|bcc.b|$8ae
0008AC|move.b|d7, (a4)+
0008AE|movea.l|$9962.l, a0
0008B4|move.b|(a0), d0
0008B6|ext.w|d0
0008B8|move.w|d0, d7
0008BA|beq.b|$8c2
0008BC|addq.l|#$1, $9962.l
0008C2|movea.w|d7, a0
0008C4|adda.l|#$648c, a0
0008CA|tst.b|(a0)
0008CC|ble.b|$8a8
0008CE|tst.w|d7
0008D0|beq.b|$8d8
0008D2|subq.l|#$1, $9962.l
0008D8|cmpa.l|a5, a4
0008DA|bcc.b|$8e0
0008DC|clr.b|(a4)+
0008DE|bra.b|$8d8
0008E0|movem.l|-$c(a6), d7/a4-a5
0008E6|unlk|a6
0008E8|rts|
0008EA|link.w|a6, #$fff8
0008EE|movem.l|d7/a5, (a7)
0008F2|movea.l|#$9966, a5
0008F8|move.l|$6488.l, -(a7)
0008FE|jsr|$44d0.l
000904|addq.w|#$4, a7
000906|move.w|d0, d7
000908|cmpi.w|#$ffff, d0
00090C|beq.b|$920
00090E|cmpi.w|#$a, d7
000912|beq.b|$920
000914|cmpa.l|#$99e5, a5
00091A|bcc.b|$8f8
00091C|move.b|d7, (a5)+
00091E|bra.b|$8f8
000920|clr.b|(a5)
000922|cmpi.w|#$ffff, d7
000926|beq.b|$92c
000928|moveq|#$1, d0
00092A|bra.b|$92e
00092C|clr.w|d0
00092E|movem.l|-$8(a6), d7/a5
000934|unlk|a6
000936|rts|
000938|link.w|a6, #$fff2
00093C|movem.l|d7/a4-a5, (a7)
000940|clr.w|-$2(a6)
000944|moveq|#$10, d7
000946|movea.l|$8(a6), a4
00094A|move.b|(a4)+, d0
00094C|ext.w|d0
00094E|add.w|d0, -$2(a6)
000952|subq.w|#$1, d7
000954|bne.b|$94a
000956|move.w|-$2(a6), d0
00095A|andi.w|#$3f, d0
00095E|ext.l|d0
000960|lsl.l|#$2, d0
000962|movea.l|d0, a0
000964|adda.l|#$9b4a, a0
00096A|move.l|(a0), d1
00096C|movea.l|d1, a5
00096E|move.l|a5, d0
000970|beq.b|$996
000972|move.w|$1e(a5), d0
000976|cmp.w|-$2(a6), d0
00097A|bne.b|$990
00097C|pea.l|$4(a5)
000980|move.l|$8(a6), -(a7)
000984|jsr|$a0e.l
00098A|addq.w|#$8, a7
00098C|tst.w|d0
00098E|bne.b|$a02
000990|movea.l|(a5), a5
000992|move.l|a5, d0
000994|bne.b|$972
000996|tst.w|$c(a6)
00099A|bne.b|$9a0
00099C|clr.l|d0
00099E|bra.b|$a04
0009A0|moveq|#$24, d0
0009A2|move.w|d0, -(a7)
0009A4|jsr|$3d70.l
0009AA|addq.w|#$2, a7
0009AC|movea.l|d0, a5
0009AE|move.w|-$2(a6), $1e(a5)
0009B4|andi.w|#$3f, -$2(a6)
0009BA|move.w|-$2(a6), d1
0009BE|ext.l|d1
0009C0|lsl.l|#$2, d1
0009C2|movea.l|d1, a0
0009C4|adda.l|#$9b4a, a0
0009CA|move.l|(a0), d0
0009CC|move.l|d0, (a5)
0009CE|move.w|-$2(a6), d0
0009D2|ext.l|d0
0009D4|lsl.l|#$2, d0
0009D6|movea.l|d0, a0
0009D8|adda.l|#$9b4a, a0
0009DE|move.l|a5, (a0)
0009E0|clr.b|$14(a5)
0009E4|clr.w|$16(a5)
0009E8|moveq|#$10, d0
0009EA|move.b|d0, $15(a5)
0009EE|clr.l|$18(a5)
0009F2|move.l|$8(a6), -(a7)
0009F6|pea.l|$4(a5)
0009FA|jsr|$3db6.l
000A00|addq.w|#$8, a7
000A02|move.l|a5, d0
000A04|movem.l|-$e(a6), d7/a4-a5
000A0A|unlk|a6
000A0C|rts|
000A0E|link.w|a6, #$fff4
000A12|movem.l|d7/a4-a5, (a7)
000A16|movea.l|$8(a6), a5
000A1A|movea.l|$c(a6), a4
000A1E|moveq|#$10, d7
000A20|move.b|(a4)+, d1
000A22|ext.w|d1
000A24|move.b|(a5)+, d0
000A26|ext.w|d0
000A28|cmp.w|d1, d0
000A2A|beq.b|$a30
000A2C|clr.w|d0
000A2E|bra.b|$a36
000A30|subq.w|#$1, d7
000A32|bne.b|$a20
000A34|moveq|#$1, d0
000A36|movem.l|-$c(a6), d7/a4-a5
000A3C|unlk|a6
000A3E|rts|
000A40|link.w|a6, #$fffc
000A44|movem.l|d7, (a7)
000A48|movea.l|$9962.l, a0
000A4E|move.b|(a0), d0
000A50|ext.w|d0
000A52|move.w|d0, d7
000A54|beq.b|$a5c
000A56|addq.l|#$1, $9962.l
000A5C|cmpi.w|#$20, d7
000A60|beq.b|$a48
000A62|cmpi.w|#$9, d7
000A66|beq.b|$a48
000A68|move.w|d7, d0
000A6A|movem.l|-$4(a6), d7
000A70|unlk|a6
000A72|rts|
000A74|link.w|a6, #$fffc
000A78|movem.l|d7, (a7)
000A7C|movea.l|$9962.l, a0
000A82|move.b|(a0), d0
000A84|ext.w|d0
000A86|move.w|d0, d7
000A88|beq.b|$a90
000A8A|addq.l|#$1, $9962.l
000A90|move.w|d7, d0
000A92|movem.l|-$4(a6), d7
000A98|unlk|a6
000A9A|rts|
000A9C|link.w|a6, #$0
000AA0|movea.l|$9962.l, a0
000AA6|move.b|(a0), d1
000AA8|ext.w|d1
000AAA|move.w|$8(a6), d0
000AAE|cmp.w|d1, d0
000AB0|bne.b|$abc
000AB2|addq.l|#$1, $9962.l
000AB8|moveq|#$1, d0
000ABA|bra.b|$abe
000ABC|clr.w|d0
000ABE|unlk|a6
000AC0|rts|
000AC2|link.w|a6, #$0
000AC6|tst.w|$8(a6)
000ACA|beq.b|$ad2
000ACC|subq.l|#$1, $9962.l
000AD2|unlk|a6
000AD4|rts|
000AD6|link.w|a6, #$fff4
000ADA|movem.l|d5-d7, (a7)
000ADE|jsr|$a74.l
000AE4|move.w|d0, d7
000AE6|bne.b|$aee
000AE8|jsr|$3c48.l
000AEE|cmp.w|$8(a6), d7
000AF2|bne.b|$af8
000AF4|moveq|#$ff, d0
000AF6|bra.b|$b76
000AF8|cmpi.w|#$5c, d7
000AFC|bne.b|$b74
000AFE|jsr|$a74.l
000B04|move.w|d0, d7
000B06|move.w|d7, d0
000B08|movea.l|#$6274, a0
000B0E|move.w|#$d, d1
000B12|bra.b|$b16
000B14|addq.w|#$4, a0
000B16|cmp.w|(a0)+, d0
000B18|dbeq|d1, $b14
000B1C|movea.l|(a0), a0
000B1E|jmp|(a0)
000B20|bra.b|$b74
000B22|moveq|#$8, d7
000B24|bra.b|$b74
000B26|moveq|#$c, d7
000B28|bra.b|$b74
000B2A|moveq|#$a, d7
000B2C|bra.b|$b74
000B2E|moveq|#$d, d7
000B30|bra.b|$b74
000B32|moveq|#$9, d7
000B34|bra.b|$b74
000B36|clr.w|d6
000B38|clr.w|d5
000B3A|addq.w|#$1, d6
000B3C|move.w|d6, d0
000B3E|cmpi.w|#$3, d0
000B42|bgt.b|$b68
000B44|cmpi.w|#$30, d7
000B48|blt.b|$b68
000B4A|cmpi.w|#$37, d7
000B4E|bgt.b|$b68
000B50|move.w|d5, d1
000B52|lsl.w|#$3, d1
000B54|move.w|d7, d0
000B56|add.w|d1, d0
000B58|subi.w|#$30, d0
000B5C|move.w|d0, d5
000B5E|jsr|$a74.l
000B64|move.w|d0, d7
000B66|bra.b|$b3a
000B68|move.w|d7, -(a7)
000B6A|jsr|$ac2.l
000B70|addq.w|#$2, a7
000B72|move.w|d5, d7
000B74|move.w|d7, d0
000B76|movem.l|-$c(a6), d5-d7
000B7C|unlk|a6
000B7E|rts|
000B80|link.w|a6, #$fffc
000B84|movem.l|d7, (a7)
000B88|jsr|$a40.l
000B8E|move.w|d0, d7
000B90|move.w|d7, -(a7)
000B92|jsr|$ac2.l
000B98|addq.w|#$2, a7
000B9A|tst.w|d7
000B9C|beq.b|$baa
000B9E|cmpi.w|#$2f, d7
000BA2|beq.b|$baa
000BA4|cmpi.w|#$3b, d7
000BA8|bne.b|$bae
000BAA|clr.w|d0
000BAC|bra.b|$bb0
000BAE|moveq|#$1, d0
000BB0|movem.l|-$4(a6), d7
000BB6|unlk|a6
000BB8|rts|
000BBA|link.w|a6, #$fff8
000BBE|movem.l|d7/a5, (a7)
000BC2|tst.w|$9942.l
000BC8|beq.w|$cf8
000BCC|tst.w|$9952.l
000BD2|beq.w|$cf8
000BD6|jsr|$d94.l
000BDC|cmpi.l|#$9962, $9954.l
000BE6|bcc.b|$bfa
000BE8|movea.l|$9954.l, a0
000BEE|addq.l|#$1, $9954.l
000BF4|moveq|#$20, d0
000BF6|move.b|d0, (a0)
000BF8|bra.b|$bdc
000BFA|move.l|#$9958, -(a7)
000C00|move.l|#$6532, -(a7)
000C06|jsr|$4016.l
000C0C|addq.w|#$8, a7
000C0E|cmpi.w|#$1, $9952.l
000C16|bne.b|$c3e
000C18|move.l|#$9966, -(a7)
000C1E|move.w|$992c.l, -(a7)
000C24|move.l|#$6545, -(a7)
000C2A|move.l|#$6538, -(a7)
000C30|jsr|$4016.l
000C36|lea.l|$e(a7), a7
000C3A|bra.w|$cf8
000C3E|move.l|$994a.l, -(a7)
000C44|move.l|#$6546, -(a7)
000C4A|jsr|$4016.l
000C50|addq.w|#$8, a7
000C52|cmpi.w|#$2, $9952.l
000C5A|bne.b|$c76
000C5C|move.l|#$9966, -(a7)
000C62|move.w|$992c.l, -(a7)
000C68|move.l|#$655b, -(a7)
000C6E|move.l|#$654e, -(a7)
000C74|bra.b|$c30
000C76|movea.l|#$99ea, a5
000C7C|move.l|$99e6.l, d0
000C82|subi.l|#$99ea, d0
000C88|move.w|d0, d7
000C8A|moveq|#$1, d0
000C8C|move.w|d0, -(a7)
000C8E|move.w|d7, -(a7)
000C90|move.l|a5, -(a7)
000C92|jsr|$d02.l
000C98|addq.w|#$8, a7
000C9A|move.l|#$9966, -(a7)
000CA0|move.w|$992c.l, -(a7)
000CA6|move.l|#$655c, -(a7)
000CAC|jsr|$4016.l
000CB2|lea.l|$a(a7), a7
000CB6|subq.w|#$8, d7
000CB8|ble.b|$cf8
000CBA|addq.l|#$8, a5
000CBC|jsr|$d94.l
000CC2|move.l|#$656a, -(a7)
000CC8|move.l|#$6565, -(a7)
000CCE|jsr|$4016.l
000CD4|addq.w|#$8, a7
000CD6|clr.w|-(a7)
000CD8|move.w|d7, -(a7)
000CDA|move.l|a5, -(a7)
000CDC|jsr|$d02.l
000CE2|addq.w|#$8, a7
000CE4|move.l|#$977a, -(a7)
000CEA|moveq|#$a, d0
000CEC|move.w|d0, -(a7)
000CEE|jsr|$4516.l
000CF4|addq.w|#$6, a7
000CF6|bra.b|$cb6
000CF8|movem.l|-$8(a6), d7/a5
000CFE|unlk|a6
000D00|rts|
000D02|link.w|a6, #$fff0
000D06|movem.l|d5-d7/a5, (a7)
000D0A|movea.l|$8(a6), a5
000D0E|move.w|$c(a6), d7
000D12|cmpi.w|#$8, d7
000D16|ble.b|$d1a
000D18|moveq|#$8, d7
000D1A|clr.w|d5
000D1C|cmp.w|d5, d7
000D1E|ble.b|$d6c
000D20|move.b|(a5)+, d0
000D22|ext.w|d0
000D24|andi.w|#$ff, d0
000D28|move.w|d0, d6
000D2A|cmpi.w|#$3, $9952.l
000D32|bne.b|$d46
000D34|move.w|d6, -(a7)
000D36|move.l|#$656b, -(a7)
000D3C|jsr|$4016.l
000D42|addq.w|#$6, a7
000D44|bra.b|$d68
000D46|move.b|(a5)+, d1
000D48|ext.w|d1
000D4A|andi.w|#$ff, d1
000D4E|move.w|d6, d0
000D50|lsl.w|#$8, d0
000D52|or.w|d1, d0
000D54|move.w|d0, d6
000D56|move.w|d6, -(a7)
000D58|move.l|#$6571, -(a7)
000D5E|jsr|$4016.l
000D64|addq.w|#$6, a7
000D66|addq.w|#$1, d5
000D68|addq.w|#$1, d5
000D6A|bra.b|$d1c
000D6C|tst.w|$e(a6)
000D70|beq.b|$d8a
000D72|cmpi.w|#$8, d5
000D76|bge.b|$d8a
000D78|move.l|#$6578, -(a7)
000D7E|jsr|$4016.l
000D84|addq.w|#$4, a7
000D86|addq.w|#$1, d5
000D88|bra.b|$d72
000D8A|movem.l|-$10(a6), d5-d7/a5
000D90|unlk|a6
000D92|rts|
000D94|link.w|a6, #$0
000D98|move.w|$993e.l, d0
000D9E|addq.w|#$1, $993e.l
000DA4|cmpi.w|#$3c, d0
000DA8|blt.b|$e04
000DAA|tst.w|$993c.l
000DB0|beq.b|$dc4
000DB2|move.l|#$977a, -(a7)
000DB8|moveq|#$c, d0
000DBA|move.w|d0, -(a7)
000DBC|jsr|$4516.l
000DC2|addq.w|#$6, a7
000DC4|addq.w|#$1, $993c.l
000DCA|move.w|$993c.l, d0
000DD0|move.w|d0, -(a7)
000DD2|move.l|#$659e, -(a7)
000DD8|move.l|#$657c, -(a7)
000DDE|jsr|$4016.l
000DE4|lea.l|$a(a7), a7
000DE8|move.l|#$9a6a, -(a7)
000DEE|move.l|#$65af, -(a7)
000DF4|jsr|$4016.l
000DFA|addq.w|#$8, a7
000DFC|moveq|#$4, d0
000DFE|move.w|d0, $993e.l
000E04|unlk|a6
000E06|rts|
000E08|link.w|a6, #$ffdc
000E0C|movem.l|d5-d7, (a7)
000E10|movea.l|$8(a6), a0
000E14|move.w|$1a(a0), d0
000E18|move.w|d0, d7
000E1A|movea.l|$8(a6), a0
000E1E|move.b|$14(a0), d0
000E22|ext.w|d0
000E24|subi.w|#$33, d0
000E28|cmpi.w|#$20, d0
000E2C|bhi.w|$1aa0
000E30|lsl.w|#$2, d0
000E32|movea.w|d0, a0
000E34|adda.l|#$62c8, a0
000E3A|movea.l|(a0), a0
000E3C|jmp|(a0)
000E3E|bra.w|$1aac
000E42|move.l|$66e2.l, d0
000E48|andi.l|#$1, d0
000E4E|beq.b|$e62
000E50|tst.w|$992e.l
000E56|bne.b|$e84
000E58|clr.w|-(a7)
000E5A|jsr|$2d5a.l
000E60|addq.w|#$2, a7
000E62|moveq|#$2, d0
000E64|move.w|d0, $9952.l
000E6A|bra.w|$1aac
000E6E|move.l|$66e2.l, d0
000E74|andi.l|#$1, d0
000E7A|bne.b|$e62
000E7C|tst.w|$992e.l
000E82|beq.b|$e58
000E84|addq.l|#$1, $66e2.l
000E8A|bra.b|$e62
000E8C|jsr|$a40.l
000E92|move.w|d0, -$4(a6)
000E96|cmpi.w|#$24, d0
000E9A|beq.b|$ea8
000E9C|move.w|-$4(a6), -(a7)
000EA0|jsr|$ac2.l
000EA6|addq.w|#$2, a7
000EA8|clr.w|-(a7)
000EAA|pea.l|-$e(a6)
000EAE|jsr|$110.l
000EB4|addq.w|#$6, a7
000EB6|clr.w|-(a7)
000EB8|pea.l|-$e(a6)
000EBC|jsr|$335c.l
000EC2|addq.w|#$6, a7
000EC4|jsr|$a40.l
000ECA|move.w|d0, -$4(a6)
000ECE|cmpi.w|#$2c, d0
000ED2|beq.b|$e8c
000ED4|move.w|-$4(a6), -(a7)
000ED8|jsr|$ac2.l
000EDE|addq.w|#$2, a7
000EE0|moveq|#$4, d0
000EE2|bra.b|$e64
000EE4|pea.l|-$e(a6)
000EE8|jsr|$1ab6.l
000EEE|addq.w|#$4, a7
000EF0|move.w|d0, d6
000EF2|moveq|#$2c, d0
000EF4|move.w|d0, -(a7)
000EF6|jsr|$1d28.l
000EFC|addq.w|#$2, a7
000EFE|movea.w|d6, a0
000F00|adda.l|#$668a, a0
000F06|clr.w|d0
000F08|move.b|(a0), d0
000F0A|andi.w|#$1, d0
000F0E|beq.b|$f1e
000F10|clr.w|-(a7)
000F12|jsr|$1c6e.l
000F18|addq.w|#$2, a7
000F1A|move.w|d0, d5
000F1C|bra.b|$f6a
000F1E|movea.w|d6, a0
000F20|adda.l|#$668a, a0
000F26|clr.w|d0
000F28|move.b|(a0), d0
000F2A|andi.w|#$8, d0
000F2E|beq.b|$f64
000F30|ori.w|#$8, d7
000F34|pea.l|-$18(a6)
000F38|jsr|$1ab6.l
000F3E|addq.w|#$4, a7
000F40|move.w|d0, d5
000F42|movea.w|d5, a0
000F44|adda.l|#$668a, a0
000F4A|clr.w|d0
000F4C|move.b|(a0), d0
000F4E|andi.w|#$8, d0
000F52|bne.b|$f5a
000F54|jsr|$3c34.l
000F5A|andi.w|#$7, d6
000F5E|andi.w|#$7, d5
000F62|bra.b|$f6a
000F64|jsr|$3c34.l
000F6A|move.w|d5, d0
000F6C|lsl.w|#$8, d0
000F6E|lsl.w|#$1, d0
000F70|move.w|d6, d1
000F72|or.w|d0, d1
000F74|or.w|d1, d7
000F76|move.w|d7, -(a7)
000F78|jsr|$2dc6.l
000F7E|bra.w|$1aaa
000F82|pea.l|-$e(a6)
000F86|jsr|$1ab6.l
000F8C|addq.w|#$4, a7
000F8E|move.w|d0, d6
000F90|moveq|#$2c, d0
000F92|move.w|d0, -(a7)
000F94|jsr|$1d28.l
000F9A|addq.w|#$2, a7
000F9C|pea.l|-$18(a6)
000FA0|jsr|$1ab6.l
000FA6|addq.w|#$4, a7
000FA8|move.w|d0, d5
000FAA|move.w|d7, d0
000FAC|andi.w|#$c0, d0
000FB0|bne.b|$fdc
000FB2|movea.w|d6, a0
000FB4|adda.l|#$668a, a0
000FBA|clr.w|d0
000FBC|move.b|(a0), d0
000FBE|andi.w|#$2, d0
000FC2|bne.b|$fd6
000FC4|movea.w|d5, a0
000FC6|adda.l|#$668a, a0
000FCC|clr.w|d0
000FCE|move.b|(a0), d0
000FD0|andi.w|#$2, d0
000FD4|beq.b|$fdc
000FD6|jsr|$3c34.l
000FDC|movea.w|d5, a0
000FDE|adda.l|#$668a, a0
000FE4|clr.w|d0
000FE6|move.b|(a0), d0
000FE8|andi.w|#$1, d0
000FEC|bne.b|$1030
000FEE|movea.w|d6, a0
000FF0|adda.l|#$668a, a0
000FF6|clr.w|d0
000FF8|move.b|(a0), d0
000FFA|andi.w|#$1, d0
000FFE|beq.b|$100c
001000|cmpi.w|#$f, d5
001004|ble.b|$100c
001006|cmpi.w|#$3a, d5
00100A|blt.b|$1012
00100C|jsr|$3c34.l
001012|move.w|d6, d1
001014|lsl.w|#$8, d1
001016|lsl.w|#$1, d1
001018|ori.w|#$100, d1
00101C|or.w|d1, d7
00101E|pea.l|-$18(a6)
001022|move.w|d7, -(a7)
001024|jsr|$1dd8.l
00102A|addq.w|#$6, a7
00102C|bra.w|$1aac
001030|move.w|d5, d1
001032|lsl.w|#$8, d1
001034|lsl.w|#$1, d1
001036|or.w|d1, d7
001038|pea.l|-$e(a6)
00103C|move.w|d7, -(a7)
00103E|jsr|$1e7a.l
001044|bra.b|$102a
001046|pea.l|-$e(a6)
00104A|jsr|$1ab6.l
001050|addq.w|#$4, a7
001052|move.w|d0, d6
001054|moveq|#$2c, d0
001056|move.w|d0, -(a7)
001058|jsr|$1d28.l
00105E|addq.w|#$2, a7
001060|cmpi.w|#$3d, d6
001064|bne.b|$10b2
001066|move.w|d7, d0
001068|andi.w|#$d000, d0
00106C|cmpi.w|#$d000, d0
001070|bne.b|$107c
001072|jsr|$3c34.l
001078|bra.w|$1aac
00107C|pea.l|-$18(a6)
001080|jsr|$1ab6.l
001086|addq.w|#$4, a7
001088|move.w|d0, d5
00108A|movea.w|d5, a0
00108C|adda.l|#$668a, a0
001092|clr.w|d0
001094|move.b|(a0), d0
001096|andi.w|#$2, d0
00109A|bne.b|$10a2
00109C|jsr|$3c34.l
0010A2|move.w|d5, d0
0010A4|andi.w|#$7, d0
0010A8|ori.w|#$4e68, d0
0010AC|move.w|d0, d7
0010AE|bra.w|$f76
0010B2|moveq|#$1, d0
0010B4|move.w|d0, -(a7)
0010B6|jsr|$1c6e.l
0010BC|addq.w|#$2, a7
0010BE|move.w|d0, d1
0010C0|andi.w|#$7, d1
0010C4|lsl.w|#$8, d1
0010C6|lsl.w|#$1, d1
0010C8|or.w|d1, d7
0010CA|pea.l|-$e(a6)
0010CE|move.w|d7, -(a7)
0010D0|jsr|$1e10.l
0010D6|bra.w|$102a
0010DA|pea.l|-$e(a6)
0010DE|jsr|$1ab6.l
0010E4|addq.w|#$4, a7
0010E6|move.w|d0, d6
0010E8|moveq|#$2c, d0
0010EA|move.w|d0, -(a7)
0010EC|jsr|$1d28.l
0010F2|addq.w|#$2, a7
0010F4|pea.l|-$18(a6)
0010F8|jsr|$1ab6.l
0010FE|addq.w|#$4, a7
001100|move.w|d0, d5
001102|cmpi.w|#$3c, d6
001106|bne.b|$111a
001108|movea.w|d5, a0
00110A|adda.l|#$668a, a0
001110|clr.w|d0
001112|move.b|(a0), d0
001114|andi.w|#$80, d0
001118|bne.b|$1120
00111A|jsr|$3c34.l
001120|pea.l|-$18(a6)
001124|pea.l|-$e(a6)
001128|move.w|d7, -(a7)
00112A|jsr|$1ede.l
001130|lea.l|$a(a7), a7
001134|bra.w|$1aac
001138|pea.l|-$e(a6)
00113C|jsr|$1ab6.l
001142|addq.w|#$4, a7
001144|move.w|d0, d6
001146|moveq|#$2c, d0
001148|move.w|d0, -(a7)
00114A|jsr|$1d28.l
001150|addq.w|#$2, a7
001152|pea.l|-$18(a6)
001156|jsr|$1ab6.l
00115C|addq.w|#$4, a7
00115E|move.w|d0, d5
001160|move.w|d7, d0
001162|andi.w|#$c0, d0
001166|bne.b|$1192
001168|movea.w|d6, a0
00116A|adda.l|#$668a, a0
001170|clr.w|d0
001172|move.b|(a0), d0
001174|andi.w|#$2, d0
001178|bne.b|$118c
00117A|movea.w|d5, a0
00117C|adda.l|#$668a, a0
001182|clr.w|d0
001184|move.b|(a0), d0
001186|andi.w|#$2, d0
00118A|beq.b|$1192
00118C|jsr|$3c34.l
001192|cmpi.w|#$3c, d6
001196|bne.b|$11be
001198|movea.w|d5, a0
00119A|adda.l|#$668a, a0
0011A0|clr.w|d0
0011A2|move.b|(a0), d0
0011A4|andi.w|#$20, d0
0011A8|beq.b|$11be
0011AA|cmpi.l|#$1, -$c(a6)
0011B2|blt.b|$11be
0011B4|cmpi.l|#$8, -$c(a6)
0011BC|ble.b|$11c4
0011BE|jsr|$3c34.l
0011C4|move.w|-$a(a6), d1
0011C8|andi.w|#$7, d1
0011CC|lsl.w|#$8, d1
0011CE|lsl.w|#$1, d1
0011D0|bra.w|$101c
0011D4|pea.l|-$e(a6)
0011D8|jsr|$1ab6.l
0011DE|addq.w|#$4, a7
0011E0|move.w|d0, d6
0011E2|moveq|#$2c, d0
0011E4|move.w|d0, -(a7)
0011E6|jsr|$1d28.l
0011EC|addq.w|#$2, a7
0011EE|pea.l|-$18(a6)
0011F2|jsr|$1ab6.l
0011F8|addq.w|#$4, a7
0011FA|move.w|d0, d5
0011FC|movea.w|d5, a0
0011FE|adda.l|#$668a, a0
001204|clr.w|d0
001206|move.b|(a0), d0
001208|andi.w|#$1, d0
00120C|beq.w|$fee
001210|movea.w|d6, a0
001212|adda.l|#$668a, a0
001218|clr.w|d0
00121A|move.b|(a0), d0
00121C|andi.w|#$10, d0
001220|bne.w|$1030
001224|jsr|$3c34.l
00122A|bra.w|$1030
00122E|pea.l|-$e(a6)
001232|jsr|$1ab6.l
001238|addq.w|#$4, a7
00123A|move.w|d0, d6
00123C|moveq|#$2c, d0
00123E|move.w|d0, -(a7)
001240|jsr|$1d28.l
001246|addq.w|#$2, a7
001248|pea.l|-$18(a6)
00124C|jsr|$1ab6.l
001252|addq.w|#$4, a7
001254|move.w|d0, d5
001256|cmpi.w|#$3c, d6
00125A|bne.w|$111a
00125E|movea.w|d5, a0
001260|adda.l|#$668a, a0
001266|clr.w|d0
001268|move.b|(a0), d0
00126A|andi.w|#$80, d0
00126E|bne.w|$1120
001272|cmpi.w|#$3f, d5
001276|beq.w|$1120
00127A|bra.w|$111a
00127E|pea.l|-$e(a6)
001282|jsr|$1ab6.l
001288|addq.w|#$4, a7
00128A|move.w|d0, d6
00128C|moveq|#$2c, d0
00128E|move.w|d0, -(a7)
001290|jsr|$a9c.l
001296|addq.w|#$2, a7
001298|tst.w|d0
00129A|beq.b|$1306
00129C|clr.w|-(a7)
00129E|jsr|$1c6e.l
0012A4|addq.w|#$2, a7
0012A6|move.w|d0, d1
0012A8|or.w|d1, d7
0012AA|movea.w|d6, a0
0012AC|adda.l|#$668a, a0
0012B2|clr.w|d0
0012B4|move.b|(a0), d0
0012B6|andi.w|#$1, d0
0012BA|beq.b|$12ca
0012BC|move.w|d6, d1
0012BE|lsl.w|#$8, d1
0012C0|lsl.w|#$1, d1
0012C2|ori.w|#$20, d1
0012C6|bra.w|$f74
0012CA|cmpi.w|#$3c, d6
0012CE|bne.b|$12fc
0012D0|cmpi.l|#$1, -$c(a6)
0012D8|blt.b|$12e4
0012DA|cmpi.l|#$8, -$c(a6)
0012E2|ble.b|$12ea
0012E4|jsr|$3c34.l
0012EA|move.l|-$c(a6), d1
0012EE|andi.l|#$7, d1
0012F4|lsl.w|#$8, d1
0012F6|lsl.w|#$1, d1
0012F8|bra.w|$f74
0012FC|jsr|$3c34.l
001302|bra.w|$f76
001306|cmpi.w|#$f, d6
00130A|ble.w|$14f6
00130E|cmpi.w|#$3a, d6
001312|bge.w|$14f6
001316|move.w|d7, d0
001318|andi.w|#$c0, d0
00131C|cmpi.w|#$40, d0
001320|bne.w|$14f6
001324|move.w|d7, d1
001326|andi.w|#$18, d1
00132A|lsl.w|#$6, d1
00132C|move.w|d7, d0
00132E|andi.w|#$f900, d0
001332|or.w|d1, d0
001334|ori.w|#$c0, d0
001338|move.w|d0, d7
00133A|pea.l|-$e(a6)
00133E|bra.w|$1022
001342|clr.w|-(a7)
001344|pea.l|-$e(a6)
001348|jsr|$110.l
00134E|addq.w|#$6, a7
001350|cmpi.b|#$2, -$d(a6)
001356|bne.b|$1374
001358|move.w|d7, -(a7)
00135A|jsr|$2dc6.l
001360|addq.w|#$2, a7
001362|moveq|#$1, d0
001364|move.w|d0, -(a7)
001366|pea.l|-$e(a6)
00136A|jsr|$316c.l
001370|bra.w|$102a
001374|cmpi.b|#$3, -$d(a6)
00137A|bne.b|$1388
00137C|move.l|-$8(a6), d0
001380|cmp.l|$66ea.l, d0
001386|beq.b|$138e
001388|jsr|$3c34.l
00138E|move.l|-$c(a6), d0
001392|sub.l|$66e2.l, d0
001398|subq.l|#$2, d0
00139A|move.w|d0, -$2(a6)
00139E|movea.l|$8(a6), a0
0013A2|cmpi.b|#$3c, $14(a0)
0013A8|bne.b|$13cc
0013AA|cmpi.w|#$ff80, -$2(a6)
0013B0|blt.b|$13ba
0013B2|cmpi.w|#$7f, -$2(a6)
0013B8|ble.b|$13c0
0013BA|jsr|$3c34.l
0013C0|move.w|-$2(a6), d1
0013C4|andi.w|#$ff, d1
0013C8|bra.w|$f74
0013CC|move.w|-$2(a6), d1
0013D0|ext.l|d1
0013D2|move.l|-$c(a6), d0
0013D6|sub.l|$66e2.l, d0
0013DC|subq.l|#$2, d0
0013DE|cmp.l|d1, d0
0013E0|beq.b|$13e8
0013E2|jsr|$3c34.l
0013E8|move.w|d7, -(a7)
0013EA|jsr|$2dc6.l
0013F0|addq.w|#$2, a7
0013F2|move.w|-$2(a6), -(a7)
0013F6|bra.w|$f78
0013FA|pea.l|-$e(a6)
0013FE|jsr|$1ab6.l
001404|addq.w|#$4, a7
001406|move.w|d0, d6
001408|moveq|#$2c, d0
00140A|move.w|d0, -(a7)
00140C|jsr|$1d28.l
001412|addq.w|#$2, a7
001414|pea.l|-$18(a6)
001418|jsr|$1ab6.l
00141E|addq.w|#$4, a7
001420|move.w|d0, d5
001422|movea.w|d5, a0
001424|adda.l|#$668a, a0
00142A|clr.w|d0
00142C|move.b|(a0), d0
00142E|andi.w|#$80, d0
001432|bne.b|$143a
001434|jsr|$3c34.l
00143A|cmpi.w|#$3c, d6
00143E|bne.b|$1458
001440|eori.w|#$900, d7
001444|pea.l|-$18(a6)
001448|pea.l|-$e(a6)
00144C|move.w|d7, -(a7)
00144E|jsr|$2002.l
001454|bra.w|$1130
001458|movea.w|d6, a0
00145A|adda.l|#$668a, a0
001460|clr.w|d0
001462|move.b|(a0), d0
001464|andi.w|#$1, d0
001468|bne.b|$1470
00146A|jsr|$3c34.l
001470|move.w|d6, d1
001472|bra.w|$11cc
001476|pea.l|-$e(a6)
00147A|jsr|$1ab6.l
001480|addq.w|#$4, a7
001482|move.w|d0, d6
001484|moveq|#$2c, d0
001486|move.w|d0, -(a7)
001488|jsr|$1d28.l
00148E|addq.w|#$2, a7
001490|clr.w|-(a7)
001492|jsr|$1c6e.l
001498|addq.w|#$2, a7
00149A|move.w|d0, d1
00149C|lsl.w|#$8, d1
00149E|lsl.w|#$1, d1
0014A0|or.w|d1, d7
0014A2|movea.w|d6, a0
0014A4|adda.l|#$668a, a0
0014AA|clr.w|d0
0014AC|move.b|(a0), d0
0014AE|andi.w|#$10, d0
0014B2|bne.b|$14ba
0014B4|jsr|$3c34.l
0014BA|cmpi.w|#$3c, d6
0014BE|bne.w|$1038
0014C2|clr.l|-(a7)
0014C4|pea.l|-$e(a6)
0014C8|move.w|d7, d0
0014CA|ori.w|#$3c, d0
0014CE|move.w|d0, -(a7)
0014D0|bra.w|$144e
0014D4|pea.l|-$e(a6)
0014D8|jsr|$1ab6.l
0014DE|addq.w|#$4, a7
0014E0|move.w|d0, d6
0014E2|movea.w|d6, a0
0014E4|adda.l|#$668a, a0
0014EA|clr.w|d0
0014EC|move.b|(a0), d0
0014EE|andi.w|#$80, d0
0014F2|bne.w|$133a
0014F6|jsr|$3c34.l
0014FC|bra.w|$133a
001500|pea.l|-$e(a6)
001504|jsr|$1ab6.l
00150A|addq.w|#$4, a7
00150C|move.w|d0, d6
00150E|moveq|#$2c, d0
001510|move.w|d0, -(a7)
001512|jsr|$1d28.l
001518|addq.w|#$2, a7
00151A|clr.w|-(a7)
00151C|jsr|$1c6e.l
001522|addq.w|#$2, a7
001524|move.w|d0, d1
001526|lsl.w|#$8, d1
001528|lsl.w|#$1, d1
00152A|or.w|d1, d7
00152C|move.w|d7, d0
00152E|andi.w|#$c0, d0
001532|bne.w|$1038
001536|movea.w|d6, a0
001538|adda.l|#$668a, a0
00153E|clr.w|d0
001540|move.b|(a0), d0
001542|andi.w|#$2, d0
001546|beq.w|$1038
00154A|jsr|$3c34.l
001550|bra.w|$1038
001554|pea.l|-$e(a6)
001558|jsr|$1ab6.l
00155E|addq.w|#$4, a7
001560|move.w|d0, d6
001562|moveq|#$2c, d0
001564|move.w|d0, -(a7)
001566|jsr|$1d28.l
00156C|addq.w|#$2, a7
00156E|pea.l|-$18(a6)
001572|jsr|$1ab6.l
001578|addq.w|#$4, a7
00157A|move.w|d0, d5
00157C|movea.w|d6, a0
00157E|adda.l|#$668a, a0
001584|clr.w|d0
001586|move.b|(a0), d0
001588|andi.w|#$4, d0
00158C|beq.b|$15a0
00158E|movea.w|d5, a0
001590|adda.l|#$668a, a0
001596|clr.w|d0
001598|move.b|(a0), d0
00159A|andi.w|#$4, d0
00159E|bne.b|$15a6
0015A0|jsr|$3c34.l
0015A6|move.w|d6, d0
0015A8|andi.w|#$7, d0
0015AC|move.w|d5, d1
0015AE|andi.w|#$7, d1
0015B2|lsl.w|#$8, d1
0015B4|lsl.w|#$1, d1
0015B6|bra.w|$f72
0015BA|clr.w|-(a7)
0015BC|jsr|$1c6e.l
0015C2|addq.w|#$2, a7
0015C4|move.w|d0, d1
0015C6|or.w|d1, d7
0015C8|moveq|#$2c, d0
0015CA|move.w|d0, -(a7)
0015CC|jsr|$1d28.l
0015D2|addq.w|#$2, a7
0015D4|pea.l|-$18(a6)
0015D8|jsr|$110.l
0015DE|addq.w|#$4, a7
0015E0|cmpi.b|#$3, -$17(a6)
0015E6|bne.b|$15f4
0015E8|move.l|-$12(a6), d0
0015EC|cmp.l|$66ea.l, d0
0015F2|beq.b|$15fa
0015F4|jsr|$3c34.l
0015FA|move.l|-$16(a6), d0
0015FE|sub.l|$66e2.l, d0
001604|subq.l|#$2, d0
001606|move.w|d0, -$2(a6)
00160A|move.w|-$2(a6), d1
00160E|ext.l|d1
001610|move.l|-$16(a6), d0
001614|bra.w|$13d6
001618|clr.w|-(a7)
00161A|jsr|$1c6e.l
001620|addq.w|#$2, a7
001622|move.w|d0, d1
001624|lsl.w|#$8, d1
001626|lsl.w|#$1, d1
001628|or.w|d1, d7
00162A|moveq|#$2c, d0
00162C|move.w|d0, -(a7)
00162E|jsr|$1d28.l
001634|addq.w|#$2, a7
001636|pea.l|-$18(a6)
00163A|jsr|$1ab6.l
001640|addq.w|#$4, a7
001642|move.w|d0, d5
001644|movea.w|d5, a0
001646|adda.l|#$668a, a0
00164C|clr.w|d0
00164E|move.b|(a0), d0
001650|andi.w|#$80, d0
001654|bne.w|$101e
001658|jsr|$3c34.l
00165E|bra.w|$101e
001662|moveq|#$2, d0
001664|move.w|d0, -(a7)
001666|jsr|$1c6e.l
00166C|addq.w|#$2, a7
00166E|move.w|d0, d6
001670|moveq|#$2c, d0
001672|move.w|d0, -(a7)
001674|jsr|$1d28.l
00167A|addq.w|#$2, a7
00167C|moveq|#$2, d0
00167E|move.w|d0, -(a7)
001680|jsr|$1c6e.l
001686|addq.w|#$2, a7
001688|move.w|d0, d5
00168A|movea.w|d6, a0
00168C|adda.l|#$668a, a0
001692|clr.w|d0
001694|move.b|(a0), d0
001696|andi.w|#$1, d0
00169A|beq.b|$16c2
00169C|move.w|d6, d0
00169E|lsl.w|#$8, d0
0016A0|lsl.w|#$1, d0
0016A2|move.w|d5, d1
0016A4|or.w|d0, d1
0016A6|or.w|d1, d7
0016A8|movea.w|d5, a0
0016AA|adda.l|#$668a, a0
0016B0|clr.w|d0
0016B2|move.b|(a0), d0
0016B4|andi.w|#$1, d0
0016B8|bne.b|$16e4
0016BA|ori.w|#$80, d7
0016BE|bra.w|$f76
0016C2|move.w|d5, d0
0016C4|andi.w|#$7, d0
0016C8|lsl.w|#$8, d0
0016CA|lsl.w|#$1, d0
0016CC|move.w|d6, d1
0016CE|or.w|d0, d1
0016D0|or.w|d1, d7
0016D2|movea.w|d5, a0
0016D4|adda.l|#$668a, a0
0016DA|clr.w|d0
0016DC|move.b|(a0), d0
0016DE|andi.w|#$1, d0
0016E2|bne.b|$16ba
0016E4|ori.w|#$40, d7
0016E8|bra.w|$f76
0016EC|clr.w|-(a7)
0016EE|jsr|$1c6e.l
0016F4|addq.w|#$2, a7
0016F6|move.w|d0, d1
0016F8|bra.w|$f74
0016FC|pea.l|-$e(a6)
001700|jsr|$1ab6.l
001706|addq.w|#$4, a7
001708|move.w|d0, d6
00170A|movea.w|d6, a0
00170C|adda.l|#$668a, a0
001712|clr.w|d0
001714|move.b|(a0), d0
001716|andi.w|#$40, d0
00171A|bra.w|$14f2
00171E|pea.l|-$e(a6)
001722|jsr|$1ab6.l
001728|addq.w|#$4, a7
00172A|move.w|d0, d6
00172C|moveq|#$2c, d0
00172E|move.w|d0, -(a7)
001730|jsr|$1d28.l
001736|addq.w|#$2, a7
001738|moveq|#$1, d0
00173A|move.w|d0, -(a7)
00173C|jsr|$1c6e.l
001742|addq.w|#$2, a7
001744|move.w|d0, d1
001746|andi.w|#$7, d1
00174A|lsl.w|#$8, d1
00174C|lsl.w|#$1, d1
00174E|or.w|d1, d7
001750|bra.b|$170a
001752|moveq|#$1, d0
001754|move.w|d0, -(a7)
001756|jsr|$1c6e.l
00175C|addq.w|#$2, a7
00175E|move.w|d0, d1
001760|andi.w|#$7, d1
001764|or.w|d1, d7
001766|moveq|#$2c, d0
001768|move.w|d0, -(a7)
00176A|jsr|$1d28.l
001770|addq.w|#$2, a7
001772|pea.l|-$18(a6)
001776|jsr|$1ab6.l
00177C|addq.w|#$4, a7
00177E|move.w|d0, d5
001780|cmpi.w|#$3c, d5
001784|beq.b|$178c
001786|jsr|$3c34.l
00178C|clr.l|-(a7)
00178E|pea.l|-$18(a6)
001792|bra.w|$144c
001796|pea.l|-$e(a6)
00179A|jsr|$1ab6.l
0017A0|addq.w|#$4, a7
0017A2|move.w|d0, d6
0017A4|moveq|#$2c, d0
0017A6|move.w|d0, -(a7)
0017A8|jsr|$1d28.l
0017AE|addq.w|#$2, a7
0017B0|move.w|$9c7a.l, $9c7c.l
0017BA|pea.l|-$18(a6)
0017BE|jsr|$1ab6.l
0017C4|addq.w|#$4, a7
0017C6|move.w|d0, d5
0017C8|movea.w|d5, a0
0017CA|adda.l|#$668a, a0
0017D0|clr.w|d0
0017D2|move.b|(a0), d0
0017D4|andi.w|#$80, d0
0017D8|beq.b|$181a
0017DA|cmpi.w|#$3f, d6
0017DE|bne.b|$17e8
0017E0|move.w|#$40c0, d7
0017E4|bra.w|$101e
0017E8|movea.w|d6, a0
0017EA|adda.l|#$668a, a0
0017F0|clr.w|d0
0017F2|move.b|(a0), d0
0017F4|andi.w|#$2, d0
0017F8|beq.b|$1806
0017FA|cmpi.w|#$1000, d7
0017FE|bne.b|$1806
001800|jsr|$3c34.l
001806|pea.l|-$18(a6)
00180A|pea.l|-$e(a6)
00180E|move.w|d7, -(a7)
001810|jsr|$1f48.l
001816|bra.w|$1130
00181A|movea.w|d6, a0
00181C|adda.l|#$668a, a0
001822|clr.w|d0
001824|move.b|(a0), d0
001826|andi.w|#$10, d0
00182A|beq.b|$184a
00182C|cmpi.w|#$3f, d5
001830|bne.b|$183a
001832|move.w|#$46c0, d7
001836|bra.w|$133a
00183A|cmpi.w|#$3e, d5
00183E|bne.w|$14f6
001842|move.w|#$44c0, d7
001846|bra.w|$133a
00184A|movea.w|d6, a0
00184C|adda.l|#$668a, a0
001852|clr.w|d0
001854|move.b|(a0), d0
001856|andi.w|#$2, d0
00185A|beq.b|$1870
00185C|cmpi.w|#$3d, d5
001860|bne.b|$1870
001862|move.w|d6, d0
001864|andi.w|#$7, d0
001868|ori.w|#$4e60, d0
00186C|bra.w|$10ac
001870|cmpi.w|#$3d, d6
001874|bne.w|$12fc
001878|movea.w|d5, a0
00187A|adda.l|#$668a, a0
001880|clr.w|d0
001882|move.b|(a0), d0
001884|andi.w|#$2, d0
001888|beq.w|$12fc
00188C|bra.w|$10a2
001890|pea.l|-$e(a6)
001894|jsr|$1ab6.l
00189A|addq.w|#$4, a7
00189C|move.w|d0, d6
00189E|moveq|#$2c, d0
0018A0|move.w|d0, -(a7)
0018A2|jsr|$1d28.l
0018A8|addq.w|#$2, a7
0018AA|cmpi.w|#$3c, d6
0018AE|beq.b|$1908
0018B0|movea.w|d6, a0
0018B2|adda.l|#$668a, a0
0018B8|clr.w|d0
0018BA|move.b|(a0), d0
0018BC|andi.w|#$40, d0
0018C0|bne.b|$18da
0018C2|movea.w|d6, a0
0018C4|adda.l|#$668a, a0
0018CA|clr.w|d0
0018CC|move.b|(a0), d0
0018CE|andi.w|#$4, d0
0018D2|bne.b|$18da
0018D4|jsr|$3c34.l
0018DA|ori.w|#$400, d7
0018DE|lea.l|-$e(a6), a1
0018E2|lea.l|-$18(a6), a0
0018E6|move.w|#$a, d0
0018EA|bra.b|$18f2
0018EC|move.b|(a1), (a0)
0018EE|addq.w|#$1, a0
0018F0|addq.w|#$1, a1
0018F2|dbra|d0, $18ec
0018F6|move.w|d6, d5
0018F8|pea.l|-$e(a6)
0018FC|jsr|$1ab6.l
001902|addq.w|#$4, a7
001904|move.w|d0, d6
001906|bra.b|$195e
001908|pea.l|-$18(a6)
00190C|jsr|$1ab6.l
001912|addq.w|#$4, a7
001914|move.w|d0, d5
001916|movea.w|d5, a0
001918|adda.l|#$668a, a0
00191E|clr.w|d0
001920|move.b|(a0), d0
001922|andi.w|#$40, d0
001926|bne.b|$1940
001928|movea.w|d5, a0
00192A|adda.l|#$668a, a0
001930|clr.w|d0
001932|move.b|(a0), d0
001934|andi.w|#$8, d0
001938|bne.b|$1940
00193A|jsr|$3c34.l
001940|movea.w|d5, a0
001942|adda.l|#$668a, a0
001948|clr.w|d0
00194A|move.b|(a0), d0
00194C|andi.w|#$8, d0
001950|beq.b|$195e
001952|pea.l|-$e(a6)
001956|jsr|$7a0.l
00195C|addq.w|#$4, a7
00195E|cmpi.w|#$3c, d6
001962|beq.w|$1444
001966|jsr|$3c34.l
00196C|bra.w|$1444
001970|pea.l|-$e(a6)
001974|jsr|$1ab6.l
00197A|addq.w|#$4, a7
00197C|move.w|d0, d6
00197E|moveq|#$2c, d0
001980|move.w|d0, -(a7)
001982|jsr|$1d28.l
001988|addq.w|#$2, a7
00198A|movea.w|d6, a0
00198C|adda.l|#$668a, a0
001992|clr.w|d0
001994|move.b|(a0), d0
001996|andi.w|#$1, d0
00199A|beq.b|$19b8
00199C|move.w|d6, d1
00199E|lsl.w|#$8, d1
0019A0|lsl.w|#$1, d1
0019A2|ori.w|#$80, d1
0019A6|or.w|d1, d7
0019A8|pea.l|-$e(a6)
0019AC|jsr|$1ab6.l
0019B2|addq.w|#$4, a7
0019B4|move.w|d0, d6
0019B6|bra.b|$19ca
0019B8|clr.w|-(a7)
0019BA|jsr|$1c6e.l
0019C0|addq.w|#$2, a7
0019C2|move.w|d0, d1
0019C4|lsl.w|#$8, d1
0019C6|lsl.w|#$1, d1
0019C8|or.w|d1, d7
0019CA|cmpi.w|#$27, d6
0019CE|ble.w|$14f6
0019D2|cmpi.w|#$30, d6
0019D6|blt.w|$133a
0019DA|bra.w|$14f6
0019DE|pea.l|-$e(a6)
0019E2|jsr|$1ab6.l
0019E8|addq.w|#$4, a7
0019EA|move.w|d0, d6
0019EC|moveq|#$2c, d0
0019EE|move.w|d0, -(a7)
0019F0|jsr|$1d28.l
0019F6|addq.w|#$2, a7
0019F8|clr.w|-(a7)
0019FA|jsr|$1c6e.l
001A00|addq.w|#$2, a7
001A02|move.w|d0, d1
001A04|lsl.w|#$8, d1
001A06|lsl.w|#$1, d1
001A08|or.w|d1, d7
001A0A|cmpi.w|#$3c, d6
001A0E|bne.b|$1a24
001A10|cmpi.l|#$ffffff80, -$c(a6)
001A18|blt.b|$1a24
001A1A|cmpi.l|#$7f, -$c(a6)
001A22|ble.b|$1a2a
001A24|jsr|$3c34.l
001A2A|move.l|-$c(a6), d1
001A2E|andi.l|#$ff, d1
001A34|bra.w|$f74
001A38|pea.l|-$e(a6)
001A3C|jsr|$1ab6.l
001A42|addq.w|#$4, a7
001A44|move.w|d0, d6
001A46|cmpi.w|#$3c, d6
001A4A|beq.b|$1a52
001A4C|jsr|$3c34.l
001A52|clr.l|-(a7)
001A54|bra.w|$1448
001A58|pea.l|-$e(a6)
001A5C|jsr|$1ab6.l
001A62|addq.w|#$4, a7
001A64|move.w|d0, d6
001A66|cmpi.w|#$3c, d6
001A6A|bne.b|$1a76
001A6C|cmpi.l|#$f, -$c(a6)
001A74|ble.b|$1a7c
001A76|jsr|$3c34.l
001A7C|move.l|-$c(a6), d1
001A80|andi.l|#$f, d1
001A86|bra.w|$f74
001A8A|moveq|#$1, d0
001A8C|move.w|d0, -(a7)
001A8E|jsr|$1c6e.l
001A94|addq.w|#$2, a7
001A96|move.w|d0, d1
001A98|andi.w|#$7, d1
001A9C|bra.w|$f74
001AA0|moveq|#$6f, d0
001AA2|move.w|d0, -(a7)
001AA4|jsr|$3b18.l
001AAA|addq.w|#$2, a7
001AAC|movem.l|-$24(a6), d5-d7
001AB2|unlk|a6
001AB4|rts|
001AB6|link.w|a6, #$fff2
001ABA|movem.l|d6-d7/a5, (a7)
001ABE|movea.l|$8(a6), a5
001AC2|jsr|$a40.l
001AC8|move.w|d0, -$2(a6)
001ACC|cmpi.w|#$24, d0
001AD0|bne.b|$1ae4
001AD2|clr.w|-(a7)
001AD4|move.l|a5, -(a7)
001AD6|jsr|$110.l
001ADC|addq.w|#$6, a7
001ADE|moveq|#$3c, d6
001AE0|bra.w|$1c60
001AE4|cmpi.w|#$28, -$2(a6)
001AEA|bne.b|$1b3a
001AEC|moveq|#$1, d0
001AEE|move.w|d0, -(a7)
001AF0|jsr|$1c6e.l
001AF6|addq.w|#$2, a7
001AF8|andi.w|#$7, d0
001AFC|move.w|d0, d7
001AFE|moveq|#$29, d0
001B00|move.w|d0, -(a7)
001B02|jsr|$1d28.l
001B08|addq.w|#$2, a7
001B0A|jsr|$a40.l
001B10|move.w|d0, -$2(a6)
001B14|cmpi.w|#$2b, d0
001B18|bne.b|$1b26
001B1A|move.w|d7, d0
001B1C|addi.w|#$18, d0
001B20|move.w|d0, d6
001B22|bra.w|$1c60
001B26|move.w|-$2(a6), -(a7)
001B2A|jsr|$ac2.l
001B30|addq.w|#$2, a7
001B32|move.w|d7, d0
001B34|addi.w|#$10, d0
001B38|bra.b|$1b20
001B3A|cmpi.w|#$2d, -$2(a6)
001B40|bne.b|$1b78
001B42|moveq|#$28, d0
001B44|move.w|d0, -(a7)
001B46|jsr|$a9c.l
001B4C|addq.w|#$2, a7
001B4E|tst.w|d0
001B50|beq.b|$1b78
001B52|moveq|#$1, d0
001B54|move.w|d0, -(a7)
001B56|jsr|$1c6e.l
001B5C|addq.w|#$2, a7
001B5E|andi.w|#$7, d0
001B62|move.w|d0, d7
001B64|moveq|#$29, d0
001B66|move.w|d0, -(a7)
001B68|jsr|$1d28.l
001B6E|addq.w|#$2, a7
001B70|move.w|d7, d0
001B72|addi.w|#$20, d0
001B76|bra.b|$1b20
001B78|move.w|-$2(a6), -(a7)
001B7C|jsr|$ac2.l
001B82|addq.w|#$2, a7
001B84|clr.w|-(a7)
001B86|move.l|a5, -(a7)
001B88|jsr|$110.l
001B8E|addq.w|#$6, a7
001B90|cmpi.b|#$4, $1(a5)
001B96|bne.b|$1bbc
001B98|move.w|$4(a5), d0
001B9C|move.w|d0, d7
001B9E|cmpi.w|#$10, d0
001BA2|bge.b|$1bb2
001BA4|move.l|$2(a5), d0
001BA8|andi.l|#$3f, d0
001BAE|bra.w|$1b20
001BB2|jsr|$3c34.l
001BB8|bra.w|$1c60
001BBC|jsr|$a40.l
001BC2|move.w|d0, -$2(a6)
001BC6|cmpi.w|#$28, d0
001BCA|bne.b|$1c36
001BCC|moveq|#$3, d0
001BCE|move.w|d0, -(a7)
001BD0|jsr|$1c6e.l
001BD6|addq.w|#$2, a7
001BD8|move.w|d0, d7
001BDA|moveq|#$2c, d0
001BDC|move.w|d0, -(a7)
001BDE|jsr|$a9c.l
001BE4|addq.w|#$2, a7
001BE6|tst.w|d0
001BE8|beq.b|$1c12
001BEA|moveq|#$4, d0
001BEC|move.w|d0, -(a7)
001BEE|jsr|$1c6e.l
001BF4|addq.w|#$2, a7
001BF6|move.w|d0, $9c7a.l
001BFC|cmpi.w|#$10, d7
001C00|bne.b|$1c06
001C02|moveq|#$3b, d0
001C04|bra.b|$1c26
001C06|move.w|d7, d0
001C08|andi.w|#$7, d0
001C0C|ori.w|#$30, d0
001C10|bra.b|$1c26
001C12|cmpi.w|#$10, d7
001C16|bne.b|$1c1c
001C18|moveq|#$3a, d0
001C1A|bra.b|$1c26
001C1C|move.w|d7, d0
001C1E|andi.w|#$7, d0
001C22|ori.w|#$28, d0
001C26|move.w|d0, d6
001C28|moveq|#$29, d0
001C2A|move.w|d0, -(a7)
001C2C|jsr|$1d28.l
001C32|addq.w|#$2, a7
001C34|bra.b|$1c60
001C36|cmpi.w|#$3a, -$2(a6)
001C3C|bne.b|$1c52
001C3E|moveq|#$73, d0
001C40|move.w|d0, -(a7)
001C42|jsr|$a9c.l
001C48|addq.w|#$2, a7
001C4A|tst.w|d0
001C4C|beq.b|$1c52
001C4E|moveq|#$38, d6
001C50|bra.b|$1c60
001C52|move.w|-$2(a6), -(a7)
001C56|jsr|$ac2.l
001C5C|addq.w|#$2, a7
001C5E|moveq|#$39, d6
001C60|move.b|d6, (a5)
001C62|move.w|d6, d0
001C64|movem.l|-$e(a6), d6-d7/a5
001C6A|unlk|a6
001C6C|rts|
001C6E|link.w|a6, #$ffe8
001C72|movem.l|d7/a5, (a7)
001C76|moveq|#$ff, d0
001C78|move.w|d0, -(a7)
001C7A|pea.l|-$10(a6)
001C7E|jsr|$85e.l
001C84|addq.w|#$6, a7
001C86|clr.w|-(a7)
001C88|pea.l|-$10(a6)
001C8C|jsr|$938.l
001C92|addq.w|#$6, a7
001C94|movea.l|d0, a5
001C96|move.l|a5, d0
001C98|beq.b|$1ca2
001C9A|cmpi.b|#$32, $14(a5)
001CA0|beq.b|$1cac
001CA2|jsr|$3c34.l
001CA8|clr.w|d0
001CAA|bra.b|$1d1e
001CAC|move.w|$1a(a5), d0
001CB0|move.w|d0, d7
001CB2|move.w|$8(a6), d0
001CB6|cmpi.w|#$4, d0
001CBA|bhi.b|$1d02
001CBC|lsl.w|#$2, d0
001CBE|movea.w|d0, a0
001CC0|adda.l|#$634c, a0
001CC6|movea.l|(a0), a0
001CC8|jmp|(a0)
001CCA|bra.b|$1d1c
001CCC|cmpi.w|#$7, d7
001CD0|bls.b|$1d1c
001CD2|bra.b|$1ca2
001CD4|cmpi.w|#$8, d7
001CD8|bcs.b|$1ca2
001CDA|cmpi.w|#$f, d7
001CDE|bra.b|$1cd0
001CE0|cmpi.w|#$8, d7
001CE4|bcs.b|$1ca2
001CE6|cmpi.w|#$10, d7
001CEA|bra.b|$1cd0
001CEC|cmpi.w|#$10, d7
001CF0|beq.b|$1ca2
001CF2|cmpi.w|#$10, d7
001CF6|bcc.b|$1d1c
001CF8|moveq|#$c, d0
001CFA|move.w|d7, d1
001CFC|lsl.w|d0, d1
001CFE|move.w|d1, d7
001D00|bra.b|$1d1c
001D02|move.w|d7, -(a7)
001D04|move.l|#$65b4, -(a7)
001D0A|move.l|#$9794, -(a7)
001D10|jsr|$4030.l
001D16|lea.l|$a(a7), a7
001D1A|clr.w|d7
001D1C|move.w|d7, d0
001D1E|movem.l|-$18(a6), d7/a5
001D24|unlk|a6
001D26|rts|
001D28|link.w|a6, #$0
001D2C|jsr|$a40.l
001D32|cmp.w|$8(a6), d0
001D36|beq.b|$1d3e
001D38|jsr|$3c48.l
001D3E|unlk|a6
001D40|rts|
001D42|link.w|a6, #$fff4
001D46|movem.l|d6-d7/a5, (a7)
001D4A|move.w|$8(a6), d7
001D4E|movea.l|$a(a6), a5
001D52|cmpi.w|#$3a, d7
001D56|bne.b|$1d5c
001D58|moveq|#$1, d0
001D5A|bra.b|$1d5e
001D5C|clr.w|d0
001D5E|move.w|d0, d6
001D60|tst.w|d6
001D62|bne.b|$1d76
001D64|cmpi.w|#$27, d7
001D68|ble.b|$1d70
001D6A|cmpi.w|#$30, d7
001D6E|blt.b|$1d76
001D70|cmpi.w|#$38, d7
001D74|bne.b|$1d82
001D76|move.w|d6, -(a7)
001D78|move.l|a5, -(a7)
001D7A|jsr|$316c.l
001D80|bra.b|$1dcc
001D82|cmpi.w|#$39, d7
001D86|bne.b|$1d94
001D88|clr.w|-(a7)
001D8A|move.l|a5, -(a7)
001D8C|jsr|$335c.l
001D92|bra.b|$1dcc
001D94|cmpi.w|#$2f, d7
001D98|ble.b|$1da0
001D9A|cmpi.w|#$38, d7
001D9E|blt.b|$1db0
001DA0|cmpi.w|#$3b, d7
001DA4|bne.b|$1daa
001DA6|moveq|#$1, d0
001DA8|bra.b|$1dac
001DAA|clr.w|d0
001DAC|move.w|d0, d6
001DAE|beq.b|$1dce
001DB0|move.w|$9c7a.l, d0
001DB6|asr.w|#$8, d0
001DB8|move.w|d0, -(a7)
001DBA|jsr|$2d5a.l
001DC0|addq.w|#$2, a7
001DC2|move.w|d6, -(a7)
001DC4|move.l|a5, -(a7)
001DC6|jsr|$2fd2.l
001DCC|addq.w|#$6, a7
001DCE|movem.l|-$c(a6), d6-d7/a5
001DD4|unlk|a6
001DD6|rts|
001DD8|link.w|a6, #$fff8
001DDC|movem.l|d7/a5, (a7)
001DE0|movea.l|$a(a6), a5
001DE4|move.b|(a5), d0
001DE6|ext.w|d0
001DE8|move.w|d0, d7
001DEA|move.w|d7, d0
001DEC|or.w|$8(a6), d0
001DF0|move.w|d0, -(a7)
001DF2|jsr|$2dc6.l
001DF8|addq.w|#$2, a7
001DFA|move.l|a5, -(a7)
001DFC|move.w|d7, -(a7)
001DFE|jsr|$1d42.l
001E04|addq.w|#$6, a7
001E06|movem.l|-$8(a6), d7/a5
001E0C|unlk|a6
001E0E|rts|
001E10|link.w|a6, #$fff8
001E14|movem.l|d7/a5, (a7)
001E18|movea.l|$a(a6), a5
001E1C|move.b|(a5), d0
001E1E|ext.w|d0
001E20|move.w|d0, d7
001E22|move.w|d7, d0
001E24|or.w|$8(a6), d0
001E28|move.w|d0, -(a7)
001E2A|jsr|$2dc6.l
001E30|addq.w|#$2, a7
001E32|cmpi.w|#$3c, d7
001E36|bne.b|$1e64
001E38|move.w|$8(a6), d0
001E3C|andi.w|#$1000, d0
001E40|beq.b|$1e4c
001E42|move.w|$8(a6), d0
001E46|andi.w|#$100, d0
001E4A|beq.b|$1e58
001E4C|clr.w|-(a7)
001E4E|move.l|a5, -(a7)
001E50|jsr|$335c.l
001E56|bra.b|$1e6e
001E58|clr.w|-(a7)
001E5A|move.l|a5, -(a7)
001E5C|jsr|$316c.l
001E62|bra.b|$1e6e
001E64|move.l|a5, -(a7)
001E66|move.w|d7, -(a7)
001E68|jsr|$1d42.l
001E6E|addq.w|#$6, a7
001E70|movem.l|-$8(a6), d7/a5
001E76|unlk|a6
001E78|rts|
001E7A|link.w|a6, #$fff8
001E7E|movem.l|d7/a5, (a7)
001E82|movea.l|$a(a6), a5
001E86|move.b|(a5), d0
001E88|ext.w|d0
001E8A|move.w|d0, d7
001E8C|move.w|d7, d0
001E8E|or.w|$8(a6), d0
001E92|move.w|d0, -(a7)
001E94|jsr|$2dc6.l
001E9A|addq.w|#$2, a7
001E9C|cmpi.w|#$3c, d7
001EA0|bne.b|$1ec8
001EA2|move.w|$8(a6), d0
001EA6|andi.w|#$c0, d0
001EAA|cmpi.w|#$80, d0
001EAE|bne.b|$1ebc
001EB0|clr.w|-(a7)
001EB2|move.l|a5, -(a7)
001EB4|jsr|$335c.l
001EBA|bra.b|$1ed2
001EBC|clr.w|-(a7)
001EBE|move.l|a5, -(a7)
001EC0|jsr|$316c.l
001EC6|bra.b|$1ed2
001EC8|move.l|a5, -(a7)
001ECA|move.w|d7, -(a7)
001ECC|jsr|$1d42.l
001ED2|addq.w|#$6, a7
001ED4|movem.l|-$8(a6), d7/a5
001EDA|unlk|a6
001EDC|rts|
001EDE|link.w|a6, #$fff4
001EE2|movem.l|d7/a4-a5, (a7)
001EE6|movea.l|$a(a6), a5
001EEA|movea.l|$e(a6), a4
001EEE|move.b|(a4), d0
001EF0|ext.w|d0
001EF2|move.w|d0, d7
001EF4|cmpi.w|#$3f, d7
001EF8|bne.b|$1efc
001EFA|moveq|#$3c, d7
001EFC|move.w|d7, d0
001EFE|or.w|$8(a6), d0
001F02|move.w|d0, -(a7)
001F04|jsr|$2dc6.l
001F0A|addq.w|#$2, a7
001F0C|move.w|$8(a6), d0
001F10|andi.w|#$c0, d0
001F14|cmpi.w|#$80, d0
001F18|bne.b|$1f26
001F1A|clr.w|-(a7)
001F1C|move.l|a5, -(a7)
001F1E|jsr|$335c.l
001F24|bra.b|$1f30
001F26|clr.w|-(a7)
001F28|move.l|a5, -(a7)
001F2A|jsr|$316c.l
001F30|addq.w|#$6, a7
001F32|move.l|a4, -(a7)
001F34|move.w|d7, -(a7)
001F36|jsr|$1d42.l
001F3C|addq.w|#$6, a7
001F3E|movem.l|-$c(a6), d7/a4-a5
001F44|unlk|a6
001F46|rts|
001F48|link.w|a6, #$fff2
001F4C|movem.l|d7/a4-a5, (a7)
001F50|movea.l|$a(a6), a5
001F54|movea.l|$e(a6), a4
001F58|cmpi.w|#$2000, $8(a6)
001F5E|bne.b|$1f6a
001F60|cmpi.b|#$3c, (a5)
001F64|bne.b|$1f6a
001F66|moveq|#$1, d0
001F68|bra.b|$1f6c
001F6A|clr.w|d0
001F6C|move.w|d0, -$2(a6)
001F70|move.b|(a4), d2
001F72|ext.w|d2
001F74|andi.w|#$38, d2
001F78|lsl.w|#$3, d2
001F7A|move.b|(a5), d1
001F7C|ext.w|d1
001F7E|move.b|(a4), d0
001F80|ext.w|d0
001F82|andi.w|#$7, d0
001F86|lsl.w|#$8, d0
001F88|lsl.w|#$1, d0
001F8A|or.w|d1, d0
001F8C|or.w|d2, d0
001F8E|or.w|d0, $8(a6)
001F92|move.w|$8(a6), -(a7)
001F96|jsr|$2dc6.l
001F9C|addq.w|#$2, a7
001F9E|move.w|$9c7a.l, d7
001FA4|move.w|$9c7c.l, $9c7a.l
001FAE|tst.w|-$2(a6)
001FB2|beq.b|$1fc0
001FB4|clr.w|-(a7)
001FB6|move.l|a5, -(a7)
001FB8|jsr|$335c.l
001FBE|bra.b|$1fe0
001FC0|cmpi.b|#$3c, (a5)
001FC4|bne.b|$1fd2
001FC6|clr.w|-(a7)
001FC8|move.l|a5, -(a7)
001FCA|jsr|$316c.l
001FD0|bra.b|$1fe0
001FD2|move.l|a5, -(a7)
001FD4|move.b|(a5), d0
001FD6|ext.w|d0
001FD8|move.w|d0, -(a7)
001FDA|jsr|$1d42.l
001FE0|addq.w|#$6, a7
001FE2|move.w|d7, $9c7a.l
001FE8|move.l|a4, -(a7)
001FEA|move.b|(a4), d0
001FEC|ext.w|d0
001FEE|move.w|d0, -(a7)
001FF0|jsr|$1d42.l
001FF6|addq.w|#$6, a7
001FF8|movem.l|-$e(a6), d7/a4-a5
001FFE|unlk|a6
002000|rts|
002002|link.w|a6, #$fff8
002006|movem.l|a4-a5, (a7)
00200A|movea.l|$a(a6), a5
00200E|movea.l|$e(a6), a4
002012|move.l|a4, d0
002014|beq.b|$201e
002016|move.b|(a4), d0
002018|ext.w|d0
00201A|or.w|d0, $8(a6)
00201E|move.w|$8(a6), -(a7)
002022|jsr|$2dc6.l
002028|addq.w|#$2, a7
00202A|clr.w|-(a7)
00202C|move.l|a5, -(a7)
00202E|jsr|$316c.l
002034|addq.w|#$6, a7
002036|move.l|a4, d0
002038|beq.b|$204a
00203A|move.l|a4, -(a7)
00203C|move.b|(a4), d0
00203E|ext.w|d0
002040|move.w|d0, -(a7)
002042|jsr|$1d42.l
002048|addq.w|#$6, a7
00204A|movem.l|-$8(a6), a4-a5
002050|unlk|a6
002052|rts|
002054|link.w|a6, #$0
002058|clr.w|-(a7)
00205A|move.l|#$65d3, -(a7)
002060|jsr|$20f8.l
002066|addq.w|#$6, a7
002068|move.l|d0, $9c72.l
00206E|moveq|#$1, d0
002070|move.w|d0, -(a7)
002072|move.l|#$65d9, -(a7)
002078|jsr|$20f8.l
00207E|addq.w|#$6, a7
002080|moveq|#$2, d0
002082|move.w|d0, -(a7)
002084|move.l|#$65df, -(a7)
00208A|jsr|$20f8.l
002090|addq.w|#$6, a7
002092|moveq|#$3, d0
002094|move.w|d0, -(a7)
002096|move.l|#$65e5, -(a7)
00209C|jsr|$20f8.l
0020A2|addq.w|#$6, a7
0020A4|moveq|#$4, d0
0020A6|move.w|d0, -(a7)
0020A8|move.l|#$65eb, -(a7)
0020AE|jsr|$20f8.l
0020B4|addq.w|#$6, a7
0020B6|moveq|#$5, d0
0020B8|move.w|d0, -(a7)
0020BA|move.l|#$65f1, -(a7)
0020C0|jsr|$20f8.l
0020C6|addq.w|#$6, a7
0020C8|moveq|#$4, d0
0020CA|move.w|d0, -(a7)
0020CC|move.l|#$65f7, -(a7)
0020D2|jsr|$20f8.l
0020D8|addq.w|#$6, a7
0020DA|moveq|#$6, d0
0020DC|move.w|d0, -(a7)
0020DE|move.l|#$65fd, -(a7)
0020E4|jsr|$20f8.l
0020EA|addq.w|#$6, a7
0020EC|moveq|#$9, d0
0020EE|move.w|d0, $9c4a.l
0020F4|unlk|a6
0020F6|rts|
0020F8|link.w|a6, #$ffd6
0020FC|movem.l|a3-a5, (a7)
002100|moveq|#$12, d0
002102|move.w|d0, -(a7)
002104|jsr|$3d70.l
00210A|addq.w|#$2, a7
00210C|movea.l|d0, a3
00210E|move.w|$c(a6), $4(a3)
002114|clr.l|(a3)
002116|clr.l|$e(a3)
00211A|clr.l|$6(a3)
00211E|clr.l|$a(a3)
002122|clr.l|-$8(a6)
002126|move.w|$c(a6), d1
00212A|ext.l|d1
00212C|lsl.l|#$2, d1
00212E|movea.l|d1, a0
002130|adda.l|#$9c4e, a0
002136|move.l|(a0), d0
002138|move.l|d0, -$c(a6)
00213C|tst.l|-$c(a6)
002140|beq.b|$214e
002142|move.l|-$c(a6), -$8(a6)
002148|movea.l|-$c(a6), a0
00214C|bra.b|$2136
00214E|tst.l|-$8(a6)
002152|bne.b|$2166
002154|move.w|$c(a6), d0
002158|ext.l|d0
00215A|lsl.l|#$2, d0
00215C|movea.l|d0, a0
00215E|adda.l|#$9c4e, a0
002164|bra.b|$216a
002166|movea.l|-$8(a6), a0
00216A|move.l|a3, (a0)
00216C|movea.l|$8(a6), a5
002170|lea.l|-$1e(a6), a4
002174|move.b|(a5)+, d0
002176|ext.w|d0
002178|move.w|d0, -$e(a6)
00217C|beq.b|$2198
00217E|move.l|a6, d0
002180|move.l|d0, -(a7)
002182|move.w|#$e, d0
002186|ext.l|d0
002188|sub.l|d0, (a7)
00218A|move.l|(a7)+, d0
00218C|cmp.l|a4, d0
00218E|bls.b|$2174
002190|move.w|-$e(a6), d0
002194|move.b|d0, (a4)+
002196|bra.b|$2174
002198|move.l|a6, d0
00219A|move.l|d0, -(a7)
00219C|move.w|#$e, d0
0021A0|ext.l|d0
0021A2|sub.l|d0, (a7)
0021A4|move.l|(a7)+, d0
0021A6|cmp.l|a4, d0
0021A8|bls.b|$21ae
0021AA|clr.b|(a4)+
0021AC|bra.b|$2198
0021AE|moveq|#$1, d0
0021B0|move.w|d0, -(a7)
0021B2|pea.l|-$1e(a6)
0021B6|jsr|$938.l
0021BC|addq.w|#$6, a7
0021BE|move.l|d0, -$4(a6)
0021C2|movea.l|-$4(a6), a0
0021C6|moveq|#$2, d0
0021C8|move.b|d0, $14(a0)
0021CC|movea.l|-$4(a6), a0
0021D0|clr.b|$15(a0)
0021D4|movea.l|-$4(a6), a0
0021D8|move.l|a3, $18(a0)
0021DC|move.l|a3, d0
0021DE|movem.l|-$2a(a6), a3-a5
0021E4|unlk|a6
0021E6|rts|
0021E8|link.w|a6, #$ffec
0021EC|movem.l|d6-d7/a5, (a7)
0021F0|move.w|$8(a6), d0
0021F4|subq.w|#$1, d0
0021F6|move.w|d0, -$6(a6)
0021FA|moveq|#$1, d6
0021FC|cmp.w|$8(a6), d6
002200|bge.w|$22b2
002204|move.w|d6, d1
002206|ext.l|d1
002208|lsl.l|#$2, d1
00220A|movea.l|d1, a0
00220C|adda.l|$a(a6), a0
002210|move.l|(a0), d0
002212|movea.l|d0, a5
002214|cmpi.b|#$2d, (a5)
002218|bne.w|$22ac
00221C|move.w|d6, d0
00221E|ext.l|d0
002220|lsl.l|#$2, d0
002222|movea.l|d0, a0
002224|adda.l|$a(a6), a0
002228|clr.l|(a0)
00222A|subq.w|#$1, -$6(a6)
00222E|addq.l|#$1, a5
002230|move.b|(a5)+, d0
002232|ext.w|d0
002234|move.w|d0, d7
002236|beq.b|$22ac
002238|move.w|d7, d0
00223A|movea.l|#$6360, a0
002240|move.w|#$4, d1
002244|bra.b|$2248
002246|addq.w|#$4, a0
002248|cmp.w|(a0)+, d0
00224A|dbeq|d1, $2246
00224E|movea.l|(a0), a0
002250|jmp|(a0)
002252|bra.b|$2230
002254|addq.w|#$1, $9946.l
00225A|bra.b|$2230
00225C|addq.w|#$1, $9942.l
002262|bra.b|$2230
002264|addq.w|#$1, d6
002266|move.w|d6, d0
002268|cmp.w|$8(a6), d0
00226C|blt.b|$2274
00226E|jsr|$2b32.l
002274|move.w|d6, d1
002276|ext.l|d1
002278|lsl.l|#$2, d1
00227A|movea.l|d1, a0
00227C|adda.l|$a(a6), a0
002280|move.l|(a0), d0
002282|move.l|d0, $6480.l
002288|move.w|d6, d0
00228A|ext.l|d0
00228C|lsl.l|#$2, d0
00228E|movea.l|d0, a0
002290|adda.l|$a(a6), a0
002294|clr.l|(a0)
002296|subq.w|#$1, -$6(a6)
00229A|bra.b|$2230
00229C|addq.w|#$1, $9944.l
0022A2|bra.b|$2230
0022A4|jsr|$2b32.l
0022AA|bra.b|$2230
0022AC|addq.w|#$1, d6
0022AE|bra.w|$21fc
0022B2|tst.w|-$6(a6)
0022B6|bne.b|$22be
0022B8|jsr|$2b32.l
0022BE|move.l|#$6616, -(a7)
0022C4|move.l|$6480.l, -(a7)
0022CA|jsr|$456c.l
0022D0|addq.w|#$8, a7
0022D2|move.l|d0, $9c76.l
0022D8|tst.l|$9c76.l
0022DE|bne.b|$2308
0022E0|move.l|$6480.l, -(a7)
0022E6|move.l|#$661a, -(a7)
0022EC|move.l|#$9794, -(a7)
0022F2|jsr|$4030.l
0022F8|lea.l|$c(a7), a7
0022FC|moveq|#$1, d0
0022FE|move.w|d0, -(a7)
002300|jsr|$4f68.l
002306|addq.w|#$2, a7
002308|jsr|$3c9c.l
00230E|jsr|$2054.l
002314|clr.w|$9940.l
00231A|cmpi.w|#$3, $9940.l
002322|bge.w|$2532
002326|cmpi.w|#$1, $9940.l
00232E|bne.b|$233e
002330|tst.w|$9946.l
002336|beq.b|$233e
002338|jsr|$3d2c.l
00233E|cmpi.w|#$2, $9940.l
002346|bne.b|$2354
002348|jsr|$2c3e.l
00234E|jsr|$37ea.l
002354|moveq|#$1, d0
002356|move.w|d0, -$8(a6)
00235A|clr.w|$993c.l
002360|moveq|#$3c, d0
002362|move.w|d0, $993e.l
002368|tst.l|$6488.l
00236E|beq.b|$238a
002370|clr.w|-(a7)
002372|clr.l|-(a7)
002374|move.l|$6488.l, -(a7)
00237A|jsr|$465a.l
002380|lea.l|$a(a7), a7
002384|clr.w|$992c.l
00238A|jsr|$2bfc.l
002390|clr.l|$994e.l
002396|moveq|#$1, d0
002398|move.b|d0, $66de.l
00239E|moveq|#$3, d0
0023A0|move.w|d0, $66e0.l
0023A6|movea.l|$9c72.l, a0
0023AC|move.l|$a(a0), d0
0023B0|move.l|d0, $66e2.l
0023B6|move.l|$9c72.l, $66ea.l
0023C0|jsr|$2d26.l
0023C6|tst.w|$9940.l
0023CC|beq.b|$240a
0023CE|clr.w|d6
0023D0|cmpi.w|#$a, d6
0023D4|bge.b|$240a
0023D6|move.w|d6, d0
0023D8|ext.l|d0
0023DA|lsl.l|#$4, d0
0023DC|movea.l|d0, a0
0023DE|adda.l|#$9aae, a0
0023E4|clr.l|(a0)
0023E6|move.w|d6, d1
0023E8|ext.l|d1
0023EA|lsl.l|#$4, d1
0023EC|movea.l|d1, a1
0023EE|adda.l|#$9aaa, a1
0023F4|move.w|d6, d1
0023F6|ext.l|d1
0023F8|lsl.l|#$4, d1
0023FA|movea.l|d1, a0
0023FC|adda.l|#$9ab2, a0
002402|move.l|(a0), d0
002404|move.l|d0, (a1)
002406|addq.w|#$1, d6
002408|bra.b|$23d0
00240A|tst.l|$6488.l
002410|bne.w|$24a2
002414|clr.l|-$4(a6)
002418|move.w|-$8(a6), d0
00241C|cmp.w|$8(a6), d0
002420|bge.b|$243c
002422|move.w|-$8(a6), d1
002426|addq.w|#$1, -$8(a6)
00242A|ext.l|d1
00242C|lsl.l|#$2, d1
00242E|movea.l|d1, a0
002430|adda.l|$a(a6), a0
002434|move.l|(a0), d0
002436|move.l|d0, -$4(a6)
00243A|beq.b|$2418
00243C|tst.l|-$4(a6)
002440|beq.w|$251e
002444|move.l|#$662e, -(a7)
00244A|move.l|-$4(a6), -(a7)
00244E|jsr|$456c.l
002454|addq.w|#$8, a7
002456|move.l|d0, $6488.l
00245C|bne.b|$2484
00245E|move.l|-$4(a6), -(a7)
002462|move.l|#$6604, -(a7)
002468|move.l|#$9794, -(a7)
00246E|jsr|$4030.l
002474|lea.l|$c(a7), a7
002478|moveq|#$1, d0
00247A|move.w|d0, -(a7)
00247C|jsr|$4f68.l
002482|addq.w|#$2, a7
002484|cmpi.w|#$1, -$6(a6)
00248A|beq.b|$2494
00248C|move.l|-$4(a6), $6484.l
002494|clr.w|$992c.l
00249A|moveq|#$3c, d0
00249C|move.w|d0, $993e.l
0024A2|jsr|$8ea.l
0024A8|tst.w|d0
0024AA|bne.b|$24cc
0024AC|cmpi.w|#$1, -$6(a6)
0024B2|beq.b|$251e
0024B4|move.l|$6488.l, -(a7)
0024BA|jsr|$4b66.l
0024C0|addq.w|#$4, a7
0024C2|clr.l|$6488.l
0024C8|bra.w|$240a
0024CC|addq.w|#$1, $992c.l
0024D2|move.l|#$99ea, $99e6.l
0024DC|move.l|#$9958, $9954.l
0024E6|move.l|#$9966, $9962.l
0024F0|move.l|#$9930, -(a7)
0024F6|jsr|$3ff8.l
0024FC|addq.w|#$4, a7
0024FE|tst.w|d0
002500|bne.b|$2508
002502|jsr|$25b4.l
002508|cmpi.w|#$2, $9940.l
002510|bne.w|$240a
002514|jsr|$bba.l
00251A|bra.w|$240a
00251E|clr.l|-(a7)
002520|jsr|$2b86.l
002526|addq.w|#$4, a7
002528|addq.w|#$1, $9940.l
00252E|bra.w|$231a
002532|jsr|$39b2.l
002538|tst.w|$9c4c.l
00253E|beq.b|$25a0
002540|tst.w|$9942.l
002546|beq.b|$2594
002548|move.w|$9c4c.l, -(a7)
00254E|move.l|#$6630, -(a7)
002554|move.l|#$9794, -(a7)
00255A|jsr|$4030.l
002560|lea.l|$a(a7), a7
002564|cmpi.w|#$1, $9c4c.l
00256C|beq.b|$2580
00256E|move.l|#$9794, -(a7)
002574|moveq|#$73, d0
002576|move.w|d0, -(a7)
002578|jsr|$4516.l
00257E|addq.w|#$6, a7
002580|move.l|#$6639, -(a7)
002586|move.l|#$9794, -(a7)
00258C|jsr|$4030.l
002592|addq.w|#$8, a7
002594|moveq|#$1, d0
002596|move.w|d0, -(a7)
002598|jsr|$4f68.l
00259E|addq.w|#$2, a7
0025A0|clr.w|-(a7)
0025A2|jsr|$4f68.l
0025A8|addq.w|#$2, a7
0025AA|movem.l|-$14(a6), d6-d7/a5
0025B0|unlk|a6
0025B2|rts|
0025B4|link.w|a6, #$ffcc
0025B8|movem.l|d7/a4-a5, (a7)
0025BC|move.l|$66e2.l, $994a.l
0025C6|moveq|#$1, d0
0025C8|move.w|d0, $9952.l
0025CE|jsr|$a40.l
0025D4|move.w|d0, d7
0025D6|cmpi.w|#$3b, d0
0025DA|beq.b|$25ce
0025DC|tst.w|d7
0025DE|beq.w|$2abe
0025E2|cmpi.w|#$2f, d7
0025E6|beq.w|$2abe
0025EA|movea.w|d7, a0
0025EC|adda.l|#$648c, a0
0025F2|tst.b|(a0)
0025F4|bne.w|$26c4
0025F8|jsr|$a74.l
0025FE|cmpi.w|#$3a, d0
002602|beq.b|$260a
002604|jsr|$3c48.l
00260A|move.w|d7, d0
00260C|subi.w|#$30, d0
002610|ext.l|d0
002612|lsl.l|#$4, d0
002614|addi.l|#$9aaa, d0
00261A|move.l|d0, -$8(a6)
00261E|tst.w|$9940.l
002624|bne.b|$266e
002626|moveq|#$c, d0
002628|move.w|d0, -(a7)
00262A|jsr|$3d70.l
002630|addq.w|#$2, a7
002632|movea.l|d0, a4
002634|clr.l|(a4)
002636|move.l|$66ea.l, $4(a4)
00263E|move.l|$66e2.l, $8(a4)
002646|movea.l|-$8(a6), a0
00264A|tst.l|$8(a0)
00264E|bne.b|$265a
002650|movea.l|-$8(a6), a0
002654|move.l|a4, $8(a0)
002658|bra.b|$2664
00265A|movea.l|-$8(a6), a1
00265E|movea.l|$c(a1), a0
002662|move.l|a4, (a0)
002664|movea.l|-$8(a6), a0
002668|move.l|a4, $c(a0)
00266C|bra.b|$26b2
00266E|movea.l|-$8(a6), a0
002672|move.l|(a0), d0
002674|movea.l|d0, a4
002676|cmpi.w|#$1, $9940.l
00267E|bne.b|$26a2
002680|move.l|$8(a4), d0
002684|sub.l|$66e2.l, d0
00268A|move.l|d0, $994e.l
002690|move.l|$66ea.l, $4(a4)
002698|move.l|$66e2.l, $8(a4)
0026A0|bra.b|$26b2
0026A2|move.l|$8(a4), -(a7)
0026A6|move.l|$4(a4), -(a7)
0026AA|jsr|$2b5a.l
0026B0|addq.w|#$8, a7
0026B2|movea.l|-$8(a6), a0
0026B6|move.l|a4, $4(a0)
0026BA|movea.l|-$8(a6), a0
0026BE|move.l|(a4), (a0)
0026C0|bra.w|$25ce
0026C4|movea.w|d7, a0
0026C6|adda.l|#$648c, a0
0026CC|cmpi.b|#$ff, (a0)
0026D0|beq.b|$26d8
0026D2|jsr|$3c48.l
0026D8|move.w|d7, -(a7)
0026DA|pea.l|-$22(a6)
0026DE|jsr|$85e.l
0026E4|addq.w|#$6, a7
0026E6|jsr|$a40.l
0026EC|move.w|d0, d7
0026EE|cmpi.w|#$3a, d0
0026F2|bne.w|$27a2
0026F6|moveq|#$1, d0
0026F8|move.w|d0, -(a7)
0026FA|pea.l|-$22(a6)
0026FE|jsr|$938.l
002704|addq.w|#$6, a7
002706|movea.l|d0, a5
002708|cmpa.l|#$66ca, a5
00270E|bne.b|$271c
002710|moveq|#$2e, d0
002712|move.w|d0, -(a7)
002714|jsr|$3b18.l
00271A|addq.w|#$2, a7
00271C|tst.w|$9940.l
002722|bne.b|$273c
002724|tst.w|$16(a5)
002728|beq.b|$273c
00272A|move.b|$15(a5), d0
00272E|ext.w|d0
002730|andi.w|#$2, d0
002734|bne.b|$273c
002736|ori.b|#$4, $15(a5)
00273C|cmpi.w|#$2, $9940.l
002744|beq.b|$2774
002746|move.l|$18(a5), d0
00274A|sub.l|$66e2.l, d0
002750|move.l|d0, $994e.l
002756|moveq|#$1, d0
002758|move.b|d0, $14(a5)
00275C|moveq|#$3, d0
00275E|move.w|d0, $16(a5)
002762|move.l|$66ea.l, $20(a5)
00276A|move.l|$66e2.l, $18(a5)
002772|bra.b|$279c
002774|move.b|$15(a5), d0
002778|ext.w|d0
00277A|andi.w|#$4, d0
00277E|beq.b|$278c
002780|moveq|#$6d, d0
002782|move.w|d0, -(a7)
002784|jsr|$3b18.l
00278A|addq.w|#$2, a7
00278C|move.l|$18(a5), -(a7)
002790|move.l|$20(a5), -(a7)
002794|jsr|$2b5a.l
00279A|addq.w|#$8, a7
00279C|moveq|#$2, d0
00279E|bra.w|$25c8
0027A2|cmpi.w|#$3d, d7
0027A6|bne.w|$2880
0027AA|clr.w|-(a7)
0027AC|pea.l|-$12(a6)
0027B0|jsr|$110.l
0027B6|addq.w|#$6, a7
0027B8|moveq|#$1, d0
0027BA|move.w|d0, -(a7)
0027BC|pea.l|-$22(a6)
0027C0|jsr|$938.l
0027C6|addq.w|#$6, a7
0027C8|movea.l|d0, a5
0027CA|cmpi.l|#$66ca, d0
0027D0|bne.b|$280c
0027D2|pea.l|-$12(a6)
0027D6|jsr|$2ac8.l
0027DC|addq.w|#$4, a7
0027DE|tst.w|d0
0027E0|beq.w|$2874
0027E4|tst.w|$992e.l
0027EA|bne.b|$2802
0027EC|move.l|-$10(a6), d0
0027F0|sub.l|$66e2.l, d0
0027F6|move.l|d0, -(a7)
0027F8|jsr|$2b12.l
0027FE|addq.w|#$4, a7
002800|bra.b|$2874
002802|move.l|-$10(a6), $66e2.l
00280A|bra.b|$2874
00280C|tst.w|$16(a5)
002810|beq.b|$282a
002812|move.b|$15(a5), d0
002816|ext.w|d0
002818|andi.w|#$2, d0
00281C|bne.b|$282a
00281E|moveq|#$6d, d0
002820|move.w|d0, -(a7)
002822|jsr|$3b18.l
002828|addq.w|#$2, a7
00282A|moveq|#$1, d0
00282C|move.b|d0, $14(a5)
002830|move.b|-$11(a6), d0
002834|ext.w|d0
002836|move.w|d0, $16(a5)
00283A|cmpi.b|#$1, -$11(a6)
002840|bne.b|$284a
002842|move.w|-$c(a6), $20(a5)
002848|bra.b|$2868
00284A|cmpi.b|#$3, -$11(a6)
002850|beq.b|$2862
002852|cmpi.b|#$2, -$11(a6)
002858|beq.b|$2862
00285A|cmpi.b|#$5, -$11(a6)
002860|bne.b|$2868
002862|move.l|-$c(a6), $20(a5)
002868|move.l|-$10(a6), $18(a5)
00286E|ori.b|#$2, $15(a5)
002874|move.l|-$10(a6), $994a.l
00287C|bra.w|$279c
002880|move.w|d7, -(a7)
002882|jsr|$ac2.l
002888|addq.w|#$2, a7
00288A|moveq|#$4, d0
00288C|move.w|d0, $9952.l
002892|clr.w|-(a7)
002894|pea.l|-$22(a6)
002898|jsr|$938.l
00289E|addq.w|#$6, a7
0028A0|movea.l|d0, a5
0028A2|move.l|a5, d0
0028A4|bne.b|$28b6
0028A6|moveq|#$6f, d0
0028A8|move.w|d0, -(a7)
0028AA|jsr|$3b18.l
0028B0|addq.w|#$2, a7
0028B2|bra.w|$2abe
0028B6|move.b|$14(a5), d0
0028BA|ext.w|d0
0028BC|subq.w|#$2, d0
0028BE|cmpi.w|#$b, d0
0028C2|bhi.w|$2ab0
0028C6|lsl.w|#$2, d0
0028C8|movea.w|d0, a0
0028CA|adda.l|#$637e, a0
0028D0|movea.l|(a0), a0
0028D2|jmp|(a0)
0028D4|bra.w|$25ce
0028D8|clr.w|-(a7)
0028DA|pea.l|-$12(a6)
0028DE|jsr|$110.l
0028E4|addq.w|#$6, a7
0028E6|cmpi.b|#$4, $14(a5)
0028EC|bne.b|$28fc
0028EE|clr.w|-(a7)
0028F0|pea.l|-$12(a6)
0028F4|jsr|$2fd2.l
0028FA|bra.b|$2908
0028FC|clr.w|-(a7)
0028FE|pea.l|-$12(a6)
002902|jsr|$316c.l
002908|addq.w|#$6, a7
00290A|jsr|$a40.l
002910|move.w|d0, d7
002912|cmpi.w|#$2c, d0
002916|beq.b|$28d8
002918|move.w|d7, -(a7)
00291A|jsr|$ac2.l
002920|addq.w|#$2, a7
002922|cmpi.b|#$4, $14(a5)
002928|bne.b|$2930
00292A|moveq|#$3, d0
00292C|bra.w|$25c8
002930|moveq|#$4, d0
002932|bra.w|$25c8
002936|jsr|$a40.l
00293C|move.w|d0, -$28(a6)
002940|bne.b|$2948
002942|jsr|$3c48.l
002948|move.w|-$28(a6), -(a7)
00294C|jsr|$ad6.l
002952|addq.w|#$2, a7
002954|move.w|d0, d7
002956|blt.b|$292a
002958|move.w|d7, -(a7)
00295A|jsr|$2d5a.l
002960|addq.w|#$2, a7
002962|bra.b|$2948
002964|pea.l|$18(a5)
002968|jsr|$32e.l
00296E|move.l|d0, -(a7)
002970|jsr|$58d4.l
002976|addq.w|#$8, a7
002978|move.l|d0, -$4(a6)
00297C|tst.w|$992e.l
002982|bne.b|$2994
002984|move.l|-$4(a6), -(a7)
002988|jsr|$2b12.l
00298E|addq.w|#$4, a7
002990|bra.w|$279c
002994|move.l|-$4(a6), d0
002998|add.l|d0, $66e2.l
00299E|bra.w|$279c
0029A2|move.l|#$9a6a, -$26(a6)
0029AA|jsr|$a40.l
0029B0|move.w|d0, d7
0029B2|beq.b|$29d2
0029B4|cmpi.l|#$9aa9, -$26(a6)
0029BC|bcc.b|$29c8
0029BE|movea.l|-$26(a6), a0
0029C2|addq.l|#$1, -$26(a6)
0029C6|move.b|d7, (a0)
0029C8|jsr|$a74.l
0029CE|move.w|d0, d7
0029D0|bne.b|$29b4
0029D2|movea.l|-$26(a6), a0
0029D6|clr.b|(a0)
0029D8|move.w|d7, -(a7)
0029DA|jsr|$ac2.l
0029E0|addq.w|#$2, a7
0029E2|moveq|#$3c, d0
0029E4|move.w|d0, $993e.l
0029EA|clr.w|$9952.l
0029F0|bra.w|$25ce
0029F4|moveq|#$ff, d0
0029F6|move.w|d0, -(a7)
0029F8|pea.l|-$22(a6)
0029FC|jsr|$85e.l
002A02|addq.w|#$6, a7
002A04|moveq|#$1, d0
002A06|move.w|d0, -(a7)
002A08|pea.l|-$22(a6)
002A0C|jsr|$938.l
002A12|addq.w|#$6, a7
002A14|movea.l|d0, a0
002A16|ori.b|#$1, $15(a0)
002A1C|jsr|$a40.l
002A22|move.w|d0, d7
002A24|cmpi.w|#$2c, d0
002A28|beq.b|$29f4
002A2A|move.w|d7, -(a7)
002A2C|jsr|$ac2.l
002A32|addq.w|#$2, a7
002A34|bra.w|$25c6
002A38|moveq|#$ff, d0
002A3A|move.w|d0, -(a7)
002A3C|pea.l|-$22(a6)
002A40|jsr|$85e.l
002A46|addq.w|#$6, a7
002A48|jsr|$a40.l
002A4E|cmpi.w|#$2c, d0
002A52|beq.b|$2a5a
002A54|jsr|$3c48.l
002A5A|jsr|$32e.l
002A60|addq.l|#$1, d0
002A62|andi.w|#$fffe, d0
002A66|move.l|d0, -$4(a6)
002A6A|moveq|#$1, d0
002A6C|move.w|d0, -(a7)
002A6E|pea.l|-$22(a6)
002A72|jsr|$938.l
002A78|addq.w|#$6, a7
002A7A|movea.l|d0, a5
002A7C|tst.b|$14(a5)
002A80|bne.w|$25c6
002A84|ori.b|#$1, $15(a5)
002A8A|move.l|-$4(a6), d0
002A8E|cmp.l|$18(a5), d0
002A92|ble.w|$25c6
002A96|move.l|-$4(a6), $18(a5)
002A9C|bra.w|$25c6
002AA0|move.l|$18(a5), -(a7)
002AA4|jsr|$2b86.l
002AAA|addq.w|#$4, a7
002AAC|bra.w|$25c6
002AB0|move.l|a5, -(a7)
002AB2|jsr|$e08.l
002AB8|addq.w|#$4, a7
002ABA|bra.w|$25ce
002ABE|movem.l|-$34(a6), d7/a4-a5
002AC4|unlk|a6
002AC6|rts|
002AC8|link.w|a6, #$fffc
002ACC|movem.l|a5, (a7)
002AD0|movea.l|$8(a6), a5
002AD4|cmpi.b|#$3, $1(a5)
002ADA|bne.b|$2ae8
002ADC|move.l|$6(a5), d0
002AE0|cmp.l|$66ea.l, d0
002AE6|beq.b|$2af2
002AE8|jsr|$3c20.l
002AEE|clr.w|d0
002AF0|bra.b|$2b08
002AF2|move.l|$2(a5), d0
002AF6|cmp.l|$66e2.l, d0
002AFC|bge.b|$2b06
002AFE|jsr|$3c34.l
002B04|bra.b|$2aee
002B06|moveq|#$1, d0
002B08|movem.l|-$4(a6), a5
002B0E|unlk|a6
002B10|rts|
002B12|link.w|a6, #$0
002B16|move.l|$8(a6), d0
002B1A|subq.l|#$1, $8(a6)
002B1E|tst.l|d0
002B20|beq.b|$2b2e
002B22|clr.w|-(a7)
002B24|jsr|$2d5a.l
002B2A|addq.w|#$2, a7
002B2C|bra.b|$2b16
002B2E|unlk|a6
002B30|rts|
002B32|link.w|a6, #$0
002B36|move.l|#$6645, -(a7)
002B3C|move.l|#$9794, -(a7)
002B42|jsr|$4030.l
002B48|addq.w|#$8, a7
002B4A|moveq|#$1, d0
002B4C|move.w|d0, -(a7)
002B4E|jsr|$4f68.l
002B54|addq.w|#$2, a7
002B56|unlk|a6
002B58|rts|
002B5A|link.w|a6, #$0
002B5E|move.l|$66ea.l, d0
002B64|cmp.l|$8(a6), d0
002B68|bne.b|$2b76
002B6A|move.l|$66e2.l, d0
002B70|cmp.l|$c(a6), d0
002B74|beq.b|$2b82
002B76|moveq|#$70, d0
002B78|move.w|d0, -(a7)
002B7A|jsr|$3b18.l
002B80|addq.w|#$2, a7
002B82|unlk|a6
002B84|rts|
002B86|link.w|a6, #$fff8
002B8A|movem.l|a4-a5, (a7)
002B8E|movea.l|$8(a6), a5
002B92|movea.l|$66ea.l, a4
002B98|move.l|a4, d0
002B9A|beq.b|$2bb2
002B9C|move.l|$994e.l, $e(a4)
002BA4|move.l|$66e2.l, d0
002BAA|sub.l|$a(a4), d0
002BAE|move.l|d0, $6(a4)
002BB2|move.l|a5, d0
002BB4|beq.b|$2bd2
002BB6|move.l|a5, $66ea.l
002BBC|move.l|$6(a5), d0
002BC0|add.l|$a(a5), d0
002BC4|move.l|d0, $66e2.l
002BCA|move.l|$e(a5), $994e.l
002BD2|jsr|$2d26.l
002BD8|cmpi.w|#$2, $9940.l
002BE0|bne.b|$2bf2
002BE2|move.w|#$3e8, -(a7)
002BE6|move.w|#$3e8, -(a7)
002BEA|jsr|$362e.l
002BF0|addq.w|#$4, a7
002BF2|movem.l|-$8(a6), a4-a5
002BF8|unlk|a6
002BFA|rts|
002BFC|link.w|a6, #$fff8
002C00|movem.l|d7/a5, (a7)
002C04|clr.w|d7
002C06|cmp.w|$9c4a.l, d7
002C0C|bge.b|$2c34
002C0E|move.w|d7, d1
002C10|ext.l|d1
002C12|lsl.l|#$2, d1
002C14|movea.l|d1, a0
002C16|adda.l|#$9c4e, a0
002C1C|move.l|(a0), d0
002C1E|movea.l|d0, a5
002C20|move.l|a5, d0
002C22|beq.b|$2c30
002C24|clr.l|$e(a5)
002C28|clr.l|$6(a5)
002C2C|movea.l|(a5), a5
002C2E|bra.b|$2c20
002C30|addq.w|#$1, d7
002C32|bra.b|$2c06
002C34|movem.l|-$8(a6), d7/a5
002C3A|unlk|a6
002C3C|rts|
002C3E|link.w|a6, #$ffee
002C42|movem.l|a3-a5, (a7)
002C46|clr.l|-$4(a6)
002C4A|clr.w|-$6(a6)
002C4E|move.w|-$6(a6), d0
002C52|cmp.w|$9c4a.l, d0
002C58|bge.b|$2c90
002C5A|move.w|-$6(a6), d1
002C5E|ext.l|d1
002C60|lsl.l|#$2, d1
002C62|movea.l|d1, a0
002C64|adda.l|#$9c4e, a0
002C6A|move.l|(a0), d0
002C6C|movea.l|d0, a4
002C6E|move.l|a4, d0
002C70|beq.b|$2c8a
002C72|move.l|-$4(a6), $a(a4)
002C78|move.l|$6(a4), d0
002C7C|addq.l|#$1, d0
002C7E|andi.w|#$fffe, d0
002C82|add.l|d0, -$4(a6)
002C86|movea.l|(a4), a4
002C88|bra.b|$2c6e
002C8A|addq.w|#$1, -$6(a6)
002C8E|bra.b|$2c4e
002C90|clr.w|-$6(a6)
002C94|cmpi.w|#$a, -$6(a6)
002C9A|bge.b|$2cce
002C9C|move.w|-$6(a6), d1
002CA0|ext.l|d1
002CA2|lsl.l|#$4, d1
002CA4|movea.l|d1, a0
002CA6|adda.l|#$9ab2, a0
002CAC|move.l|(a0), d0
002CAE|movea.l|d0, a3
002CB0|move.l|a3, d0
002CB2|beq.b|$2cc8
002CB4|movea.l|$4(a3), a4
002CB8|move.l|a4, d0
002CBA|beq.b|$2cc4
002CBC|move.l|$a(a4), d0
002CC0|add.l|d0, $8(a3)
002CC4|movea.l|(a3), a3
002CC6|bra.b|$2cb0
002CC8|addq.w|#$1, -$6(a6)
002CCC|bra.b|$2c94
002CCE|clr.w|-$6(a6)
002CD2|cmpi.w|#$40, -$6(a6)
002CD8|bge.b|$2d1c
002CDA|move.w|-$6(a6), d1
002CDE|ext.l|d1
002CE0|lsl.l|#$2, d1
002CE2|movea.l|d1, a0
002CE4|adda.l|#$9b4a, a0
002CEA|move.l|(a0), d0
002CEC|movea.l|d0, a5
002CEE|move.l|a5, d0
002CF0|beq.b|$2d16
002CF2|cmpi.b|#$1, $14(a5)
002CF8|bne.b|$2d12
002CFA|cmpi.w|#$3, $16(a5)
002D00|bne.b|$2d12
002D02|movea.l|$20(a5), a4
002D06|move.l|a4, d0
002D08|beq.b|$2d12
002D0A|move.l|$a(a4), d0
002D0E|add.l|d0, $18(a5)
002D12|movea.l|(a5), a5
002D14|bra.b|$2cee
002D16|addq.w|#$1, -$6(a6)
002D1A|bra.b|$2cd2
002D1C|movem.l|-$12(a6), a3-a5
002D22|unlk|a6
002D24|rts|
002D26|link.w|a6, #$fffc
002D2A|movem.l|a5, (a7)
002D2E|clr.w|$992e.l
002D34|movea.l|$66ea.l, a5
002D3A|cmpi.w|#$2, $4(a5)
002D40|beq.b|$2d4a
002D42|cmpi.w|#$5, $4(a5)
002D48|bne.b|$2d50
002D4A|addq.w|#$1, $992e.l
002D50|movem.l|-$4(a6), a5
002D56|unlk|a6
002D58|rts|
002D5A|link.w|a6, #$0
002D5E|cmpi.w|#$2, $9940.l
002D66|bne.b|$2dbc
002D68|tst.w|$992e.l
002D6E|beq.b|$2d7e
002D70|moveq|#$73, d0
002D72|move.w|d0, -(a7)
002D74|jsr|$3b18.l
002D7A|addq.w|#$2, a7
002D7C|bra.b|$2dbc
002D7E|cmpi.l|#$9a6a, $99e6.l
002D88|bcc.b|$2d9c
002D8A|movea.l|$99e6.l, a0
002D90|addq.l|#$1, $99e6.l
002D96|move.w|$8(a6), d0
002D9A|move.b|d0, (a0)
002D9C|clr.w|-(a7)
002D9E|moveq|#$1, d0
002DA0|move.w|d0, -(a7)
002DA2|jsr|$362e.l
002DA8|addq.w|#$4, a7
002DAA|movea.l|$6672.l, a0
002DB0|addq.l|#$1, $6672.l
002DB6|move.w|$8(a6), d0
002DBA|move.b|d0, (a0)
002DBC|addq.l|#$1, $66e2.l
002DC2|unlk|a6
002DC4|rts|
002DC6|link.w|a6, #$0
002DCA|cmpi.w|#$2, $9940.l
002DD2|bne.w|$2e70
002DD6|tst.w|$992e.l
002DDC|beq.b|$2dee
002DDE|moveq|#$73, d0
002DE0|move.w|d0, -(a7)
002DE2|jsr|$3b18.l
002DE8|addq.w|#$2, a7
002DEA|bra.w|$2e70
002DEE|cmpi.l|#$9a6a, $99e6.l
002DF8|bcc.b|$2e12
002DFA|movea.l|$99e6.l, a0
002E00|addq.l|#$1, $99e6.l
002E06|move.w|$8(a6), d0
002E0A|asr.w|#$8, d0
002E0C|andi.w|#$ff, d0
002E10|move.b|d0, (a0)
002E12|cmpi.l|#$9a6a, $99e6.l
002E1C|bcc.b|$2e34
002E1E|movea.l|$99e6.l, a0
002E24|addq.l|#$1, $99e6.l
002E2A|move.w|$8(a6), d0
002E2E|andi.w|#$ff, d0
002E32|move.b|d0, (a0)
002E34|clr.w|-(a7)
002E36|moveq|#$2, d0
002E38|move.w|d0, -(a7)
002E3A|jsr|$362e.l
002E40|addq.w|#$4, a7
002E42|movea.l|$6672.l, a0
002E48|addq.l|#$1, $6672.l
002E4E|move.w|$8(a6), d0
002E52|asr.w|#$8, d0
002E54|andi.w|#$ff, d0
002E58|move.b|d0, (a0)
002E5A|movea.l|$6672.l, a0
002E60|addq.l|#$1, $6672.l
002E66|move.w|$8(a6), d0
002E6A|andi.w|#$ff, d0
002E6E|move.b|d0, (a0)
002E70|addq.l|#$2, $66e2.l
002E76|unlk|a6
002E78|rts|
002E7A|link.w|a6, #$0
002E7E|cmpi.w|#$2, $9940.l
002E86|bne.w|$2fc8
002E8A|tst.w|$992e.l
002E90|beq.b|$2ea2
002E92|moveq|#$73, d0
002E94|move.w|d0, -(a7)
002E96|jsr|$3b18.l
002E9C|addq.w|#$2, a7
002E9E|bra.w|$2fc8
002EA2|cmpi.l|#$9a6a, $99e6.l
002EAC|bcc.b|$2ece
002EAE|movea.l|$99e6.l, a0
002EB4|addq.l|#$1, $99e6.l
002EBA|move.l|$8(a6), d0
002EBE|asr.l|#$8, d0
002EC0|asr.l|#$8, d0
002EC2|andi.w|#$ffff, d0
002EC6|asr.w|#$8, d0
002EC8|andi.w|#$ff, d0
002ECC|move.b|d0, (a0)
002ECE|cmpi.l|#$9a6a, $99e6.l
002ED8|bcc.b|$2ef8
002EDA|movea.l|$99e6.l, a0
002EE0|addq.l|#$1, $99e6.l
002EE6|move.l|$8(a6), d0
002EEA|asr.l|#$8, d0
002EEC|asr.l|#$8, d0
002EEE|andi.w|#$ffff, d0
002EF2|andi.w|#$ff, d0
002EF6|move.b|d0, (a0)
002EF8|cmpi.l|#$9a6a, $99e6.l
002F02|bcc.b|$2f20
002F04|movea.l|$99e6.l, a0
002F0A|addq.l|#$1, $99e6.l
002F10|move.l|$8(a6), d0
002F14|andi.w|#$ffff, d0
002F18|asr.w|#$8, d0
002F1A|andi.w|#$ff, d0
002F1E|move.b|d0, (a0)
002F20|cmpi.l|#$9a6a, $99e6.l
002F2A|bcc.b|$2f46
002F2C|movea.l|$99e6.l, a0
002F32|addq.l|#$1, $99e6.l
002F38|move.l|$8(a6), d0
002F3C|andi.w|#$ffff, d0
002F40|andi.w|#$ff, d0
002F44|move.b|d0, (a0)
002F46|clr.w|-(a7)
002F48|moveq|#$4, d0
002F4A|move.w|d0, -(a7)
002F4C|jsr|$362e.l
002F52|addq.w|#$4, a7
002F54|movea.l|$6672.l, a0
002F5A|addq.l|#$1, $6672.l
002F60|move.l|$8(a6), d0
002F64|asr.l|#$8, d0
002F66|asr.l|#$8, d0
002F68|andi.w|#$ffff, d0
002F6C|asr.w|#$8, d0
002F6E|andi.w|#$ff, d0
002F72|move.b|d0, (a0)
002F74|movea.l|$6672.l, a0
002F7A|addq.l|#$1, $6672.l
002F80|move.l|$8(a6), d0
002F84|asr.l|#$8, d0
002F86|asr.l|#$8, d0
002F88|andi.w|#$ffff, d0
002F8C|andi.w|#$ff, d0
002F90|move.b|d0, (a0)
002F92|movea.l|$6672.l, a0
002F98|addq.l|#$1, $6672.l
002F9E|move.l|$8(a6), d0
002FA2|andi.w|#$ffff, d0
002FA6|asr.w|#$8, d0
002FA8|andi.w|#$ff, d0
002FAC|move.b|d0, (a0)
002FAE|movea.l|$6672.l, a0
002FB4|addq.l|#$1, $6672.l
002FBA|move.l|$8(a6), d0
002FBE|andi.w|#$ffff, d0
002FC2|andi.w|#$ff, d0
002FC6|move.b|d0, (a0)
002FC8|addq.l|#$4, $66e2.l
002FCE|unlk|a6
002FD0|rts|
002FD2|link.w|a6, #$fff2
002FD6|movem.l|d6-d7/a5, (a7)
002FDA|movea.l|$8(a6), a5
002FDE|cmpi.w|#$2, $9940.l
002FE6|bne.w|$315c
002FEA|tst.w|$992e.l
002FF0|beq.b|$3002
002FF2|moveq|#$73, d0
002FF4|move.w|d0, -(a7)
002FF6|jsr|$3b18.l
002FFC|addq.w|#$2, a7
002FFE|bra.w|$315c
003002|move.b|$1(a5), d0
003006|ext.w|d0
003008|move.w|d0, -$2(a6)
00300C|cmpi.w|#$4, -$2(a6)
003012|beq.b|$301c
003014|cmpi.w|#$1, -$2(a6)
00301A|bne.b|$3020
00301C|clr.w|-$2(a6)
003020|cmpi.w|#$5, -$2(a6)
003026|bne.b|$302e
003028|moveq|#$2, d0
00302A|move.w|d0, -$2(a6)
00302E|move.l|$2(a5), d7
003032|tst.w|$c(a6)
003036|beq.b|$305a
003038|move.l|$66e2.l, d0
00303E|addq.l|#$1, d0
003040|sub.l|d0, d7
003042|cmpi.w|#$2, -$2(a6)
003048|beq.b|$305a
00304A|move.w|d7, d0
00304C|move.w|d0, -(a7)
00304E|jsr|$2d5a.l
003054|addq.w|#$2, a7
003056|bra.w|$3162
00305A|cmpi.l|#$9a6a, $99e6.l
003064|bcc.b|$3076
003066|movea.l|$99e6.l, a0
00306C|addq.l|#$1, $99e6.l
003072|move.w|d7, d0
003074|move.b|d0, (a0)
003076|tst.w|-$2(a6)
00307A|bne.b|$30c2
00307C|clr.w|d6
00307E|tst.w|$c(a6)
003082|beq.b|$3086
003084|moveq|#$5, d6
003086|move.w|d6, -(a7)
003088|moveq|#$1, d0
00308A|move.w|d0, -(a7)
00308C|jsr|$362e.l
003092|addq.w|#$4, a7
003094|movea.l|$6672.l, a0
00309A|addq.l|#$1, $6672.l
0030A0|move.w|d7, d0
0030A2|move.b|d0, (a0)
0030A4|tst.w|$c(a6)
0030A8|beq.w|$315c
0030AC|move.l|$66e2.l, -(a7)
0030B2|moveq|#$19, d0
0030B4|move.w|d0, -(a7)
0030B6|jsr|$375c.l
0030BC|addq.w|#$6, a7
0030BE|bra.w|$315c
0030C2|moveq|#$5, d6
0030C4|cmpi.w|#$2, -$2(a6)
0030CA|bne.b|$30ce
0030CC|moveq|#$7, d6
0030CE|move.w|d6, -(a7)
0030D0|moveq|#$1, d0
0030D2|move.w|d0, -(a7)
0030D4|jsr|$362e.l
0030DA|addq.w|#$4, a7
0030DC|movea.l|$6672.l, a0
0030E2|addq.l|#$1, $6672.l
0030E8|move.w|d7, d0
0030EA|move.b|d0, (a0)
0030EC|clr.w|d6
0030EE|tst.w|$c(a6)
0030F2|beq.b|$30f8
0030F4|ori.w|#$10, d6
0030F8|cmpi.w|#$2, -$2(a6)
0030FE|bne.b|$3106
003100|ori.w|#$7, d6
003104|bra.b|$3110
003106|movea.l|$6(a5), a0
00310A|move.w|$4(a0), d1
00310E|or.w|d1, d6
003110|move.l|$66e2.l, -(a7)
003116|move.w|d6, -(a7)
003118|jsr|$375c.l
00311E|addq.w|#$6, a7
003120|cmpi.w|#$2, -$2(a6)
003126|bne.b|$315c
003128|movea.l|$6(a5), a0
00312C|move.w|$1c(a0), d0
003130|move.w|d0, d6
003132|movea.l|$6676.l, a0
003138|addq.l|#$1, $6676.l
00313E|move.w|d6, d0
003140|andi.w|#$ff, d0
003144|move.b|d0, (a0)
003146|movea.l|$6676.l, a0
00314C|addq.l|#$1, $6676.l
003152|move.w|d6, d0
003154|asr.w|#$8, d0
003156|andi.w|#$ff, d0
00315A|move.b|d0, (a0)
00315C|addq.l|#$1, $66e2.l
003162|movem.l|-$e(a6), d6-d7/a5
003168|unlk|a6
00316A|rts|
00316C|link.w|a6, #$fff2
003170|movem.l|d6-d7/a5, (a7)
003174|movea.l|$8(a6), a5
003178|cmpi.w|#$2, $9940.l
003180|bne.w|$334c
003184|tst.w|$992e.l
00318A|beq.b|$319c
00318C|moveq|#$73, d0
00318E|move.w|d0, -(a7)
003190|jsr|$3b18.l
003196|addq.w|#$2, a7
003198|bra.w|$334c
00319C|move.b|$1(a5), d0
0031A0|ext.w|d0
0031A2|move.w|d0, -$2(a6)
0031A6|cmpi.w|#$4, -$2(a6)
0031AC|beq.b|$31b6
0031AE|cmpi.w|#$1, -$2(a6)
0031B4|bne.b|$31ba
0031B6|clr.w|-$2(a6)
0031BA|cmpi.w|#$5, -$2(a6)
0031C0|bne.b|$31c8
0031C2|moveq|#$2, d0
0031C4|move.w|d0, -$2(a6)
0031C8|move.l|$2(a5), d7
0031CC|tst.w|$c(a6)
0031D0|beq.b|$31f0
0031D2|sub.l|$66e2.l, d7
0031D8|cmpi.w|#$2, -$2(a6)
0031DE|beq.b|$31f0
0031E0|move.w|d7, d0
0031E2|move.w|d0, -(a7)
0031E4|jsr|$2dc6.l
0031EA|addq.w|#$2, a7
0031EC|bra.w|$3352
0031F0|cmpi.l|#$9a6a, $99e6.l
0031FA|bcc.b|$3212
0031FC|movea.l|$99e6.l, a0
003202|addq.l|#$1, $99e6.l
003208|move.w|d7, d0
00320A|asr.w|#$8, d0
00320C|andi.w|#$ff, d0
003210|move.b|d0, (a0)
003212|cmpi.l|#$9a6a, $99e6.l
00321C|bcc.b|$3232
00321E|movea.l|$99e6.l, a0
003224|addq.l|#$1, $99e6.l
00322A|move.w|d7, d0
00322C|andi.w|#$ff, d0
003230|move.b|d0, (a0)
003232|tst.w|-$2(a6)
003236|bne.b|$3298
003238|clr.w|d6
00323A|tst.w|$c(a6)
00323E|beq.b|$3242
003240|moveq|#$5, d6
003242|move.w|d6, -(a7)
003244|moveq|#$2, d0
003246|move.w|d0, -(a7)
003248|jsr|$362e.l
00324E|addq.w|#$4, a7
003250|movea.l|$6672.l, a0
003256|addq.l|#$1, $6672.l
00325C|move.w|d7, d0
00325E|asr.w|#$8, d0
003260|andi.w|#$ff, d0
003264|move.b|d0, (a0)
003266|movea.l|$6672.l, a0
00326C|addq.l|#$1, $6672.l
003272|move.w|d7, d0
003274|andi.w|#$ff, d0
003278|move.b|d0, (a0)
00327A|tst.w|$c(a6)
00327E|beq.w|$334c
003282|move.l|$66e2.l, -(a7)
003288|moveq|#$39, d0
00328A|move.w|d0, -(a7)
00328C|jsr|$375c.l
003292|addq.w|#$6, a7
003294|bra.w|$334c
003298|moveq|#$5, d6
00329A|cmpi.w|#$2, -$2(a6)
0032A0|bne.b|$32a4
0032A2|moveq|#$7, d6
0032A4|move.w|d6, -(a7)
0032A6|moveq|#$2, d0
0032A8|move.w|d0, -(a7)
0032AA|jsr|$362e.l
0032B0|addq.w|#$4, a7
0032B2|movea.l|$6672.l, a0
0032B8|addq.l|#$1, $6672.l
0032BE|move.w|d7, d0
0032C0|asr.w|#$8, d0
0032C2|andi.w|#$ff, d0
0032C6|move.b|d0, (a0)
0032C8|movea.l|$6672.l, a0
0032CE|addq.l|#$1, $6672.l
0032D4|move.w|d7, d0
0032D6|andi.w|#$ff, d0
0032DA|move.b|d0, (a0)
0032DC|moveq|#$20, d6
0032DE|tst.w|$c(a6)
0032E2|beq.b|$32e8
0032E4|ori.w|#$10, d6
0032E8|cmpi.w|#$2, -$2(a6)
0032EE|bne.b|$32f6
0032F0|ori.w|#$7, d6
0032F4|bra.b|$3300
0032F6|movea.l|$6(a5), a0
0032FA|move.w|$4(a0), d1
0032FE|or.w|d1, d6
003300|move.l|$66e2.l, -(a7)
003306|move.w|d6, -(a7)
003308|jsr|$375c.l
00330E|addq.w|#$6, a7
003310|cmpi.w|#$2, -$2(a6)
003316|bne.b|$334c
003318|movea.l|$6(a5), a0
00331C|move.w|$1c(a0), d0
003320|move.w|d0, d6
003322|movea.l|$6676.l, a0
003328|addq.l|#$1, $6676.l
00332E|move.w|d6, d0
003330|andi.w|#$ff, d0
003334|move.b|d0, (a0)
003336|movea.l|$6676.l, a0
00333C|addq.l|#$1, $6676.l
003342|move.w|d6, d0
003344|asr.w|#$8, d0
003346|andi.w|#$ff, d0
00334A|move.b|d0, (a0)
00334C|addq.l|#$2, $66e2.l
003352|movem.l|-$e(a6), d6-d7/a5
003358|unlk|a6
00335A|rts|
00335C|link.w|a6, #$fff2
003360|movem.l|d6-d7/a5, (a7)
003364|movea.l|$8(a6), a5
003368|cmpi.w|#$2, $9940.l
003370|bne.w|$361e
003374|tst.w|$992e.l
00337A|beq.b|$338c
00337C|moveq|#$73, d0
00337E|move.w|d0, -(a7)
003380|jsr|$3b18.l
003386|addq.w|#$2, a7
003388|bra.w|$361e
00338C|move.b|$1(a5), d0
003390|ext.w|d0
003392|move.w|d0, -$2(a6)
003396|cmpi.w|#$4, -$2(a6)
00339C|beq.b|$33a6
00339E|cmpi.w|#$1, -$2(a6)
0033A4|bne.b|$33aa
0033A6|clr.w|-$2(a6)
0033AA|cmpi.w|#$5, -$2(a6)
0033B0|bne.b|$33b8
0033B2|moveq|#$2, d0
0033B4|move.w|d0, -$2(a6)
0033B8|move.l|$2(a5), d7
0033BC|tst.w|$c(a6)
0033C0|beq.b|$33e2
0033C2|move.l|$66e2.l, d0
0033C8|addq.l|#$2, d0
0033CA|sub.l|d0, d7
0033CC|cmpi.w|#$2, -$2(a6)
0033D2|beq.b|$33e2
0033D4|move.l|d7, -(a7)
0033D6|jsr|$2e7a.l
0033DC|addq.w|#$4, a7
0033DE|bra.w|$3624
0033E2|cmpi.l|#$9a6a, $99e6.l
0033EC|bcc.b|$340c
0033EE|movea.l|$99e6.l, a0
0033F4|addq.l|#$1, $99e6.l
0033FA|move.l|d7, d0
0033FC|asr.l|#$8, d0
0033FE|asr.l|#$8, d0
003400|andi.w|#$ffff, d0
003404|asr.w|#$8, d0
003406|andi.w|#$ff, d0
00340A|move.b|d0, (a0)
00340C|cmpi.l|#$9a6a, $99e6.l
003416|bcc.b|$3434
003418|movea.l|$99e6.l, a0
00341E|addq.l|#$1, $99e6.l
003424|move.l|d7, d0
003426|asr.l|#$8, d0
003428|asr.l|#$8, d0
00342A|andi.w|#$ffff, d0
00342E|andi.w|#$ff, d0
003432|move.b|d0, (a0)
003434|cmpi.l|#$9a6a, $99e6.l
00343E|bcc.b|$345a
003440|movea.l|$99e6.l, a0
003446|addq.l|#$1, $99e6.l
00344C|move.l|d7, d0
00344E|andi.w|#$ffff, d0
003452|asr.w|#$8, d0
003454|andi.w|#$ff, d0
003458|move.b|d0, (a0)
00345A|cmpi.l|#$9a6a, $99e6.l
003464|bcc.b|$347e
003466|movea.l|$99e6.l, a0
00346C|addq.l|#$1, $99e6.l
003472|move.l|d7, d0
003474|andi.w|#$ffff, d0
003478|andi.w|#$ff, d0
00347C|move.b|d0, (a0)
00347E|tst.w|-$2(a6)
003482|bne.w|$3528
003486|clr.w|d6
003488|tst.w|$c(a6)
00348C|beq.b|$3490
00348E|moveq|#$5, d6
003490|move.w|d6, -(a7)
003492|moveq|#$4, d0
003494|move.w|d0, -(a7)
003496|jsr|$362e.l
00349C|addq.w|#$4, a7
00349E|movea.l|$6672.l, a0
0034A4|addq.l|#$1, $6672.l
0034AA|move.l|d7, d0
0034AC|asr.l|#$8, d0
0034AE|asr.l|#$8, d0
0034B0|andi.w|#$ffff, d0
0034B4|asr.w|#$8, d0
0034B6|andi.w|#$ff, d0
0034BA|move.b|d0, (a0)
0034BC|movea.l|$6672.l, a0
0034C2|addq.l|#$1, $6672.l
0034C8|move.l|d7, d0
0034CA|asr.l|#$8, d0
0034CC|asr.l|#$8, d0
0034CE|andi.w|#$ffff, d0
0034D2|andi.w|#$ff, d0
0034D6|move.b|d0, (a0)
0034D8|movea.l|$6672.l, a0
0034DE|addq.l|#$1, $6672.l
0034E4|move.l|d7, d0
0034E6|andi.w|#$ffff, d0
0034EA|asr.w|#$8, d0
0034EC|andi.w|#$ff, d0
0034F0|move.b|d0, (a0)
0034F2|movea.l|$6672.l, a0
0034F8|addq.l|#$1, $6672.l
0034FE|move.l|d7, d0
003500|andi.w|#$ffff, d0
003504|andi.w|#$ff, d0
003508|move.b|d0, (a0)
00350A|tst.w|$c(a6)
00350E|beq.w|$361e
003512|move.l|$66e2.l, -(a7)
003518|moveq|#$59, d0
00351A|move.w|d0, -(a7)
00351C|jsr|$375c.l
003522|addq.w|#$6, a7
003524|bra.w|$361e
003528|moveq|#$5, d6
00352A|cmpi.w|#$2, -$2(a6)
003530|bne.b|$3534
003532|moveq|#$7, d6
003534|move.w|d6, -(a7)
003536|moveq|#$4, d0
003538|move.w|d0, -(a7)
00353A|jsr|$362e.l
003540|addq.w|#$4, a7
003542|movea.l|$6672.l, a0
003548|addq.l|#$1, $6672.l
00354E|move.l|d7, d0
003550|asr.l|#$8, d0
003552|asr.l|#$8, d0
003554|andi.w|#$ffff, d0
003558|asr.w|#$8, d0
00355A|andi.w|#$ff, d0
00355E|move.b|d0, (a0)
003560|movea.l|$6672.l, a0
003566|addq.l|#$1, $6672.l
00356C|move.l|d7, d0
00356E|asr.l|#$8, d0
003570|asr.l|#$8, d0
003572|andi.w|#$ffff, d0
003576|andi.w|#$ff, d0
00357A|move.b|d0, (a0)
00357C|movea.l|$6672.l, a0
003582|addq.l|#$1, $6672.l
003588|move.l|d7, d0
00358A|andi.w|#$ffff, d0
00358E|asr.w|#$8, d0
003590|andi.w|#$ff, d0
003594|move.b|d0, (a0)
003596|movea.l|$6672.l, a0
00359C|addq.l|#$1, $6672.l
0035A2|move.l|d7, d0
0035A4|andi.w|#$ffff, d0
0035A8|andi.w|#$ff, d0
0035AC|move.b|d0, (a0)
0035AE|moveq|#$40, d6
0035B0|tst.w|$c(a6)
0035B4|beq.b|$35ba
0035B6|ori.w|#$10, d6
0035BA|cmpi.w|#$2, -$2(a6)
0035C0|bne.b|$35c8
0035C2|ori.w|#$7, d6
0035C6|bra.b|$35d2
0035C8|movea.l|$6(a5), a0
0035CC|move.w|$4(a0), d1
0035D0|or.w|d1, d6
0035D2|move.l|$66e2.l, -(a7)
0035D8|move.w|d6, -(a7)
0035DA|jsr|$375c.l
0035E0|addq.w|#$6, a7
0035E2|cmpi.w|#$2, -$2(a6)
0035E8|bne.b|$361e
0035EA|movea.l|$6(a5), a0
0035EE|move.w|$1c(a0), d0
0035F2|move.w|d0, d6
0035F4|movea.l|$6676.l, a0
0035FA|addq.l|#$1, $6676.l
003600|move.w|d6, d0
003602|andi.w|#$ff, d0
003606|move.b|d0, (a0)
003608|movea.l|$6676.l, a0
00360E|addq.l|#$1, $6676.l
003614|move.w|d6, d0
003616|asr.w|#$8, d0
003618|andi.w|#$ff, d0
00361C|move.b|d0, (a0)
00361E|addq.l|#$4, $66e2.l
003624|movem.l|-$e(a6), d6-d7/a5
00362A|unlk|a6
00362C|rts|
00362E|link.w|a6, #$fff4
003632|movem.l|d6-d7, (a7)
003636|move.w|$8(a6), d0
00363A|ext.l|d0
00363C|add.l|$6672.l, d0
003642|cmpi.l|#$9d3e, d0
003648|bhi.b|$3660
00364A|move.w|$a(a6), d0
00364E|ext.l|d0
003650|add.l|$6676.l, d0
003656|cmpi.l|#$9dbe, d0
00365C|bls.w|$3732
003660|move.l|$6672.l, d0
003666|subi.l|#$9cbe, d0
00366C|move.w|d0, d7
00366E|beq.w|$3728
003672|move.l|$9c7e.l, d0
003678|addi.l|#$30, d0
00367E|move.l|d0, -$4(a6)
003682|movea.l|$9cba.l, a0
003688|move.w|$4(a0), d0
00368C|move.w|d0, d6
00368E|cmpi.w|#$2, d6
003692|ble.b|$36ae
003694|move.l|$9c9a.l, d0
00369A|sub.l|d0, -$4(a6)
00369E|cmpi.w|#$5, d6
0036A2|ble.b|$36ae
0036A4|move.l|$9ca6.l, d0
0036AA|sub.l|d0, -$4(a6)
0036AE|clr.w|-(a7)
0036B0|move.l|-$4(a6), -(a7)
0036B4|move.l|$9c76.l, -(a7)
0036BA|jsr|$46c8.l
0036C0|lea.l|$a(a7), a7
0036C4|move.w|d7, -(a7)
0036C6|moveq|#$1, d0
0036C8|move.w|d0, -(a7)
0036CA|move.l|#$9cbe, -(a7)
0036D0|jsr|$3ac6.l
0036D6|addq.w|#$8, a7
0036D8|move.l|$6676.l, d0
0036DE|subi.l|#$9d3e, d0
0036E4|move.w|d0, d7
0036E6|beq.b|$3728
0036E8|clr.w|-(a7)
0036EA|move.l|$9c86.l, -(a7)
0036F0|move.l|$9c76.l, -(a7)
0036F6|jsr|$46c8.l
0036FC|lea.l|$a(a7), a7
003700|move.w|d7, -(a7)
003702|moveq|#$1, d0
003704|move.w|d0, -(a7)
003706|move.l|#$9d3e, -(a7)
00370C|jsr|$3ac6.l
003712|addq.w|#$8, a7
003714|clr.l|d0
003716|move.w|d7, d0
003718|add.l|d0, $9c86.l
00371E|move.l|#$9d3e, $6676.l
003728|move.l|#$9cbe, $6672.l
003732|cmpi.l|#$9cbe, $6672.l
00373C|bne.b|$3752
00373E|move.l|$66e2.l, $9c7e.l
003748|move.l|$66ea.l, $9cba.l
003752|movem.l|-$c(a6), d6-d7
003758|unlk|a6
00375A|rts|
00375C|link.w|a6, #$0
003760|movea.l|$6676.l, a0
003766|addq.l|#$1, $6676.l
00376C|move.w|$8(a6), d0
003770|move.b|d0, (a0)
003772|movea.l|$6676.l, a0
003778|addq.l|#$1, $6676.l
00377E|move.l|$a(a6), d0
003782|asr.l|#$8, d0
003784|asr.l|#$8, d0
003786|andi.w|#$ffff, d0
00378A|andi.w|#$ff, d0
00378E|move.b|d0, (a0)
003790|movea.l|$6676.l, a0
003796|addq.l|#$1, $6676.l
00379C|move.l|$a(a6), d0
0037A0|asr.l|#$8, d0
0037A2|asr.l|#$8, d0
0037A4|andi.w|#$ffff, d0
0037A8|asr.w|#$8, d0
0037AA|andi.w|#$ff, d0
0037AE|move.b|d0, (a0)
0037B0|movea.l|$6676.l, a0
0037B6|addq.l|#$1, $6676.l
0037BC|move.l|$a(a6), d0
0037C0|andi.w|#$ffff, d0
0037C4|andi.w|#$ff, d0
0037C8|move.b|d0, (a0)
0037CA|movea.l|$6676.l, a0
0037D0|addq.l|#$1, $6676.l
0037D6|move.l|$a(a6), d0
0037DA|andi.w|#$ffff, d0
0037DE|asr.w|#$8, d0
0037E0|andi.w|#$ff, d0
0037E4|move.b|d0, (a0)
0037E6|unlk|a6
0037E8|rts|
0037EA|link.w|a6, #$ffd4
0037EE|movem.l|d7/a4-a5, (a7)
0037F2|move.w|#$107, $9c8a.l
0037FA|moveq|#$10, d0
0037FC|move.w|d0, $9c8c.l
003802|moveq|#$30, d0
003804|move.w|d0, $9c90.l
00380A|moveq|#$a, d0
00380C|move.w|d0, $9c8e.l
003812|clr.l|$9cb6.l
003818|moveq|#$30, d0
00381A|move.l|d0, -$1c(a6)
00381E|clr.w|d7
003820|cmp.w|$9c4a.l, d7
003826|bge.b|$387e
003828|clr.l|-$20(a6)
00382C|move.w|d7, d1
00382E|ext.l|d1
003830|lsl.l|#$2, d1
003832|movea.l|d1, a0
003834|adda.l|#$9c4e, a0
00383A|move.l|(a0), d0
00383C|movea.l|d0, a5
00383E|move.l|a5, d0
003840|beq.b|$3854
003842|move.l|$6(a5), d0
003846|addq.l|#$1, d0
003848|andi.w|#$fffe, d0
00384C|add.l|d0, -$20(a6)
003850|movea.l|(a5), a5
003852|bra.b|$383e
003854|move.w|d7, d0
003856|ext.l|d0
003858|lsl.l|#$2, d0
00385A|movea.l|d0, a0
00385C|adda.l|#$9c92, a0
003862|move.l|-$20(a6), (a0)
003866|cmpi.w|#$2, d7
00386A|beq.b|$387a
00386C|cmpi.w|#$5, d7
003870|beq.b|$387a
003872|move.l|-$20(a6), d0
003876|add.l|d0, -$1c(a6)
00387A|addq.w|#$1, d7
00387C|bra.b|$3820
00387E|clr.w|-(a7)
003880|move.l|-$1c(a6), -(a7)
003884|move.l|$9c76.l, -(a7)
00388A|jsr|$46c8.l
003890|lea.l|$a(a7), a7
003894|clr.l|-$20(a6)
003898|clr.w|-$18(a6)
00389C|clr.w|d7
00389E|cmpi.w|#$40, d7
0038A2|bge.w|$3988
0038A6|move.w|d7, d1
0038A8|ext.l|d1
0038AA|lsl.l|#$2, d1
0038AC|movea.l|d1, a0
0038AE|adda.l|#$9b4a, a0
0038B4|move.l|(a0), d0
0038B6|movea.l|d0, a4
0038B8|move.l|a4, d0
0038BA|beq.w|$3982
0038BE|move.b|$15(a4), d0
0038C2|ext.w|d0
0038C4|andi.w|#$10, d0
0038C8|beq.w|$397c
0038CC|tst.w|$9944.l
0038D2|beq.b|$38ea
0038D4|move.b|$15(a4), d0
0038D8|ext.w|d0
0038DA|andi.w|#$1, d0
0038DE|bne.b|$38ea
0038E0|cmpi.b|#$4c, $4(a4)
0038E6|beq.w|$397c
0038EA|move.w|-$18(a6), d0
0038EE|addq.w|#$1, -$18(a6)
0038F2|move.w|d0, $1c(a4)
0038F6|pea.l|$4(a4)
0038FA|pea.l|-$16(a6)
0038FE|jsr|$3db6.l
003904|addq.w|#$8, a7
003906|tst.b|$14(a4)
00390A|bne.b|$3910
00390C|moveq|#$a, d0
00390E|bra.b|$3924
003910|cmpi.w|#$3, $16(a4)
003916|beq.b|$391c
003918|moveq|#$9, d0
00391A|bra.b|$3924
00391C|movea.l|$20(a4), a0
003920|move.w|$4(a0), d0
003924|move.w|d0, -$6(a6)
003928|move.b|$15(a4), d0
00392C|ext.w|d0
00392E|andi.w|#$1, d0
003932|beq.b|$393a
003934|ori.w|#$10, -$6(a6)
00393A|move.l|$18(a4), -$4(a6)
003940|move.w|-$6(a6), -(a7)
003944|jsr|$4fe4.l
00394A|addq.w|#$2, a7
00394C|move.w|d0, -$6(a6)
003950|move.l|-$4(a6), -(a7)
003954|jsr|$4fd6.l
00395A|addq.w|#$4, a7
00395C|move.l|d0, -$4(a6)
003960|moveq|#$1, d0
003962|move.w|d0, -(a7)
003964|moveq|#$16, d0
003966|move.w|d0, -(a7)
003968|pea.l|-$16(a6)
00396C|jsr|$3ac6.l
003972|addq.w|#$8, a7
003974|addi.l|#$16, -$20(a6)
00397C|movea.l|(a4), a4
00397E|bra.w|$38b8
003982|addq.w|#$1, d7
003984|bra.w|$389e
003988|move.l|-$20(a6), $9cae.l
003990|move.l|-$20(a6), d0
003994|add.l|-$1c(a6), d0
003998|move.l|d0, $9c86.l
00399E|move.l|$9c86.l, $9c82.l
0039A8|movem.l|-$2c(a6), d7/a4-a5
0039AE|unlk|a6
0039B0|rts|
0039B2|link.w|a6, #$fffa
0039B6|movem.l|a3, (a7)
0039BA|move.l|$9c86.l, d0
0039C0|sub.l|$9c82.l, d0
0039C6|move.l|d0, $9cb2.l
0039CC|move.w|$9c8a.l, -(a7)
0039D2|jsr|$4fe4.l
0039D8|addq.w|#$2, a7
0039DA|move.w|d0, $9c8a.l
0039E0|move.w|$9c8c.l, -(a7)
0039E6|jsr|$4fe4.l
0039EC|addq.w|#$2, a7
0039EE|move.w|d0, $9c8c.l
0039F4|move.w|$9c8e.l, -(a7)
0039FA|jsr|$4fe4.l
003A00|addq.w|#$2, a7
003A02|move.w|d0, $9c8e.l
003A08|move.w|$9c90.l, -(a7)
003A0E|jsr|$4fe4.l
003A14|addq.w|#$2, a7
003A16|move.w|d0, $9c90.l
003A1C|move.l|$9cb6.l, -(a7)
003A22|jsr|$4fd6.l
003A28|addq.w|#$4, a7
003A2A|move.l|d0, $9cb6.l
003A30|clr.w|-$2(a6)
003A34|cmpi.w|#$9, -$2(a6)
003A3A|bge.b|$3a6e
003A3C|move.w|-$2(a6), d0
003A40|ext.l|d0
003A42|lsl.l|#$2, d0
003A44|movea.l|d0, a3
003A46|adda.l|#$9c92, a3
003A4C|move.w|-$2(a6), d0
003A50|ext.l|d0
003A52|lsl.l|#$2, d0
003A54|movea.l|d0, a0
003A56|adda.l|#$9c92, a0
003A5C|move.l|(a0), -(a7)
003A5E|jsr|$4fd6.l
003A64|addq.w|#$4, a7
003A66|move.l|d0, (a3)
003A68|addq.w|#$1, -$2(a6)
003A6C|bra.b|$3a34
003A6E|clr.w|-(a7)
003A70|clr.l|-(a7)
003A72|move.l|$9c76.l, -(a7)
003A78|jsr|$465a.l
003A7E|lea.l|$a(a7), a7
003A82|moveq|#$1, d0
003A84|move.w|d0, -(a7)
003A86|moveq|#$30, d0
003A88|move.w|d0, -(a7)
003A8A|move.l|#$9c8a, -(a7)
003A90|jsr|$3ac6.l
003A96|addq.w|#$8, a7
003A98|moveq|#$2, d0
003A9A|move.w|d0, -(a7)
003A9C|clr.l|-(a7)
003A9E|move.l|$9c76.l, -(a7)
003AA4|jsr|$465a.l
003AAA|lea.l|$a(a7), a7
003AAE|move.l|$9c76.l, -(a7)
003AB4|jsr|$4b66.l
003ABA|addq.w|#$4, a7
003ABC|movem.l|-$6(a6), a3
003AC2|unlk|a6
003AC4|rts|
003AC6|link.w|a6, #$0
003ACA|move.l|$9c76.l, -(a7)
003AD0|move.w|$e(a6), -(a7)
003AD4|move.w|$c(a6), -(a7)
003AD8|move.l|$8(a6), -(a7)
003ADC|jsr|$45c0.l
003AE2|lea.l|$c(a7), a7
003AE6|cmp.w|$e(a6), d0
003AEA|beq.b|$3b14
003AEC|move.l|$6480.l, -(a7)
003AF2|move.l|#$667a, -(a7)
003AF8|move.l|#$9794, -(a7)
003AFE|jsr|$4030.l
003B04|lea.l|$c(a7), a7
003B08|moveq|#$1, d0
003B0A|move.w|d0, -(a7)
003B0C|jsr|$4f68.l
003B12|addq.w|#$2, a7
003B14|unlk|a6
003B16|rts|
003B18|link.w|a6, #$0
003B1C|cmpi.w|#$2, $9940.l
003B24|bne.b|$3b88
003B26|addq.w|#$1, $9c4c.l
003B2C|tst.w|$9942.l
003B32|beq.b|$3b42
003B34|move.w|$8(a6), -(a7)
003B38|jsr|$3c5c.l
003B3E|addq.w|#$2, a7
003B40|bra.b|$3b88
003B42|move.w|$8(a6), -(a7)
003B46|move.w|$992c.l, -(a7)
003B4C|move.l|#$96be, -(a7)
003B52|jsr|$4016.l
003B58|addq.w|#$8, a7
003B5A|tst.l|$6484.l
003B60|beq.b|$3b76
003B62|move.l|$6484.l, -(a7)
003B68|move.l|#$96c6, -(a7)
003B6E|jsr|$4016.l
003B74|addq.w|#$8, a7
003B76|move.l|#$977a, -(a7)
003B7C|moveq|#$a, d0
003B7E|move.w|d0, -(a7)
003B80|jsr|$4516.l
003B86|addq.w|#$6, a7
003B88|cmpi.w|#$71, $8(a6)
003B8E|bne.b|$3ba2
003B90|moveq|#$1, d0
003B92|move.w|d0, -(a7)
003B94|move.l|#$9930, -(a7)
003B9A|jsr|$4006.l
003BA0|addq.w|#$6, a7
003BA2|unlk|a6
003BA4|rts|
003BA6|link.w|a6, #$0
003BAA|cmpi.w|#$2, $9940.l
003BB2|bne.b|$3c1c
003BB4|addq.w|#$1, $9c4c.l
003BBA|tst.w|$9942.l
003BC0|beq.b|$3bd0
003BC2|moveq|#$75, d0
003BC4|move.w|d0, -(a7)
003BC6|jsr|$3c5c.l
003BCC|addq.w|#$2, a7
003BCE|bra.b|$3c1c
003BD0|move.l|$8(a6), -(a7)
003BD4|moveq|#$10, d0
003BD6|move.w|d0, -(a7)
003BD8|move.w|$992c.l, -(a7)
003BDE|move.l|#$96ca, -(a7)
003BE4|jsr|$4016.l
003BEA|lea.l|$c(a7), a7
003BEE|tst.l|$6484.l
003BF4|beq.b|$3c0a
003BF6|move.l|$6484.l, -(a7)
003BFC|move.l|#$96d6, -(a7)
003C02|jsr|$4016.l
003C08|addq.w|#$8, a7
003C0A|move.l|#$977a, -(a7)
003C10|moveq|#$a, d0
003C12|move.w|d0, -(a7)
003C14|jsr|$4516.l
003C1A|addq.w|#$6, a7
003C1C|unlk|a6
003C1E|rts|
003C20|link.w|a6, #$0
003C24|moveq|#$72, d0
003C26|move.w|d0, -(a7)
003C28|jsr|$3b18.l
003C2E|addq.w|#$2, a7
003C30|unlk|a6
003C32|rts|
003C34|link.w|a6, #$0
003C38|moveq|#$61, d0
003C3A|move.w|d0, -(a7)
003C3C|jsr|$3b18.l
003C42|addq.w|#$2, a7
003C44|unlk|a6
003C46|rts|
003C48|link.w|a6, #$0
003C4C|moveq|#$71, d0
003C4E|move.w|d0, -(a7)
003C50|jsr|$3b18.l
003C56|addq.w|#$2, a7
003C58|unlk|a6
003C5A|rts|
003C5C|link.w|a6, #$fff8
003C60|movem.l|d7/a5, (a7)
003C64|move.w|$8(a6), d7
003C68|movea.l|#$9958, a5
003C6E|cmpa.l|$9954.l, a5
003C74|bcc.b|$3c82
003C76|move.b|(a5)+, d1
003C78|ext.w|d1
003C7A|move.w|d7, d0
003C7C|cmp.w|d1, d0
003C7E|bne.b|$3c6e
003C80|bra.b|$3c92
003C82|cmpa.l|#$9962, a5
003C88|bcc.b|$3c92
003C8A|move.b|d7, (a5)+
003C8C|move.l|a5, $9954.l
003C92|movem.l|-$8(a6), d7/a5
003C98|unlk|a6
003C9A|rts|
003C9C|link.w|a6, #$ffee
003CA0|movem.l|d7/a4-a5, (a7)
003CA4|move.l|#$9b4a, -$4(a6)
003CAC|cmpi.l|#$9c4a, -$4(a6)
003CB4|bcc.b|$3cc2
003CB6|movea.l|-$4(a6), a0
003CBA|addq.l|#$4, -$4(a6)
003CBE|clr.l|(a0)
003CC0|bra.b|$3cac
003CC2|movea.l|#$66ca, a5
003CC8|clr.w|-$6(a6)
003CCC|moveq|#$10, d7
003CCE|lea.l|$4(a5), a4
003CD2|move.b|(a4)+, d0
003CD4|ext.w|d0
003CD6|add.w|d0, -$6(a6)
003CDA|subq.w|#$1, d7
003CDC|bne.b|$3cd2
003CDE|move.w|-$6(a6), $1e(a5)
003CE4|andi.w|#$3f, -$6(a6)
003CEA|move.w|-$6(a6), d1
003CEE|ext.l|d1
003CF0|lsl.l|#$2, d1
003CF2|movea.l|d1, a0
003CF4|adda.l|#$9b4a, a0
003CFA|move.l|(a0), d0
003CFC|move.l|d0, (a5)
003CFE|move.w|-$6(a6), d0
003D02|ext.l|d0
003D04|lsl.l|#$2, d0
003D06|movea.l|d0, a0
003D08|adda.l|#$9b4a, a0
003D0E|move.l|a5, (a0)
003D10|move.b|$15(a5), d0
003D14|ext.w|d0
003D16|andi.w|#$8, d0
003D1A|bne.b|$3d22
003D1C|adda.w|#$24, a5
003D20|bra.b|$3cc8
003D22|movem.l|-$12(a6), d7/a4-a5
003D28|unlk|a6
003D2A|rts|
003D2C|link.w|a6, #$fff8
003D30|movem.l|d7/a5, (a7)
003D34|clr.w|d7
003D36|cmpi.w|#$40, d7
003D3A|bge.b|$3d66
003D3C|move.w|d7, d1
003D3E|ext.l|d1
003D40|lsl.l|#$2, d1
003D42|movea.l|d1, a0
003D44|adda.l|#$9b4a, a0
003D4A|move.l|(a0), d0
003D4C|movea.l|d0, a5
003D4E|move.l|a5, d0
003D50|beq.b|$3d62
003D52|tst.b|$14(a5)
003D56|bne.b|$3d5e
003D58|ori.b|#$1, $15(a5)
003D5E|movea.l|(a5), a5
003D60|bra.b|$3d4e
003D62|addq.w|#$1, d7
003D64|bra.b|$3d36
003D66|movem.l|-$8(a6), d7/a5
003D6C|unlk|a6
003D6E|rts|
003D70|link.w|a6, #$fffc
003D74|movem.l|a5, (a7)
003D78|move.w|$8(a6), -(a7)
003D7C|jsr|$3f7a.l
003D82|addq.w|#$2, a7
003D84|movea.l|d0, a5
003D86|move.l|a5, d0
003D88|bne.b|$3daa
003D8A|move.l|#$96da, -(a7)
003D90|move.l|#$9794, -(a7)
003D96|jsr|$4030.l
003D9C|addq.w|#$8, a7
003D9E|moveq|#$1, d0
003DA0|move.w|d0, -(a7)
003DA2|jsr|$4f68.l
003DA8|addq.w|#$2, a7
003DAA|move.l|a5, d0
003DAC|movem.l|-$4(a6), a5
003DB2|unlk|a6
003DB4|rts|
003DB6|link.w|a6, #$fff4
003DBA|movem.l|d7/a4-a5, (a7)
003DBE|movea.l|$8(a6), a5
003DC2|movea.l|$c(a6), a4
003DC6|moveq|#$10, d7
003DC8|move.b|(a4)+, (a5)+
003DCA|subq.w|#$1, d7
003DCC|bne.b|$3dc8
003DCE|movem.l|-$c(a6), d7/a4-a5
003DD4|unlk|a6
003DD6|rts|
003DD8|link.w|a6, #$fff0
003DDC|movem.l|d7/a3-a5, (a7)
003DE0|move.l|$8(a6), d7
003DE4|addq.l|#$8, d7
003DE6|cmpi.l|#$ffffe0, d7
003DEC|bhi.w|$3e74
003DF0|cmpi.l|#$800, d7
003DF6|bcc.b|$3dfe
003DF8|move.l|#$800, d7
003DFE|move.l|d7, -(a7)
003E00|jsr|$5376.l
003E06|addq.w|#$4, a7
003E08|movea.l|d0, a5
003E0A|cmpi.l|#$ffffffff, d0
003E10|beq.b|$3e74
003E12|tst.l|$970c.l
003E18|bne.b|$3e2c
003E1A|movea.l|a5, a3
003E1C|move.l|a3, d0
003E1E|move.l|d0, $96ee.l
003E24|move.l|d0, $96ea.l
003E2A|bra.b|$3e54
003E2C|move.l|$970c.l, d0
003E32|cmp.l|a5, d0
003E34|bne.b|$3e40
003E36|subq.l|#$8, a5
003E38|addq.l|#$8, d7
003E3A|movea.l|$4(a5), a3
003E3E|bra.b|$3e54
003E40|movea.l|$970c.l, a4
003E46|subq.l|#$8, a4
003E48|movea.l|a4, a0
003E4A|move.l|$4(a0), d0
003E4E|movea.l|d0, a3
003E50|move.l|a5, $4(a4)
003E54|move.l|d7, d0
003E56|subq.l|#$8, d0
003E58|ori.w|#$1, d0
003E5C|move.l|d0, (a5)
003E5E|move.l|d7, d0
003E60|add.l|a5, d0
003E62|move.l|d0, $970c.l
003E68|movea.l|d0, a4
003E6A|subq.l|#$8, a4
003E6C|movea.l|a4, a0
003E6E|clr.l|(a0)
003E70|move.l|a3, $4(a4)
003E74|movem.l|-$10(a6), d7/a3-a5
003E7A|unlk|a6
003E7C|rts|
003E7E|link.w|a6, #$fff0
003E82|movem.l|d6-d7/a4-a5, (a7)
003E86|clr.l|d7
003E88|move.l|$8(a6), d0
003E8C|addq.l|#$6, d0
003E8E|subq.l|#$1, d0
003E90|andi.w|#$fffe, d0
003E94|move.l|d0, d6
003E96|cmp.l|$8(a6), d6
003E9A|bcc.b|$3ea2
003E9C|clr.l|d0
003E9E|bra.w|$3f70
003EA2|suba.l|a4, a4
003EA4|movea.l|$96ea.l, a5
003EAA|move.l|a5, d0
003EAC|beq.b|$3f2a
003EAE|move.l|(a5), d0
003EB0|move.l|d0, d7
003EB2|andi.l|#$1, d0
003EB8|beq.b|$3f0c
003EBA|move.l|a4, d0
003EBC|beq.b|$3ecc
003EBE|move.l|d7, d0
003EC0|andi.w|#$fffe, d0
003EC4|add.l|d0, (a4)
003EC6|move.l|(a4), d0
003EC8|move.l|d0, d7
003ECA|movea.l|a4, a5
003ECC|movea.l|a5, a4
003ECE|cmp.l|d7, d6
003ED0|bcc.b|$3f0e
003ED2|sub.l|d6, d7
003ED4|move.l|d7, d0
003ED6|cmpi.l|#$4, d0
003EDC|bcc.b|$3ee8
003EDE|move.l|(a5), d0
003EE0|andi.w|#$fffe, d0
003EE4|move.l|d0, (a5)
003EE6|bra.b|$3efc
003EE8|move.l|d6, (a5)
003EEA|move.l|d6, d0
003EEC|add.l|a5, d0
003EEE|move.l|d0, $96ea.l
003EF4|movea.l|$96ea.l, a0
003EFA|move.l|d7, (a0)
003EFC|move.l|a5, d0
003EFE|move.l|d0, -(a7)
003F00|move.w|#$4, d0
003F04|ext.l|d0
003F06|add.l|d0, (a7)
003F08|move.l|(a7)+, d0
003F0A|bra.b|$3f70
003F0C|suba.l|a4, a4
003F0E|tst.l|d7
003F10|beq.b|$3f1e
003F12|move.l|d7, d0
003F14|andi.w|#$fffe, d0
003F18|add.l|a5, d0
003F1A|movea.l|d0, a5
003F1C|bra.b|$3f22
003F1E|movea.l|$4(a5), a5
003F22|cmpa.l|$96ea.l, a5
003F28|bne.b|$3eae
003F2A|move.l|a4, d0
003F2C|beq.b|$3f34
003F2E|move.l|a4, $96ea.l
003F34|addq.w|#$1, $96f2.l
003F3A|move.w|$96f2.l, d0
003F40|cmpi.w|#$2, d0
003F44|bcs.b|$3f50
003F46|subq.w|#$1, $96f2.l
003F4C|bra.w|$3e9c
003F50|move.l|d6, -(a7)
003F52|jsr|$3dd8.l
003F58|addq.w|#$4, a7
003F5A|move.l|$8(a6), -(a7)
003F5E|jsr|$3e7e.l
003F64|addq.w|#$4, a7
003F66|movea.l|d0, a5
003F68|subq.w|#$1, $96f2.l
003F6E|move.l|a5, d0
003F70|movem.l|-$10(a6), d6-d7/a4-a5
003F76|unlk|a6
003F78|rts|
003F7A|link.w|a6, #$0
003F7E|clr.l|d0
003F80|move.w|$8(a6), d0
003F84|move.l|d0, -(a7)
003F86|jsr|$3e7e.l
003F8C|addq.w|#$4, a7
003F8E|unlk|a6
003F90|rts|
003F92|link.w|a6, #$fff8
003F96|movem.l|d7/a5, (a7)
003F9A|move.l|$8(a6), d0
003F9E|move.l|d0, -(a7)
003FA0|move.w|#$4, d0
003FA4|ext.l|d0
003FA6|sub.l|d0, (a7)
003FA8|move.l|(a7)+, d0
003FAA|movea.l|d0, a5
003FAC|tst.l|(a5)
003FAE|bne.b|$3fe8
003FB0|clr.w|d7
003FB2|movea.w|d7, a0
003FB4|adda.l|#$96f4, a0
003FBA|tst.b|(a0)
003FBC|beq.b|$3fe2
003FBE|move.w|d7, d0
003FC0|addq.w|#$1, d7
003FC2|movea.w|d0, a0
003FC4|adda.l|#$96f4, a0
003FCA|move.b|(a0), d0
003FCC|ext.w|d0
003FCE|move.w|d0, -(a7)
003FD0|moveq|#$2, d0
003FD2|move.w|d0, -(a7)
003FD4|moveq|#$3, d0
003FD6|move.w|d0, -(a7)
003FD8|jsr|$58c4.l
003FDE|addq.w|#$6, a7
003FE0|bra.b|$3fb2
003FE2|jsr|$4fbe.l
003FE8|ori.l|#$1, (a5)
003FEE|movem.l|-$8(a6), d7/a5
003FF4|unlk|a6
003FF6|rts|
003FF8|movea.l|$4(a7), a0
003FFC|move.l|a6, (a0)+
003FFE|move.l|a7, (a0)+
004000|move.l|(a7), (a0)
004002|clr.w|d0
004004|rts|
004006|movea.l|$4(a7), a0
00400A|move.w|$8(a7), d0
00400E|movea.l|(a0)+, a6
004010|movea.l|(a0)+, a7
004012|move.l|(a0), (a7)
004014|rts|
004016|link.w|a6, #$0
00401A|pea.l|$8(a6)
00401E|move.l|#$977a, -(a7)
004024|jsr|$4084.l
00402A|addq.w|#$8, a7
00402C|unlk|a6
00402E|rts|
004030|link.w|a6, #$0
004034|pea.l|$c(a6)
004038|move.l|$8(a6), -(a7)
00403C|jsr|$4084.l
004042|addq.w|#$8, a7
004044|unlk|a6
004046|rts|
004048|link.w|a6, #$ffe6
00404C|pea.l|-$1a(a6)
004050|move.w|#$8000, -(a7)
004054|move.l|$8(a6), -(a7)
004058|jsr|$493e.l
00405E|lea.l|$a(a7), a7
004062|pea.l|$c(a6)
004066|pea.l|-$1a(a6)
00406A|jsr|$4084.l
004070|addq.w|#$8, a7
004072|pea.l|-$1a(a6)
004076|clr.w|-(a7)
004078|jsr|$4516.l
00407E|addq.w|#$6, a7
004080|unlk|a6
004082|rts|
004084|link.w|a6, #$ff96
004088|movem.l|d7/a4-a5, (a7)
00408C|move.l|$c(a6), -$4(a6)
004092|movea.l|-$4(a6), a0
004096|move.l|(a0), d0
004098|movea.l|d0, a4
00409A|addq.l|#$4, -$4(a6)
00409E|move.b|(a4)+, d0
0040A0|ext.w|d0
0040A2|move.w|d0, d7
0040A4|cmpi.w|#$25, d0
0040A8|beq.b|$40c0
0040AA|tst.w|d7
0040AC|beq.w|$43e6
0040B0|move.l|$8(a6), -(a7)
0040B4|move.w|d7, -(a7)
0040B6|jsr|$4516.l
0040BC|addq.w|#$6, a7
0040BE|bra.b|$409e
0040C0|moveq|#$20, d0
0040C2|move.w|d0, -$10(a6)
0040C6|moveq|#$ff, d0
0040C8|move.w|d0, -$14(a6)
0040CC|moveq|#$ff, d0
0040CE|move.w|d0, -$12(a6)
0040D2|move.b|(a4)+, d0
0040D4|ext.w|d0
0040D6|move.w|d0, d7
0040D8|cmpi.w|#$2d, d7
0040DC|bne.b|$40ec
0040DE|moveq|#$1, d0
0040E0|move.w|d0, -$e(a6)
0040E4|move.b|(a4)+, d0
0040E6|ext.w|d0
0040E8|move.w|d0, d7
0040EA|bra.b|$40f0
0040EC|clr.w|-$e(a6)
0040F0|cmpi.w|#$30, d7
0040F4|bne.b|$4102
0040F6|moveq|#$30, d0
0040F8|move.w|d0, -$10(a6)
0040FC|move.b|(a4)+, d0
0040FE|ext.w|d0
004100|move.w|d0, d7
004102|cmpi.w|#$2a, d7
004106|bne.b|$4130
004108|movea.l|-$4(a6), a0
00410C|addq.l|#$2, -$4(a6)
004110|move.w|(a0), d0
004112|move.w|d0, -$14(a6)
004116|bge.b|$4128
004118|moveq|#$1, d0
00411A|move.w|d0, -$e(a6)
00411E|move.w|-$14(a6), d0
004122|neg.w|d0
004124|move.w|d0, -$14(a6)
004128|move.b|(a4)+, d0
00412A|ext.w|d0
00412C|move.w|d0, d7
00412E|bra.b|$415c
004130|clr.w|-$14(a6)
004134|cmpi.w|#$30, d7
004138|blt.b|$415c
00413A|cmpi.w|#$39, d7
00413E|bgt.b|$415c
004140|move.w|-$14(a6), d1
004144|muls.w|#$a, d1
004148|move.w|d7, d0
00414A|add.w|d1, d0
00414C|subi.w|#$30, d0
004150|move.w|d0, -$14(a6)
004154|move.b|(a4)+, d0
004156|ext.w|d0
004158|move.w|d0, d7
00415A|bra.b|$4134
00415C|cmpi.w|#$2e, d7
004160|bne.b|$41b0
004162|move.b|(a4)+, d0
004164|ext.w|d0
004166|move.w|d0, d7
004168|cmpi.w|#$2a, d7
00416C|bne.b|$4184
00416E|movea.l|-$4(a6), a0
004172|addq.l|#$2, -$4(a6)
004176|move.w|(a0), d0
004178|move.w|d0, -$12(a6)
00417C|move.b|(a4)+, d0
00417E|ext.w|d0
004180|move.w|d0, d7
004182|bra.b|$41b0
004184|clr.w|-$12(a6)
004188|cmpi.w|#$30, d7
00418C|blt.b|$41b0
00418E|cmpi.w|#$39, d7
004192|bgt.b|$41b0
004194|move.w|-$12(a6), d1
004198|muls.w|#$a, d1
00419C|move.w|d7, d0
00419E|add.w|d1, d0
0041A0|subi.w|#$30, d0
0041A4|move.w|d0, -$12(a6)
0041A8|move.b|(a4)+, d0
0041AA|ext.w|d0
0041AC|move.w|d0, d7
0041AE|bra.b|$4188
0041B0|cmpi.w|#$6c, d7
0041B4|bne.b|$41dc
0041B6|move.b|(a4)+, d0
0041B8|ext.w|d0
0041BA|move.w|d0, d7
0041BC|cmpi.w|#$64, d7
0041C0|beq.b|$41d4
0041C2|cmpi.w|#$6f, d7
0041C6|beq.b|$41d4
0041C8|cmpi.w|#$75, d7
0041CC|beq.b|$41d4
0041CE|cmpi.w|#$78, d7
0041D2|bne.b|$41dc
0041D4|move.w|d7, d0
0041D6|andi.w|#$ffdf, d0
0041DA|move.w|d0, d7
0041DC|move.l|a6, d0
0041DE|move.l|d0, -(a7)
0041E0|move.w|#$5e, d0
0041E4|ext.l|d0
0041E6|sub.l|d0, (a7)
0041E8|move.l|(a7)+, d0
0041EA|move.l|d0, -$c(a6)
0041EE|movea.l|d0, a5
0041F0|move.w|d7, d0
0041F2|movea.l|#$63b6, a0
0041F8|move.w|#$e, d1
0041FC|bra.b|$4200
0041FE|addq.w|#$4, a0
004200|cmp.w|(a0)+, d0
004202|dbeq|d1, $41fe
004206|movea.l|(a0), a0
004208|jmp|(a0)
00420A|bra.w|$435a
00420E|movea.l|-$4(a6), a0
004212|addq.l|#$2, -$4(a6)
004216|move.w|(a0), d0
004218|move.w|d0, -$1e(a6)
00421C|tst.w|-$1e(a6)
004220|bge.b|$4230
004222|move.w|-$1e(a6), d0
004226|neg.w|d0
004228|move.w|d0, -$1e(a6)
00422C|moveq|#$2d, d0
00422E|move.b|d0, (a5)+
004230|moveq|#$a, d0
004232|move.w|d0, -(a7)
004234|move.w|-$1e(a6), -(a7)
004238|move.l|a5, -(a7)
00423A|jsr|$43f0.l
004240|addq.w|#$8, a7
004242|movea.l|d0, a5
004244|bra.w|$435a
004248|moveq|#$a, d0
00424A|move.w|d0, -(a7)
00424C|movea.l|-$4(a6), a0
004250|addq.l|#$2, -$4(a6)
004254|move.w|(a0), -(a7)
004256|bra.b|$4238
004258|moveq|#$8, d0
00425A|bra.b|$424a
00425C|moveq|#$10, d0
00425E|bra.b|$424a
004260|movea.l|-$4(a6), a0
004264|move.l|(a0), d0
004266|move.l|d0, -$1e(a6)
00426A|addq.l|#$4, -$4(a6)
00426E|tst.l|-$1e(a6)
004272|bge.b|$4282
004274|move.l|-$1e(a6), d0
004278|neg.l|d0
00427A|move.l|d0, -$1e(a6)
00427E|moveq|#$2d, d0
004280|move.b|d0, (a5)+
004282|moveq|#$a, d0
004284|move.w|d0, -(a7)
004286|move.l|-$1e(a6), -(a7)
00428A|move.l|a5, -(a7)
00428C|jsr|$445e.l
004292|lea.l|$a(a7), a7
004296|bra.b|$4242
004298|moveq|#$a, d0
00429A|move.w|d0, -(a7)
00429C|movea.l|-$4(a6), a0
0042A0|move.l|(a0), -(a7)
0042A2|move.l|a5, -(a7)
0042A4|jsr|$445e.l
0042AA|lea.l|$a(a7), a7
0042AE|movea.l|d0, a5
0042B0|addq.l|#$4, -$4(a6)
0042B4|bra.w|$435a
0042B8|moveq|#$8, d0
0042BA|bra.b|$429a
0042BC|moveq|#$10, d0
0042BE|bra.b|$429a
0042C0|movea.l|-$4(a6), a0
0042C4|move.l|(a0), d0
0042C6|move.l|$4(a0), d1
0042CA|move.l|d0, -$1e(a6)
0042CE|move.l|d1, -$1a(a6)
0042D2|addq.l|#$8, -$4(a6)
0042D6|move.l|a5, -(a7)
0042D8|move.w|-$12(a6), -(a7)
0042DC|move.l|-$1a(a6), -(a7)
0042E0|move.l|-$1e(a6), -(a7)
0042E4|move.w|d7, -(a7)
0042E6|jsr|$4f82.l
0042EC|lea.l|$10(a7), a7
0042F0|bra.w|$4242
0042F4|movea.l|-$4(a6), a0
0042F8|move.l|(a0), d0
0042FA|move.l|d0, -$8(a6)
0042FE|bne.b|$4308
004300|move.l|#$63ae, -$8(a6)
004308|addq.l|#$4, -$4(a6)
00430C|move.l|-$8(a6), d0
004310|move.l|d0, -$c(a6)
004314|movea.l|d0, a5
004316|tst.b|(a5)+
004318|beq.b|$432c
00431A|tst.w|-$12(a6)
00431E|blt.b|$4316
004320|move.l|a5, d0
004322|sub.l|-$8(a6), d0
004326|cmp.w|-$12(a6), d0
00432A|ble.b|$4316
00432C|subq.l|#$1, a5
00432E|bra.b|$435a
004330|movea.l|-$4(a6), a0
004334|addq.l|#$2, -$4(a6)
004338|move.w|(a0), d0
00433A|move.b|d0, -$1e(a6)
00433E|move.b|-$1e(a6), (a5)+
004342|bra.b|$435a
004344|movea.l|-$4(a6), a0
004348|move.l|(a0), -(a7)
00434A|move.l|$8(a6), -(a7)
00434E|jsr|$4084.l
004354|addq.w|#$8, a7
004356|bra.w|$42b0
00435A|move.l|-$c(a6), d0
00435E|move.l|d0, -(a7)
004360|move.w|-$14(a6), d0
004364|ext.l|d0
004366|add.l|d0, (a7)
004368|move.l|(a7)+, d0
00436A|sub.l|a5, d0
00436C|move.w|d0, -$16(a6)
004370|bge.b|$4376
004372|clr.w|-$16(a6)
004376|tst.w|-$e(a6)
00437A|bne.b|$439a
00437C|move.w|-$16(a6), d0
004380|subq.w|#$1, -$16(a6)
004384|tst.w|d0
004386|beq.b|$439a
004388|move.l|$8(a6), -(a7)
00438C|move.w|-$10(a6), -(a7)
004390|jsr|$4516.l
004396|addq.w|#$6, a7
004398|bra.b|$437c
00439A|move.l|-$c(a6), d0
00439E|cmp.l|a5, d0
0043A0|bcc.b|$43be
0043A2|move.l|$8(a6), -(a7)
0043A6|movea.l|-$c(a6), a0
0043AA|addq.l|#$1, -$c(a6)
0043AE|move.b|(a0), d0
0043B0|ext.w|d0
0043B2|move.w|d0, -(a7)
0043B4|jsr|$4516.l
0043BA|addq.w|#$6, a7
0043BC|bra.b|$439a
0043BE|tst.w|-$e(a6)
0043C2|beq.w|$409e
0043C6|move.w|-$16(a6), d0
0043CA|subq.w|#$1, -$16(a6)
0043CE|tst.w|d0
0043D0|beq.w|$409e
0043D4|move.l|$8(a6), -(a7)
0043D8|move.w|-$10(a6), -(a7)
0043DC|jsr|$4516.l
0043E2|addq.w|#$6, a7
0043E4|bra.b|$43c6
0043E6|movem.l|-$6a(a6), d7/a4-a5
0043EC|unlk|a6
0043EE|rts|
0043F0|link.w|a6, #$ffea
0043F4|movem.l|d6-d7/a5, (a7)
0043F8|move.w|$c(a6), d7
0043FC|movea.l|a6, a5
0043FE|clr.b|-(a5)
004400|move.w|d7, d0
004402|andi.l|#$ffff, d0
004408|divu.w|$e(a6), d0
00440C|move.w|d0, d6
00440E|beq.b|$4432
004410|move.w|d7, d0
004412|andi.l|#$ffff, d0
004418|divu.w|$e(a6), d0
00441C|swap|d0
00441E|swap|d0
004420|clr.w|d0
004422|swap|d0
004424|movea.l|d0, a0
004426|adda.l|#$6410, a0
00442C|move.b|(a0), -(a5)
00442E|move.w|d6, d7
004430|bra.b|$4400
004432|move.w|d7, -(a7)
004434|clr.w|-(a7)
004436|movea.l|(a7)+, a0
004438|adda.l|#$6410, a0
00443E|move.b|(a0), -(a5)
004440|tst.b|(a5)
004442|beq.b|$4450
004444|movea.l|$8(a6), a0
004448|addq.l|#$1, $8(a6)
00444C|move.b|(a5)+, (a0)
00444E|bra.b|$4440
004450|move.l|$8(a6), d0
004454|movem.l|-$16(a6), d6-d7/a5
00445A|unlk|a6
00445C|rts|
00445E|link.w|a6, #$ffe2
004462|movem.l|d7/a4-a5, (a7)
004466|movea.l|$8(a6), a5
00446A|move.w|$10(a6), d7
00446E|lea.l|-$1(a6), a4
004472|clr.b|-(a4)
004474|clr.l|d0
004476|move.w|d7, d0
004478|move.l|d0, -(a7)
00447A|move.l|$c(a6), -(a7)
00447E|jsr|$592e.l
004484|addq.w|#$8, a7
004486|move.l|d0, -$12(a6)
00448A|beq.b|$44b0
00448C|clr.l|d0
00448E|move.w|d7, d0
004490|move.l|d0, -(a7)
004492|move.l|$c(a6), -(a7)
004496|jsr|$5976.l
00449C|addq.w|#$8, a7
00449E|movea.l|d0, a0
0044A0|adda.l|#$6410, a0
0044A6|move.b|(a0), -(a4)
0044A8|move.l|-$12(a6), $c(a6)
0044AE|bra.b|$4474
0044B0|movea.l|$c(a6), a0
0044B4|adda.l|#$6410, a0
0044BA|move.b|(a0), -(a4)
0044BC|tst.b|(a4)
0044BE|beq.b|$44c4
0044C0|move.b|(a4)+, (a5)+
0044C2|bra.b|$44bc
0044C4|move.l|a5, d0
0044C6|movem.l|-$1e(a6), d7/a4-a5
0044CC|unlk|a6
0044CE|rts|
0044D0|link.w|a6, #$fff8
0044D4|movem.l|d7/a5, (a7)
0044D8|movea.l|$8(a6), a5
0044DC|addq.w|#$1, $c(a5)
0044E0|ble.b|$44ee
0044E2|move.l|a5, -(a7)
0044E4|movea.l|$e(a5), a0
0044E8|jsr|(a0)
0044EA|addq.w|#$4, a7
0044EC|bra.b|$44f6
0044EE|movea.l|(a5), a0
0044F0|addq.l|#$1, (a5)
0044F2|clr.w|d0
0044F4|move.b|(a0), d0
0044F6|move.w|d0, d7
0044F8|cmpi.w|#$d, d0
0044FC|bne.b|$450a
0044FE|move.b|$16(a5), d0
004502|ext.w|d0
004504|andi.w|#$8, d0
004508|bne.b|$44dc
00450A|move.w|d7, d0
00450C|movem.l|-$8(a6), d7/a5
004512|unlk|a6
004514|rts|
004516|link.w|a6, #$fff8
00451A|movem.l|d7/a5, (a7)
00451E|move.w|$8(a6), d7
004522|movea.l|$a(a6), a5
004526|cmpi.w|#$a, d7
00452A|bne.b|$4546
00452C|move.b|$16(a5), d0
004530|ext.w|d0
004532|andi.w|#$8, d0
004536|beq.b|$4546
004538|move.l|a5, -(a7)
00453A|moveq|#$d, d0
00453C|move.w|d0, -(a7)
00453E|jsr|$4516.l
004544|addq.w|#$6, a7
004546|subq.w|#$1, $c(a5)
00454A|bge.b|$455a
00454C|move.l|a5, -(a7)
00454E|move.w|d7, -(a7)
004550|movea.l|$12(a5), a0
004554|jsr|(a0)
004556|addq.w|#$6, a7
004558|bra.b|$4562
00455A|movea.l|(a5), a0
00455C|addq.l|#$1, (a5)
00455E|move.w|d7, d0
004560|move.b|d0, (a0)
004562|movem.l|-$8(a6), d7/a5
004568|unlk|a6
00456A|rts|
00456C|link.w|a6, #$fffc
004570|movem.l|a5, (a7)
004574|movea.l|#$9710, a5
00457A|cmpa.l|#$9760, a5
004580|bcc.b|$45b4
004582|tst.l|(a5)
004584|beq.b|$4594
004586|movea.l|(a5), a0
004588|move.b|$16(a0), d0
00458C|ext.w|d0
00458E|andi.w|#$1, d0
004592|bne.b|$45b0
004594|moveq|#$ff, d0
004596|move.w|d0, -(a7)
004598|move.l|(a5), -(a7)
00459A|move.l|$c(a6), -(a7)
00459E|move.l|$8(a6), -(a7)
0045A2|jsr|$47a2.l
0045A8|lea.l|$e(a7), a7
0045AC|move.l|d0, (a5)
0045AE|bra.b|$45b6
0045B0|addq.l|#$4, a5
0045B2|bra.b|$457a
0045B4|clr.l|d0
0045B6|movem.l|-$4(a6), a5
0045BC|unlk|a6
0045BE|rts|
0045C0|link.w|a6, #$fff4
0045C4|movem.l|d7/a4-a5, (a7)
0045C8|movea.l|$8(a6), a5
0045CC|movea.l|$10(a6), a4
0045D0|move.w|$e(a6), d0
0045D4|muls.w|$c(a6), d0
0045D8|move.w|d0, d7
0045DA|move.b|$16(a4), d0
0045DE|ext.w|d0
0045E0|andi.w|#$4, d0
0045E4|beq.b|$45f0
0045E6|move.l|a4, -(a7)
0045E8|movea.l|$e(a4), a0
0045EC|jsr|(a0)
0045EE|addq.w|#$4, a7
0045F0|tst.l|$8(a4)
0045F4|bne.b|$4602
0045F6|move.b|$16(a4), d0
0045FA|ext.w|d0
0045FC|andi.w|#$2, d0
004600|bne.b|$4628
004602|tst.w|d7
004604|beq.b|$4620
004606|move.l|a4, -(a7)
004608|clr.w|d0
00460A|move.b|(a5)+, d0
00460C|move.w|d0, -(a7)
00460E|jsr|$4516.l
004614|addq.w|#$6, a7
004616|cmpi.w|#$ffff, d0
00461A|beq.b|$4620
00461C|subq.w|#$1, d7
00461E|bra.b|$4602
004620|tst.w|d7
004622|beq.b|$464c
004624|clr.w|d0
004626|bra.b|$4650
004628|move.w|d7, -(a7)
00462A|move.l|a5, -(a7)
00462C|move.b|$17(a4), d0
004630|ext.w|d0
004632|move.w|d0, -(a7)
004634|jsr|$5606.l
00463A|addq.w|#$8, a7
00463C|move.w|d0, d1
00463E|move.w|d7, d0
004640|cmp.w|d1, d0
004642|beq.b|$464c
004644|ori.b|#$80, $16(a4)
00464A|bra.b|$4624
00464C|move.w|$e(a6), d0
004650|movem.l|-$c(a6), d7/a4-a5
004656|unlk|a6
004658|rts|
00465A|link.w|a6, #$fffc
00465E|movem.l|a5, (a7)
004662|movea.l|$8(a6), a5
004666|move.l|a5, -(a7)
004668|jsr|$4ef4.l
00466E|addq.w|#$4, a7
004670|cmpi.w|#$ffff, d0
004674|bne.b|$467a
004676|moveq|#$ff, d0
004678|bra.b|$46be
00467A|move.w|$10(a6), -(a7)
00467E|move.l|$c(a6), -(a7)
004682|move.b|$17(a5), d0
004686|ext.w|d0
004688|move.w|d0, -(a7)
00468A|jsr|$519e.l
004690|addq.w|#$8, a7
004692|move.l|d0, $c(a6)
004696|cmpi.l|#$ffffffff, d0
00469C|beq.b|$4676
00469E|tst.l|$8(a5)
0046A2|beq.b|$46bc
0046A4|move.w|$e(a6), d0
0046A8|andi.w|#$1ff, d0
0046AC|swap|d0
0046AE|clr.w|d0
0046B0|swap|d0
0046B2|add.l|$8(a5), d0
0046B6|move.l|d0, (a5)
0046B8|move.l|d0, $4(a5)
0046BC|clr.w|d0
0046BE|movem.l|-$4(a6), a5
0046C4|unlk|a6
0046C6|rts|
0046C8|link.w|a6, #$fdf8
0046CC|movem.l|d7/a5, (a7)
0046D0|movea.l|$8(a6), a5
0046D4|move.l|a5, -(a7)
0046D6|jsr|$4ef4.l
0046DC|addq.w|#$4, a7
0046DE|cmpi.w|#$ffff, d0
0046E2|bne.b|$46ea
0046E4|moveq|#$ff, d0
0046E6|bra.w|$4798
0046EA|move.w|$10(a6), -(a7)
0046EE|move.l|$c(a6), -(a7)
0046F2|move.b|$17(a5), d0
0046F6|ext.w|d0
0046F8|move.w|d0, -(a7)
0046FA|jsr|$519e.l
004700|addq.w|#$8, a7
004702|tst.l|d0
004704|bge.b|$4778
004706|tst.w|$10(a6)
00470A|bne.b|$46e4
00470C|tst.l|$c(a6)
004710|blt.b|$46e4
004712|moveq|#$2, d0
004714|move.w|d0, -(a7)
004716|clr.l|-(a7)
004718|move.b|$17(a5), d0
00471C|ext.w|d0
00471E|move.w|d0, -(a7)
004720|jsr|$519e.l
004726|addq.w|#$8, a7
004728|move.l|d0, d1
00472A|move.l|$c(a6), d0
00472E|sub.l|d1, d0
004730|move.l|d0, d7
004732|beq.b|$4778
004734|cmpi.l|#$200, d7
00473A|blt.b|$475c
00473C|move.w|#$200, -(a7)
004740|pea.l|-$200(a6)
004744|move.b|$17(a5), d0
004748|ext.w|d0
00474A|move.w|d0, -(a7)
00474C|jsr|$5606.l
004752|addq.w|#$8, a7
004754|subi.l|#$200, d7
00475A|bra.b|$4734
00475C|tst.l|d7
00475E|beq.b|$4778
004760|move.w|d7, d0
004762|move.w|d0, -(a7)
004764|pea.l|-$200(a6)
004768|move.b|$17(a5), d0
00476C|ext.w|d0
00476E|move.w|d0, -(a7)
004770|jsr|$5606.l
004776|addq.w|#$8, a7
004778|tst.l|$8(a5)
00477C|beq.b|$4796
00477E|move.w|$e(a6), d0
004782|andi.w|#$1ff, d0
004786|swap|d0
004788|clr.w|d0
00478A|swap|d0
00478C|add.l|$8(a5), d0
004790|move.l|d0, (a5)
004792|move.l|d0, $4(a5)
004796|clr.w|d0
004798|movem.l|-$208(a6), d7/a5
00479E|unlk|a6
0047A0|rts|
0047A2|link.w|a6, #$ffe8
0047A6|movem.l|d5-d7/a5, (a7)
0047AA|movea.l|$10(a6), a5
0047AE|move.w|$14(a6), d7
0047B2|moveq|#$1, d6
0047B4|clr.w|-$2(a6)
0047B8|clr.w|-$4(a6)
0047BC|moveq|#$1, d0
0047BE|move.w|d0, -$6(a6)
0047C2|movea.l|$c(a6), a0
0047C6|addq.l|#$1, $c(a6)
0047CA|move.b|(a0), d5
0047CC|moveq|#$72, d0
0047CE|move.b|d0, -$8(a6)
0047D2|move.b|d5, d0
0047D4|ext.w|d0
0047D6|cmpi.w|#$72, d0
0047DA|bne.w|$48f0
0047DE|clr.w|d6
0047E0|moveq|#$77, d0
0047E2|move.b|d0, -$8(a6)
0047E6|movea.l|$c(a6), a0
0047EA|move.b|(a0), d5
0047EC|beq.b|$481a
0047EE|move.b|d5, d0
0047F0|ext.w|d0
0047F2|cmpi.w|#$62, d0
0047F6|bne.w|$4914
0047FA|clr.w|-$6(a6)
0047FE|addq.l|#$1, $c(a6)
004802|movea.l|$c(a6), a0
004806|move.b|(a0), d5
004808|beq.b|$481a
00480A|move.b|d5, d0
00480C|ext.w|d0
00480E|cmpi.w|#$62, d0
004812|bne.w|$4932
004816|clr.w|-$6(a6)
00481A|tst.w|d7
00481C|bge.b|$4834
00481E|tst.w|-$2(a6)
004822|bne.b|$4834
004824|move.w|d6, -(a7)
004826|move.l|$8(a6), -(a7)
00482A|jsr|$51ca.l
004830|addq.w|#$6, a7
004832|move.w|d0, d7
004834|tst.w|d7
004836|bge.b|$4878
004838|tst.w|-$2(a6)
00483C|bne.b|$4844
00483E|tst.w|-$4(a6)
004842|beq.b|$4878
004844|move.w|#$1b6, -(a7)
004848|move.l|$8(a6), -(a7)
00484C|jsr|$503c.l
004852|addq.w|#$6, a7
004854|move.w|d0, d7
004856|blt.b|$4878
004858|cmpi.w|#$1, d6
00485C|beq.b|$4878
00485E|move.w|d7, -(a7)
004860|jsr|$4fec.l
004866|addq.w|#$2, a7
004868|move.w|d6, -(a7)
00486A|move.l|$8(a6), -(a7)
00486E|jsr|$51ca.l
004874|addq.w|#$6, a7
004876|move.w|d0, d7
004878|tst.w|d7
00487A|blt.w|$4932
00487E|tst.w|-$4(a6)
004882|beq.b|$4894
004884|moveq|#$2, d0
004886|move.w|d0, -(a7)
004888|clr.l|-(a7)
00488A|move.w|d7, -(a7)
00488C|jsr|$519e.l
004892|addq.w|#$8, a7
004894|move.l|a5, d0
004896|bne.b|$48b6
004898|moveq|#$1a, d0
00489A|move.w|d0, -(a7)
00489C|jsr|$3f7a.l
0048A2|addq.w|#$2, a7
0048A4|movea.l|d0, a5
0048A6|move.l|a5, d0
0048A8|bne.b|$48b6
0048AA|move.w|d7, -(a7)
0048AC|jsr|$4fec.l
0048B2|addq.w|#$2, a7
0048B4|bra.b|$4932
0048B6|moveq|#$1, d0
0048B8|move.b|d0, $16(a5)
0048BC|tst.w|-$6(a6)
0048C0|beq.b|$48c8
0048C2|ori.b|#$8, $16(a5)
0048C8|clr.l|d0
0048CA|move.l|d0, $4(a5)
0048CE|move.l|d0, (a5)
0048D0|move.l|d0, $8(a5)
0048D4|clr.w|$c(a5)
0048D8|move.l|#$4ada, $e(a5)
0048E0|move.l|#$4b04, $12(a5)
0048E8|move.b|d7, $17(a5)
0048EC|move.l|a5, d0
0048EE|bra.b|$4934
0048F0|move.b|d5, d0
0048F2|ext.w|d0
0048F4|cmpi.w|#$77, d0
0048F8|bne.b|$4902
0048FA|addq.w|#$1, -$2(a6)
0048FE|bra.w|$47e6
004902|move.b|d5, d0
004904|ext.w|d0
004906|cmpi.w|#$61, d0
00490A|bne.b|$4932
00490C|addq.w|#$1, -$4(a6)
004910|bra.w|$47e6
004914|move.b|d5, d0
004916|ext.w|d0
004918|cmpi.w|#$2b, d0
00491C|beq.b|$492c
00491E|move.b|-$8(a6), d1
004922|ext.w|d1
004924|move.b|d5, d0
004926|ext.w|d0
004928|cmp.w|d1, d0
00492A|bne.b|$4932
00492C|moveq|#$2, d6
00492E|bra.w|$47fe
004932|clr.l|d0
004934|movem.l|-$18(a6), d5-d7/a5
00493A|unlk|a6
00493C|rts|
00493E|link.w|a6, #$fffc
004942|movem.l|a5, (a7)
004946|movea.l|$e(a6), a5
00494A|move.l|$8(a6), d0
00494E|move.l|d0, (a5)
004950|move.l|d0, $8(a5)
004954|move.l|#$4dae, $e(a5)
00495C|move.w|$c(a6), d0
004960|neg.w|d0
004962|move.w|d0, $c(a5)
004966|cmpi.w|#$8001, $c(a5)
00496C|bge.b|$497e
00496E|move.w|#$7fff, $c(a5)
004974|move.l|#$49ae, $12(a5)
00497C|bra.b|$4986
00497E|move.l|#$4992, $12(a5)
004986|move.l|a5, d0
004988|movem.l|-$4(a6), a5
00498E|unlk|a6
004990|rts|
004992|link.w|a6, #$fffc
004996|movem.l|a5, (a7)
00499A|movea.l|$a(a6), a5
00499E|clr.w|$c(a5)
0049A2|moveq|#$ff, d0
0049A4|movem.l|-$4(a6), a5
0049AA|unlk|a6
0049AC|rts|
0049AE|link.w|a6, #$fffc
0049B2|movem.l|a5, (a7)
0049B6|movea.l|$a(a6), a5
0049BA|move.w|#$7fff, $c(a5)
0049C0|movea.l|(a5), a0
0049C2|addq.l|#$1, (a5)
0049C4|move.w|$8(a6), d0
0049C8|move.b|d0, (a0)
0049CA|movem.l|-$4(a6), a5
0049D0|unlk|a6
0049D2|rts|
0049D4|link.w|a6, #$fff8
0049D8|movem.l|d7/a5, (a7)
0049DC|movea.l|$8(a6), a5
0049E0|tst.l|$8(a5)
0049E4|bne.b|$4a32
0049E6|move.b|$16(a5), d0
0049EA|ext.w|d0
0049EC|andi.w|#$2, d0
0049F0|bne.b|$4a20
0049F2|move.b|$17(a5), d0
0049F6|ext.w|d0
0049F8|move.w|d0, -(a7)
0049FA|jsr|$517e.l
004A00|addq.w|#$2, a7
004A02|move.w|d0, d7
004A04|beq.b|$4a0e
004A06|cmpa.l|#$977a, a5
004A0C|bne.b|$4a20
004A0E|move.w|#$200, -(a7)
004A12|jsr|$3f7a.l
004A18|addq.w|#$2, a7
004A1A|move.l|d0, $8(a5)
004A1E|bne.b|$4a32
004A20|move.l|#$4d2a, $e(a5)
004A28|move.l|#$4e16, $12(a5)
004A30|bra.b|$4a90
004A32|move.b|$16(a5), d0
004A36|ext.w|d0
004A38|andi.w|#$2, d0
004A3C|bne.b|$4a60
004A3E|tst.w|d7
004A40|beq.b|$4a60
004A42|cmpa.l|#$977a, a5
004A48|bne.b|$4a60
004A4A|move.l|#$4c64, $e(a5)
004A52|move.l|#$4e92, $12(a5)
004A5A|move.l|$8(a5), d0
004A5E|bra.b|$4a86
004A60|move.l|#$4c64, $e(a5)
004A68|move.l|#$4dca, $12(a5)
004A70|move.b|$17(a5), d0
004A74|ext.w|d0
004A76|move.w|d0, -(a7)
004A78|jsr|$4a9a.l
004A7E|addq.w|#$2, a7
004A80|ext.l|d0
004A82|add.l|$8(a5), d0
004A86|move.l|d0, (a5)
004A88|move.l|d0, $4(a5)
004A8C|clr.w|$c(a5)
004A90|movem.l|-$8(a6), d7/a5
004A96|unlk|a6
004A98|rts|
004A9A|link.w|a6, #$fffc
004A9E|movem.l|d7, (a7)
004AA2|moveq|#$1, d0
004AA4|move.w|d0, -(a7)
004AA6|clr.l|-(a7)
004AA8|move.w|$8(a6), -(a7)
004AAC|jsr|$519e.l
004AB2|addq.w|#$8, a7
004AB4|move.l|d0, d7
004AB6|cmpi.l|#$ffffffff, d0
004ABC|bne.b|$4ac2
004ABE|clr.w|d0
004AC0|bra.b|$4ad0
004AC2|move.w|d7, d0
004AC4|andi.l|#$ffff, d0
004ACA|divu.w|#$200, d0
004ACE|swap|d0
004AD0|movem.l|-$4(a6), d7
004AD6|unlk|a6
004AD8|rts|
004ADA|link.w|a6, #$fffc
004ADE|movem.l|a5, (a7)
004AE2|movea.l|$8(a6), a5
004AE6|move.l|a5, -(a7)
004AE8|jsr|$49d4.l
004AEE|addq.w|#$4, a7
004AF0|move.l|a5, -(a7)
004AF2|movea.l|$e(a5), a0
004AF6|jsr|(a0)
004AF8|addq.w|#$4, a7
004AFA|movem.l|-$4(a6), a5
004B00|unlk|a6
004B02|rts|
004B04|link.w|a6, #$fff8
004B08|movem.l|d7/a5, (a7)
004B0C|move.w|$8(a6), d7
004B10|movea.l|$a(a6), a5
004B14|move.l|a5, -(a7)
004B16|jsr|$49d4.l
004B1C|addq.w|#$4, a7
004B1E|move.l|a5, -(a7)
004B20|move.w|d7, -(a7)
004B22|movea.l|$12(a5), a0
004B26|jsr|(a0)
004B28|addq.w|#$6, a7
004B2A|movem.l|-$8(a6), d7/a5
004B30|unlk|a6
004B32|rts|
004B34|link.w|a6, #$fffc
004B38|movem.l|a5, (a7)
004B3C|movea.l|#$975c, a5
004B42|cmpa.l|#$9710, a5
004B48|bcs.b|$4b5c
004B4A|tst.l|(a5)
004B4C|beq.b|$4b58
004B4E|move.l|(a5), -(a7)
004B50|jsr|$4b66.l
004B56|addq.w|#$4, a7
004B58|subq.l|#$4, a5
004B5A|bra.b|$4b42
004B5C|movem.l|-$4(a6), a5
004B62|unlk|a6
004B64|rts|
004B66|link.w|a6, #$fff8
004B6A|movem.l|d7/a5, (a7)
004B6E|movea.l|$8(a6), a5
004B72|move.b|$16(a5), d0
004B76|ext.w|d0
004B78|andi.w|#$1, d0
004B7C|bne.b|$4b82
004B7E|moveq|#$ff, d0
004B80|bra.b|$4bc2
004B82|move.l|a5, -(a7)
004B84|jsr|$4bcc.l
004B8A|addq.w|#$4, a7
004B8C|move.w|d0, d7
004B8E|move.b|$17(a5), d0
004B92|ext.w|d0
004B94|move.w|d0, -(a7)
004B96|jsr|$4fec.l
004B9C|addq.w|#$2, a7
004B9E|tst.l|$8(a5)
004BA2|beq.b|$4bbc
004BA4|move.b|$16(a5), d0
004BA8|ext.w|d0
004BAA|andi.w|#$2, d0
004BAE|bne.b|$4bbc
004BB0|move.l|$8(a5), -(a7)
004BB4|jsr|$3f92.l
004BBA|addq.w|#$4, a7
004BBC|clr.b|$16(a5)
004BC0|move.w|d7, d0
004BC2|movem.l|-$8(a6), d7/a5
004BC8|unlk|a6
004BCA|rts|
004BCC|link.w|a6, #$fff8
004BD0|movem.l|d7/a5, (a7)
004BD4|movea.l|$8(a6), a5
004BD8|clr.w|$c(a5)
004BDC|clr.w|$6438.l
004BE2|move.b|$16(a5), d0
004BE6|ext.w|d0
004BE8|andi.w|#$80, d0
004BEC|bne.b|$4c58
004BEE|move.l|(a5), d0
004BF0|sub.l|$4(a5), d0
004BF4|move.w|d0, d7
004BF6|ble.b|$4c26
004BF8|move.w|d7, -(a7)
004BFA|move.l|$4(a5), -(a7)
004BFE|move.b|$17(a5), d0
004C02|ext.w|d0
004C04|move.w|d0, -(a7)
004C06|jsr|$5606.l
004C0C|addq.w|#$8, a7
004C0E|move.w|d0, d1
004C10|move.w|d7, d0
004C12|cmp.w|d1, d0
004C14|beq.b|$4c26
004C16|move.w|$6438.l, d0
004C1C|ext.l|d0
004C1E|cmpi.l|#$20, d0
004C24|bne.b|$4c52
004C26|tst.w|d7
004C28|blt.b|$4c4e
004C2A|move.l|$8(a5), d0
004C2E|move.l|d0, -(a7)
004C30|move.w|#$200, d0
004C34|ext.l|d0
004C36|add.l|d0, (a7)
004C38|move.l|(a7)+, d0
004C3A|cmp.l|(a5), d0
004C3C|bne.b|$4c4a
004C3E|move.l|$8(a5), d0
004C42|move.l|d0, (a5)
004C44|move.l|d0, $4(a5)
004C48|bra.b|$4c4e
004C4A|move.l|(a5), $4(a5)
004C4E|clr.w|d0
004C50|bra.b|$4c5a
004C52|ori.b|#$80, $16(a5)
004C58|moveq|#$ff, d0
004C5A|movem.l|-$8(a6), d7/a5
004C60|unlk|a6
004C62|rts|
004C64|link.w|a6, #$fffc
004C68|movem.l|a5, (a7)
004C6C|movea.l|$8(a6), a5
004C70|move.l|a5, -(a7)
004C72|jsr|$4bcc.l
004C78|addq.w|#$4, a7
004C7A|tst.w|d0
004C7C|beq.b|$4c84
004C7E|moveq|#$ff, d0
004C80|bra.w|$4d20
004C84|cmpi.l|#$4e92, $978c.l
004C8E|bne.b|$4c9e
004C90|move.l|#$977a, -(a7)
004C96|jsr|$4bcc.l
004C9C|addq.w|#$4, a7
004C9E|clr.w|$6438.l
004CA4|move.l|$8(a5), d0
004CA8|move.l|d0, -(a7)
004CAA|move.w|#$200, d0
004CAE|ext.l|d0
004CB0|add.l|d0, (a7)
004CB2|move.l|(a7)+, d0
004CB4|sub.l|$4(a5), d0
004CB8|move.w|d0, -(a7)
004CBA|move.l|$4(a5), -(a7)
004CBE|move.b|$17(a5), d0
004CC2|ext.w|d0
004CC4|move.w|d0, -(a7)
004CC6|jsr|$5256.l
004CCC|addq.w|#$8, a7
004CCE|neg.w|d0
004CD0|move.w|d0, $c(a5)
004CD4|cmpi.w|#$1, d0
004CD8|bne.b|$4cf6
004CDA|move.w|$6438.l, d0
004CE0|ext.l|d0
004CE2|cmpi.l|#$20, d0
004CE8|beq.b|$4cf0
004CEA|ori.b|#$80, $16(a5)
004CF0|clr.w|$c(a5)
004CF4|bra.b|$4c7e
004CF6|tst.w|$c(a5)
004CFA|bne.b|$4d06
004CFC|ori.b|#$40, $16(a5)
004D02|bra.w|$4c7e
004D06|move.w|$c(a5), d0
004D0A|addq.w|#$1, $c(a5)
004D0E|movea.l|$4(a5), a0
004D12|suba.w|d0, a0
004D14|move.l|a0, $4(a5)
004D18|movea.l|(a5), a0
004D1A|addq.l|#$1, (a5)
004D1C|clr.w|d0
004D1E|move.b|(a0), d0
004D20|movem.l|-$4(a6), a5
004D26|unlk|a6
004D28|rts|
004D2A|link.w|a6, #$fffa
004D2E|movem.l|a5, (a7)
004D32|movea.l|$8(a6), a5
004D36|cmpi.l|#$4e92, $978c.l
004D40|bne.b|$4d50
004D42|move.l|#$977a, -(a7)
004D48|jsr|$4bcc.l
004D4E|addq.w|#$4, a7
004D50|clr.w|$c(a5)
004D54|clr.w|$6438.l
004D5A|moveq|#$1, d0
004D5C|move.w|d0, -(a7)
004D5E|pea.l|-$2(a6)
004D62|move.b|$17(a5), d0
004D66|ext.w|d0
004D68|move.w|d0, -(a7)
004D6A|jsr|$5256.l
004D70|addq.w|#$8, a7
004D72|cmpi.w|#$ffff, d0
004D76|beq.b|$4d84
004D78|tst.w|d0
004D7A|beq.b|$4d9c
004D7C|clr.w|d0
004D7E|move.b|-$2(a6), d0
004D82|bra.b|$4da4
004D84|move.w|$6438.l, d0
004D8A|ext.l|d0
004D8C|cmpi.l|#$20, d0
004D92|beq.b|$4da2
004D94|ori.b|#$80, $16(a5)
004D9A|bra.b|$4da2
004D9C|ori.b|#$40, $16(a5)
004DA2|moveq|#$ff, d0
004DA4|movem.l|-$6(a6), a5
004DAA|unlk|a6
004DAC|rts|
004DAE|link.w|a6, #$fffc
004DB2|movem.l|a5, (a7)
004DB6|movea.l|$8(a6), a5
004DBA|clr.w|$c(a5)
004DBE|moveq|#$ff, d0
004DC0|movem.l|-$4(a6), a5
004DC6|unlk|a6
004DC8|rts|
004DCA|link.w|a6, #$fffc
004DCE|movem.l|a5, (a7)
004DD2|movea.l|$a(a6), a5
004DD6|move.l|a5, -(a7)
004DD8|jsr|$4ef4.l
004DDE|addq.w|#$4, a7
004DE0|tst.w|d0
004DE2|beq.b|$4de8
004DE4|moveq|#$ff, d0
004DE6|bra.b|$4e0c
004DE8|move.l|$8(a5), d0
004DEC|move.l|d0, -(a7)
004DEE|move.w|#$200, d0
004DF2|ext.l|d0
004DF4|add.l|d0, (a7)
004DF6|move.l|(a7)+, d0
004DF8|sub.l|$4(a5), d0
004DFC|subq.w|#$1, d0
004DFE|move.w|d0, $c(a5)
004E02|movea.l|(a5), a0
004E04|addq.l|#$1, (a5)
004E06|move.w|$8(a6), d0
004E0A|move.b|d0, (a0)
004E0C|movem.l|-$4(a6), a5
004E12|unlk|a6
004E14|rts|
004E16|link.w|a6, #$fff6
004E1A|movem.l|d7/a5, (a7)
004E1E|move.w|$8(a6), d7
004E22|movea.l|$a(a6), a5
004E26|move.b|d7, -$2(a6)
004E2A|clr.w|$c(a5)
004E2E|clr.w|$6438.l
004E34|move.b|$16(a5), d0
004E38|ext.w|d0
004E3A|andi.w|#$80, d0
004E3E|bne.b|$4e86
004E40|move.l|a5, -(a7)
004E42|jsr|$4ef4.l
004E48|addq.w|#$4, a7
004E4A|tst.w|d0
004E4C|bne.b|$4e86
004E4E|moveq|#$1, d0
004E50|move.w|d0, -(a7)
004E52|pea.l|-$2(a6)
004E56|move.b|$17(a5), d0
004E5A|ext.w|d0
004E5C|move.w|d0, -(a7)
004E5E|jsr|$5606.l
004E64|addq.w|#$8, a7
004E66|cmpi.w|#$1, d0
004E6A|bne.b|$4e70
004E6C|move.w|d7, d0
004E6E|bra.b|$4e88
004E70|move.w|$6438.l, d0
004E76|ext.l|d0
004E78|cmpi.l|#$20, d0
004E7E|beq.b|$4e86
004E80|ori.b|#$80, $16(a5)
004E86|moveq|#$ff, d0
004E88|movem.l|-$a(a6), d7/a5
004E8E|unlk|a6
004E90|rts|
004E92|link.w|a6, #$fffc
004E96|movem.l|a5, (a7)
004E9A|movea.l|$a(a6), a5
004E9E|clr.w|$c(a5)
004EA2|move.l|$8(a5), d0
004EA6|move.l|d0, -(a7)
004EA8|move.w|#$200, d0
004EAC|ext.l|d0
004EAE|add.l|d0, (a7)
004EB0|move.l|(a7)+, d0
004EB2|cmp.l|(a5), d0
004EB4|bne.b|$4ec4
004EB6|move.l|a5, -(a7)
004EB8|jsr|$4bcc.l
004EBE|addq.w|#$4, a7
004EC0|tst.w|d0
004EC2|bne.b|$4ee2
004EC4|movea.l|(a5), a0
004EC6|addq.l|#$1, (a5)
004EC8|move.w|$8(a6), d0
004ECC|move.b|d0, (a0)
004ECE|cmpi.w|#$a, d0
004ED2|bne.b|$4ee6
004ED4|move.l|a5, -(a7)
004ED6|jsr|$4bcc.l
004EDC|addq.w|#$4, a7
004EDE|tst.w|d0
004EE0|beq.b|$4ee6
004EE2|moveq|#$ff, d0
004EE4|bra.b|$4eea
004EE6|move.w|$8(a6), d0
004EEA|movem.l|-$4(a6), a5
004EF0|unlk|a6
004EF2|rts|
004EF4|link.w|a6, #$fffc
004EF8|movem.l|a5, (a7)
004EFC|movea.l|$8(a6), a5
004F00|move.b|$16(a5), d0
004F04|ext.w|d0
004F06|andi.w|#$4, d0
004F0A|beq.b|$4f16
004F0C|move.l|a5, -(a7)
004F0E|movea.l|$e(a5), a0
004F12|jsr|(a0)
004F14|addq.w|#$4, a7
004F16|move.l|$4(a5), d0
004F1A|cmp.l|(a5), d0
004F1C|bhi.b|$4f2a
004F1E|move.l|a5, -(a7)
004F20|jsr|$4bcc.l
004F26|addq.w|#$4, a7
004F28|bra.b|$4f5e
004F2A|moveq|#$1, d0
004F2C|move.w|d0, -(a7)
004F2E|move.l|(a5), d0
004F30|sub.l|$4(a5), d0
004F34|ext.l|d0
004F36|move.l|d0, -(a7)
004F38|move.b|$17(a5), d0
004F3C|ext.w|d0
004F3E|move.w|d0, -(a7)
004F40|jsr|$519e.l
004F46|addq.w|#$8, a7
004F48|cmpi.l|#$ffffffff, d0
004F4E|bne.b|$4f54
004F50|moveq|#$ff, d0
004F52|bra.b|$4f5e
004F54|move.l|(a5), $4(a5)
004F58|clr.w|$c(a5)
004F5C|clr.w|d0
004F5E|movem.l|-$4(a6), a5
004F64|unlk|a6
004F66|rts|
004F68|link.w|a6, #$0
004F6C|jsr|$4b34.l
004F72|move.w|$8(a6), -(a7)
004F76|jsr|$4fbe.l
004F7C|addq.w|#$2, a7
004F7E|unlk|a6
004F80|rts|
004F82|link.w|a6, #$0
004F86|move.l|#$97ae, -(a7)
004F8C|move.l|#$9794, -(a7)
004F92|jsr|$4030.l
004F98|addq.w|#$8, a7
004F9A|move.l|#$97d1, -(a7)
004FA0|move.l|#$9794, -(a7)
004FA6|jsr|$4030.l
004FAC|addq.w|#$8, a7
004FAE|moveq|#$1, d0
004FB0|move.w|d0, -(a7)
004FB2|jsr|$4f68.l
004FB8|addq.w|#$2, a7
004FBA|unlk|a6
004FBC|rts|
004FBE|link.w|a6, #$0
004FC2|move.w|$8(a6), -(a7)
004FC6|moveq|#$4c, d0
004FC8|move.w|d0, -(a7)
004FCA|jsr|$58b4.l
004FD0|addq.w|#$4, a7
004FD2|unlk|a6
004FD4|rts|
004FD6|move.l|$4(a7), d0
004FDA|swap|d0
004FDC|ror.w|#$8, d0
004FDE|swap|d0
004FE0|rol.w|#$8, d0
004FE2|rts|
004FE4|move.w|$4(a7), d0
004FE8|ror.w|#$8, d0
004FEA|rts|
004FEC|link.w|a6, #$0
004FF0|cmpi.w|#$5, $8(a6)
004FF6|bgt.b|$500a
004FF8|move.w|$8(a6), -(a7)
004FFC|jsr|$5636.l
005002|addq.w|#$2, a7
005004|cmpi.w|#$43, d0
005008|beq.b|$5036
00500A|moveq|#$3f, d0
00500C|move.w|d0, -(a7)
00500E|move.w|$8(a6), -(a7)
005012|jsr|$5690.l
005018|addq.w|#$4, a7
00501A|move.w|$8(a6), -(a7)
00501E|moveq|#$3e, d0
005020|move.w|d0, -(a7)
005022|jsr|$58b4.l
005028|addq.w|#$4, a7
00502A|move.l|d0, -(a7)
00502C|jsr|$5732.l
005032|addq.w|#$4, a7
005034|bra.b|$5038
005036|clr.w|d0
005038|unlk|a6
00503A|rts|
00503C|link.w|a6, #$ffde
005040|movem.l|d7, (a7)
005044|clr.w|-(a7)
005046|move.l|$8(a6), -(a7)
00504A|moveq|#$3c, d0
00504C|move.w|d0, -(a7)
00504E|jsr|$58b4.l
005054|addq.w|#$8, a7
005056|move.w|d0, d7
005058|bge.b|$509e
00505A|cmpi.w|#$fffd, d7
00505E|blt.b|$5074
005060|cmpi.w|#$ffff, d7
005064|bgt.b|$5074
005066|move.w|d7, -(a7)
005068|jsr|$56c6.l
00506E|addq.w|#$2, a7
005070|move.w|d0, d7
005072|bra.b|$50ac
005074|pea.l|-$1e(a6)
005078|move.l|$8(a6), -(a7)
00507C|jsr|$546c.l
005082|addq.w|#$8, a7
005084|tst.w|d0
005086|blt.b|$50ac
005088|clr.w|-(a7)
00508A|move.l|$8(a6), -(a7)
00508E|moveq|#$3c, d0
005090|move.w|d0, -(a7)
005092|jsr|$58b4.l
005098|addq.w|#$8, a7
00509A|move.w|d0, d7
00509C|blt.b|$50ac
00509E|moveq|#$46, d0
0050A0|move.w|d0, -(a7)
0050A2|move.w|d7, -(a7)
0050A4|jsr|$5690.l
0050AA|addq.w|#$4, a7
0050AC|move.w|d7, d0
0050AE|ext.l|d0
0050B0|move.l|d0, -(a7)
0050B2|jsr|$5732.l
0050B8|addq.w|#$4, a7
0050BA|movem.l|-$22(a6), d7
0050C0|unlk|a6
0050C2|rts|
0050C4|link.w|a6, #$fffc
0050C8|movem.l|d7, (a7)
0050CC|move.w|$8(a6), -(a7)
0050D0|moveq|#$45, d0
0050D2|move.w|d0, -(a7)
0050D4|jsr|$58b4.l
0050DA|addq.w|#$4, a7
0050DC|move.w|d0, d7
0050DE|bge.b|$50f0
0050E0|move.w|d7, d0
0050E2|ext.l|d0
0050E4|move.l|d0, -(a7)
0050E6|jsr|$5732.l
0050EC|addq.w|#$4, a7
0050EE|bra.b|$5112
0050F0|move.w|$8(a6), -(a7)
0050F4|jsr|$5636.l
0050FA|addq.w|#$2, a7
0050FC|move.w|d0, $8(a6)
005100|blt.b|$5110
005102|move.w|$8(a6), -(a7)
005106|move.w|d7, -(a7)
005108|jsr|$5690.l
00510E|addq.w|#$4, a7
005110|move.w|d7, d0
005112|movem.l|-$4(a6), d7
005118|unlk|a6
00511A|rts|
00511C|link.w|a6, #$fffc
005120|movem.l|d7, (a7)
005124|move.w|$8(a6), -(a7)
005128|move.w|$a(a6), -(a7)
00512C|moveq|#$46, d1
00512E|move.w|d1, -(a7)
005130|jsr|$58b4.l
005136|addq.w|#$6, a7
005138|move.w|d0, d7
00513A|tst.w|d0
00513C|bne.b|$5166
00513E|move.w|$8(a6), -(a7)
005142|jsr|$5636.l
005148|addq.w|#$2, a7
00514A|move.w|d0, $8(a6)
00514E|blt.b|$5166
005150|move.w|$8(a6), -(a7)
005154|move.w|$a(a6), -(a7)
005158|jsr|$5690.l
00515E|addq.w|#$4, a7
005160|move.w|$a(a6), d0
005164|bra.b|$5174
005166|move.w|d7, d0
005168|ext.l|d0
00516A|move.l|d0, -(a7)
00516C|jsr|$5732.l
005172|addq.w|#$4, a7
005174|movem.l|-$4(a6), d7
00517A|unlk|a6
00517C|rts|
00517E|link.w|a6, #$0
005182|move.w|$8(a6), -(a7)
005186|jsr|$5636.l
00518C|addq.w|#$2, a7
00518E|cmpi.w|#$43, d0
005192|bne.b|$5198
005194|moveq|#$1, d0
005196|bra.b|$519a
005198|clr.w|d0
00519A|unlk|a6
00519C|rts|
00519E|link.w|a6, #$0
0051A2|move.w|$e(a6), -(a7)
0051A6|move.w|$8(a6), -(a7)
0051AA|move.l|$a(a6), -(a7)
0051AE|moveq|#$42, d0
0051B0|move.w|d0, -(a7)
0051B2|jsr|$58b4.l
0051B8|lea.l|$a(a7), a7
0051BC|move.l|d0, -(a7)
0051BE|jsr|$5732.l
0051C4|addq.w|#$4, a7
0051C6|unlk|a6
0051C8|rts|
0051CA|link.w|a6, #$ffde
0051CE|movem.l|d7, (a7)
0051D2|move.w|$c(a6), -(a7)
0051D6|move.l|$8(a6), -(a7)
0051DA|moveq|#$3d, d0
0051DC|move.w|d0, -(a7)
0051DE|jsr|$58b4.l
0051E4|addq.w|#$8, a7
0051E6|move.w|d0, d7
0051E8|bge.b|$5230
0051EA|cmpi.w|#$fffd, d7
0051EE|blt.b|$5204
0051F0|cmpi.w|#$ffff, d7
0051F4|bgt.b|$5204
0051F6|move.w|d7, -(a7)
0051F8|jsr|$56c6.l
0051FE|addq.w|#$2, a7
005200|move.w|d0, d7
005202|bra.b|$523e
005204|pea.l|-$1e(a6)
005208|move.l|$8(a6), -(a7)
00520C|jsr|$546c.l
005212|addq.w|#$8, a7
005214|tst.w|d0
005216|blt.b|$523e
005218|move.w|$c(a6), -(a7)
00521C|move.l|$8(a6), -(a7)
005220|moveq|#$3d, d0
005222|move.w|d0, -(a7)
005224|jsr|$58b4.l
00522A|addq.w|#$8, a7
00522C|move.w|d0, d7
00522E|blt.b|$523e
005230|moveq|#$46, d0
005232|move.w|d0, -(a7)
005234|move.w|d7, -(a7)
005236|jsr|$5690.l
00523C|addq.w|#$4, a7
00523E|move.w|d7, d0
005240|ext.l|d0
005242|move.l|d0, -(a7)
005244|jsr|$5732.l
00524A|addq.w|#$4, a7
00524C|movem.l|-$22(a6), d7
005252|unlk|a6
005254|rts|
005256|link.w|a6, #$fff0
00525A|movem.l|d5-d7/a5, (a7)
00525E|move.w|$8(a6), -(a7)
005262|jsr|$5636.l
005268|addq.w|#$2, a7
00526A|cmpi.w|#$43, d0
00526E|bne.w|$5344
005272|clr.w|d6
005274|move.b|$9dbf.l, d0
00527A|ext.w|d0
00527C|move.w|d0, d7
00527E|move.b|$9dbe.l, d0
005284|ext.w|d0
005286|ext.l|d0
005288|addi.l|#$9dbe, d0
00528E|movea.l|d0, a5
005290|subq.w|#$1, $e(a6)
005294|blt.w|$532c
005298|subq.w|#$1, d7
00529A|bge.b|$5308
00529C|moveq|#$51, d0
00529E|move.b|d0, $9dbe.l
0052A4|clr.b|$9dbf.l
0052AA|move.l|#$9dbe, -(a7)
0052B0|moveq|#$a, d0
0052B2|move.w|d0, -(a7)
0052B4|jsr|$58b4.l
0052BA|addq.w|#$6, a7
0052BC|move.w|d0, d7
0052BE|bge.b|$52c8
0052C0|move.w|d7, d0
0052C2|ext.l|d0
0052C4|bra.w|$5362
0052C8|moveq|#$a, d0
0052CA|move.w|d0, -(a7)
0052CC|moveq|#$2, d0
0052CE|move.w|d0, -(a7)
0052D0|moveq|#$3, d0
0052D2|move.w|d0, -(a7)
0052D4|jsr|$58c4.l
0052DA|addq.w|#$6, a7
0052DC|moveq|#$2, d0
0052DE|move.b|d0, $9dbe.l
0052E4|move.b|$9dbf.l, d0
0052EA|ext.w|d0
0052EC|move.w|d0, d7
0052EE|move.b|$9dbe.l, d0
0052F4|ext.w|d0
0052F6|ext.l|d0
0052F8|addi.l|#$9dbe, d0
0052FE|movea.l|d0, a5
005300|movea.w|d7, a0
005302|adda.l|a5, a0
005304|moveq|#$a, d0
005306|move.b|d0, (a0)
005308|move.b|(a5)+, d0
00530A|ext.w|d0
00530C|move.w|d0, d5
00530E|cmpi.w|#$1a, d5
005312|bne.b|$5318
005314|clr.w|d7
005316|bra.b|$532c
005318|movea.l|$a(a6), a0
00531C|addq.l|#$1, $a(a6)
005320|move.b|d5, (a0)
005322|addq.w|#$1, d6
005324|cmpi.w|#$a, d5
005328|bne.w|$5290
00532C|move.l|a5, d0
00532E|subi.l|#$9dbe, d0
005334|move.b|d0, $9dbe.l
00533A|move.b|d7, $9dbf.l
005340|move.w|d6, d0
005342|bra.b|$536c
005344|move.l|$a(a6), -(a7)
005348|move.w|$e(a6), d0
00534C|ext.l|d0
00534E|move.l|d0, -(a7)
005350|move.w|$8(a6), -(a7)
005354|moveq|#$3f, d0
005356|move.w|d0, -(a7)
005358|jsr|$58b4.l
00535E|lea.l|$c(a7), a7
005362|move.l|d0, -(a7)
005364|jsr|$5732.l
00536A|addq.w|#$4, a7
00536C|movem.l|-$10(a6), d5-d7/a5
005372|unlk|a6
005374|rts|
005376|link.w|a6, #$fff8
00537A|movem.l|d6-d7, (a7)
00537E|move.l|$8(a6), d7
005382|tst.l|d7
005384|bge.b|$538e
005386|move.l|#$ffffffff, d0
00538C|bra.b|$53c2
00538E|tst.l|d7
005390|bne.b|$539a
005392|move.l|$ffffff04.l, d0
005398|bra.b|$53c2
00539A|addq.l|#$1, d7
00539C|move.l|d7, d0
00539E|andi.w|#$fffe, d0
0053A2|move.l|d0, d7
0053A4|move.l|d7, -(a7)
0053A6|moveq|#$48, d0
0053A8|move.w|d0, -(a7)
0053AA|jsr|$58b4.l
0053B0|addq.w|#$6, a7
0053B2|move.l|d0, d6
0053B4|beq.b|$5386
0053B6|move.l|d7, d0
0053B8|add.l|d6, d0
0053BA|move.l|d0, $ffffff04.l
0053C0|move.l|d6, d0
0053C2|movem.l|-$8(a6), d6-d7
0053C8|unlk|a6
0053CA|rts|
0053CC|link.w|a6, #$0
0053D0|move.w|$8(a6), d0
0053D4|ext.l|d0
0053D6|move.l|d0, -(a7)
0053D8|jsr|$5376.l
0053DE|addq.w|#$4, a7
0053E0|unlk|a6
0053E2|rts|
0053E4|link.w|a6, #$fff8
0053E8|movem.l|d7/a5, (a7)
0053EC|movea.l|$8(a6), a5
0053F0|move.b|(a5)+, d0
0053F2|ext.w|d0
0053F4|ext.l|d0
0053F6|move.l|d0, d7
0053F8|cmpi.b|#$3a, (a5)
0053FC|beq.b|$5402
0053FE|clr.w|d0
005400|bra.b|$5462
005402|subi.l|#$61, d7
005408|move.l|d7, d0
00540A|cmpi.l|#$18, d0
005410|bcs.b|$5422
005412|addi.l|#$20, d7
005418|move.l|d7, d0
00541A|cmpi.l|#$18, d0
005420|bcc.b|$53fe
005422|move.w|d7, d0
005424|move.w|d0, $9e16.l
00542A|move.w|d7, d0
00542C|moveq|#$1, d1
00542E|lsl.l|d0, d1
005430|move.l|d1, d7
005432|tst.l|$9e12.l
005438|bne.b|$545a
00543A|moveq|#$19, d0
00543C|move.w|d0, -(a7)
00543E|jsr|$58b4.l
005444|addq.w|#$2, a7
005446|move.w|d0, -(a7)
005448|moveq|#$e, d0
00544A|move.w|d0, -(a7)
00544C|jsr|$58b4.l
005452|addq.w|#$4, a7
005454|move.l|d0, $9e12.l
00545A|move.l|d7, d0
00545C|and.l|$9e12.l, d0
005462|movem.l|-$8(a6), d7/a5
005468|unlk|a6
00546A|rts|
00546C|link.w|a6, #$fff4
005470|movem.l|d6-d7/a5, (a7)
005474|movea.l|$c(a6), a5
005478|movea.l|#$9e18, a1
00547E|movea.l|a5, a0
005480|move.w|#$1e, d0
005484|bra.b|$548c
005486|move.b|(a1), (a0)
005488|addq.w|#$1, a0
00548A|addq.w|#$1, a1
00548C|dbra|d0, $5486
005490|move.l|#$9e36, -(a7)
005496|moveq|#$1a, d0
005498|move.w|d0, -(a7)
00549A|jsr|$58b4.l
0054A0|addq.w|#$6, a7
0054A2|clr.w|d6
0054A4|moveq|#$7f, d0
0054A6|move.w|d0, -(a7)
0054A8|move.l|$8(a6), -(a7)
0054AC|moveq|#$4e, d0
0054AE|move.w|d0, -(a7)
0054B0|jsr|$58b4.l
0054B6|addq.w|#$8, a7
0054B8|move.w|d0, d7
0054BA|bge.w|$5596
0054BE|tst.w|d6
0054C0|bne.b|$5528
0054C2|move.l|$8(a6), -(a7)
0054C6|jsr|$53e4.l
0054CC|addq.w|#$4, a7
0054CE|tst.w|d0
0054D0|bne.b|$54e6
0054D2|moveq|#$19, d0
0054D4|move.w|d0, -(a7)
0054D6|jsr|$58b4.l
0054DC|addq.w|#$2, a7
0054DE|move.w|d0, $9e16.l
0054E4|blt.b|$5528
0054E6|move.w|$9e16.l, -(a7)
0054EC|moveq|#$9, d0
0054EE|move.w|d0, -(a7)
0054F0|jsr|$58c4.l
0054F6|addq.w|#$4, a7
0054F8|tst.l|d0
0054FA|ble.b|$5528
0054FC|move.w|$9e16.l, d0
005502|addi.w|#$61, d0
005506|move.b|d0, $97f6.l
00550C|move.w|#$ff, -(a7)
005510|move.l|#$97f6, -(a7)
005516|moveq|#$4e, d0
005518|move.w|d0, -(a7)
00551A|jsr|$58b4.l
005520|addq.w|#$8, a7
005522|addq.w|#$1, d6
005524|bra.w|$54a4
005528|move.l|$8(a6), -(a7)
00552C|jsr|$53e4.l
005532|addq.w|#$4, a7
005534|tst.w|d0
005536|beq.b|$5548
005538|movea.l|$8(a6), a0
00553C|cmpi.b|#$5c, $2(a0)
005542|bne.b|$5548
005544|addq.l|#$2, $8(a6)
005548|movea.l|$8(a6), a0
00554C|cmpi.b|#$5c, (a0)
005550|beq.b|$555c
005552|movea.l|$8(a6), a0
005556|cmpi.b|#$2e, (a0)
00555A|bne.b|$5586
00555C|movea.l|$8(a6), a0
005560|tst.b|$1(a0)
005564|beq.b|$557c
005566|movea.l|$8(a6), a0
00556A|cmpi.b|#$2e, $1(a0)
005570|bne.b|$5586
005572|movea.l|$8(a6), a0
005576|tst.b|$2(a0)
00557A|bne.b|$5586
00557C|moveq|#$10, d0
00557E|move.w|d0, $4(a5)
005582|clr.w|d0
005584|bra.b|$55fc
005586|move.w|d7, d0
005588|ext.l|d0
00558A|move.l|d0, -(a7)
00558C|jsr|$5732.l
005592|addq.w|#$4, a7
005594|bra.b|$55fc
005596|move.b|$9e4b.l, d0
00559C|ext.w|d0
00559E|move.w|d0, $4(a5)
0055A2|move.l|$9e50.l, $e(a5)
0055AA|move.l|$9e4c.l, -(a7)
0055B0|jsr|$5754.l
0055B6|addq.w|#$4, a7
0055B8|move.l|d0, $1a(a5)
0055BC|move.l|d0, $16(a5)
0055C0|move.l|d0, $12(a5)
0055C4|move.b|$9e4a.l, d1
0055CA|ext.w|d1
0055CC|andi.w|#$ff, d1
0055D0|move.b|$9e49.l, d0
0055D6|ext.w|d0
0055D8|lsl.w|#$8, d0
0055DA|add.w|d1, d0
0055DC|move.w|d0, (a5)
0055DE|move.b|$9e46.l, d1
0055E4|ext.w|d1
0055E6|andi.w|#$ff, d1
0055EA|move.b|$9e45.l, d0
0055F0|ext.w|d0
0055F2|lsl.w|#$8, d0
0055F4|add.w|d1, d0
0055F6|move.w|d0, $2(a5)
0055FA|move.w|d7, d0
0055FC|movem.l|-$c(a6), d6-d7/a5
005602|unlk|a6
005604|rts|
005606|link.w|a6, #$0
00560A|move.l|$a(a6), -(a7)
00560E|move.w|$e(a6), d0
005612|ext.l|d0
005614|move.l|d0, -(a7)
005616|move.w|$8(a6), -(a7)
00561A|moveq|#$40, d0
00561C|move.w|d0, -(a7)
00561E|jsr|$58b4.l
005624|lea.l|$c(a7), a7
005628|move.l|d0, -(a7)
00562A|jsr|$5732.l
005630|addq.w|#$4, a7
005632|unlk|a6
005634|rts|
005636|link.w|a6, #$fff8
00563A|movem.l|d7/a5, (a7)
00563E|move.w|$8(a6), d7
005642|move.w|d7, d0
005644|addq.w|#$3, d0
005646|cmpi.w|#$2, d0
00564A|bhi.b|$5668
00564C|lsl.w|#$2, d0
00564E|movea.w|d0, a0
005650|adda.l|#$6420, a0
005656|movea.l|(a0), a0
005658|jmp|(a0)
00565A|bra.b|$5686
00565C|moveq|#$50, d0
00565E|bra.b|$5686
005660|moveq|#$41, d0
005662|bra.b|$5686
005664|moveq|#$43, d0
005666|bra.b|$5686
005668|tst.w|d7
00566A|blt.b|$567a
00566C|movea.l|$97fe.l, a5
005672|subq.w|#$1, d7
005674|blt.b|$567e
005676|tst.b|(a5)+
005678|bne.b|$5672
00567A|moveq|#$ff, d0
00567C|bra.b|$5686
00567E|tst.b|(a5)
005680|beq.b|$567a
005682|move.b|(a5), d0
005684|ext.w|d0
005686|movem.l|-$8(a6), d7/a5
00568C|unlk|a6
00568E|rts|
005690|link.w|a6, #$fff8
005694|movem.l|d7/a5, (a7)
005698|move.w|$8(a6), d7
00569C|tst.w|d7
00569E|blt.b|$56ae
0056A0|movea.l|$97fe.l, a5
0056A6|subq.w|#$1, d7
0056A8|blt.b|$56b2
0056AA|tst.b|(a5)+
0056AC|bne.b|$56a6
0056AE|moveq|#$ff, d0
0056B0|bra.b|$56bc
0056B2|tst.b|(a5)
0056B4|beq.b|$56ae
0056B6|move.w|$a(a6), d0
0056BA|move.b|d0, (a5)
0056BC|movem.l|-$8(a6), d7/a5
0056C2|unlk|a6
0056C4|rts|
0056C6|link.w|a6, #$fff8
0056CA|movem.l|d7/a5, (a7)
0056CE|move.w|$8(a6), d7
0056D2|move.w|d7, d0
0056D4|addq.w|#$3, d0
0056D6|cmpi.w|#$2, d0
0056DA|bhi.b|$5726
0056DC|lsl.w|#$2, d0
0056DE|movea.w|d0, a0
0056E0|adda.l|#$642c, a0
0056E6|movea.l|(a0), a0
0056E8|jmp|(a0)
0056EA|movea.l|$97fe.l, a5
0056F0|move.b|(a5), d1
0056F2|ext.w|d1
0056F4|move.w|d7, d0
0056F6|cmp.w|d1, d0
0056F8|beq.b|$5706
0056FA|tst.b|(a5)
0056FC|bne.b|$5702
0056FE|moveq|#$dd, d0
005700|bra.b|$5728
005702|addq.l|#$1, a5
005704|bra.b|$56f0
005706|move.l|a5, d0
005708|sub.l|$97fe.l, d0
00570E|move.w|d0, -(a7)
005710|jsr|$50c4.l
005716|addq.w|#$2, a7
005718|bra.b|$5728
00571A|moveq|#$43, d7
00571C|bra.b|$56ea
00571E|moveq|#$41, d7
005720|bra.b|$56ea
005722|moveq|#$50, d7
005724|bra.b|$56ea
005726|moveq|#$db, d0
005728|movem.l|-$8(a6), d7/a5
00572E|unlk|a6
005730|rts|
005732|link.w|a6, #$0
005736|tst.l|$8(a6)
00573A|bge.b|$574c
00573C|move.l|$8(a6), d0
005740|neg.l|d0
005742|move.w|d0, $6438.l
005748|moveq|#$ff, d0
00574A|bra.b|$5750
00574C|move.l|$8(a6), d0
005750|unlk|a6
005752|rts|
005754|link.w|a6, #$fff0
005758|movem.l|d3/d5-d7, (a7)
00575C|move.l|$8(a6), d0
005760|andi.l|#$ffff, d0
005766|move.w|d0, d7
005768|move.w|d7, d0
00576A|andi.w|#$fe00, d0
00576E|lsr.w|#$8, d0
005770|lsr.w|#$1, d0
005772|addi.w|#$a, d0
005776|move.w|d0, d6
005778|move.l|#$1e13380, -(a7)
00577E|clr.l|d0
005780|move.w|d6, d0
005782|move.l|d0, -(a7)
005784|jsr|$5954.l
00578A|addq.w|#$8, a7
00578C|move.l|d0, d5
00578E|move.w|d7, d0
005790|andi.w|#$1e0, d0
005794|lsr.w|#$5, d0
005796|addi.w|#$ffff, d0
00579A|swap|d0
00579C|clr.w|d0
00579E|swap|d0
0057A0|lsl.l|#$2, d0
0057A2|movea.l|d0, a0
0057A4|adda.l|#$9820, a0
0057AA|move.l|(a0), d0
0057AC|add.l|d0, d5
0057AE|move.l|#$15180, -(a7)
0057B4|addq.w|#$1, d6
0057B6|move.w|d6, d1
0057B8|lsr.w|#$2, d1
0057BA|move.w|d7, d0
0057BC|andi.w|#$1f, d0
0057C0|add.w|d1, d0
0057C2|addi.w|#$ffff, d0
0057C6|swap|d0
0057C8|clr.w|d0
0057CA|swap|d0
0057CC|move.l|d0, -(a7)
0057CE|jsr|$5954.l
0057D4|addq.w|#$8, a7
0057D6|add.l|d0, d5
0057D8|addq.w|#$1, d6
0057DA|move.w|d6, d0
0057DC|andi.w|#$3, d0
0057E0|bne.b|$57f6
0057E2|move.w|d7, d0
0057E4|andi.w|#$1e0, d0
0057E8|lsr.w|#$5, d0
0057EA|cmpi.w|#$2, d0
0057EE|bls.b|$57f6
0057F0|addi.l|#$15180, d5
0057F6|move.l|$8(a6), d0
0057FA|asr.l|#$8, d0
0057FC|asr.l|#$8, d0
0057FE|andi.l|#$ffff, d0
005804|move.w|d0, d7
005806|move.w|d7, d0
005808|andi.w|#$1f, d0
00580C|lsl.w|#$1, d0
00580E|move.w|d7, d3
005810|andi.w|#$7e0, d3
005814|lsr.w|#$5, d3
005816|mulu.w|#$3c, d3
00581A|add.w|d0, d3
00581C|move.l|#$e10, -(a7)
005822|move.w|d7, d0
005824|andi.w|#$f800, d0
005828|lsr.w|#$8, d0
00582A|lsr.w|#$3, d0
00582C|swap|d0
00582E|clr.w|d0
005830|swap|d0
005832|move.l|d0, -(a7)
005834|jsr|$5954.l
00583A|addq.w|#$8, a7
00583C|move.w|d3, -(a7)
00583E|clr.w|-(a7)
005840|add.l|(a7)+, d0
005842|add.l|d0, d5
005844|move.l|d5, d0
005846|movem.l|-$10(a6), d3/d5-d7
00584C|unlk|a6
00584E|rts|
005850|link.w|a6, #$fff8
005854|movem.l|d7/a5, (a7)
005858|pea.l|$8(a6)
00585C|jsr|$5dc6.l
005862|addq.w|#$4, a7
005864|movea.l|d0, a5
005866|move.w|(a5), d2
005868|asr.w|#$1, d2
00586A|move.w|$2(a5), d1
00586E|lsl.w|#$5, d1
005870|move.w|$4(a5), d0
005874|lsl.w|#$8, d0
005876|lsl.w|#$3, d0
005878|add.w|d1, d0
00587A|add.w|d2, d0
00587C|ext.l|d0
00587E|move.l|d0, d7
005880|moveq|#$10, d0
005882|move.l|d7, d1
005884|lsl.l|d0, d1
005886|move.l|d1, d7
005888|addq.w|#$1, $8(a5)
00588C|move.w|$8(a5), d1
005890|lsl.w|#$5, d1
005892|move.w|$a(a5), d0
005896|subi.w|#$50, d0
00589A|lsl.w|#$8, d0
00589C|lsl.w|#$1, d0
00589E|add.w|d1, d0
0058A0|add.w|$6(a5), d0
0058A4|ext.l|d0
0058A6|add.l|d0, d7
0058A8|move.l|d7, d0
0058AA|movem.l|-$8(a6), d7/a5
0058B0|unlk|a6
0058B2|rts|
0058B4|move.l|(a7)+, $9e62.l
0058BA|trap|#$1
0058BC|movea.l|$9e62.l, a0
0058C2|jmp|(a0)
0058C4|move.l|(a7)+, $9e66.l
0058CA|trap|#$d
0058CC|movea.l|$9e66.l, a0
0058D2|jmp|(a0)
0058D4|movea.l|$8(a7), a0
0058D8|move.l|(a0), d1
0058DA|bra.b|$58e0
0058DC|move.l|$8(a7), d1
0058E0|movem.l|d2-d4, -(a7)
0058E4|move.l|d1, d4
0058E6|bpl.b|$58ea
0058E8|neg.l|d1
0058EA|move.l|$10(a7), d2
0058EE|bpl.b|$58f4
0058F0|neg.l|d2
0058F2|not.l|d4
0058F4|lea.l|$58fe(pc), a0
0058F8|jmp|$590a.l
0058FE|tst.l|d4
005900|bpl.b|$5904
005902|neg.l|d0
005904|movem.l|(a7)+, d2-d4
005908|rts|
00590A|move.w|d1, d0
00590C|mulu.w|d2, d0
00590E|move.l|d1, d3
005910|swap|d3
005912|mulu.w|d2, d3
005914|swap|d3
005916|clr.w|d3
005918|add.l|d3, d0
00591A|move.l|d2, d3
00591C|swap|d3
00591E|mulu.w|d1, d3
005920|swap|d3
005922|clr.w|d3
005924|add.l|d3, d0
005926|jmp|(a0)
005928|movea.l|$8(a7), a1
00592C|bra.b|$5932
00592E|lea.l|$8(a7), a1
005932|movem.l|d2-d3, -(a7)
005936|move.l|$c(a7), d1
00593A|move.l|(a1), d2
00593C|lea.l|$5946(pc), a0
005940|jmp|$61d8.l
005946|movem.l|(a7)+, d2-d3
00594A|rts|
00594C|movea.l|$8(a7), a0
005950|move.l|(a0), d1
005952|bra.b|$5958
005954|move.l|$8(a7), d1
005958|movem.l|d2-d3, -(a7)
00595C|move.l|$c(a7), d2
005960|lea.l|$596a(pc), a0
005964|jmp|$590a.l
00596A|movem.l|(a7)+, d2-d3
00596E|rts|
005970|movea.l|$8(a7), a1
005974|bra.b|$597a
005976|lea.l|$8(a7), a1
00597A|movem.l|d2-d3, -(a7)
00597E|move.l|(a1), d2
005980|move.l|$c(a7), d1
005984|lea.l|$598e(pc), a0
005988|jmp|$61d8.l
00598E|move.l|d1, d0
005990|movem.l|(a7)+, d2-d3
005994|rts|
005996|link.w|a6, #$fff8
00599A|movem.l|a4-a5, (a7)
00599E|move.w|$9920.l, d0
0059A4|addq.w|#$1, $9920.l
0059AA|tst.w|d0
0059AC|bgt.w|$5a66
0059B0|move.l|#$9922, -(a7)
0059B6|jsr|$6112.l
0059BC|addq.w|#$4, a7
0059BE|movea.l|d0, a5
0059C0|move.l|a5, d0
0059C2|beq.w|$5a66
0059C6|clr.l|$9854.l
0059CC|movea.l|#$9858, a4
0059D2|tst.b|(a5)
0059D4|beq.b|$59e8
0059D6|cmpi.b|#$3a, (a5)
0059DA|beq.b|$59e8
0059DC|cmpa.l|#$9877, a4
0059E2|bcc.b|$59e8
0059E4|move.b|(a5)+, (a4)+
0059E6|bra.b|$59d2
0059E8|clr.b|(a4)+
0059EA|tst.b|(a5)
0059EC|beq.b|$59f4
0059EE|cmpi.b|#$3a, (a5)+
0059F2|bne.b|$59ea
0059F4|moveq|#$3c, d0
0059F6|move.l|d0, -(a7)
0059F8|move.l|a5, -(a7)
0059FA|jsr|$6202.l
005A00|addq.w|#$4, a7
005A02|ext.l|d0
005A04|move.l|d0, -(a7)
005A06|jsr|$58dc.l
005A0C|addq.w|#$8, a7
005A0E|move.l|d0, $9854.l
005A14|tst.b|(a5)
005A16|beq.b|$5a1e
005A18|cmpi.b|#$3a, (a5)+
005A1C|bne.b|$5a14
005A1E|movea.l|#$9878, a4
005A24|tst.b|(a5)
005A26|beq.b|$5a3a
005A28|cmpi.b|#$3a, (a5)
005A2C|beq.b|$5a3a
005A2E|cmpa.l|#$9897, a4
005A34|bcc.b|$5a3a
005A36|move.b|(a5)+, (a4)+
005A38|bra.b|$5a24
005A3A|clr.b|(a4)+
005A3C|tst.b|(a5)
005A3E|beq.b|$5a46
005A40|cmpi.b|#$3a, (a5)+
005A44|bne.b|$5a3c
005A46|tst.b|$9878.l
005A4C|beq.b|$5a66
005A4E|move.l|#$9898, -(a7)
005A54|jsr|$5a70.l
005A5A|addq.w|#$4, a7
005A5C|move.l|a5, -(a7)
005A5E|jsr|$5a70.l
005A64|addq.w|#$4, a7
005A66|movem.l|-$8(a6), a4-a5
005A6C|unlk|a6
005A6E|rts|
005A70|link.w|a6, #$fffc
005A74|movem.l|a5, (a7)
005A78|movea.l|$8(a6), a5
005A7C|tst.b|(a5)
005A7E|beq.b|$5ad2
005A80|move.l|a5, -(a7)
005A82|jsr|$6202.l
005A88|addq.w|#$4, a7
005A8A|move.b|d0, $98b4.l
005A90|tst.b|(a5)
005A92|beq.b|$5a9a
005A94|cmpi.b|#$2e, (a5)+
005A98|bne.b|$5a90
005A9A|move.l|a5, -(a7)
005A9C|jsr|$6202.l
005AA2|addq.w|#$4, a7
005AA4|subq.w|#$1, d0
005AA6|move.b|d0, $98b3.l
005AAC|tst.b|(a5)
005AAE|beq.b|$5ab6
005AB0|cmpi.b|#$2e, (a5)+
005AB4|bne.b|$5aac
005AB6|move.l|a5, -(a7)
005AB8|jsr|$6202.l
005ABE|addq.w|#$4, a7
005AC0|subq.w|#$1, d0
005AC2|move.b|d0, $98b2.l
005AC8|tst.b|(a5)
005ACA|beq.b|$5ad2
005ACC|cmpi.b|#$3a, (a5)+
005AD0|bne.b|$5ac8
005AD2|tst.b|(a5)
005AD4|beq.b|$5b28
005AD6|move.l|a5, -(a7)
005AD8|jsr|$6202.l
005ADE|addq.w|#$4, a7
005AE0|move.b|d0, $98b8.l
005AE6|tst.b|(a5)
005AE8|beq.b|$5af0
005AEA|cmpi.b|#$2e, (a5)+
005AEE|bne.b|$5ae6
005AF0|move.l|a5, -(a7)
005AF2|jsr|$6202.l
005AF8|addq.w|#$4, a7
005AFA|subq.w|#$1, d0
005AFC|move.b|d0, $98b7.l
005B02|tst.b|(a5)
005B04|beq.b|$5b0c
005B06|cmpi.b|#$2e, (a5)+
005B0A|bne.b|$5b02
005B0C|move.l|a5, -(a7)
005B0E|jsr|$6202.l
005B14|addq.w|#$4, a7
005B16|subq.w|#$1, d0
005B18|move.b|d0, $98b6.l
005B1E|tst.b|(a5)
005B20|beq.b|$5b28
005B22|cmpi.b|#$3a, (a5)+
005B26|bne.b|$5b1e
005B28|tst.b|(a5)
005B2A|beq.b|$5b46
005B2C|move.l|a5, -(a7)
005B2E|jsr|$6202.l
005B34|addq.w|#$4, a7
005B36|move.b|d0, $98ba.l
005B3C|tst.b|(a5)
005B3E|beq.b|$5b46
005B40|cmpi.b|#$3a, (a5)+
005B44|bne.b|$5b3c
005B46|tst.b|(a5)
005B48|beq.b|$5b5e
005B4A|move.l|a5, -(a7)
005B4C|jsr|$6202.l
005B52|addq.w|#$4, a7
005B54|muls.w|#$3c, d0
005B58|move.w|d0, $991e.l
005B5E|movem.l|-$4(a6), a5
005B64|unlk|a6
005B66|rts|
005B68|link.w|a6, #$0
005B6C|move.l|$8(a6), -(a7)
005B70|jsr|$5b86.l
005B76|addq.w|#$4, a7
005B78|move.l|d0, -(a7)
005B7A|jsr|$5bf8.l
005B80|addq.w|#$4, a7
005B82|unlk|a6
005B84|rts|
005B86|link.w|a6, #$fffc
005B8A|jsr|$5996.l
005B90|movea.l|$8(a6), a0
005B94|move.l|(a0), d0
005B96|sub.l|$9854.l, d0
005B9C|move.l|d0, -$4(a6)
005BA0|pea.l|-$4(a6)
005BA4|jsr|$5dc6.l
005BAA|addq.w|#$4, a7
005BAC|jsr|$5fca.l
005BB2|tst.w|d0
005BB4|beq.b|$5be8
005BB6|move.w|$991e.l, d1
005BBC|ext.l|d1
005BBE|movea.l|$8(a6), a0
005BC2|move.l|(a0), d0
005BC4|sub.l|$9854.l, d0
005BCA|add.l|d1, d0
005BCC|move.l|d0, -$4(a6)
005BD0|pea.l|-$4(a6)
005BD4|jsr|$5dc6.l
005BDA|addq.w|#$4, a7
005BDC|move.w|$991e.l, $9e7a.l
005BE6|bra.b|$5bee
005BE8|clr.w|$9e7a.l
005BEE|move.l|#$9e6a, d0
005BF4|unlk|a6
005BF6|rts|
005BF8|link.w|a6, #$fff4
005BFC|movem.l|d7/a4-a5, (a7)
005C00|movea.l|#$98bc, a5
005C06|movea.l|$8(a6), a0
005C0A|move.w|$c(a0), d0
005C0E|move.w|d0, d7
005C10|cmpi.w|#$7, d0
005C14|bcs.b|$5c18
005C16|clr.w|d7
005C18|move.w|d7, d0
005C1A|mulu.w|#$3, d0
005C1E|swap|d0
005C20|clr.w|d0
005C22|swap|d0
005C24|addi.l|#$98d6, d0
005C2A|movea.l|d0, a4
005C2C|move.b|(a4)+, (a5)+
005C2E|move.b|(a4)+, (a5)+
005C30|move.b|(a4)+, (a5)+
005C32|moveq|#$20, d0
005C34|move.b|d0, (a5)+
005C36|movea.l|$8(a6), a0
005C3A|move.w|$8(a0), d0
005C3E|move.w|d0, d7
005C40|cmpi.w|#$c, d0
005C44|bcs.b|$5c48
005C46|clr.w|d7
005C48|move.w|d7, d0
005C4A|mulu.w|#$3, d0
005C4E|swap|d0
005C50|clr.w|d0
005C52|swap|d0
005C54|addi.l|#$98ec, d0
005C5A|movea.l|d0, a4
005C5C|move.b|(a4)+, (a5)+
005C5E|move.b|(a4)+, (a5)+
005C60|move.b|(a4)+, (a5)+
005C62|moveq|#$20, d0
005C64|move.b|d0, (a5)+
005C66|movea.l|$8(a6), a0
005C6A|move.w|$6(a0), d0
005C6E|move.w|d0, d7
005C70|cmpi.w|#$a, d0
005C74|bcs.b|$5c88
005C76|move.w|d7, d0
005C78|andi.l|#$ffff, d0
005C7E|divu.w|#$a, d0
005C82|addi.w|#$30, d0
005C86|bra.b|$5c8a
005C88|moveq|#$20, d0
005C8A|move.b|d0, (a5)+
005C8C|move.w|d7, d0
005C8E|andi.l|#$ffff, d0
005C94|divu.w|#$a, d0
005C98|swap|d0
005C9A|addi.w|#$30, d0
005C9E|move.b|d0, (a5)+
005CA0|moveq|#$20, d0
005CA2|move.b|d0, (a5)+
005CA4|movea.l|$8(a6), a0
005CA8|move.w|$4(a0), d0
005CAC|move.w|d0, d7
005CAE|andi.l|#$ffff, d0
005CB4|divu.w|#$a, d0
005CB8|addi.w|#$30, d0
005CBC|move.b|d0, (a5)+
005CBE|move.w|d7, d0
005CC0|andi.l|#$ffff, d0
005CC6|divu.w|#$a, d0
005CCA|swap|d0
005CCC|addi.w|#$30, d0
005CD0|move.b|d0, (a5)+
005CD2|moveq|#$3a, d0
005CD4|move.b|d0, (a5)+
005CD6|movea.l|$8(a6), a0
005CDA|move.w|$2(a0), d0
005CDE|move.w|d0, d7
005CE0|andi.l|#$ffff, d0
005CE6|divu.w|#$a, d0
005CEA|addi.w|#$30, d0
005CEE|move.b|d0, (a5)+
005CF0|move.w|d7, d0
005CF2|andi.l|#$ffff, d0
005CF8|divu.w|#$a, d0
005CFC|swap|d0
005CFE|addi.w|#$30, d0
005D02|move.b|d0, (a5)+
005D04|moveq|#$3a, d0
005D06|move.b|d0, (a5)+
005D08|movea.l|$8(a6), a0
005D0C|move.w|(a0), d0
005D0E|move.w|d0, d7
005D10|andi.l|#$ffff, d0
005D16|divu.w|#$a, d0
005D1A|addi.w|#$30, d0
005D1E|move.b|d0, (a5)+
005D20|move.w|d7, d0
005D22|andi.l|#$ffff, d0
005D28|divu.w|#$a, d0
005D2C|swap|d0
005D2E|addi.w|#$30, d0
005D32|move.b|d0, (a5)+
005D34|moveq|#$20, d0
005D36|move.b|d0, (a5)+
005D38|movea.l|$8(a6), a0
005D3C|move.w|$a(a0), d0
005D40|addi.w|#$76c, d0
005D44|move.w|d0, d7
005D46|move.w|d7, d0
005D48|andi.l|#$ffff, d0
005D4E|divu.w|#$3e8, d0
005D52|addi.w|#$30, d0
005D56|move.b|d0, (a5)+
005D58|move.w|d7, d0
005D5A|andi.l|#$ffff, d0
005D60|divu.w|#$3e8, d0
005D64|swap|d0
005D66|move.w|d0, d7
005D68|move.w|d7, d0
005D6A|andi.l|#$ffff, d0
005D70|divu.w|#$64, d0
005D74|addi.w|#$30, d0
005D78|move.b|d0, (a5)+
005D7A|move.w|d7, d0
005D7C|andi.l|#$ffff, d0
005D82|divu.w|#$64, d0
005D86|swap|d0
005D88|move.w|d0, d7
005D8A|move.w|d7, d0
005D8C|andi.l|#$ffff, d0
005D92|divu.w|#$a, d0
005D96|addi.w|#$30, d0
005D9A|move.b|d0, (a5)+
005D9C|move.w|d7, d0
005D9E|andi.l|#$ffff, d0
005DA4|divu.w|#$a, d0
005DA8|swap|d0
005DAA|addi.w|#$30, d0
005DAE|move.b|d0, (a5)+
005DB0|moveq|#$a, d0
005DB2|move.b|d0, (a5)+
005DB4|clr.b|(a5)+
005DB6|move.l|#$98bc, d0
005DBC|movem.l|-$c(a6), d7/a4-a5
005DC2|unlk|a6
005DC4|rts|
005DC6|link.w|a6, #$ffec
005DCA|movem.l|a5, (a7)
005DCE|movea.l|$8(a6), a0
005DD2|move.l|(a0), d0
005DD4|move.l|d0, -$4(a6)
005DD8|bge.b|$5dde
005DDA|clr.l|-$4(a6)
005DDE|move.l|#$15180, -(a7)
005DE4|move.l|-$4(a6), -(a7)
005DE8|jsr|$6164.l
005DEE|addq.w|#$8, a7
005DF0|move.w|d0, -$6(a6)
005DF4|move.l|#$15180, -(a7)
005DFA|move.l|-$4(a6), -(a7)
005DFE|jsr|$61a8.l
005E04|addq.w|#$8, a7
005E06|move.l|d0, -$a(a6)
005E0A|move.l|#$e10, -(a7)
005E10|move.l|-$a(a6), -(a7)
005E14|jsr|$6164.l
005E1A|addq.w|#$8, a7
005E1C|move.w|d0, $9e6e.l
005E22|move.l|#$e10, -(a7)
005E28|move.l|-$a(a6), -(a7)
005E2C|jsr|$61a8.l
005E32|addq.w|#$8, a7
005E34|move.l|d0, -$a(a6)
005E38|moveq|#$3c, d0
005E3A|move.l|d0, -(a7)
005E3C|move.l|-$a(a6), -(a7)
005E40|jsr|$6164.l
005E46|addq.w|#$8, a7
005E48|move.w|d0, $9e6c.l
005E4E|moveq|#$3c, d0
005E50|move.l|d0, -(a7)
005E52|move.l|-$a(a6), -(a7)
005E56|jsr|$61a8.l
005E5C|addq.w|#$8, a7
005E5E|move.w|d0, $9e6a.l
005E64|move.w|-$6(a6), d0
005E68|addq.w|#$4, d0
005E6A|andi.l|#$ffff, d0
005E70|divu.w|#$7, d0
005E74|swap|d0
005E76|move.w|d0, -$10(a6)
005E7A|move.w|#$7b2, -$c(a6)
005E80|move.w|-$c(a6), -(a7)
005E84|jsr|$5f40.l
005E8A|addq.w|#$2, a7
005E8C|tst.w|d0
005E8E|beq.b|$5e96
005E90|move.w|#$16e, d0
005E94|bra.b|$5e9a
005E96|move.w|#$16d, d0
005E9A|move.w|d0, -$e(a6)
005E9E|move.w|-$6(a6), d0
005EA2|cmp.w|-$e(a6), d0
005EA6|bcs.b|$5eb6
005EA8|addq.w|#$1, -$c(a6)
005EAC|move.w|-$e(a6), d0
005EB0|sub.w|d0, -$6(a6)
005EB4|bra.b|$5e80
005EB6|move.w|-$c(a6), d0
005EBA|subi.w|#$76c, d0
005EBE|move.w|d0, $9e74.l
005EC4|move.w|-$6(a6), $9e78.l
005ECC|move.w|-$10(a6), $9e76.l
005ED4|move.w|-$c(a6), -(a7)
005ED8|jsr|$5f40.l
005EDE|addq.w|#$2, a7
005EE0|tst.w|d0
005EE2|beq.b|$5ee8
005EE4|moveq|#$1d, d0
005EE6|bra.b|$5eea
005EE8|moveq|#$1c, d0
005EEA|move.b|d0, $9913.l
005EF0|movea.l|#$9912, a5
005EF6|cmpa.l|#$991e, a5
005EFC|bcc.b|$5f16
005EFE|move.b|(a5), d1
005F00|ext.w|d1
005F02|move.w|-$6(a6), d0
005F06|cmp.w|d1, d0
005F08|bcs.b|$5f16
005F0A|move.b|(a5), d0
005F0C|ext.w|d0
005F0E|sub.w|d0, -$6(a6)
005F12|addq.l|#$1, a5
005F14|bra.b|$5ef6
005F16|move.l|a5, d0
005F18|subi.l|#$9912, d0
005F1E|move.w|d0, $9e72.l
005F24|move.w|-$6(a6), d0
005F28|addq.w|#$1, d0
005F2A|move.w|d0, $9e70.l
005F30|move.l|#$9e6a, d0
005F36|movem.l|-$14(a6), a5
005F3C|unlk|a6
005F3E|rts|
005F40|link.w|a6, #$fffc
005F44|movem.l|d7, (a7)
005F48|move.w|$8(a6), d7
005F4C|move.w|d7, d0
005F4E|ext.l|d0
005F50|divs.w|#$fa0, d0
005F54|swap|d0
005F56|tst.w|d0
005F58|beq.b|$5f88
005F5A|move.w|d7, d0
005F5C|ext.l|d0
005F5E|divs.w|#$190, d0
005F62|swap|d0
005F64|tst.w|d0
005F66|beq.b|$5f84
005F68|move.w|d7, d0
005F6A|ext.l|d0
005F6C|divs.w|#$64, d0
005F70|swap|d0
005F72|tst.w|d0
005F74|beq.b|$5f88
005F76|move.w|d7, d0
005F78|ext.l|d0
005F7A|divs.w|#$4, d0
005F7E|swap|d0
005F80|tst.w|d0
005F82|bne.b|$5f88
005F84|moveq|#$1, d0
005F86|bra.b|$5f8a
005F88|clr.w|d0
005F8A|movem.l|-$4(a6), d7
005F90|unlk|a6
005F92|rts|
005F94|link.w|a6, #$0
005F98|cmpi.w|#$1, $8(a6)
005F9E|bne.b|$5fb8
005FA0|move.w|$a(a6), -(a7)
005FA4|jsr|$5f40.l
005FAA|addq.w|#$2, a7
005FAC|tst.w|d0
005FAE|beq.b|$5fb4
005FB0|moveq|#$1d, d0
005FB2|bra.b|$5fc6
005FB4|moveq|#$1c, d0
005FB6|bra.b|$5fc6
005FB8|movea.w|$8(a6), a0
005FBC|adda.l|#$9912, a0
005FC2|move.b|(a0), d0
005FC4|ext.w|d0
005FC6|unlk|a6
005FC8|rts|
005FCA|link.w|a6, #$fffc
005FCE|movem.l|d7, (a7)
005FD2|tst.b|$9878.l
005FD8|beq.w|$6092
005FDC|move.b|$98b2.l, d1
005FE2|ext.w|d1
005FE4|move.w|$9e72.l, d0
005FEA|cmp.w|d1, d0
005FEC|blt.w|$6092
005FF0|move.b|$98b2.l, d1
005FF6|ext.w|d1
005FF8|move.w|$9e72.l, d0
005FFE|cmp.w|d1, d0
006000|bne.b|$603a
006002|move.l|#$98b2, -(a7)
006008|jsr|$609e.l
00600E|addq.w|#$4, a7
006010|move.w|d0, d7
006012|cmp.w|$9e70.l, d7
006018|beq.b|$6026
00601A|cmp.w|$9e70.l, d7
006020|bge.b|$6092
006022|moveq|#$1, d0
006024|bra.b|$6094
006026|move.b|$98ba.l, d1
00602C|ext.w|d1
00602E|move.w|$9e6e.l, d0
006034|cmp.w|d1, d0
006036|blt.b|$6092
006038|bra.b|$6022
00603A|move.b|$98b6.l, d1
006040|ext.w|d1
006042|move.w|$9e72.l, d0
006048|cmp.w|d1, d0
00604A|blt.b|$6022
00604C|move.b|$98b6.l, d1
006052|ext.w|d1
006054|move.w|$9e72.l, d0
00605A|cmp.w|d1, d0
00605C|bne.b|$6092
00605E|move.l|#$98b6, -(a7)
006064|jsr|$609e.l
00606A|addq.w|#$4, a7
00606C|move.w|d0, d7
00606E|cmp.w|$9e70.l, d7
006074|beq.b|$6080
006076|cmp.w|$9e70.l, d7
00607C|ble.b|$6092
00607E|bra.b|$6022
006080|move.b|$98ba.l, d0
006086|ext.w|d0
006088|subq.w|#$1, d0
00608A|cmp.w|$9e6e.l, d0
006090|bgt.b|$6022
006092|clr.w|d0
006094|movem.l|-$4(a6), d7
00609A|unlk|a6
00609C|rts|
00609E|link.w|a6, #$fff4
0060A2|movem.l|d6-d7/a5, (a7)
0060A6|movea.l|$8(a6), a5
0060AA|move.b|$2(a5), d0
0060AE|ext.w|d0
0060B0|move.w|d0, d6
0060B2|bne.b|$60bc
0060B4|move.b|$1(a5), d0
0060B8|ext.w|d0
0060BA|bra.b|$6108
0060BC|move.b|$1(a5), d1
0060C0|ext.w|d1
0060C2|move.w|$9e70.l, d0
0060C8|sub.w|$9e76.l, d0
0060CE|add.w|d1, d0
0060D0|move.w|d0, d7
0060D2|tst.w|d6
0060D4|ble.b|$60e6
0060D6|tst.w|d7
0060D8|ble.b|$60de
0060DA|subq.w|#$7, d7
0060DC|bra.b|$60d6
0060DE|addq.w|#$7, d7
0060E0|subq.w|#$1, d6
0060E2|bgt.b|$60de
0060E4|bra.b|$6106
0060E6|movea.w|$9e72.l, a0
0060EC|adda.l|#$9912, a0
0060F2|move.b|(a0), d1
0060F4|ext.w|d1
0060F6|move.w|d7, d0
0060F8|cmp.w|d1, d0
0060FA|bge.b|$6100
0060FC|addq.w|#$7, d7
0060FE|bra.b|$60e6
006100|subq.w|#$7, d7
006102|addq.w|#$1, d6
006104|blt.b|$6100
006106|move.w|d7, d0
006108|movem.l|-$c(a6), d6-d7/a5
00610E|unlk|a6
006110|rts|
006112|link.w|a6, #$fff4
006116|movem.l|a3-a5, (a7)
00611A|movea.l|$643a.l, a3
006120|move.l|a3, d0
006122|beq.b|$6152
006124|movea.l|(a3)+, a5
006126|move.l|a5, d0
006128|beq.b|$6152
00612A|movea.l|$8(a6), a4
00612E|move.b|(a5)+, d1
006130|ext.w|d1
006132|move.b|(a4), d0
006134|ext.w|d0
006136|cmp.w|d1, d0
006138|bne.b|$6142
00613A|tst.b|(a4)
00613C|beq.b|$6142
00613E|addq.l|#$1, a4
006140|bra.b|$612e
006142|tst.b|(a4)
006144|bne.b|$6124
006146|cmpi.b|#$3d, -$1(a5)
00614C|bne.b|$6124
00614E|move.l|a5, d0
006150|bra.b|$6154
006152|clr.l|d0
006154|movem.l|-$c(a6), a3-a5
00615A|unlk|a6
00615C|rts|
00615E|movea.l|$8(a7), a1
006162|bra.b|$6168
006164|lea.l|$8(a7), a1
006168|movem.l|d2-d3, -(a7)
00616C|move.l|$c(a7), d1
006170|bpl.b|$6174
006172|neg.l|d1
006174|move.l|(a1), d2
006176|bpl.b|$617a
006178|neg.l|d2
00617A|lea.l|$6184(pc), a0
00617E|jmp|$61d8.l
006184|tst.b|$c(a7)
006188|bpl.b|$6196
00618A|tst.l|d1
00618C|beq.b|$6190
00618E|addq.l|#$1, d0
006190|tst.b|(a1)
006192|bmi.b|$619c
006194|bra.b|$619a
006196|tst.b|(a1)
006198|bpl.b|$619c
00619A|neg.l|d0
00619C|movem.l|(a7)+, d2-d3
0061A0|rts|
0061A2|movea.l|$8(a7), a1
0061A6|bra.b|$61ac
0061A8|lea.l|$8(a7), a1
0061AC|movem.l|d2-d3, -(a7)
0061B0|move.l|(a1), d2
0061B2|bpl.b|$61b6
0061B4|neg.l|d2
0061B6|move.l|$c(a7), d1
0061BA|lea.l|$61c4(pc), a0
0061BE|jmp|$61d8.l
0061C4|move.l|d1, d0
0061C6|beq.b|$61d2
0061C8|tst.b|$c(a7)
0061CC|bpl.b|$61d2
0061CE|sub.l|d0, d2
0061D0|move.l|d2, d0
0061D2|movem.l|(a7)+, d2-d3
0061D6|rts|
0061D8|moveq|#$ff, d0
0061DA|tst.l|d2
0061DC|bne.b|$61e4
0061DE|moveq|#$0, d0
0061E0|jmp|(a0)
0061E2|lsr.l|#$1, d0
0061E4|lsl.l|#$1, d2
0061E6|bcc.b|$61e2
0061E8|roxr.l|#$1, d2
0061EA|cmp.l|d2, d1
0061EC|bcs.b|$61f6
0061EE|sub.l|d2, d1
0061F0|lsl.l|#$1, d0
0061F2|bcc.b|$61e8
0061F4|bra.b|$61fe
0061F6|ori.b|#$10, ccr
0061FA|roxl.l|#$1, d0
0061FC|bcc.b|$61e8
0061FE|not.l|d0
006200|jmp|(a0)
006202|link.w|a6, #$fff0
006206|movem.l|d5-d7/a5, (a7)
00620A|movea.l|$8(a6), a5
00620E|clr.w|d5
006210|clr.w|d7
006212|move.b|(a5), d0
006214|ext.w|d0
006216|move.w|d0, d6
006218|cmpi.w|#$20, d0
00621C|beq.b|$6224
00621E|cmpi.w|#$9, d6
006222|bne.b|$6228
006224|addq.l|#$1, a5
006226|bra.b|$6212
006228|cmpi.w|#$2d, d6
00622C|bne.b|$6232
00622E|moveq|#$1, d5
006230|bra.b|$6238
006232|cmpi.w|#$2b, d6
006236|bne.b|$623a
006238|addq.l|#$1, a5
00623A|move.b|(a5)+, d0
00623C|ext.w|d0
00623E|move.w|d0, d6
006240|cmpi.w|#$30, d0
006244|blt.b|$625e
006246|cmpi.w|#$39, d6
00624A|bgt.b|$625e
00624C|move.w|d6, d1
00624E|subi.w|#$30, d1
006252|move.w|d7, d0
006254|muls.w|#$a, d0
006258|sub.w|d1, d0
00625A|move.w|d0, d7
00625C|bra.b|$623a
00625E|tst.w|d5
006260|bne.b|$6268
006262|move.w|d7, d0
006264|neg.w|d0
006266|move.w|d0, d7
006268|move.w|d7, d0
00626A|movem.l|-$10(a6), d5-d7/a5
006270|unlk|a6
006272|rts|