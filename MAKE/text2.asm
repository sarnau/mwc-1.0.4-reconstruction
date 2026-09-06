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
000046|move.l|a3, $4c36.l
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
000068|move.l|#$46ec, (a1)+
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
00009A|adda.l|$4c88.l, a1
0000A0|move.l|d1, $4c88.l
0000A6|movea.l|a1, a7
0000A8|move.l|a1, $4(a5)
0000AC|move.l|a5, -(a7)
0000AE|move.l|a0, $46b0.l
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
0000DA|jsr|$3168.l
0000E0|moveq|#$2, d0
0000E2|move.w|d0, (a7)
0000E4|clr.w|-(a7)
0000E6|jsr|$3168.l
0000EC|move.w|d0, (a7)
0000EE|jsr|$31c0.l
0000F4|addq.w|#$4, a7
0000F6|suba.w|a6, a6
0000F8|jsr|$17c6.l
0000FE|adda.w|#$a, a7
000102|move.w|d0, -(a7)
000104|jsr|$2fc4.l
00010A|move.w|#$4c, -(a7)
00010E|trap|#$1
000110|link.w|a6, #$0
000114|pea.l|$8(a6)
000118|move.l|#$4780, -(a7)
00011E|move.l|#$4bc6, -(a7)
000124|jsr|$226e.l
00012A|lea.l|$c(a7), a7
00012E|moveq|#$1, d0
000130|move.w|d0, -(a7)
000132|jsr|$2fc4.l
000138|addq.w|#$2, a7
00013A|unlk|a6
00013C|rts|
00013E|link.w|a6, #$0
000142|pea.l|$8(a6)
000146|move.w|$5580.l, -(a7)
00014C|move.l|#$478a, -(a7)
000152|move.l|#$4bc6, -(a7)
000158|jsr|$226e.l
00015E|lea.l|$e(a7), a7
000162|moveq|#$1, d0
000164|move.w|d0, -(a7)
000166|jsr|$2fc4.l
00016C|addq.w|#$2, a7
00016E|unlk|a6
000170|rts|
000172|link.w|a6, #$fffc
000176|move.w|$8(a6), -(a7)
00017A|jsr|$1e84.l
000180|addq.w|#$2, a7
000182|move.l|d0, -$4(a6)
000186|beq.b|$18e
000188|move.l|-$4(a6), d0
00018C|bra.b|$19c
00018E|move.l|#$472c, -(a7)
000194|jsr|$13e.l
00019A|addq.w|#$4, a7
00019C|unlk|a6
00019E|rts|
0001A0|link.w|a6, #$0
0001A4|tst.w|$476c.l
0001AA|beq.b|$1c6
0001AC|subq.w|#$1, $476c.l
0001B2|move.w|$476c.l, d0
0001B8|movea.w|d0, a0
0001BA|adda.l|#$4d7e, a0
0001C0|clr.w|d0
0001C2|move.b|(a0), d0
0001C4|bra.b|$1f0
0001C6|cmpi.w|#$a, $557e.l
0001CE|bne.b|$1d6
0001D0|addq.w|#$1, $5580.l
0001D6|move.l|$4d76.l, -(a7)
0001DC|jsr|$270e.l
0001E2|addq.w|#$4, a7
0001E4|move.w|d0, $557e.l
0001EA|move.w|$557e.l, d0
0001F0|unlk|a6
0001F2|rts|
0001F4|link.w|a6, #$0
0001F8|cmpi.w|#$ffff, $8(a6)
0001FE|beq.b|$232
000200|cmpi.w|#$800, $476c.l
000208|bne.b|$218
00020A|move.l|#$4798, -(a7)
000210|jsr|$13e.l
000216|addq.w|#$4, a7
000218|move.w|$476c.l, d0
00021E|addq.w|#$1, $476c.l
000224|movea.w|d0, a0
000226|adda.l|#$4d7e, a0
00022C|move.w|$8(a6), d0
000230|move.b|d0, (a0)
000232|unlk|a6
000234|rts|
000236|link.w|a6, #$fff8
00023A|movem.l|a4-a5, (a7)
00023E|movea.l|$8(a6), a5
000242|move.l|a5, -(a7)
000244|jsr|$2158.l
00024A|addq.w|#$4, a7
00024C|ext.l|d0
00024E|add.l|a5, d0
000250|movea.l|d0, a4
000252|cmpa.l|a5, a4
000254|bls.b|$266
000256|move.b|-(a4), d0
000258|ext.w|d0
00025A|move.w|d0, -(a7)
00025C|jsr|$1f4.l
000262|addq.w|#$2, a7
000264|bra.b|$252
000266|movem.l|-$8(a6), a4-a5
00026C|unlk|a6
00026E|rts|
000270|link.w|a6, #$fff8
000274|movem.l|a4-a5, (a7)
000278|movea.l|$8(a6), a5
00027C|movea.l|$5622.l, a4
000282|move.l|a4, d0
000284|beq.b|$2a2
000286|move.l|$8(a4), -(a7)
00028A|move.l|a5, -(a7)
00028C|jsr|$2120.l
000292|addq.w|#$8, a7
000294|tst.w|d0
000296|bne.b|$29e
000298|move.l|$4(a4), d0
00029C|bra.b|$2a4
00029E|movea.l|(a4), a4
0002A0|bra.b|$282
0002A2|clr.l|d0
0002A4|movem.l|-$8(a6), a4-a5
0002AA|unlk|a6
0002AC|rts|
0002AE|link.w|a6, #$fff4
0002B2|movem.l|a3-a5, (a7)
0002B6|movea.l|$8(a6), a5
0002BA|movea.l|$c(a6), a4
0002BE|tst.w|$4d72.l
0002C4|beq.b|$2da
0002C6|move.l|a4, -(a7)
0002C8|move.l|a5, -(a7)
0002CA|move.l|#$47b2, -(a7)
0002D0|jsr|$2254.l
0002D6|lea.l|$c(a7), a7
0002DA|movea.l|$5622.l, a3
0002E0|move.l|a3, d0
0002E2|beq.b|$330
0002E4|move.l|$8(a3), -(a7)
0002E8|move.l|a5, -(a7)
0002EA|jsr|$2120.l
0002F0|addq.w|#$8, a7
0002F2|tst.w|d0
0002F4|bne.b|$32c
0002F6|tst.w|$c(a3)
0002FA|bne.b|$314
0002FC|move.l|$4(a3), -(a7)
000300|jsr|$1e9c.l
000306|addq.w|#$4, a7
000308|move.l|a4, $4(a3)
00030C|move.w|$10(a6), $c(a3)
000312|bra.b|$358
000314|tst.w|$4d72.l
00031A|beq.b|$358
00031C|move.l|#$47c2, -(a7)
000322|jsr|$2254.l
000328|addq.w|#$4, a7
00032A|bra.b|$358
00032C|movea.l|(a3), a3
00032E|bra.b|$2e0
000330|moveq|#$e, d0
000332|move.w|d0, -(a7)
000334|jsr|$172.l
00033A|addq.w|#$2, a7
00033C|movea.l|d0, a3
00033E|move.l|a5, $8(a3)
000342|move.l|a4, $4(a3)
000346|move.w|$10(a6), $c(a3)
00034C|move.l|$5622.l, (a3)
000352|move.l|a3, $5622.l
000358|movem.l|-$c(a6), a3-a5
00035E|unlk|a6
000360|rts|
000362|link.w|a6, #$fffc
000366|movem.l|d7, (a7)
00036A|move.w|$8(a6), d7
00036E|cmpi.w|#$30, d7
000372|blt.b|$37a
000374|cmpi.w|#$39, d7
000378|ble.b|$392
00037A|cmpi.w|#$61, d7
00037E|blt.b|$386
000380|cmpi.w|#$7a, d7
000384|ble.b|$392
000386|cmpi.w|#$41, d7
00038A|blt.b|$396
00038C|cmpi.w|#$5a, d7
000390|bgt.b|$396
000392|moveq|#$1, d0
000394|bra.b|$398
000396|clr.w|d0
000398|movem.l|-$4(a6), d7
00039E|unlk|a6
0003A0|rts|
0003A2|link.w|a6, #$fff8
0003A6|movem.l|d7/a5, (a7)
0003AA|jsr|$1a0.l
0003B0|move.w|d0, d7
0003B2|cmpi.w|#$23, d0
0003B6|bne.b|$3cc
0003B8|jsr|$1a0.l
0003BE|move.w|d0, d7
0003C0|cmpi.w|#$a, d7
0003C4|beq.b|$3cc
0003C6|cmpi.w|#$ffff, d7
0003CA|bne.b|$3b8
0003CC|cmpi.w|#$a, d7
0003D0|bne.b|$41c
0003D2|jsr|$1a0.l
0003D8|move.w|d0, d7
0003DA|cmpi.w|#$20, d0
0003DE|beq.b|$3f8
0003E0|cmpi.w|#$9, d7
0003E4|beq.b|$3f8
0003E6|move.w|d7, -(a7)
0003E8|jsr|$1f4.l
0003EE|addq.w|#$2, a7
0003F0|move.w|#$80, d0
0003F4|bra.w|$518
0003F8|jsr|$1a0.l
0003FE|move.w|d0, d7
000400|cmpi.w|#$20, d7
000404|beq.b|$3f8
000406|cmpi.w|#$9, d7
00040A|beq.b|$3f8
00040C|move.w|d7, -(a7)
00040E|jsr|$1f4.l
000414|addq.w|#$2, a7
000416|moveq|#$a, d0
000418|bra.w|$518
00041C|cmpi.w|#$5c, d7
000420|bne.b|$464
000422|jsr|$1a0.l
000428|move.w|d0, d7
00042A|cmpi.w|#$a, d7
00042E|bne.b|$454
000430|jsr|$1a0.l
000436|move.w|d0, d7
000438|cmpi.w|#$20, d0
00043C|beq.b|$430
00043E|cmpi.w|#$9, d7
000442|beq.b|$430
000444|move.w|d7, -(a7)
000446|jsr|$1f4.l
00044C|addq.w|#$2, a7
00044E|moveq|#$20, d0
000450|bra.w|$518
000454|move.w|d7, -(a7)
000456|jsr|$1f4.l
00045C|addq.w|#$2, a7
00045E|moveq|#$5c, d0
000460|bra.w|$518
000464|tst.w|$476a.l
00046A|bne.w|$516
00046E|cmpi.w|#$24, d7
000472|bne.w|$516
000476|jsr|$1a0.l
00047C|move.w|d0, d7
00047E|cmpi.w|#$28, d7
000482|bne.b|$4c8
000484|movea.l|#$5582, a5
00048A|jsr|$1a0.l
000490|move.w|d0, d7
000492|cmpi.w|#$20, d0
000496|ble.b|$4b0
000498|cmpi.w|#$7f, d7
00049C|bge.b|$4b0
00049E|cmpi.w|#$29, d7
0004A2|beq.b|$4b0
0004A4|cmpa.l|#$55b2, a5
0004AA|beq.b|$48a
0004AC|move.b|d7, (a5)+
0004AE|bra.b|$48a
0004B0|cmpi.w|#$29, d7
0004B4|beq.b|$4c4
0004B6|move.l|#$473a, -(a7)
0004BC|jsr|$13e.l
0004C2|addq.w|#$4, a7
0004C4|clr.b|(a5)+
0004C6|bra.b|$4f2
0004C8|move.w|d7, -(a7)
0004CA|jsr|$362.l
0004D0|addq.w|#$2, a7
0004D2|tst.w|d0
0004D4|beq.b|$4e4
0004D6|move.b|d7, $5582.l
0004DC|clr.b|$5583.l
0004E2|bra.b|$4f2
0004E4|move.l|#$473a, -(a7)
0004EA|jsr|$13e.l
0004F0|addq.w|#$4, a7
0004F2|move.l|#$5582, -(a7)
0004F8|jsr|$270.l
0004FE|addq.w|#$4, a7
000500|movea.l|d0, a5
000502|move.l|a5, d0
000504|beq.w|$3aa
000508|move.l|a5, -(a7)
00050A|jsr|$236.l
000510|addq.w|#$4, a7
000512|bra.w|$3aa
000516|move.w|d7, d0
000518|movem.l|-$8(a6), d7/a5
00051E|unlk|a6
000520|rts|
000522|link.w|a6, #$fffc
000526|movem.l|a5, (a7)
00052A|tst.l|$8(a6)
00052E|bne.b|$540
000530|move.w|$12(a6), -(a7)
000534|jsr|$172.l
00053A|addq.w|#$2, a7
00053C|movea.l|d0, a5
00053E|bra.b|$56a
000540|move.w|$12(a6), d0
000544|add.w|$c(a6), d0
000548|move.w|d0, -(a7)
00054A|move.l|$8(a6), -(a7)
00054E|jsr|$20d0.l
000554|addq.w|#$6, a7
000556|movea.l|d0, a5
000558|move.l|a5, d0
00055A|bne.b|$56a
00055C|move.l|#$472c, -(a7)
000562|jsr|$13e.l
000568|addq.w|#$4, a7
00056A|move.w|$12(a6), -(a7)
00056E|move.l|$e(a6), -(a7)
000572|move.l|a5, d0
000574|move.l|d0, -(a7)
000576|move.w|$c(a6), d0
00057A|ext.l|d0
00057C|add.l|d0, (a7)
00057E|move.l|(a7)+, d0
000580|move.l|d0, -(a7)
000582|jsr|$217a.l
000588|lea.l|$a(a7), a7
00058C|move.l|a5, d0
00058E|movem.l|-$4(a6), a5
000594|unlk|a6
000596|rts|
000598|link.w|a6, #$fffc
00059C|movem.l|d7, (a7)
0005A0|move.w|$8(a6), d7
0005A4|cmpi.w|#$80, d7
0005A8|beq.b|$5c2
0005AA|cmpi.w|#$ffff, d7
0005AE|beq.b|$5c2
0005B0|move.w|d7, -(a7)
0005B2|move.l|$a(a6), -(a7)
0005B6|jsr|$1cb4.l
0005BC|addq.w|#$6, a7
0005BE|tst.l|d0
0005C0|beq.b|$5c6
0005C2|moveq|#$1, d0
0005C4|bra.b|$5c8
0005C6|clr.w|d0
0005C8|movem.l|-$4(a6), d7
0005CE|unlk|a6
0005D0|rts|
0005D2|link.w|a6, #$0
0005D6|clr.l|$55b4.l
0005DC|move.l|#$55b8, $561e.l
0005E6|clr.w|$561c.l
0005EC|unlk|a6
0005EE|rts|
0005F0|link.w|a6, #$0
0005F4|cmpi.l|#$561c, $561e.l
0005FE|bne.b|$636
000600|moveq|#$64, d0
000602|move.w|d0, -(a7)
000604|move.l|#$55b8, -(a7)
00060A|move.w|$561c.l, d0
000610|subi.w|#$64, d0
000614|move.w|d0, -(a7)
000616|move.l|$55b4.l, -(a7)
00061C|jsr|$522.l
000622|lea.l|$c(a7), a7
000626|move.l|d0, $55b4.l
00062C|move.l|#$55b8, $561e.l
000636|movea.l|$561e.l, a0
00063C|addq.l|#$1, $561e.l
000642|move.w|$8(a6), d0
000646|move.b|d0, (a0)
000648|addq.w|#$1, $561c.l
00064E|unlk|a6
000650|rts|
000652|link.w|a6, #$0
000656|clr.w|-(a7)
000658|jsr|$5f0.l
00065E|addq.w|#$2, a7
000660|move.l|$561e.l, d0
000666|subi.l|#$55b8, d0
00066C|move.w|d0, -(a7)
00066E|move.l|#$55b8, -(a7)
000674|move.l|$561e.l, d1
00067A|subi.l|#$55b8, d1
000680|move.w|$561c.l, d0
000686|sub.w|d1, d0
000688|move.w|d0, -(a7)
00068A|move.l|$55b4.l, -(a7)
000690|jsr|$522.l
000696|lea.l|$c(a7), a7
00069A|move.l|d0, $55b4.l
0006A0|unlk|a6
0006A2|rts|
0006A4|link.w|a6, #$fff8
0006A8|movem.l|a4-a5, (a7)
0006AC|moveq|#$8, d0
0006AE|move.w|d0, -(a7)
0006B0|jsr|$172.l
0006B6|addq.w|#$2, a7
0006B8|movea.l|d0, a4
0006BA|move.l|$8(a6), $4(a4)
0006C0|clr.l|(a4)
0006C2|tst.l|$c(a6)
0006C6|bne.b|$6cc
0006C8|move.l|a4, d0
0006CA|bra.b|$6de
0006CC|movea.l|$c(a6), a5
0006D0|tst.l|(a5)
0006D2|beq.b|$6d8
0006D4|movea.l|(a5), a5
0006D6|bra.b|$6d0
0006D8|move.l|a4, (a5)
0006DA|move.l|$c(a6), d0
0006DE|movem.l|-$8(a6), a4-a5
0006E4|unlk|a6
0006E6|rts|
0006E8|link.w|a6, #$fff8
0006EC|movem.l|a4-a5, (a7)
0006F0|movea.l|$8(a6), a5
0006F4|move.l|a5, d0
0006F6|beq.b|$708
0006F8|movea.l|(a5), a4
0006FA|move.l|a5, -(a7)
0006FC|jsr|$1e9c.l
000702|addq.w|#$4, a7
000704|movea.l|a4, a5
000706|bra.b|$6f4
000708|move.l|a5, d0
00070A|movem.l|-$8(a6), a4-a5
000710|unlk|a6
000712|rts|
000714|link.w|a6, #$ffee
000718|movem.l|d7, (a7)
00071C|clr.l|-$4(a6)
000720|clr.l|-$8(a6)
000724|tst.l|$8(a6)
000728|beq.b|$756
00072A|move.l|#$47dd, -(a7)
000730|move.l|$8(a6), -(a7)
000734|jsr|$27aa.l
00073A|addq.w|#$8, a7
00073C|move.l|d0, $4d76.l
000742|bne.b|$756
000744|move.l|$8(a6), -(a7)
000748|move.l|#$47df, -(a7)
00074E|jsr|$110.l
000754|addq.w|#$8, a7
000756|moveq|#$1, d0
000758|move.w|d0, $5580.l
00075E|moveq|#$ff, d0
000760|move.w|d0, $557e.l
000766|jsr|$3a2.l
00076C|move.w|d0, d7
00076E|cmpi.w|#$20, d7
000772|beq.b|$766
000774|cmpi.w|#$9, d7
000778|beq.b|$766
00077A|move.l|#$47ed, -(a7)
000780|move.w|d7, -(a7)
000782|jsr|$598.l
000788|addq.w|#$6, a7
00078A|tst.w|d0
00078C|bne.b|$7da
00078E|jsr|$5d2.l
000794|move.l|#$47f2, -(a7)
00079A|move.w|d7, -(a7)
00079C|jsr|$598.l
0007A2|addq.w|#$6, a7
0007A4|tst.w|d0
0007A6|bne.b|$7bc
0007A8|move.w|d7, -(a7)
0007AA|jsr|$5f0.l
0007B0|addq.w|#$2, a7
0007B2|jsr|$3a2.l
0007B8|move.w|d0, d7
0007BA|bra.b|$794
0007BC|jsr|$652.l
0007C2|move.l|-$4(a6), -(a7)
0007C6|move.l|$55b4.l, -(a7)
0007CC|jsr|$6a4.l
0007D2|addq.w|#$8, a7
0007D4|move.l|d0, -$4(a6)
0007D8|bra.b|$76e
0007DA|move.w|d7, d0
0007DC|movea.l|#$4580, a0
0007E2|move.w|#$6, d1
0007E6|bra.b|$7ea
0007E8|addq.w|#$4, a0
0007EA|cmp.w|(a0)+, d0
0007EC|dbeq|d1, $7e8
0007F0|movea.l|(a0), a0
0007F2|jmp|(a0)
0007F4|bra.w|$a10
0007F8|tst.l|-$4(a6)
0007FC|beq.b|$80c
0007FE|move.l|#$474a, -(a7)
000804|jsr|$13e.l
00080A|addq.w|#$4, a7
00080C|move.l|$4d76.l, -(a7)
000812|jsr|$2bc2.l
000818|addq.w|#$4, a7
00081A|bra.w|$a38
00081E|tst.l|-$4(a6)
000822|beq.w|$a10
000826|move.l|#$47f9, -(a7)
00082C|jsr|$13e.l
000832|addq.w|#$4, a7
000834|move.l|#$481b, -(a7)
00083A|jsr|$13e.l
000840|addq.w|#$4, a7
000842|tst.l|-$4(a6)
000846|beq.b|$850
000848|movea.l|-$4(a6), a0
00084C|tst.l|(a0)
00084E|beq.b|$85e
000850|move.l|#$4837, -(a7)
000856|jsr|$13e.l
00085C|addq.w|#$4, a7
00085E|addq.w|#$1, $476a.l
000864|jsr|$3a2.l
00086A|move.w|d0, d7
00086C|cmpi.w|#$20, d0
000870|beq.b|$864
000872|cmpi.w|#$9, d7
000876|beq.b|$864
000878|jsr|$5d2.l
00087E|cmpi.w|#$80, d7
000882|beq.b|$89e
000884|cmpi.w|#$ffff, d7
000888|beq.b|$89e
00088A|move.w|d7, -(a7)
00088C|jsr|$5f0.l
000892|addq.w|#$2, a7
000894|jsr|$3a2.l
00089A|move.w|d0, d7
00089C|bra.b|$87e
00089E|jsr|$652.l
0008A4|clr.w|-(a7)
0008A6|move.l|$55b4.l, -(a7)
0008AC|movea.l|-$4(a6), a0
0008B0|move.l|$4(a0), -(a7)
0008B4|jsr|$2ae.l
0008BA|lea.l|$a(a7), a7
0008BE|clr.w|$476a.l
0008C4|bra.w|$a10
0008C8|tst.l|-$4(a6)
0008CC|bne.b|$8dc
0008CE|move.l|#$485d, -(a7)
0008D4|jsr|$13e.l
0008DA|addq.w|#$4, a7
0008DC|jsr|$3a2.l
0008E2|move.w|d0, d7
0008E4|cmpi.w|#$3a, d7
0008E8|bne.b|$8fa
0008EA|moveq|#$1, d0
0008EC|move.w|d0, -$e(a6)
0008F0|jsr|$3a2.l
0008F6|move.w|d0, d7
0008F8|bra.b|$8fe
0008FA|clr.w|-$e(a6)
0008FE|cmpi.w|#$20, d7
000902|beq.b|$8f0
000904|cmpi.w|#$9, d7
000908|beq.b|$8f0
00090A|move.l|#$4878, -(a7)
000910|move.w|d7, -(a7)
000912|jsr|$598.l
000918|addq.w|#$6, a7
00091A|tst.w|d0
00091C|bne.b|$96a
00091E|jsr|$5d2.l
000924|move.l|#$487d, -(a7)
00092A|move.w|d7, -(a7)
00092C|jsr|$598.l
000932|addq.w|#$6, a7
000934|tst.w|d0
000936|bne.b|$94c
000938|move.w|d7, -(a7)
00093A|jsr|$5f0.l
000940|addq.w|#$2, a7
000942|jsr|$3a2.l
000948|move.w|d0, d7
00094A|bra.b|$924
00094C|jsr|$652.l
000952|move.l|-$8(a6), -(a7)
000956|move.l|$55b4.l, -(a7)
00095C|jsr|$6a4.l
000962|addq.w|#$8, a7
000964|move.l|d0, -$8(a6)
000968|bra.b|$8fe
00096A|move.w|d7, d0
00096C|movea.l|#$4556, a0
000972|move.w|#$6, d1
000976|bra.b|$97a
000978|addq.w|#$4, a0
00097A|cmp.w|(a0)+, d0
00097C|dbeq|d1, $978
000980|movea.l|(a0), a0
000982|jmp|(a0)
000984|bra.b|$9f6
000986|move.l|#$4884, -(a7)
00098C|jsr|$13e.l
000992|addq.w|#$4, a7
000994|move.l|#$48a9, -(a7)
00099A|jsr|$13e.l
0009A0|addq.w|#$4, a7
0009A2|move.l|#$474a, -(a7)
0009A8|jsr|$13e.l
0009AE|addq.w|#$4, a7
0009B0|addq.w|#$1, $476a.l
0009B6|jsr|$5d2.l
0009BC|jsr|$3a2.l
0009C2|move.w|d0, d7
0009C4|cmpi.w|#$80, d0
0009C8|beq.b|$9dc
0009CA|cmpi.w|#$ffff, d7
0009CE|beq.b|$9dc
0009D0|move.w|d7, -(a7)
0009D2|jsr|$5f0.l
0009D8|addq.w|#$2, a7
0009DA|bra.b|$9bc
0009DC|jsr|$652.l
0009E2|clr.w|$476a.l
0009E8|move.l|$55b4.l, -$c(a6)
0009F0|bra.b|$9f6
0009F2|clr.l|-$c(a6)
0009F6|move.w|-$e(a6), -(a7)
0009FA|move.l|-$c(a6), -(a7)
0009FE|move.l|-$8(a6), -(a7)
000A02|move.l|-$4(a6), -(a7)
000A06|jsr|$e00.l
000A0C|lea.l|$e(a7), a7
000A10|move.l|-$4(a6), -(a7)
000A14|jsr|$6e8.l
000A1A|addq.w|#$4, a7
000A1C|move.l|d0, -$4(a6)
000A20|move.l|-$8(a6), -(a7)
000A24|jsr|$6e8.l
000A2A|addq.w|#$4, a7
000A2C|move.l|d0, -$8(a6)
000A30|clr.l|-$8(a6)
000A34|bra.w|$766
000A38|movem.l|-$12(a6), d7
000A3E|unlk|a6
000A40|rts|
000A42|link.w|a6, #$fff8
000A46|movem.l|a4-a5, (a7)
000A4A|move.l|#$48c2, -(a7)
000A50|jsr|$1c68.l
000A56|addq.w|#$4, a7
000A58|movea.l|d0, a5
000A5A|move.l|a5, d0
000A5C|bne.b|$a64
000A5E|movea.l|#$48ca, a5
000A64|moveq|#$4, d0
000A66|move.w|d0, -(a7)
000A68|move.l|$8(a6), -(a7)
000A6C|move.l|a5, -(a7)
000A6E|jsr|$1f02.l
000A74|lea.l|$a(a7), a7
000A78|movea.l|d0, a4
000A7A|move.l|a4, d0
000A7C|beq.b|$a82
000A7E|move.l|a4, -(a7)
000A80|bra.b|$a86
000A82|move.l|$8(a6), -(a7)
000A86|jsr|$714.l
000A8C|addq.w|#$4, a7
000A8E|movem.l|-$8(a6), a4-a5
000A94|unlk|a6
000A96|rts|
000A98|link.w|a6, #$fff4
000A9C|movem.l|a3-a5, (a7)
000AA0|move.l|#$48d9, -(a7)
000AA6|jsr|$1c68.l
000AAC|addq.w|#$4, a7
000AAE|movea.l|d0, a4
000AB0|move.l|a4, d0
000AB2|bne.b|$aba
000AB4|movea.l|#$48de, a4
000ABA|lea.l|$8(a6), a5
000ABE|tst.l|(a5)
000AC0|beq.b|$ade
000AC2|moveq|#$4, d0
000AC4|move.w|d0, -(a7)
000AC6|move.l|(a5), -(a7)
000AC8|move.l|a4, -(a7)
000ACA|jsr|$1f02.l
000AD0|lea.l|$a(a7), a7
000AD4|movea.l|d0, a3
000AD6|move.l|a3, d0
000AD8|bne.b|$ade
000ADA|addq.l|#$4, a5
000ADC|bra.b|$abe
000ADE|move.l|a3, d0
000AE0|beq.b|$ae6
000AE2|move.l|a3, -(a7)
000AE4|bra.b|$aea
000AE6|move.l|$8(a6), -(a7)
000AEA|jsr|$714.l
000AF0|addq.w|#$4, a7
000AF2|movem.l|-$c(a6), a3-a5
000AF8|unlk|a6
000AFA|rts|
000AFC|link.w|a6, #$ffd4
000B00|move.l|#$562e, -(a7)
000B06|move.l|$8(a6), -(a7)
000B0A|jsr|$3726.l
000B10|addq.w|#$8, a7
000B12|tst.w|d0
000B14|bne.b|$b20
000B16|move.l|$5644.l, d0
000B1C|bra.w|$c50
000B20|moveq|#$28, d0
000B22|move.w|d0, -(a7)
000B24|move.l|$8(a6), -(a7)
000B28|jsr|$1cb4.l
000B2E|addq.w|#$6, a7
000B30|move.l|d0, -$4(a6)
000B34|tst.l|-$4(a6)
000B38|bne.b|$b40
000B3A|clr.l|d0
000B3C|bra.w|$c50
000B40|move.l|$8(a6), -(a7)
000B44|jsr|$2158.l
000B4A|addq.w|#$4, a7
000B4C|subq.w|#$1, d0
000B4E|ext.l|d0
000B50|add.l|$8(a6), d0
000B54|move.l|d0, -$8(a6)
000B58|movea.l|-$8(a6), a0
000B5C|cmpi.b|#$29, (a0)
000B60|bne.b|$b3a
000B62|movea.l|-$4(a6), a0
000B66|clr.b|(a0)
000B68|clr.w|-(a7)
000B6A|move.l|$8(a6), -(a7)
000B6E|jsr|$326e.l
000B74|addq.w|#$6, a7
000B76|move.w|d0, -$a(a6)
000B7A|movea.l|-$4(a6), a0
000B7E|addq.l|#$1, -$4(a6)
000B82|moveq|#$28, d0
000B84|move.b|d0, (a0)
000B86|cmpi.w|#$ffff, -$a(a6)
000B8C|beq.b|$b3a
000B8E|moveq|#$2, d0
000B90|move.w|d0, -(a7)
000B92|pea.l|-$c(a6)
000B96|move.w|-$a(a6), -(a7)
000B9A|jsr|$32fa.l
000BA0|addq.w|#$8, a7
000BA2|cmpi.w|#$2, d0
000BA6|beq.b|$bb6
000BA8|move.w|-$a(a6), -(a7)
000BAC|jsr|$3090.l
000BB2|addq.w|#$2, a7
000BB4|bra.b|$b3a
000BB6|move.w|-$c(a6), -(a7)
000BBA|jsr|$3088.l
000BC0|addq.w|#$2, a7
000BC2|move.w|d0, -$c(a6)
000BC6|cmpi.w|#$ff5d, -$c(a6)
000BCC|bne.b|$ba8
000BCE|movea.l|-$8(a6), a0
000BD2|clr.b|(a0)
000BD4|clr.l|-$10(a6)
000BD8|moveq|#$1c, d0
000BDA|move.w|d0, -(a7)
000BDC|pea.l|-$2c(a6)
000BE0|move.w|-$a(a6), -(a7)
000BE4|jsr|$32fa.l
000BEA|addq.w|#$8, a7
000BEC|cmpi.w|#$1c, d0
000BF0|bne.b|$c44
000BF2|move.l|-$4(a6), -(a7)
000BF6|pea.l|-$2c(a6)
000BFA|jsr|$2120.l
000C00|addq.w|#$8, a7
000C02|tst.w|d0
000C04|bne.b|$c1e
000C06|move.l|-$1e(a6), -(a7)
000C0A|jsr|$307a.l
000C10|addq.w|#$4, a7
000C12|move.l|d0, -$1e(a6)
000C16|move.l|-$1e(a6), -$10(a6)
000C1C|bra.b|$c44
000C1E|move.l|-$14(a6), -(a7)
000C22|jsr|$307a.l
000C28|addq.w|#$4, a7
000C2A|move.l|d0, -$14(a6)
000C2E|moveq|#$1, d0
000C30|move.w|d0, -(a7)
000C32|move.l|-$14(a6), -(a7)
000C36|move.w|-$a(a6), -(a7)
000C3A|jsr|$3242.l
000C40|addq.w|#$8, a7
000C42|bra.b|$bd8
000C44|movea.l|-$8(a6), a0
000C48|moveq|#$29, d0
000C4A|move.b|d0, (a0)
000C4C|move.l|-$10(a6), d0
000C50|unlk|a6
000C52|rts|
000C54|link.w|a6, #$0
000C58|move.l|#$562e, -(a7)
000C5E|move.l|$8(a6), -(a7)
000C62|jsr|$3726.l
000C68|addq.w|#$8, a7
000C6A|tst.w|d0
000C6C|blt.b|$c72
000C6E|moveq|#$1, d0
000C70|bra.b|$c74
000C72|clr.w|d0
000C74|unlk|a6
000C76|rts|
000C78|link.w|a6, #$fff8
000C7C|movem.l|a4-a5, (a7)
000C80|movea.l|$8(a6), a5
000C84|movea.l|$4772.l, a4
000C8A|move.l|a4, d0
000C8C|beq.b|$ca8
000C8E|move.l|$8(a4), -(a7)
000C92|move.l|a5, -(a7)
000C94|jsr|$2120.l
000C9A|addq.w|#$8, a7
000C9C|tst.w|d0
000C9E|bne.b|$ca4
000CA0|move.l|a4, d0
000CA2|bra.b|$caa
000CA4|movea.l|(a4), a4
000CA6|bra.b|$c8a
000CA8|clr.l|d0
000CAA|movem.l|-$8(a6), a4-a5
000CB0|unlk|a6
000CB2|rts|
000CB4|link.w|a6, #$fff4
000CB8|movem.l|a3-a5, (a7)
000CBC|movea.l|$8(a6), a5
000CC0|movea.l|$c(a6), a4
000CC4|move.l|a4, d0
000CC6|beq.b|$cfe
000CC8|moveq|#$5c, d0
000CCA|move.w|d0, -(a7)
000CCC|movea.l|$8(a4), a0
000CD0|move.l|$8(a0), -(a7)
000CD4|jsr|$20ec.l
000CDA|addq.w|#$6, a7
000CDC|movea.l|d0, a3
000CDE|move.l|a3, d0
000CE0|beq.b|$cfa
000CE2|pea.l|$1(a3)
000CE6|move.l|a5, -(a7)
000CE8|jsr|$2120.l
000CEE|addq.w|#$8, a7
000CF0|tst.w|d0
000CF2|bne.b|$cfa
000CF4|move.l|$8(a4), d0
000CF8|bra.b|$d00
000CFA|movea.l|(a4), a4
000CFC|bra.b|$cc4
000CFE|clr.l|d0
000D00|movem.l|-$c(a6), a3-a5
000D06|unlk|a6
000D08|rts|
000D0A|link.w|a6, #$fffc
000D0E|movem.l|a5, (a7)
000D12|move.l|$8(a6), -(a7)
000D16|jsr|$c78.l
000D1C|addq.w|#$4, a7
000D1E|movea.l|d0, a5
000D20|move.l|a5, d0
000D22|bne.b|$d54
000D24|moveq|#$16, d0
000D26|move.w|d0, -(a7)
000D28|jsr|$172.l
000D2E|addq.w|#$2, a7
000D30|movea.l|d0, a5
000D32|move.l|$8(a6), $8(a5)
000D38|clr.l|$4(a5)
000D3C|clr.l|$c(a5)
000D40|clr.w|$10(a5)
000D44|clr.l|$12(a5)
000D48|move.l|$4772.l, (a5)
000D4E|move.l|a5, $4772.l
000D54|move.l|a5, d0
000D56|movem.l|-$4(a6), a5
000D5C|unlk|a6
000D5E|rts|
000D60|link.w|a6, #$fff4
000D64|movem.l|a4-a5, (a7)
000D68|move.l|$8(a6), -(a7)
000D6C|jsr|$d0a.l
000D72|addq.w|#$4, a7
000D74|movea.l|d0, a4
000D76|movea.l|$10(a6), a5
000D7A|move.l|a5, d0
000D7C|beq.b|$dae
000D7E|cmpa.l|$8(a5), a4
000D82|bne.b|$daa
000D84|tst.l|$c(a6)
000D88|beq.b|$df2
000D8A|tst.l|$4(a5)
000D8E|beq.b|$da2
000D90|move.l|$8(a4), -(a7)
000D94|move.l|#$48ed, -(a7)
000D9A|jsr|$13e.l
000DA0|addq.w|#$8, a7
000DA2|move.l|$c(a6), $4(a5)
000DA8|bra.b|$df2
000DAA|movea.l|(a5), a5
000DAC|bra.b|$d7a
000DAE|moveq|#$c, d0
000DB0|move.w|d0, -(a7)
000DB2|jsr|$1e84.l
000DB8|addq.w|#$2, a7
000DBA|movea.l|d0, a5
000DBC|move.l|a4, $8(a5)
000DC0|move.l|$c(a6), $4(a5)
000DC6|clr.l|(a5)
000DC8|tst.l|$10(a6)
000DCC|bne.b|$dd2
000DCE|move.l|a5, d0
000DD0|bra.b|$df6
000DD2|move.l|$10(a6), -$4(a6)
000DD8|movea.l|-$4(a6), a0
000DDC|tst.l|(a0)
000DDE|beq.b|$dec
000DE0|movea.l|-$4(a6), a0
000DE4|move.l|(a0), d0
000DE6|move.l|d0, -$4(a6)
000DEA|bra.b|$dd8
000DEC|movea.l|-$4(a6), a0
000DF0|move.l|a5, (a0)
000DF2|move.l|$10(a6), d0
000DF6|movem.l|-$c(a6), a4-a5
000DFC|unlk|a6
000DFE|rts|
000E00|link.w|a6, #$fff8
000E04|tst.l|$476e.l
000E0A|bne.b|$e28
000E0C|movea.l|$8(a6), a1
000E10|movea.l|$4(a1), a0
000E14|cmpi.b|#$2e, (a0)
000E18|beq.b|$e28
000E1A|movea.l|$8(a6), a0
000E1E|move.l|$4(a0), d0
000E22|move.l|d0, $476e.l
000E28|tst.w|$4d72.l
000E2E|beq.w|$ee4
000E32|move.l|#$490e, -(a7)
000E38|jsr|$2254.l
000E3E|addq.w|#$4, a7
000E40|move.l|$c(a6), -$8(a6)
000E46|tst.l|-$8(a6)
000E4A|beq.b|$e6e
000E4C|movea.l|-$8(a6), a0
000E50|move.l|$4(a0), -(a7)
000E54|move.l|#$4914, -(a7)
000E5A|jsr|$2254.l
000E60|addq.w|#$8, a7
000E62|movea.l|-$8(a6), a0
000E66|move.l|(a0), d0
000E68|move.l|d0, -$8(a6)
000E6C|bra.b|$e46
000E6E|move.l|#$4918, -(a7)
000E74|jsr|$2254.l
000E7A|addq.w|#$4, a7
000E7C|move.l|$8(a6), -$8(a6)
000E82|tst.l|-$8(a6)
000E86|beq.b|$eaa
000E88|movea.l|-$8(a6), a0
000E8C|move.l|$4(a0), -(a7)
000E90|move.l|#$491f, -(a7)
000E96|jsr|$2254.l
000E9C|addq.w|#$8, a7
000E9E|movea.l|-$8(a6), a0
000EA2|move.l|(a0), d0
000EA4|move.l|d0, -$8(a6)
000EA8|bra.b|$e82
000EAA|move.l|#$4923, -(a7)
000EB0|jsr|$2254.l
000EB6|addq.w|#$4, a7
000EB8|tst.l|$10(a6)
000EBC|beq.b|$ed0
000EBE|move.l|$10(a6), -(a7)
000EC2|move.l|#$4925, -(a7)
000EC8|jsr|$2254.l
000ECE|addq.w|#$8, a7
000ED0|tst.w|$14(a6)
000ED4|beq.b|$ee4
000ED6|move.l|#$4933, -(a7)
000EDC|jsr|$2254.l
000EE2|addq.w|#$4, a7
000EE4|tst.l|$8(a6)
000EE8|beq.w|$1024
000EEC|movea.l|$8(a6), a0
000EF0|move.l|$4(a0), -(a7)
000EF4|jsr|$d0a.l
000EFA|addq.w|#$4, a7
000EFC|move.l|d0, -$4(a6)
000F00|move.l|-$4(a6), d0
000F04|cmp.l|$5626.l, d0
000F0A|bne.b|$f1e
000F0C|tst.l|$c(a6)
000F10|bne.b|$f1e
000F12|movea.l|-$4(a6), a0
000F16|clr.l|$c(a0)
000F1A|bra.w|$1016
000F1E|tst.w|$14(a6)
000F22|beq.b|$f64
000F24|movea.l|-$4(a6), a0
000F28|tst.w|$10(a0)
000F2C|bne.b|$f3c
000F2E|movea.l|-$4(a6), a0
000F32|moveq|#$2, d0
000F34|move.w|d0, $10(a0)
000F38|bra.w|$fce
000F3C|movea.l|-$4(a6), a0
000F40|move.w|$10(a0), d0
000F44|cmpi.w|#$2, d0
000F48|beq.w|$fce
000F4C|movea.l|-$4(a6), a0
000F50|move.l|$8(a0), -(a7)
000F54|move.l|#$493f, -(a7)
000F5A|jsr|$13e.l
000F60|addq.w|#$8, a7
000F62|bra.b|$fce
000F64|movea.l|-$4(a6), a0
000F68|tst.w|$10(a0)
000F6C|bne.b|$f7a
000F6E|movea.l|-$4(a6), a0
000F72|moveq|#$1, d0
000F74|move.w|d0, $10(a0)
000F78|bra.b|$f9e
000F7A|movea.l|-$4(a6), a0
000F7E|move.w|$10(a0), d0
000F82|cmpi.w|#$1, d0
000F86|beq.b|$f9e
000F88|movea.l|-$4(a6), a0
000F8C|move.l|$8(a0), -(a7)
000F90|move.l|#$4957, -(a7)
000F96|jsr|$13e.l
000F9C|addq.w|#$8, a7
000F9E|tst.l|$10(a6)
000FA2|beq.b|$fce
000FA4|movea.l|-$4(a6), a0
000FA8|tst.l|$4(a0)
000FAC|beq.b|$fc4
000FAE|movea.l|-$4(a6), a0
000FB2|move.l|$8(a0), -(a7)
000FB6|move.l|#$496c, -(a7)
000FBC|jsr|$13e.l
000FC2|addq.w|#$8, a7
000FC4|movea.l|-$4(a6), a0
000FC8|move.l|$10(a6), $4(a0)
000FCE|move.l|$c(a6), -$8(a6)
000FD4|tst.l|-$8(a6)
000FD8|beq.b|$1016
000FDA|movea.l|-$4(a6), a0
000FDE|move.l|$c(a0), -(a7)
000FE2|tst.w|$14(a6)
000FE6|beq.b|$fee
000FE8|move.l|$10(a6), -(a7)
000FEC|bra.b|$ff0
000FEE|clr.l|-(a7)
000FF0|movea.l|-$8(a6), a0
000FF4|move.l|$4(a0), -(a7)
000FF8|jsr|$d60.l
000FFE|lea.l|$c(a7), a7
001002|movea.l|-$4(a6), a0
001006|move.l|d0, $c(a0)
00100A|movea.l|-$8(a6), a0
00100E|move.l|(a0), d0
001010|move.l|d0, -$8(a6)
001014|bra.b|$fd4
001016|movea.l|$8(a6), a0
00101A|move.l|(a0), d0
00101C|move.l|d0, $8(a6)
001020|bra.w|$ee4
001024|unlk|a6
001026|rts|
001028|link.w|a6, #$fff0
00102C|movem.l|a3-a5, (a7)
001030|movea.l|$8(a6), a5
001034|cmpi.w|#$3, $10(a5)
00103A|beq.w|$11fe
00103E|tst.w|$4d72.l
001044|beq.b|$1058
001046|move.l|$8(a5), -(a7)
00104A|move.l|#$4984, -(a7)
001050|jsr|$2254.l
001056|addq.w|#$8, a7
001058|move.w|$10(a5), -$4(a6)
00105E|moveq|#$3, d0
001060|move.w|d0, $10(a5)
001064|move.l|$8(a5), -(a7)
001068|jsr|$afc.l
00106E|addq.w|#$4, a7
001070|move.l|d0, $12(a5)
001074|movea.l|$c(a5), a4
001078|move.l|a4, d0
00107A|beq.b|$108c
00107C|move.l|$8(a4), -(a7)
001080|jsr|$1028.l
001086|addq.w|#$4, a7
001088|movea.l|(a4), a4
00108A|bra.b|$1078
00108C|cmpi.w|#$2, -$4(a6)
001092|bne.b|$10ec
001094|clr.w|-(a7)
001096|move.l|#$498f, -(a7)
00109C|move.l|a5, -(a7)
00109E|jsr|$14ce.l
0010A4|lea.l|$a(a7), a7
0010A8|movea.l|$c(a5), a4
0010AC|move.l|a4, d0
0010AE|beq.w|$11fe
0010B2|movea.l|$8(a4), a0
0010B6|move.l|$12(a0), d0
0010BA|cmp.l|$12(a5), d0
0010BE|ble.b|$10e8
0010C0|move.l|#$4991, -(a7)
0010C6|move.l|#$4990, -(a7)
0010CC|movea.l|$8(a4), a0
0010D0|move.l|$8(a0), -(a7)
0010D4|move.l|$8(a5), -(a7)
0010D8|move.l|$4(a4), -(a7)
0010DC|move.l|a5, -(a7)
0010DE|jsr|$131c.l
0010E4|lea.l|$18(a7), a7
0010E8|movea.l|(a4), a4
0010EA|bra.b|$10ac
0010EC|clr.w|-$2(a6)
0010F0|jsr|$5d2.l
0010F6|movea.l|$c(a5), a4
0010FA|move.l|a4, d0
0010FC|beq.b|$1170
0010FE|tst.w|$4d72.l
001104|beq.b|$112e
001106|move.l|$12(a5), -(a7)
00110A|move.l|$8(a5), -(a7)
00110E|movea.l|$8(a4), a0
001112|move.l|$12(a0), -(a7)
001116|movea.l|$8(a4), a0
00111A|move.l|$8(a0), -(a7)
00111E|move.l|#$4992, -(a7)
001124|jsr|$2254.l
00112A|lea.l|$14(a7), a7
00112E|movea.l|$8(a4), a0
001132|move.l|$12(a0), d0
001136|cmp.l|$12(a5), d0
00113A|ble.b|$116c
00113C|addq.w|#$1, -$2(a6)
001140|moveq|#$20, d0
001142|move.w|d0, -(a7)
001144|jsr|$5f0.l
00114A|addq.w|#$2, a7
00114C|movea.l|$8(a4), a0
001150|move.l|$8(a0), d0
001154|movea.l|d0, a3
001156|tst.b|(a3)
001158|beq.b|$116c
00115A|move.b|(a3), d0
00115C|ext.w|d0
00115E|move.w|d0, -(a7)
001160|jsr|$5f0.l
001166|addq.w|#$2, a7
001168|addq.l|#$1, a3
00116A|bra.b|$1156
00116C|movea.l|(a4), a4
00116E|bra.b|$10fa
001170|jsr|$652.l
001176|movea.l|$55b4.l, a3
00117C|tst.w|-$2(a6)
001180|bne.b|$11b2
001182|move.l|$8(a5), -(a7)
001186|jsr|$c54.l
00118C|addq.w|#$4, a7
00118E|tst.w|d0
001190|bne.b|$11b2
001192|moveq|#$1, d0
001194|move.w|d0, -$2(a6)
001198|tst.w|$4d72.l
00119E|beq.b|$11b2
0011A0|move.l|$8(a5), -(a7)
0011A4|move.l|#$49ab, -(a7)
0011AA|jsr|$2254.l
0011B0|addq.w|#$8, a7
0011B2|tst.l|$4(a5)
0011B6|bne.b|$11cc
0011B8|move.w|-$2(a6), -(a7)
0011BC|move.l|a3, -(a7)
0011BE|move.l|a5, -(a7)
0011C0|jsr|$14ce.l
0011C6|lea.l|$a(a7), a7
0011CA|bra.b|$11f4
0011CC|tst.w|-$2(a6)
0011D0|beq.b|$11f4
0011D2|move.l|#$49cc, -(a7)
0011D8|move.l|#$49cb, -(a7)
0011DE|move.l|a3, -(a7)
0011E0|move.l|$8(a5), -(a7)
0011E4|move.l|$4(a5), -(a7)
0011E8|move.l|a5, -(a7)
0011EA|jsr|$131c.l
0011F0|lea.l|$18(a7), a7
0011F4|move.l|a3, -(a7)
0011F6|jsr|$1e9c.l
0011FC|addq.w|#$4, a7
0011FE|movem.l|-$10(a6), a3-a5
001204|unlk|a6
001206|rts|
001208|link.w|a6, #$fff4
00120C|movem.l|d7/a4-a5, (a7)
001210|movea.l|$8(a6), a5
001214|move.b|(a5)+, d0
001216|ext.w|d0
001218|move.w|d0, d7
00121A|beq.w|$1312
00121E|cmpi.w|#$24, d7
001222|bne.b|$1256
001224|move.b|(a5)+, d0
001226|ext.w|d0
001228|move.w|d0, d7
00122A|move.w|d7, d0
00122C|movea.l|#$45aa, a0
001232|move.w|#$8, d1
001236|bra.b|$123a
001238|addq.w|#$4, a0
00123A|cmp.w|(a0)+, d0
00123C|dbeq|d1, $1238
001240|movea.l|(a0), a0
001242|jmp|(a0)
001244|bra.w|$12fe
001248|move.l|#$473a, -(a7)
00124E|jsr|$13e.l
001254|addq.w|#$4, a7
001256|move.w|d7, -(a7)
001258|jsr|$5f0.l
00125E|addq.w|#$2, a7
001260|bra.b|$1214
001262|moveq|#$24, d0
001264|move.w|d0, -(a7)
001266|jsr|$5f0.l
00126C|addq.w|#$2, a7
00126E|bra.b|$1256
001270|movea.l|$564c.l, a4
001276|bra.w|$12fe
00127A|movea.l|$5650.l, a4
001280|bra.b|$12fe
001282|movea.l|$5654.l, a4
001288|bra.b|$12fe
00128A|movea.l|$5658.l, a4
001290|bra.b|$12fe
001292|movea.l|a5, a4
001294|move.b|(a5)+, d0
001296|ext.w|d0
001298|move.w|d0, d7
00129A|tst.w|d7
00129C|beq.b|$12a4
00129E|cmpi.w|#$29, d7
0012A2|bne.b|$1294
0012A4|tst.w|d7
0012A6|bne.b|$12b6
0012A8|move.l|#$473a, -(a7)
0012AE|jsr|$13e.l
0012B4|addq.w|#$4, a7
0012B6|clr.b|-(a5)
0012B8|move.l|a4, -(a7)
0012BA|jsr|$270.l
0012C0|addq.w|#$4, a7
0012C2|movea.l|d0, a4
0012C4|moveq|#$29, d0
0012C6|move.b|d0, (a5)+
0012C8|bra.b|$12fe
0012CA|move.w|d7, -(a7)
0012CC|jsr|$362.l
0012D2|addq.w|#$2, a7
0012D4|tst.w|d0
0012D6|bne.b|$12e6
0012D8|move.l|#$473a, -(a7)
0012DE|jsr|$13e.l
0012E4|addq.w|#$4, a7
0012E6|move.b|(a5), d0
0012E8|ext.w|d0
0012EA|move.w|d0, d7
0012EC|clr.b|(a5)
0012EE|pea.l|-$1(a5)
0012F2|jsr|$270.l
0012F8|addq.w|#$4, a7
0012FA|movea.l|d0, a4
0012FC|move.b|d7, (a5)
0012FE|move.l|a4, d0
001300|beq.w|$1214
001304|move.l|a4, -(a7)
001306|jsr|$1208.l
00130C|addq.w|#$4, a7
00130E|bra.w|$1214
001312|movem.l|-$c(a6), d7/a4-a5
001318|unlk|a6
00131A|rts|
00131C|link.w|a6, #$0
001320|tst.w|$4d72.l
001326|beq.b|$134c
001328|move.l|$1c(a6), -(a7)
00132C|move.l|$18(a6), -(a7)
001330|move.l|$14(a6), -(a7)
001334|move.l|$10(a6), -(a7)
001338|move.l|$c(a6), -(a7)
00133C|move.l|#$49cd, -(a7)
001342|jsr|$2254.l
001348|lea.l|$18(a7), a7
00134C|tst.w|$4d6e.l
001352|beq.b|$1360
001354|moveq|#$2, d0
001356|move.w|d0, -(a7)
001358|jsr|$2fc4.l
00135E|addq.w|#$2, a7
001360|movea.l|$8(a6), a0
001364|move.l|$4d7a.l, $12(a0)
00136C|tst.w|$4d6c.l
001372|beq.b|$137c
001374|move.l|#$4776, $c(a6)
00137C|tst.l|$c(a6)
001380|beq.b|$13d6
001382|move.l|$10(a6), $564c.l
00138A|move.l|$14(a6), $5650.l
001392|move.l|$18(a6), $5654.l
00139A|move.l|$1c(a6), $5658.l
0013A2|jsr|$5d2.l
0013A8|move.l|$c(a6), -(a7)
0013AC|jsr|$1208.l
0013B2|addq.w|#$4, a7
0013B4|jsr|$652.l
0013BA|move.l|$55b4.l, -(a7)
0013C0|jsr|$13da.l
0013C6|addq.w|#$4, a7
0013C8|move.l|$55b4.l, -(a7)
0013CE|jsr|$1e9c.l
0013D4|addq.w|#$4, a7
0013D6|unlk|a6
0013D8|rts|
0013DA|link.w|a6, #$fff2
0013DE|movem.l|a4-a5, (a7)
0013E2|movea.l|$8(a6), a5
0013E6|tst.w|$4d6a.l
0013EC|beq.b|$1402
0013EE|move.l|a5, -(a7)
0013F0|move.l|#$49fa, -(a7)
0013F6|jsr|$2254.l
0013FC|addq.w|#$8, a7
0013FE|bra.w|$14c4
001402|moveq|#$a, d0
001404|move.w|d0, -(a7)
001406|move.l|a5, -(a7)
001408|jsr|$1cb4.l
00140E|addq.w|#$6, a7
001410|movea.l|d0, a4
001412|move.l|a4, d0
001414|beq.b|$1418
001416|clr.b|(a4)
001418|cmpi.b|#$2d, (a5)
00141C|bne.b|$1428
00141E|addq.l|#$1, a5
001420|moveq|#$1, d0
001422|move.w|d0, -$4(a6)
001426|bra.b|$1430
001428|move.w|$4d64.l, -$4(a6)
001430|cmpi.b|#$40, (a5)
001434|bne.b|$1440
001436|addq.l|#$1, a5
001438|moveq|#$1, d0
00143A|move.w|d0, -$2(a6)
00143E|bra.b|$1448
001440|move.w|$4d66.l, -$2(a6)
001448|tst.w|-$2(a6)
00144C|bne.b|$145e
00144E|move.l|a5, -(a7)
001450|move.l|#$49fe, -(a7)
001456|jsr|$2254.l
00145C|addq.w|#$8, a7
00145E|move.l|#$4bac, -(a7)
001464|jsr|$2c28.l
00146A|addq.w|#$4, a7
00146C|move.l|a5, -(a7)
00146E|jsr|$21b2.l
001474|addq.w|#$4, a7
001476|move.w|d0, -$6(a6)
00147A|tst.w|-$6(a6)
00147E|beq.b|$14b6
001480|tst.w|-$4(a6)
001484|bne.b|$14b6
001486|tst.w|-$2(a6)
00148A|beq.b|$14a4
00148C|move.w|-$6(a6), -(a7)
001490|move.l|a5, -(a7)
001492|move.l|#$4a02, -(a7)
001498|jsr|$110.l
00149E|lea.l|$a(a7), a7
0014A2|bra.b|$14b6
0014A4|move.w|-$6(a6), -(a7)
0014A8|move.l|#$4a1b, -(a7)
0014AE|jsr|$110.l
0014B4|addq.w|#$6, a7
0014B6|lea.l|$1(a4), a5
0014BA|move.l|a4, d0
0014BC|beq.b|$14c4
0014BE|tst.b|(a5)
0014C0|bne.w|$1402
0014C4|movem.l|-$e(a6), a4-a5
0014CA|unlk|a6
0014CC|rts|
0014CE|link.w|a6, #$ffe0
0014D2|movem.l|a4-a5, (a7)
0014D6|tst.w|$4d72.l
0014DC|beq.b|$14fa
0014DE|move.l|$c(a6), -(a7)
0014E2|movea.l|$8(a6), a0
0014E6|move.l|$8(a0), -(a7)
0014EA|move.l|#$4a32, -(a7)
0014F0|jsr|$2254.l
0014F6|lea.l|$c(a7), a7
0014FA|moveq|#$2e, d0
0014FC|move.w|d0, -(a7)
0014FE|movea.l|$8(a6), a0
001502|move.l|$8(a0), -(a7)
001506|jsr|$20ec.l
00150C|addq.w|#$6, a7
00150E|move.l|d0, -$10(a6)
001512|beq.w|$1750
001516|movea.l|$8(a6), a0
00151A|move.l|-$10(a6), d0
00151E|cmp.l|$8(a0), d0
001522|beq.w|$1750
001526|jsr|$5d2.l
00152C|movea.l|$8(a6), a0
001530|move.l|$8(a0), d0
001534|movea.l|d0, a5
001536|cmpa.l|-$10(a6), a5
00153A|bcc.b|$154e
00153C|move.b|(a5), d0
00153E|ext.w|d0
001540|move.w|d0, -(a7)
001542|jsr|$5f0.l
001548|addq.w|#$2, a7
00154A|addq.l|#$1, a5
00154C|bra.b|$1536
00154E|jsr|$652.l
001554|move.l|$55b4.l, -$4(a6)
00155C|movea.l|$5626.l, a0
001562|move.l|$c(a0), d0
001566|movea.l|d0, a4
001568|move.l|a4, d0
00156A|beq.b|$1588
00156C|movea.l|$8(a4), a0
001570|move.l|$8(a0), -(a7)
001574|move.l|-$10(a6), -(a7)
001578|jsr|$2120.l
00157E|addq.w|#$8, a7
001580|tst.w|d0
001582|beq.b|$1588
001584|movea.l|(a4), a4
001586|bra.b|$1568
001588|move.l|a4, d0
00158A|beq.w|$1744
00158E|movea.l|(a4), a4
001590|move.l|a4, d0
001592|beq.w|$1744
001596|jsr|$5d2.l
00159C|movea.l|$8(a6), a0
0015A0|move.l|$8(a0), d0
0015A4|movea.l|d0, a5
0015A6|cmpa.l|-$10(a6), a5
0015AA|beq.b|$15be
0015AC|move.b|(a5), d0
0015AE|ext.w|d0
0015B0|move.w|d0, -(a7)
0015B2|jsr|$5f0.l
0015B8|addq.w|#$2, a7
0015BA|addq.l|#$1, a5
0015BC|bra.b|$15a6
0015BE|movea.l|$8(a4), a0
0015C2|move.l|$8(a0), d0
0015C6|movea.l|d0, a5
0015C8|tst.b|(a5)
0015CA|beq.b|$15de
0015CC|move.b|(a5), d0
0015CE|ext.w|d0
0015D0|move.w|d0, -(a7)
0015D2|jsr|$5f0.l
0015D8|addq.w|#$2, a7
0015DA|addq.l|#$1, a5
0015DC|bra.b|$15c8
0015DE|jsr|$652.l
0015E4|move.l|$55b4.l, -$8(a6)
0015EC|clr.l|-$18(a6)
0015F0|move.l|-$8(a6), -(a7)
0015F4|jsr|$c54.l
0015FA|addq.w|#$4, a7
0015FC|tst.w|d0
0015FE|bne.b|$161c
001600|movea.l|$8(a6), a0
001604|move.l|$c(a0), -(a7)
001608|move.l|-$8(a6), -(a7)
00160C|jsr|$cb4.l
001612|addq.w|#$8, a7
001614|move.l|d0, -$18(a6)
001618|beq.w|$1734
00161C|jsr|$5d2.l
001622|movea.l|$8(a4), a0
001626|move.l|$8(a0), d0
00162A|movea.l|d0, a5
00162C|tst.b|(a5)
00162E|beq.b|$1642
001630|move.b|(a5), d0
001632|ext.w|d0
001634|move.w|d0, -(a7)
001636|jsr|$5f0.l
00163C|addq.w|#$2, a7
00163E|addq.l|#$1, a5
001640|bra.b|$162c
001642|movea.l|-$10(a6), a5
001646|tst.b|(a5)
001648|beq.b|$165c
00164A|move.b|(a5), d0
00164C|ext.w|d0
00164E|move.w|d0, -(a7)
001650|jsr|$5f0.l
001656|addq.w|#$2, a7
001658|addq.l|#$1, a5
00165A|bra.b|$1646
00165C|jsr|$652.l
001662|move.l|$55b4.l, -$c(a6)
00166A|move.l|-$c(a6), -(a7)
00166E|jsr|$c78.l
001674|addq.w|#$4, a7
001676|move.l|d0, -$14(a6)
00167A|beq.w|$1728
00167E|tst.l|-$18(a6)
001682|bne.b|$1696
001684|move.l|-$8(a6), -(a7)
001688|jsr|$c78.l
00168E|addq.w|#$4, a7
001690|move.l|d0, -$18(a6)
001694|beq.b|$16b0
001696|move.l|-$8(a6), -(a7)
00169A|jsr|$1e9c.l
0016A0|addq.w|#$4, a7
0016A2|movea.l|-$18(a6), a0
0016A6|move.l|$8(a0), d0
0016AA|move.l|d0, -$8(a6)
0016AE|bra.b|$16c0
0016B0|move.l|-$8(a6), -(a7)
0016B4|jsr|$d0a.l
0016BA|addq.w|#$4, a7
0016BC|move.l|d0, -$18(a6)
0016C0|move.l|-$18(a6), -(a7)
0016C4|jsr|$1028.l
0016CA|addq.w|#$4, a7
0016CC|tst.w|$10(a6)
0016D0|bne.b|$16e4
0016D2|movea.l|$8(a6), a1
0016D6|movea.l|-$18(a6), a0
0016DA|move.l|$12(a0), d0
0016DE|cmp.l|$12(a1), d0
0016E2|ble.b|$170e
0016E4|move.l|-$4(a6), -(a7)
0016E8|move.l|-$8(a6), -(a7)
0016EC|move.l|$c(a6), -(a7)
0016F0|movea.l|$8(a6), a0
0016F4|move.l|$8(a0), -(a7)
0016F8|movea.l|-$14(a6), a0
0016FC|move.l|$4(a0), -(a7)
001700|move.l|$8(a6), -(a7)
001704|jsr|$131c.l
00170A|lea.l|$18(a7), a7
00170E|move.l|-$4(a6), -(a7)
001712|jsr|$1e9c.l
001718|addq.w|#$4, a7
00171A|move.l|-$c(a6), -(a7)
00171E|jsr|$1e9c.l
001724|addq.w|#$4, a7
001726|bra.b|$1766
001728|move.l|-$c(a6), -(a7)
00172C|jsr|$1e9c.l
001732|addq.w|#$4, a7
001734|move.l|-$8(a6), -(a7)
001738|jsr|$1e9c.l
00173E|addq.w|#$4, a7
001740|bra.w|$158e
001744|move.l|-$4(a6), -(a7)
001748|jsr|$1e9c.l
00174E|addq.w|#$4, a7
001750|tst.w|$10(a6)
001754|beq.b|$1766
001756|move.l|$c(a6), -(a7)
00175A|move.l|$8(a6), -(a7)
00175E|jsr|$1770.l
001764|addq.w|#$8, a7
001766|movem.l|-$20(a6), a4-a5
00176C|unlk|a6
00176E|rts|
001770|link.w|a6, #$0
001774|tst.l|$562a.l
00177A|bne.b|$1792
00177C|movea.l|$8(a6), a0
001780|move.l|$8(a0), -(a7)
001784|move.l|#$4a44, -(a7)
00178A|jsr|$110.l
001790|addq.w|#$8, a7
001792|move.l|#$4a5f, -(a7)
001798|move.l|#$4a5e, -(a7)
00179E|move.l|$c(a6), -(a7)
0017A2|movea.l|$8(a6), a0
0017A6|move.l|$8(a0), -(a7)
0017AA|movea.l|$562a.l, a0
0017B0|move.l|$4(a0), -(a7)
0017B4|move.l|$8(a6), -(a7)
0017B8|jsr|$131c.l
0017BE|lea.l|$18(a7), a7
0017C2|unlk|a6
0017C4|rts|
0017C6|link.w|a6, #$ffe4
0017CA|movem.l|d7/a4-a5, (a7)
0017CE|clr.l|-$4(a6)
0017D2|move.l|#$4d7a, -(a7)
0017D8|jsr|$38c0.l
0017DE|addq.w|#$4, a7
0017E0|addq.l|#$4, $a(a6)
0017E4|subq.w|#$1, $8(a6)
0017E8|tst.w|$8(a6)
0017EC|ble.w|$18b2
0017F0|movea.l|$a(a6), a1
0017F4|movea.l|(a1), a0
0017F6|cmpi.b|#$2d, (a0)
0017FA|bne.w|$18b2
0017FE|subq.w|#$1, $8(a6)
001802|movea.l|$a(a6), a0
001806|addq.l|#$4, $a(a6)
00180A|move.l|(a0), d0
00180C|movea.l|d0, a5
00180E|addq.l|#$1, a5
001810|movea.l|a5, a0
001812|tst.b|(a0)
001814|beq.b|$17e8
001816|move.b|(a5), d0
001818|ext.w|d0
00181A|subi.w|#$64, d0
00181E|cmpi.w|#$10, d0
001822|bhi.w|$18a8
001826|lsl.w|#$2, d0
001828|movea.w|d0, a0
00182A|adda.l|#$45e0, a0
001830|movea.l|(a0), a0
001832|jmp|(a0)
001834|bra.b|$180e
001836|addq.w|#$1, $4d64.l
00183C|bra.b|$180e
00183E|addq.w|#$1, $4d66.l
001844|bra.b|$180e
001846|addq.w|#$1, $4d68.l
00184C|bra.b|$180e
00184E|addq.w|#$1, $4d6a.l
001854|bra.b|$180e
001856|addq.w|#$1, $4d6c.l
00185C|bra.b|$180e
00185E|addq.w|#$1, $4d6e.l
001864|bra.b|$180e
001866|addq.w|#$1, $4d70.l
00186C|bra.b|$180e
00186E|addq.w|#$1, $4d72.l
001874|bra.b|$180e
001876|addq.w|#$1, $4d74.l
00187C|bra.b|$180e
00187E|subq.w|#$1, $8(a6)
001882|bge.b|$188a
001884|jsr|$1c38.l
00188A|move.l|-$4(a6), -(a7)
00188E|movea.l|$a(a6), a0
001892|addq.l|#$4, $a(a6)
001896|move.l|(a0), -(a7)
001898|jsr|$6a4.l
00189E|addq.w|#$8, a7
0018A0|move.l|d0, -$4(a6)
0018A4|bra.w|$180e
0018A8|jsr|$1c38.l
0018AE|bra.w|$180e
0018B2|tst.w|$8(a6)
0018B6|ble.b|$1912
0018B8|moveq|#$3d, d0
0018BA|move.w|d0, -(a7)
0018BC|movea.l|$a(a6), a0
0018C0|move.l|(a0), -(a7)
0018C2|jsr|$1cb4.l
0018C8|addq.w|#$6, a7
0018CA|movea.l|d0, a4
0018CC|move.l|a4, d0
0018CE|beq.b|$1912
0018D0|movea.l|$a(a6), a0
0018D4|move.l|(a0), d0
0018D6|movea.l|d0, a5
0018D8|cmpi.b|#$20, (a5)
0018DC|beq.b|$18ee
0018DE|cmpi.b|#$9, (a5)
0018E2|beq.b|$18ee
0018E4|cmpi.b|#$3d, (a5)
0018E8|beq.b|$18ee
0018EA|addq.l|#$1, a5
0018EC|bra.b|$18d8
0018EE|clr.b|(a5)
0018F0|moveq|#$1, d0
0018F2|move.w|d0, -(a7)
0018F4|pea.l|$1(a4)
0018F8|movea.l|$a(a6), a0
0018FC|addq.l|#$4, $a(a6)
001900|move.l|(a0), -(a7)
001902|jsr|$2ae.l
001908|lea.l|$a(a7), a7
00190C|subq.w|#$1, $8(a6)
001910|bra.b|$18b2
001912|movea.l|$e(a6), a0
001916|tst.l|(a0)
001918|beq.w|$19c6
00191C|moveq|#$3d, d0
00191E|move.w|d0, -(a7)
001920|movea.l|$e(a6), a0
001924|move.l|(a0), -(a7)
001926|jsr|$1cb4.l
00192C|addq.w|#$6, a7
00192E|movea.l|d0, a4
001930|move.l|a4, d0
001932|beq.w|$19be
001936|moveq|#$24, d0
001938|move.w|d0, -(a7)
00193A|move.l|a4, -(a7)
00193C|jsr|$1cb4.l
001942|addq.w|#$6, a7
001944|tst.l|d0
001946|bne.b|$19be
001948|movea.l|$e(a6), a0
00194C|move.l|(a0), d0
00194E|movea.l|d0, a5
001950|move.b|(a5), d0
001952|ext.w|d0
001954|move.w|d0, d7
001956|cmpi.w|#$20, d0
00195A|beq.b|$196c
00195C|cmpi.w|#$9, d7
001960|beq.b|$196c
001962|cmpi.w|#$3d, d7
001966|beq.b|$196c
001968|addq.l|#$1, a5
00196A|bra.b|$1950
00196C|clr.b|(a5)
00196E|tst.w|$4d74.l
001974|beq.b|$1980
001976|moveq|#$1, d0
001978|move.w|d0, -(a7)
00197A|pea.l|$1(a4)
00197E|bra.b|$19ac
001980|jsr|$5d2.l
001986|addq.l|#$1, a4
001988|movea.l|a4, a0
00198A|tst.b|(a0)
00198C|beq.b|$199e
00198E|move.b|(a4), d0
001990|ext.w|d0
001992|move.w|d0, -(a7)
001994|jsr|$5f0.l
00199A|addq.w|#$2, a7
00199C|bra.b|$1986
00199E|jsr|$652.l
0019A4|clr.w|-(a7)
0019A6|move.l|$55b4.l, -(a7)
0019AC|movea.l|$e(a6), a0
0019B0|move.l|(a0), -(a7)
0019B2|jsr|$2ae.l
0019B8|lea.l|$a(a7), a7
0019BC|move.b|d7, (a5)
0019BE|addq.l|#$4, $e(a6)
0019C2|bra.w|$1912
0019C6|move.l|#$4a60, -(a7)
0019CC|jsr|$d0a.l
0019D2|addq.w|#$4, a7
0019D4|move.l|d0, $5626.l
0019DA|tst.w|$4d68.l
0019E0|bne.b|$19f0
0019E2|move.l|#$4a6a, -(a7)
0019E8|jsr|$a42.l
0019EE|addq.w|#$4, a7
0019F0|clr.l|$476e.l
0019F6|tst.l|-$4(a6)
0019FA|bne.b|$1a16
0019FC|clr.l|-(a7)
0019FE|move.l|#$4a7b, -(a7)
001A04|move.l|#$4a72, -(a7)
001A0A|jsr|$a98.l
001A10|lea.l|$c(a7), a7
001A14|bra.b|$1a5e
001A16|move.l|#$4b92, $4d76.l
001A20|move.l|#$4a84, -(a7)
001A26|movea.l|-$4(a6), a0
001A2A|move.l|$4(a0), -(a7)
001A2E|jsr|$2120.l
001A34|addq.w|#$8, a7
001A36|tst.w|d0
001A38|bne.b|$1a3e
001A3A|clr.l|-(a7)
001A3C|bra.b|$1a46
001A3E|movea.l|-$4(a6), a0
001A42|move.l|$4(a0), -(a7)
001A46|jsr|$714.l
001A4C|addq.w|#$4, a7
001A4E|movea.l|-$4(a6), a0
001A52|move.l|(a0), d0
001A54|move.l|d0, -$4(a6)
001A58|tst.l|-$4(a6)
001A5C|bne.b|$1a20
001A5E|tst.w|$4d68.l
001A64|bne.b|$1a74
001A66|move.l|#$4a86, -(a7)
001A6C|jsr|$a42.l
001A72|addq.w|#$4, a7
001A74|move.l|#$4a8f, -(a7)
001A7A|jsr|$c78.l
001A80|addq.w|#$4, a7
001A82|tst.l|d0
001A84|beq.b|$1a8c
001A86|addq.w|#$1, $4d64.l
001A8C|move.l|#$4a97, -(a7)
001A92|jsr|$c78.l
001A98|addq.w|#$4, a7
001A9A|tst.l|d0
001A9C|beq.b|$1aa4
001A9E|addq.w|#$1, $4d66.l
001AA4|move.l|#$4a9f, -(a7)
001AAA|jsr|$c78.l
001AB0|addq.w|#$4, a7
001AB2|move.l|d0, $562a.l
001AB8|tst.w|$4d70.l
001ABE|beq.w|$1be2
001AC2|tst.l|$5622.l
001AC8|beq.b|$1b12
001ACA|move.l|#$4aa8, -(a7)
001AD0|jsr|$2254.l
001AD6|addq.w|#$4, a7
001AD8|move.l|$5622.l, -$10(a6)
001AE0|tst.l|-$10(a6)
001AE4|beq.b|$1b12
001AE6|movea.l|-$10(a6), a0
001AEA|move.l|$4(a0), -(a7)
001AEE|movea.l|-$10(a6), a0
001AF2|move.l|$8(a0), -(a7)
001AF6|move.l|#$4ab1, -(a7)
001AFC|jsr|$2254.l
001B02|lea.l|$c(a7), a7
001B06|movea.l|-$10(a6), a0
001B0A|move.l|(a0), d0
001B0C|move.l|d0, -$10(a6)
001B10|bra.b|$1ae0
001B12|move.l|#$4ab8, -(a7)
001B18|jsr|$2254.l
001B1E|addq.w|#$4, a7
001B20|move.l|$4772.l, -$8(a6)
001B28|tst.l|-$8(a6)
001B2C|beq.w|$1be2
001B30|movea.l|-$8(a6), a0
001B34|tst.w|$10(a0)
001B38|beq.w|$1bd4
001B3C|movea.l|-$8(a6), a0
001B40|move.l|$8(a0), -(a7)
001B44|move.l|#$4ac0, -(a7)
001B4A|jsr|$2254.l
001B50|addq.w|#$8, a7
001B52|movea.l|-$8(a6), a0
001B56|move.w|$10(a0), d0
001B5A|cmpi.w|#$2, d0
001B5E|bne.b|$1b72
001B60|move.l|#$4bac, -(a7)
001B66|moveq|#$3a, d0
001B68|move.w|d0, -(a7)
001B6A|jsr|$2754.l
001B70|addq.w|#$6, a7
001B72|movea.l|-$8(a6), a0
001B76|move.l|$c(a0), d0
001B7A|move.l|d0, -$c(a6)
001B7E|tst.l|-$c(a6)
001B82|beq.b|$1ba6
001B84|movea.l|-$c(a6), a1
001B88|movea.l|$8(a1), a0
001B8C|move.l|$8(a0), -(a7)
001B90|move.l|#$4ac4, -(a7)
001B96|jsr|$2254.l
001B9C|addq.w|#$8, a7
001B9E|movea.l|-$c(a6), a0
001BA2|move.l|(a0), d0
001BA4|bra.b|$1b7a
001BA6|move.l|#$4ac8, -(a7)
001BAC|jsr|$2254.l
001BB2|addq.w|#$4, a7
001BB4|movea.l|-$8(a6), a0
001BB8|tst.l|$4(a0)
001BBC|beq.b|$1bd4
001BBE|movea.l|-$8(a6), a0
001BC2|move.l|$4(a0), -(a7)
001BC6|move.l|#$4aca, -(a7)
001BCC|jsr|$2254.l
001BD2|addq.w|#$8, a7
001BD4|movea.l|-$8(a6), a0
001BD8|move.l|(a0), d0
001BDA|move.l|d0, -$8(a6)
001BDE|bra.w|$1b28
001BE2|tst.w|$8(a6)
001BE6|ble.b|$1c0c
001BE8|movea.l|$a(a6), a0
001BEC|addq.l|#$4, $a(a6)
001BF0|move.l|(a0), -(a7)
001BF2|jsr|$d0a.l
001BF8|addq.w|#$4, a7
001BFA|move.l|d0, -(a7)
001BFC|jsr|$1028.l
001C02|addq.w|#$4, a7
001C04|subq.w|#$1, $8(a6)
001C08|bgt.b|$1be8
001C0A|bra.b|$1c24
001C0C|move.l|$476e.l, -(a7)
001C12|jsr|$d0a.l
001C18|addq.w|#$4, a7
001C1A|move.l|d0, -(a7)
001C1C|jsr|$1028.l
001C22|addq.w|#$4, a7
001C24|clr.w|-(a7)
001C26|jsr|$2fc4.l
001C2C|addq.w|#$2, a7
001C2E|movem.l|-$1c(a6), d7/a4-a5
001C34|unlk|a6
001C36|rts|
001C38|link.w|a6, #$0
001C3C|move.l|#$46f2, -(a7)
001C42|move.l|#$4acf, -(a7)
001C48|move.l|#$4bc6, -(a7)
001C4E|jsr|$226e.l
001C54|lea.l|$c(a7), a7
001C58|moveq|#$1, d0
001C5A|move.w|d0, -(a7)
001C5C|jsr|$2fc4.l
001C62|addq.w|#$2, a7
001C64|unlk|a6
001C66|rts|
001C68|link.w|a6, #$fff4
001C6C|movem.l|a3-a5, (a7)
001C70|movea.l|$46b0.l, a3
001C76|move.l|a3, d0
001C78|beq.b|$1ca8
001C7A|movea.l|(a3)+, a5
001C7C|move.l|a5, d0
001C7E|beq.b|$1ca8
001C80|movea.l|$8(a6), a4
001C84|move.b|(a5)+, d1
001C86|ext.w|d1
001C88|move.b|(a4), d0
001C8A|ext.w|d0
001C8C|cmp.w|d1, d0
001C8E|bne.b|$1c98
001C90|tst.b|(a4)
001C92|beq.b|$1c98
001C94|addq.l|#$1, a4
001C96|bra.b|$1c84
001C98|tst.b|(a4)
001C9A|bne.b|$1c7a
001C9C|cmpi.b|#$3d, -$1(a5)
001CA2|bne.b|$1c7a
001CA4|move.l|a5, d0
001CA6|bra.b|$1caa
001CA8|clr.l|d0
001CAA|movem.l|-$c(a6), a3-a5
001CB0|unlk|a6
001CB2|rts|
001CB4|link.w|a6, #$fff8
001CB8|movem.l|d7/a5, (a7)
001CBC|movea.l|$8(a6), a5
001CC0|move.w|$c(a6), d7
001CC4|clr.w|d1
001CC6|move.b|(a5), d1
001CC8|move.w|d7, d0
001CCA|cmp.w|d1, d0
001CCC|bne.b|$1cd2
001CCE|move.l|a5, d0
001CD0|bra.b|$1cd8
001CD2|tst.b|(a5)+
001CD4|bne.b|$1cc4
001CD6|clr.l|d0
001CD8|movem.l|-$8(a6), d7/a5
001CDE|unlk|a6
001CE0|rts|
001CE2|link.w|a6, #$fff0
001CE6|movem.l|d7/a3-a5, (a7)
001CEA|move.l|$8(a6), d7
001CEE|addq.l|#$8, d7
001CF0|cmpi.l|#$ffffe0, d7
001CF6|bhi.w|$1d7e
001CFA|cmpi.l|#$800, d7
001D00|bcc.b|$1d08
001D02|move.l|#$800, d7
001D08|move.l|d7, -(a7)
001D0A|jsr|$341a.l
001D10|addq.w|#$4, a7
001D12|movea.l|d0, a5
001D14|cmpi.l|#$ffffffff, d0
001D1A|beq.b|$1d7e
001D1C|tst.l|$4af6.l
001D22|bne.b|$1d36
001D24|movea.l|a5, a3
001D26|move.l|a3, d0
001D28|move.l|d0, $4ad8.l
001D2E|move.l|d0, $4ad4.l
001D34|bra.b|$1d5e
001D36|move.l|$4af6.l, d0
001D3C|cmp.l|a5, d0
001D3E|bne.b|$1d4a
001D40|subq.l|#$8, a5
001D42|addq.l|#$8, d7
001D44|movea.l|$4(a5), a3
001D48|bra.b|$1d5e
001D4A|movea.l|$4af6.l, a4
001D50|subq.l|#$8, a4
001D52|movea.l|a4, a0
001D54|move.l|$4(a0), d0
001D58|movea.l|d0, a3
001D5A|move.l|a5, $4(a4)
001D5E|move.l|d7, d0
001D60|subq.l|#$8, d0
001D62|ori.w|#$1, d0
001D66|move.l|d0, (a5)
001D68|move.l|d7, d0
001D6A|add.l|a5, d0
001D6C|move.l|d0, $4af6.l
001D72|movea.l|d0, a4
001D74|subq.l|#$8, a4
001D76|movea.l|a4, a0
001D78|clr.l|(a0)
001D7A|move.l|a3, $4(a4)
001D7E|movem.l|-$10(a6), d7/a3-a5
001D84|unlk|a6
001D86|rts|
001D88|link.w|a6, #$fff0
001D8C|movem.l|d6-d7/a4-a5, (a7)
001D90|clr.l|d7
001D92|move.l|$8(a6), d0
001D96|addq.l|#$6, d0
001D98|subq.l|#$1, d0
001D9A|andi.w|#$fffe, d0
001D9E|move.l|d0, d6
001DA0|cmp.l|$8(a6), d6
001DA4|bcc.b|$1dac
001DA6|clr.l|d0
001DA8|bra.w|$1e7a
001DAC|suba.l|a4, a4
001DAE|movea.l|$4ad4.l, a5
001DB4|move.l|a5, d0
001DB6|beq.b|$1e34
001DB8|move.l|(a5), d0
001DBA|move.l|d0, d7
001DBC|andi.l|#$1, d0
001DC2|beq.b|$1e16
001DC4|move.l|a4, d0
001DC6|beq.b|$1dd6
001DC8|move.l|d7, d0
001DCA|andi.w|#$fffe, d0
001DCE|add.l|d0, (a4)
001DD0|move.l|(a4), d0
001DD2|move.l|d0, d7
001DD4|movea.l|a4, a5
001DD6|movea.l|a5, a4
001DD8|cmp.l|d7, d6
001DDA|bcc.b|$1e18
001DDC|sub.l|d6, d7
001DDE|move.l|d7, d0
001DE0|cmpi.l|#$4, d0
001DE6|bcc.b|$1df2
001DE8|move.l|(a5), d0
001DEA|andi.w|#$fffe, d0
001DEE|move.l|d0, (a5)
001DF0|bra.b|$1e06
001DF2|move.l|d6, (a5)
001DF4|move.l|d6, d0
001DF6|add.l|a5, d0
001DF8|move.l|d0, $4ad4.l
001DFE|movea.l|$4ad4.l, a0
001E04|move.l|d7, (a0)
001E06|move.l|a5, d0
001E08|move.l|d0, -(a7)
001E0A|move.w|#$4, d0
001E0E|ext.l|d0
001E10|add.l|d0, (a7)
001E12|move.l|(a7)+, d0
001E14|bra.b|$1e7a
001E16|suba.l|a4, a4
001E18|tst.l|d7
001E1A|beq.b|$1e28
001E1C|move.l|d7, d0
001E1E|andi.w|#$fffe, d0
001E22|add.l|a5, d0
001E24|movea.l|d0, a5
001E26|bra.b|$1e2c
001E28|movea.l|$4(a5), a5
001E2C|cmpa.l|$4ad4.l, a5
001E32|bne.b|$1db8
001E34|move.l|a4, d0
001E36|beq.b|$1e3e
001E38|move.l|a4, $4ad4.l
001E3E|addq.w|#$1, $4adc.l
001E44|move.w|$4adc.l, d0
001E4A|cmpi.w|#$2, d0
001E4E|bcs.b|$1e5a
001E50|subq.w|#$1, $4adc.l
001E56|bra.w|$1da6
001E5A|move.l|d6, -(a7)
001E5C|jsr|$1ce2.l
001E62|addq.w|#$4, a7
001E64|move.l|$8(a6), -(a7)
001E68|jsr|$1d88.l
001E6E|addq.w|#$4, a7
001E70|movea.l|d0, a5
001E72|subq.w|#$1, $4adc.l
001E78|move.l|a5, d0
001E7A|movem.l|-$10(a6), d6-d7/a4-a5
001E80|unlk|a6
001E82|rts|
001E84|link.w|a6, #$0
001E88|clr.l|d0
001E8A|move.w|$8(a6), d0
001E8E|move.l|d0, -(a7)
001E90|jsr|$1d88.l
001E96|addq.w|#$4, a7
001E98|unlk|a6
001E9A|rts|
001E9C|link.w|a6, #$fff8
001EA0|movem.l|d7/a5, (a7)
001EA4|move.l|$8(a6), d0
001EA8|move.l|d0, -(a7)
001EAA|move.w|#$4, d0
001EAE|ext.l|d0
001EB0|sub.l|d0, (a7)
001EB2|move.l|(a7)+, d0
001EB4|movea.l|d0, a5
001EB6|tst.l|(a5)
001EB8|bne.b|$1ef2
001EBA|clr.w|d7
001EBC|movea.w|d7, a0
001EBE|adda.l|#$4ade, a0
001EC4|tst.b|(a0)
001EC6|beq.b|$1eec
001EC8|move.w|d7, d0
001ECA|addq.w|#$1, d7
001ECC|movea.w|d0, a0
001ECE|adda.l|#$4ade, a0
001ED4|move.b|(a0), d0
001ED6|ext.w|d0
001ED8|move.w|d0, -(a7)
001EDA|moveq|#$2, d0
001EDC|move.w|d0, -(a7)
001EDE|moveq|#$3, d0
001EE0|move.w|d0, -(a7)
001EE2|jsr|$3ba4.l
001EE8|addq.w|#$6, a7
001EEA|bra.b|$1ebc
001EEC|jsr|$301a.l
001EF2|ori.l|#$1, (a5)
001EF8|movem.l|-$8(a6), d7/a5
001EFE|unlk|a6
001F00|rts|
001F02|link.w|a6, #$ffec
001F06|movem.l|d6-d7/a3-a5, (a7)
001F0A|movea.l|$8(a6), a5
001F0E|move.l|a5, d0
001F10|beq.w|$1f9a
001F14|movea.l|#$565c, a4
001F1A|move.b|(a5)+, d0
001F1C|ext.w|d0
001F1E|move.w|d0, d7
001F20|beq.b|$1f34
001F22|cmpi.w|#$2c, d7
001F26|beq.b|$1f34
001F28|cmpa.l|#$56dc, a4
001F2E|bcc.b|$1f1a
001F30|move.b|d7, (a4)+
001F32|bra.b|$1f1a
001F34|cmpa.l|#$565c, a4
001F3A|bls.b|$1f50
001F3C|cmpi.b|#$5c, -$1(a4)
001F42|beq.b|$1f50
001F44|cmpa.l|#$56dc, a4
001F4A|bcc.b|$1f50
001F4C|moveq|#$5c, d0
001F4E|move.b|d0, (a4)+
001F50|movea.l|$c(a6), a3
001F54|move.l|a3, d0
001F56|beq.b|$1f9a
001F58|move.b|(a3)+, d0
001F5A|ext.w|d0
001F5C|move.w|d0, d6
001F5E|beq.b|$1f6c
001F60|cmpa.l|#$56dc, a4
001F66|bcc.b|$1f58
001F68|move.b|d6, (a4)+
001F6A|bra.b|$1f58
001F6C|cmpa.l|#$56dc, a4
001F72|bcc.b|$1f94
001F74|clr.b|(a4)
001F76|move.w|$10(a6), -(a7)
001F7A|move.l|#$565c, -(a7)
001F80|jsr|$3032.l
001F86|addq.w|#$6, a7
001F88|tst.w|d0
001F8A|blt.b|$1f94
001F8C|move.l|#$565c, d0
001F92|bra.b|$1f9c
001F94|tst.w|d7
001F96|bne.w|$1f14
001F9A|clr.l|d0
001F9C|movem.l|-$14(a6), d6-d7/a3-a5
001FA2|unlk|a6
001FA4|rts|
001FA6|link.w|a6, #$fff4
001FAA|movem.l|d7/a4-a5, (a7)
001FAE|movea.l|$8(a6), a5
001FB2|movea.l|$c(a6), a4
001FB6|move.l|$10(a6), d7
001FBA|tst.l|d7
001FBC|beq.b|$1fc4
001FBE|move.w|(a5)+, (a4)+
001FC0|subq.l|#$1, d7
001FC2|bra.b|$1fba
001FC4|movem.l|-$c(a6), d7/a4-a5
001FCA|unlk|a6
001FCC|rts|
001FCE|link.w|a6, #$ffe8
001FD2|movem.l|d5-d7/a3-a5, (a7)
001FD6|movea.l|$8(a6), a5
001FDA|move.l|$c(a6), d0
001FDE|addq.l|#$6, d0
001FE0|subq.l|#$1, d0
001FE2|andi.w|#$fffe, d0
001FE6|move.l|d0, d6
001FE8|cmp.l|$c(a6), d6
001FEC|bcc.b|$1ff4
001FEE|clr.l|d0
001FF0|bra.w|$20c6
001FF4|move.l|a5, d0
001FF6|move.l|d0, -(a7)
001FF8|move.w|#$4, d0
001FFC|ext.l|d0
001FFE|sub.l|d0, (a7)
002000|move.l|(a7)+, d0
002002|movea.l|d0, a4
002004|movea.l|a4, a0
002006|move.l|(a0), d0
002008|andi.w|#$fffe, d0
00200C|move.l|d0, d7
00200E|move.l|d7, (a4)
002010|cmp.l|d7, d6
002012|bhi.b|$2036
002014|sub.l|d6, d7
002016|move.l|d7, d0
002018|cmpi.l|#$4, d0
00201E|bls.b|$2030
002020|move.l|d6, (a4)
002022|move.l|d6, d0
002024|add.l|a4, d0
002026|movea.l|d0, a4
002028|move.l|d7, d0
00202A|ori.w|#$1, d0
00202E|move.l|d0, (a4)
002030|move.l|a5, d0
002032|bra.w|$20c6
002036|move.l|d7, d0
002038|add.l|a4, d0
00203A|movea.l|d0, a3
00203C|move.l|(a3), d0
00203E|move.l|d0, d5
002040|andi.l|#$1, d0
002046|beq.b|$2090
002048|add.l|d7, d5
00204A|move.l|d5, d1
00204C|move.l|d6, d0
00204E|cmp.l|d1, d0
002050|bcc.b|$2090
002052|move.l|d5, d0
002054|sub.l|d6, d0
002056|cmpi.l|#$4, d0
00205C|bls.b|$206e
00205E|move.l|d6, (a4)
002060|move.l|d6, d0
002062|add.l|a4, d0
002064|movea.l|d0, a4
002066|move.l|d5, d0
002068|sub.l|d6, d0
00206A|move.l|d0, (a4)
00206C|bra.b|$2080
00206E|move.l|d5, d0
002070|andi.w|#$fffe, d0
002074|move.l|d0, (a4)
002076|move.l|d5, d0
002078|andi.w|#$fffe, d0
00207C|add.l|a4, d0
00207E|movea.l|d0, a4
002080|cmpa.l|$4ad4.l, a3
002086|bne.b|$2030
002088|move.l|a4, $4ad4.l
00208E|bra.b|$2030
002090|move.l|$c(a6), -(a7)
002094|jsr|$1d88.l
00209A|addq.w|#$4, a7
00209C|movea.l|d0, a4
00209E|move.l|a4, d0
0020A0|beq.w|$1fee
0020A4|move.l|d7, d0
0020A6|lsr.l|#$1, d0
0020A8|subq.l|#$1, d0
0020AA|move.l|d0, -(a7)
0020AC|move.l|a4, -(a7)
0020AE|move.l|a5, -(a7)
0020B0|jsr|$1fa6.l
0020B6|lea.l|$c(a7), a7
0020BA|move.l|a5, -(a7)
0020BC|jsr|$1e9c.l
0020C2|addq.w|#$4, a7
0020C4|move.l|a4, d0
0020C6|movem.l|-$18(a6), d5-d7/a3-a5
0020CC|unlk|a6
0020CE|rts|
0020D0|link.w|a6, #$0
0020D4|move.w|$c(a6), d0
0020D8|ext.l|d0
0020DA|move.l|d0, -(a7)
0020DC|move.l|$8(a6), -(a7)
0020E0|jsr|$1fce.l
0020E6|addq.w|#$8, a7
0020E8|unlk|a6
0020EA|rts|
0020EC|link.w|a6, #$fff4
0020F0|movem.l|d7/a4-a5, (a7)
0020F4|movea.l|$8(a6), a5
0020F8|move.w|$c(a6), d7
0020FC|movea.l|a5, a4
0020FE|tst.b|(a5)+
002100|bne.b|$20fe
002102|cmpa.l|a4, a5
002104|bls.b|$2114
002106|clr.w|d1
002108|move.b|-(a5), d1
00210A|move.w|d7, d0
00210C|cmp.w|d1, d0
00210E|bne.b|$2102
002110|move.l|a5, d0
002112|bra.b|$2116
002114|clr.l|d0
002116|movem.l|-$c(a6), d7/a4-a5
00211C|unlk|a6
00211E|rts|
002120|link.w|a6, #$fff8
002124|movem.l|a4-a5, (a7)
002128|movea.l|$8(a6), a5
00212C|movea.l|$c(a6), a4
002130|clr.w|d1
002132|move.b|(a4)+, d1
002134|clr.w|d0
002136|move.b|(a5), d0
002138|cmp.w|d1, d0
00213A|bne.b|$2144
00213C|tst.b|(a5)+
00213E|bne.b|$2130
002140|clr.w|d0
002142|bra.b|$214e
002144|clr.w|d1
002146|move.b|-(a4), d1
002148|clr.w|d0
00214A|move.b|(a5), d0
00214C|sub.w|d1, d0
00214E|movem.l|-$8(a6), a4-a5
002154|unlk|a6
002156|rts|
002158|link.w|a6, #$fff8
00215C|movem.l|a4-a5, (a7)
002160|movea.l|$8(a6), a5
002164|movea.l|a5, a4
002166|tst.b|(a5)+
002168|bne.b|$2166
00216A|move.l|a5, d0
00216C|sub.l|a4, d0
00216E|subq.w|#$1, d0
002170|movem.l|-$8(a6), a4-a5
002176|unlk|a6
002178|rts|
00217A|link.w|a6, #$fff4
00217E|movem.l|d7/a4-a5, (a7)
002182|movea.l|$c(a6), a5
002186|move.w|$10(a6), d7
00218A|movea.l|$8(a6), a4
00218E|tst.w|d7
002190|beq.b|$2198
002192|subq.w|#$1, d7
002194|move.b|(a5)+, (a4)+
002196|bne.b|$218e
002198|move.w|d7, d0
00219A|subq.w|#$1, d7
00219C|tst.w|d0
00219E|beq.b|$21a4
0021A0|clr.b|(a4)+
0021A2|bra.b|$2198
0021A4|move.l|$8(a6), d0
0021A8|movem.l|-$c(a6), d7/a4-a5
0021AE|unlk|a6
0021B0|rts|
0021B2|link.w|a6, #$fff8
0021B6|movem.l|a4-a5, (a7)
0021BA|move.l|$8(a6), $4b02.l
0021C2|move.l|#$4b1f, -(a7)
0021C8|jsr|$1c68.l
0021CE|addq.w|#$4, a7
0021D0|move.l|d0, $4afa.l
0021D6|bne.b|$21e2
0021D8|move.l|#$4b25, $4afa.l
0021E2|move.l|#$4b2d, -(a7)
0021E8|jsr|$1c68.l
0021EE|addq.w|#$4, a7
0021F0|movea.l|d0, a5
0021F2|move.l|a5, d0
0021F4|bne.b|$21fc
0021F6|movea.l|#$4b32, a5
0021FC|moveq|#$4, d0
0021FE|move.w|d0, -(a7)
002200|move.l|$4afa.l, -(a7)
002206|move.l|a5, -(a7)
002208|jsr|$1f02.l
00220E|lea.l|$a(a7), a7
002212|movea.l|d0, a4
002214|move.l|a4, d0
002216|beq.b|$2232
002218|move.l|$46b0.l, -(a7)
00221E|move.l|#$4afa, -(a7)
002224|move.l|a4, -(a7)
002226|jsr|$34ba.l
00222C|lea.l|$c(a7), a7
002230|bra.b|$224a
002232|moveq|#$a, d0
002234|move.w|d0, -(a7)
002236|move.l|#$4b0a, -(a7)
00223C|moveq|#$2, d0
00223E|move.w|d0, -(a7)
002240|jsr|$38e6.l
002246|addq.w|#$8, a7
002248|moveq|#$ff, d0
00224A|movem.l|-$8(a6), a4-a5
002250|unlk|a6
002252|rts|
002254|link.w|a6, #$0
002258|pea.l|$8(a6)
00225C|move.l|#$4bac, -(a7)
002262|jsr|$22c2.l
002268|addq.w|#$8, a7
00226A|unlk|a6
00226C|rts|
00226E|link.w|a6, #$0
002272|pea.l|$c(a6)
002276|move.l|$8(a6), -(a7)
00227A|jsr|$22c2.l
002280|addq.w|#$8, a7
002282|unlk|a6
002284|rts|
002286|link.w|a6, #$ffe6
00228A|pea.l|-$1a(a6)
00228E|move.w|#$8000, -(a7)
002292|move.l|$8(a6), -(a7)
002296|jsr|$299a.l
00229C|lea.l|$a(a7), a7
0022A0|pea.l|$c(a6)
0022A4|pea.l|-$1a(a6)
0022A8|jsr|$22c2.l
0022AE|addq.w|#$8, a7
0022B0|pea.l|-$1a(a6)
0022B4|clr.w|-(a7)
0022B6|jsr|$2754.l
0022BC|addq.w|#$6, a7
0022BE|unlk|a6
0022C0|rts|
0022C2|link.w|a6, #$ff96
0022C6|movem.l|d7/a4-a5, (a7)
0022CA|move.l|$c(a6), -$4(a6)
0022D0|movea.l|-$4(a6), a0
0022D4|move.l|(a0), d0
0022D6|movea.l|d0, a4
0022D8|addq.l|#$4, -$4(a6)
0022DC|move.b|(a4)+, d0
0022DE|ext.w|d0
0022E0|move.w|d0, d7
0022E2|cmpi.w|#$25, d0
0022E6|beq.b|$22fe
0022E8|tst.w|d7
0022EA|beq.w|$2624
0022EE|move.l|$8(a6), -(a7)
0022F2|move.w|d7, -(a7)
0022F4|jsr|$2754.l
0022FA|addq.w|#$6, a7
0022FC|bra.b|$22dc
0022FE|moveq|#$20, d0
002300|move.w|d0, -$10(a6)
002304|moveq|#$ff, d0
002306|move.w|d0, -$14(a6)
00230A|moveq|#$ff, d0
00230C|move.w|d0, -$12(a6)
002310|move.b|(a4)+, d0
002312|ext.w|d0
002314|move.w|d0, d7
002316|cmpi.w|#$2d, d7
00231A|bne.b|$232a
00231C|moveq|#$1, d0
00231E|move.w|d0, -$e(a6)
002322|move.b|(a4)+, d0
002324|ext.w|d0
002326|move.w|d0, d7
002328|bra.b|$232e
00232A|clr.w|-$e(a6)
00232E|cmpi.w|#$30, d7
002332|bne.b|$2340
002334|moveq|#$30, d0
002336|move.w|d0, -$10(a6)
00233A|move.b|(a4)+, d0
00233C|ext.w|d0
00233E|move.w|d0, d7
002340|cmpi.w|#$2a, d7
002344|bne.b|$236e
002346|movea.l|-$4(a6), a0
00234A|addq.l|#$2, -$4(a6)
00234E|move.w|(a0), d0
002350|move.w|d0, -$14(a6)
002354|bge.b|$2366
002356|moveq|#$1, d0
002358|move.w|d0, -$e(a6)
00235C|move.w|-$14(a6), d0
002360|neg.w|d0
002362|move.w|d0, -$14(a6)
002366|move.b|(a4)+, d0
002368|ext.w|d0
00236A|move.w|d0, d7
00236C|bra.b|$239a
00236E|clr.w|-$14(a6)
002372|cmpi.w|#$30, d7
002376|blt.b|$239a
002378|cmpi.w|#$39, d7
00237C|bgt.b|$239a
00237E|move.w|-$14(a6), d1
002382|muls.w|#$a, d1
002386|move.w|d7, d0
002388|add.w|d1, d0
00238A|subi.w|#$30, d0
00238E|move.w|d0, -$14(a6)
002392|move.b|(a4)+, d0
002394|ext.w|d0
002396|move.w|d0, d7
002398|bra.b|$2372
00239A|cmpi.w|#$2e, d7
00239E|bne.b|$23ee
0023A0|move.b|(a4)+, d0
0023A2|ext.w|d0
0023A4|move.w|d0, d7
0023A6|cmpi.w|#$2a, d7
0023AA|bne.b|$23c2
0023AC|movea.l|-$4(a6), a0
0023B0|addq.l|#$2, -$4(a6)
0023B4|move.w|(a0), d0
0023B6|move.w|d0, -$12(a6)
0023BA|move.b|(a4)+, d0
0023BC|ext.w|d0
0023BE|move.w|d0, d7
0023C0|bra.b|$23ee
0023C2|clr.w|-$12(a6)
0023C6|cmpi.w|#$30, d7
0023CA|blt.b|$23ee
0023CC|cmpi.w|#$39, d7
0023D0|bgt.b|$23ee
0023D2|move.w|-$12(a6), d1
0023D6|muls.w|#$a, d1
0023DA|move.w|d7, d0
0023DC|add.w|d1, d0
0023DE|subi.w|#$30, d0
0023E2|move.w|d0, -$12(a6)
0023E6|move.b|(a4)+, d0
0023E8|ext.w|d0
0023EA|move.w|d0, d7
0023EC|bra.b|$23c6
0023EE|cmpi.w|#$6c, d7
0023F2|bne.b|$241a
0023F4|move.b|(a4)+, d0
0023F6|ext.w|d0
0023F8|move.w|d0, d7
0023FA|cmpi.w|#$64, d7
0023FE|beq.b|$2412
002400|cmpi.w|#$6f, d7
002404|beq.b|$2412
002406|cmpi.w|#$75, d7
00240A|beq.b|$2412
00240C|cmpi.w|#$78, d7
002410|bne.b|$241a
002412|move.w|d7, d0
002414|andi.w|#$ffdf, d0
002418|move.w|d0, d7
00241A|move.l|a6, d0
00241C|move.l|d0, -(a7)
00241E|move.w|#$5e, d0
002422|ext.l|d0
002424|sub.l|d0, (a7)
002426|move.l|(a7)+, d0
002428|move.l|d0, -$c(a6)
00242C|movea.l|d0, a5
00242E|move.w|d7, d0
002430|movea.l|#$462c, a0
002436|move.w|#$e, d1
00243A|bra.b|$243e
00243C|addq.w|#$4, a0
00243E|cmp.w|(a0)+, d0
002440|dbeq|d1, $243c
002444|movea.l|(a0), a0
002446|jmp|(a0)
002448|bra.w|$2598
00244C|movea.l|-$4(a6), a0
002450|addq.l|#$2, -$4(a6)
002454|move.w|(a0), d0
002456|move.w|d0, -$1e(a6)
00245A|tst.w|-$1e(a6)
00245E|bge.b|$246e
002460|move.w|-$1e(a6), d0
002464|neg.w|d0
002466|move.w|d0, -$1e(a6)
00246A|moveq|#$2d, d0
00246C|move.b|d0, (a5)+
00246E|moveq|#$a, d0
002470|move.w|d0, -(a7)
002472|move.w|-$1e(a6), -(a7)
002476|move.l|a5, -(a7)
002478|jsr|$262e.l
00247E|addq.w|#$8, a7
002480|movea.l|d0, a5
002482|bra.w|$2598
002486|moveq|#$a, d0
002488|move.w|d0, -(a7)
00248A|movea.l|-$4(a6), a0
00248E|addq.l|#$2, -$4(a6)
002492|move.w|(a0), -(a7)
002494|bra.b|$2476
002496|moveq|#$8, d0
002498|bra.b|$2488
00249A|moveq|#$10, d0
00249C|bra.b|$2488
00249E|movea.l|-$4(a6), a0
0024A2|move.l|(a0), d0
0024A4|move.l|d0, -$1e(a6)
0024A8|addq.l|#$4, -$4(a6)
0024AC|tst.l|-$1e(a6)
0024B0|bge.b|$24c0
0024B2|move.l|-$1e(a6), d0
0024B6|neg.l|d0
0024B8|move.l|d0, -$1e(a6)
0024BC|moveq|#$2d, d0
0024BE|move.b|d0, (a5)+
0024C0|moveq|#$a, d0
0024C2|move.w|d0, -(a7)
0024C4|move.l|-$1e(a6), -(a7)
0024C8|move.l|a5, -(a7)
0024CA|jsr|$269c.l
0024D0|lea.l|$a(a7), a7
0024D4|bra.b|$2480
0024D6|moveq|#$a, d0
0024D8|move.w|d0, -(a7)
0024DA|movea.l|-$4(a6), a0
0024DE|move.l|(a0), -(a7)
0024E0|move.l|a5, -(a7)
0024E2|jsr|$269c.l
0024E8|lea.l|$a(a7), a7
0024EC|movea.l|d0, a5
0024EE|addq.l|#$4, -$4(a6)
0024F2|bra.w|$2598
0024F6|moveq|#$8, d0
0024F8|bra.b|$24d8
0024FA|moveq|#$10, d0
0024FC|bra.b|$24d8
0024FE|movea.l|-$4(a6), a0
002502|move.l|(a0), d0
002504|move.l|$4(a0), d1
002508|move.l|d0, -$1e(a6)
00250C|move.l|d1, -$1a(a6)
002510|addq.l|#$8, -$4(a6)
002514|move.l|a5, -(a7)
002516|move.w|-$12(a6), -(a7)
00251A|move.l|-$1a(a6), -(a7)
00251E|move.l|-$1e(a6), -(a7)
002522|move.w|d7, -(a7)
002524|jsr|$2fde.l
00252A|lea.l|$10(a7), a7
00252E|bra.w|$2480
002532|movea.l|-$4(a6), a0
002536|move.l|(a0), d0
002538|move.l|d0, -$8(a6)
00253C|bne.b|$2546
00253E|move.l|#$4624, -$8(a6)
002546|addq.l|#$4, -$4(a6)
00254A|move.l|-$8(a6), d0
00254E|move.l|d0, -$c(a6)
002552|movea.l|d0, a5
002554|tst.b|(a5)+
002556|beq.b|$256a
002558|tst.w|-$12(a6)
00255C|blt.b|$2554
00255E|move.l|a5, d0
002560|sub.l|-$8(a6), d0
002564|cmp.w|-$12(a6), d0
002568|ble.b|$2554
00256A|subq.l|#$1, a5
00256C|bra.b|$2598
00256E|movea.l|-$4(a6), a0
002572|addq.l|#$2, -$4(a6)
002576|move.w|(a0), d0
002578|move.b|d0, -$1e(a6)
00257C|move.b|-$1e(a6), (a5)+
002580|bra.b|$2598
002582|movea.l|-$4(a6), a0
002586|move.l|(a0), -(a7)
002588|move.l|$8(a6), -(a7)
00258C|jsr|$22c2.l
002592|addq.w|#$8, a7
002594|bra.w|$24ee
002598|move.l|-$c(a6), d0
00259C|move.l|d0, -(a7)
00259E|move.w|-$14(a6), d0
0025A2|ext.l|d0
0025A4|add.l|d0, (a7)
0025A6|move.l|(a7)+, d0
0025A8|sub.l|a5, d0
0025AA|move.w|d0, -$16(a6)
0025AE|bge.b|$25b4
0025B0|clr.w|-$16(a6)
0025B4|tst.w|-$e(a6)
0025B8|bne.b|$25d8
0025BA|move.w|-$16(a6), d0
0025BE|subq.w|#$1, -$16(a6)
0025C2|tst.w|d0
0025C4|beq.b|$25d8
0025C6|move.l|$8(a6), -(a7)
0025CA|move.w|-$10(a6), -(a7)
0025CE|jsr|$2754.l
0025D4|addq.w|#$6, a7
0025D6|bra.b|$25ba
0025D8|move.l|-$c(a6), d0
0025DC|cmp.l|a5, d0
0025DE|bcc.b|$25fc
0025E0|move.l|$8(a6), -(a7)
0025E4|movea.l|-$c(a6), a0
0025E8|addq.l|#$1, -$c(a6)
0025EC|move.b|(a0), d0
0025EE|ext.w|d0
0025F0|move.w|d0, -(a7)
0025F2|jsr|$2754.l
0025F8|addq.w|#$6, a7
0025FA|bra.b|$25d8
0025FC|tst.w|-$e(a6)
002600|beq.w|$22dc
002604|move.w|-$16(a6), d0
002608|subq.w|#$1, -$16(a6)
00260C|tst.w|d0
00260E|beq.w|$22dc
002612|move.l|$8(a6), -(a7)
002616|move.w|-$10(a6), -(a7)
00261A|jsr|$2754.l
002620|addq.w|#$6, a7
002622|bra.b|$2604
002624|movem.l|-$6a(a6), d7/a4-a5
00262A|unlk|a6
00262C|rts|
00262E|link.w|a6, #$ffea
002632|movem.l|d6-d7/a5, (a7)
002636|move.w|$c(a6), d7
00263A|movea.l|a6, a5
00263C|clr.b|-(a5)
00263E|move.w|d7, d0
002640|andi.l|#$ffff, d0
002646|divu.w|$e(a6), d0
00264A|move.w|d0, d6
00264C|beq.b|$2670
00264E|move.w|d7, d0
002650|andi.l|#$ffff, d0
002656|divu.w|$e(a6), d0
00265A|swap|d0
00265C|swap|d0
00265E|clr.w|d0
002660|swap|d0
002662|movea.l|d0, a0
002664|adda.l|#$4686, a0
00266A|move.b|(a0), -(a5)
00266C|move.w|d6, d7
00266E|bra.b|$263e
002670|move.w|d7, -(a7)
002672|clr.w|-(a7)
002674|movea.l|(a7)+, a0
002676|adda.l|#$4686, a0
00267C|move.b|(a0), -(a5)
00267E|tst.b|(a5)
002680|beq.b|$268e
002682|movea.l|$8(a6), a0
002686|addq.l|#$1, $8(a6)
00268A|move.b|(a5)+, (a0)
00268C|bra.b|$267e
00268E|move.l|$8(a6), d0
002692|movem.l|-$16(a6), d6-d7/a5
002698|unlk|a6
00269A|rts|
00269C|link.w|a6, #$ffe2
0026A0|movem.l|d7/a4-a5, (a7)
0026A4|movea.l|$8(a6), a5
0026A8|move.w|$10(a6), d7
0026AC|lea.l|-$1(a6), a4
0026B0|clr.b|-(a4)
0026B2|clr.l|d0
0026B4|move.w|d7, d0
0026B6|move.l|d0, -(a7)
0026B8|move.l|$c(a6), -(a7)
0026BC|jsr|$3bba.l
0026C2|addq.w|#$8, a7
0026C4|move.l|d0, -$12(a6)
0026C8|beq.b|$26ee
0026CA|clr.l|d0
0026CC|move.w|d7, d0
0026CE|move.l|d0, -(a7)
0026D0|move.l|$c(a6), -(a7)
0026D4|jsr|$3c02.l
0026DA|addq.w|#$8, a7
0026DC|movea.l|d0, a0
0026DE|adda.l|#$4686, a0
0026E4|move.b|(a0), -(a4)
0026E6|move.l|-$12(a6), $c(a6)
0026EC|bra.b|$26b2
0026EE|movea.l|$c(a6), a0
0026F2|adda.l|#$4686, a0
0026F8|move.b|(a0), -(a4)
0026FA|tst.b|(a4)
0026FC|beq.b|$2702
0026FE|move.b|(a4)+, (a5)+
002700|bra.b|$26fa
002702|move.l|a5, d0
002704|movem.l|-$1e(a6), d7/a4-a5
00270A|unlk|a6
00270C|rts|
00270E|link.w|a6, #$fff8
002712|movem.l|d7/a5, (a7)
002716|movea.l|$8(a6), a5
00271A|addq.w|#$1, $c(a5)
00271E|ble.b|$272c
002720|move.l|a5, -(a7)
002722|movea.l|$e(a5), a0
002726|jsr|(a0)
002728|addq.w|#$4, a7
00272A|bra.b|$2734
00272C|movea.l|(a5), a0
00272E|addq.l|#$1, (a5)
002730|clr.w|d0
002732|move.b|(a0), d0
002734|move.w|d0, d7
002736|cmpi.w|#$d, d0
00273A|bne.b|$2748
00273C|move.b|$16(a5), d0
002740|ext.w|d0
002742|andi.w|#$8, d0
002746|bne.b|$271a
002748|move.w|d7, d0
00274A|movem.l|-$8(a6), d7/a5
002750|unlk|a6
002752|rts|
002754|link.w|a6, #$fff8
002758|movem.l|d7/a5, (a7)
00275C|move.w|$8(a6), d7
002760|movea.l|$a(a6), a5
002764|cmpi.w|#$a, d7
002768|bne.b|$2784
00276A|move.b|$16(a5), d0
00276E|ext.w|d0
002770|andi.w|#$8, d0
002774|beq.b|$2784
002776|move.l|a5, -(a7)
002778|moveq|#$d, d0
00277A|move.w|d0, -(a7)
00277C|jsr|$2754.l
002782|addq.w|#$6, a7
002784|subq.w|#$1, $c(a5)
002788|bge.b|$2798
00278A|move.l|a5, -(a7)
00278C|move.w|d7, -(a7)
00278E|movea.l|$12(a5), a0
002792|jsr|(a0)
002794|addq.w|#$6, a7
002796|bra.b|$27a0
002798|movea.l|(a5), a0
00279A|addq.l|#$1, (a5)
00279C|move.w|d7, d0
00279E|move.b|d0, (a0)
0027A0|movem.l|-$8(a6), d7/a5
0027A6|unlk|a6
0027A8|rts|
0027AA|link.w|a6, #$fffc
0027AE|movem.l|a5, (a7)
0027B2|movea.l|#$4b42, a5
0027B8|cmpa.l|#$4b92, a5
0027BE|bcc.b|$27f2
0027C0|tst.l|(a5)
0027C2|beq.b|$27d2
0027C4|movea.l|(a5), a0
0027C6|move.b|$16(a0), d0
0027CA|ext.w|d0
0027CC|andi.w|#$1, d0
0027D0|bne.b|$27ee
0027D2|moveq|#$ff, d0
0027D4|move.w|d0, -(a7)
0027D6|move.l|(a5), -(a7)
0027D8|move.l|$c(a6), -(a7)
0027DC|move.l|$8(a6), -(a7)
0027E0|jsr|$27fe.l
0027E6|lea.l|$e(a7), a7
0027EA|move.l|d0, (a5)
0027EC|bra.b|$27f4
0027EE|addq.l|#$4, a5
0027F0|bra.b|$27b8
0027F2|clr.l|d0
0027F4|movem.l|-$4(a6), a5
0027FA|unlk|a6
0027FC|rts|
0027FE|link.w|a6, #$ffe8
002802|movem.l|d5-d7/a5, (a7)
002806|movea.l|$10(a6), a5
00280A|move.w|$14(a6), d7
00280E|moveq|#$1, d6
002810|clr.w|-$2(a6)
002814|clr.w|-$4(a6)
002818|moveq|#$1, d0
00281A|move.w|d0, -$6(a6)
00281E|movea.l|$c(a6), a0
002822|addq.l|#$1, $c(a6)
002826|move.b|(a0), d5
002828|moveq|#$72, d0
00282A|move.b|d0, -$8(a6)
00282E|move.b|d5, d0
002830|ext.w|d0
002832|cmpi.w|#$72, d0
002836|bne.w|$294c
00283A|clr.w|d6
00283C|moveq|#$77, d0
00283E|move.b|d0, -$8(a6)
002842|movea.l|$c(a6), a0
002846|move.b|(a0), d5
002848|beq.b|$2876
00284A|move.b|d5, d0
00284C|ext.w|d0
00284E|cmpi.w|#$62, d0
002852|bne.w|$2970
002856|clr.w|-$6(a6)
00285A|addq.l|#$1, $c(a6)
00285E|movea.l|$c(a6), a0
002862|move.b|(a0), d5
002864|beq.b|$2876
002866|move.b|d5, d0
002868|ext.w|d0
00286A|cmpi.w|#$62, d0
00286E|bne.w|$298e
002872|clr.w|-$6(a6)
002876|tst.w|d7
002878|bge.b|$2890
00287A|tst.w|-$2(a6)
00287E|bne.b|$2890
002880|move.w|d6, -(a7)
002882|move.l|$8(a6), -(a7)
002886|jsr|$326e.l
00288C|addq.w|#$6, a7
00288E|move.w|d0, d7
002890|tst.w|d7
002892|bge.b|$28d4
002894|tst.w|-$2(a6)
002898|bne.b|$28a0
00289A|tst.w|-$4(a6)
00289E|beq.b|$28d4
0028A0|move.w|#$1b6, -(a7)
0028A4|move.l|$8(a6), -(a7)
0028A8|jsr|$30e0.l
0028AE|addq.w|#$6, a7
0028B0|move.w|d0, d7
0028B2|blt.b|$28d4
0028B4|cmpi.w|#$1, d6
0028B8|beq.b|$28d4
0028BA|move.w|d7, -(a7)
0028BC|jsr|$3090.l
0028C2|addq.w|#$2, a7
0028C4|move.w|d6, -(a7)
0028C6|move.l|$8(a6), -(a7)
0028CA|jsr|$326e.l
0028D0|addq.w|#$6, a7
0028D2|move.w|d0, d7
0028D4|tst.w|d7
0028D6|blt.w|$298e
0028DA|tst.w|-$4(a6)
0028DE|beq.b|$28f0
0028E0|moveq|#$2, d0
0028E2|move.w|d0, -(a7)
0028E4|clr.l|-(a7)
0028E6|move.w|d7, -(a7)
0028E8|jsr|$3242.l
0028EE|addq.w|#$8, a7
0028F0|move.l|a5, d0
0028F2|bne.b|$2912
0028F4|moveq|#$1a, d0
0028F6|move.w|d0, -(a7)
0028F8|jsr|$1e84.l
0028FE|addq.w|#$2, a7
002900|movea.l|d0, a5
002902|move.l|a5, d0
002904|bne.b|$2912
002906|move.w|d7, -(a7)
002908|jsr|$3090.l
00290E|addq.w|#$2, a7
002910|bra.b|$298e
002912|moveq|#$1, d0
002914|move.b|d0, $16(a5)
002918|tst.w|-$6(a6)
00291C|beq.b|$2924
00291E|ori.b|#$8, $16(a5)
002924|clr.l|d0
002926|move.l|d0, $4(a5)
00292A|move.l|d0, (a5)
00292C|move.l|d0, $8(a5)
002930|clr.w|$c(a5)
002934|move.l|#$2b36, $e(a5)
00293C|move.l|#$2b60, $12(a5)
002944|move.b|d7, $17(a5)
002948|move.l|a5, d0
00294A|bra.b|$2990
00294C|move.b|d5, d0
00294E|ext.w|d0
002950|cmpi.w|#$77, d0
002954|bne.b|$295e
002956|addq.w|#$1, -$2(a6)
00295A|bra.w|$2842
00295E|move.b|d5, d0
002960|ext.w|d0
002962|cmpi.w|#$61, d0
002966|bne.b|$298e
002968|addq.w|#$1, -$4(a6)
00296C|bra.w|$2842
002970|move.b|d5, d0
002972|ext.w|d0
002974|cmpi.w|#$2b, d0
002978|beq.b|$2988
00297A|move.b|-$8(a6), d1
00297E|ext.w|d1
002980|move.b|d5, d0
002982|ext.w|d0
002984|cmp.w|d1, d0
002986|bne.b|$298e
002988|moveq|#$2, d6
00298A|bra.w|$285a
00298E|clr.l|d0
002990|movem.l|-$18(a6), d5-d7/a5
002996|unlk|a6
002998|rts|
00299A|link.w|a6, #$fffc
00299E|movem.l|a5, (a7)
0029A2|movea.l|$e(a6), a5
0029A6|move.l|$8(a6), d0
0029AA|move.l|d0, (a5)
0029AC|move.l|d0, $8(a5)
0029B0|move.l|#$2e0a, $e(a5)
0029B8|move.w|$c(a6), d0
0029BC|neg.w|d0
0029BE|move.w|d0, $c(a5)
0029C2|cmpi.w|#$8001, $c(a5)
0029C8|bge.b|$29da
0029CA|move.w|#$7fff, $c(a5)
0029D0|move.l|#$2a0a, $12(a5)
0029D8|bra.b|$29e2
0029DA|move.l|#$29ee, $12(a5)
0029E2|move.l|a5, d0
0029E4|movem.l|-$4(a6), a5
0029EA|unlk|a6
0029EC|rts|
0029EE|link.w|a6, #$fffc
0029F2|movem.l|a5, (a7)
0029F6|movea.l|$a(a6), a5
0029FA|clr.w|$c(a5)
0029FE|moveq|#$ff, d0
002A00|movem.l|-$4(a6), a5
002A06|unlk|a6
002A08|rts|
002A0A|link.w|a6, #$fffc
002A0E|movem.l|a5, (a7)
002A12|movea.l|$a(a6), a5
002A16|move.w|#$7fff, $c(a5)
002A1C|movea.l|(a5), a0
002A1E|addq.l|#$1, (a5)
002A20|move.w|$8(a6), d0
002A24|move.b|d0, (a0)
002A26|movem.l|-$4(a6), a5
002A2C|unlk|a6
002A2E|rts|
002A30|link.w|a6, #$fff8
002A34|movem.l|d7/a5, (a7)
002A38|movea.l|$8(a6), a5
002A3C|tst.l|$8(a5)
002A40|bne.b|$2a8e
002A42|move.b|$16(a5), d0
002A46|ext.w|d0
002A48|andi.w|#$2, d0
002A4C|bne.b|$2a7c
002A4E|move.b|$17(a5), d0
002A52|ext.w|d0
002A54|move.w|d0, -(a7)
002A56|jsr|$3222.l
002A5C|addq.w|#$2, a7
002A5E|move.w|d0, d7
002A60|beq.b|$2a6a
002A62|cmpa.l|#$4bac, a5
002A68|bne.b|$2a7c
002A6A|move.w|#$200, -(a7)
002A6E|jsr|$1e84.l
002A74|addq.w|#$2, a7
002A76|move.l|d0, $8(a5)
002A7A|bne.b|$2a8e
002A7C|move.l|#$2d86, $e(a5)
002A84|move.l|#$2e72, $12(a5)
002A8C|bra.b|$2aec
002A8E|move.b|$16(a5), d0
002A92|ext.w|d0
002A94|andi.w|#$2, d0
002A98|bne.b|$2abc
002A9A|tst.w|d7
002A9C|beq.b|$2abc
002A9E|cmpa.l|#$4bac, a5
002AA4|bne.b|$2abc
002AA6|move.l|#$2cc0, $e(a5)
002AAE|move.l|#$2eee, $12(a5)
002AB6|move.l|$8(a5), d0
002ABA|bra.b|$2ae2
002ABC|move.l|#$2cc0, $e(a5)
002AC4|move.l|#$2e26, $12(a5)
002ACC|move.b|$17(a5), d0
002AD0|ext.w|d0
002AD2|move.w|d0, -(a7)
002AD4|jsr|$2af6.l
002ADA|addq.w|#$2, a7
002ADC|ext.l|d0
002ADE|add.l|$8(a5), d0
002AE2|move.l|d0, (a5)
002AE4|move.l|d0, $4(a5)
002AE8|clr.w|$c(a5)
002AEC|movem.l|-$8(a6), d7/a5
002AF2|unlk|a6
002AF4|rts|
002AF6|link.w|a6, #$fffc
002AFA|movem.l|d7, (a7)
002AFE|moveq|#$1, d0
002B00|move.w|d0, -(a7)
002B02|clr.l|-(a7)
002B04|move.w|$8(a6), -(a7)
002B08|jsr|$3242.l
002B0E|addq.w|#$8, a7
002B10|move.l|d0, d7
002B12|cmpi.l|#$ffffffff, d0
002B18|bne.b|$2b1e
002B1A|clr.w|d0
002B1C|bra.b|$2b2c
002B1E|move.w|d7, d0
002B20|andi.l|#$ffff, d0
002B26|divu.w|#$200, d0
002B2A|swap|d0
002B2C|movem.l|-$4(a6), d7
002B32|unlk|a6
002B34|rts|
002B36|link.w|a6, #$fffc
002B3A|movem.l|a5, (a7)
002B3E|movea.l|$8(a6), a5
002B42|move.l|a5, -(a7)
002B44|jsr|$2a30.l
002B4A|addq.w|#$4, a7
002B4C|move.l|a5, -(a7)
002B4E|movea.l|$e(a5), a0
002B52|jsr|(a0)
002B54|addq.w|#$4, a7
002B56|movem.l|-$4(a6), a5
002B5C|unlk|a6
002B5E|rts|
002B60|link.w|a6, #$fff8
002B64|movem.l|d7/a5, (a7)
002B68|move.w|$8(a6), d7
002B6C|movea.l|$a(a6), a5
002B70|move.l|a5, -(a7)
002B72|jsr|$2a30.l
002B78|addq.w|#$4, a7
002B7A|move.l|a5, -(a7)
002B7C|move.w|d7, -(a7)
002B7E|movea.l|$12(a5), a0
002B82|jsr|(a0)
002B84|addq.w|#$6, a7
002B86|movem.l|-$8(a6), d7/a5
002B8C|unlk|a6
002B8E|rts|
002B90|link.w|a6, #$fffc
002B94|movem.l|a5, (a7)
002B98|movea.l|#$4b8e, a5
002B9E|cmpa.l|#$4b42, a5
002BA4|bcs.b|$2bb8
002BA6|tst.l|(a5)
002BA8|beq.b|$2bb4
002BAA|move.l|(a5), -(a7)
002BAC|jsr|$2bc2.l
002BB2|addq.w|#$4, a7
002BB4|subq.l|#$4, a5
002BB6|bra.b|$2b9e
002BB8|movem.l|-$4(a6), a5
002BBE|unlk|a6
002BC0|rts|
002BC2|link.w|a6, #$fff8
002BC6|movem.l|d7/a5, (a7)
002BCA|movea.l|$8(a6), a5
002BCE|move.b|$16(a5), d0
002BD2|ext.w|d0
002BD4|andi.w|#$1, d0
002BD8|bne.b|$2bde
002BDA|moveq|#$ff, d0
002BDC|bra.b|$2c1e
002BDE|move.l|a5, -(a7)
002BE0|jsr|$2c28.l
002BE6|addq.w|#$4, a7
002BE8|move.w|d0, d7
002BEA|move.b|$17(a5), d0
002BEE|ext.w|d0
002BF0|move.w|d0, -(a7)
002BF2|jsr|$3090.l
002BF8|addq.w|#$2, a7
002BFA|tst.l|$8(a5)
002BFE|beq.b|$2c18
002C00|move.b|$16(a5), d0
002C04|ext.w|d0
002C06|andi.w|#$2, d0
002C0A|bne.b|$2c18
002C0C|move.l|$8(a5), -(a7)
002C10|jsr|$1e9c.l
002C16|addq.w|#$4, a7
002C18|clr.b|$16(a5)
002C1C|move.w|d7, d0
002C1E|movem.l|-$8(a6), d7/a5
002C24|unlk|a6
002C26|rts|
002C28|link.w|a6, #$fff8
002C2C|movem.l|d7/a5, (a7)
002C30|movea.l|$8(a6), a5
002C34|clr.w|$c(a5)
002C38|clr.w|$46ae.l
002C3E|move.b|$16(a5), d0
002C42|ext.w|d0
002C44|andi.w|#$80, d0
002C48|bne.b|$2cb4
002C4A|move.l|(a5), d0
002C4C|sub.l|$4(a5), d0
002C50|move.w|d0, d7
002C52|ble.b|$2c82
002C54|move.w|d7, -(a7)
002C56|move.l|$4(a5), -(a7)
002C5A|move.b|$17(a5), d0
002C5E|ext.w|d0
002C60|move.w|d0, -(a7)
002C62|jsr|$38e6.l
002C68|addq.w|#$8, a7
002C6A|move.w|d0, d1
002C6C|move.w|d7, d0
002C6E|cmp.w|d1, d0
002C70|beq.b|$2c82
002C72|move.w|$46ae.l, d0
002C78|ext.l|d0
002C7A|cmpi.l|#$20, d0
002C80|bne.b|$2cae
002C82|tst.w|d7
002C84|blt.b|$2caa
002C86|move.l|$8(a5), d0
002C8A|move.l|d0, -(a7)
002C8C|move.w|#$200, d0
002C90|ext.l|d0
002C92|add.l|d0, (a7)
002C94|move.l|(a7)+, d0
002C96|cmp.l|(a5), d0
002C98|bne.b|$2ca6
002C9A|move.l|$8(a5), d0
002C9E|move.l|d0, (a5)
002CA0|move.l|d0, $4(a5)
002CA4|bra.b|$2caa
002CA6|move.l|(a5), $4(a5)
002CAA|clr.w|d0
002CAC|bra.b|$2cb6
002CAE|ori.b|#$80, $16(a5)
002CB4|moveq|#$ff, d0
002CB6|movem.l|-$8(a6), d7/a5
002CBC|unlk|a6
002CBE|rts|
002CC0|link.w|a6, #$fffc
002CC4|movem.l|a5, (a7)
002CC8|movea.l|$8(a6), a5
002CCC|move.l|a5, -(a7)
002CCE|jsr|$2c28.l
002CD4|addq.w|#$4, a7
002CD6|tst.w|d0
002CD8|beq.b|$2ce0
002CDA|moveq|#$ff, d0
002CDC|bra.w|$2d7c
002CE0|cmpi.l|#$2eee, $4bbe.l
002CEA|bne.b|$2cfa
002CEC|move.l|#$4bac, -(a7)
002CF2|jsr|$2c28.l
002CF8|addq.w|#$4, a7
002CFA|clr.w|$46ae.l
002D00|move.l|$8(a5), d0
002D04|move.l|d0, -(a7)
002D06|move.w|#$200, d0
002D0A|ext.l|d0
002D0C|add.l|d0, (a7)
002D0E|move.l|(a7)+, d0
002D10|sub.l|$4(a5), d0
002D14|move.w|d0, -(a7)
002D16|move.l|$4(a5), -(a7)
002D1A|move.b|$17(a5), d0
002D1E|ext.w|d0
002D20|move.w|d0, -(a7)
002D22|jsr|$32fa.l
002D28|addq.w|#$8, a7
002D2A|neg.w|d0
002D2C|move.w|d0, $c(a5)
002D30|cmpi.w|#$1, d0
002D34|bne.b|$2d52
002D36|move.w|$46ae.l, d0
002D3C|ext.l|d0
002D3E|cmpi.l|#$20, d0
002D44|beq.b|$2d4c
002D46|ori.b|#$80, $16(a5)
002D4C|clr.w|$c(a5)
002D50|bra.b|$2cda
002D52|tst.w|$c(a5)
002D56|bne.b|$2d62
002D58|ori.b|#$40, $16(a5)
002D5E|bra.w|$2cda
002D62|move.w|$c(a5), d0
002D66|addq.w|#$1, $c(a5)
002D6A|movea.l|$4(a5), a0
002D6E|suba.w|d0, a0
002D70|move.l|a0, $4(a5)
002D74|movea.l|(a5), a0
002D76|addq.l|#$1, (a5)
002D78|clr.w|d0
002D7A|move.b|(a0), d0
002D7C|movem.l|-$4(a6), a5
002D82|unlk|a6
002D84|rts|
002D86|link.w|a6, #$fffa
002D8A|movem.l|a5, (a7)
002D8E|movea.l|$8(a6), a5
002D92|cmpi.l|#$2eee, $4bbe.l
002D9C|bne.b|$2dac
002D9E|move.l|#$4bac, -(a7)
002DA4|jsr|$2c28.l
002DAA|addq.w|#$4, a7
002DAC|clr.w|$c(a5)
002DB0|clr.w|$46ae.l
002DB6|moveq|#$1, d0
002DB8|move.w|d0, -(a7)
002DBA|pea.l|-$2(a6)
002DBE|move.b|$17(a5), d0
002DC2|ext.w|d0
002DC4|move.w|d0, -(a7)
002DC6|jsr|$32fa.l
002DCC|addq.w|#$8, a7
002DCE|cmpi.w|#$ffff, d0
002DD2|beq.b|$2de0
002DD4|tst.w|d0
002DD6|beq.b|$2df8
002DD8|clr.w|d0
002DDA|move.b|-$2(a6), d0
002DDE|bra.b|$2e00
002DE0|move.w|$46ae.l, d0
002DE6|ext.l|d0
002DE8|cmpi.l|#$20, d0
002DEE|beq.b|$2dfe
002DF0|ori.b|#$80, $16(a5)
002DF6|bra.b|$2dfe
002DF8|ori.b|#$40, $16(a5)
002DFE|moveq|#$ff, d0
002E00|movem.l|-$6(a6), a5
002E06|unlk|a6
002E08|rts|
002E0A|link.w|a6, #$fffc
002E0E|movem.l|a5, (a7)
002E12|movea.l|$8(a6), a5
002E16|clr.w|$c(a5)
002E1A|moveq|#$ff, d0
002E1C|movem.l|-$4(a6), a5
002E22|unlk|a6
002E24|rts|
002E26|link.w|a6, #$fffc
002E2A|movem.l|a5, (a7)
002E2E|movea.l|$a(a6), a5
002E32|move.l|a5, -(a7)
002E34|jsr|$2f50.l
002E3A|addq.w|#$4, a7
002E3C|tst.w|d0
002E3E|beq.b|$2e44
002E40|moveq|#$ff, d0
002E42|bra.b|$2e68
002E44|move.l|$8(a5), d0
002E48|move.l|d0, -(a7)
002E4A|move.w|#$200, d0
002E4E|ext.l|d0
002E50|add.l|d0, (a7)
002E52|move.l|(a7)+, d0
002E54|sub.l|$4(a5), d0
002E58|subq.w|#$1, d0
002E5A|move.w|d0, $c(a5)
002E5E|movea.l|(a5), a0
002E60|addq.l|#$1, (a5)
002E62|move.w|$8(a6), d0
002E66|move.b|d0, (a0)
002E68|movem.l|-$4(a6), a5
002E6E|unlk|a6
002E70|rts|
002E72|link.w|a6, #$fff6
002E76|movem.l|d7/a5, (a7)
002E7A|move.w|$8(a6), d7
002E7E|movea.l|$a(a6), a5
002E82|move.b|d7, -$2(a6)
002E86|clr.w|$c(a5)
002E8A|clr.w|$46ae.l
002E90|move.b|$16(a5), d0
002E94|ext.w|d0
002E96|andi.w|#$80, d0
002E9A|bne.b|$2ee2
002E9C|move.l|a5, -(a7)
002E9E|jsr|$2f50.l
002EA4|addq.w|#$4, a7
002EA6|tst.w|d0
002EA8|bne.b|$2ee2
002EAA|moveq|#$1, d0
002EAC|move.w|d0, -(a7)
002EAE|pea.l|-$2(a6)
002EB2|move.b|$17(a5), d0
002EB6|ext.w|d0
002EB8|move.w|d0, -(a7)
002EBA|jsr|$38e6.l
002EC0|addq.w|#$8, a7
002EC2|cmpi.w|#$1, d0
002EC6|bne.b|$2ecc
002EC8|move.w|d7, d0
002ECA|bra.b|$2ee4
002ECC|move.w|$46ae.l, d0
002ED2|ext.l|d0
002ED4|cmpi.l|#$20, d0
002EDA|beq.b|$2ee2
002EDC|ori.b|#$80, $16(a5)
002EE2|moveq|#$ff, d0
002EE4|movem.l|-$a(a6), d7/a5
002EEA|unlk|a6
002EEC|rts|
002EEE|link.w|a6, #$fffc
002EF2|movem.l|a5, (a7)
002EF6|movea.l|$a(a6), a5
002EFA|clr.w|$c(a5)
002EFE|move.l|$8(a5), d0
002F02|move.l|d0, -(a7)
002F04|move.w|#$200, d0
002F08|ext.l|d0
002F0A|add.l|d0, (a7)
002F0C|move.l|(a7)+, d0
002F0E|cmp.l|(a5), d0
002F10|bne.b|$2f20
002F12|move.l|a5, -(a7)
002F14|jsr|$2c28.l
002F1A|addq.w|#$4, a7
002F1C|tst.w|d0
002F1E|bne.b|$2f3e
002F20|movea.l|(a5), a0
002F22|addq.l|#$1, (a5)
002F24|move.w|$8(a6), d0
002F28|move.b|d0, (a0)
002F2A|cmpi.w|#$a, d0
002F2E|bne.b|$2f42
002F30|move.l|a5, -(a7)
002F32|jsr|$2c28.l
002F38|addq.w|#$4, a7
002F3A|tst.w|d0
002F3C|beq.b|$2f42
002F3E|moveq|#$ff, d0
002F40|bra.b|$2f46
002F42|move.w|$8(a6), d0
002F46|movem.l|-$4(a6), a5
002F4C|unlk|a6
002F4E|rts|
002F50|link.w|a6, #$fffc
002F54|movem.l|a5, (a7)
002F58|movea.l|$8(a6), a5
002F5C|move.b|$16(a5), d0
002F60|ext.w|d0
002F62|andi.w|#$4, d0
002F66|beq.b|$2f72
002F68|move.l|a5, -(a7)
002F6A|movea.l|$e(a5), a0
002F6E|jsr|(a0)
002F70|addq.w|#$4, a7
002F72|move.l|$4(a5), d0
002F76|cmp.l|(a5), d0
002F78|bhi.b|$2f86
002F7A|move.l|a5, -(a7)
002F7C|jsr|$2c28.l
002F82|addq.w|#$4, a7
002F84|bra.b|$2fba
002F86|moveq|#$1, d0
002F88|move.w|d0, -(a7)
002F8A|move.l|(a5), d0
002F8C|sub.l|$4(a5), d0
002F90|ext.l|d0
002F92|move.l|d0, -(a7)
002F94|move.b|$17(a5), d0
002F98|ext.w|d0
002F9A|move.w|d0, -(a7)
002F9C|jsr|$3242.l
002FA2|addq.w|#$8, a7
002FA4|cmpi.l|#$ffffffff, d0
002FAA|bne.b|$2fb0
002FAC|moveq|#$ff, d0
002FAE|bra.b|$2fba
002FB0|move.l|(a5), $4(a5)
002FB4|clr.w|$c(a5)
002FB8|clr.w|d0
002FBA|movem.l|-$4(a6), a5
002FC0|unlk|a6
002FC2|rts|
002FC4|link.w|a6, #$0
002FC8|jsr|$2b90.l
002FCE|move.w|$8(a6), -(a7)
002FD2|jsr|$301a.l
002FD8|addq.w|#$2, a7
002FDA|unlk|a6
002FDC|rts|
002FDE|link.w|a6, #$0
002FE2|move.l|#$4be0, -(a7)
002FE8|move.l|#$4bc6, -(a7)
002FEE|jsr|$226e.l
002FF4|addq.w|#$8, a7
002FF6|move.l|#$4c03, -(a7)
002FFC|move.l|#$4bc6, -(a7)
003002|jsr|$226e.l
003008|addq.w|#$8, a7
00300A|moveq|#$1, d0
00300C|move.w|d0, -(a7)
00300E|jsr|$2fc4.l
003014|addq.w|#$2, a7
003016|unlk|a6
003018|rts|
00301A|link.w|a6, #$0
00301E|move.w|$8(a6), -(a7)
003022|moveq|#$4c, d0
003024|move.w|d0, -(a7)
003026|jsr|$3b94.l
00302C|addq.w|#$4, a7
00302E|unlk|a6
003030|rts|
003032|link.w|a6, #$ffe0
003036|pea.l|-$1e(a6)
00303A|move.l|$8(a6), -(a7)
00303E|jsr|$3726.l
003044|addq.w|#$8, a7
003046|move.w|d0, -$20(a6)
00304A|blt.b|$3066
00304C|move.w|$c(a6), d0
003050|andi.w|#$2, d0
003054|beq.b|$3066
003056|move.w|-$1a(a6), d0
00305A|andi.w|#$1, d0
00305E|beq.b|$3066
003060|moveq|#$dc, d0
003062|move.w|d0, -$20(a6)
003066|move.w|-$20(a6), d0
00306A|ext.l|d0
00306C|move.l|d0, -(a7)
00306E|jsr|$3a12.l
003074|addq.w|#$4, a7
003076|unlk|a6
003078|rts|
00307A|move.l|$4(a7), d0
00307E|swap|d0
003080|ror.w|#$8, d0
003082|swap|d0
003084|rol.w|#$8, d0
003086|rts|
003088|move.w|$4(a7), d0
00308C|ror.w|#$8, d0
00308E|rts|
003090|link.w|a6, #$0
003094|cmpi.w|#$5, $8(a6)
00309A|bgt.b|$30ae
00309C|move.w|$8(a6), -(a7)
0030A0|jsr|$3916.l
0030A6|addq.w|#$2, a7
0030A8|cmpi.w|#$43, d0
0030AC|beq.b|$30da
0030AE|moveq|#$3f, d0
0030B0|move.w|d0, -(a7)
0030B2|move.w|$8(a6), -(a7)
0030B6|jsr|$3970.l
0030BC|addq.w|#$4, a7
0030BE|move.w|$8(a6), -(a7)
0030C2|moveq|#$3e, d0
0030C4|move.w|d0, -(a7)
0030C6|jsr|$3b94.l
0030CC|addq.w|#$4, a7
0030CE|move.l|d0, -(a7)
0030D0|jsr|$3a12.l
0030D6|addq.w|#$4, a7
0030D8|bra.b|$30dc
0030DA|clr.w|d0
0030DC|unlk|a6
0030DE|rts|
0030E0|link.w|a6, #$ffde
0030E4|movem.l|d7, (a7)
0030E8|clr.w|-(a7)
0030EA|move.l|$8(a6), -(a7)
0030EE|moveq|#$3c, d0
0030F0|move.w|d0, -(a7)
0030F2|jsr|$3b94.l
0030F8|addq.w|#$8, a7
0030FA|move.w|d0, d7
0030FC|bge.b|$3142
0030FE|cmpi.w|#$fffd, d7
003102|blt.b|$3118
003104|cmpi.w|#$ffff, d7
003108|bgt.b|$3118
00310A|move.w|d7, -(a7)
00310C|jsr|$39a6.l
003112|addq.w|#$2, a7
003114|move.w|d0, d7
003116|bra.b|$3150
003118|pea.l|-$1e(a6)
00311C|move.l|$8(a6), -(a7)
003120|jsr|$3726.l
003126|addq.w|#$8, a7
003128|tst.w|d0
00312A|blt.b|$3150
00312C|clr.w|-(a7)
00312E|move.l|$8(a6), -(a7)
003132|moveq|#$3c, d0
003134|move.w|d0, -(a7)
003136|jsr|$3b94.l
00313C|addq.w|#$8, a7
00313E|move.w|d0, d7
003140|blt.b|$3150
003142|moveq|#$46, d0
003144|move.w|d0, -(a7)
003146|move.w|d7, -(a7)
003148|jsr|$3970.l
00314E|addq.w|#$4, a7
003150|move.w|d7, d0
003152|ext.l|d0
003154|move.l|d0, -(a7)
003156|jsr|$3a12.l
00315C|addq.w|#$4, a7
00315E|movem.l|-$22(a6), d7
003164|unlk|a6
003166|rts|
003168|link.w|a6, #$fffc
00316C|movem.l|d7, (a7)
003170|move.w|$8(a6), -(a7)
003174|moveq|#$45, d0
003176|move.w|d0, -(a7)
003178|jsr|$3b94.l
00317E|addq.w|#$4, a7
003180|move.w|d0, d7
003182|bge.b|$3194
003184|move.w|d7, d0
003186|ext.l|d0
003188|move.l|d0, -(a7)
00318A|jsr|$3a12.l
003190|addq.w|#$4, a7
003192|bra.b|$31b6
003194|move.w|$8(a6), -(a7)
003198|jsr|$3916.l
00319E|addq.w|#$2, a7
0031A0|move.w|d0, $8(a6)
0031A4|blt.b|$31b4
0031A6|move.w|$8(a6), -(a7)
0031AA|move.w|d7, -(a7)
0031AC|jsr|$3970.l
0031B2|addq.w|#$4, a7
0031B4|move.w|d7, d0
0031B6|movem.l|-$4(a6), d7
0031BC|unlk|a6
0031BE|rts|
0031C0|link.w|a6, #$fffc
0031C4|movem.l|d7, (a7)
0031C8|move.w|$8(a6), -(a7)
0031CC|move.w|$a(a6), -(a7)
0031D0|moveq|#$46, d1
0031D2|move.w|d1, -(a7)
0031D4|jsr|$3b94.l
0031DA|addq.w|#$6, a7
0031DC|move.w|d0, d7
0031DE|tst.w|d0
0031E0|bne.b|$320a
0031E2|move.w|$8(a6), -(a7)
0031E6|jsr|$3916.l
0031EC|addq.w|#$2, a7
0031EE|move.w|d0, $8(a6)
0031F2|blt.b|$320a
0031F4|move.w|$8(a6), -(a7)
0031F8|move.w|$a(a6), -(a7)
0031FC|jsr|$3970.l
003202|addq.w|#$4, a7
003204|move.w|$a(a6), d0
003208|bra.b|$3218
00320A|move.w|d7, d0
00320C|ext.l|d0
00320E|move.l|d0, -(a7)
003210|jsr|$3a12.l
003216|addq.w|#$4, a7
003218|movem.l|-$4(a6), d7
00321E|unlk|a6
003220|rts|
003222|link.w|a6, #$0
003226|move.w|$8(a6), -(a7)
00322A|jsr|$3916.l
003230|addq.w|#$2, a7
003232|cmpi.w|#$43, d0
003236|bne.b|$323c
003238|moveq|#$1, d0
00323A|bra.b|$323e
00323C|clr.w|d0
00323E|unlk|a6
003240|rts|
003242|link.w|a6, #$0
003246|move.w|$e(a6), -(a7)
00324A|move.w|$8(a6), -(a7)
00324E|move.l|$a(a6), -(a7)
003252|moveq|#$42, d0
003254|move.w|d0, -(a7)
003256|jsr|$3b94.l
00325C|lea.l|$a(a7), a7
003260|move.l|d0, -(a7)
003262|jsr|$3a12.l
003268|addq.w|#$4, a7
00326A|unlk|a6
00326C|rts|
00326E|link.w|a6, #$ffde
003272|movem.l|d7, (a7)
003276|move.w|$c(a6), -(a7)
00327A|move.l|$8(a6), -(a7)
00327E|moveq|#$3d, d0
003280|move.w|d0, -(a7)
003282|jsr|$3b94.l
003288|addq.w|#$8, a7
00328A|move.w|d0, d7
00328C|bge.b|$32d4
00328E|cmpi.w|#$fffd, d7
003292|blt.b|$32a8
003294|cmpi.w|#$ffff, d7
003298|bgt.b|$32a8
00329A|move.w|d7, -(a7)
00329C|jsr|$39a6.l
0032A2|addq.w|#$2, a7
0032A4|move.w|d0, d7
0032A6|bra.b|$32e2
0032A8|pea.l|-$1e(a6)
0032AC|move.l|$8(a6), -(a7)
0032B0|jsr|$3726.l
0032B6|addq.w|#$8, a7
0032B8|tst.w|d0
0032BA|blt.b|$32e2
0032BC|move.w|$c(a6), -(a7)
0032C0|move.l|$8(a6), -(a7)
0032C4|moveq|#$3d, d0
0032C6|move.w|d0, -(a7)
0032C8|jsr|$3b94.l
0032CE|addq.w|#$8, a7
0032D0|move.w|d0, d7
0032D2|blt.b|$32e2
0032D4|moveq|#$46, d0
0032D6|move.w|d0, -(a7)
0032D8|move.w|d7, -(a7)
0032DA|jsr|$3970.l
0032E0|addq.w|#$4, a7
0032E2|move.w|d7, d0
0032E4|ext.l|d0
0032E6|move.l|d0, -(a7)
0032E8|jsr|$3a12.l
0032EE|addq.w|#$4, a7
0032F0|movem.l|-$22(a6), d7
0032F6|unlk|a6
0032F8|rts|
0032FA|link.w|a6, #$fff0
0032FE|movem.l|d5-d7/a5, (a7)
003302|move.w|$8(a6), -(a7)
003306|jsr|$3916.l
00330C|addq.w|#$2, a7
00330E|cmpi.w|#$43, d0
003312|bne.w|$33e8
003316|clr.w|d6
003318|move.b|$56dd.l, d0
00331E|ext.w|d0
003320|move.w|d0, d7
003322|move.b|$56dc.l, d0
003328|ext.w|d0
00332A|ext.l|d0
00332C|addi.l|#$56dc, d0
003332|movea.l|d0, a5
003334|subq.w|#$1, $e(a6)
003338|blt.w|$33d0
00333C|subq.w|#$1, d7
00333E|bge.b|$33ac
003340|moveq|#$51, d0
003342|move.b|d0, $56dc.l
003348|clr.b|$56dd.l
00334E|move.l|#$56dc, -(a7)
003354|moveq|#$a, d0
003356|move.w|d0, -(a7)
003358|jsr|$3b94.l
00335E|addq.w|#$6, a7
003360|move.w|d0, d7
003362|bge.b|$336c
003364|move.w|d7, d0
003366|ext.l|d0
003368|bra.w|$3406
00336C|moveq|#$a, d0
00336E|move.w|d0, -(a7)
003370|moveq|#$2, d0
003372|move.w|d0, -(a7)
003374|moveq|#$3, d0
003376|move.w|d0, -(a7)
003378|jsr|$3ba4.l
00337E|addq.w|#$6, a7
003380|moveq|#$2, d0
003382|move.b|d0, $56dc.l
003388|move.b|$56dd.l, d0
00338E|ext.w|d0
003390|move.w|d0, d7
003392|move.b|$56dc.l, d0
003398|ext.w|d0
00339A|ext.l|d0
00339C|addi.l|#$56dc, d0
0033A2|movea.l|d0, a5
0033A4|movea.w|d7, a0
0033A6|adda.l|a5, a0
0033A8|moveq|#$a, d0
0033AA|move.b|d0, (a0)
0033AC|move.b|(a5)+, d0
0033AE|ext.w|d0
0033B0|move.w|d0, d5
0033B2|cmpi.w|#$1a, d5
0033B6|bne.b|$33bc
0033B8|clr.w|d7
0033BA|bra.b|$33d0
0033BC|movea.l|$a(a6), a0
0033C0|addq.l|#$1, $a(a6)
0033C4|move.b|d5, (a0)
0033C6|addq.w|#$1, d6
0033C8|cmpi.w|#$a, d5
0033CC|bne.w|$3334
0033D0|move.l|a5, d0
0033D2|subi.l|#$56dc, d0
0033D8|move.b|d0, $56dc.l
0033DE|move.b|d7, $56dd.l
0033E4|move.w|d6, d0
0033E6|bra.b|$3410
0033E8|move.l|$a(a6), -(a7)
0033EC|move.w|$e(a6), d0
0033F0|ext.l|d0
0033F2|move.l|d0, -(a7)
0033F4|move.w|$8(a6), -(a7)
0033F8|moveq|#$3f, d0
0033FA|move.w|d0, -(a7)
0033FC|jsr|$3b94.l
003402|lea.l|$c(a7), a7
003406|move.l|d0, -(a7)
003408|jsr|$3a12.l
00340E|addq.w|#$4, a7
003410|movem.l|-$10(a6), d5-d7/a5
003416|unlk|a6
003418|rts|
00341A|link.w|a6, #$fff8
00341E|movem.l|d6-d7, (a7)
003422|move.l|$8(a6), d7
003426|tst.l|d7
003428|bge.b|$3432
00342A|move.l|#$ffffffff, d0
003430|bra.b|$3466
003432|tst.l|d7
003434|bne.b|$343e
003436|move.l|$ffffff04.l, d0
00343C|bra.b|$3466
00343E|addq.l|#$1, d7
003440|move.l|d7, d0
003442|andi.w|#$fffe, d0
003446|move.l|d0, d7
003448|move.l|d7, -(a7)
00344A|moveq|#$48, d0
00344C|move.w|d0, -(a7)
00344E|jsr|$3b94.l
003454|addq.w|#$6, a7
003456|move.l|d0, d6
003458|beq.b|$342a
00345A|move.l|d7, d0
00345C|add.l|d6, d0
00345E|move.l|d0, $ffffff04.l
003464|move.l|d6, d0
003466|movem.l|-$8(a6), d6-d7
00346C|unlk|a6
00346E|rts|
003470|link.w|a6, #$0
003474|move.w|$8(a6), d0
003478|ext.l|d0
00347A|move.l|d0, -(a7)
00347C|jsr|$341a.l
003482|addq.w|#$4, a7
003484|unlk|a6
003486|rts|
003488|link.w|a6, #$fff4
00348C|movem.l|d7/a4-a5, (a7)
003490|movea.l|$8(a6), a5
003494|movea.l|$c(a6), a4
003498|move.b|(a4)+, d0
00349A|ext.w|d0
00349C|move.w|d0, d7
00349E|beq.b|$34ae
0034A0|move.b|(a5)+, d1
0034A2|ext.w|d1
0034A4|move.w|d7, d0
0034A6|cmp.w|d1, d0
0034A8|beq.b|$3498
0034AA|clr.w|d0
0034AC|bra.b|$34b0
0034AE|moveq|#$1, d0
0034B0|movem.l|-$c(a6), d7/a4-a5
0034B6|unlk|a6
0034B8|rts|
0034BA|link.w|a6, #$ffc2
0034BE|movem.l|d6-d7/a3-a5, (a7)
0034C2|move.l|$4c36.l, -(a7)
0034C8|jsr|$2158.l
0034CE|addq.w|#$4, a7
0034D0|addi.w|#$87, d0
0034D4|move.w|d0, d7
0034D6|tst.l|$10(a6)
0034DA|beq.b|$3504
0034DC|movea.l|$10(a6), a3
0034E0|movea.l|(a3), a5
0034E2|move.l|a5, d0
0034E4|beq.b|$3504
0034E6|move.l|#$4c28, -(a7)
0034EC|move.l|a5, -(a7)
0034EE|jsr|$3488.l
0034F4|addq.w|#$8, a7
0034F6|tst.w|d0
0034F8|bne.b|$3500
0034FA|addq.w|#$1, d7
0034FC|tst.b|(a5)+
0034FE|bne.b|$34fa
003500|addq.l|#$4, a3
003502|bra.b|$34e0
003504|movea.l|$c(a6), a3
003508|movea.l|(a3), a5
00350A|move.l|a5, d0
00350C|beq.b|$3518
00350E|addq.w|#$1, d7
003510|tst.b|(a5)+
003512|bne.b|$350e
003514|addq.l|#$4, a3
003516|bra.b|$3508
003518|move.w|d7, d0
00351A|andi.w|#$1, d0
00351E|add.w|d0, d7
003520|move.w|d7, d0
003522|ext.l|d0
003524|move.l|d0, -(a7)
003526|moveq|#$48, d0
003528|move.w|d0, -(a7)
00352A|jsr|$3b94.l
003530|addq.w|#$6, a7
003532|movea.l|d0, a4
003534|move.l|d0, -$4(a6)
003538|bne.b|$3540
00353A|moveq|#$ff, d0
00353C|bra.w|$368c
003540|tst.l|$10(a6)
003544|beq.b|$356c
003546|movea.l|$10(a6), a3
00354A|movea.l|(a3), a5
00354C|move.l|a5, d0
00354E|beq.b|$356c
003550|move.l|#$4c28, -(a7)
003556|move.l|a5, -(a7)
003558|jsr|$3488.l
00355E|addq.w|#$8, a7
003560|tst.w|d0
003562|bne.b|$3568
003564|move.b|(a5)+, (a4)+
003566|bne.b|$3564
003568|addq.l|#$4, a3
00356A|bra.b|$354a
00356C|movea.l|#$4c28, a5
003572|move.b|(a5)+, (a4)+
003574|bne.b|$3572
003576|subq.l|#$1, a4
003578|movea.l|$4c36.l, a5
00357E|move.b|(a5)+, d0
003580|ext.w|d0
003582|move.w|d0, d6
003584|beq.b|$358a
003586|move.b|d6, (a4)+
003588|bra.b|$357e
00358A|move.b|d6, (a4)+
00358C|move.l|a4, -$c(a6)
003590|movea.l|$c(a6), a3
003594|movea.l|(a3), a5
003596|move.l|a5, d0
003598|beq.b|$35a2
00359A|move.b|(a5)+, (a4)+
00359C|bne.b|$359a
00359E|addq.l|#$4, a3
0035A0|bra.b|$3594
0035A2|clr.b|(a4)+
0035A4|move.l|a4, d0
0035A6|andi.l|#$1, d0
0035AC|beq.b|$35b0
0035AE|addq.l|#$1, a4
0035B0|move.l|a4, -$8(a6)
0035B4|moveq|#$7f, d0
0035B6|move.b|d0, (a4)+
0035B8|movea.l|-$c(a6), a5
0035BC|tst.b|(a5)+
0035BE|bne.b|$35bc
0035C0|tst.b|(a5)
0035C2|beq.b|$35ee
0035C4|move.l|-$8(a6), d0
0035C8|move.l|d0, -(a7)
0035CA|move.w|#$7f, d0
0035CE|ext.l|d0
0035D0|add.l|d0, (a7)
0035D2|move.l|(a7)+, d0
0035D4|cmp.l|a4, d0
0035D6|bls.b|$35ee
0035D8|tst.b|(a5)
0035DA|beq.b|$35e0
0035DC|move.b|(a5)+, (a4)+
0035DE|bra.b|$35c4
0035E0|addq.l|#$1, a5
0035E2|movea.l|a5, a0
0035E4|tst.b|(a0)
0035E6|beq.b|$35ee
0035E8|moveq|#$20, d0
0035EA|move.b|d0, (a4)+
0035EC|bra.b|$35c4
0035EE|move.l|-$8(a6), d0
0035F2|move.l|d0, -(a7)
0035F4|move.w|#$80, d0
0035F8|ext.l|d0
0035FA|add.l|d0, (a7)
0035FC|move.l|(a7)+, d0
0035FE|cmp.l|a4, d0
003600|bls.b|$3606
003602|clr.b|(a4)+
003604|bra.b|$35ee
003606|clr.w|-(a7)
003608|jsr|$3696.l
00360E|addq.w|#$2, a7
003610|move.l|-$4(a6), -(a7)
003614|move.l|-$8(a6), -(a7)
003618|move.l|$8(a6), -(a7)
00361C|clr.w|-(a7)
00361E|moveq|#$4b, d0
003620|move.w|d0, -(a7)
003622|jsr|$3b94.l
003628|lea.l|$10(a7), a7
00362C|move.w|d0, d7
00362E|bge.b|$3662
003630|pea.l|-$2a(a6)
003634|move.l|$8(a6), -(a7)
003638|jsr|$3726.l
00363E|addq.w|#$8, a7
003640|tst.w|d0
003642|blt.b|$3662
003644|move.l|-$4(a6), -(a7)
003648|move.l|-$8(a6), -(a7)
00364C|move.l|$8(a6), -(a7)
003650|clr.w|-(a7)
003652|moveq|#$4b, d0
003654|move.w|d0, -(a7)
003656|jsr|$3b94.l
00365C|lea.l|$10(a7), a7
003660|move.w|d0, d7
003662|moveq|#$1, d0
003664|move.w|d0, -(a7)
003666|jsr|$3696.l
00366C|addq.w|#$2, a7
00366E|move.l|-$4(a6), -(a7)
003672|moveq|#$49, d0
003674|move.w|d0, -(a7)
003676|jsr|$3b94.l
00367C|addq.w|#$6, a7
00367E|move.w|d7, d0
003680|ext.l|d0
003682|move.l|d0, -(a7)
003684|jsr|$3a12.l
00368A|addq.w|#$4, a7
00368C|movem.l|-$3e(a6), d6-d7/a3-a5
003692|unlk|a6
003694|rts|
003696|link.w|a6, #$0
00369A|unlk|a6
00369C|rts|
00369E|link.w|a6, #$fff8
0036A2|movem.l|d7/a5, (a7)
0036A6|movea.l|$8(a6), a5
0036AA|move.b|(a5)+, d0
0036AC|ext.w|d0
0036AE|ext.l|d0
0036B0|move.l|d0, d7
0036B2|cmpi.b|#$3a, (a5)
0036B6|beq.b|$36bc
0036B8|clr.w|d0
0036BA|bra.b|$371c
0036BC|subi.l|#$61, d7
0036C2|move.l|d7, d0
0036C4|cmpi.l|#$18, d0
0036CA|bcs.b|$36dc
0036CC|addi.l|#$20, d7
0036D2|move.l|d7, d0
0036D4|cmpi.l|#$18, d0
0036DA|bcc.b|$36b8
0036DC|move.w|d7, d0
0036DE|move.w|d0, $5734.l
0036E4|move.w|d7, d0
0036E6|moveq|#$1, d1
0036E8|lsl.l|d0, d1
0036EA|move.l|d1, d7
0036EC|tst.l|$5730.l
0036F2|bne.b|$3714
0036F4|moveq|#$19, d0
0036F6|move.w|d0, -(a7)
0036F8|jsr|$3b94.l
0036FE|addq.w|#$2, a7
003700|move.w|d0, -(a7)
003702|moveq|#$e, d0
003704|move.w|d0, -(a7)
003706|jsr|$3b94.l
00370C|addq.w|#$4, a7
00370E|move.l|d0, $5730.l
003714|move.l|d7, d0
003716|and.l|$5730.l, d0
00371C|movem.l|-$8(a6), d7/a5
003722|unlk|a6
003724|rts|
003726|link.w|a6, #$fff4
00372A|movem.l|d6-d7/a5, (a7)
00372E|movea.l|$c(a6), a5
003732|movea.l|#$5736, a1
003738|movea.l|a5, a0
00373A|move.w|#$1e, d0
00373E|bra.b|$3746
003740|move.b|(a1), (a0)
003742|addq.w|#$1, a0
003744|addq.w|#$1, a1
003746|dbra|d0, $3740
00374A|move.l|#$5754, -(a7)
003750|moveq|#$1a, d0
003752|move.w|d0, -(a7)
003754|jsr|$3b94.l
00375A|addq.w|#$6, a7
00375C|clr.w|d6
00375E|moveq|#$7f, d0
003760|move.w|d0, -(a7)
003762|move.l|$8(a6), -(a7)
003766|moveq|#$4e, d0
003768|move.w|d0, -(a7)
00376A|jsr|$3b94.l
003770|addq.w|#$8, a7
003772|move.w|d0, d7
003774|bge.w|$3850
003778|tst.w|d6
00377A|bne.b|$37e2
00377C|move.l|$8(a6), -(a7)
003780|jsr|$369e.l
003786|addq.w|#$4, a7
003788|tst.w|d0
00378A|bne.b|$37a0
00378C|moveq|#$19, d0
00378E|move.w|d0, -(a7)
003790|jsr|$3b94.l
003796|addq.w|#$2, a7
003798|move.w|d0, $5734.l
00379E|blt.b|$37e2
0037A0|move.w|$5734.l, -(a7)
0037A6|moveq|#$9, d0
0037A8|move.w|d0, -(a7)
0037AA|jsr|$3ba4.l
0037B0|addq.w|#$4, a7
0037B2|tst.l|d0
0037B4|ble.b|$37e2
0037B6|move.w|$5734.l, d0
0037BC|addi.w|#$61, d0
0037C0|move.b|d0, $4c2e.l
0037C6|move.w|#$ff, -(a7)
0037CA|move.l|#$4c2e, -(a7)
0037D0|moveq|#$4e, d0
0037D2|move.w|d0, -(a7)
0037D4|jsr|$3b94.l
0037DA|addq.w|#$8, a7
0037DC|addq.w|#$1, d6
0037DE|bra.w|$375e
0037E2|move.l|$8(a6), -(a7)
0037E6|jsr|$369e.l
0037EC|addq.w|#$4, a7
0037EE|tst.w|d0
0037F0|beq.b|$3802
0037F2|movea.l|$8(a6), a0
0037F6|cmpi.b|#$5c, $2(a0)
0037FC|bne.b|$3802
0037FE|addq.l|#$2, $8(a6)
003802|movea.l|$8(a6), a0
003806|cmpi.b|#$5c, (a0)
00380A|beq.b|$3816
00380C|movea.l|$8(a6), a0
003810|cmpi.b|#$2e, (a0)
003814|bne.b|$3840
003816|movea.l|$8(a6), a0
00381A|tst.b|$1(a0)
00381E|beq.b|$3836
003820|movea.l|$8(a6), a0
003824|cmpi.b|#$2e, $1(a0)
00382A|bne.b|$3840
00382C|movea.l|$8(a6), a0
003830|tst.b|$2(a0)
003834|bne.b|$3840
003836|moveq|#$10, d0
003838|move.w|d0, $4(a5)
00383C|clr.w|d0
00383E|bra.b|$38b6
003840|move.w|d7, d0
003842|ext.l|d0
003844|move.l|d0, -(a7)
003846|jsr|$3a12.l
00384C|addq.w|#$4, a7
00384E|bra.b|$38b6
003850|move.b|$5769.l, d0
003856|ext.w|d0
003858|move.w|d0, $4(a5)
00385C|move.l|$576e.l, $e(a5)
003864|move.l|$576a.l, -(a7)
00386A|jsr|$3a34.l
003870|addq.w|#$4, a7
003872|move.l|d0, $1a(a5)
003876|move.l|d0, $16(a5)
00387A|move.l|d0, $12(a5)
00387E|move.b|$5768.l, d1
003884|ext.w|d1
003886|andi.w|#$ff, d1
00388A|move.b|$5767.l, d0
003890|ext.w|d0
003892|lsl.w|#$8, d0
003894|add.w|d1, d0
003896|move.w|d0, (a5)
003898|move.b|$5764.l, d1
00389E|ext.w|d1
0038A0|andi.w|#$ff, d1
0038A4|move.b|$5763.l, d0
0038AA|ext.w|d0
0038AC|lsl.w|#$8, d0
0038AE|add.w|d1, d0
0038B0|move.w|d0, $2(a5)
0038B4|move.w|d7, d0
0038B6|movem.l|-$c(a6), d6-d7/a5
0038BC|unlk|a6
0038BE|rts|
0038C0|link.w|a6, #$fff6
0038C4|pea.l|-$a(a6)
0038C8|jsr|$439e.l
0038CE|addq.w|#$4, a7
0038D0|tst.l|$8(a6)
0038D4|beq.b|$38de
0038D6|movea.l|$8(a6), a0
0038DA|move.l|-$a(a6), (a0)
0038DE|move.l|-$a(a6), d0
0038E2|unlk|a6
0038E4|rts|
0038E6|link.w|a6, #$0
0038EA|move.l|$a(a6), -(a7)
0038EE|move.w|$e(a6), d0
0038F2|ext.l|d0
0038F4|move.l|d0, -(a7)
0038F6|move.w|$8(a6), -(a7)
0038FA|moveq|#$40, d0
0038FC|move.w|d0, -(a7)
0038FE|jsr|$3b94.l
003904|lea.l|$c(a7), a7
003908|move.l|d0, -(a7)
00390A|jsr|$3a12.l
003910|addq.w|#$4, a7
003912|unlk|a6
003914|rts|
003916|link.w|a6, #$fff8
00391A|movem.l|d7/a5, (a7)
00391E|move.w|$8(a6), d7
003922|move.w|d7, d0
003924|addq.w|#$3, d0
003926|cmpi.w|#$2, d0
00392A|bhi.b|$3948
00392C|lsl.w|#$2, d0
00392E|movea.w|d0, a0
003930|adda.l|#$4696, a0
003936|movea.l|(a0), a0
003938|jmp|(a0)
00393A|bra.b|$3966
00393C|moveq|#$50, d0
00393E|bra.b|$3966
003940|moveq|#$41, d0
003942|bra.b|$3966
003944|moveq|#$43, d0
003946|bra.b|$3966
003948|tst.w|d7
00394A|blt.b|$395a
00394C|movea.l|$4c36.l, a5
003952|subq.w|#$1, d7
003954|blt.b|$395e
003956|tst.b|(a5)+
003958|bne.b|$3952
00395A|moveq|#$ff, d0
00395C|bra.b|$3966
00395E|tst.b|(a5)
003960|beq.b|$395a
003962|move.b|(a5), d0
003964|ext.w|d0
003966|movem.l|-$8(a6), d7/a5
00396C|unlk|a6
00396E|rts|
003970|link.w|a6, #$fff8
003974|movem.l|d7/a5, (a7)
003978|move.w|$8(a6), d7
00397C|tst.w|d7
00397E|blt.b|$398e
003980|movea.l|$4c36.l, a5
003986|subq.w|#$1, d7
003988|blt.b|$3992
00398A|tst.b|(a5)+
00398C|bne.b|$3986
00398E|moveq|#$ff, d0
003990|bra.b|$399c
003992|tst.b|(a5)
003994|beq.b|$398e
003996|move.w|$a(a6), d0
00399A|move.b|d0, (a5)
00399C|movem.l|-$8(a6), d7/a5
0039A2|unlk|a6
0039A4|rts|
0039A6|link.w|a6, #$fff8
0039AA|movem.l|d7/a5, (a7)
0039AE|move.w|$8(a6), d7
0039B2|move.w|d7, d0
0039B4|addq.w|#$3, d0
0039B6|cmpi.w|#$2, d0
0039BA|bhi.b|$3a06
0039BC|lsl.w|#$2, d0
0039BE|movea.w|d0, a0
0039C0|adda.l|#$46a2, a0
0039C6|movea.l|(a0), a0
0039C8|jmp|(a0)
0039CA|movea.l|$4c36.l, a5
0039D0|move.b|(a5), d1
0039D2|ext.w|d1
0039D4|move.w|d7, d0
0039D6|cmp.w|d1, d0
0039D8|beq.b|$39e6
0039DA|tst.b|(a5)
0039DC|bne.b|$39e2
0039DE|moveq|#$dd, d0
0039E0|bra.b|$3a08
0039E2|addq.l|#$1, a5
0039E4|bra.b|$39d0
0039E6|move.l|a5, d0
0039E8|sub.l|$4c36.l, d0
0039EE|move.w|d0, -(a7)
0039F0|jsr|$3168.l
0039F6|addq.w|#$2, a7
0039F8|bra.b|$3a08
0039FA|moveq|#$43, d7
0039FC|bra.b|$39ca
0039FE|moveq|#$41, d7
003A00|bra.b|$39ca
003A02|moveq|#$50, d7
003A04|bra.b|$39ca
003A06|moveq|#$db, d0
003A08|movem.l|-$8(a6), d7/a5
003A0E|unlk|a6
003A10|rts|
003A12|link.w|a6, #$0
003A16|tst.l|$8(a6)
003A1A|bge.b|$3a2c
003A1C|move.l|$8(a6), d0
003A20|neg.l|d0
003A22|move.w|d0, $46ae.l
003A28|moveq|#$ff, d0
003A2A|bra.b|$3a30
003A2C|move.l|$8(a6), d0
003A30|unlk|a6
003A32|rts|
003A34|link.w|a6, #$fff0
003A38|movem.l|d3/d5-d7, (a7)
003A3C|move.l|$8(a6), d0
003A40|andi.l|#$ffff, d0
003A46|move.w|d0, d7
003A48|move.w|d7, d0
003A4A|andi.w|#$fe00, d0
003A4E|lsr.w|#$8, d0
003A50|lsr.w|#$1, d0
003A52|addi.w|#$a, d0
003A56|move.w|d0, d6
003A58|move.l|#$1e13380, -(a7)
003A5E|clr.l|d0
003A60|move.w|d6, d0
003A62|move.l|d0, -(a7)
003A64|jsr|$3be0.l
003A6A|addq.w|#$8, a7
003A6C|move.l|d0, d5
003A6E|move.w|d7, d0
003A70|andi.w|#$1e0, d0
003A74|lsr.w|#$5, d0
003A76|addi.w|#$ffff, d0
003A7A|swap|d0
003A7C|clr.w|d0
003A7E|swap|d0
003A80|lsl.l|#$2, d0
003A82|movea.l|d0, a0
003A84|adda.l|#$4c58, a0
003A8A|move.l|(a0), d0
003A8C|add.l|d0, d5
003A8E|move.l|#$15180, -(a7)
003A94|addq.w|#$1, d6
003A96|move.w|d6, d1
003A98|lsr.w|#$2, d1
003A9A|move.w|d7, d0
003A9C|andi.w|#$1f, d0
003AA0|add.w|d1, d0
003AA2|addi.w|#$ffff, d0
003AA6|swap|d0
003AA8|clr.w|d0
003AAA|swap|d0
003AAC|move.l|d0, -(a7)
003AAE|jsr|$3be0.l
003AB4|addq.w|#$8, a7
003AB6|add.l|d0, d5
003AB8|addq.w|#$1, d6
003ABA|move.w|d6, d0
003ABC|andi.w|#$3, d0
003AC0|bne.b|$3ad6
003AC2|move.w|d7, d0
003AC4|andi.w|#$1e0, d0
003AC8|lsr.w|#$5, d0
003ACA|cmpi.w|#$2, d0
003ACE|bls.b|$3ad6
003AD0|addi.l|#$15180, d5
003AD6|move.l|$8(a6), d0
003ADA|asr.l|#$8, d0
003ADC|asr.l|#$8, d0
003ADE|andi.l|#$ffff, d0
003AE4|move.w|d0, d7
003AE6|move.w|d7, d0
003AE8|andi.w|#$1f, d0
003AEC|lsl.w|#$1, d0
003AEE|move.w|d7, d3
003AF0|andi.w|#$7e0, d3
003AF4|lsr.w|#$5, d3
003AF6|mulu.w|#$3c, d3
003AFA|add.w|d0, d3
003AFC|move.l|#$e10, -(a7)
003B02|move.w|d7, d0
003B04|andi.w|#$f800, d0
003B08|lsr.w|#$8, d0
003B0A|lsr.w|#$3, d0
003B0C|swap|d0
003B0E|clr.w|d0
003B10|swap|d0
003B12|move.l|d0, -(a7)
003B14|jsr|$3be0.l
003B1A|addq.w|#$8, a7
003B1C|move.w|d3, -(a7)
003B1E|clr.w|-(a7)
003B20|add.l|(a7)+, d0
003B22|add.l|d0, d5
003B24|move.l|d5, d0
003B26|movem.l|-$10(a6), d3/d5-d7
003B2C|unlk|a6
003B2E|rts|
003B30|link.w|a6, #$fff8
003B34|movem.l|d7/a5, (a7)
003B38|pea.l|$8(a6)
003B3C|jsr|$4052.l
003B42|addq.w|#$4, a7
003B44|movea.l|d0, a5
003B46|move.w|(a5), d2
003B48|asr.w|#$1, d2
003B4A|move.w|$2(a5), d1
003B4E|lsl.w|#$5, d1
003B50|move.w|$4(a5), d0
003B54|lsl.w|#$8, d0
003B56|lsl.w|#$3, d0
003B58|add.w|d1, d0
003B5A|add.w|d2, d0
003B5C|ext.l|d0
003B5E|move.l|d0, d7
003B60|moveq|#$10, d0
003B62|move.l|d7, d1
003B64|lsl.l|d0, d1
003B66|move.l|d1, d7
003B68|addq.w|#$1, $8(a5)
003B6C|move.w|$8(a5), d1
003B70|lsl.w|#$5, d1
003B72|move.w|$a(a5), d0
003B76|subi.w|#$50, d0
003B7A|lsl.w|#$8, d0
003B7C|lsl.w|#$1, d0
003B7E|add.w|d1, d0
003B80|add.w|$6(a5), d0
003B84|ext.l|d0
003B86|add.l|d0, d7
003B88|move.l|d7, d0
003B8A|movem.l|-$8(a6), d7/a5
003B90|unlk|a6
003B92|rts|
003B94|move.l|(a7)+, $5780.l
003B9A|trap|#$1
003B9C|movea.l|$5780.l, a0
003BA2|jmp|(a0)
003BA4|move.l|(a7)+, $5784.l
003BAA|trap|#$d
003BAC|movea.l|$5784.l, a0
003BB2|jmp|(a0)
003BB4|movea.l|$8(a7), a1
003BB8|bra.b|$3bbe
003BBA|lea.l|$8(a7), a1
003BBE|movem.l|d2-d3, -(a7)
003BC2|move.l|$c(a7), d1
003BC6|move.l|(a1), d2
003BC8|lea.l|$3bd2(pc), a0
003BCC|jmp|$449c.l
003BD2|movem.l|(a7)+, d2-d3
003BD6|rts|
003BD8|movea.l|$8(a7), a0
003BDC|move.l|(a0), d1
003BDE|bra.b|$3be4
003BE0|move.l|$8(a7), d1
003BE4|movem.l|d2-d3, -(a7)
003BE8|move.l|$c(a7), d2
003BEC|lea.l|$3bf6(pc), a0
003BF0|jmp|$44c6.l
003BF6|movem.l|(a7)+, d2-d3
003BFA|rts|
003BFC|movea.l|$8(a7), a1
003C00|bra.b|$3c06
003C02|lea.l|$8(a7), a1
003C06|movem.l|d2-d3, -(a7)
003C0A|move.l|(a1), d2
003C0C|move.l|$c(a7), d1
003C10|lea.l|$3c1a(pc), a0
003C14|jmp|$449c.l
003C1A|move.l|d1, d0
003C1C|movem.l|(a7)+, d2-d3
003C20|rts|
003C22|link.w|a6, #$fff8
003C26|movem.l|a4-a5, (a7)
003C2A|move.w|$4d58.l, d0
003C30|addq.w|#$1, $4d58.l
003C36|tst.w|d0
003C38|bgt.w|$3cf2
003C3C|move.l|#$4d5a, -(a7)
003C42|jsr|$1c68.l
003C48|addq.w|#$4, a7
003C4A|movea.l|d0, a5
003C4C|move.l|a5, d0
003C4E|beq.w|$3cf2
003C52|clr.l|$4c8c.l
003C58|movea.l|#$4c90, a4
003C5E|tst.b|(a5)
003C60|beq.b|$3c74
003C62|cmpi.b|#$3a, (a5)
003C66|beq.b|$3c74
003C68|cmpa.l|#$4caf, a4
003C6E|bcc.b|$3c74
003C70|move.b|(a5)+, (a4)+
003C72|bra.b|$3c5e
003C74|clr.b|(a4)+
003C76|tst.b|(a5)
003C78|beq.b|$3c80
003C7A|cmpi.b|#$3a, (a5)+
003C7E|bne.b|$3c76
003C80|moveq|#$3c, d0
003C82|move.l|d0, -(a7)
003C84|move.l|a5, -(a7)
003C86|jsr|$44e4.l
003C8C|addq.w|#$4, a7
003C8E|ext.l|d0
003C90|move.l|d0, -(a7)
003C92|jsr|$4438.l
003C98|addq.w|#$8, a7
003C9A|move.l|d0, $4c8c.l
003CA0|tst.b|(a5)
003CA2|beq.b|$3caa
003CA4|cmpi.b|#$3a, (a5)+
003CA8|bne.b|$3ca0
003CAA|movea.l|#$4cb0, a4
003CB0|tst.b|(a5)
003CB2|beq.b|$3cc6
003CB4|cmpi.b|#$3a, (a5)
003CB8|beq.b|$3cc6
003CBA|cmpa.l|#$4ccf, a4
003CC0|bcc.b|$3cc6
003CC2|move.b|(a5)+, (a4)+
003CC4|bra.b|$3cb0
003CC6|clr.b|(a4)+
003CC8|tst.b|(a5)
003CCA|beq.b|$3cd2
003CCC|cmpi.b|#$3a, (a5)+
003CD0|bne.b|$3cc8
003CD2|tst.b|$4cb0.l
003CD8|beq.b|$3cf2
003CDA|move.l|#$4cd0, -(a7)
003CE0|jsr|$3cfc.l
003CE6|addq.w|#$4, a7
003CE8|move.l|a5, -(a7)
003CEA|jsr|$3cfc.l
003CF0|addq.w|#$4, a7
003CF2|movem.l|-$8(a6), a4-a5
003CF8|unlk|a6
003CFA|rts|
003CFC|link.w|a6, #$fffc
003D00|movem.l|a5, (a7)
003D04|movea.l|$8(a6), a5
003D08|tst.b|(a5)
003D0A|beq.b|$3d5e
003D0C|move.l|a5, -(a7)
003D0E|jsr|$44e4.l
003D14|addq.w|#$4, a7
003D16|move.b|d0, $4cec.l
003D1C|tst.b|(a5)
003D1E|beq.b|$3d26
003D20|cmpi.b|#$2e, (a5)+
003D24|bne.b|$3d1c
003D26|move.l|a5, -(a7)
003D28|jsr|$44e4.l
003D2E|addq.w|#$4, a7
003D30|subq.w|#$1, d0
003D32|move.b|d0, $4ceb.l
003D38|tst.b|(a5)
003D3A|beq.b|$3d42
003D3C|cmpi.b|#$2e, (a5)+
003D40|bne.b|$3d38
003D42|move.l|a5, -(a7)
003D44|jsr|$44e4.l
003D4A|addq.w|#$4, a7
003D4C|subq.w|#$1, d0
003D4E|move.b|d0, $4cea.l
003D54|tst.b|(a5)
003D56|beq.b|$3d5e
003D58|cmpi.b|#$3a, (a5)+
003D5C|bne.b|$3d54
003D5E|tst.b|(a5)
003D60|beq.b|$3db4
003D62|move.l|a5, -(a7)
003D64|jsr|$44e4.l
003D6A|addq.w|#$4, a7
003D6C|move.b|d0, $4cf0.l
003D72|tst.b|(a5)
003D74|beq.b|$3d7c
003D76|cmpi.b|#$2e, (a5)+
003D7A|bne.b|$3d72
003D7C|move.l|a5, -(a7)
003D7E|jsr|$44e4.l
003D84|addq.w|#$4, a7
003D86|subq.w|#$1, d0
003D88|move.b|d0, $4cef.l
003D8E|tst.b|(a5)
003D90|beq.b|$3d98
003D92|cmpi.b|#$2e, (a5)+
003D96|bne.b|$3d8e
003D98|move.l|a5, -(a7)
003D9A|jsr|$44e4.l
003DA0|addq.w|#$4, a7
003DA2|subq.w|#$1, d0
003DA4|move.b|d0, $4cee.l
003DAA|tst.b|(a5)
003DAC|beq.b|$3db4
003DAE|cmpi.b|#$3a, (a5)+
003DB2|bne.b|$3daa
003DB4|tst.b|(a5)
003DB6|beq.b|$3dd2
003DB8|move.l|a5, -(a7)
003DBA|jsr|$44e4.l
003DC0|addq.w|#$4, a7
003DC2|move.b|d0, $4cf2.l
003DC8|tst.b|(a5)
003DCA|beq.b|$3dd2
003DCC|cmpi.b|#$3a, (a5)+
003DD0|bne.b|$3dc8
003DD2|tst.b|(a5)
003DD4|beq.b|$3dea
003DD6|move.l|a5, -(a7)
003DD8|jsr|$44e4.l
003DDE|addq.w|#$4, a7
003DE0|muls.w|#$3c, d0
003DE4|move.w|d0, $4d56.l
003DEA|movem.l|-$4(a6), a5
003DF0|unlk|a6
003DF2|rts|
003DF4|link.w|a6, #$0
003DF8|move.l|$8(a6), -(a7)
003DFC|jsr|$3e12.l
003E02|addq.w|#$4, a7
003E04|move.l|d0, -(a7)
003E06|jsr|$3e84.l
003E0C|addq.w|#$4, a7
003E0E|unlk|a6
003E10|rts|
003E12|link.w|a6, #$fffc
003E16|jsr|$3c22.l
003E1C|movea.l|$8(a6), a0
003E20|move.l|(a0), d0
003E22|sub.l|$4c8c.l, d0
003E28|move.l|d0, -$4(a6)
003E2C|pea.l|-$4(a6)
003E30|jsr|$4052.l
003E36|addq.w|#$4, a7
003E38|jsr|$4256.l
003E3E|tst.w|d0
003E40|beq.b|$3e74
003E42|move.w|$4d56.l, d1
003E48|ext.l|d1
003E4A|movea.l|$8(a6), a0
003E4E|move.l|(a0), d0
003E50|sub.l|$4c8c.l, d0
003E56|add.l|d1, d0
003E58|move.l|d0, -$4(a6)
003E5C|pea.l|-$4(a6)
003E60|jsr|$4052.l
003E66|addq.w|#$4, a7
003E68|move.w|$4d56.l, $5798.l
003E72|bra.b|$3e7a
003E74|clr.w|$5798.l
003E7A|move.l|#$5788, d0
003E80|unlk|a6
003E82|rts|
003E84|link.w|a6, #$fff4
003E88|movem.l|d7/a4-a5, (a7)
003E8C|movea.l|#$4cf4, a5
003E92|movea.l|$8(a6), a0
003E96|move.w|$c(a0), d0
003E9A|move.w|d0, d7
003E9C|cmpi.w|#$7, d0
003EA0|bcs.b|$3ea4
003EA2|clr.w|d7
003EA4|move.w|d7, d0
003EA6|mulu.w|#$3, d0
003EAA|swap|d0
003EAC|clr.w|d0
003EAE|swap|d0
003EB0|addi.l|#$4d0e, d0
003EB6|movea.l|d0, a4
003EB8|move.b|(a4)+, (a5)+
003EBA|move.b|(a4)+, (a5)+
003EBC|move.b|(a4)+, (a5)+
003EBE|moveq|#$20, d0
003EC0|move.b|d0, (a5)+
003EC2|movea.l|$8(a6), a0
003EC6|move.w|$8(a0), d0
003ECA|move.w|d0, d7
003ECC|cmpi.w|#$c, d0
003ED0|bcs.b|$3ed4
003ED2|clr.w|d7
003ED4|move.w|d7, d0
003ED6|mulu.w|#$3, d0
003EDA|swap|d0
003EDC|clr.w|d0
003EDE|swap|d0
003EE0|addi.l|#$4d24, d0
003EE6|movea.l|d0, a4
003EE8|move.b|(a4)+, (a5)+
003EEA|move.b|(a4)+, (a5)+
003EEC|move.b|(a4)+, (a5)+
003EEE|moveq|#$20, d0
003EF0|move.b|d0, (a5)+
003EF2|movea.l|$8(a6), a0
003EF6|move.w|$6(a0), d0
003EFA|move.w|d0, d7
003EFC|cmpi.w|#$a, d0
003F00|bcs.b|$3f14
003F02|move.w|d7, d0
003F04|andi.l|#$ffff, d0
003F0A|divu.w|#$a, d0
003F0E|addi.w|#$30, d0
003F12|bra.b|$3f16
003F14|moveq|#$20, d0
003F16|move.b|d0, (a5)+
003F18|move.w|d7, d0
003F1A|andi.l|#$ffff, d0
003F20|divu.w|#$a, d0
003F24|swap|d0
003F26|addi.w|#$30, d0
003F2A|move.b|d0, (a5)+
003F2C|moveq|#$20, d0
003F2E|move.b|d0, (a5)+
003F30|movea.l|$8(a6), a0
003F34|move.w|$4(a0), d0
003F38|move.w|d0, d7
003F3A|andi.l|#$ffff, d0
003F40|divu.w|#$a, d0
003F44|addi.w|#$30, d0
003F48|move.b|d0, (a5)+
003F4A|move.w|d7, d0
003F4C|andi.l|#$ffff, d0
003F52|divu.w|#$a, d0
003F56|swap|d0
003F58|addi.w|#$30, d0
003F5C|move.b|d0, (a5)+
003F5E|moveq|#$3a, d0
003F60|move.b|d0, (a5)+
003F62|movea.l|$8(a6), a0
003F66|move.w|$2(a0), d0
003F6A|move.w|d0, d7
003F6C|andi.l|#$ffff, d0
003F72|divu.w|#$a, d0
003F76|addi.w|#$30, d0
003F7A|move.b|d0, (a5)+
003F7C|move.w|d7, d0
003F7E|andi.l|#$ffff, d0
003F84|divu.w|#$a, d0
003F88|swap|d0
003F8A|addi.w|#$30, d0
003F8E|move.b|d0, (a5)+
003F90|moveq|#$3a, d0
003F92|move.b|d0, (a5)+
003F94|movea.l|$8(a6), a0
003F98|move.w|(a0), d0
003F9A|move.w|d0, d7
003F9C|andi.l|#$ffff, d0
003FA2|divu.w|#$a, d0
003FA6|addi.w|#$30, d0
003FAA|move.b|d0, (a5)+
003FAC|move.w|d7, d0
003FAE|andi.l|#$ffff, d0
003FB4|divu.w|#$a, d0
003FB8|swap|d0
003FBA|addi.w|#$30, d0
003FBE|move.b|d0, (a5)+
003FC0|moveq|#$20, d0
003FC2|move.b|d0, (a5)+
003FC4|movea.l|$8(a6), a0
003FC8|move.w|$a(a0), d0
003FCC|addi.w|#$76c, d0
003FD0|move.w|d0, d7
003FD2|move.w|d7, d0
003FD4|andi.l|#$ffff, d0
003FDA|divu.w|#$3e8, d0
003FDE|addi.w|#$30, d0
003FE2|move.b|d0, (a5)+
003FE4|move.w|d7, d0
003FE6|andi.l|#$ffff, d0
003FEC|divu.w|#$3e8, d0
003FF0|swap|d0
003FF2|move.w|d0, d7
003FF4|move.w|d7, d0
003FF6|andi.l|#$ffff, d0
003FFC|divu.w|#$64, d0
004000|addi.w|#$30, d0
004004|move.b|d0, (a5)+
004006|move.w|d7, d0
004008|andi.l|#$ffff, d0
00400E|divu.w|#$64, d0
004012|swap|d0
004014|move.w|d0, d7
004016|move.w|d7, d0
004018|andi.l|#$ffff, d0
00401E|divu.w|#$a, d0
004022|addi.w|#$30, d0
004026|move.b|d0, (a5)+
004028|move.w|d7, d0
00402A|andi.l|#$ffff, d0
004030|divu.w|#$a, d0
004034|swap|d0
004036|addi.w|#$30, d0
00403A|move.b|d0, (a5)+
00403C|moveq|#$a, d0
00403E|move.b|d0, (a5)+
004040|clr.b|(a5)+
004042|move.l|#$4cf4, d0
004048|movem.l|-$c(a6), d7/a4-a5
00404E|unlk|a6
004050|rts|
004052|link.w|a6, #$ffec
004056|movem.l|a5, (a7)
00405A|movea.l|$8(a6), a0
00405E|move.l|(a0), d0
004060|move.l|d0, -$4(a6)
004064|bge.b|$406a
004066|clr.l|-$4(a6)
00406A|move.l|#$15180, -(a7)
004070|move.l|-$4(a6), -(a7)
004074|jsr|$43f2.l
00407A|addq.w|#$8, a7
00407C|move.w|d0, -$6(a6)
004080|move.l|#$15180, -(a7)
004086|move.l|-$4(a6), -(a7)
00408A|jsr|$446c.l
004090|addq.w|#$8, a7
004092|move.l|d0, -$a(a6)
004096|move.l|#$e10, -(a7)
00409C|move.l|-$a(a6), -(a7)
0040A0|jsr|$43f2.l
0040A6|addq.w|#$8, a7
0040A8|move.w|d0, $578c.l
0040AE|move.l|#$e10, -(a7)
0040B4|move.l|-$a(a6), -(a7)
0040B8|jsr|$446c.l
0040BE|addq.w|#$8, a7
0040C0|move.l|d0, -$a(a6)
0040C4|moveq|#$3c, d0
0040C6|move.l|d0, -(a7)
0040C8|move.l|-$a(a6), -(a7)
0040CC|jsr|$43f2.l
0040D2|addq.w|#$8, a7
0040D4|move.w|d0, $578a.l
0040DA|moveq|#$3c, d0
0040DC|move.l|d0, -(a7)
0040DE|move.l|-$a(a6), -(a7)
0040E2|jsr|$446c.l
0040E8|addq.w|#$8, a7
0040EA|move.w|d0, $5788.l
0040F0|move.w|-$6(a6), d0
0040F4|addq.w|#$4, d0
0040F6|andi.l|#$ffff, d0
0040FC|divu.w|#$7, d0
004100|swap|d0
004102|move.w|d0, -$10(a6)
004106|move.w|#$7b2, -$c(a6)
00410C|move.w|-$c(a6), -(a7)
004110|jsr|$41cc.l
004116|addq.w|#$2, a7
004118|tst.w|d0
00411A|beq.b|$4122
00411C|move.w|#$16e, d0
004120|bra.b|$4126
004122|move.w|#$16d, d0
004126|move.w|d0, -$e(a6)
00412A|move.w|-$6(a6), d0
00412E|cmp.w|-$e(a6), d0
004132|bcs.b|$4142
004134|addq.w|#$1, -$c(a6)
004138|move.w|-$e(a6), d0
00413C|sub.w|d0, -$6(a6)
004140|bra.b|$410c
004142|move.w|-$c(a6), d0
004146|subi.w|#$76c, d0
00414A|move.w|d0, $5792.l
004150|move.w|-$6(a6), $5796.l
004158|move.w|-$10(a6), $5794.l
004160|move.w|-$c(a6), -(a7)
004164|jsr|$41cc.l
00416A|addq.w|#$2, a7
00416C|tst.w|d0
00416E|beq.b|$4174
004170|moveq|#$1d, d0
004172|bra.b|$4176
004174|moveq|#$1c, d0
004176|move.b|d0, $4d4b.l
00417C|movea.l|#$4d4a, a5
004182|cmpa.l|#$4d56, a5
004188|bcc.b|$41a2
00418A|move.b|(a5), d1
00418C|ext.w|d1
00418E|move.w|-$6(a6), d0
004192|cmp.w|d1, d0
004194|bcs.b|$41a2
004196|move.b|(a5), d0
004198|ext.w|d0
00419A|sub.w|d0, -$6(a6)
00419E|addq.l|#$1, a5
0041A0|bra.b|$4182
0041A2|move.l|a5, d0
0041A4|subi.l|#$4d4a, d0
0041AA|move.w|d0, $5790.l
0041B0|move.w|-$6(a6), d0
0041B4|addq.w|#$1, d0
0041B6|move.w|d0, $578e.l
0041BC|move.l|#$5788, d0
0041C2|movem.l|-$14(a6), a5
0041C8|unlk|a6
0041CA|rts|
0041CC|link.w|a6, #$fffc
0041D0|movem.l|d7, (a7)
0041D4|move.w|$8(a6), d7
0041D8|move.w|d7, d0
0041DA|ext.l|d0
0041DC|divs.w|#$fa0, d0
0041E0|swap|d0
0041E2|tst.w|d0
0041E4|beq.b|$4214
0041E6|move.w|d7, d0
0041E8|ext.l|d0
0041EA|divs.w|#$190, d0
0041EE|swap|d0
0041F0|tst.w|d0
0041F2|beq.b|$4210
0041F4|move.w|d7, d0
0041F6|ext.l|d0
0041F8|divs.w|#$64, d0
0041FC|swap|d0
0041FE|tst.w|d0
004200|beq.b|$4214
004202|move.w|d7, d0
004204|ext.l|d0
004206|divs.w|#$4, d0
00420A|swap|d0
00420C|tst.w|d0
00420E|bne.b|$4214
004210|moveq|#$1, d0
004212|bra.b|$4216
004214|clr.w|d0
004216|movem.l|-$4(a6), d7
00421C|unlk|a6
00421E|rts|
004220|link.w|a6, #$0
004224|cmpi.w|#$1, $8(a6)
00422A|bne.b|$4244
00422C|move.w|$a(a6), -(a7)
004230|jsr|$41cc.l
004236|addq.w|#$2, a7
004238|tst.w|d0
00423A|beq.b|$4240
00423C|moveq|#$1d, d0
00423E|bra.b|$4252
004240|moveq|#$1c, d0
004242|bra.b|$4252
004244|movea.w|$8(a6), a0
004248|adda.l|#$4d4a, a0
00424E|move.b|(a0), d0
004250|ext.w|d0
004252|unlk|a6
004254|rts|
004256|link.w|a6, #$fffc
00425A|movem.l|d7, (a7)
00425E|tst.b|$4cb0.l
004264|beq.w|$431e
004268|move.b|$4cea.l, d1
00426E|ext.w|d1
004270|move.w|$5790.l, d0
004276|cmp.w|d1, d0
004278|blt.w|$431e
00427C|move.b|$4cea.l, d1
004282|ext.w|d1
004284|move.w|$5790.l, d0
00428A|cmp.w|d1, d0
00428C|bne.b|$42c6
00428E|move.l|#$4cea, -(a7)
004294|jsr|$432a.l
00429A|addq.w|#$4, a7
00429C|move.w|d0, d7
00429E|cmp.w|$578e.l, d7
0042A4|beq.b|$42b2
0042A6|cmp.w|$578e.l, d7
0042AC|bge.b|$431e
0042AE|moveq|#$1, d0
0042B0|bra.b|$4320
0042B2|move.b|$4cf2.l, d1
0042B8|ext.w|d1
0042BA|move.w|$578c.l, d0
0042C0|cmp.w|d1, d0
0042C2|blt.b|$431e
0042C4|bra.b|$42ae
0042C6|move.b|$4cee.l, d1
0042CC|ext.w|d1
0042CE|move.w|$5790.l, d0
0042D4|cmp.w|d1, d0
0042D6|blt.b|$42ae
0042D8|move.b|$4cee.l, d1
0042DE|ext.w|d1
0042E0|move.w|$5790.l, d0
0042E6|cmp.w|d1, d0
0042E8|bne.b|$431e
0042EA|move.l|#$4cee, -(a7)
0042F0|jsr|$432a.l
0042F6|addq.w|#$4, a7
0042F8|move.w|d0, d7
0042FA|cmp.w|$578e.l, d7
004300|beq.b|$430c
004302|cmp.w|$578e.l, d7
004308|ble.b|$431e
00430A|bra.b|$42ae
00430C|move.b|$4cf2.l, d0
004312|ext.w|d0
004314|subq.w|#$1, d0
004316|cmp.w|$578c.l, d0
00431C|bgt.b|$42ae
00431E|clr.w|d0
004320|movem.l|-$4(a6), d7
004326|unlk|a6
004328|rts|
00432A|link.w|a6, #$fff4
00432E|movem.l|d6-d7/a5, (a7)
004332|movea.l|$8(a6), a5
004336|move.b|$2(a5), d0
00433A|ext.w|d0
00433C|move.w|d0, d6
00433E|bne.b|$4348
004340|move.b|$1(a5), d0
004344|ext.w|d0
004346|bra.b|$4394
004348|move.b|$1(a5), d1
00434C|ext.w|d1
00434E|move.w|$578e.l, d0
004354|sub.w|$5794.l, d0
00435A|add.w|d1, d0
00435C|move.w|d0, d7
00435E|tst.w|d6
004360|ble.b|$4372
004362|tst.w|d7
004364|ble.b|$436a
004366|subq.w|#$7, d7
004368|bra.b|$4362
00436A|addq.w|#$7, d7
00436C|subq.w|#$1, d6
00436E|bgt.b|$436a
004370|bra.b|$4392
004372|movea.w|$5790.l, a0
004378|adda.l|#$4d4a, a0
00437E|move.b|(a0), d1
004380|ext.w|d1
004382|move.w|d7, d0
004384|cmp.w|d1, d0
004386|bge.b|$438c
004388|addq.w|#$7, d7
00438A|bra.b|$4372
00438C|subq.w|#$7, d7
00438E|addq.w|#$1, d6
004390|blt.b|$438c
004392|move.w|d7, d0
004394|movem.l|-$c(a6), d6-d7/a5
00439A|unlk|a6
00439C|rts|
00439E|link.w|a6, #$fffc
0043A2|movem.l|a5, (a7)
0043A6|movea.l|$8(a6), a5
0043AA|moveq|#$2c, d0
0043AC|move.w|d0, -(a7)
0043AE|jsr|$3b94.l
0043B4|addq.w|#$2, a7
0043B6|lsl.l|#$8, d0
0043B8|lsl.l|#$8, d0
0043BA|move.l|d0, (a5)
0043BC|moveq|#$2a, d0
0043BE|move.w|d0, -(a7)
0043C0|jsr|$3b94.l
0043C6|addq.w|#$2, a7
0043C8|add.l|d0, (a5)
0043CA|move.l|(a5), -(a7)
0043CC|jsr|$3a34.l
0043D2|addq.w|#$4, a7
0043D4|move.l|d0, (a5)
0043D6|clr.w|$4(a5)
0043DA|clr.w|$6(a5)
0043DE|clr.w|$8(a5)
0043E2|movem.l|-$4(a6), a5
0043E8|unlk|a6
0043EA|rts|
0043EC|movea.l|$8(a7), a1
0043F0|bra.b|$43f6
0043F2|lea.l|$8(a7), a1
0043F6|movem.l|d2-d3, -(a7)
0043FA|move.l|$c(a7), d1
0043FE|bpl.b|$4402
004400|neg.l|d1
004402|move.l|(a1), d2
004404|bpl.b|$4408
004406|neg.l|d2
004408|lea.l|$4412(pc), a0
00440C|jmp|$449c.l
004412|tst.b|$c(a7)
004416|bpl.b|$4424
004418|tst.l|d1
00441A|beq.b|$441e
00441C|addq.l|#$1, d0
00441E|tst.b|(a1)
004420|bmi.b|$442a
004422|bra.b|$4428
004424|tst.b|(a1)
004426|bpl.b|$442a
004428|neg.l|d0
00442A|movem.l|(a7)+, d2-d3
00442E|rts|
004430|movea.l|$8(a7), a0
004434|move.l|(a0), d1
004436|bra.b|$443c
004438|move.l|$8(a7), d1
00443C|movem.l|d2-d4, -(a7)
004440|move.l|d1, d4
004442|bpl.b|$4446
004444|neg.l|d1
004446|move.l|$10(a7), d2
00444A|bpl.b|$4450
00444C|neg.l|d2
00444E|not.l|d4
004450|lea.l|$445a(pc), a0
004454|jmp|$44c6.l
00445A|tst.l|d4
00445C|bpl.b|$4460
00445E|neg.l|d0
004460|movem.l|(a7)+, d2-d4
004464|rts|
004466|movea.l|$8(a7), a1
00446A|bra.b|$4470
00446C|lea.l|$8(a7), a1
004470|movem.l|d2-d3, -(a7)
004474|move.l|(a1), d2
004476|bpl.b|$447a
004478|neg.l|d2
00447A|move.l|$c(a7), d1
00447E|lea.l|$4488(pc), a0
004482|jmp|$449c.l
004488|move.l|d1, d0
00448A|beq.b|$4496
00448C|tst.b|$c(a7)
004490|bpl.b|$4496
004492|sub.l|d0, d2
004494|move.l|d2, d0
004496|movem.l|(a7)+, d2-d3
00449A|rts|
00449C|moveq|#$ff, d0
00449E|tst.l|d2
0044A0|bne.b|$44a8
0044A2|moveq|#$0, d0
0044A4|jmp|(a0)
0044A6|lsr.l|#$1, d0
0044A8|lsl.l|#$1, d2
0044AA|bcc.b|$44a6
0044AC|roxr.l|#$1, d2
0044AE|cmp.l|d2, d1
0044B0|bcs.b|$44ba
0044B2|sub.l|d2, d1
0044B4|lsl.l|#$1, d0
0044B6|bcc.b|$44ac
0044B8|bra.b|$44c2
0044BA|ori.b|#$10, ccr
0044BE|roxl.l|#$1, d0
0044C0|bcc.b|$44ac
0044C2|not.l|d0
0044C4|jmp|(a0)
0044C6|move.w|d1, d0
0044C8|mulu.w|d2, d0
0044CA|move.l|d1, d3
0044CC|swap|d3
0044CE|mulu.w|d2, d3
0044D0|swap|d3
0044D2|clr.w|d3
0044D4|add.l|d3, d0
0044D6|move.l|d2, d3
0044D8|swap|d3
0044DA|mulu.w|d1, d3
0044DC|swap|d3
0044DE|clr.w|d3
0044E0|add.l|d3, d0
0044E2|jmp|(a0)
0044E4|link.w|a6, #$fff0
0044E8|movem.l|d5-d7/a5, (a7)
0044EC|movea.l|$8(a6), a5
0044F0|clr.w|d5
0044F2|clr.w|d7
0044F4|move.b|(a5), d0
0044F6|ext.w|d0
0044F8|move.w|d0, d6
0044FA|cmpi.w|#$20, d0
0044FE|beq.b|$4506
004500|cmpi.w|#$9, d6
004504|bne.b|$450a
004506|addq.l|#$1, a5
004508|bra.b|$44f4
00450A|cmpi.w|#$2d, d6
00450E|bne.b|$4514
004510|moveq|#$1, d5
004512|bra.b|$451a
004514|cmpi.w|#$2b, d6
004518|bne.b|$451c
00451A|addq.l|#$1, a5
00451C|move.b|(a5)+, d0
00451E|ext.w|d0
004520|move.w|d0, d6
004522|cmpi.w|#$30, d0
004526|blt.b|$4540
004528|cmpi.w|#$39, d6
00452C|bgt.b|$4540
00452E|move.w|d6, d1
004530|subi.w|#$30, d1
004534|move.w|d7, d0
004536|muls.w|#$a, d0
00453A|sub.w|d1, d0
00453C|move.w|d0, d7
00453E|bra.b|$451c
004540|tst.w|d5
004542|bne.b|$454a
004544|move.w|d7, d0
004546|neg.w|d0
004548|move.w|d0, d7
00454A|move.w|d7, d0
00454C|movem.l|-$10(a6), d5-d7/a5
004552|unlk|a6
004554|rts|