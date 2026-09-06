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
000046|move.l|a3, $bbc8.l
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
000068|move.l|#$a79e, (a1)+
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
00009A|adda.l|$a7a2.l, a1
0000A0|move.l|d1, $a7a2.l
0000A6|movea.l|a1, a7
0000A8|move.l|a1, $4(a5)
0000AC|move.l|a5, -(a7)
0000AE|move.l|a0, $a75a.l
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
0000DA|jsr|$909a.l
0000E0|moveq|#$2, d0
0000E2|move.w|d0, (a7)
0000E4|clr.w|-(a7)
0000E6|jsr|$909a.l
0000EC|move.w|d0, (a7)
0000EE|jsr|$90f2.l
0000F4|addq.w|#$4, a7
0000F6|suba.w|a6, a6
0000F8|jsr|$7cc.l
0000FE|adda.w|#$a, a7
000102|move.w|d0, -(a7)
000104|jsr|$8f54.l
00010A|move.w|#$4c, -(a7)
00010E|trap|#$1
000110|link.w|a6, #$0
000114|unlk|a6
000116|rts|
000118|link.w|a6, #$0
00011C|clr.w|$bcf6.l
000122|clr.w|$bcf8.l
000128|clr.w|$bcfa.l
00012E|clr.w|$bcfc.l
000134|moveq|#$a, d0
000136|move.w|d0, -(a7)
000138|jsr|$79b0.l
00013E|addq.w|#$2, a7
000140|move.w|$bcfa.l, -(a7)
000146|jsr|$7a1a.l
00014C|addq.w|#$2, a7
00014E|move.w|$bcfc.l, -(a7)
000154|jsr|$7a1a.l
00015A|addq.w|#$2, a7
00015C|unlk|a6
00015E|rts|
000160|link.w|a6, #$fffc
000164|movem.l|a5, (a7)
000168|moveq|#$8, d0
00016A|move.w|d0, -(a7)
00016C|jsr|$23b4.l
000172|addq.w|#$2, a7
000174|movea.l|d0, a5
000176|move.l|$bcf2.l, (a5)
00017C|move.w|$bcf6.l, $4(a5)
000184|move.w|$bcf8.l, $6(a5)
00018C|move.l|a5, $bcf2.l
000192|movem.l|-$4(a6), a5
000198|unlk|a6
00019A|rts|
00019C|link.w|a6, #$fffc
0001A0|movem.l|a5, (a7)
0001A4|movea.l|$bcf2.l, a5
0001AA|move.l|a5, d0
0001AC|bne.b|$1bc
0001AE|move.l|#$a806, -(a7)
0001B4|jsr|$7b9e.l
0001BA|addq.w|#$4, a7
0001BC|move.l|(a5), $bcf2.l
0001C2|move.w|$4(a5), $bcf6.l
0001CA|move.w|$6(a5), $bcf8.l
0001D2|move.l|a5, -(a7)
0001D4|jsr|$7f62.l
0001DA|addq.w|#$4, a7
0001DC|jsr|$48e.l
0001E2|movem.l|-$4(a6), a5
0001E8|unlk|a6
0001EA|rts|
0001EC|link.w|a6, #$fff4
0001F0|movem.l|d6-d7/a5, (a7)
0001F4|movea.l|$8(a6), a5
0001F8|move.b|$4(a5), d0
0001FC|ext.w|d0
0001FE|move.w|d0, d7
000200|cmpi.w|#$c, d0
000204|bne.b|$240
000206|move.l|a5, -(a7)
000208|jsr|$29a.l
00020E|addq.w|#$4, a7
000210|move.w|d0, d6
000212|blt.b|$21a
000214|move.w|d6, $18(a5)
000218|bra.b|$290
00021A|moveq|#$1, d0
00021C|move.b|d0, $4(a5)
000220|move.b|$bdc6.l, d0
000226|ext.w|d0
000228|andi.w|#$2, d0
00022C|beq.b|$240
00022E|pea.l|$1a(a5)
000232|move.l|#$a7a6, -(a7)
000238|jsr|$7b7c.l
00023E|addq.w|#$8, a7
000240|cmpi.w|#$1, d7
000244|beq.b|$24c
000246|cmpi.w|#$c, d7
00024A|bne.b|$290
00024C|move.l|a5, -(a7)
00024E|jsr|$6b52.l
000254|addq.w|#$4, a7
000256|sub.w|d0, $bcf6.l
00025C|move.w|$bcf6.l, d0
000262|andi.w|#$1, d0
000266|beq.b|$26e
000268|subq.w|#$1, $bcf6.l
00026E|tst.w|$bcf6.l
000274|blt.b|$288
000276|pea.l|$1a(a5)
00027A|move.l|#$a811, -(a7)
000280|jsr|$7b36.l
000286|addq.w|#$8, a7
000288|move.w|$bcf6.l, $18(a5)
000290|movem.l|-$c(a6), d6-d7/a5
000296|unlk|a6
000298|rts|
00029A|link.w|a6, #$ffec
00029E|movem.l|d5-d7/a4-a5, (a7)
0002A2|movea.l|$8(a6), a5
0002A6|movea.l|$6(a5), a4
0002AA|move.l|a4, d0
0002AC|beq.b|$2c2
0002AE|tst.w|$4(a4)
0002B2|beq.b|$2b8
0002B4|moveq|#$ff, d0
0002B6|bra.b|$2f2
0002B8|move.w|#$2000, d7
0002BC|moveq|#$2, d6
0002BE|moveq|#$4, d5
0002C0|bra.b|$2d2
0002C2|cmpi.b|#$9, $5(a5)
0002C8|bgt.b|$2b4
0002CA|move.w|#$80, d7
0002CE|moveq|#$8, d6
0002D0|moveq|#$c, d5
0002D2|move.w|d7, d0
0002D4|and.w|$bcf8.l, d0
0002DA|beq.b|$2ea
0002DC|addq.w|#$1, d6
0002DE|move.w|d6, d1
0002E0|move.w|d5, d0
0002E2|cmp.w|d1, d0
0002E4|blt.b|$2b4
0002E6|asr.w|#$1, d7
0002E8|bra.b|$2d2
0002EA|or.w|d7, $bcf8.l
0002F0|move.w|d6, d0
0002F2|movem.l|-$14(a6), d5-d7/a4-a5
0002F8|unlk|a6
0002FA|rts|
0002FC|link.w|a6, #$fff4
000300|movem.l|d6-d7/a5, (a7)
000304|moveq|#$8, d6
000306|clr.w|d7
000308|cmp.w|$bdd0.l, d7
00030E|bge.b|$34e
000310|move.w|d7, d1
000312|ext.l|d1
000314|lsl.l|#$2, d1
000316|movea.l|d1, a0
000318|adda.l|#$bdd2, a0
00031E|move.l|(a0), d0
000320|movea.l|d0, a5
000322|cmpi.b|#$14, $4(a5)
000328|beq.b|$330
00032A|moveq|#$13, d0
00032C|move.b|d0, $4(a5)
000330|move.w|d6, $18(a5)
000334|move.l|a5, -(a7)
000336|jsr|$6b52.l
00033C|addq.w|#$4, a7
00033E|add.w|d0, d6
000340|move.w|d6, d0
000342|andi.w|#$1, d0
000346|beq.b|$34a
000348|addq.w|#$1, d6
00034A|addq.w|#$1, d7
00034C|bra.b|$308
00034E|movem.l|-$c(a6), d6-d7/a5
000354|unlk|a6
000356|rts|
000358|link.w|a6, #$fff0
00035C|movem.l|d5-d7/a5, (a7)
000360|clr.w|d7
000362|cmp.w|$bdd0.l, d7
000368|bge.b|$3d8
00036A|move.w|d7, d1
00036C|ext.l|d1
00036E|lsl.l|#$2, d1
000370|movea.l|d1, a0
000372|adda.l|#$bdd2, a0
000378|move.l|(a0), d0
00037A|movea.l|d0, a5
00037C|cmpi.b|#$14, $4(a5)
000382|bne.b|$3ac
000384|move.l|a5, -(a7)
000386|jsr|$29a.l
00038C|addq.w|#$4, a7
00038E|move.w|d0, d6
000390|blt.b|$3b0
000392|move.w|$18(a5), d5
000396|moveq|#$c, d0
000398|move.b|d0, $4(a5)
00039C|move.w|d6, $18(a5)
0003A0|move.w|d5, -(a7)
0003A2|move.l|a5, -(a7)
0003A4|jsr|$3e2.l
0003AA|addq.w|#$6, a7
0003AC|addq.w|#$1, d7
0003AE|bra.b|$362
0003B0|moveq|#$13, d0
0003B2|move.b|d0, $4(a5)
0003B6|move.b|$bdc6.l, d0
0003BC|ext.w|d0
0003BE|andi.w|#$2, d0
0003C2|beq.b|$3ac
0003C4|pea.l|$1a(a5)
0003C8|move.l|#$a7a6, -(a7)
0003CE|jsr|$7b7c.l
0003D4|addq.w|#$8, a7
0003D6|bra.b|$3ac
0003D8|movem.l|-$10(a6), d5-d7/a5
0003DE|unlk|a6
0003E0|rts|
0003E2|link.w|a6, #$fff0
0003E6|movem.l|d7/a3-a5, (a7)
0003EA|jsr|$4016.l
0003F0|moveq|#$14, d0
0003F2|move.w|d0, -(a7)
0003F4|jsr|$3fc4.l
0003FA|addq.w|#$2, a7
0003FC|movea.l|d0, a5
0003FE|moveq|#$7, d0
000400|move.w|d0, (a5)
000402|movea.l|$8(a6), a0
000406|move.b|$5(a0), d0
00040A|ext.w|d0
00040C|move.w|d0, $2(a5)
000410|movea.l|$8(a6), a0
000414|move.l|$6(a0), d0
000418|move.l|d0, $4(a5)
00041C|movea.l|$8(a6), a0
000420|move.w|$18(a0), d0
000424|move.w|d0, $c(a5)
000428|moveq|#$14, d0
00042A|move.w|d0, -(a7)
00042C|jsr|$3fc4.l
000432|addq.w|#$2, a7
000434|movea.l|d0, a4
000436|moveq|#$9, d0
000438|move.w|d0, (a4)
00043A|movea.l|$8(a6), a0
00043E|move.b|$5(a0), d0
000442|ext.w|d0
000444|move.w|d0, $2(a4)
000448|movea.l|$8(a6), a0
00044C|move.l|$6(a0), d0
000450|move.l|d0, $4(a4)
000454|move.w|$c(a6), $c(a4)
00045A|move.l|a4, -(a7)
00045C|move.l|a5, -(a7)
00045E|moveq|#$45, d0
000460|move.w|d0, -(a7)
000462|jsr|$30cc.l
000468|lea.l|$a(a7), a7
00046C|movea.l|d0, a3
00046E|jsr|$48e.l
000474|move.l|a3, -(a7)
000476|clr.w|-(a7)
000478|moveq|#$f, d0
00047A|move.w|d0, -(a7)
00047C|jsr|$4028.l
000482|addq.w|#$8, a7
000484|movem.l|-$10(a6), d7/a3-a5
00048A|unlk|a6
00048C|rts|
00048E|link.w|a6, #$0
000492|move.w|$bcf6.l, d0
000498|cmp.w|$bcfa.l, d0
00049E|bne.b|$4ae
0004A0|move.w|$bcf8.l, d0
0004A6|cmp.w|$bcfc.l, d0
0004AC|beq.b|$4ee
0004AE|move.w|$bcf6.l, $bcfa.l
0004B8|move.w|$bcf8.l, $bcfc.l
0004C2|moveq|#$a, d0
0004C4|move.w|d0, -(a7)
0004C6|jsr|$79b0.l
0004CC|addq.w|#$2, a7
0004CE|move.w|$bcf6.l, d0
0004D4|neg.w|d0
0004D6|move.w|d0, -(a7)
0004D8|jsr|$7a1a.l
0004DE|addq.w|#$2, a7
0004E0|move.w|$bcf8.l, -(a7)
0004E6|jsr|$7a1a.l
0004EC|addq.w|#$2, a7
0004EE|unlk|a6
0004F0|rts|
0004F2|link.w|a6, #$fff0
0004F6|movem.l|d5-d7/a5, (a7)
0004FA|movea.l|$a(a6), a5
0004FE|move.w|$12(a6), d7
000502|move.w|$8(a6), d1
000506|ext.l|d1
000508|lsl.l|#$1, d1
00050A|movea.l|d1, a0
00050C|adda.l|#$a7cc, a0
000512|move.w|(a0), d0
000514|move.w|d0, d5
000516|tst.w|d7
000518|beq.w|$59e
00051C|move.l|a5, d0
00051E|beq.b|$52e
000520|move.l|#$a82e, -(a7)
000526|jsr|$7b36.l
00052C|addq.w|#$4, a7
00052E|move.w|d5, d0
000530|lsl.w|#$3, d0
000532|move.w|d0, d6
000534|cmpi.w|#$10, d0
000538|ble.b|$548
00053A|move.l|#$a83f, -(a7)
000540|jsr|$7b36.l
000546|addq.w|#$4, a7
000548|cmp.w|d7, d6
00054A|bge.b|$55a
00054C|move.l|#$a857, -(a7)
000552|jsr|$7b36.l
000558|addq.w|#$4, a7
00055A|cmpi.w|#$1, d5
00055E|bne.b|$584
000560|move.w|d7, d0
000562|ext.l|d0
000564|move.l|$14(a6), d1
000568|andi.l|#$7, d1
00056E|add.l|d0, d1
000570|move.w|d6, d0
000572|ext.l|d0
000574|cmp.l|d1, d0
000576|bge.b|$5c2
000578|move.l|$14(a6), d0
00057C|addq.l|#$7, d0
00057E|andi.w|#$fff8, d0
000582|bra.b|$5be
000584|move.w|d7, d0
000586|ext.l|d0
000588|move.l|$14(a6), d1
00058C|andi.l|#$f, d1
000592|add.l|d0, d1
000594|move.w|d6, d0
000596|ext.l|d0
000598|cmp.l|d1, d0
00059A|bge.b|$5c2
00059C|bra.b|$5b0
00059E|move.l|a5, d0
0005A0|beq.b|$5aa
0005A2|tst.w|$4(a5)
0005A6|bne.b|$5aa
0005A8|moveq|#$4, d5
0005AA|cmpi.w|#$1, d5
0005AE|beq.b|$578
0005B0|move.l|$14(a6), d0
0005B4|addi.l|#$f, d0
0005BA|andi.w|#$fff0, d0
0005BE|move.l|d0, $14(a6)
0005C2|move.l|$14(a6), d0
0005C6|movem.l|-$10(a6), d5-d7/a5
0005CC|unlk|a6
0005CE|rts|
0005D0|link.w|a6, #$ffec
0005D4|movem.l|d6-d7/a3-a5, (a7)
0005D8|movea.l|$8(a6), a5
0005DC|cmpi.w|#$42, (a5)
0005E0|bne.b|$64a
0005E2|movea.l|$c(a5), a4
0005E6|tst.l|$4(a5)
0005EA|beq.b|$634
0005EC|tst.l|$4(a4)
0005F0|bne.b|$634
0005F2|cmpi.w|#$e, $c(a6)
0005F8|beq.b|$634
0005FA|moveq|#$16, d0
0005FC|move.w|d0, (a5)
0005FE|clr.l|$4(a5)
000602|cmpi.w|#$1, $2(a4)
000608|beq.b|$612
00060A|cmpi.w|#$2, $2(a4)
000610|bne.b|$62c
000612|clr.l|-(a7)
000614|clr.l|-(a7)
000616|clr.l|-(a7)
000618|moveq|#$5, d0
00061A|move.w|d0, -(a7)
00061C|move.l|a4, -(a7)
00061E|jsr|$3ab6.l
000624|lea.l|$12(a7), a7
000628|move.l|d0, $c(a5)
00062C|moveq|#$9, d0
00062E|move.w|d0, $2(a5)
000632|bra.b|$64a
000634|tst.l|$4(a5)
000638|bne.b|$64a
00063A|tst.l|$4(a4)
00063E|beq.b|$64a
000640|tst.l|$10(a5)
000644|beq.b|$64a
000646|moveq|#$17, d0
000648|move.w|d0, (a5)
00064A|movea.l|$4(a5), a3
00064E|move.l|a3, d0
000650|beq.b|$656
000652|moveq|#$8, d0
000654|bra.b|$69c
000656|move.w|$2(a5), d0
00065A|move.w|d0, d7
00065C|cmpi.w|#$e, d0
000660|beq.b|$66e
000662|cmpi.w|#$10, d7
000666|beq.b|$66e
000668|cmpi.w|#$12, d7
00066C|bne.b|$680
00066E|move.l|$8(a5), -(a7)
000672|move.w|d7, -(a7)
000674|jsr|$6dd0.l
00067A|addq.w|#$6, a7
00067C|moveq|#$2, d0
00067E|bra.b|$69c
000680|cmpi.w|#$11, d7
000684|bne.b|$690
000686|movea.l|$8(a5), a0
00068A|move.w|$4(a0), d0
00068E|move.w|d0, d7
000690|movea.w|d7, a0
000692|adda.l|#$a7f2, a0
000698|move.b|(a0), d0
00069A|ext.w|d0
00069C|move.w|d0, $2(a5)
0006A0|cmpi.w|#$14, (a5)
0006A4|blt.b|$706
0006A6|move.w|$c(a6), d6
0006AA|cmpi.w|#$e, $c(a6)
0006B0|bne.b|$6b4
0006B2|moveq|#$f, d6
0006B4|move.w|(a5), -(a7)
0006B6|move.w|d6, -(a7)
0006B8|move.l|$c(a5), -(a7)
0006BC|jsr|$5d0.l
0006C2|addq.w|#$8, a7
0006C4|move.l|d0, $c(a5)
0006C8|cmpi.w|#$43, (a5)
0006CC|beq.b|$6ea
0006CE|tst.l|$10(a5)
0006D2|beq.b|$6ea
0006D4|moveq|#$ff, d0
0006D6|move.w|d0, -(a7)
0006D8|move.w|d6, -(a7)
0006DA|move.l|$10(a5), -(a7)
0006DE|jsr|$5d0.l
0006E4|addq.w|#$8, a7
0006E6|move.l|d0, $10(a5)
0006EA|cmpi.w|#$42, (a5)
0006EE|bne.b|$706
0006F0|tst.l|$10(a5)
0006F4|bne.b|$706
0006F6|movea.l|$c(a5), a4
0006FA|move.w|$2(a5), d0
0006FE|cmp.w|$2(a4), d0
000702|bne.b|$706
000704|movea.l|a4, a5
000706|move.l|a5, d0
000708|movem.l|-$14(a6), d6-d7/a3-a5
00070E|unlk|a6
000710|rts|
000712|link.w|a6, #$fff4
000716|movem.l|d5-d7, (a7)
00071A|move.w|$8(a6), d7
00071E|move.w|$a(a6), d6
000722|move.w|$c(a6), d5
000726|cmpi.w|#$45, d7
00072A|beq.b|$73e
00072C|cmpi.w|#$41, d7
000730|beq.b|$73e
000732|cmpi.w|#$28, d7
000736|blt.b|$7a2
000738|cmpi.w|#$31, d7
00073C|bgt.b|$7a2
00073E|cmpi.w|#$3, d6
000742|blt.b|$75a
000744|cmpi.w|#$6, d6
000748|bgt.b|$75a
00074A|cmpi.w|#$3, d5
00074E|blt.b|$75a
000750|cmpi.w|#$6, d5
000754|bgt.b|$75a
000756|moveq|#$1, d0
000758|bra.b|$7a4
00075A|cmpi.w|#$7, d6
00075E|blt.b|$772
000760|cmpi.w|#$9, d6
000764|bgt.b|$772
000766|cmpi.w|#$7, d5
00076A|blt.b|$772
00076C|cmpi.w|#$9, d5
000770|ble.b|$756
000772|cmpi.w|#$41, d7
000776|beq.b|$7a2
000778|cmpi.w|#$7, d6
00077C|beq.b|$784
00077E|cmpi.w|#$7, d5
000782|bne.b|$78a
000784|cmpi.w|#$45, d7
000788|beq.b|$7a2
00078A|cmpi.w|#$3, d6
00078E|blt.b|$7a2
000790|cmpi.w|#$7, d6
000794|bgt.b|$7a2
000796|cmpi.w|#$3, d5
00079A|blt.b|$7a2
00079C|cmpi.w|#$7, d5
0007A0|ble.b|$756
0007A2|clr.w|d0
0007A4|movem.l|-$c(a6), d5-d7
0007AA|unlk|a6
0007AC|rts|
0007AE|link.w|a6, #$0
0007B2|moveq|#$14, d0
0007B4|move.w|d0, -(a7)
0007B6|jsr|$79b0.l
0007BC|addq.w|#$2, a7
0007BE|clr.w|-(a7)
0007C0|jsr|$79b0.l
0007C6|addq.w|#$2, a7
0007C8|unlk|a6
0007CA|rts|
0007CC|link.w|a6, #$0
0007D0|move.l|#$a86a, $ba4a.l
0007DA|cmpi.w|#$4, $8(a6)
0007E0|bge.b|$7e8
0007E2|jsr|$8f2.l
0007E8|movea.l|$a(a6), a0
0007EC|move.l|$4(a0), -(a7)
0007F0|jsr|$7d42.l
0007F6|addq.w|#$4, a7
0007F8|move.l|#$a86e, -(a7)
0007FE|movea.l|$a(a6), a0
000802|move.l|$8(a0), -(a7)
000806|jsr|$873a.l
00080C|addq.w|#$8, a7
00080E|move.l|d0, $bdbe.l
000814|bne.b|$840
000816|movea.l|$a(a6), a0
00081A|move.l|$8(a0), -(a7)
00081E|move.l|#$a870, -(a7)
000824|move.l|#$bb5e, -(a7)
00082A|jsr|$805e.l
000830|lea.l|$c(a7), a7
000834|moveq|#$1, d0
000836|move.w|d0, -(a7)
000838|jsr|$8f54.l
00083E|addq.w|#$2, a7
000840|move.l|#$a882, -(a7)
000846|movea.l|$a(a6), a0
00084A|move.l|$c(a0), -(a7)
00084E|jsr|$873a.l
000854|addq.w|#$8, a7
000856|move.l|d0, $bdc2.l
00085C|bne.b|$888
00085E|movea.l|$a(a6), a0
000862|move.l|$c(a0), -(a7)
000866|move.l|#$a885, -(a7)
00086C|move.l|#$bb5e, -(a7)
000872|jsr|$805e.l
000878|lea.l|$c(a7), a7
00087C|moveq|#$1, d0
00087E|move.w|d0, -(a7)
000880|jsr|$8f54.l
000886|addq.w|#$2, a7
000888|jsr|$110.l
00088E|jsr|$13b0.l
000894|clr.w|$d2fa.l
00089A|moveq|#$ff, d0
00089C|move.w|d0, $ba46.l
0008A2|jsr|$5a80.l
0008A8|cmpi.w|#$ffff, d0
0008AC|beq.b|$8b6
0008AE|jsr|$91a.l
0008B4|bra.b|$8a2
0008B6|moveq|#$ff, d0
0008B8|move.w|d0, $be4c.l
0008BE|jsr|$e8e.l
0008C4|moveq|#$3, d0
0008C6|move.w|d0, -(a7)
0008C8|jsr|$79b0.l
0008CE|addq.w|#$2, a7
0008D0|tst.w|$ba48.l
0008D6|beq.b|$8e4
0008D8|moveq|#$1, d0
0008DA|move.w|d0, -(a7)
0008DC|jsr|$8f54.l
0008E2|addq.w|#$2, a7
0008E4|clr.w|-(a7)
0008E6|jsr|$8f54.l
0008EC|addq.w|#$2, a7
0008EE|unlk|a6
0008F0|rts|
0008F2|link.w|a6, #$0
0008F6|move.l|#$a899, -(a7)
0008FC|move.l|#$bb5e, -(a7)
000902|jsr|$805e.l
000908|addq.w|#$8, a7
00090A|moveq|#$1, d0
00090C|move.w|d0, -(a7)
00090E|jsr|$8f54.l
000914|addq.w|#$2, a7
000916|unlk|a6
000918|rts|
00091A|link.w|a6, #$ffe4
00091E|movem.l|a5, (a7)
000922|cmpi.w|#$66, $d2f8.l
00092A|beq.w|$be2
00092E|pea.l|-$16(a6)
000932|pea.l|-$10(a6)
000936|pea.l|-$8(a6)
00093A|pea.l|-$14(a6)
00093E|pea.l|-$12(a6)
000942|jsr|$4480.l
000948|lea.l|$14(a7), a7
00094C|tst.w|-$12(a6)
000950|beq.b|$97c
000952|cmpi.w|#$2, -$12(a6)
000958|bne.b|$95e
00095A|moveq|#$3, d0
00095C|bra.b|$97e
00095E|cmpi.w|#$5, -$12(a6)
000964|beq.b|$982
000966|cmpi.w|#$b, -$12(a6)
00096C|beq.b|$982
00096E|move.l|#$a8b4, -(a7)
000974|jsr|$7b36.l
00097A|addq.w|#$4, a7
00097C|moveq|#$4, d0
00097E|move.w|d0, -$12(a6)
000982|cmpi.w|#$66, $d2f8.l
00098A|beq.w|$bd2
00098E|tst.w|-$14(a6)
000992|bne.b|$99a
000994|moveq|#$5, d0
000996|move.w|d0, -$14(a6)
00099A|clr.w|-(a7)
00099C|move.w|-$12(a6), -(a7)
0009A0|move.l|-$8(a6), -(a7)
0009A4|pea.l|-$c(a6)
0009A8|pea.l|-$4(a6)
0009AC|jsr|$4774.l
0009B2|lea.l|$10(a7), a7
0009B6|tst.w|d0
0009B8|bne.b|$a0e
0009BA|move.l|#$a8cf, -(a7)
0009C0|jsr|$7b36.l
0009C6|addq.w|#$4, a7
0009C8|cmpi.w|#$ffff, $d2f8.l
0009D0|beq.b|$9f8
0009D2|cmpi.w|#$66, $d2f8.l
0009DA|beq.b|$9f8
0009DC|cmpi.w|#$6a, $d2f8.l
0009E4|beq.b|$9f8
0009E6|cmpi.w|#$6b, $d2f8.l
0009EE|beq.b|$9f8
0009F0|jsr|$601a.l
0009F6|bra.b|$9c8
0009F8|cmpi.w|#$6a, $d2f8.l
000A00|bne.w|$bd2
000A04|jsr|$6e4c.l
000A0A|bra.w|$bd2
000A0E|movea.l|-$4(a6), a5
000A12|move.w|-$16(a6), -(a7)
000A16|move.l|-$10(a6), -(a7)
000A1A|move.l|-$c(a6), -(a7)
000A1E|move.w|-$14(a6), -(a7)
000A22|move.w|-$12(a6), -(a7)
000A26|move.l|a5, -(a7)
000A28|jsr|$1cd0.l
000A2E|lea.l|$12(a7), a7
000A32|movea.l|d0, a5
000A34|cmpi.w|#$5, -$12(a6)
000A3A|beq.w|$ba4
000A3E|cmpi.b|#$5, $4(a5)
000A44|beq.w|$ba4
000A48|cmpi.b|#$b, $4(a5)
000A4E|beq.w|$ba4
000A52|move.l|a5, -(a7)
000A54|jsr|$bec.l
000A5A|addq.w|#$4, a7
000A5C|tst.w|d0
000A5E|beq.b|$a6e
000A60|move.l|a5, -(a7)
000A62|jsr|$c1a.l
000A68|addq.w|#$4, a7
000A6A|bra.w|$bd2
000A6E|moveq|#$2, d0
000A70|move.w|d0, -$18(a6)
000A74|cmpi.w|#$ffff, $d2f8.l
000A7C|beq.b|$a94
000A7E|cmpi.w|#$3d, $d2f8.l
000A86|beq.b|$a94
000A88|cmpi.w|#$66, $d2f8.l
000A90|bne.w|$b2c
000A94|move.w|-$16(a6), d0
000A98|andi.w|#$1, d0
000A9C|bne.b|$aa4
000A9E|moveq|#$5, d0
000AA0|move.w|d0, -$18(a6)
000AA4|move.w|-$18(a6), d0
000AA8|move.b|d0, $14(a5)
000AAC|move.b|$bdc7.l, d0
000AB2|ext.w|d0
000AB4|andi.w|#$20, d0
000AB8|beq.b|$aea
000ABA|cmpi.b|#$4, $4(a5)
000AC0|bne.b|$aea
000AC2|cmpi.w|#$5, -$18(a6)
000AC8|bne.b|$aea
000ACA|moveq|#$5, d0
000ACC|move.b|d0, $4(a5)
000AD0|moveq|#$19, d0
000AD2|move.w|d0, -(a7)
000AD4|jsr|$79b0.l
000ADA|addq.w|#$2, a7
000ADC|pea.l|$1a(a5)
000AE0|jsr|$7acc.l
000AE6|addq.w|#$4, a7
000AE8|bra.b|$b16
000AEA|move.w|-$18(a6), -(a7)
000AEE|jsr|$7a8e.l
000AF4|addq.w|#$2, a7
000AF6|move.l|a5, -(a7)
000AF8|jsr|$7ae.l
000AFE|addq.w|#$4, a7
000B00|move.l|a5, -(a7)
000B02|jsr|$e1e.l
000B08|addq.w|#$4, a7
000B0A|moveq|#$6, d0
000B0C|move.w|d0, -(a7)
000B0E|jsr|$79b0.l
000B14|addq.w|#$2, a7
000B16|move.l|a5, -(a7)
000B18|jsr|$6b52.l
000B1E|addq.w|#$4, a7
000B20|move.w|d0, -(a7)
000B22|jsr|$7a1a.l
000B28|addq.w|#$2, a7
000B2A|bra.b|$b9a
000B2C|move.w|-$16(a6), d0
000B30|andi.w|#$1, d0
000B34|bne.b|$b3c
000B36|moveq|#$4, d0
000B38|move.w|d0, -$18(a6)
000B3C|move.w|-$18(a6), d0
000B40|move.b|d0, $14(a5)
000B44|move.w|-$18(a6), -(a7)
000B48|jsr|$7a8e.l
000B4E|addq.w|#$2, a7
000B50|move.l|a5, -(a7)
000B52|jsr|$7ae.l
000B58|addq.w|#$4, a7
000B5A|move.l|a5, -(a7)
000B5C|jsr|$e1e.l
000B62|addq.w|#$4, a7
000B64|cmpi.w|#$45, $d2f8.l
000B6C|beq.b|$b7e
000B6E|move.l|#$a8df, -(a7)
000B74|jsr|$7b5a.l
000B7A|addq.w|#$4, a7
000B7C|bra.b|$b84
000B7E|jsr|$5a80.l
000B84|moveq|#$1, d0
000B86|move.w|d0, -(a7)
000B88|clr.w|-(a7)
000B8A|move.l|$6(a5), -(a7)
000B8E|move.l|a5, -(a7)
000B90|jsr|$54a2.l
000B96|lea.l|$c(a7), a7
000B9A|move.l|a5, -(a7)
000B9C|jsr|$16fe.l
000BA2|addq.w|#$4, a7
000BA4|cmpi.w|#$3d, $d2f8.l
000BAC|beq.b|$bc8
000BAE|cmpi.w|#$66, $d2f8.l
000BB6|beq.b|$bd2
000BB8|move.l|#$a8eb, -(a7)
000BBE|jsr|$7b36.l
000BC4|bra.w|$a68
000BC8|jsr|$5a80.l
000BCE|bra.w|$99a
000BD2|move.l|-$10(a6), -(a7)
000BD6|move.w|-$14(a6), -(a7)
000BDA|jsr|$e58.l
000BE0|addq.w|#$6, a7
000BE2|movem.l|-$1c(a6), a5
000BE8|unlk|a6
000BEA|rts|
000BEC|link.w|a6, #$fffc
000BF0|movem.l|a5, (a7)
000BF4|movea.l|$8(a6), a0
000BF8|move.l|$6(a0), d1
000BFC|movea.l|d1, a5
000BFE|move.l|a5, d0
000C00|beq.b|$c0e
000C02|cmpi.w|#$1, $4(a5)
000C08|bne.b|$c0e
000C0A|moveq|#$1, d0
000C0C|bra.b|$c10
000C0E|clr.w|d0
000C10|movem.l|-$4(a6), a5
000C16|unlk|a6
000C18|rts|
000C1A|link.w|a6, #$ffe0
000C1E|movem.l|a4-a5, (a7)
000C22|movea.l|$8(a6), a5
000C26|move.w|$a866.l, -$18(a6)
000C2E|pea.l|-$16(a6)
000C32|pea.l|-$10(a6)
000C36|pea.l|-$8(a6)
000C3A|pea.l|-$14(a6)
000C3E|pea.l|-$12(a6)
000C42|jsr|$4480.l
000C48|lea.l|$14(a7), a7
000C4C|tst.w|-$12(a6)
000C50|bne.b|$c5a
000C52|tst.w|-$14(a6)
000C56|beq.w|$d04
000C5A|tst.w|-$12(a6)
000C5E|beq.b|$c7a
000C60|cmpi.w|#$c, -$12(a6)
000C66|bne.b|$c6c
000C68|moveq|#$14, d0
000C6A|bra.b|$c7c
000C6C|move.l|#$a8fd, -(a7)
000C72|jsr|$7b36.l
000C78|addq.w|#$4, a7
000C7A|moveq|#$13, d0
000C7C|move.w|d0, -$12(a6)
000C80|tst.w|-$14(a6)
000C84|bne.b|$c8c
000C86|moveq|#$5, d0
000C88|move.w|d0, -$14(a6)
000C8C|clr.w|-(a7)
000C8E|move.w|-$12(a6), -(a7)
000C92|move.l|-$8(a6), -(a7)
000C96|pea.l|-$c(a6)
000C9A|pea.l|-$4(a6)
000C9E|jsr|$4774.l
000CA4|lea.l|$10(a7), a7
000CA8|tst.w|d0
000CAA|beq.b|$cd2
000CAC|movea.l|-$4(a6), a4
000CB0|move.w|-$16(a6), -(a7)
000CB4|move.l|-$10(a6), -(a7)
000CB8|move.l|-$c(a6), -(a7)
000CBC|move.w|-$14(a6), -(a7)
000CC0|move.w|-$12(a6), -(a7)
000CC4|move.l|a4, -(a7)
000CC6|jsr|$1cd0.l
000CCC|lea.l|$12(a7), a7
000CD0|movea.l|d0, a4
000CD2|cmpi.w|#$3d, $d2f8.l
000CDA|bne.b|$ce4
000CDC|jsr|$5a80.l
000CE2|bra.b|$c8c
000CE4|move.l|-$10(a6), -(a7)
000CE8|move.w|-$14(a6), -(a7)
000CEC|jsr|$e58.l
000CF2|addq.w|#$6, a7
000CF4|moveq|#$66, d0
000CF6|move.w|d0, -(a7)
000CF8|jsr|$23e8.l
000CFE|addq.w|#$2, a7
000D00|bra.w|$c2e
000D04|jsr|$118.l
000D0A|jsr|$2fc.l
000D10|clr.w|-(a7)
000D12|jsr|$7a8e.l
000D18|addq.w|#$2, a7
000D1A|clr.b|$14(a5)
000D1E|move.l|a5, -(a7)
000D20|jsr|$e1e.l
000D26|addq.w|#$4, a7
000D28|moveq|#$7, d0
000D2A|move.w|d0, -(a7)
000D2C|jsr|$79b0.l
000D32|addq.w|#$2, a7
000D34|jsr|$358.l
000D3A|move.l|a5, -(a7)
000D3C|jsr|$16fe.l
000D42|addq.w|#$4, a7
000D44|jsr|$1756.l
000D4A|move.w|$a866.l, -(a7)
000D50|moveq|#$6a, d0
000D52|move.w|d0, -(a7)
000D54|jsr|$15ce.l
000D5A|addq.w|#$4, a7
000D5C|move.l|a5, $bf66.l
000D62|jsr|$7a7a.l
000D68|move.w|d0, $bf6a.l
000D6E|cmpi.w|#$6a, $d2f8.l
000D76|beq.b|$d88
000D78|move.l|#$a918, -(a7)
000D7E|jsr|$7b36.l
000D84|addq.w|#$4, a7
000D86|bra.b|$d8e
000D88|jsr|$5a80.l
000D8E|moveq|#$2, d0
000D90|move.w|d0, $be4c.l
000D96|jsr|$6964.l
000D9C|jsr|$48e.l
000DA2|cmpi.w|#$ffff, $d2f8.l
000DAA|beq.b|$dbe
000DAC|cmpi.w|#$6b, $d2f8.l
000DB4|beq.b|$dbe
000DB6|jsr|$6e4c.l
000DBC|bra.b|$da2
000DBE|cmpi.w|#$6b, $d2f8.l
000DC6|beq.b|$dd6
000DC8|move.l|#$a934, -(a7)
000DCE|jsr|$7b36.l
000DD4|addq.w|#$4, a7
000DD6|clr.w|$be4c.l
000DDC|jsr|$e8e.l
000DE2|move.w|$bf6a.l, -(a7)
000DE8|jsr|$24a4.l
000DEE|addq.w|#$2, a7
000DF0|move.w|$a866.l, -(a7)
000DF6|moveq|#$6b, d0
000DF8|move.w|d0, -(a7)
000DFA|jsr|$15ce.l
000E00|addq.w|#$4, a7
000E02|moveq|#$8, d0
000E04|move.w|d0, -(a7)
000E06|jsr|$79b0.l
000E0C|addq.w|#$2, a7
000E0E|clr.l|$bf66.l
000E14|movem.l|-$20(a6), a4-a5
000E1A|unlk|a6
000E1C|rts|
000E1E|link.w|a6, #$fffc
000E22|movem.l|a5, (a7)
000E26|movea.l|$8(a6), a5
000E2A|cmpi.b|#$4, $4(a5)
000E30|bne.b|$e36
000E32|moveq|#$4, d0
000E34|bra.b|$e38
000E36|moveq|#$5, d0
000E38|move.w|d0, -(a7)
000E3A|jsr|$79b0.l
000E40|addq.w|#$2, a7
000E42|pea.l|$1a(a5)
000E46|jsr|$7acc.l
000E4C|addq.w|#$4, a7
000E4E|movem.l|-$4(a6), a5
000E54|unlk|a6
000E56|rts|
000E58|link.w|a6, #$fff8
000E5C|movem.l|d7/a5, (a7)
000E60|move.w|$8(a6), d7
000E64|movea.l|$a(a6), a5
000E68|cmpi.w|#$e, d7
000E6C|beq.b|$e84
000E6E|cmpi.w|#$10, d7
000E72|beq.b|$e84
000E74|cmpi.w|#$12, d7
000E78|beq.b|$e84
000E7A|move.l|a5, -(a7)
000E7C|jsr|$227e.l
000E82|addq.w|#$4, a7
000E84|movem.l|-$8(a6), d7/a5
000E8A|unlk|a6
000E8C|rts|
000E8E|link.w|a6, #$ffec
000E92|movem.l|d6-d7/a3-a5, (a7)
000E96|jsr|$1806.l
000E9C|clr.w|d6
000E9E|cmpi.w|#$40, d6
000EA2|bge.w|$f54
000EA6|suba.l|a5, a5
000EA8|move.w|d6, d1
000EAA|ext.l|d1
000EAC|lsl.l|#$2, d1
000EAE|movea.l|d1, a0
000EB0|adda.l|#$be5e, a0
000EB6|move.l|(a0), d0
000EB8|movea.l|d0, a4
000EBA|move.l|a4, d0
000EBC|beq.w|$f4e
000EC0|move.b|$4(a4), d0
000EC4|ext.w|d0
000EC6|move.w|d0, d7
000EC8|cmpi.w|#$9, d7
000ECC|bne.b|$ee8
000ECE|tst.w|$be4c.l
000ED4|bne.b|$ee8
000ED6|pea.l|$1a(a4)
000EDA|move.l|#$aad3, -(a7)
000EE0|jsr|$7b36.l
000EE6|addq.w|#$8, a7
000EE8|move.b|$10(a4), d0
000EEC|ext.w|d0
000EEE|cmp.w|$be4c.l, d0
000EF4|ble.b|$f46
000EF6|cmpi.w|#$8, d7
000EFA|beq.b|$f02
000EFC|cmpi.w|#$9, d7
000F00|bne.b|$f0a
000F02|tst.w|$be4c.l
000F08|bne.b|$f46
000F0A|tst.w|$be4c.l
000F10|blt.b|$f1c
000F12|move.l|a4, -(a7)
000F14|jsr|$f5e.l
000F1A|addq.w|#$4, a7
000F1C|movea.l|(a4), a3
000F1E|move.l|a5, d0
000F20|bne.b|$f34
000F22|move.w|d6, d0
000F24|ext.l|d0
000F26|lsl.l|#$2, d0
000F28|movea.l|d0, a0
000F2A|adda.l|#$be5e, a0
000F30|move.l|a3, (a0)
000F32|bra.b|$f36
000F34|move.l|a3, (a5)
000F36|move.l|a4, -(a7)
000F38|jsr|$7f62.l
000F3E|addq.w|#$4, a7
000F40|movea.l|a3, a4
000F42|bra.w|$eba
000F46|movea.l|a4, a5
000F48|movea.l|(a4), a4
000F4A|bra.w|$eba
000F4E|addq.w|#$1, d6
000F50|bra.w|$e9e
000F54|movem.l|-$14(a6), d6-d7/a3-a5
000F5A|unlk|a6
000F5C|rts|
000F5E|link.w|a6, #$ffd4
000F62|movem.l|a3-a5, (a7)
000F66|movea.l|$8(a6), a5
000F6A|move.b|$11(a5), d0
000F6E|ext.w|d0
000F70|andi.w|#$4, d0
000F74|bne.w|$101c
000F78|move.b|$bdc6.l, d0
000F7E|ext.w|d0
000F80|andi.w|#$2, d0
000F84|bne.b|$f9e
000F86|move.b|$bdc6.l, d0
000F8C|ext.w|d0
000F8E|andi.w|#$1, d0
000F92|beq.w|$101c
000F96|cmpi.b|#$c, $4(a5)
000F9C|bne.b|$101c
000F9E|move.b|$4(a5), d0
000FA2|ext.w|d0
000FA4|subq.w|#$5, d0
000FA6|cmpi.w|#$d, d0
000FAA|bhi.b|$ffc
000FAC|lsl.w|#$2, d0
000FAE|movea.w|d0, a0
000FB0|adda.l|#$a24a, a0
000FB6|movea.l|(a0), a0
000FB8|jmp|(a0)
000FBA|movea.l|#$ab19, a4
000FC0|tst.w|$16(a5)
000FC4|beq.b|$fe2
000FC6|move.w|$16(a5), -(a7)
000FCA|move.l|#$ab1a, -(a7)
000FD0|pea.l|-$20(a6)
000FD4|jsr|$8076.l
000FDA|lea.l|$a(a7), a7
000FDE|lea.l|-$20(a6), a4
000FE2|move.l|a4, -(a7)
000FE4|pea.l|$1a(a5)
000FE8|move.l|a3, -(a7)
000FEA|move.l|#$ab25, -(a7)
000FF0|jsr|$7b7c.l
000FF6|lea.l|$10(a7), a7
000FFA|bra.b|$101c
000FFC|movea.l|#$aae8, a3
001002|bra.b|$fba
001004|movea.l|#$aaf1, a3
00100A|bra.b|$fba
00100C|movea.l|#$ab03, a3
001012|bra.b|$fba
001014|movea.l|#$ab13, a3
00101A|bra.b|$fba
00101C|movem.l|-$2c(a6), a3-a5
001022|unlk|a6
001024|rts|
001026|link.w|a6, #$fff8
00102A|movem.l|d7/a5, (a7)
00102E|move.w|$8(a6), d7
001032|move.w|$be5c.l, d1
001038|ext.l|d1
00103A|lsl.l|#$2, d1
00103C|movea.l|d1, a0
00103E|adda.l|#$be5e, a0
001044|move.l|(a0), d0
001046|movea.l|d0, a5
001048|move.l|a5, d0
00104A|beq.b|$1078
00104C|cmpi.b|#$a, $4(a5)
001052|bne.b|$1058
001054|movea.l|(a5), a5
001056|bra.b|$1048
001058|cmp.w|$e(a5), d7
00105C|bne.b|$1054
00105E|pea.l|$1a(a5)
001062|move.l|#$bd3e, -(a7)
001068|jsr|$7fc8.l
00106E|addq.w|#$8, a7
001070|tst.w|d0
001072|bne.b|$1054
001074|move.l|a5, d0
001076|bra.b|$107a
001078|clr.l|d0
00107A|movem.l|-$8(a6), d7/a5
001080|unlk|a6
001082|rts|
001084|link.w|a6, #$fff4
001088|movem.l|a3-a5, (a7)
00108C|move.w|$be5c.l, d1
001092|ext.l|d1
001094|lsl.l|#$2, d1
001096|movea.l|d1, a0
001098|adda.l|#$be5e, a0
00109E|move.l|(a0), d0
0010A0|movea.l|d0, a5
0010A2|move.l|a5, d0
0010A4|beq.b|$10e2
0010A6|cmpi.b|#$a, $4(a5)
0010AC|bne.b|$10b2
0010AE|movea.l|(a5), a5
0010B0|bra.b|$10a2
0010B2|move.w|$e(a5), d0
0010B6|cmp.w|$8(a6), d0
0010BA|bne.b|$10ae
0010BC|move.b|$10(a5), d0
0010C0|ext.w|d0
0010C2|cmp.w|$a(a6), d0
0010C6|bne.b|$10ae
0010C8|pea.l|$1a(a5)
0010CC|move.l|#$bd3e, -(a7)
0010D2|jsr|$7fc8.l
0010D8|addq.w|#$8, a7
0010DA|tst.w|d0
0010DC|bne.b|$10ae
0010DE|bra.w|$1170
0010E2|move.l|#$bd3e, -(a7)
0010E8|jsr|$8022.l
0010EE|addq.w|#$4, a7
0010F0|move.w|d0, -(a7)
0010F2|jsr|$1490.l
0010F8|addq.w|#$2, a7
0010FA|movea.l|d0, a5
0010FC|move.w|$8(a6), $e(a5)
001102|move.w|$a(a6), d0
001106|move.b|d0, $10(a5)
00110A|move.l|#$bd3e, -(a7)
001110|pea.l|$1a(a5)
001114|jsr|$8000.l
00111A|addq.w|#$8, a7
00111C|suba.l|a4, a4
00111E|move.w|$be5c.l, d1
001124|ext.l|d1
001126|lsl.l|#$2, d1
001128|movea.l|d1, a0
00112A|adda.l|#$be5e, a0
001130|move.l|(a0), d0
001132|movea.l|d0, a3
001134|move.l|a3, d0
001136|beq.b|$1152
001138|cmpi.b|#$a, $4(a3)
00113E|beq.b|$114c
001140|move.b|$10(a3), d0
001144|ext.w|d0
001146|cmp.w|$a(a6), d0
00114A|ble.b|$1152
00114C|movea.l|a3, a4
00114E|movea.l|(a3), a3
001150|bra.b|$1134
001152|move.l|a3, (a5)
001154|move.l|a4, d0
001156|bne.b|$116e
001158|move.w|$be5c.l, d0
00115E|ext.l|d0
001160|lsl.l|#$2, d0
001162|movea.l|d0, a0
001164|adda.l|#$be5e, a0
00116A|move.l|a5, (a0)
00116C|bra.b|$1170
00116E|move.l|a5, (a4)
001170|move.l|a5, d0
001172|movem.l|-$c(a6), a3-a5
001178|unlk|a6
00117A|rts|
00117C|link.w|a6, #$fff0
001180|movem.l|d7/a4-a5, (a7)
001184|movea.l|$8(a6), a0
001188|move.w|$2(a0), d0
00118C|cmpi.w|#$d, d0
001190|beq.b|$11a0
001192|movea.l|$8(a6), a0
001196|move.w|$2(a0), d0
00119A|cmpi.w|#$f, d0
00119E|bne.b|$11ec
0011A0|movea.l|$8(a6), a0
0011A4|move.l|$8(a0), d0
0011A8|move.l|d0, -$4(a6)
0011AC|beq.b|$11ec
0011AE|clr.w|d7
0011B0|movea.l|-$4(a6), a0
0011B4|cmp.w|$2(a0), d7
0011B8|bge.b|$11ec
0011BA|move.w|d7, d1
0011BC|ext.l|d1
0011BE|lsl.l|#$2, d1
0011C0|movea.l|d1, a0
0011C2|adda.l|-$4(a6), a0
0011C6|move.l|$6(a0), d0
0011CA|movea.l|d0, a5
0011CC|move.l|#$bd3e, -(a7)
0011D2|pea.l|$1a(a5)
0011D6|jsr|$7fc8.l
0011DC|addq.w|#$8, a7
0011DE|tst.w|d0
0011E0|bne.b|$11e8
0011E2|move.l|a5, d0
0011E4|bra.w|$1278
0011E8|addq.w|#$1, d7
0011EA|bra.b|$11b0
0011EC|suba.l|a4, a4
0011EE|move.w|$be5c.l, d1
0011F4|ext.l|d1
0011F6|lsl.l|#$2, d1
0011F8|movea.l|d1, a0
0011FA|adda.l|#$be5e, a0
001200|move.l|(a0), d0
001202|movea.l|d0, a5
001204|move.l|a5, d0
001206|beq.b|$1276
001208|cmpi.b|#$a, $4(a5)
00120E|bne.b|$1214
001210|movea.l|(a5), a5
001212|bra.b|$1204
001214|cmpi.w|#$3, $e(a5)
00121A|blt.b|$1210
00121C|pea.l|$1a(a5)
001220|move.l|#$bd3e, -(a7)
001226|jsr|$7fc8.l
00122C|addq.w|#$8, a7
00122E|tst.w|d0
001230|bne.b|$1210
001232|move.l|a4, d0
001234|bne.b|$123a
001236|movea.l|a5, a4
001238|bra.b|$1210
00123A|move.w|$18(a5), d0
00123E|cmp.w|$18(a4), d0
001242|bne.b|$1264
001244|move.b|$13(a4), d1
001248|ext.w|d1
00124A|move.b|$13(a5), d0
00124E|ext.w|d0
001250|cmp.w|d1, d0
001252|bne.b|$1264
001254|move.b|$12(a4), d1
001258|ext.w|d1
00125A|move.b|$12(a5), d0
00125E|ext.w|d0
001260|cmp.w|d1, d0
001262|beq.b|$1210
001264|pea.l|$1a(a5)
001268|move.l|#$ab3b, -(a7)
00126E|jsr|$7b36.l
001274|addq.w|#$8, a7
001276|move.l|a4, d0
001278|movem.l|-$10(a6), d7/a4-a5
00127E|unlk|a6
001280|rts|
001282|link.w|a6, #$fff4
001286|movem.l|d7/a4-a5, (a7)
00128A|movea.l|$8(a6), a5
00128E|clr.w|d7
001290|cmpi.w|#$40, d7
001294|bge.b|$12d4
001296|move.w|d7, d1
001298|ext.l|d1
00129A|lsl.l|#$2, d1
00129C|movea.l|d1, a0
00129E|adda.l|#$be5e, a0
0012A4|move.l|(a0), d0
0012A6|movea.l|d0, a4
0012A8|move.l|a4, d0
0012AA|beq.b|$12d0
0012AC|move.b|$4(a4), d0
0012B0|ext.w|d0
0012B2|move.w|d0, -(a7)
0012B4|jsr|$22f8.l
0012BA|addq.w|#$2, a7
0012BC|tst.w|d0
0012BE|beq.b|$12cc
0012C0|move.l|$a(a4), d0
0012C4|cmp.l|a5, d0
0012C6|bne.b|$12cc
0012C8|move.l|a4, d0
0012CA|bra.b|$12d6
0012CC|movea.l|(a4), a4
0012CE|bra.b|$12a8
0012D0|addq.w|#$1, d7
0012D2|bra.b|$1290
0012D4|clr.l|d0
0012D6|movem.l|-$c(a6), d7/a4-a5
0012DC|unlk|a6
0012DE|rts|
0012E0|link.w|a6, #$fffc
0012E4|movem.l|a5, (a7)
0012E8|move.w|$be4c.l, -(a7)
0012EE|move.w|$8(a6), -(a7)
0012F2|jsr|$1084.l
0012F8|addq.w|#$4, a7
0012FA|movea.l|d0, a5
0012FC|moveq|#$5, d0
0012FE|move.b|d0, $5(a5)
001302|cmpi.w|#$3, $8(a6)
001308|bne.b|$130e
00130A|moveq|#$10, d0
00130C|bra.b|$1310
00130E|moveq|#$1, d0
001310|move.b|d0, $4(a5)
001314|ori.b|#$4, $11(a5)
00131A|move.l|a5, d0
00131C|movem.l|-$4(a6), a5
001322|unlk|a6
001324|rts|
001326|link.w|a6, #$fff8
00132A|movem.l|a4-a5, (a7)
00132E|movea.l|$8(a6), a5
001332|movea.l|a5, a4
001334|tst.l|(a4)
001336|beq.b|$135c
001338|movea.l|(a4), a4
00133A|tst.b|$10(a4)
00133E|bne.b|$1334
001340|tst.w|$e(a4)
001344|bne.b|$1334
001346|pea.l|$1a(a5)
00134A|pea.l|$1a(a4)
00134E|jsr|$7fc8.l
001354|addq.w|#$8, a7
001356|tst.w|d0
001358|bne.b|$1334
00135A|bra.b|$139a
00135C|tst.l|(a5)
00135E|beq.b|$1368
001360|movea.l|(a5), a0
001362|tst.b|$10(a0)
001366|bne.b|$1370
001368|clr.b|$10(a5)
00136C|move.l|a5, d0
00136E|bra.b|$13a6
001370|pea.l|$1a(a5)
001374|jsr|$8022.l
00137A|addq.w|#$4, a7
00137C|move.w|d0, -(a7)
00137E|jsr|$1490.l
001384|addq.w|#$2, a7
001386|move.l|d0, (a4)
001388|movea.l|(a4), a4
00138A|pea.l|$1a(a5)
00138E|pea.l|$1a(a4)
001392|jsr|$8000.l
001398|addq.w|#$8, a7
00139A|moveq|#$5, d0
00139C|move.b|d0, $4(a5)
0013A0|clr.b|$1a(a5)
0013A4|move.l|a4, d0
0013A6|movem.l|-$8(a6), a4-a5
0013AC|unlk|a6
0013AE|rts|
0013B0|link.w|a6, #$ffec
0013B4|movem.l|d7/a3-a5, (a7)
0013B8|move.l|#$a948, -$4(a6)
0013C0|movea.l|-$4(a6), a0
0013C4|move.l|(a0), d1
0013C6|movea.l|d1, a5
0013C8|move.l|a5, d0
0013CA|beq.w|$1486
0013CE|movea.l|-$4(a6), a0
0013D2|move.w|$4(a0), d0
0013D6|cmpi.w|#$b4, d0
0013DA|bne.b|$13f0
0013DC|move.b|$bdc9.l, d0
0013E2|ext.w|d0
0013E4|andi.w|#$1, d0
0013E8|bne.b|$13f0
0013EA|addq.l|#$6, -$4(a6)
0013EE|bra.b|$13c0
0013F0|movea.l|#$bd3e, a4
0013F6|clr.w|$be5c.l
0013FC|move.b|(a5)+, d0
0013FE|ext.w|d0
001400|move.w|d0, d7
001402|beq.b|$1416
001404|cmpa.l|#$bdbd, a4
00140A|bcc.b|$13fc
00140C|move.b|d7, (a4)+
00140E|add.w|d7, $be5c.l
001414|bra.b|$13fc
001416|clr.b|(a4)
001418|andi.w|#$3f, $be5c.l
001420|move.l|a4, d0
001422|subi.l|#$bd3e, d0
001428|move.w|d0, -(a7)
00142A|jsr|$1490.l
001430|addq.w|#$2, a7
001432|movea.l|d0, a3
001434|move.w|$be5c.l, d1
00143A|ext.l|d1
00143C|lsl.l|#$2, d1
00143E|movea.l|d1, a0
001440|adda.l|#$be5e, a0
001446|move.l|(a0), d0
001448|move.l|d0, (a3)
00144A|move.w|$be5c.l, d0
001450|ext.l|d0
001452|lsl.l|#$2, d0
001454|movea.l|d0, a0
001456|adda.l|#$be5e, a0
00145C|move.l|a3, (a0)
00145E|moveq|#$a, d0
001460|move.b|d0, $4(a3)
001464|movea.l|-$4(a6), a0
001468|move.w|$4(a0), d0
00146C|move.w|d0, $18(a3)
001470|move.l|#$bd3e, -(a7)
001476|pea.l|$1a(a3)
00147A|jsr|$8000.l
001480|addq.w|#$8, a7
001482|bra.w|$13ea
001486|movem.l|-$14(a6), d7/a3-a5
00148C|unlk|a6
00148E|rts|
001490|link.w|a6, #$fffc
001494|movem.l|a5, (a7)
001498|move.w|$8(a6), d0
00149C|addi.w|#$1b, d0
0014A0|move.w|d0, -(a7)
0014A2|jsr|$23b4.l
0014A8|addq.w|#$2, a7
0014AA|movea.l|d0, a5
0014AC|clr.l|(a5)
0014AE|clr.b|$4(a5)
0014B2|clr.b|$5(a5)
0014B6|clr.l|$6(a5)
0014BA|clr.l|$a(a5)
0014BE|clr.b|$10(a5)
0014C2|clr.w|$e(a5)
0014C6|clr.b|$11(a5)
0014CA|moveq|#$6, d0
0014CC|move.b|d0, $14(a5)
0014D0|clr.w|$16(a5)
0014D4|clr.w|$18(a5)
0014D8|move.l|a5, d0
0014DA|movem.l|-$4(a6), a5
0014E0|unlk|a6
0014E2|rts|
0014E4|link.w|a6, #$fff4
0014E8|movem.l|d7/a4-a5, (a7)
0014EC|movea.l|$8(a6), a5
0014F0|movea.l|$c(a6), a4
0014F4|move.w|$10(a6), d7
0014F8|move.b|(a4)+, (a5)+
0014FA|subq.w|#$1, d7
0014FC|bne.b|$14f8
0014FE|movem.l|-$c(a6), d7/a4-a5
001504|unlk|a6
001506|rts|
001508|link.w|a6, #$fff8
00150C|movem.l|d7/a5, (a7)
001510|movea.l|$8(a6), a5
001514|move.w|$c(a6), d7
001518|clr.b|(a5)+
00151A|subq.w|#$1, d7
00151C|bne.b|$1518
00151E|movem.l|-$8(a6), d7/a5
001524|unlk|a6
001526|rts|
001528|link.w|a6, #$0
00152C|move.b|$bdc8.l, d0
001532|ext.w|d0
001534|andi.w|#$10, d0
001538|bne.b|$154a
00153A|move.b|$bdc8.l, d0
001540|ext.w|d0
001542|andi.w|#$4, d0
001546|beq.w|$15ca
00154A|cmpi.w|#$ffff, $ab58.l
001552|bne.b|$15a4
001554|moveq|#$1, d0
001556|move.w|d0, $ab58.l
00155C|moveq|#$1b, d0
00155E|move.w|d0, -(a7)
001560|jsr|$79b0.l
001566|addq.w|#$2, a7
001568|moveq|#$1c, d0
00156A|move.w|d0, -(a7)
00156C|jsr|$79b0.l
001572|addq.w|#$2, a7
001574|move.w|$a866.l, -(a7)
00157A|jsr|$7a1a.l
001580|addq.w|#$2, a7
001582|move.l|$8(a6), -(a7)
001586|jsr|$7b0c.l
00158C|addq.w|#$4, a7
00158E|clr.w|-(a7)
001590|jsr|$79b0.l
001596|addq.w|#$2, a7
001598|clr.w|-(a7)
00159A|jsr|$7a1a.l
0015A0|addq.w|#$2, a7
0015A2|bra.b|$15b8
0015A4|movea.l|$8(a6), a0
0015A8|tst.b|(a0)
0015AA|bne.b|$15b0
0015AC|moveq|#$1, d0
0015AE|bra.b|$15b2
0015B0|clr.w|d0
0015B2|move.w|d0, $ab58.l
0015B8|tst.w|$ab58.l
0015BE|beq.b|$15ca
0015C0|move.w|$a866.l, $ab5a.l
0015CA|unlk|a6
0015CC|rts|
0015CE|link.w|a6, #$fffc
0015D2|movem.l|d7, (a7)
0015D6|tst.w|$a(a6)
0015DA|beq.w|$16b6
0015DE|move.b|$bdc8.l, d0
0015E4|ext.w|d0
0015E6|andi.w|#$10, d0
0015EA|bne.b|$15fc
0015EC|move.b|$bdc8.l, d0
0015F2|ext.w|d0
0015F4|andi.w|#$4, d0
0015F8|beq.w|$16b6
0015FC|cmpi.w|#$b2, $8(a6)
001602|beq.w|$16b6
001606|cmpi.w|#$a6, $8(a6)
00160C|beq.w|$16b6
001610|cmpi.w|#$70, $8(a6)
001616|bne.b|$168c
001618|moveq|#$3a, d0
00161A|move.w|d0, -(a7)
00161C|jsr|$5fba.l
001622|addq.w|#$2, a7
001624|tst.w|d0
001626|beq.b|$168c
001628|bra.w|$16b6
00162C|tst.w|$ab58.l
001632|beq.b|$163c
001634|move.w|$a(a6), $ab5a.l
00163C|moveq|#$1b, d0
00163E|move.w|d0, -(a7)
001640|jsr|$79b0.l
001646|addq.w|#$2, a7
001648|moveq|#$1d, d0
00164A|move.w|d0, -(a7)
00164C|jsr|$79b0.l
001652|addq.w|#$2, a7
001654|move.w|$ab5a.l, -(a7)
00165A|jsr|$7a1a.l
001660|addq.w|#$2, a7
001662|move.w|d7, -(a7)
001664|jsr|$79b0.l
00166A|addq.w|#$2, a7
00166C|clr.w|-(a7)
00166E|jsr|$79b0.l
001674|addq.w|#$2, a7
001676|clr.w|-(a7)
001678|jsr|$79b0.l
00167E|addq.w|#$2, a7
001680|clr.w|-(a7)
001682|jsr|$7a1a.l
001688|addq.w|#$2, a7
00168A|bra.b|$16b6
00168C|cmpi.w|#$6a, $8(a6)
001692|bne.b|$1698
001694|moveq|#$7b, d7
001696|bra.b|$162c
001698|cmpi.w|#$6b, $8(a6)
00169E|bne.b|$16a4
0016A0|moveq|#$7d, d7
0016A2|bra.b|$162c
0016A4|moveq|#$3b, d7
0016A6|move.b|$bdc8.l, d0
0016AC|ext.w|d0
0016AE|andi.w|#$4, d0
0016B2|bne.w|$162c
0016B6|movem.l|-$4(a6), d7
0016BC|unlk|a6
0016BE|rts|
0016C0|link.w|a6, #$fff8
0016C4|movem.l|d7/a5, (a7)
0016C8|movea.l|$8(a6), a5
0016CC|move.b|$bdc8.l, d0
0016D2|ext.w|d0
0016D4|andi.w|#$10, d0
0016D8|beq.b|$16f4
0016DA|move.w|$18(a5), d7
0016DE|move.w|$ab5a.l, $18(a5)
0016E6|move.l|a5, -(a7)
0016E8|jsr|$16fe.l
0016EE|addq.w|#$4, a7
0016F0|move.w|d7, $18(a5)
0016F4|movem.l|-$8(a6), d7/a5
0016FA|unlk|a6
0016FC|rts|
0016FE|link.w|a6, #$fffc
001702|movem.l|a5, (a7)
001706|movea.l|$8(a6), a5
00170A|move.b|$bdc8.l, d0
001710|ext.w|d0
001712|andi.w|#$10, d0
001716|bne.b|$172e
001718|move.b|$bdc8.l, d0
00171E|ext.w|d0
001720|andi.w|#$8, d0
001724|beq.b|$174c
001726|cmpi.b|#$3, $4(a5)
00172C|beq.b|$174c
00172E|cmpi.b|#$8, $14(a5)
001734|beq.b|$174c
001736|moveq|#$1b, d0
001738|move.w|d0, -(a7)
00173A|jsr|$79b0.l
001740|addq.w|#$2, a7
001742|move.l|a5, -(a7)
001744|jsr|$196a.l
00174A|addq.w|#$4, a7
00174C|movem.l|-$4(a6), a5
001752|unlk|a6
001754|rts|
001756|link.w|a6, #$fff8
00175A|movem.l|d7/a5, (a7)
00175E|move.b|$bdc8.l, d0
001764|ext.w|d0
001766|andi.w|#$10, d0
00176A|beq.b|$17b6
00176C|clr.w|d7
00176E|cmp.w|$bdd0.l, d7
001774|bge.b|$17b6
001776|move.w|d7, d1
001778|ext.l|d1
00177A|lsl.l|#$2, d1
00177C|movea.l|d1, a0
00177E|adda.l|#$bdd2, a0
001784|move.l|(a0), d0
001786|movea.l|d0, a5
001788|cmpi.b|#$c, $4(a5)
00178E|bne.b|$17a8
001790|moveq|#$14, d0
001792|move.b|d0, $4(a5)
001796|move.l|a5, -(a7)
001798|jsr|$16fe.l
00179E|addq.w|#$4, a7
0017A0|moveq|#$c, d0
0017A2|move.b|d0, $4(a5)
0017A6|bra.b|$17b2
0017A8|move.l|a5, -(a7)
0017AA|jsr|$16fe.l
0017B0|addq.w|#$4, a7
0017B2|addq.w|#$1, d7
0017B4|bra.b|$176e
0017B6|movem.l|-$8(a6), d7/a5
0017BC|unlk|a6
0017BE|rts|
0017C0|link.w|a6, #$fffc
0017C4|movem.l|a5, (a7)
0017C8|movea.l|$8(a6), a5
0017CC|move.b|$bdc8.l, d0
0017D2|ext.w|d0
0017D4|andi.w|#$10, d0
0017D8|beq.b|$17fc
0017DA|cmpi.b|#$5, $4(a5)
0017E0|beq.b|$17fc
0017E2|cmpi.b|#$7, $4(a5)
0017E8|beq.b|$17fc
0017EA|cmpi.b|#$b, $4(a5)
0017F0|beq.b|$17fc
0017F2|move.l|a5, -(a7)
0017F4|jsr|$16fe.l
0017FA|addq.w|#$4, a7
0017FC|movem.l|-$4(a6), a5
001802|unlk|a6
001804|rts|
001806|link.w|a6, #$fff2
00180A|movem.l|d6-d7/a5, (a7)
00180E|move.b|$bdc8.l, d0
001814|ext.w|d0
001816|andi.w|#$10, d0
00181A|bne.b|$182c
00181C|move.b|$bdc8.l, d0
001822|ext.w|d0
001824|andi.w|#$8, d0
001828|beq.w|$1908
00182C|tst.w|$be4c.l
001832|bge.b|$1884
001834|clr.w|d6
001836|cmpi.w|#$40, d6
00183A|bge.b|$1884
00183C|move.w|d6, d1
00183E|ext.l|d1
001840|lsl.l|#$2, d1
001842|movea.l|d1, a0
001844|adda.l|#$be5e, a0
00184A|move.l|(a0), d0
00184C|movea.l|d0, a5
00184E|move.l|a5, d0
001850|beq.b|$1880
001852|move.b|$4(a5), d0
001856|ext.w|d0
001858|move.w|d0, d7
00185A|move.b|$11(a5), d0
00185E|ext.w|d0
001860|andi.w|#$4, d0
001864|beq.b|$187c
001866|cmpi.w|#$5, d7
00186A|beq.b|$1872
00186C|cmpi.w|#$7, d7
001870|bne.b|$187c
001872|move.l|a5, -(a7)
001874|jsr|$16fe.l
00187A|addq.w|#$4, a7
00187C|movea.l|(a5), a5
00187E|bra.b|$184e
001880|addq.w|#$1, d6
001882|bra.b|$1836
001884|clr.w|-$2(a6)
001888|clr.w|d6
00188A|cmpi.w|#$40, d6
00188E|bge.b|$1900
001890|move.w|d6, d1
001892|ext.l|d1
001894|lsl.l|#$2, d1
001896|movea.l|d1, a0
001898|adda.l|#$be5e, a0
00189E|move.l|(a0), d0
0018A0|movea.l|d0, a5
0018A2|move.l|a5, d0
0018A4|beq.b|$18fc
0018A6|move.b|$10(a5), d0
0018AA|ext.w|d0
0018AC|cmp.w|$be4c.l, d0
0018B2|bgt.b|$18b8
0018B4|movea.l|(a5), a5
0018B6|bra.b|$18a2
0018B8|move.b|$4(a5), d0
0018BC|ext.w|d0
0018BE|move.w|d0, d7
0018C0|move.w|d7, -(a7)
0018C2|jsr|$2326.l
0018C8|addq.w|#$2, a7
0018CA|tst.w|d0
0018CC|beq.b|$18b4
0018CE|move.b|$11(a5), d0
0018D2|ext.w|d0
0018D4|andi.w|#$4, d0
0018D8|beq.b|$18b4
0018DA|move.b|$11(a5), d0
0018DE|ext.w|d0
0018E0|andi.w|#$20, d0
0018E4|bne.b|$18b4
0018E6|ori.b|#$20, $11(a5)
0018EC|addq.w|#$1, -$2(a6)
0018F0|move.l|a5, -(a7)
0018F2|jsr|$16fe.l
0018F8|addq.w|#$4, a7
0018FA|bra.b|$18b4
0018FC|addq.w|#$1, d6
0018FE|bra.b|$188a
001900|tst.w|-$2(a6)
001904|bne.w|$1884
001908|movem.l|-$e(a6), d6-d7/a5
00190E|unlk|a6
001910|rts|
001912|link.w|a6, #$fff4
001916|movem.l|d7/a4-a5, (a7)
00191A|movea.l|$8(a6), a5
00191E|move.b|$5(a5), d0
001922|ext.w|d0
001924|move.w|d0, d7
001926|cmpi.w|#$e, d7
00192A|beq.b|$1938
00192C|cmpi.w|#$10, d7
001930|beq.b|$1938
001932|cmpi.w|#$12, d7
001936|bne.b|$193e
001938|move.l|$a(a5), d0
00193C|bra.b|$1960
00193E|cmpi.w|#$d, d7
001942|beq.b|$1954
001944|cmpi.w|#$f, d7
001948|beq.b|$1954
00194A|cmpi.w|#$11, d7
00194E|beq.b|$1954
001950|clr.l|d0
001952|bra.b|$1960
001954|move.l|$a(a5), -(a7)
001958|jsr|$1282.l
00195E|addq.w|#$4, a7
001960|movem.l|-$c(a6), d7/a4-a5
001966|unlk|a6
001968|rts|
00196A|link.w|a6, #$fff2
00196E|movem.l|d7/a4-a5, (a7)
001972|movea.l|$8(a6), a5
001976|move.b|$4(a5), d0
00197A|ext.w|d0
00197C|movea.w|d0, a0
00197E|adda.l|#$ab74, a0
001984|move.b|(a0), d0
001986|ext.w|d0
001988|move.w|d0, d7
00198A|bge.b|$1998
00198C|move.w|#$11b, -(a7)
001990|jsr|$1c08.l
001996|addq.w|#$2, a7
001998|move.w|d7, -(a7)
00199A|jsr|$79b0.l
0019A0|addq.w|#$2, a7
0019A2|tst.w|$ab58.l
0019A8|beq.b|$19b0
0019AA|move.w|$16(a5), -(a7)
0019AE|bra.b|$19b6
0019B0|move.w|$ab5a.l, -(a7)
0019B6|jsr|$7a1a.l
0019BC|addq.w|#$2, a7
0019BE|cmpi.w|#$1f, d7
0019C2|blt.b|$19f6
0019C4|cmpi.w|#$26, d7
0019C8|blt.b|$19ea
0019CA|move.b|$12(a5), d0
0019CE|ext.w|d0
0019D0|move.w|d0, -(a7)
0019D2|jsr|$79b0.l
0019D8|addq.w|#$2, a7
0019DA|move.b|$13(a5), d0
0019DE|ext.w|d0
0019E0|move.w|d0, -(a7)
0019E2|jsr|$79b0.l
0019E8|addq.w|#$2, a7
0019EA|move.w|$18(a5), -(a7)
0019EE|jsr|$7a1a.l
0019F4|addq.w|#$2, a7
0019F6|cmpi.w|#$18, d7
0019FA|bge.b|$1a08
0019FC|pea.l|$1a(a5)
001A00|jsr|$7acc.l
001A06|bra.b|$1a16
001A08|cmpi.w|#$1c, d7
001A0C|pea.l|$1a(a5)
001A10|jsr|$7b0c.l
001A16|addq.w|#$4, a7
001A18|move.b|$5(a5), d0
001A1C|ext.w|d0
001A1E|move.w|d0, -$2(a6)
001A22|bne.b|$1a64
001A24|move.b|$4(a5), d0
001A28|ext.w|d0
001A2A|subq.w|#$8, d0
001A2C|cmpi.w|#$a, d0
001A30|bhi.b|$1a58
001A32|lsl.w|#$2, d0
001A34|movea.w|d0, a0
001A36|adda.l|#$a282, a0
001A3C|movea.l|(a0), a0
001A3E|jmp|(a0)
001A40|bra.b|$1a64
001A42|moveq|#$d, d0
001A44|move.w|d0, -$2(a6)
001A48|bra.b|$1a64
001A4A|moveq|#$f, d0
001A4C|bra.b|$1a44
001A4E|moveq|#$11, d0
001A50|bra.b|$1a44
001A52|clr.w|-$2(a6)
001A56|bra.b|$1a64
001A58|move.w|#$13c, -(a7)
001A5C|jsr|$1c08.l
001A62|addq.w|#$2, a7
001A64|move.b|$bdc8.l, d0
001A6A|ext.w|d0
001A6C|andi.w|#$8, d0
001A70|bne.b|$1a8a
001A72|clr.w|-(a7)
001A74|jsr|$79b0.l
001A7A|addq.w|#$2, a7
001A7C|clr.w|-(a7)
001A7E|jsr|$7a1a.l
001A84|addq.w|#$2, a7
001A86|bra.w|$1b3e
001A8A|movea.l|$6(a5), a4
001A8E|move.l|a4, d0
001A90|beq.b|$1adc
001A92|movea.w|$4(a4), a0
001A96|adda.l|#$ab70, a0
001A9C|move.b|(a0), d0
001A9E|ext.w|d0
001AA0|move.w|d0, d7
001AA2|bge.b|$1ab0
001AA4|move.w|#$149, -(a7)
001AA8|jsr|$1c08.l
001AAE|addq.w|#$2, a7
001AB0|move.w|d7, -(a7)
001AB2|jsr|$79b0.l
001AB8|addq.w|#$2, a7
001ABA|move.l|a4, -(a7)
001ABC|move.l|$a(a5), -(a7)
001AC0|move.w|-$2(a6), -(a7)
001AC4|jsr|$1c22.l
001ACA|lea.l|$a(a7), a7
001ACE|move.w|d0, -(a7)
001AD0|jsr|$7a1a.l
001AD6|addq.w|#$2, a7
001AD8|movea.l|(a4), a4
001ADA|bra.b|$1a8e
001ADC|movea.w|-$2(a6), a0
001AE0|adda.l|#$ab5c, a0
001AE6|move.b|(a0), d0
001AE8|ext.w|d0
001AEA|move.w|d0, d7
001AEC|bge.b|$1afa
001AEE|move.w|#$150, -(a7)
001AF2|jsr|$1c08.l
001AF8|addq.w|#$2, a7
001AFA|move.w|d7, -(a7)
001AFC|jsr|$79b0.l
001B02|addq.w|#$2, a7
001B04|move.l|a4, -(a7)
001B06|move.l|$a(a5), -(a7)
001B0A|move.w|-$2(a6), -(a7)
001B0E|jsr|$1c22.l
001B14|lea.l|$a(a7), a7
001B18|move.w|d0, -(a7)
001B1A|jsr|$7a1a.l
001B20|addq.w|#$2, a7
001B22|cmpi.w|#$c, d7
001B26|beq.b|$1b34
001B28|cmpi.w|#$d, d7
001B2C|beq.b|$1b34
001B2E|cmpi.w|#$e, d7
001B32|bne.b|$1b3e
001B34|move.l|a5, -(a7)
001B36|jsr|$1b48.l
001B3C|addq.w|#$4, a7
001B3E|movem.l|-$e(a6), d7/a4-a5
001B44|unlk|a6
001B46|rts|
001B48|link.w|a6, #$fff4
001B4C|movem.l|d7/a4-a5, (a7)
001B50|movea.l|$8(a6), a0
001B54|move.l|$a(a0), d1
001B58|movea.l|d1, a5
001B5A|move.l|a5, d0
001B5C|bne.b|$1b6a
001B5E|move.w|#$163, -(a7)
001B62|jsr|$1c08.l
001B68|addq.w|#$2, a7
001B6A|movea.l|$8(a6), a0
001B6E|move.b|$4(a0), d0
001B72|ext.w|d0
001B74|move.w|d0, -(a7)
001B76|jsr|$22f8.l
001B7C|addq.w|#$2, a7
001B7E|tst.w|d0
001B80|bne.b|$1bd0
001B82|move.l|$8(a6), -(a7)
001B86|jsr|$1912.l
001B8C|addq.w|#$4, a7
001B8E|move.l|d0, $8(a6)
001B92|beq.b|$1bd0
001B94|movea.l|$8(a6), a0
001B98|ori.b|#$4, $11(a0)
001B9E|moveq|#$13, d0
001BA0|move.w|d0, -(a7)
001BA2|jsr|$79b0.l
001BA8|addq.w|#$2, a7
001BAA|clr.w|-(a7)
001BAC|jsr|$7a1a.l
001BB2|addq.w|#$2, a7
001BB4|move.l|$8(a6), d0
001BB8|move.l|d0, -(a7)
001BBA|move.w|#$1a, d0
001BBE|ext.l|d0
001BC0|add.l|d0, (a7)
001BC2|move.l|(a7)+, d0
001BC4|move.l|d0, -(a7)
001BC6|jsr|$7b0c.l
001BCC|addq.w|#$4, a7
001BCE|bra.b|$1bfe
001BD0|move.w|$2(a5), d7
001BD4|lea.l|$6(a5), a4
001BD8|moveq|#$12, d0
001BDA|move.w|d0, -(a7)
001BDC|jsr|$79b0.l
001BE2|addq.w|#$2, a7
001BE4|move.w|d7, -(a7)
001BE6|jsr|$7a1a.l
001BEC|addq.w|#$2, a7
001BEE|subq.w|#$1, d7
001BF0|blt.b|$1bfe
001BF2|move.l|(a4)+, -(a7)
001BF4|jsr|$196a.l
001BFA|addq.w|#$4, a7
001BFC|bra.b|$1bee
001BFE|movem.l|-$c(a6), d7/a4-a5
001C04|unlk|a6
001C06|rts|
001C08|link.w|a6, #$0
001C0C|move.w|$8(a6), -(a7)
001C10|move.l|#$ab8a, -(a7)
001C16|jsr|$7d08.l
001C1C|addq.w|#$6, a7
001C1E|unlk|a6
001C20|rts|
001C22|link.w|a6, #$fff2
001C26|movem.l|d7/a4-a5, (a7)
001C2A|move.w|$8(a6), d7
001C2E|movea.l|$a(a6), a5
001C32|movea.l|$e(a6), a4
001C36|moveq|#$1, d0
001C38|move.w|d0, -$2(a6)
001C3C|move.l|a4, d0
001C3E|beq.b|$1c58
001C40|cmpi.w|#$2, $4(a4)
001C46|bne.b|$1c58
001C48|move.w|-$2(a6), d0
001C4C|muls.w|$6(a4), d0
001C50|move.w|d0, -$2(a6)
001C54|movea.l|(a4), a4
001C56|bra.b|$1c3c
001C58|tst.w|-$2(a6)
001C5C|bne.b|$1c62
001C5E|clr.w|d0
001C60|bra.b|$1cc6
001C62|move.l|a4, d0
001C64|beq.b|$1c6e
001C66|cmpi.w|#$1, $4(a4)
001C6C|beq.b|$1c5e
001C6E|move.l|a4, d0
001C70|beq.b|$1c7e
001C72|move.w|-$2(a6), d0
001C76|muls.w|$a7da.l, d0
001C7C|bra.b|$1cc6
001C7E|cmpi.w|#$c, d7
001C82|beq.b|$1c5e
001C84|tst.w|d7
001C86|beq.b|$1c5e
001C88|move.w|d7, -(a7)
001C8A|jsr|$6da2.l
001C90|addq.w|#$2, a7
001C92|tst.w|d0
001C94|bne.b|$1c5e
001C96|cmpi.w|#$d, d7
001C9A|beq.b|$1ca2
001C9C|cmpi.w|#$f, d7
001CA0|bne.b|$1ca8
001CA2|move.w|$4(a5), d0
001CA6|bra.b|$1cc2
001CA8|cmpi.w|#$11, d7
001CAC|bne.b|$1cb2
001CAE|move.w|$4(a5), d7
001CB2|move.w|d7, d0
001CB4|ext.l|d0
001CB6|lsl.l|#$1, d0
001CB8|movea.l|d0, a0
001CBA|adda.l|#$a7cc, a0
001CC0|move.w|(a0), d0
001CC2|muls.w|-$2(a6), d0
001CC6|movem.l|-$e(a6), d7/a4-a5
001CCC|unlk|a6
001CCE|rts|
001CD0|link.w|a6, #$ffe6
001CD4|movem.l|a3-a5, (a7)
001CD8|movea.l|$8(a6), a5
001CDC|tst.l|$10(a6)
001CE0|beq.w|$1d74
001CE4|movea.l|$10(a6), a0
001CE8|move.w|$4(a0), d0
001CEC|cmpi.w|#$1, d0
001CF0|bne.w|$1d74
001CF4|cmpi.w|#$1, $c(a6)
001CFA|beq.b|$1d30
001CFC|cmpi.w|#$13, $c(a6)
001D02|beq.b|$1d30
001D04|cmpi.w|#$2, $c(a6)
001D0A|beq.b|$1d30
001D0C|cmpi.w|#$4, $c(a6)
001D12|beq.b|$1d1c
001D14|cmpi.w|#$3, $c(a6)
001D1A|bne.b|$1d36
001D1C|cmpi.w|#$66, $d2f8.l
001D24|beq.b|$1d30
001D26|cmpi.w|#$3d, $d2f8.l
001D2E|bne.b|$1d36
001D30|moveq|#$5, d0
001D32|move.w|d0, $c(a6)
001D36|movea.l|$10(a6), a0
001D3A|tst.l|(a0)
001D3C|bne.b|$1d62
001D3E|move.w|$18(a6), d0
001D42|andi.w|#$2, d0
001D46|beq.b|$1d50
001D48|cmpi.w|#$a, $e(a6)
001D4E|bne.b|$1d62
001D50|movea.w|$e(a6), a0
001D54|adda.l|#$aba8, a0
001D5A|move.b|(a0), d0
001D5C|ext.w|d0
001D5E|move.w|d0, $e(a6)
001D62|tst.b|$10(a5)
001D66|ble.b|$1d74
001D68|move.l|a5, -(a7)
001D6A|jsr|$1326.l
001D70|addq.w|#$4, a7
001D72|movea.l|d0, a5
001D74|cmpi.w|#$b, $c(a6)
001D7A|beq.b|$1da8
001D7C|cmpi.w|#$c, $e(a6)
001D82|bne.b|$1da8
001D84|move.l|$10(a6), -(a7)
001D88|jsr|$2382.l
001D8E|addq.w|#$4, a7
001D90|tst.w|d0
001D92|bne.b|$1da8
001D94|move.l|#$abbc, -(a7)
001D9A|jsr|$7b36.l
001DA0|addq.w|#$4, a7
001DA2|moveq|#$5, d0
001DA4|move.w|d0, $e(a6)
001DA8|clr.w|-$6(a6)
001DAC|clr.w|d0
001DAE|move.w|d0, -$4(a6)
001DB2|move.w|d0, -$2(a6)
001DB6|movea.l|$10(a6), a4
001DBA|move.l|a4, d0
001DBC|beq.w|$1e5a
001DC0|move.w|$4(a4), d0
001DC4|cmpi.w|#$2, d0
001DC8|bhi.w|$1e54
001DCC|lsl.w|#$2, d0
001DCE|movea.w|d0, a0
001DD0|adda.l|#$a2ae, a0
001DD6|movea.l|(a0), a0
001DD8|jmp|(a0)
001DDA|bra.b|$1e54
001DDC|tst.w|-$4(a6)
001DE0|beq.b|$1df0
001DE2|move.l|#$abd7, -(a7)
001DE8|jsr|$7b36.l
001DEE|addq.w|#$4, a7
001DF0|movea.l|(a4), a3
001DF2|move.l|a3, d0
001DF4|beq.b|$1e12
001DF6|cmpi.w|#$2, $4(a3)
001DFC|bne.b|$1e12
001DFE|tst.w|$6(a3)
001E02|bne.b|$1e12
001E04|move.l|#$abf7, -(a7)
001E0A|jsr|$7b36.l
001E10|addq.w|#$4, a7
001E12|moveq|#$1, d0
001E14|move.w|d0, -$2(a6)
001E18|clr.w|-$4(a6)
001E1C|bra.b|$1e54
001E1E|tst.w|-$4(a6)
001E22|beq.b|$1e2c
001E24|move.l|#$ac16, -(a7)
001E2A|bra.b|$1e38
001E2C|tst.w|-$2(a6)
001E30|beq.b|$1e40
001E32|move.l|#$ac38, -(a7)
001E38|jsr|$7b36.l
001E3E|addq.w|#$4, a7
001E40|clr.w|-$2(a6)
001E44|moveq|#$1, d0
001E46|move.w|d0, -$4(a6)
001E4A|bra.b|$1e54
001E4C|clr.w|-$4(a6)
001E50|clr.w|-$2(a6)
001E54|movea.l|(a4), a4
001E56|bra.w|$1dba
001E5A|tst.w|-$4(a6)
001E5E|beq.b|$1e76
001E60|move.w|$e(a6), -(a7)
001E64|jsr|$22da.l
001E6A|addq.w|#$2, a7
001E6C|tst.w|d0
001E6E|beq.b|$1e76
001E70|jsr|$250a.l
001E76|move.b|$5(a5), d0
001E7A|ext.w|d0
001E7C|move.w|d0, -$a(a6)
001E80|move.b|$4(a5), d0
001E84|ext.w|d0
001E86|move.w|d0, -$8(a6)
001E8A|cmpi.w|#$6, -$8(a6)
001E90|bne.b|$1ef6
001E92|movea.l|$10(a6), a4
001E96|move.l|a4, d0
001E98|bne.b|$1ec8
001E9A|movea.w|$e(a6), a0
001E9E|adda.l|#$aba8, a0
001EA4|move.b|(a0), d0
001EA6|ext.w|d0
001EA8|move.w|d0, $e(a6)
001EAC|move.w|$e(a6), -(a7)
001EB0|jsr|$22da.l
001EB6|addq.w|#$2, a7
001EB8|tst.w|d0
001EBA|beq.w|$2080
001EBE|jsr|$250a.l
001EC4|bra.w|$2080
001EC8|cmpi.w|#$2, $4(a4)
001ECE|bne.b|$1edc
001ED0|clr.w|$4(a4)
001ED4|clr.w|$6(a4)
001ED8|bra.w|$2080
001EDC|tst.w|$4(a4)
001EE0|beq.w|$2080
001EE4|move.l|#$ac5a, -(a7)
001EEA|jsr|$7b36.l
001EF0|addq.w|#$4, a7
001EF2|bra.w|$2080
001EF6|cmpi.w|#$13, $c(a6)
001EFC|beq.b|$1f06
001EFE|cmpi.w|#$14, $c(a6)
001F04|bne.b|$1f22
001F06|pea.l|$1a(a5)
001F0A|move.l|#$ac79, -(a7)
001F10|jsr|$7b36.l
001F16|addq.w|#$8, a7
001F18|moveq|#$1, d0
001F1A|move.w|d0, $c(a6)
001F1E|bra.w|$2080
001F22|cmpi.w|#$1, $c(a6)
001F28|beq.b|$1f32
001F2A|cmpi.w|#$c, $c(a6)
001F30|bne.b|$1f58
001F32|tst.l|$10(a6)
001F36|beq.b|$1f58
001F38|movea.l|$10(a6), a0
001F3C|move.w|$4(a0), d0
001F40|cmpi.w|#$2, d0
001F44|bne.b|$1f58
001F46|movea.l|$10(a6), a0
001F4A|tst.w|$6(a0)
001F4E|bne.b|$1f58
001F50|move.l|#$ac9c, -(a7)
001F56|bra.b|$1eea
001F58|tst.w|-$a(a6)
001F5C|beq.b|$1f7a
001F5E|move.w|-$a(a6), d0
001F62|cmp.w|$e(a6), d0
001F66|beq.b|$1f7a
001F68|move.w|-$8(a6), -(a7)
001F6C|jsr|$235a.l
001F72|addq.w|#$2, a7
001F74|tst.w|d0
001F76|beq.w|$207c
001F7A|cmpi.w|#$7, -$8(a6)
001F80|bne.b|$1fa2
001F82|tst.l|$10(a6)
001F86|beq.w|$207c
001F8A|movea.l|$10(a6), a0
001F8E|move.w|$4(a0), d0
001F92|cmpi.w|#$1, d0
001F96|bne.w|$207c
001F9A|tst.w|$18(a6)
001F9E|bra.w|$207a
001FA2|cmpi.w|#$12, -$8(a6)
001FA8|bne.b|$1fbe
001FAA|cmpi.w|#$12, $c(a6)
001FB0|bne.b|$1fbe
001FB2|move.w|$18(a5), d0
001FB6|cmp.w|$1a(a6), d0
001FBA|bra.w|$207a
001FBE|move.w|-$8(a6), -(a7)
001FC2|jsr|$235a.l
001FC8|addq.w|#$2, a7
001FCA|tst.w|d0
001FCC|beq.b|$2036
001FCE|move.w|$c(a6), -(a7)
001FD2|jsr|$235a.l
001FD8|addq.w|#$2, a7
001FDA|tst.w|d0
001FDC|beq.b|$2036
001FDE|move.l|$1c(a6), d0
001FE2|lsr.l|#$3, d0
001FE4|move.l|d0, -$e(a6)
001FE8|cmpi.l|#$7fff, -$e(a6)
001FF0|bls.b|$2004
001FF2|pea.l|$1a(a5)
001FF6|move.l|#$acc4, -(a7)
001FFC|jsr|$7b36.l
002002|addq.w|#$8, a7
002004|move.b|$12(a5), d1
002008|ext.w|d1
00200A|move.w|$1a(a6), d0
00200E|cmp.w|d1, d0
002010|bne.b|$207c
002012|clr.l|d1
002014|move.w|$18(a5), d1
002018|move.l|-$e(a6), d0
00201C|cmp.l|d1, d0
00201E|bne.b|$207c
002020|move.b|$13(a5), d1
002024|ext.w|d1
002026|ext.l|d1
002028|move.l|$1c(a6), d0
00202C|andi.l|#$7, d0
002032|cmp.l|d1, d0
002034|bra.b|$207a
002036|move.w|-$8(a6), -(a7)
00203A|jsr|$22a6.l
002040|addq.w|#$2, a7
002042|tst.w|d0
002044|beq.b|$2076
002046|move.w|$c(a6), -(a7)
00204A|jsr|$22a6.l
002050|addq.w|#$2, a7
002052|tst.w|d0
002054|beq.b|$2076
002056|cmpi.w|#$5, -$8(a6)
00205C|beq.b|$2066
00205E|cmpi.w|#$5, $c(a6)
002064|bne.b|$207c
002066|cmpi.w|#$5, $c(a6)
00206C|bne.b|$2080
00206E|move.w|-$8(a6), $c(a6)
002074|bra.b|$2080
002076|tst.w|-$8(a6)
00207A|beq.b|$2080
00207C|addq.w|#$1, -$6(a6)
002080|tst.w|-$8(a6)
002084|beq.b|$209c
002086|move.b|$11(a5), d1
00208A|ext.w|d1
00208C|move.w|$18(a6), d0
002090|and.w|d1, d0
002092|cmp.w|$18(a6), d0
002096|beq.b|$209c
002098|addq.w|#$1, -$6(a6)
00209C|move.w|$c(a6), d0
0020A0|move.b|d0, $4(a5)
0020A4|move.w|$e(a6), d0
0020A8|move.b|d0, $5(a5)
0020AC|move.l|$6(a5), -(a7)
0020B0|jsr|$52d4.l
0020B6|addq.w|#$4, a7
0020B8|move.l|$10(a6), $6(a5)
0020BE|move.w|$a866.l, $16(a5)
0020C6|move.w|$18(a6), d0
0020CA|or.b|d0, $11(a5)
0020CE|move.w|$18(a6), d0
0020D2|andi.w|#$2, d0
0020D6|beq.b|$2110
0020D8|move.w|$c(a6), -(a7)
0020DC|jsr|$22a6.l
0020E2|addq.w|#$2, a7
0020E4|tst.w|d0
0020E6|beq.b|$20fc
0020E8|tst.l|$10(a6)
0020EC|beq.b|$20fc
0020EE|movea.l|$10(a6), a0
0020F2|move.w|$4(a0), d0
0020F6|cmpi.w|#$1, d0
0020FA|beq.b|$210a
0020FC|move.l|#$ace3, -(a7)
002102|jsr|$7b36.l
002108|addq.w|#$4, a7
00210A|moveq|#$8, d0
00210C|move.b|d0, $14(a5)
002110|move.w|-$8(a6), -(a7)
002114|jsr|$22f8.l
00211A|addq.w|#$2, a7
00211C|tst.w|d0
00211E|bne.b|$2138
002120|cmpi.w|#$d, -$a(a6)
002126|beq.b|$2138
002128|cmpi.w|#$f, -$a(a6)
00212E|beq.b|$2138
002130|cmpi.w|#$11, -$a(a6)
002136|bne.b|$2148
002138|move.l|$a(a5), -(a7)
00213C|jsr|$227e.l
002142|addq.w|#$4, a7
002144|clr.l|$a(a5)
002148|move.w|$c(a6), -(a7)
00214C|jsr|$22f8.l
002152|addq.w|#$2, a7
002154|tst.w|d0
002156|bne.b|$2160
002158|cmpi.w|#$b, $e(a6)
00215E|ble.b|$2194
002160|move.l|$14(a6), $a(a5)
002166|move.w|$c(a6), -(a7)
00216A|jsr|$22f8.l
002170|addq.w|#$2, a7
002172|tst.w|d0
002174|bne.b|$218e
002176|cmpi.w|#$d, $e(a6)
00217C|beq.b|$218e
00217E|cmpi.w|#$f, $e(a6)
002184|beq.b|$218e
002186|cmpi.w|#$11, $e(a6)
00218C|bne.b|$2194
00218E|movea.l|$14(a6), a0
002192|addq.w|#$1, (a0)
002194|move.w|$c(a6), -(a7)
002198|jsr|$22f8.l
00219E|addq.w|#$2, a7
0021A0|tst.w|d0
0021A2|beq.b|$21ae
0021A4|move.l|a5, -(a7)
0021A6|jsr|$2210.l
0021AC|addq.w|#$4, a7
0021AE|cmpi.w|#$12, $c(a6)
0021B4|bne.b|$21bc
0021B6|move.w|$1a(a6), $18(a5)
0021BC|move.w|$c(a6), -(a7)
0021C0|jsr|$235a.l
0021C6|addq.w|#$2, a7
0021C8|tst.w|d0
0021CA|beq.b|$21ec
0021CC|move.w|$1a(a6), d0
0021D0|move.b|d0, $12(a5)
0021D4|move.l|$1c(a6), d0
0021D8|lsr.l|#$3, d0
0021DA|move.w|d0, $18(a5)
0021DE|move.l|$1c(a6), d0
0021E2|andi.l|#$7, d0
0021E8|move.b|d0, $13(a5)
0021EC|tst.w|-$6(a6)
0021F0|beq.b|$2204
0021F2|pea.l|$1a(a5)
0021F6|move.l|#$ad02, -(a7)
0021FC|jsr|$7b36.l
002202|addq.w|#$8, a7
002204|move.l|a5, d0
002206|movem.l|-$1a(a6), a3-a5
00220C|unlk|a6
00220E|rts|
002210|link.w|a6, #$fff0
002214|movem.l|d6-d7/a4-a5, (a7)
002218|movea.l|$8(a6), a5
00221C|clr.w|d6
00221E|cmpi.w|#$40, d6
002222|bge.b|$2274
002224|move.w|d6, d1
002226|ext.l|d1
002228|lsl.l|#$2, d1
00222A|movea.l|d1, a0
00222C|adda.l|#$be5e, a0
002232|move.l|(a0), d0
002234|movea.l|d0, a4
002236|move.l|a4, d0
002238|beq.b|$2270
00223A|move.b|$5(a4), d0
00223E|ext.w|d0
002240|move.w|d0, d7
002242|cmpi.w|#$e, d7
002246|beq.b|$2254
002248|cmpi.w|#$10, d7
00224C|beq.b|$2254
00224E|cmpi.w|#$12, d7
002252|bne.b|$226c
002254|move.l|$a(a4), d0
002258|cmp.l|a5, d0
00225A|bne.b|$226c
00225C|subq.b|#$1, $5(a4)
002260|move.l|$a(a5), $a(a4)
002266|movea.l|$a(a5), a0
00226A|addq.w|#$1, (a0)
00226C|movea.l|(a4), a4
00226E|bra.b|$2236
002270|addq.w|#$1, d6
002272|bra.b|$221e
002274|movem.l|-$10(a6), d6-d7/a4-a5
00227A|unlk|a6
00227C|rts|
00227E|link.w|a6, #$fffc
002282|movem.l|a5, (a7)
002286|movea.l|$8(a6), a5
00228A|move.l|a5, d0
00228C|beq.b|$229c
00228E|subq.w|#$1, (a5)
002290|bne.b|$229c
002292|move.l|a5, -(a7)
002294|jsr|$7f62.l
00229A|addq.w|#$4, a7
00229C|movem.l|-$4(a6), a5
0022A2|unlk|a6
0022A4|rts|
0022A6|link.w|a6, #$fffc
0022AA|movem.l|d7, (a7)
0022AE|move.w|$8(a6), d7
0022B2|cmpi.w|#$4, d7
0022B6|beq.b|$22ca
0022B8|cmpi.w|#$5, d7
0022BC|beq.b|$22ca
0022BE|cmpi.w|#$3, d7
0022C2|beq.b|$22ca
0022C4|cmpi.w|#$2, d7
0022C8|bne.b|$22ce
0022CA|moveq|#$1, d0
0022CC|bra.b|$22d0
0022CE|clr.w|d0
0022D0|movem.l|-$4(a6), d7
0022D6|unlk|a6
0022D8|rts|
0022DA|link.w|a6, #$0
0022DE|cmpi.w|#$d, $8(a6)
0022E4|blt.b|$22f2
0022E6|cmpi.w|#$10, $8(a6)
0022EC|bgt.b|$22f2
0022EE|moveq|#$1, d0
0022F0|bra.b|$22f4
0022F2|clr.w|d0
0022F4|unlk|a6
0022F6|rts|
0022F8|link.w|a6, #$fffc
0022FC|movem.l|d7, (a7)
002300|move.w|$8(a6), d7
002304|cmpi.w|#$d, d7
002308|beq.b|$2316
00230A|cmpi.w|#$e, d7
00230E|beq.b|$2316
002310|cmpi.w|#$f, d7
002314|bne.b|$231a
002316|moveq|#$1, d0
002318|bra.b|$231c
00231A|clr.w|d0
00231C|movem.l|-$4(a6), d7
002322|unlk|a6
002324|rts|
002326|link.w|a6, #$fffc
00232A|movem.l|d7, (a7)
00232E|move.w|$8(a6), d7
002332|cmpi.w|#$d, d7
002336|beq.b|$234a
002338|cmpi.w|#$e, d7
00233C|beq.b|$234a
00233E|cmpi.w|#$f, d7
002342|beq.b|$234a
002344|cmpi.w|#$b, d7
002348|bne.b|$234e
00234A|moveq|#$1, d0
00234C|bra.b|$2350
00234E|clr.w|d0
002350|movem.l|-$4(a6), d7
002356|unlk|a6
002358|rts|
00235A|link.w|a6, #$fffc
00235E|movem.l|d7, (a7)
002362|move.w|$8(a6), d7
002366|cmpi.w|#$10, d7
00236A|beq.b|$2372
00236C|cmpi.w|#$11, d7
002370|bne.b|$2376
002372|moveq|#$1, d0
002374|bra.b|$2378
002376|clr.w|d0
002378|movem.l|-$4(a6), d7
00237E|unlk|a6
002380|rts|
002382|link.w|a6, #$fff8
002386|movem.l|d7/a5, (a7)
00238A|movea.l|$8(a6), a5
00238E|clr.w|d7
002390|move.l|a5, d0
002392|beq.b|$23a8
002394|cmpi.w|#$1, $4(a5)
00239A|bne.b|$23a0
00239C|moveq|#$1, d0
00239E|bra.b|$23a2
0023A0|clr.w|d0
0023A2|move.w|d0, d7
0023A4|movea.l|(a5), a5
0023A6|bra.b|$2390
0023A8|move.w|d7, d0
0023AA|movem.l|-$8(a6), d7/a5
0023B0|unlk|a6
0023B2|rts|
0023B4|link.w|a6, #$fffc
0023B8|movem.l|a5, (a7)
0023BC|move.w|$8(a6), -(a7)
0023C0|jsr|$7f4a.l
0023C6|addq.w|#$2, a7
0023C8|movea.l|d0, a5
0023CA|move.l|a5, d0
0023CC|bne.b|$23dc
0023CE|move.l|#$aee8, -(a7)
0023D4|jsr|$7d2c.l
0023DA|addq.w|#$4, a7
0023DC|move.l|a5, d0
0023DE|movem.l|-$4(a6), a5
0023E4|unlk|a6
0023E6|rts|
0023E8|link.w|a6, #$fffc
0023EC|movem.l|a5, (a7)
0023F0|move.w|$d2f8.l, d0
0023F6|cmp.w|$8(a6), d0
0023FA|bne.b|$2406
0023FC|jsr|$5a80.l
002402|bra.w|$249a
002406|cmpi.w|#$6f, $d2f8.l
00240E|bne.b|$2420
002410|move.l|#$aeec, -(a7)
002416|jsr|$7b36.l
00241C|addq.w|#$4, a7
00241E|bra.b|$249a
002420|movea.l|#$aef8, a5
002426|move.w|$8(a6), d0
00242A|movea.l|#$a2ba, a0
002430|move.w|#$9, d1
002434|bra.b|$2438
002436|addq.w|#$4, a0
002438|cmp.w|(a0)+, d0
00243A|dbeq|d1, $2436
00243E|movea.l|(a0), a0
002440|jmp|(a0)
002442|bra.b|$248a
002444|movea.l|#$af04, a5
00244A|bra.b|$248a
00244C|movea.l|#$af06, a5
002452|bra.b|$248a
002454|movea.l|#$af0c, a5
00245A|bra.b|$248a
00245C|movea.l|#$af0e, a5
002462|bra.b|$248a
002464|movea.l|#$af10, a5
00246A|bra.b|$248a
00246C|movea.l|#$af12, a5
002472|bra.b|$248a
002474|movea.l|#$af14, a5
00247A|bra.b|$248a
00247C|movea.l|#$af16, a5
002482|bra.b|$248a
002484|movea.l|#$af18, a5
00248A|move.l|a5, -(a7)
00248C|move.l|#$af1a, -(a7)
002492|jsr|$7b36.l
002498|addq.w|#$8, a7
00249A|movem.l|-$4(a6), a5
0024A0|unlk|a6
0024A2|rts|
0024A4|link.w|a6, #$0
0024A8|moveq|#$2, d0
0024AA|move.w|d0, -(a7)
0024AC|jsr|$79b0.l
0024B2|addq.w|#$2, a7
0024B4|move.w|$8(a6), -(a7)
0024B8|jsr|$7a1a.l
0024BE|addq.w|#$2, a7
0024C0|unlk|a6
0024C2|rts|
0024C4|link.w|a6, #$0
0024C8|moveq|#$b, d0
0024CA|move.w|d0, -(a7)
0024CC|jsr|$79b0.l
0024D2|addq.w|#$2, a7
0024D4|move.w|$8(a6), -(a7)
0024D8|jsr|$7a1a.l
0024DE|addq.w|#$2, a7
0024E0|unlk|a6
0024E2|rts|
0024E4|link.w|a6, #$fffc
0024E8|movem.l|d7, (a7)
0024EC|jsr|$7a7a.l
0024F2|move.w|d0, d7
0024F4|move.w|d7, -(a7)
0024F6|jsr|$24a4.l
0024FC|addq.w|#$2, a7
0024FE|move.w|d7, d0
002500|movem.l|-$4(a6), d7
002506|unlk|a6
002508|rts|
00250A|link.w|a6, #$0
00250E|move.b|$bdc6.l, d0
002514|ext.w|d0
002516|andi.w|#$20, d0
00251A|beq.b|$252a
00251C|move.l|#$af27, -(a7)
002522|jsr|$7b7c.l
002528|addq.w|#$4, a7
00252A|unlk|a6
00252C|rts|
00252E|link.w|a6, #$0
002532|moveq|#$d, d0
002534|move.w|d0, -(a7)
002536|jsr|$79b0.l
00253C|addq.w|#$2, a7
00253E|move.w|$a866.l, -(a7)
002544|jsr|$7a1a.l
00254A|addq.w|#$2, a7
00254C|clr.l|-(a7)
00254E|clr.w|-(a7)
002550|jsr|$256c.l
002556|addq.w|#$2, a7
002558|move.l|d0, -(a7)
00255A|moveq|#$46, d0
00255C|move.w|d0, -(a7)
00255E|jsr|$30cc.l
002564|lea.l|$a(a7), a7
002568|unlk|a6
00256A|rts|
00256C|link.w|a6, #$ffdc
002570|movem.l|a3-a5, (a7)
002574|clr.w|-$18(a6)
002578|move.w|$8(a6), d0
00257C|andi.w|#$80, d0
002580|beq.b|$258c
002582|addq.w|#$1, -$18(a6)
002586|andi.w|#$ff7f, $8(a6)
00258C|jsr|$2a92.l
002592|movea.l|d0, a5
002594|move.w|$d2f8.l, d0
00259A|movea.l|#$a2f6, a0
0025A0|move.w|#$6, d1
0025A4|bra.b|$25a8
0025A6|addq.w|#$4, a0
0025A8|cmp.w|(a0)+, d0
0025AA|dbeq|d1, $25a6
0025AE|movea.l|(a0), a0
0025B0|jmp|(a0)
0025B2|bra.b|$2594
0025B4|jsr|$5a80.l
0025BA|suba.l|a4, a4
0025BC|cmpi.w|#$6f, $d2f8.l
0025C4|beq.b|$25d4
0025C6|move.w|#$80, -(a7)
0025CA|jsr|$256c.l
0025D0|addq.w|#$2, a7
0025D2|movea.l|d0, a4
0025D4|moveq|#$6f, d0
0025D6|move.w|d0, -(a7)
0025D8|jsr|$23e8.l
0025DE|addq.w|#$2, a7
0025E0|move.l|a4, -(a7)
0025E2|move.l|a5, -(a7)
0025E4|moveq|#$3e, d0
0025E6|move.w|d0, -(a7)
0025E8|jsr|$30cc.l
0025EE|lea.l|$a(a7), a7
0025F2|bra.b|$2592
0025F4|jsr|$5a80.l
0025FA|clr.w|-(a7)
0025FC|jsr|$256c.l
002602|addq.w|#$2, a7
002604|move.l|d0, -(a7)
002606|move.l|a5, -(a7)
002608|moveq|#$14, d0
00260A|move.w|d0, -(a7)
00260C|jsr|$30cc.l
002612|lea.l|$a(a7), a7
002616|movea.l|d0, a5
002618|move.l|$8(a5), -(a7)
00261C|move.l|$4(a5), -(a7)
002620|move.w|$2(a5), -(a7)
002624|move.l|a5, -(a7)
002626|jsr|$3d74.l
00262C|lea.l|$e(a7), a7
002630|clr.l|-(a7)
002632|move.l|a5, -(a7)
002634|moveq|#$32, d0
002636|move.w|d0, -(a7)
002638|jsr|$30cc.l
00263E|lea.l|$a(a7), a7
002642|movea.l|d0, a5
002644|moveq|#$6d, d0
002646|move.w|d0, -(a7)
002648|jsr|$23e8.l
00264E|addq.w|#$2, a7
002650|bra.w|$2594
002654|clr.l|-(a7)
002656|move.l|a5, -(a7)
002658|cmpi.w|#$64, $d2f8.l
002660|bne.b|$2666
002662|moveq|#$33, d0
002664|bra.b|$2668
002666|moveq|#$46, d0
002668|move.w|d0, -(a7)
00266A|jsr|$30cc.l
002670|lea.l|$a(a7), a7
002674|movea.l|d0, a5
002676|jsr|$5a80.l
00267C|cmpi.w|#$70, d0
002680|beq.b|$2694
002682|move.l|#$afb2, -(a7)
002688|jsr|$7b36.l
00268E|addq.w|#$4, a7
002690|bra.w|$2594
002694|move.l|a5, -(a7)
002696|jsr|$3f2a.l
00269C|addq.w|#$4, a7
00269E|move.w|d0, -(a7)
0026A0|moveq|#$7, d0
0026A2|move.w|d0, -(a7)
0026A4|jsr|$3f76.l
0026AA|addq.w|#$4, a7
0026AC|tst.w|d0
0026AE|bne.b|$26d6
0026B0|cmpi.w|#$64, $d2f8.l
0026B8|bne.b|$26c2
0026BA|move.l|#$afde, -(a7)
0026C0|bra.b|$26c8
0026C2|move.l|#$afe0, -(a7)
0026C8|move.l|#$afc1, -(a7)
0026CE|jsr|$7b36.l
0026D4|addq.w|#$8, a7
0026D6|move.l|a5, -(a7)
0026D8|jsr|$117c.l
0026DE|addq.w|#$4, a7
0026E0|movea.l|d0, a3
0026E2|move.l|a3, d0
0026E4|beq.b|$26fe
0026E6|move.b|$4(a3), d0
0026EA|ext.w|d0
0026EC|move.w|d0, -$e(a6)
0026F0|cmpi.w|#$10, d0
0026F4|beq.b|$2722
0026F6|cmpi.w|#$11, -$e(a6)
0026FC|beq.b|$2722
0026FE|move.l|#$bd3e, -(a7)
002704|move.l|#$afe3, -(a7)
00270A|jsr|$7b36.l
002710|addq.w|#$8, a7
002712|moveq|#$3, d0
002714|move.w|d0, -(a7)
002716|jsr|$12e0.l
00271C|addq.w|#$2, a7
00271E|movea.l|d0, a3
002720|bra.b|$273c
002722|move.b|$bdc6.l, d0
002728|ext.w|d0
00272A|andi.w|#$10, d0
00272E|beq.b|$273c
002730|move.l|a3, -(a7)
002732|move.l|a5, -(a7)
002734|jsr|$2990.l
00273A|addq.w|#$8, a7
00273C|jsr|$5a80.l
002742|moveq|#$14, d0
002744|move.w|d0, -(a7)
002746|jsr|$3fc4.l
00274C|addq.w|#$2, a7
00274E|move.l|d0, -$8(a6)
002752|movea.l|-$8(a6), a0
002756|moveq|#$14, d0
002758|move.w|d0, (a0)
00275A|movea.l|-$8(a6), a0
00275E|move.l|a5, $c(a0)
002762|move.w|$18(a3), -(a7)
002766|jsr|$3c22.l
00276C|addq.w|#$2, a7
00276E|movea.l|-$8(a6), a0
002772|move.l|d0, $10(a0)
002776|movea.l|-$8(a6), a5
00277A|clr.w|-$16(a6)
00277E|move.l|$6(a3), -$4(a6)
002784|tst.l|-$4(a6)
002788|beq.b|$27b0
00278A|movea.l|-$4(a6), a0
00278E|move.w|$4(a0), d0
002792|cmpi.w|#$2, d0
002796|bne.b|$27b0
002798|addq.w|#$1, -$16(a6)
00279C|movea.l|-$4(a6), a0
0027A0|move.w|$6(a0), -(a7)
0027A4|moveq|#$3, d0
0027A6|move.w|d0, -(a7)
0027A8|movea.l|-$4(a6), a0
0027AC|move.l|(a0), -(a7)
0027AE|bra.b|$27b8
0027B0|clr.w|-(a7)
0027B2|clr.w|-(a7)
0027B4|move.l|-$4(a6), -(a7)
0027B8|jsr|$3f92.l
0027BE|addq.w|#$8, a7
0027C0|move.l|d0, -$4(a6)
0027C4|move.l|$a(a3), -(a7)
0027C8|move.l|-$4(a6), -(a7)
0027CC|move.b|$5(a3), d0
0027D0|ext.w|d0
0027D2|move.w|d0, -(a7)
0027D4|move.l|a5, -(a7)
0027D6|jsr|$3d74.l
0027DC|lea.l|$e(a7), a7
0027E0|tst.w|-$16(a6)
0027E4|bne.b|$27fa
0027E6|clr.l|-(a7)
0027E8|move.l|a5, -(a7)
0027EA|moveq|#$32, d0
0027EC|move.w|d0, -(a7)
0027EE|jsr|$30cc.l
0027F4|lea.l|$a(a7), a7
0027F8|movea.l|d0, a5
0027FA|tst.b|$12(a3)
0027FE|beq.w|$2594
002802|moveq|#$14, d0
002804|move.w|d0, -(a7)
002806|jsr|$3fc4.l
00280C|addq.w|#$2, a7
00280E|move.l|d0, -$c(a6)
002812|movea.l|-$c(a6), a0
002816|moveq|#$43, d0
002818|move.w|d0, (a0)
00281A|movea.l|-$c(a6), a0
00281E|move.w|$2(a5), $2(a0)
002824|movea.l|-$c(a6), a0
002828|move.l|a5, $c(a0)
00282C|movea.l|-$c(a6), a0
002830|move.b|$12(a3), $10(a0)
002836|movea.l|-$c(a6), a0
00283A|move.b|$13(a3), $11(a0)
002840|movea.l|-$c(a6), a5
002844|bra.w|$2594
002848|move.w|$d2f8.l, d0
00284E|addq.w|#$2, d0
002850|move.w|d0, -$12(a6)
002854|jsr|$5a80.l
00285A|moveq|#$1, d0
00285C|move.w|d0, -(a7)
00285E|jsr|$3c22.l
002864|addq.w|#$2, a7
002866|move.l|d0, -(a7)
002868|move.l|a5, -(a7)
00286A|move.w|-$12(a6), -(a7)
00286E|bra.w|$25e8
002872|cmpi.w|#$3d, $d2f8.l
00287A|bne.b|$288c
00287C|tst.w|$bdcc.l
002882|beq.b|$288c
002884|tst.w|-$18(a6)
002888|beq.w|$2984
00288C|cmpi.w|#$38, $d2f8.l
002894|beq.w|$2984
002898|cmpi.w|#$14, $d2f8.l
0028A0|blt.w|$2984
0028A4|cmpi.w|#$50, $d2f8.l
0028AC|bge.w|$2984
0028B0|move.w|$d2f8.l, d1
0028B6|subi.w|#$14, d1
0028BA|ext.l|d1
0028BC|lsl.l|#$1, d1
0028BE|movea.l|d1, a0
0028C0|adda.l|#$ad26, a0
0028C6|move.w|(a0), d0
0028C8|move.w|d0, -$10(a6)
0028CC|move.w|-$10(a6), d0
0028D0|andi.w|#$1f, d0
0028D4|move.w|d0, -$14(a6)
0028D8|beq.w|$2984
0028DC|move.w|-$14(a6), d0
0028E0|cmp.w|$8(a6), d0
0028E4|blt.w|$2984
0028E8|move.w|-$10(a6), d0
0028EC|andi.w|#$40, d0
0028F0|bne.b|$28fe
0028F2|move.w|-$14(a6), d0
0028F6|cmp.w|$8(a6), d0
0028FA|beq.w|$2984
0028FE|move.w|$d2f8.l, d0
002904|move.w|d0, -$12(a6)
002908|cmpi.w|#$37, d0
00290C|bne.b|$295c
00290E|jsr|$5a80.l
002914|clr.w|-(a7)
002916|jsr|$256c.l
00291C|addq.w|#$2, a7
00291E|movea.l|d0, a4
002920|moveq|#$38, d0
002922|move.w|d0, -(a7)
002924|jsr|$23e8.l
00292A|addq.w|#$2, a7
00292C|subq.w|#$1, -$14(a6)
002930|move.w|-$14(a6), d0
002934|move.w|d0, -(a7)
002936|jsr|$256c.l
00293C|addq.w|#$2, a7
00293E|move.l|d0, -(a7)
002940|move.l|a4, -(a7)
002942|moveq|#$38, d0
002944|move.w|d0, -(a7)
002946|jsr|$30cc.l
00294C|lea.l|$a(a7), a7
002950|movea.l|d0, a4
002952|move.l|a4, -(a7)
002954|move.l|a5, -(a7)
002956|moveq|#$37, d0
002958|bra.w|$25e6
00295C|cmpi.w|#$3d, -$12(a6)
002962|bne.b|$2970
002964|tst.w|-$18(a6)
002968|beq.b|$2970
00296A|moveq|#$48, d0
00296C|move.w|d0, -$12(a6)
002970|jsr|$5a80.l
002976|move.w|-$14(a6), -(a7)
00297A|jsr|$256c.l
002980|bra.w|$2864
002984|move.l|a5, d0
002986|movem.l|-$24(a6), a3-a5
00298C|unlk|a6
00298E|rts|
002990|link.w|a6, #$ffee
002994|movem.l|d7/a4-a5, (a7)
002998|movea.l|$8(a6), a0
00299C|move.w|$2(a0), d0
0029A0|move.w|d0, d7
0029A2|movea.l|$8(a6), a0
0029A6|tst.l|$4(a0)
0029AA|beq.b|$29c6
0029AC|movea.l|$8(a6), a1
0029B0|movea.l|$4(a1), a0
0029B4|tst.w|$4(a0)
0029B8|bne.b|$29c6
0029BA|cmpi.w|#$d, d7
0029BE|blt.b|$29c6
0029C0|cmpi.w|#$10, d7
0029C4|ble.b|$29d8
0029C6|move.l|#$affe, -(a7)
0029CC|jsr|$7b7c.l
0029D2|addq.w|#$4, a7
0029D4|bra.w|$2a88
0029D8|cmpi.w|#$d, d7
0029DC|beq.b|$29e6
0029DE|cmpi.w|#$f, d7
0029E2|bne.w|$2a88
0029E6|movea.l|$c(a6), a0
0029EA|move.b|$11(a0), d0
0029EE|ext.w|d0
0029F0|andi.w|#$8, d0
0029F4|beq.w|$2a88
0029F8|movea.l|$8(a6), a0
0029FC|move.l|$8(a0), d0
002A00|movea.l|d0, a5
002A02|move.l|a5, d0
002A04|beq.w|$2a88
002A08|clr.w|-$6(a6)
002A0C|move.w|-$6(a6), d0
002A10|cmp.w|$2(a5), d0
002A14|bge.b|$2a32
002A16|move.w|-$6(a6), d0
002A1A|ext.l|d0
002A1C|lsl.l|#$2, d0
002A1E|movea.l|d0, a0
002A20|adda.l|a5, a0
002A22|move.l|$6(a0), d0
002A26|cmp.l|$c(a6), d0
002A2A|beq.b|$2a32
002A2C|addq.w|#$1, -$6(a6)
002A30|bra.b|$2a0c
002A32|move.w|-$6(a6), d0
002A36|cmp.w|$2(a5), d0
002A3A|blt.b|$2a88
002A3C|move.l|a5, -(a7)
002A3E|jsr|$1282.l
002A44|addq.w|#$4, a7
002A46|movea.l|d0, a4
002A48|move.l|a4, d0
002A4A|beq.b|$2a88
002A4C|move.l|#$af52, -$4(a6)
002A54|cmpi.b|#$e, $4(a4)
002A5A|bne.b|$2a64
002A5C|move.l|#$af7e, -$4(a6)
002A64|move.l|$c(a6), d0
002A68|move.l|d0, -(a7)
002A6A|move.w|#$1a, d0
002A6E|ext.l|d0
002A70|add.l|d0, (a7)
002A72|move.l|(a7)+, d0
002A74|move.l|d0, -(a7)
002A76|pea.l|$1a(a4)
002A7A|move.l|-$4(a6), -(a7)
002A7E|jsr|$7b7c.l
002A84|lea.l|$c(a7), a7
002A88|movem.l|-$12(a6), d7/a4-a5
002A8E|unlk|a6
002A90|rts|
002A92|link.w|a6, #$ffe8
002A96|movem.l|d7/a4-a5, (a7)
002A9A|move.w|$d2f8.l, d0
002AA0|movea.l|#$a320, a0
002AA6|move.w|#$e, d1
002AAA|bra.b|$2aae
002AAC|addq.w|#$4, a0
002AAE|cmp.w|(a0)+, d0
002AB0|dbeq|d1, $2aac
002AB4|movea.l|(a0), a0
002AB6|jmp|(a0)
002AB8|move.l|a5, d0
002ABA|bra.w|$2e56
002ABE|move.w|$be4e.l, -(a7)
002AC4|jsr|$3c22.l
002ACA|addq.w|#$2, a7
002ACC|movea.l|d0, a5
002ACE|jsr|$5a80.l
002AD4|bra.b|$2ab8
002AD6|moveq|#$14, d0
002AD8|move.w|d0, -(a7)
002ADA|jsr|$3fc4.l
002AE0|addq.w|#$2, a7
002AE2|movea.l|d0, a5
002AE4|moveq|#$2, d0
002AE6|move.w|d0, (a5)
002AE8|moveq|#$8, d0
002AEA|move.w|d0, $2(a5)
002AEE|move.l|$be50.l, $c(a5)
002AF6|bra.b|$2ace
002AF8|moveq|#$14, d0
002AFA|move.w|d0, -(a7)
002AFC|jsr|$3fc4.l
002B02|addq.w|#$2, a7
002B04|movea.l|d0, a5
002B06|moveq|#$3, d0
002B08|move.w|d0, (a5)
002B0A|moveq|#$b, d0
002B0C|move.w|d0, $2(a5)
002B10|moveq|#$8, d0
002B12|move.w|d0, -(a7)
002B14|move.l|#$be54, -(a7)
002B1A|pea.l|$c(a5)
002B1E|jsr|$14e4.l
002B24|lea.l|$a(a7), a7
002B28|bra.b|$2ace
002B2A|jsr|$3c54.l
002B30|bra.b|$2acc
002B32|clr.w|-(a7)
002B34|jsr|$1026.l
002B3A|addq.w|#$2, a7
002B3C|movea.l|d0, a4
002B3E|move.l|a4, d0
002B40|bne.b|$2bb6
002B42|moveq|#$28, d0
002B44|move.w|d0, -(a7)
002B46|jsr|$5fba.l
002B4C|addq.w|#$2, a7
002B4E|tst.w|d0
002B50|beq.b|$2b92
002B52|clr.w|-(a7)
002B54|clr.w|-(a7)
002B56|jsr|$1084.l
002B5C|addq.w|#$4, a7
002B5E|movea.l|d0, a4
002B60|clr.w|-(a7)
002B62|moveq|#$1, d0
002B64|move.w|d0, -(a7)
002B66|clr.l|-(a7)
002B68|jsr|$528c.l
002B6E|addq.w|#$8, a7
002B70|move.l|d0, -$8(a6)
002B74|clr.w|-(a7)
002B76|clr.l|-(a7)
002B78|move.l|-$8(a6), -(a7)
002B7C|moveq|#$5, d0
002B7E|move.w|d0, -(a7)
002B80|moveq|#$7, d0
002B82|move.w|d0, -(a7)
002B84|move.l|a4, -(a7)
002B86|jsr|$1cd0.l
002B8C|lea.l|$12(a7), a7
002B90|movea.l|d0, a4
002B92|move.l|a4, d0
002B94|bne.b|$2bb6
002B96|move.l|#$bd3e, -(a7)
002B9C|move.l|#$b027, -(a7)
002BA2|jsr|$7b36.l
002BA8|addq.w|#$8, a7
002BAA|clr.w|-(a7)
002BAC|jsr|$12e0.l
002BB2|addq.w|#$2, a7
002BB4|movea.l|d0, a4
002BB6|move.l|a4, -(a7)
002BB8|jsr|$3b50.l
002BBE|addq.w|#$4, a7
002BC0|bra.w|$2acc
002BC4|jsr|$5a80.l
002BCA|jsr|$2e60.l
002BD0|move.l|d0, -$4(a6)
002BD4|beq.w|$2d16
002BD8|movea.l|-$4(a6), a0
002BDC|move.w|$2(a0), d0
002BE0|cmpi.w|#$a, d0
002BE4|bne.b|$2bfa
002BE6|movea.l|-$4(a6), a0
002BEA|tst.l|$4(a0)
002BEE|bne.b|$2bfa
002BF0|movea.l|-$4(a6), a0
002BF4|moveq|#$b, d0
002BF6|move.w|d0, $2(a0)
002BFA|clr.l|-(a7)
002BFC|moveq|#$7f, d0
002BFE|move.w|d0, -(a7)
002C00|jsr|$256c.l
002C06|addq.w|#$2, a7
002C08|move.l|d0, -(a7)
002C0A|moveq|#$46, d0
002C0C|move.w|d0, -(a7)
002C0E|jsr|$30cc.l
002C14|lea.l|$a(a7), a7
002C18|movea.l|-$4(a6), a0
002C1C|move.l|d0, $c(a0)
002C20|move.l|-$4(a6), -(a7)
002C24|jsr|$3f2a.l
002C2A|addq.w|#$4, a7
002C2C|move.w|d0, -$a(a6)
002C30|movea.l|-$4(a6), a0
002C34|move.l|$c(a0), -(a7)
002C38|jsr|$3f2a.l
002C3E|addq.w|#$4, a7
002C40|move.w|d0, -$c(a6)
002C44|cmpi.w|#$d, -$a(a6)
002C4A|bne.b|$2c5a
002C4C|move.l|#$b046, -(a7)
002C52|jsr|$7b36.l
002C58|addq.w|#$4, a7
002C5A|cmpi.w|#$d, -$c(a6)
002C60|bne.b|$2c70
002C62|move.l|#$b068, -(a7)
002C68|jsr|$7b36.l
002C6E|addq.w|#$4, a7
002C70|cmpi.w|#$7, -$a(a6)
002C76|bne.b|$2c96
002C78|move.w|-$c(a6), -(a7)
002C7C|jsr|$3a40.l
002C82|addq.w|#$2, a7
002C84|tst.w|d0
002C86|beq.b|$2c96
002C88|move.l|#$b087, -(a7)
002C8E|jsr|$7b36.l
002C94|addq.w|#$4, a7
002C96|move.w|-$a(a6), -(a7)
002C9A|jsr|$3a40.l
002CA0|addq.w|#$2, a7
002CA2|tst.w|d0
002CA4|beq.b|$2cbc
002CA6|cmpi.w|#$7, -$c(a6)
002CAC|bne.b|$2cbc
002CAE|move.l|#$b0a5, -(a7)
002CB4|jsr|$7b36.l
002CBA|addq.w|#$4, a7
002CBC|move.w|-$c(a6), -(a7)
002CC0|move.w|-$a(a6), -(a7)
002CC4|jsr|$3f76.l
002CCA|addq.w|#$4, a7
002CCC|tst.w|d0
002CCE|beq.b|$2d0e
002CD0|movea.l|-$4(a6), a0
002CD4|move.l|$c(a0), d0
002CD8|movea.l|d0, a5
002CDA|movea.l|-$4(a6), a0
002CDE|move.l|$8(a0), -(a7)
002CE2|movea.l|-$4(a6), a0
002CE6|move.l|$4(a0), -(a7)
002CEA|movea.l|-$4(a6), a0
002CEE|move.w|$2(a0), -(a7)
002CF2|move.l|a5, -(a7)
002CF4|jsr|$3d74.l
002CFA|lea.l|$e(a7), a7
002CFE|cmpi.w|#$42, (a5)
002D02|bne.w|$2ab8
002D06|moveq|#$41, d0
002D08|move.w|d0, (a5)
002D0A|bra.w|$2ab8
002D0E|movea.l|-$4(a6), a5
002D12|bra.w|$2ab8
002D16|clr.w|-(a7)
002D18|jsr|$256c.l
002D1E|addq.w|#$2, a7
002D20|movea.l|d0, a5
002D22|moveq|#$6f, d0
002D24|move.w|d0, -(a7)
002D26|jsr|$23e8.l
002D2C|addq.w|#$2, a7
002D2E|bra.w|$2ab8
002D32|jsr|$5a80.l
002D38|cmpi.w|#$6e, $d2f8.l
002D40|bne.b|$2d6e
002D42|jsr|$5a80.l
002D48|jsr|$2e60.l
002D4E|movea.l|d0, a5
002D50|move.l|a5, d0
002D52|bne.b|$2d7c
002D54|clr.w|-(a7)
002D56|jsr|$256c.l
002D5C|addq.w|#$2, a7
002D5E|movea.l|d0, a5
002D60|moveq|#$6f, d0
002D62|move.w|d0, -(a7)
002D64|jsr|$23e8.l
002D6A|addq.w|#$2, a7
002D6C|bra.b|$2d7c
002D6E|moveq|#$7f, d0
002D70|move.w|d0, -(a7)
002D72|jsr|$256c.l
002D78|addq.w|#$2, a7
002D7A|movea.l|d0, a5
002D7C|clr.l|-(a7)
002D7E|move.l|a5, -(a7)
002D80|moveq|#$44, d0
002D82|move.w|d0, -(a7)
002D84|jsr|$30cc.l
002D8A|lea.l|$a(a7), a7
002D8E|movea.l|d0, a5
002D90|bra.w|$2ab8
002D94|jsr|$5a80.l
002D9A|clr.w|-(a7)
002D9C|jsr|$3c22.l
002DA2|addq.w|#$2, a7
002DA4|move.l|d0, -(a7)
002DA6|moveq|#$7f, d0
002DA8|move.w|d0, -(a7)
002DAA|jsr|$256c.l
002DB0|addq.w|#$2, a7
002DB2|move.l|d0, -(a7)
002DB4|moveq|#$28, d0
002DB6|bra.b|$2d82
002DB8|move.w|$d2f8.l, d0
002DBE|move.w|d0, d7
002DC0|cmpi.w|#$15, d0
002DC4|bne.b|$2dc8
002DC6|moveq|#$34, d7
002DC8|cmpi.w|#$16, d7
002DCC|bne.b|$2dd0
002DCE|moveq|#$32, d7
002DD0|cmpi.w|#$19, d7
002DD4|bne.b|$2dd8
002DD6|moveq|#$33, d7
002DD8|jsr|$5a80.l
002DDE|clr.l|-(a7)
002DE0|moveq|#$7f, d0
002DE2|move.w|d0, -(a7)
002DE4|jsr|$256c.l
002DEA|addq.w|#$2, a7
002DEC|move.l|d0, -(a7)
002DEE|move.w|d7, -(a7)
002DF0|bra.b|$2d84
002DF2|move.w|$d2f8.l, d7
002DF8|jsr|$5a80.l
002DFE|moveq|#$1, d0
002E00|move.w|d0, -(a7)
002E02|jsr|$3c22.l
002E08|addq.w|#$2, a7
002E0A|move.l|d0, -(a7)
002E0C|bra.b|$2de0
002E0E|move.l|#$b0c3, -(a7)
002E14|jsr|$7b36.l
002E1A|addq.w|#$4, a7
002E1C|cmpi.w|#$ffff, $d2f8.l
002E24|beq.b|$2e4c
002E26|cmpi.w|#$66, $d2f8.l
002E2E|beq.b|$2e4c
002E30|cmpi.w|#$6a, $d2f8.l
002E38|beq.b|$2e4c
002E3A|cmpi.w|#$6b, $d2f8.l
002E42|beq.b|$2e4c
002E44|jsr|$601a.l
002E4A|bra.b|$2e1c
002E4C|clr.w|-(a7)
002E4E|jsr|$3c22.l
002E54|addq.w|#$2, a7
002E56|movem.l|-$18(a6), d7/a4-a5
002E5C|unlk|a6
002E5E|rts|
002E60|link.w|a6, #$ffee
002E64|movem.l|a5, (a7)
002E68|pea.l|-$a(a6)
002E6C|pea.l|-$8(a6)
002E70|pea.l|-$4(a6)
002E74|pea.l|-$e(a6)
002E78|pea.l|-$c(a6)
002E7C|jsr|$4480.l
002E82|lea.l|$14(a7), a7
002E86|tst.w|-$c(a6)
002E8A|bne.b|$2e9e
002E8C|tst.w|-$e(a6)
002E90|bne.b|$2e9e
002E92|tst.w|-$a(a6)
002E96|bne.b|$2e9e
002E98|clr.l|d0
002E9A|bra.w|$2f46
002E9E|tst.w|-$a(a6)
002EA2|bne.b|$2eaa
002EA4|tst.w|-$c(a6)
002EA8|beq.b|$2eb8
002EAA|move.l|#$b0de, -(a7)
002EB0|jsr|$7b36.l
002EB6|addq.w|#$4, a7
002EB8|tst.w|-$e(a6)
002EBC|bne.b|$2ed2
002EBE|move.l|#$b100, -(a7)
002EC4|jsr|$7b36.l
002ECA|addq.w|#$4, a7
002ECC|moveq|#$5, d0
002ECE|move.w|d0, -$e(a6)
002ED2|move.l|-$4(a6), -(a7)
002ED6|jsr|$2f50.l
002EDC|addq.w|#$4, a7
002EDE|move.l|d0, -$4(a6)
002EE2|cmpi.w|#$c, -$e(a6)
002EE8|bne.b|$2f14
002EEA|tst.l|-$4(a6)
002EEE|beq.b|$2f14
002EF0|move.l|-$4(a6), -(a7)
002EF4|jsr|$2382.l
002EFA|addq.w|#$4, a7
002EFC|tst.w|d0
002EFE|bne.b|$2f14
002F00|move.l|#$b116, -(a7)
002F06|jsr|$7b36.l
002F0C|addq.w|#$4, a7
002F0E|moveq|#$5, d0
002F10|move.w|d0, -$e(a6)
002F14|moveq|#$6f, d0
002F16|move.w|d0, -(a7)
002F18|jsr|$23e8.l
002F1E|addq.w|#$2, a7
002F20|moveq|#$14, d0
002F22|move.w|d0, -(a7)
002F24|jsr|$3fc4.l
002F2A|addq.w|#$2, a7
002F2C|movea.l|d0, a5
002F2E|moveq|#$41, d0
002F30|move.w|d0, (a5)
002F32|move.w|-$e(a6), $2(a5)
002F38|move.l|-$4(a6), $4(a5)
002F3E|move.l|-$8(a6), $8(a5)
002F44|move.l|a5, d0
002F46|movem.l|-$12(a6), a5
002F4C|unlk|a6
002F4E|rts|
002F50|link.w|a6, #$fff4
002F54|movem.l|d7/a4-a5, (a7)
002F58|cmpi.w|#$16, $d2f8.l
002F60|bne.b|$2f86
002F62|jsr|$5a80.l
002F68|clr.w|-(a7)
002F6A|clr.w|-(a7)
002F6C|clr.l|-(a7)
002F6E|jsr|$2f50.l
002F74|addq.w|#$4, a7
002F76|move.l|d0, -(a7)
002F78|jsr|$3084.l
002F7E|addq.w|#$8, a7
002F80|movea.l|d0, a5
002F82|bra.w|$304a
002F86|suba.l|a5, a5
002F88|cmpi.w|#$6e, $d2f8.l
002F90|bne.b|$2fd4
002F92|jsr|$5a80.l
002F98|cmpi.w|#$6f, $d2f8.l
002FA0|beq.b|$2fbc
002FA2|clr.l|-(a7)
002FA4|jsr|$2f50.l
002FAA|addq.w|#$4, a7
002FAC|movea.l|d0, a5
002FAE|moveq|#$6f, d0
002FB0|move.w|d0, -(a7)
002FB2|jsr|$23e8.l
002FB8|addq.w|#$2, a7
002FBA|bra.b|$2fd4
002FBC|jsr|$5a80.l
002FC2|clr.w|-(a7)
002FC4|moveq|#$1, d0
002FC6|move.w|d0, -(a7)
002FC8|move.l|a5, -(a7)
002FCA|jsr|$3084.l
002FD0|addq.w|#$8, a7
002FD2|movea.l|d0, a5
002FD4|cmpi.w|#$6e, $d2f8.l
002FDC|bne.b|$2ff2
002FDE|jsr|$5a80.l
002FE4|moveq|#$6f, d0
002FE6|move.w|d0, -(a7)
002FE8|jsr|$23e8.l
002FEE|addq.w|#$2, a7
002FF0|bra.b|$2fc2
002FF2|cmpi.w|#$6c, $d2f8.l
002FFA|bne.b|$304a
002FFC|jsr|$5a80.l
003002|cmpi.w|#$6d, $d2f8.l
00300A|bne.b|$3016
00300C|jsr|$5a80.l
003012|clr.w|d7
003014|bra.b|$3042
003016|movea.l|$bf6c.l, a4
00301C|addq.w|#$1, $bdcc.l
003022|jsr|$53da.l
003028|move.w|d0, d7
00302A|subq.w|#$1, $bdcc.l
003030|move.l|a4, $bf6c.l
003036|moveq|#$6d, d0
003038|move.w|d0, -(a7)
00303A|jsr|$23e8.l
003040|addq.w|#$2, a7
003042|move.w|d7, -(a7)
003044|moveq|#$2, d0
003046|bra.w|$2fc6
00304A|tst.l|$8(a6)
00304E|beq.b|$3078
003050|movea.l|$8(a6), a0
003054|move.w|$6(a0), -(a7)
003058|movea.l|$8(a6), a0
00305C|move.w|$4(a0), -(a7)
003060|move.l|a5, -(a7)
003062|jsr|$3084.l
003068|addq.w|#$8, a7
00306A|movea.l|d0, a5
00306C|movea.l|$8(a6), a0
003070|move.l|(a0), d0
003072|move.l|d0, $8(a6)
003076|bra.b|$304a
003078|move.l|a5, d0
00307A|movem.l|-$c(a6), d7/a4-a5
003080|unlk|a6
003082|rts|
003084|link.w|a6, #$fff8
003088|movem.l|a4-a5, (a7)
00308C|moveq|#$8, d0
00308E|move.w|d0, -(a7)
003090|jsr|$3fc4.l
003096|addq.w|#$2, a7
003098|movea.l|d0, a5
00309A|clr.l|(a5)
00309C|move.w|$c(a6), $4(a5)
0030A2|move.w|$e(a6), $6(a5)
0030A8|movea.l|$8(a6), a4
0030AC|move.l|a4, d0
0030AE|bne.b|$30b4
0030B0|move.l|a5, d0
0030B2|bra.b|$30c2
0030B4|tst.l|(a4)
0030B6|beq.b|$30bc
0030B8|movea.l|(a4), a4
0030BA|bra.b|$30b4
0030BC|move.l|a5, (a4)
0030BE|move.l|$8(a6), d0
0030C2|movem.l|-$8(a6), a4-a5
0030C8|unlk|a6
0030CA|rts|
0030CC|link.w|a6, #$ffd0
0030D0|movem.l|d3, (a7)
0030D4|cmpi.w|#$44, $8(a6)
0030DA|bne.b|$30f6
0030DC|move.l|$a(a6), -(a7)
0030E0|jsr|$6ba0.l
0030E6|addq.w|#$4, a7
0030E8|move.w|d0, -(a7)
0030EA|jsr|$3c22.l
0030F0|addq.w|#$2, a7
0030F2|bra.w|$39d0
0030F6|clr.w|-$22(a6)
0030FA|tst.l|$e(a6)
0030FE|beq.b|$3136
003100|move.l|$e(a6), -(a7)
003104|jsr|$39da.l
00310A|addq.w|#$4, a7
00310C|move.l|$e(a6), -(a7)
003110|jsr|$3eb4.l
003116|addq.w|#$4, a7
003118|move.l|d0, -(a7)
00311A|jsr|$3e60.l
003120|addq.w|#$4, a7
003122|move.l|d0, $e(a6)
003126|move.l|$e(a6), -(a7)
00312A|jsr|$3f2a.l
003130|addq.w|#$4, a7
003132|move.w|d0, -$22(a6)
003136|move.l|$a(a6), -(a7)
00313A|jsr|$39da.l
003140|addq.w|#$4, a7
003142|move.l|$a(a6), -(a7)
003146|jsr|$3eb4.l
00314C|addq.w|#$4, a7
00314E|move.l|d0, $a(a6)
003152|cmpi.w|#$33, $8(a6)
003158|beq.b|$3172
00315A|cmpi.w|#$3e, $8(a6)
003160|beq.b|$3172
003162|move.l|$a(a6), -(a7)
003166|jsr|$3e60.l
00316C|addq.w|#$4, a7
00316E|move.l|d0, $a(a6)
003172|move.l|$a(a6), -(a7)
003176|jsr|$3f2a.l
00317C|addq.w|#$4, a7
00317E|move.w|d0, -$24(a6)
003182|cmpi.w|#$46, $8(a6)
003188|beq.w|$338a
00318C|cmpi.w|#$3d, $8(a6)
003192|beq.b|$319c
003194|cmpi.w|#$c, -$22(a6)
00319A|beq.b|$31b4
00319C|cmpi.w|#$3d, $8(a6)
0031A2|beq.b|$31ce
0031A4|cmpi.w|#$38, $8(a6)
0031AA|beq.b|$31ce
0031AC|cmpi.w|#$c, -$24(a6)
0031B2|bne.b|$31ce
0031B4|move.l|#$b137, -(a7)
0031BA|jsr|$7b36.l
0031C0|addq.w|#$4, a7
0031C2|moveq|#$5, d0
0031C4|move.w|d0, -$24(a6)
0031C8|moveq|#$5, d0
0031CA|move.w|d0, -$22(a6)
0031CE|cmpi.w|#$33, $8(a6)
0031D4|bne.b|$31f0
0031D6|movea.l|$a(a6), a0
0031DA|move.w|(a0), d0
0031DC|cmpi.w|#$7, d0
0031E0|bne.b|$31f0
0031E2|move.l|#$b158, -(a7)
0031E8|jsr|$7b36.l
0031EE|addq.w|#$4, a7
0031F0|cmpi.w|#$33, $8(a6)
0031F6|bne.b|$3212
0031F8|movea.l|$a(a6), a0
0031FC|move.w|(a0), d0
0031FE|cmpi.w|#$43, d0
003202|bne.b|$3212
003204|move.l|#$b186, -(a7)
00320A|jsr|$7b36.l
003210|addq.w|#$4, a7
003212|cmpi.w|#$33, $8(a6)
003218|bne.b|$3242
00321A|movea.l|$a(a6), a0
00321E|move.w|(a0), d0
003220|cmpi.w|#$6, d0
003224|bne.b|$3242
003226|movea.l|$a(a6), a0
00322A|move.w|$e(a0), d0
00322E|cmpi.w|#$8, d0
003232|bne.b|$3242
003234|move.l|#$b1ac, -(a7)
00323A|jsr|$7b36.l
003240|addq.w|#$4, a7
003242|move.w|$8(a6), d1
003246|subi.w|#$14, d1
00324A|ext.l|d1
00324C|lsl.l|#$1, d1
00324E|movea.l|d1, a0
003250|adda.l|#$ad26, a0
003256|move.w|(a0), d0
003258|move.w|d0, -$26(a6)
00325C|move.w|-$26(a6), d0
003260|andi.w|#$80, d0
003264|beq.b|$32a4
003266|movea.l|$a(a6), a0
00326A|move.w|(a0), d0
00326C|cmpi.w|#$3, d0
003270|ble.b|$3296
003272|movea.l|$a(a6), a0
003276|move.w|(a0), d0
003278|cmpi.w|#$14, d0
00327C|blt.b|$32a4
00327E|movea.l|$a(a6), a0
003282|move.w|(a0), d0
003284|cmpi.w|#$32, d0
003288|beq.b|$32a4
00328A|movea.l|$a(a6), a0
00328E|move.w|(a0), d0
003290|cmpi.w|#$43, d0
003294|beq.b|$32a4
003296|move.l|#$b1d8, -(a7)
00329C|jsr|$7b36.l
0032A2|addq.w|#$4, a7
0032A4|move.w|-$26(a6), d0
0032A8|andi.w|#$100, d0
0032AC|beq.b|$32dc
0032AE|move.w|-$24(a6), -(a7)
0032B2|jsr|$3a40.l
0032B8|addq.w|#$2, a7
0032BA|tst.w|d0
0032BC|bne.b|$32ce
0032BE|move.w|-$22(a6), -(a7)
0032C2|jsr|$3a40.l
0032C8|addq.w|#$2, a7
0032CA|tst.w|d0
0032CC|beq.b|$32dc
0032CE|move.l|#$b1e8, -(a7)
0032D4|jsr|$7b36.l
0032DA|addq.w|#$4, a7
0032DC|move.w|-$26(a6), d0
0032E0|andi.w|#$400, d0
0032E4|beq.b|$32ee
0032E6|cmpi.w|#$7, -$24(a6)
0032EC|beq.b|$3300
0032EE|move.w|-$26(a6), d0
0032F2|andi.w|#$200, d0
0032F6|beq.b|$330e
0032F8|cmpi.w|#$7, -$22(a6)
0032FE|bne.b|$330e
003300|move.l|#$b206, -(a7)
003306|jsr|$7b36.l
00330C|addq.w|#$4, a7
00330E|move.w|-$26(a6), d0
003312|andi.w|#$20, d0
003316|beq.b|$3320
003318|cmpi.w|#$d, -$24(a6)
00331E|beq.b|$3332
003320|move.w|-$26(a6), d0
003324|andi.w|#$4000, d0
003328|beq.b|$3340
00332A|cmpi.w|#$d, -$22(a6)
003330|bne.b|$3340
003332|move.l|#$b21f, -(a7)
003338|jsr|$7b36.l
00333E|addq.w|#$4, a7
003340|move.w|-$26(a6), d0
003344|andi.w|#$1000, d0
003348|beq.b|$3356
00334A|move.l|$a(a6), -(a7)
00334E|jsr|$769c.l
003354|addq.w|#$4, a7
003356|move.w|-$26(a6), d0
00335A|andi.w|#$800, d0
00335E|beq.b|$336c
003360|move.l|$e(a6), -(a7)
003364|jsr|$769c.l
00336A|addq.w|#$4, a7
00336C|move.l|$e(a6), -(a7)
003370|move.l|$a(a6), -(a7)
003374|move.w|$8(a6), -(a7)
003378|jsr|$41a2.l
00337E|lea.l|$a(a7), a7
003382|move.l|d0, -$4(a6)
003386|bne.w|$39cc
00338A|moveq|#$42, d0
00338C|move.w|d0, -$1c(a6)
003390|clr.l|-$18(a6)
003394|clr.l|-$14(a6)
003398|move.w|$8(a6), d0
00339C|subi.w|#$32, d0
0033A0|cmpi.w|#$16, d0
0033A4|bhi.w|$34e4
0033A8|lsl.w|#$2, d0
0033AA|movea.w|d0, a0
0033AC|adda.l|#$a37a, a0
0033B2|movea.l|(a0), a0
0033B4|jmp|(a0)
0033B6|bra.w|$381e
0033BA|movea.l|$e(a6), a0
0033BE|move.w|(a0), d0
0033C0|cmpi.w|#$38, d0
0033C4|beq.b|$33d4
0033C6|move.l|#$b243, -(a7)
0033CC|jsr|$7b36.l
0033D2|addq.w|#$4, a7
0033D4|movea.l|$e(a6), a0
0033D8|move.w|$2(a0), d0
0033DC|move.w|d0, -$1a(a6)
0033E0|movea.l|$e(a6), a0
0033E4|move.l|$4(a0), d0
0033E8|move.l|d0, -$18(a6)
0033EC|movea.l|$e(a6), a0
0033F0|move.l|$8(a0), d0
0033F4|move.l|d0, -$14(a6)
0033F8|bra.w|$381e
0033FC|moveq|#$5, d0
0033FE|move.w|d0, -$1a(a6)
003402|bra.w|$381e
003406|movea.l|$a(a6), a0
00340A|move.l|$4(a0), d0
00340E|move.l|d0, -$20(a6)
003412|beq.b|$342e
003414|movea.l|-$20(a6), a0
003418|move.w|$4(a0), d0
00341C|cmpi.w|#$1, d0
003420|bne.b|$342e
003422|movea.l|-$20(a6), a0
003426|move.l|(a0), d0
003428|move.l|d0, -$18(a6)
00342C|bra.b|$343c
00342E|move.l|#$b25a, -(a7)
003434|jsr|$7b36.l
00343A|addq.w|#$4, a7
00343C|tst.l|$e(a6)
003440|beq.b|$3476
003442|movea.l|$e(a6), a0
003446|move.w|(a0), d0
003448|cmpi.w|#$48, d0
00344C|beq.b|$3476
00344E|clr.l|-(a7)
003450|move.l|$e(a6), -(a7)
003454|moveq|#$46, d0
003456|move.w|d0, -(a7)
003458|jsr|$30cc.l
00345E|lea.l|$a(a7), a7
003462|move.l|d0, $e(a6)
003466|move.l|$e(a6), -(a7)
00346A|jsr|$3f2a.l
003470|addq.w|#$4, a7
003472|move.w|d0, -$22(a6)
003476|movea.l|$a(a6), a0
00347A|move.w|$2(a0), d0
00347E|move.w|d0, -$1a(a6)
003482|movea.l|$a(a6), a0
003486|bra.w|$33f0
00348A|movea.l|$a(a6), a0
00348E|move.l|$4(a0), d0
003492|move.l|d0, -$20(a6)
003496|beq.b|$34ae
003498|movea.l|-$20(a6), a0
00349C|tst.w|$4(a0)
0034A0|bne.b|$34ae
0034A2|movea.l|-$20(a6), a0
0034A6|move.l|(a0), d0
0034A8|move.l|d0, -$18(a6)
0034AC|bra.b|$3476
0034AE|move.l|#$b26f, -(a7)
0034B4|jsr|$7b36.l
0034BA|addq.w|#$4, a7
0034BC|bra.b|$3476
0034BE|movea.l|$a(a6), a0
0034C2|move.w|$2(a0), d0
0034C6|move.w|d0, -$1a(a6)
0034CA|clr.w|-(a7)
0034CC|clr.w|-(a7)
0034CE|movea.l|$a(a6), a0
0034D2|move.l|$4(a0), -(a7)
0034D6|jsr|$3f92.l
0034DC|addq.w|#$8, a7
0034DE|move.l|d0, -$18(a6)
0034E2|bra.b|$3482
0034E4|tst.w|-$22(a6)
0034E8|bne.b|$34f0
0034EA|move.w|-$24(a6), -$22(a6)
0034F0|move.w|-$24(a6), d1
0034F4|subq.w|#$1, d1
0034F6|muls.w|#$d, d1
0034FA|add.w|-$22(a6), d1
0034FE|subq.w|#$1, d1
003500|ext.l|d1
003502|lsl.l|#$1, d1
003504|movea.l|d1, a0
003506|adda.l|#$ad96, a0
00350C|move.w|(a0), d0
00350E|move.w|d0, -$28(a6)
003512|move.w|-$22(a6), -(a7)
003516|move.w|-$24(a6), -(a7)
00351A|move.w|$8(a6), -(a7)
00351E|jsr|$712.l
003524|addq.w|#$6, a7
003526|tst.w|d0
003528|beq.b|$3530
00352A|andi.w|#$ee3f, -$28(a6)
003530|move.w|-$28(a6), d0
003534|andi.w|#$3f, d0
003538|move.w|d0, -$1a(a6)
00353C|clr.l|-$c(a6)
003540|move.w|-$28(a6), d0
003544|andi.w|#$600, d0
003548|beq.b|$35aa
00354A|move.w|-$28(a6), d0
00354E|andi.w|#$200, d0
003552|beq.b|$355a
003554|move.l|$a(a6), d0
003558|bra.b|$355e
00355A|move.l|$e(a6), d0
00355E|move.l|d0, -$8(a6)
003562|movea.l|-$8(a6), a0
003566|move.w|$2(a0), d0
00356A|move.w|d0, -$1a(a6)
00356E|movea.l|-$8(a6), a0
003572|move.l|$4(a0), d0
003576|move.l|d0, -$18(a6)
00357A|movea.l|-$8(a6), a0
00357E|move.l|$8(a0), d0
003582|move.l|d0, -$14(a6)
003586|move.w|-$28(a6), d0
00358A|andi.w|#$1c0, d0
00358E|beq.b|$35aa
003590|move.l|-$8(a6), -(a7)
003594|jsr|$3e22.l
00359A|addq.w|#$4, a7
00359C|move.w|d0, -(a7)
00359E|jsr|$3c22.l
0035A4|addq.w|#$2, a7
0035A6|move.l|d0, -$c(a6)
0035AA|tst.w|-$1a(a6)
0035AE|bne.b|$35ce
0035B0|cmpi.w|#$46, $8(a6)
0035B6|beq.b|$35ce
0035B8|cmpi.w|#$c, -$24(a6)
0035BE|beq.b|$35ce
0035C0|move.l|#$afa6, -(a7)
0035C6|jsr|$7b36.l
0035CC|addq.w|#$4, a7
0035CE|move.w|-$26(a6), d0
0035D2|andi.w|#$2000, d0
0035D6|beq.w|$36c8
0035DA|movea.l|$a(a6), a0
0035DE|move.w|$2(a0), d0
0035E2|move.w|d0, -$1a(a6)
0035E6|movea.l|$a(a6), a0
0035EA|move.l|$4(a0), d0
0035EE|move.l|d0, -$18(a6)
0035F2|movea.l|$a(a6), a0
0035F6|move.l|$8(a0), d0
0035FA|move.l|d0, -$14(a6)
0035FE|tst.l|-$18(a6)
003602|bne.b|$364e
003604|cmpi.w|#$1, -$1a(a6)
00360A|beq.b|$362c
00360C|cmpi.w|#$2, -$1a(a6)
003612|beq.b|$362c
003614|cmpi.w|#$3, -$1a(a6)
00361A|beq.b|$362c
00361C|cmpi.w|#$11, -$1a(a6)
003622|beq.b|$362c
003624|cmpi.w|#$12, -$1a(a6)
00362A|bne.b|$3632
00362C|moveq|#$5, d0
00362E|move.w|d0, -$1a(a6)
003632|cmpi.w|#$4, -$1a(a6)
003638|bne.b|$3640
00363A|moveq|#$6, d0
00363C|move.w|d0, -$1a(a6)
003640|cmpi.w|#$a, -$1a(a6)
003646|bne.b|$364e
003648|moveq|#$b, d0
00364A|move.w|d0, -$1a(a6)
00364E|cmpi.w|#$26, $8(a6)
003654|beq.b|$365e
003656|cmpi.w|#$27, $8(a6)
00365C|bne.b|$3694
00365E|move.w|-$22(a6), -(a7)
003662|moveq|#$5, d0
003664|move.w|d0, -(a7)
003666|jsr|$3f76.l
00366C|addq.w|#$4, a7
00366E|tst.w|d0
003670|bne.w|$381e
003674|clr.l|-(a7)
003676|clr.l|-(a7)
003678|clr.l|-(a7)
00367A|moveq|#$5, d0
00367C|move.w|d0, -(a7)
00367E|move.l|$e(a6), -(a7)
003682|jsr|$3ab6.l
003688|lea.l|$12(a7), a7
00368C|move.l|d0, $e(a6)
003690|bra.w|$381e
003694|move.w|-$28(a6), d0
003698|andi.w|#$40, d0
00369C|beq.b|$36b0
00369E|pea.l|-$1c(a6)
0036A2|move.l|$e(a6), -(a7)
0036A6|jsr|$3aec.l
0036AC|addq.w|#$8, a7
0036AE|bra.b|$368c
0036B0|move.w|-$28(a6), d0
0036B4|andi.w|#$1000, d0
0036B8|beq.w|$381e
0036BC|moveq|#$41, d0
0036BE|move.w|d0, -$1c(a6)
0036C2|clr.l|-$c(a6)
0036C6|bra.b|$369e
0036C8|cmpi.w|#$39, $8(a6)
0036CE|blt.b|$36de
0036D0|cmpi.w|#$3c, $8(a6)
0036D6|bgt.b|$36de
0036D8|andi.w|#$feff, -$28(a6)
0036DE|cmpi.w|#$38, $8(a6)
0036E4|bne.b|$373a
0036E6|move.w|-$24(a6), d0
0036EA|cmp.w|-$22(a6), d0
0036EE|beq.b|$373a
0036F0|cmpi.w|#$7, -$24(a6)
0036F6|bne.b|$3714
0036F8|move.l|$e(a6), -(a7)
0036FC|jsr|$3a68.l
003702|addq.w|#$4, a7
003704|tst.w|d0
003706|beq.b|$372c
003708|moveq|#$41, d0
00370A|move.w|d0, -$1c(a6)
00370E|clr.l|-$c(a6)
003712|bra.b|$373a
003714|cmpi.w|#$7, -$22(a6)
00371A|bne.b|$373a
00371C|move.l|$a(a6), -(a7)
003720|jsr|$3a68.l
003726|addq.w|#$4, a7
003728|tst.w|d0
00372A|bne.b|$3708
00372C|move.l|#$afa6, -(a7)
003732|jsr|$7b36.l
003738|addq.w|#$4, a7
00373A|move.w|-$28(a6), d0
00373E|andi.w|#$100, d0
003742|beq.b|$3758
003744|pea.l|-$1c(a6)
003748|move.l|$a(a6), -(a7)
00374C|jsr|$3aec.l
003752|addq.w|#$8, a7
003754|move.l|d0, $a(a6)
003758|cmpi.w|#$1c, $8(a6)
00375E|beq.b|$3768
003760|cmpi.w|#$1d, $8(a6)
003766|bne.b|$37be
003768|move.w|-$22(a6), -(a7)
00376C|moveq|#$5, d0
00376E|move.w|d0, -(a7)
003770|jsr|$3f76.l
003776|addq.w|#$4, a7
003778|tst.w|d0
00377A|bne.b|$3798
00377C|clr.l|-(a7)
00377E|clr.l|-(a7)
003780|clr.l|-(a7)
003782|moveq|#$5, d0
003784|move.w|d0, -(a7)
003786|move.l|$e(a6), -(a7)
00378A|jsr|$3ab6.l
003790|lea.l|$12(a7), a7
003794|move.l|d0, $e(a6)
003798|movea.l|$a(a6), a0
00379C|move.w|$2(a0), d0
0037A0|move.w|d0, -$1a(a6)
0037A4|movea.l|$a(a6), a0
0037A8|move.l|$4(a0), d0
0037AC|move.l|d0, -$18(a6)
0037B0|movea.l|$a(a6), a0
0037B4|move.l|$8(a0), d0
0037B8|move.l|d0, -$14(a6)
0037BC|bra.b|$37e2
0037BE|tst.l|$e(a6)
0037C2|beq.b|$37e2
0037C4|move.w|-$28(a6), d0
0037C8|andi.w|#$80, d0
0037CC|beq.b|$37e2
0037CE|pea.l|-$1c(a6)
0037D2|move.l|$e(a6), -(a7)
0037D6|jsr|$3aec.l
0037DC|addq.w|#$8, a7
0037DE|move.l|d0, $e(a6)
0037E2|move.w|-$28(a6), d0
0037E6|andi.w|#$800, d0
0037EA|beq.b|$3800
0037EC|cmpi.w|#$2a, $8(a6)
0037F2|blt.b|$3800
0037F4|cmpi.w|#$2d, $8(a6)
0037FA|bgt.b|$3800
0037FC|addq.w|#$4, $8(a6)
003800|cmpi.w|#$28, $8(a6)
003806|blt.b|$381e
003808|cmpi.w|#$31, $8(a6)
00380E|bgt.b|$381e
003810|moveq|#$5, d0
003812|move.w|d0, -$1a(a6)
003816|clr.l|-$14(a6)
00381A|clr.l|-$18(a6)
00381E|cmpi.w|#$46, $8(a6)
003824|bne.b|$382e
003826|move.l|$a(a6), d0
00382A|bra.w|$39d0
00382E|moveq|#$14, d0
003830|move.w|d0, -(a7)
003832|jsr|$3fc4.l
003838|addq.w|#$2, a7
00383A|move.l|d0, -$4(a6)
00383E|movea.l|-$4(a6), a0
003842|move.w|$8(a6), (a0)
003846|movea.l|-$4(a6), a0
00384A|move.w|-$1a(a6), $2(a0)
003850|movea.l|-$4(a6), a0
003854|move.l|-$18(a6), $4(a0)
00385A|movea.l|-$4(a6), a0
00385E|move.l|-$14(a6), $8(a0)
003864|movea.l|-$4(a6), a0
003868|move.l|$a(a6), $c(a0)
00386E|movea.l|-$4(a6), a0
003872|move.l|$e(a6), $10(a0)
003878|cmpi.w|#$7, -$24(a6)
00387E|bne.w|$3904
003882|cmpi.w|#$7, -$22(a6)
003888|bne.b|$3904
00388A|cmpi.w|#$14, $8(a6)
003890|bne.b|$38a0
003892|move.l|#$b28f, -(a7)
003898|jsr|$7b36.l
00389E|addq.w|#$4, a7
0038A0|cmpi.w|#$15, $8(a6)
0038A6|bne.b|$3904
0038A8|move.l|$e(a6), -(a7)
0038AC|jsr|$3e22.l
0038B2|addq.w|#$4, a7
0038B4|move.w|d0, d3
0038B6|move.w|d3, -$2c(a6)
0038BA|move.l|$a(a6), -(a7)
0038BE|jsr|$3e22.l
0038C4|addq.w|#$4, a7
0038C6|move.w|d0, -$2a(a6)
0038CA|cmp.w|d3, d0
0038CC|beq.b|$38dc
0038CE|move.l|#$b2a3, -(a7)
0038D4|jsr|$7b36.l
0038DA|addq.w|#$4, a7
0038DC|move.w|-$2a(a6), -(a7)
0038E0|jsr|$3c22.l
0038E6|addq.w|#$2, a7
0038E8|move.l|d0, -(a7)
0038EA|clr.l|-(a7)
0038EC|clr.l|-(a7)
0038EE|moveq|#$5, d0
0038F0|move.w|d0, -(a7)
0038F2|move.l|-$4(a6), -(a7)
0038F6|jsr|$3ab6.l
0038FC|lea.l|$12(a7), a7
003900|move.l|d0, -$4(a6)
003904|cmpi.w|#$45, $8(a6)
00390A|bne.b|$3956
00390C|cmpi.w|#$d, -$24(a6)
003912|bne.b|$3956
003914|cmpi.w|#$d, -$22(a6)
00391A|bne.b|$3956
00391C|jsr|$250a.l
003922|move.l|$e(a6), -(a7)
003926|jsr|$6ba0.l
00392C|addq.w|#$4, a7
00392E|move.w|d0, d3
003930|move.w|d3, -$2c(a6)
003934|move.l|$a(a6), -(a7)
003938|jsr|$6ba0.l
00393E|addq.w|#$4, a7
003940|move.w|d0, -$2a(a6)
003944|cmp.w|d3, d0
003946|beq.b|$3956
003948|move.l|#$b2c3, -(a7)
00394E|jsr|$7b36.l
003954|addq.w|#$4, a7
003956|move.b|$bdc6.l, d0
00395C|ext.w|d0
00395E|andi.w|#$80, d0
003962|beq.b|$39cc
003964|move.w|-$24(a6), d0
003968|cmp.w|-$22(a6), d0
00396C|beq.b|$39cc
00396E|cmpi.w|#$7, -$24(a6)
003974|bne.b|$3986
003976|move.l|$e(a6), -(a7)
00397A|jsr|$3a68.l
003980|addq.w|#$4, a7
003982|tst.w|d0
003984|beq.b|$399e
003986|cmpi.w|#$7, -$22(a6)
00398C|bne.b|$39cc
00398E|move.l|$a(a6), -(a7)
003992|jsr|$3a68.l
003998|addq.w|#$4, a7
00399A|tst.w|d0
00399C|bne.b|$39cc
00399E|cmpi.w|#$45, $8(a6)
0039A4|bne.b|$39ae
0039A6|move.l|#$b2e0, -(a7)
0039AC|bra.b|$39c4
0039AE|cmpi.w|#$28, $8(a6)
0039B4|blt.b|$39cc
0039B6|cmpi.w|#$31, $8(a6)
0039BC|bgt.b|$39cc
0039BE|move.l|#$b2f4, -(a7)
0039C4|jsr|$7b7c.l
0039CA|addq.w|#$4, a7
0039CC|move.l|-$4(a6), d0
0039D0|movem.l|-$30(a6), d3
0039D6|unlk|a6
0039D8|rts|
0039DA|link.w|a6, #$fffc
0039DE|movem.l|a5, (a7)
0039E2|movea.l|$8(a6), a0
0039E6|move.l|$4(a0), d1
0039EA|movea.l|d1, a5
0039EC|move.l|a5, d0
0039EE|beq.b|$3a00
0039F0|cmpi.w|#$3, $4(a5)
0039F6|bne.b|$3a00
0039F8|clr.w|$4(a5)
0039FC|clr.w|$6(a5)
003A00|movem.l|-$4(a6), a5
003A06|unlk|a6
003A08|rts|
003A0A|link.w|a6, #$fffc
003A0E|movem.l|a5, (a7)
003A12|jsr|$252e.l
003A18|movea.l|d0, a5
003A1A|cmpi.w|#$1, (a5)
003A1E|beq.b|$3a32
003A20|move.l|#$b30f, -(a7)
003A26|jsr|$7b36.l
003A2C|addq.w|#$4, a7
003A2E|clr.w|d0
003A30|bra.b|$3a36
003A32|move.w|$c(a5), d0
003A36|movem.l|-$4(a6), a5
003A3C|unlk|a6
003A3E|rts|
003A40|link.w|a6, #$fffc
003A44|movem.l|d7, (a7)
003A48|move.w|$8(a6), d7
003A4C|cmpi.w|#$a, d7
003A50|beq.b|$3a58
003A52|cmpi.w|#$b, d7
003A56|bne.b|$3a5c
003A58|moveq|#$1, d0
003A5A|bra.b|$3a5e
003A5C|clr.w|d0
003A5E|movem.l|-$4(a6), d7
003A64|unlk|a6
003A66|rts|
003A68|link.w|a6, #$fff8
003A6C|movem.l|d7/a5, (a7)
003A70|movea.l|$8(a6), a5
003A74|move.l|a5, d0
003A76|beq.b|$3aaa
003A78|move.w|(a5), d0
003A7A|move.w|d0, d7
003A7C|cmpi.w|#$42, d0
003A80|beq.b|$3a88
003A82|cmpi.w|#$41, d7
003A86|bne.b|$3a8e
003A88|movea.l|$c(a5), a5
003A8C|bra.b|$3a78
003A8E|cmpi.w|#$1, d7
003A92|bne.b|$3a9e
003A94|tst.w|$c(a5)
003A98|bne.b|$3a9e
003A9A|moveq|#$1, d0
003A9C|bra.b|$3aac
003A9E|cmpi.w|#$2, d7
003AA2|bne.b|$3aaa
003AA4|tst.l|$c(a5)
003AA8|beq.b|$3a9a
003AAA|clr.w|d0
003AAC|movem.l|-$8(a6), d7/a5
003AB2|unlk|a6
003AB4|rts|
003AB6|link.w|a6, #$ffec
003ABA|moveq|#$42, d0
003ABC|move.w|d0, -$14(a6)
003AC0|move.w|$c(a6), -$12(a6)
003AC6|move.l|$e(a6), -$10(a6)
003ACC|move.l|$12(a6), -$c(a6)
003AD2|move.l|$16(a6), -$4(a6)
003AD8|pea.l|-$14(a6)
003ADC|move.l|$8(a6), -(a7)
003AE0|jsr|$3aec.l
003AE6|addq.w|#$8, a7
003AE8|unlk|a6
003AEA|rts|
003AEC|link.w|a6, #$fffc
003AF0|movem.l|a5, (a7)
003AF4|movea.l|$8(a6), a5
003AF8|moveq|#$14, d0
003AFA|move.w|d0, -(a7)
003AFC|jsr|$3fc4.l
003B02|addq.w|#$2, a7
003B04|movea.l|d0, a5
003B06|movea.l|$c(a6), a0
003B0A|move.w|(a0), d0
003B0C|move.w|d0, (a5)
003B0E|movea.l|$c(a6), a0
003B12|move.w|$2(a0), d0
003B16|move.w|d0, $2(a5)
003B1A|movea.l|$c(a6), a0
003B1E|move.l|$4(a0), d0
003B22|move.l|d0, $4(a5)
003B26|movea.l|$c(a6), a0
003B2A|move.l|$8(a0), d0
003B2E|move.l|d0, $8(a5)
003B32|move.l|$8(a6), $c(a5)
003B38|movea.l|$c(a6), a0
003B3C|move.l|$10(a0), d0
003B40|move.l|d0, $10(a5)
003B44|move.l|a5, d0
003B46|movem.l|-$4(a6), a5
003B4C|unlk|a6
003B4E|rts|
003B50|link.w|a6, #$fff8
003B54|movem.l|a4-a5, (a7)
003B58|movea.l|$8(a6), a5
003B5C|ori.b|#$4, $11(a5)
003B62|cmpi.b|#$12, $4(a5)
003B68|bne.b|$3b7a
003B6A|move.w|$18(a5), -(a7)
003B6E|jsr|$3c22.l
003B74|addq.w|#$2, a7
003B76|bra.w|$3c18
003B7A|moveq|#$14, d0
003B7C|move.w|d0, -(a7)
003B7E|jsr|$3fc4.l
003B84|addq.w|#$2, a7
003B86|movea.l|d0, a4
003B88|move.b|$4(a5), d0
003B8C|ext.w|d0
003B8E|subq.w|#$1, d0
003B90|cmpi.w|#$12, d0
003B94|bhi.b|$3bfa
003B96|lsl.w|#$2, d0
003B98|movea.w|d0, a0
003B9A|adda.l|#$a3d6, a0
003BA0|movea.l|(a0), a0
003BA2|jmp|(a0)
003BA4|move.b|$5(a5), d0
003BA8|ext.w|d0
003BAA|move.w|d0, $2(a4)
003BAE|move.l|$6(a5), $4(a4)
003BB4|move.l|$a(a5), $8(a4)
003BBA|bra.b|$3c16
003BBC|moveq|#$8, d0
003BBE|move.w|d0, (a4)
003BC0|move.w|$18(a5), $c(a4)
003BC6|bra.b|$3ba4
003BC8|moveq|#$9, d0
003BCA|bra.b|$3bbe
003BCC|moveq|#$5, d0
003BCE|move.w|d0, (a4)
003BD0|move.b|$14(a5), d0
003BD4|ext.w|d0
003BD6|move.w|d0, $e(a4)
003BDA|move.w|$18(a5), $10(a4)
003BE0|bra.b|$3ba4
003BE2|moveq|#$7, d0
003BE4|bra.b|$3bbe
003BE6|moveq|#$6, d0
003BE8|move.w|d0, (a4)
003BEA|move.b|$14(a5), d0
003BEE|ext.w|d0
003BF0|move.w|d0, $e(a4)
003BF4|move.l|a5, $10(a4)
003BF8|bra.b|$3ba4
003BFA|pea.l|$1a(a5)
003BFE|move.l|#$b32c, -(a7)
003C04|jsr|$7b36.l
003C0A|addq.w|#$8, a7
003C0C|moveq|#$1, d0
003C0E|move.w|d0, (a4)
003C10|moveq|#$5, d0
003C12|move.w|d0, $2(a4)
003C16|move.l|a4, d0
003C18|movem.l|-$8(a6), a4-a5
003C1E|unlk|a6
003C20|rts|
003C22|link.w|a6, #$fffc
003C26|movem.l|a5, (a7)
003C2A|moveq|#$14, d0
003C2C|move.w|d0, -(a7)
003C2E|jsr|$3fc4.l
003C34|addq.w|#$2, a7
003C36|movea.l|d0, a5
003C38|moveq|#$1, d0
003C3A|move.w|d0, (a5)
003C3C|moveq|#$5, d0
003C3E|move.w|d0, $2(a5)
003C42|move.w|$8(a6), $c(a5)
003C48|move.l|a5, d0
003C4A|movem.l|-$4(a6), a5
003C50|unlk|a6
003C52|rts|
003C54|link.w|a6, #$ffe2
003C58|movem.l|d5-d7/a5, (a7)
003C5C|moveq|#$3, d0
003C5E|move.w|d0, -(a7)
003C60|jsr|$7a8e.l
003C66|addq.w|#$2, a7
003C68|move.w|d0, -$2(a6)
003C6C|jsr|$24e4.l
003C72|move.w|d0, -$4(a6)
003C76|clr.w|d6
003C78|clr.w|d5
003C7A|moveq|#$22, d0
003C7C|move.w|d0, -(a7)
003C7E|jsr|$6042.l
003C84|addq.w|#$2, a7
003C86|move.w|d0, d7
003C88|blt.b|$3cb0
003C8A|addq.w|#$1, d5
003C8C|cmpi.w|#$a, d6
003C90|blt.b|$3ca2
003C92|move.w|d6, -(a7)
003C94|pea.l|-$e(a6)
003C98|jsr|$3d34.l
003C9E|addq.w|#$6, a7
003CA0|clr.w|d6
003CA2|move.w|d6, d0
003CA4|addq.w|#$1, d6
003CA6|movea.w|d0, a0
003CA8|adda.l|a6, a0
003CAA|move.b|d7, -$e(a0)
003CAE|bra.b|$3c7a
003CB0|cmpi.w|#$a, d6
003CB4|blt.b|$3cc6
003CB6|move.w|d6, -(a7)
003CB8|pea.l|-$e(a6)
003CBC|jsr|$3d34.l
003CC2|addq.w|#$6, a7
003CC4|clr.w|d6
003CC6|move.w|d6, d0
003CC8|addq.w|#$1, d6
003CCA|movea.w|d0, a0
003CCC|adda.l|a6, a0
003CCE|clr.b|-$e(a0)
003CD2|move.w|d6, -(a7)
003CD4|pea.l|-$e(a6)
003CD8|jsr|$3d34.l
003CDE|addq.w|#$6, a7
003CE0|move.w|-$2(a6), -(a7)
003CE4|jsr|$7a8e.l
003CEA|addq.w|#$2, a7
003CEC|moveq|#$14, d0
003CEE|move.w|d0, -(a7)
003CF0|jsr|$3fc4.l
003CF6|addq.w|#$2, a7
003CF8|movea.l|d0, a5
003CFA|moveq|#$5, d0
003CFC|move.w|d0, (a5)
003CFE|moveq|#$1, d0
003D00|move.w|d0, $2(a5)
003D04|move.w|d5, d0
003D06|addq.w|#$1, d0
003D08|move.w|d0, -(a7)
003D0A|moveq|#$2, d0
003D0C|move.w|d0, -(a7)
003D0E|clr.l|-(a7)
003D10|jsr|$3f92.l
003D16|addq.w|#$8, a7
003D18|move.l|d0, $4(a5)
003D1C|move.w|-$4(a6), $10(a5)
003D22|moveq|#$3, d0
003D24|move.w|d0, $e(a5)
003D28|move.l|a5, d0
003D2A|movem.l|-$1e(a6), d5-d7/a5
003D30|unlk|a6
003D32|rts|
003D34|link.w|a6, #$fff8
003D38|movem.l|d7/a5, (a7)
003D3C|movea.l|$8(a6), a5
003D40|move.w|$c(a6), d7
003D44|moveq|#$13, d0
003D46|move.w|d0, -(a7)
003D48|jsr|$79b0.l
003D4E|addq.w|#$2, a7
003D50|move.w|d7, -(a7)
003D52|jsr|$79b0.l
003D58|addq.w|#$2, a7
003D5A|move.w|d7, d0
003D5C|subq.w|#$1, d7
003D5E|tst.w|d0
003D60|beq.b|$3d6a
003D62|move.b|(a5)+, d0
003D64|ext.w|d0
003D66|move.w|d0, -(a7)
003D68|bra.b|$3d52
003D6A|movem.l|-$8(a6), d7/a5
003D70|unlk|a6
003D72|rts|
003D74|link.w|a6, #$fff4
003D78|movem.l|d7/a4-a5, (a7)
003D7C|movea.l|$8(a6), a5
003D80|movea.l|$e(a6), a4
003D84|move.w|$c(a6), $2(a5)
003D8A|move.l|a4, $4(a5)
003D8E|move.l|$12(a6), $8(a5)
003D94|move.w|(a5), d0
003D96|move.w|d0, d7
003D98|cmpi.w|#$33, d0
003D9C|bne.b|$3db8
003D9E|move.l|a4, d0
003DA0|beq.b|$3e18
003DA2|tst.w|$4(a4)
003DA6|beq.b|$3db0
003DA8|cmpi.w|#$3, $4(a4)
003DAE|bne.b|$3e18
003DB0|movea.l|(a4), a4
003DB2|movea.l|$c(a5), a5
003DB6|bra.b|$3d84
003DB8|cmpi.w|#$32, d7
003DBC|bne.b|$3dd0
003DBE|clr.w|-(a7)
003DC0|clr.w|-(a7)
003DC2|move.l|a4, -(a7)
003DC4|jsr|$3f92.l
003DCA|addq.w|#$8, a7
003DCC|movea.l|d0, a4
003DCE|bra.b|$3db2
003DD0|move.l|a4, d0
003DD2|beq.b|$3dec
003DD4|cmpi.w|#$3, $4(a4)
003DDA|bne.b|$3dec
003DDC|clr.w|-(a7)
003DDE|clr.w|-(a7)
003DE0|move.l|(a4), -(a7)
003DE2|jsr|$3f92.l
003DE8|addq.w|#$8, a7
003DEA|movea.l|d0, a4
003DEC|cmpi.w|#$41, d7
003DF0|bne.b|$3e18
003DF2|move.l|$c(a5), -(a7)
003DF6|jsr|$3f2a.l
003DFC|addq.w|#$4, a7
003DFE|move.w|d0, -(a7)
003E00|move.l|a5, -(a7)
003E02|jsr|$3f2a.l
003E08|addq.w|#$4, a7
003E0A|move.w|d0, -(a7)
003E0C|jsr|$3f76.l
003E12|addq.w|#$4, a7
003E14|tst.w|d0
003E16|bne.b|$3db2
003E18|movem.l|-$c(a6), d7/a4-a5
003E1E|unlk|a6
003E20|rts|
003E22|link.w|a6, #$fff4
003E26|movem.l|d7/a4-a5, (a7)
003E2A|movea.l|$8(a6), a5
003E2E|movea.l|$4(a5), a4
003E32|move.l|a4, d0
003E34|beq.b|$3e3c
003E36|tst.w|$4(a4)
003E3A|beq.b|$3e40
003E3C|moveq|#$1, d0
003E3E|bra.b|$3e56
003E40|move.l|(a4), $4(a5)
003E44|move.l|a5, -(a7)
003E46|jsr|$6ba0.l
003E4C|addq.w|#$4, a7
003E4E|move.w|d0, d7
003E50|move.l|a4, $4(a5)
003E54|move.w|d7, d0
003E56|movem.l|-$c(a6), d7/a4-a5
003E5C|unlk|a6
003E5E|rts|
003E60|link.w|a6, #$fff8
003E64|movem.l|a4-a5, (a7)
003E68|movea.l|$8(a6), a5
003E6C|movea.l|$4(a5), a4
003E70|move.l|a4, d0
003E72|beq.b|$3ea8
003E74|cmpi.w|#$1, $4(a4)
003E7A|bne.b|$3ea8
003E7C|clr.l|-(a7)
003E7E|move.l|a5, -(a7)
003E80|moveq|#$33, d0
003E82|move.w|d0, -(a7)
003E84|jsr|$30cc.l
003E8A|lea.l|$a(a7), a7
003E8E|movea.l|d0, a5
003E90|move.l|$8(a5), -(a7)
003E94|move.l|$4(a5), -(a7)
003E98|move.w|$2(a5), -(a7)
003E9C|move.l|a5, -(a7)
003E9E|jsr|$3d74.l
003EA4|lea.l|$e(a7), a7
003EA8|move.l|a5, d0
003EAA|movem.l|-$8(a6), a4-a5
003EB0|unlk|a6
003EB2|rts|
003EB4|link.w|a6, #$fff4
003EB8|movem.l|a3-a5, (a7)
003EBC|movea.l|$8(a6), a5
003EC0|movea.l|$4(a5), a3
003EC4|move.l|a3, d0
003EC6|beq.b|$3f1e
003EC8|cmpi.w|#$2, $4(a3)
003ECE|bne.b|$3f1e
003ED0|moveq|#$14, d0
003ED2|move.w|d0, -(a7)
003ED4|jsr|$3fc4.l
003EDA|addq.w|#$2, a7
003EDC|movea.l|d0, a4
003EDE|moveq|#$33, d0
003EE0|move.w|d0, (a4)
003EE2|move.w|$2(a5), $2(a4)
003EE8|clr.w|-(a7)
003EEA|clr.w|-(a7)
003EEC|move.l|(a3), -(a7)
003EEE|jsr|$3f92.l
003EF4|addq.w|#$8, a7
003EF6|move.l|d0, $4(a4)
003EFA|move.l|$8(a5), $8(a4)
003F00|move.l|a5, $c(a4)
003F04|movea.l|a4, a5
003F06|move.l|$8(a5), -(a7)
003F0A|move.l|$4(a5), -(a7)
003F0E|move.w|$2(a5), -(a7)
003F12|move.l|a5, -(a7)
003F14|jsr|$3d74.l
003F1A|lea.l|$e(a7), a7
003F1E|move.l|a5, d0
003F20|movem.l|-$c(a6), a3-a5
003F26|unlk|a6
003F28|rts|
003F2A|link.w|a6, #$fff8
003F2E|movem.l|d7/a5, (a7)
003F32|movea.l|$8(a6), a5
003F36|tst.l|$4(a5)
003F3A|beq.b|$3f40
003F3C|moveq|#$7, d0
003F3E|bra.b|$3f6c
003F40|move.w|$2(a5), d0
003F44|move.w|d0, d7
003F46|cmpi.w|#$12, d0
003F4A|bne.b|$3f50
003F4C|moveq|#$5, d0
003F4E|bra.b|$3f6c
003F50|cmpi.w|#$11, d7
003F54|bne.b|$3f60
003F56|movea.l|$8(a5), a0
003F5A|move.w|$4(a0), d0
003F5E|bra.b|$3f6c
003F60|cmpi.w|#$c, d7
003F64|ble.b|$3f6a
003F66|moveq|#$d, d0
003F68|bra.b|$3f6c
003F6A|move.w|d7, d0
003F6C|movem.l|-$8(a6), d7/a5
003F72|unlk|a6
003F74|rts|
003F76|link.w|a6, #$0
003F7A|move.w|$a(a6), -(a7)
003F7E|move.w|$8(a6), -(a7)
003F82|moveq|#$41, d0
003F84|move.w|d0, -(a7)
003F86|jsr|$712.l
003F8C|addq.w|#$6, a7
003F8E|unlk|a6
003F90|rts|
003F92|link.w|a6, #$fffc
003F96|movem.l|a5, (a7)
003F9A|moveq|#$8, d0
003F9C|move.w|d0, -(a7)
003F9E|jsr|$3fc4.l
003FA4|addq.w|#$2, a7
003FA6|movea.l|d0, a5
003FA8|move.l|$8(a6), (a5)
003FAC|move.w|$c(a6), $4(a5)
003FB2|move.w|$e(a6), $6(a5)
003FB8|move.l|a5, d0
003FBA|movem.l|-$4(a6), a5
003FC0|unlk|a6
003FC2|rts|
003FC4|link.w|a6, #$fffc
003FC8|movem.l|a5, (a7)
003FCC|movea.l|$bf6c.l, a5
003FD2|movea.l|$bf6c.l, a0
003FD8|adda.w|$8(a6), a0
003FDC|move.l|a0, $bf6c.l
003FE2|cmpi.l|#$d2f8, $bf6c.l
003FEC|bls.b|$3ffc
003FEE|move.l|#$b347, -(a7)
003FF4|jsr|$7d2c.l
003FFA|addq.w|#$4, a7
003FFC|move.w|$8(a6), -(a7)
004000|move.l|a5, -(a7)
004002|jsr|$1508.l
004008|addq.w|#$6, a7
00400A|move.l|a5, d0
00400C|movem.l|-$4(a6), a5
004012|unlk|a6
004014|rts|
004016|link.w|a6, #$0
00401A|move.l|#$bf70, $bf6c.l
004024|unlk|a6
004026|rts|
004028|link.w|a6, #$fff8
00402C|movem.l|d7/a5, (a7)
004030|move.w|$8(a6), d7
004034|movea.l|$c(a6), a5
004038|moveq|#$ff, d0
00403A|move.w|d0, -(a7)
00403C|move.w|d7, -(a7)
00403E|move.l|a5, -(a7)
004040|jsr|$5d0.l
004046|addq.w|#$8, a7
004048|movea.l|d0, a5
00404A|move.w|d7, -(a7)
00404C|jsr|$79b0.l
004052|addq.w|#$2, a7
004054|cmpi.w|#$15, d7
004058|beq.b|$4060
00405A|cmpi.w|#$16, d7
00405E|bne.b|$406c
004060|move.w|$a(a6), -(a7)
004064|jsr|$7a1a.l
00406A|addq.w|#$2, a7
00406C|move.l|a5, -(a7)
00406E|jsr|$4080.l
004074|addq.w|#$4, a7
004076|movem.l|-$8(a6), d7/a5
00407C|unlk|a6
00407E|rts|
004080|link.w|a6, #$fff8
004084|movem.l|d7/a5, (a7)
004088|movea.l|$8(a6), a5
00408C|move.l|a5, d0
00408E|bne.b|$409e
004090|clr.w|-(a7)
004092|jsr|$7a1a.l
004098|addq.w|#$2, a7
00409A|bra.w|$4198
00409E|move.w|(a5), d7
0040A0|move.w|d7, -(a7)
0040A2|jsr|$7a1a.l
0040A8|addq.w|#$2, a7
0040AA|move.w|$2(a5), -(a7)
0040AE|jsr|$79b0.l
0040B4|addq.w|#$2, a7
0040B6|cmpi.w|#$9, $2(a5)
0040BC|bne.b|$40ce
0040BE|movea.l|$8(a5), a0
0040C2|move.w|$4(a0), -(a7)
0040C6|jsr|$7a1a.l
0040CC|addq.w|#$2, a7
0040CE|move.w|d7, d0
0040D0|movea.l|#$a422, a0
0040D6|move.w|#$9, d1
0040DA|bra.b|$40de
0040DC|addq.w|#$4, a0
0040DE|cmp.w|(a0)+, d0
0040E0|dbeq|d1, $40dc
0040E4|movea.l|(a0), a0
0040E6|jmp|(a0)
0040E8|bra.w|$4198
0040EC|move.w|$c(a5), -(a7)
0040F0|bra.b|$4092
0040F2|move.l|$c(a5), -(a7)
0040F6|jsr|$7a4a.l
0040FC|bra.w|$4196
004100|pea.l|$c(a5)
004104|jsr|$79f0.l
00410A|bra.w|$4196
00410E|move.w|$c(a5), -(a7)
004112|jsr|$7a1a.l
004118|addq.w|#$2, a7
00411A|cmpi.w|#$5, d7
00411E|beq.b|$4126
004120|cmpi.w|#$6, d7
004124|bne.b|$4198
004126|move.w|$e(a5), -(a7)
00412A|jsr|$79b0.l
004130|addq.w|#$2, a7
004132|cmpi.w|#$5, d7
004136|bne.b|$4140
004138|move.w|$10(a5), -(a7)
00413C|bra.w|$4092
004140|move.l|$10(a5), d0
004144|move.l|d0, -(a7)
004146|move.w|#$1a, d0
00414A|ext.l|d0
00414C|add.l|d0, (a7)
00414E|move.l|(a7)+, d0
004150|move.l|d0, -(a7)
004152|jsr|$7acc.l
004158|bra.b|$4196
00415A|move.b|$10(a5), d0
00415E|ext.w|d0
004160|move.w|d0, -(a7)
004162|jsr|$79b0.l
004168|addq.w|#$2, a7
00416A|move.b|$11(a5), d0
00416E|ext.w|d0
004170|move.w|d0, -(a7)
004172|jsr|$79b0.l
004178|addq.w|#$2, a7
00417A|move.l|$c(a5), -(a7)
00417E|bra.b|$4190
004180|move.l|$c(a5), -(a7)
004184|jsr|$4080.l
00418A|addq.w|#$4, a7
00418C|move.l|$10(a5), -(a7)
004190|jsr|$4080.l
004196|addq.w|#$4, a7
004198|movem.l|-$8(a6), d7/a5
00419E|unlk|a6
0041A0|rts|
0041A2|link.w|a6, #$ffec
0041A6|movem.l|d6-d7/a5, (a7)
0041AA|clr.w|d7
0041AC|movea.l|$a(a6), a0
0041B0|move.w|(a0), d0
0041B2|move.w|d0, d6
0041B4|cmpi.w|#$2, d6
0041B8|beq.b|$41ce
0041BA|cmpi.w|#$1, d6
0041BE|bne.w|$440c
0041C2|movea.l|$a(a6), a0
0041C6|tst.l|$4(a0)
0041CA|bne.w|$440c
0041CE|move.l|$a(a6), -(a7)
0041D2|jsr|$4418.l
0041D8|addq.w|#$4, a7
0041DA|move.l|d0, -$4(a6)
0041DE|cmpi.w|#$2, d6
0041E2|bne.b|$41e6
0041E4|addq.w|#$1, d7
0041E6|cmpi.w|#$37, $8(a6)
0041EC|bne.b|$421a
0041EE|movea.l|$e(a6), a0
0041F2|move.w|(a0), d0
0041F4|cmpi.w|#$38, d0
0041F8|bne.w|$440c
0041FC|tst.l|-$4(a6)
004200|beq.b|$420e
004202|movea.l|$e(a6), a0
004206|move.l|$c(a0), d0
00420A|bra.w|$440e
00420E|movea.l|$e(a6), a0
004212|move.l|$10(a0), d0
004216|bra.w|$440e
00421A|tst.l|$e(a6)
00421E|beq.b|$4242
004220|movea.l|$e(a6), a0
004224|move.w|(a0), d0
004226|move.w|d0, d6
004228|cmpi.w|#$2, d6
00422C|beq.b|$4242
00422E|cmpi.w|#$1, d6
004232|bne.w|$440c
004236|movea.l|$e(a6), a0
00423A|tst.l|$4(a0)
00423E|bne.w|$440c
004242|tst.l|$e(a6)
004246|beq.b|$4260
004248|move.l|$e(a6), -(a7)
00424C|jsr|$4418.l
004252|addq.w|#$4, a7
004254|move.l|d0, -$8(a6)
004258|cmpi.w|#$2, d6
00425C|bne.b|$4260
00425E|addq.w|#$1, d7
004260|move.w|$8(a6), d0
004264|subi.w|#$14, d0
004268|cmpi.w|#$2c, d0
00426C|bhi.w|$440c
004270|lsl.w|#$2, d0
004272|movea.w|d0, a0
004274|adda.l|#$a45e, a0
00427A|movea.l|(a0), a0
00427C|jmp|(a0)
00427E|moveq|#$14, d0
004280|move.w|d0, -(a7)
004282|jsr|$3fc4.l
004288|addq.w|#$2, a7
00428A|movea.l|d0, a5
00428C|tst.w|d7
00428E|beq.b|$42a6
004290|moveq|#$2, d0
004292|move.w|d0, (a5)
004294|moveq|#$8, d0
004296|move.w|d0, $2(a5)
00429A|move.l|-$4(a6), $c(a5)
0042A0|move.l|a5, d0
0042A2|bra.w|$440e
0042A6|moveq|#$1, d0
0042A8|move.w|d0, (a5)
0042AA|moveq|#$5, d0
0042AC|move.w|d0, $2(a5)
0042B0|move.w|-$2(a6), d0
0042B4|move.w|d0, $c(a5)
0042B8|bra.b|$42a0
0042BA|move.l|-$4(a6), d0
0042BE|not.l|d0
0042C0|move.l|d0, -$4(a6)
0042C4|bra.b|$427e
0042C6|tst.l|-$4(a6)
0042CA|bne.w|$4396
0042CE|moveq|#$1, d0
0042D0|ext.l|d0
0042D2|bra.b|$42c0
0042D4|move.l|-$4(a6), d0
0042D8|neg.l|d0
0042DA|bra.b|$42c0
0042DC|move.l|-$8(a6), d0
0042E0|add.l|d0, -$4(a6)
0042E4|bra.b|$427e
0042E6|move.l|-$8(a6), d0
0042EA|sub.l|d0, -$4(a6)
0042EE|bra.b|$427e
0042F0|pea.l|-$8(a6)
0042F4|move.l|-$4(a6), -(a7)
0042F8|jsr|$98ee.l
0042FE|addq.w|#$8, a7
004300|bra.b|$42c0
004302|tst.l|-$8(a6)
004306|bne.b|$431a
004308|move.l|#$b34e, -(a7)
00430E|jsr|$7b5a.l
004314|addq.w|#$4, a7
004316|bra.w|$440c
00431A|pea.l|-$8(a6)
00431E|move.l|-$4(a6), -(a7)
004322|jsr|$98aa.l
004328|bra.b|$42fe
00432A|tst.l|-$8(a6)
00432E|bne.b|$4338
004330|move.l|#$b35d, -(a7)
004336|bra.b|$430e
004338|pea.l|-$8(a6)
00433C|move.l|-$4(a6), -(a7)
004340|jsr|$9924.l
004346|bra.b|$42fe
004348|move.l|-$8(a6), d0
00434C|and.l|d0, -$4(a6)
004350|bra.w|$427e
004354|move.l|-$8(a6), d0
004358|or.l|d0, -$4(a6)
00435C|bra.w|$427e
004360|move.l|-$8(a6), d0
004364|eor.l|d0, -$4(a6)
004368|bra.w|$427e
00436C|move.w|-$6(a6), d0
004370|move.l|-$4(a6), d1
004374|lsl.l|d0, d1
004376|move.l|d1, -$4(a6)
00437A|bra.w|$427e
00437E|move.w|-$6(a6), d0
004382|move.l|-$4(a6), d1
004386|asr.l|d0, d1
004388|bra.b|$4376
00438A|move.l|-$4(a6), d0
00438E|cmp.l|-$8(a6), d0
004392|beq.w|$42ce
004396|clr.w|d0
004398|bra.w|$42d0
00439C|move.l|-$4(a6), d0
0043A0|cmp.l|-$8(a6), d0
0043A4|beq.b|$4396
0043A6|bra.w|$42ce
0043AA|move.l|-$4(a6), d0
0043AE|cmp.l|-$8(a6), d0
0043B2|bge.b|$4396
0043B4|bra.w|$42ce
0043B8|move.l|-$4(a6), d0
0043BC|cmp.l|-$8(a6), d0
0043C0|bgt.b|$4396
0043C2|bra.w|$42ce
0043C6|move.l|-$4(a6), d0
0043CA|cmp.l|-$8(a6), d0
0043CE|ble.b|$4396
0043D0|bra.w|$42ce
0043D4|move.l|-$4(a6), d0
0043D8|cmp.l|-$8(a6), d0
0043DC|blt.b|$4396
0043DE|bra.w|$42ce
0043E2|tst.l|-$4(a6)
0043E6|beq.b|$4408
0043E8|tst.l|-$8(a6)
0043EC|beq.b|$4408
0043EE|moveq|#$1, d0
0043F0|ext.l|d0
0043F2|move.l|d0, -$4(a6)
0043F6|clr.w|d7
0043F8|bra.w|$427e
0043FC|tst.l|-$4(a6)
004400|bne.b|$43ee
004402|tst.l|-$8(a6)
004406|bne.b|$43ee
004408|clr.w|d0
00440A|bra.b|$43f0
00440C|clr.l|d0
00440E|movem.l|-$14(a6), d6-d7/a5
004414|unlk|a6
004416|rts|
004418|link.w|a6, #$fff4
00441C|movem.l|d6-d7/a5, (a7)
004420|movea.l|$8(a6), a5
004424|move.w|(a5), d0
004426|move.w|d0, d7
004428|cmpi.w|#$1, d0
00442C|bne.b|$445c
00442E|tst.l|$4(a5)
004432|bne.b|$444c
004434|move.w|$2(a5), d0
004438|move.w|d0, d6
00443A|cmpi.w|#$2, d0
00443E|beq.b|$444c
004440|cmpi.w|#$4, d6
004444|beq.b|$444c
004446|cmpi.w|#$6, d6
00444A|bne.b|$4454
00444C|clr.l|d0
00444E|move.w|$c(a5), d0
004452|bra.b|$4476
004454|move.w|$c(a5), d0
004458|ext.l|d0
00445A|bra.b|$4476
00445C|cmpi.w|#$2, d7
004460|bne.b|$4468
004462|move.l|$c(a5), d0
004466|bra.b|$4476
004468|move.l|#$b36a, -(a7)
00446E|jsr|$7d08.l
004474|addq.w|#$4, a7
004476|movem.l|-$c(a6), d6-d7/a5
00447C|unlk|a6
00447E|rts|
004480|link.w|a6, #$ffe4
004484|movem.l|d7/a5, (a7)
004488|clr.w|d7
00448A|clr.w|-$2(a6)
00448E|clr.l|-$a(a6)
004492|clr.l|-$6(a6)
004496|clr.w|-$e(a6)
00449A|clr.w|-$c(a6)
00449E|clr.w|-$14(a6)
0044A2|clr.w|d0
0044A4|move.w|d0, -$12(a6)
0044A8|move.w|d0, -$10(a6)
0044AC|move.w|$d2f8.l, d0
0044B2|movea.l|#$a512, a0
0044B8|move.w|#$13, d1
0044BC|bra.b|$44c0
0044BE|addq.w|#$4, a0
0044C0|cmp.w|(a0)+, d0
0044C2|dbeq|d1, $44be
0044C6|movea.l|(a0), a0
0044C8|jmp|(a0)
0044CA|jsr|$5a80.l
0044D0|bra.b|$44ac
0044D2|addq.w|#$1, -$10(a6)
0044D6|bra.b|$44ca
0044D8|addq.w|#$1, -$12(a6)
0044DC|bra.b|$44ca
0044DE|addq.w|#$1, -$14(a6)
0044E2|bra.b|$44ca
0044E4|pea.l|-$a(a6)
0044E8|move.w|-$2(a6), -(a7)
0044EC|jsr|$473a.l
0044F2|addq.w|#$6, a7
0044F4|move.w|$d2f8.l, d1
0044FA|subi.w|#$96, d1
0044FE|ext.l|d1
004500|lsl.l|#$1, d1
004502|movea.l|d1, a0
004504|adda.l|#$b374, a0
00450A|move.w|(a0), d0
00450C|move.w|d0, -$2(a6)
004510|bra.b|$44ca
004512|pea.l|-$a(a6)
004516|move.w|-$2(a6), -(a7)
00451A|jsr|$473a.l
004520|addq.w|#$6, a7
004522|pea.l|-$a(a6)
004526|pea.l|-$2(a6)
00452A|jsr|$4a9e.l
004530|addq.w|#$8, a7
004532|bra.w|$44ac
004536|pea.l|-$a(a6)
00453A|move.w|-$2(a6), -(a7)
00453E|jsr|$473a.l
004544|addq.w|#$6, a7
004546|pea.l|-$a(a6)
00454A|pea.l|-$2(a6)
00454E|jsr|$5044.l
004554|bra.b|$4530
004556|tst.w|d7
004558|beq.b|$4568
00455A|move.l|#$b388, -(a7)
004560|jsr|$7b36.l
004566|addq.w|#$4, a7
004568|move.w|$d2f8.l, d1
00456E|subi.w|#$a1, d1
004572|ext.l|d1
004574|lsl.l|#$1, d1
004576|movea.l|d1, a0
004578|adda.l|#$b37e, a0
00457E|move.w|(a0), d0
004580|move.w|d0, d7
004582|bra.w|$44ca
004586|addq.w|#$1, -$c(a6)
00458A|bra.w|$44ca
00458E|addq.w|#$1, -$e(a6)
004592|bra.w|$44ca
004596|tst.w|-$2(a6)
00459A|bne.b|$45f4
00459C|clr.w|-(a7)
00459E|jsr|$1026.l
0045A4|addq.w|#$2, a7
0045A6|movea.l|d0, a5
0045A8|move.l|a5, d0
0045AA|beq.b|$45f4
0045AC|cmpi.b|#$b, $4(a5)
0045B2|bne.b|$45f4
0045B4|move.b|$5(a5), d0
0045B8|ext.w|d0
0045BA|move.w|d0, -$2(a6)
0045BE|move.l|$6(a5), -$6(a6)
0045C4|move.l|$a(a5), -$a(a6)
0045CA|ori.b|#$4, $11(a5)
0045D0|cmpi.w|#$d, -$2(a6)
0045D6|beq.b|$45ea
0045D8|cmpi.w|#$f, -$2(a6)
0045DE|beq.b|$45ea
0045E0|cmpi.w|#$11, -$2(a6)
0045E6|bne.w|$44ca
0045EA|movea.l|-$a(a6), a0
0045EE|addq.w|#$1, (a0)
0045F0|bra.w|$44ca
0045F4|move.w|-$10(a6), d0
0045F8|add.w|-$12(a6), d0
0045FC|cmpi.w|#$1, d0
004600|bgt.b|$4612
004602|cmpi.w|#$1, -$c(a6)
004608|bgt.b|$4612
00460A|cmpi.w|#$1, -$e(a6)
004610|ble.b|$4620
004612|move.l|#$b399, -(a7)
004618|jsr|$7b36.l
00461E|addq.w|#$4, a7
004620|tst.w|-$12(a6)
004624|beq.b|$4656
004626|cmpi.w|#$a, -$2(a6)
00462C|bne.b|$4636
00462E|moveq|#$b, d0
004630|move.w|d0, -$2(a6)
004634|bra.b|$4656
004636|tst.w|-$2(a6)
00463A|beq.b|$4644
00463C|cmpi.w|#$5, -$2(a6)
004642|bne.b|$4648
004644|moveq|#$8, d0
004646|bra.b|$4630
004648|move.l|#$b3ad, -(a7)
00464E|jsr|$7b36.l
004654|addq.w|#$4, a7
004656|tst.w|-$10(a6)
00465A|beq.b|$4680
00465C|tst.w|-$2(a6)
004660|beq.b|$466a
004662|cmpi.w|#$5, -$2(a6)
004668|bne.b|$4672
00466A|moveq|#$3, d0
00466C|move.w|d0, -$2(a6)
004670|bra.b|$4680
004672|move.l|#$b3c2, -(a7)
004678|jsr|$7b36.l
00467E|addq.w|#$4, a7
004680|tst.w|-$14(a6)
004684|beq.b|$46ae
004686|cmpi.w|#$8, -$2(a6)
00468C|ble.b|$469e
00468E|move.l|#$b3d8, -(a7)
004694|jsr|$7b36.l
00469A|addq.w|#$4, a7
00469C|bra.b|$46ae
00469E|tst.w|-$2(a6)
0046A2|bne.b|$46aa
0046A4|moveq|#$5, d0
0046A6|move.w|d0, -$2(a6)
0046AA|addq.w|#$1, -$2(a6)
0046AE|cmpi.w|#$2, -$2(a6)
0046B4|beq.b|$46ea
0046B6|cmpi.w|#$4, -$2(a6)
0046BC|beq.b|$46ea
0046BE|cmpi.w|#$9, -$2(a6)
0046C4|beq.b|$46ea
0046C6|cmpi.w|#$11, -$2(a6)
0046CC|beq.b|$46ea
0046CE|cmpi.w|#$12, -$2(a6)
0046D4|beq.b|$46ea
0046D6|cmpi.w|#$c, -$2(a6)
0046DC|beq.b|$46ea
0046DE|tst.w|-$c(a6)
0046E2|bne.b|$46ea
0046E4|tst.w|-$e(a6)
0046E8|beq.b|$46f0
0046EA|jsr|$250a.l
0046F0|movea.l|$8(a6), a0
0046F4|move.w|d7, (a0)
0046F6|movea.l|$c(a6), a0
0046FA|move.w|-$2(a6), (a0)
0046FE|movea.l|$10(a6), a0
004702|move.l|-$6(a6), (a0)
004706|movea.l|$14(a6), a0
00470A|move.l|-$a(a6), (a0)
00470E|movea.l|$18(a6), a0
004712|clr.w|(a0)
004714|tst.w|-$c(a6)
004718|beq.b|$4722
00471A|movea.l|$18(a6), a0
00471E|ori.w|#$1, (a0)
004722|tst.w|-$e(a6)
004726|beq.b|$4730
004728|movea.l|$18(a6), a0
00472C|ori.w|#$2, (a0)
004730|movem.l|-$1c(a6), d7/a5
004736|unlk|a6
004738|rts|
00473A|link.w|a6, #$fff8
00473E|movem.l|d7/a5, (a7)
004742|move.w|$8(a6), d7
004746|movea.l|$a(a6), a5
00474A|tst.w|d7
00474C|beq.b|$476a
00474E|move.l|#$b3f1, -(a7)
004754|jsr|$7b36.l
00475A|addq.w|#$4, a7
00475C|move.l|(a5), -(a7)
00475E|move.w|d7, -(a7)
004760|jsr|$e58.l
004766|addq.w|#$6, a7
004768|clr.l|(a5)
00476A|movem.l|-$8(a6), d7/a5
004770|unlk|a6
004772|rts|
004774|link.w|a6, #$ffee
004778|movem.l|a4-a5, (a7)
00477C|tst.w|$be4c.l
004782|bne.b|$47a4
004784|cmpi.w|#$4, $14(a6)
00478A|beq.b|$479c
00478C|cmpi.w|#$5, $14(a6)
004792|beq.b|$479c
004794|cmpi.w|#$3, $14(a6)
00479A|bne.b|$47a4
00479C|moveq|#$1, d0
00479E|move.w|d0, -$a(a6)
0047A2|bra.b|$47a8
0047A4|clr.w|-$a(a6)
0047A8|cmpi.w|#$16, $d2f8.l
0047B0|bne.b|$4830
0047B2|jsr|$5a80.l
0047B8|move.w|$16(a6), -(a7)
0047BC|move.w|$14(a6), -(a7)
0047C0|clr.l|-(a7)
0047C2|move.l|$c(a6), -(a7)
0047C6|move.l|$8(a6), -(a7)
0047CA|jsr|$4774.l
0047D0|lea.l|$10(a7), a7
0047D4|tst.w|d0
0047D6|beq.w|$4a92
0047DA|move.w|$14(a6), -(a7)
0047DE|clr.w|-(a7)
0047E0|movea.l|$c(a6), a0
0047E4|move.l|(a0), -(a7)
0047E6|jsr|$528c.l
0047EC|addq.w|#$8, a7
0047EE|movea.l|$c(a6), a0
0047F2|move.l|d0, (a0)
0047F4|tst.l|$10(a6)
0047F8|beq.b|$482a
0047FA|movea.l|$10(a6), a0
0047FE|move.w|$6(a0), -(a7)
004802|movea.l|$10(a6), a0
004806|move.w|$4(a0), -(a7)
00480A|movea.l|$c(a6), a0
00480E|move.l|(a0), -(a7)
004810|jsr|$528c.l
004816|addq.w|#$8, a7
004818|movea.l|$c(a6), a0
00481C|move.l|d0, (a0)
00481E|movea.l|$10(a6), a0
004822|move.l|(a0), d0
004824|move.l|d0, $10(a6)
004828|bra.b|$47f4
00482A|moveq|#$1, d0
00482C|bra.w|$4a94
004830|cmpi.w|#$6e, $d2f8.l
004838|bne.w|$49f6
00483C|jsr|$5a80.l
004842|move.w|$16(a6), -(a7)
004846|move.w|$14(a6), -(a7)
00484A|clr.l|-(a7)
00484C|move.l|$c(a6), -(a7)
004850|move.l|$8(a6), -(a7)
004854|jsr|$4774.l
00485A|lea.l|$10(a7), a7
00485E|tst.w|d0
004860|beq.w|$4a92
004864|moveq|#$6f, d0
004866|move.w|d0, -(a7)
004868|jsr|$23e8.l
00486E|addq.w|#$2, a7
004870|movea.l|$8(a6), a0
004874|move.l|(a0), d0
004876|movea.l|d0, a4
004878|movea.l|$c(a6), a0
00487C|move.l|(a0), d0
00487E|move.l|d0, -$4(a6)
004882|clr.w|-$a(a6)
004886|cmpi.w|#$6e, $d2f8.l
00488E|bne.w|$4970
004892|jsr|$5a80.l
004898|cmpi.w|#$1, -$a(a6)
00489E|bne.w|$494a
0048A2|clr.w|$bdd0.l
0048A8|cmpi.w|#$6f, $d2f8.l
0048B0|beq.w|$4946
0048B4|cmpi.w|#$70, $d2f8.l
0048BC|beq.b|$48ce
0048BE|move.l|#$b412, -(a7)
0048C4|jsr|$7b36.l
0048CA|addq.w|#$4, a7
0048CC|bra.b|$4946
0048CE|cmpi.w|#$1e, $bdd0.l
0048D6|blt.b|$48e6
0048D8|move.l|#$b435, -(a7)
0048DE|jsr|$7b9e.l
0048E4|addq.w|#$4, a7
0048E6|moveq|#$1, d0
0048E8|move.w|d0, -(a7)
0048EA|clr.w|-(a7)
0048EC|jsr|$1084.l
0048F2|addq.w|#$4, a7
0048F4|movea.l|d0, a5
0048F6|clr.w|-(a7)
0048F8|clr.l|-(a7)
0048FA|clr.l|-(a7)
0048FC|moveq|#$5, d0
0048FE|move.w|d0, -(a7)
004900|moveq|#$6, d0
004902|move.w|d0, -(a7)
004904|move.l|a5, -(a7)
004906|jsr|$1cd0.l
00490C|lea.l|$12(a7), a7
004910|movea.l|d0, a5
004912|move.w|$bdd0.l, d0
004918|addq.w|#$1, $bdd0.l
00491E|ext.l|d0
004920|lsl.l|#$2, d0
004922|movea.l|d0, a0
004924|adda.l|#$bdd2, a0
00492A|move.l|a5, (a0)
00492C|jsr|$5a80.l
004932|cmpi.w|#$3d, $d2f8.l
00493A|bne.b|$4946
00493C|jsr|$5a80.l
004942|bra.w|$48b4
004946|clr.w|-$a(a6)
00494A|moveq|#$6f, d0
00494C|move.w|d0, -(a7)
00494E|jsr|$23e8.l
004954|addq.w|#$2, a7
004956|clr.w|-(a7)
004958|moveq|#$1, d0
00495A|move.w|d0, -(a7)
00495C|move.l|-$4(a6), -(a7)
004960|jsr|$528c.l
004966|addq.w|#$8, a7
004968|move.l|d0, -$4(a6)
00496C|bra.w|$4886
004970|cmpi.w|#$6c, $d2f8.l
004978|bne.b|$49b2
00497A|jsr|$5a80.l
004980|clr.w|-$8(a6)
004984|cmpi.w|#$6d, $d2f8.l
00498C|beq.b|$499e
00498E|jsr|$4016.l
004994|jsr|$53da.l
00499A|move.w|d0, -$8(a6)
00499E|moveq|#$6d, d0
0049A0|move.w|d0, -(a7)
0049A2|jsr|$23e8.l
0049A8|addq.w|#$2, a7
0049AA|move.w|-$8(a6), -(a7)
0049AE|moveq|#$2, d0
0049B0|bra.b|$495a
0049B2|tst.l|$10(a6)
0049B6|beq.b|$49e4
0049B8|movea.l|$10(a6), a0
0049BC|move.w|$6(a0), -(a7)
0049C0|movea.l|$10(a6), a0
0049C4|move.w|$4(a0), -(a7)
0049C8|move.l|-$4(a6), -(a7)
0049CC|jsr|$528c.l
0049D2|addq.w|#$8, a7
0049D4|move.l|d0, -$4(a6)
0049D8|movea.l|$10(a6), a0
0049DC|move.l|(a0), d0
0049DE|move.l|d0, $10(a6)
0049E2|bra.b|$49b2
0049E4|movea.l|$8(a6), a0
0049E8|move.l|a4, (a0)
0049EA|movea.l|$c(a6), a0
0049EE|move.l|-$4(a6), (a0)
0049F2|bra.w|$482a
0049F6|cmpi.w|#$70, $d2f8.l
0049FE|bne.b|$4a5e
004A00|cmpi.w|#$6, $14(a6)
004A06|beq.b|$4a18
004A08|cmpi.w|#$13, $14(a6)
004A0E|beq.b|$4a18
004A10|cmpi.w|#$14, $14(a6)
004A16|bne.b|$4a20
004A18|moveq|#$1, d0
004A1A|move.w|d0, -$6(a6)
004A1E|bra.b|$4a3e
004A20|cmpi.w|#$4, $14(a6)
004A26|beq.b|$4a30
004A28|cmpi.w|#$5, $14(a6)
004A2E|bne.b|$4a36
004A30|clr.w|-$6(a6)
004A34|bra.b|$4a3e
004A36|move.w|$be4c.l, -$6(a6)
004A3E|move.w|-$6(a6), -(a7)
004A42|move.w|$16(a6), -(a7)
004A46|jsr|$1084.l
004A4C|addq.w|#$4, a7
004A4E|movea.l|d0, a4
004A50|clr.l|-$4(a6)
004A54|jsr|$5a80.l
004A5A|bra.w|$4886
004A5E|move.l|#$b400, -(a7)
004A64|jsr|$7b36.l
004A6A|addq.w|#$4, a7
004A6C|cmpi.w|#$ffff, $d2f8.l
004A74|beq.b|$4a92
004A76|cmpi.w|#$3d, $d2f8.l
004A7E|beq.b|$4a92
004A80|cmpi.w|#$66, $d2f8.l
004A88|beq.b|$4a92
004A8A|jsr|$601a.l
004A90|bra.b|$4a6c
004A92|clr.w|d0
004A94|movem.l|-$12(a6), a4-a5
004A9A|unlk|a6
004A9C|rts|
004A9E|link.w|a6, #$ffc4
004AA2|move.w|$a868.l, -$14(a6)
004AAA|move.b|$bdc9.l, d0
004AB0|ext.w|d0
004AB2|andi.w|#$2, d0
004AB6|bne.b|$4abe
004AB8|addq.w|#$1, $a868.l
004ABE|moveq|#$d, d0
004AC0|move.w|d0, -$4(a6)
004AC4|moveq|#$d, d0
004AC6|move.w|d0, -$e(a6)
004ACA|moveq|#$10, d0
004ACC|move.w|d0, -$a(a6)
004AD0|cmpi.w|#$9c, $d2f8.l
004AD8|bne.b|$4aec
004ADA|moveq|#$f, d0
004ADC|move.w|d0, -$4(a6)
004AE0|moveq|#$e, d0
004AE2|move.w|d0, -$e(a6)
004AE6|moveq|#$11, d0
004AE8|move.w|d0, -$a(a6)
004AEC|clr.l|-$18(a6)
004AF0|jsr|$5a80.l
004AF6|cmpi.w|#$70, $d2f8.l
004AFE|bne.w|$4bfe
004B02|moveq|#$2, d0
004B04|move.w|d0, -(a7)
004B06|jsr|$1026.l
004B0C|addq.w|#$2, a7
004B0E|move.l|d0, -$18(a6)
004B12|tst.l|-$18(a6)
004B16|bne.b|$4b2e
004B18|move.w|$be4c.l, -(a7)
004B1E|moveq|#$2, d0
004B20|move.w|d0, -(a7)
004B22|jsr|$1084.l
004B28|addq.w|#$4, a7
004B2A|move.l|d0, -$18(a6)
004B2E|jsr|$5a80.l
004B34|cmpi.w|#$6a, $d2f8.l
004B3C|beq.w|$4be8
004B40|movea.l|-$18(a6), a0
004B44|move.b|$4(a0), d0
004B48|ext.w|d0
004B4A|move.w|d0, -$2(a6)
004B4E|tst.w|-$2(a6)
004B52|bne.b|$4b6c
004B54|move.w|-$4(a6), d0
004B58|addq.w|#$1, d0
004B5A|movea.l|$8(a6), a0
004B5E|move.w|d0, (a0)
004B60|movea.l|$c(a6), a0
004B64|move.l|-$18(a6), (a0)
004B68|bra.w|$5040
004B6C|cmpi.w|#$d, -$2(a6)
004B72|beq.b|$4b7c
004B74|cmpi.w|#$e, -$2(a6)
004B7A|bne.b|$4bb6
004B7C|move.w|-$2(a6), d0
004B80|cmp.w|-$e(a6), d0
004B84|beq.b|$4b92
004B86|move.l|-$18(a6), -(a7)
004B8A|jsr|$5462.l
004B90|addq.w|#$4, a7
004B92|movea.l|$8(a6), a0
004B96|move.w|-$4(a6), (a0)
004B9A|movea.l|-$18(a6), a0
004B9E|move.l|$a(a0), d0
004BA2|movea.l|$c(a6), a0
004BA6|move.l|d0, (a0)
004BA8|movea.l|-$18(a6), a1
004BAC|movea.l|$a(a1), a0
004BB0|addq.w|#$1, (a0)
004BB2|bra.w|$5040
004BB6|move.l|-$18(a6), d0
004BBA|move.l|d0, -(a7)
004BBC|move.w|#$1a, d0
004BC0|ext.l|d0
004BC2|add.l|d0, (a7)
004BC4|move.l|(a7)+, d0
004BC6|move.l|d0, -(a7)
004BC8|move.l|#$b448, -(a7)
004BCE|jsr|$7b36.l
004BD4|addq.w|#$8, a7
004BD6|movea.l|$8(a6), a0
004BDA|moveq|#$5, d0
004BDC|move.w|d0, (a0)
004BDE|movea.l|$c(a6), a0
004BE2|clr.l|(a0)
004BE4|bra.w|$5040
004BE8|move.w|$be4c.l, -(a7)
004BEE|moveq|#$2, d0
004BF0|move.w|d0, -(a7)
004BF2|jsr|$1084.l
004BF8|addq.w|#$4, a7
004BFA|move.l|d0, -$18(a6)
004BFE|moveq|#$6a, d0
004C00|move.w|d0, -(a7)
004C02|jsr|$23e8.l
004C08|addq.w|#$2, a7
004C0A|moveq|#$6, d0
004C0C|move.w|d0, -(a7)
004C0E|jsr|$23b4.l
004C14|addq.w|#$2, a7
004C16|move.l|d0, -$30(a6)
004C1A|movea.l|-$30(a6), a0
004C1E|moveq|#$1, d0
004C20|move.w|d0, (a0)
004C22|movea.l|-$30(a6), a0
004C26|clr.w|$2(a0)
004C2A|clr.l|-$34(a6)
004C2E|clr.l|-$38(a6)
004C32|cmpi.w|#$ffff, $d2f8.l
004C3A|beq.w|$4f94
004C3E|cmpi.w|#$6b, $d2f8.l
004C46|beq.w|$4f94
004C4A|pea.l|-$12(a6)
004C4E|pea.l|-$2c(a6)
004C52|pea.l|-$24(a6)
004C56|pea.l|-$c(a6)
004C5A|pea.l|-$2(a6)
004C5E|jsr|$4480.l
004C64|lea.l|$14(a7), a7
004C68|tst.w|-$c(a6)
004C6C|bne.b|$4cd8
004C6E|cmpi.w|#$70, $d2f8.l
004C76|bne.b|$4c8e
004C78|move.l|#$bd3e, -(a7)
004C7E|move.l|#$b45a, -(a7)
004C84|jsr|$7b36.l
004C8A|addq.w|#$8, a7
004C8C|bra.b|$4c9c
004C8E|move.l|#$b475, -(a7)
004C94|jsr|$7b36.l
004C9A|addq.w|#$4, a7
004C9C|cmpi.w|#$ffff, $d2f8.l
004CA4|beq.b|$4cc2
004CA6|cmpi.w|#$6b, $d2f8.l
004CAE|beq.b|$4cc2
004CB0|cmpi.w|#$66, $d2f8.l
004CB8|beq.b|$4cc2
004CBA|jsr|$5a80.l
004CC0|bra.b|$4c9c
004CC2|cmpi.w|#$66, $d2f8.l
004CCA|bne.w|$4c32
004CCE|jsr|$5a80.l
004CD4|bra.w|$4c32
004CD8|tst.w|-$12(a6)
004CDC|bne.b|$4ce4
004CDE|tst.w|-$2(a6)
004CE2|beq.b|$4cf2
004CE4|move.l|#$b494, -(a7)
004CEA|jsr|$7b36.l
004CF0|addq.w|#$4, a7
004CF2|move.b|$bdc9.l, d0
004CF8|ext.w|d0
004CFA|andi.w|#$2, d0
004CFE|beq.w|$4dd2
004D02|cmpi.w|#$f, -$4(a6)
004D08|bne.w|$4dd2
004D0C|cmpi.w|#$d, -$c(a6)
004D12|bne.w|$4dd2
004D16|cmpi.w|#$66, $d2f8.l
004D1E|bne.w|$4dd2
004D22|jsr|$250a.l
004D28|jsr|$5a80.l
004D2E|movea.l|-$2c(a6), a0
004D32|clr.l|d0
004D34|move.w|$4(a0), d0
004D38|lsl.l|#$3, d0
004D3A|move.l|d0, -$3c(a6)
004D3E|move.l|-$3c(a6), d0
004D42|cmp.l|-$38(a6), d0
004D46|bls.b|$4d4e
004D48|move.l|-$3c(a6), -$38(a6)
004D4E|clr.w|-$6(a6)
004D52|movea.l|-$2c(a6), a0
004D56|move.w|-$6(a6), d0
004D5A|cmp.w|$2(a0), d0
004D5E|bge.w|$4c32
004D62|move.w|-$6(a6), d1
004D66|ext.l|d1
004D68|lsl.l|#$2, d1
004D6A|movea.l|d1, a0
004D6C|adda.l|-$2c(a6), a0
004D70|move.l|$6(a0), d0
004D74|move.l|d0, -$20(a6)
004D78|movea.l|-$30(a6), a0
004D7C|move.w|$2(a0), d0
004D80|move.w|d0, -$8(a6)
004D84|subq.w|#$1, -$8(a6)
004D88|blt.b|$4da2
004D8A|move.w|-$8(a6), d0
004D8E|ext.l|d0
004D90|lsl.l|#$2, d0
004D92|movea.l|d0, a0
004D94|adda.l|-$30(a6), a0
004D98|move.l|$6(a0), d0
004D9C|cmp.l|-$20(a6), d0
004DA0|bne.b|$4d84
004DA2|tst.w|-$8(a6)
004DA6|bge.b|$4dcc
004DA8|move.l|-$20(a6), -(a7)
004DAC|move.l|-$30(a6), -(a7)
004DB0|jsr|$5348.l
004DB6|addq.w|#$8, a7
004DB8|move.l|d0, -$30(a6)
004DBC|tst.l|-$18(a6)
004DC0|beq.b|$4dcc
004DC2|movea.l|-$20(a6), a0
004DC6|ori.b|#$8, $11(a0)
004DCC|addq.w|#$1, -$6(a6)
004DD0|bra.b|$4d52
004DD2|cmpi.w|#$38, $d2f8.l
004DDA|bne.b|$4e42
004DDC|jsr|$5a80.l
004DE2|jsr|$4016.l
004DE8|addq.w|#$1, $bdcc.l
004DEE|jsr|$3a0a.l
004DF4|move.w|d0, -$10(a6)
004DF8|subq.w|#$1, $bdcc.l
004DFE|tst.w|-$10(a6)
004E02|bge.b|$4e12
004E04|move.l|#$b4b8, -(a7)
004E0A|jsr|$7b36.l
004E10|addq.w|#$4, a7
004E12|move.l|-$34(a6), -(a7)
004E16|move.w|-$10(a6), -(a7)
004E1A|move.l|-$2c(a6), -(a7)
004E1E|clr.l|-(a7)
004E20|move.w|-$c(a6), -(a7)
004E24|jsr|$4f2.l
004E2A|lea.l|$10(a7), a7
004E2E|move.l|d0, -(a7)
004E30|move.w|-$10(a6), d0
004E34|ext.l|d0
004E36|add.l|d0, (a7)
004E38|move.l|(a7)+, d0
004E3A|move.l|d0, -$34(a6)
004E3E|bra.w|$4f44
004E42|move.w|-$14(a6), -(a7)
004E46|move.w|-$a(a6), -(a7)
004E4A|move.l|-$24(a6), -(a7)
004E4E|pea.l|-$28(a6)
004E52|pea.l|-$1c(a6)
004E56|jsr|$4774.l
004E5C|lea.l|$10(a7), a7
004E60|tst.w|d0
004E62|beq.w|$4f44
004E66|clr.w|-$10(a6)
004E6A|cmpi.w|#$38, $d2f8.l
004E72|bne.b|$4eaa
004E74|jsr|$5a80.l
004E7A|jsr|$4016.l
004E80|addq.w|#$1, $bdcc.l
004E86|jsr|$3a0a.l
004E8C|move.w|d0, -$10(a6)
004E90|subq.w|#$1, $bdcc.l
004E96|tst.w|-$10(a6)
004E9A|bgt.b|$4eaa
004E9C|move.l|#$b4cf, -(a7)
004EA2|jsr|$7b36.l
004EA8|addq.w|#$4, a7
004EAA|move.l|-$34(a6), -(a7)
004EAE|move.w|-$10(a6), -(a7)
004EB2|move.l|-$2c(a6), -(a7)
004EB6|move.l|-$28(a6), -(a7)
004EBA|move.w|-$c(a6), -(a7)
004EBE|jsr|$4f2.l
004EC4|lea.l|$10(a7), a7
004EC8|move.l|d0, -$34(a6)
004ECC|move.l|-$34(a6), -(a7)
004ED0|move.w|-$10(a6), -(a7)
004ED4|move.w|-$12(a6), -(a7)
004ED8|move.l|-$2c(a6), -(a7)
004EDC|move.l|-$28(a6), -(a7)
004EE0|move.w|-$c(a6), -(a7)
004EE4|move.w|-$a(a6), -(a7)
004EE8|move.l|-$1c(a6), -(a7)
004EEC|jsr|$1cd0.l
004EF2|lea.l|$18(a7), a7
004EF6|move.l|d0, -$1c(a6)
004EFA|move.l|-$1c(a6), -(a7)
004EFE|move.l|-$30(a6), -(a7)
004F02|jsr|$5348.l
004F08|addq.w|#$8, a7
004F0A|move.l|d0, -$30(a6)
004F0E|tst.l|-$18(a6)
004F12|beq.b|$4f1e
004F14|movea.l|-$1c(a6), a0
004F18|ori.b|#$8, $11(a0)
004F1E|tst.w|-$10(a6)
004F22|bne.b|$4f3a
004F24|move.l|-$1c(a6), -(a7)
004F28|jsr|$6b52.l
004F2E|addq.w|#$4, a7
004F30|swap|d0
004F32|clr.w|d0
004F34|swap|d0
004F36|lsl.l|#$3, d0
004F38|bra.b|$4f40
004F3A|clr.l|d0
004F3C|move.w|-$10(a6), d0
004F40|add.l|d0, -$34(a6)
004F44|cmpi.w|#$f, -$4(a6)
004F4A|bne.b|$4f60
004F4C|move.l|-$34(a6), d0
004F50|cmp.l|-$38(a6), d0
004F54|bls.b|$4f5c
004F56|move.l|-$34(a6), -$38(a6)
004F5C|clr.l|-$34(a6)
004F60|cmpi.w|#$3d, $d2f8.l
004F68|bne.b|$4f74
004F6A|jsr|$5a80.l
004F70|bra.w|$4dd2
004F74|move.l|-$2c(a6), -(a7)
004F78|move.w|-$c(a6), -(a7)
004F7C|jsr|$e58.l
004F82|addq.w|#$6, a7
004F84|moveq|#$66, d0
004F86|move.w|d0, -(a7)
004F88|jsr|$23e8.l
004F8E|addq.w|#$2, a7
004F90|bra.w|$4c32
004F94|moveq|#$6b, d0
004F96|move.w|d0, -(a7)
004F98|jsr|$23e8.l
004F9E|addq.w|#$2, a7
004FA0|cmpi.w|#$d, -$4(a6)
004FA6|bne.b|$4fae
004FA8|move.l|-$34(a6), -$38(a6)
004FAE|move.l|-$38(a6), d0
004FB2|addi.l|#$10, d0
004FB8|subq.l|#$1, d0
004FBA|lsr.l|#$4, d0
004FBC|move.l|d0, -$38(a6)
004FC0|move.l|-$38(a6), d0
004FC4|lsl.l|#$4, d0
004FC6|lsr.l|#$3, d0
004FC8|move.l|d0, -$38(a6)
004FCC|cmpi.l|#$7fff, -$38(a6)
004FD4|bls.b|$4ffe
004FD6|cmpi.w|#$d, -$4(a6)
004FDC|bne.b|$4fe6
004FDE|move.l|#$b4f4, -(a7)
004FE4|bra.b|$4fec
004FE6|move.l|#$b4fb, -(a7)
004FEC|move.l|#$b4df, -(a7)
004FF2|jsr|$7b36.l
004FF8|addq.w|#$8, a7
004FFA|clr.l|-$38(a6)
004FFE|move.w|-$36(a6), d0
005002|movea.l|-$30(a6), a0
005006|move.w|d0, $4(a0)
00500A|tst.l|-$18(a6)
00500E|beq.b|$5030
005010|clr.w|-(a7)
005012|move.l|-$30(a6), -(a7)
005016|clr.l|-(a7)
005018|clr.w|-(a7)
00501A|move.w|-$e(a6), -(a7)
00501E|move.l|-$18(a6), -(a7)
005022|jsr|$1cd0.l
005028|lea.l|$12(a7), a7
00502C|move.l|d0, -$18(a6)
005030|movea.l|$8(a6), a0
005034|move.w|-$4(a6), (a0)
005038|movea.l|$c(a6), a0
00503C|move.l|-$30(a6), (a0)
005040|unlk|a6
005042|rts|
005044|link.w|a6, #$ffee
005048|movem.l|a4-a5, (a7)
00504C|suba.l|a4, a4
00504E|jsr|$5a80.l
005054|cmpi.w|#$70, $d2f8.l
00505C|bne.w|$5114
005060|moveq|#$2, d0
005062|move.w|d0, -(a7)
005064|jsr|$1026.l
00506A|addq.w|#$2, a7
00506C|movea.l|d0, a4
00506E|jsr|$5a80.l
005074|cmpi.w|#$6a, $d2f8.l
00507C|beq.w|$5100
005080|move.l|a4, d0
005082|bne.b|$5098
005084|move.w|$be4c.l, -(a7)
00508A|moveq|#$2, d0
00508C|move.w|d0, -(a7)
00508E|jsr|$1084.l
005094|addq.w|#$4, a7
005096|movea.l|d0, a4
005098|move.b|$4(a4), d0
00509C|ext.w|d0
00509E|move.w|d0, -$6(a6)
0050A2|tst.w|-$6(a6)
0050A6|bne.b|$50ba
0050A8|movea.l|$8(a6), a0
0050AC|moveq|#$12, d0
0050AE|move.w|d0, (a0)
0050B0|movea.l|$c(a6), a0
0050B4|move.l|a4, (a0)
0050B6|bra.w|$5282
0050BA|cmpi.w|#$f, -$6(a6)
0050C0|bne.b|$50dc
0050C2|movea.l|$8(a6), a0
0050C6|moveq|#$11, d0
0050C8|move.w|d0, (a0)
0050CA|movea.l|$c(a6), a0
0050CE|move.l|$a(a4), (a0)
0050D2|movea.l|$a(a4), a0
0050D6|addq.w|#$1, (a0)
0050D8|bra.w|$5282
0050DC|pea.l|$1a(a4)
0050E0|move.l|#$b501, -(a7)
0050E6|jsr|$7b36.l
0050EC|addq.w|#$8, a7
0050EE|movea.l|$8(a6), a0
0050F2|moveq|#$5, d0
0050F4|move.w|d0, (a0)
0050F6|movea.l|$c(a6), a0
0050FA|clr.l|(a0)
0050FC|bra.w|$5282
005100|move.w|$be4c.l, -(a7)
005106|moveq|#$2, d0
005108|move.w|d0, -(a7)
00510A|jsr|$1084.l
005110|addq.w|#$4, a7
005112|movea.l|d0, a4
005114|moveq|#$6a, d0
005116|move.w|d0, -(a7)
005118|jsr|$23e8.l
00511E|addq.w|#$2, a7
005120|moveq|#$6, d0
005122|move.w|d0, -(a7)
005124|jsr|$23b4.l
00512A|addq.w|#$2, a7
00512C|move.l|d0, -$4(a6)
005130|movea.l|-$4(a6), a0
005134|moveq|#$1, d0
005136|move.w|d0, (a0)
005138|movea.l|-$4(a6), a0
00513C|clr.w|$2(a0)
005140|clr.w|-$8(a6)
005144|clr.w|-$a(a6)
005148|cmpi.w|#$ffff, $d2f8.l
005150|beq.b|$515c
005152|cmpi.w|#$6b, $d2f8.l
00515A|bne.b|$516e
00515C|move.l|#$b51b, -(a7)
005162|jsr|$7b36.l
005168|addq.w|#$4, a7
00516A|bra.w|$522c
00516E|cmpi.w|#$70, $d2f8.l
005176|beq.b|$518e
005178|move.l|#$b53e, -(a7)
00517E|jsr|$7b36.l
005184|addq.w|#$4, a7
005186|jsr|$601a.l
00518C|bra.b|$5148
00518E|clr.w|-(a7)
005190|clr.w|-(a7)
005192|jsr|$1084.l
005198|addq.w|#$4, a7
00519A|movea.l|d0, a5
00519C|jsr|$5a80.l
0051A2|cmpi.w|#$45, $d2f8.l
0051AA|bne.b|$51ce
0051AC|jsr|$5a80.l
0051B2|jsr|$4016.l
0051B8|addq.w|#$1, $bdcc.l
0051BE|jsr|$3a0a.l
0051C4|move.w|d0, -$8(a6)
0051C8|subq.w|#$1, $bdcc.l
0051CE|move.w|-$8(a6), d0
0051D2|cmp.w|-$a(a6), d0
0051D6|ble.b|$51de
0051D8|move.w|-$8(a6), -$a(a6)
0051DE|move.l|a5, -(a7)
0051E0|move.l|-$4(a6), -(a7)
0051E4|jsr|$5348.l
0051EA|addq.w|#$8, a7
0051EC|move.l|d0, -$4(a6)
0051F0|move.w|-$8(a6), -(a7)
0051F4|clr.w|-(a7)
0051F6|clr.l|-(a7)
0051F8|clr.l|-(a7)
0051FA|clr.w|-(a7)
0051FC|moveq|#$12, d0
0051FE|move.w|d0, -(a7)
005200|move.l|a5, -(a7)
005202|jsr|$1cd0.l
005208|lea.l|$14(a7), a7
00520C|movea.l|d0, a5
00520E|addq.w|#$1, -$8(a6)
005212|cmpi.w|#$6b, $d2f8.l
00521A|beq.b|$522c
00521C|moveq|#$3d, d0
00521E|move.w|d0, -(a7)
005220|jsr|$23e8.l
005226|addq.w|#$2, a7
005228|bra.w|$5148
00522C|cmpi.w|#$6b, $d2f8.l
005234|bne.b|$523c
005236|jsr|$5a80.l
00523C|cmpi.w|#$ff, -$a(a6)
005242|ble.b|$5248
005244|moveq|#$5, d0
005246|bra.b|$524a
005248|moveq|#$2, d0
00524A|movea.l|-$4(a6), a0
00524E|move.w|d0, $4(a0)
005252|move.l|a4, d0
005254|beq.b|$5272
005256|clr.w|-(a7)
005258|move.l|-$4(a6), -(a7)
00525C|clr.l|-(a7)
00525E|clr.w|-(a7)
005260|moveq|#$f, d0
005262|move.w|d0, -(a7)
005264|move.l|a4, -(a7)
005266|jsr|$1cd0.l
00526C|lea.l|$12(a7), a7
005270|movea.l|d0, a4
005272|movea.l|$8(a6), a0
005276|moveq|#$11, d0
005278|move.w|d0, (a0)
00527A|movea.l|$c(a6), a0
00527E|move.l|-$4(a6), (a0)
005282|movem.l|-$12(a6), a4-a5
005288|unlk|a6
00528A|rts|
00528C|link.w|a6, #$fff8
005290|movem.l|a4-a5, (a7)
005294|moveq|#$8, d0
005296|move.w|d0, -(a7)
005298|jsr|$23b4.l
00529E|addq.w|#$2, a7
0052A0|movea.l|d0, a5
0052A2|clr.l|(a5)
0052A4|move.w|$c(a6), $4(a5)
0052AA|move.w|$e(a6), $6(a5)
0052B0|movea.l|$8(a6), a4
0052B4|move.l|a4, d0
0052B6|bne.b|$52bc
0052B8|move.l|a5, d0
0052BA|bra.b|$52ca
0052BC|tst.l|(a4)
0052BE|beq.b|$52c4
0052C0|movea.l|(a4), a4
0052C2|bra.b|$52bc
0052C4|move.l|a5, (a4)
0052C6|move.l|$8(a6), d0
0052CA|movem.l|-$8(a6), a4-a5
0052D0|unlk|a6
0052D2|rts|
0052D4|link.w|a6, #$fffc
0052D8|movem.l|a5, (a7)
0052DC|movea.l|$8(a6), a5
0052E0|move.l|a5, d0
0052E2|beq.b|$52f8
0052E4|move.l|(a5), -(a7)
0052E6|jsr|$52d4.l
0052EC|addq.w|#$4, a7
0052EE|move.l|a5, -(a7)
0052F0|jsr|$7f62.l
0052F6|addq.w|#$4, a7
0052F8|movem.l|-$4(a6), a5
0052FE|unlk|a6
005300|rts|
005302|link.w|a6, #$fff8
005306|movem.l|a4-a5, (a7)
00530A|movea.l|$8(a6), a5
00530E|move.l|a5, d0
005310|bne.b|$5316
005312|clr.l|d0
005314|bra.b|$533e
005316|moveq|#$8, d0
005318|move.w|d0, -(a7)
00531A|jsr|$23b4.l
005320|addq.w|#$2, a7
005322|movea.l|d0, a4
005324|move.l|(a5), -(a7)
005326|jsr|$5302.l
00532C|addq.w|#$4, a7
00532E|move.l|d0, (a4)
005330|move.w|$4(a5), $4(a4)
005336|move.w|$6(a5), $6(a4)
00533C|move.l|a4, d0
00533E|movem.l|-$8(a6), a4-a5
005344|unlk|a6
005346|rts|
005348|link.w|a6, #$fff4
00534C|movem.l|d7/a4-a5, (a7)
005350|movea.l|$8(a6), a5
005354|move.w|$2(a5), d7
005358|move.w|d7, d0
00535A|ext.l|d0
00535C|divs.w|#$10, d0
005360|swap|d0
005362|tst.w|d0
005364|bne.b|$53ba
005366|movea.l|a5, a4
005368|move.w|d7, d0
00536A|addi.w|#$10, d0
00536E|lsl.w|#$2, d0
005370|addq.w|#$6, d0
005372|move.w|d0, -(a7)
005374|jsr|$23b4.l
00537A|addq.w|#$2, a7
00537C|movea.l|d0, a5
00537E|move.w|(a4), (a5)
005380|move.w|$4(a4), $4(a5)
005386|move.w|d7, $2(a5)
00538A|subq.w|#$1, d7
00538C|blt.b|$53ac
00538E|move.w|d7, d1
005390|ext.l|d1
005392|lsl.l|#$2, d1
005394|movea.l|d1, a1
005396|adda.l|a5, a1
005398|move.w|d7, d1
00539A|ext.l|d1
00539C|lsl.l|#$2, d1
00539E|movea.l|d1, a0
0053A0|adda.l|a4, a0
0053A2|move.l|$6(a0), d0
0053A6|move.l|d0, $6(a1)
0053AA|bra.b|$538a
0053AC|move.l|a4, -(a7)
0053AE|jsr|$7f62.l
0053B4|addq.w|#$4, a7
0053B6|move.w|$2(a5), d7
0053BA|move.w|d7, d0
0053BC|ext.l|d0
0053BE|lsl.l|#$2, d0
0053C0|movea.l|d0, a0
0053C2|adda.l|a5, a0
0053C4|move.l|$c(a6), $6(a0)
0053CA|addq.w|#$1, $2(a5)
0053CE|move.l|a5, d0
0053D0|movem.l|-$c(a6), d7/a4-a5
0053D6|unlk|a6
0053D8|rts|
0053DA|link.w|a6, #$fff4
0053DE|movem.l|d6-d7/a5, (a7)
0053E2|jsr|$252e.l
0053E8|movea.l|d0, a5
0053EA|cmpi.w|#$1, (a5)
0053EE|bne.b|$543c
0053F0|move.w|$c(a5), d0
0053F4|ext.l|d0
0053F6|move.l|d0, d6
0053F8|move.l|a5, -(a7)
0053FA|jsr|$3f2a.l
005400|addq.w|#$4, a7
005402|move.w|d0, d7
005404|cmpi.w|#$1, d7
005408|beq.b|$541c
00540A|cmpi.w|#$3, d7
00540E|beq.b|$541c
005410|cmpi.w|#$5, d7
005414|beq.b|$541c
005416|cmpi.w|#$8, d7
00541A|bne.b|$5428
00541C|tst.l|d6
00541E|bge.b|$5428
005420|move.l|#$b57e, -(a7)
005426|bra.b|$544e
005428|cmpi.l|#$ffff, d6
00542E|ble.b|$5438
005430|move.l|#$b59b, -(a7)
005436|bra.b|$544e
005438|move.w|d6, d0
00543A|bra.b|$5458
00543C|cmpi.w|#$2, (a5)
005440|bne.b|$5448
005442|move.l|$c(a5), d6
005446|bra.b|$53f8
005448|move.l|#$b55f, -(a7)
00544E|jsr|$7b36.l
005454|addq.w|#$4, a7
005456|clr.w|d0
005458|movem.l|-$c(a6), d6-d7/a5
00545E|unlk|a6
005460|rts|
005462|link.w|a6, #$fff8
005466|movem.l|a4-a5, (a7)
00546A|movea.l|$8(a6), a5
00546E|movea.l|#$b5b1, a4
005474|cmpi.b|#$e, $4(a5)
00547A|bne.b|$5482
00547C|movea.l|#$b5bb, a4
005482|move.l|a4, -(a7)
005484|pea.l|$1a(a5)
005488|move.l|#$b5c1, -(a7)
00548E|jsr|$7b36.l
005494|lea.l|$c(a7), a7
005498|movem.l|-$8(a6), a4-a5
00549E|unlk|a6
0054A0|rts|
0054A2|link.w|a6, #$ffe0
0054A6|movem.l|d7/a4-a5, (a7)
0054AA|movea.l|$8(a6), a5
0054AE|movea.l|$c(a6), a4
0054B2|move.b|$5(a5), d0
0054B6|ext.w|d0
0054B8|move.w|d0, d7
0054BA|move.l|a4, -(a7)
0054BC|move.l|a5, -(a7)
0054BE|jsr|$6c02.l
0054C4|addq.w|#$8, a7
0054C6|move.w|d0, -$a(a6)
0054CA|move.l|a4, -$4(a6)
0054CE|move.l|a4, d0
0054D0|beq.b|$54fa
0054D2|cmpi.w|#$2, $4(a4)
0054D8|bne.b|$54fa
0054DA|move.l|(a4), -$4(a6)
0054DE|tst.w|-$a(a6)
0054E2|bne.b|$54fe
0054E4|tst.w|$12(a6)
0054E8|bne.b|$54fe
0054EA|move.l|#$b5d2, -(a7)
0054F0|jsr|$7b36.l
0054F6|addq.w|#$4, a7
0054F8|bra.b|$54fe
0054FA|clr.w|$12(a6)
0054FE|clr.w|-$12(a6)
005502|move.l|-$4(a6), -(a7)
005506|move.l|a5, -(a7)
005508|jsr|$6c02.l
00550E|addq.w|#$8, a7
005510|move.w|d0, -$10(a6)
005514|tst.w|-$10(a6)
005518|beq.b|$552c
00551A|move.w|-$a(a6), d0
00551E|andi.l|#$ffff, d0
005524|divu.w|-$10(a6), d0
005528|move.w|d0, -$12(a6)
00552C|clr.w|-$c(a6)
005530|cmpi.w|#$6a, $d2f8.l
005538|bne.b|$5556
00553A|move.l|a4, d0
00553C|bne.b|$554c
00553E|move.w|d7, -(a7)
005540|jsr|$22da.l
005546|addq.w|#$2, a7
005548|tst.w|d0
00554A|bne.b|$5556
00554C|addq.w|#$1, -$c(a6)
005550|jsr|$5a80.l
005556|clr.w|-$14(a6)
00555A|cmpi.w|#$6b, $d2f8.l
005562|beq.w|$56ac
005566|tst.l|-$4(a6)
00556A|bne.b|$558c
00556C|move.w|d7, -(a7)
00556E|jsr|$22da.l
005574|addq.w|#$2, a7
005576|tst.w|d0
005578|beq.b|$558c
00557A|move.w|$10(a6), -(a7)
00557E|move.l|a5, -(a7)
005580|jsr|$573e.l
005586|addq.w|#$6, a7
005588|bra.w|$567c
00558C|tst.l|-$4(a6)
005590|beq.b|$55ba
005592|movea.l|-$4(a6), a0
005596|move.w|$4(a0), d0
00559A|cmpi.w|#$2, d0
00559E|bne.b|$55ba
0055A0|clr.w|-(a7)
0055A2|move.w|$10(a6), -(a7)
0055A6|move.l|-$4(a6), -(a7)
0055AA|move.l|a5, -(a7)
0055AC|jsr|$54a2.l
0055B2|lea.l|$c(a7), a7
0055B6|bra.w|$567c
0055BA|cmpi.w|#$73, $d2f8.l
0055C2|bne.w|$5648
0055C6|cmpi.w|#$5, d7
0055CA|bge.b|$5648
0055CC|tst.l|-$4(a6)
0055D0|bne.b|$5648
0055D2|moveq|#$22, d0
0055D4|move.w|d0, -(a7)
0055D6|jsr|$6042.l
0055DC|addq.w|#$2, a7
0055DE|move.w|d0, -$e(a6)
0055E2|blt.b|$5616
0055E4|jsr|$4016.l
0055EA|move.l|-$4(a6), -(a7)
0055EE|move.l|a5, -(a7)
0055F0|move.w|$10(a6), -(a7)
0055F4|move.w|-$e(a6), -(a7)
0055F8|jsr|$3c22.l
0055FE|addq.w|#$2, a7
005600|move.l|d0, -(a7)
005602|jsr|$5998.l
005608|lea.l|$e(a7), a7
00560C|addq.w|#$1, -$14(a6)
005610|addq.w|#$1, $10(a6)
005614|bra.b|$55d2
005616|jsr|$4016.l
00561C|move.l|-$4(a6), -(a7)
005620|move.l|a5, -(a7)
005622|move.w|$10(a6), -(a7)
005626|clr.w|-(a7)
005628|jsr|$3c22.l
00562E|addq.w|#$2, a7
005630|move.l|d0, -(a7)
005632|jsr|$5998.l
005638|lea.l|$e(a7), a7
00563C|addq.w|#$1, -$14(a6)
005640|jsr|$5a80.l
005646|bra.b|$56ac
005648|jsr|$4016.l
00564E|addq.w|#$1, $bdcc.l
005654|jsr|$252e.l
00565A|move.l|d0, -$8(a6)
00565E|subq.w|#$1, $bdcc.l
005664|move.l|-$4(a6), -(a7)
005668|move.l|a5, -(a7)
00566A|move.w|$10(a6), -(a7)
00566E|move.l|-$8(a6), -(a7)
005672|jsr|$5998.l
005678|lea.l|$e(a7), a7
00567C|addq.w|#$1, -$14(a6)
005680|move.w|-$10(a6), d0
005684|add.w|d0, $10(a6)
005688|cmpi.w|#$3d, $d2f8.l
005690|bne.b|$56ac
005692|move.w|-$14(a6), d0
005696|cmp.w|-$12(a6), d0
00569A|blt.b|$56a2
00569C|tst.w|$12(a6)
0056A0|beq.b|$56ac
0056A2|jsr|$593c.l
0056A8|bra.w|$555a
0056AC|tst.w|-$c(a6)
0056B0|beq.b|$56be
0056B2|moveq|#$6b, d0
0056B4|move.w|d0, -(a7)
0056B6|jsr|$23e8.l
0056BC|addq.w|#$2, a7
0056BE|move.w|-$14(a6), d0
0056C2|cmp.w|-$12(a6), d0
0056C6|bge.b|$570c
0056C8|move.b|$4(a5), d0
0056CC|ext.w|d0
0056CE|move.w|d0, -$e(a6)
0056D2|cmpi.w|#$4, -$e(a6)
0056D8|beq.b|$56ea
0056DA|cmpi.w|#$2, -$e(a6)
0056E0|beq.b|$56ea
0056E2|cmpi.w|#$3, -$e(a6)
0056E8|bne.b|$570c
0056EA|moveq|#$6, d0
0056EC|move.w|d0, -(a7)
0056EE|jsr|$79b0.l
0056F4|addq.w|#$2, a7
0056F6|move.w|-$12(a6), d0
0056FA|sub.w|-$14(a6), d0
0056FE|muls.w|-$10(a6), d0
005702|move.w|d0, -(a7)
005704|jsr|$7a1a.l
00570A|addq.w|#$2, a7
00570C|move.w|-$14(a6), d0
005710|cmp.w|-$12(a6), d0
005714|ble.b|$5734
005716|tst.w|$12(a6)
00571A|bne.b|$572a
00571C|move.l|#$b5e9, -(a7)
005722|jsr|$7b36.l
005728|addq.w|#$4, a7
00572A|move.l|a4, d0
00572C|beq.b|$5734
00572E|move.w|-$14(a6), $6(a4)
005734|movem.l|-$20(a6), d7/a4-a5
00573A|unlk|a6
00573C|rts|
00573E|link.w|a6, #$ffce
005742|movem.l|d7/a4-a5, (a7)
005746|movea.l|$8(a6), a0
00574A|move.b|$4(a0), d0
00574E|ext.w|d0
005750|move.w|d0, -$4(a6)
005754|movea.l|$8(a6), a0
005758|move.b|$5(a0), d0
00575C|ext.w|d0
00575E|move.w|d0, -$6(a6)
005762|cmpi.w|#$f, -$6(a6)
005768|beq.b|$5772
00576A|cmpi.w|#$10, -$6(a6)
005770|bne.b|$5780
005772|move.l|#$b5ff, -(a7)
005778|jsr|$7b36.l
00577E|addq.w|#$4, a7
005780|cmpi.w|#$e, -$6(a6)
005786|beq.w|$5932
00578A|cmpi.w|#$10, -$6(a6)
005790|beq.w|$5932
005794|movea.l|$8(a6), a0
005798|move.l|$a(a0), d0
00579C|movea.l|d0, a4
00579E|move.w|-$4(a6), d0
0057A2|move.b|d0, -$22(a6)
0057A6|movea.l|$8(a6), a0
0057AA|move.w|$18(a0), d0
0057AE|move.w|d0, -$e(a6)
0057B2|clr.w|-$2(a6)
0057B6|cmpi.w|#$6a, $d2f8.l
0057BE|bne.b|$57ca
0057C0|addq.w|#$1, -$2(a6)
0057C4|jsr|$5a80.l
0057CA|clr.w|-$8(a6)
0057CE|clr.w|d0
0057D0|move.w|d0, d7
0057D2|move.w|d0, -$c(a6)
0057D6|cmpi.w|#$6b, $d2f8.l
0057DE|beq.w|$58de
0057E2|cmp.w|$2(a4), d7
0057E6|blt.b|$5814
0057E8|tst.w|-$8(a6)
0057EC|bne.b|$5800
0057EE|move.l|#$b618, -(a7)
0057F4|jsr|$7b36.l
0057FA|addq.w|#$4, a7
0057FC|addq.w|#$1, -$8(a6)
005800|moveq|#$5, d0
005802|move.b|d0, -$21(a6)
005806|clr.l|-$1c(a6)
00580A|clr.l|-$20(a6)
00580E|clr.w|-$a(a6)
005812|bra.b|$5890
005814|move.w|d7, d1
005816|addq.w|#$1, d7
005818|ext.l|d1
00581A|lsl.l|#$2, d1
00581C|movea.l|d1, a0
00581E|adda.l|a4, a0
005820|move.l|$6(a0), d0
005824|movea.l|d0, a5
005826|move.b|$5(a5), -$21(a6)
00582C|move.l|$6(a5), -$20(a6)
005832|move.l|$a(a5), -$1c(a6)
005838|move.w|$18(a5), -$a(a6)
00583E|tst.b|$12(a5)
005842|beq.b|$5852
005844|move.l|#$b638, -(a7)
00584A|jsr|$7b36.l
005850|addq.w|#$4, a7
005852|pea.l|-$26(a6)
005856|jsr|$5962.l
00585C|addq.w|#$4, a7
00585E|tst.w|d0
005860|bne.b|$5890
005862|move.w|-$c(a6), d0
005866|cmp.w|-$a(a6), d0
00586A|beq.b|$5890
00586C|moveq|#$6, d0
00586E|move.w|d0, -(a7)
005870|jsr|$79b0.l
005876|addq.w|#$2, a7
005878|move.w|-$a(a6), d0
00587C|sub.w|-$c(a6), d0
005880|move.w|d0, -(a7)
005882|jsr|$7a1a.l
005888|addq.w|#$2, a7
00588A|move.w|-$a(a6), -$c(a6)
005890|clr.w|-(a7)
005892|move.w|-$a(a6), d0
005896|add.w|$c(a6), d0
00589A|move.w|d0, -(a7)
00589C|move.l|-$20(a6), -(a7)
0058A0|pea.l|-$26(a6)
0058A4|jsr|$54a2.l
0058AA|lea.l|$c(a7), a7
0058AE|pea.l|-$26(a6)
0058B2|jsr|$6b52.l
0058B8|addq.w|#$4, a7
0058BA|add.w|d0, -$c(a6)
0058BE|cmpi.w|#$3d, $d2f8.l
0058C6|bne.b|$58de
0058C8|cmp.w|$2(a4), d7
0058CC|blt.b|$58d4
0058CE|tst.w|-$2(a6)
0058D2|beq.b|$58de
0058D4|jsr|$593c.l
0058DA|bra.w|$57d6
0058DE|tst.w|-$2(a6)
0058E2|beq.b|$58f0
0058E4|moveq|#$6b, d0
0058E6|move.w|d0, -(a7)
0058E8|jsr|$23e8.l
0058EE|addq.w|#$2, a7
0058F0|cmpi.w|#$d, -$6(a6)
0058F6|bne.b|$5932
0058F8|cmpi.w|#$4, -$4(a6)
0058FE|beq.b|$5910
005900|cmpi.w|#$2, -$4(a6)
005906|beq.b|$5910
005908|cmpi.w|#$3, -$4(a6)
00590E|bne.b|$5932
005910|move.w|$4(a4), d0
005914|sub.w|-$c(a6), d0
005918|move.w|d0, d7
00591A|ble.b|$5932
00591C|moveq|#$6, d0
00591E|move.w|d0, -(a7)
005920|jsr|$79b0.l
005926|addq.w|#$2, a7
005928|move.w|d7, -(a7)
00592A|jsr|$7a1a.l
005930|addq.w|#$2, a7
005932|movem.l|-$32(a6), d7/a4-a5
005938|unlk|a6
00593A|rts|
00593C|link.w|a6, #$0
005940|jsr|$5a80.l
005946|cmpi.w|#$6b, $d2f8.l
00594E|bne.b|$595e
005950|move.l|#$b651, -(a7)
005956|jsr|$7b5a.l
00595C|addq.w|#$4, a7
00595E|unlk|a6
005960|rts|
005962|link.w|a6, #$fff8
005966|movem.l|d7/a5, (a7)
00596A|movea.l|$8(a6), a5
00596E|move.b|$4(a5), d0
005972|ext.w|d0
005974|move.w|d0, d7
005976|cmpi.w|#$1, d7
00597A|beq.b|$5988
00597C|cmpi.w|#$13, d7
005980|beq.b|$5988
005982|cmpi.w|#$c, d7
005986|bne.b|$598c
005988|moveq|#$1, d0
00598A|bra.b|$598e
00598C|clr.w|d0
00598E|movem.l|-$8(a6), d7/a5
005994|unlk|a6
005996|rts|
005998|link.w|a6, #$fff4
00599C|movem.l|a3-a5, (a7)
0059A0|movea.l|$8(a6), a5
0059A4|movea.l|$e(a6), a4
0059A8|move.l|a4, -(a7)
0059AA|jsr|$5962.l
0059B0|addq.w|#$4, a7
0059B2|tst.w|d0
0059B4|beq.b|$59ce
0059B6|move.l|a5, -(a7)
0059B8|move.w|$c(a6), -(a7)
0059BC|move.l|$12(a6), -(a7)
0059C0|move.l|a4, -(a7)
0059C2|jsr|$5a14.l
0059C8|lea.l|$e(a7), a7
0059CC|bra.b|$5a0a
0059CE|moveq|#$14, d0
0059D0|move.w|d0, -(a7)
0059D2|jsr|$3fc4.l
0059D8|addq.w|#$2, a7
0059DA|movea.l|d0, a3
0059DC|moveq|#$47, d0
0059DE|move.w|d0, (a3)
0059E0|move.b|$5(a4), d0
0059E4|ext.w|d0
0059E6|move.w|d0, $2(a3)
0059EA|move.l|$12(a6), $4(a3)
0059F0|move.l|$a(a4), $8(a3)
0059F6|move.l|a5, $c(a3)
0059FA|move.l|a3, -(a7)
0059FC|clr.w|-(a7)
0059FE|moveq|#$12, d0
005A00|move.w|d0, -(a7)
005A02|jsr|$4028.l
005A08|addq.w|#$8, a7
005A0A|movem.l|-$c(a6), a3-a5
005A10|unlk|a6
005A12|rts|
005A14|link.w|a6, #$fff0
005A18|movem.l|a3-a5, (a7)
005A1C|movea.l|$8(a6), a5
005A20|movea.l|$12(a6), a4
005A24|move.l|$6(a5), -$4(a6)
005A2A|move.l|$c(a6), $6(a5)
005A30|move.l|a5, -(a7)
005A32|jsr|$3b50.l
005A38|addq.w|#$4, a7
005A3A|movea.l|d0, a3
005A3C|move.l|-$4(a6), $6(a5)
005A42|cmpi.b|#$c, $4(a5)
005A48|beq.b|$5a52
005A4A|move.w|$10(a6), d0
005A4E|add.w|d0, $c(a3)
005A52|move.l|a4, -(a7)
005A54|move.l|a3, -(a7)
005A56|moveq|#$45, d0
005A58|move.w|d0, -(a7)
005A5A|jsr|$30cc.l
005A60|lea.l|$a(a7), a7
005A64|movea.l|d0, a4
005A66|move.l|a4, -(a7)
005A68|clr.w|-(a7)
005A6A|moveq|#$f, d0
005A6C|move.w|d0, -(a7)
005A6E|jsr|$4028.l
005A74|addq.w|#$8, a7
005A76|movem.l|-$10(a6), a3-a5
005A7C|unlk|a6
005A7E|rts|
005A80|link.w|a6, #$ffb0
005A84|movem.l|d6-d7/a4-a5, (a7)
005A88|move.l|$bdbe.l, -(a7)
005A8E|jsr|$84fe.l
005A94|addq.w|#$4, a7
005A96|move.w|d0, d7
005A98|cmpi.w|#$ffff, d0
005A9C|bne.b|$5aaa
005A9E|moveq|#$ff, d0
005AA0|move.w|d0, $d2f8.l
005AA6|bra.w|$5f72
005AAA|movea.w|d7, a0
005AAC|adda.l|#$b676, a0
005AB2|clr.w|d0
005AB4|move.b|(a0), d0
005AB6|move.w|d0, $d2f8.l
005ABC|movea.l|#$a58a, a0
005AC2|move.w|#$10, d1
005AC6|bra.b|$5aca
005AC8|addq.w|#$4, a0
005ACA|cmp.w|(a0)+, d0
005ACC|dbeq|d1, $5ac8
005AD0|movea.l|(a0), a0
005AD2|jmp|(a0)
005AD4|bra.w|$5f44
005AD8|move.w|d7, -(a7)
005ADA|move.l|#$b6f6, -(a7)
005AE0|jsr|$7b36.l
005AE6|addq.w|#$6, a7
005AE8|cmpi.w|#$a, d7
005AEC|bne.b|$5a88
005AEE|addq.w|#$1, $a866.l
005AF4|bra.b|$5a88
005AF6|move.l|$bdbe.l, -(a7)
005AFC|jsr|$84fe.l
005B02|addq.w|#$4, a7
005B04|move.w|d0, d7
005B06|cmpi.w|#$20, d0
005B0A|beq.b|$5af6
005B0C|cmpi.w|#$9, d7
005B10|beq.b|$5af6
005B12|movea.w|d7, a0
005B14|adda.l|#$b676, a0
005B1A|cmpi.b|#$71, (a0)
005B1E|beq.b|$5b5e
005B20|move.l|#$b715, -(a7)
005B26|jsr|$7b36.l
005B2C|addq.w|#$4, a7
005B2E|move.l|$bdbe.l, -(a7)
005B34|jsr|$84fe.l
005B3A|addq.w|#$4, a7
005B3C|move.w|d0, d7
005B3E|cmpi.w|#$a, d0
005B42|beq.b|$5b4a
005B44|cmpi.w|#$ffff, d7
005B48|bne.b|$5b2e
005B4A|move.l|$bdbe.l, -(a7)
005B50|move.w|d7, -(a7)
005B52|jsr|$8544.l
005B58|addq.w|#$6, a7
005B5A|bra.w|$5a88
005B5E|clr.w|$a866.l
005B64|cmpi.w|#$ffff, d7
005B68|beq.b|$5ba2
005B6A|movea.w|d7, a0
005B6C|adda.l|#$b676, a0
005B72|cmpi.b|#$71, (a0)
005B76|bne.b|$5ba2
005B78|move.w|$a866.l, d1
005B7E|muls.w|#$a, d1
005B82|move.w|d7, d0
005B84|add.w|d1, d0
005B86|subi.w|#$30, d0
005B8A|move.w|d0, $a866.l
005B90|move.l|$bdbe.l, -(a7)
005B96|jsr|$84fe.l
005B9C|addq.w|#$4, a7
005B9E|move.w|d0, d7
005BA0|bra.b|$5b64
005BA2|cmpi.w|#$20, d7
005BA6|beq.b|$5bae
005BA8|cmpi.w|#$9, d7
005BAC|bne.b|$5bc0
005BAE|move.l|$bdbe.l, -(a7)
005BB4|jsr|$84fe.l
005BBA|addq.w|#$4, a7
005BBC|move.w|d0, d7
005BBE|bra.b|$5ba2
005BC0|movea.l|#$bcfe, a4
005BC6|cmpi.w|#$a, d7
005BCA|beq.b|$5be8
005BCC|cmpa.l|#$bd3d, a4
005BD2|bcc.b|$5bd6
005BD4|move.b|d7, (a4)+
005BD6|move.l|$bdbe.l, -(a7)
005BDC|jsr|$84fe.l
005BE2|addq.w|#$4, a7
005BE4|move.w|d0, d7
005BE6|bra.b|$5bc6
005BE8|clr.b|(a4)
005BEA|moveq|#$d, d0
005BEC|move.w|d0, -(a7)
005BEE|jsr|$79b0.l
005BF4|addq.w|#$2, a7
005BF6|move.w|$a866.l, -(a7)
005BFC|jsr|$7a1a.l
005C02|addq.w|#$2, a7
005C04|moveq|#$1, d0
005C06|move.w|d0, -(a7)
005C08|jsr|$79b0.l
005C0E|addq.w|#$2, a7
005C10|move.l|#$bcfe, -(a7)
005C16|jsr|$7b0c.l
005C1C|addq.w|#$4, a7
005C1E|tst.w|$be4a.l
005C24|bne.b|$5c58
005C26|moveq|#$1, d0
005C28|move.w|d0, $be4a.l
005C2E|move.l|#$bcfe, -(a7)
005C34|pea.l|-$40(a6)
005C38|jsr|$63d6.l
005C3E|addq.w|#$8, a7
005C40|moveq|#$18, d0
005C42|move.w|d0, -(a7)
005C44|jsr|$79b0.l
005C4A|addq.w|#$2, a7
005C4C|pea.l|-$40(a6)
005C50|jsr|$7b0c.l
005C56|addq.w|#$4, a7
005C58|move.l|#$bcfe, -(a7)
005C5E|jsr|$1528.l
005C64|addq.w|#$4, a7
005C66|bra.w|$5a88
005C6A|clr.w|d6
005C6C|moveq|#$27, d0
005C6E|move.w|d0, -(a7)
005C70|jsr|$6042.l
005C76|addq.w|#$2, a7
005C78|move.w|d0, d7
005C7A|blt.b|$5c86
005C7C|move.w|d7, $be4e.l
005C82|addq.w|#$1, d6
005C84|bra.b|$5c6c
005C86|cmpi.w|#$1, d6
005C8A|beq.b|$5c9a
005C8C|move.l|#$b729, -(a7)
005C92|jsr|$7b36.l
005C98|addq.w|#$4, a7
005C9A|moveq|#$1, d0
005C9C|move.w|d0, $d2f8.l
005CA2|bra.w|$5f44
005CA6|moveq|#$2a, d0
005CA8|move.w|d0, -(a7)
005CAA|jsr|$5f7c.l
005CB0|addq.w|#$2, a7
005CB2|tst.w|d0
005CB4|beq.w|$5f44
005CB8|moveq|#$1, d6
005CBA|tst.w|d6
005CBC|beq.b|$5d24
005CBE|move.l|$bdbe.l, -(a7)
005CC4|jsr|$84fe.l
005CCA|addq.w|#$4, a7
005CCC|move.w|d0, d7
005CCE|cmpi.w|#$ffff, d0
005CD2|beq.b|$5d24
005CD4|cmpi.w|#$2a, d7
005CD8|bne.b|$5cee
005CDA|moveq|#$2f, d0
005CDC|move.w|d0, -(a7)
005CDE|jsr|$5f7c.l
005CE4|addq.w|#$2, a7
005CE6|tst.w|d0
005CE8|beq.b|$5cee
005CEA|subq.w|#$1, d6
005CEC|bra.b|$5cba
005CEE|cmpi.w|#$2f, d7
005CF2|bne.b|$5d16
005CF4|moveq|#$2a, d0
005CF6|move.w|d0, -(a7)
005CF8|jsr|$5f7c.l
005CFE|addq.w|#$2, a7
005D00|tst.w|d0
005D02|beq.b|$5d16
005D04|move.l|#$b744, -(a7)
005D0A|jsr|$7b5a.l
005D10|addq.w|#$4, a7
005D12|addq.w|#$1, d6
005D14|bra.b|$5cba
005D16|cmpi.w|#$a, d7
005D1A|bne.b|$5cba
005D1C|addq.w|#$1, $a866.l
005D22|bra.b|$5cba
005D24|cmpi.w|#$ffff, d7
005D28|bne.w|$5a88
005D2C|move.l|#$b754, -(a7)
005D32|jsr|$7b36.l
005D38|addq.w|#$4, a7
005D3A|moveq|#$ff, d0
005D3C|bra.w|$5c9c
005D40|moveq|#$2b, d0
005D42|move.w|d0, -(a7)
005D44|jsr|$5f7c.l
005D4A|addq.w|#$2, a7
005D4C|tst.w|d0
005D4E|beq.w|$5f44
005D52|moveq|#$39, d0
005D54|bra.w|$5c9c
005D58|moveq|#$2d, d0
005D5A|move.w|d0, -(a7)
005D5C|jsr|$5f7c.l
005D62|addq.w|#$2, a7
005D64|tst.w|d0
005D66|beq.b|$5d6e
005D68|moveq|#$3a, d0
005D6A|bra.w|$5c9c
005D6E|moveq|#$3e, d0
005D70|move.w|d0, -(a7)
005D72|jsr|$5f7c.l
005D78|addq.w|#$2, a7
005D7A|tst.w|d0
005D7C|beq.w|$5f44
005D80|moveq|#$65, d0
005D82|bra.w|$5c9c
005D86|moveq|#$3d, d0
005D88|move.w|d0, -(a7)
005D8A|jsr|$5f7c.l
005D90|addq.w|#$2, a7
005D92|tst.w|d0
005D94|beq.b|$5d9c
005D96|moveq|#$2c, d0
005D98|bra.w|$5c9c
005D9C|moveq|#$3c, d0
005D9E|move.w|d0, -(a7)
005DA0|jsr|$5f7c.l
005DA6|addq.w|#$2, a7
005DA8|tst.w|d0
005DAA|beq.w|$5f44
005DAE|moveq|#$1c, d0
005DB0|bra.w|$5c9c
005DB4|moveq|#$3d, d0
005DB6|move.w|d0, -(a7)
005DB8|jsr|$5f7c.l
005DBE|addq.w|#$2, a7
005DC0|tst.w|d0
005DC2|beq.b|$5dca
005DC4|moveq|#$2b, d0
005DC6|bra.w|$5c9c
005DCA|moveq|#$3e, d0
005DCC|move.w|d0, -(a7)
005DCE|jsr|$5f7c.l
005DD4|addq.w|#$2, a7
005DD6|tst.w|d0
005DD8|beq.w|$5f44
005DDC|moveq|#$1d, d0
005DDE|bra.w|$5c9c
005DE2|moveq|#$3d, d0
005DE4|move.w|d0, -(a7)
005DE6|jsr|$5f7c.l
005DEC|addq.w|#$2, a7
005DEE|tst.w|d0
005DF0|beq.w|$5f44
005DF4|moveq|#$28, d0
005DF6|bra.w|$5c9c
005DFA|moveq|#$3d, d0
005DFC|move.w|d0, -(a7)
005DFE|jsr|$5f7c.l
005E04|addq.w|#$2, a7
005E06|tst.w|d0
005E08|beq.w|$5f44
005E0C|moveq|#$29, d0
005E0E|bra.w|$5c9c
005E12|moveq|#$26, d0
005E14|move.w|d0, -(a7)
005E16|jsr|$5f7c.l
005E1C|addq.w|#$2, a7
005E1E|tst.w|d0
005E20|beq.w|$5f44
005E24|moveq|#$3f, d0
005E26|bra.w|$5c9c
005E2A|moveq|#$7c, d0
005E2C|move.w|d0, -(a7)
005E2E|jsr|$5f7c.l
005E34|addq.w|#$2, a7
005E36|tst.w|d0
005E38|beq.w|$5f44
005E3C|moveq|#$40, d0
005E3E|bra.w|$5c9c
005E42|move.l|$bdbe.l, -(a7)
005E48|jsr|$84fe.l
005E4E|addq.w|#$4, a7
005E50|move.w|d0, d7
005E52|cmpi.w|#$ffff, d7
005E56|beq.b|$5e66
005E58|movea.w|d7, a0
005E5A|adda.l|#$b676, a0
005E60|cmpi.b|#$71, (a0)
005E64|beq.b|$5e7a
005E66|move.l|$bdbe.l, -(a7)
005E6C|move.w|d7, -(a7)
005E6E|jsr|$8544.l
005E74|addq.w|#$6, a7
005E76|bra.w|$5f44
005E7A|moveq|#$1, d0
005E7C|move.w|d0, -(a7)
005E7E|move.w|d7, -(a7)
005E80|jsr|$6144.l
005E86|addq.w|#$4, a7
005E88|bra.w|$5f44
005E8C|clr.w|-(a7)
005E8E|bra.b|$5e7e
005E90|movea.l|#$bd3e, a4
005E96|clr.w|$be5c.l
005E9C|cmpa.l|#$bdbd, a4
005EA2|bcc.b|$5eac
005EA4|move.b|d7, (a4)+
005EA6|add.w|d7, $be5c.l
005EAC|move.l|$bdbe.l, -(a7)
005EB2|jsr|$84fe.l
005EB8|addq.w|#$4, a7
005EBA|move.w|d0, d7
005EBC|cmpi.w|#$ffff, d7
005EC0|beq.b|$5ede
005EC2|movea.w|d7, a0
005EC4|adda.l|#$b676, a0
005ECA|cmpi.b|#$70, (a0)
005ECE|beq.b|$5e9c
005ED0|movea.w|d7, a0
005ED2|adda.l|#$b676, a0
005ED8|cmpi.b|#$71, (a0)
005EDC|beq.b|$5e9c
005EDE|move.l|$bdbe.l, -(a7)
005EE4|move.w|d7, -(a7)
005EE6|jsr|$8544.l
005EEC|addq.w|#$6, a7
005EEE|clr.b|(a4)
005EF0|andi.w|#$3f, $be5c.l
005EF8|move.w|$be5c.l, d1
005EFE|ext.l|d1
005F00|lsl.l|#$2, d1
005F02|movea.l|d1, a0
005F04|adda.l|#$be5e, a0
005F0A|move.l|(a0), d0
005F0C|movea.l|d0, a5
005F0E|move.l|a5, d0
005F10|beq.b|$5f44
005F12|cmpi.b|#$a, $4(a5)
005F18|bne.b|$5f44
005F1A|pea.l|$1a(a5)
005F1E|move.l|#$bd3e, -(a7)
005F24|jsr|$7fc8.l
005F2A|addq.w|#$8, a7
005F2C|tst.w|d0
005F2E|bne.b|$5f40
005F30|move.w|$18(a5), $d2f8.l
005F38|move.w|$d2f8.l, d0
005F3E|bra.b|$5f72
005F40|movea.l|(a5), a5
005F42|bra.b|$5f0e
005F44|cmpi.w|#$14, $d2f8.l
005F4C|blt.b|$5f38
005F4E|cmpi.w|#$1d, $d2f8.l
005F56|bgt.b|$5f38
005F58|moveq|#$3d, d0
005F5A|move.w|d0, -(a7)
005F5C|jsr|$5f7c.l
005F62|addq.w|#$2, a7
005F64|tst.w|d0
005F66|beq.b|$5f38
005F68|addi.w|#$a, $d2f8.l
005F70|bra.b|$5f38
005F72|movem.l|-$50(a6), d6-d7/a4-a5
005F78|unlk|a6
005F7A|rts|
005F7C|link.w|a6, #$fffc
005F80|movem.l|d7, (a7)
005F84|move.l|$bdbe.l, -(a7)
005F8A|jsr|$84fe.l
005F90|addq.w|#$4, a7
005F92|move.w|d0, d7
005F94|cmp.w|$8(a6), d0
005F98|bne.b|$5f9e
005F9A|moveq|#$1, d0
005F9C|bra.b|$5fb0
005F9E|move.l|$bdbe.l, -(a7)
005FA4|move.w|d7, -(a7)
005FA6|jsr|$8544.l
005FAC|addq.w|#$6, a7
005FAE|clr.w|d0
005FB0|movem.l|-$4(a6), d7
005FB6|unlk|a6
005FB8|rts|
005FBA|link.w|a6, #$fffc
005FBE|movem.l|d7, (a7)
005FC2|move.l|$bdbe.l, -(a7)
005FC8|jsr|$84fe.l
005FCE|addq.w|#$4, a7
005FD0|move.w|d0, d7
005FD2|cmpi.w|#$ffff, d0
005FD6|beq.b|$600e
005FD8|movea.w|d7, a0
005FDA|adda.l|#$b676, a0
005FE0|cmpi.b|#$69, (a0)
005FE4|beq.b|$6000
005FE6|move.l|$bdbe.l, -(a7)
005FEC|move.w|d7, -(a7)
005FEE|jsr|$8544.l
005FF4|addq.w|#$6, a7
005FF6|cmp.w|$8(a6), d7
005FFA|bne.b|$600e
005FFC|moveq|#$1, d0
005FFE|bra.b|$6010
006000|cmpi.w|#$a, d7
006004|bne.b|$5fc2
006006|addq.w|#$1, $a866.l
00600C|bra.b|$5fc2
00600E|clr.w|d0
006010|movem.l|-$4(a6), d7
006016|unlk|a6
006018|rts|
00601A|link.w|a6, #$0
00601E|cmpi.w|#$73, $d2f8.l
006026|bne.b|$6038
006028|moveq|#$22, d0
00602A|move.w|d0, -(a7)
00602C|jsr|$6042.l
006032|addq.w|#$2, a7
006034|tst.w|d0
006036|bge.b|$6028
006038|jsr|$5a80.l
00603E|unlk|a6
006040|rts|
006042|link.w|a6, #$fff4
006046|movem.l|d5-d7, (a7)
00604A|move.l|$bdbe.l, -(a7)
006050|jsr|$84fe.l
006056|addq.w|#$4, a7
006058|move.w|d0, d7
00605A|cmp.w|$8(a6), d0
00605E|bne.b|$6066
006060|moveq|#$ff, d0
006062|bra.w|$613a
006066|cmpi.w|#$ffff, d7
00606A|beq.b|$6072
00606C|cmpi.w|#$a, d7
006070|bne.b|$6092
006072|move.l|$bdbe.l, -(a7)
006078|move.w|d7, -(a7)
00607A|jsr|$8544.l
006080|addq.w|#$6, a7
006082|move.l|#$b76f, -(a7)
006088|jsr|$7b36.l
00608E|addq.w|#$4, a7
006090|bra.b|$6060
006092|cmpi.w|#$5c, d7
006096|bne.w|$6138
00609A|move.l|$bdbe.l, -(a7)
0060A0|jsr|$84fe.l
0060A6|addq.w|#$4, a7
0060A8|move.w|d0, d7
0060AA|move.w|d7, d0
0060AC|movea.l|#$a5f0, a0
0060B2|move.w|#$10, d1
0060B6|bra.b|$60ba
0060B8|addq.w|#$4, a0
0060BA|cmp.w|(a0)+, d0
0060BC|dbeq|d1, $60b8
0060C0|movea.l|(a0), a0
0060C2|jmp|(a0)
0060C4|bra.b|$6138
0060C6|addq.w|#$1, $a866.l
0060CC|bra.w|$604a
0060D0|moveq|#$7, d7
0060D2|bra.b|$6138
0060D4|moveq|#$8, d7
0060D6|bra.b|$6138
0060D8|moveq|#$c, d7
0060DA|bra.b|$6138
0060DC|moveq|#$a, d7
0060DE|bra.b|$6138
0060E0|moveq|#$d, d7
0060E2|bra.b|$6138
0060E4|moveq|#$9, d7
0060E6|bra.b|$6138
0060E8|moveq|#$b, d7
0060EA|bra.b|$6138
0060EC|clr.w|d6
0060EE|clr.w|d5
0060F0|addq.w|#$1, d6
0060F2|move.w|d6, d0
0060F4|cmpi.w|#$3, d0
0060F8|bgt.b|$6126
0060FA|cmpi.w|#$30, d7
0060FE|blt.b|$6126
006100|cmpi.w|#$37, d7
006104|bgt.b|$6126
006106|move.w|d5, d1
006108|lsl.w|#$3, d1
00610A|move.w|d7, d0
00610C|add.w|d1, d0
00610E|subi.w|#$30, d0
006112|move.w|d0, d5
006114|move.l|$bdbe.l, -(a7)
00611A|jsr|$84fe.l
006120|addq.w|#$4, a7
006122|move.w|d0, d7
006124|bra.b|$60f0
006126|move.l|$bdbe.l, -(a7)
00612C|move.w|d7, -(a7)
00612E|jsr|$8544.l
006134|addq.w|#$6, a7
006136|move.w|d5, d7
006138|move.w|d7, d0
00613A|movem.l|-$c(a6), d5-d7
006140|unlk|a6
006142|rts|
006144|link.w|a6, #$ffc0
006148|movem.l|d7/a5, (a7)
00614C|move.w|$8(a6), d7
006150|clr.w|-$2(a6)
006154|clr.w|-$6(a6)
006158|moveq|#$1, d0
00615A|move.w|d0, -$4(a6)
00615E|moveq|#$a, d0
006160|move.w|d0, -$8(a6)
006164|lea.l|-$30(a6), a5
006168|clr.l|-$34(a6)
00616C|tst.w|$a(a6)
006170|beq.b|$6176
006172|moveq|#$2e, d0
006174|move.b|d0, (a5)+
006176|tst.w|$a(a6)
00617A|bne.b|$61c4
00617C|cmpi.w|#$30, d7
006180|bne.b|$61c4
006182|moveq|#$8, d0
006184|move.w|d0, -$8(a6)
006188|move.l|$bdbe.l, -(a7)
00618E|jsr|$84fe.l
006194|addq.w|#$4, a7
006196|move.w|d0, d7
006198|cmpi.w|#$ffff, d0
00619C|beq.b|$61c2
00619E|cmpi.w|#$78, d7
0061A2|beq.b|$61aa
0061A4|cmpi.w|#$58, d7
0061A8|bne.b|$61b2
0061AA|moveq|#$10, d0
0061AC|move.w|d0, -$8(a6)
0061B0|bra.b|$61c2
0061B2|move.l|$bdbe.l, -(a7)
0061B8|move.w|d7, -(a7)
0061BA|jsr|$8544.l
0061C0|addq.w|#$6, a7
0061C2|moveq|#$30, d7
0061C4|cmpi.w|#$10, -$8(a6)
0061CA|beq.w|$627c
0061CE|cmpi.w|#$2e, d7
0061D2|bne.w|$627c
0061D6|tst.w|$a(a6)
0061DA|bne.w|$62f2
0061DE|moveq|#$1, d0
0061E0|move.w|d0, $a(a6)
0061E4|move.l|a6, d0
0061E6|move.l|d0, -(a7)
0061E8|move.w|#$9, d0
0061EC|ext.l|d0
0061EE|sub.l|d0, (a7)
0061F0|move.l|(a7)+, d0
0061F2|cmp.l|a5, d0
0061F4|bls.b|$61fa
0061F6|move.b|d7, (a5)+
0061F8|bra.b|$6200
0061FA|moveq|#$1, d0
0061FC|move.w|d0, -$6(a6)
006200|cmpi.w|#$8, -$8(a6)
006206|bne.b|$6210
006208|move.l|-$34(a6), d0
00620C|lsl.l|#$3, d0
00620E|bra.b|$622e
006210|cmpi.w|#$a, -$8(a6)
006216|bne.b|$6228
006218|move.l|-$34(a6), d1
00621C|lsl.l|#$1, d1
00621E|move.l|-$34(a6), d0
006222|lsl.l|#$3, d0
006224|add.l|d1, d0
006226|bra.b|$622e
006228|move.l|-$34(a6), d0
00622C|lsl.l|#$4, d0
00622E|move.l|d0, -$34(a6)
006232|cmpi.w|#$41, d7
006236|blt.b|$6244
006238|cmpi.w|#$46, d7
00623C|bgt.b|$6244
00623E|subi.w|#$37, d7
006242|bra.b|$625a
006244|cmpi.w|#$61, d7
006248|blt.b|$6256
00624A|cmpi.w|#$66, d7
00624E|bgt.b|$6256
006250|subi.w|#$57, d7
006254|bra.b|$625a
006256|subi.w|#$30, d7
00625A|move.w|d7, d0
00625C|ext.l|d0
00625E|add.l|d0, -$34(a6)
006262|move.l|$bdbe.l, -(a7)
006268|jsr|$84fe.l
00626E|addq.w|#$4, a7
006270|move.w|d0, d7
006272|cmpi.w|#$ffff, d0
006276|bne.w|$61c4
00627A|bra.b|$62f2
00627C|cmpi.w|#$2b, d7
006280|beq.b|$6288
006282|cmpi.w|#$2d, d7
006286|bne.b|$6298
006288|tst.w|-$4(a6)
00628C|bne.b|$62f2
00628E|moveq|#$1, d0
006290|move.w|d0, -$4(a6)
006294|bra.w|$61e4
006298|cmpi.w|#$10, -$8(a6)
00629E|beq.b|$62c0
0062A0|cmpi.w|#$65, d7
0062A4|beq.b|$62ac
0062A6|cmpi.w|#$45, d7
0062AA|bne.b|$62c0
0062AC|tst.w|-$2(a6)
0062B0|bne.b|$62f2
0062B2|moveq|#$1, d0
0062B4|move.w|d0, -$2(a6)
0062B8|clr.w|-$4(a6)
0062BC|bra.w|$61e4
0062C0|cmpi.w|#$30, d7
0062C4|blt.b|$62ce
0062C6|cmpi.w|#$39, d7
0062CA|ble.w|$61e4
0062CE|cmpi.w|#$10, -$8(a6)
0062D4|bne.b|$62f2
0062D6|cmpi.w|#$41, d7
0062DA|blt.b|$62e4
0062DC|cmpi.w|#$46, d7
0062E0|ble.w|$61e4
0062E4|cmpi.w|#$61, d7
0062E8|blt.b|$62f2
0062EA|cmpi.w|#$66, d7
0062EE|ble.w|$61e4
0062F2|clr.b|(a5)
0062F4|tst.w|$a(a6)
0062F8|bne.b|$6300
0062FA|tst.w|-$2(a6)
0062FE|beq.b|$633c
006300|move.l|$bdbe.l, -(a7)
006306|move.w|d7, -(a7)
006308|jsr|$8544.l
00630E|addq.w|#$6, a7
006310|tst.w|-$6(a6)
006314|beq.b|$6324
006316|move.l|#$b79a, -(a7)
00631C|jsr|$7b36.l
006322|addq.w|#$4, a7
006324|pea.l|-$30(a6)
006328|move.l|#$be54, -(a7)
00632E|jsr|$643c.l
006334|addq.w|#$8, a7
006336|moveq|#$3, d0
006338|bra.w|$63c6
00633C|cmpi.w|#$6c, d7
006340|beq.b|$6348
006342|cmpi.w|#$4c, d7
006346|bne.b|$6354
006348|move.l|-$34(a6), $be50.l
006350|moveq|#$2, d0
006352|bra.b|$63c6
006354|move.l|$bdbe.l, -(a7)
00635A|move.w|d7, -(a7)
00635C|jsr|$8544.l
006362|addq.w|#$6, a7
006364|cmpi.w|#$a, -$8(a6)
00636A|beq.b|$6378
00636C|move.l|-$34(a6), d0
006370|andi.l|#$ffff0000, d0
006376|bne.b|$6398
006378|cmpi.w|#$a, -$8(a6)
00637E|bne.b|$63ba
006380|move.l|-$34(a6), d0
006384|andi.w|#$8000, d0
006388|move.l|d0, -$38(a6)
00638C|beq.b|$63ba
00638E|cmpi.l|#$ffff8000, -$38(a6)
006396|beq.b|$63ba
006398|move.b|$bdc6.l, d0
00639E|ext.w|d0
0063A0|andi.w|#$40, d0
0063A4|beq.b|$6348
0063A6|pea.l|-$30(a6)
0063AA|move.l|#$b7b5, -(a7)
0063B0|jsr|$7b5a.l
0063B6|addq.w|#$8, a7
0063B8|bra.b|$6348
0063BA|move.w|-$32(a6), d0
0063BE|move.w|d0, $be4e.l
0063C4|moveq|#$1, d0
0063C6|move.w|d0, $d2f8.l
0063CC|movem.l|-$40(a6), d7/a5
0063D2|unlk|a6
0063D4|rts|
0063D6|link.w|a6, #$fff4
0063DA|movem.l|a3-a5, (a7)
0063DE|movea.l|$8(a6), a5
0063E2|movea.l|$c(a6), a4
0063E6|tst.b|(a4)
0063E8|beq.b|$63ee
0063EA|addq.l|#$1, a4
0063EC|bra.b|$63e6
0063EE|movea.l|a4, a3
0063F0|cmpa.l|$c(a6), a4
0063F4|bls.b|$641a
0063F6|cmpi.b|#$3a, -$1(a4)
0063FC|beq.b|$641a
0063FE|cmpi.b|#$2f, -$1(a4)
006404|beq.b|$641a
006406|cmpi.b|#$5d, -$1(a4)
00640C|beq.b|$641a
00640E|cmpi.b|#$5c, -$1(a4)
006414|beq.b|$641a
006416|subq.l|#$1, a4
006418|bra.b|$63f0
00641A|cmpa.l|a4, a3
00641C|bls.b|$6428
00641E|cmpi.b|#$2e, (a3)
006422|beq.b|$6428
006424|subq.l|#$1, a3
006426|bra.b|$641a
006428|cmpa.l|a3, a4
00642A|bcc.b|$6430
00642C|move.b|(a4)+, (a5)+
00642E|bra.b|$6428
006430|clr.b|(a5)
006432|movem.l|-$c(a6), a3-a5
006438|unlk|a6
00643A|rts|
00643C|link.w|a6, #$ffde
006440|movem.l|d7/a5, (a7)
006444|movea.l|$c(a6), a5
006448|pea.l|-$12(a6)
00644C|jsr|$693e.l
006452|addq.w|#$4, a7
006454|clr.w|-$6(a6)
006458|clr.w|-$4(a6)
00645C|moveq|#$40, d0
00645E|move.w|d0, -$2(a6)
006462|cmpi.b|#$2b, (a5)
006466|beq.b|$6474
006468|cmpi.b|#$2d, (a5)
00646C|bne.b|$6476
00646E|ori.w|#$1, -$6(a6)
006474|addq.l|#$1, a5
006476|move.b|(a5)+, d0
006478|ext.w|d0
00647A|move.w|d0, d7
00647C|cmpi.w|#$2e, d0
006480|beq.b|$6492
006482|cmpi.w|#$30, d7
006486|blt.w|$653c
00648A|cmpi.w|#$39, d7
00648E|bgt.w|$653c
006492|cmpi.w|#$2e, d7
006496|bne.b|$64ac
006498|move.w|-$6(a6), d0
00649C|andi.w|#$2, d0
0064A0|bne.w|$653c
0064A4|ori.w|#$2, -$6(a6)
0064AA|bra.b|$6476
0064AC|clr.w|d0
0064AE|move.b|-$12(a6), d0
0064B2|andi.w|#$f8, d0
0064B6|beq.b|$64be
0064B8|addq.w|#$1, -$4(a6)
0064BC|bra.b|$6528
0064BE|pea.l|-$12(a6)
0064C2|jsr|$687c.l
0064C8|addq.w|#$4, a7
0064CA|pea.l|-$12(a6)
0064CE|pea.l|-$1a(a6)
0064D2|jsr|$6912.l
0064D8|addq.w|#$8, a7
0064DA|pea.l|-$12(a6)
0064DE|jsr|$687c.l
0064E4|addq.w|#$4, a7
0064E6|pea.l|-$12(a6)
0064EA|jsr|$687c.l
0064F0|addq.w|#$4, a7
0064F2|pea.l|-$1a(a6)
0064F6|pea.l|-$12(a6)
0064FA|jsr|$68c8.l
006500|addq.w|#$8, a7
006502|pea.l|-$1a(a6)
006506|jsr|$693e.l
00650C|addq.w|#$4, a7
00650E|move.w|d7, d0
006510|subi.w|#$30, d0
006514|move.b|d0, -$13(a6)
006518|pea.l|-$1a(a6)
00651C|pea.l|-$12(a6)
006520|jsr|$68c8.l
006526|addq.w|#$8, a7
006528|move.w|-$6(a6), d0
00652C|andi.w|#$2, d0
006530|beq.w|$6476
006534|subq.w|#$1, -$4(a6)
006538|bra.w|$6476
00653C|cmpi.w|#$65, d7
006540|beq.b|$6548
006542|cmpi.w|#$45, d7
006546|bne.b|$65a4
006548|cmpi.b|#$2b, (a5)
00654C|beq.b|$655a
00654E|cmpi.b|#$2d, (a5)
006552|bne.b|$655c
006554|ori.w|#$4, -$6(a6)
00655A|addq.l|#$1, a5
00655C|clr.w|-$a(a6)
006560|move.b|(a5)+, d0
006562|ext.w|d0
006564|move.w|d0, d7
006566|cmpi.w|#$30, d0
00656A|blt.b|$6588
00656C|cmpi.w|#$39, d7
006570|bgt.b|$6588
006572|move.w|-$a(a6), d1
006576|muls.w|#$a, d1
00657A|move.w|d7, d0
00657C|add.w|d1, d0
00657E|subi.w|#$30, d0
006582|move.w|d0, -$a(a6)
006586|bra.b|$6560
006588|move.w|-$6(a6), d0
00658C|andi.w|#$4, d0
006590|beq.b|$659c
006592|move.w|-$a(a6), d0
006596|neg.w|d0
006598|move.w|d0, -$a(a6)
00659C|move.w|-$a(a6), d0
0065A0|add.w|d0, -$4(a6)
0065A4|clr.w|-$8(a6)
0065A8|cmpi.w|#$8, -$8(a6)
0065AE|bge.b|$65c2
0065B0|movea.l|a6, a0
0065B2|adda.w|-$8(a6), a0
0065B6|tst.b|-$12(a0)
0065BA|bne.b|$65c2
0065BC|addq.w|#$1, -$8(a6)
0065C0|bra.b|$65a8
0065C2|cmpi.w|#$8, -$8(a6)
0065C8|bne.b|$65d6
0065CA|pea.l|-$12(a6)
0065CE|clr.w|-(a7)
0065D0|clr.w|-(a7)
0065D2|bra.w|$67a4
0065D6|tst.w|-$4(a6)
0065DA|ble.w|$669a
0065DE|pea.l|-$12(a6)
0065E2|pea.l|-$1a(a6)
0065E6|jsr|$6912.l
0065EC|addq.w|#$8, a7
0065EE|pea.l|-$1a(a6)
0065F2|jsr|$687c.l
0065F8|addq.w|#$4, a7
0065FA|tst.w|d0
0065FC|bne.b|$6638
0065FE|pea.l|-$1a(a6)
006602|jsr|$687c.l
006608|addq.w|#$4, a7
00660A|tst.w|d0
00660C|bne.b|$6638
00660E|pea.l|-$12(a6)
006612|pea.l|-$1a(a6)
006616|jsr|$68c8.l
00661C|addq.w|#$8, a7
00661E|tst.w|d0
006620|bne.b|$6638
006622|pea.l|-$1a(a6)
006626|pea.l|-$12(a6)
00662A|jsr|$6912.l
006630|addq.w|#$8, a7
006632|addq.w|#$1, -$2(a6)
006636|bra.b|$668e
006638|pea.l|-$12(a6)
00663C|pea.l|-$1a(a6)
006640|jsr|$6912.l
006646|addq.w|#$8, a7
006648|clr.w|-(a7)
00664A|pea.l|-$1a(a6)
00664E|jsr|$6828.l
006654|addq.w|#$6, a7
006656|clr.w|-(a7)
006658|pea.l|-$1a(a6)
00665C|jsr|$6828.l
006662|addq.w|#$6, a7
006664|pea.l|-$1a(a6)
006668|pea.l|-$12(a6)
00666C|jsr|$68c8.l
006672|addq.w|#$8, a7
006674|move.w|d0, d7
006676|beq.b|$668a
006678|addq.w|#$1, -$2(a6)
00667C|move.w|d7, -(a7)
00667E|pea.l|-$12(a6)
006682|jsr|$6828.l
006688|addq.w|#$6, a7
00668A|addq.w|#$3, -$2(a6)
00668E|subq.w|#$1, -$4(a6)
006692|bne.w|$65de
006696|bra.w|$6740
00669A|tst.w|-$4(a6)
00669E|bge.w|$6740
0066A2|clr.w|d0
0066A4|move.b|-$12(a6), d0
0066A8|andi.w|#$80, d0
0066AC|bne.b|$66c0
0066AE|pea.l|-$12(a6)
0066B2|jsr|$687c.l
0066B8|addq.w|#$4, a7
0066BA|subq.w|#$1, -$2(a6)
0066BE|bra.b|$66a2
0066C0|clr.w|-(a7)
0066C2|pea.l|-$12(a6)
0066C6|jsr|$6828.l
0066CC|addq.w|#$6, a7
0066CE|pea.l|-$12(a6)
0066D2|pea.l|-$1a(a6)
0066D6|jsr|$6912.l
0066DC|addq.w|#$8, a7
0066DE|clr.w|-$8(a6)
0066E2|cmpi.w|#$20, -$8(a6)
0066E8|bge.b|$6734
0066EA|move.w|-$8(a6), d0
0066EE|andi.w|#$1, d0
0066F2|beq.b|$6710
0066F4|clr.w|-(a7)
0066F6|pea.l|-$1a(a6)
0066FA|jsr|$6828.l
006700|addq.w|#$6, a7
006702|clr.w|-(a7)
006704|pea.l|-$1a(a6)
006708|jsr|$6828.l
00670E|addq.w|#$6, a7
006710|clr.w|-(a7)
006712|pea.l|-$1a(a6)
006716|jsr|$6828.l
00671C|addq.w|#$6, a7
00671E|pea.l|-$1a(a6)
006722|pea.l|-$12(a6)
006726|jsr|$68c8.l
00672C|addq.w|#$8, a7
00672E|addq.w|#$1, -$8(a6)
006732|bra.b|$66e2
006734|subq.w|#$3, -$2(a6)
006738|addq.w|#$1, -$4(a6)
00673C|bne.w|$66a2
006740|subq.w|#$1, -$2(a6)
006744|pea.l|-$12(a6)
006748|jsr|$687c.l
00674E|addq.w|#$4, a7
006750|tst.w|d0
006752|beq.b|$6740
006754|pea.l|-$1a(a6)
006758|jsr|$693e.l
00675E|addq.w|#$4, a7
006760|moveq|#$1, d0
006762|move.b|d0, -$14(a6)
006766|pea.l|-$1a(a6)
00676A|pea.l|-$12(a6)
00676E|jsr|$68c8.l
006774|addq.w|#$8, a7
006776|tst.w|d0
006778|beq.b|$678c
00677A|addq.w|#$1, -$2(a6)
00677E|clr.w|-(a7)
006780|pea.l|-$12(a6)
006784|jsr|$6828.l
00678A|addq.w|#$6, a7
00678C|pea.l|-$12(a6)
006790|move.w|-$2(a6), d0
006794|addi.w|#$81, d0
006798|move.w|d0, -(a7)
00679A|move.w|-$6(a6), d0
00679E|andi.w|#$1, d0
0067A2|move.w|d0, -(a7)
0067A4|move.l|$8(a6), -(a7)
0067A8|jsr|$67bc.l
0067AE|lea.l|$c(a7), a7
0067B2|movem.l|-$22(a6), d7/a5
0067B8|unlk|a6
0067BA|rts|
0067BC|link.w|a6, #$fffc
0067C0|movem.l|d7, (a7)
0067C4|clr.w|d7
0067C6|cmpi.w|#$9, d7
0067CA|bge.b|$67de
0067CC|clr.w|-(a7)
0067CE|move.l|$10(a6), -(a7)
0067D2|jsr|$6828.l
0067D8|addq.w|#$6, a7
0067DA|addq.w|#$1, d7
0067DC|bra.b|$67c6
0067DE|move.w|$e(a6), d0
0067E2|asr.w|#$1, d0
0067E4|andi.w|#$7f, d0
0067E8|movea.l|$10(a6), a0
0067EC|move.b|d0, (a0)
0067EE|move.w|$e(a6), d0
0067F2|lsl.w|#$7, d0
0067F4|andi.w|#$80, d0
0067F8|movea.l|$10(a6), a0
0067FC|or.b|d0, $1(a0)
006800|tst.w|$c(a6)
006804|beq.b|$680e
006806|movea.l|$10(a6), a0
00680A|ori.b|#$80, (a0)
00680E|move.l|$10(a6), -(a7)
006812|move.l|$8(a6), -(a7)
006816|jsr|$6912.l
00681C|addq.w|#$8, a7
00681E|movem.l|-$4(a6), d7
006824|unlk|a6
006826|rts|
006828|link.w|a6, #$fff8
00682C|movem.l|d6-d7, (a7)
006830|clr.w|d6
006832|cmpi.w|#$8, d6
006836|bge.b|$686e
006838|move.w|$c(a6), d7
00683C|movea.w|d6, a0
00683E|adda.l|$8(a6), a0
006842|clr.w|d0
006844|move.b|(a0), d0
006846|andi.w|#$1, d0
00684A|move.w|d0, $c(a6)
00684E|movea.w|d6, a0
006850|adda.l|$8(a6), a0
006854|clr.w|d0
006856|move.b|(a0), d0
006858|lsr.w|#$1, d0
00685A|move.b|d0, (a0)
00685C|tst.w|d7
00685E|beq.b|$686a
006860|movea.w|d6, a0
006862|adda.l|$8(a6), a0
006866|ori.b|#$80, (a0)
00686A|addq.w|#$1, d6
00686C|bra.b|$6832
00686E|move.w|$c(a6), d0
006872|movem.l|-$8(a6), d6-d7
006878|unlk|a6
00687A|rts|
00687C|link.w|a6, #$fff4
006880|movem.l|d5-d7, (a7)
006884|clr.w|d6
006886|moveq|#$7, d5
006888|tst.w|d5
00688A|blt.b|$68bc
00688C|move.w|d6, d7
00688E|clr.w|d6
006890|movea.w|d5, a0
006892|adda.l|$8(a6), a0
006896|clr.w|d0
006898|move.b|(a0), d0
00689A|andi.w|#$80, d0
00689E|beq.b|$68a2
0068A0|moveq|#$1, d6
0068A2|movea.w|d5, a0
0068A4|adda.l|$8(a6), a0
0068A8|clr.w|d0
0068AA|move.b|(a0), d0
0068AC|lsl.w|#$1, d0
0068AE|move.b|d0, (a0)
0068B0|movea.w|d5, a0
0068B2|adda.l|$8(a6), a0
0068B6|or.b|d7, (a0)
0068B8|subq.w|#$1, d5
0068BA|bra.b|$6888
0068BC|move.w|d6, d0
0068BE|movem.l|-$c(a6), d5-d7
0068C4|unlk|a6
0068C6|rts|
0068C8|link.w|a6, #$fff8
0068CC|movem.l|d6-d7, (a7)
0068D0|clr.w|d6
0068D2|moveq|#$7, d7
0068D4|tst.w|d7
0068D6|blt.b|$6906
0068D8|movea.w|d7, a0
0068DA|adda.l|$c(a6), a0
0068DE|clr.w|d1
0068E0|move.b|(a0), d1
0068E2|movea.w|d7, a0
0068E4|adda.l|$8(a6), a0
0068E8|clr.w|d0
0068EA|move.b|(a0), d0
0068EC|add.w|d1, d0
0068EE|add.w|d0, d6
0068F0|movea.w|d7, a0
0068F2|adda.l|$8(a6), a0
0068F6|move.b|d6, (a0)
0068F8|move.w|d6, d0
0068FA|asr.w|#$8, d0
0068FC|andi.w|#$ff, d0
006900|move.w|d0, d6
006902|subq.w|#$1, d7
006904|bra.b|$68d4
006906|move.w|d6, d0
006908|movem.l|-$8(a6), d6-d7
00690E|unlk|a6
006910|rts|
006912|link.w|a6, #$fffc
006916|movem.l|d7, (a7)
00691A|clr.w|d7
00691C|cmpi.w|#$8, d7
006920|bge.b|$6934
006922|movea.w|d7, a0
006924|adda.l|$8(a6), a0
006928|movea.w|d7, a1
00692A|adda.l|$c(a6), a1
00692E|move.b|(a1), (a0)
006930|addq.w|#$1, d7
006932|bra.b|$691c
006934|movem.l|-$4(a6), d7
00693A|unlk|a6
00693C|rts|
00693E|link.w|a6, #$fffc
006942|movem.l|d7, (a7)
006946|clr.w|d7
006948|cmpi.w|#$8, d7
00694C|bge.b|$695a
00694E|movea.w|d7, a0
006950|adda.l|$8(a6), a0
006954|clr.b|(a0)
006956|addq.w|#$1, d7
006958|bra.b|$6948
00695A|movem.l|-$4(a6), d7
006960|unlk|a6
006962|rts|
006964|link.w|a6, #$ffe2
006968|movem.l|a5, (a7)
00696C|pea.l|-$14(a6)
006970|pea.l|-$10(a6)
006974|pea.l|-$8(a6)
006978|pea.l|-$1a(a6)
00697C|pea.l|-$16(a6)
006980|jsr|$4480.l
006986|lea.l|$14(a7), a7
00698A|tst.w|-$16(a6)
00698E|bne.b|$699e
006990|tst.w|-$1a(a6)
006994|bne.b|$699e
006996|tst.w|-$14(a6)
00699A|beq.w|$6b48
00699E|cmpi.w|#$66, $d2f8.l
0069A6|bne.b|$69b0
0069A8|jsr|$5a80.l
0069AE|bra.b|$696c
0069B0|tst.w|-$16(a6)
0069B4|bne.b|$69bc
0069B6|moveq|#$1, d0
0069B8|move.w|d0, -$16(a6)
0069BC|tst.w|-$1a(a6)
0069C0|bne.b|$69c8
0069C2|moveq|#$5, d0
0069C4|move.w|d0, -$1a(a6)
0069C8|clr.w|-(a7)
0069CA|move.w|-$16(a6), -(a7)
0069CE|move.l|-$8(a6), -(a7)
0069D2|pea.l|-$c(a6)
0069D6|pea.l|-$4(a6)
0069DA|jsr|$4774.l
0069E0|lea.l|$10(a7), a7
0069E4|tst.w|d0
0069E6|beq.w|$6b0a
0069EA|movea.l|-$4(a6), a5
0069EE|move.w|-$14(a6), -(a7)
0069F2|move.l|-$10(a6), -(a7)
0069F6|move.l|-$c(a6), -(a7)
0069FA|move.w|-$1a(a6), -(a7)
0069FE|move.w|-$16(a6), -(a7)
006A02|move.l|a5, -(a7)
006A04|jsr|$1cd0.l
006A0A|lea.l|$12(a7), a7
006A0E|movea.l|d0, a5
006A10|move.b|$4(a5), d0
006A14|ext.w|d0
006A16|move.w|d0, -$18(a6)
006A1A|cmpi.w|#$2, d0
006A1E|bne.w|$6ac6
006A22|moveq|#$2, d0
006A24|move.w|d0, -$12(a6)
006A28|move.w|-$14(a6), d0
006A2C|andi.w|#$1, d0
006A30|bne.b|$6a46
006A32|cmpi.w|#$45, $d2f8.l
006A3A|bne.b|$6a40
006A3C|moveq|#$4, d0
006A3E|bra.b|$6a42
006A40|moveq|#$5, d0
006A42|move.w|d0, -$12(a6)
006A46|move.w|-$12(a6), -(a7)
006A4A|jsr|$7a8e.l
006A50|addq.w|#$2, a7
006A52|move.l|a5, -(a7)
006A54|jsr|$7ae.l
006A5A|addq.w|#$4, a7
006A5C|jsr|$24e4.l
006A62|move.w|d0, $18(a5)
006A66|move.w|-$12(a6), d0
006A6A|move.b|d0, $14(a5)
006A6E|cmpi.w|#$45, $d2f8.l
006A76|bne.b|$6a9c
006A78|jsr|$5a80.l
006A7E|jsr|$48e.l
006A84|moveq|#$1, d0
006A86|move.w|d0, -(a7)
006A88|clr.w|-(a7)
006A8A|move.l|$6(a5), -(a7)
006A8E|move.l|a5, -(a7)
006A90|jsr|$54a2.l
006A96|lea.l|$c(a7), a7
006A9A|bra.b|$6abc
006A9C|moveq|#$6, d0
006A9E|move.w|d0, -(a7)
006AA0|jsr|$79b0.l
006AA6|addq.w|#$2, a7
006AA8|move.l|a5, -(a7)
006AAA|jsr|$6b52.l
006AB0|addq.w|#$4, a7
006AB2|move.w|d0, -(a7)
006AB4|jsr|$7a1a.l
006ABA|addq.w|#$2, a7
006ABC|clr.w|-(a7)
006ABE|jsr|$7a8e.l
006AC4|addq.w|#$2, a7
006AC6|cmpi.w|#$1, -$18(a6)
006ACC|beq.b|$6ad6
006ACE|cmpi.w|#$c, -$18(a6)
006AD4|bne.b|$6b0a
006AD6|move.l|a5, -(a7)
006AD8|jsr|$1ec.l
006ADE|addq.w|#$4, a7
006AE0|cmpi.w|#$45, $d2f8.l
006AE8|bne.b|$6b0a
006AEA|jsr|$5a80.l
006AF0|jsr|$48e.l
006AF6|clr.w|-(a7)
006AF8|clr.w|-(a7)
006AFA|move.l|$6(a5), -(a7)
006AFE|move.l|a5, -(a7)
006B00|jsr|$54a2.l
006B06|lea.l|$c(a7), a7
006B0A|move.l|a5, -(a7)
006B0C|jsr|$17c0.l
006B12|addq.w|#$4, a7
006B14|cmpi.w|#$3d, $d2f8.l
006B1C|bne.b|$6b28
006B1E|jsr|$5a80.l
006B24|bra.w|$69c8
006B28|move.l|-$10(a6), -(a7)
006B2C|move.w|-$1a(a6), -(a7)
006B30|jsr|$e58.l
006B36|addq.w|#$6, a7
006B38|moveq|#$66, d0
006B3A|move.w|d0, -(a7)
006B3C|jsr|$23e8.l
006B42|addq.w|#$2, a7
006B44|bra.w|$696c
006B48|movem.l|-$1e(a6), a5
006B4E|unlk|a6
006B50|rts|
006B52|link.w|a6, #$fff8
006B56|movem.l|d7/a5, (a7)
006B5A|movea.l|$8(a6), a5
006B5E|move.l|$6(a5), -(a7)
006B62|move.l|$a(a5), -(a7)
006B66|move.b|$5(a5), d0
006B6A|ext.w|d0
006B6C|move.w|d0, -(a7)
006B6E|jsr|$6c50.l
006B74|lea.l|$a(a7), a7
006B78|move.w|d0, d7
006B7A|tst.w|d7
006B7C|bne.b|$6b94
006B7E|cmpi.b|#$5, $4(a5)
006B84|bne.b|$6b94
006B86|clr.w|-(a7)
006B88|pea.l|$1a(a5)
006B8C|jsr|$6e1e.l
006B92|addq.w|#$6, a7
006B94|move.w|d7, d0
006B96|movem.l|-$8(a6), d7/a5
006B9C|unlk|a6
006B9E|rts|
006BA0|link.w|a6, #$fff8
006BA4|movem.l|d7/a5, (a7)
006BA8|movea.l|$8(a6), a5
006BAC|move.l|$4(a5), -(a7)
006BB0|move.l|$8(a5), -(a7)
006BB4|move.w|$2(a5), -(a7)
006BB8|jsr|$6c50.l
006BBE|lea.l|$a(a7), a7
006BC2|move.w|d0, d7
006BC4|tst.w|d7
006BC6|bne.b|$6bf6
006BC8|cmpi.w|#$6, (a5)
006BCC|bne.b|$6bf6
006BCE|movea.l|$10(a5), a0
006BD2|cmpi.b|#$5, $4(a0)
006BD8|bne.b|$6bf6
006BDA|clr.w|-(a7)
006BDC|move.l|$10(a5), d0
006BE0|move.l|d0, -(a7)
006BE2|move.w|#$1a, d0
006BE6|ext.l|d0
006BE8|add.l|d0, (a7)
006BEA|move.l|(a7)+, d0
006BEC|move.l|d0, -(a7)
006BEE|jsr|$6e1e.l
006BF4|addq.w|#$6, a7
006BF6|move.w|d7, d0
006BF8|movem.l|-$8(a6), d7/a5
006BFE|unlk|a6
006C00|rts|
006C02|link.w|a6, #$fff8
006C06|movem.l|d7/a5, (a7)
006C0A|movea.l|$8(a6), a5
006C0E|move.l|$c(a6), -(a7)
006C12|move.l|$a(a5), -(a7)
006C16|move.b|$5(a5), d0
006C1A|ext.w|d0
006C1C|move.w|d0, -(a7)
006C1E|jsr|$6c50.l
006C24|lea.l|$a(a7), a7
006C28|move.w|d0, d7
006C2A|tst.w|d7
006C2C|bne.b|$6c44
006C2E|cmpi.b|#$5, $4(a5)
006C34|bne.b|$6c44
006C36|clr.w|-(a7)
006C38|pea.l|$1a(a5)
006C3C|jsr|$6e1e.l
006C42|addq.w|#$6, a7
006C44|move.w|d7, d0
006C46|movem.l|-$8(a6), d7/a5
006C4C|unlk|a6
006C4E|rts|
006C50|link.w|a6, #$ffec
006C54|movem.l|d7/a4-a5, (a7)
006C58|move.w|$8(a6), d7
006C5C|movea.l|$a(a6), a5
006C60|movea.l|$e(a6), a4
006C64|move.l|#$b7d4, -$8(a6)
006C6C|moveq|#$1, d0
006C6E|move.l|d0, -$4(a6)
006C72|move.l|a4, d0
006C74|beq.b|$6caa
006C76|cmpi.w|#$2, $4(a4)
006C7C|beq.b|$6c86
006C7E|cmpi.w|#$3, $4(a4)
006C84|bne.b|$6caa
006C86|move.l|#$b7db, -$8(a6)
006C8E|pea.l|-$4(a6)
006C92|clr.l|d0
006C94|move.w|$6(a4), d0
006C98|move.l|d0, -(a7)
006C9A|jsr|$99c6.l
006CA0|addq.w|#$8, a7
006CA2|move.l|d0, -$4(a6)
006CA6|movea.l|(a4), a4
006CA8|bra.b|$6c72
006CAA|tst.l|-$4(a6)
006CAE|bne.b|$6cb6
006CB0|clr.w|d0
006CB2|bra.w|$6d98
006CB6|move.l|a4, d0
006CB8|beq.b|$6cd8
006CBA|cmpi.w|#$1, $4(a4)
006CC0|bne.b|$6cd8
006CC2|moveq|#$1, d0
006CC4|move.w|d0, -(a7)
006CC6|move.l|#$b7e1, -(a7)
006CCC|jsr|$6e1e.l
006CD2|addq.w|#$6, a7
006CD4|bra.w|$6d98
006CD8|move.l|a4, d0
006CDA|beq.b|$6cea
006CDC|pea.l|-$4(a6)
006CE0|clr.l|d0
006CE2|move.w|$a7da.l, d0
006CE8|bra.b|$6d66
006CEA|cmpi.w|#$c, d7
006CEE|bne.b|$6cfa
006CF0|clr.w|-(a7)
006CF2|move.l|#$b7ea, -(a7)
006CF8|bra.b|$6ccc
006CFA|move.w|d7, -(a7)
006CFC|jsr|$6da2.l
006D02|addq.w|#$2, a7
006D04|tst.w|d0
006D06|beq.b|$6d16
006D08|move.l|a5, -(a7)
006D0A|move.w|d7, -(a7)
006D0C|jsr|$6dd0.l
006D12|addq.w|#$6, a7
006D14|bra.b|$6cb0
006D16|cmpi.w|#$d, d7
006D1A|beq.b|$6d22
006D1C|cmpi.w|#$f, d7
006D20|bne.b|$6d46
006D22|cmpi.w|#$d, d7
006D26|bne.b|$6d30
006D28|move.l|#$b7ef, d0
006D2E|bra.b|$6d36
006D30|move.l|#$b7f9, d0
006D36|move.l|d0, -$8(a6)
006D3A|pea.l|-$4(a6)
006D3E|clr.l|d0
006D40|move.w|$4(a5), d0
006D44|bra.b|$6d66
006D46|cmpi.w|#$11, d7
006D4A|bne.b|$6d50
006D4C|move.w|$4(a5), d7
006D50|pea.l|-$4(a6)
006D54|move.w|d7, d0
006D56|ext.l|d0
006D58|lsl.l|#$1, d0
006D5A|movea.l|d0, a0
006D5C|adda.l|#$a7cc, a0
006D62|clr.l|d0
006D64|move.w|(a0), d0
006D66|move.l|d0, -(a7)
006D68|jsr|$99c6.l
006D6E|addq.w|#$8, a7
006D70|move.l|d0, -$4(a6)
006D74|cmpi.l|#$7fff, -$4(a6)
006D7C|bls.b|$6d94
006D7E|move.l|-$8(a6), -(a7)
006D82|move.l|#$b7ff, -(a7)
006D88|jsr|$7b36.l
006D8E|addq.w|#$8, a7
006D90|bra.w|$6cb0
006D94|move.w|-$2(a6), d0
006D98|movem.l|-$14(a6), d7/a4-a5
006D9E|unlk|a6
006DA0|rts|
006DA2|link.w|a6, #$fffc
006DA6|movem.l|d7, (a7)
006DAA|move.w|$8(a6), d7
006DAE|cmpi.w|#$e, d7
006DB2|beq.b|$6dc0
006DB4|cmpi.w|#$10, d7
006DB8|beq.b|$6dc0
006DBA|cmpi.w|#$12, d7
006DBE|bne.b|$6dc4
006DC0|moveq|#$1, d0
006DC2|bra.b|$6dc6
006DC4|clr.w|d0
006DC6|movem.l|-$4(a6), d7
006DCC|unlk|a6
006DCE|rts|
006DD0|link.w|a6, #$fff4
006DD4|movem.l|d7/a4-a5, (a7)
006DD8|move.w|$8(a6), d7
006DDC|movea.l|$a(a6), a5
006DE0|movea.l|#$b814, a4
006DE6|cmpi.w|#$e, d7
006DEA|bne.b|$6df2
006DEC|movea.l|#$b820, a4
006DF2|cmpi.w|#$10, d7
006DF6|bne.b|$6dfe
006DF8|movea.l|#$b82a, a4
006DFE|pea.l|$1a(a5)
006E02|move.l|a4, -(a7)
006E04|move.l|#$b830, -(a7)
006E0A|jsr|$7b36.l
006E10|lea.l|$c(a7), a7
006E14|movem.l|-$c(a6), d7/a4-a5
006E1A|unlk|a6
006E1C|rts|
006E1E|link.w|a6, #$fffc
006E22|movem.l|d7, (a7)
006E26|move.w|$c(a6), d7
006E2A|move.w|d7, -(a7)
006E2C|move.l|$8(a6), -(a7)
006E30|move.l|#$b84d, -(a7)
006E36|jsr|$7b5a.l
006E3C|lea.l|$a(a7), a7
006E40|move.w|d7, d0
006E42|movem.l|-$4(a6), d7
006E48|unlk|a6
006E4A|rts|
006E4C|link.w|a6, #$ffd2
006E50|movem.l|d6-d7/a5, (a7)
006E54|move.w|$a866.l, -(a7)
006E5A|move.w|$d2f8.l, -(a7)
006E60|jsr|$15ce.l
006E66|addq.w|#$4, a7
006E68|move.w|$d2f8.l, d0
006E6E|movea.l|#$a656, a0
006E74|move.w|#$f, d1
006E78|bra.b|$6e7c
006E7A|addq.w|#$4, a0
006E7C|cmp.w|(a0)+, d0
006E7E|dbeq|d1, $6e7a
006E82|movea.l|(a0), a0
006E84|jmp|(a0)
006E86|bra.w|$7692
006E8A|move.l|#$b862, -(a7)
006E90|jsr|$7b36.l
006E96|addq.w|#$4, a7
006E98|bra.w|$7692
006E9C|jsr|$5a80.l
006EA2|bra.w|$7692
006EA6|jsr|$5a80.l
006EAC|jsr|$160.l
006EB2|addq.w|#$1, $be4c.l
006EB8|jsr|$6964.l
006EBE|jsr|$48e.l
006EC4|cmpi.w|#$ffff, $d2f8.l
006ECC|beq.b|$6ee0
006ECE|cmpi.w|#$6b, $d2f8.l
006ED6|beq.b|$6ee0
006ED8|jsr|$6e4c.l
006EDE|bra.b|$6ec4
006EE0|moveq|#$6b, d0
006EE2|move.w|d0, -(a7)
006EE4|jsr|$23e8.l
006EEA|addq.w|#$2, a7
006EEC|subq.w|#$1, $be4c.l
006EF2|jsr|$e8e.l
006EF8|move.w|$a866.l, -(a7)
006EFE|moveq|#$6b, d0
006F00|move.w|d0, -(a7)
006F02|jsr|$15ce.l
006F08|addq.w|#$4, a7
006F0A|jsr|$19c.l
006F10|bra.w|$7692
006F14|jsr|$5a80.l
006F1A|tst.w|$bf5e.l
006F20|bne.b|$6f30
006F22|move.l|#$b879, -(a7)
006F28|jsr|$7b36.l
006F2E|addq.w|#$4, a7
006F30|move.w|$bf5e.l, -(a7)
006F36|jsr|$24c4.l
006F3C|addq.w|#$2, a7
006F3E|bra.w|$7686
006F42|jsr|$5a80.l
006F48|tst.w|$bf60.l
006F4E|bne.b|$6f5e
006F50|move.l|#$b88d, -(a7)
006F56|jsr|$7b36.l
006F5C|addq.w|#$4, a7
006F5E|move.w|$bf60.l, -(a7)
006F64|bra.b|$6f36
006F66|jsr|$5a80.l
006F6C|jsr|$4016.l
006F72|addq.w|#$1, $bdce.l
006F78|jsr|$3a0a.l
006F7E|move.w|d0, -$22(a6)
006F82|subq.w|#$1, $bdce.l
006F88|moveq|#$38, d0
006F8A|move.w|d0, -(a7)
006F8C|jsr|$23e8.l
006F92|addq.w|#$2, a7
006F94|tst.l|$bf62.l
006F9A|bne.b|$6fae
006F9C|move.l|#$b8a4, -(a7)
006FA2|jsr|$7b36.l
006FA8|addq.w|#$4, a7
006FAA|bra.w|$6e54
006FAE|move.w|-$22(a6), -(a7)
006FB2|jsr|$786c.l
006FB8|addq.w|#$2, a7
006FBA|bra.w|$6e54
006FBE|jsr|$5a80.l
006FC4|moveq|#$38, d0
006FC6|move.w|d0, -(a7)
006FC8|jsr|$23e8.l
006FCE|addq.w|#$2, a7
006FD0|tst.l|$bf62.l
006FD6|bne.b|$6fe0
006FD8|move.l|#$b8b9, -(a7)
006FDE|bra.b|$6fa2
006FE0|movea.l|$bf62.l, a0
006FE6|tst.w|$2(a0)
006FEA|beq.b|$6ffa
006FEC|move.l|#$b8d7, -(a7)
006FF2|jsr|$7b36.l
006FF8|addq.w|#$4, a7
006FFA|jsr|$24e4.l
007000|movea.l|$bf62.l, a0
007006|move.w|d0, $2(a0)
00700A|bra.w|$6e54
00700E|jsr|$5a80.l
007014|cmpi.w|#$70, $d2f8.l
00701C|beq.b|$7036
00701E|move.l|#$b8f6, -(a7)
007024|jsr|$7b36.l
00702A|addq.w|#$4, a7
00702C|jsr|$601a.l
007032|bra.w|$7692
007036|jsr|$77fa.l
00703C|jsr|$5a80.l
007042|bra.w|$7686
007046|jsr|$5a80.l
00704C|jsr|$774c.l
007052|movea.l|d0, a5
007054|move.l|a5, -(a7)
007056|jsr|$769c.l
00705C|addq.w|#$4, a7
00705E|move.l|a5, -(a7)
007060|jsr|$7a7a.l
007066|move.w|d0, d7
007068|move.w|d0, -(a7)
00706A|moveq|#$16, d0
00706C|move.w|d0, -(a7)
00706E|jsr|$4028.l
007074|addq.w|#$8, a7
007076|jsr|$6e4c.l
00707C|cmpi.w|#$a9, $d2f8.l
007084|bne.b|$70ba
007086|jsr|$7a7a.l
00708C|move.w|d0, d6
00708E|move.w|d6, -(a7)
007090|jsr|$24c4.l
007096|addq.w|#$2, a7
007098|move.w|d7, -(a7)
00709A|jsr|$24a4.l
0070A0|addq.w|#$2, a7
0070A2|jsr|$5a80.l
0070A8|jsr|$6e4c.l
0070AE|move.w|d6, -(a7)
0070B0|jsr|$24a4.l
0070B6|bra.w|$7690
0070BA|move.w|d7, -(a7)
0070BC|bra.b|$70b0
0070BE|move.w|$bf5e.l, -$1e(a6)
0070C6|move.w|$bf60.l, -$1c(a6)
0070CE|jsr|$7a7a.l
0070D4|move.w|d0, $bf5e.l
0070DA|jsr|$7a7a.l
0070E0|move.w|d0, $bf60.l
0070E6|jsr|$24e4.l
0070EC|move.w|d0, d7
0070EE|jsr|$5a80.l
0070F4|jsr|$6e4c.l
0070FA|move.w|$bf60.l, -(a7)
007100|jsr|$24a4.l
007106|addq.w|#$2, a7
007108|move.w|$a866.l, -(a7)
00710E|move.w|$d2f8.l, -(a7)
007114|jsr|$15ce.l
00711A|addq.w|#$4, a7
00711C|move.w|#$b0, -(a7)
007120|jsr|$23e8.l
007126|addq.w|#$2, a7
007128|jsr|$774c.l
00712E|movea.l|d0, a5
007130|move.l|a5, -(a7)
007132|jsr|$769c.l
007138|addq.w|#$4, a7
00713A|move.l|a5, -(a7)
00713C|move.w|d7, -(a7)
00713E|moveq|#$15, d0
007140|move.w|d0, -(a7)
007142|jsr|$4028.l
007148|addq.w|#$8, a7
00714A|move.w|$bf5e.l, -(a7)
007150|jsr|$24a4.l
007156|addq.w|#$2, a7
007158|moveq|#$66, d0
00715A|move.w|d0, -(a7)
00715C|jsr|$23e8.l
007162|addq.w|#$2, a7
007164|move.w|-$1c(a6), $bf60.l
00716C|move.w|-$1e(a6), $bf5e.l
007174|bra.w|$7692
007178|move.w|$bf5e.l, -$1e(a6)
007180|move.w|$bf60.l, -$1c(a6)
007188|jsr|$7a7a.l
00718E|move.w|d0, $bf5e.l
007194|jsr|$24e4.l
00719A|move.w|d0, $bf60.l
0071A0|jsr|$5a80.l
0071A6|jsr|$774c.l
0071AC|movea.l|d0, a5
0071AE|move.l|a5, -(a7)
0071B0|jsr|$769c.l
0071B6|addq.w|#$4, a7
0071B8|move.l|a5, -(a7)
0071BA|move.w|$bf5e.l, -(a7)
0071C0|moveq|#$16, d0
0071C2|move.w|d0, -(a7)
0071C4|jsr|$4028.l
0071CA|addq.w|#$8, a7
0071CC|jsr|$6e4c.l
0071D2|move.w|$bf60.l, -(a7)
0071D8|jsr|$24c4.l
0071DE|addq.w|#$2, a7
0071E0|move.w|$bf5e.l, -(a7)
0071E6|jsr|$24a4.l
0071EC|bra.w|$7162
0071F0|jsr|$5a80.l
0071F6|jsr|$774c.l
0071FC|movea.l|d0, a5
0071FE|move.l|a5, -(a7)
007200|jsr|$3f2a.l
007206|addq.w|#$4, a7
007208|move.w|d0, -$20(a6)
00720C|cmpi.w|#$6, -$20(a6)
007212|ble.b|$7222
007214|move.l|#$b911, -(a7)
00721A|jsr|$7b36.l
007220|addq.w|#$4, a7
007222|cmpi.w|#$5, -$20(a6)
007228|beq.b|$7268
00722A|clr.l|-$8(a6)
00722E|cmpi.w|#$7, -$20(a6)
007234|bne.b|$724e
007236|move.l|a5, -(a7)
007238|jsr|$3e22.l
00723E|addq.w|#$4, a7
007240|move.w|d0, -(a7)
007242|jsr|$3c22.l
007248|addq.w|#$2, a7
00724A|move.l|d0, -$8(a6)
00724E|move.l|-$8(a6), -(a7)
007252|clr.l|-(a7)
007254|clr.l|-(a7)
007256|moveq|#$5, d0
007258|move.w|d0, -(a7)
00725A|move.l|a5, -(a7)
00725C|jsr|$3ab6.l
007262|lea.l|$12(a7), a7
007266|movea.l|d0, a5
007268|move.l|a5, -(a7)
00726A|clr.w|-(a7)
00726C|moveq|#$10, d0
00726E|move.w|d0, -(a7)
007270|jsr|$4028.l
007276|addq.w|#$8, a7
007278|move.l|$bf62.l, -$18(a6)
007280|moveq|#$4, d0
007282|move.w|d0, -(a7)
007284|jsr|$23b4.l
00728A|addq.w|#$2, a7
00728C|move.l|d0, $bf62.l
007292|movea.l|$bf62.l, a0
007298|clr.w|$2(a0)
00729C|movea.l|$bf62.l, a0
0072A2|clr.w|(a0)
0072A4|move.w|$bf5e.l, -$1e(a6)
0072AC|jsr|$7a7a.l
0072B2|move.w|d0, $bf5e.l
0072B8|jsr|$6e4c.l
0072BE|move.w|$bf5e.l, -(a7)
0072C4|jsr|$24c4.l
0072CA|addq.w|#$2, a7
0072CC|movea.l|$bf62.l, a0
0072D2|tst.w|$2(a0)
0072D6|bne.b|$72f0
0072D8|movea.l|$bf62.l, a0
0072DE|tst.w|(a0)
0072E0|bne.b|$72f0
0072E2|move.l|#$b927, -(a7)
0072E8|jsr|$7b5a.l
0072EE|addq.w|#$4, a7
0072F0|movea.l|$bf62.l, a0
0072F6|tst.w|$2(a0)
0072FA|bne.b|$730a
0072FC|movea.l|$bf62.l, a0
007302|move.w|$bf5e.l, $2(a0)
00730A|moveq|#$11, d0
00730C|move.w|d0, -(a7)
00730E|jsr|$79b0.l
007314|addq.w|#$2, a7
007316|movea.l|$bf62.l, a0
00731C|move.w|$2(a0), -(a7)
007320|jsr|$7a1a.l
007326|addq.w|#$2, a7
007328|movea.l|$bf62.l, a0
00732E|move.w|(a0), -(a7)
007330|jsr|$7a1a.l
007336|addq.w|#$2, a7
007338|clr.w|-$1a(a6)
00733C|movea.l|$bf62.l, a0
007342|move.w|-$1a(a6), d0
007346|cmp.w|(a0), d0
007348|bge.b|$7388
00734A|move.w|-$1a(a6), d0
00734E|ext.l|d0
007350|lsl.l|#$2, d0
007352|movea.l|d0, a0
007354|adda.l|$bf62.l, a0
00735A|move.w|$6(a0), -(a7)
00735E|jsr|$7a1a.l
007364|addq.w|#$2, a7
007366|move.w|-$1a(a6), d0
00736A|ext.l|d0
00736C|lsl.l|#$2, d0
00736E|movea.l|d0, a0
007370|adda.l|$bf62.l, a0
007376|move.w|$4(a0), -(a7)
00737A|jsr|$7a1a.l
007380|addq.w|#$2, a7
007382|addq.w|#$1, -$1a(a6)
007386|bra.b|$733c
007388|move.w|$bf5e.l, -(a7)
00738E|jsr|$24a4.l
007394|addq.w|#$2, a7
007396|move.w|-$1e(a6), $bf5e.l
00739E|move.l|$bf62.l, -(a7)
0073A4|jsr|$7f62.l
0073AA|addq.w|#$4, a7
0073AC|move.l|-$18(a6), $bf62.l
0073B4|bra.w|$7692
0073B8|jsr|$5a80.l
0073BE|moveq|#$6e, d0
0073C0|move.w|d0, -(a7)
0073C2|jsr|$23e8.l
0073C8|addq.w|#$2, a7
0073CA|jsr|$4016.l
0073D0|clr.l|-$c(a6)
0073D4|cmpi.w|#$66, $d2f8.l
0073DC|beq.b|$73e8
0073DE|jsr|$252e.l
0073E4|move.l|d0, -$c(a6)
0073E8|moveq|#$66, d0
0073EA|move.w|d0, -(a7)
0073EC|jsr|$23e8.l
0073F2|addq.w|#$2, a7
0073F4|clr.l|-$10(a6)
0073F8|cmpi.w|#$66, $d2f8.l
007400|beq.b|$7418
007402|jsr|$252e.l
007408|move.l|d0, -$10(a6)
00740C|move.l|-$10(a6), -(a7)
007410|jsr|$769c.l
007416|addq.w|#$4, a7
007418|moveq|#$66, d0
00741A|move.w|d0, -(a7)
00741C|jsr|$23e8.l
007422|addq.w|#$2, a7
007424|clr.l|-$14(a6)
007428|cmpi.w|#$6f, $d2f8.l
007430|beq.b|$743c
007432|jsr|$252e.l
007438|move.l|d0, -$14(a6)
00743C|moveq|#$6f, d0
00743E|move.w|d0, -(a7)
007440|jsr|$23e8.l
007446|addq.w|#$2, a7
007448|move.w|$bf5e.l, -$1e(a6)
007450|move.w|$bf60.l, -$1c(a6)
007458|jsr|$7a7a.l
00745E|move.w|d0, $bf5e.l
007464|jsr|$7a7a.l
00746A|move.w|d0, $bf60.l
007470|tst.l|-$c(a6)
007474|beq.b|$7488
007476|move.l|-$c(a6), -(a7)
00747A|clr.w|-(a7)
00747C|moveq|#$f, d0
00747E|move.w|d0, -(a7)
007480|jsr|$4028.l
007486|addq.w|#$8, a7
007488|tst.l|-$14(a6)
00748C|beq.b|$74a0
00748E|jsr|$7a7a.l
007494|move.w|d0, d7
007496|move.w|d0, -(a7)
007498|jsr|$24c4.l
00749E|addq.w|#$2, a7
0074A0|move.w|$bf60.l, -(a7)
0074A6|jsr|$24a4.l
0074AC|addq.w|#$2, a7
0074AE|tst.l|-$14(a6)
0074B2|beq.b|$74d0
0074B4|move.l|-$14(a6), -(a7)
0074B8|clr.w|-(a7)
0074BA|moveq|#$f, d0
0074BC|move.w|d0, -(a7)
0074BE|jsr|$4028.l
0074C4|addq.w|#$8, a7
0074C6|move.w|d7, -(a7)
0074C8|jsr|$24a4.l
0074CE|addq.w|#$2, a7
0074D0|tst.l|-$10(a6)
0074D4|beq.w|$71cc
0074D8|move.l|-$10(a6), -(a7)
0074DC|bra.w|$71ba
0074E0|jsr|$5a80.l
0074E6|cmpi.w|#$66, $d2f8.l
0074EE|beq.w|$7638
0074F2|jsr|$4016.l
0074F8|jsr|$252e.l
0074FE|movea.l|d0, a5
007500|moveq|#$14, d0
007502|move.w|d0, -(a7)
007504|jsr|$3fc4.l
00750A|addq.w|#$2, a7
00750C|move.l|d0, -$4(a6)
007510|movea.l|-$4(a6), a0
007514|moveq|#$42, d0
007516|move.w|d0, (a0)
007518|movea.l|$bf66.l, a0
00751E|move.b|$5(a0), d0
007522|ext.w|d0
007524|movea.l|-$4(a6), a0
007528|move.w|d0, $2(a0)
00752C|movea.l|$bf66.l, a1
007532|movea.l|$6(a1), a0
007536|move.l|(a0), d0
007538|movea.l|-$4(a6), a0
00753C|move.l|d0, $4(a0)
007540|movea.l|$bf66.l, a0
007546|move.l|$a(a0), d0
00754A|movea.l|-$4(a6), a0
00754E|move.l|d0, $8(a0)
007552|movea.l|-$4(a6), a0
007556|tst.l|$4(a0)
00755A|bne.b|$757c
00755C|movea.l|-$4(a6), a0
007560|move.w|$2(a0), d0
007564|cmpi.w|#$c, d0
007568|bne.b|$757c
00756A|move.l|#$b934, -(a7)
007570|jsr|$7b36.l
007576|addq.w|#$4, a7
007578|bra.w|$7686
00757C|move.l|-$4(a6), -(a7)
007580|jsr|$3f2a.l
007586|addq.w|#$4, a7
007588|cmpi.w|#$d, d0
00758C|beq.b|$759e
00758E|move.l|a5, -(a7)
007590|jsr|$3f2a.l
007596|addq.w|#$4, a7
007598|cmpi.w|#$d, d0
00759C|bne.b|$75d0
00759E|movea.l|-$4(a6), a0
0075A2|move.w|$2(a0), d0
0075A6|cmp.w|$2(a5), d0
0075AA|bne.b|$75c8
0075AC|movea.l|-$4(a6), a0
0075B0|move.l|$4(a0), d0
0075B4|cmp.l|$4(a5), d0
0075B8|bne.b|$75c8
0075BA|movea.l|-$4(a6), a0
0075BE|move.l|$8(a0), d0
0075C2|cmp.l|$8(a5), d0
0075C6|beq.b|$75d0
0075C8|move.l|#$b957, -(a7)
0075CE|bra.b|$7570
0075D0|move.l|a5, -(a7)
0075D2|jsr|$3f2a.l
0075D8|addq.w|#$4, a7
0075DA|move.w|d0, -(a7)
0075DC|move.l|-$4(a6), -(a7)
0075E0|jsr|$3f2a.l
0075E6|addq.w|#$4, a7
0075E8|move.w|d0, -(a7)
0075EA|jsr|$3f76.l
0075F0|addq.w|#$4, a7
0075F2|tst.w|d0
0075F4|beq.b|$761c
0075F6|movea.l|-$4(a6), a0
0075FA|move.l|$8(a0), -(a7)
0075FE|movea.l|-$4(a6), a0
007602|move.l|$4(a0), -(a7)
007606|movea.l|-$4(a6), a0
00760A|move.w|$2(a0), -(a7)
00760E|move.l|a5, -(a7)
007610|jsr|$3d74.l
007616|lea.l|$e(a7), a7
00761A|bra.b|$7628
00761C|movea.l|-$4(a6), a0
007620|move.l|a5, $c(a0)
007624|movea.l|-$4(a6), a5
007628|move.l|a5, -(a7)
00762A|clr.w|-(a7)
00762C|moveq|#$e, d0
00762E|move.w|d0, -(a7)
007630|jsr|$4028.l
007636|addq.w|#$8, a7
007638|move.w|$bf6a.l, -(a7)
00763E|bra.w|$6f36
007642|moveq|#$3a, d0
007644|move.w|d0, -(a7)
007646|jsr|$5fba.l
00764C|addq.w|#$2, a7
00764E|tst.w|d0
007650|beq.b|$7668
007652|jsr|$7786.l
007658|jsr|$5a80.l
00765E|jsr|$5a80.l
007664|bra.w|$6e54
007668|jsr|$4016.l
00766E|jsr|$252e.l
007674|movea.l|d0, a5
007676|move.l|a5, -(a7)
007678|clr.w|-(a7)
00767A|moveq|#$f, d0
00767C|move.w|d0, -(a7)
00767E|jsr|$4028.l
007684|addq.w|#$8, a7
007686|moveq|#$66, d0
007688|move.w|d0, -(a7)
00768A|jsr|$23e8.l
007690|addq.w|#$2, a7
007692|movem.l|-$2e(a6), d6-d7/a5
007698|unlk|a6
00769A|rts|
00769C|link.w|a6, #$fff8
0076A0|movem.l|d6-d7, (a7)
0076A4|move.l|$8(a6), -(a7)
0076A8|jsr|$3f2a.l
0076AE|addq.w|#$4, a7
0076B0|move.w|d0, d7
0076B2|movea.l|$8(a6), a0
0076B6|move.w|(a0), d0
0076B8|move.w|d0, d6
0076BA|cmpi.w|#$d, d7
0076BE|blt.b|$76d4
0076C0|cmpi.w|#$10, d7
0076C4|bgt.b|$76d4
0076C6|move.l|#$b97a, -(a7)
0076CC|jsr|$7b36.l
0076D2|addq.w|#$4, a7
0076D4|move.b|$bdc7.l, d0
0076DA|ext.w|d0
0076DC|andi.w|#$1, d0
0076E0|beq.b|$7702
0076E2|cmpi.w|#$1, d6
0076E6|beq.b|$76f4
0076E8|cmpi.w|#$2, d6
0076EC|beq.b|$76f4
0076EE|cmpi.w|#$3, d6
0076F2|bne.b|$7702
0076F4|move.l|#$b9a3, -(a7)
0076FA|jsr|$7b7c.l
007700|addq.w|#$4, a7
007702|move.b|$bdc6.l, d0
007708|ext.w|d0
00770A|andi.w|#$8, d0
00770E|beq.b|$7742
007710|cmpi.w|#$7, d7
007714|blt.b|$771c
007716|cmpi.w|#$b, d7
00771A|ble.b|$7734
00771C|cmpi.w|#$28, d6
007720|bne.b|$7742
007722|movea.l|$8(a6), a1
007726|movea.l|$c(a1), a0
00772A|move.w|$2(a0), d0
00772E|cmpi.w|#$b, d0
007732|bne.b|$7742
007734|move.l|#$b9c2, -(a7)
00773A|jsr|$7b7c.l
007740|addq.w|#$4, a7
007742|movem.l|-$8(a6), d6-d7
007748|unlk|a6
00774A|rts|
00774C|link.w|a6, #$fffc
007750|movem.l|a5, (a7)
007754|moveq|#$6e, d0
007756|move.w|d0, -(a7)
007758|jsr|$23e8.l
00775E|addq.w|#$2, a7
007760|jsr|$4016.l
007766|jsr|$252e.l
00776C|movea.l|d0, a5
00776E|moveq|#$6f, d0
007770|move.w|d0, -(a7)
007772|jsr|$23e8.l
007778|addq.w|#$2, a7
00777A|move.l|a5, d0
00777C|movem.l|-$4(a6), a5
007782|unlk|a6
007784|rts|
007786|link.w|a6, #$fff8
00778A|movem.l|d7/a5, (a7)
00778E|moveq|#$2, d0
007790|move.w|d0, -(a7)
007792|moveq|#$1, d0
007794|move.w|d0, -(a7)
007796|jsr|$1084.l
00779C|addq.w|#$4, a7
00779E|movea.l|d0, a5
0077A0|move.b|$4(a5), d0
0077A4|ext.w|d0
0077A6|move.w|d0, d7
0077A8|tst.w|d7
0077AA|beq.b|$77b2
0077AC|cmpi.w|#$9, d7
0077B0|bne.b|$77de
0077B2|tst.w|d7
0077B4|bne.b|$77c0
0077B6|jsr|$7a7a.l
0077BC|move.w|d0, $18(a5)
0077C0|moveq|#$8, d0
0077C2|move.b|d0, $4(a5)
0077C6|move.w|$18(a5), -(a7)
0077CA|jsr|$24a4.l
0077D0|addq.w|#$2, a7
0077D2|move.l|a5, -(a7)
0077D4|jsr|$16c0.l
0077DA|addq.w|#$4, a7
0077DC|bra.b|$77f0
0077DE|pea.l|$1a(a5)
0077E2|move.l|#$b9de, -(a7)
0077E8|jsr|$7b36.l
0077EE|addq.w|#$8, a7
0077F0|movem.l|-$8(a6), d7/a5
0077F6|unlk|a6
0077F8|rts|
0077FA|link.w|a6, #$fff8
0077FE|movem.l|d7/a5, (a7)
007802|moveq|#$2, d0
007804|move.w|d0, -(a7)
007806|moveq|#$1, d0
007808|move.w|d0, -(a7)
00780A|jsr|$1084.l
007810|addq.w|#$4, a7
007812|movea.l|d0, a5
007814|move.b|$4(a5), d0
007818|ext.w|d0
00781A|move.w|d0, d7
00781C|tst.w|d7
00781E|bne.b|$7832
007820|moveq|#$9, d0
007822|move.b|d0, $4(a5)
007826|jsr|$7a7a.l
00782C|move.w|d0, $18(a5)
007830|bra.b|$7850
007832|cmpi.w|#$8, d7
007836|beq.b|$7850
007838|cmpi.w|#$9, d7
00783C|beq.b|$7850
00783E|pea.l|$1a(a5)
007842|move.l|#$b9f1, -(a7)
007848|jsr|$7b36.l
00784E|addq.w|#$8, a7
007850|move.w|$18(a5), -(a7)
007854|jsr|$24c4.l
00785A|addq.w|#$2, a7
00785C|ori.b|#$4, $11(a5)
007862|movem.l|-$8(a6), d7/a5
007868|unlk|a6
00786A|rts|
00786C|link.w|a6, #$fff0
007870|movem.l|d7/a4-a5, (a7)
007874|movea.l|$bf62.l, a0
00787A|move.w|(a0), d0
00787C|move.w|d0, d7
00787E|move.l|$bf62.l, d0
007884|move.l|d0, -(a7)
007886|move.w|#$4, d0
00788A|ext.l|d0
00788C|add.l|d0, (a7)
00788E|move.l|(a7)+, d0
007890|movea.l|d0, a5
007892|subq.w|#$1, d7
007894|blt.b|$78b6
007896|move.w|$2(a5), d0
00789A|cmp.w|$8(a6), d0
00789E|bne.b|$78b2
0078A0|move.l|#$ba10, -(a7)
0078A6|jsr|$7b36.l
0078AC|addq.w|#$4, a7
0078AE|bra.w|$79a6
0078B2|addq.l|#$4, a5
0078B4|bra.b|$7892
0078B6|movea.l|$bf62.l, a0
0078BC|move.w|(a0), d0
0078BE|move.w|d0, d7
0078C0|move.w|d7, d0
0078C2|ext.l|d0
0078C4|lsl.l|#$2, d0
0078C6|add.l|$bf62.l, d0
0078CC|move.l|d0, -(a7)
0078CE|move.w|#$4, d0
0078D2|ext.l|d0
0078D4|add.l|d0, (a7)
0078D6|move.l|(a7)+, d0
0078D8|movea.l|d0, a5
0078DA|move.w|d7, d0
0078DC|ext.l|d0
0078DE|divs.w|#$20, d0
0078E2|swap|d0
0078E4|tst.w|d0
0078E6|bne.w|$7990
0078EA|move.l|$bf62.l, -$4(a6)
0078F2|move.w|d7, d0
0078F4|addi.w|#$20, d0
0078F8|lsl.w|#$2, d0
0078FA|addq.w|#$4, d0
0078FC|move.w|d0, -(a7)
0078FE|jsr|$23b4.l
007904|addq.w|#$2, a7
007906|move.l|d0, $bf62.l
00790C|movea.l|-$4(a6), a0
007910|move.w|(a0), d0
007912|movea.l|$bf62.l, a0
007918|move.w|d0, (a0)
00791A|movea.l|-$4(a6), a0
00791E|move.w|$2(a0), d0
007922|movea.l|$bf62.l, a0
007928|move.w|d0, $2(a0)
00792C|move.l|$bf62.l, d0
007932|move.l|d0, -(a7)
007934|move.w|#$4, d0
007938|ext.l|d0
00793A|add.l|d0, (a7)
00793C|move.l|(a7)+, d0
00793E|movea.l|d0, a5
007940|move.l|-$4(a6), d0
007944|move.l|d0, -(a7)
007946|move.w|#$4, d0
00794A|ext.l|d0
00794C|add.l|d0, (a7)
00794E|move.l|(a7)+, d0
007950|movea.l|d0, a4
007952|subq.w|#$1, d7
007954|blt.b|$7964
007956|move.w|$2(a4), $2(a5)
00795C|move.w|(a4), (a5)
00795E|addq.l|#$4, a5
007960|addq.l|#$4, a4
007962|bra.b|$7952
007964|move.l|-$4(a6), -(a7)
007968|jsr|$7f62.l
00796E|addq.w|#$4, a7
007970|movea.l|$bf62.l, a0
007976|move.w|(a0), d0
007978|ext.l|d0
00797A|lsl.l|#$2, d0
00797C|add.l|$bf62.l, d0
007982|move.l|d0, -(a7)
007984|move.w|#$4, d0
007988|ext.l|d0
00798A|add.l|d0, (a7)
00798C|move.l|(a7)+, d0
00798E|movea.l|d0, a5
007990|move.w|$8(a6), $2(a5)
007996|jsr|$24e4.l
00799C|move.w|d0, (a5)
00799E|movea.l|$bf62.l, a0
0079A4|addq.w|#$1, (a0)
0079A6|movem.l|-$10(a6), d7/a4-a5
0079AC|unlk|a6
0079AE|rts|
0079B0|link.w|a6, #$fffc
0079B4|movem.l|d7, (a7)
0079B8|move.w|$8(a6), d0
0079BC|andi.w|#$ff, d0
0079C0|move.w|d0, d7
0079C2|move.l|$bdc2.l, -(a7)
0079C8|move.w|d7, -(a7)
0079CA|jsr|$86e4.l
0079D0|addq.w|#$6, a7
0079D2|cmpi.w|#$ffff, d0
0079D6|bne.b|$79e6
0079D8|move.l|#$ba2a, -(a7)
0079DE|jsr|$7b9e.l
0079E4|addq.w|#$4, a7
0079E6|movem.l|-$4(a6), d7
0079EC|unlk|a6
0079EE|rts|
0079F0|link.w|a6, #$fff8
0079F4|movem.l|d7/a5, (a7)
0079F8|movea.l|$8(a6), a5
0079FC|moveq|#$8, d7
0079FE|move.b|(a5)+, d0
007A00|ext.w|d0
007A02|move.w|d0, -(a7)
007A04|jsr|$79b0.l
007A0A|addq.w|#$2, a7
007A0C|subq.w|#$1, d7
007A0E|bne.b|$79fe
007A10|movem.l|-$8(a6), d7/a5
007A16|unlk|a6
007A18|rts|
007A1A|link.w|a6, #$fff6
007A1E|movem.l|d7/a5, (a7)
007A22|move.w|$8(a6), -$2(a6)
007A28|lea.l|-$2(a6), a5
007A2C|moveq|#$2, d7
007A2E|move.b|(a5)+, d0
007A30|ext.w|d0
007A32|move.w|d0, -(a7)
007A34|jsr|$79b0.l
007A3A|addq.w|#$2, a7
007A3C|subq.w|#$1, d7
007A3E|bne.b|$7a2e
007A40|movem.l|-$a(a6), d7/a5
007A46|unlk|a6
007A48|rts|
007A4A|link.w|a6, #$fff4
007A4E|movem.l|d7/a5, (a7)
007A52|move.l|$8(a6), -$4(a6)
007A58|lea.l|-$4(a6), a5
007A5C|moveq|#$4, d7
007A5E|move.b|(a5)+, d0
007A60|ext.w|d0
007A62|move.w|d0, -(a7)
007A64|jsr|$79b0.l
007A6A|addq.w|#$2, a7
007A6C|subq.w|#$1, d7
007A6E|bne.b|$7a5e
007A70|movem.l|-$c(a6), d7/a5
007A76|unlk|a6
007A78|rts|
007A7A|link.w|a6, #$0
007A7E|addq.w|#$1, $d2fa.l
007A84|move.w|$d2fa.l, d0
007A8A|unlk|a6
007A8C|rts|
007A8E|link.w|a6, #$fffe
007A92|move.w|$ba46.l, -$2(a6)
007A9A|move.w|$8(a6), $ba46.l
007AA2|move.w|-$2(a6), d0
007AA6|cmp.w|$8(a6), d0
007AAA|beq.b|$7ac4
007AAC|moveq|#$17, d0
007AAE|move.w|d0, -(a7)
007AB0|jsr|$79b0.l
007AB6|addq.w|#$2, a7
007AB8|move.w|$8(a6), -(a7)
007ABC|jsr|$79b0.l
007AC2|addq.w|#$2, a7
007AC4|move.w|-$2(a6), d0
007AC8|unlk|a6
007ACA|rts|
007ACC|link.w|a6, #$fff8
007AD0|movem.l|d7/a5, (a7)
007AD4|movea.l|$8(a6), a5
007AD8|move.b|(a5)+, d0
007ADA|ext.w|d0
007ADC|move.w|d0, d7
007ADE|beq.b|$7aec
007AE0|move.w|d7, -(a7)
007AE2|jsr|$79b0.l
007AE8|addq.w|#$2, a7
007AEA|bra.b|$7ad8
007AEC|moveq|#$5f, d0
007AEE|move.w|d0, -(a7)
007AF0|jsr|$79b0.l
007AF6|addq.w|#$2, a7
007AF8|clr.w|-(a7)
007AFA|jsr|$79b0.l
007B00|addq.w|#$2, a7
007B02|movem.l|-$8(a6), d7/a5
007B08|unlk|a6
007B0A|rts|
007B0C|link.w|a6, #$fff8
007B10|movem.l|d7/a5, (a7)
007B14|movea.l|$8(a6), a5
007B18|move.b|(a5)+, d0
007B1A|ext.w|d0
007B1C|move.w|d0, d7
007B1E|move.w|d0, -(a7)
007B20|jsr|$79b0.l
007B26|addq.w|#$2, a7
007B28|tst.w|d7
007B2A|bne.b|$7b18
007B2C|movem.l|-$8(a6), d7/a5
007B32|unlk|a6
007B34|rts|
007B36|link.w|a6, #$0
007B3A|clr.w|-(a7)
007B3C|clr.l|-(a7)
007B3E|pea.l|$c(a6)
007B42|move.l|$8(a6), -(a7)
007B46|jsr|$7bce.l
007B4C|lea.l|$e(a7), a7
007B50|addq.w|#$1, $ba48.l
007B56|unlk|a6
007B58|rts|
007B5A|link.w|a6, #$0
007B5E|clr.w|-(a7)
007B60|move.l|#$ba4e, -(a7)
007B66|pea.l|$c(a6)
007B6A|move.l|$8(a6), -(a7)
007B6E|jsr|$7bce.l
007B74|lea.l|$e(a7), a7
007B78|unlk|a6
007B7A|rts|
007B7C|link.w|a6, #$0
007B80|clr.w|-(a7)
007B82|move.l|#$ba56, -(a7)
007B88|pea.l|$c(a6)
007B8C|move.l|$8(a6), -(a7)
007B90|jsr|$7bce.l
007B96|lea.l|$e(a7), a7
007B9A|unlk|a6
007B9C|rts|
007B9E|link.w|a6, #$0
007BA2|moveq|#$1, d0
007BA4|move.w|d0, -(a7)
007BA6|move.l|#$ba5d, -(a7)
007BAC|pea.l|$c(a6)
007BB0|move.l|$8(a6), -(a7)
007BB4|jsr|$7bce.l
007BBA|lea.l|$e(a7), a7
007BBE|moveq|#$2, d0
007BC0|move.w|d0, -(a7)
007BC2|jsr|$8f54.l
007BC8|addq.w|#$2, a7
007BCA|unlk|a6
007BCC|rts|
007BCE|link.w|a6, #$fffc
007BD2|movem.l|d7, (a7)
007BD6|move.b|$bdc7.l, d0
007BDC|ext.w|d0
007BDE|andi.w|#$40, d0
007BE2|bne.w|$7cfe
007BE6|tst.w|$a866.l
007BEC|beq.b|$7c02
007BEE|move.w|$a866.l, -(a7)
007BF4|move.l|#$ba69, -(a7)
007BFA|jsr|$8044.l
007C00|addq.w|#$6, a7
007C02|tst.b|$bcfe.l
007C08|beq.b|$7c1e
007C0A|move.l|#$bcfe, -(a7)
007C10|move.l|#$ba6e, -(a7)
007C16|jsr|$8044.l
007C1C|addq.w|#$8, a7
007C1E|tst.w|$14(a6)
007C22|beq.b|$7c40
007C24|tst.l|$ba4a.l
007C2A|beq.b|$7c40
007C2C|move.l|$ba4a.l, -(a7)
007C32|move.l|#$ba73, -(a7)
007C38|jsr|$8044.l
007C3E|addq.w|#$8, a7
007C40|tst.l|$10(a6)
007C44|beq.b|$7c58
007C46|move.l|$10(a6), -(a7)
007C4A|move.l|#$ba7b, -(a7)
007C50|jsr|$8044.l
007C56|addq.w|#$8, a7
007C58|movea.l|$8(a6), a0
007C5C|addq.l|#$1, $8(a6)
007C60|move.b|(a0), d0
007C62|ext.w|d0
007C64|move.w|d0, d7
007C66|beq.w|$7cec
007C6A|cmpi.w|#$25, d7
007C6E|beq.b|$7c82
007C70|move.l|#$bb44, -(a7)
007C76|move.w|d7, -(a7)
007C78|jsr|$86e4.l
007C7E|addq.w|#$6, a7
007C80|bra.b|$7c58
007C82|movea.l|$8(a6), a0
007C86|addq.l|#$1, $8(a6)
007C8A|move.b|(a0), d0
007C8C|ext.w|d0
007C8E|move.w|d0, d7
007C90|move.w|d7, d0
007C92|movea.l|#$a6b6, a0
007C98|move.w|#$3, d1
007C9C|bra.b|$7ca0
007C9E|addq.w|#$4, a0
007CA0|cmp.w|(a0)+, d0
007CA2|dbeq|d1, $7c9e
007CA6|movea.l|(a0), a0
007CA8|jmp|(a0)
007CAA|bra.b|$7c58
007CAC|movea.l|$c(a6), a0
007CB0|addq.l|#$2, $c(a6)
007CB4|move.w|(a0), -(a7)
007CB6|move.l|#$ba80, -(a7)
007CBC|jsr|$8044.l
007CC2|bra.b|$7c7e
007CC4|movea.l|$c(a6), a0
007CC8|addq.l|#$4, $c(a6)
007CCC|move.l|(a0), -(a7)
007CCE|move.l|#$ba83, -(a7)
007CD4|bra.w|$7c50
007CD8|movea.l|$c(a6), a0
007CDC|addq.l|#$4, $c(a6)
007CE0|move.l|(a0), -(a7)
007CE2|move.l|#$ba86, -(a7)
007CE8|bra.w|$7c50
007CEC|move.l|#$bb44, -(a7)
007CF2|moveq|#$a, d0
007CF4|move.w|d0, -(a7)
007CF6|jsr|$86e4.l
007CFC|addq.w|#$6, a7
007CFE|movem.l|-$4(a6), d7
007D04|unlk|a6
007D06|rts|
007D08|link.w|a6, #$0
007D0C|move.l|$8(a6), d0
007D10|subi.l|#$0, d0
007D16|ext.l|d0
007D18|move.l|d0, -(a7)
007D1A|move.l|#$ba8a, -(a7)
007D20|jsr|$7b9e.l
007D26|addq.w|#$8, a7
007D28|unlk|a6
007D2A|rts|
007D2C|link.w|a6, #$0
007D30|move.l|#$baa6, -(a7)
007D36|jsr|$7b9e.l
007D3C|addq.w|#$4, a7
007D3E|unlk|a6
007D40|rts|
007D42|link.w|a6, #$fff2
007D46|movem.l|d6-d7/a5, (a7)
007D4A|movea.l|$8(a6), a5
007D4E|clr.w|d7
007D50|cmpi.w|#$6, d7
007D54|bge.b|$7d9e
007D56|moveq|#$4, d6
007D58|tst.w|d6
007D5A|blt.b|$7d9a
007D5C|move.b|(a5)+, d0
007D5E|ext.w|d0
007D60|move.w|d0, -$2(a6)
007D64|beq.b|$7d9e
007D66|subi.w|#$30, -$2(a6)
007D6C|move.w|-$2(a6), d0
007D70|cmpi.w|#$a, d0
007D74|bcs.b|$7d86
007D76|addi.w|#$fff9, -$2(a6)
007D7C|move.w|-$2(a6), d0
007D80|cmpi.w|#$10, d0
007D84|bcc.b|$7d9e
007D86|movea.w|d7, a0
007D88|adda.l|#$bdc6, a0
007D8E|move.w|-$2(a6), d0
007D92|lsl.w|d6, d0
007D94|or.b|d0, (a0)
007D96|subq.w|#$4, d6
007D98|bra.b|$7d58
007D9A|addq.w|#$1, d7
007D9C|bra.b|$7d50
007D9E|movem.l|-$e(a6), d6-d7/a5
007DA4|unlk|a6
007DA6|rts|
007DA8|link.w|a6, #$fff0
007DAC|movem.l|d7/a3-a5, (a7)
007DB0|move.l|$8(a6), d7
007DB4|addq.l|#$8, d7
007DB6|cmpi.l|#$ffffe0, d7
007DBC|bhi.w|$7e44
007DC0|cmpi.l|#$800, d7
007DC6|bcc.b|$7dce
007DC8|move.l|#$800, d7
007DCE|move.l|d7, -(a7)
007DD0|jsr|$934c.l
007DD6|addq.w|#$4, a7
007DD8|movea.l|d0, a5
007DDA|cmpi.l|#$ffffffff, d0
007DE0|beq.b|$7e44
007DE2|tst.l|$bad6.l
007DE8|bne.b|$7dfc
007DEA|movea.l|a5, a3
007DEC|move.l|a3, d0
007DEE|move.l|d0, $bab8.l
007DF4|move.l|d0, $bab4.l
007DFA|bra.b|$7e24
007DFC|move.l|$bad6.l, d0
007E02|cmp.l|a5, d0
007E04|bne.b|$7e10
007E06|subq.l|#$8, a5
007E08|addq.l|#$8, d7
007E0A|movea.l|$4(a5), a3
007E0E|bra.b|$7e24
007E10|movea.l|$bad6.l, a4
007E16|subq.l|#$8, a4
007E18|movea.l|a4, a0
007E1A|move.l|$4(a0), d0
007E1E|movea.l|d0, a3
007E20|move.l|a5, $4(a4)
007E24|move.l|d7, d0
007E26|subq.l|#$8, d0
007E28|ori.w|#$1, d0
007E2C|move.l|d0, (a5)
007E2E|move.l|d7, d0
007E30|add.l|a5, d0
007E32|move.l|d0, $bad6.l
007E38|movea.l|d0, a4
007E3A|subq.l|#$8, a4
007E3C|movea.l|a4, a0
007E3E|clr.l|(a0)
007E40|move.l|a3, $4(a4)
007E44|movem.l|-$10(a6), d7/a3-a5
007E4A|unlk|a6
007E4C|rts|
007E4E|link.w|a6, #$fff0
007E52|movem.l|d6-d7/a4-a5, (a7)
007E56|clr.l|d7
007E58|move.l|$8(a6), d0
007E5C|addq.l|#$6, d0
007E5E|subq.l|#$1, d0
007E60|andi.w|#$fffe, d0
007E64|move.l|d0, d6
007E66|cmp.l|$8(a6), d6
007E6A|bcc.b|$7e72
007E6C|clr.l|d0
007E6E|bra.w|$7f40
007E72|suba.l|a4, a4
007E74|movea.l|$bab4.l, a5
007E7A|move.l|a5, d0
007E7C|beq.b|$7efa
007E7E|move.l|(a5), d0
007E80|move.l|d0, d7
007E82|andi.l|#$1, d0
007E88|beq.b|$7edc
007E8A|move.l|a4, d0
007E8C|beq.b|$7e9c
007E8E|move.l|d7, d0
007E90|andi.w|#$fffe, d0
007E94|add.l|d0, (a4)
007E96|move.l|(a4), d0
007E98|move.l|d0, d7
007E9A|movea.l|a4, a5
007E9C|movea.l|a5, a4
007E9E|cmp.l|d7, d6
007EA0|bcc.b|$7ede
007EA2|sub.l|d6, d7
007EA4|move.l|d7, d0
007EA6|cmpi.l|#$4, d0
007EAC|bcc.b|$7eb8
007EAE|move.l|(a5), d0
007EB0|andi.w|#$fffe, d0
007EB4|move.l|d0, (a5)
007EB6|bra.b|$7ecc
007EB8|move.l|d6, (a5)
007EBA|move.l|d6, d0
007EBC|add.l|a5, d0
007EBE|move.l|d0, $bab4.l
007EC4|movea.l|$bab4.l, a0
007ECA|move.l|d7, (a0)
007ECC|move.l|a5, d0
007ECE|move.l|d0, -(a7)
007ED0|move.w|#$4, d0
007ED4|ext.l|d0
007ED6|add.l|d0, (a7)
007ED8|move.l|(a7)+, d0
007EDA|bra.b|$7f40
007EDC|suba.l|a4, a4
007EDE|tst.l|d7
007EE0|beq.b|$7eee
007EE2|move.l|d7, d0
007EE4|andi.w|#$fffe, d0
007EE8|add.l|a5, d0
007EEA|movea.l|d0, a5
007EEC|bra.b|$7ef2
007EEE|movea.l|$4(a5), a5
007EF2|cmpa.l|$bab4.l, a5
007EF8|bne.b|$7e7e
007EFA|move.l|a4, d0
007EFC|beq.b|$7f04
007EFE|move.l|a4, $bab4.l
007F04|addq.w|#$1, $babc.l
007F0A|move.w|$babc.l, d0
007F10|cmpi.w|#$2, d0
007F14|bcs.b|$7f20
007F16|subq.w|#$1, $babc.l
007F1C|bra.w|$7e6c
007F20|move.l|d6, -(a7)
007F22|jsr|$7da8.l
007F28|addq.w|#$4, a7
007F2A|move.l|$8(a6), -(a7)
007F2E|jsr|$7e4e.l
007F34|addq.w|#$4, a7
007F36|movea.l|d0, a5
007F38|subq.w|#$1, $babc.l
007F3E|move.l|a5, d0
007F40|movem.l|-$10(a6), d6-d7/a4-a5
007F46|unlk|a6
007F48|rts|
007F4A|link.w|a6, #$0
007F4E|clr.l|d0
007F50|move.w|$8(a6), d0
007F54|move.l|d0, -(a7)
007F56|jsr|$7e4e.l
007F5C|addq.w|#$4, a7
007F5E|unlk|a6
007F60|rts|
007F62|link.w|a6, #$fff8
007F66|movem.l|d7/a5, (a7)
007F6A|move.l|$8(a6), d0
007F6E|move.l|d0, -(a7)
007F70|move.w|#$4, d0
007F74|ext.l|d0
007F76|sub.l|d0, (a7)
007F78|move.l|(a7)+, d0
007F7A|movea.l|d0, a5
007F7C|tst.l|(a5)
007F7E|bne.b|$7fb8
007F80|clr.w|d7
007F82|movea.w|d7, a0
007F84|adda.l|#$babe, a0
007F8A|tst.b|(a0)
007F8C|beq.b|$7fb2
007F8E|move.w|d7, d0
007F90|addq.w|#$1, d7
007F92|movea.w|d0, a0
007F94|adda.l|#$babe, a0
007F9A|move.b|(a0), d0
007F9C|ext.w|d0
007F9E|move.w|d0, -(a7)
007FA0|moveq|#$2, d0
007FA2|move.w|d0, -(a7)
007FA4|moveq|#$3, d0
007FA6|move.w|d0, -(a7)
007FA8|jsr|$989a.l
007FAE|addq.w|#$6, a7
007FB0|bra.b|$7f82
007FB2|jsr|$8faa.l
007FB8|ori.l|#$1, (a5)
007FBE|movem.l|-$8(a6), d7/a5
007FC4|unlk|a6
007FC6|rts|
007FC8|link.w|a6, #$fff8
007FCC|movem.l|a4-a5, (a7)
007FD0|movea.l|$8(a6), a5
007FD4|movea.l|$c(a6), a4
007FD8|clr.w|d1
007FDA|move.b|(a4)+, d1
007FDC|clr.w|d0
007FDE|move.b|(a5), d0
007FE0|cmp.w|d1, d0
007FE2|bne.b|$7fec
007FE4|tst.b|(a5)+
007FE6|bne.b|$7fd8
007FE8|clr.w|d0
007FEA|bra.b|$7ff6
007FEC|clr.w|d1
007FEE|move.b|-(a4), d1
007FF0|clr.w|d0
007FF2|move.b|(a5), d0
007FF4|sub.w|d1, d0
007FF6|movem.l|-$8(a6), a4-a5
007FFC|unlk|a6
007FFE|rts|
008000|link.w|a6, #$fff8
008004|movem.l|a4-a5, (a7)
008008|movea.l|$c(a6), a5
00800C|movea.l|$8(a6), a4
008010|move.b|(a5)+, (a4)+
008012|bne.b|$8010
008014|move.l|$8(a6), d0
008018|movem.l|-$8(a6), a4-a5
00801E|unlk|a6
008020|rts|
008022|link.w|a6, #$fff8
008026|movem.l|a4-a5, (a7)
00802A|movea.l|$8(a6), a5
00802E|movea.l|a5, a4
008030|tst.b|(a5)+
008032|bne.b|$8030
008034|move.l|a5, d0
008036|sub.l|a4, d0
008038|subq.w|#$1, d0
00803A|movem.l|-$8(a6), a4-a5
008040|unlk|a6
008042|rts|
008044|link.w|a6, #$0
008048|pea.l|$8(a6)
00804C|move.l|#$bb44, -(a7)
008052|jsr|$80b2.l
008058|addq.w|#$8, a7
00805A|unlk|a6
00805C|rts|
00805E|link.w|a6, #$0
008062|pea.l|$c(a6)
008066|move.l|$8(a6), -(a7)
00806A|jsr|$80b2.l
008070|addq.w|#$8, a7
008072|unlk|a6
008074|rts|
008076|link.w|a6, #$ffe6
00807A|pea.l|-$1a(a6)
00807E|move.w|#$8000, -(a7)
008082|move.l|$8(a6), -(a7)
008086|jsr|$892a.l
00808C|lea.l|$a(a7), a7
008090|pea.l|$c(a6)
008094|pea.l|-$1a(a6)
008098|jsr|$80b2.l
00809E|addq.w|#$8, a7
0080A0|pea.l|-$1a(a6)
0080A4|clr.w|-(a7)
0080A6|jsr|$86e4.l
0080AC|addq.w|#$6, a7
0080AE|unlk|a6
0080B0|rts|
0080B2|link.w|a6, #$ff96
0080B6|movem.l|d7/a4-a5, (a7)
0080BA|move.l|$c(a6), -$4(a6)
0080C0|movea.l|-$4(a6), a0
0080C4|move.l|(a0), d0
0080C6|movea.l|d0, a4
0080C8|addq.l|#$4, -$4(a6)
0080CC|move.b|(a4)+, d0
0080CE|ext.w|d0
0080D0|move.w|d0, d7
0080D2|cmpi.w|#$25, d0
0080D6|beq.b|$80ee
0080D8|tst.w|d7
0080DA|beq.w|$8414
0080DE|move.l|$8(a6), -(a7)
0080E2|move.w|d7, -(a7)
0080E4|jsr|$86e4.l
0080EA|addq.w|#$6, a7
0080EC|bra.b|$80cc
0080EE|moveq|#$20, d0
0080F0|move.w|d0, -$10(a6)
0080F4|moveq|#$ff, d0
0080F6|move.w|d0, -$14(a6)
0080FA|moveq|#$ff, d0
0080FC|move.w|d0, -$12(a6)
008100|move.b|(a4)+, d0
008102|ext.w|d0
008104|move.w|d0, d7
008106|cmpi.w|#$2d, d7
00810A|bne.b|$811a
00810C|moveq|#$1, d0
00810E|move.w|d0, -$e(a6)
008112|move.b|(a4)+, d0
008114|ext.w|d0
008116|move.w|d0, d7
008118|bra.b|$811e
00811A|clr.w|-$e(a6)
00811E|cmpi.w|#$30, d7
008122|bne.b|$8130
008124|moveq|#$30, d0
008126|move.w|d0, -$10(a6)
00812A|move.b|(a4)+, d0
00812C|ext.w|d0
00812E|move.w|d0, d7
008130|cmpi.w|#$2a, d7
008134|bne.b|$815e
008136|movea.l|-$4(a6), a0
00813A|addq.l|#$2, -$4(a6)
00813E|move.w|(a0), d0
008140|move.w|d0, -$14(a6)
008144|bge.b|$8156
008146|moveq|#$1, d0
008148|move.w|d0, -$e(a6)
00814C|move.w|-$14(a6), d0
008150|neg.w|d0
008152|move.w|d0, -$14(a6)
008156|move.b|(a4)+, d0
008158|ext.w|d0
00815A|move.w|d0, d7
00815C|bra.b|$818a
00815E|clr.w|-$14(a6)
008162|cmpi.w|#$30, d7
008166|blt.b|$818a
008168|cmpi.w|#$39, d7
00816C|bgt.b|$818a
00816E|move.w|-$14(a6), d1
008172|muls.w|#$a, d1
008176|move.w|d7, d0
008178|add.w|d1, d0
00817A|subi.w|#$30, d0
00817E|move.w|d0, -$14(a6)
008182|move.b|(a4)+, d0
008184|ext.w|d0
008186|move.w|d0, d7
008188|bra.b|$8162
00818A|cmpi.w|#$2e, d7
00818E|bne.b|$81de
008190|move.b|(a4)+, d0
008192|ext.w|d0
008194|move.w|d0, d7
008196|cmpi.w|#$2a, d7
00819A|bne.b|$81b2
00819C|movea.l|-$4(a6), a0
0081A0|addq.l|#$2, -$4(a6)
0081A4|move.w|(a0), d0
0081A6|move.w|d0, -$12(a6)
0081AA|move.b|(a4)+, d0
0081AC|ext.w|d0
0081AE|move.w|d0, d7
0081B0|bra.b|$81de
0081B2|clr.w|-$12(a6)
0081B6|cmpi.w|#$30, d7
0081BA|blt.b|$81de
0081BC|cmpi.w|#$39, d7
0081C0|bgt.b|$81de
0081C2|move.w|-$12(a6), d1
0081C6|muls.w|#$a, d1
0081CA|move.w|d7, d0
0081CC|add.w|d1, d0
0081CE|subi.w|#$30, d0
0081D2|move.w|d0, -$12(a6)
0081D6|move.b|(a4)+, d0
0081D8|ext.w|d0
0081DA|move.w|d0, d7
0081DC|bra.b|$81b6
0081DE|cmpi.w|#$6c, d7
0081E2|bne.b|$820a
0081E4|move.b|(a4)+, d0
0081E6|ext.w|d0
0081E8|move.w|d0, d7
0081EA|cmpi.w|#$64, d7
0081EE|beq.b|$8202
0081F0|cmpi.w|#$6f, d7
0081F4|beq.b|$8202
0081F6|cmpi.w|#$75, d7
0081FA|beq.b|$8202
0081FC|cmpi.w|#$78, d7
008200|bne.b|$820a
008202|move.w|d7, d0
008204|andi.w|#$ffdf, d0
008208|move.w|d0, d7
00820A|move.l|a6, d0
00820C|move.l|d0, -(a7)
00820E|move.w|#$5e, d0
008212|ext.l|d0
008214|sub.l|d0, (a7)
008216|move.l|(a7)+, d0
008218|move.l|d0, -$c(a6)
00821C|movea.l|d0, a5
00821E|move.w|d7, d0
008220|movea.l|#$a6d6, a0
008226|move.w|#$e, d1
00822A|bra.b|$822e
00822C|addq.w|#$4, a0
00822E|cmp.w|(a0)+, d0
008230|dbeq|d1, $822c
008234|movea.l|(a0), a0
008236|jmp|(a0)
008238|bra.w|$8388
00823C|movea.l|-$4(a6), a0
008240|addq.l|#$2, -$4(a6)
008244|move.w|(a0), d0
008246|move.w|d0, -$1e(a6)
00824A|tst.w|-$1e(a6)
00824E|bge.b|$825e
008250|move.w|-$1e(a6), d0
008254|neg.w|d0
008256|move.w|d0, -$1e(a6)
00825A|moveq|#$2d, d0
00825C|move.b|d0, (a5)+
00825E|moveq|#$a, d0
008260|move.w|d0, -(a7)
008262|move.w|-$1e(a6), -(a7)
008266|move.l|a5, -(a7)
008268|jsr|$841e.l
00826E|addq.w|#$8, a7
008270|movea.l|d0, a5
008272|bra.w|$8388
008276|moveq|#$a, d0
008278|move.w|d0, -(a7)
00827A|movea.l|-$4(a6), a0
00827E|addq.l|#$2, -$4(a6)
008282|move.w|(a0), -(a7)
008284|bra.b|$8266
008286|moveq|#$8, d0
008288|bra.b|$8278
00828A|moveq|#$10, d0
00828C|bra.b|$8278
00828E|movea.l|-$4(a6), a0
008292|move.l|(a0), d0
008294|move.l|d0, -$1e(a6)
008298|addq.l|#$4, -$4(a6)
00829C|tst.l|-$1e(a6)
0082A0|bge.b|$82b0
0082A2|move.l|-$1e(a6), d0
0082A6|neg.l|d0
0082A8|move.l|d0, -$1e(a6)
0082AC|moveq|#$2d, d0
0082AE|move.b|d0, (a5)+
0082B0|moveq|#$a, d0
0082B2|move.w|d0, -(a7)
0082B4|move.l|-$1e(a6), -(a7)
0082B8|move.l|a5, -(a7)
0082BA|jsr|$848c.l
0082C0|lea.l|$a(a7), a7
0082C4|bra.b|$8270
0082C6|moveq|#$a, d0
0082C8|move.w|d0, -(a7)
0082CA|movea.l|-$4(a6), a0
0082CE|move.l|(a0), -(a7)
0082D0|move.l|a5, -(a7)
0082D2|jsr|$848c.l
0082D8|lea.l|$a(a7), a7
0082DC|movea.l|d0, a5
0082DE|addq.l|#$4, -$4(a6)
0082E2|bra.w|$8388
0082E6|moveq|#$8, d0
0082E8|bra.b|$82c8
0082EA|moveq|#$10, d0
0082EC|bra.b|$82c8
0082EE|movea.l|-$4(a6), a0
0082F2|move.l|(a0), d0
0082F4|move.l|$4(a0), d1
0082F8|move.l|d0, -$1e(a6)
0082FC|move.l|d1, -$1a(a6)
008300|addq.l|#$8, -$4(a6)
008304|move.l|a5, -(a7)
008306|move.w|-$12(a6), -(a7)
00830A|move.l|-$1a(a6), -(a7)
00830E|move.l|-$1e(a6), -(a7)
008312|move.w|d7, -(a7)
008314|jsr|$8f6e.l
00831A|lea.l|$10(a7), a7
00831E|bra.w|$8270
008322|movea.l|-$4(a6), a0
008326|move.l|(a0), d0
008328|move.l|d0, -$8(a6)
00832C|bne.b|$8336
00832E|move.l|#$a6ce, -$8(a6)
008336|addq.l|#$4, -$4(a6)
00833A|move.l|-$8(a6), d0
00833E|move.l|d0, -$c(a6)
008342|movea.l|d0, a5
008344|tst.b|(a5)+
008346|beq.b|$835a
008348|tst.w|-$12(a6)
00834C|blt.b|$8344
00834E|move.l|a5, d0
008350|sub.l|-$8(a6), d0
008354|cmp.w|-$12(a6), d0
008358|ble.b|$8344
00835A|subq.l|#$1, a5
00835C|bra.b|$8388
00835E|movea.l|-$4(a6), a0
008362|addq.l|#$2, -$4(a6)
008366|move.w|(a0), d0
008368|move.b|d0, -$1e(a6)
00836C|move.b|-$1e(a6), (a5)+
008370|bra.b|$8388
008372|movea.l|-$4(a6), a0
008376|move.l|(a0), -(a7)
008378|move.l|$8(a6), -(a7)
00837C|jsr|$80b2.l
008382|addq.w|#$8, a7
008384|bra.w|$82de
008388|move.l|-$c(a6), d0
00838C|move.l|d0, -(a7)
00838E|move.w|-$14(a6), d0
008392|ext.l|d0
008394|add.l|d0, (a7)
008396|move.l|(a7)+, d0
008398|sub.l|a5, d0
00839A|move.w|d0, -$16(a6)
00839E|bge.b|$83a4
0083A0|clr.w|-$16(a6)
0083A4|tst.w|-$e(a6)
0083A8|bne.b|$83c8
0083AA|move.w|-$16(a6), d0
0083AE|subq.w|#$1, -$16(a6)
0083B2|tst.w|d0
0083B4|beq.b|$83c8
0083B6|move.l|$8(a6), -(a7)
0083BA|move.w|-$10(a6), -(a7)
0083BE|jsr|$86e4.l
0083C4|addq.w|#$6, a7
0083C6|bra.b|$83aa
0083C8|move.l|-$c(a6), d0
0083CC|cmp.l|a5, d0
0083CE|bcc.b|$83ec
0083D0|move.l|$8(a6), -(a7)
0083D4|movea.l|-$c(a6), a0
0083D8|addq.l|#$1, -$c(a6)
0083DC|move.b|(a0), d0
0083DE|ext.w|d0
0083E0|move.w|d0, -(a7)
0083E2|jsr|$86e4.l
0083E8|addq.w|#$6, a7
0083EA|bra.b|$83c8
0083EC|tst.w|-$e(a6)
0083F0|beq.w|$80cc
0083F4|move.w|-$16(a6), d0
0083F8|subq.w|#$1, -$16(a6)
0083FC|tst.w|d0
0083FE|beq.w|$80cc
008402|move.l|$8(a6), -(a7)
008406|move.w|-$10(a6), -(a7)
00840A|jsr|$86e4.l
008410|addq.w|#$6, a7
008412|bra.b|$83f4
008414|movem.l|-$6a(a6), d7/a4-a5
00841A|unlk|a6
00841C|rts|
00841E|link.w|a6, #$ffea
008422|movem.l|d6-d7/a5, (a7)
008426|move.w|$c(a6), d7
00842A|movea.l|a6, a5
00842C|clr.b|-(a5)
00842E|move.w|d7, d0
008430|andi.l|#$ffff, d0
008436|divu.w|$e(a6), d0
00843A|move.w|d0, d6
00843C|beq.b|$8460
00843E|move.w|d7, d0
008440|andi.l|#$ffff, d0
008446|divu.w|$e(a6), d0
00844A|swap|d0
00844C|swap|d0
00844E|clr.w|d0
008450|swap|d0
008452|movea.l|d0, a0
008454|adda.l|#$a730, a0
00845A|move.b|(a0), -(a5)
00845C|move.w|d6, d7
00845E|bra.b|$842e
008460|move.w|d7, -(a7)
008462|clr.w|-(a7)
008464|movea.l|(a7)+, a0
008466|adda.l|#$a730, a0
00846C|move.b|(a0), -(a5)
00846E|tst.b|(a5)
008470|beq.b|$847e
008472|movea.l|$8(a6), a0
008476|addq.l|#$1, $8(a6)
00847A|move.b|(a5)+, (a0)
00847C|bra.b|$846e
00847E|move.l|$8(a6), d0
008482|movem.l|-$16(a6), d6-d7/a5
008488|unlk|a6
00848A|rts|
00848C|link.w|a6, #$ffe2
008490|movem.l|d7/a4-a5, (a7)
008494|movea.l|$8(a6), a5
008498|move.w|$10(a6), d7
00849C|lea.l|-$1(a6), a4
0084A0|clr.b|-(a4)
0084A2|clr.l|d0
0084A4|move.w|d7, d0
0084A6|move.l|d0, -(a7)
0084A8|move.l|$c(a6), -(a7)
0084AC|jsr|$99a8.l
0084B2|addq.w|#$8, a7
0084B4|move.l|d0, -$12(a6)
0084B8|beq.b|$84de
0084BA|clr.l|d0
0084BC|move.w|d7, d0
0084BE|move.l|d0, -(a7)
0084C0|move.l|$c(a6), -(a7)
0084C4|jsr|$99f0.l
0084CA|addq.w|#$8, a7
0084CC|movea.l|d0, a0
0084CE|adda.l|#$a730, a0
0084D4|move.b|(a0), -(a4)
0084D6|move.l|-$12(a6), $c(a6)
0084DC|bra.b|$84a2
0084DE|movea.l|$c(a6), a0
0084E2|adda.l|#$a730, a0
0084E8|move.b|(a0), -(a4)
0084EA|tst.b|(a4)
0084EC|beq.b|$84f2
0084EE|move.b|(a4)+, (a5)+
0084F0|bra.b|$84ea
0084F2|move.l|a5, d0
0084F4|movem.l|-$1e(a6), d7/a4-a5
0084FA|unlk|a6
0084FC|rts|
0084FE|link.w|a6, #$fff8
008502|movem.l|d7/a5, (a7)
008506|movea.l|$8(a6), a5
00850A|addq.w|#$1, $c(a5)
00850E|ble.b|$851c
008510|move.l|a5, -(a7)
008512|movea.l|$e(a5), a0
008516|jsr|(a0)
008518|addq.w|#$4, a7
00851A|bra.b|$8524
00851C|movea.l|(a5), a0
00851E|addq.l|#$1, (a5)
008520|clr.w|d0
008522|move.b|(a0), d0
008524|move.w|d0, d7
008526|cmpi.w|#$d, d0
00852A|bne.b|$8538
00852C|move.b|$16(a5), d0
008530|ext.w|d0
008532|andi.w|#$8, d0
008536|bne.b|$850a
008538|move.w|d7, d0
00853A|movem.l|-$8(a6), d7/a5
008540|unlk|a6
008542|rts|
008544|link.w|a6, #$fffc
008548|movem.l|a5, (a7)
00854C|movea.l|$a(a6), a5
008550|cmpi.l|#$8ac6, $e(a5)
008558|bne.b|$8580
00855A|move.l|#$85c8, $e(a5)
008562|move.l|#$86b4, $12(a5)
00856A|clr.w|$c(a5)
00856E|ori.b|#$4, $16(a5)
008574|move.w|$8(a6), $18(a5)
00857A|move.w|$8(a6), d0
00857E|bra.b|$85be
008580|cmpi.l|#$8c50, $e(a5)
008588|bne.b|$8594
00858A|move.l|#$85fc, $e(a5)
008592|bra.b|$8562
008594|cmpi.l|#$8d16, $e(a5)
00859C|bne.b|$85a8
00859E|move.l|#$864e, $e(a5)
0085A6|bra.b|$8562
0085A8|cmpi.l|#$8d9a, $e(a5)
0085B0|bne.b|$85bc
0085B2|move.l|#$8682, $e(a5)
0085BA|bra.b|$8562
0085BC|moveq|#$ff, d0
0085BE|movem.l|-$4(a6), a5
0085C4|unlk|a6
0085C6|rts|
0085C8|link.w|a6, #$fffc
0085CC|movem.l|a5, (a7)
0085D0|movea.l|$8(a6), a5
0085D4|move.l|#$8ac6, $e(a5)
0085DC|move.l|#$8af0, $12(a5)
0085E4|clr.w|$c(a5)
0085E8|andi.b|#$fb, $16(a5)
0085EE|move.w|$18(a5), d0
0085F2|movem.l|-$4(a6), a5
0085F8|unlk|a6
0085FA|rts|
0085FC|link.w|a6, #$fffc
008600|movem.l|a5, (a7)
008604|movea.l|$8(a6), a5
008608|move.l|#$8c50, $e(a5)
008610|move.l|#$8db6, $12(a5)
008618|move.l|(a5), d0
00861A|sub.l|$4(a5), d0
00861E|move.w|d0, $c(a5)
008622|ble.b|$863a
008624|move.l|$8(a5), d0
008628|move.l|d0, -(a7)
00862A|move.w|#$200, d0
00862E|ext.l|d0
008630|add.l|d0, (a7)
008632|move.l|(a7)+, d0
008634|sub.l|(a5), d0
008636|move.w|d0, $c(a5)
00863A|andi.b|#$fb, $16(a5)
008640|move.w|$18(a5), d0
008644|movem.l|-$4(a6), a5
00864A|unlk|a6
00864C|rts|
00864E|link.w|a6, #$fffc
008652|movem.l|a5, (a7)
008656|movea.l|$8(a6), a5
00865A|move.l|#$8d16, $e(a5)
008662|move.l|#$8e02, $12(a5)
00866A|clr.w|$c(a5)
00866E|andi.b|#$fb, $16(a5)
008674|move.w|$18(a5), d0
008678|movem.l|-$4(a6), a5
00867E|unlk|a6
008680|rts|
008682|link.w|a6, #$fffc
008686|movem.l|a5, (a7)
00868A|movea.l|$8(a6), a5
00868E|move.l|#$8d9a, $e(a5)
008696|move.l|(a5), -(a7)
008698|jsr|$8022.l
00869E|addq.w|#$4, a7
0086A0|neg.w|d0
0086A2|move.w|d0, $c(a5)
0086A6|move.w|$18(a5), d0
0086AA|movem.l|-$4(a6), a5
0086B0|unlk|a6
0086B2|rts|
0086B4|link.w|a6, #$fff8
0086B8|movem.l|d7/a5, (a7)
0086BC|move.w|$8(a6), d7
0086C0|movea.l|$a(a6), a5
0086C4|move.l|a5, -(a7)
0086C6|movea.l|$e(a5), a0
0086CA|jsr|(a0)
0086CC|addq.w|#$4, a7
0086CE|move.l|a5, -(a7)
0086D0|move.w|d7, -(a7)
0086D2|jsr|$86e4.l
0086D8|addq.w|#$6, a7
0086DA|movem.l|-$8(a6), d7/a5
0086E0|unlk|a6
0086E2|rts|
0086E4|link.w|a6, #$fff8
0086E8|movem.l|d7/a5, (a7)
0086EC|move.w|$8(a6), d7
0086F0|movea.l|$a(a6), a5
0086F4|cmpi.w|#$a, d7
0086F8|bne.b|$8714
0086FA|move.b|$16(a5), d0
0086FE|ext.w|d0
008700|andi.w|#$8, d0
008704|beq.b|$8714
008706|move.l|a5, -(a7)
008708|moveq|#$d, d0
00870A|move.w|d0, -(a7)
00870C|jsr|$86e4.l
008712|addq.w|#$6, a7
008714|subq.w|#$1, $c(a5)
008718|bge.b|$8728
00871A|move.l|a5, -(a7)
00871C|move.w|d7, -(a7)
00871E|movea.l|$12(a5), a0
008722|jsr|(a0)
008724|addq.w|#$6, a7
008726|bra.b|$8730
008728|movea.l|(a5), a0
00872A|addq.l|#$1, (a5)
00872C|move.w|d7, d0
00872E|move.b|d0, (a0)
008730|movem.l|-$8(a6), d7/a5
008736|unlk|a6
008738|rts|
00873A|link.w|a6, #$fffc
00873E|movem.l|a5, (a7)
008742|movea.l|#$bada, a5
008748|cmpa.l|#$bb2a, a5
00874E|bcc.b|$8782
008750|tst.l|(a5)
008752|beq.b|$8762
008754|movea.l|(a5), a0
008756|move.b|$16(a0), d0
00875A|ext.w|d0
00875C|andi.w|#$1, d0
008760|bne.b|$877e
008762|moveq|#$ff, d0
008764|move.w|d0, -(a7)
008766|move.l|(a5), -(a7)
008768|move.l|$c(a6), -(a7)
00876C|move.l|$8(a6), -(a7)
008770|jsr|$878e.l
008776|lea.l|$e(a7), a7
00877A|move.l|d0, (a5)
00877C|bra.b|$8784
00877E|addq.l|#$4, a5
008780|bra.b|$8748
008782|clr.l|d0
008784|movem.l|-$4(a6), a5
00878A|unlk|a6
00878C|rts|
00878E|link.w|a6, #$ffe8
008792|movem.l|d5-d7/a5, (a7)
008796|movea.l|$10(a6), a5
00879A|move.w|$14(a6), d7
00879E|moveq|#$1, d6
0087A0|clr.w|-$2(a6)
0087A4|clr.w|-$4(a6)
0087A8|moveq|#$1, d0
0087AA|move.w|d0, -$6(a6)
0087AE|movea.l|$c(a6), a0
0087B2|addq.l|#$1, $c(a6)
0087B6|move.b|(a0), d5
0087B8|moveq|#$72, d0
0087BA|move.b|d0, -$8(a6)
0087BE|move.b|d5, d0
0087C0|ext.w|d0
0087C2|cmpi.w|#$72, d0
0087C6|bne.w|$88dc
0087CA|clr.w|d6
0087CC|moveq|#$77, d0
0087CE|move.b|d0, -$8(a6)
0087D2|movea.l|$c(a6), a0
0087D6|move.b|(a0), d5
0087D8|beq.b|$8806
0087DA|move.b|d5, d0
0087DC|ext.w|d0
0087DE|cmpi.w|#$62, d0
0087E2|bne.w|$8900
0087E6|clr.w|-$6(a6)
0087EA|addq.l|#$1, $c(a6)
0087EE|movea.l|$c(a6), a0
0087F2|move.b|(a0), d5
0087F4|beq.b|$8806
0087F6|move.b|d5, d0
0087F8|ext.w|d0
0087FA|cmpi.w|#$62, d0
0087FE|bne.w|$891e
008802|clr.w|-$6(a6)
008806|tst.w|d7
008808|bge.b|$8820
00880A|tst.w|-$2(a6)
00880E|bne.b|$8820
008810|move.w|d6, -(a7)
008812|move.l|$8(a6), -(a7)
008816|jsr|$91a0.l
00881C|addq.w|#$6, a7
00881E|move.w|d0, d7
008820|tst.w|d7
008822|bge.b|$8864
008824|tst.w|-$2(a6)
008828|bne.b|$8830
00882A|tst.w|-$4(a6)
00882E|beq.b|$8864
008830|move.w|#$1b6, -(a7)
008834|move.l|$8(a6), -(a7)
008838|jsr|$9012.l
00883E|addq.w|#$6, a7
008840|move.w|d0, d7
008842|blt.b|$8864
008844|cmpi.w|#$1, d6
008848|beq.b|$8864
00884A|move.w|d7, -(a7)
00884C|jsr|$8fc2.l
008852|addq.w|#$2, a7
008854|move.w|d6, -(a7)
008856|move.l|$8(a6), -(a7)
00885A|jsr|$91a0.l
008860|addq.w|#$6, a7
008862|move.w|d0, d7
008864|tst.w|d7
008866|blt.w|$891e
00886A|tst.w|-$4(a6)
00886E|beq.b|$8880
008870|moveq|#$2, d0
008872|move.w|d0, -(a7)
008874|clr.l|-(a7)
008876|move.w|d7, -(a7)
008878|jsr|$9174.l
00887E|addq.w|#$8, a7
008880|move.l|a5, d0
008882|bne.b|$88a2
008884|moveq|#$1a, d0
008886|move.w|d0, -(a7)
008888|jsr|$7f4a.l
00888E|addq.w|#$2, a7
008890|movea.l|d0, a5
008892|move.l|a5, d0
008894|bne.b|$88a2
008896|move.w|d7, -(a7)
008898|jsr|$8fc2.l
00889E|addq.w|#$2, a7
0088A0|bra.b|$891e
0088A2|moveq|#$1, d0
0088A4|move.b|d0, $16(a5)
0088A8|tst.w|-$6(a6)
0088AC|beq.b|$88b4
0088AE|ori.b|#$8, $16(a5)
0088B4|clr.l|d0
0088B6|move.l|d0, $4(a5)
0088BA|move.l|d0, (a5)
0088BC|move.l|d0, $8(a5)
0088C0|clr.w|$c(a5)
0088C4|move.l|#$8ac6, $e(a5)
0088CC|move.l|#$8af0, $12(a5)
0088D4|move.b|d7, $17(a5)
0088D8|move.l|a5, d0
0088DA|bra.b|$8920
0088DC|move.b|d5, d0
0088DE|ext.w|d0
0088E0|cmpi.w|#$77, d0
0088E4|bne.b|$88ee
0088E6|addq.w|#$1, -$2(a6)
0088EA|bra.w|$87d2
0088EE|move.b|d5, d0
0088F0|ext.w|d0
0088F2|cmpi.w|#$61, d0
0088F6|bne.b|$891e
0088F8|addq.w|#$1, -$4(a6)
0088FC|bra.w|$87d2
008900|move.b|d5, d0
008902|ext.w|d0
008904|cmpi.w|#$2b, d0
008908|beq.b|$8918
00890A|move.b|-$8(a6), d1
00890E|ext.w|d1
008910|move.b|d5, d0
008912|ext.w|d0
008914|cmp.w|d1, d0
008916|bne.b|$891e
008918|moveq|#$2, d6
00891A|bra.w|$87ea
00891E|clr.l|d0
008920|movem.l|-$18(a6), d5-d7/a5
008926|unlk|a6
008928|rts|
00892A|link.w|a6, #$fffc
00892E|movem.l|a5, (a7)
008932|movea.l|$e(a6), a5
008936|move.l|$8(a6), d0
00893A|move.l|d0, (a5)
00893C|move.l|d0, $8(a5)
008940|move.l|#$8d9a, $e(a5)
008948|move.w|$c(a6), d0
00894C|neg.w|d0
00894E|move.w|d0, $c(a5)
008952|cmpi.w|#$8001, $c(a5)
008958|bge.b|$896a
00895A|move.w|#$7fff, $c(a5)
008960|move.l|#$899a, $12(a5)
008968|bra.b|$8972
00896A|move.l|#$897e, $12(a5)
008972|move.l|a5, d0
008974|movem.l|-$4(a6), a5
00897A|unlk|a6
00897C|rts|
00897E|link.w|a6, #$fffc
008982|movem.l|a5, (a7)
008986|movea.l|$a(a6), a5
00898A|clr.w|$c(a5)
00898E|moveq|#$ff, d0
008990|movem.l|-$4(a6), a5
008996|unlk|a6
008998|rts|
00899A|link.w|a6, #$fffc
00899E|movem.l|a5, (a7)
0089A2|movea.l|$a(a6), a5
0089A6|move.w|#$7fff, $c(a5)
0089AC|movea.l|(a5), a0
0089AE|addq.l|#$1, (a5)
0089B0|move.w|$8(a6), d0
0089B4|move.b|d0, (a0)
0089B6|movem.l|-$4(a6), a5
0089BC|unlk|a6
0089BE|rts|
0089C0|link.w|a6, #$fff8
0089C4|movem.l|d7/a5, (a7)
0089C8|movea.l|$8(a6), a5
0089CC|tst.l|$8(a5)
0089D0|bne.b|$8a1e
0089D2|move.b|$16(a5), d0
0089D6|ext.w|d0
0089D8|andi.w|#$2, d0
0089DC|bne.b|$8a0c
0089DE|move.b|$17(a5), d0
0089E2|ext.w|d0
0089E4|move.w|d0, -(a7)
0089E6|jsr|$9154.l
0089EC|addq.w|#$2, a7
0089EE|move.w|d0, d7
0089F0|beq.b|$89fa
0089F2|cmpa.l|#$bb44, a5
0089F8|bne.b|$8a0c
0089FA|move.w|#$200, -(a7)
0089FE|jsr|$7f4a.l
008A04|addq.w|#$2, a7
008A06|move.l|d0, $8(a5)
008A0A|bne.b|$8a1e
008A0C|move.l|#$8d16, $e(a5)
008A14|move.l|#$8e02, $12(a5)
008A1C|bra.b|$8a7c
008A1E|move.b|$16(a5), d0
008A22|ext.w|d0
008A24|andi.w|#$2, d0
008A28|bne.b|$8a4c
008A2A|tst.w|d7
008A2C|beq.b|$8a4c
008A2E|cmpa.l|#$bb44, a5
008A34|bne.b|$8a4c
008A36|move.l|#$8c50, $e(a5)
008A3E|move.l|#$8e7e, $12(a5)
008A46|move.l|$8(a5), d0
008A4A|bra.b|$8a72
008A4C|move.l|#$8c50, $e(a5)
008A54|move.l|#$8db6, $12(a5)
008A5C|move.b|$17(a5), d0
008A60|ext.w|d0
008A62|move.w|d0, -(a7)
008A64|jsr|$8a86.l
008A6A|addq.w|#$2, a7
008A6C|ext.l|d0
008A6E|add.l|$8(a5), d0
008A72|move.l|d0, (a5)
008A74|move.l|d0, $4(a5)
008A78|clr.w|$c(a5)
008A7C|movem.l|-$8(a6), d7/a5
008A82|unlk|a6
008A84|rts|
008A86|link.w|a6, #$fffc
008A8A|movem.l|d7, (a7)
008A8E|moveq|#$1, d0
008A90|move.w|d0, -(a7)
008A92|clr.l|-(a7)
008A94|move.w|$8(a6), -(a7)
008A98|jsr|$9174.l
008A9E|addq.w|#$8, a7
008AA0|move.l|d0, d7
008AA2|cmpi.l|#$ffffffff, d0
008AA8|bne.b|$8aae
008AAA|clr.w|d0
008AAC|bra.b|$8abc
008AAE|move.w|d7, d0
008AB0|andi.l|#$ffff, d0
008AB6|divu.w|#$200, d0
008ABA|swap|d0
008ABC|movem.l|-$4(a6), d7
008AC2|unlk|a6
008AC4|rts|
008AC6|link.w|a6, #$fffc
008ACA|movem.l|a5, (a7)
008ACE|movea.l|$8(a6), a5
008AD2|move.l|a5, -(a7)
008AD4|jsr|$89c0.l
008ADA|addq.w|#$4, a7
008ADC|move.l|a5, -(a7)
008ADE|movea.l|$e(a5), a0
008AE2|jsr|(a0)
008AE4|addq.w|#$4, a7
008AE6|movem.l|-$4(a6), a5
008AEC|unlk|a6
008AEE|rts|
008AF0|link.w|a6, #$fff8
008AF4|movem.l|d7/a5, (a7)
008AF8|move.w|$8(a6), d7
008AFC|movea.l|$a(a6), a5
008B00|move.l|a5, -(a7)
008B02|jsr|$89c0.l
008B08|addq.w|#$4, a7
008B0A|move.l|a5, -(a7)
008B0C|move.w|d7, -(a7)
008B0E|movea.l|$12(a5), a0
008B12|jsr|(a0)
008B14|addq.w|#$6, a7
008B16|movem.l|-$8(a6), d7/a5
008B1C|unlk|a6
008B1E|rts|
008B20|link.w|a6, #$fffc
008B24|movem.l|a5, (a7)
008B28|movea.l|#$bb26, a5
008B2E|cmpa.l|#$bada, a5
008B34|bcs.b|$8b48
008B36|tst.l|(a5)
008B38|beq.b|$8b44
008B3A|move.l|(a5), -(a7)
008B3C|jsr|$8b52.l
008B42|addq.w|#$4, a7
008B44|subq.l|#$4, a5
008B46|bra.b|$8b2e
008B48|movem.l|-$4(a6), a5
008B4E|unlk|a6
008B50|rts|
008B52|link.w|a6, #$fff8
008B56|movem.l|d7/a5, (a7)
008B5A|movea.l|$8(a6), a5
008B5E|move.b|$16(a5), d0
008B62|ext.w|d0
008B64|andi.w|#$1, d0
008B68|bne.b|$8b6e
008B6A|moveq|#$ff, d0
008B6C|bra.b|$8bae
008B6E|move.l|a5, -(a7)
008B70|jsr|$8bb8.l
008B76|addq.w|#$4, a7
008B78|move.w|d0, d7
008B7A|move.b|$17(a5), d0
008B7E|ext.w|d0
008B80|move.w|d0, -(a7)
008B82|jsr|$8fc2.l
008B88|addq.w|#$2, a7
008B8A|tst.l|$8(a5)
008B8E|beq.b|$8ba8
008B90|move.b|$16(a5), d0
008B94|ext.w|d0
008B96|andi.w|#$2, d0
008B9A|bne.b|$8ba8
008B9C|move.l|$8(a5), -(a7)
008BA0|jsr|$7f62.l
008BA6|addq.w|#$4, a7
008BA8|clr.b|$16(a5)
008BAC|move.w|d7, d0
008BAE|movem.l|-$8(a6), d7/a5
008BB4|unlk|a6
008BB6|rts|
008BB8|link.w|a6, #$fff8
008BBC|movem.l|d7/a5, (a7)
008BC0|movea.l|$8(a6), a5
008BC4|clr.w|$c(a5)
008BC8|clr.w|$a758.l
008BCE|move.b|$16(a5), d0
008BD2|ext.w|d0
008BD4|andi.w|#$80, d0
008BD8|bne.b|$8c44
008BDA|move.l|(a5), d0
008BDC|sub.l|$4(a5), d0
008BE0|move.w|d0, d7
008BE2|ble.b|$8c12
008BE4|move.w|d7, -(a7)
008BE6|move.l|$4(a5), -(a7)
008BEA|move.b|$17(a5), d0
008BEE|ext.w|d0
008BF0|move.w|d0, -(a7)
008BF2|jsr|$95dc.l
008BF8|addq.w|#$8, a7
008BFA|move.w|d0, d1
008BFC|move.w|d7, d0
008BFE|cmp.w|d1, d0
008C00|beq.b|$8c12
008C02|move.w|$a758.l, d0
008C08|ext.l|d0
008C0A|cmpi.l|#$20, d0
008C10|bne.b|$8c3e
008C12|tst.w|d7
008C14|blt.b|$8c3a
008C16|move.l|$8(a5), d0
008C1A|move.l|d0, -(a7)
008C1C|move.w|#$200, d0
008C20|ext.l|d0
008C22|add.l|d0, (a7)
008C24|move.l|(a7)+, d0
008C26|cmp.l|(a5), d0
008C28|bne.b|$8c36
008C2A|move.l|$8(a5), d0
008C2E|move.l|d0, (a5)
008C30|move.l|d0, $4(a5)
008C34|bra.b|$8c3a
008C36|move.l|(a5), $4(a5)
008C3A|clr.w|d0
008C3C|bra.b|$8c46
008C3E|ori.b|#$80, $16(a5)
008C44|moveq|#$ff, d0
008C46|movem.l|-$8(a6), d7/a5
008C4C|unlk|a6
008C4E|rts|
008C50|link.w|a6, #$fffc
008C54|movem.l|a5, (a7)
008C58|movea.l|$8(a6), a5
008C5C|move.l|a5, -(a7)
008C5E|jsr|$8bb8.l
008C64|addq.w|#$4, a7
008C66|tst.w|d0
008C68|beq.b|$8c70
008C6A|moveq|#$ff, d0
008C6C|bra.w|$8d0c
008C70|cmpi.l|#$8e7e, $bb56.l
008C7A|bne.b|$8c8a
008C7C|move.l|#$bb44, -(a7)
008C82|jsr|$8bb8.l
008C88|addq.w|#$4, a7
008C8A|clr.w|$a758.l
008C90|move.l|$8(a5), d0
008C94|move.l|d0, -(a7)
008C96|move.w|#$200, d0
008C9A|ext.l|d0
008C9C|add.l|d0, (a7)
008C9E|move.l|(a7)+, d0
008CA0|sub.l|$4(a5), d0
008CA4|move.w|d0, -(a7)
008CA6|move.l|$4(a5), -(a7)
008CAA|move.b|$17(a5), d0
008CAE|ext.w|d0
008CB0|move.w|d0, -(a7)
008CB2|jsr|$922c.l
008CB8|addq.w|#$8, a7
008CBA|neg.w|d0
008CBC|move.w|d0, $c(a5)
008CC0|cmpi.w|#$1, d0
008CC4|bne.b|$8ce2
008CC6|move.w|$a758.l, d0
008CCC|ext.l|d0
008CCE|cmpi.l|#$20, d0
008CD4|beq.b|$8cdc
008CD6|ori.b|#$80, $16(a5)
008CDC|clr.w|$c(a5)
008CE0|bra.b|$8c6a
008CE2|tst.w|$c(a5)
008CE6|bne.b|$8cf2
008CE8|ori.b|#$40, $16(a5)
008CEE|bra.w|$8c6a
008CF2|move.w|$c(a5), d0
008CF6|addq.w|#$1, $c(a5)
008CFA|movea.l|$4(a5), a0
008CFE|suba.w|d0, a0
008D00|move.l|a0, $4(a5)
008D04|movea.l|(a5), a0
008D06|addq.l|#$1, (a5)
008D08|clr.w|d0
008D0A|move.b|(a0), d0
008D0C|movem.l|-$4(a6), a5
008D12|unlk|a6
008D14|rts|
008D16|link.w|a6, #$fffa
008D1A|movem.l|a5, (a7)
008D1E|movea.l|$8(a6), a5
008D22|cmpi.l|#$8e7e, $bb56.l
008D2C|bne.b|$8d3c
008D2E|move.l|#$bb44, -(a7)
008D34|jsr|$8bb8.l
008D3A|addq.w|#$4, a7
008D3C|clr.w|$c(a5)
008D40|clr.w|$a758.l
008D46|moveq|#$1, d0
008D48|move.w|d0, -(a7)
008D4A|pea.l|-$2(a6)
008D4E|move.b|$17(a5), d0
008D52|ext.w|d0
008D54|move.w|d0, -(a7)
008D56|jsr|$922c.l
008D5C|addq.w|#$8, a7
008D5E|cmpi.w|#$ffff, d0
008D62|beq.b|$8d70
008D64|tst.w|d0
008D66|beq.b|$8d88
008D68|clr.w|d0
008D6A|move.b|-$2(a6), d0
008D6E|bra.b|$8d90
008D70|move.w|$a758.l, d0
008D76|ext.l|d0
008D78|cmpi.l|#$20, d0
008D7E|beq.b|$8d8e
008D80|ori.b|#$80, $16(a5)
008D86|bra.b|$8d8e
008D88|ori.b|#$40, $16(a5)
008D8E|moveq|#$ff, d0
008D90|movem.l|-$6(a6), a5
008D96|unlk|a6
008D98|rts|
008D9A|link.w|a6, #$fffc
008D9E|movem.l|a5, (a7)
008DA2|movea.l|$8(a6), a5
008DA6|clr.w|$c(a5)
008DAA|moveq|#$ff, d0
008DAC|movem.l|-$4(a6), a5
008DB2|unlk|a6
008DB4|rts|
008DB6|link.w|a6, #$fffc
008DBA|movem.l|a5, (a7)
008DBE|movea.l|$a(a6), a5
008DC2|move.l|a5, -(a7)
008DC4|jsr|$8ee0.l
008DCA|addq.w|#$4, a7
008DCC|tst.w|d0
008DCE|beq.b|$8dd4
008DD0|moveq|#$ff, d0
008DD2|bra.b|$8df8
008DD4|move.l|$8(a5), d0
008DD8|move.l|d0, -(a7)
008DDA|move.w|#$200, d0
008DDE|ext.l|d0
008DE0|add.l|d0, (a7)
008DE2|move.l|(a7)+, d0
008DE4|sub.l|$4(a5), d0
008DE8|subq.w|#$1, d0
008DEA|move.w|d0, $c(a5)
008DEE|movea.l|(a5), a0
008DF0|addq.l|#$1, (a5)
008DF2|move.w|$8(a6), d0
008DF6|move.b|d0, (a0)
008DF8|movem.l|-$4(a6), a5
008DFE|unlk|a6
008E00|rts|
008E02|link.w|a6, #$fff6
008E06|movem.l|d7/a5, (a7)
008E0A|move.w|$8(a6), d7
008E0E|movea.l|$a(a6), a5
008E12|move.b|d7, -$2(a6)
008E16|clr.w|$c(a5)
008E1A|clr.w|$a758.l
008E20|move.b|$16(a5), d0
008E24|ext.w|d0
008E26|andi.w|#$80, d0
008E2A|bne.b|$8e72
008E2C|move.l|a5, -(a7)
008E2E|jsr|$8ee0.l
008E34|addq.w|#$4, a7
008E36|tst.w|d0
008E38|bne.b|$8e72
008E3A|moveq|#$1, d0
008E3C|move.w|d0, -(a7)
008E3E|pea.l|-$2(a6)
008E42|move.b|$17(a5), d0
008E46|ext.w|d0
008E48|move.w|d0, -(a7)
008E4A|jsr|$95dc.l
008E50|addq.w|#$8, a7
008E52|cmpi.w|#$1, d0
008E56|bne.b|$8e5c
008E58|move.w|d7, d0
008E5A|bra.b|$8e74
008E5C|move.w|$a758.l, d0
008E62|ext.l|d0
008E64|cmpi.l|#$20, d0
008E6A|beq.b|$8e72
008E6C|ori.b|#$80, $16(a5)
008E72|moveq|#$ff, d0
008E74|movem.l|-$a(a6), d7/a5
008E7A|unlk|a6
008E7C|rts|
008E7E|link.w|a6, #$fffc
008E82|movem.l|a5, (a7)
008E86|movea.l|$a(a6), a5
008E8A|clr.w|$c(a5)
008E8E|move.l|$8(a5), d0
008E92|move.l|d0, -(a7)
008E94|move.w|#$200, d0
008E98|ext.l|d0
008E9A|add.l|d0, (a7)
008E9C|move.l|(a7)+, d0
008E9E|cmp.l|(a5), d0
008EA0|bne.b|$8eb0
008EA2|move.l|a5, -(a7)
008EA4|jsr|$8bb8.l
008EAA|addq.w|#$4, a7
008EAC|tst.w|d0
008EAE|bne.b|$8ece
008EB0|movea.l|(a5), a0
008EB2|addq.l|#$1, (a5)
008EB4|move.w|$8(a6), d0
008EB8|move.b|d0, (a0)
008EBA|cmpi.w|#$a, d0
008EBE|bne.b|$8ed2
008EC0|move.l|a5, -(a7)
008EC2|jsr|$8bb8.l
008EC8|addq.w|#$4, a7
008ECA|tst.w|d0
008ECC|beq.b|$8ed2
008ECE|moveq|#$ff, d0
008ED0|bra.b|$8ed6
008ED2|move.w|$8(a6), d0
008ED6|movem.l|-$4(a6), a5
008EDC|unlk|a6
008EDE|rts|
008EE0|link.w|a6, #$fffc
008EE4|movem.l|a5, (a7)
008EE8|movea.l|$8(a6), a5
008EEC|move.b|$16(a5), d0
008EF0|ext.w|d0
008EF2|andi.w|#$4, d0
008EF6|beq.b|$8f02
008EF8|move.l|a5, -(a7)
008EFA|movea.l|$e(a5), a0
008EFE|jsr|(a0)
008F00|addq.w|#$4, a7
008F02|move.l|$4(a5), d0
008F06|cmp.l|(a5), d0
008F08|bhi.b|$8f16
008F0A|move.l|a5, -(a7)
008F0C|jsr|$8bb8.l
008F12|addq.w|#$4, a7
008F14|bra.b|$8f4a
008F16|moveq|#$1, d0
008F18|move.w|d0, -(a7)
008F1A|move.l|(a5), d0
008F1C|sub.l|$4(a5), d0
008F20|ext.l|d0
008F22|move.l|d0, -(a7)
008F24|move.b|$17(a5), d0
008F28|ext.w|d0
008F2A|move.w|d0, -(a7)
008F2C|jsr|$9174.l
008F32|addq.w|#$8, a7
008F34|cmpi.l|#$ffffffff, d0
008F3A|bne.b|$8f40
008F3C|moveq|#$ff, d0
008F3E|bra.b|$8f4a
008F40|move.l|(a5), $4(a5)
008F44|clr.w|$c(a5)
008F48|clr.w|d0
008F4A|movem.l|-$4(a6), a5
008F50|unlk|a6
008F52|rts|
008F54|link.w|a6, #$0
008F58|jsr|$8b20.l
008F5E|move.w|$8(a6), -(a7)
008F62|jsr|$8faa.l
008F68|addq.w|#$2, a7
008F6A|unlk|a6
008F6C|rts|
008F6E|link.w|a6, #$0
008F72|move.l|#$bb78, -(a7)
008F78|move.l|#$bb5e, -(a7)
008F7E|jsr|$805e.l
008F84|addq.w|#$8, a7
008F86|move.l|#$bb9b, -(a7)
008F8C|move.l|#$bb5e, -(a7)
008F92|jsr|$805e.l
008F98|addq.w|#$8, a7
008F9A|moveq|#$1, d0
008F9C|move.w|d0, -(a7)
008F9E|jsr|$8f54.l
008FA4|addq.w|#$2, a7
008FA6|unlk|a6
008FA8|rts|
008FAA|link.w|a6, #$0
008FAE|move.w|$8(a6), -(a7)
008FB2|moveq|#$4c, d0
008FB4|move.w|d0, -(a7)
008FB6|jsr|$988a.l
008FBC|addq.w|#$4, a7
008FBE|unlk|a6
008FC0|rts|
008FC2|link.w|a6, #$0
008FC6|cmpi.w|#$5, $8(a6)
008FCC|bgt.b|$8fe0
008FCE|move.w|$8(a6), -(a7)
008FD2|jsr|$960c.l
008FD8|addq.w|#$2, a7
008FDA|cmpi.w|#$43, d0
008FDE|beq.b|$900c
008FE0|moveq|#$3f, d0
008FE2|move.w|d0, -(a7)
008FE4|move.w|$8(a6), -(a7)
008FE8|jsr|$9666.l
008FEE|addq.w|#$4, a7
008FF0|move.w|$8(a6), -(a7)
008FF4|moveq|#$3e, d0
008FF6|move.w|d0, -(a7)
008FF8|jsr|$988a.l
008FFE|addq.w|#$4, a7
009000|move.l|d0, -(a7)
009002|jsr|$9708.l
009008|addq.w|#$4, a7
00900A|bra.b|$900e
00900C|clr.w|d0
00900E|unlk|a6
009010|rts|
009012|link.w|a6, #$ffde
009016|movem.l|d7, (a7)
00901A|clr.w|-(a7)
00901C|move.l|$8(a6), -(a7)
009020|moveq|#$3c, d0
009022|move.w|d0, -(a7)
009024|jsr|$988a.l
00902A|addq.w|#$8, a7
00902C|move.w|d0, d7
00902E|bge.b|$9074
009030|cmpi.w|#$fffd, d7
009034|blt.b|$904a
009036|cmpi.w|#$ffff, d7
00903A|bgt.b|$904a
00903C|move.w|d7, -(a7)
00903E|jsr|$969c.l
009044|addq.w|#$2, a7
009046|move.w|d0, d7
009048|bra.b|$9082
00904A|pea.l|-$1e(a6)
00904E|move.l|$8(a6), -(a7)
009052|jsr|$9442.l
009058|addq.w|#$8, a7
00905A|tst.w|d0
00905C|blt.b|$9082
00905E|clr.w|-(a7)
009060|move.l|$8(a6), -(a7)
009064|moveq|#$3c, d0
009066|move.w|d0, -(a7)
009068|jsr|$988a.l
00906E|addq.w|#$8, a7
009070|move.w|d0, d7
009072|blt.b|$9082
009074|moveq|#$46, d0
009076|move.w|d0, -(a7)
009078|move.w|d7, -(a7)
00907A|jsr|$9666.l
009080|addq.w|#$4, a7
009082|move.w|d7, d0
009084|ext.l|d0
009086|move.l|d0, -(a7)
009088|jsr|$9708.l
00908E|addq.w|#$4, a7
009090|movem.l|-$22(a6), d7
009096|unlk|a6
009098|rts|
00909A|link.w|a6, #$fffc
00909E|movem.l|d7, (a7)
0090A2|move.w|$8(a6), -(a7)
0090A6|moveq|#$45, d0
0090A8|move.w|d0, -(a7)
0090AA|jsr|$988a.l
0090B0|addq.w|#$4, a7
0090B2|move.w|d0, d7
0090B4|bge.b|$90c6
0090B6|move.w|d7, d0
0090B8|ext.l|d0
0090BA|move.l|d0, -(a7)
0090BC|jsr|$9708.l
0090C2|addq.w|#$4, a7
0090C4|bra.b|$90e8
0090C6|move.w|$8(a6), -(a7)
0090CA|jsr|$960c.l
0090D0|addq.w|#$2, a7
0090D2|move.w|d0, $8(a6)
0090D6|blt.b|$90e6
0090D8|move.w|$8(a6), -(a7)
0090DC|move.w|d7, -(a7)
0090DE|jsr|$9666.l
0090E4|addq.w|#$4, a7
0090E6|move.w|d7, d0
0090E8|movem.l|-$4(a6), d7
0090EE|unlk|a6
0090F0|rts|
0090F2|link.w|a6, #$fffc
0090F6|movem.l|d7, (a7)
0090FA|move.w|$8(a6), -(a7)
0090FE|move.w|$a(a6), -(a7)
009102|moveq|#$46, d1
009104|move.w|d1, -(a7)
009106|jsr|$988a.l
00910C|addq.w|#$6, a7
00910E|move.w|d0, d7
009110|tst.w|d0
009112|bne.b|$913c
009114|move.w|$8(a6), -(a7)
009118|jsr|$960c.l
00911E|addq.w|#$2, a7
009120|move.w|d0, $8(a6)
009124|blt.b|$913c
009126|move.w|$8(a6), -(a7)
00912A|move.w|$a(a6), -(a7)
00912E|jsr|$9666.l
009134|addq.w|#$4, a7
009136|move.w|$a(a6), d0
00913A|bra.b|$914a
00913C|move.w|d7, d0
00913E|ext.l|d0
009140|move.l|d0, -(a7)
009142|jsr|$9708.l
009148|addq.w|#$4, a7
00914A|movem.l|-$4(a6), d7
009150|unlk|a6
009152|rts|
009154|link.w|a6, #$0
009158|move.w|$8(a6), -(a7)
00915C|jsr|$960c.l
009162|addq.w|#$2, a7
009164|cmpi.w|#$43, d0
009168|bne.b|$916e
00916A|moveq|#$1, d0
00916C|bra.b|$9170
00916E|clr.w|d0
009170|unlk|a6
009172|rts|
009174|link.w|a6, #$0
009178|move.w|$e(a6), -(a7)
00917C|move.w|$8(a6), -(a7)
009180|move.l|$a(a6), -(a7)
009184|moveq|#$42, d0
009186|move.w|d0, -(a7)
009188|jsr|$988a.l
00918E|lea.l|$a(a7), a7
009192|move.l|d0, -(a7)
009194|jsr|$9708.l
00919A|addq.w|#$4, a7
00919C|unlk|a6
00919E|rts|
0091A0|link.w|a6, #$ffde
0091A4|movem.l|d7, (a7)
0091A8|move.w|$c(a6), -(a7)
0091AC|move.l|$8(a6), -(a7)
0091B0|moveq|#$3d, d0
0091B2|move.w|d0, -(a7)
0091B4|jsr|$988a.l
0091BA|addq.w|#$8, a7
0091BC|move.w|d0, d7
0091BE|bge.b|$9206
0091C0|cmpi.w|#$fffd, d7
0091C4|blt.b|$91da
0091C6|cmpi.w|#$ffff, d7
0091CA|bgt.b|$91da
0091CC|move.w|d7, -(a7)
0091CE|jsr|$969c.l
0091D4|addq.w|#$2, a7
0091D6|move.w|d0, d7
0091D8|bra.b|$9214
0091DA|pea.l|-$1e(a6)
0091DE|move.l|$8(a6), -(a7)
0091E2|jsr|$9442.l
0091E8|addq.w|#$8, a7
0091EA|tst.w|d0
0091EC|blt.b|$9214
0091EE|move.w|$c(a6), -(a7)
0091F2|move.l|$8(a6), -(a7)
0091F6|moveq|#$3d, d0
0091F8|move.w|d0, -(a7)
0091FA|jsr|$988a.l
009200|addq.w|#$8, a7
009202|move.w|d0, d7
009204|blt.b|$9214
009206|moveq|#$46, d0
009208|move.w|d0, -(a7)
00920A|move.w|d7, -(a7)
00920C|jsr|$9666.l
009212|addq.w|#$4, a7
009214|move.w|d7, d0
009216|ext.l|d0
009218|move.l|d0, -(a7)
00921A|jsr|$9708.l
009220|addq.w|#$4, a7
009222|movem.l|-$22(a6), d7
009228|unlk|a6
00922A|rts|
00922C|link.w|a6, #$fff0
009230|movem.l|d5-d7/a5, (a7)
009234|move.w|$8(a6), -(a7)
009238|jsr|$960c.l
00923E|addq.w|#$2, a7
009240|cmpi.w|#$43, d0
009244|bne.w|$931a
009248|clr.w|d6
00924A|move.b|$d2fd.l, d0
009250|ext.w|d0
009252|move.w|d0, d7
009254|move.b|$d2fc.l, d0
00925A|ext.w|d0
00925C|ext.l|d0
00925E|addi.l|#$d2fc, d0
009264|movea.l|d0, a5
009266|subq.w|#$1, $e(a6)
00926A|blt.w|$9302
00926E|subq.w|#$1, d7
009270|bge.b|$92de
009272|moveq|#$51, d0
009274|move.b|d0, $d2fc.l
00927A|clr.b|$d2fd.l
009280|move.l|#$d2fc, -(a7)
009286|moveq|#$a, d0
009288|move.w|d0, -(a7)
00928A|jsr|$988a.l
009290|addq.w|#$6, a7
009292|move.w|d0, d7
009294|bge.b|$929e
009296|move.w|d7, d0
009298|ext.l|d0
00929A|bra.w|$9338
00929E|moveq|#$a, d0
0092A0|move.w|d0, -(a7)
0092A2|moveq|#$2, d0
0092A4|move.w|d0, -(a7)
0092A6|moveq|#$3, d0
0092A8|move.w|d0, -(a7)
0092AA|jsr|$989a.l
0092B0|addq.w|#$6, a7
0092B2|moveq|#$2, d0
0092B4|move.b|d0, $d2fc.l
0092BA|move.b|$d2fd.l, d0
0092C0|ext.w|d0
0092C2|move.w|d0, d7
0092C4|move.b|$d2fc.l, d0
0092CA|ext.w|d0
0092CC|ext.l|d0
0092CE|addi.l|#$d2fc, d0
0092D4|movea.l|d0, a5
0092D6|movea.w|d7, a0
0092D8|adda.l|a5, a0
0092DA|moveq|#$a, d0
0092DC|move.b|d0, (a0)
0092DE|move.b|(a5)+, d0
0092E0|ext.w|d0
0092E2|move.w|d0, d5
0092E4|cmpi.w|#$1a, d5
0092E8|bne.b|$92ee
0092EA|clr.w|d7
0092EC|bra.b|$9302
0092EE|movea.l|$a(a6), a0
0092F2|addq.l|#$1, $a(a6)
0092F6|move.b|d5, (a0)
0092F8|addq.w|#$1, d6
0092FA|cmpi.w|#$a, d5
0092FE|bne.w|$9266
009302|move.l|a5, d0
009304|subi.l|#$d2fc, d0
00930A|move.b|d0, $d2fc.l
009310|move.b|d7, $d2fd.l
009316|move.w|d6, d0
009318|bra.b|$9342
00931A|move.l|$a(a6), -(a7)
00931E|move.w|$e(a6), d0
009322|ext.l|d0
009324|move.l|d0, -(a7)
009326|move.w|$8(a6), -(a7)
00932A|moveq|#$3f, d0
00932C|move.w|d0, -(a7)
00932E|jsr|$988a.l
009334|lea.l|$c(a7), a7
009338|move.l|d0, -(a7)
00933A|jsr|$9708.l
009340|addq.w|#$4, a7
009342|movem.l|-$10(a6), d5-d7/a5
009348|unlk|a6
00934A|rts|
00934C|link.w|a6, #$fff8
009350|movem.l|d6-d7, (a7)
009354|move.l|$8(a6), d7
009358|tst.l|d7
00935A|bge.b|$9364
00935C|move.l|#$ffffffff, d0
009362|bra.b|$9398
009364|tst.l|d7
009366|bne.b|$9370
009368|move.l|$ffffff04.l, d0
00936E|bra.b|$9398
009370|addq.l|#$1, d7
009372|move.l|d7, d0
009374|andi.w|#$fffe, d0
009378|move.l|d0, d7
00937A|move.l|d7, -(a7)
00937C|moveq|#$48, d0
00937E|move.w|d0, -(a7)
009380|jsr|$988a.l
009386|addq.w|#$6, a7
009388|move.l|d0, d6
00938A|beq.b|$935c
00938C|move.l|d7, d0
00938E|add.l|d6, d0
009390|move.l|d0, $ffffff04.l
009396|move.l|d6, d0
009398|movem.l|-$8(a6), d6-d7
00939E|unlk|a6
0093A0|rts|
0093A2|link.w|a6, #$0
0093A6|move.w|$8(a6), d0
0093AA|ext.l|d0
0093AC|move.l|d0, -(a7)
0093AE|jsr|$934c.l
0093B4|addq.w|#$4, a7
0093B6|unlk|a6
0093B8|rts|
0093BA|link.w|a6, #$fff8
0093BE|movem.l|d7/a5, (a7)
0093C2|movea.l|$8(a6), a5
0093C6|move.b|(a5)+, d0
0093C8|ext.w|d0
0093CA|ext.l|d0
0093CC|move.l|d0, d7
0093CE|cmpi.b|#$3a, (a5)
0093D2|beq.b|$93d8
0093D4|clr.w|d0
0093D6|bra.b|$9438
0093D8|subi.l|#$61, d7
0093DE|move.l|d7, d0
0093E0|cmpi.l|#$18, d0
0093E6|bcs.b|$93f8
0093E8|addi.l|#$20, d7
0093EE|move.l|d7, d0
0093F0|cmpi.l|#$18, d0
0093F6|bcc.b|$93d4
0093F8|move.w|d7, d0
0093FA|move.w|d0, $d354.l
009400|move.w|d7, d0
009402|moveq|#$1, d1
009404|lsl.l|d0, d1
009406|move.l|d1, d7
009408|tst.l|$d350.l
00940E|bne.b|$9430
009410|moveq|#$19, d0
009412|move.w|d0, -(a7)
009414|jsr|$988a.l
00941A|addq.w|#$2, a7
00941C|move.w|d0, -(a7)
00941E|moveq|#$e, d0
009420|move.w|d0, -(a7)
009422|jsr|$988a.l
009428|addq.w|#$4, a7
00942A|move.l|d0, $d350.l
009430|move.l|d7, d0
009432|and.l|$d350.l, d0
009438|movem.l|-$8(a6), d7/a5
00943E|unlk|a6
009440|rts|
009442|link.w|a6, #$fff4
009446|movem.l|d6-d7/a5, (a7)
00944A|movea.l|$c(a6), a5
00944E|movea.l|#$d356, a1
009454|movea.l|a5, a0
009456|move.w|#$1e, d0
00945A|bra.b|$9462
00945C|move.b|(a1), (a0)
00945E|addq.w|#$1, a0
009460|addq.w|#$1, a1
009462|dbra|d0, $945c
009466|move.l|#$d374, -(a7)
00946C|moveq|#$1a, d0
00946E|move.w|d0, -(a7)
009470|jsr|$988a.l
009476|addq.w|#$6, a7
009478|clr.w|d6
00947A|moveq|#$7f, d0
00947C|move.w|d0, -(a7)
00947E|move.l|$8(a6), -(a7)
009482|moveq|#$4e, d0
009484|move.w|d0, -(a7)
009486|jsr|$988a.l
00948C|addq.w|#$8, a7
00948E|move.w|d0, d7
009490|bge.w|$956c
009494|tst.w|d6
009496|bne.b|$94fe
009498|move.l|$8(a6), -(a7)
00949C|jsr|$93ba.l
0094A2|addq.w|#$4, a7
0094A4|tst.w|d0
0094A6|bne.b|$94bc
0094A8|moveq|#$19, d0
0094AA|move.w|d0, -(a7)
0094AC|jsr|$988a.l
0094B2|addq.w|#$2, a7
0094B4|move.w|d0, $d354.l
0094BA|blt.b|$94fe
0094BC|move.w|$d354.l, -(a7)
0094C2|moveq|#$9, d0
0094C4|move.w|d0, -(a7)
0094C6|jsr|$989a.l
0094CC|addq.w|#$4, a7
0094CE|tst.l|d0
0094D0|ble.b|$94fe
0094D2|move.w|$d354.l, d0
0094D8|addi.w|#$61, d0
0094DC|move.b|d0, $bbc0.l
0094E2|move.w|#$ff, -(a7)
0094E6|move.l|#$bbc0, -(a7)
0094EC|moveq|#$4e, d0
0094EE|move.w|d0, -(a7)
0094F0|jsr|$988a.l
0094F6|addq.w|#$8, a7
0094F8|addq.w|#$1, d6
0094FA|bra.w|$947a
0094FE|move.l|$8(a6), -(a7)
009502|jsr|$93ba.l
009508|addq.w|#$4, a7
00950A|tst.w|d0
00950C|beq.b|$951e
00950E|movea.l|$8(a6), a0
009512|cmpi.b|#$5c, $2(a0)
009518|bne.b|$951e
00951A|addq.l|#$2, $8(a6)
00951E|movea.l|$8(a6), a0
009522|cmpi.b|#$5c, (a0)
009526|beq.b|$9532
009528|movea.l|$8(a6), a0
00952C|cmpi.b|#$2e, (a0)
009530|bne.b|$955c
009532|movea.l|$8(a6), a0
009536|tst.b|$1(a0)
00953A|beq.b|$9552
00953C|movea.l|$8(a6), a0
009540|cmpi.b|#$2e, $1(a0)
009546|bne.b|$955c
009548|movea.l|$8(a6), a0
00954C|tst.b|$2(a0)
009550|bne.b|$955c
009552|moveq|#$10, d0
009554|move.w|d0, $4(a5)
009558|clr.w|d0
00955A|bra.b|$95d2
00955C|move.w|d7, d0
00955E|ext.l|d0
009560|move.l|d0, -(a7)
009562|jsr|$9708.l
009568|addq.w|#$4, a7
00956A|bra.b|$95d2
00956C|move.b|$d389.l, d0
009572|ext.w|d0
009574|move.w|d0, $4(a5)
009578|move.l|$d38e.l, $e(a5)
009580|move.l|$d38a.l, -(a7)
009586|jsr|$972a.l
00958C|addq.w|#$4, a7
00958E|move.l|d0, $1a(a5)
009592|move.l|d0, $16(a5)
009596|move.l|d0, $12(a5)
00959A|move.b|$d388.l, d1
0095A0|ext.w|d1
0095A2|andi.w|#$ff, d1
0095A6|move.b|$d387.l, d0
0095AC|ext.w|d0
0095AE|lsl.w|#$8, d0
0095B0|add.w|d1, d0
0095B2|move.w|d0, (a5)
0095B4|move.b|$d384.l, d1
0095BA|ext.w|d1
0095BC|andi.w|#$ff, d1
0095C0|move.b|$d383.l, d0
0095C6|ext.w|d0
0095C8|lsl.w|#$8, d0
0095CA|add.w|d1, d0
0095CC|move.w|d0, $2(a5)
0095D0|move.w|d7, d0
0095D2|movem.l|-$c(a6), d6-d7/a5
0095D8|unlk|a6
0095DA|rts|
0095DC|link.w|a6, #$0
0095E0|move.l|$a(a6), -(a7)
0095E4|move.w|$e(a6), d0
0095E8|ext.l|d0
0095EA|move.l|d0, -(a7)
0095EC|move.w|$8(a6), -(a7)
0095F0|moveq|#$40, d0
0095F2|move.w|d0, -(a7)
0095F4|jsr|$988a.l
0095FA|lea.l|$c(a7), a7
0095FE|move.l|d0, -(a7)
009600|jsr|$9708.l
009606|addq.w|#$4, a7
009608|unlk|a6
00960A|rts|
00960C|link.w|a6, #$fff8
009610|movem.l|d7/a5, (a7)
009614|move.w|$8(a6), d7
009618|move.w|d7, d0
00961A|addq.w|#$3, d0
00961C|cmpi.w|#$2, d0
009620|bhi.b|$963e
009622|lsl.w|#$2, d0
009624|movea.w|d0, a0
009626|adda.l|#$a740, a0
00962C|movea.l|(a0), a0
00962E|jmp|(a0)
009630|bra.b|$965c
009632|moveq|#$50, d0
009634|bra.b|$965c
009636|moveq|#$41, d0
009638|bra.b|$965c
00963A|moveq|#$43, d0
00963C|bra.b|$965c
00963E|tst.w|d7
009640|blt.b|$9650
009642|movea.l|$bbc8.l, a5
009648|subq.w|#$1, d7
00964A|blt.b|$9654
00964C|tst.b|(a5)+
00964E|bne.b|$9648
009650|moveq|#$ff, d0
009652|bra.b|$965c
009654|tst.b|(a5)
009656|beq.b|$9650
009658|move.b|(a5), d0
00965A|ext.w|d0
00965C|movem.l|-$8(a6), d7/a5
009662|unlk|a6
009664|rts|
009666|link.w|a6, #$fff8
00966A|movem.l|d7/a5, (a7)
00966E|move.w|$8(a6), d7
009672|tst.w|d7
009674|blt.b|$9684
009676|movea.l|$bbc8.l, a5
00967C|subq.w|#$1, d7
00967E|blt.b|$9688
009680|tst.b|(a5)+
009682|bne.b|$967c
009684|moveq|#$ff, d0
009686|bra.b|$9692
009688|tst.b|(a5)
00968A|beq.b|$9684
00968C|move.w|$a(a6), d0
009690|move.b|d0, (a5)
009692|movem.l|-$8(a6), d7/a5
009698|unlk|a6
00969A|rts|
00969C|link.w|a6, #$fff8
0096A0|movem.l|d7/a5, (a7)
0096A4|move.w|$8(a6), d7
0096A8|move.w|d7, d0
0096AA|addq.w|#$3, d0
0096AC|cmpi.w|#$2, d0
0096B0|bhi.b|$96fc
0096B2|lsl.w|#$2, d0
0096B4|movea.w|d0, a0
0096B6|adda.l|#$a74c, a0
0096BC|movea.l|(a0), a0
0096BE|jmp|(a0)
0096C0|movea.l|$bbc8.l, a5
0096C6|move.b|(a5), d1
0096C8|ext.w|d1
0096CA|move.w|d7, d0
0096CC|cmp.w|d1, d0
0096CE|beq.b|$96dc
0096D0|tst.b|(a5)
0096D2|bne.b|$96d8
0096D4|moveq|#$dd, d0
0096D6|bra.b|$96fe
0096D8|addq.l|#$1, a5
0096DA|bra.b|$96c6
0096DC|move.l|a5, d0
0096DE|sub.l|$bbc8.l, d0
0096E4|move.w|d0, -(a7)
0096E6|jsr|$909a.l
0096EC|addq.w|#$2, a7
0096EE|bra.b|$96fe
0096F0|moveq|#$43, d7
0096F2|bra.b|$96c0
0096F4|moveq|#$41, d7
0096F6|bra.b|$96c0
0096F8|moveq|#$50, d7
0096FA|bra.b|$96c0
0096FC|moveq|#$db, d0
0096FE|movem.l|-$8(a6), d7/a5
009704|unlk|a6
009706|rts|
009708|link.w|a6, #$0
00970C|tst.l|$8(a6)
009710|bge.b|$9722
009712|move.l|$8(a6), d0
009716|neg.l|d0
009718|move.w|d0, $a758.l
00971E|moveq|#$ff, d0
009720|bra.b|$9726
009722|move.l|$8(a6), d0
009726|unlk|a6
009728|rts|
00972A|link.w|a6, #$fff0
00972E|movem.l|d3/d5-d7, (a7)
009732|move.l|$8(a6), d0
009736|andi.l|#$ffff, d0
00973C|move.w|d0, d7
00973E|move.w|d7, d0
009740|andi.w|#$fe00, d0
009744|lsr.w|#$8, d0
009746|lsr.w|#$1, d0
009748|addi.w|#$a, d0
00974C|move.w|d0, d6
00974E|move.l|#$1e13380, -(a7)
009754|clr.l|d0
009756|move.w|d6, d0
009758|move.l|d0, -(a7)
00975A|jsr|$99ce.l
009760|addq.w|#$8, a7
009762|move.l|d0, d5
009764|move.w|d7, d0
009766|andi.w|#$1e0, d0
00976A|lsr.w|#$5, d0
00976C|addi.w|#$ffff, d0
009770|swap|d0
009772|clr.w|d0
009774|swap|d0
009776|lsl.l|#$2, d0
009778|movea.l|d0, a0
00977A|adda.l|#$bbea, a0
009780|move.l|(a0), d0
009782|add.l|d0, d5
009784|move.l|#$15180, -(a7)
00978A|addq.w|#$1, d6
00978C|move.w|d6, d1
00978E|lsr.w|#$2, d1
009790|move.w|d7, d0
009792|andi.w|#$1f, d0
009796|add.w|d1, d0
009798|addi.w|#$ffff, d0
00979C|swap|d0
00979E|clr.w|d0
0097A0|swap|d0
0097A2|move.l|d0, -(a7)
0097A4|jsr|$99ce.l
0097AA|addq.w|#$8, a7
0097AC|add.l|d0, d5
0097AE|addq.w|#$1, d6
0097B0|move.w|d6, d0
0097B2|andi.w|#$3, d0
0097B6|bne.b|$97cc
0097B8|move.w|d7, d0
0097BA|andi.w|#$1e0, d0
0097BE|lsr.w|#$5, d0
0097C0|cmpi.w|#$2, d0
0097C4|bls.b|$97cc
0097C6|addi.l|#$15180, d5
0097CC|move.l|$8(a6), d0
0097D0|asr.l|#$8, d0
0097D2|asr.l|#$8, d0
0097D4|andi.l|#$ffff, d0
0097DA|move.w|d0, d7
0097DC|move.w|d7, d0
0097DE|andi.w|#$1f, d0
0097E2|lsl.w|#$1, d0
0097E4|move.w|d7, d3
0097E6|andi.w|#$7e0, d3
0097EA|lsr.w|#$5, d3
0097EC|mulu.w|#$3c, d3
0097F0|add.w|d0, d3
0097F2|move.l|#$e10, -(a7)
0097F8|move.w|d7, d0
0097FA|andi.w|#$f800, d0
0097FE|lsr.w|#$8, d0
009800|lsr.w|#$3, d0
009802|swap|d0
009804|clr.w|d0
009806|swap|d0
009808|move.l|d0, -(a7)
00980A|jsr|$99ce.l
009810|addq.w|#$8, a7
009812|move.w|d3, -(a7)
009814|clr.w|-(a7)
009816|add.l|(a7)+, d0
009818|add.l|d0, d5
00981A|move.l|d5, d0
00981C|movem.l|-$10(a6), d3/d5-d7
009822|unlk|a6
009824|rts|
009826|link.w|a6, #$fff8
00982A|movem.l|d7/a5, (a7)
00982E|pea.l|$8(a6)
009832|jsr|$9e40.l
009838|addq.w|#$4, a7
00983A|movea.l|d0, a5
00983C|move.w|(a5), d2
00983E|asr.w|#$1, d2
009840|move.w|$2(a5), d1
009844|lsl.w|#$5, d1
009846|move.w|$4(a5), d0
00984A|lsl.w|#$8, d0
00984C|lsl.w|#$3, d0
00984E|add.w|d1, d0
009850|add.w|d2, d0
009852|ext.l|d0
009854|move.l|d0, d7
009856|moveq|#$10, d0
009858|move.l|d7, d1
00985A|lsl.l|d0, d1
00985C|move.l|d1, d7
00985E|addq.w|#$1, $8(a5)
009862|move.w|$8(a5), d1
009866|lsl.w|#$5, d1
009868|move.w|$a(a5), d0
00986C|subi.w|#$50, d0
009870|lsl.w|#$8, d0
009872|lsl.w|#$1, d0
009874|add.w|d1, d0
009876|add.w|$6(a5), d0
00987A|ext.l|d0
00987C|add.l|d0, d7
00987E|move.l|d7, d0
009880|movem.l|-$8(a6), d7/a5
009886|unlk|a6
009888|rts|
00988A|move.l|(a7)+, $d3a0.l
009890|trap|#$1
009892|movea.l|$d3a0.l, a0
009898|jmp|(a0)
00989A|move.l|(a7)+, $d3a4.l
0098A0|trap|#$d
0098A2|movea.l|$d3a4.l, a0
0098A8|jmp|(a0)
0098AA|movea.l|$8(a7), a1
0098AE|bra.b|$98b4
0098B0|lea.l|$8(a7), a1
0098B4|movem.l|d2-d3, -(a7)
0098B8|move.l|$c(a7), d1
0098BC|bpl.b|$98c0
0098BE|neg.l|d1
0098C0|move.l|(a1), d2
0098C2|bpl.b|$98c6
0098C4|neg.l|d2
0098C6|lea.l|$98d0(pc), a0
0098CA|jmp|$995a.l
0098D0|tst.b|$c(a7)
0098D4|bpl.b|$98e2
0098D6|tst.l|d1
0098D8|beq.b|$98dc
0098DA|addq.l|#$1, d0
0098DC|tst.b|(a1)
0098DE|bmi.b|$98e8
0098E0|bra.b|$98e6
0098E2|tst.b|(a1)
0098E4|bpl.b|$98e8
0098E6|neg.l|d0
0098E8|movem.l|(a7)+, d2-d3
0098EC|rts|
0098EE|movea.l|$8(a7), a0
0098F2|move.l|(a0), d1
0098F4|bra.b|$98fa
0098F6|move.l|$8(a7), d1
0098FA|movem.l|d2-d4, -(a7)
0098FE|move.l|d1, d4
009900|bpl.b|$9904
009902|neg.l|d1
009904|move.l|$10(a7), d2
009908|bpl.b|$990e
00990A|neg.l|d2
00990C|not.l|d4
00990E|lea.l|$9918(pc), a0
009912|jmp|$9984.l
009918|tst.l|d4
00991A|bpl.b|$991e
00991C|neg.l|d0
00991E|movem.l|(a7)+, d2-d4
009922|rts|
009924|movea.l|$8(a7), a1
009928|bra.b|$992e
00992A|lea.l|$8(a7), a1
00992E|movem.l|d2-d3, -(a7)
009932|move.l|(a1), d2
009934|bpl.b|$9938
009936|neg.l|d2
009938|move.l|$c(a7), d1
00993C|lea.l|$9946(pc), a0
009940|jmp|$995a.l
009946|move.l|d1, d0
009948|beq.b|$9954
00994A|tst.b|$c(a7)
00994E|bpl.b|$9954
009950|sub.l|d0, d2
009952|move.l|d2, d0
009954|movem.l|(a7)+, d2-d3
009958|rts|
00995A|moveq|#$ff, d0
00995C|tst.l|d2
00995E|bne.b|$9966
009960|moveq|#$0, d0
009962|jmp|(a0)
009964|lsr.l|#$1, d0
009966|lsl.l|#$1, d2
009968|bcc.b|$9964
00996A|roxr.l|#$1, d2
00996C|cmp.l|d2, d1
00996E|bcs.b|$9978
009970|sub.l|d2, d1
009972|lsl.l|#$1, d0
009974|bcc.b|$996a
009976|bra.b|$9980
009978|ori.b|#$10, ccr
00997C|roxl.l|#$1, d0
00997E|bcc.b|$996a
009980|not.l|d0
009982|jmp|(a0)
009984|move.w|d1, d0
009986|mulu.w|d2, d0
009988|move.l|d1, d3
00998A|swap|d3
00998C|mulu.w|d2, d3
00998E|swap|d3
009990|clr.w|d3
009992|add.l|d3, d0
009994|move.l|d2, d3
009996|swap|d3
009998|mulu.w|d1, d3
00999A|swap|d3
00999C|clr.w|d3
00999E|add.l|d3, d0
0099A0|jmp|(a0)
0099A2|movea.l|$8(a7), a1
0099A6|bra.b|$99ac
0099A8|lea.l|$8(a7), a1
0099AC|movem.l|d2-d3, -(a7)
0099B0|move.l|$c(a7), d1
0099B4|move.l|(a1), d2
0099B6|lea.l|$99c0(pc), a0
0099BA|jmp|$995a.l
0099C0|movem.l|(a7)+, d2-d3
0099C4|rts|
0099C6|movea.l|$8(a7), a0
0099CA|move.l|(a0), d1
0099CC|bra.b|$99d2
0099CE|move.l|$8(a7), d1
0099D2|movem.l|d2-d3, -(a7)
0099D6|move.l|$c(a7), d2
0099DA|lea.l|$99e4(pc), a0
0099DE|jmp|$9984.l
0099E4|movem.l|(a7)+, d2-d3
0099E8|rts|
0099EA|movea.l|$8(a7), a1
0099EE|bra.b|$99f4
0099F0|lea.l|$8(a7), a1
0099F4|movem.l|d2-d3, -(a7)
0099F8|move.l|(a1), d2
0099FA|move.l|$c(a7), d1
0099FE|lea.l|$9a08(pc), a0
009A02|jmp|$995a.l
009A08|move.l|d1, d0
009A0A|movem.l|(a7)+, d2-d3
009A0E|rts|
009A10|link.w|a6, #$fff8
009A14|movem.l|a4-a5, (a7)
009A18|move.w|$bce6.l, d0
009A1E|addq.w|#$1, $bce6.l
009A24|tst.w|d0
009A26|bgt.w|$9ae0
009A2A|move.l|#$bce8, -(a7)
009A30|jsr|$a18c.l
009A36|addq.w|#$4, a7
009A38|movea.l|d0, a5
009A3A|move.l|a5, d0
009A3C|beq.w|$9ae0
009A40|clr.l|$bc1a.l
009A46|movea.l|#$bc1e, a4
009A4C|tst.b|(a5)
009A4E|beq.b|$9a62
009A50|cmpi.b|#$3a, (a5)
009A54|beq.b|$9a62
009A56|cmpa.l|#$bc3d, a4
009A5C|bcc.b|$9a62
009A5E|move.b|(a5)+, (a4)+
009A60|bra.b|$9a4c
009A62|clr.b|(a4)+
009A64|tst.b|(a5)
009A66|beq.b|$9a6e
009A68|cmpi.b|#$3a, (a5)+
009A6C|bne.b|$9a64
009A6E|moveq|#$3c, d0
009A70|move.l|d0, -(a7)
009A72|move.l|a5, -(a7)
009A74|jsr|$a1d8.l
009A7A|addq.w|#$4, a7
009A7C|ext.l|d0
009A7E|move.l|d0, -(a7)
009A80|jsr|$98f6.l
009A86|addq.w|#$8, a7
009A88|move.l|d0, $bc1a.l
009A8E|tst.b|(a5)
009A90|beq.b|$9a98
009A92|cmpi.b|#$3a, (a5)+
009A96|bne.b|$9a8e
009A98|movea.l|#$bc3e, a4
009A9E|tst.b|(a5)
009AA0|beq.b|$9ab4
009AA2|cmpi.b|#$3a, (a5)
009AA6|beq.b|$9ab4
009AA8|cmpa.l|#$bc5d, a4
009AAE|bcc.b|$9ab4
009AB0|move.b|(a5)+, (a4)+
009AB2|bra.b|$9a9e
009AB4|clr.b|(a4)+
009AB6|tst.b|(a5)
009AB8|beq.b|$9ac0
009ABA|cmpi.b|#$3a, (a5)+
009ABE|bne.b|$9ab6
009AC0|tst.b|$bc3e.l
009AC6|beq.b|$9ae0
009AC8|move.l|#$bc5e, -(a7)
009ACE|jsr|$9aea.l
009AD4|addq.w|#$4, a7
009AD6|move.l|a5, -(a7)
009AD8|jsr|$9aea.l
009ADE|addq.w|#$4, a7
009AE0|movem.l|-$8(a6), a4-a5
009AE6|unlk|a6
009AE8|rts|
009AEA|link.w|a6, #$fffc
009AEE|movem.l|a5, (a7)
009AF2|movea.l|$8(a6), a5
009AF6|tst.b|(a5)
009AF8|beq.b|$9b4c
009AFA|move.l|a5, -(a7)
009AFC|jsr|$a1d8.l
009B02|addq.w|#$4, a7
009B04|move.b|d0, $bc7a.l
009B0A|tst.b|(a5)
009B0C|beq.b|$9b14
009B0E|cmpi.b|#$2e, (a5)+
009B12|bne.b|$9b0a
009B14|move.l|a5, -(a7)
009B16|jsr|$a1d8.l
009B1C|addq.w|#$4, a7
009B1E|subq.w|#$1, d0
009B20|move.b|d0, $bc79.l
009B26|tst.b|(a5)
009B28|beq.b|$9b30
009B2A|cmpi.b|#$2e, (a5)+
009B2E|bne.b|$9b26
009B30|move.l|a5, -(a7)
009B32|jsr|$a1d8.l
009B38|addq.w|#$4, a7
009B3A|subq.w|#$1, d0
009B3C|move.b|d0, $bc78.l
009B42|tst.b|(a5)
009B44|beq.b|$9b4c
009B46|cmpi.b|#$3a, (a5)+
009B4A|bne.b|$9b42
009B4C|tst.b|(a5)
009B4E|beq.b|$9ba2
009B50|move.l|a5, -(a7)
009B52|jsr|$a1d8.l
009B58|addq.w|#$4, a7
009B5A|move.b|d0, $bc7e.l
009B60|tst.b|(a5)
009B62|beq.b|$9b6a
009B64|cmpi.b|#$2e, (a5)+
009B68|bne.b|$9b60
009B6A|move.l|a5, -(a7)
009B6C|jsr|$a1d8.l
009B72|addq.w|#$4, a7
009B74|subq.w|#$1, d0
009B76|move.b|d0, $bc7d.l
009B7C|tst.b|(a5)
009B7E|beq.b|$9b86
009B80|cmpi.b|#$2e, (a5)+
009B84|bne.b|$9b7c
009B86|move.l|a5, -(a7)
009B88|jsr|$a1d8.l
009B8E|addq.w|#$4, a7
009B90|subq.w|#$1, d0
009B92|move.b|d0, $bc7c.l
009B98|tst.b|(a5)
009B9A|beq.b|$9ba2
009B9C|cmpi.b|#$3a, (a5)+
009BA0|bne.b|$9b98
009BA2|tst.b|(a5)
009BA4|beq.b|$9bc0
009BA6|move.l|a5, -(a7)
009BA8|jsr|$a1d8.l
009BAE|addq.w|#$4, a7
009BB0|move.b|d0, $bc80.l
009BB6|tst.b|(a5)
009BB8|beq.b|$9bc0
009BBA|cmpi.b|#$3a, (a5)+
009BBE|bne.b|$9bb6
009BC0|tst.b|(a5)
009BC2|beq.b|$9bd8
009BC4|move.l|a5, -(a7)
009BC6|jsr|$a1d8.l
009BCC|addq.w|#$4, a7
009BCE|muls.w|#$3c, d0
009BD2|move.w|d0, $bce4.l
009BD8|movem.l|-$4(a6), a5
009BDE|unlk|a6
009BE0|rts|
009BE2|link.w|a6, #$0
009BE6|move.l|$8(a6), -(a7)
009BEA|jsr|$9c00.l
009BF0|addq.w|#$4, a7
009BF2|move.l|d0, -(a7)
009BF4|jsr|$9c72.l
009BFA|addq.w|#$4, a7
009BFC|unlk|a6
009BFE|rts|
009C00|link.w|a6, #$fffc
009C04|jsr|$9a10.l
009C0A|movea.l|$8(a6), a0
009C0E|move.l|(a0), d0
009C10|sub.l|$bc1a.l, d0
009C16|move.l|d0, -$4(a6)
009C1A|pea.l|-$4(a6)
009C1E|jsr|$9e40.l
009C24|addq.w|#$4, a7
009C26|jsr|$a044.l
009C2C|tst.w|d0
009C2E|beq.b|$9c62
009C30|move.w|$bce4.l, d1
009C36|ext.l|d1
009C38|movea.l|$8(a6), a0
009C3C|move.l|(a0), d0
009C3E|sub.l|$bc1a.l, d0
009C44|add.l|d1, d0
009C46|move.l|d0, -$4(a6)
009C4A|pea.l|-$4(a6)
009C4E|jsr|$9e40.l
009C54|addq.w|#$4, a7
009C56|move.w|$bce4.l, $d3b8.l
009C60|bra.b|$9c68
009C62|clr.w|$d3b8.l
009C68|move.l|#$d3a8, d0
009C6E|unlk|a6
009C70|rts|
009C72|link.w|a6, #$fff4
009C76|movem.l|d7/a4-a5, (a7)
009C7A|movea.l|#$bc82, a5
009C80|movea.l|$8(a6), a0
009C84|move.w|$c(a0), d0
009C88|move.w|d0, d7
009C8A|cmpi.w|#$7, d0
009C8E|bcs.b|$9c92
009C90|clr.w|d7
009C92|move.w|d7, d0
009C94|mulu.w|#$3, d0
009C98|swap|d0
009C9A|clr.w|d0
009C9C|swap|d0
009C9E|addi.l|#$bc9c, d0
009CA4|movea.l|d0, a4
009CA6|move.b|(a4)+, (a5)+
009CA8|move.b|(a4)+, (a5)+
009CAA|move.b|(a4)+, (a5)+
009CAC|moveq|#$20, d0
009CAE|move.b|d0, (a5)+
009CB0|movea.l|$8(a6), a0
009CB4|move.w|$8(a0), d0
009CB8|move.w|d0, d7
009CBA|cmpi.w|#$c, d0
009CBE|bcs.b|$9cc2
009CC0|clr.w|d7
009CC2|move.w|d7, d0
009CC4|mulu.w|#$3, d0
009CC8|swap|d0
009CCA|clr.w|d0
009CCC|swap|d0
009CCE|addi.l|#$bcb2, d0
009CD4|movea.l|d0, a4
009CD6|move.b|(a4)+, (a5)+
009CD8|move.b|(a4)+, (a5)+
009CDA|move.b|(a4)+, (a5)+
009CDC|moveq|#$20, d0
009CDE|move.b|d0, (a5)+
009CE0|movea.l|$8(a6), a0
009CE4|move.w|$6(a0), d0
009CE8|move.w|d0, d7
009CEA|cmpi.w|#$a, d0
009CEE|bcs.b|$9d02
009CF0|move.w|d7, d0
009CF2|andi.l|#$ffff, d0
009CF8|divu.w|#$a, d0
009CFC|addi.w|#$30, d0
009D00|bra.b|$9d04
009D02|moveq|#$20, d0
009D04|move.b|d0, (a5)+
009D06|move.w|d7, d0
009D08|andi.l|#$ffff, d0
009D0E|divu.w|#$a, d0
009D12|swap|d0
009D14|addi.w|#$30, d0
009D18|move.b|d0, (a5)+
009D1A|moveq|#$20, d0
009D1C|move.b|d0, (a5)+
009D1E|movea.l|$8(a6), a0
009D22|move.w|$4(a0), d0
009D26|move.w|d0, d7
009D28|andi.l|#$ffff, d0
009D2E|divu.w|#$a, d0
009D32|addi.w|#$30, d0
009D36|move.b|d0, (a5)+
009D38|move.w|d7, d0
009D3A|andi.l|#$ffff, d0
009D40|divu.w|#$a, d0
009D44|swap|d0
009D46|addi.w|#$30, d0
009D4A|move.b|d0, (a5)+
009D4C|moveq|#$3a, d0
009D4E|move.b|d0, (a5)+
009D50|movea.l|$8(a6), a0
009D54|move.w|$2(a0), d0
009D58|move.w|d0, d7
009D5A|andi.l|#$ffff, d0
009D60|divu.w|#$a, d0
009D64|addi.w|#$30, d0
009D68|move.b|d0, (a5)+
009D6A|move.w|d7, d0
009D6C|andi.l|#$ffff, d0
009D72|divu.w|#$a, d0
009D76|swap|d0
009D78|addi.w|#$30, d0
009D7C|move.b|d0, (a5)+
009D7E|moveq|#$3a, d0
009D80|move.b|d0, (a5)+
009D82|movea.l|$8(a6), a0
009D86|move.w|(a0), d0
009D88|move.w|d0, d7
009D8A|andi.l|#$ffff, d0
009D90|divu.w|#$a, d0
009D94|addi.w|#$30, d0
009D98|move.b|d0, (a5)+
009D9A|move.w|d7, d0
009D9C|andi.l|#$ffff, d0
009DA2|divu.w|#$a, d0
009DA6|swap|d0
009DA8|addi.w|#$30, d0
009DAC|move.b|d0, (a5)+
009DAE|moveq|#$20, d0
009DB0|move.b|d0, (a5)+
009DB2|movea.l|$8(a6), a0
009DB6|move.w|$a(a0), d0
009DBA|addi.w|#$76c, d0
009DBE|move.w|d0, d7
009DC0|move.w|d7, d0
009DC2|andi.l|#$ffff, d0
009DC8|divu.w|#$3e8, d0
009DCC|addi.w|#$30, d0
009DD0|move.b|d0, (a5)+
009DD2|move.w|d7, d0
009DD4|andi.l|#$ffff, d0
009DDA|divu.w|#$3e8, d0
009DDE|swap|d0
009DE0|move.w|d0, d7
009DE2|move.w|d7, d0
009DE4|andi.l|#$ffff, d0
009DEA|divu.w|#$64, d0
009DEE|addi.w|#$30, d0
009DF2|move.b|d0, (a5)+
009DF4|move.w|d7, d0
009DF6|andi.l|#$ffff, d0
009DFC|divu.w|#$64, d0
009E00|swap|d0
009E02|move.w|d0, d7
009E04|move.w|d7, d0
009E06|andi.l|#$ffff, d0
009E0C|divu.w|#$a, d0
009E10|addi.w|#$30, d0
009E14|move.b|d0, (a5)+
009E16|move.w|d7, d0
009E18|andi.l|#$ffff, d0
009E1E|divu.w|#$a, d0
009E22|swap|d0
009E24|addi.w|#$30, d0
009E28|move.b|d0, (a5)+
009E2A|moveq|#$a, d0
009E2C|move.b|d0, (a5)+
009E2E|clr.b|(a5)+
009E30|move.l|#$bc82, d0
009E36|movem.l|-$c(a6), d7/a4-a5
009E3C|unlk|a6
009E3E|rts|
009E40|link.w|a6, #$ffec
009E44|movem.l|a5, (a7)
009E48|movea.l|$8(a6), a0
009E4C|move.l|(a0), d0
009E4E|move.l|d0, -$4(a6)
009E52|bge.b|$9e58
009E54|clr.l|-$4(a6)
009E58|move.l|#$15180, -(a7)
009E5E|move.l|-$4(a6), -(a7)
009E62|jsr|$98b0.l
009E68|addq.w|#$8, a7
009E6A|move.w|d0, -$6(a6)
009E6E|move.l|#$15180, -(a7)
009E74|move.l|-$4(a6), -(a7)
009E78|jsr|$992a.l
009E7E|addq.w|#$8, a7
009E80|move.l|d0, -$a(a6)
009E84|move.l|#$e10, -(a7)
009E8A|move.l|-$a(a6), -(a7)
009E8E|jsr|$98b0.l
009E94|addq.w|#$8, a7
009E96|move.w|d0, $d3ac.l
009E9C|move.l|#$e10, -(a7)
009EA2|move.l|-$a(a6), -(a7)
009EA6|jsr|$992a.l
009EAC|addq.w|#$8, a7
009EAE|move.l|d0, -$a(a6)
009EB2|moveq|#$3c, d0
009EB4|move.l|d0, -(a7)
009EB6|move.l|-$a(a6), -(a7)
009EBA|jsr|$98b0.l
009EC0|addq.w|#$8, a7
009EC2|move.w|d0, $d3aa.l
009EC8|moveq|#$3c, d0
009ECA|move.l|d0, -(a7)
009ECC|move.l|-$a(a6), -(a7)
009ED0|jsr|$992a.l
009ED6|addq.w|#$8, a7
009ED8|move.w|d0, $d3a8.l
009EDE|move.w|-$6(a6), d0
009EE2|addq.w|#$4, d0
009EE4|andi.l|#$ffff, d0
009EEA|divu.w|#$7, d0
009EEE|swap|d0
009EF0|move.w|d0, -$10(a6)
009EF4|move.w|#$7b2, -$c(a6)
009EFA|move.w|-$c(a6), -(a7)
009EFE|jsr|$9fba.l
009F04|addq.w|#$2, a7
009F06|tst.w|d0
009F08|beq.b|$9f10
009F0A|move.w|#$16e, d0
009F0E|bra.b|$9f14
009F10|move.w|#$16d, d0
009F14|move.w|d0, -$e(a6)
009F18|move.w|-$6(a6), d0
009F1C|cmp.w|-$e(a6), d0
009F20|bcs.b|$9f30
009F22|addq.w|#$1, -$c(a6)
009F26|move.w|-$e(a6), d0
009F2A|sub.w|d0, -$6(a6)
009F2E|bra.b|$9efa
009F30|move.w|-$c(a6), d0
009F34|subi.w|#$76c, d0
009F38|move.w|d0, $d3b2.l
009F3E|move.w|-$6(a6), $d3b6.l
009F46|move.w|-$10(a6), $d3b4.l
009F4E|move.w|-$c(a6), -(a7)
009F52|jsr|$9fba.l
009F58|addq.w|#$2, a7
009F5A|tst.w|d0
009F5C|beq.b|$9f62
009F5E|moveq|#$1d, d0
009F60|bra.b|$9f64
009F62|moveq|#$1c, d0
009F64|move.b|d0, $bcd9.l
009F6A|movea.l|#$bcd8, a5
009F70|cmpa.l|#$bce4, a5
009F76|bcc.b|$9f90
009F78|move.b|(a5), d1
009F7A|ext.w|d1
009F7C|move.w|-$6(a6), d0
009F80|cmp.w|d1, d0
009F82|bcs.b|$9f90
009F84|move.b|(a5), d0
009F86|ext.w|d0
009F88|sub.w|d0, -$6(a6)
009F8C|addq.l|#$1, a5
009F8E|bra.b|$9f70
009F90|move.l|a5, d0
009F92|subi.l|#$bcd8, d0
009F98|move.w|d0, $d3b0.l
009F9E|move.w|-$6(a6), d0
009FA2|addq.w|#$1, d0
009FA4|move.w|d0, $d3ae.l
009FAA|move.l|#$d3a8, d0
009FB0|movem.l|-$14(a6), a5
009FB6|unlk|a6
009FB8|rts|
009FBA|link.w|a6, #$fffc
009FBE|movem.l|d7, (a7)
009FC2|move.w|$8(a6), d7
009FC6|move.w|d7, d0
009FC8|ext.l|d0
009FCA|divs.w|#$fa0, d0
009FCE|swap|d0
009FD0|tst.w|d0
009FD2|beq.b|$a002
009FD4|move.w|d7, d0
009FD6|ext.l|d0
009FD8|divs.w|#$190, d0
009FDC|swap|d0
009FDE|tst.w|d0
009FE0|beq.b|$9ffe
009FE2|move.w|d7, d0
009FE4|ext.l|d0
009FE6|divs.w|#$64, d0
009FEA|swap|d0
009FEC|tst.w|d0
009FEE|beq.b|$a002
009FF0|move.w|d7, d0
009FF2|ext.l|d0
009FF4|divs.w|#$4, d0
009FF8|swap|d0
009FFA|tst.w|d0
009FFC|bne.b|$a002
009FFE|moveq|#$1, d0
00A000|bra.b|$a004
00A002|clr.w|d0
00A004|movem.l|-$4(a6), d7
00A00A|unlk|a6
00A00C|rts|
00A00E|link.w|a6, #$0
00A012|cmpi.w|#$1, $8(a6)
00A018|bne.b|$a032
00A01A|move.w|$a(a6), -(a7)
00A01E|jsr|$9fba.l
00A024|addq.w|#$2, a7
00A026|tst.w|d0
00A028|beq.b|$a02e
00A02A|moveq|#$1d, d0
00A02C|bra.b|$a040
00A02E|moveq|#$1c, d0
00A030|bra.b|$a040
00A032|movea.w|$8(a6), a0
00A036|adda.l|#$bcd8, a0
00A03C|move.b|(a0), d0
00A03E|ext.w|d0
00A040|unlk|a6
00A042|rts|
00A044|link.w|a6, #$fffc
00A048|movem.l|d7, (a7)
00A04C|tst.b|$bc3e.l
00A052|beq.w|$a10c
00A056|move.b|$bc78.l, d1
00A05C|ext.w|d1
00A05E|move.w|$d3b0.l, d0
00A064|cmp.w|d1, d0
00A066|blt.w|$a10c
00A06A|move.b|$bc78.l, d1
00A070|ext.w|d1
00A072|move.w|$d3b0.l, d0
00A078|cmp.w|d1, d0
00A07A|bne.b|$a0b4
00A07C|move.l|#$bc78, -(a7)
00A082|jsr|$a118.l
00A088|addq.w|#$4, a7
00A08A|move.w|d0, d7
00A08C|cmp.w|$d3ae.l, d7
00A092|beq.b|$a0a0
00A094|cmp.w|$d3ae.l, d7
00A09A|bge.b|$a10c
00A09C|moveq|#$1, d0
00A09E|bra.b|$a10e
00A0A0|move.b|$bc80.l, d1
00A0A6|ext.w|d1
00A0A8|move.w|$d3ac.l, d0
00A0AE|cmp.w|d1, d0
00A0B0|blt.b|$a10c
00A0B2|bra.b|$a09c
00A0B4|move.b|$bc7c.l, d1
00A0BA|ext.w|d1
00A0BC|move.w|$d3b0.l, d0
00A0C2|cmp.w|d1, d0
00A0C4|blt.b|$a09c
00A0C6|move.b|$bc7c.l, d1
00A0CC|ext.w|d1
00A0CE|move.w|$d3b0.l, d0
00A0D4|cmp.w|d1, d0
00A0D6|bne.b|$a10c
00A0D8|move.l|#$bc7c, -(a7)
00A0DE|jsr|$a118.l
00A0E4|addq.w|#$4, a7
00A0E6|move.w|d0, d7
00A0E8|cmp.w|$d3ae.l, d7
00A0EE|beq.b|$a0fa
00A0F0|cmp.w|$d3ae.l, d7
00A0F6|ble.b|$a10c
00A0F8|bra.b|$a09c
00A0FA|move.b|$bc80.l, d0
00A100|ext.w|d0
00A102|subq.w|#$1, d0
00A104|cmp.w|$d3ac.l, d0
00A10A|bgt.b|$a09c
00A10C|clr.w|d0
00A10E|movem.l|-$4(a6), d7
00A114|unlk|a6
00A116|rts|
00A118|link.w|a6, #$fff4
00A11C|movem.l|d6-d7/a5, (a7)
00A120|movea.l|$8(a6), a5
00A124|move.b|$2(a5), d0
00A128|ext.w|d0
00A12A|move.w|d0, d6
00A12C|bne.b|$a136
00A12E|move.b|$1(a5), d0
00A132|ext.w|d0
00A134|bra.b|$a182
00A136|move.b|$1(a5), d1
00A13A|ext.w|d1
00A13C|move.w|$d3ae.l, d0
00A142|sub.w|$d3b4.l, d0
00A148|add.w|d1, d0
00A14A|move.w|d0, d7
00A14C|tst.w|d6
00A14E|ble.b|$a160
00A150|tst.w|d7
00A152|ble.b|$a158
00A154|subq.w|#$7, d7
00A156|bra.b|$a150
00A158|addq.w|#$7, d7
00A15A|subq.w|#$1, d6
00A15C|bgt.b|$a158
00A15E|bra.b|$a180
00A160|movea.w|$d3b0.l, a0
00A166|adda.l|#$bcd8, a0
00A16C|move.b|(a0), d1
00A16E|ext.w|d1
00A170|move.w|d7, d0
00A172|cmp.w|d1, d0
00A174|bge.b|$a17a
00A176|addq.w|#$7, d7
00A178|bra.b|$a160
00A17A|subq.w|#$7, d7
00A17C|addq.w|#$1, d6
00A17E|blt.b|$a17a
00A180|move.w|d7, d0
00A182|movem.l|-$c(a6), d6-d7/a5
00A188|unlk|a6
00A18A|rts|
00A18C|link.w|a6, #$fff4
00A190|movem.l|a3-a5, (a7)
00A194|movea.l|$a75a.l, a3
00A19A|move.l|a3, d0
00A19C|beq.b|$a1cc
00A19E|movea.l|(a3)+, a5
00A1A0|move.l|a5, d0
00A1A2|beq.b|$a1cc
00A1A4|movea.l|$8(a6), a4
00A1A8|move.b|(a5)+, d1
00A1AA|ext.w|d1
00A1AC|move.b|(a4), d0
00A1AE|ext.w|d0
00A1B0|cmp.w|d1, d0
00A1B2|bne.b|$a1bc
00A1B4|tst.b|(a4)
00A1B6|beq.b|$a1bc
00A1B8|addq.l|#$1, a4
00A1BA|bra.b|$a1a8
00A1BC|tst.b|(a4)
00A1BE|bne.b|$a19e
00A1C0|cmpi.b|#$3d, -$1(a5)
00A1C6|bne.b|$a19e
00A1C8|move.l|a5, d0
00A1CA|bra.b|$a1ce
00A1CC|clr.l|d0
00A1CE|movem.l|-$c(a6), a3-a5
00A1D4|unlk|a6
00A1D6|rts|
00A1D8|link.w|a6, #$fff0
00A1DC|movem.l|d5-d7/a5, (a7)
00A1E0|movea.l|$8(a6), a5
00A1E4|clr.w|d5
00A1E6|clr.w|d7
00A1E8|move.b|(a5), d0
00A1EA|ext.w|d0
00A1EC|move.w|d0, d6
00A1EE|cmpi.w|#$20, d0
00A1F2|beq.b|$a1fa
00A1F4|cmpi.w|#$9, d6
00A1F8|bne.b|$a1fe
00A1FA|addq.l|#$1, a5
00A1FC|bra.b|$a1e8
00A1FE|cmpi.w|#$2d, d6
00A202|bne.b|$a208
00A204|moveq|#$1, d5
00A206|bra.b|$a20e
00A208|cmpi.w|#$2b, d6
00A20C|bne.b|$a210
00A20E|addq.l|#$1, a5
00A210|move.b|(a5)+, d0
00A212|ext.w|d0
00A214|move.w|d0, d6
00A216|cmpi.w|#$30, d0
00A21A|blt.b|$a234
00A21C|cmpi.w|#$39, d6
00A220|bgt.b|$a234
00A222|move.w|d6, d1
00A224|subi.w|#$30, d1
00A228|move.w|d7, d0
00A22A|muls.w|#$a, d0
00A22E|sub.w|d1, d0
00A230|move.w|d0, d7
00A232|bra.b|$a210
00A234|tst.w|d5
00A236|bne.b|$a23e
00A238|move.w|d7, d0
00A23A|neg.w|d0
00A23C|move.w|d0, d7
00A23E|move.w|d7, d0
00A240|movem.l|-$10(a6), d5-d7/a5
00A246|unlk|a6
00A248|rts|