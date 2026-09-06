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
000046|move.l|a3, $7a10.l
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
000068|move.l|#$720a, (a1)+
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
00009A|adda.l|$7754.l, a1
0000A0|move.l|d1, $7754.l
0000A6|movea.l|a1, a7
0000A8|move.l|a1, $4(a5)
0000AC|move.l|a5, -(a7)
0000AE|move.l|a0, $71c8.l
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
0000DA|jsr|$5d1c.l
0000E0|moveq|#$2, d0
0000E2|move.w|d0, (a7)
0000E4|clr.w|-(a7)
0000E6|jsr|$5d1c.l
0000EC|move.w|d0, (a7)
0000EE|jsr|$5d74.l
0000F4|addq.w|#$4, a7
0000F6|suba.w|a6, a6
0000F8|jsr|$11e4.l
0000FE|adda.w|#$a, a7
000102|move.w|d0, -(a7)
000104|jsr|$5bc0.l
00010A|move.w|#$4c, -(a7)
00010E|trap|#$1
000110|link.w|a6, #$fff8
000114|movem.l|d7/a5, (a7)
000118|move.l|$8(a6), -(a7)
00011C|jsr|$2fa.l
000122|addq.w|#$4, a7
000124|move.w|d0, d7
000126|ext.l|d0
000128|lsl.l|#$2, d0
00012A|movea.l|d0, a0
00012C|adda.l|#$7d52, a0
000132|move.l|(a0), d0
000134|movea.l|d0, a5
000136|move.l|a5, d0
000138|beq.b|$18e
00013A|move.b|$9(a5), d0
00013E|ext.w|d0
000140|andi.w|#$2, d0
000144|bne.b|$18a
000146|pea.l|$e(a5)
00014A|move.l|$8(a6), -(a7)
00014E|jsr|$4a6e.l
000154|addq.w|#$8, a7
000156|tst.w|d0
000158|bne.b|$18a
00015A|tst.w|$c(a6)
00015E|beq.w|$210
000162|move.b|$9(a5), d0
000166|ext.w|d0
000168|andi.w|#$4, d0
00016C|beq.b|$180
00016E|pea.l|$e(a5)
000172|move.l|#$720e, -(a7)
000178|jsr|$46da.l
00017E|addq.w|#$8, a7
000180|ori.b|#$4, $9(a5)
000186|bra.w|$210
00018A|movea.l|(a5), a5
00018C|bra.b|$136
00018E|move.l|$8(a6), -(a7)
000192|jsr|$4ac8.l
000198|addq.w|#$4, a7
00019A|addi.w|#$f, d0
00019E|move.w|d0, -(a7)
0001A0|jsr|$49f0.l
0001A6|addq.w|#$2, a7
0001A8|movea.l|d0, a5
0001AA|move.l|a5, d0
0001AC|bne.b|$1bc
0001AE|move.l|#$722b, -(a7)
0001B4|jsr|$46fe.l
0001BA|addq.w|#$4, a7
0001BC|move.w|d7, d1
0001BE|ext.l|d1
0001C0|lsl.l|#$2, d1
0001C2|movea.l|d1, a0
0001C4|adda.l|#$7d52, a0
0001CA|move.l|(a0), d0
0001CC|move.l|d0, (a5)
0001CE|move.w|d7, d0
0001D0|ext.l|d0
0001D2|lsl.l|#$2, d0
0001D4|movea.l|d0, a0
0001D6|adda.l|#$7d52, a0
0001DC|move.l|a5, (a0)
0001DE|clr.b|$9(a5)
0001E2|moveq|#$6, d0
0001E4|move.b|d0, $8(a5)
0001E8|clr.l|$4(a5)
0001EC|clr.w|$a(a5)
0001F0|clr.w|$c(a5)
0001F4|tst.w|$c(a6)
0001F8|beq.b|$200
0001FA|moveq|#$4, d0
0001FC|move.b|d0, $9(a5)
000200|move.l|$8(a6), -(a7)
000204|pea.l|$e(a5)
000208|jsr|$4aa6.l
00020E|addq.w|#$8, a7
000210|move.l|a5, d0
000212|movem.l|-$8(a6), d7/a5
000218|unlk|a6
00021A|rts|
00021C|link.w|a6, #$fff8
000220|movem.l|d7/a5, (a7)
000224|move.w|$8(a6), d1
000228|andi.w|#$3f, d1
00022C|move.w|d1, d7
00022E|ext.l|d1
000230|lsl.l|#$2, d1
000232|movea.l|d1, a0
000234|adda.l|#$7d52, a0
00023A|move.l|(a0), d0
00023C|movea.l|d0, a5
00023E|move.l|a5, d0
000240|beq.b|$28a
000242|move.b|$9(a5), d0
000246|ext.w|d0
000248|andi.w|#$2, d0
00024C|beq.b|$286
00024E|move.w|$8(a6), d0
000252|cmp.w|$a(a5), d0
000256|bne.b|$286
000258|tst.w|$a(a6)
00025C|beq.w|$2ee
000260|move.b|$9(a5), d0
000264|ext.w|d0
000266|andi.w|#$4, d0
00026A|beq.b|$27e
00026C|move.w|$8(a6), -(a7)
000270|move.l|#$7233, -(a7)
000276|jsr|$46da.l
00027C|addq.w|#$6, a7
00027E|ori.b|#$4, $9(a5)
000284|bra.b|$2ee
000286|movea.l|(a5), a5
000288|bra.b|$23e
00028A|moveq|#$e, d0
00028C|move.w|d0, -(a7)
00028E|jsr|$49f0.l
000294|addq.w|#$2, a7
000296|movea.l|d0, a5
000298|move.l|a5, d0
00029A|bne.b|$2aa
00029C|move.l|#$7250, -(a7)
0002A2|jsr|$46fe.l
0002A8|addq.w|#$4, a7
0002AA|move.w|d7, d1
0002AC|ext.l|d1
0002AE|lsl.l|#$2, d1
0002B0|movea.l|d1, a0
0002B2|adda.l|#$7d52, a0
0002B8|move.l|(a0), d0
0002BA|move.l|d0, (a5)
0002BC|move.w|d7, d0
0002BE|ext.l|d0
0002C0|lsl.l|#$2, d0
0002C2|movea.l|d0, a0
0002C4|adda.l|#$7d52, a0
0002CA|move.l|a5, (a0)
0002CC|moveq|#$2, d0
0002CE|move.b|d0, $9(a5)
0002D2|moveq|#$6, d0
0002D4|move.b|d0, $8(a5)
0002D8|clr.l|$4(a5)
0002DC|tst.w|$a(a6)
0002E0|beq.b|$2e8
0002E2|moveq|#$6, d0
0002E4|move.b|d0, $9(a5)
0002E8|move.w|$8(a6), $a(a5)
0002EE|move.l|a5, d0
0002F0|movem.l|-$8(a6), d7/a5
0002F6|unlk|a6
0002F8|rts|
0002FA|link.w|a6, #$fff4
0002FE|movem.l|d6-d7/a5, (a7)
000302|movea.l|$8(a6), a5
000306|clr.w|d6
000308|move.b|(a5)+, d0
00030A|ext.w|d0
00030C|move.w|d0, d7
00030E|beq.b|$314
000310|add.w|d7, d6
000312|bra.b|$308
000314|move.w|d6, d0
000316|andi.w|#$3f, d0
00031A|movem.l|-$c(a6), d6-d7/a5
000320|unlk|a6
000322|rts|
000324|link.w|a6, #$fff8
000328|movem.l|d7/a5, (a7)
00032C|movea.l|$a(a6), a5
000330|jsr|$42c6.l
000336|move.w|d0, d7
000338|move.w|d7, (a5)
00033A|clr.l|$2(a5)
00033E|clr.l|$6(a5)
000342|move.w|d7, d0
000344|andi.w|#$1000, d0
000348|beq.b|$354
00034A|jsr|$42c6.l
000350|ext.l|d0
000352|bra.b|$362
000354|move.w|d7, d0
000356|andi.w|#$2000, d0
00035A|beq.b|$366
00035C|jsr|$431e.l
000362|move.l|d0, $6(a5)
000366|move.w|d7, d0
000368|andi.w|#$4000, d0
00036C|beq.b|$382
00036E|clr.w|-(a7)
000370|jsr|$42c6.l
000376|move.w|d0, -(a7)
000378|jsr|$21c.l
00037E|addq.w|#$4, a7
000380|bra.b|$3ac
000382|move.w|d7, d0
000384|andi.w|#$8000, d0
000388|beq.b|$3b0
00038A|move.w|#$80, -(a7)
00038E|move.l|#$7cc4, -(a7)
000394|jsr|$438a.l
00039A|addq.w|#$6, a7
00039C|clr.w|-(a7)
00039E|move.l|#$7cc4, -(a7)
0003A4|jsr|$110.l
0003AA|addq.w|#$6, a7
0003AC|move.l|d0, $2(a5)
0003B0|movem.l|-$8(a6), d7/a5
0003B6|unlk|a6
0003B8|rts|
0003BA|link.w|a6, #$fff8
0003BE|movem.l|d7/a5, (a7)
0003C2|movea.l|$8(a6), a5
0003C6|move.w|(a5), d7
0003C8|move.w|d7, -(a7)
0003CA|jsr|$42ee.l
0003D0|addq.w|#$2, a7
0003D2|move.w|d7, d0
0003D4|andi.w|#$1000, d0
0003D8|beq.b|$3ea
0003DA|move.w|$8(a5), d0
0003DE|move.w|d0, -(a7)
0003E0|jsr|$42ee.l
0003E6|addq.w|#$2, a7
0003E8|bra.b|$3fe
0003EA|move.w|d7, d0
0003EC|andi.w|#$2000, d0
0003F0|beq.b|$3fe
0003F2|move.l|$6(a5), -(a7)
0003F6|jsr|$4346.l
0003FC|addq.w|#$4, a7
0003FE|move.w|d7, d0
000400|andi.w|#$4000, d0
000404|beq.b|$418
000406|movea.l|$2(a5), a0
00040A|move.w|$a(a0), -(a7)
00040E|jsr|$42ee.l
000414|addq.w|#$2, a7
000416|bra.b|$43a
000418|move.w|d7, d0
00041A|andi.w|#$8000, d0
00041E|beq.b|$43a
000420|move.l|$2(a5), d0
000424|move.l|d0, -(a7)
000426|move.w|#$e, d0
00042A|ext.l|d0
00042C|add.l|d0, (a7)
00042E|move.l|(a7)+, d0
000430|move.l|d0, -(a7)
000432|jsr|$43bc.l
000438|addq.w|#$4, a7
00043A|movem.l|-$8(a6), d7/a5
000440|unlk|a6
000442|rts|
000444|link.w|a6, #$fff4
000448|movem.l|d7/a4-a5, (a7)
00044C|movea.l|$8(a6), a0
000450|move.b|$16(a0), d0
000454|ext.w|d0
000456|move.w|d0, d7
000458|beq.b|$4a8
00045A|move.l|$8(a6), d0
00045E|move.l|d0, -(a7)
000460|move.w|#$1e, d0
000464|ext.l|d0
000466|add.l|d0, (a7)
000468|move.l|(a7)+, d0
00046A|movea.l|d0, a5
00046C|move.l|$c(a6), d0
000470|move.l|d0, -(a7)
000472|move.w|#$1e, d0
000476|ext.l|d0
000478|add.l|d0, (a7)
00047A|move.l|(a7)+, d0
00047C|movea.l|d0, a4
00047E|move.w|(a5), d0
000480|cmp.w|(a4), d0
000482|bne.b|$498
000484|move.l|$2(a5), d0
000488|cmp.l|$2(a4), d0
00048C|bne.b|$498
00048E|move.l|$6(a5), d0
000492|cmp.l|$6(a4), d0
000496|beq.b|$49c
000498|clr.w|d0
00049A|bra.b|$4aa
00049C|adda.w|#$a, a5
0004A0|adda.w|#$a, a4
0004A4|subq.w|#$1, d7
0004A6|bne.b|$47e
0004A8|moveq|#$1, d0
0004AA|movem.l|-$c(a6), d7/a4-a5
0004B0|unlk|a6
0004B2|rts|
0004B4|link.w|a6, #$fff0
0004B8|movem.l|d6-d7/a4-a5, (a7)
0004BC|jsr|$4270.l
0004C2|move.w|d0, d6
0004C4|move.w|d6, d0
0004C6|muls.w|#$6, d0
0004CA|addi.l|#$7262, d0
0004D0|movea.l|d0, a4
0004D2|cmpi.w|#$17, $4(a4)
0004D8|bne.b|$52a
0004DA|jsr|$42c6.l
0004E0|cmpi.w|#$4039, d0
0004E4|beq.b|$4f4
0004E6|move.l|#$7258, -(a7)
0004EC|jsr|$4570.l
0004F2|addq.w|#$4, a7
0004F4|moveq|#$1e, d0
0004F6|move.w|d0, -(a7)
0004F8|jsr|$49f0.l
0004FE|addq.w|#$2, a7
000500|movea.l|d0, a5
000502|moveq|#$9, d0
000504|move.w|d0, $8(a5)
000508|clr.l|(a5)
00050A|clr.l|$4(a5)
00050E|jsr|$42c6.l
000514|move.w|d0, $a(a5)
000518|clr.l|$c(a5)
00051C|clr.l|$18(a5)
000520|moveq|#$9, d0
000522|move.w|d0, $8(a5)
000526|bra.w|$5f2
00052A|move.b|$1(a4), d0
00052E|ext.w|d0
000530|andi.w|#$1, d0
000534|beq.b|$596
000536|jsr|$42c6.l
00053C|cmpi.w|#$4039, d0
000540|beq.b|$550
000542|move.l|#$725d, -(a7)
000548|jsr|$4570.l
00054E|addq.w|#$4, a7
000550|moveq|#$1e, d0
000552|move.w|d0, -(a7)
000554|jsr|$49f0.l
00055A|addq.w|#$2, a7
00055C|movea.l|d0, a5
00055E|moveq|#$b, d0
000560|move.w|d0, $8(a5)
000564|clr.l|(a5)
000566|clr.l|$4(a5)
00056A|jsr|$42c6.l
000570|move.w|d0, $a(a5)
000574|clr.l|$c(a5)
000578|clr.l|$18(a5)
00057C|clr.b|$16(a5)
000580|move.w|d6, $1c(a5)
000584|cmpi.w|#$78, d6
000588|beq.b|$590
00058A|cmpi.w|#$79, d6
00058E|bne.b|$5f2
000590|addq.b|#$1, $16(a5)
000594|bra.b|$5f2
000596|move.b|(a4), d0
000598|ext.w|d0
00059A|muls.w|#$a, d0
00059E|addi.w|#$1e, d0
0005A2|move.w|d0, -(a7)
0005A4|jsr|$49f0.l
0005AA|addq.w|#$2, a7
0005AC|movea.l|d0, a5
0005AE|moveq|#$c, d0
0005B0|move.w|d0, $8(a5)
0005B4|clr.l|(a5)
0005B6|clr.l|$4(a5)
0005BA|clr.w|d7
0005BC|move.b|(a4), d1
0005BE|ext.w|d1
0005C0|move.w|d7, d0
0005C2|cmp.w|d1, d0
0005C4|bge.b|$5ea
0005C6|move.w|d7, d0
0005C8|muls.w|#$a, d0
0005CC|add.l|a5, d0
0005CE|move.l|d0, -(a7)
0005D0|move.w|#$1e, d0
0005D4|ext.l|d0
0005D6|add.l|d0, (a7)
0005D8|move.l|(a7)+, d0
0005DA|move.l|d0, -(a7)
0005DC|move.w|d6, -(a7)
0005DE|jsr|$324.l
0005E4|addq.w|#$6, a7
0005E6|addq.w|#$1, d7
0005E8|bra.b|$5bc
0005EA|move.w|d6, $a(a5)
0005EE|move.b|(a4), $16(a5)
0005F2|move.l|a5, d0
0005F4|movem.l|-$10(a6), d6-d7/a4-a5
0005FA|unlk|a6
0005FC|rts|
0005FE|link.w|a6, #$fff8
000602|movem.l|d6-d7, (a7)
000606|jsr|$42c6.l
00060C|move.w|d0, $7f3e.l
000612|jsr|$42c6.l
000618|andi.w|#$3cfc, d0
00061C|move.w|d0, $7f40.l
000622|move.w|$7f40.l, d6
000628|tst.w|d6
00062A|beq.b|$63e
00062C|move.w|d6, d0
00062E|andi.w|#$1, d0
000632|beq.b|$63a
000634|addq.w|#$4, $7f3e.l
00063A|asr.w|#$1, d6
00063C|bra.b|$628
00063E|movem.l|-$8(a6), d6-d7
000644|unlk|a6
000646|rts|
000648|link.w|a6, #$0
00064C|unlk|a6
00064E|rts|
000650|link.w|a6, #$ffe8
000654|movem.l|d4-d7/a4-a5, (a7)
000658|movea.l|$8(a6), a5
00065C|move.w|$8(a5), d0
000660|subq.w|#$2, d0
000662|cmpi.w|#$15, d0
000666|bhi.w|$7b6
00066A|lsl.w|#$2, d0
00066C|movea.w|d0, a0
00066E|adda.l|#$6ecc, a0
000674|movea.l|(a0), a0
000676|jmp|(a0)
000678|bra.w|$7b6
00067C|move.w|$a(a5), -(a7)
000680|move.w|#$4039, -(a7)
000684|moveq|#$76, d0
000686|move.w|d0, -(a7)
000688|jsr|$477a.l
00068E|addq.w|#$6, a7
000690|bra.w|$7b6
000694|move.w|$a(a5), -(a7)
000698|jsr|$184c.l
00069E|addq.w|#$2, a7
0006A0|bra.w|$7b6
0006A4|move.w|$8(a5), -(a7)
0006A8|jsr|$4286.l
0006AE|addq.w|#$2, a7
0006B0|clr.w|-(a7)
0006B2|jsr|$4286.l
0006B8|bra.b|$69e
0006BA|move.w|$8(a5), -(a7)
0006BE|jsr|$4286.l
0006C4|addq.w|#$2, a7
0006C6|move.w|$a(a5), -(a7)
0006CA|jsr|$42ee.l
0006D0|bra.b|$69e
0006D2|move.w|$1c(a5), d7
0006D6|cmpi.b|#$2, $16(a5)
0006DC|bne.b|$748
0006DE|movea.l|(a5), a4
0006E0|move.l|a4, d0
0006E2|beq.b|$6fa
0006E4|cmpa.l|#$7e52, a4
0006EA|beq.b|$6fa
0006EC|cmpi.w|#$2, $8(a4)
0006F2|bne.b|$6fa
0006F4|move.w|$a(a4), d5
0006F8|bra.b|$704
0006FA|jsr|$4376.l
000700|move.w|d0, d5
000702|addq.w|#$1, d4
000704|cmpi.w|#$61, d7
000708|beq.b|$720
00070A|move.w|d5, -(a7)
00070C|move.w|#$4039, -(a7)
000710|move.w|d7, d0
000712|addi.w|#$23, d0
000716|move.w|d0, -(a7)
000718|jsr|$477a.l
00071E|addq.w|#$6, a7
000720|move.w|$a(a5), -(a7)
000724|move.w|#$4039, -(a7)
000728|moveq|#$62, d0
00072A|move.w|d0, -(a7)
00072C|jsr|$477a.l
000732|addq.w|#$6, a7
000734|tst.w|d4
000736|beq.b|$7b6
000738|moveq|#$2, d0
00073A|move.w|d0, -(a7)
00073C|jsr|$4286.l
000742|addq.w|#$2, a7
000744|move.w|d5, -(a7)
000746|bra.b|$6ca
000748|tst.b|$16(a5)
00074C|beq.b|$75c
00074E|move.w|$a(a5), -(a7)
000752|move.w|#$4039, -(a7)
000756|move.w|d7, -(a7)
000758|bra.w|$688
00075C|move.w|$a(a5), -(a7)
000760|move.w|#$4039, -(a7)
000764|move.w|d7, d0
000766|addi.w|#$23, d0
00076A|bra.w|$686
00076E|moveq|#$c, d0
000770|move.w|d0, -(a7)
000772|jsr|$4286.l
000778|addq.w|#$2, a7
00077A|move.w|$a(a5), -(a7)
00077E|jsr|$4286.l
000784|addq.w|#$2, a7
000786|clr.w|d6
000788|move.b|$16(a5), d1
00078C|ext.w|d1
00078E|move.w|d6, d0
000790|cmp.w|d1, d0
000792|bge.b|$7b6
000794|move.w|d6, d0
000796|muls.w|#$a, d0
00079A|add.l|a5, d0
00079C|move.l|d0, -(a7)
00079E|move.w|#$1e, d0
0007A2|ext.l|d0
0007A4|add.l|d0, (a7)
0007A6|move.l|(a7)+, d0
0007A8|move.l|d0, -(a7)
0007AA|jsr|$3ba.l
0007B0|addq.w|#$4, a7
0007B2|addq.w|#$1, d6
0007B4|bra.b|$788
0007B6|movem.l|-$18(a6), d4-d7/a4-a5
0007BC|unlk|a6
0007BE|rts|
0007C0|link.w|a6, #$fffc
0007C4|movem.l|d7, (a7)
0007C8|move.w|$8(a6), d7
0007CC|cmpi.w|#$57, d7
0007D0|blt.b|$7d8
0007D2|cmpi.w|#$60, d7
0007D6|ble.b|$7e6
0007D8|move.l|#$7592, -(a7)
0007DE|jsr|$4570.l
0007E4|addq.w|#$4, a7
0007E6|move.w|d7, d0
0007E8|subi.w|#$57, d0
0007EC|ext.l|d0
0007EE|lsl.l|#$1, d0
0007F0|movea.l|d0, a0
0007F2|adda.l|#$757e, a0
0007F8|move.w|(a0), d0
0007FA|movem.l|-$4(a6), d7
000800|unlk|a6
000802|rts|
000804|link.w|a6, #$ffe8
000808|movem.l|d7/a3-a5, (a7)
00080C|movea.l|#$7e52, a3
000812|movea.l|$7e52.l, a4
000818|cmpa.l|#$7e52, a4
00081E|beq.b|$896
000820|cmpi.w|#$17, $8(a4)
000826|beq.b|$82c
000828|movea.l|(a4), a4
00082A|bra.b|$818
00082C|move.l|a4, -$8(a6)
000830|movea.l|(a4), a4
000832|cmpi.w|#$17, $8(a4)
000838|bne.b|$830
00083A|move.l|-$8(a6), d0
00083E|cmp.l|$7e52.l, d0
000844|beq.b|$828
000846|move.l|a4, -$4(a6)
00084A|movea.l|-$8(a6), a0
00084E|move.l|$4(a0), d0
000852|movea.l|d0, a4
000854|movea.l|-$8(a6), a0
000858|movea.l|$4(a0), a1
00085C|movea.l|-$4(a6), a0
000860|move.l|(a0), d0
000862|move.l|d0, (a1)
000864|movea.l|-$4(a6), a0
000868|movea.l|(a0), a1
00086A|movea.l|-$8(a6), a0
00086E|move.l|$4(a0), d0
000872|move.l|d0, $4(a1)
000876|movea.l|(a3), a0
000878|move.l|-$4(a6), $4(a0)
00087E|movea.l|-$8(a6), a0
000882|move.l|a3, $4(a0)
000886|movea.l|-$4(a6), a0
00088A|move.l|(a3), (a0)
00088C|move.l|-$8(a6), (a3)
000890|movea.l|-$4(a6), a3
000894|bra.b|$828
000896|move.w|$7d4a.l, d7
00089C|movea.l|$7e52.l, a4
0008A2|cmpa.l|#$7e52, a4
0008A8|beq.b|$8fa
0008AA|cmpi.w|#$17, $8(a4)
0008B0|beq.b|$8b6
0008B2|movea.l|(a4), a4
0008B4|bra.b|$8a2
0008B6|movea.l|(a4), a5
0008B8|move.l|a5, d0
0008BA|cmpi.l|#$7e52, d0
0008C0|beq.b|$8de
0008C2|cmpi.w|#$17, $8(a5)
0008C8|bne.b|$8de
0008CA|move.l|(a4), -(a7)
0008CC|move.l|a4, -(a7)
0008CE|jsr|$904.l
0008D4|addq.w|#$8, a7
0008D6|movea.l|d0, a0
0008D8|move.l|(a0), d0
0008DA|movea.l|d0, a4
0008DC|bra.b|$8b6
0008DE|cmp.w|$a(a4), d7
0008E2|bne.b|$8f4
0008E4|move.l|(a4), -(a7)
0008E6|move.l|a4, -(a7)
0008E8|jsr|$904.l
0008EE|addq.w|#$8, a7
0008F0|movea.l|d0, a4
0008F2|bra.b|$8b2
0008F4|move.w|$a(a4), d7
0008F8|bra.b|$8b2
0008FA|movem.l|-$18(a6), d7/a3-a5
000900|unlk|a6
000902|rts|
000904|link.w|a6, #$fff4
000908|movem.l|a3-a5, (a7)
00090C|movea.l|$8(a6), a5
000910|move.l|$c(a6), -(a7)
000914|move.l|a5, -(a7)
000916|jsr|$3510.l
00091C|addq.w|#$8, a7
00091E|cmpi.w|#$b, $8(a5)
000924|beq.b|$92e
000926|cmpi.w|#$9, $8(a5)
00092C|bne.b|$940
00092E|movea.l|$18(a5), a3
000932|move.l|a3, d0
000934|beq.b|$940
000936|move.l|a3, -(a7)
000938|jsr|$962.l
00093E|addq.w|#$4, a7
000940|movea.l|$4(a5), a4
000944|movea.l|(a5), a3
000946|move.l|a3, (a4)
000948|move.l|a4, $4(a3)
00094C|move.l|a5, -(a7)
00094E|jsr|$4a08.l
000954|addq.w|#$4, a7
000956|move.l|a4, d0
000958|movem.l|-$c(a6), a3-a5
00095E|unlk|a6
000960|rts|
000962|link.w|a6, #$fffc
000966|movem.l|a5, (a7)
00096A|movea.l|$8(a6), a5
00096E|cmpi.w|#$2, $8(a5)
000974|beq.b|$984
000976|move.l|#$759a, -(a7)
00097C|jsr|$46da.l
000982|addq.w|#$4, a7
000984|subq.w|#$1, $14(a5)
000988|bne.b|$996
00098A|move.l|(a5), -(a7)
00098C|move.l|a5, -(a7)
00098E|jsr|$904.l
000994|addq.w|#$8, a7
000996|movem.l|-$4(a6), a5
00099C|unlk|a6
00099E|rts|
0009A0|link.w|a6, #$ffec
0009A4|movem.l|d6-d7/a3-a5, (a7)
0009A8|clr.w|d6
0009AA|cmpi.w|#$40, d6
0009AE|bge.b|$9c4
0009B0|move.w|d6, d0
0009B2|ext.l|d0
0009B4|lsl.l|#$2, d0
0009B6|movea.l|d0, a0
0009B8|adda.l|#$7b3a, a0
0009BE|clr.l|(a0)
0009C0|addq.w|#$1, d6
0009C2|bra.b|$9aa
0009C4|move.w|$7d4a.l, d7
0009CA|movea.l|$7e52.l, a4
0009D0|cmpa.l|#$7e52, a4
0009D6|beq.b|$a40
0009D8|cmpi.w|#$17, $8(a4)
0009DE|bne.b|$9e6
0009E0|move.w|$a(a4), d7
0009E4|bra.b|$a3c
0009E6|cmpi.w|#$2, $8(a4)
0009EC|bne.b|$a3c
0009EE|clr.w|$14(a4)
0009F2|tst.w|d7
0009F4|bne.b|$a22
0009F6|movea.l|(a4), a5
0009F8|move.l|a5, d0
0009FA|cmpi.l|#$7e52, d0
000A00|beq.b|$a26
000A02|cmpi.w|#$9, $8(a5)
000A08|beq.b|$a22
000A0A|cmpi.w|#$c, $8(a5)
000A10|bne.b|$a26
000A12|cmpi.w|#$73, $a(a5)
000A18|blt.b|$a26
000A1A|cmpi.w|#$77, $a(a5)
000A20|bgt.b|$a26
000A22|addq.w|#$1, $14(a4)
000A26|move.w|$a(a4), d0
000A2A|andi.w|#$3f, d0
000A2E|ext.l|d0
000A30|lsl.l|#$2, d0
000A32|movea.l|d0, a0
000A34|adda.l|#$7b3a, a0
000A3A|move.l|a4, (a0)
000A3C|movea.l|(a4), a4
000A3E|bra.b|$9d0
000A40|movea.l|$7e52.l, a4
000A46|cmpa.l|#$7e52, a4
000A4C|beq.b|$a9c
000A4E|cmpi.w|#$b, $8(a4)
000A54|beq.b|$a62
000A56|cmpi.w|#$9, $8(a4)
000A5C|beq.b|$a62
000A5E|movea.l|(a4), a4
000A60|bra.b|$a46
000A62|move.w|$a(a4), -(a7)
000A66|jsr|$adc.l
000A6C|addq.w|#$2, a7
000A6E|movea.l|d0, a3
000A70|move.l|a3, d0
000A72|beq.b|$a96
000A74|movea.l|(a3), a5
000A76|move.l|a5, d0
000A78|cmpi.l|#$7e52, d0
000A7E|beq.b|$a8c
000A80|cmpi.w|#$2, $8(a5)
000A86|bne.b|$a8c
000A88|movea.l|a5, a3
000A8A|bra.b|$a74
000A8C|move.w|$a(a3), $a(a4)
000A92|addq.w|#$1, $14(a3)
000A96|move.l|a3, $18(a4)
000A9A|bra.b|$a5e
000A9C|movea.l|$7e52.l, a4
000AA2|cmpa.l|#$7e52, a4
000AA8|beq.b|$ad2
000AAA|cmpi.w|#$2, $8(a4)
000AB0|bne.b|$ab8
000AB2|tst.w|$14(a4)
000AB6|beq.b|$abc
000AB8|movea.l|(a4), a4
000ABA|bra.b|$aa2
000ABC|move.l|(a4), -(a7)
000ABE|move.l|a4, -(a7)
000AC0|jsr|$904.l
000AC6|addq.w|#$8, a7
000AC8|movea.l|d0, a4
000ACA|addq.w|#$1, $7e70.l
000AD0|bra.b|$ab8
000AD2|movem.l|-$14(a6), d6-d7/a3-a5
000AD8|unlk|a6
000ADA|rts|
000ADC|link.w|a6, #$fff8
000AE0|movem.l|d7/a5, (a7)
000AE4|move.w|$8(a6), d7
000AE8|move.w|d7, d0
000AEA|andi.w|#$3f, d0
000AEE|ext.l|d0
000AF0|lsl.l|#$2, d0
000AF2|movea.l|d0, a0
000AF4|adda.l|#$7b3a, a0
000AFA|move.l|(a0), d1
000AFC|movea.l|d1, a5
000AFE|move.l|a5, d0
000B00|beq.b|$b0c
000B02|cmp.w|$a(a5), d7
000B06|bne.b|$b0c
000B08|move.l|a5, d0
000B0A|bra.b|$b2e
000B0C|movea.l|$7e52.l, a5
000B12|cmpa.l|#$7e52, a5
000B18|beq.b|$b2c
000B1A|cmpi.w|#$2, $8(a5)
000B20|bne.b|$b28
000B22|cmp.w|$a(a5), d7
000B26|beq.b|$b08
000B28|movea.l|(a5), a5
000B2A|bra.b|$b12
000B2C|clr.l|d0
000B2E|movem.l|-$8(a6), d7/a5
000B34|unlk|a6
000B36|rts|
000B38|link.w|a6, #$fff4
000B3C|movem.l|d7/a4-a5, (a7)
000B40|movea.l|$7e52.l, a4
000B46|cmpa.l|#$7e52, a4
000B4C|beq.w|$be4
000B50|move.w|$8(a4), d7
000B54|cmpi.w|#$9, d7
000B58|bne.b|$b92
000B5A|movea.l|(a4), a5
000B5C|move.l|a5, d0
000B5E|cmpi.l|#$7e52, d0
000B64|beq.b|$ba4
000B66|cmpi.w|#$9, $8(a5)
000B6C|beq.b|$b8e
000B6E|cmpi.w|#$c, $8(a5)
000B74|bne.b|$ba4
000B76|move.w|$a(a5), d1
000B7A|muls.w|#$6, d1
000B7E|movea.l|d1, a0
000B80|adda.l|#$7266, a0
000B86|move.w|(a0), d0
000B88|cmpi.w|#$15, d0
000B8C|bne.b|$ba4
000B8E|movea.l|a5, a4
000B90|bra.b|$b5a
000B92|cmpi.w|#$b, d7
000B96|bne.b|$ba0
000B98|cmpi.w|#$61, $1c(a4)
000B9E|beq.b|$ba4
000BA0|movea.l|(a4), a4
000BA2|bra.b|$b46
000BA4|movea.l|(a4), a5
000BA6|cmpa.l|#$7e52, a5
000BAC|beq.b|$ba0
000BAE|move.w|$8(a5), d7
000BB2|cmpi.w|#$2, d7
000BB6|beq.b|$ba0
000BB8|cmpi.w|#$8, d7
000BBC|beq.b|$ba0
000BBE|cmpi.w|#$17, d7
000BC2|beq.b|$ba0
000BC4|move.l|(a5), -(a7)
000BC6|move.l|a5, -(a7)
000BC8|jsr|$904.l
000BCE|addq.w|#$8, a7
000BD0|movea.l|d0, a0
000BD2|move.l|(a0), d0
000BD4|movea.l|d0, a5
000BD6|addq.w|#$1, $7e72.l
000BDC|addq.w|#$1, $7d4c.l
000BE2|bra.b|$ba6
000BE4|movem.l|-$c(a6), d7/a4-a5
000BEA|unlk|a6
000BEC|rts|
000BEE|link.w|a6, #$ffea
000BF2|movem.l|a3-a5, (a7)
000BF6|movea.l|$7e52.l, a5
000BFC|cmpa.l|#$7e52, a5
000C02|beq.w|$ecc
000C06|move.w|$8(a5), -$a(a6)
000C0C|cmpi.w|#$b, -$a(a6)
000C12|beq.b|$c1c
000C14|cmpi.w|#$9, -$a(a6)
000C1A|bne.b|$c98
000C1C|movea.l|$18(a5), a4
000C20|move.l|a4, d0
000C22|beq.b|$c98
000C24|movea.l|a4, a3
000C26|cmpi.w|#$2, $8(a3)
000C2C|bne.b|$c32
000C2E|movea.l|(a3), a3
000C30|bra.b|$c26
000C32|cmpi.w|#$b, $8(a3)
000C38|bne.b|$c66
000C3A|cmpi.w|#$61, $1c(a3)
000C40|bne.b|$c66
000C42|move.l|$18(a3), -$4(a6)
000C48|tst.l|-$4(a6)
000C4C|beq.b|$c66
000C4E|move.l|-$4(a6), d0
000C52|cmp.l|a4, d0
000C54|beq.b|$c66
000C56|move.l|-$4(a6), d0
000C5A|cmp.l|$4(a3), d0
000C5E|beq.b|$c66
000C60|movea.l|-$4(a6), a3
000C64|bra.b|$c26
000C66|movea.l|$4(a3), a3
000C6A|cmpa.l|a3, a4
000C6C|beq.b|$c98
000C6E|move.l|a4, -(a7)
000C70|jsr|$962.l
000C76|addq.w|#$4, a7
000C78|move.l|a3, -(a7)
000C7A|jsr|$f06.l
000C80|addq.w|#$4, a7
000C82|move.w|$a(a3), $a(a5)
000C88|move.l|a3, $18(a5)
000C8C|addq.w|#$1, $7e74.l
000C92|addq.w|#$1, $7d4c.l
000C98|cmpi.w|#$b, -$a(a6)
000C9E|bne.b|$cf8
000CA0|cmpi.w|#$61, $1c(a5)
000CA6|beq.b|$cf8
000CA8|movea.l|(a5), a4
000CAA|cmpi.w|#$b, $8(a4)
000CB0|bne.b|$cf8
000CB2|cmpi.w|#$61, $1c(a4)
000CB8|bne.b|$cf8
000CBA|movea.l|(a4), a3
000CBC|cmpi.w|#$2, $8(a3)
000CC2|bne.b|$cf8
000CC4|move.l|$18(a5), d0
000CC8|cmp.l|a3, d0
000CCA|bne.b|$cf8
000CCC|move.w|$1c(a5), -(a7)
000CD0|jsr|$7c0.l
000CD6|addq.w|#$2, a7
000CD8|move.w|d0, $1c(a4)
000CDC|move.l|a4, -(a7)
000CDE|move.l|a5, -(a7)
000CE0|jsr|$904.l
000CE6|addq.w|#$8, a7
000CE8|addq.w|#$1, $7e78.l
000CEE|addq.w|#$1, $7d4c.l
000CF4|bra.w|$bf6
000CF8|cmpi.w|#$b, -$a(a6)
000CFE|bne.b|$d1c
000D00|move.l|$18(a5), d0
000D04|cmp.l|(a5), d0
000D06|bne.b|$d1c
000D08|move.l|(a5), -(a7)
000D0A|move.l|a5, -(a7)
000D0C|jsr|$904.l
000D12|addq.w|#$8, a7
000D14|addq.w|#$1, $7e7a.l
000D1A|bra.b|$cee
000D1C|cmpi.w|#$b, -$a(a6)
000D22|bne.w|$e0c
000D26|cmpi.w|#$61, $1c(a5)
000D2C|bne.w|$e0c
000D30|movea.l|(a5), a4
000D32|cmpa.l|#$7e52, a4
000D38|beq.w|$e0c
000D3C|cmpi.w|#$2, $8(a4)
000D42|bne.w|$e0c
000D46|suba.l|a3, a3
000D48|move.l|(a4), -$4(a6)
000D4C|cmpi.l|#$7e52, -$4(a6)
000D54|beq.w|$e0c
000D58|movea.l|-$4(a6), a0
000D5C|move.w|$8(a0), d0
000D60|cmpi.w|#$2, d0
000D64|bne.b|$d78
000D66|move.l|$18(a5), d0
000D6A|cmp.l|-$4(a6), d0
000D6E|bne.b|$d78
000D70|movea.l|-$4(a6), a3
000D74|bra.w|$dfe
000D78|move.l|a3, d0
000D7A|beq.w|$dfe
000D7E|movea.l|-$4(a6), a0
000D82|move.w|$8(a0), d0
000D86|cmpi.w|#$b, d0
000D8A|bne.b|$dfe
000D8C|movea.l|-$4(a6), a0
000D90|move.w|$1c(a0), d0
000D94|cmpi.w|#$61, d0
000D98|bne.b|$dfe
000D9A|movea.l|-$4(a6), a0
000D9E|move.l|$18(a0), d0
000DA2|cmp.l|a4, d0
000DA4|bne.b|$dfe
000DA6|move.l|$4(a3), -$8(a6)
000DAC|movea.l|$4(a5), a0
000DB0|move.l|a3, (a0)
000DB2|movea.l|-$4(a6), a1
000DB6|movea.l|$4(a1), a0
000DBA|move.l|a4, (a0)
000DBC|movea.l|-$8(a6), a0
000DC0|move.l|a5, (a0)
000DC2|move.l|-$4(a6), (a5)
000DC6|move.l|$4(a5), $4(a3)
000DCC|movea.l|-$4(a6), a0
000DD0|move.l|$4(a0), d0
000DD4|move.l|d0, $4(a4)
000DD8|move.l|-$8(a6), $4(a5)
000DDE|movea.l|-$4(a6), a0
000DE2|move.l|a5, $4(a0)
000DE6|move.l|a4, -(a7)
000DE8|move.l|-$4(a6), -(a7)
000DEC|jsr|$904.l
000DF2|addq.w|#$8, a7
000DF4|addq.w|#$1, $7e76.l
000DFA|bra.w|$cee
000DFE|movea.l|-$4(a6), a0
000E02|move.l|(a0), d0
000E04|move.l|d0, -$4(a6)
000E08|bra.w|$d4c
000E0C|cmpi.w|#$b, -$a(a6)
000E12|bne.w|$ec6
000E16|cmpi.w|#$61, $1c(a5)
000E1C|bne.w|$ec6
000E20|move.l|$18(a5), -(a7)
000E24|move.l|a5, -(a7)
000E26|jsr|$ed6.l
000E2C|addq.w|#$8, a7
000E2E|tst.w|d0
000E30|beq.w|$ec6
000E34|movea.l|$18(a5), a4
000E38|movea.l|$4(a4), a3
000E3C|cmpi.w|#$b, $8(a3)
000E42|bne.w|$ec6
000E46|cmpi.w|#$61, $1c(a3)
000E4C|bne.b|$ec6
000E4E|move.l|$18(a3), -(a7)
000E52|move.l|a4, -(a7)
000E54|jsr|$ed6.l
000E5A|addq.w|#$8, a7
000E5C|tst.w|d0
000E5E|beq.b|$ec6
000E60|move.l|$18(a3), -$4(a6)
000E66|movea.l|$4(a5), a0
000E6A|move.l|a4, (a0)
000E6C|movea.l|-$4(a6), a1
000E70|movea.l|$4(a1), a0
000E74|move.l|a5, (a0)
000E76|move.l|-$4(a6), (a3)
000E7A|move.l|$4(a5), $4(a4)
000E80|movea.l|-$4(a6), a0
000E84|move.l|$4(a0), d0
000E88|move.l|d0, $4(a5)
000E8C|movea.l|-$4(a6), a0
000E90|move.l|a3, $4(a0)
000E94|move.l|-$4(a6), $18(a5)
000E9A|movea.l|-$4(a6), a0
000E9E|move.w|$a(a0), d0
000EA2|move.w|d0, $a(a5)
000EA6|move.l|-$4(a6), -(a7)
000EAA|jsr|$f06.l
000EB0|addq.w|#$4, a7
000EB2|move.l|a4, -(a7)
000EB4|jsr|$962.l
000EBA|addq.w|#$4, a7
000EBC|move.l|-$4(a6), -(a7)
000EC0|move.l|a3, -(a7)
000EC2|bra.w|$dec
000EC6|movea.l|(a5), a5
000EC8|bra.w|$bfc
000ECC|movem.l|-$16(a6), a3-a5
000ED2|unlk|a6
000ED4|rts|
000ED6|link.w|a6, #$fff8
000EDA|movem.l|a4-a5, (a7)
000EDE|movea.l|$8(a6), a5
000EE2|movea.l|$c(a6), a4
000EE6|movea.l|(a5), a5
000EE8|move.l|a5, d0
000EEA|cmpi.l|#$7e52, d0
000EF0|beq.b|$efa
000EF2|cmpa.l|a4, a5
000EF4|bne.b|$ee6
000EF6|moveq|#$1, d0
000EF8|bra.b|$efc
000EFA|clr.w|d0
000EFC|movem.l|-$8(a6), a4-a5
000F02|unlk|a6
000F04|rts|
000F06|link.w|a6, #$fffc
000F0A|movem.l|a5, (a7)
000F0E|movea.l|$8(a6), a5
000F12|cmpi.w|#$2, $8(a5)
000F18|beq.b|$f28
000F1A|move.l|#$75b3, -(a7)
000F20|jsr|$46da.l
000F26|addq.w|#$4, a7
000F28|addq.w|#$1, $14(a5)
000F2C|movem.l|-$4(a6), a5
000F32|unlk|a6
000F34|rts|
000F36|link.w|a6, #$fff4
000F3A|movem.l|a3-a5, (a7)
000F3E|movea.l|$8(a6), a5
000F42|cmpi.w|#$2, $8(a5)
000F48|bne.b|$f58
000F4A|move.l|a5, -(a7)
000F4C|jsr|$f06.l
000F52|addq.w|#$4, a7
000F54|move.l|a5, d0
000F56|bra.b|$f96
000F58|moveq|#$1e, d0
000F5A|move.w|d0, -(a7)
000F5C|jsr|$49f0.l
000F62|addq.w|#$2, a7
000F64|movea.l|d0, a4
000F66|move.l|a4, d0
000F68|beq.b|$f94
000F6A|moveq|#$2, d0
000F6C|move.w|d0, $8(a4)
000F70|jsr|$4376.l
000F76|move.w|d0, $a(a4)
000F7A|clr.l|$c(a4)
000F7E|moveq|#$1, d0
000F80|move.w|d0, $14(a4)
000F84|movea.l|$4(a5), a3
000F88|move.l|a4, (a3)
000F8A|move.l|a5, (a4)
000F8C|move.l|a4, $4(a5)
000F90|move.l|a3, $4(a4)
000F94|move.l|a4, d0
000F96|movem.l|-$c(a6), a3-a5
000F9C|unlk|a6
000F9E|rts|
000FA0|link.w|a6, #$fff8
000FA4|movem.l|a4-a5, (a7)
000FA8|movea.l|$7e52.l, a5
000FAE|cmpa.l|#$7e52, a5
000FB4|beq.b|$fea
000FB6|cmpi.w|#$b, $8(a5)
000FBC|bne.b|$fce
000FBE|cmpi.w|#$61, $1c(a5)
000FC4|bne.b|$fce
000FC6|movea.l|$18(a5), a4
000FCA|move.l|a4, d0
000FCC|bne.b|$fd2
000FCE|movea.l|(a5), a5
000FD0|bra.b|$fae
000FD2|move.l|#$7e7c, -(a7)
000FD8|move.l|a5, -(a7)
000FDA|move.l|a4, -(a7)
000FDC|jsr|$1104.l
000FE2|lea.l|$c(a7), a7
000FE6|tst.w|d0
000FE8|bne.b|$fce
000FEA|movem.l|-$8(a6), a4-a5
000FF0|unlk|a6
000FF2|rts|
000FF4|link.w|a6, #$fff4
000FF8|movem.l|d7/a4-a5, (a7)
000FFC|movea.l|$8(a6), a5
001000|movea.l|$c(a6), a4
001004|move.w|$8(a5), d0
001008|move.w|d0, d7
00100A|cmp.w|$8(a4), d0
00100E|beq.b|$1014
001010|clr.w|d0
001012|bra.b|$1078
001014|cmpi.w|#$b, d7
001018|beq.b|$1020
00101A|cmpi.w|#$9, d7
00101E|bne.b|$103e
001020|move.w|$a(a5), d0
001024|cmp.w|$a(a4), d0
001028|bne.b|$1010
00102A|cmpi.w|#$b, d7
00102E|bne.b|$103a
001030|move.w|$1c(a5), d0
001034|cmp.w|$1c(a4), d0
001038|bne.b|$1010
00103A|moveq|#$1, d0
00103C|bra.b|$1078
00103E|cmpi.w|#$c, d7
001042|beq.b|$1052
001044|move.l|#$75cc, -(a7)
00104A|jsr|$46da.l
001050|addq.w|#$4, a7
001052|move.w|$a(a5), d0
001056|cmp.w|$a(a4), d0
00105A|bne.b|$1010
00105C|move.b|$16(a4), d1
001060|ext.w|d1
001062|move.b|$16(a5), d0
001066|ext.w|d0
001068|cmp.w|d1, d0
00106A|bne.b|$1010
00106C|move.l|a4, -(a7)
00106E|move.l|a5, -(a7)
001070|jsr|$444.l
001076|addq.w|#$8, a7
001078|movem.l|-$c(a6), d7/a4-a5
00107E|unlk|a6
001080|rts|
001082|link.w|a6, #$fff4
001086|movem.l|a3-a5, (a7)
00108A|movea.l|$7e52.l, a4
001090|cmpa.l|#$7e52, a4
001096|beq.b|$10fa
001098|cmpi.w|#$b, $8(a4)
00109E|bne.b|$10a8
0010A0|cmpi.w|#$61, $1c(a4)
0010A6|beq.b|$10ac
0010A8|movea.l|(a4), a4
0010AA|bra.b|$1090
0010AC|movea.l|$18(a4), a5
0010B0|move.l|a5, d0
0010B2|beq.b|$10a8
0010B4|cmpi.w|#$2, $8(a5)
0010BA|bne.b|$10a8
0010BC|movea.l|(a4), a3
0010BE|cmpa.l|#$7e52, a3
0010C4|beq.b|$10a8
0010C6|cmpi.w|#$b, $8(a3)
0010CC|bne.b|$10f6
0010CE|cmpi.w|#$61, $1c(a3)
0010D4|bne.b|$10f6
0010D6|move.l|$18(a3), d0
0010DA|cmp.l|a5, d0
0010DC|bne.b|$10f6
0010DE|move.l|#$7e7e, -(a7)
0010E4|move.l|a3, -(a7)
0010E6|move.l|a4, -(a7)
0010E8|jsr|$1104.l
0010EE|lea.l|$c(a7), a7
0010F2|tst.w|d0
0010F4|beq.b|$10fa
0010F6|movea.l|(a3), a3
0010F8|bra.b|$10be
0010FA|movem.l|-$c(a6), a3-a5
001100|unlk|a6
001102|rts|
001104|link.w|a6, #$fff8
001108|movem.l|a4-a5, (a7)
00110C|movea.l|$8(a6), a5
001110|movea.l|$c(a6), a4
001114|movea.l|$4(a5), a5
001118|cmpa.l|#$7e52, a5
00111E|beq.w|$11d8
001122|cmpi.w|#$2, $8(a5)
001128|beq.w|$11d8
00112C|cmpi.w|#$9, $8(a5)
001132|beq.w|$11d8
001136|movea.l|$4(a4), a4
00113A|cmpa.l|#$7e52, a4
001140|beq.w|$11d8
001144|cmpi.w|#$2, $8(a4)
00114A|beq.w|$11d8
00114E|cmpi.w|#$9, $8(a4)
001154|beq.w|$11d8
001158|move.l|a4, -(a7)
00115A|move.l|a5, -(a7)
00115C|jsr|$ff4.l
001162|addq.w|#$8, a7
001164|tst.w|d0
001166|beq.b|$11d8
001168|move.l|a5, -(a7)
00116A|jsr|$f36.l
001170|addq.w|#$4, a7
001172|movea.l|d0, a5
001174|move.l|a5, d0
001176|bne.b|$117c
001178|clr.w|d0
00117A|bra.b|$11da
00117C|move.l|(a5), -(a7)
00117E|move.l|a4, -(a7)
001180|jsr|$3510.l
001186|addq.w|#$8, a7
001188|cmpi.w|#$b, $8(a4)
00118E|beq.b|$1198
001190|cmpi.w|#$9, $8(a4)
001196|bne.b|$11aa
001198|tst.l|$18(a4)
00119C|beq.b|$11aa
00119E|move.l|$18(a4), -(a7)
0011A2|jsr|$962.l
0011A8|addq.w|#$4, a7
0011AA|moveq|#$b, d0
0011AC|move.w|d0, $8(a4)
0011B0|move.w|$a(a5), $a(a4)
0011B6|clr.l|$c(a4)
0011BA|move.l|a5, $18(a4)
0011BE|moveq|#$61, d0
0011C0|move.w|d0, $1c(a4)
0011C4|clr.b|$16(a4)
0011C8|movea.l|$10(a6), a0
0011CC|addq.w|#$1, (a0)
0011CE|addq.w|#$1, $7d4c.l
0011D4|bra.w|$1114
0011D8|moveq|#$1, d0
0011DA|movem.l|-$8(a6), a4-a5
0011E0|unlk|a6
0011E2|rts|
0011E4|link.w|a6, #$0
0011E8|move.l|#$75d0, $7892.l
0011F2|cmpi.w|#$4, $8(a6)
0011F8|bge.b|$1200
0011FA|jsr|$13b6.l
001200|movea.l|$a(a6), a0
001204|move.l|$4(a0), -(a7)
001208|jsr|$4714.l
00120E|addq.w|#$4, a7
001210|move.l|#$75d4, -(a7)
001216|movea.l|$a(a6), a0
00121A|move.l|$8(a0), -(a7)
00121E|jsr|$51e0.l
001224|addq.w|#$8, a7
001226|move.l|d0, $7c3a.l
00122C|bne.b|$1258
00122E|movea.l|$a(a6), a0
001232|move.l|$8(a0), -(a7)
001236|move.l|#$75d7, -(a7)
00123C|move.l|#$79a6, -(a7)
001242|jsr|$4b04.l
001248|lea.l|$c(a7), a7
00124C|moveq|#$1, d0
00124E|move.w|d0, -(a7)
001250|jsr|$5bc0.l
001256|addq.w|#$2, a7
001258|move.b|$7d46.l, d0
00125E|ext.w|d0
001260|andi.w|#$2, d0
001264|beq.b|$128e
001266|move.l|#$75e9, -(a7)
00126C|movea.l|$a(a6), a0
001270|move.l|$c(a0), -(a7)
001274|jsr|$51e0.l
00127A|addq.w|#$8, a7
00127C|move.l|d0, $7c3e.l
001282|bne.b|$12ca
001284|movea.l|$a(a6), a0
001288|move.l|$c(a0), -(a7)
00128C|bra.b|$12c2
00128E|cmpi.w|#$5, $8(a6)
001294|bge.b|$129c
001296|jsr|$13b6.l
00129C|move.l|#$75ec, -(a7)
0012A2|movea.l|$a(a6), a0
0012A6|move.l|$10(a0), -(a7)
0012AA|jsr|$51e0.l
0012B0|addq.w|#$8, a7
0012B2|move.l|d0, $7c3e.l
0012B8|bne.b|$12ca
0012BA|movea.l|$a(a6), a0
0012BE|move.l|$10(a0), -(a7)
0012C2|jsr|$13de.l
0012C8|addq.w|#$4, a7
0012CA|move.w|#$4e20, $81d8.l
0012D2|moveq|#$ff, d0
0012D4|move.w|d0, $7d4a.l
0012DA|jsr|$38ce.l
0012E0|jsr|$154c.l
0012E6|jsr|$38ea.l
0012EC|move.b|$7d46.l, d0
0012F2|ext.w|d0
0012F4|andi.w|#$2, d0
0012F8|bne.w|$1380
0012FC|move.l|$7c3a.l, -(a7)
001302|jsr|$57be.l
001308|addq.w|#$4, a7
00130A|move.l|$7c3e.l, -(a7)
001310|jsr|$57be.l
001316|addq.w|#$4, a7
001318|move.l|#$75ef, -(a7)
00131E|movea.l|$a(a6), a0
001322|move.l|$10(a0), -(a7)
001326|jsr|$51e0.l
00132C|addq.w|#$8, a7
00132E|move.l|d0, $7c3a.l
001334|bne.b|$134c
001336|movea.l|$a(a6), a0
00133A|move.l|$10(a0), -(a7)
00133E|move.l|#$75f2, -(a7)
001344|jsr|$4570.l
00134A|addq.w|#$8, a7
00134C|move.l|#$7604, -(a7)
001352|movea.l|$a(a6), a0
001356|move.l|$c(a0), -(a7)
00135A|jsr|$51e0.l
001360|addq.w|#$8, a7
001362|move.l|d0, $7c3e.l
001368|bne.b|$137a
00136A|movea.l|$a(a6), a0
00136E|move.l|$c(a0), -(a7)
001372|jsr|$13de.l
001378|addq.w|#$4, a7
00137A|jsr|$390a.l
001380|move.b|$7d45.l, d0
001386|ext.w|d0
001388|andi.w|#$4, d0
00138C|beq.b|$1394
00138E|jsr|$140c.l
001394|tst.w|$7890.l
00139A|beq.b|$13a8
00139C|moveq|#$1, d0
00139E|move.w|d0, -(a7)
0013A0|jsr|$5bc0.l
0013A6|addq.w|#$2, a7
0013A8|clr.w|-(a7)
0013AA|jsr|$5bc0.l
0013B0|addq.w|#$2, a7
0013B2|unlk|a6
0013B4|rts|
0013B6|link.w|a6, #$0
0013BA|move.l|#$7607, -(a7)
0013C0|move.l|#$79a6, -(a7)
0013C6|jsr|$4b04.l
0013CC|addq.w|#$8, a7
0013CE|moveq|#$1, d0
0013D0|move.w|d0, -(a7)
0013D2|jsr|$5bc0.l
0013D8|addq.w|#$2, a7
0013DA|unlk|a6
0013DC|rts|
0013DE|link.w|a6, #$0
0013E2|move.l|$8(a6), -(a7)
0013E6|move.l|#$7629, -(a7)
0013EC|move.l|#$79a6, -(a7)
0013F2|jsr|$4b04.l
0013F8|lea.l|$c(a7), a7
0013FC|moveq|#$1, d0
0013FE|move.w|d0, -(a7)
001400|jsr|$5bc0.l
001406|addq.w|#$2, a7
001408|unlk|a6
00140A|rts|
00140C|link.w|a6, #$0
001410|move.l|#$763d, -(a7)
001416|move.w|$7e70.l, -(a7)
00141C|jsr|$14dc.l
001422|addq.w|#$6, a7
001424|move.l|#$764c, -(a7)
00142A|move.w|$7e72.l, -(a7)
001430|jsr|$14dc.l
001436|addq.w|#$6, a7
001438|move.l|#$7666, -(a7)
00143E|move.w|$7e74.l, -(a7)
001444|jsr|$14dc.l
00144A|addq.w|#$6, a7
00144C|move.l|#$7676, -(a7)
001452|move.w|$7e78.l, -(a7)
001458|jsr|$14dc.l
00145E|addq.w|#$6, a7
001460|move.l|#$7694, -(a7)
001466|move.w|$7e7a.l, -(a7)
00146C|jsr|$14dc.l
001472|addq.w|#$6, a7
001474|move.l|#$76ae, -(a7)
00147A|move.w|$7e76.l, -(a7)
001480|jsr|$14dc.l
001486|addq.w|#$6, a7
001488|move.l|#$76ba, -(a7)
00148E|move.w|$7e7c.l, -(a7)
001494|jsr|$14dc.l
00149A|addq.w|#$6, a7
00149C|move.l|#$76c6, -(a7)
0014A2|move.w|$7e7e.l, -(a7)
0014A8|jsr|$14dc.l
0014AE|addq.w|#$6, a7
0014B0|move.l|#$76d7, -(a7)
0014B6|move.w|$7e80.l, -(a7)
0014BC|jsr|$14dc.l
0014C2|addq.w|#$6, a7
0014C4|move.l|#$76ef, -(a7)
0014CA|move.w|$7e82.l, -(a7)
0014D0|jsr|$14dc.l
0014D6|addq.w|#$6, a7
0014D8|unlk|a6
0014DA|rts|
0014DC|link.w|a6, #$fff4
0014E0|movem.l|d6-d7/a5, (a7)
0014E4|move.w|$8(a6), d7
0014E8|movea.l|$a(a6), a5
0014EC|tst.w|d7
0014EE|beq.b|$1542
0014F0|move.w|d7, -(a7)
0014F2|move.l|#$7704, -(a7)
0014F8|jsr|$4aea.l
0014FE|addq.w|#$6, a7
001500|move.b|(a5)+, d0
001502|ext.w|d0
001504|move.w|d0, d6
001506|beq.b|$1530
001508|cmpi.w|#$23, d6
00150C|bne.b|$1526
00150E|cmpi.w|#$1, d7
001512|beq.b|$1500
001514|move.l|#$798c, -(a7)
00151A|moveq|#$73, d0
00151C|move.w|d0, -(a7)
00151E|jsr|$518a.l
001524|bra.b|$14fe
001526|move.l|#$798c, -(a7)
00152C|move.w|d6, -(a7)
00152E|bra.b|$151e
001530|move.l|#$798c, -(a7)
001536|moveq|#$a, d0
001538|move.w|d0, -(a7)
00153A|jsr|$518a.l
001540|addq.w|#$6, a7
001542|movem.l|-$c(a6), d6-d7/a5
001548|unlk|a6
00154A|rts|
00154C|link.w|a6, #$fff2
001550|movem.l|d7/a4-a5, (a7)
001554|jsr|$4270.l
00155A|move.w|d0, d7
00155C|addq.w|#$1, d0
00155E|cmpi.w|#$1c, d0
001562|bhi.w|$1830
001566|lsl.w|#$2, d0
001568|movea.w|d0, a0
00156A|adda.l|#$6f24, a0
001570|movea.l|(a0), a0
001572|jmp|(a0)
001574|bra.b|$1554
001576|jsr|$42c6.l
00157C|move.w|d0, $7cc2.l
001582|bra.b|$1554
001584|clr.w|-(a7)
001586|jsr|$31e2.l
00158C|addq.w|#$2, a7
00158E|bra.b|$1554
001590|moveq|#$40, d0
001592|move.w|d0, -(a7)
001594|move.l|#$7c42, -(a7)
00159A|jsr|$438a.l
0015A0|addq.w|#$6, a7
0015A2|bra.b|$1554
0015A4|moveq|#$40, d0
0015A6|move.w|d0, -(a7)
0015A8|move.l|#$7c82, -(a7)
0015AE|jsr|$438a.l
0015B4|addq.w|#$6, a7
0015B6|move.b|$7d46.l, d0
0015BC|ext.w|d0
0015BE|andi.w|#$2, d0
0015C2|beq.b|$1554
0015C4|move.w|d7, -(a7)
0015C6|jsr|$4286.l
0015CC|addq.w|#$2, a7
0015CE|move.l|#$7c82, -(a7)
0015D4|jsr|$43bc.l
0015DA|addq.w|#$4, a7
0015DC|bra.w|$1554
0015E0|move.w|#$80, -(a7)
0015E4|move.l|#$7cc4, -(a7)
0015EA|jsr|$438a.l
0015F0|addq.w|#$6, a7
0015F2|moveq|#$1, d0
0015F4|move.w|d0, -(a7)
0015F6|move.l|#$7cc4, -(a7)
0015FC|jsr|$110.l
001602|addq.w|#$6, a7
001604|movea.l|d0, a4
001606|move.w|$7d4a.l, d0
00160C|move.b|d0, $8(a4)
001610|move.l|$7d4e.l, $4(a4)
001618|cmpi.w|#$4, d7
00161C|bne.b|$1624
00161E|ori.b|#$1, $9(a4)
001624|move.b|$7d46.l, d0
00162A|ext.w|d0
00162C|andi.w|#$2, d0
001630|beq.w|$1554
001634|move.w|d7, -(a7)
001636|jsr|$4286.l
00163C|addq.w|#$2, a7
00163E|move.l|#$7cc4, -(a7)
001644|bra.b|$15d4
001646|move.w|#$80, -(a7)
00164A|move.l|#$7cc4, -(a7)
001650|jsr|$438a.l
001656|addq.w|#$6, a7
001658|jsr|$42c6.l
00165E|move.w|d0, -$2(a6)
001662|clr.w|-(a7)
001664|move.l|#$7cc4, -(a7)
00166A|jsr|$110.l
001670|addq.w|#$6, a7
001672|movea.l|d0, a4
001674|move.b|$9(a4), d0
001678|ext.w|d0
00167A|andi.w|#$4, d0
00167E|bne.b|$16a2
001680|moveq|#$5, d0
001682|move.b|d0, $8(a4)
001686|ori.b|#$1, $9(a4)
00168C|move.w|-$2(a6), d0
001690|ext.l|d0
001692|cmp.l|$4(a4), d0
001696|ble.b|$16a2
001698|move.w|-$2(a6), d0
00169C|ext.l|d0
00169E|move.l|d0, $4(a4)
0016A2|move.b|$7d46.l, d0
0016A8|ext.w|d0
0016AA|andi.w|#$2, d0
0016AE|beq.w|$1554
0016B2|move.w|d7, -(a7)
0016B4|jsr|$4286.l
0016BA|addq.w|#$2, a7
0016BC|move.l|#$7cc4, -(a7)
0016C2|jsr|$43bc.l
0016C8|addq.w|#$4, a7
0016CA|move.w|-$2(a6), -(a7)
0016CE|jsr|$42ee.l
0016D4|bra.w|$158c
0016D8|moveq|#$1, d0
0016DA|move.w|d0, -(a7)
0016DC|jsr|$42c6.l
0016E2|move.w|d0, -(a7)
0016E4|jsr|$21c.l
0016EA|addq.w|#$4, a7
0016EC|movea.l|d0, a4
0016EE|move.w|$7d4a.l, d0
0016F4|move.b|d0, $8(a4)
0016F8|move.l|$7d4e.l, $4(a4)
001700|ori.b|#$8, $9(a4)
001706|move.b|$7d46.l, d0
00170C|ext.w|d0
00170E|andi.w|#$2, d0
001712|beq.w|$1554
001716|move.w|d7, -(a7)
001718|jsr|$4286.l
00171E|addq.w|#$2, a7
001720|move.w|$a(a4), -(a7)
001724|bra.b|$16ce
001726|jsr|$42c6.l
00172C|move.w|d0, -(a7)
00172E|jsr|$317c.l
001734|bra.w|$158c
001738|jsr|$4270.l
00173E|move.w|d0, -(a7)
001740|jsr|$184c.l
001746|bra.w|$158c
00174A|jsr|$18ea.l
001750|jsr|$342a.l
001756|jsr|$804.l
00175C|clr.w|$7d4c.l
001762|jsr|$9a0.l
001768|jsr|$bee.l
00176E|move.b|$7d45.l, d0
001774|ext.w|d0
001776|andi.w|#$10, d0
00177A|beq.b|$1782
00177C|jsr|$648.l
001782|move.b|$7d47.l, d0
001788|ext.w|d0
00178A|andi.w|#$4, d0
00178E|bne.b|$179c
001790|jsr|$fa0.l
001796|jsr|$1082.l
00179C|jsr|$b38.l
0017A2|tst.w|$7d4c.l
0017A8|bne.b|$175c
0017AA|jsr|$2e90.l
0017B0|jsr|$1b14.l
0017B6|jsr|$30c4.l
0017BC|bra.w|$1554
0017C0|jsr|$4270.l
0017C6|move.w|d0, -(a7)
0017C8|jsr|$2e3a.l
0017CE|bra.w|$158c
0017D2|moveq|#$c, d0
0017D4|move.w|d0, -(a7)
0017D6|jsr|$44ee.l
0017DC|addq.w|#$2, a7
0017DE|jsr|$1984.l
0017E4|movea.l|d0, a5
0017E6|move.l|a5, -(a7)
0017E8|jsr|$1c16.l
0017EE|addq.w|#$4, a7
0017F0|move.l|a5, -(a7)
0017F2|jsr|$4a08.l
0017F8|bra.w|$15da
0017FC|moveq|#$ff, d0
0017FE|move.w|d0, -(a7)
001800|jsr|$184c.l
001806|addq.w|#$2, a7
001808|move.b|$7d46.l, d0
00180E|ext.w|d0
001810|andi.w|#$2, d0
001814|beq.b|$1842
001816|move.w|d7, -(a7)
001818|jsr|$4286.l
00181E|addq.w|#$2, a7
001820|bra.b|$1842
001822|move.l|#$7708, -(a7)
001828|jsr|$4570.l
00182E|addq.w|#$4, a7
001830|move.w|d7, -(a7)
001832|move.l|#$7717, -(a7)
001838|jsr|$46da.l
00183E|bra.w|$15a0
001842|movem.l|-$e(a6), d7/a4-a5
001848|unlk|a6
00184A|rts|
00184C|link.w|a6, #$fffc
001850|movem.l|a5, (a7)
001854|tst.w|$7d4a.l
00185A|blt.b|$1874
00185C|move.w|$7d4a.l, d0
001862|muls.w|#$c, d0
001866|movea.l|d0, a0
001868|adda.l|#$7e84, a0
00186E|move.l|$7d4e.l, (a0)
001874|move.w|$7d4a.l, d0
00187A|cmp.w|$8(a6), d0
00187E|beq.b|$18e0
001880|move.w|$8(a6), $7d4a.l
001888|tst.w|$7d4a.l
00188E|blt.b|$18e0
001890|move.w|$7d4a.l, d1
001896|muls.w|#$c, d1
00189A|movea.l|d1, a0
00189C|adda.l|#$7e84, a0
0018A2|move.l|(a0), d0
0018A4|move.l|d0, $7d4e.l
0018AA|move.b|$7d46.l, d0
0018B0|ext.w|d0
0018B2|andi.w|#$2, d0
0018B6|beq.b|$18d2
0018B8|moveq|#$17, d0
0018BA|move.w|d0, -(a7)
0018BC|jsr|$4286.l
0018C2|addq.w|#$2, a7
0018C4|move.w|$7d4a.l, -(a7)
0018CA|jsr|$4286.l
0018D0|bra.b|$18de
0018D2|move.w|$7d4a.l, -(a7)
0018D8|jsr|$35d2.l
0018DE|addq.w|#$2, a7
0018E0|movem.l|-$4(a6), a5
0018E6|unlk|a6
0018E8|rts|
0018EA|link.w|a6, #$fffc
0018EE|movem.l|a5, (a7)
0018F2|move.l|#$7e52, $7e52.l
0018FC|move.l|#$7e52, $7e56.l
001906|jsr|$1984.l
00190C|movea.l|d0, a5
00190E|tst.w|$7d4a.l
001914|blt.b|$1940
001916|move.w|$7d4a.l, -(a7)
00191C|jsr|$1aa6.l
001922|addq.w|#$2, a7
001924|tst.w|d0
001926|beq.b|$1940
001928|cmpi.w|#$17, $8(a5)
00192E|bne.b|$1956
001930|move.w|$a(a5), -(a7)
001934|jsr|$1aa6.l
00193A|addq.w|#$2, a7
00193C|tst.w|d0
00193E|bne.b|$1956
001940|move.l|a5, -(a7)
001942|jsr|$1c16.l
001948|addq.w|#$4, a7
00194A|move.l|a5, -(a7)
00194C|jsr|$4a08.l
001952|addq.w|#$4, a7
001954|bra.b|$1906
001956|move.l|#$7e52, (a5)
00195C|move.l|$7e56.l, $4(a5)
001964|movea.l|$7e56.l, a0
00196A|move.l|a5, (a0)
00196C|move.l|a5, $7e56.l
001972|cmpi.w|#$8, $8(a5)
001978|bne.b|$1906
00197A|movem.l|-$4(a6), a5
001980|unlk|a6
001982|rts|
001984|link.w|a6, #$fff8
001988|movem.l|d7/a5, (a7)
00198C|jsr|$4270.l
001992|move.w|d0, d7
001994|move.w|d7, d0
001996|addq.w|#$1, d0
001998|cmpi.w|#$1c, d0
00199C|bhi.w|$1a80
0019A0|lsl.w|#$2, d0
0019A2|movea.w|d0, a0
0019A4|adda.l|#$6f98, a0
0019AA|movea.l|(a0), a0
0019AC|jmp|(a0)
0019AE|bra.w|$1a90
0019B2|moveq|#$1e, d0
0019B4|move.w|d0, -(a7)
0019B6|jsr|$1ac2.l
0019BC|addq.w|#$2, a7
0019BE|movea.l|d0, a5
0019C0|jsr|$4270.l
0019C6|move.w|d0, $a(a5)
0019CA|bra.w|$1a90
0019CE|moveq|#$40, d0
0019D0|move.w|d0, -(a7)
0019D2|move.l|#$7c42, -(a7)
0019D8|jsr|$438a.l
0019DE|addq.w|#$6, a7
0019E0|bra.b|$198c
0019E2|jsr|$42c6.l
0019E8|move.w|d0, $7cc2.l
0019EE|moveq|#$1e, d0
0019F0|move.w|d0, -(a7)
0019F2|jsr|$1ac2.l
0019F8|addq.w|#$2, a7
0019FA|movea.l|d0, a5
0019FC|move.w|$7cc2.l, $a(a5)
001A04|bra.w|$1a90
001A08|moveq|#$1, d0
001A0A|move.w|d0, -(a7)
001A0C|jsr|$31e2.l
001A12|addq.w|#$2, a7
001A14|bra.w|$198c
001A18|jsr|$5fe.l
001A1E|bra.w|$198c
001A22|moveq|#$1e, d0
001A24|move.w|d0, -(a7)
001A26|jsr|$1ac2.l
001A2C|addq.w|#$2, a7
001A2E|movea.l|d0, a5
001A30|jsr|$42c6.l
001A36|bra.b|$19c6
001A38|moveq|#$1e, d0
001A3A|move.w|d0, -(a7)
001A3C|jsr|$1ac2.l
001A42|addq.w|#$2, a7
001A44|movea.l|d0, a5
001A46|jsr|$42c6.l
001A4C|move.w|d0, $a(a5)
001A50|clr.l|$c(a5)
001A54|clr.w|$14(a5)
001A58|bra.b|$1a90
001A5A|moveq|#$1e, d0
001A5C|move.w|d0, -(a7)
001A5E|jsr|$1ac2.l
001A64|addq.w|#$2, a7
001A66|movea.l|d0, a5
001A68|bra.b|$1a90
001A6A|jsr|$4b4.l
001A70|bra.b|$1a9c
001A72|move.l|#$7734, -(a7)
001A78|jsr|$4570.l
001A7E|addq.w|#$4, a7
001A80|move.w|d7, -(a7)
001A82|move.l|#$7743, -(a7)
001A88|jsr|$46da.l
001A8E|addq.w|#$6, a7
001A90|move.w|d7, $8(a5)
001A94|clr.l|$4(a5)
001A98|clr.l|(a5)
001A9A|move.l|a5, d0
001A9C|movem.l|-$8(a6), d7/a5
001AA2|unlk|a6
001AA4|rts|
001AA6|link.w|a6, #$0
001AAA|tst.w|$8(a6)
001AAE|beq.b|$1ab8
001AB0|cmpi.w|#$2, $8(a6)
001AB6|bne.b|$1abc
001AB8|moveq|#$1, d0
001ABA|bra.b|$1abe
001ABC|clr.w|d0
001ABE|unlk|a6
001AC0|rts|
001AC2|link.w|a6, #$fffc
001AC6|movem.l|a5, (a7)
001ACA|move.w|$8(a6), -(a7)
001ACE|jsr|$49f0.l
001AD4|addq.w|#$2, a7
001AD6|movea.l|d0, a5
001AD8|move.l|a5, d0
001ADA|bne.b|$1aea
001ADC|move.l|#$774e, -(a7)
001AE2|jsr|$46fe.l
001AE8|addq.w|#$4, a7
001AEA|move.l|a5, d0
001AEC|movem.l|-$4(a6), a5
001AF2|unlk|a6
001AF4|rts|
001AF6|link.w|a6, #$0
001AFA|move.w|$8(a6), d0
001AFE|muls.w|#$a, d0
001B02|addi.w|#$1e, d0
001B06|move.w|d0, -(a7)
001B08|jsr|$1ac2.l
001B0E|addq.w|#$2, a7
001B10|unlk|a6
001B12|rts|
001B14|link.w|a6, #$fff4
001B18|movem.l|d7/a4-a5, (a7)
001B1C|move.l|$7d4e.l, $7f08.l
001B26|clr.w|$7f3c.l
001B2C|move.w|$7d4a.l, $7f38.l
001B36|clr.w|d7
001B38|cmpi.w|#$b, d7
001B3C|bge.b|$1b62
001B3E|move.w|d7, d1
001B40|ext.l|d1
001B42|lsl.l|#$2, d1
001B44|movea.l|d1, a1
001B46|adda.l|#$7f0c, a1
001B4C|move.w|d7, d1
001B4E|muls.w|#$c, d1
001B52|movea.l|d1, a0
001B54|adda.l|#$7e84, a0
001B5A|move.l|(a0), d0
001B5C|move.l|d0, (a1)
001B5E|addq.w|#$1, d7
001B60|bra.b|$1b38
001B62|movea.l|$7e52.l, a5
001B68|cmpa.l|#$7e52, a5
001B6E|beq.b|$1b7e
001B70|move.l|a5, -(a7)
001B72|jsr|$1e2e.l
001B78|addq.w|#$4, a7
001B7A|movea.l|(a5), a5
001B7C|bra.b|$1b68
001B7E|jsr|$1cae.l
001B84|move.l|$7d4e.l, $7f08.l
001B8E|moveq|#$1, d0
001B90|move.w|d0, $7f3c.l
001B96|move.w|$7d4a.l, $7f38.l
001BA0|clr.w|d7
001BA2|cmpi.w|#$b, d7
001BA6|bge.b|$1bcc
001BA8|move.w|d7, d1
001BAA|ext.l|d1
001BAC|lsl.l|#$2, d1
001BAE|movea.l|d1, a1
001BB0|adda.l|#$7f0c, a1
001BB6|move.w|d7, d1
001BB8|muls.w|#$c, d1
001BBC|movea.l|d1, a0
001BBE|adda.l|#$7e84, a0
001BC4|move.l|(a0), d0
001BC6|move.l|d0, (a1)
001BC8|addq.w|#$1, d7
001BCA|bra.b|$1ba2
001BCC|movea.l|$7e52.l, a5
001BD2|cmpa.l|#$7e52, a5
001BD8|beq.b|$1c0c
001BDA|move.b|$7d46.l, d0
001BE0|ext.w|d0
001BE2|andi.w|#$2, d0
001BE6|beq.b|$1bf2
001BE8|move.l|a5, -(a7)
001BEA|jsr|$650.l
001BF0|bra.b|$1bfa
001BF2|move.l|a5, -(a7)
001BF4|jsr|$1e2e.l
001BFA|addq.w|#$4, a7
001BFC|movea.l|(a5), a4
001BFE|move.l|a5, -(a7)
001C00|jsr|$4a08.l
001C06|addq.w|#$4, a7
001C08|movea.l|a4, a5
001C0A|bra.b|$1bd2
001C0C|movem.l|-$c(a6), d7/a4-a5
001C12|unlk|a6
001C14|rts|
001C16|link.w|a6, #$fff8
001C1A|movem.l|d7/a5, (a7)
001C1E|movea.l|$8(a6), a5
001C22|clr.w|$7f3c.l
001C28|cmpi.w|#$2, $7f3c.l
001C30|beq.b|$1ca4
001C32|move.l|$7d4e.l, $7f08.l
001C3C|move.w|$7d4a.l, $7f38.l
001C46|clr.w|d7
001C48|cmpi.w|#$b, d7
001C4C|bge.b|$1c72
001C4E|move.w|d7, d1
001C50|ext.l|d1
001C52|lsl.l|#$2, d1
001C54|movea.l|d1, a1
001C56|adda.l|#$7f0c, a1
001C5C|move.w|d7, d1
001C5E|muls.w|#$c, d1
001C62|movea.l|d1, a0
001C64|adda.l|#$7e84, a0
001C6A|move.l|(a0), d0
001C6C|move.l|d0, (a1)
001C6E|addq.w|#$1, d7
001C70|bra.b|$1c48
001C72|move.b|$7d46.l, d0
001C78|ext.w|d0
001C7A|andi.w|#$2, d0
001C7E|beq.b|$1c92
001C80|tst.w|$7f3c.l
001C86|beq.b|$1c92
001C88|move.l|a5, -(a7)
001C8A|jsr|$650.l
001C90|bra.b|$1c9a
001C92|move.l|a5, -(a7)
001C94|jsr|$1e2e.l
001C9A|addq.w|#$4, a7
001C9C|addq.w|#$1, $7f3c.l
001CA2|bra.b|$1c28
001CA4|movem.l|-$8(a6), d7/a5
001CAA|unlk|a6
001CAC|rts|
001CAE|link.w|a6, #$ffe8
001CB2|movem.l|d5-d7/a3-a5, (a7)
001CB6|clr.w|d6
001CB8|movea.l|$7e52.l, a5
001CBE|cmpa.l|#$7e52, a5
001CC4|beq.w|$1d80
001CC8|move.l|a5, -(a7)
001CCA|jsr|$1e04.l
001CD0|addq.w|#$4, a7
001CD2|tst.w|d0
001CD4|beq.w|$1d7a
001CD8|movea.l|$c(a5), a3
001CDC|move.l|a3, d0
001CDE|bne.b|$1cee
001CE0|move.l|#$7758, -(a7)
001CE6|jsr|$4570.l
001CEC|addq.w|#$4, a7
001CEE|move.b|$8(a3), d1
001CF2|ext.w|d1
001CF4|move.w|$14(a5), d0
001CF8|cmp.w|d1, d0
001CFA|bne.b|$1d2e
001CFC|move.l|$4(a3), d0
001D00|sub.l|$10(a5), d0
001D04|subq.l|#$2, d0
001D06|move.l|d0, d5
001D08|cmpi.l|#$ffffff80, d5
001D0E|blt.b|$1d18
001D10|cmpi.l|#$7f, d5
001D16|ble.b|$1d1e
001D18|moveq|#$1, d0
001D1A|move.b|d0, $16(a5)
001D1E|cmpi.l|#$ffff8000, d5
001D24|blt.b|$1d2e
001D26|cmpi.l|#$7fff, d5
001D2C|ble.b|$1d34
001D2E|moveq|#$2, d0
001D30|move.b|d0, $16(a5)
001D34|tst.b|$16(a5)
001D38|beq.b|$1d7a
001D3A|cmpi.b|#$1, $16(a5)
001D40|bne.b|$1d46
001D42|moveq|#$2, d7
001D44|bra.b|$1d54
001D46|cmpi.w|#$61, $1c(a5)
001D4C|bne.b|$1d52
001D4E|moveq|#$4, d7
001D50|bra.b|$1d54
001D52|moveq|#$6, d7
001D54|movea.l|(a5), a4
001D56|cmpa.l|#$7e52, a4
001D5C|beq.b|$1d72
001D5E|move.w|d7, -(a7)
001D60|move.l|a4, -(a7)
001D62|move.l|a5, -(a7)
001D64|jsr|$1d90.l
001D6A|lea.l|$a(a7), a7
001D6E|movea.l|(a4), a4
001D70|bra.b|$1d56
001D72|addq.w|#$1, $7f3a.l
001D78|moveq|#$1, d6
001D7A|movea.l|(a5), a5
001D7C|bra.w|$1cbe
001D80|tst.w|d6
001D82|bne.w|$1cb6
001D86|movem.l|-$18(a6), d5-d7/a3-a5
001D8C|unlk|a6
001D8E|rts|
001D90|link.w|a6, #$fff0
001D94|movem.l|d7/a3-a5, (a7)
001D98|movea.l|$8(a6), a5
001D9C|movea.l|$c(a6), a4
001DA0|move.w|$8(a4), d0
001DA4|move.w|d0, d7
001DA6|cmpi.w|#$2, d0
001DAA|bne.b|$1dda
001DAC|movea.l|$c(a4), a3
001DB0|move.l|a3, d0
001DB2|bne.b|$1dc2
001DB4|move.l|#$775c, -(a7)
001DBA|jsr|$4570.l
001DC0|addq.w|#$4, a7
001DC2|move.b|$8(a3), d0
001DC6|ext.w|d0
001DC8|cmp.w|$14(a5), d0
001DCC|bne.b|$1dfa
001DCE|move.w|$10(a6), d0
001DD2|ext.l|d0
001DD4|add.l|d0, $4(a3)
001DD8|bra.b|$1dfa
001DDA|cmpi.w|#$b, d7
001DDE|beq.b|$1de6
001DE0|cmpi.w|#$c, d7
001DE4|bne.b|$1dfa
001DE6|move.w|$14(a4), d0
001DEA|cmp.w|$14(a5), d0
001DEE|bne.b|$1dfa
001DF0|move.w|$10(a6), d0
001DF4|ext.l|d0
001DF6|add.l|d0, $10(a4)
001DFA|movem.l|-$10(a6), d7/a3-a5
001E00|unlk|a6
001E02|rts|
001E04|link.w|a6, #$fffc
001E08|movem.l|a5, (a7)
001E0C|movea.l|$8(a6), a5
001E10|cmpi.w|#$b, $8(a5)
001E16|bne.b|$1e22
001E18|tst.b|$16(a5)
001E1C|bne.b|$1e22
001E1E|moveq|#$1, d0
001E20|bra.b|$1e24
001E22|clr.w|d0
001E24|movem.l|-$4(a6), a5
001E2A|unlk|a6
001E2C|rts|
001E2E|link.w|a6, #$ffce
001E32|movem.l|a5, (a7)
001E36|movea.l|$8(a6), a5
001E3A|move.w|$8(a5), d0
001E3E|subq.w|#$2, d0
001E40|cmpi.w|#$15, d0
001E44|bhi.w|$28a8
001E48|lsl.w|#$2, d0
001E4A|movea.w|d0, a0
001E4C|adda.l|#$706c, a0
001E52|movea.l|(a0), a0
001E54|jmp|(a0)
001E56|bra.w|$28a8
001E5A|move.w|$7f38.l, d0
001E60|ext.l|d0
001E62|lsl.l|#$2, d0
001E64|movea.l|d0, a0
001E66|adda.l|#$7f0c, a0
001E6C|move.l|$7f08.l, (a0)
001E72|move.w|$a(a5), $7f38.l
001E7A|move.w|$7f38.l, d1
001E80|ext.l|d1
001E82|lsl.l|#$2, d1
001E84|movea.l|d1, a0
001E86|adda.l|#$7f0c, a0
001E8C|move.l|(a0), d0
001E8E|move.l|d0, $7f08.l
001E94|tst.w|$7f3c.l
001E9A|beq.w|$28a8
001E9E|move.w|$7f38.l, -(a7)
001EA4|jsr|$184c.l
001EAA|addq.w|#$2, a7
001EAC|bra.w|$28a8
001EB0|move.w|$a(a5), -$2e(a6)
001EB6|beq.w|$28a8
001EBA|cmpi.w|#$5, $7f38.l
001EC2|bne.b|$1eea
001EC4|move.w|-$2e(a6), d0
001EC8|ext.l|d0
001ECA|add.l|d0, $7f08.l
001ED0|tst.w|$7f3c.l
001ED6|beq.w|$28a8
001EDA|move.w|-$2e(a6), d0
001EDE|ext.l|d0
001EE0|add.l|d0, $7d4e.l
001EE6|bra.w|$28a8
001EEA|clr.w|-(a7)
001EEC|jsr|$2cc0.l
001EF2|addq.w|#$2, a7
001EF4|subq.w|#$1, -$2e(a6)
001EF8|bne.b|$1eea
001EFA|bra.w|$28a8
001EFE|move.l|$7f08.l, d0
001F04|andi.l|#$1, d0
001F0A|beq.w|$28a8
001F0E|cmpi.w|#$5, $7f38.l
001F16|bne.b|$1f32
001F18|addq.l|#$1, $7f08.l
001F1E|tst.w|$7f3c.l
001F24|beq.w|$28a8
001F28|addq.l|#$1, $7d4e.l
001F2E|bra.w|$28a8
001F32|clr.w|-(a7)
001F34|jsr|$2cc0.l
001F3A|bra.w|$1eaa
001F3E|move.l|$7f08.l, $10(a5)
001F46|move.w|$7f38.l, $14(a5)
001F4E|move.l|$c(a5), -$20(a6)
001F54|bne.b|$1f6e
001F56|clr.w|-(a7)
001F58|move.w|$a(a5), -(a7)
001F5C|jsr|$21c.l
001F62|addq.w|#$4, a7
001F64|move.l|d0, -$20(a6)
001F68|move.l|-$20(a6), $c(a5)
001F6E|tst.w|$7f3c.l
001F74|beq.w|$2018
001F78|tst.l|-$20(a6)
001F7C|beq.b|$1f8e
001F7E|movea.l|-$20(a6), a0
001F82|move.b|$9(a0), d0
001F86|ext.w|d0
001F88|andi.w|#$4, d0
001F8C|bne.b|$1f9c
001F8E|move.l|#$7764, -(a7)
001F94|jsr|$4570.l
001F9A|addq.w|#$4, a7
001F9C|cmpi.b|#$2, $16(a5)
001FA2|bge.b|$2018
001FA4|movea.l|-$20(a6), a0
001FA8|move.b|$8(a0), d0
001FAC|ext.w|d0
001FAE|cmp.w|$14(a5), d0
001FB2|beq.b|$1fc2
001FB4|move.l|#$776a, -(a7)
001FBA|jsr|$4570.l
001FC0|addq.w|#$4, a7
001FC2|movea.l|-$20(a6), a0
001FC6|move.l|$4(a0), d0
001FCA|sub.l|$7f08.l, d0
001FD0|subq.l|#$2, d0
001FD2|move.l|d0, -$4(a6)
001FD6|cmpi.b|#$1, $16(a5)
001FDC|bge.b|$1ff2
001FDE|cmpi.l|#$ffffff80, -$4(a6)
001FE6|blt.b|$2006
001FE8|cmpi.l|#$7f, -$4(a6)
001FF0|bgt.b|$2006
001FF2|cmpi.l|#$ffff8000, -$4(a6)
001FFA|blt.b|$2006
001FFC|cmpi.l|#$7fff, -$4(a6)
002004|ble.b|$2018
002006|move.l|-$4(a6), -(a7)
00200A|move.l|#$7770, -(a7)
002010|jsr|$4570.l
002016|addq.w|#$8, a7
002018|move.w|$1c(a5), d1
00201C|muls.w|#$6, d1
002020|movea.l|d1, a0
002022|adda.l|#$7264, a0
002028|move.w|(a0), d0
00202A|move.w|d0, -$a(a6)
00202E|tst.b|$16(a5)
002032|bne.b|$204c
002034|move.w|-$2(a6), d0
002038|andi.w|#$ff, d0
00203C|or.w|-$a(a6), d0
002040|move.w|d0, -(a7)
002042|jsr|$2ce8.l
002048|bra.w|$1eaa
00204C|cmpi.b|#$1, $16(a5)
002052|bne.b|$2066
002054|move.w|-$a(a6), -(a7)
002058|jsr|$2ce8.l
00205E|addq.w|#$2, a7
002060|move.w|-$2(a6), d0
002064|bra.b|$2040
002066|cmpi.w|#$61, $1c(a5)
00206C|beq.b|$2084
00206E|move.w|-$a(a6), d0
002072|eori.w|#$100, d0
002076|ori.w|#$6, d0
00207A|move.w|d0, -(a7)
00207C|jsr|$2ce8.l
002082|addq.w|#$2, a7
002084|move.w|#$4039, -$2c(a6)
00208A|move.l|-$20(a6), -$2a(a6)
002090|move.w|#$4ef9, -(a7)
002094|jsr|$2ce8.l
00209A|addq.w|#$2, a7
00209C|clr.w|-(a7)
00209E|pea.l|-$2c(a6)
0020A2|jsr|$2db8.l
0020A8|addq.w|#$6, a7
0020AA|bra.w|$28a8
0020AE|move.l|$c(a5), -$20(a6)
0020B4|bne.b|$20d0
0020B6|moveq|#$1, d0
0020B8|move.w|d0, -(a7)
0020BA|move.w|$a(a5), -(a7)
0020BE|jsr|$21c.l
0020C4|addq.w|#$4, a7
0020C6|move.l|d0, -$20(a6)
0020CA|move.l|-$20(a6), $c(a5)
0020D0|move.w|$7f38.l, d0
0020D6|movea.l|-$20(a6), a0
0020DA|move.b|d0, $8(a0)
0020DE|movea.l|-$20(a6), a0
0020E2|move.l|$7f08.l, $4(a0)
0020EA|bra.w|$28a8
0020EE|move.l|$c(a5), -$20(a6)
0020F4|bne.b|$210e
0020F6|clr.w|-(a7)
0020F8|move.w|$a(a5), -(a7)
0020FC|jsr|$21c.l
002102|addq.w|#$4, a7
002104|move.l|d0, -$20(a6)
002108|move.l|-$20(a6), $c(a5)
00210E|tst.w|$7f3c.l
002114|beq.b|$213a
002116|tst.l|-$20(a6)
00211A|beq.b|$212c
00211C|movea.l|-$20(a6), a0
002120|move.b|$9(a0), d0
002124|ext.w|d0
002126|andi.w|#$4, d0
00212A|bne.b|$213a
00212C|move.l|#$777f, -(a7)
002132|jsr|$4570.l
002138|addq.w|#$4, a7
00213A|move.w|#$4039, -$2c(a6)
002140|move.l|-$20(a6), -$2a(a6)
002146|clr.l|-$26(a6)
00214A|bra.w|$209c
00214E|tst.w|$7f3c.l
002154|beq.w|$28a8
002158|move.w|$a(a5), -(a7)
00215C|jsr|$2df8.l
002162|bra.w|$1eaa
002166|move.l|$7f08.l, $10(a5)
00216E|move.w|$7f38.l, $14(a5)
002176|move.w|$a(a5), -$10(a6)
00217C|move.w|-$10(a6), d0
002180|muls.w|#$6, d0
002184|addi.l|#$7262, d0
00218A|move.l|d0, -$e(a6)
00218E|movea.l|-$e(a6), a0
002192|move.w|$2(a0), d0
002196|move.w|d0, -$a(a6)
00219A|tst.b|$16(a5)
00219E|ble.b|$21d4
0021A0|lea.l|$1e(a5), a0
0021A4|move.l|a0, -$18(a6)
0021A8|movea.l|-$18(a6), a0
0021AC|move.w|(a0), d0
0021AE|andi.w|#$3f, d0
0021B2|move.w|d0, -$12(a6)
0021B6|cmpi.b|#$1, $16(a5)
0021BC|ble.b|$21d4
0021BE|lea.l|$28(a5), a0
0021C2|move.l|a0, -$1c(a6)
0021C6|movea.l|-$1c(a6), a0
0021CA|move.w|(a0), d0
0021CC|andi.w|#$3f, d0
0021D0|move.w|d0, -$14(a6)
0021D4|movea.l|-$e(a6), a0
0021D8|move.w|$4(a0), d0
0021DC|move.w|d0, -$22(a6)
0021E0|subq.w|#$1, d0
0021E2|cmpi.w|#$17, d0
0021E6|bhi.w|$2838
0021EA|lsl.w|#$2, d0
0021EC|movea.w|d0, a0
0021EE|adda.l|#$700c, a0
0021F4|bra.w|$1e52
0021F8|clr.w|-(a7)
0021FA|move.l|-$18(a6), -(a7)
0021FE|bra.w|$20a2
002202|clr.w|-(a7)
002204|move.l|-$18(a6), -(a7)
002208|jsr|$2d78.l
00220E|bra.w|$20a8
002212|clr.w|-(a7)
002214|move.l|-$18(a6), -(a7)
002218|jsr|$2d38.l
00221E|bra.w|$20a8
002222|cmpi.w|#$3c, -$12(a6)
002228|bne.b|$2232
00222A|addq.w|#$3, $a(a5)
00222E|bra.w|$2176
002232|cmpi.w|#$2a, -$10(a6)
002238|bge.b|$2256
00223A|movea.w|-$14(a6), a0
00223E|adda.l|#$753e, a0
002244|clr.w|d0
002246|move.b|(a0), d0
002248|andi.w|#$2, d0
00224C|beq.b|$2256
00224E|addq.w|#$6, $a(a5)
002252|bra.w|$2176
002256|move.w|-$a(a6), d0
00225A|andi.w|#$c0, d0
00225E|bne.b|$2276
002260|movea.w|-$12(a6), a0
002264|adda.l|#$753e, a0
00226A|clr.w|d0
00226C|move.b|(a0), d0
00226E|andi.w|#$2, d0
002272|bne.w|$289e
002276|movea.w|-$14(a6), a0
00227A|adda.l|#$753e, a0
002280|clr.w|d0
002282|move.b|(a0), d0
002284|andi.w|#$1, d0
002288|bne.b|$22d6
00228A|movea.w|-$12(a6), a0
00228E|adda.l|#$753e, a0
002294|clr.w|d0
002296|move.b|(a0), d0
002298|andi.w|#$1, d0
00229C|beq.w|$289e
0022A0|cmpi.w|#$f, -$14(a6)
0022A6|ble.w|$289e
0022AA|cmpi.w|#$3a, -$14(a6)
0022B0|bge.w|$289e
0022B4|move.w|-$12(a6), d0
0022B8|lsl.w|#$8, d0
0022BA|lsl.w|#$1, d0
0022BC|ori.w|#$100, d0
0022C0|or.w|d0, -$a(a6)
0022C4|move.l|-$1c(a6), -(a7)
0022C8|move.w|-$a(a6), -(a7)
0022CC|jsr|$2a48.l
0022D2|bra.w|$20a8
0022D6|move.w|-$14(a6), d0
0022DA|lsl.w|#$8, d0
0022DC|lsl.w|#$1, d0
0022DE|or.w|d0, -$a(a6)
0022E2|move.l|-$18(a6), -(a7)
0022E6|move.w|-$a(a6), -(a7)
0022EA|jsr|$2aee.l
0022F0|bra.w|$20a8
0022F4|movea.w|-$14(a6), a0
0022F8|adda.l|#$753e, a0
0022FE|clr.w|d0
002300|move.b|(a0), d0
002302|andi.w|#$2, d0
002306|beq.w|$289e
00230A|move.w|-$14(a6), d0
00230E|andi.w|#$7, d0
002312|lsl.w|#$8, d0
002314|lsl.w|#$1, d0
002316|or.w|d0, -$a(a6)
00231A|move.l|-$18(a6), -(a7)
00231E|move.w|-$a(a6), -(a7)
002322|jsr|$2a82.l
002328|bra.w|$20a8
00232C|cmpi.w|#$3c, -$12(a6)
002332|bne.w|$289e
002336|cmpi.w|#$18, -$10(a6)
00233C|bge.b|$237c
00233E|movea.l|-$18(a6), a0
002342|move.w|(a0), d0
002344|andi.w|#$4000, d0
002348|bne.b|$237c
00234A|movea.l|-$18(a6), a0
00234E|move.w|(a0), d0
002350|andi.w|#$8000, d0
002354|bne.b|$237c
002356|move.l|-$18(a6), -(a7)
00235A|jsr|$2e14.l
002360|addq.w|#$4, a7
002362|move.l|d0, -$8(a6)
002366|cmpi.l|#$1, -$8(a6)
00236E|blt.b|$237c
002370|cmpi.l|#$8, -$8(a6)
002378|ble.w|$224e
00237C|cmpi.w|#$2a, -$10(a6)
002382|bge.b|$239a
002384|movea.w|-$14(a6), a0
002388|adda.l|#$753e, a0
00238E|clr.w|d0
002390|move.b|(a0), d0
002392|andi.w|#$2, d0
002396|bne.w|$222a
00239A|movea.w|-$14(a6), a0
00239E|adda.l|#$753e, a0
0023A4|clr.w|d0
0023A6|move.b|(a0), d0
0023A8|andi.w|#$80, d0
0023AC|beq.w|$289e
0023B0|move.l|-$1c(a6), -(a7)
0023B4|move.l|-$18(a6), -(a7)
0023B8|move.w|-$a(a6), -(a7)
0023BC|jsr|$2b54.l
0023C2|lea.l|$a(a7), a7
0023C6|bra.w|$28a8
0023CA|move.w|-$a(a6), d0
0023CE|andi.w|#$c0, d0
0023D2|bne.b|$23ea
0023D4|movea.w|-$14(a6), a0
0023D8|adda.l|#$753e, a0
0023DE|clr.w|d0
0023E0|move.b|(a0), d0
0023E2|andi.w|#$2, d0
0023E6|bne.w|$289e
0023EA|cmpi.w|#$3c, -$12(a6)
0023F0|bne.w|$289e
0023F4|movea.w|-$14(a6), a0
0023F8|adda.l|#$753e, a0
0023FE|clr.w|d0
002400|move.b|(a0), d0
002402|andi.w|#$20, d0
002406|beq.w|$289e
00240A|movea.l|-$18(a6), a0
00240E|move.w|(a0), d0
002410|andi.w|#$4000, d0
002414|bne.w|$289e
002418|movea.l|-$18(a6), a0
00241C|move.w|(a0), d0
00241E|andi.w|#$8000, d0
002422|bne.w|$289e
002426|move.l|-$18(a6), -(a7)
00242A|jsr|$2e14.l
002430|addq.w|#$4, a7
002432|move.l|d0, -$8(a6)
002436|cmpi.l|#$1, -$8(a6)
00243E|blt.w|$289e
002442|cmpi.l|#$8, -$8(a6)
00244A|bgt.w|$289e
00244E|move.w|-$6(a6), d0
002452|andi.w|#$7, d0
002456|lsl.w|#$8, d0
002458|lsl.w|#$1, d0
00245A|bra.w|$22c0
00245E|cmpi.w|#$3c, -$12(a6)
002464|beq.w|$222a
002468|movea.w|-$14(a6), a0
00246C|adda.l|#$753e, a0
002472|clr.w|d0
002474|move.b|(a0), d0
002476|andi.w|#$1, d0
00247A|beq.w|$228a
00247E|movea.w|-$12(a6), a0
002482|adda.l|#$753e, a0
002488|clr.w|d0
00248A|move.b|(a0), d0
00248C|andi.w|#$10, d0
002490|bne.w|$22d6
002494|bra.w|$289e
002498|cmpi.w|#$3c, -$12(a6)
00249E|bne.w|$289e
0024A2|movea.w|-$14(a6), a0
0024A6|adda.l|#$753e, a0
0024AC|clr.w|d0
0024AE|move.b|(a0), d0
0024B0|andi.w|#$80, d0
0024B4|bne.w|$23b0
0024B8|bra.w|$289e
0024BC|movea.l|-$18(a6), a0
0024C0|move.w|(a0), d0
0024C2|andi.w|#$4000, d0
0024C6|bne.w|$289e
0024CA|movea.l|-$18(a6), a0
0024CE|move.w|(a0), d0
0024D0|andi.w|#$8000, d0
0024D4|bne.w|$289e
0024D8|movea.w|-$14(a6), a0
0024DC|adda.l|#$753e, a0
0024E2|clr.w|d0
0024E4|move.b|(a0), d0
0024E6|andi.w|#$1, d0
0024EA|beq.b|$2522
0024EC|move.w|-$14(a6), d0
0024F0|or.w|d0, -$a(a6)
0024F4|movea.w|-$12(a6), a0
0024F8|adda.l|#$753e, a0
0024FE|clr.w|d0
002500|move.b|(a0), d0
002502|andi.w|#$1, d0
002506|beq.w|$284c
00250A|move.w|-$12(a6), d0
00250E|lsl.w|#$8, d0
002510|lsl.w|#$1, d0
002512|ori.w|#$20, d0
002516|or.w|d0, -$a(a6)
00251A|move.w|-$a(a6), -(a7)
00251E|bra.w|$2042
002522|cmpi.w|#$3c, -$12(a6)
002528|bne.w|$289e
00252C|move.l|-$18(a6), -(a7)
002530|jsr|$2e14.l
002536|addq.w|#$4, a7
002538|cmpi.l|#$1, d0
00253E|bne.w|$289e
002542|cmpi.w|#$f, -$14(a6)
002548|ble.w|$289e
00254C|cmpi.w|#$3a, -$14(a6)
002552|bge.w|$289e
002556|move.w|-$a(a6), d0
00255A|andi.w|#$c0, d0
00255E|cmpi.w|#$40, d0
002562|bne.w|$289e
002566|move.w|-$a(a6), d1
00256A|andi.w|#$18, d1
00256E|lsl.w|#$6, d1
002570|move.w|-$a(a6), d0
002574|andi.w|#$f900, d0
002578|or.w|d1, d0
00257A|ori.w|#$c0, d0
00257E|move.w|d0, -$a(a6)
002582|bra.w|$22c4
002586|movea.w|-$14(a6), a0
00258A|adda.l|#$753e, a0
002590|clr.w|d0
002592|move.b|(a0), d0
002594|andi.w|#$80, d0
002598|beq.w|$289e
00259C|movea.l|-$18(a6), a0
0025A0|move.w|(a0), d0
0025A2|andi.w|#$4000, d0
0025A6|bne.w|$289e
0025AA|movea.l|-$18(a6), a0
0025AE|move.w|(a0), d0
0025B0|andi.w|#$8000, d0
0025B4|bne.w|$289e
0025B8|cmpi.w|#$3c, -$12(a6)
0025BE|bne.w|$2888
0025C2|eori.w|#$900, -$a(a6)
0025C8|move.l|-$1c(a6), -(a7)
0025CC|move.l|-$18(a6), -(a7)
0025D0|move.w|-$a(a6), -(a7)
0025D4|jsr|$2c6a.l
0025DA|bra.w|$23c2
0025DE|move.w|-$12(a6), d0
0025E2|bra.w|$2456
0025E6|movea.w|-$14(a6), a0
0025EA|adda.l|#$753e, a0
0025F0|clr.w|d0
0025F2|move.b|(a0), d0
0025F4|andi.w|#$1, d0
0025F8|beq.w|$289e
0025FC|move.w|-$14(a6), d0
002600|lsl.w|#$8, d0
002602|lsl.w|#$1, d0
002604|or.w|d0, -$a(a6)
002608|movea.w|-$12(a6), a0
00260C|adda.l|#$753e, a0
002612|clr.w|d0
002614|move.b|(a0), d0
002616|andi.w|#$10, d0
00261A|beq.w|$289e
00261E|cmpi.w|#$3c, -$12(a6)
002624|bne.w|$22e2
002628|clr.l|-(a7)
00262A|move.l|-$18(a6), -(a7)
00262E|move.w|-$a(a6), d0
002632|ori.w|#$3c, d0
002636|move.w|d0, -(a7)
002638|bra.b|$25d4
00263A|movea.w|-$12(a6), a0
00263E|adda.l|#$753e, a0
002644|clr.w|d0
002646|move.b|(a0), d0
002648|andi.w|#$80, d0
00264C|beq.w|$289e
002650|move.l|-$18(a6), -(a7)
002654|bra.w|$22c8
002658|movea.w|-$14(a6), a0
00265C|adda.l|#$753e, a0
002662|clr.w|d0
002664|move.b|(a0), d0
002666|andi.w|#$2, d0
00266A|bne.w|$224e
00266E|cmpi.w|#$3c, -$12(a6)
002674|beq.w|$222a
002678|movea.w|-$14(a6), a0
00267C|adda.l|#$753e, a0
002682|clr.w|d0
002684|move.b|(a0), d0
002686|andi.w|#$1, d0
00268A|beq.w|$289e
00268E|move.w|-$14(a6), d0
002692|lsl.w|#$8, d0
002694|lsl.w|#$1, d0
002696|or.w|d0, -$a(a6)
00269A|move.w|-$a(a6), d0
00269E|andi.w|#$c0, d0
0026A2|bne.w|$22e2
0026A6|movea.w|-$12(a6), a0
0026AA|adda.l|#$753e, a0
0026B0|clr.w|d0
0026B2|move.b|(a0), d0
0026B4|andi.w|#$2, d0
0026B8|bne.w|$289e
0026BC|bra.w|$22e2
0026C0|cmpi.w|#$3c, -$12(a6)
0026C6|beq.w|$222a
0026CA|movea.w|-$12(a6), a0
0026CE|adda.l|#$753e, a0
0026D4|clr.w|d0
0026D6|move.b|(a0), d0
0026D8|andi.w|#$1, d0
0026DC|beq.w|$289e
0026E0|move.w|-$12(a6), d0
0026E4|lsl.w|#$8, d0
0026E6|lsl.w|#$1, d0
0026E8|or.w|d0, -$a(a6)
0026EC|movea.w|-$14(a6), a0
0026F0|adda.l|#$753e, a0
0026F6|clr.w|d0
0026F8|move.b|(a0), d0
0026FA|andi.w|#$80, d0
0026FE|beq.w|$289e
002702|bra.w|$22c4
002706|movea.w|-$12(a6), a0
00270A|adda.l|#$753e, a0
002710|clr.w|d0
002712|move.b|(a0), d0
002714|andi.w|#$1, d0
002718|beq.w|$289e
00271C|move.w|-$12(a6), d0
002720|bra.w|$2516
002724|movea.w|-$12(a6), a0
002728|adda.l|#$753e, a0
00272E|clr.w|d0
002730|move.b|(a0), d0
002732|andi.w|#$40, d0
002736|bra.w|$264c
00273A|movea.w|-$14(a6), a0
00273E|adda.l|#$753e, a0
002744|clr.w|d0
002746|move.b|(a0), d0
002748|andi.w|#$2, d0
00274C|beq.w|$289e
002750|move.w|-$14(a6), d0
002754|andi.w|#$7, d0
002758|lsl.w|#$8, d0
00275A|lsl.w|#$1, d0
00275C|or.w|d0, -$a(a6)
002760|bra.b|$2724
002762|movea.w|-$14(a6), a0
002766|adda.l|#$753e, a0
00276C|clr.w|d0
00276E|move.b|(a0), d0
002770|andi.w|#$2, d0
002774|bne.w|$224e
002778|movea.w|-$14(a6), a0
00277C|adda.l|#$753e, a0
002782|clr.w|d0
002784|move.b|(a0), d0
002786|andi.w|#$80, d0
00278A|beq.w|$289e
00278E|movea.w|-$12(a6), a0
002792|adda.l|#$753e, a0
002798|clr.w|d0
00279A|move.b|(a0), d0
00279C|andi.w|#$2, d0
0027A0|beq.b|$27ac
0027A2|cmpi.w|#$1000, -$a(a6)
0027A8|beq.w|$289e
0027AC|move.l|-$1c(a6), -(a7)
0027B0|move.l|-$18(a6), -(a7)
0027B4|move.w|-$a(a6), -(a7)
0027B8|jsr|$2bb8.l
0027BE|bra.w|$23c2
0027C2|movea.w|-$14(a6), a0
0027C6|adda.l|#$753e, a0
0027CC|clr.w|d0
0027CE|move.b|(a0), d0
0027D0|andi.w|#$1, d0
0027D4|beq.w|$289e
0027D8|move.w|-$14(a6), d0
0027DC|lsl.w|#$8, d0
0027DE|lsl.w|#$1, d0
0027E0|or.w|d0, -$a(a6)
0027E4|cmpi.w|#$3c, -$12(a6)
0027EA|bne.w|$289e
0027EE|movea.l|-$18(a6), a0
0027F2|move.w|(a0), d0
0027F4|andi.w|#$4000, d0
0027F8|bne.w|$289e
0027FC|movea.l|-$18(a6), a0
002800|move.w|(a0), d0
002802|andi.w|#$8000, d0
002806|bne.w|$289e
00280A|move.l|-$18(a6), -(a7)
00280E|jsr|$2e14.l
002814|addq.w|#$4, a7
002816|move.l|d0, -$8(a6)
00281A|cmpi.l|#$ffffff80, d0
002820|blt.b|$289e
002822|cmpi.l|#$7f, -$8(a6)
00282A|bgt.b|$289e
00282C|move.w|-$6(a6), d0
002830|andi.w|#$ff, d0
002834|bra.w|$2516
002838|move.w|-$10(a6), -(a7)
00283C|move.l|#$7785, -(a7)
002842|jsr|$4570.l
002848|bra.w|$20a8
00284C|cmpi.w|#$3c, -$12(a6)
002852|bne.b|$289e
002854|move.l|-$18(a6), -(a7)
002858|jsr|$2e14.l
00285E|addq.w|#$4, a7
002860|move.l|d0, -$8(a6)
002864|cmpi.l|#$1, -$8(a6)
00286C|blt.b|$289e
00286E|cmpi.l|#$8, -$8(a6)
002876|bgt.b|$289e
002878|move.w|-$6(a6), d0
00287C|andi.w|#$7, d0
002880|lsl.w|#$8, d0
002882|lsl.w|#$1, d0
002884|bra.w|$2516
002888|movea.w|-$12(a6), a0
00288C|adda.l|#$753e, a0
002892|clr.w|d0
002894|move.b|(a0), d0
002896|andi.w|#$1, d0
00289A|bne.w|$25de
00289E|move.l|a5, -(a7)
0028A0|jsr|$28b2.l
0028A6|addq.w|#$4, a7
0028A8|movem.l|-$32(a6), a5
0028AE|unlk|a6
0028B0|rts|
0028B2|link.w|a6, #$ffec
0028B6|movem.l|d6-d7/a3-a5, (a7)
0028BA|movea.l|$8(a6), a5
0028BE|move.w|$a(a5), -(a7)
0028C2|move.l|#$7798, -(a7)
0028C8|jsr|$4aea.l
0028CE|addq.w|#$6, a7
0028D0|clr.w|d6
0028D2|move.b|$16(a5), d1
0028D6|ext.w|d1
0028D8|move.w|d6, d0
0028DA|cmp.w|d1, d0
0028DC|bge.w|$2998
0028E0|move.w|d6, -(a7)
0028E2|move.l|#$77ae, -(a7)
0028E8|jsr|$4aea.l
0028EE|addq.w|#$6, a7
0028F0|move.w|d6, d1
0028F2|muls.w|#$a, d1
0028F6|add.l|a5, d1
0028F8|move.l|d1, -(a7)
0028FA|move.w|#$1e, d1
0028FE|ext.l|d1
002900|add.l|d1, (a7)
002902|move.l|(a7)+, d1
002904|movea.l|d1, a3
002906|movea.l|a3, a0
002908|move.w|(a0), d0
00290A|move.w|d0, d7
00290C|move.w|d7, -(a7)
00290E|move.l|#$77ba, -(a7)
002914|jsr|$4aea.l
00291A|addq.w|#$6, a7
00291C|move.w|d7, d0
00291E|andi.w|#$1000, d0
002922|bne.b|$292c
002924|move.w|d7, d0
002926|andi.w|#$2000, d0
00292A|beq.b|$293e
00292C|move.l|$6(a3), -(a7)
002930|move.l|#$77c3, -(a7)
002936|jsr|$4aea.l
00293C|addq.w|#$8, a7
00293E|move.w|d7, d0
002940|andi.w|#$8000, d0
002944|bne.b|$294e
002946|move.w|d7, d0
002948|andi.w|#$4000, d0
00294C|beq.b|$2984
00294E|movea.l|$2(a3), a4
002952|move.b|$9(a4), d0
002956|ext.w|d0
002958|andi.w|#$2, d0
00295C|beq.b|$2972
00295E|move.w|$a(a4), -(a7)
002962|move.l|#$77cd, -(a7)
002968|jsr|$4aea.l
00296E|addq.w|#$6, a7
002970|bra.b|$2984
002972|pea.l|$e(a4)
002976|move.l|#$77d6, -(a7)
00297C|jsr|$4aea.l
002982|addq.w|#$8, a7
002984|move.l|#$77de, -(a7)
00298A|jsr|$4aea.l
002990|addq.w|#$4, a7
002992|addq.w|#$1, d6
002994|bra.w|$28d2
002998|move.l|#$77e0, -(a7)
00299E|jsr|$4570.l
0029A4|addq.w|#$4, a7
0029A6|movem.l|-$14(a6), d6-d7/a3-a5
0029AC|unlk|a6
0029AE|rts|
0029B0|link.w|a6, #$0
0029B4|cmpi.w|#$5, $7f38.l
0029BC|bne.b|$29cc
0029BE|move.l|#$77e5, -(a7)
0029C4|jsr|$4570.l
0029CA|addq.w|#$4, a7
0029CC|unlk|a6
0029CE|rts|
0029D0|link.w|a6, #$fff4
0029D4|movem.l|d6-d7/a5, (a7)
0029D8|move.w|$8(a6), d7
0029DC|movea.l|$a(a6), a5
0029E0|cmpi.w|#$3a, d7
0029E4|bne.b|$29ea
0029E6|moveq|#$1, d0
0029E8|bra.b|$29ec
0029EA|clr.w|d0
0029EC|move.w|d0, d6
0029EE|tst.w|d6
0029F0|bne.b|$2a04
0029F2|cmpi.w|#$27, d7
0029F6|ble.b|$29fe
0029F8|cmpi.w|#$30, d7
0029FC|blt.b|$2a04
0029FE|cmpi.w|#$38, d7
002A02|bne.b|$2a12
002A04|move.w|d6, -(a7)
002A06|move.l|a5, -(a7)
002A08|jsr|$2d78.l
002A0E|addq.w|#$6, a7
002A10|bra.b|$2a3e
002A12|cmpi.w|#$39, d7
002A16|bne.b|$2a24
002A18|clr.w|-(a7)
002A1A|move.l|a5, -(a7)
002A1C|jsr|$2db8.l
002A22|bra.b|$2a0e
002A24|cmpi.w|#$2f, d7
002A28|ble.b|$2a3e
002A2A|cmpi.w|#$38, d7
002A2E|bge.b|$2a3e
002A30|move.w|$8(a5), d0
002A34|move.w|d0, -(a7)
002A36|jsr|$2ce8.l
002A3C|addq.w|#$2, a7
002A3E|movem.l|-$c(a6), d6-d7/a5
002A44|unlk|a6
002A46|rts|
002A48|link.w|a6, #$fff8
002A4C|movem.l|d7/a5, (a7)
002A50|movea.l|$a(a6), a5
002A54|move.w|(a5), d0
002A56|andi.w|#$3f, d0
002A5A|move.w|d0, d7
002A5C|move.w|d7, d0
002A5E|or.w|$8(a6), d0
002A62|move.w|d0, -(a7)
002A64|jsr|$2ce8.l
002A6A|addq.w|#$2, a7
002A6C|move.l|a5, -(a7)
002A6E|move.w|d7, -(a7)
002A70|jsr|$29d0.l
002A76|addq.w|#$6, a7
002A78|movem.l|-$8(a6), d7/a5
002A7E|unlk|a6
002A80|rts|
002A82|link.w|a6, #$fff8
002A86|movem.l|d7/a5, (a7)
002A8A|movea.l|$a(a6), a5
002A8E|move.w|(a5), d0
002A90|andi.w|#$3f, d0
002A94|move.w|d0, d7
002A96|move.w|d7, d0
002A98|or.w|$8(a6), d0
002A9C|move.w|d0, -(a7)
002A9E|jsr|$2ce8.l
002AA4|addq.w|#$2, a7
002AA6|cmpi.w|#$3c, d7
002AAA|bne.b|$2ad8
002AAC|move.w|$8(a6), d0
002AB0|andi.w|#$1000, d0
002AB4|beq.b|$2ac0
002AB6|move.w|$8(a6), d0
002ABA|andi.w|#$100, d0
002ABE|beq.b|$2acc
002AC0|clr.w|-(a7)
002AC2|move.l|a5, -(a7)
002AC4|jsr|$2db8.l
002ACA|bra.b|$2ae2
002ACC|clr.w|-(a7)
002ACE|move.l|a5, -(a7)
002AD0|jsr|$2d78.l
002AD6|bra.b|$2ae2
002AD8|move.l|a5, -(a7)
002ADA|move.w|d7, -(a7)
002ADC|jsr|$29d0.l
002AE2|addq.w|#$6, a7
002AE4|movem.l|-$8(a6), d7/a5
002AEA|unlk|a6
002AEC|rts|
002AEE|link.w|a6, #$fff8
002AF2|movem.l|d7/a5, (a7)
002AF6|movea.l|$a(a6), a5
002AFA|move.w|(a5), d0
002AFC|andi.w|#$3f, d0
002B00|move.w|d0, d7
002B02|move.w|d7, d0
002B04|or.w|$8(a6), d0
002B08|move.w|d0, -(a7)
002B0A|jsr|$2ce8.l
002B10|addq.w|#$2, a7
002B12|cmpi.w|#$3c, d7
002B16|bne.b|$2b3e
002B18|move.w|$8(a6), d0
002B1C|andi.w|#$c0, d0
002B20|cmpi.w|#$80, d0
002B24|bne.b|$2b32
002B26|clr.w|-(a7)
002B28|move.l|a5, -(a7)
002B2A|jsr|$2db8.l
002B30|bra.b|$2b48
002B32|clr.w|-(a7)
002B34|move.l|a5, -(a7)
002B36|jsr|$2d78.l
002B3C|bra.b|$2b48
002B3E|move.l|a5, -(a7)
002B40|move.w|d7, -(a7)
002B42|jsr|$29d0.l
002B48|addq.w|#$6, a7
002B4A|movem.l|-$8(a6), d7/a5
002B50|unlk|a6
002B52|rts|
002B54|link.w|a6, #$fff4
002B58|movem.l|d7/a4-a5, (a7)
002B5C|movea.l|$a(a6), a5
002B60|movea.l|$e(a6), a4
002B64|move.w|(a4), d0
002B66|andi.w|#$3f, d0
002B6A|move.w|d0, d7
002B6C|move.w|d7, d0
002B6E|or.w|$8(a6), d0
002B72|move.w|d0, -(a7)
002B74|jsr|$2ce8.l
002B7A|addq.w|#$2, a7
002B7C|move.w|$8(a6), d0
002B80|andi.w|#$c0, d0
002B84|cmpi.w|#$80, d0
002B88|bne.b|$2b96
002B8A|clr.w|-(a7)
002B8C|move.l|a5, -(a7)
002B8E|jsr|$2db8.l
002B94|bra.b|$2ba0
002B96|clr.w|-(a7)
002B98|move.l|a5, -(a7)
002B9A|jsr|$2d78.l
002BA0|addq.w|#$6, a7
002BA2|move.l|a4, -(a7)
002BA4|move.w|d7, -(a7)
002BA6|jsr|$29d0.l
002BAC|addq.w|#$6, a7
002BAE|movem.l|-$c(a6), d7/a4-a5
002BB4|unlk|a6
002BB6|rts|
002BB8|link.w|a6, #$fff4
002BBC|movem.l|d7/a4-a5, (a7)
002BC0|movea.l|$a(a6), a5
002BC4|movea.l|$e(a6), a4
002BC8|cmpi.w|#$2000, $8(a6)
002BCE|bne.b|$2be0
002BD0|move.w|(a5), d0
002BD2|andi.w|#$3f, d0
002BD6|cmpi.w|#$3c, d0
002BDA|bne.b|$2be0
002BDC|moveq|#$1, d0
002BDE|bra.b|$2be2
002BE0|clr.w|d0
002BE2|move.w|d0, d7
002BE4|move.w|(a5), d0
002BE6|andi.w|#$3f, d0
002BEA|or.w|d0, $8(a6)
002BEE|move.w|(a4), d0
002BF0|andi.w|#$7, d0
002BF4|lsl.w|#$8, d0
002BF6|lsl.w|#$1, d0
002BF8|or.w|d0, $8(a6)
002BFC|move.w|(a4), d0
002BFE|andi.w|#$38, d0
002C02|lsl.w|#$3, d0
002C04|or.w|d0, $8(a6)
002C08|move.w|$8(a6), -(a7)
002C0C|jsr|$2ce8.l
002C12|addq.w|#$2, a7
002C14|tst.w|d7
002C16|beq.b|$2c24
002C18|clr.w|-(a7)
002C1A|move.l|a5, -(a7)
002C1C|jsr|$2db8.l
002C22|bra.b|$2c4c
002C24|move.w|(a5), d0
002C26|andi.w|#$3f, d0
002C2A|cmpi.w|#$3c, d0
002C2E|bne.b|$2c3c
002C30|clr.w|-(a7)
002C32|move.l|a5, -(a7)
002C34|jsr|$2d78.l
002C3A|bra.b|$2c4c
002C3C|move.l|a5, -(a7)
002C3E|move.w|(a5), d0
002C40|andi.w|#$3f, d0
002C44|move.w|d0, -(a7)
002C46|jsr|$29d0.l
002C4C|addq.w|#$6, a7
002C4E|move.l|a4, -(a7)
002C50|move.w|(a4), d0
002C52|andi.w|#$3f, d0
002C56|move.w|d0, -(a7)
002C58|jsr|$29d0.l
002C5E|addq.w|#$6, a7
002C60|movem.l|-$c(a6), d7/a4-a5
002C66|unlk|a6
002C68|rts|
002C6A|link.w|a6, #$fff8
002C6E|movem.l|a4-a5, (a7)
002C72|movea.l|$a(a6), a5
002C76|movea.l|$e(a6), a4
002C7A|move.l|a4, d0
002C7C|beq.b|$2c88
002C7E|move.w|(a4), d0
002C80|andi.w|#$3f, d0
002C84|or.w|d0, $8(a6)
002C88|move.w|$8(a6), -(a7)
002C8C|jsr|$2ce8.l
002C92|addq.w|#$2, a7
002C94|clr.w|-(a7)
002C96|move.l|a5, -(a7)
002C98|jsr|$2d78.l
002C9E|addq.w|#$6, a7
002CA0|move.l|a4, d0
002CA2|beq.b|$2cb6
002CA4|move.l|a4, -(a7)
002CA6|move.w|(a4), d0
002CA8|andi.w|#$3f, d0
002CAC|move.w|d0, -(a7)
002CAE|jsr|$29d0.l
002CB4|addq.w|#$6, a7
002CB6|movem.l|-$8(a6), a4-a5
002CBC|unlk|a6
002CBE|rts|
002CC0|link.w|a6, #$0
002CC4|tst.w|$7f3c.l
002CCA|beq.b|$2cde
002CCC|jsr|$29b0.l
002CD2|move.w|$8(a6), -(a7)
002CD6|jsr|$35f2.l
002CDC|addq.w|#$2, a7
002CDE|addq.l|#$1, $7f08.l
002CE4|unlk|a6
002CE6|rts|
002CE8|link.w|a6, #$0
002CEC|tst.w|$7f3c.l
002CF2|beq.b|$2d06
002CF4|jsr|$29b0.l
002CFA|move.w|$8(a6), -(a7)
002CFE|jsr|$3618.l
002D04|addq.w|#$2, a7
002D06|addq.l|#$2, $7f08.l
002D0C|unlk|a6
002D0E|rts|
002D10|link.w|a6, #$0
002D14|tst.w|$7f3c.l
002D1A|beq.b|$2d2e
002D1C|jsr|$29b0.l
002D22|move.l|$8(a6), -(a7)
002D26|jsr|$363e.l
002D2C|addq.w|#$4, a7
002D2E|addq.l|#$4, $7f08.l
002D34|unlk|a6
002D36|rts|
002D38|link.w|a6, #$fffc
002D3C|movem.l|a5, (a7)
002D40|movea.l|$8(a6), a5
002D44|tst.w|$7f3c.l
002D4A|beq.b|$2d68
002D4C|jsr|$29b0.l
002D52|move.w|$c(a6), -(a7)
002D56|move.w|$8(a5), d0
002D5A|move.w|d0, -(a7)
002D5C|move.l|$2(a5), -(a7)
002D60|jsr|$3664.l
002D66|addq.w|#$8, a7
002D68|addq.l|#$1, $7f08.l
002D6E|movem.l|-$4(a6), a5
002D74|unlk|a6
002D76|rts|
002D78|link.w|a6, #$fffc
002D7C|movem.l|a5, (a7)
002D80|movea.l|$8(a6), a5
002D84|tst.w|$7f3c.l
002D8A|beq.b|$2da8
002D8C|jsr|$29b0.l
002D92|move.w|$c(a6), -(a7)
002D96|move.w|$8(a5), d0
002D9A|move.w|d0, -(a7)
002D9C|move.l|$2(a5), -(a7)
002DA0|jsr|$36b8.l
002DA6|addq.w|#$8, a7
002DA8|addq.l|#$2, $7f08.l
002DAE|movem.l|-$4(a6), a5
002DB4|unlk|a6
002DB6|rts|
002DB8|link.w|a6, #$fffc
002DBC|movem.l|a5, (a7)
002DC0|movea.l|$8(a6), a5
002DC4|tst.w|$7f3c.l
002DCA|beq.b|$2de8
002DCC|jsr|$29b0.l
002DD2|move.w|$c(a6), -(a7)
002DD6|move.l|$6(a5), -(a7)
002DDA|move.l|$2(a5), -(a7)
002DDE|jsr|$370c.l
002DE4|lea.l|$a(a7), a7
002DE8|addq.l|#$4, $7f08.l
002DEE|movem.l|-$4(a6), a5
002DF4|unlk|a6
002DF6|rts|
002DF8|link.w|a6, #$0
002DFC|tst.w|$7f3c.l
002E02|beq.b|$2e10
002E04|move.w|$8(a6), -(a7)
002E08|jsr|$38c6.l
002E0E|addq.w|#$2, a7
002E10|unlk|a6
002E12|rts|
002E14|link.w|a6, #$fffc
002E18|movem.l|a5, (a7)
002E1C|movea.l|$8(a6), a5
002E20|move.w|(a5), d0
002E22|andi.w|#$3000, d0
002E26|beq.b|$2e2e
002E28|move.l|$6(a5), d0
002E2C|bra.b|$2e30
002E2E|clr.l|d0
002E30|movem.l|-$4(a6), a5
002E36|unlk|a6
002E38|rts|
002E3A|link.w|a6, #$0
002E3E|move.l|$7d4e.l, d0
002E44|andi.l|#$1, d0
002E4A|beq.b|$2e8c
002E4C|move.b|$7d46.l, d0
002E52|ext.w|d0
002E54|andi.w|#$2, d0
002E58|beq.b|$2e70
002E5A|moveq|#$14, d0
002E5C|move.w|d0, -(a7)
002E5E|jsr|$4286.l
002E64|addq.w|#$2, a7
002E66|clr.w|-(a7)
002E68|jsr|$4286.l
002E6E|bra.b|$2e8a
002E70|cmpi.w|#$5, $7d4a.l
002E78|bne.b|$2e82
002E7A|addq.l|#$1, $7d4e.l
002E80|bra.b|$2e8c
002E82|clr.w|-(a7)
002E84|jsr|$35f2.l
002E8A|addq.w|#$2, a7
002E8C|unlk|a6
002E8E|rts|
002E90|link.w|a6, #$ffee
002E94|movem.l|d7/a5, (a7)
002E98|move.b|$7d46.l, d0
002E9E|ext.w|d0
002EA0|andi.w|#$2, d0
002EA4|beq.w|$2f8a
002EA8|move.w|$7f3e.l, d0
002EAE|neg.w|d0
002EB0|move.w|d0, -(a7)
002EB2|move.w|#$103c, -(a7)
002EB6|moveq|#$e, d0
002EB8|move.w|d0, -(a7)
002EBA|move.w|#$85, -(a7)
002EBE|jsr|$47a6.l
002EC4|addq.w|#$8, a7
002EC6|move.b|$7d48.l, d0
002ECC|ext.w|d0
002ECE|andi.w|#$1, d0
002ED2|beq.b|$2ee8
002ED4|moveq|#$80, d0
002ED6|move.w|d0, -(a7)
002ED8|move.w|#$102f, -(a7)
002EDC|moveq|#$54, d0
002EDE|move.w|d0, -(a7)
002EE0|jsr|$477a.l
002EE6|addq.w|#$6, a7
002EE8|tst.w|$7f40.l
002EEE|beq.b|$2f0a
002EF0|moveq|#$17, d0
002EF2|move.w|d0, -(a7)
002EF4|move.w|$7f40.l, -(a7)
002EFA|move.w|#$103c, -(a7)
002EFE|move.w|#$86, -(a7)
002F02|jsr|$47a6.l
002F08|addq.w|#$8, a7
002F0A|move.b|$7d46.l, d0
002F10|ext.w|d0
002F12|andi.w|#$80, d0
002F16|beq.w|$30ba
002F1A|moveq|#$5, d0
002F1C|move.w|d0, -(a7)
002F1E|jsr|$184c.l
002F24|addq.w|#$2, a7
002F26|moveq|#$2, d0
002F28|move.w|d0, -(a7)
002F2A|jsr|$4286.l
002F30|addq.w|#$2, a7
002F32|jsr|$4376.l
002F38|move.w|d0, d7
002F3A|move.w|d0, -(a7)
002F3C|jsr|$42ee.l
002F42|addq.w|#$2, a7
002F44|moveq|#$c, d0
002F46|move.w|d0, -(a7)
002F48|jsr|$317c.l
002F4E|addq.w|#$2, a7
002F50|clr.w|-(a7)
002F52|jsr|$184c.l
002F58|addq.w|#$2, a7
002F5A|moveq|#$8, d0
002F5C|move.w|d0, -(a7)
002F5E|move.w|d7, -(a7)
002F60|move.w|#$403c, -(a7)
002F64|moveq|#$29, d0
002F66|move.w|d0, -(a7)
002F68|jsr|$47a6.l
002F6E|addq.w|#$8, a7
002F70|move.l|#$77f2, -(a7)
002F76|move.w|#$8039, -(a7)
002F7A|moveq|#$64, d0
002F7C|move.w|d0, -(a7)
002F7E|jsr|$477a.l
002F84|addq.w|#$8, a7
002F86|bra.w|$30ba
002F8A|move.w|#$4e56, -(a7)
002F8E|jsr|$3618.l
002F94|addq.w|#$2, a7
002F96|move.w|$7f3e.l, d0
002F9C|neg.w|d0
002F9E|move.w|d0, -(a7)
002FA0|jsr|$3618.l
002FA6|addq.w|#$2, a7
002FA8|move.b|$7d48.l, d0
002FAE|ext.w|d0
002FB0|andi.w|#$1, d0
002FB4|beq.b|$2fce
002FB6|move.w|#$4a6f, -(a7)
002FBA|jsr|$3618.l
002FC0|addq.w|#$2, a7
002FC2|moveq|#$80, d0
002FC4|move.w|d0, -(a7)
002FC6|jsr|$3618.l
002FCC|addq.w|#$2, a7
002FCE|tst.w|$7f40.l
002FD4|beq.b|$2ff0
002FD6|move.w|#$48d7, -(a7)
002FDA|jsr|$3618.l
002FE0|addq.w|#$2, a7
002FE2|move.w|$7f40.l, -(a7)
002FE8|jsr|$3618.l
002FEE|addq.w|#$2, a7
002FF0|move.b|$7d46.l, d0
002FF6|ext.w|d0
002FF8|andi.w|#$80, d0
002FFC|beq.w|$30ba
003000|tst.l|$77ea.l
003006|bne.b|$3030
003008|clr.w|-(a7)
00300A|move.l|#$77f9, -(a7)
003010|jsr|$110.l
003016|addq.w|#$6, a7
003018|move.l|d0, $77ea.l
00301E|move.w|#$8039, $7f42.l
003026|move.l|$77ea.l, $7f44.l
003030|moveq|#$5, d0
003032|move.w|d0, -(a7)
003034|jsr|$184c.l
00303A|addq.w|#$2, a7
00303C|moveq|#$1, d0
00303E|move.w|d0, -(a7)
003040|jsr|$4376.l
003046|move.w|d0, -(a7)
003048|jsr|$21c.l
00304E|addq.w|#$4, a7
003050|movea.l|d0, a5
003052|move.w|$7d4a.l, d0
003058|move.b|d0, $8(a5)
00305C|move.l|$7d4e.l, $4(a5)
003064|moveq|#$c, d0
003066|move.w|d0, -(a7)
003068|jsr|$317c.l
00306E|addq.w|#$2, a7
003070|clr.w|-(a7)
003072|jsr|$184c.l
003078|addq.w|#$2, a7
00307A|move.w|#$207c, -(a7)
00307E|jsr|$3618.l
003084|addq.w|#$2, a7
003086|move.w|#$4039, -$a(a6)
00308C|move.l|a5, -$8(a6)
003090|clr.w|-(a7)
003092|pea.l|-$a(a6)
003096|jsr|$370c.l
00309C|addq.w|#$6, a7
00309E|move.w|#$4eb9, -(a7)
0030A2|jsr|$3618.l
0030A8|addq.w|#$2, a7
0030AA|clr.w|-(a7)
0030AC|move.l|#$7f42, -(a7)
0030B2|jsr|$370c.l
0030B8|addq.w|#$6, a7
0030BA|movem.l|-$12(a6), d7/a5
0030C0|unlk|a6
0030C2|rts|
0030C4|link.w|a6, #$0
0030C8|move.b|$7d46.l, d0
0030CE|ext.w|d0
0030D0|andi.w|#$2, d0
0030D4|beq.b|$312c
0030D6|tst.w|$7f40.l
0030DC|beq.b|$3104
0030DE|move.w|$7f40.l, -(a7)
0030E4|move.w|#$103c, -(a7)
0030E8|move.w|$7f3e.l, d0
0030EE|neg.w|d0
0030F0|move.w|d0, -(a7)
0030F2|move.w|#$102e, -(a7)
0030F6|move.w|#$86, -(a7)
0030FA|jsr|$47a6.l
003100|lea.l|$a(a7), a7
003104|moveq|#$e, d0
003106|move.w|d0, -(a7)
003108|move.w|#$88, -(a7)
00310C|jsr|$477a.l
003112|addq.w|#$4, a7
003114|moveq|#$c, d0
003116|move.w|d0, -(a7)
003118|jsr|$4286.l
00311E|addq.w|#$2, a7
003120|move.w|#$87, -(a7)
003124|jsr|$4286.l
00312A|bra.b|$3176
00312C|tst.w|$7f40.l
003132|beq.b|$3160
003134|move.w|#$4cee, -(a7)
003138|jsr|$3618.l
00313E|addq.w|#$2, a7
003140|move.w|$7f40.l, -(a7)
003146|jsr|$3618.l
00314C|addq.w|#$2, a7
00314E|move.w|$7f3e.l, d0
003154|neg.w|d0
003156|move.w|d0, -(a7)
003158|jsr|$3618.l
00315E|addq.w|#$2, a7
003160|move.w|#$4e5e, -(a7)
003164|jsr|$3618.l
00316A|addq.w|#$2, a7
00316C|move.w|#$4e75, -(a7)
003170|jsr|$3618.l
003176|addq.w|#$2, a7
003178|unlk|a6
00317A|rts|
00317C|link.w|a6, #$fffc
003180|movem.l|d7, (a7)
003184|move.w|$8(a6), d7
003188|move.b|$7d46.l, d0
00318E|ext.w|d0
003190|andi.w|#$2, d0
003194|beq.b|$31ae
003196|moveq|#$6, d0
003198|move.w|d0, -(a7)
00319A|jsr|$4286.l
0031A0|addq.w|#$2, a7
0031A2|move.w|d7, -(a7)
0031A4|jsr|$42ee.l
0031AA|addq.w|#$2, a7
0031AC|bra.b|$31d8
0031AE|cmpi.w|#$5, $7d4a.l
0031B6|bne.b|$31c4
0031B8|move.w|d7, d0
0031BA|ext.l|d0
0031BC|add.l|d0, $7d4e.l
0031C2|bra.b|$31d8
0031C4|move.w|d7, d0
0031C6|subq.w|#$1, d7
0031C8|tst.w|d0
0031CA|beq.b|$31d8
0031CC|clr.w|-(a7)
0031CE|jsr|$35f2.l
0031D4|addq.w|#$2, a7
0031D6|bra.b|$31c4
0031D8|movem.l|-$4(a6), d7
0031DE|unlk|a6
0031E0|rts|
0031E2|link.w|a6, #$fff8
0031E6|movem.l|d7, (a7)
0031EA|move.w|$8(a6), d7
0031EE|jsr|$4270.l
0031F4|move.w|d0, -$4(a6)
0031F8|move.b|$7d46.l, d0
0031FE|ext.w|d0
003200|andi.w|#$2, d0
003204|beq.b|$3220
003206|moveq|#$1b, d0
003208|move.w|d0, -(a7)
00320A|jsr|$4286.l
003210|addq.w|#$2, a7
003212|move.w|-$4(a6), -(a7)
003216|jsr|$43e6.l
00321C|addq.w|#$2, a7
00321E|bra.b|$322e
003220|move.w|-$4(a6), -(a7)
003224|clr.w|-(a7)
003226|jsr|$37e2.l
00322C|addq.w|#$4, a7
00322E|cmpi.w|#$1d, -$4(a6)
003234|beq.b|$323e
003236|cmpi.w|#$1e, -$4(a6)
00323C|bne.b|$3286
00323E|tst.w|d7
003240|bne.b|$3278
003242|move.b|$7d46.l, d0
003248|ext.w|d0
00324A|andi.w|#$2, d0
00324E|beq.b|$326a
003250|moveq|#$1a, d0
003252|move.w|d0, -(a7)
003254|jsr|$4286.l
00325A|addq.w|#$2, a7
00325C|move.w|$7f96.l, -(a7)
003262|jsr|$42ee.l
003268|bra.b|$3284
00326A|move.w|$7f96.l, -(a7)
003270|jsr|$38be.l
003276|bra.b|$3284
003278|move.w|$7f96.l, -(a7)
00327E|jsr|$3296.l
003284|addq.w|#$2, a7
003286|addq.w|#$1, $7f96.l
00328C|movem.l|-$8(a6), d7
003292|unlk|a6
003294|rts|
003296|link.w|a6, #$fffc
00329A|movem.l|a5, (a7)
00329E|moveq|#$1, d0
0032A0|move.w|d0, -(a7)
0032A2|jsr|$33e0.l
0032A8|addq.w|#$2, a7
0032AA|movea.l|d0, a5
0032AC|move.l|$7e56.l, $4(a5)
0032B4|move.w|$8(a6), $a(a5)
0032BA|tst.l|$7f56.l
0032C0|beq.b|$32d4
0032C2|movea.l|$7f56.l, a0
0032C8|move.l|$7e56.l, d0
0032CE|cmp.l|$4(a0), d0
0032D2|beq.b|$32e2
0032D4|move.l|$7f56.l, (a5)
0032DA|move.l|a5, $7f56.l
0032E0|bra.b|$32f8
0032E2|move.l|$7f56.l, -(a7)
0032E8|move.l|a5, -(a7)
0032EA|jsr|$3302.l
0032F0|addq.w|#$8, a7
0032F2|move.l|d0, $7f56.l
0032F8|movem.l|-$4(a6), a5
0032FE|unlk|a6
003300|rts|
003302|link.w|a6, #$ffea
003306|movem.l|a3-a5, (a7)
00330A|movea.l|$8(a6), a0
00330E|move.w|$8(a0), d0
003312|move.w|d0, -$6(a6)
003316|movea.l|$c(a6), a0
00331A|move.w|$8(a0), d0
00331E|move.w|d0, -$8(a6)
003322|move.w|-$8(a6), d0
003326|add.w|-$6(a6), d0
00332A|move.w|d0, -$a(a6)
00332E|move.w|-$a(a6), -(a7)
003332|jsr|$33e0.l
003338|addq.w|#$2, a7
00333A|move.l|d0, -$4(a6)
00333E|movea.l|$c(a6), a0
003342|move.l|(a0), d0
003344|movea.l|-$4(a6), a0
003348|move.l|d0, (a0)
00334A|movea.l|$c(a6), a0
00334E|move.l|$4(a0), d0
003352|movea.l|-$4(a6), a0
003356|move.l|d0, $4(a0)
00335A|move.l|-$4(a6), d0
00335E|move.l|d0, -(a7)
003360|move.w|#$a, d0
003364|ext.l|d0
003366|add.l|d0, (a7)
003368|move.l|(a7)+, d0
00336A|movea.l|d0, a3
00336C|move.l|$8(a6), d0
003370|move.l|d0, -(a7)
003372|move.w|#$a, d0
003376|ext.l|d0
003378|add.l|d0, (a7)
00337A|move.l|(a7)+, d0
00337C|movea.l|d0, a5
00337E|move.l|$c(a6), d0
003382|move.l|d0, -(a7)
003384|move.w|#$a, d0
003388|ext.l|d0
00338A|add.l|d0, (a7)
00338C|move.l|(a7)+, d0
00338E|movea.l|d0, a4
003390|subq.w|#$1, -$a(a6)
003394|blt.b|$33ba
003396|tst.w|-$6(a6)
00339A|bne.b|$33a4
00339C|move.w|(a4)+, (a3)+
00339E|subq.w|#$1, -$8(a6)
0033A2|bra.b|$3390
0033A4|tst.w|-$8(a6)
0033A8|bne.b|$33b2
0033AA|move.w|(a5)+, (a3)+
0033AC|subq.w|#$1, -$6(a6)
0033B0|bra.b|$3390
0033B2|move.w|(a4), d0
0033B4|cmp.w|(a5), d0
0033B6|bge.b|$33aa
0033B8|bra.b|$339c
0033BA|move.l|$8(a6), -(a7)
0033BE|jsr|$4a08.l
0033C4|addq.w|#$4, a7
0033C6|move.l|$c(a6), -(a7)
0033CA|jsr|$4a08.l
0033D0|addq.w|#$4, a7
0033D2|move.l|-$4(a6), d0
0033D6|movem.l|-$16(a6), a3-a5
0033DC|unlk|a6
0033DE|rts|
0033E0|link.w|a6, #$fff4
0033E4|movem.l|d6-d7/a5, (a7)
0033E8|move.w|$8(a6), d7
0033EC|move.w|d7, d0
0033EE|lsl.w|#$1, d0
0033F0|move.w|d0, d6
0033F2|addi.w|#$a, d6
0033F6|move.w|d6, -(a7)
0033F8|jsr|$49f0.l
0033FE|addq.w|#$2, a7
003400|movea.l|d0, a5
003402|move.l|a5, d0
003404|bne.b|$3414
003406|move.l|#$7800, -(a7)
00340C|jsr|$46fe.l
003412|addq.w|#$4, a7
003414|clr.l|(a5)
003416|clr.l|$4(a5)
00341A|move.w|d7, $8(a5)
00341E|move.l|a5, d0
003420|movem.l|-$c(a6), d6-d7/a5
003426|unlk|a6
003428|rts|
00342A|link.w|a6, #$ffec
00342E|movem.l|a3-a5, (a7)
003432|clr.w|-$2(a6)
003436|movea.l|$7f56.l, a5
00343C|clr.l|$7f56.l
003442|move.l|a5, d0
003444|beq.w|$34c8
003448|movea.l|$4(a5), a0
00344C|move.l|(a0), d0
00344E|move.l|d0, $4(a5)
003452|move.l|d0, -$8(a6)
003456|movea.l|-$8(a6), a0
00345A|move.w|$8(a0), d0
00345E|move.w|d0, -$4(a6)
003462|cmpi.w|#$17, d0
003466|bne.b|$3474
003468|movea.l|-$8(a6), a0
00346C|move.w|$a(a0), d0
003470|move.w|d0, -$2(a6)
003474|tst.w|-$2(a6)
003478|bne.b|$3448
00347A|cmpi.w|#$7, -$4(a6)
003480|beq.b|$349a
003482|cmpi.w|#$8, -$4(a6)
003488|beq.b|$349a
00348A|cmpi.w|#$c, -$4(a6)
003490|beq.b|$349a
003492|cmpi.w|#$b, -$4(a6)
003498|bne.b|$3448
00349A|movea.l|(a5), a4
00349C|clr.l|(a5)
00349E|move.l|-$8(a6), -(a7)
0034A2|jsr|$34d2.l
0034A8|addq.w|#$4, a7
0034AA|movea.l|d0, a3
0034AC|tst.l|(a3)
0034AE|beq.b|$34be
0034B0|move.l|(a3), -(a7)
0034B2|move.l|a5, -(a7)
0034B4|jsr|$3302.l
0034BA|addq.w|#$8, a7
0034BC|bra.b|$34c0
0034BE|move.l|a5, d0
0034C0|move.l|d0, (a3)
0034C2|movea.l|a4, a5
0034C4|bra.w|$3442
0034C8|movem.l|-$14(a6), a3-a5
0034CE|unlk|a6
0034D0|rts|
0034D2|link.w|a6, #$fff4
0034D6|movem.l|a3-a5, (a7)
0034DA|movea.l|$8(a6), a5
0034DE|move.w|a5, d0
0034E0|asr.w|#$4, d0
0034E2|andi.w|#$f, d0
0034E6|ext.l|d0
0034E8|lsl.l|#$2, d0
0034EA|addi.l|#$7f56, d0
0034F0|movea.l|d0, a3
0034F2|movea.l|(a3), a4
0034F4|move.l|a4, d0
0034F6|beq.b|$3504
0034F8|move.l|$4(a4), d0
0034FC|cmp.l|a5, d0
0034FE|beq.b|$3504
003500|movea.l|a4, a3
003502|bra.b|$34f2
003504|move.l|a3, d0
003506|movem.l|-$c(a6), a3-a5
00350C|unlk|a6
00350E|rts|
003510|link.w|a6, #$fff4
003514|movem.l|a3-a5, (a7)
003518|move.l|$8(a6), -(a7)
00351C|jsr|$34d2.l
003522|addq.w|#$4, a7
003524|movea.l|d0, a4
003526|movea.l|(a4), a5
003528|move.l|a5, d0
00352A|beq.b|$355a
00352C|move.l|(a5), (a4)
00352E|move.l|$c(a6), -(a7)
003532|jsr|$34d2.l
003538|addq.w|#$4, a7
00353A|movea.l|d0, a3
00353C|tst.l|(a3)
00353E|bne.b|$354c
003540|clr.l|(a5)
003542|move.l|$c(a6), $4(a5)
003548|move.l|a5, (a3)
00354A|bra.b|$355a
00354C|move.l|(a3), -(a7)
00354E|move.l|a5, -(a7)
003550|jsr|$3302.l
003556|addq.w|#$8, a7
003558|move.l|d0, (a3)
00355A|movem.l|-$c(a6), a3-a5
003560|unlk|a6
003562|rts|
003564|link.w|a6, #$fff4
003568|movem.l|a3-a5, (a7)
00356C|move.l|$8(a6), -(a7)
003570|jsr|$34d2.l
003576|addq.w|#$4, a7
003578|movea.l|d0, a4
00357A|movea.l|(a4), a5
00357C|move.l|a5, d0
00357E|beq.b|$35c8
003580|lea.l|$a(a5), a3
003584|subq.w|#$1, $8(a5)
003588|blt.b|$35bc
00358A|move.b|$7d46.l, d0
003590|ext.w|d0
003592|andi.w|#$2, d0
003596|beq.b|$35ae
003598|moveq|#$1a, d0
00359A|move.w|d0, -(a7)
00359C|jsr|$4286.l
0035A2|addq.w|#$2, a7
0035A4|move.w|(a3), -(a7)
0035A6|jsr|$42ee.l
0035AC|bra.b|$35b6
0035AE|move.w|(a3), -(a7)
0035B0|jsr|$38be.l
0035B6|addq.w|#$2, a7
0035B8|addq.l|#$2, a3
0035BA|bra.b|$3584
0035BC|move.l|(a5), (a4)
0035BE|move.l|a5, -(a7)
0035C0|jsr|$4a08.l
0035C6|addq.w|#$4, a7
0035C8|movem.l|-$c(a6), a3-a5
0035CE|unlk|a6
0035D0|rts|
0035D2|link.w|a6, #$0
0035D6|moveq|#$1, d0
0035D8|move.w|d0, -(a7)
0035DA|jsr|$4286.l
0035E0|addq.w|#$2, a7
0035E2|move.w|$8(a6), -(a7)
0035E6|jsr|$4286.l
0035EC|addq.w|#$2, a7
0035EE|unlk|a6
0035F0|rts|
0035F2|link.w|a6, #$0
0035F6|moveq|#$2, d0
0035F8|move.w|d0, -(a7)
0035FA|jsr|$4286.l
003600|addq.w|#$2, a7
003602|move.w|$8(a6), -(a7)
003606|jsr|$4286.l
00360C|addq.w|#$2, a7
00360E|addq.l|#$1, $7d4e.l
003614|unlk|a6
003616|rts|
003618|link.w|a6, #$0
00361C|moveq|#$3, d0
00361E|move.w|d0, -(a7)
003620|jsr|$4286.l
003626|addq.w|#$2, a7
003628|move.w|$8(a6), -(a7)
00362C|jsr|$42ee.l
003632|addq.w|#$2, a7
003634|addq.l|#$2, $7d4e.l
00363A|unlk|a6
00363C|rts|
00363E|link.w|a6, #$0
003642|moveq|#$4, d0
003644|move.w|d0, -(a7)
003646|jsr|$4286.l
00364C|addq.w|#$2, a7
00364E|move.l|$8(a6), -(a7)
003652|jsr|$4346.l
003658|addq.w|#$4, a7
00365A|addq.l|#$4, $7d4e.l
003660|unlk|a6
003662|rts|
003664|link.w|a6, #$fff8
003668|movem.l|d7/a5, (a7)
00366C|movea.l|$8(a6), a5
003670|moveq|#$2, d7
003672|move.l|a5, d0
003674|beq.b|$367a
003676|ori.w|#$10, d7
00367A|tst.w|$e(a6)
00367E|beq.b|$3684
003680|ori.w|#$8, d7
003684|move.w|d7, -(a7)
003686|jsr|$4286.l
00368C|addq.w|#$2, a7
00368E|move.w|$c(a6), -(a7)
003692|jsr|$4286.l
003698|addq.w|#$2, a7
00369A|move.l|a5, d0
00369C|beq.b|$36a8
00369E|move.l|a5, -(a7)
0036A0|jsr|$4346.l
0036A6|addq.w|#$4, a7
0036A8|addq.l|#$1, $7d4e.l
0036AE|movem.l|-$8(a6), d7/a5
0036B4|unlk|a6
0036B6|rts|
0036B8|link.w|a6, #$fff8
0036BC|movem.l|d7/a5, (a7)
0036C0|movea.l|$8(a6), a5
0036C4|moveq|#$3, d7
0036C6|move.l|a5, d0
0036C8|beq.b|$36ce
0036CA|ori.w|#$10, d7
0036CE|tst.w|$e(a6)
0036D2|beq.b|$36d8
0036D4|ori.w|#$8, d7
0036D8|move.w|d7, -(a7)
0036DA|jsr|$4286.l
0036E0|addq.w|#$2, a7
0036E2|move.w|$c(a6), -(a7)
0036E6|jsr|$42ee.l
0036EC|addq.w|#$2, a7
0036EE|move.l|a5, d0
0036F0|beq.b|$36fc
0036F2|move.l|a5, -(a7)
0036F4|jsr|$4346.l
0036FA|addq.w|#$4, a7
0036FC|addq.l|#$2, $7d4e.l
003702|movem.l|-$8(a6), d7/a5
003708|unlk|a6
00370A|rts|
00370C|link.w|a6, #$fff8
003710|movem.l|d7/a5, (a7)
003714|movea.l|$8(a6), a5
003718|moveq|#$4, d7
00371A|move.l|a5, d0
00371C|beq.b|$3722
00371E|ori.w|#$10, d7
003722|tst.w|$10(a6)
003726|beq.b|$372c
003728|ori.w|#$8, d7
00372C|move.w|d7, -(a7)
00372E|jsr|$4286.l
003734|addq.w|#$2, a7
003736|move.l|$c(a6), -(a7)
00373A|jsr|$4346.l
003740|addq.w|#$4, a7
003742|move.l|a5, d0
003744|beq.b|$3750
003746|move.l|a5, -(a7)
003748|jsr|$4346.l
00374E|addq.w|#$4, a7
003750|addq.l|#$4, $7d4e.l
003756|movem.l|-$8(a6), d7/a5
00375C|unlk|a6
00375E|rts|
003760|link.w|a6, #$0
003764|move.w|$8(a6), -(a7)
003768|jsr|$35f2.l
00376E|addq.w|#$2, a7
003770|unlk|a6
003772|rts|
003774|link.w|a6, #$0
003778|move.w|$8(a6), -(a7)
00377C|jsr|$3618.l
003782|addq.w|#$2, a7
003784|unlk|a6
003786|rts|
003788|link.w|a6, #$0
00378C|moveq|#$5, d0
00378E|move.w|d0, -(a7)
003790|jsr|$4286.l
003796|addq.w|#$2, a7
003798|addq.l|#$2, $7d4e.l
00379E|unlk|a6
0037A0|rts|
0037A2|link.w|a6, #$0
0037A6|moveq|#$6, d0
0037A8|move.w|d0, -(a7)
0037AA|jsr|$4286.l
0037B0|addq.w|#$2, a7
0037B2|addq.l|#$2, $7d4e.l
0037B8|unlk|a6
0037BA|rts|
0037BC|link.w|a6, #$0
0037C0|moveq|#$7, d0
0037C2|move.w|d0, -(a7)
0037C4|jsr|$4286.l
0037CA|addq.w|#$2, a7
0037CC|move.l|$8(a6), -(a7)
0037D0|jsr|$4346.l
0037D6|addq.w|#$4, a7
0037D8|addq.l|#$2, $7d4e.l
0037DE|unlk|a6
0037E0|rts|
0037E2|link.w|a6, #$fffc
0037E6|movem.l|d7, (a7)
0037EA|move.w|$a(a6), d7
0037EE|jsr|$42c6.l
0037F4|cmpi.w|#$1f, d7
0037F8|blt.b|$3812
0037FA|cmpi.w|#$26, d7
0037FE|blt.b|$380c
003800|jsr|$4270.l
003806|jsr|$4270.l
00380C|jsr|$42c6.l
003812|move.w|#$80, -(a7)
003816|move.l|#$7cc4, -(a7)
00381C|jsr|$438a.l
003822|addq.w|#$6, a7
003824|jsr|$4270.l
00382A|move.w|d0, d7
00382C|cmpi.w|#$15, d7
003830|bge.b|$389a
003832|cmpi.w|#$12, d7
003836|bge.b|$383e
003838|jsr|$42c6.l
00383E|cmpi.w|#$12, d7
003842|bne.b|$3872
003844|addq.w|#$1, $8(a6)
003848|jsr|$42c6.l
00384E|move.w|d0, d7
003850|tst.w|d7
003852|ble.b|$386c
003854|jsr|$4270.l
00385A|move.w|d0, -(a7)
00385C|move.w|$8(a6), -(a7)
003860|jsr|$37e2.l
003866|addq.w|#$4, a7
003868|subq.w|#$1, d7
00386A|bra.b|$3850
00386C|subq.w|#$1, $8(a6)
003870|bra.b|$38ac
003872|cmpi.w|#$13, d7
003876|bne.b|$3892
003878|jsr|$42c6.l
00387E|move.w|#$80, -(a7)
003882|move.l|#$7cc4, -(a7)
003888|jsr|$438a.l
00388E|addq.w|#$6, a7
003890|bra.b|$38ac
003892|cmpi.w|#$c, d7
003896|bge.b|$3824
003898|bra.b|$38ac
00389A|move.w|d7, -(a7)
00389C|move.l|#$780c, -(a7)
0038A2|jsr|$4570.l
0038A8|bra.w|$3822
0038AC|movem.l|-$4(a6), d7
0038B2|unlk|a6
0038B4|rts|
0038B6|link.w|a6, #$0
0038BA|unlk|a6
0038BC|rts|
0038BE|link.w|a6, #$0
0038C2|unlk|a6
0038C4|rts|
0038C6|link.w|a6, #$0
0038CA|unlk|a6
0038CC|rts|
0038CE|link.w|a6, #$0
0038D2|move.l|#$7fd0, $81d0.l
0038DC|move.l|#$80d0, $81d4.l
0038E6|unlk|a6
0038E8|rts|
0038EA|link.w|a6, #$0
0038EE|move.b|$7d46.l, d0
0038F4|ext.w|d0
0038F6|andi.w|#$2, d0
0038FA|bne.b|$3906
0038FC|clr.w|-(a7)
0038FE|jsr|$4286.l
003904|addq.w|#$2, a7
003906|unlk|a6
003908|rts|
00390A|link.w|a6, #$ffb4
00390E|movem.l|d3-d7/a3-a5, (a7)
003912|move.b|$7d46.l, d0
003918|ext.w|d0
00391A|andi.w|#$1, d0
00391E|beq.b|$3924
003920|moveq|#$3, d0
003922|bra.b|$3926
003924|moveq|#$4, d0
003926|move.b|d0, $7809.l
00392C|clr.l|d5
00392E|clr.w|-$4(a6)
003932|moveq|#$30, d4
003934|movea.l|#$7e84, a4
00393A|cmpa.l|#$7ec0, a4
003940|bhi.w|$3a38
003944|cmpa.l|#$7e90, a4
00394A|beq.w|$3a2c
00394E|cmpa.l|#$7ea8, a4
003954|beq.w|$3a2c
003958|move.l|d5, $4(a4)
00395C|move.l|(a4), -(a7)
00395E|jsr|$425e.l
003964|addq.w|#$4, a7
003966|move.l|d0, -$8(a6)
00396A|add.l|-$8(a6), d5
00396E|cmpa.l|#$7ec0, a4
003974|beq.b|$397e
003976|move.l|d4, $8(a4)
00397A|add.l|-$8(a6), d4
00397E|cmpa.l|#$7e84, a4
003984|bne.b|$39b4
003986|move.l|d5, $7e94.l
00398C|move.l|$7e90.l, -(a7)
003992|jsr|$425e.l
003998|addq.w|#$4, a7
00399A|move.l|d0, -$c(a6)
00399E|add.l|-$c(a6), d5
0039A2|move.l|d4, $7e98.l
0039A8|add.l|-$c(a6), d4
0039AC|move.l|-$c(a6), d0
0039B0|add.l|d0, -$8(a6)
0039B4|move.b|$7d46.l, d0
0039BA|ext.w|d0
0039BC|andi.w|#$1, d0
0039C0|beq.b|$39ca
0039C2|cmpa.l|#$7e9c, a4
0039C8|beq.b|$39e0
0039CA|move.b|$7d46.l, d0
0039D0|ext.w|d0
0039D2|andi.w|#$1, d0
0039D6|bne.b|$3a0e
0039D8|cmpa.l|#$7eb4, a4
0039DE|bne.b|$3a0e
0039E0|move.l|d5, $7eac.l
0039E6|move.l|$7ea8.l, -(a7)
0039EC|jsr|$425e.l
0039F2|addq.w|#$4, a7
0039F4|move.l|d0, -$c(a6)
0039F8|add.l|-$c(a6), d5
0039FC|move.l|d4, $7eb0.l
003A02|add.l|-$c(a6), d4
003A06|move.l|-$c(a6), d0
003A0A|add.l|d0, -$8(a6)
003A0E|movea.w|-$4(a6), a0
003A12|adda.l|#$7806, a0
003A18|move.b|(a0), d0
003A1A|ext.w|d0
003A1C|ext.l|d0
003A1E|lsl.l|#$2, d0
003A20|movea.l|d0, a0
003A22|adda.l|#$7fa0, a0
003A28|move.l|-$8(a6), (a0)
003A2C|addq.w|#$1, -$4(a6)
003A30|adda.w|#$c, a4
003A34|bra.w|$393a
003A38|clr.w|-(a7)
003A3A|move.l|d4, -(a7)
003A3C|move.l|$7c3e.l, -(a7)
003A42|jsr|$52ce.l
003A48|lea.l|$a(a7), a7
003A4C|clr.l|$7fbc.l
003A52|clr.w|-$12(a6)
003A56|clr.w|-$14(a6)
003A5A|cmpi.w|#$40, -$14(a6)
003A60|bge.w|$3b66
003A64|move.w|-$14(a6), d1
003A68|ext.l|d1
003A6A|lsl.l|#$2, d1
003A6C|movea.l|d1, a0
003A6E|adda.l|#$7d52, a0
003A74|move.l|(a0), d0
003A76|movea.l|d0, a5
003A78|move.l|a5, d0
003A7A|beq.w|$3b5e
003A7E|move.b|$9(a5), d0
003A82|ext.w|d0
003A84|andi.w|#$4, d0
003A88|beq.b|$3aa2
003A8A|move.b|$8(a5), d0
003A8E|ext.w|d0
003A90|muls.w|#$c, d0
003A94|movea.l|d0, a0
003A96|adda.l|#$7e88, a0
003A9C|move.l|(a0), d0
003A9E|add.l|d0, $4(a5)
003AA2|move.b|$9(a5), d0
003AA6|ext.w|d0
003AA8|andi.w|#$1, d0
003AAC|bne.b|$3abc
003AAE|move.b|$9(a5), d0
003AB2|ext.w|d0
003AB4|andi.w|#$4, d0
003AB8|bne.w|$3b58
003ABC|move.w|-$12(a6), d0
003AC0|addq.w|#$1, -$12(a6)
003AC4|move.w|d0, $a(a5)
003AC8|pea.l|$e(a5)
003ACC|pea.l|-$2c(a6)
003AD0|jsr|$3ec6.l
003AD6|addq.w|#$8, a7
003AD8|moveq|#$a, d0
003ADA|move.w|d0, -$1c(a6)
003ADE|move.b|$9(a5), d0
003AE2|ext.w|d0
003AE4|andi.w|#$4, d0
003AE8|beq.b|$3b02
003AEA|move.b|$8(a5), d0
003AEE|ext.w|d0
003AF0|movea.w|d0, a0
003AF2|adda.l|#$7806, a0
003AF8|move.b|(a0), d0
003AFA|ext.w|d0
003AFC|move.w|d0, -$1c(a6)
003B00|bra.b|$3b12
003B02|move.l|$4(a5), d0
003B06|andi.l|#$1, d0
003B0C|beq.b|$3b12
003B0E|addq.l|#$1, $4(a5)
003B12|ori.w|#$10, -$1c(a6)
003B18|move.l|$4(a5), -$1a(a6)
003B1E|move.w|-$1c(a6), -(a7)
003B22|jsr|$5c3c.l
003B28|addq.w|#$2, a7
003B2A|move.w|d0, -$1c(a6)
003B2E|move.l|-$1a(a6), -(a7)
003B32|jsr|$5c2e.l
003B38|addq.w|#$4, a7
003B3A|move.l|d0, -$1a(a6)
003B3E|moveq|#$16, d0
003B40|move.w|d0, -(a7)
003B42|pea.l|-$2c(a6)
003B46|jsr|$4226.l
003B4C|addq.w|#$6, a7
003B4E|addi.l|#$16, $7fbc.l
003B58|movea.l|(a5), a5
003B5A|bra.w|$3a78
003B5E|addq.w|#$1, -$14(a6)
003B62|bra.w|$3a5a
003B66|move.l|$7c3e.l, -(a7)
003B6C|jsr|$53a8.l
003B72|addq.w|#$4, a7
003B74|move.l|d0, $7fc8.l
003B7A|clr.l|$7fc0.l
003B80|movea.l|#$7e84, a4
003B86|cmpa.l|#$7ec0, a4
003B8C|bhi.b|$3b96
003B8E|clr.l|(a4)
003B90|adda.w|#$c, a4
003B94|bra.b|$3b86
003B96|clr.w|$7d4a.l
003B9C|clr.l|$7d4e.l
003BA2|jsr|$4270.l
003BA8|move.w|d0, d7
003BAA|beq.w|$3dc2
003BAE|cmpi.w|#$5, d7
003BB2|beq.b|$3bc0
003BB4|cmpi.w|#$6, d7
003BB8|beq.b|$3bc0
003BBA|cmpi.w|#$7, d7
003BBE|bne.b|$3bce
003BC0|move.l|#$7827, -(a7)
003BC6|jsr|$4570.l
003BCC|addq.w|#$4, a7
003BCE|move.w|d7, d0
003BD0|andi.w|#$e0, d0
003BD4|beq.b|$3be4
003BD6|move.l|#$7832, -(a7)
003BDC|jsr|$4570.l
003BE2|addq.w|#$4, a7
003BE4|cmpi.w|#$1, d7
003BE8|bne.b|$3c38
003BEA|jsr|$414a.l
003BF0|move.w|$7d4a.l, d0
003BF6|muls.w|#$c, d0
003BFA|movea.l|d0, a0
003BFC|adda.l|#$7e84, a0
003C02|move.l|$7d4e.l, (a0)
003C08|jsr|$4270.l
003C0E|move.w|d0, $7d4a.l
003C14|move.w|$7d4a.l, d0
003C1A|muls.w|#$c, d0
003C1E|movea.l|d0, a0
003C20|adda.l|#$7e84, a0
003C26|move.l|(a0), d0
003C28|move.l|d0, $7d4e.l
003C2E|move.l|d0, $7fcc.l
003C34|bra.w|$3ba2
003C38|move.w|d7, d0
003C3A|andi.w|#$7, d0
003C3E|cmpi.w|#$2, d0
003C42|bne.b|$3c50
003C44|moveq|#$1, d3
003C46|jsr|$4270.l
003C4C|ext.l|d0
003C4E|bra.b|$3c6e
003C50|move.w|d7, d0
003C52|andi.w|#$7, d0
003C56|cmpi.w|#$3, d0
003C5A|bne.b|$3c66
003C5C|moveq|#$2, d3
003C5E|jsr|$42c6.l
003C64|bra.b|$3c4c
003C66|moveq|#$4, d3
003C68|jsr|$431e.l
003C6E|move.l|d0, d6
003C70|move.w|d7, d0
003C72|andi.w|#$8, d0
003C76|beq.b|$3c84
003C78|move.w|d3, d0
003C7A|ext.l|d0
003C7C|add.l|$7d4e.l, d0
003C82|sub.l|d0, d6
003C84|move.w|d7, d0
003C86|andi.w|#$10, d0
003C8A|beq.b|$3ca4
003C8C|jsr|$431e.l
003C92|movea.l|d0, a5
003C94|move.b|$9(a5), d0
003C98|ext.w|d0
003C9A|andi.w|#$4, d0
003C9E|beq.b|$3ca4
003CA0|add.l|$4(a5), d6
003CA4|move.w|d3, d0
003CA6|subq.w|#$1, d0
003CA8|cmpi.w|#$3, d0
003CAC|bhi.b|$3cf2
003CAE|lsl.w|#$2, d0
003CB0|movea.w|d0, a0
003CB2|adda.l|#$70c4, a0
003CB8|movea.l|(a0), a0
003CBA|jmp|(a0)
003CBC|bra.b|$3cf2
003CBE|clr.w|-$16(a6)
003CC2|move.w|d6, d0
003CC4|move.w|d0, -(a7)
003CC6|jsr|$3efa.l
003CCC|addq.w|#$2, a7
003CCE|bra.b|$3cf2
003CD0|moveq|#$20, d0
003CD2|move.w|d0, -$16(a6)
003CD6|move.w|d6, d0
003CD8|move.w|d0, -(a7)
003CDA|jsr|$3f34.l
003CE0|bra.b|$3ccc
003CE2|moveq|#$40, d0
003CE4|move.w|d0, -$16(a6)
003CE8|move.l|d6, -(a7)
003CEA|jsr|$3f9e.l
003CF0|addq.w|#$4, a7
003CF2|move.w|d3, d0
003CF4|ext.l|d0
003CF6|add.l|d0, $7d4e.l
003CFC|move.w|d7, d0
003CFE|andi.w|#$18, d0
003D02|beq.w|$3ba2
003D06|move.w|$7d4a.l, d0
003D0C|muls.w|#$c, d0
003D10|movea.l|d0, a0
003D12|adda.l|#$7e88, a0
003D18|move.w|d3, d1
003D1A|ext.l|d1
003D1C|move.l|$7d4e.l, d0
003D22|sub.l|d1, d0
003D24|add.l|(a0), d0
003D26|move.l|d0, -$10(a6)
003D2A|move.w|d7, d0
003D2C|andi.w|#$10, d0
003D30|bne.b|$3d54
003D32|move.w|-$16(a6), d0
003D36|ori.w|#$19, d0
003D3A|move.w|d0, -(a7)
003D3C|jsr|$4022.l
003D42|addq.w|#$2, a7
003D44|move.l|-$10(a6), -(a7)
003D48|jsr|$40c6.l
003D4E|addq.w|#$4, a7
003D50|bra.w|$3ba2
003D54|move.w|d7, d0
003D56|andi.w|#$8, d0
003D5A|beq.b|$3d62
003D5C|ori.w|#$10, -$16(a6)
003D62|move.b|$9(a5), d0
003D66|ext.w|d0
003D68|andi.w|#$4, d0
003D6C|beq.b|$3d86
003D6E|move.b|$8(a5), d0
003D72|ext.w|d0
003D74|movea.w|d0, a0
003D76|adda.l|#$7806, a0
003D7C|move.b|(a0), d0
003D7E|ext.w|d0
003D80|or.w|d0, -$16(a6)
003D84|bra.b|$3d8c
003D86|ori.w|#$7, -$16(a6)
003D8C|move.w|-$16(a6), -(a7)
003D90|jsr|$4022.l
003D96|addq.w|#$2, a7
003D98|move.l|-$10(a6), -(a7)
003D9C|jsr|$40c6.l
003DA2|addq.w|#$4, a7
003DA4|move.b|$9(a5), d0
003DA8|ext.w|d0
003DAA|andi.w|#$4, d0
003DAE|bne.w|$3ba2
003DB2|move.w|$a(a5), -(a7)
003DB6|jsr|$405c.l
003DBC|addq.w|#$2, a7
003DBE|bra.w|$3ba2
003DC2|jsr|$414a.l
003DC8|jsr|$41be.l
003DCE|move.w|#$107, $7f98.l
003DD6|move.w|$7f98.l, -(a7)
003DDC|jsr|$5c3c.l
003DE2|addq.w|#$2, a7
003DE4|move.w|d0, $7f98.l
003DEA|moveq|#$10, d0
003DEC|move.w|d0, $7f9a.l
003DF2|move.w|$7f9a.l, -(a7)
003DF8|jsr|$5c3c.l
003DFE|addq.w|#$2, a7
003E00|move.w|d0, $7f9a.l
003E06|moveq|#$a, d0
003E08|move.w|d0, $7f9c.l
003E0E|move.w|$7f9c.l, -(a7)
003E14|jsr|$5c3c.l
003E1A|addq.w|#$2, a7
003E1C|move.w|d0, $7f9c.l
003E22|moveq|#$30, d0
003E24|move.w|d0, $7f9e.l
003E2A|move.w|$7f9e.l, -(a7)
003E30|jsr|$5c3c.l
003E36|addq.w|#$2, a7
003E38|move.w|d0, $7f9e.l
003E3E|clr.l|$7fc4.l
003E44|move.l|$7fc4.l, -(a7)
003E4A|jsr|$5c2e.l
003E50|addq.w|#$4, a7
003E52|move.l|d0, $7fc4.l
003E58|clr.w|-$14(a6)
003E5C|cmpi.w|#$8, -$14(a6)
003E62|bgt.b|$3e96
003E64|move.w|-$14(a6), d0
003E68|ext.l|d0
003E6A|lsl.l|#$2, d0
003E6C|movea.l|d0, a3
003E6E|adda.l|#$7fa0, a3
003E74|move.w|-$14(a6), d0
003E78|ext.l|d0
003E7A|lsl.l|#$2, d0
003E7C|movea.l|d0, a0
003E7E|adda.l|#$7fa0, a0
003E84|move.l|(a0), -(a7)
003E86|jsr|$5c2e.l
003E8C|addq.w|#$4, a7
003E8E|move.l|d0, (a3)
003E90|addq.w|#$1, -$14(a6)
003E94|bra.b|$3e5c
003E96|clr.w|-(a7)
003E98|clr.l|-(a7)
003E9A|move.l|$7c3e.l, -(a7)
003EA0|jsr|$52ce.l
003EA6|lea.l|$a(a7), a7
003EAA|moveq|#$30, d0
003EAC|move.w|d0, -(a7)
003EAE|move.l|#$7f98, -(a7)
003EB4|jsr|$4226.l
003EBA|addq.w|#$6, a7
003EBC|movem.l|-$4c(a6), d3-d7/a3-a5
003EC2|unlk|a6
003EC4|rts|
003EC6|link.w|a6, #$fff4
003ECA|movem.l|d7/a4-a5, (a7)
003ECE|movea.l|$8(a6), a5
003ED2|movea.l|$c(a6), a4
003ED6|moveq|#$10, d7
003ED8|tst.b|(a4)
003EDA|beq.b|$3ee6
003EDC|tst.w|d7
003EDE|beq.b|$3ee6
003EE0|move.b|(a4)+, (a5)+
003EE2|subq.w|#$1, d7
003EE4|bra.b|$3ed8
003EE6|tst.w|d7
003EE8|beq.b|$3ef0
003EEA|clr.b|(a5)+
003EEC|subq.w|#$1, d7
003EEE|bra.b|$3ee6
003EF0|movem.l|-$c(a6), d7/a4-a5
003EF6|unlk|a6
003EF8|rts|
003EFA|link.w|a6, #$0
003EFE|move.l|$81d0.l, d0
003F04|move.l|d0, -(a7)
003F06|move.w|#$1, d0
003F0A|ext.l|d0
003F0C|add.l|d0, (a7)
003F0E|move.l|(a7)+, d0
003F10|cmpi.l|#$80d0, d0
003F16|bls.b|$3f1e
003F18|jsr|$414a.l
003F1E|movea.l|$81d0.l, a0
003F24|addq.l|#$1, $81d0.l
003F2A|move.w|$8(a6), d0
003F2E|move.b|d0, (a0)
003F30|unlk|a6
003F32|rts|
003F34|link.w|a6, #$fffa
003F38|movem.l|a5, (a7)
003F3C|move.l|$81d0.l, d0
003F42|move.l|d0, -(a7)
003F44|move.w|#$2, d0
003F48|ext.l|d0
003F4A|add.l|d0, (a7)
003F4C|move.l|(a7)+, d0
003F4E|cmpi.l|#$80d0, d0
003F54|bls.b|$3f5c
003F56|jsr|$414a.l
003F5C|move.w|$8(a6), -$2(a6)
003F62|move.w|-$2(a6), -(a7)
003F66|jsr|$5c3c.l
003F6C|addq.w|#$2, a7
003F6E|move.w|d0, -$2(a6)
003F72|lea.l|-$2(a6), a5
003F76|movea.l|$81d0.l, a0
003F7C|addq.l|#$1, $81d0.l
003F82|move.b|$1(a5), (a0)
003F86|movea.l|$81d0.l, a0
003F8C|addq.l|#$1, $81d0.l
003F92|move.b|(a5), (a0)
003F94|movem.l|-$6(a6), a5
003F9A|unlk|a6
003F9C|rts|
003F9E|link.w|a6, #$fffc
003FA2|movem.l|a5, (a7)
003FA6|move.l|$81d0.l, d0
003FAC|move.l|d0, -(a7)
003FAE|move.w|#$4, d0
003FB2|ext.l|d0
003FB4|add.l|d0, (a7)
003FB6|move.l|(a7)+, d0
003FB8|cmpi.l|#$80d0, d0
003FBE|bls.b|$3fc6
003FC0|jsr|$414a.l
003FC6|move.l|$8(a6), -(a7)
003FCA|jsr|$5c2e.l
003FD0|addq.w|#$4, a7
003FD2|move.l|d0, $8(a6)
003FD6|lea.l|$8(a6), a5
003FDA|movea.l|$81d0.l, a0
003FE0|addq.l|#$1, $81d0.l
003FE6|move.b|$1(a5), (a0)
003FEA|movea.l|$81d0.l, a0
003FF0|addq.l|#$1, $81d0.l
003FF6|move.b|(a5), (a0)
003FF8|movea.l|$81d0.l, a0
003FFE|addq.l|#$1, $81d0.l
004004|move.b|$3(a5), (a0)
004008|movea.l|$81d0.l, a0
00400E|addq.l|#$1, $81d0.l
004014|move.b|$2(a5), (a0)
004018|movem.l|-$4(a6), a5
00401E|unlk|a6
004020|rts|
004022|link.w|a6, #$0
004026|move.l|$81d4.l, d0
00402C|move.l|d0, -(a7)
00402E|move.w|#$1, d0
004032|ext.l|d0
004034|add.l|d0, (a7)
004036|move.l|(a7)+, d0
004038|cmpi.l|#$81d0, d0
00403E|bls.b|$4046
004040|jsr|$41be.l
004046|movea.l|$81d4.l, a0
00404C|addq.l|#$1, $81d4.l
004052|move.w|$8(a6), d0
004056|move.b|d0, (a0)
004058|unlk|a6
00405A|rts|
00405C|link.w|a6, #$fffa
004060|movem.l|a5, (a7)
004064|move.l|$81d4.l, d0
00406A|move.l|d0, -(a7)
00406C|move.w|#$2, d0
004070|ext.l|d0
004072|add.l|d0, (a7)
004074|move.l|(a7)+, d0
004076|cmpi.l|#$81d0, d0
00407C|bls.b|$4084
00407E|jsr|$41be.l
004084|move.w|$8(a6), -$2(a6)
00408A|move.w|-$2(a6), -(a7)
00408E|jsr|$5c3c.l
004094|addq.w|#$2, a7
004096|move.w|d0, -$2(a6)
00409A|lea.l|-$2(a6), a5
00409E|movea.l|$81d4.l, a0
0040A4|addq.l|#$1, $81d4.l
0040AA|move.b|(a5), (a0)
0040AC|movea.l|$81d4.l, a0
0040B2|addq.l|#$1, $81d4.l
0040B8|move.b|$1(a5), (a0)
0040BC|movem.l|-$6(a6), a5
0040C2|unlk|a6
0040C4|rts|
0040C6|link.w|a6, #$fffc
0040CA|movem.l|a5, (a7)
0040CE|move.l|$81d4.l, d0
0040D4|move.l|d0, -(a7)
0040D6|move.w|#$4, d0
0040DA|ext.l|d0
0040DC|add.l|d0, (a7)
0040DE|move.l|(a7)+, d0
0040E0|cmpi.l|#$81d0, d0
0040E6|bls.b|$40ee
0040E8|jsr|$41be.l
0040EE|move.l|$8(a6), -(a7)
0040F2|jsr|$5c2e.l
0040F8|addq.w|#$4, a7
0040FA|move.l|d0, $8(a6)
0040FE|lea.l|$8(a6), a5
004102|movea.l|$81d4.l, a0
004108|addq.l|#$1, $81d4.l
00410E|move.b|(a5), (a0)
004110|movea.l|$81d4.l, a0
004116|addq.l|#$1, $81d4.l
00411C|move.b|$1(a5), (a0)
004120|movea.l|$81d4.l, a0
004126|addq.l|#$1, $81d4.l
00412C|move.b|$2(a5), (a0)
004130|movea.l|$81d4.l, a0
004136|addq.l|#$1, $81d4.l
00413C|move.b|$3(a5), (a0)
004140|movem.l|-$4(a6), a5
004146|unlk|a6
004148|rts|
00414A|link.w|a6, #$fffc
00414E|movem.l|d7, (a7)
004152|move.l|$81d0.l, d0
004158|subi.l|#$7fd0, d0
00415E|move.w|d0, d7
004160|beq.b|$41a0
004162|clr.w|-(a7)
004164|move.w|$7d4a.l, d0
00416A|muls.w|#$c, d0
00416E|movea.l|d0, a0
004170|adda.l|#$7e8c, a0
004176|move.l|$7fcc.l, d0
00417C|add.l|(a0), d0
00417E|move.l|d0, -(a7)
004180|move.l|$7c3e.l, -(a7)
004186|jsr|$52ce.l
00418C|lea.l|$a(a7), a7
004190|move.w|d7, -(a7)
004192|move.l|#$7fd0, -(a7)
004198|jsr|$4226.l
00419E|addq.w|#$6, a7
0041A0|move.l|#$7fd0, $81d0.l
0041AA|move.l|$7d4e.l, $7fcc.l
0041B4|movem.l|-$4(a6), d7
0041BA|unlk|a6
0041BC|rts|
0041BE|link.w|a6, #$fffc
0041C2|movem.l|d7, (a7)
0041C6|move.l|$81d4.l, d0
0041CC|subi.l|#$80d0, d0
0041D2|move.w|d0, d7
0041D4|beq.b|$421c
0041D6|clr.w|-(a7)
0041D8|move.l|$7fc8.l, -(a7)
0041DE|move.l|$7c3e.l, -(a7)
0041E4|jsr|$52ce.l
0041EA|lea.l|$a(a7), a7
0041EE|move.w|d7, -(a7)
0041F0|move.l|#$80d0, -(a7)
0041F6|jsr|$4226.l
0041FC|addq.w|#$6, a7
0041FE|move.w|d7, d0
004200|ext.l|d0
004202|add.l|d0, $7fc8.l
004208|move.w|d7, d0
00420A|ext.l|d0
00420C|add.l|d0, $7fc0.l
004212|move.l|#$80d0, $81d4.l
00421C|movem.l|-$4(a6), d7
004222|unlk|a6
004224|rts|
004226|link.w|a6, #$0
00422A|move.l|$7c3e.l, -(a7)
004230|move.w|$c(a6), -(a7)
004234|moveq|#$1, d0
004236|move.w|d0, -(a7)
004238|move.l|$8(a6), -(a7)
00423C|jsr|$5234.l
004242|lea.l|$c(a7), a7
004246|cmp.w|$c(a6), d0
00424A|beq.b|$425a
00424C|move.l|#$783c, -(a7)
004252|jsr|$4570.l
004258|addq.w|#$4, a7
00425A|unlk|a6
00425C|rts|
00425E|link.w|a6, #$0
004262|move.l|$8(a6), d0
004266|addq.l|#$1, d0
004268|andi.w|#$fffe, d0
00426C|unlk|a6
00426E|rts|
004270|link.w|a6, #$0
004274|move.l|$7c3a.l, -(a7)
00427A|jsr|$4fa4.l
004280|addq.w|#$4, a7
004282|unlk|a6
004284|rts|
004286|link.w|a6, #$fffc
00428A|movem.l|d7, (a7)
00428E|move.w|$8(a6), d0
004292|andi.w|#$ff, d0
004296|move.w|d0, d7
004298|move.l|$7c3e.l, -(a7)
00429E|move.w|d7, -(a7)
0042A0|jsr|$518a.l
0042A6|addq.w|#$6, a7
0042A8|cmpi.w|#$ffff, d0
0042AC|bne.b|$42bc
0042AE|move.l|#$785e, -(a7)
0042B4|jsr|$4570.l
0042BA|addq.w|#$4, a7
0042BC|movem.l|-$4(a6), d7
0042C2|unlk|a6
0042C4|rts|
0042C6|link.w|a6, #$fff6
0042CA|movem.l|d7/a5, (a7)
0042CE|lea.l|-$2(a6), a5
0042D2|moveq|#$2, d7
0042D4|jsr|$4270.l
0042DA|move.b|d0, (a5)+
0042DC|subq.w|#$1, d7
0042DE|bne.b|$42d4
0042E0|move.w|-$2(a6), d0
0042E4|movem.l|-$a(a6), d7/a5
0042EA|unlk|a6
0042EC|rts|
0042EE|link.w|a6, #$fff6
0042F2|movem.l|d7/a5, (a7)
0042F6|move.w|$8(a6), -$2(a6)
0042FC|lea.l|-$2(a6), a5
004300|moveq|#$2, d7
004302|move.b|(a5)+, d0
004304|ext.w|d0
004306|move.w|d0, -(a7)
004308|jsr|$4286.l
00430E|addq.w|#$2, a7
004310|subq.w|#$1, d7
004312|bne.b|$4302
004314|movem.l|-$a(a6), d7/a5
00431A|unlk|a6
00431C|rts|
00431E|link.w|a6, #$fff4
004322|movem.l|d7/a5, (a7)
004326|lea.l|-$4(a6), a5
00432A|moveq|#$4, d7
00432C|jsr|$4270.l
004332|move.b|d0, (a5)+
004334|subq.w|#$1, d7
004336|bne.b|$432c
004338|move.l|-$4(a6), d0
00433C|movem.l|-$c(a6), d7/a5
004342|unlk|a6
004344|rts|
004346|link.w|a6, #$fff4
00434A|movem.l|d7/a5, (a7)
00434E|move.l|$8(a6), -$4(a6)
004354|lea.l|-$4(a6), a5
004358|moveq|#$4, d7
00435A|move.b|(a5)+, d0
00435C|ext.w|d0
00435E|move.w|d0, -(a7)
004360|jsr|$4286.l
004366|addq.w|#$2, a7
004368|subq.w|#$1, d7
00436A|bne.b|$435a
00436C|movem.l|-$c(a6), d7/a5
004372|unlk|a6
004374|rts|
004376|link.w|a6, #$0
00437A|addq.w|#$1, $81d8.l
004380|move.w|$81d8.l, d0
004386|unlk|a6
004388|rts|
00438A|link.w|a6, #$fff4
00438E|movem.l|d6-d7/a5, (a7)
004392|movea.l|$8(a6), a5
004396|move.w|$c(a6), d7
00439A|jsr|$4270.l
0043A0|move.w|d0, d6
0043A2|beq.b|$43b0
0043A4|cmpi.w|#$1, d7
0043A8|ble.b|$439a
0043AA|move.b|d6, (a5)+
0043AC|subq.w|#$1, d7
0043AE|bra.b|$439a
0043B0|clr.b|(a5)
0043B2|movem.l|-$c(a6), d6-d7/a5
0043B8|unlk|a6
0043BA|rts|
0043BC|link.w|a6, #$fff8
0043C0|movem.l|d7/a5, (a7)
0043C4|movea.l|$8(a6), a5
0043C8|move.b|(a5)+, d0
0043CA|ext.w|d0
0043CC|move.w|d0, d7
0043CE|move.w|d0, -(a7)
0043D0|jsr|$4286.l
0043D6|addq.w|#$2, a7
0043D8|tst.w|d7
0043DA|bne.b|$43c8
0043DC|movem.l|-$8(a6), d7/a5
0043E2|unlk|a6
0043E4|rts|
0043E6|link.w|a6, #$fff4
0043EA|movem.l|d5-d7, (a7)
0043EE|move.w|$8(a6), -(a7)
0043F2|jsr|$4286.l
0043F8|addq.w|#$2, a7
0043FA|jsr|$44c8.l
004400|move.w|d0, d6
004402|cmpi.w|#$1d, $8(a6)
004408|blt.b|$4434
00440A|cmpi.w|#$1f, $8(a6)
004410|bge.b|$441a
004412|move.w|d6, $7cc2.l
004418|bra.b|$4434
00441A|cmpi.w|#$26, $8(a6)
004420|blt.b|$442e
004422|jsr|$44a2.l
004428|jsr|$44a2.l
00442E|jsr|$44c8.l
004434|jsr|$44a2.l
00443A|tst.w|d0
00443C|bne.b|$4434
00443E|jsr|$44a2.l
004444|move.w|d0, d5
004446|jsr|$44c8.l
00444C|move.w|d0, d7
00444E|move.w|d5, d0
004450|cmpi.w|#$13, d0
004454|bhi.b|$4488
004456|lsl.w|#$2, d0
004458|movea.w|d0, a0
00445A|adda.l|#$70d4, a0
004460|movea.l|(a0), a0
004462|jmp|(a0)
004464|bra.b|$4498
004466|subq.w|#$1, d7
004468|blt.b|$4498
00446A|jsr|$4270.l
004470|move.w|d0, -(a7)
004472|jsr|$43e6.l
004478|addq.w|#$2, a7
00447A|bra.b|$4466
00447C|jsr|$44a2.l
004482|tst.w|d0
004484|beq.b|$4498
004486|bra.b|$447c
004488|move.w|d7, -(a7)
00448A|move.l|#$787a, -(a7)
004490|jsr|$4570.l
004496|addq.w|#$6, a7
004498|movem.l|-$c(a6), d5-d7
00449E|unlk|a6
0044A0|rts|
0044A2|link.w|a6, #$fffc
0044A6|movem.l|d7, (a7)
0044AA|jsr|$4270.l
0044B0|move.w|d0, d7
0044B2|move.w|d7, -(a7)
0044B4|jsr|$4286.l
0044BA|addq.w|#$2, a7
0044BC|move.w|d7, d0
0044BE|movem.l|-$4(a6), d7
0044C4|unlk|a6
0044C6|rts|
0044C8|link.w|a6, #$fffc
0044CC|movem.l|d7, (a7)
0044D0|jsr|$42c6.l
0044D6|move.w|d0, d7
0044D8|move.w|d7, -(a7)
0044DA|jsr|$42ee.l
0044E0|addq.w|#$2, a7
0044E2|move.w|d7, d0
0044E4|movem.l|-$4(a6), d7
0044EA|unlk|a6
0044EC|rts|
0044EE|link.w|a6, #$0
0044F2|move.l|$7c3a.l, -(a7)
0044F8|move.w|$8(a6), -(a7)
0044FC|jsr|$4fea.l
004502|addq.w|#$6, a7
004504|unlk|a6
004506|rts|
004508|link.w|a6, #$0
00450C|clr.w|-(a7)
00450E|clr.l|-(a7)
004510|pea.l|$c(a6)
004514|move.l|$8(a6), -(a7)
004518|jsr|$45a0.l
00451E|lea.l|$e(a7), a7
004522|addq.w|#$1, $7890.l
004528|unlk|a6
00452A|rts|
00452C|link.w|a6, #$0
004530|clr.w|-(a7)
004532|move.l|#$7896, -(a7)
004538|pea.l|$c(a6)
00453C|move.l|$8(a6), -(a7)
004540|jsr|$45a0.l
004546|lea.l|$e(a7), a7
00454A|unlk|a6
00454C|rts|
00454E|link.w|a6, #$0
004552|clr.w|-(a7)
004554|move.l|#$789e, -(a7)
00455A|pea.l|$c(a6)
00455E|move.l|$8(a6), -(a7)
004562|jsr|$45a0.l
004568|lea.l|$e(a7), a7
00456C|unlk|a6
00456E|rts|
004570|link.w|a6, #$0
004574|moveq|#$1, d0
004576|move.w|d0, -(a7)
004578|move.l|#$78a5, -(a7)
00457E|pea.l|$c(a6)
004582|move.l|$8(a6), -(a7)
004586|jsr|$45a0.l
00458C|lea.l|$e(a7), a7
004590|moveq|#$2, d0
004592|move.w|d0, -(a7)
004594|jsr|$5bc0.l
00459A|addq.w|#$2, a7
00459C|unlk|a6
00459E|rts|
0045A0|link.w|a6, #$fffc
0045A4|movem.l|d7, (a7)
0045A8|move.b|$7d45.l, d0
0045AE|ext.w|d0
0045B0|andi.w|#$40, d0
0045B4|bne.w|$46d0
0045B8|tst.w|$7cc2.l
0045BE|beq.b|$45d4
0045C0|move.w|$7cc2.l, -(a7)
0045C6|move.l|#$78b1, -(a7)
0045CC|jsr|$4aea.l
0045D2|addq.w|#$6, a7
0045D4|tst.b|$7c42.l
0045DA|beq.b|$45f0
0045DC|move.l|#$7c42, -(a7)
0045E2|move.l|#$78b6, -(a7)
0045E8|jsr|$4aea.l
0045EE|addq.w|#$8, a7
0045F0|tst.w|$14(a6)
0045F4|beq.b|$4612
0045F6|tst.l|$7892.l
0045FC|beq.b|$4612
0045FE|move.l|$7892.l, -(a7)
004604|move.l|#$78bb, -(a7)
00460A|jsr|$4aea.l
004610|addq.w|#$8, a7
004612|tst.l|$10(a6)
004616|beq.b|$462a
004618|move.l|$10(a6), -(a7)
00461C|move.l|#$78c3, -(a7)
004622|jsr|$4aea.l
004628|addq.w|#$8, a7
00462A|movea.l|$8(a6), a0
00462E|addq.l|#$1, $8(a6)
004632|move.b|(a0), d0
004634|ext.w|d0
004636|move.w|d0, d7
004638|beq.w|$46be
00463C|cmpi.w|#$25, d7
004640|beq.b|$4654
004642|move.l|#$798c, -(a7)
004648|move.w|d7, -(a7)
00464A|jsr|$518a.l
004650|addq.w|#$6, a7
004652|bra.b|$462a
004654|movea.l|$8(a6), a0
004658|addq.l|#$1, $8(a6)
00465C|move.b|(a0), d0
00465E|ext.w|d0
004660|move.w|d0, d7
004662|move.w|d7, d0
004664|movea.l|#$7124, a0
00466A|move.w|#$3, d1
00466E|bra.b|$4672
004670|addq.w|#$4, a0
004672|cmp.w|(a0)+, d0
004674|dbeq|d1, $4670
004678|movea.l|(a0), a0
00467A|jmp|(a0)
00467C|bra.b|$462a
00467E|movea.l|$c(a6), a0
004682|addq.l|#$2, $c(a6)
004686|move.w|(a0), -(a7)
004688|move.l|#$78c8, -(a7)
00468E|jsr|$4aea.l
004694|bra.b|$4650
004696|movea.l|$c(a6), a0
00469A|addq.l|#$4, $c(a6)
00469E|move.l|(a0), -(a7)
0046A0|move.l|#$78cb, -(a7)
0046A6|bra.w|$4622
0046AA|movea.l|$c(a6), a0
0046AE|addq.l|#$4, $c(a6)
0046B2|move.l|(a0), -(a7)
0046B4|move.l|#$78ce, -(a7)
0046BA|bra.w|$4622
0046BE|move.l|#$798c, -(a7)
0046C4|moveq|#$a, d0
0046C6|move.w|d0, -(a7)
0046C8|jsr|$518a.l
0046CE|addq.w|#$6, a7
0046D0|movem.l|-$4(a6), d7
0046D6|unlk|a6
0046D8|rts|
0046DA|link.w|a6, #$0
0046DE|move.l|$8(a6), d0
0046E2|subi.l|#$0, d0
0046E8|ext.l|d0
0046EA|move.l|d0, -(a7)
0046EC|move.l|#$78d2, -(a7)
0046F2|jsr|$4570.l
0046F8|addq.w|#$8, a7
0046FA|unlk|a6
0046FC|rts|
0046FE|link.w|a6, #$0
004702|move.l|#$78ee, -(a7)
004708|jsr|$4570.l
00470E|addq.w|#$4, a7
004710|unlk|a6
004712|rts|
004714|link.w|a6, #$fff2
004718|movem.l|d6-d7/a5, (a7)
00471C|movea.l|$8(a6), a5
004720|clr.w|d7
004722|cmpi.w|#$6, d7
004726|bge.b|$4770
004728|moveq|#$4, d6
00472A|tst.w|d6
00472C|blt.b|$476c
00472E|move.b|(a5)+, d0
004730|ext.w|d0
004732|move.w|d0, -$2(a6)
004736|beq.b|$4770
004738|subi.w|#$30, -$2(a6)
00473E|move.w|-$2(a6), d0
004742|cmpi.w|#$a, d0
004746|bcs.b|$4758
004748|addi.w|#$fff9, -$2(a6)
00474E|move.w|-$2(a6), d0
004752|cmpi.w|#$10, d0
004756|bcc.b|$4770
004758|movea.w|d7, a0
00475A|adda.l|#$7d44, a0
004760|move.w|-$2(a6), d0
004764|lsl.w|d6, d0
004766|or.b|d0, (a0)
004768|subq.w|#$4, d6
00476A|bra.b|$472a
00476C|addq.w|#$1, d7
00476E|bra.b|$4722
004770|movem.l|-$e(a6), d6-d7/a5
004776|unlk|a6
004778|rts|
00477A|link.w|a6, #$0
00477E|moveq|#$c, d0
004780|move.w|d0, -(a7)
004782|jsr|$4286.l
004788|addq.w|#$2, a7
00478A|move.w|$8(a6), -(a7)
00478E|jsr|$4286.l
004794|addq.w|#$2, a7
004796|pea.l|$a(a6)
00479A|jsr|$47dc.l
0047A0|addq.w|#$4, a7
0047A2|unlk|a6
0047A4|rts|
0047A6|link.w|a6, #$0
0047AA|moveq|#$c, d0
0047AC|move.w|d0, -(a7)
0047AE|jsr|$4286.l
0047B4|addq.w|#$2, a7
0047B6|move.w|$8(a6), -(a7)
0047BA|jsr|$4286.l
0047C0|addq.w|#$2, a7
0047C2|pea.l|$a(a6)
0047C6|jsr|$47dc.l
0047CC|addq.w|#$4, a7
0047CE|move.l|d0, -(a7)
0047D0|jsr|$47dc.l
0047D6|addq.w|#$4, a7
0047D8|unlk|a6
0047DA|rts|
0047DC|link.w|a6, #$fff8
0047E0|movem.l|d7/a5, (a7)
0047E4|movea.l|$8(a6), a5
0047E8|move.w|(a5)+, d0
0047EA|move.w|d0, d7
0047EC|move.w|d0, -(a7)
0047EE|jsr|$42ee.l
0047F4|addq.w|#$2, a7
0047F6|move.w|d7, d0
0047F8|andi.w|#$1000, d0
0047FC|beq.b|$480a
0047FE|move.w|(a5)+, -(a7)
004800|jsr|$42ee.l
004806|addq.w|#$2, a7
004808|bra.b|$481c
00480A|move.w|d7, d0
00480C|andi.w|#$2000, d0
004810|beq.b|$481c
004812|move.l|(a5)+, -(a7)
004814|jsr|$4346.l
00481A|addq.w|#$4, a7
00481C|move.w|d7, d0
00481E|andi.w|#$4000, d0
004822|beq.b|$4830
004824|move.w|(a5)+, -(a7)
004826|jsr|$42ee.l
00482C|addq.w|#$2, a7
00482E|bra.b|$4842
004830|move.w|d7, d0
004832|andi.w|#$8000, d0
004836|beq.b|$4842
004838|move.l|(a5)+, -(a7)
00483A|jsr|$43bc.l
004840|addq.w|#$4, a7
004842|move.l|a5, d0
004844|movem.l|-$8(a6), d7/a5
00484A|unlk|a6
00484C|rts|
00484E|link.w|a6, #$fff0
004852|movem.l|d7/a3-a5, (a7)
004856|move.l|$8(a6), d7
00485A|addq.l|#$8, d7
00485C|cmpi.l|#$ffffe0, d7
004862|bhi.w|$48ea
004866|cmpi.l|#$800, d7
00486C|bcc.b|$4874
00486E|move.l|#$800, d7
004874|move.l|d7, -(a7)
004876|jsr|$5fce.l
00487C|addq.w|#$4, a7
00487E|movea.l|d0, a5
004880|cmpi.l|#$ffffffff, d0
004886|beq.b|$48ea
004888|tst.l|$791e.l
00488E|bne.b|$48a2
004890|movea.l|a5, a3
004892|move.l|a3, d0
004894|move.l|d0, $7900.l
00489A|move.l|d0, $78fc.l
0048A0|bra.b|$48ca
0048A2|move.l|$791e.l, d0
0048A8|cmp.l|a5, d0
0048AA|bne.b|$48b6
0048AC|subq.l|#$8, a5
0048AE|addq.l|#$8, d7
0048B0|movea.l|$4(a5), a3
0048B4|bra.b|$48ca
0048B6|movea.l|$791e.l, a4
0048BC|subq.l|#$8, a4
0048BE|movea.l|a4, a0
0048C0|move.l|$4(a0), d0
0048C4|movea.l|d0, a3
0048C6|move.l|a5, $4(a4)
0048CA|move.l|d7, d0
0048CC|subq.l|#$8, d0
0048CE|ori.w|#$1, d0
0048D2|move.l|d0, (a5)
0048D4|move.l|d7, d0
0048D6|add.l|a5, d0
0048D8|move.l|d0, $791e.l
0048DE|movea.l|d0, a4
0048E0|subq.l|#$8, a4
0048E2|movea.l|a4, a0
0048E4|clr.l|(a0)
0048E6|move.l|a3, $4(a4)
0048EA|movem.l|-$10(a6), d7/a3-a5
0048F0|unlk|a6
0048F2|rts|
0048F4|link.w|a6, #$fff0
0048F8|movem.l|d6-d7/a4-a5, (a7)
0048FC|clr.l|d7
0048FE|move.l|$8(a6), d0
004902|addq.l|#$6, d0
004904|subq.l|#$1, d0
004906|andi.w|#$fffe, d0
00490A|move.l|d0, d6
00490C|cmp.l|$8(a6), d6
004910|bcc.b|$4918
004912|clr.l|d0
004914|bra.w|$49e6
004918|suba.l|a4, a4
00491A|movea.l|$78fc.l, a5
004920|move.l|a5, d0
004922|beq.b|$49a0
004924|move.l|(a5), d0
004926|move.l|d0, d7
004928|andi.l|#$1, d0
00492E|beq.b|$4982
004930|move.l|a4, d0
004932|beq.b|$4942
004934|move.l|d7, d0
004936|andi.w|#$fffe, d0
00493A|add.l|d0, (a4)
00493C|move.l|(a4), d0
00493E|move.l|d0, d7
004940|movea.l|a4, a5
004942|movea.l|a5, a4
004944|cmp.l|d7, d6
004946|bcc.b|$4984
004948|sub.l|d6, d7
00494A|move.l|d7, d0
00494C|cmpi.l|#$4, d0
004952|bcc.b|$495e
004954|move.l|(a5), d0
004956|andi.w|#$fffe, d0
00495A|move.l|d0, (a5)
00495C|bra.b|$4972
00495E|move.l|d6, (a5)
004960|move.l|d6, d0
004962|add.l|a5, d0
004964|move.l|d0, $78fc.l
00496A|movea.l|$78fc.l, a0
004970|move.l|d7, (a0)
004972|move.l|a5, d0
004974|move.l|d0, -(a7)
004976|move.w|#$4, d0
00497A|ext.l|d0
00497C|add.l|d0, (a7)
00497E|move.l|(a7)+, d0
004980|bra.b|$49e6
004982|suba.l|a4, a4
004984|tst.l|d7
004986|beq.b|$4994
004988|move.l|d7, d0
00498A|andi.w|#$fffe, d0
00498E|add.l|a5, d0
004990|movea.l|d0, a5
004992|bra.b|$4998
004994|movea.l|$4(a5), a5
004998|cmpa.l|$78fc.l, a5
00499E|bne.b|$4924
0049A0|move.l|a4, d0
0049A2|beq.b|$49aa
0049A4|move.l|a4, $78fc.l
0049AA|addq.w|#$1, $7904.l
0049B0|move.w|$7904.l, d0
0049B6|cmpi.w|#$2, d0
0049BA|bcs.b|$49c6
0049BC|subq.w|#$1, $7904.l
0049C2|bra.w|$4912
0049C6|move.l|d6, -(a7)
0049C8|jsr|$484e.l
0049CE|addq.w|#$4, a7
0049D0|move.l|$8(a6), -(a7)
0049D4|jsr|$48f4.l
0049DA|addq.w|#$4, a7
0049DC|movea.l|d0, a5
0049DE|subq.w|#$1, $7904.l
0049E4|move.l|a5, d0
0049E6|movem.l|-$10(a6), d6-d7/a4-a5
0049EC|unlk|a6
0049EE|rts|
0049F0|link.w|a6, #$0
0049F4|clr.l|d0
0049F6|move.w|$8(a6), d0
0049FA|move.l|d0, -(a7)
0049FC|jsr|$48f4.l
004A02|addq.w|#$4, a7
004A04|unlk|a6
004A06|rts|
004A08|link.w|a6, #$fff8
004A0C|movem.l|d7/a5, (a7)
004A10|move.l|$8(a6), d0
004A14|move.l|d0, -(a7)
004A16|move.w|#$4, d0
004A1A|ext.l|d0
004A1C|sub.l|d0, (a7)
004A1E|move.l|(a7)+, d0
004A20|movea.l|d0, a5
004A22|tst.l|(a5)
004A24|bne.b|$4a5e
004A26|clr.w|d7
004A28|movea.w|d7, a0
004A2A|adda.l|#$7906, a0
004A30|tst.b|(a0)
004A32|beq.b|$4a58
004A34|move.w|d7, d0
004A36|addq.w|#$1, d7
004A38|movea.w|d0, a0
004A3A|adda.l|#$7906, a0
004A40|move.b|(a0), d0
004A42|ext.w|d0
004A44|move.w|d0, -(a7)
004A46|moveq|#$2, d0
004A48|move.w|d0, -(a7)
004A4A|moveq|#$3, d0
004A4C|move.w|d0, -(a7)
004A4E|jsr|$651c.l
004A54|addq.w|#$6, a7
004A56|bra.b|$4a28
004A58|jsr|$5c16.l
004A5E|ori.l|#$1, (a5)
004A64|movem.l|-$8(a6), d7/a5
004A6A|unlk|a6
004A6C|rts|
004A6E|link.w|a6, #$fff8
004A72|movem.l|a4-a5, (a7)
004A76|movea.l|$8(a6), a5
004A7A|movea.l|$c(a6), a4
004A7E|clr.w|d1
004A80|move.b|(a4)+, d1
004A82|clr.w|d0
004A84|move.b|(a5), d0
004A86|cmp.w|d1, d0
004A88|bne.b|$4a92
004A8A|tst.b|(a5)+
004A8C|bne.b|$4a7e
004A8E|clr.w|d0
004A90|bra.b|$4a9c
004A92|clr.w|d1
004A94|move.b|-(a4), d1
004A96|clr.w|d0
004A98|move.b|(a5), d0
004A9A|sub.w|d1, d0
004A9C|movem.l|-$8(a6), a4-a5
004AA2|unlk|a6
004AA4|rts|
004AA6|link.w|a6, #$fff8
004AAA|movem.l|a4-a5, (a7)
004AAE|movea.l|$c(a6), a5
004AB2|movea.l|$8(a6), a4
004AB6|move.b|(a5)+, (a4)+
004AB8|bne.b|$4ab6
004ABA|move.l|$8(a6), d0
004ABE|movem.l|-$8(a6), a4-a5
004AC4|unlk|a6
004AC6|rts|
004AC8|link.w|a6, #$fff8
004ACC|movem.l|a4-a5, (a7)
004AD0|movea.l|$8(a6), a5
004AD4|movea.l|a5, a4
004AD6|tst.b|(a5)+
004AD8|bne.b|$4ad6
004ADA|move.l|a5, d0
004ADC|sub.l|a4, d0
004ADE|subq.w|#$1, d0
004AE0|movem.l|-$8(a6), a4-a5
004AE6|unlk|a6
004AE8|rts|
004AEA|link.w|a6, #$0
004AEE|pea.l|$8(a6)
004AF2|move.l|#$798c, -(a7)
004AF8|jsr|$4b58.l
004AFE|addq.w|#$8, a7
004B00|unlk|a6
004B02|rts|
004B04|link.w|a6, #$0
004B08|pea.l|$c(a6)
004B0C|move.l|$8(a6), -(a7)
004B10|jsr|$4b58.l
004B16|addq.w|#$8, a7
004B18|unlk|a6
004B1A|rts|
004B1C|link.w|a6, #$ffe6
004B20|pea.l|-$1a(a6)
004B24|move.w|#$8000, -(a7)
004B28|move.l|$8(a6), -(a7)
004B2C|jsr|$5596.l
004B32|lea.l|$a(a7), a7
004B36|pea.l|$c(a6)
004B3A|pea.l|-$1a(a6)
004B3E|jsr|$4b58.l
004B44|addq.w|#$8, a7
004B46|pea.l|-$1a(a6)
004B4A|clr.w|-(a7)
004B4C|jsr|$518a.l
004B52|addq.w|#$6, a7
004B54|unlk|a6
004B56|rts|
004B58|link.w|a6, #$ff96
004B5C|movem.l|d7/a4-a5, (a7)
004B60|move.l|$c(a6), -$4(a6)
004B66|movea.l|-$4(a6), a0
004B6A|move.l|(a0), d0
004B6C|movea.l|d0, a4
004B6E|addq.l|#$4, -$4(a6)
004B72|move.b|(a4)+, d0
004B74|ext.w|d0
004B76|move.w|d0, d7
004B78|cmpi.w|#$25, d0
004B7C|beq.b|$4b94
004B7E|tst.w|d7
004B80|beq.w|$4eba
004B84|move.l|$8(a6), -(a7)
004B88|move.w|d7, -(a7)
004B8A|jsr|$518a.l
004B90|addq.w|#$6, a7
004B92|bra.b|$4b72
004B94|moveq|#$20, d0
004B96|move.w|d0, -$10(a6)
004B9A|moveq|#$ff, d0
004B9C|move.w|d0, -$14(a6)
004BA0|moveq|#$ff, d0
004BA2|move.w|d0, -$12(a6)
004BA6|move.b|(a4)+, d0
004BA8|ext.w|d0
004BAA|move.w|d0, d7
004BAC|cmpi.w|#$2d, d7
004BB0|bne.b|$4bc0
004BB2|moveq|#$1, d0
004BB4|move.w|d0, -$e(a6)
004BB8|move.b|(a4)+, d0
004BBA|ext.w|d0
004BBC|move.w|d0, d7
004BBE|bra.b|$4bc4
004BC0|clr.w|-$e(a6)
004BC4|cmpi.w|#$30, d7
004BC8|bne.b|$4bd6
004BCA|moveq|#$30, d0
004BCC|move.w|d0, -$10(a6)
004BD0|move.b|(a4)+, d0
004BD2|ext.w|d0
004BD4|move.w|d0, d7
004BD6|cmpi.w|#$2a, d7
004BDA|bne.b|$4c04
004BDC|movea.l|-$4(a6), a0
004BE0|addq.l|#$2, -$4(a6)
004BE4|move.w|(a0), d0
004BE6|move.w|d0, -$14(a6)
004BEA|bge.b|$4bfc
004BEC|moveq|#$1, d0
004BEE|move.w|d0, -$e(a6)
004BF2|move.w|-$14(a6), d0
004BF6|neg.w|d0
004BF8|move.w|d0, -$14(a6)
004BFC|move.b|(a4)+, d0
004BFE|ext.w|d0
004C00|move.w|d0, d7
004C02|bra.b|$4c30
004C04|clr.w|-$14(a6)
004C08|cmpi.w|#$30, d7
004C0C|blt.b|$4c30
004C0E|cmpi.w|#$39, d7
004C12|bgt.b|$4c30
004C14|move.w|-$14(a6), d1
004C18|muls.w|#$a, d1
004C1C|move.w|d7, d0
004C1E|add.w|d1, d0
004C20|subi.w|#$30, d0
004C24|move.w|d0, -$14(a6)
004C28|move.b|(a4)+, d0
004C2A|ext.w|d0
004C2C|move.w|d0, d7
004C2E|bra.b|$4c08
004C30|cmpi.w|#$2e, d7
004C34|bne.b|$4c84
004C36|move.b|(a4)+, d0
004C38|ext.w|d0
004C3A|move.w|d0, d7
004C3C|cmpi.w|#$2a, d7
004C40|bne.b|$4c58
004C42|movea.l|-$4(a6), a0
004C46|addq.l|#$2, -$4(a6)
004C4A|move.w|(a0), d0
004C4C|move.w|d0, -$12(a6)
004C50|move.b|(a4)+, d0
004C52|ext.w|d0
004C54|move.w|d0, d7
004C56|bra.b|$4c84
004C58|clr.w|-$12(a6)
004C5C|cmpi.w|#$30, d7
004C60|blt.b|$4c84
004C62|cmpi.w|#$39, d7
004C66|bgt.b|$4c84
004C68|move.w|-$12(a6), d1
004C6C|muls.w|#$a, d1
004C70|move.w|d7, d0
004C72|add.w|d1, d0
004C74|subi.w|#$30, d0
004C78|move.w|d0, -$12(a6)
004C7C|move.b|(a4)+, d0
004C7E|ext.w|d0
004C80|move.w|d0, d7
004C82|bra.b|$4c5c
004C84|cmpi.w|#$6c, d7
004C88|bne.b|$4cb0
004C8A|move.b|(a4)+, d0
004C8C|ext.w|d0
004C8E|move.w|d0, d7
004C90|cmpi.w|#$64, d7
004C94|beq.b|$4ca8
004C96|cmpi.w|#$6f, d7
004C9A|beq.b|$4ca8
004C9C|cmpi.w|#$75, d7
004CA0|beq.b|$4ca8
004CA2|cmpi.w|#$78, d7
004CA6|bne.b|$4cb0
004CA8|move.w|d7, d0
004CAA|andi.w|#$ffdf, d0
004CAE|move.w|d0, d7
004CB0|move.l|a6, d0
004CB2|move.l|d0, -(a7)
004CB4|move.w|#$5e, d0
004CB8|ext.l|d0
004CBA|sub.l|d0, (a7)
004CBC|move.l|(a7)+, d0
004CBE|move.l|d0, -$c(a6)
004CC2|movea.l|d0, a5
004CC4|move.w|d7, d0
004CC6|movea.l|#$7144, a0
004CCC|move.w|#$e, d1
004CD0|bra.b|$4cd4
004CD2|addq.w|#$4, a0
004CD4|cmp.w|(a0)+, d0
004CD6|dbeq|d1, $4cd2
004CDA|movea.l|(a0), a0
004CDC|jmp|(a0)
004CDE|bra.w|$4e2e
004CE2|movea.l|-$4(a6), a0
004CE6|addq.l|#$2, -$4(a6)
004CEA|move.w|(a0), d0
004CEC|move.w|d0, -$1e(a6)
004CF0|tst.w|-$1e(a6)
004CF4|bge.b|$4d04
004CF6|move.w|-$1e(a6), d0
004CFA|neg.w|d0
004CFC|move.w|d0, -$1e(a6)
004D00|moveq|#$2d, d0
004D02|move.b|d0, (a5)+
004D04|moveq|#$a, d0
004D06|move.w|d0, -(a7)
004D08|move.w|-$1e(a6), -(a7)
004D0C|move.l|a5, -(a7)
004D0E|jsr|$4ec4.l
004D14|addq.w|#$8, a7
004D16|movea.l|d0, a5
004D18|bra.w|$4e2e
004D1C|moveq|#$a, d0
004D1E|move.w|d0, -(a7)
004D20|movea.l|-$4(a6), a0
004D24|addq.l|#$2, -$4(a6)
004D28|move.w|(a0), -(a7)
004D2A|bra.b|$4d0c
004D2C|moveq|#$8, d0
004D2E|bra.b|$4d1e
004D30|moveq|#$10, d0
004D32|bra.b|$4d1e
004D34|movea.l|-$4(a6), a0
004D38|move.l|(a0), d0
004D3A|move.l|d0, -$1e(a6)
004D3E|addq.l|#$4, -$4(a6)
004D42|tst.l|-$1e(a6)
004D46|bge.b|$4d56
004D48|move.l|-$1e(a6), d0
004D4C|neg.l|d0
004D4E|move.l|d0, -$1e(a6)
004D52|moveq|#$2d, d0
004D54|move.b|d0, (a5)+
004D56|moveq|#$a, d0
004D58|move.w|d0, -(a7)
004D5A|move.l|-$1e(a6), -(a7)
004D5E|move.l|a5, -(a7)
004D60|jsr|$4f32.l
004D66|lea.l|$a(a7), a7
004D6A|bra.b|$4d16
004D6C|moveq|#$a, d0
004D6E|move.w|d0, -(a7)
004D70|movea.l|-$4(a6), a0
004D74|move.l|(a0), -(a7)
004D76|move.l|a5, -(a7)
004D78|jsr|$4f32.l
004D7E|lea.l|$a(a7), a7
004D82|movea.l|d0, a5
004D84|addq.l|#$4, -$4(a6)
004D88|bra.w|$4e2e
004D8C|moveq|#$8, d0
004D8E|bra.b|$4d6e
004D90|moveq|#$10, d0
004D92|bra.b|$4d6e
004D94|movea.l|-$4(a6), a0
004D98|move.l|(a0), d0
004D9A|move.l|$4(a0), d1
004D9E|move.l|d0, -$1e(a6)
004DA2|move.l|d1, -$1a(a6)
004DA6|addq.l|#$8, -$4(a6)
004DAA|move.l|a5, -(a7)
004DAC|move.w|-$12(a6), -(a7)
004DB0|move.l|-$1a(a6), -(a7)
004DB4|move.l|-$1e(a6), -(a7)
004DB8|move.w|d7, -(a7)
004DBA|jsr|$5bda.l
004DC0|lea.l|$10(a7), a7
004DC4|bra.w|$4d16
004DC8|movea.l|-$4(a6), a0
004DCC|move.l|(a0), d0
004DCE|move.l|d0, -$8(a6)
004DD2|bne.b|$4ddc
004DD4|move.l|#$713c, -$8(a6)
004DDC|addq.l|#$4, -$4(a6)
004DE0|move.l|-$8(a6), d0
004DE4|move.l|d0, -$c(a6)
004DE8|movea.l|d0, a5
004DEA|tst.b|(a5)+
004DEC|beq.b|$4e00
004DEE|tst.w|-$12(a6)
004DF2|blt.b|$4dea
004DF4|move.l|a5, d0
004DF6|sub.l|-$8(a6), d0
004DFA|cmp.w|-$12(a6), d0
004DFE|ble.b|$4dea
004E00|subq.l|#$1, a5
004E02|bra.b|$4e2e
004E04|movea.l|-$4(a6), a0
004E08|addq.l|#$2, -$4(a6)
004E0C|move.w|(a0), d0
004E0E|move.b|d0, -$1e(a6)
004E12|move.b|-$1e(a6), (a5)+
004E16|bra.b|$4e2e
004E18|movea.l|-$4(a6), a0
004E1C|move.l|(a0), -(a7)
004E1E|move.l|$8(a6), -(a7)
004E22|jsr|$4b58.l
004E28|addq.w|#$8, a7
004E2A|bra.w|$4d84
004E2E|move.l|-$c(a6), d0
004E32|move.l|d0, -(a7)
004E34|move.w|-$14(a6), d0
004E38|ext.l|d0
004E3A|add.l|d0, (a7)
004E3C|move.l|(a7)+, d0
004E3E|sub.l|a5, d0
004E40|move.w|d0, -$16(a6)
004E44|bge.b|$4e4a
004E46|clr.w|-$16(a6)
004E4A|tst.w|-$e(a6)
004E4E|bne.b|$4e6e
004E50|move.w|-$16(a6), d0
004E54|subq.w|#$1, -$16(a6)
004E58|tst.w|d0
004E5A|beq.b|$4e6e
004E5C|move.l|$8(a6), -(a7)
004E60|move.w|-$10(a6), -(a7)
004E64|jsr|$518a.l
004E6A|addq.w|#$6, a7
004E6C|bra.b|$4e50
004E6E|move.l|-$c(a6), d0
004E72|cmp.l|a5, d0
004E74|bcc.b|$4e92
004E76|move.l|$8(a6), -(a7)
004E7A|movea.l|-$c(a6), a0
004E7E|addq.l|#$1, -$c(a6)
004E82|move.b|(a0), d0
004E84|ext.w|d0
004E86|move.w|d0, -(a7)
004E88|jsr|$518a.l
004E8E|addq.w|#$6, a7
004E90|bra.b|$4e6e
004E92|tst.w|-$e(a6)
004E96|beq.w|$4b72
004E9A|move.w|-$16(a6), d0
004E9E|subq.w|#$1, -$16(a6)
004EA2|tst.w|d0
004EA4|beq.w|$4b72
004EA8|move.l|$8(a6), -(a7)
004EAC|move.w|-$10(a6), -(a7)
004EB0|jsr|$518a.l
004EB6|addq.w|#$6, a7
004EB8|bra.b|$4e9a
004EBA|movem.l|-$6a(a6), d7/a4-a5
004EC0|unlk|a6
004EC2|rts|
004EC4|link.w|a6, #$ffea
004EC8|movem.l|d6-d7/a5, (a7)
004ECC|move.w|$c(a6), d7
004ED0|movea.l|a6, a5
004ED2|clr.b|-(a5)
004ED4|move.w|d7, d0
004ED6|andi.l|#$ffff, d0
004EDC|divu.w|$e(a6), d0
004EE0|move.w|d0, d6
004EE2|beq.b|$4f06
004EE4|move.w|d7, d0
004EE6|andi.l|#$ffff, d0
004EEC|divu.w|$e(a6), d0
004EF0|swap|d0
004EF2|swap|d0
004EF4|clr.w|d0
004EF6|swap|d0
004EF8|movea.l|d0, a0
004EFA|adda.l|#$719e, a0
004F00|move.b|(a0), -(a5)
004F02|move.w|d6, d7
004F04|bra.b|$4ed4
004F06|move.w|d7, -(a7)
004F08|clr.w|-(a7)
004F0A|movea.l|(a7)+, a0
004F0C|adda.l|#$719e, a0
004F12|move.b|(a0), -(a5)
004F14|tst.b|(a5)
004F16|beq.b|$4f24
004F18|movea.l|$8(a6), a0
004F1C|addq.l|#$1, $8(a6)
004F20|move.b|(a5)+, (a0)
004F22|bra.b|$4f14
004F24|move.l|$8(a6), d0
004F28|movem.l|-$16(a6), d6-d7/a5
004F2E|unlk|a6
004F30|rts|
004F32|link.w|a6, #$ffe2
004F36|movem.l|d7/a4-a5, (a7)
004F3A|movea.l|$8(a6), a5
004F3E|move.w|$10(a6), d7
004F42|lea.l|-$1(a6), a4
004F46|clr.b|-(a4)
004F48|clr.l|d0
004F4A|move.w|d7, d0
004F4C|move.l|d0, -(a7)
004F4E|move.l|$c(a6), -(a7)
004F52|jsr|$6532.l
004F58|addq.w|#$8, a7
004F5A|move.l|d0, -$12(a6)
004F5E|beq.b|$4f84
004F60|clr.l|d0
004F62|move.w|d7, d0
004F64|move.l|d0, -(a7)
004F66|move.l|$c(a6), -(a7)
004F6A|jsr|$657a.l
004F70|addq.w|#$8, a7
004F72|movea.l|d0, a0
004F74|adda.l|#$719e, a0
004F7A|move.b|(a0), -(a4)
004F7C|move.l|-$12(a6), $c(a6)
004F82|bra.b|$4f48
004F84|movea.l|$c(a6), a0
004F88|adda.l|#$719e, a0
004F8E|move.b|(a0), -(a4)
004F90|tst.b|(a4)
004F92|beq.b|$4f98
004F94|move.b|(a4)+, (a5)+
004F96|bra.b|$4f90
004F98|move.l|a5, d0
004F9A|movem.l|-$1e(a6), d7/a4-a5
004FA0|unlk|a6
004FA2|rts|
004FA4|link.w|a6, #$fff8
004FA8|movem.l|d7/a5, (a7)
004FAC|movea.l|$8(a6), a5
004FB0|addq.w|#$1, $c(a5)
004FB4|ble.b|$4fc2
004FB6|move.l|a5, -(a7)
004FB8|movea.l|$e(a5), a0
004FBC|jsr|(a0)
004FBE|addq.w|#$4, a7
004FC0|bra.b|$4fca
004FC2|movea.l|(a5), a0
004FC4|addq.l|#$1, (a5)
004FC6|clr.w|d0
004FC8|move.b|(a0), d0
004FCA|move.w|d0, d7
004FCC|cmpi.w|#$d, d0
004FD0|bne.b|$4fde
004FD2|move.b|$16(a5), d0
004FD6|ext.w|d0
004FD8|andi.w|#$8, d0
004FDC|bne.b|$4fb0
004FDE|move.w|d7, d0
004FE0|movem.l|-$8(a6), d7/a5
004FE6|unlk|a6
004FE8|rts|
004FEA|link.w|a6, #$fffc
004FEE|movem.l|a5, (a7)
004FF2|movea.l|$a(a6), a5
004FF6|cmpi.l|#$5732, $e(a5)
004FFE|bne.b|$5026
005000|move.l|#$506e, $e(a5)
005008|move.l|#$515a, $12(a5)
005010|clr.w|$c(a5)
005014|ori.b|#$4, $16(a5)
00501A|move.w|$8(a6), $18(a5)
005020|move.w|$8(a6), d0
005024|bra.b|$5064
005026|cmpi.l|#$58bc, $e(a5)
00502E|bne.b|$503a
005030|move.l|#$50a2, $e(a5)
005038|bra.b|$5008
00503A|cmpi.l|#$5982, $e(a5)
005042|bne.b|$504e
005044|move.l|#$50f4, $e(a5)
00504C|bra.b|$5008
00504E|cmpi.l|#$5a06, $e(a5)
005056|bne.b|$5062
005058|move.l|#$5128, $e(a5)
005060|bra.b|$5008
005062|moveq|#$ff, d0
005064|movem.l|-$4(a6), a5
00506A|unlk|a6
00506C|rts|
00506E|link.w|a6, #$fffc
005072|movem.l|a5, (a7)
005076|movea.l|$8(a6), a5
00507A|move.l|#$5732, $e(a5)
005082|move.l|#$575c, $12(a5)
00508A|clr.w|$c(a5)
00508E|andi.b|#$fb, $16(a5)
005094|move.w|$18(a5), d0
005098|movem.l|-$4(a6), a5
00509E|unlk|a6
0050A0|rts|
0050A2|link.w|a6, #$fffc
0050A6|movem.l|a5, (a7)
0050AA|movea.l|$8(a6), a5
0050AE|move.l|#$58bc, $e(a5)
0050B6|move.l|#$5a22, $12(a5)
0050BE|move.l|(a5), d0
0050C0|sub.l|$4(a5), d0
0050C4|move.w|d0, $c(a5)
0050C8|ble.b|$50e0
0050CA|move.l|$8(a5), d0
0050CE|move.l|d0, -(a7)
0050D0|move.w|#$200, d0
0050D4|ext.l|d0
0050D6|add.l|d0, (a7)
0050D8|move.l|(a7)+, d0
0050DA|sub.l|(a5), d0
0050DC|move.w|d0, $c(a5)
0050E0|andi.b|#$fb, $16(a5)
0050E6|move.w|$18(a5), d0
0050EA|movem.l|-$4(a6), a5
0050F0|unlk|a6
0050F2|rts|
0050F4|link.w|a6, #$fffc
0050F8|movem.l|a5, (a7)
0050FC|movea.l|$8(a6), a5
005100|move.l|#$5982, $e(a5)
005108|move.l|#$5a6e, $12(a5)
005110|clr.w|$c(a5)
005114|andi.b|#$fb, $16(a5)
00511A|move.w|$18(a5), d0
00511E|movem.l|-$4(a6), a5
005124|unlk|a6
005126|rts|
005128|link.w|a6, #$fffc
00512C|movem.l|a5, (a7)
005130|movea.l|$8(a6), a5
005134|move.l|#$5a06, $e(a5)
00513C|move.l|(a5), -(a7)
00513E|jsr|$4ac8.l
005144|addq.w|#$4, a7
005146|neg.w|d0
005148|move.w|d0, $c(a5)
00514C|move.w|$18(a5), d0
005150|movem.l|-$4(a6), a5
005156|unlk|a6
005158|rts|
00515A|link.w|a6, #$fff8
00515E|movem.l|d7/a5, (a7)
005162|move.w|$8(a6), d7
005166|movea.l|$a(a6), a5
00516A|move.l|a5, -(a7)
00516C|movea.l|$e(a5), a0
005170|jsr|(a0)
005172|addq.w|#$4, a7
005174|move.l|a5, -(a7)
005176|move.w|d7, -(a7)
005178|jsr|$518a.l
00517E|addq.w|#$6, a7
005180|movem.l|-$8(a6), d7/a5
005186|unlk|a6
005188|rts|
00518A|link.w|a6, #$fff8
00518E|movem.l|d7/a5, (a7)
005192|move.w|$8(a6), d7
005196|movea.l|$a(a6), a5
00519A|cmpi.w|#$a, d7
00519E|bne.b|$51ba
0051A0|move.b|$16(a5), d0
0051A4|ext.w|d0
0051A6|andi.w|#$8, d0
0051AA|beq.b|$51ba
0051AC|move.l|a5, -(a7)
0051AE|moveq|#$d, d0
0051B0|move.w|d0, -(a7)
0051B2|jsr|$518a.l
0051B8|addq.w|#$6, a7
0051BA|subq.w|#$1, $c(a5)
0051BE|bge.b|$51ce
0051C0|move.l|a5, -(a7)
0051C2|move.w|d7, -(a7)
0051C4|movea.l|$12(a5), a0
0051C8|jsr|(a0)
0051CA|addq.w|#$6, a7
0051CC|bra.b|$51d6
0051CE|movea.l|(a5), a0
0051D0|addq.l|#$1, (a5)
0051D2|move.w|d7, d0
0051D4|move.b|d0, (a0)
0051D6|movem.l|-$8(a6), d7/a5
0051DC|unlk|a6
0051DE|rts|
0051E0|link.w|a6, #$fffc
0051E4|movem.l|a5, (a7)
0051E8|movea.l|#$7922, a5
0051EE|cmpa.l|#$7972, a5
0051F4|bcc.b|$5228
0051F6|tst.l|(a5)
0051F8|beq.b|$5208
0051FA|movea.l|(a5), a0
0051FC|move.b|$16(a0), d0
005200|ext.w|d0
005202|andi.w|#$1, d0
005206|bne.b|$5224
005208|moveq|#$ff, d0
00520A|move.w|d0, -(a7)
00520C|move.l|(a5), -(a7)
00520E|move.l|$c(a6), -(a7)
005212|move.l|$8(a6), -(a7)
005216|jsr|$53fa.l
00521C|lea.l|$e(a7), a7
005220|move.l|d0, (a5)
005222|bra.b|$522a
005224|addq.l|#$4, a5
005226|bra.b|$51ee
005228|clr.l|d0
00522A|movem.l|-$4(a6), a5
005230|unlk|a6
005232|rts|
005234|link.w|a6, #$fff4
005238|movem.l|d7/a4-a5, (a7)
00523C|movea.l|$8(a6), a5
005240|movea.l|$10(a6), a4
005244|move.w|$e(a6), d0
005248|muls.w|$c(a6), d0
00524C|move.w|d0, d7
00524E|move.b|$16(a4), d0
005252|ext.w|d0
005254|andi.w|#$4, d0
005258|beq.b|$5264
00525A|move.l|a4, -(a7)
00525C|movea.l|$e(a4), a0
005260|jsr|(a0)
005262|addq.w|#$4, a7
005264|tst.l|$8(a4)
005268|bne.b|$5276
00526A|move.b|$16(a4), d0
00526E|ext.w|d0
005270|andi.w|#$2, d0
005274|bne.b|$529c
005276|tst.w|d7
005278|beq.b|$5294
00527A|move.l|a4, -(a7)
00527C|clr.w|d0
00527E|move.b|(a5)+, d0
005280|move.w|d0, -(a7)
005282|jsr|$518a.l
005288|addq.w|#$6, a7
00528A|cmpi.w|#$ffff, d0
00528E|beq.b|$5294
005290|subq.w|#$1, d7
005292|bra.b|$5276
005294|tst.w|d7
005296|beq.b|$52c0
005298|clr.w|d0
00529A|bra.b|$52c4
00529C|move.w|d7, -(a7)
00529E|move.l|a5, -(a7)
0052A0|move.b|$17(a4), d0
0052A4|ext.w|d0
0052A6|move.w|d0, -(a7)
0052A8|jsr|$625e.l
0052AE|addq.w|#$8, a7
0052B0|move.w|d0, d1
0052B2|move.w|d7, d0
0052B4|cmp.w|d1, d0
0052B6|beq.b|$52c0
0052B8|ori.b|#$80, $16(a4)
0052BE|bra.b|$5298
0052C0|move.w|$e(a6), d0
0052C4|movem.l|-$c(a6), d7/a4-a5
0052CA|unlk|a6
0052CC|rts|
0052CE|link.w|a6, #$fdf8
0052D2|movem.l|d7/a5, (a7)
0052D6|movea.l|$8(a6), a5
0052DA|move.l|a5, -(a7)
0052DC|jsr|$5b4c.l
0052E2|addq.w|#$4, a7
0052E4|cmpi.w|#$ffff, d0
0052E8|bne.b|$52f0
0052EA|moveq|#$ff, d0
0052EC|bra.w|$539e
0052F0|move.w|$10(a6), -(a7)
0052F4|move.l|$c(a6), -(a7)
0052F8|move.b|$17(a5), d0
0052FC|ext.w|d0
0052FE|move.w|d0, -(a7)
005300|jsr|$5df6.l
005306|addq.w|#$8, a7
005308|tst.l|d0
00530A|bge.b|$537e
00530C|tst.w|$10(a6)
005310|bne.b|$52ea
005312|tst.l|$c(a6)
005316|blt.b|$52ea
005318|moveq|#$2, d0
00531A|move.w|d0, -(a7)
00531C|clr.l|-(a7)
00531E|move.b|$17(a5), d0
005322|ext.w|d0
005324|move.w|d0, -(a7)
005326|jsr|$5df6.l
00532C|addq.w|#$8, a7
00532E|move.l|d0, d1
005330|move.l|$c(a6), d0
005334|sub.l|d1, d0
005336|move.l|d0, d7
005338|beq.b|$537e
00533A|cmpi.l|#$200, d7
005340|blt.b|$5362
005342|move.w|#$200, -(a7)
005346|pea.l|-$200(a6)
00534A|move.b|$17(a5), d0
00534E|ext.w|d0
005350|move.w|d0, -(a7)
005352|jsr|$625e.l
005358|addq.w|#$8, a7
00535A|subi.l|#$200, d7
005360|bra.b|$533a
005362|tst.l|d7
005364|beq.b|$537e
005366|move.w|d7, d0
005368|move.w|d0, -(a7)
00536A|pea.l|-$200(a6)
00536E|move.b|$17(a5), d0
005372|ext.w|d0
005374|move.w|d0, -(a7)
005376|jsr|$625e.l
00537C|addq.w|#$8, a7
00537E|tst.l|$8(a5)
005382|beq.b|$539c
005384|move.w|$e(a6), d0
005388|andi.w|#$1ff, d0
00538C|swap|d0
00538E|clr.w|d0
005390|swap|d0
005392|add.l|$8(a5), d0
005396|move.l|d0, (a5)
005398|move.l|d0, $4(a5)
00539C|clr.w|d0
00539E|movem.l|-$208(a6), d7/a5
0053A4|unlk|a6
0053A6|rts|
0053A8|link.w|a6, #$fff8
0053AC|movem.l|a5, (a7)
0053B0|movea.l|$8(a6), a5
0053B4|moveq|#$1, d0
0053B6|move.w|d0, -(a7)
0053B8|clr.l|-(a7)
0053BA|move.b|$17(a5), d0
0053BE|ext.w|d0
0053C0|move.w|d0, -(a7)
0053C2|jsr|$5df6.l
0053C8|addq.w|#$8, a7
0053CA|move.l|d0, -$4(a6)
0053CE|cmpi.l|#$ffffffff, d0
0053D4|bne.b|$53da
0053D6|moveq|#$ff, d0
0053D8|bra.b|$53f0
0053DA|tst.l|$8(a5)
0053DE|beq.b|$53ec
0053E0|move.l|(a5), d0
0053E2|sub.l|$4(a5), d0
0053E6|ext.l|d0
0053E8|add.l|d0, -$4(a6)
0053EC|move.l|-$4(a6), d0
0053F0|movem.l|-$8(a6), a5
0053F6|unlk|a6
0053F8|rts|
0053FA|link.w|a6, #$ffe8
0053FE|movem.l|d5-d7/a5, (a7)
005402|movea.l|$10(a6), a5
005406|move.w|$14(a6), d7
00540A|moveq|#$1, d6
00540C|clr.w|-$2(a6)
005410|clr.w|-$4(a6)
005414|moveq|#$1, d0
005416|move.w|d0, -$6(a6)
00541A|movea.l|$c(a6), a0
00541E|addq.l|#$1, $c(a6)
005422|move.b|(a0), d5
005424|moveq|#$72, d0
005426|move.b|d0, -$8(a6)
00542A|move.b|d5, d0
00542C|ext.w|d0
00542E|cmpi.w|#$72, d0
005432|bne.w|$5548
005436|clr.w|d6
005438|moveq|#$77, d0
00543A|move.b|d0, -$8(a6)
00543E|movea.l|$c(a6), a0
005442|move.b|(a0), d5
005444|beq.b|$5472
005446|move.b|d5, d0
005448|ext.w|d0
00544A|cmpi.w|#$62, d0
00544E|bne.w|$556c
005452|clr.w|-$6(a6)
005456|addq.l|#$1, $c(a6)
00545A|movea.l|$c(a6), a0
00545E|move.b|(a0), d5
005460|beq.b|$5472
005462|move.b|d5, d0
005464|ext.w|d0
005466|cmpi.w|#$62, d0
00546A|bne.w|$558a
00546E|clr.w|-$6(a6)
005472|tst.w|d7
005474|bge.b|$548c
005476|tst.w|-$2(a6)
00547A|bne.b|$548c
00547C|move.w|d6, -(a7)
00547E|move.l|$8(a6), -(a7)
005482|jsr|$5e22.l
005488|addq.w|#$6, a7
00548A|move.w|d0, d7
00548C|tst.w|d7
00548E|bge.b|$54d0
005490|tst.w|-$2(a6)
005494|bne.b|$549c
005496|tst.w|-$4(a6)
00549A|beq.b|$54d0
00549C|move.w|#$1b6, -(a7)
0054A0|move.l|$8(a6), -(a7)
0054A4|jsr|$5c94.l
0054AA|addq.w|#$6, a7
0054AC|move.w|d0, d7
0054AE|blt.b|$54d0
0054B0|cmpi.w|#$1, d6
0054B4|beq.b|$54d0
0054B6|move.w|d7, -(a7)
0054B8|jsr|$5c44.l
0054BE|addq.w|#$2, a7
0054C0|move.w|d6, -(a7)
0054C2|move.l|$8(a6), -(a7)
0054C6|jsr|$5e22.l
0054CC|addq.w|#$6, a7
0054CE|move.w|d0, d7
0054D0|tst.w|d7
0054D2|blt.w|$558a
0054D6|tst.w|-$4(a6)
0054DA|beq.b|$54ec
0054DC|moveq|#$2, d0
0054DE|move.w|d0, -(a7)
0054E0|clr.l|-(a7)
0054E2|move.w|d7, -(a7)
0054E4|jsr|$5df6.l
0054EA|addq.w|#$8, a7
0054EC|move.l|a5, d0
0054EE|bne.b|$550e
0054F0|moveq|#$1a, d0
0054F2|move.w|d0, -(a7)
0054F4|jsr|$49f0.l
0054FA|addq.w|#$2, a7
0054FC|movea.l|d0, a5
0054FE|move.l|a5, d0
005500|bne.b|$550e
005502|move.w|d7, -(a7)
005504|jsr|$5c44.l
00550A|addq.w|#$2, a7
00550C|bra.b|$558a
00550E|moveq|#$1, d0
005510|move.b|d0, $16(a5)
005514|tst.w|-$6(a6)
005518|beq.b|$5520
00551A|ori.b|#$8, $16(a5)
005520|clr.l|d0
005522|move.l|d0, $4(a5)
005526|move.l|d0, (a5)
005528|move.l|d0, $8(a5)
00552C|clr.w|$c(a5)
005530|move.l|#$5732, $e(a5)
005538|move.l|#$575c, $12(a5)
005540|move.b|d7, $17(a5)
005544|move.l|a5, d0
005546|bra.b|$558c
005548|move.b|d5, d0
00554A|ext.w|d0
00554C|cmpi.w|#$77, d0
005550|bne.b|$555a
005552|addq.w|#$1, -$2(a6)
005556|bra.w|$543e
00555A|move.b|d5, d0
00555C|ext.w|d0
00555E|cmpi.w|#$61, d0
005562|bne.b|$558a
005564|addq.w|#$1, -$4(a6)
005568|bra.w|$543e
00556C|move.b|d5, d0
00556E|ext.w|d0
005570|cmpi.w|#$2b, d0
005574|beq.b|$5584
005576|move.b|-$8(a6), d1
00557A|ext.w|d1
00557C|move.b|d5, d0
00557E|ext.w|d0
005580|cmp.w|d1, d0
005582|bne.b|$558a
005584|moveq|#$2, d6
005586|bra.w|$5456
00558A|clr.l|d0
00558C|movem.l|-$18(a6), d5-d7/a5
005592|unlk|a6
005594|rts|
005596|link.w|a6, #$fffc
00559A|movem.l|a5, (a7)
00559E|movea.l|$e(a6), a5
0055A2|move.l|$8(a6), d0
0055A6|move.l|d0, (a5)
0055A8|move.l|d0, $8(a5)
0055AC|move.l|#$5a06, $e(a5)
0055B4|move.w|$c(a6), d0
0055B8|neg.w|d0
0055BA|move.w|d0, $c(a5)
0055BE|cmpi.w|#$8001, $c(a5)
0055C4|bge.b|$55d6
0055C6|move.w|#$7fff, $c(a5)
0055CC|move.l|#$5606, $12(a5)
0055D4|bra.b|$55de
0055D6|move.l|#$55ea, $12(a5)
0055DE|move.l|a5, d0
0055E0|movem.l|-$4(a6), a5
0055E6|unlk|a6
0055E8|rts|
0055EA|link.w|a6, #$fffc
0055EE|movem.l|a5, (a7)
0055F2|movea.l|$a(a6), a5
0055F6|clr.w|$c(a5)
0055FA|moveq|#$ff, d0
0055FC|movem.l|-$4(a6), a5
005602|unlk|a6
005604|rts|
005606|link.w|a6, #$fffc
00560A|movem.l|a5, (a7)
00560E|movea.l|$a(a6), a5
005612|move.w|#$7fff, $c(a5)
005618|movea.l|(a5), a0
00561A|addq.l|#$1, (a5)
00561C|move.w|$8(a6), d0
005620|move.b|d0, (a0)
005622|movem.l|-$4(a6), a5
005628|unlk|a6
00562A|rts|
00562C|link.w|a6, #$fff8
005630|movem.l|d7/a5, (a7)
005634|movea.l|$8(a6), a5
005638|tst.l|$8(a5)
00563C|bne.b|$568a
00563E|move.b|$16(a5), d0
005642|ext.w|d0
005644|andi.w|#$2, d0
005648|bne.b|$5678
00564A|move.b|$17(a5), d0
00564E|ext.w|d0
005650|move.w|d0, -(a7)
005652|jsr|$5dd6.l
005658|addq.w|#$2, a7
00565A|move.w|d0, d7
00565C|beq.b|$5666
00565E|cmpa.l|#$798c, a5
005664|bne.b|$5678
005666|move.w|#$200, -(a7)
00566A|jsr|$49f0.l
005670|addq.w|#$2, a7
005672|move.l|d0, $8(a5)
005676|bne.b|$568a
005678|move.l|#$5982, $e(a5)
005680|move.l|#$5a6e, $12(a5)
005688|bra.b|$56e8
00568A|move.b|$16(a5), d0
00568E|ext.w|d0
005690|andi.w|#$2, d0
005694|bne.b|$56b8
005696|tst.w|d7
005698|beq.b|$56b8
00569A|cmpa.l|#$798c, a5
0056A0|bne.b|$56b8
0056A2|move.l|#$58bc, $e(a5)
0056AA|move.l|#$5aea, $12(a5)
0056B2|move.l|$8(a5), d0
0056B6|bra.b|$56de
0056B8|move.l|#$58bc, $e(a5)
0056C0|move.l|#$5a22, $12(a5)
0056C8|move.b|$17(a5), d0
0056CC|ext.w|d0
0056CE|move.w|d0, -(a7)
0056D0|jsr|$56f2.l
0056D6|addq.w|#$2, a7
0056D8|ext.l|d0
0056DA|add.l|$8(a5), d0
0056DE|move.l|d0, (a5)
0056E0|move.l|d0, $4(a5)
0056E4|clr.w|$c(a5)
0056E8|movem.l|-$8(a6), d7/a5
0056EE|unlk|a6
0056F0|rts|
0056F2|link.w|a6, #$fffc
0056F6|movem.l|d7, (a7)
0056FA|moveq|#$1, d0
0056FC|move.w|d0, -(a7)
0056FE|clr.l|-(a7)
005700|move.w|$8(a6), -(a7)
005704|jsr|$5df6.l
00570A|addq.w|#$8, a7
00570C|move.l|d0, d7
00570E|cmpi.l|#$ffffffff, d0
005714|bne.b|$571a
005716|clr.w|d0
005718|bra.b|$5728
00571A|move.w|d7, d0
00571C|andi.l|#$ffff, d0
005722|divu.w|#$200, d0
005726|swap|d0
005728|movem.l|-$4(a6), d7
00572E|unlk|a6
005730|rts|
005732|link.w|a6, #$fffc
005736|movem.l|a5, (a7)
00573A|movea.l|$8(a6), a5
00573E|move.l|a5, -(a7)
005740|jsr|$562c.l
005746|addq.w|#$4, a7
005748|move.l|a5, -(a7)
00574A|movea.l|$e(a5), a0
00574E|jsr|(a0)
005750|addq.w|#$4, a7
005752|movem.l|-$4(a6), a5
005758|unlk|a6
00575A|rts|
00575C|link.w|a6, #$fff8
005760|movem.l|d7/a5, (a7)
005764|move.w|$8(a6), d7
005768|movea.l|$a(a6), a5
00576C|move.l|a5, -(a7)
00576E|jsr|$562c.l
005774|addq.w|#$4, a7
005776|move.l|a5, -(a7)
005778|move.w|d7, -(a7)
00577A|movea.l|$12(a5), a0
00577E|jsr|(a0)
005780|addq.w|#$6, a7
005782|movem.l|-$8(a6), d7/a5
005788|unlk|a6
00578A|rts|
00578C|link.w|a6, #$fffc
005790|movem.l|a5, (a7)
005794|movea.l|#$796e, a5
00579A|cmpa.l|#$7922, a5
0057A0|bcs.b|$57b4
0057A2|tst.l|(a5)
0057A4|beq.b|$57b0
0057A6|move.l|(a5), -(a7)
0057A8|jsr|$57be.l
0057AE|addq.w|#$4, a7
0057B0|subq.l|#$4, a5
0057B2|bra.b|$579a
0057B4|movem.l|-$4(a6), a5
0057BA|unlk|a6
0057BC|rts|
0057BE|link.w|a6, #$fff8
0057C2|movem.l|d7/a5, (a7)
0057C6|movea.l|$8(a6), a5
0057CA|move.b|$16(a5), d0
0057CE|ext.w|d0
0057D0|andi.w|#$1, d0
0057D4|bne.b|$57da
0057D6|moveq|#$ff, d0
0057D8|bra.b|$581a
0057DA|move.l|a5, -(a7)
0057DC|jsr|$5824.l
0057E2|addq.w|#$4, a7
0057E4|move.w|d0, d7
0057E6|move.b|$17(a5), d0
0057EA|ext.w|d0
0057EC|move.w|d0, -(a7)
0057EE|jsr|$5c44.l
0057F4|addq.w|#$2, a7
0057F6|tst.l|$8(a5)
0057FA|beq.b|$5814
0057FC|move.b|$16(a5), d0
005800|ext.w|d0
005802|andi.w|#$2, d0
005806|bne.b|$5814
005808|move.l|$8(a5), -(a7)
00580C|jsr|$4a08.l
005812|addq.w|#$4, a7
005814|clr.b|$16(a5)
005818|move.w|d7, d0
00581A|movem.l|-$8(a6), d7/a5
005820|unlk|a6
005822|rts|
005824|link.w|a6, #$fff8
005828|movem.l|d7/a5, (a7)
00582C|movea.l|$8(a6), a5
005830|clr.w|$c(a5)
005834|clr.w|$71c6.l
00583A|move.b|$16(a5), d0
00583E|ext.w|d0
005840|andi.w|#$80, d0
005844|bne.b|$58b0
005846|move.l|(a5), d0
005848|sub.l|$4(a5), d0
00584C|move.w|d0, d7
00584E|ble.b|$587e
005850|move.w|d7, -(a7)
005852|move.l|$4(a5), -(a7)
005856|move.b|$17(a5), d0
00585A|ext.w|d0
00585C|move.w|d0, -(a7)
00585E|jsr|$625e.l
005864|addq.w|#$8, a7
005866|move.w|d0, d1
005868|move.w|d7, d0
00586A|cmp.w|d1, d0
00586C|beq.b|$587e
00586E|move.w|$71c6.l, d0
005874|ext.l|d0
005876|cmpi.l|#$20, d0
00587C|bne.b|$58aa
00587E|tst.w|d7
005880|blt.b|$58a6
005882|move.l|$8(a5), d0
005886|move.l|d0, -(a7)
005888|move.w|#$200, d0
00588C|ext.l|d0
00588E|add.l|d0, (a7)
005890|move.l|(a7)+, d0
005892|cmp.l|(a5), d0
005894|bne.b|$58a2
005896|move.l|$8(a5), d0
00589A|move.l|d0, (a5)
00589C|move.l|d0, $4(a5)
0058A0|bra.b|$58a6
0058A2|move.l|(a5), $4(a5)
0058A6|clr.w|d0
0058A8|bra.b|$58b2
0058AA|ori.b|#$80, $16(a5)
0058B0|moveq|#$ff, d0
0058B2|movem.l|-$8(a6), d7/a5
0058B8|unlk|a6
0058BA|rts|
0058BC|link.w|a6, #$fffc
0058C0|movem.l|a5, (a7)
0058C4|movea.l|$8(a6), a5
0058C8|move.l|a5, -(a7)
0058CA|jsr|$5824.l
0058D0|addq.w|#$4, a7
0058D2|tst.w|d0
0058D4|beq.b|$58dc
0058D6|moveq|#$ff, d0
0058D8|bra.w|$5978
0058DC|cmpi.l|#$5aea, $799e.l
0058E6|bne.b|$58f6
0058E8|move.l|#$798c, -(a7)
0058EE|jsr|$5824.l
0058F4|addq.w|#$4, a7
0058F6|clr.w|$71c6.l
0058FC|move.l|$8(a5), d0
005900|move.l|d0, -(a7)
005902|move.w|#$200, d0
005906|ext.l|d0
005908|add.l|d0, (a7)
00590A|move.l|(a7)+, d0
00590C|sub.l|$4(a5), d0
005910|move.w|d0, -(a7)
005912|move.l|$4(a5), -(a7)
005916|move.b|$17(a5), d0
00591A|ext.w|d0
00591C|move.w|d0, -(a7)
00591E|jsr|$5eae.l
005924|addq.w|#$8, a7
005926|neg.w|d0
005928|move.w|d0, $c(a5)
00592C|cmpi.w|#$1, d0
005930|bne.b|$594e
005932|move.w|$71c6.l, d0
005938|ext.l|d0
00593A|cmpi.l|#$20, d0
005940|beq.b|$5948
005942|ori.b|#$80, $16(a5)
005948|clr.w|$c(a5)
00594C|bra.b|$58d6
00594E|tst.w|$c(a5)
005952|bne.b|$595e
005954|ori.b|#$40, $16(a5)
00595A|bra.w|$58d6
00595E|move.w|$c(a5), d0
005962|addq.w|#$1, $c(a5)
005966|movea.l|$4(a5), a0
00596A|suba.w|d0, a0
00596C|move.l|a0, $4(a5)
005970|movea.l|(a5), a0
005972|addq.l|#$1, (a5)
005974|clr.w|d0
005976|move.b|(a0), d0
005978|movem.l|-$4(a6), a5
00597E|unlk|a6
005980|rts|
005982|link.w|a6, #$fffa
005986|movem.l|a5, (a7)
00598A|movea.l|$8(a6), a5
00598E|cmpi.l|#$5aea, $799e.l
005998|bne.b|$59a8
00599A|move.l|#$798c, -(a7)
0059A0|jsr|$5824.l
0059A6|addq.w|#$4, a7
0059A8|clr.w|$c(a5)
0059AC|clr.w|$71c6.l
0059B2|moveq|#$1, d0
0059B4|move.w|d0, -(a7)
0059B6|pea.l|-$2(a6)
0059BA|move.b|$17(a5), d0
0059BE|ext.w|d0
0059C0|move.w|d0, -(a7)
0059C2|jsr|$5eae.l
0059C8|addq.w|#$8, a7
0059CA|cmpi.w|#$ffff, d0
0059CE|beq.b|$59dc
0059D0|tst.w|d0
0059D2|beq.b|$59f4
0059D4|clr.w|d0
0059D6|move.b|-$2(a6), d0
0059DA|bra.b|$59fc
0059DC|move.w|$71c6.l, d0
0059E2|ext.l|d0
0059E4|cmpi.l|#$20, d0
0059EA|beq.b|$59fa
0059EC|ori.b|#$80, $16(a5)
0059F2|bra.b|$59fa
0059F4|ori.b|#$40, $16(a5)
0059FA|moveq|#$ff, d0
0059FC|movem.l|-$6(a6), a5
005A02|unlk|a6
005A04|rts|
005A06|link.w|a6, #$fffc
005A0A|movem.l|a5, (a7)
005A0E|movea.l|$8(a6), a5
005A12|clr.w|$c(a5)
005A16|moveq|#$ff, d0
005A18|movem.l|-$4(a6), a5
005A1E|unlk|a6
005A20|rts|
005A22|link.w|a6, #$fffc
005A26|movem.l|a5, (a7)
005A2A|movea.l|$a(a6), a5
005A2E|move.l|a5, -(a7)
005A30|jsr|$5b4c.l
005A36|addq.w|#$4, a7
005A38|tst.w|d0
005A3A|beq.b|$5a40
005A3C|moveq|#$ff, d0
005A3E|bra.b|$5a64
005A40|move.l|$8(a5), d0
005A44|move.l|d0, -(a7)
005A46|move.w|#$200, d0
005A4A|ext.l|d0
005A4C|add.l|d0, (a7)
005A4E|move.l|(a7)+, d0
005A50|sub.l|$4(a5), d0
005A54|subq.w|#$1, d0
005A56|move.w|d0, $c(a5)
005A5A|movea.l|(a5), a0
005A5C|addq.l|#$1, (a5)
005A5E|move.w|$8(a6), d0
005A62|move.b|d0, (a0)
005A64|movem.l|-$4(a6), a5
005A6A|unlk|a6
005A6C|rts|
005A6E|link.w|a6, #$fff6
005A72|movem.l|d7/a5, (a7)
005A76|move.w|$8(a6), d7
005A7A|movea.l|$a(a6), a5
005A7E|move.b|d7, -$2(a6)
005A82|clr.w|$c(a5)
005A86|clr.w|$71c6.l
005A8C|move.b|$16(a5), d0
005A90|ext.w|d0
005A92|andi.w|#$80, d0
005A96|bne.b|$5ade
005A98|move.l|a5, -(a7)
005A9A|jsr|$5b4c.l
005AA0|addq.w|#$4, a7
005AA2|tst.w|d0
005AA4|bne.b|$5ade
005AA6|moveq|#$1, d0
005AA8|move.w|d0, -(a7)
005AAA|pea.l|-$2(a6)
005AAE|move.b|$17(a5), d0
005AB2|ext.w|d0
005AB4|move.w|d0, -(a7)
005AB6|jsr|$625e.l
005ABC|addq.w|#$8, a7
005ABE|cmpi.w|#$1, d0
005AC2|bne.b|$5ac8
005AC4|move.w|d7, d0
005AC6|bra.b|$5ae0
005AC8|move.w|$71c6.l, d0
005ACE|ext.l|d0
005AD0|cmpi.l|#$20, d0
005AD6|beq.b|$5ade
005AD8|ori.b|#$80, $16(a5)
005ADE|moveq|#$ff, d0
005AE0|movem.l|-$a(a6), d7/a5
005AE6|unlk|a6
005AE8|rts|
005AEA|link.w|a6, #$fffc
005AEE|movem.l|a5, (a7)
005AF2|movea.l|$a(a6), a5
005AF6|clr.w|$c(a5)
005AFA|move.l|$8(a5), d0
005AFE|move.l|d0, -(a7)
005B00|move.w|#$200, d0
005B04|ext.l|d0
005B06|add.l|d0, (a7)
005B08|move.l|(a7)+, d0
005B0A|cmp.l|(a5), d0
005B0C|bne.b|$5b1c
005B0E|move.l|a5, -(a7)
005B10|jsr|$5824.l
005B16|addq.w|#$4, a7
005B18|tst.w|d0
005B1A|bne.b|$5b3a
005B1C|movea.l|(a5), a0
005B1E|addq.l|#$1, (a5)
005B20|move.w|$8(a6), d0
005B24|move.b|d0, (a0)
005B26|cmpi.w|#$a, d0
005B2A|bne.b|$5b3e
005B2C|move.l|a5, -(a7)
005B2E|jsr|$5824.l
005B34|addq.w|#$4, a7
005B36|tst.w|d0
005B38|beq.b|$5b3e
005B3A|moveq|#$ff, d0
005B3C|bra.b|$5b42
005B3E|move.w|$8(a6), d0
005B42|movem.l|-$4(a6), a5
005B48|unlk|a6
005B4A|rts|
005B4C|link.w|a6, #$fffc
005B50|movem.l|a5, (a7)
005B54|movea.l|$8(a6), a5
005B58|move.b|$16(a5), d0
005B5C|ext.w|d0
005B5E|andi.w|#$4, d0
005B62|beq.b|$5b6e
005B64|move.l|a5, -(a7)
005B66|movea.l|$e(a5), a0
005B6A|jsr|(a0)
005B6C|addq.w|#$4, a7
005B6E|move.l|$4(a5), d0
005B72|cmp.l|(a5), d0
005B74|bhi.b|$5b82
005B76|move.l|a5, -(a7)
005B78|jsr|$5824.l
005B7E|addq.w|#$4, a7
005B80|bra.b|$5bb6
005B82|moveq|#$1, d0
005B84|move.w|d0, -(a7)
005B86|move.l|(a5), d0
005B88|sub.l|$4(a5), d0
005B8C|ext.l|d0
005B8E|move.l|d0, -(a7)
005B90|move.b|$17(a5), d0
005B94|ext.w|d0
005B96|move.w|d0, -(a7)
005B98|jsr|$5df6.l
005B9E|addq.w|#$8, a7
005BA0|cmpi.l|#$ffffffff, d0
005BA6|bne.b|$5bac
005BA8|moveq|#$ff, d0
005BAA|bra.b|$5bb6
005BAC|move.l|(a5), $4(a5)
005BB0|clr.w|$c(a5)
005BB4|clr.w|d0
005BB6|movem.l|-$4(a6), a5
005BBC|unlk|a6
005BBE|rts|
005BC0|link.w|a6, #$0
005BC4|jsr|$578c.l
005BCA|move.w|$8(a6), -(a7)
005BCE|jsr|$5c16.l
005BD4|addq.w|#$2, a7
005BD6|unlk|a6
005BD8|rts|
005BDA|link.w|a6, #$0
005BDE|move.l|#$79c0, -(a7)
005BE4|move.l|#$79a6, -(a7)
005BEA|jsr|$4b04.l
005BF0|addq.w|#$8, a7
005BF2|move.l|#$79e3, -(a7)
005BF8|move.l|#$79a6, -(a7)
005BFE|jsr|$4b04.l
005C04|addq.w|#$8, a7
005C06|moveq|#$1, d0
005C08|move.w|d0, -(a7)
005C0A|jsr|$5bc0.l
005C10|addq.w|#$2, a7
005C12|unlk|a6
005C14|rts|
005C16|link.w|a6, #$0
005C1A|move.w|$8(a6), -(a7)
005C1E|moveq|#$4c, d0
005C20|move.w|d0, -(a7)
005C22|jsr|$650c.l
005C28|addq.w|#$4, a7
005C2A|unlk|a6
005C2C|rts|
005C2E|move.l|$4(a7), d0
005C32|swap|d0
005C34|ror.w|#$8, d0
005C36|swap|d0
005C38|rol.w|#$8, d0
005C3A|rts|
005C3C|move.w|$4(a7), d0
005C40|ror.w|#$8, d0
005C42|rts|
005C44|link.w|a6, #$0
005C48|cmpi.w|#$5, $8(a6)
005C4E|bgt.b|$5c62
005C50|move.w|$8(a6), -(a7)
005C54|jsr|$628e.l
005C5A|addq.w|#$2, a7
005C5C|cmpi.w|#$43, d0
005C60|beq.b|$5c8e
005C62|moveq|#$3f, d0
005C64|move.w|d0, -(a7)
005C66|move.w|$8(a6), -(a7)
005C6A|jsr|$62e8.l
005C70|addq.w|#$4, a7
005C72|move.w|$8(a6), -(a7)
005C76|moveq|#$3e, d0
005C78|move.w|d0, -(a7)
005C7A|jsr|$650c.l
005C80|addq.w|#$4, a7
005C82|move.l|d0, -(a7)
005C84|jsr|$638a.l
005C8A|addq.w|#$4, a7
005C8C|bra.b|$5c90
005C8E|clr.w|d0
005C90|unlk|a6
005C92|rts|
005C94|link.w|a6, #$ffde
005C98|movem.l|d7, (a7)
005C9C|clr.w|-(a7)
005C9E|move.l|$8(a6), -(a7)
005CA2|moveq|#$3c, d0
005CA4|move.w|d0, -(a7)
005CA6|jsr|$650c.l
005CAC|addq.w|#$8, a7
005CAE|move.w|d0, d7
005CB0|bge.b|$5cf6
005CB2|cmpi.w|#$fffd, d7
005CB6|blt.b|$5ccc
005CB8|cmpi.w|#$ffff, d7
005CBC|bgt.b|$5ccc
005CBE|move.w|d7, -(a7)
005CC0|jsr|$631e.l
005CC6|addq.w|#$2, a7
005CC8|move.w|d0, d7
005CCA|bra.b|$5d04
005CCC|pea.l|-$1e(a6)
005CD0|move.l|$8(a6), -(a7)
005CD4|jsr|$60c4.l
005CDA|addq.w|#$8, a7
005CDC|tst.w|d0
005CDE|blt.b|$5d04
005CE0|clr.w|-(a7)
005CE2|move.l|$8(a6), -(a7)
005CE6|moveq|#$3c, d0
005CE8|move.w|d0, -(a7)
005CEA|jsr|$650c.l
005CF0|addq.w|#$8, a7
005CF2|move.w|d0, d7
005CF4|blt.b|$5d04
005CF6|moveq|#$46, d0
005CF8|move.w|d0, -(a7)
005CFA|move.w|d7, -(a7)
005CFC|jsr|$62e8.l
005D02|addq.w|#$4, a7
005D04|move.w|d7, d0
005D06|ext.l|d0
005D08|move.l|d0, -(a7)
005D0A|jsr|$638a.l
005D10|addq.w|#$4, a7
005D12|movem.l|-$22(a6), d7
005D18|unlk|a6
005D1A|rts|
005D1C|link.w|a6, #$fffc
005D20|movem.l|d7, (a7)
005D24|move.w|$8(a6), -(a7)
005D28|moveq|#$45, d0
005D2A|move.w|d0, -(a7)
005D2C|jsr|$650c.l
005D32|addq.w|#$4, a7
005D34|move.w|d0, d7
005D36|bge.b|$5d48
005D38|move.w|d7, d0
005D3A|ext.l|d0
005D3C|move.l|d0, -(a7)
005D3E|jsr|$638a.l
005D44|addq.w|#$4, a7
005D46|bra.b|$5d6a
005D48|move.w|$8(a6), -(a7)
005D4C|jsr|$628e.l
005D52|addq.w|#$2, a7
005D54|move.w|d0, $8(a6)
005D58|blt.b|$5d68
005D5A|move.w|$8(a6), -(a7)
005D5E|move.w|d7, -(a7)
005D60|jsr|$62e8.l
005D66|addq.w|#$4, a7
005D68|move.w|d7, d0
005D6A|movem.l|-$4(a6), d7
005D70|unlk|a6
005D72|rts|
005D74|link.w|a6, #$fffc
005D78|movem.l|d7, (a7)
005D7C|move.w|$8(a6), -(a7)
005D80|move.w|$a(a6), -(a7)
005D84|moveq|#$46, d1
005D86|move.w|d1, -(a7)
005D88|jsr|$650c.l
005D8E|addq.w|#$6, a7
005D90|move.w|d0, d7
005D92|tst.w|d0
005D94|bne.b|$5dbe
005D96|move.w|$8(a6), -(a7)
005D9A|jsr|$628e.l
005DA0|addq.w|#$2, a7
005DA2|move.w|d0, $8(a6)
005DA6|blt.b|$5dbe
005DA8|move.w|$8(a6), -(a7)
005DAC|move.w|$a(a6), -(a7)
005DB0|jsr|$62e8.l
005DB6|addq.w|#$4, a7
005DB8|move.w|$a(a6), d0
005DBC|bra.b|$5dcc
005DBE|move.w|d7, d0
005DC0|ext.l|d0
005DC2|move.l|d0, -(a7)
005DC4|jsr|$638a.l
005DCA|addq.w|#$4, a7
005DCC|movem.l|-$4(a6), d7
005DD2|unlk|a6
005DD4|rts|
005DD6|link.w|a6, #$0
005DDA|move.w|$8(a6), -(a7)
005DDE|jsr|$628e.l
005DE4|addq.w|#$2, a7
005DE6|cmpi.w|#$43, d0
005DEA|bne.b|$5df0
005DEC|moveq|#$1, d0
005DEE|bra.b|$5df2
005DF0|clr.w|d0
005DF2|unlk|a6
005DF4|rts|
005DF6|link.w|a6, #$0
005DFA|move.w|$e(a6), -(a7)
005DFE|move.w|$8(a6), -(a7)
005E02|move.l|$a(a6), -(a7)
005E06|moveq|#$42, d0
005E08|move.w|d0, -(a7)
005E0A|jsr|$650c.l
005E10|lea.l|$a(a7), a7
005E14|move.l|d0, -(a7)
005E16|jsr|$638a.l
005E1C|addq.w|#$4, a7
005E1E|unlk|a6
005E20|rts|
005E22|link.w|a6, #$ffde
005E26|movem.l|d7, (a7)
005E2A|move.w|$c(a6), -(a7)
005E2E|move.l|$8(a6), -(a7)
005E32|moveq|#$3d, d0
005E34|move.w|d0, -(a7)
005E36|jsr|$650c.l
005E3C|addq.w|#$8, a7
005E3E|move.w|d0, d7
005E40|bge.b|$5e88
005E42|cmpi.w|#$fffd, d7
005E46|blt.b|$5e5c
005E48|cmpi.w|#$ffff, d7
005E4C|bgt.b|$5e5c
005E4E|move.w|d7, -(a7)
005E50|jsr|$631e.l
005E56|addq.w|#$2, a7
005E58|move.w|d0, d7
005E5A|bra.b|$5e96
005E5C|pea.l|-$1e(a6)
005E60|move.l|$8(a6), -(a7)
005E64|jsr|$60c4.l
005E6A|addq.w|#$8, a7
005E6C|tst.w|d0
005E6E|blt.b|$5e96
005E70|move.w|$c(a6), -(a7)
005E74|move.l|$8(a6), -(a7)
005E78|moveq|#$3d, d0
005E7A|move.w|d0, -(a7)
005E7C|jsr|$650c.l
005E82|addq.w|#$8, a7
005E84|move.w|d0, d7
005E86|blt.b|$5e96
005E88|moveq|#$46, d0
005E8A|move.w|d0, -(a7)
005E8C|move.w|d7, -(a7)
005E8E|jsr|$62e8.l
005E94|addq.w|#$4, a7
005E96|move.w|d7, d0
005E98|ext.l|d0
005E9A|move.l|d0, -(a7)
005E9C|jsr|$638a.l
005EA2|addq.w|#$4, a7
005EA4|movem.l|-$22(a6), d7
005EAA|unlk|a6
005EAC|rts|
005EAE|link.w|a6, #$fff0
005EB2|movem.l|d5-d7/a5, (a7)
005EB6|move.w|$8(a6), -(a7)
005EBA|jsr|$628e.l
005EC0|addq.w|#$2, a7
005EC2|cmpi.w|#$43, d0
005EC6|bne.w|$5f9c
005ECA|clr.w|d6
005ECC|move.b|$81db.l, d0
005ED2|ext.w|d0
005ED4|move.w|d0, d7
005ED6|move.b|$81da.l, d0
005EDC|ext.w|d0
005EDE|ext.l|d0
005EE0|addi.l|#$81da, d0
005EE6|movea.l|d0, a5
005EE8|subq.w|#$1, $e(a6)
005EEC|blt.w|$5f84
005EF0|subq.w|#$1, d7
005EF2|bge.b|$5f60
005EF4|moveq|#$51, d0
005EF6|move.b|d0, $81da.l
005EFC|clr.b|$81db.l
005F02|move.l|#$81da, -(a7)
005F08|moveq|#$a, d0
005F0A|move.w|d0, -(a7)
005F0C|jsr|$650c.l
005F12|addq.w|#$6, a7
005F14|move.w|d0, d7
005F16|bge.b|$5f20
005F18|move.w|d7, d0
005F1A|ext.l|d0
005F1C|bra.w|$5fba
005F20|moveq|#$a, d0
005F22|move.w|d0, -(a7)
005F24|moveq|#$2, d0
005F26|move.w|d0, -(a7)
005F28|moveq|#$3, d0
005F2A|move.w|d0, -(a7)
005F2C|jsr|$651c.l
005F32|addq.w|#$6, a7
005F34|moveq|#$2, d0
005F36|move.b|d0, $81da.l
005F3C|move.b|$81db.l, d0
005F42|ext.w|d0
005F44|move.w|d0, d7
005F46|move.b|$81da.l, d0
005F4C|ext.w|d0
005F4E|ext.l|d0
005F50|addi.l|#$81da, d0
005F56|movea.l|d0, a5
005F58|movea.w|d7, a0
005F5A|adda.l|a5, a0
005F5C|moveq|#$a, d0
005F5E|move.b|d0, (a0)
005F60|move.b|(a5)+, d0
005F62|ext.w|d0
005F64|move.w|d0, d5
005F66|cmpi.w|#$1a, d5
005F6A|bne.b|$5f70
005F6C|clr.w|d7
005F6E|bra.b|$5f84
005F70|movea.l|$a(a6), a0
005F74|addq.l|#$1, $a(a6)
005F78|move.b|d5, (a0)
005F7A|addq.w|#$1, d6
005F7C|cmpi.w|#$a, d5
005F80|bne.w|$5ee8
005F84|move.l|a5, d0
005F86|subi.l|#$81da, d0
005F8C|move.b|d0, $81da.l
005F92|move.b|d7, $81db.l
005F98|move.w|d6, d0
005F9A|bra.b|$5fc4
005F9C|move.l|$a(a6), -(a7)
005FA0|move.w|$e(a6), d0
005FA4|ext.l|d0
005FA6|move.l|d0, -(a7)
005FA8|move.w|$8(a6), -(a7)
005FAC|moveq|#$3f, d0
005FAE|move.w|d0, -(a7)
005FB0|jsr|$650c.l
005FB6|lea.l|$c(a7), a7
005FBA|move.l|d0, -(a7)
005FBC|jsr|$638a.l
005FC2|addq.w|#$4, a7
005FC4|movem.l|-$10(a6), d5-d7/a5
005FCA|unlk|a6
005FCC|rts|
005FCE|link.w|a6, #$fff8
005FD2|movem.l|d6-d7, (a7)
005FD6|move.l|$8(a6), d7
005FDA|tst.l|d7
005FDC|bge.b|$5fe6
005FDE|move.l|#$ffffffff, d0
005FE4|bra.b|$601a
005FE6|tst.l|d7
005FE8|bne.b|$5ff2
005FEA|move.l|$ffffff04.l, d0
005FF0|bra.b|$601a
005FF2|addq.l|#$1, d7
005FF4|move.l|d7, d0
005FF6|andi.w|#$fffe, d0
005FFA|move.l|d0, d7
005FFC|move.l|d7, -(a7)
005FFE|moveq|#$48, d0
006000|move.w|d0, -(a7)
006002|jsr|$650c.l
006008|addq.w|#$6, a7
00600A|move.l|d0, d6
00600C|beq.b|$5fde
00600E|move.l|d7, d0
006010|add.l|d6, d0
006012|move.l|d0, $ffffff04.l
006018|move.l|d6, d0
00601A|movem.l|-$8(a6), d6-d7
006020|unlk|a6
006022|rts|
006024|link.w|a6, #$0
006028|move.w|$8(a6), d0
00602C|ext.l|d0
00602E|move.l|d0, -(a7)
006030|jsr|$5fce.l
006036|addq.w|#$4, a7
006038|unlk|a6
00603A|rts|
00603C|link.w|a6, #$fff8
006040|movem.l|d7/a5, (a7)
006044|movea.l|$8(a6), a5
006048|move.b|(a5)+, d0
00604A|ext.w|d0
00604C|ext.l|d0
00604E|move.l|d0, d7
006050|cmpi.b|#$3a, (a5)
006054|beq.b|$605a
006056|clr.w|d0
006058|bra.b|$60ba
00605A|subi.l|#$61, d7
006060|move.l|d7, d0
006062|cmpi.l|#$18, d0
006068|bcs.b|$607a
00606A|addi.l|#$20, d7
006070|move.l|d7, d0
006072|cmpi.l|#$18, d0
006078|bcc.b|$6056
00607A|move.w|d7, d0
00607C|move.w|d0, $8232.l
006082|move.w|d7, d0
006084|moveq|#$1, d1
006086|lsl.l|d0, d1
006088|move.l|d1, d7
00608A|tst.l|$822e.l
006090|bne.b|$60b2
006092|moveq|#$19, d0
006094|move.w|d0, -(a7)
006096|jsr|$650c.l
00609C|addq.w|#$2, a7
00609E|move.w|d0, -(a7)
0060A0|moveq|#$e, d0
0060A2|move.w|d0, -(a7)
0060A4|jsr|$650c.l
0060AA|addq.w|#$4, a7
0060AC|move.l|d0, $822e.l
0060B2|move.l|d7, d0
0060B4|and.l|$822e.l, d0
0060BA|movem.l|-$8(a6), d7/a5
0060C0|unlk|a6
0060C2|rts|
0060C4|link.w|a6, #$fff4
0060C8|movem.l|d6-d7/a5, (a7)
0060CC|movea.l|$c(a6), a5
0060D0|movea.l|#$8234, a1
0060D6|movea.l|a5, a0
0060D8|move.w|#$1e, d0
0060DC|bra.b|$60e4
0060DE|move.b|(a1), (a0)
0060E0|addq.w|#$1, a0
0060E2|addq.w|#$1, a1
0060E4|dbra|d0, $60de
0060E8|move.l|#$8252, -(a7)
0060EE|moveq|#$1a, d0
0060F0|move.w|d0, -(a7)
0060F2|jsr|$650c.l
0060F8|addq.w|#$6, a7
0060FA|clr.w|d6
0060FC|moveq|#$7f, d0
0060FE|move.w|d0, -(a7)
006100|move.l|$8(a6), -(a7)
006104|moveq|#$4e, d0
006106|move.w|d0, -(a7)
006108|jsr|$650c.l
00610E|addq.w|#$8, a7
006110|move.w|d0, d7
006112|bge.w|$61ee
006116|tst.w|d6
006118|bne.b|$6180
00611A|move.l|$8(a6), -(a7)
00611E|jsr|$603c.l
006124|addq.w|#$4, a7
006126|tst.w|d0
006128|bne.b|$613e
00612A|moveq|#$19, d0
00612C|move.w|d0, -(a7)
00612E|jsr|$650c.l
006134|addq.w|#$2, a7
006136|move.w|d0, $8232.l
00613C|blt.b|$6180
00613E|move.w|$8232.l, -(a7)
006144|moveq|#$9, d0
006146|move.w|d0, -(a7)
006148|jsr|$651c.l
00614E|addq.w|#$4, a7
006150|tst.l|d0
006152|ble.b|$6180
006154|move.w|$8232.l, d0
00615A|addi.w|#$61, d0
00615E|move.b|d0, $7a08.l
006164|move.w|#$ff, -(a7)
006168|move.l|#$7a08, -(a7)
00616E|moveq|#$4e, d0
006170|move.w|d0, -(a7)
006172|jsr|$650c.l
006178|addq.w|#$8, a7
00617A|addq.w|#$1, d6
00617C|bra.w|$60fc
006180|move.l|$8(a6), -(a7)
006184|jsr|$603c.l
00618A|addq.w|#$4, a7
00618C|tst.w|d0
00618E|beq.b|$61a0
006190|movea.l|$8(a6), a0
006194|cmpi.b|#$5c, $2(a0)
00619A|bne.b|$61a0
00619C|addq.l|#$2, $8(a6)
0061A0|movea.l|$8(a6), a0
0061A4|cmpi.b|#$5c, (a0)
0061A8|beq.b|$61b4
0061AA|movea.l|$8(a6), a0
0061AE|cmpi.b|#$2e, (a0)
0061B2|bne.b|$61de
0061B4|movea.l|$8(a6), a0
0061B8|tst.b|$1(a0)
0061BC|beq.b|$61d4
0061BE|movea.l|$8(a6), a0
0061C2|cmpi.b|#$2e, $1(a0)
0061C8|bne.b|$61de
0061CA|movea.l|$8(a6), a0
0061CE|tst.b|$2(a0)
0061D2|bne.b|$61de
0061D4|moveq|#$10, d0
0061D6|move.w|d0, $4(a5)
0061DA|clr.w|d0
0061DC|bra.b|$6254
0061DE|move.w|d7, d0
0061E0|ext.l|d0
0061E2|move.l|d0, -(a7)
0061E4|jsr|$638a.l
0061EA|addq.w|#$4, a7
0061EC|bra.b|$6254
0061EE|move.b|$8267.l, d0
0061F4|ext.w|d0
0061F6|move.w|d0, $4(a5)
0061FA|move.l|$826c.l, $e(a5)
006202|move.l|$8268.l, -(a7)
006208|jsr|$63ac.l
00620E|addq.w|#$4, a7
006210|move.l|d0, $1a(a5)
006214|move.l|d0, $16(a5)
006218|move.l|d0, $12(a5)
00621C|move.b|$8266.l, d1
006222|ext.w|d1
006224|andi.w|#$ff, d1
006228|move.b|$8265.l, d0
00622E|ext.w|d0
006230|lsl.w|#$8, d0
006232|add.w|d1, d0
006234|move.w|d0, (a5)
006236|move.b|$8262.l, d1
00623C|ext.w|d1
00623E|andi.w|#$ff, d1
006242|move.b|$8261.l, d0
006248|ext.w|d0
00624A|lsl.w|#$8, d0
00624C|add.w|d1, d0
00624E|move.w|d0, $2(a5)
006252|move.w|d7, d0
006254|movem.l|-$c(a6), d6-d7/a5
00625A|unlk|a6
00625C|rts|
00625E|link.w|a6, #$0
006262|move.l|$a(a6), -(a7)
006266|move.w|$e(a6), d0
00626A|ext.l|d0
00626C|move.l|d0, -(a7)
00626E|move.w|$8(a6), -(a7)
006272|moveq|#$40, d0
006274|move.w|d0, -(a7)
006276|jsr|$650c.l
00627C|lea.l|$c(a7), a7
006280|move.l|d0, -(a7)
006282|jsr|$638a.l
006288|addq.w|#$4, a7
00628A|unlk|a6
00628C|rts|
00628E|link.w|a6, #$fff8
006292|movem.l|d7/a5, (a7)
006296|move.w|$8(a6), d7
00629A|move.w|d7, d0
00629C|addq.w|#$3, d0
00629E|cmpi.w|#$2, d0
0062A2|bhi.b|$62c0
0062A4|lsl.w|#$2, d0
0062A6|movea.w|d0, a0
0062A8|adda.l|#$71ae, a0
0062AE|movea.l|(a0), a0
0062B0|jmp|(a0)
0062B2|bra.b|$62de
0062B4|moveq|#$50, d0
0062B6|bra.b|$62de
0062B8|moveq|#$41, d0
0062BA|bra.b|$62de
0062BC|moveq|#$43, d0
0062BE|bra.b|$62de
0062C0|tst.w|d7
0062C2|blt.b|$62d2
0062C4|movea.l|$7a10.l, a5
0062CA|subq.w|#$1, d7
0062CC|blt.b|$62d6
0062CE|tst.b|(a5)+
0062D0|bne.b|$62ca
0062D2|moveq|#$ff, d0
0062D4|bra.b|$62de
0062D6|tst.b|(a5)
0062D8|beq.b|$62d2
0062DA|move.b|(a5), d0
0062DC|ext.w|d0
0062DE|movem.l|-$8(a6), d7/a5
0062E4|unlk|a6
0062E6|rts|
0062E8|link.w|a6, #$fff8
0062EC|movem.l|d7/a5, (a7)
0062F0|move.w|$8(a6), d7
0062F4|tst.w|d7
0062F6|blt.b|$6306
0062F8|movea.l|$7a10.l, a5
0062FE|subq.w|#$1, d7
006300|blt.b|$630a
006302|tst.b|(a5)+
006304|bne.b|$62fe
006306|moveq|#$ff, d0
006308|bra.b|$6314
00630A|tst.b|(a5)
00630C|beq.b|$6306
00630E|move.w|$a(a6), d0
006312|move.b|d0, (a5)
006314|movem.l|-$8(a6), d7/a5
00631A|unlk|a6
00631C|rts|
00631E|link.w|a6, #$fff8
006322|movem.l|d7/a5, (a7)
006326|move.w|$8(a6), d7
00632A|move.w|d7, d0
00632C|addq.w|#$3, d0
00632E|cmpi.w|#$2, d0
006332|bhi.b|$637e
006334|lsl.w|#$2, d0
006336|movea.w|d0, a0
006338|adda.l|#$71ba, a0
00633E|movea.l|(a0), a0
006340|jmp|(a0)
006342|movea.l|$7a10.l, a5
006348|move.b|(a5), d1
00634A|ext.w|d1
00634C|move.w|d7, d0
00634E|cmp.w|d1, d0
006350|beq.b|$635e
006352|tst.b|(a5)
006354|bne.b|$635a
006356|moveq|#$dd, d0
006358|bra.b|$6380
00635A|addq.l|#$1, a5
00635C|bra.b|$6348
00635E|move.l|a5, d0
006360|sub.l|$7a10.l, d0
006366|move.w|d0, -(a7)
006368|jsr|$5d1c.l
00636E|addq.w|#$2, a7
006370|bra.b|$6380
006372|moveq|#$43, d7
006374|bra.b|$6342
006376|moveq|#$41, d7
006378|bra.b|$6342
00637A|moveq|#$50, d7
00637C|bra.b|$6342
00637E|moveq|#$db, d0
006380|movem.l|-$8(a6), d7/a5
006386|unlk|a6
006388|rts|
00638A|link.w|a6, #$0
00638E|tst.l|$8(a6)
006392|bge.b|$63a4
006394|move.l|$8(a6), d0
006398|neg.l|d0
00639A|move.w|d0, $71c6.l
0063A0|moveq|#$ff, d0
0063A2|bra.b|$63a8
0063A4|move.l|$8(a6), d0
0063A8|unlk|a6
0063AA|rts|
0063AC|link.w|a6, #$fff0
0063B0|movem.l|d3/d5-d7, (a7)
0063B4|move.l|$8(a6), d0
0063B8|andi.l|#$ffff, d0
0063BE|move.w|d0, d7
0063C0|move.w|d7, d0
0063C2|andi.w|#$fe00, d0
0063C6|lsr.w|#$8, d0
0063C8|lsr.w|#$1, d0
0063CA|addi.w|#$a, d0
0063CE|move.w|d0, d6
0063D0|move.l|#$1e13380, -(a7)
0063D6|clr.l|d0
0063D8|move.w|d6, d0
0063DA|move.l|d0, -(a7)
0063DC|jsr|$6558.l
0063E2|addq.w|#$8, a7
0063E4|move.l|d0, d5
0063E6|move.w|d7, d0
0063E8|andi.w|#$1e0, d0
0063EC|lsr.w|#$5, d0
0063EE|addi.w|#$ffff, d0
0063F2|swap|d0
0063F4|clr.w|d0
0063F6|swap|d0
0063F8|lsl.l|#$2, d0
0063FA|movea.l|d0, a0
0063FC|adda.l|#$7a32, a0
006402|move.l|(a0), d0
006404|add.l|d0, d5
006406|move.l|#$15180, -(a7)
00640C|addq.w|#$1, d6
00640E|move.w|d6, d1
006410|lsr.w|#$2, d1
006412|move.w|d7, d0
006414|andi.w|#$1f, d0
006418|add.w|d1, d0
00641A|addi.w|#$ffff, d0
00641E|swap|d0
006420|clr.w|d0
006422|swap|d0
006424|move.l|d0, -(a7)
006426|jsr|$6558.l
00642C|addq.w|#$8, a7
00642E|add.l|d0, d5
006430|addq.w|#$1, d6
006432|move.w|d6, d0
006434|andi.w|#$3, d0
006438|bne.b|$644e
00643A|move.w|d7, d0
00643C|andi.w|#$1e0, d0
006440|lsr.w|#$5, d0
006442|cmpi.w|#$2, d0
006446|bls.b|$644e
006448|addi.l|#$15180, d5
00644E|move.l|$8(a6), d0
006452|asr.l|#$8, d0
006454|asr.l|#$8, d0
006456|andi.l|#$ffff, d0
00645C|move.w|d0, d7
00645E|move.w|d7, d0
006460|andi.w|#$1f, d0
006464|lsl.w|#$1, d0
006466|move.w|d7, d3
006468|andi.w|#$7e0, d3
00646C|lsr.w|#$5, d3
00646E|mulu.w|#$3c, d3
006472|add.w|d0, d3
006474|move.l|#$e10, -(a7)
00647A|move.w|d7, d0
00647C|andi.w|#$f800, d0
006480|lsr.w|#$8, d0
006482|lsr.w|#$3, d0
006484|swap|d0
006486|clr.w|d0
006488|swap|d0
00648A|move.l|d0, -(a7)
00648C|jsr|$6558.l
006492|addq.w|#$8, a7
006494|move.w|d3, -(a7)
006496|clr.w|-(a7)
006498|add.l|(a7)+, d0
00649A|add.l|d0, d5
00649C|move.l|d5, d0
00649E|movem.l|-$10(a6), d3/d5-d7
0064A4|unlk|a6
0064A6|rts|
0064A8|link.w|a6, #$fff8
0064AC|movem.l|d7/a5, (a7)
0064B0|pea.l|$8(a6)
0064B4|jsr|$69ca.l
0064BA|addq.w|#$4, a7
0064BC|movea.l|d0, a5
0064BE|move.w|(a5), d2
0064C0|asr.w|#$1, d2
0064C2|move.w|$2(a5), d1
0064C6|lsl.w|#$5, d1
0064C8|move.w|$4(a5), d0
0064CC|lsl.w|#$8, d0
0064CE|lsl.w|#$3, d0
0064D0|add.w|d1, d0
0064D2|add.w|d2, d0
0064D4|ext.l|d0
0064D6|move.l|d0, d7
0064D8|moveq|#$10, d0
0064DA|move.l|d7, d1
0064DC|lsl.l|d0, d1
0064DE|move.l|d1, d7
0064E0|addq.w|#$1, $8(a5)
0064E4|move.w|$8(a5), d1
0064E8|lsl.w|#$5, d1
0064EA|move.w|$a(a5), d0
0064EE|subi.w|#$50, d0
0064F2|lsl.w|#$8, d0
0064F4|lsl.w|#$1, d0
0064F6|add.w|d1, d0
0064F8|add.w|$6(a5), d0
0064FC|ext.l|d0
0064FE|add.l|d0, d7
006500|move.l|d7, d0
006502|movem.l|-$8(a6), d7/a5
006508|unlk|a6
00650A|rts|
00650C|move.l|(a7)+, $827e.l
006512|trap|#$1
006514|movea.l|$827e.l, a0
00651A|jmp|(a0)
00651C|move.l|(a7)+, $8282.l
006522|trap|#$d
006524|movea.l|$8282.l, a0
00652A|jmp|(a0)
00652C|movea.l|$8(a7), a1
006530|bra.b|$6536
006532|lea.l|$8(a7), a1
006536|movem.l|d2-d3, -(a7)
00653A|move.l|$c(a7), d1
00653E|move.l|(a1), d2
006540|lea.l|$654a(pc), a0
006544|jmp|$6e12.l
00654A|movem.l|(a7)+, d2-d3
00654E|rts|
006550|movea.l|$8(a7), a0
006554|move.l|(a0), d1
006556|bra.b|$655c
006558|move.l|$8(a7), d1
00655C|movem.l|d2-d3, -(a7)
006560|move.l|$c(a7), d2
006564|lea.l|$656e(pc), a0
006568|jmp|$6e3c.l
00656E|movem.l|(a7)+, d2-d3
006572|rts|
006574|movea.l|$8(a7), a1
006578|bra.b|$657e
00657A|lea.l|$8(a7), a1
00657E|movem.l|d2-d3, -(a7)
006582|move.l|(a1), d2
006584|move.l|$c(a7), d1
006588|lea.l|$6592(pc), a0
00658C|jmp|$6e12.l
006592|move.l|d1, d0
006594|movem.l|(a7)+, d2-d3
006598|rts|
00659A|link.w|a6, #$fff8
00659E|movem.l|a4-a5, (a7)
0065A2|move.w|$7b2e.l, d0
0065A8|addq.w|#$1, $7b2e.l
0065AE|tst.w|d0
0065B0|bgt.w|$666a
0065B4|move.l|#$7b30, -(a7)
0065BA|jsr|$6d16.l
0065C0|addq.w|#$4, a7
0065C2|movea.l|d0, a5
0065C4|move.l|a5, d0
0065C6|beq.w|$666a
0065CA|clr.l|$7a62.l
0065D0|movea.l|#$7a66, a4
0065D6|tst.b|(a5)
0065D8|beq.b|$65ec
0065DA|cmpi.b|#$3a, (a5)
0065DE|beq.b|$65ec
0065E0|cmpa.l|#$7a85, a4
0065E6|bcc.b|$65ec
0065E8|move.b|(a5)+, (a4)+
0065EA|bra.b|$65d6
0065EC|clr.b|(a4)+
0065EE|tst.b|(a5)
0065F0|beq.b|$65f8
0065F2|cmpi.b|#$3a, (a5)+
0065F6|bne.b|$65ee
0065F8|moveq|#$3c, d0
0065FA|move.l|d0, -(a7)
0065FC|move.l|a5, -(a7)
0065FE|jsr|$6e5a.l
006604|addq.w|#$4, a7
006606|ext.l|d0
006608|move.l|d0, -(a7)
00660A|jsr|$6dae.l
006610|addq.w|#$8, a7
006612|move.l|d0, $7a62.l
006618|tst.b|(a5)
00661A|beq.b|$6622
00661C|cmpi.b|#$3a, (a5)+
006620|bne.b|$6618
006622|movea.l|#$7a86, a4
006628|tst.b|(a5)
00662A|beq.b|$663e
00662C|cmpi.b|#$3a, (a5)
006630|beq.b|$663e
006632|cmpa.l|#$7aa5, a4
006638|bcc.b|$663e
00663A|move.b|(a5)+, (a4)+
00663C|bra.b|$6628
00663E|clr.b|(a4)+
006640|tst.b|(a5)
006642|beq.b|$664a
006644|cmpi.b|#$3a, (a5)+
006648|bne.b|$6640
00664A|tst.b|$7a86.l
006650|beq.b|$666a
006652|move.l|#$7aa6, -(a7)
006658|jsr|$6674.l
00665E|addq.w|#$4, a7
006660|move.l|a5, -(a7)
006662|jsr|$6674.l
006668|addq.w|#$4, a7
00666A|movem.l|-$8(a6), a4-a5
006670|unlk|a6
006672|rts|
006674|link.w|a6, #$fffc
006678|movem.l|a5, (a7)
00667C|movea.l|$8(a6), a5
006680|tst.b|(a5)
006682|beq.b|$66d6
006684|move.l|a5, -(a7)
006686|jsr|$6e5a.l
00668C|addq.w|#$4, a7
00668E|move.b|d0, $7ac2.l
006694|tst.b|(a5)
006696|beq.b|$669e
006698|cmpi.b|#$2e, (a5)+
00669C|bne.b|$6694
00669E|move.l|a5, -(a7)
0066A0|jsr|$6e5a.l
0066A6|addq.w|#$4, a7
0066A8|subq.w|#$1, d0
0066AA|move.b|d0, $7ac1.l
0066B0|tst.b|(a5)
0066B2|beq.b|$66ba
0066B4|cmpi.b|#$2e, (a5)+
0066B8|bne.b|$66b0
0066BA|move.l|a5, -(a7)
0066BC|jsr|$6e5a.l
0066C2|addq.w|#$4, a7
0066C4|subq.w|#$1, d0
0066C6|move.b|d0, $7ac0.l
0066CC|tst.b|(a5)
0066CE|beq.b|$66d6
0066D0|cmpi.b|#$3a, (a5)+
0066D4|bne.b|$66cc
0066D6|tst.b|(a5)
0066D8|beq.b|$672c
0066DA|move.l|a5, -(a7)
0066DC|jsr|$6e5a.l
0066E2|addq.w|#$4, a7
0066E4|move.b|d0, $7ac6.l
0066EA|tst.b|(a5)
0066EC|beq.b|$66f4
0066EE|cmpi.b|#$2e, (a5)+
0066F2|bne.b|$66ea
0066F4|move.l|a5, -(a7)
0066F6|jsr|$6e5a.l
0066FC|addq.w|#$4, a7
0066FE|subq.w|#$1, d0
006700|move.b|d0, $7ac5.l
006706|tst.b|(a5)
006708|beq.b|$6710
00670A|cmpi.b|#$2e, (a5)+
00670E|bne.b|$6706
006710|move.l|a5, -(a7)
006712|jsr|$6e5a.l
006718|addq.w|#$4, a7
00671A|subq.w|#$1, d0
00671C|move.b|d0, $7ac4.l
006722|tst.b|(a5)
006724|beq.b|$672c
006726|cmpi.b|#$3a, (a5)+
00672A|bne.b|$6722
00672C|tst.b|(a5)
00672E|beq.b|$674a
006730|move.l|a5, -(a7)
006732|jsr|$6e5a.l
006738|addq.w|#$4, a7
00673A|move.b|d0, $7ac8.l
006740|tst.b|(a5)
006742|beq.b|$674a
006744|cmpi.b|#$3a, (a5)+
006748|bne.b|$6740
00674A|tst.b|(a5)
00674C|beq.b|$6762
00674E|move.l|a5, -(a7)
006750|jsr|$6e5a.l
006756|addq.w|#$4, a7
006758|muls.w|#$3c, d0
00675C|move.w|d0, $7b2c.l
006762|movem.l|-$4(a6), a5
006768|unlk|a6
00676A|rts|
00676C|link.w|a6, #$0
006770|move.l|$8(a6), -(a7)
006774|jsr|$678a.l
00677A|addq.w|#$4, a7
00677C|move.l|d0, -(a7)
00677E|jsr|$67fc.l
006784|addq.w|#$4, a7
006786|unlk|a6
006788|rts|
00678A|link.w|a6, #$fffc
00678E|jsr|$659a.l
006794|movea.l|$8(a6), a0
006798|move.l|(a0), d0
00679A|sub.l|$7a62.l, d0
0067A0|move.l|d0, -$4(a6)
0067A4|pea.l|-$4(a6)
0067A8|jsr|$69ca.l
0067AE|addq.w|#$4, a7
0067B0|jsr|$6bce.l
0067B6|tst.w|d0
0067B8|beq.b|$67ec
0067BA|move.w|$7b2c.l, d1
0067C0|ext.l|d1
0067C2|movea.l|$8(a6), a0
0067C6|move.l|(a0), d0
0067C8|sub.l|$7a62.l, d0
0067CE|add.l|d1, d0
0067D0|move.l|d0, -$4(a6)
0067D4|pea.l|-$4(a6)
0067D8|jsr|$69ca.l
0067DE|addq.w|#$4, a7
0067E0|move.w|$7b2c.l, $8296.l
0067EA|bra.b|$67f2
0067EC|clr.w|$8296.l
0067F2|move.l|#$8286, d0
0067F8|unlk|a6
0067FA|rts|
0067FC|link.w|a6, #$fff4
006800|movem.l|d7/a4-a5, (a7)
006804|movea.l|#$7aca, a5
00680A|movea.l|$8(a6), a0
00680E|move.w|$c(a0), d0
006812|move.w|d0, d7
006814|cmpi.w|#$7, d0
006818|bcs.b|$681c
00681A|clr.w|d7
00681C|move.w|d7, d0
00681E|mulu.w|#$3, d0
006822|swap|d0
006824|clr.w|d0
006826|swap|d0
006828|addi.l|#$7ae4, d0
00682E|movea.l|d0, a4
006830|move.b|(a4)+, (a5)+
006832|move.b|(a4)+, (a5)+
006834|move.b|(a4)+, (a5)+
006836|moveq|#$20, d0
006838|move.b|d0, (a5)+
00683A|movea.l|$8(a6), a0
00683E|move.w|$8(a0), d0
006842|move.w|d0, d7
006844|cmpi.w|#$c, d0
006848|bcs.b|$684c
00684A|clr.w|d7
00684C|move.w|d7, d0
00684E|mulu.w|#$3, d0
006852|swap|d0
006854|clr.w|d0
006856|swap|d0
006858|addi.l|#$7afa, d0
00685E|movea.l|d0, a4
006860|move.b|(a4)+, (a5)+
006862|move.b|(a4)+, (a5)+
006864|move.b|(a4)+, (a5)+
006866|moveq|#$20, d0
006868|move.b|d0, (a5)+
00686A|movea.l|$8(a6), a0
00686E|move.w|$6(a0), d0
006872|move.w|d0, d7
006874|cmpi.w|#$a, d0
006878|bcs.b|$688c
00687A|move.w|d7, d0
00687C|andi.l|#$ffff, d0
006882|divu.w|#$a, d0
006886|addi.w|#$30, d0
00688A|bra.b|$688e
00688C|moveq|#$20, d0
00688E|move.b|d0, (a5)+
006890|move.w|d7, d0
006892|andi.l|#$ffff, d0
006898|divu.w|#$a, d0
00689C|swap|d0
00689E|addi.w|#$30, d0
0068A2|move.b|d0, (a5)+
0068A4|moveq|#$20, d0
0068A6|move.b|d0, (a5)+
0068A8|movea.l|$8(a6), a0
0068AC|move.w|$4(a0), d0
0068B0|move.w|d0, d7
0068B2|andi.l|#$ffff, d0
0068B8|divu.w|#$a, d0
0068BC|addi.w|#$30, d0
0068C0|move.b|d0, (a5)+
0068C2|move.w|d7, d0
0068C4|andi.l|#$ffff, d0
0068CA|divu.w|#$a, d0
0068CE|swap|d0
0068D0|addi.w|#$30, d0
0068D4|move.b|d0, (a5)+
0068D6|moveq|#$3a, d0
0068D8|move.b|d0, (a5)+
0068DA|movea.l|$8(a6), a0
0068DE|move.w|$2(a0), d0
0068E2|move.w|d0, d7
0068E4|andi.l|#$ffff, d0
0068EA|divu.w|#$a, d0
0068EE|addi.w|#$30, d0
0068F2|move.b|d0, (a5)+
0068F4|move.w|d7, d0
0068F6|andi.l|#$ffff, d0
0068FC|divu.w|#$a, d0
006900|swap|d0
006902|addi.w|#$30, d0
006906|move.b|d0, (a5)+
006908|moveq|#$3a, d0
00690A|move.b|d0, (a5)+
00690C|movea.l|$8(a6), a0
006910|move.w|(a0), d0
006912|move.w|d0, d7
006914|andi.l|#$ffff, d0
00691A|divu.w|#$a, d0
00691E|addi.w|#$30, d0
006922|move.b|d0, (a5)+
006924|move.w|d7, d0
006926|andi.l|#$ffff, d0
00692C|divu.w|#$a, d0
006930|swap|d0
006932|addi.w|#$30, d0
006936|move.b|d0, (a5)+
006938|moveq|#$20, d0
00693A|move.b|d0, (a5)+
00693C|movea.l|$8(a6), a0
006940|move.w|$a(a0), d0
006944|addi.w|#$76c, d0
006948|move.w|d0, d7
00694A|move.w|d7, d0
00694C|andi.l|#$ffff, d0
006952|divu.w|#$3e8, d0
006956|addi.w|#$30, d0
00695A|move.b|d0, (a5)+
00695C|move.w|d7, d0
00695E|andi.l|#$ffff, d0
006964|divu.w|#$3e8, d0
006968|swap|d0
00696A|move.w|d0, d7
00696C|move.w|d7, d0
00696E|andi.l|#$ffff, d0
006974|divu.w|#$64, d0
006978|addi.w|#$30, d0
00697C|move.b|d0, (a5)+
00697E|move.w|d7, d0
006980|andi.l|#$ffff, d0
006986|divu.w|#$64, d0
00698A|swap|d0
00698C|move.w|d0, d7
00698E|move.w|d7, d0
006990|andi.l|#$ffff, d0
006996|divu.w|#$a, d0
00699A|addi.w|#$30, d0
00699E|move.b|d0, (a5)+
0069A0|move.w|d7, d0
0069A2|andi.l|#$ffff, d0
0069A8|divu.w|#$a, d0
0069AC|swap|d0
0069AE|addi.w|#$30, d0
0069B2|move.b|d0, (a5)+
0069B4|moveq|#$a, d0
0069B6|move.b|d0, (a5)+
0069B8|clr.b|(a5)+
0069BA|move.l|#$7aca, d0
0069C0|movem.l|-$c(a6), d7/a4-a5
0069C6|unlk|a6
0069C8|rts|
0069CA|link.w|a6, #$ffec
0069CE|movem.l|a5, (a7)
0069D2|movea.l|$8(a6), a0
0069D6|move.l|(a0), d0
0069D8|move.l|d0, -$4(a6)
0069DC|bge.b|$69e2
0069DE|clr.l|-$4(a6)
0069E2|move.l|#$15180, -(a7)
0069E8|move.l|-$4(a6), -(a7)
0069EC|jsr|$6d68.l
0069F2|addq.w|#$8, a7
0069F4|move.w|d0, -$6(a6)
0069F8|move.l|#$15180, -(a7)
0069FE|move.l|-$4(a6), -(a7)
006A02|jsr|$6de2.l
006A08|addq.w|#$8, a7
006A0A|move.l|d0, -$a(a6)
006A0E|move.l|#$e10, -(a7)
006A14|move.l|-$a(a6), -(a7)
006A18|jsr|$6d68.l
006A1E|addq.w|#$8, a7
006A20|move.w|d0, $828a.l
006A26|move.l|#$e10, -(a7)
006A2C|move.l|-$a(a6), -(a7)
006A30|jsr|$6de2.l
006A36|addq.w|#$8, a7
006A38|move.l|d0, -$a(a6)
006A3C|moveq|#$3c, d0
006A3E|move.l|d0, -(a7)
006A40|move.l|-$a(a6), -(a7)
006A44|jsr|$6d68.l
006A4A|addq.w|#$8, a7
006A4C|move.w|d0, $8288.l
006A52|moveq|#$3c, d0
006A54|move.l|d0, -(a7)
006A56|move.l|-$a(a6), -(a7)
006A5A|jsr|$6de2.l
006A60|addq.w|#$8, a7
006A62|move.w|d0, $8286.l
006A68|move.w|-$6(a6), d0
006A6C|addq.w|#$4, d0
006A6E|andi.l|#$ffff, d0
006A74|divu.w|#$7, d0
006A78|swap|d0
006A7A|move.w|d0, -$10(a6)
006A7E|move.w|#$7b2, -$c(a6)
006A84|move.w|-$c(a6), -(a7)
006A88|jsr|$6b44.l
006A8E|addq.w|#$2, a7
006A90|tst.w|d0
006A92|beq.b|$6a9a
006A94|move.w|#$16e, d0
006A98|bra.b|$6a9e
006A9A|move.w|#$16d, d0
006A9E|move.w|d0, -$e(a6)
006AA2|move.w|-$6(a6), d0
006AA6|cmp.w|-$e(a6), d0
006AAA|bcs.b|$6aba
006AAC|addq.w|#$1, -$c(a6)
006AB0|move.w|-$e(a6), d0
006AB4|sub.w|d0, -$6(a6)
006AB8|bra.b|$6a84
006ABA|move.w|-$c(a6), d0
006ABE|subi.w|#$76c, d0
006AC2|move.w|d0, $8290.l
006AC8|move.w|-$6(a6), $8294.l
006AD0|move.w|-$10(a6), $8292.l
006AD8|move.w|-$c(a6), -(a7)
006ADC|jsr|$6b44.l
006AE2|addq.w|#$2, a7
006AE4|tst.w|d0
006AE6|beq.b|$6aec
006AE8|moveq|#$1d, d0
006AEA|bra.b|$6aee
006AEC|moveq|#$1c, d0
006AEE|move.b|d0, $7b21.l
006AF4|movea.l|#$7b20, a5
006AFA|cmpa.l|#$7b2c, a5
006B00|bcc.b|$6b1a
006B02|move.b|(a5), d1
006B04|ext.w|d1
006B06|move.w|-$6(a6), d0
006B0A|cmp.w|d1, d0
006B0C|bcs.b|$6b1a
006B0E|move.b|(a5), d0
006B10|ext.w|d0
006B12|sub.w|d0, -$6(a6)
006B16|addq.l|#$1, a5
006B18|bra.b|$6afa
006B1A|move.l|a5, d0
006B1C|subi.l|#$7b20, d0
006B22|move.w|d0, $828e.l
006B28|move.w|-$6(a6), d0
006B2C|addq.w|#$1, d0
006B2E|move.w|d0, $828c.l
006B34|move.l|#$8286, d0
006B3A|movem.l|-$14(a6), a5
006B40|unlk|a6
006B42|rts|
006B44|link.w|a6, #$fffc
006B48|movem.l|d7, (a7)
006B4C|move.w|$8(a6), d7
006B50|move.w|d7, d0
006B52|ext.l|d0
006B54|divs.w|#$fa0, d0
006B58|swap|d0
006B5A|tst.w|d0
006B5C|beq.b|$6b8c
006B5E|move.w|d7, d0
006B60|ext.l|d0
006B62|divs.w|#$190, d0
006B66|swap|d0
006B68|tst.w|d0
006B6A|beq.b|$6b88
006B6C|move.w|d7, d0
006B6E|ext.l|d0
006B70|divs.w|#$64, d0
006B74|swap|d0
006B76|tst.w|d0
006B78|beq.b|$6b8c
006B7A|move.w|d7, d0
006B7C|ext.l|d0
006B7E|divs.w|#$4, d0
006B82|swap|d0
006B84|tst.w|d0
006B86|bne.b|$6b8c
006B88|moveq|#$1, d0
006B8A|bra.b|$6b8e
006B8C|clr.w|d0
006B8E|movem.l|-$4(a6), d7
006B94|unlk|a6
006B96|rts|
006B98|link.w|a6, #$0
006B9C|cmpi.w|#$1, $8(a6)
006BA2|bne.b|$6bbc
006BA4|move.w|$a(a6), -(a7)
006BA8|jsr|$6b44.l
006BAE|addq.w|#$2, a7
006BB0|tst.w|d0
006BB2|beq.b|$6bb8
006BB4|moveq|#$1d, d0
006BB6|bra.b|$6bca
006BB8|moveq|#$1c, d0
006BBA|bra.b|$6bca
006BBC|movea.w|$8(a6), a0
006BC0|adda.l|#$7b20, a0
006BC6|move.b|(a0), d0
006BC8|ext.w|d0
006BCA|unlk|a6
006BCC|rts|
006BCE|link.w|a6, #$fffc
006BD2|movem.l|d7, (a7)
006BD6|tst.b|$7a86.l
006BDC|beq.w|$6c96
006BE0|move.b|$7ac0.l, d1
006BE6|ext.w|d1
006BE8|move.w|$828e.l, d0
006BEE|cmp.w|d1, d0
006BF0|blt.w|$6c96
006BF4|move.b|$7ac0.l, d1
006BFA|ext.w|d1
006BFC|move.w|$828e.l, d0
006C02|cmp.w|d1, d0
006C04|bne.b|$6c3e
006C06|move.l|#$7ac0, -(a7)
006C0C|jsr|$6ca2.l
006C12|addq.w|#$4, a7
006C14|move.w|d0, d7
006C16|cmp.w|$828c.l, d7
006C1C|beq.b|$6c2a
006C1E|cmp.w|$828c.l, d7
006C24|bge.b|$6c96
006C26|moveq|#$1, d0
006C28|bra.b|$6c98
006C2A|move.b|$7ac8.l, d1
006C30|ext.w|d1
006C32|move.w|$828a.l, d0
006C38|cmp.w|d1, d0
006C3A|blt.b|$6c96
006C3C|bra.b|$6c26
006C3E|move.b|$7ac4.l, d1
006C44|ext.w|d1
006C46|move.w|$828e.l, d0
006C4C|cmp.w|d1, d0
006C4E|blt.b|$6c26
006C50|move.b|$7ac4.l, d1
006C56|ext.w|d1
006C58|move.w|$828e.l, d0
006C5E|cmp.w|d1, d0
006C60|bne.b|$6c96
006C62|move.l|#$7ac4, -(a7)
006C68|jsr|$6ca2.l
006C6E|addq.w|#$4, a7
006C70|move.w|d0, d7
006C72|cmp.w|$828c.l, d7
006C78|beq.b|$6c84
006C7A|cmp.w|$828c.l, d7
006C80|ble.b|$6c96
006C82|bra.b|$6c26
006C84|move.b|$7ac8.l, d0
006C8A|ext.w|d0
006C8C|subq.w|#$1, d0
006C8E|cmp.w|$828a.l, d0
006C94|bgt.b|$6c26
006C96|clr.w|d0
006C98|movem.l|-$4(a6), d7
006C9E|unlk|a6
006CA0|rts|
006CA2|link.w|a6, #$fff4
006CA6|movem.l|d6-d7/a5, (a7)
006CAA|movea.l|$8(a6), a5
006CAE|move.b|$2(a5), d0
006CB2|ext.w|d0
006CB4|move.w|d0, d6
006CB6|bne.b|$6cc0
006CB8|move.b|$1(a5), d0
006CBC|ext.w|d0
006CBE|bra.b|$6d0c
006CC0|move.b|$1(a5), d1
006CC4|ext.w|d1
006CC6|move.w|$828c.l, d0
006CCC|sub.w|$8292.l, d0
006CD2|add.w|d1, d0
006CD4|move.w|d0, d7
006CD6|tst.w|d6
006CD8|ble.b|$6cea
006CDA|tst.w|d7
006CDC|ble.b|$6ce2
006CDE|subq.w|#$7, d7
006CE0|bra.b|$6cda
006CE2|addq.w|#$7, d7
006CE4|subq.w|#$1, d6
006CE6|bgt.b|$6ce2
006CE8|bra.b|$6d0a
006CEA|movea.w|$828e.l, a0
006CF0|adda.l|#$7b20, a0
006CF6|move.b|(a0), d1
006CF8|ext.w|d1
006CFA|move.w|d7, d0
006CFC|cmp.w|d1, d0
006CFE|bge.b|$6d04
006D00|addq.w|#$7, d7
006D02|bra.b|$6cea
006D04|subq.w|#$7, d7
006D06|addq.w|#$1, d6
006D08|blt.b|$6d04
006D0A|move.w|d7, d0
006D0C|movem.l|-$c(a6), d6-d7/a5
006D12|unlk|a6
006D14|rts|
006D16|link.w|a6, #$fff4
006D1A|movem.l|a3-a5, (a7)
006D1E|movea.l|$71c8.l, a3
006D24|move.l|a3, d0
006D26|beq.b|$6d56
006D28|movea.l|(a3)+, a5
006D2A|move.l|a5, d0
006D2C|beq.b|$6d56
006D2E|movea.l|$8(a6), a4
006D32|move.b|(a5)+, d1
006D34|ext.w|d1
006D36|move.b|(a4), d0
006D38|ext.w|d0
006D3A|cmp.w|d1, d0
006D3C|bne.b|$6d46
006D3E|tst.b|(a4)
006D40|beq.b|$6d46
006D42|addq.l|#$1, a4
006D44|bra.b|$6d32
006D46|tst.b|(a4)
006D48|bne.b|$6d28
006D4A|cmpi.b|#$3d, -$1(a5)
006D50|bne.b|$6d28
006D52|move.l|a5, d0
006D54|bra.b|$6d58
006D56|clr.l|d0
006D58|movem.l|-$c(a6), a3-a5
006D5E|unlk|a6
006D60|rts|
006D62|movea.l|$8(a7), a1
006D66|bra.b|$6d6c
006D68|lea.l|$8(a7), a1
006D6C|movem.l|d2-d3, -(a7)
006D70|move.l|$c(a7), d1
006D74|bpl.b|$6d78
006D76|neg.l|d1
006D78|move.l|(a1), d2
006D7A|bpl.b|$6d7e
006D7C|neg.l|d2
006D7E|lea.l|$6d88(pc), a0
006D82|jmp|$6e12.l
006D88|tst.b|$c(a7)
006D8C|bpl.b|$6d9a
006D8E|tst.l|d1
006D90|beq.b|$6d94
006D92|addq.l|#$1, d0
006D94|tst.b|(a1)
006D96|bmi.b|$6da0
006D98|bra.b|$6d9e
006D9A|tst.b|(a1)
006D9C|bpl.b|$6da0
006D9E|neg.l|d0
006DA0|movem.l|(a7)+, d2-d3
006DA4|rts|
006DA6|movea.l|$8(a7), a0
006DAA|move.l|(a0), d1
006DAC|bra.b|$6db2
006DAE|move.l|$8(a7), d1
006DB2|movem.l|d2-d4, -(a7)
006DB6|move.l|d1, d4
006DB8|bpl.b|$6dbc
006DBA|neg.l|d1
006DBC|move.l|$10(a7), d2
006DC0|bpl.b|$6dc6
006DC2|neg.l|d2
006DC4|not.l|d4
006DC6|lea.l|$6dd0(pc), a0
006DCA|jmp|$6e3c.l
006DD0|tst.l|d4
006DD2|bpl.b|$6dd6
006DD4|neg.l|d0
006DD6|movem.l|(a7)+, d2-d4
006DDA|rts|
006DDC|movea.l|$8(a7), a1
006DE0|bra.b|$6de6
006DE2|lea.l|$8(a7), a1
006DE6|movem.l|d2-d3, -(a7)
006DEA|move.l|(a1), d2
006DEC|bpl.b|$6df0
006DEE|neg.l|d2
006DF0|move.l|$c(a7), d1
006DF4|lea.l|$6dfe(pc), a0
006DF8|jmp|$6e12.l
006DFE|move.l|d1, d0
006E00|beq.b|$6e0c
006E02|tst.b|$c(a7)
006E06|bpl.b|$6e0c
006E08|sub.l|d0, d2
006E0A|move.l|d2, d0
006E0C|movem.l|(a7)+, d2-d3
006E10|rts|
006E12|moveq|#$ff, d0
006E14|tst.l|d2
006E16|bne.b|$6e1e
006E18|moveq|#$0, d0
006E1A|jmp|(a0)
006E1C|lsr.l|#$1, d0
006E1E|lsl.l|#$1, d2
006E20|bcc.b|$6e1c
006E22|roxr.l|#$1, d2
006E24|cmp.l|d2, d1
006E26|bcs.b|$6e30
006E28|sub.l|d2, d1
006E2A|lsl.l|#$1, d0
006E2C|bcc.b|$6e22
006E2E|bra.b|$6e38
006E30|ori.b|#$10, ccr
006E34|roxl.l|#$1, d0
006E36|bcc.b|$6e22
006E38|not.l|d0
006E3A|jmp|(a0)
006E3C|move.w|d1, d0
006E3E|mulu.w|d2, d0
006E40|move.l|d1, d3
006E42|swap|d3
006E44|mulu.w|d2, d3
006E46|swap|d3
006E48|clr.w|d3
006E4A|add.l|d3, d0
006E4C|move.l|d2, d3
006E4E|swap|d3
006E50|mulu.w|d1, d3
006E52|swap|d3
006E54|clr.w|d3
006E56|add.l|d3, d0
006E58|jmp|(a0)
006E5A|link.w|a6, #$fff0
006E5E|movem.l|d5-d7/a5, (a7)
006E62|movea.l|$8(a6), a5
006E66|clr.w|d5
006E68|clr.w|d7
006E6A|move.b|(a5), d0
006E6C|ext.w|d0
006E6E|move.w|d0, d6
006E70|cmpi.w|#$20, d0
006E74|beq.b|$6e7c
006E76|cmpi.w|#$9, d6
006E7A|bne.b|$6e80
006E7C|addq.l|#$1, a5
006E7E|bra.b|$6e6a
006E80|cmpi.w|#$2d, d6
006E84|bne.b|$6e8a
006E86|moveq|#$1, d5
006E88|bra.b|$6e90
006E8A|cmpi.w|#$2b, d6
006E8E|bne.b|$6e92
006E90|addq.l|#$1, a5
006E92|move.b|(a5)+, d0
006E94|ext.w|d0
006E96|move.w|d0, d6
006E98|cmpi.w|#$30, d0
006E9C|blt.b|$6eb6
006E9E|cmpi.w|#$39, d6
006EA2|bgt.b|$6eb6
006EA4|move.w|d6, d1
006EA6|subi.w|#$30, d1
006EAA|move.w|d7, d0
006EAC|muls.w|#$a, d0
006EB0|sub.w|d1, d0
006EB2|move.w|d0, d7
006EB4|bra.b|$6e92
006EB6|tst.w|d5
006EB8|bne.b|$6ec0
006EBA|move.w|d7, d0
006EBC|neg.w|d0
006EBE|move.w|d0, d7
006EC0|move.w|d7, d0
006EC2|movem.l|-$10(a6), d5-d7/a5
006EC8|unlk|a6
006ECA|rts|