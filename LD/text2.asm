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
000046|move.l|a3, $65ee.l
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
000068|move.l|#$5bbc, (a1)+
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
00009A|adda.l|$5bc4.l, a1
0000A0|move.l|d1, $5bc4.l
0000A6|movea.l|a1, a7
0000A8|move.l|a1, $4(a5)
0000AC|move.l|a5, -(a7)
0000AE|move.l|a0, $5b80.l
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
0000DA|jsr|$489a.l
0000E0|moveq|#$2, d0
0000E2|move.w|d0, (a7)
0000E4|clr.w|-(a7)
0000E6|jsr|$489a.l
0000EC|move.w|d0, (a7)
0000EE|jsr|$48f2.l
0000F4|addq.w|#$4, a7
0000F6|suba.w|a6, a6
0000F8|jsr|$110.l
0000FE|adda.w|#$a, a7
000102|move.w|d0, -(a7)
000104|jsr|$46ec.l
00010A|move.w|#$4c, -(a7)
00010E|trap|#$1
000110|link.w|a6, #$ffde
000114|movem.l|a3, (a7)
000118|move.l|$a(a6), -(a7)
00011C|move.w|$8(a6), -(a7)
000120|jsr|$28b2.l
000126|addq.w|#$6, a7
000128|tst.w|$68e6.l
00012E|bne.b|$13e
000130|move.l|#$5c2e, -(a7)
000136|jsr|$2382.l
00013C|addq.w|#$4, a7
00013E|tst.w|$68e0.l
000144|beq.b|$156
000146|clr.w|$671c.l
00014C|andi.w|#$fffd, $5bfa.l
000154|bra.b|$17a
000156|tst.w|$671e.l
00015C|bne.b|$17a
00015E|addq.w|#$1, $671a.l
000164|tst.l|$68d8.l
00016A|beq.b|$17a
00016C|ori.w|#$4, $5bfa.l
000174|clr.l|$68d8.l
00017A|tst.w|$671a.l
000180|beq.b|$18e
000182|move.l|$68e2.l, d0
000188|add.l|d0, $68a8.l
00018E|tst.w|$671c.l
000194|beq.b|$19c
000196|clr.l|$68c8.l
00019C|tst.w|$68f8.l
0001A2|beq.b|$1b8
0001A4|move.w|$68e0.l, -(a7)
0001AA|move.l|#$5c3d, -(a7)
0001B0|jsr|$2368.l
0001B6|addq.w|#$6, a7
0001B8|tst.l|$6722.l
0001BE|beq.b|$1d6
0001C0|move.l|#$5c4c, -(a7)
0001C6|move.l|$6722.l, -(a7)
0001CC|jsr|$2c00.l
0001D2|addq.w|#$8, a7
0001D4|bra.b|$20a
0001D6|move.w|$5bfa.l, d0
0001DC|andi.w|#$8, d0
0001E0|beq.b|$1f6
0001E2|move.w|$68e6.l, d1
0001E8|ext.l|d1
0001EA|lsl.l|#$2, d1
0001EC|movea.l|d1, a0
0001EE|adda.l|#$62da, a0
0001F4|bra.b|$208
0001F6|move.w|$68e6.l, d1
0001FC|ext.l|d1
0001FE|lsl.l|#$2, d1
000200|movea.l|d1, a0
000202|adda.l|#$621a, a0
000208|move.l|(a0), d0
00020A|move.l|d0, -$1e(a6)
00020E|move.l|-$1e(a6), -(a7)
000212|jsr|$24da.l
000218|addq.w|#$4, a7
00021A|jsr|$2834.l
000220|move.l|#$6850, -(a7)
000226|jsr|$854.l
00022C|addq.w|#$4, a7
00022E|move.l|d0, -$1a(a6)
000232|move.l|-$1a(a6), -(a7)
000236|jsr|$774.l
00023C|addq.w|#$4, a7
00023E|move.l|d0, -$10(a6)
000242|tst.w|$68f8.l
000248|beq.b|$25c
00024A|move.l|-$1a(a6), -(a7)
00024E|move.l|#$5c5c, -(a7)
000254|jsr|$2368.l
00025A|addq.w|#$8, a7
00025C|clr.w|-$12(a6)
000260|cmpi.w|#$9, -$12(a6)
000266|bge.w|$308
00026A|cmpi.w|#$2, -$12(a6)
000270|beq.b|$27a
000272|cmpi.w|#$5, -$12(a6)
000278|bne.b|$280
00027A|addq.w|#$1, -$12(a6)
00027E|bra.b|$260
000280|move.w|-$12(a6), d0
000284|ext.l|d0
000286|lsl.l|#$4, d0
000288|addi.l|#$6850, d0
00028E|move.l|d0, -$4(a6)
000292|movea.l|-$4(a6), a0
000296|tst.l|$8(a0)
00029A|beq.b|$27a
00029C|move.w|-$12(a6), d0
0002A0|ext.l|d0
0002A2|lsl.l|#$2, d0
0002A4|movea.l|d0, a3
0002A6|adda.l|#$6902, a3
0002AC|move.l|#$5c66, -(a7)
0002B2|move.l|$5bc0.l, -(a7)
0002B8|jsr|$3bb6.l
0002BE|addq.w|#$8, a7
0002C0|move.l|d0, (a3)
0002C2|bne.b|$2de
0002C4|move.w|-$12(a6), -(a7)
0002C8|move.l|$5bc0.l, -(a7)
0002CE|move.l|#$5c6a, -(a7)
0002D4|jsr|$2382.l
0002DA|lea.l|$a(a7), a7
0002DE|clr.w|-(a7)
0002E0|movea.l|-$4(a6), a0
0002E4|move.l|$4(a0), -(a7)
0002E8|move.w|-$12(a6), d0
0002EC|ext.l|d0
0002EE|lsl.l|#$2, d0
0002F0|movea.l|d0, a0
0002F2|adda.l|#$6902, a0
0002F8|move.l|(a0), -(a7)
0002FA|jsr|$3dde.l
000300|lea.l|$a(a7), a7
000304|bra.w|$27a
000308|tst.w|$671a.l
00030E|beq.b|$34a
000310|move.w|$5bfa.l, d0
000316|andi.w|#$8, d0
00031A|move.w|d0, -$12(a6)
00031E|move.w|-$12(a6), -(a7)
000322|moveq|#$1, d0
000324|move.w|d0, -(a7)
000326|move.l|$68e8.l, -(a7)
00032C|jsr|$996.l
000332|addq.w|#$8, a7
000334|move.w|-$12(a6), -(a7)
000338|moveq|#$4, d0
00033A|move.w|d0, -(a7)
00033C|move.l|$68ec.l, -(a7)
000342|jsr|$996.l
000348|addq.w|#$8, a7
00034A|clr.w|-$16(a6)
00034E|clr.w|-$12(a6)
000352|cmpi.w|#$40, -$12(a6)
000358|bge.w|$498
00035C|move.w|-$12(a6), d1
000360|ext.l|d1
000362|lsl.l|#$2, d1
000364|movea.l|d1, a0
000366|adda.l|#$6748, a0
00036C|move.l|(a0), d0
00036E|move.l|d0, -$8(a6)
000372|tst.l|-$8(a6)
000376|beq.w|$490
00037A|movea.l|-$8(a6), a0
00037E|move.w|$14(a0), d0
000382|andi.w|#$ffef, d0
000386|move.w|d0, -$14(a6)
00038A|cmpi.w|#$7, d0
00038E|bge.b|$3c4
000390|movea.l|-$8(a6), a2
000394|move.w|-$14(a6), d0
000398|ext.l|d0
00039A|lsl.l|#$4, d0
00039C|movea.l|d0, a1
00039E|adda.l|$1a(a2), a1
0003A2|move.w|-$14(a6), d0
0003A6|ext.l|d0
0003A8|lsl.l|#$4, d0
0003AA|movea.l|d0, a0
0003AC|adda.l|#$6850, a0
0003B2|move.l|(a0), d0
0003B4|add.l|$22(a1), d0
0003B8|movea.l|-$8(a6), a0
0003BC|add.l|d0, $16(a0)
0003C0|bra.w|$45c
0003C4|cmpi.w|#$7, -$14(a6)
0003CA|bne.b|$3e0
0003CC|move.l|#$5c82, -(a7)
0003D2|move.l|-$8(a6), -(a7)
0003D6|jsr|$246a.l
0003DC|addq.w|#$8, a7
0003DE|bra.b|$45c
0003E0|movea.l|-$8(a6), a0
0003E4|move.w|$14(a0), d0
0003E8|cmpi.w|#$1a, d0
0003EC|bne.b|$45c
0003EE|movea.l|-$8(a6), a0
0003F2|tst.l|$16(a0)
0003F6|bne.b|$43a
0003F8|moveq|#$10, d0
0003FA|move.w|d0, -(a7)
0003FC|move.l|-$8(a6), d0
000400|move.l|d0, -(a7)
000402|move.w|#$4, d0
000406|ext.l|d0
000408|add.l|d0, (a7)
00040A|move.l|(a7)+, d0
00040C|move.l|d0, -(a7)
00040E|move.l|#$5be8, -(a7)
000414|jsr|$361a.l
00041A|lea.l|$a(a7), a7
00041E|tst.w|d0
000420|bne.b|$42a
000422|movea.l|-$8(a6), a0
000426|bra.w|$36c
00042A|tst.w|$671e.l
000430|bne.b|$45c
000432|move.l|#$5c9c, -(a7)
000438|bra.b|$3d2
00043A|tst.w|$671a.l
000440|beq.b|$45c
000442|move.l|-$8(a6), d0
000446|move.l|d0, -(a7)
000448|move.w|#$4, d0
00044C|ext.l|d0
00044E|add.l|d0, (a7)
000450|move.l|(a7)+, d0
000452|move.l|d0, -(a7)
000454|jsr|$8e6.l
00045A|addq.w|#$4, a7
00045C|move.w|-$16(a6), d0
000460|addq.w|#$1, -$16(a6)
000464|movea.l|-$8(a6), a0
000468|move.w|d0, $1e(a0)
00046C|tst.w|$671c.l
000472|bne.b|$422
000474|move.l|-$8(a6), d0
000478|move.l|d0, -(a7)
00047A|move.w|#$4, d0
00047E|ext.l|d0
000480|add.l|d0, (a7)
000482|move.l|(a7)+, d0
000484|move.l|d0, -(a7)
000486|jsr|$9f8.l
00048C|addq.w|#$4, a7
00048E|bra.b|$422
000490|addq.w|#$1, -$12(a6)
000494|bra.w|$352
000498|tst.w|$671a.l
00049E|beq.b|$514
0004A0|move.w|$5bfa.l, d0
0004A6|andi.w|#$8, d0
0004AA|move.w|d0, -(a7)
0004AC|moveq|#$5, d0
0004AE|move.w|d0, -(a7)
0004B0|move.l|$68f0.l, -(a7)
0004B6|jsr|$996.l
0004BC|addq.w|#$8, a7
0004BE|tst.l|$68f0.l
0004C4|beq.b|$514
0004C6|move.w|-$16(a6), d0
0004CA|addq.w|#$1, -$16(a6)
0004CE|movea.l|$68f0.l, a0
0004D4|move.w|d0, $1e(a0)
0004D8|movea.l|$68f0.l, a0
0004DE|move.w|$14(a0), d0
0004E2|cmpi.w|#$15, d0
0004E6|bne.b|$4f8
0004E8|movea.l|$68f0.l, a0
0004EE|move.l|$68a0.l, d0
0004F4|add.l|d0, $16(a0)
0004F8|move.l|$68f0.l, d0
0004FE|move.l|d0, -(a7)
000500|move.w|#$4, d0
000504|ext.l|d0
000506|add.l|d0, (a7)
000508|move.l|(a7)+, d0
00050A|move.l|d0, -(a7)
00050C|jsr|$9f8.l
000512|addq.w|#$4, a7
000514|tst.l|$6726.l
00051A|beq.b|$532
00051C|move.l|#$5ca6, -(a7)
000522|move.l|$6726.l, -(a7)
000528|jsr|$2c00.l
00052E|addq.w|#$8, a7
000530|bra.b|$566
000532|move.w|$5bfa.l, d0
000538|andi.w|#$8, d0
00053C|beq.b|$552
00053E|move.w|$68e6.l, d0
000544|ext.l|d0
000546|lsl.l|#$2, d0
000548|movea.l|d0, a0
00054A|adda.l|#$62da, a0
000550|bra.b|$564
000552|move.w|$68e6.l, d0
000558|ext.l|d0
00055A|lsl.l|#$2, d0
00055C|movea.l|d0, a0
00055E|adda.l|#$621a, a0
000564|move.l|(a0), d0
000566|move.l|d0, $5c24.l
00056C|move.l|$5c24.l, -(a7)
000572|jsr|$3070.l
000578|addq.w|#$4, a7
00057A|move.l|d0, $5c24.l
000580|move.l|$6848.l, -$c(a6)
000588|tst.l|-$c(a6)
00058C|beq.b|$5a6
00058E|move.l|-$c(a6), -(a7)
000592|jsr|$190a.l
000598|addq.w|#$4, a7
00059A|movea.l|-$c(a6), a0
00059E|move.l|(a0), d0
0005A0|move.l|d0, -$c(a6)
0005A4|bra.b|$588
0005A6|move.w|$5bf8.l, -(a7)
0005AC|jsr|$47b0.l
0005B2|addq.w|#$2, a7
0005B4|move.w|d0, $5bf8.l
0005BA|move.w|$5bfa.l, -(a7)
0005C0|jsr|$47b0.l
0005C6|addq.w|#$2, a7
0005C8|move.w|d0, $5bfa.l
0005CE|move.w|$5bfc.l, -(a7)
0005D4|jsr|$47b0.l
0005DA|addq.w|#$2, a7
0005DC|move.w|d0, $5bfc.l
0005E2|move.w|$5bfe.l, -(a7)
0005E8|jsr|$47b0.l
0005EE|addq.w|#$2, a7
0005F0|move.w|d0, $5bfe.l
0005F6|move.l|$5c24.l, -(a7)
0005FC|jsr|$47a2.l
000602|addq.w|#$4, a7
000604|move.l|d0, $5c24.l
00060A|clr.w|-$12(a6)
00060E|cmpi.w|#$9, -$12(a6)
000614|bge.b|$66c
000616|move.w|-$12(a6), d1
00061A|ext.l|d1
00061C|lsl.l|#$2, d1
00061E|movea.l|d1, a1
000620|adda.l|#$5c00, a1
000626|move.w|-$12(a6), d1
00062A|ext.l|d1
00062C|lsl.l|#$4, d1
00062E|movea.l|d1, a0
000630|adda.l|#$6858, a0
000636|move.l|(a0), d0
000638|move.l|d0, (a1)
00063A|move.w|-$12(a6), d0
00063E|ext.l|d0
000640|lsl.l|#$2, d0
000642|movea.l|d0, a3
000644|adda.l|#$5c00, a3
00064A|move.w|-$12(a6), d0
00064E|ext.l|d0
000650|lsl.l|#$2, d0
000652|movea.l|d0, a0
000654|adda.l|#$5c00, a0
00065A|move.l|(a0), -(a7)
00065C|jsr|$47a2.l
000662|addq.w|#$4, a7
000664|move.l|d0, (a3)
000666|addq.w|#$1, -$12(a6)
00066A|bra.b|$60e
00066C|tst.l|$68fe.l
000672|bne.b|$6ee
000674|move.l|-$10(a6), -(a7)
000678|moveq|#$1, d0
00067A|move.w|d0, -(a7)
00067C|moveq|#$30, d0
00067E|move.w|d0, -(a7)
000680|move.l|#$5bf8, -(a7)
000686|jsr|$3d1e.l
00068C|lea.l|$c(a7), a7
000690|move.l|-$10(a6), -(a7)
000694|jsr|$42ea.l
00069A|addq.w|#$4, a7
00069C|clr.w|-$12(a6)
0006A0|cmpi.w|#$9, -$12(a6)
0006A6|bge.w|$734
0006AA|cmpi.w|#$2, -$12(a6)
0006B0|beq.b|$6e8
0006B2|cmpi.w|#$5, -$12(a6)
0006B8|beq.b|$6e8
0006BA|move.w|-$12(a6), d0
0006BE|ext.l|d0
0006C0|lsl.l|#$4, d0
0006C2|movea.l|d0, a0
0006C4|adda.l|#$6858, a0
0006CA|tst.l|(a0)
0006CC|beq.b|$6e8
0006CE|move.w|-$12(a6), d0
0006D2|ext.l|d0
0006D4|lsl.l|#$2, d0
0006D6|movea.l|d0, a0
0006D8|adda.l|#$6902, a0
0006DE|move.l|(a0), -(a7)
0006E0|jsr|$42ea.l
0006E6|addq.w|#$4, a7
0006E8|addq.w|#$1, -$12(a6)
0006EC|bra.b|$6a0
0006EE|clr.w|-$12(a6)
0006F2|cmpi.w|#$30, -$12(a6)
0006F8|bge.b|$716
0006FA|movea.l|$68fe.l, a0
000700|adda.w|-$12(a6), a0
000704|movea.w|-$12(a6), a1
000708|adda.l|#$5bf8, a1
00070E|move.b|(a1), (a0)
000710|addq.w|#$1, -$12(a6)
000714|bra.b|$6f2
000716|move.l|-$10(a6), -(a7)
00071A|move.w|-$18(a6), d0
00071E|move.w|d0, -(a7)
000720|moveq|#$1, d0
000722|move.w|d0, -(a7)
000724|move.l|$68fe.l, -(a7)
00072A|jsr|$3d1e.l
000730|lea.l|$c(a7), a7
000734|tst.w|$68e0.l
00073A|beq.b|$744
00073C|tst.w|$671a.l
000742|beq.b|$75c
000744|move.w|$672e.l, -(a7)
00074A|move.l|$5bc0.l, -(a7)
000750|jsr|$47b8.l
000756|addq.w|#$6, a7
000758|clr.w|d0
00075A|bra.b|$76a
00075C|tst.w|$671e.l
000762|bne.b|$758
000764|move.w|$68e0.l, d0
00076A|movem.l|-$22(a6), a3
000770|unlk|a6
000772|rts|
000774|link.w|a6, #$fffc
000778|movem.l|a5, (a7)
00077C|move.l|#$5cb2, -(a7)
000782|move.l|$5bc0.l, -(a7)
000788|jsr|$3bb6.l
00078E|addq.w|#$8, a7
000790|movea.l|d0, a5
000792|move.l|a5, d0
000794|bne.b|$7d6
000796|move.l|$5bc0.l, -(a7)
00079C|jsr|$4ddc.l
0007A2|addq.w|#$4, a7
0007A4|tst.w|d0
0007A6|bne.b|$7c2
0007A8|move.l|#$5cb5, -(a7)
0007AE|move.l|$5bc0.l, -(a7)
0007B4|jsr|$3bb6.l
0007BA|addq.w|#$8, a7
0007BC|movea.l|d0, a5
0007BE|move.l|a5, d0
0007C0|bne.b|$7d6
0007C2|move.l|$5bc0.l, -(a7)
0007C8|move.l|#$5cb8, -(a7)
0007CE|jsr|$2382.l
0007D4|addq.w|#$8, a7
0007D6|move.l|#$672a, -(a7)
0007DC|move.l|$5bc0.l, -(a7)
0007E2|jsr|$4c42.l
0007E8|addq.w|#$8, a7
0007EA|move.w|$672e.l, d0
0007F0|andi.w|#$ffff, d0
0007F4|move.w|d0, -(a7)
0007F6|move.l|$5bc0.l, -(a7)
0007FC|jsr|$47b8.l
000802|addq.w|#$6, a7
000804|clr.l|-(a7)
000806|move.l|a5, -(a7)
000808|jsr|$3c38.l
00080E|addq.w|#$8, a7
000810|clr.w|-(a7)
000812|move.l|$8(a6), -(a7)
000816|move.l|a5, -(a7)
000818|jsr|$3e4c.l
00081E|lea.l|$a(a7), a7
000822|move.l|a5, -(a7)
000824|move.l|#$5cc9, -(a7)
00082A|move.l|$5bc0.l, -(a7)
000830|jsr|$3c0a.l
000836|lea.l|$c(a7), a7
00083A|movea.l|d0, a5
00083C|clr.l|-(a7)
00083E|move.l|a5, -(a7)
000840|jsr|$3c38.l
000846|addq.w|#$8, a7
000848|move.l|a5, d0
00084A|movem.l|-$4(a6), a5
000850|unlk|a6
000852|rts|
000854|link.w|a6, #$fffc
000858|movem.l|d7, (a7)
00085C|clr.l|-(a7)
00085E|move.l|$8(a6), -(a7)
000862|jsr|$878.l
000868|addq.w|#$8, a7
00086A|move.l|d0, d7
00086C|move.l|d7, d0
00086E|movem.l|-$4(a6), d7
000874|unlk|a6
000876|rts|
000878|link.w|a6, #$fff8
00087C|movem.l|d7/a5, (a7)
000880|move.l|$c(a6), d7
000884|addi.l|#$30, d7
00088A|movea.l|$8(a6), a5
00088E|move.l|$8(a6), d0
000892|move.l|d0, -(a7)
000894|move.w|#$90, d0
000898|ext.l|d0
00089A|add.l|d0, (a7)
00089C|move.l|(a7)+, d0
00089E|cmp.l|a5, d0
0008A0|bls.b|$8da
0008A2|move.l|$8(a6), d0
0008A6|move.l|d0, -(a7)
0008A8|move.w|#$20, d0
0008AC|ext.l|d0
0008AE|add.l|d0, (a7)
0008B0|move.l|(a7)+, d0
0008B2|cmp.l|a5, d0
0008B4|beq.b|$8ca
0008B6|move.l|$8(a6), d0
0008BA|move.l|d0, -(a7)
0008BC|move.w|#$50, d0
0008C0|ext.l|d0
0008C2|add.l|d0, (a7)
0008C4|move.l|(a7)+, d0
0008C6|cmp.l|a5, d0
0008C8|bne.b|$8d0
0008CA|adda.w|#$10, a5
0008CE|bra.b|$88e
0008D0|move.l|d7, $4(a5)
0008D4|add.l|$8(a5), d7
0008D8|bra.b|$8ca
0008DA|move.l|d7, d0
0008DC|movem.l|-$8(a6), d7/a5
0008E2|unlk|a6
0008E4|rts|
0008E6|link.w|a6, #$ffec
0008EA|movem.l|d3/d5-d7/a5, (a7)
0008EE|movea.l|$8(a6), a5
0008F2|move.w|$68e6.l, d0
0008F8|ext.l|d0
0008FA|lsl.l|#$2, d0
0008FC|movea.l|d0, a0
0008FE|adda.l|#$624a, a0
000904|move.l|$12(a5), d0
000908|move.l|d0, d7
00090A|cmp.l|(a0), d0
00090C|bcs.b|$91e
00090E|move.l|a5, -(a7)
000910|move.l|#$5ccd, -(a7)
000916|jsr|$2382.l
00091C|addq.w|#$8, a7
00091E|move.l|$68a0.l, d0
000924|add.l|$68a8.l, d0
00092A|sub.l|$68e2.l, d0
000930|move.l|d0, d6
000932|move.l|d6, -(a7)
000934|jsr|$2800.l
00093A|addq.w|#$4, a7
00093C|move.l|d0, d3
00093E|move.l|d6, d0
000940|add.l|d7, d0
000942|move.l|d0, -(a7)
000944|jsr|$2800.l
00094A|addq.w|#$4, a7
00094C|cmp.l|d3, d0
00094E|beq.b|$97c
000950|move.l|d6, -(a7)
000952|jsr|$303a.l
000958|addq.w|#$4, a7
00095A|move.l|d0, d5
00095C|move.l|d5, d0
00095E|sub.l|d6, d0
000960|add.l|d0, $68a8.l
000966|move.l|d5, d0
000968|sub.l|d6, d0
00096A|move.l|d0, -(a7)
00096C|move.l|#$5cfb, -(a7)
000972|jsr|$3660.l
000978|addq.w|#$8, a7
00097A|move.l|d5, d6
00097C|move.l|d6, $12(a5)
000980|sub.l|d7, $68e2.l
000986|moveq|#$15, d0
000988|move.w|d0, $10(a5)
00098C|movem.l|-$14(a6), d3/d5-d7/a5
000992|unlk|a6
000994|rts|
000996|link.w|a6, #$fffc
00099A|movem.l|a5, (a7)
00099E|movea.l|$8(a6), a5
0009A2|move.l|a5, d0
0009A4|beq.b|$9ee
0009A6|cmpi.w|#$1a, $14(a5)
0009AC|bne.b|$9d8
0009AE|tst.l|$16(a5)
0009B2|bne.b|$9d8
0009B4|move.w|$c(a6), d0
0009B8|ori.w|#$10, d0
0009BC|move.w|d0, $14(a5)
0009C0|move.w|$c(a6), d1
0009C4|ext.l|d1
0009C6|lsl.l|#$4, d1
0009C8|movea.l|d1, a0
0009CA|adda.l|#$6858, a0
0009D0|move.l|(a0), d0
0009D2|move.l|d0, $16(a5)
0009D6|bra.b|$9ee
0009D8|tst.w|$e(a6)
0009DC|bne.b|$9ee
0009DE|move.l|#$5d22, -(a7)
0009E4|move.l|a5, -(a7)
0009E6|jsr|$246a.l
0009EC|addq.w|#$8, a7
0009EE|movem.l|-$4(a6), a5
0009F4|unlk|a6
0009F6|rts|
0009F8|link.w|a6, #$fffc
0009FC|movem.l|a5, (a7)
000A00|movea.l|$8(a6), a5
000A04|move.l|$12(a5), -(a7)
000A08|jsr|$3070.l
000A0E|addq.w|#$4, a7
000A10|move.l|d0, $12(a5)
000A14|move.w|$10(a5), -(a7)
000A18|jsr|$47b0.l
000A1E|addq.w|#$2, a7
000A20|move.w|d0, $10(a5)
000A24|move.l|$12(a5), -(a7)
000A28|jsr|$47a2.l
000A2E|addq.w|#$4, a7
000A30|move.l|d0, $12(a5)
000A34|move.l|#$68c0, -(a7)
000A3A|move.l|$691e.l, -(a7)
000A40|moveq|#$16, d0
000A42|move.w|d0, -(a7)
000A44|move.l|a5, -(a7)
000A46|jsr|$2060.l
000A4C|lea.l|$e(a7), a7
000A50|move.w|$10(a5), -(a7)
000A54|jsr|$47b0.l
000A5A|addq.w|#$2, a7
000A5C|move.w|d0, $10(a5)
000A60|move.l|$12(a5), -(a7)
000A64|jsr|$47a2.l
000A6A|addq.w|#$4, a7
000A6C|move.l|d0, $12(a5)
000A70|move.l|$12(a5), -(a7)
000A74|jsr|$30c6.l
000A7A|addq.w|#$4, a7
000A7C|move.l|d0, $12(a5)
000A80|movem.l|-$4(a6), a5
000A86|unlk|a6
000A88|rts|
000A8A|link.w|a6, #$ff9e
000A8E|move.l|#$5d42, -(a7)
000A94|move.l|$8(a6), -(a7)
000A98|jsr|$3bb6.l
000A9E|addq.w|#$8, a7
000AA0|move.l|d0, -$4a(a6)
000AA4|bne.b|$aac
000AA6|clr.w|d0
000AA8|bra.w|$da6
000AAC|pea.l|-$42(a6)
000AB0|move.l|$8(a6), -(a7)
000AB4|jsr|$4c42.l
000ABA|addq.w|#$8, a7
000ABC|move.l|-$4a(a6), -(a7)
000AC0|moveq|#$1, d0
000AC2|move.w|d0, -(a7)
000AC4|moveq|#$2, d0
000AC6|move.w|d0, -(a7)
000AC8|pea.l|-$44(a6)
000ACC|jsr|$3c62.l
000AD2|lea.l|$c(a7), a7
000AD6|cmpi.w|#$1, d0
000ADA|beq.b|$aee
000ADC|move.l|$8(a6), -(a7)
000AE0|move.l|#$5d45, -(a7)
000AE6|jsr|$2382.l
000AEC|addq.w|#$8, a7
000AEE|move.w|-$44(a6), -(a7)
000AF2|jsr|$47b0.l
000AF8|addq.w|#$2, a7
000AFA|move.w|d0, -$44(a6)
000AFE|cmpi.w|#$ff5d, -$44(a6)
000B04|beq.b|$b30
000B06|move.l|-$4a(a6), -(a7)
000B0A|jsr|$3db8.l
000B10|addq.w|#$4, a7
000B12|move.l|#$5d53, -(a7)
000B18|move.l|$8(a6), -(a7)
000B1C|clr.l|-(a7)
000B1E|move.l|-$4a(a6), -(a7)
000B22|jsr|$eee.l
000B28|lea.l|$10(a7), a7
000B2C|bra.w|$d98
000B30|move.l|-$4a(a6), -(a7)
000B34|moveq|#$1, d0
000B36|move.w|d0, -(a7)
000B38|moveq|#$1c, d0
000B3A|move.w|d0, -(a7)
000B3C|pea.l|-$24(a6)
000B40|jsr|$3c62.l
000B46|lea.l|$c(a7), a7
000B4A|cmpi.w|#$1, d0
000B4E|bne.w|$d98
000B52|move.l|-$16(a6), -(a7)
000B56|jsr|$47a2.l
000B5C|addq.w|#$4, a7
000B5E|move.l|d0, -$16(a6)
000B62|move.l|-$c(a6), -(a7)
000B66|jsr|$47a2.l
000B6C|addq.w|#$4, a7
000B6E|move.l|d0, -$c(a6)
000B72|move.l|-$c(a6), d0
000B76|addi.l|#$1e, d0
000B7C|move.l|d0, -$8(a6)
000B80|moveq|#$e, d0
000B82|move.w|d0, -(a7)
000B84|move.l|#$5d54, -(a7)
000B8A|pea.l|-$24(a6)
000B8E|jsr|$361a.l
000B94|lea.l|$a(a7), a7
000B98|tst.w|d0
000B9A|beq.w|$c48
000B9E|moveq|#$2, d0
000BA0|move.l|d0, -$8(a6)
000BA4|clr.w|-$46(a6)
000BA8|clr.w|-(a7)
000BAA|move.l|-$8(a6), d0
000BAE|move.l|d0, -$4(a6)
000BB2|move.l|d0, -(a7)
000BB4|move.l|-$4a(a6), -(a7)
000BB8|jsr|$3dde.l
000BBE|lea.l|$a(a7), a7
000BC2|move.l|-$4(a6), d0
000BC6|cmp.l|-$34(a6), d0
000BCA|bge.b|$c32
000BCC|move.l|-$4a(a6), -(a7)
000BD0|moveq|#$1, d0
000BD2|move.w|d0, -(a7)
000BD4|moveq|#$1c, d0
000BD6|move.w|d0, -(a7)
000BD8|pea.l|-$24(a6)
000BDC|jsr|$3c62.l
000BE2|lea.l|$c(a7), a7
000BE6|cmpi.w|#$1, d0
000BEA|bne.b|$c32
000BEC|move.l|-$c(a6), -(a7)
000BF0|jsr|$47a2.l
000BF6|addq.w|#$4, a7
000BF8|move.l|d0, -$c(a6)
000BFC|addi.l|#$1c, -$4(a6)
000C04|pea.l|-$24(a6)
000C08|move.l|$8(a6), -(a7)
000C0C|move.l|-$4(a6), -(a7)
000C10|move.l|-$4a(a6), -(a7)
000C14|jsr|$daa.l
000C1A|lea.l|$10(a7), a7
000C1E|or.w|d0, -$46(a6)
000C22|clr.w|-(a7)
000C24|move.l|-$c(a6), d0
000C28|add.l|d0, -$4(a6)
000C2C|move.l|-$4(a6), d0
000C30|bra.b|$bb2
000C32|tst.w|$68e0.l
000C38|beq.w|$d98
000C3C|tst.w|-$46(a6)
000C40|bne.w|$ba4
000C44|bra.w|$d98
000C48|move.l|-$16(a6), d0
000C4C|addi.l|#$96, d0
000C52|cmp.l|-$2c(a6), d0
000C56|bge.b|$c6e
000C58|move.l|#$5d5f, -(a7)
000C5E|move.l|$8(a6), -(a7)
000C62|jsr|$23ca.l
000C68|addq.w|#$8, a7
000C6A|bra.w|$ba4
000C6E|move.l|#$5d6f, -(a7)
000C74|move.l|$8(a6), -(a7)
000C78|jsr|$3bb6.l
000C7E|addq.w|#$8, a7
000C80|move.l|d0, -$4e(a6)
000C84|tst.w|$68f8.l
000C8A|beq.b|$c9e
000C8C|move.l|#$5d72, -(a7)
000C92|move.l|$8(a6), -(a7)
000C96|jsr|$23ca.l
000C9C|addq.w|#$8, a7
000C9E|clr.w|-$46(a6)
000CA2|clr.w|-(a7)
000CA4|moveq|#$1e, d0
000CA6|move.l|d0, -$4(a6)
000CAA|move.l|d0, -(a7)
000CAC|move.l|-$4e(a6), -(a7)
000CB0|jsr|$3dde.l
000CB6|lea.l|$a(a7), a7
000CBA|move.l|-$4(a6), d0
000CBE|cmp.l|-$8(a6), d0
000CC2|bge.w|$d7c
000CC6|move.l|-$4e(a6), -(a7)
000CCA|moveq|#$1, d0
000CCC|move.w|d0, -(a7)
000CCE|moveq|#$14, d0
000CD0|move.w|d0, -(a7)
000CD2|pea.l|-$62(a6)
000CD6|jsr|$3c62.l
000CDC|lea.l|$c(a7), a7
000CE0|cmpi.w|#$1, d0
000CE4|bne.w|$d7c
000CE8|pea.l|-$62(a6)
000CEC|jsr|$17b6.l
000CF2|addq.w|#$4, a7
000CF4|tst.l|d0
000CF6|bne.b|$d02
000CF8|addi.l|#$14, -$4(a6)
000D00|bra.b|$cba
000D02|move.l|-$52(a6), -(a7)
000D06|jsr|$47a2.l
000D0C|addq.w|#$4, a7
000D0E|move.l|d0, -$52(a6)
000D12|clr.w|-(a7)
000D14|move.l|-$8(a6), d0
000D18|add.l|d0, -$52(a6)
000D1C|move.l|-$52(a6), d0
000D20|move.l|d0, -(a7)
000D22|move.l|-$4a(a6), -(a7)
000D26|jsr|$3dde.l
000D2C|lea.l|$a(a7), a7
000D30|move.l|-$4a(a6), -(a7)
000D34|moveq|#$1, d0
000D36|move.w|d0, -(a7)
000D38|moveq|#$1c, d0
000D3A|move.w|d0, -(a7)
000D3C|pea.l|-$24(a6)
000D40|jsr|$3c62.l
000D46|lea.l|$c(a7), a7
000D4A|cmpi.w|#$1, d0
000D4E|bne.b|$d7c
000D50|pea.l|-$24(a6)
000D54|move.l|$8(a6), -(a7)
000D58|addi.l|#$1c, -$52(a6)
000D60|move.l|-$52(a6), d0
000D64|move.l|d0, -(a7)
000D66|move.l|-$4a(a6), -(a7)
000D6A|jsr|$eee.l
000D70|lea.l|$10(a7), a7
000D74|or.w|d0, -$46(a6)
000D78|bra.w|$cf8
000D7C|tst.w|$68e0.l
000D82|beq.b|$d8c
000D84|tst.w|-$46(a6)
000D88|bne.w|$c9e
000D8C|move.l|-$4e(a6), -(a7)
000D90|jsr|$42ea.l
000D96|addq.w|#$4, a7
000D98|move.l|-$4a(a6), -(a7)
000D9C|jsr|$42ea.l
000DA2|addq.w|#$4, a7
000DA4|moveq|#$1, d0
000DA6|unlk|a6
000DA8|rts|
000DAA|link.w|a6, #$ffb8
000DAE|move.l|$8(a6), -(a7)
000DB2|moveq|#$1, d0
000DB4|move.w|d0, -(a7)
000DB6|moveq|#$30, d0
000DB8|move.w|d0, -(a7)
000DBA|pea.l|-$30(a6)
000DBE|jsr|$3c62.l
000DC4|lea.l|$c(a7), a7
000DC8|cmpi.w|#$1, d0
000DCC|beq.b|$dea
000DCE|move.l|#$5d79, -(a7)
000DD4|move.l|$14(a6), -(a7)
000DD8|move.l|$10(a6), -(a7)
000DDC|jsr|$23ea.l
000DE2|lea.l|$c(a7), a7
000DE6|bra.w|$ee8
000DEA|pea.l|-$30(a6)
000DEE|jsr|$189c.l
000DF4|addq.w|#$4, a7
000DF6|cmpi.w|#$107, -$30(a6)
000DFC|beq.b|$e06
000DFE|move.l|#$5d84, -(a7)
000E04|bra.b|$dd4
000E06|move.w|-$2e(a6), d0
000E0A|andi.w|#$10, d0
000E0E|bne.b|$e18
000E10|move.l|#$5d8f, -(a7)
000E16|bra.b|$dd4
000E18|moveq|#$1, d0
000E1A|move.w|d0, -(a7)
000E1C|pea.l|-$30(a6)
000E20|jsr|$184e.l
000E26|addq.w|#$4, a7
000E28|move.l|d0, -(a7)
000E2A|move.l|$8(a6), -(a7)
000E2E|jsr|$3dde.l
000E34|lea.l|$a(a7), a7
000E38|moveq|#$16, d0
000E3A|move.l|d0, -(a7)
000E3C|move.l|-$c(a6), -(a7)
000E40|jsr|$50d2.l
000E46|addq.w|#$8, a7
000E48|move.w|d0, -$48(a6)
000E4C|tst.w|-$48(a6)
000E50|beq.w|$ee8
000E54|move.l|$8(a6), -(a7)
000E58|moveq|#$1, d0
000E5A|move.w|d0, -(a7)
000E5C|moveq|#$16, d0
000E5E|move.w|d0, -(a7)
000E60|pea.l|-$46(a6)
000E64|jsr|$3c62.l
000E6A|lea.l|$c(a7), a7
000E6E|cmpi.w|#$1, d0
000E72|beq.b|$e7e
000E74|move.l|#$5da2, -(a7)
000E7A|bra.w|$dd4
000E7E|move.w|-$36(a6), -(a7)
000E82|jsr|$47b0.l
000E88|addq.w|#$2, a7
000E8A|move.w|d0, -$36(a6)
000E8E|move.w|-$36(a6), d0
000E92|andi.w|#$10, d0
000E96|beq.b|$ee0
000E98|cmpi.w|#$1a, -$36(a6)
000E9E|beq.b|$ee0
000EA0|pea.l|-$46(a6)
000EA4|jsr|$17b6.l
000EAA|addq.w|#$4, a7
000EAC|tst.l|d0
000EAE|beq.b|$ee0
000EB0|clr.w|-(a7)
000EB2|move.l|$c(a6), -(a7)
000EB6|move.l|$8(a6), -(a7)
000EBA|jsr|$3dde.l
000EC0|lea.l|$a(a7), a7
000EC4|move.l|$14(a6), -(a7)
000EC8|move.l|$10(a6), -(a7)
000ECC|move.l|$c(a6), -(a7)
000ED0|move.l|$8(a6), -(a7)
000ED4|jsr|$eee.l
000EDA|lea.l|$10(a7), a7
000EDE|bra.b|$eea
000EE0|subq.w|#$1, -$48(a6)
000EE4|bra.w|$e4c
000EE8|clr.w|d0
000EEA|unlk|a6
000EEC|rts|
000EEE|link.w|a6, #$ffac
000EF2|movem.l|a3, (a7)
000EF6|tst.w|$68f8.l
000EFC|beq.b|$f16
000EFE|move.l|#$5db5, -(a7)
000F04|move.l|$14(a6), -(a7)
000F08|move.l|$10(a6), -(a7)
000F0C|jsr|$23ea.l
000F12|lea.l|$c(a7), a7
000F16|move.l|$8(a6), -(a7)
000F1A|moveq|#$1, d0
000F1C|move.w|d0, -(a7)
000F1E|moveq|#$30, d0
000F20|move.w|d0, -(a7)
000F22|pea.l|-$34(a6)
000F26|jsr|$3c62.l
000F2C|lea.l|$c(a7), a7
000F30|cmpi.w|#$1, d0
000F34|beq.b|$f40
000F36|move.l|#$5dbc, -(a7)
000F3C|bra.w|$12e2
000F40|pea.l|-$34(a6)
000F44|jsr|$189c.l
000F4A|addq.w|#$4, a7
000F4C|cmpi.w|#$107, -$34(a6)
000F52|beq.b|$f5e
000F54|move.l|#$5dc7, -(a7)
000F5A|bra.w|$12e2
000F5E|move.w|-$32(a6), d0
000F62|andi.w|#$10, d0
000F66|bne.b|$f72
000F68|move.l|#$5dd2, -(a7)
000F6E|bra.w|$12e2
000F72|move.w|-$32(a6), d0
000F76|andi.w|#$40, d0
000F7A|beq.b|$fb4
000F7C|ori.w|#$20, $5bfa.l
000F84|tst.w|$68f8.l
000F8A|beq.b|$fa4
000F8C|move.l|#$5de9, -(a7)
000F92|move.l|$14(a6), -(a7)
000F96|move.l|$10(a6), -(a7)
000F9A|jsr|$23ea.l
000FA0|lea.l|$c(a7), a7
000FA4|move.l|$10(a6), -(a7)
000FA8|jsr|$163c.l
000FAE|addq.w|#$4, a7
000FB0|bra.w|$12f4
000FB4|move.w|-$32(a6), d0
000FB8|andi.w|#$2, d0
000FBC|beq.b|$fc8
000FBE|move.l|#$5dff, -(a7)
000FC4|bra.w|$12e2
000FC8|move.w|-$32(a6), d0
000FCC|andi.w|#$1, d0
000FD0|beq.b|$fdc
000FD2|move.l|#$5e19, -(a7)
000FD8|bra.w|$12e2
000FDC|tst.w|$5bfc.l
000FE2|bne.w|$12ce
000FE6|move.w|-$30(a6), $68e6.l
000FEE|move.w|$68e6.l, d0
000FF4|move.w|d0, $5bfc.l
000FFA|subq.w|#$1, d0
000FFC|cmpi.w|#$9, d0
001000|bhi.w|$1292
001004|lsl.w|#$2, d0
001006|movea.w|d0, a0
001008|adda.l|#$5a20, a0
00100E|movea.l|(a0), a0
001010|jmp|(a0)
001012|moveq|#$16, d0
001014|move.l|d0, -(a7)
001016|move.l|-$10(a6), -(a7)
00101A|jsr|$50d2.l
001020|addq.w|#$8, a7
001022|move.w|d0, -$50(a6)
001026|move.w|-$50(a6), d0
00102A|lsl.w|#$2, d0
00102C|addi.w|#$a8, d0
001030|move.w|d0, -(a7)
001032|jsr|$336e.l
001038|addq.w|#$2, a7
00103A|move.l|d0, -$4(a6)
00103E|bne.b|$104e
001040|move.l|#$5d34, -(a7)
001046|jsr|$2382.l
00104C|addq.w|#$4, a7
00104E|tst.l|$6848.l
001054|bne.b|$1060
001056|move.l|-$4(a6), $6848.l
00105E|bra.b|$106a
001060|movea.l|$684c.l, a0
001066|move.l|-$4(a6), (a0)
00106A|move.l|-$4(a6), $684c.l
001072|movea.l|-$4(a6), a0
001076|clr.l|(a0)
001078|movea.l|-$4(a6), a0
00107C|move.l|$10(a6), $4(a0)
001082|clr.w|-$4c(a6)
001086|cmpi.w|#$e, -$4c(a6)
00108C|bge.b|$10b8
00108E|movea.l|-$4(a6), a1
001092|adda.w|-$4c(a6), a1
001096|movea.l|$14(a6), a0
00109A|tst.b|(a0)
00109C|beq.b|$10ac
00109E|movea.w|-$4c(a6), a0
0010A2|adda.l|$14(a6), a0
0010A6|move.b|(a0), d0
0010A8|ext.w|d0
0010AA|bra.b|$10ae
0010AC|clr.w|d0
0010AE|move.b|d0, $8(a1)
0010B2|addq.w|#$1, -$4c(a6)
0010B6|bra.b|$1086
0010B8|clr.w|-$4c(a6)
0010BC|cmpi.w|#$9, -$4c(a6)
0010C2|bge.b|$10ec
0010C4|move.w|-$4c(a6), d1
0010C8|ext.l|d1
0010CA|lsl.l|#$4, d1
0010CC|movea.l|d1, a1
0010CE|adda.l|-$4(a6), a1
0010D2|move.w|-$4c(a6), d1
0010D6|ext.l|d1
0010D8|lsl.l|#$2, d1
0010DA|movea.l|d1, a0
0010DC|adda.l|a6, a0
0010DE|move.l|-$2c(a0), d0
0010E2|move.l|d0, $1e(a1)
0010E6|addq.w|#$1, -$4c(a6)
0010EA|bra.b|$10bc
0010EC|pea.l|-$34(a6)
0010F0|move.l|-$4(a6), d0
0010F4|move.l|d0, -(a7)
0010F6|move.w|#$16, d0
0010FA|ext.l|d0
0010FC|add.l|d0, (a7)
0010FE|move.l|(a7)+, d0
001100|move.l|d0, -(a7)
001102|jsr|$2d9e.l
001108|addq.w|#$8, a7
00110A|move.l|$c(a6), -(a7)
00110E|move.l|-$4(a6), d0
001112|move.l|d0, -(a7)
001114|move.w|#$16, d0
001118|ext.l|d0
00111A|add.l|d0, (a7)
00111C|move.l|(a7)+, d0
00111E|move.l|d0, -(a7)
001120|jsr|$878.l
001126|addq.w|#$8, a7
001128|movea.l|-$4(a6), a0
00112C|move.w|-$50(a6), $a6(a0)
001132|moveq|#$1, d0
001134|move.w|d0, -(a7)
001136|pea.l|-$34(a6)
00113A|jsr|$184e.l
001140|addq.w|#$4, a7
001142|move.l|d0, -(a7)
001144|move.l|$8(a6), -(a7)
001148|jsr|$3dde.l
00114E|lea.l|$a(a7), a7
001152|clr.w|-$4c(a6)
001156|move.w|-$4c(a6), d0
00115A|cmp.w|-$50(a6), d0
00115E|bcc.w|$1234
001162|move.l|$8(a6), -(a7)
001166|moveq|#$1, d0
001168|move.w|d0, -(a7)
00116A|moveq|#$16, d0
00116C|move.w|d0, -(a7)
00116E|pea.l|-$4a(a6)
001172|jsr|$3c62.l
001178|lea.l|$c(a7), a7
00117C|cmpi.w|#$1, d0
001180|beq.b|$11a8
001182|move.l|#$5e6c, -(a7)
001188|move.l|$14(a6), -(a7)
00118C|move.l|$10(a6), -(a7)
001190|jsr|$23ea.l
001196|lea.l|$c(a7), a7
00119A|movea.l|-$4(a6), a0
00119E|move.w|-$4c(a6), $a6(a0)
0011A4|bra.w|$1234
0011A8|move.w|-$3a(a6), -(a7)
0011AC|jsr|$47b0.l
0011B2|addq.w|#$2, a7
0011B4|move.w|d0, -$3a(a6)
0011B8|move.l|-$38(a6), -(a7)
0011BC|jsr|$47a2.l
0011C2|addq.w|#$4, a7
0011C4|move.l|d0, -$38(a6)
0011C8|move.w|-$3a(a6), d0
0011CC|andi.w|#$ffef, d0
0011D0|move.w|d0, -$4e(a6)
0011D4|cmpi.w|#$7, -$4e(a6)
0011DA|bge.b|$11f2
0011DC|move.w|-$4e(a6), d0
0011E0|ext.l|d0
0011E2|lsl.l|#$4, d0
0011E4|movea.l|d0, a0
0011E6|adda.l|-$4(a6), a0
0011EA|move.l|$16(a0), d0
0011EE|sub.l|d0, -$38(a6)
0011F2|cmpi.w|#$9, -$4e(a6)
0011F8|bne.b|$120a
0011FA|move.l|-$38(a6), -(a7)
0011FE|jsr|$30c6.l
001204|addq.w|#$4, a7
001206|move.l|d0, -$38(a6)
00120A|move.w|-$4c(a6), d0
00120E|ext.l|d0
001210|lsl.l|#$2, d0
001212|movea.l|d0, a3
001214|adda.l|-$4(a6), a3
001218|move.l|-$4(a6), -(a7)
00121C|pea.l|-$4a(a6)
001220|jsr|$1300.l
001226|addq.w|#$8, a7
001228|move.l|d0, $a8(a3)
00122C|addq.w|#$1, -$4c(a6)
001230|bra.w|$1156
001234|clr.w|-$4c(a6)
001238|cmpi.w|#$9, -$4c(a6)
00123E|bge.b|$1270
001240|cmpi.w|#$7, -$4c(a6)
001246|beq.b|$126a
001248|move.w|-$4c(a6), d0
00124C|ext.l|d0
00124E|lsl.l|#$4, d0
001250|movea.l|d0, a1
001252|adda.l|#$6858, a1
001258|move.w|-$4c(a6), d0
00125C|ext.l|d0
00125E|lsl.l|#$2, d0
001260|movea.l|d0, a0
001262|adda.l|a6, a0
001264|move.l|-$2c(a0), d0
001268|add.l|d0, (a1)
00126A|addq.w|#$1, -$4c(a6)
00126E|bra.b|$1238
001270|moveq|#$1, d0
001272|bra.w|$12f6
001276|clr.w|$68fa.l
00127C|moveq|#$1, d0
00127E|move.w|d0, $68fc.l
001284|bra.w|$1012
001288|moveq|#$1, d0
00128A|move.w|d0, $68fa.l
001290|bra.b|$127c
001292|move.w|$68e6.l, d0
001298|ext.l|d0
00129A|lsl.l|#$2, d0
00129C|movea.l|d0, a0
00129E|adda.l|#$61ea, a0
0012A4|move.l|(a0), -(a7)
0012A6|move.l|#$5e3e, -(a7)
0012AC|move.l|$14(a6), -(a7)
0012B0|move.l|$10(a6), -(a7)
0012B4|jsr|$23ea.l
0012BA|lea.l|$10(a7), a7
0012BE|moveq|#$1, d0
0012C0|move.w|d0, -(a7)
0012C2|jsr|$46ec.l
0012C8|addq.w|#$2, a7
0012CA|bra.w|$1012
0012CE|move.w|-$30(a6), d0
0012D2|cmp.w|$68e6.l, d0
0012D8|beq.w|$1012
0012DC|move.l|#$5e57, -(a7)
0012E2|move.l|$14(a6), -(a7)
0012E6|move.l|$10(a6), -(a7)
0012EA|jsr|$23ea.l
0012F0|lea.l|$c(a7), a7
0012F4|clr.w|d0
0012F6|movem.l|-$54(a6), a3
0012FC|unlk|a6
0012FE|rts|
001300|link.w|a6, #$fff6
001304|movem.l|a4-a5, (a7)
001308|movea.l|$8(a6), a5
00130C|move.l|a5, -(a7)
00130E|jsr|$1816.l
001314|addq.w|#$4, a7
001316|move.w|d0, -$2(a6)
00131A|move.w|$10(a5), d0
00131E|andi.w|#$10, d0
001322|bne.b|$1344
001324|tst.w|$68f6.l
00132A|bne.b|$133e
00132C|tst.w|$68f4.l
001332|beq.w|$1440
001336|cmpi.b|#$4c, (a5)
00133A|bne.w|$1440
00133E|clr.l|d0
001340|bra.w|$153a
001344|move.w|-$2(a6), d1
001348|ext.l|d1
00134A|lsl.l|#$2, d1
00134C|movea.l|d1, a0
00134E|adda.l|#$6748, a0
001354|move.l|(a0), d0
001356|movea.l|d0, a4
001358|move.l|a4, d0
00135A|beq.w|$1440
00135E|move.w|$14(a4), d0
001362|andi.w|#$10, d0
001366|beq.w|$143a
00136A|moveq|#$10, d0
00136C|move.w|d0, -(a7)
00136E|move.l|a5, -(a7)
001370|pea.l|$4(a4)
001374|jsr|$361a.l
00137A|lea.l|$a(a7), a7
00137E|tst.w|d0
001380|bne.w|$143a
001384|cmpi.w|#$1a, $10(a5)
00138A|beq.b|$13da
00138C|cmpi.w|#$1a, $14(a4)
001392|beq.b|$13a6
001394|move.l|$c(a6), -(a7)
001398|move.l|a4, -(a7)
00139A|jsr|$1544.l
0013A0|addq.w|#$8, a7
0013A2|bra.w|$1538
0013A6|tst.l|$16(a4)
0013AA|beq.b|$13c6
0013AC|move.l|a5, -(a7)
0013AE|move.l|$c(a6), -(a7)
0013B2|move.l|$1a(a4), -(a7)
0013B6|jsr|$15a6.l
0013BC|lea.l|$c(a7), a7
0013C0|tst.w|d0
0013C2|beq.w|$1538
0013C6|tst.l|$16(a4)
0013CA|bne.b|$13d2
0013CC|subq.w|#$1, $68e0.l
0013D2|move.w|$10(a5), $14(a4)
0013D8|bra.b|$142a
0013DA|cmpi.w|#$1a, $14(a4)
0013E0|beq.b|$1404
0013E2|tst.l|$12(a5)
0013E6|beq.w|$1538
0013EA|pea.l|$4(a4)
0013EE|move.l|$1a(a4), -(a7)
0013F2|move.l|$c(a6), -(a7)
0013F6|jsr|$15a6.l
0013FC|lea.l|$c(a7), a7
001400|bra.w|$1538
001404|move.l|$16(a4), d0
001408|cmp.l|$12(a5), d0
00140C|bge.w|$1538
001410|tst.l|$16(a4)
001414|bne.b|$141c
001416|subq.w|#$1, $68e0.l
00141C|move.l|$12(a5), d0
001420|sub.l|$16(a4), d0
001424|add.l|d0, $68e2.l
00142A|move.l|$12(a5), $16(a4)
001430|move.l|$c(a6), $1a(a4)
001436|bra.w|$1538
00143A|movea.l|(a4), a4
00143C|bra.w|$1358
001440|moveq|#$20, d0
001442|move.w|d0, -(a7)
001444|jsr|$336e.l
00144A|addq.w|#$2, a7
00144C|movea.l|d0, a4
00144E|move.l|a4, d0
001450|bne.b|$1460
001452|move.l|#$5e7f, -(a7)
001458|jsr|$2382.l
00145E|addq.w|#$4, a7
001460|addi.l|#$16, $68c8.l
00146A|move.w|-$2(a6), d1
00146E|ext.l|d1
001470|lsl.l|#$2, d1
001472|movea.l|d1, a0
001474|adda.l|#$6748, a0
00147A|move.l|(a0), d0
00147C|move.l|d0, (a4)
00147E|move.w|-$2(a6), d0
001482|ext.l|d0
001484|lsl.l|#$2, d0
001486|movea.l|d0, a0
001488|adda.l|#$6748, a0
00148E|move.l|a4, (a0)
001490|movea.l|a5, a1
001492|lea.l|$4(a4), a0
001496|move.w|#$16, d0
00149A|bra.b|$14a2
00149C|move.b|(a1), (a0)
00149E|addq.w|#$1, a0
0014A0|addq.w|#$1, a1
0014A2|dbra|d0, $149c
0014A6|move.l|$c(a6), $1a(a4)
0014AC|moveq|#$10, d0
0014AE|move.w|d0, -(a7)
0014B0|move.l|#$5bc8, -(a7)
0014B6|pea.l|$4(a4)
0014BA|jsr|$361a.l
0014C0|lea.l|$a(a7), a7
0014C4|tst.w|d0
0014C6|bne.b|$14d0
0014C8|move.l|a4, $68e8.l
0014CE|bra.b|$1538
0014D0|moveq|#$10, d0
0014D2|move.w|d0, -(a7)
0014D4|move.l|#$5bd8, -(a7)
0014DA|pea.l|$4(a4)
0014DE|jsr|$361a.l
0014E4|lea.l|$a(a7), a7
0014E8|tst.w|d0
0014EA|bne.b|$14f4
0014EC|move.l|a4, $68ec.l
0014F2|bra.b|$1538
0014F4|moveq|#$10, d0
0014F6|move.w|d0, -(a7)
0014F8|move.l|#$5be8, -(a7)
0014FE|pea.l|$4(a4)
001502|jsr|$361a.l
001508|lea.l|$a(a7), a7
00150C|tst.w|d0
00150E|bne.b|$1518
001510|move.l|a4, $68f0.l
001516|bra.b|$1538
001518|cmpi.w|#$1a, $14(a4)
00151E|bne.b|$1538
001520|tst.l|$16(a4)
001524|bne.b|$152e
001526|addq.w|#$1, $68e0.l
00152C|bra.b|$1538
00152E|move.l|$16(a4), d0
001532|add.l|d0, $68e2.l
001538|move.l|a4, d0
00153A|movem.l|-$a(a6), a4-a5
001540|unlk|a6
001542|rts|
001544|link.w|a6, #$0
001548|movea.l|$c(a6), a0
00154C|tst.b|$8(a0)
001550|bne.b|$1570
001552|movea.l|$c(a6), a0
001556|move.l|$4(a0), -(a7)
00155A|move.l|#$5e8c, -(a7)
001560|move.l|$8(a6), -(a7)
001564|jsr|$246a.l
00156A|lea.l|$c(a7), a7
00156E|bra.b|$15a2
001570|move.l|$c(a6), d0
001574|move.l|d0, -(a7)
001576|move.w|#$8, d0
00157A|ext.l|d0
00157C|add.l|d0, (a7)
00157E|move.l|(a7)+, d0
001580|move.l|d0, -(a7)
001582|moveq|#$e, d0
001584|move.w|d0, -(a7)
001586|movea.l|$c(a6), a0
00158A|move.l|$4(a0), -(a7)
00158E|move.l|#$5ea1, -(a7)
001594|move.l|$8(a6), -(a7)
001598|jsr|$246a.l
00159E|lea.l|$12(a7), a7
0015A2|unlk|a6
0015A4|rts|
0015A6|link.w|a6, #$fffe
0015AA|movea.l|$10(a6), a0
0015AE|move.w|$10(a0), d0
0015B2|andi.w|#$ffef, d0
0015B6|move.w|d0, -$2(a6)
0015BA|cmpi.w|#$1, -$2(a6)
0015C0|beq.b|$15cc
0015C2|tst.w|-$2(a6)
0015C6|beq.b|$15cc
0015C8|moveq|#$1, d0
0015CA|bra.b|$1638
0015CC|movea.l|$c(a6), a0
0015D0|tst.b|$8(a0)
0015D4|bne.b|$15fc
0015D6|movea.l|$c(a6), a0
0015DA|move.l|$4(a0), -(a7)
0015DE|move.l|$10(a6), -(a7)
0015E2|moveq|#$10, d0
0015E4|move.w|d0, -(a7)
0015E6|move.l|#$5ec3, -(a7)
0015EC|move.l|$8(a6), -(a7)
0015F0|jsr|$2434.l
0015F6|lea.l|$12(a7), a7
0015FA|bra.b|$1636
0015FC|move.l|$c(a6), d0
001600|move.l|d0, -(a7)
001602|move.w|#$8, d0
001606|ext.l|d0
001608|add.l|d0, (a7)
00160A|move.l|(a7)+, d0
00160C|move.l|d0, -(a7)
00160E|moveq|#$e, d0
001610|move.w|d0, -(a7)
001612|movea.l|$c(a6), a0
001616|move.l|$4(a0), -(a7)
00161A|move.l|$10(a6), -(a7)
00161E|moveq|#$10, d0
001620|move.w|d0, -(a7)
001622|move.l|#$5eef, -(a7)
001628|move.l|$8(a6), -(a7)
00162C|jsr|$2434.l
001632|lea.l|$18(a7), a7
001636|clr.w|d0
001638|unlk|a6
00163A|rts|
00163C|link.w|a6, #$ffb0
001640|move.l|#$5f28, -(a7)
001646|move.l|$8(a6), -(a7)
00164A|jsr|$3bb6.l
001650|addq.w|#$8, a7
001652|move.l|d0, -$4(a6)
001656|bne.b|$166a
001658|move.l|$8(a6), -(a7)
00165C|move.l|#$5f2b, -(a7)
001662|jsr|$2382.l
001668|addq.w|#$8, a7
00166A|move.l|-$4(a6), -(a7)
00166E|moveq|#$1, d0
001670|move.w|d0, -(a7)
001672|moveq|#$30, d0
001674|move.w|d0, -(a7)
001676|pea.l|-$34(a6)
00167A|jsr|$3c62.l
001680|lea.l|$c(a7), a7
001684|cmpi.w|#$1, d0
001688|bne.w|$17b2
00168C|pea.l|-$34(a6)
001690|jsr|$189c.l
001696|addq.w|#$4, a7
001698|cmpi.w|#$107, -$34(a6)
00169E|beq.b|$16b6
0016A0|move.l|#$5f39, -(a7)
0016A6|move.l|$8(a6), -(a7)
0016AA|jsr|$23ca.l
0016B0|addq.w|#$8, a7
0016B2|bra.w|$17b2
0016B6|move.w|-$32(a6), d0
0016BA|andi.w|#$10, d0
0016BE|bne.b|$16c8
0016C0|move.l|#$5f44, -(a7)
0016C6|bra.b|$16a6
0016C8|move.w|-$30(a6), d0
0016CC|cmp.w|$68e6.l, d0
0016D2|beq.b|$16dc
0016D4|move.l|#$5f5b, -(a7)
0016DA|bra.b|$16a6
0016DC|moveq|#$1, d0
0016DE|move.w|d0, -(a7)
0016E0|pea.l|-$34(a6)
0016E4|jsr|$184e.l
0016EA|addq.w|#$4, a7
0016EC|move.l|d0, -(a7)
0016EE|move.l|-$4(a6), -(a7)
0016F2|jsr|$3dde.l
0016F8|lea.l|$a(a7), a7
0016FC|moveq|#$16, d0
0016FE|move.l|d0, -(a7)
001700|move.l|-$10(a6), -(a7)
001704|jsr|$50d2.l
00170A|addq.w|#$8, a7
00170C|move.w|d0, -$50(a6)
001710|tst.w|-$50(a6)
001714|beq.w|$17b2
001718|move.l|-$4(a6), -(a7)
00171C|moveq|#$1, d0
00171E|move.w|d0, -(a7)
001720|moveq|#$16, d0
001722|move.w|d0, -(a7)
001724|pea.l|-$4a(a6)
001728|jsr|$3c62.l
00172E|lea.l|$c(a7), a7
001732|cmpi.w|#$1, d0
001736|beq.b|$1742
001738|move.l|#$5f70, -(a7)
00173E|bra.w|$16a6
001742|move.w|-$3a(a6), -(a7)
001746|jsr|$47b0.l
00174C|addq.w|#$2, a7
00174E|move.w|d0, -$3a(a6)
001752|move.l|-$38(a6), -(a7)
001756|jsr|$47a2.l
00175C|addq.w|#$4, a7
00175E|move.l|d0, -$38(a6)
001762|move.w|-$3a(a6), d0
001766|andi.w|#$10, d0
00176A|beq.b|$17aa
00176C|cmpi.w|#$1a, -$3a(a6)
001772|beq.b|$17aa
001774|pea.l|-$4a(a6)
001778|jsr|$17b6.l
00177E|addq.w|#$4, a7
001780|move.l|d0, -$4e(a6)
001784|beq.b|$17aa
001786|movea.l|-$4e(a6), a0
00178A|moveq|#$19, d0
00178C|move.w|d0, $14(a0)
001790|move.l|-$38(a6), -(a7)
001794|jsr|$30c6.l
00179A|addq.w|#$4, a7
00179C|movea.l|-$4e(a6), a0
0017A0|move.l|d0, $16(a0)
0017A4|subq.w|#$1, $68e0.l
0017AA|subq.w|#$1, -$50(a6)
0017AE|bra.w|$1710
0017B2|unlk|a6
0017B4|rts|
0017B6|link.w|a6, #$fff8
0017BA|movem.l|a4-a5, (a7)
0017BE|movea.l|$8(a6), a5
0017C2|move.l|a5, -(a7)
0017C4|jsr|$1816.l
0017CA|addq.w|#$4, a7
0017CC|ext.l|d0
0017CE|lsl.l|#$2, d0
0017D0|movea.l|d0, a0
0017D2|adda.l|#$6748, a0
0017D8|move.l|(a0), d0
0017DA|movea.l|d0, a4
0017DC|move.l|a4, d0
0017DE|beq.b|$180a
0017E0|cmpi.w|#$1a, $14(a4)
0017E6|bne.b|$1806
0017E8|tst.l|$16(a4)
0017EC|bne.b|$1806
0017EE|moveq|#$10, d0
0017F0|move.w|d0, -(a7)
0017F2|move.l|a5, -(a7)
0017F4|pea.l|$4(a4)
0017F8|jsr|$361a.l
0017FE|lea.l|$a(a7), a7
001802|tst.w|d0
001804|beq.b|$180a
001806|movea.l|(a4), a4
001808|bra.b|$17dc
00180A|move.l|a4, d0
00180C|movem.l|-$8(a6), a4-a5
001812|unlk|a6
001814|rts|
001816|link.w|a6, #$fff4
00181A|movem.l|d6-d7/a5, (a7)
00181E|movea.l|$8(a6), a5
001822|clr.w|d6
001824|clr.w|d7
001826|tst.b|(a5)
001828|beq.b|$183a
00182A|cmpi.w|#$10, d6
00182E|bge.b|$183a
001830|move.b|(a5)+, d0
001832|ext.w|d0
001834|add.w|d0, d7
001836|addq.w|#$1, d6
001838|bra.b|$1826
00183A|move.w|d7, d0
00183C|ext.l|d0
00183E|divs.w|#$40, d0
001842|swap|d0
001844|movem.l|-$c(a6), d6-d7/a5
00184A|unlk|a6
00184C|rts|
00184E|link.w|a6, #$fff4
001852|movem.l|d6-d7/a5, (a7)
001856|movea.l|$8(a6), a5
00185A|move.w|$6(a5), d0
00185E|subi.w|#$30, d0
001862|ext.l|d0
001864|move.l|d0, d7
001866|clr.w|d6
001868|cmpi.w|#$7, d6
00186C|bge.b|$1890
00186E|cmpi.w|#$2, d6
001872|beq.b|$187a
001874|cmpi.w|#$5, d6
001878|bne.b|$187e
00187A|addq.w|#$1, d6
00187C|bra.b|$1868
00187E|move.w|d6, d0
001880|ext.l|d0
001882|lsl.l|#$2, d0
001884|movea.l|d0, a0
001886|adda.l|a5, a0
001888|move.l|$8(a0), d0
00188C|add.l|d0, d7
00188E|bra.b|$187a
001890|move.l|d7, d0
001892|movem.l|-$c(a6), d6-d7/a5
001898|unlk|a6
00189A|rts|
00189C|link.w|a6, #$fff4
0018A0|movem.l|a3-a5, (a7)
0018A4|movea.l|$8(a6), a5
0018A8|move.w|(a5), -(a7)
0018AA|jsr|$47b0.l
0018B0|addq.w|#$2, a7
0018B2|move.w|d0, (a5)
0018B4|move.w|$2(a5), -(a7)
0018B8|jsr|$47b0.l
0018BE|addq.w|#$2, a7
0018C0|move.w|d0, $2(a5)
0018C4|move.w|$4(a5), -(a7)
0018C8|jsr|$47b0.l
0018CE|addq.w|#$2, a7
0018D0|move.w|d0, $4(a5)
0018D4|move.w|$6(a5), -(a7)
0018D8|jsr|$47b0.l
0018DE|addq.w|#$2, a7
0018E0|move.w|d0, $6(a5)
0018E4|lea.l|$8(a5), a4
0018E8|lea.l|$2c(a5), a3
0018EC|cmpa.l|a3, a4
0018EE|bcc.b|$1900
0018F0|move.l|(a4), -(a7)
0018F2|jsr|$47a2.l
0018F8|addq.w|#$4, a7
0018FA|move.l|d0, (a4)
0018FC|addq.l|#$4, a4
0018FE|bra.b|$18ec
001900|movem.l|-$c(a6), a3-a5
001906|unlk|a6
001908|rts|
00190A|link.w|a6, #$ffc4
00190E|movem.l|d7/a3, (a7)
001912|movea.l|$8(a6), a0
001916|tst.l|$4(a0)
00191A|bne.b|$192c
00191C|move.l|$8(a6), -(a7)
001920|jsr|$1fbc.l
001926|addq.w|#$4, a7
001928|bra.w|$1fb2
00192C|tst.w|$68f8.l
001932|beq.b|$1946
001934|move.l|#$5fd8, -(a7)
00193A|move.l|$8(a6), -(a7)
00193E|jsr|$2434.l
001944|addq.w|#$8, a7
001946|clr.w|-$1a(a6)
00194A|cmpi.w|#$9, -$1a(a6)
001950|bge.w|$1a9c
001954|cmpi.w|#$8, -$1a(a6)
00195A|beq.b|$1976
00195C|move.w|-$1a(a6), d0
001960|ext.l|d0
001962|lsl.l|#$2, d0
001964|movea.l|d0, a0
001966|adda.l|#$6902, a0
00196C|tst.l|(a0)
00196E|bne.b|$1976
001970|addq.w|#$1, -$1a(a6)
001974|bra.b|$194a
001976|movea.l|$8(a6), a0
00197A|move.l|$5fa8.l, d0
001980|cmp.l|$4(a0), d0
001984|beq.b|$19f4
001986|tst.l|$5fa8.l
00198C|beq.b|$19a8
00198E|move.w|-$1a(a6), d0
001992|ext.l|d0
001994|lsl.l|#$2, d0
001996|movea.l|d0, a0
001998|adda.l|#$6926, a0
00199E|move.l|(a0), -(a7)
0019A0|jsr|$42ea.l
0019A6|addq.w|#$4, a7
0019A8|move.w|-$1a(a6), d0
0019AC|ext.l|d0
0019AE|lsl.l|#$2, d0
0019B0|movea.l|d0, a3
0019B2|adda.l|#$6926, a3
0019B8|move.l|#$5fe0, -(a7)
0019BE|movea.l|$8(a6), a0
0019C2|move.l|$4(a0), -(a7)
0019C6|jsr|$3bb6.l
0019CC|addq.w|#$8, a7
0019CE|move.l|d0, (a3)
0019D0|bne.b|$19f4
0019D2|move.l|#$5fe3, -(a7)
0019D8|movea.l|$8(a6), a0
0019DC|move.l|$4(a0), -(a7)
0019E0|jsr|$23ca.l
0019E6|addq.w|#$8, a7
0019E8|moveq|#$1, d0
0019EA|move.w|d0, -(a7)
0019EC|jsr|$46ec.l
0019F2|addq.w|#$2, a7
0019F4|clr.w|-(a7)
0019F6|move.w|-$1a(a6), d0
0019FA|ext.l|d0
0019FC|lsl.l|#$4, d0
0019FE|movea.l|d0, a0
001A00|adda.l|$8(a6), a0
001A04|move.l|$1a(a0), -(a7)
001A08|move.w|-$1a(a6), d0
001A0C|ext.l|d0
001A0E|lsl.l|#$2, d0
001A10|movea.l|d0, a0
001A12|adda.l|#$6926, a0
001A18|move.l|(a0), -(a7)
001A1A|jsr|$3dde.l
001A20|lea.l|$a(a7), a7
001A24|tst.w|$68f8.l
001A2A|beq.w|$1970
001A2E|move.w|-$1a(a6), d0
001A32|ext.l|d0
001A34|lsl.l|#$4, d0
001A36|movea.l|d0, a0
001A38|adda.l|$8(a6), a0
001A3C|tst.l|$1e(a0)
001A40|beq.w|$1970
001A44|cmpi.w|#$5, -$1a(a6)
001A4A|bgt.w|$1970
001A4E|move.w|-$1a(a6), d0
001A52|ext.l|d0
001A54|lsl.l|#$4, d0
001A56|movea.l|d0, a0
001A58|adda.l|#$6850, a0
001A5E|move.l|(a0), -(a7)
001A60|move.w|-$1a(a6), d0
001A64|ext.l|d0
001A66|lsl.l|#$4, d0
001A68|movea.l|d0, a0
001A6A|adda.l|$8(a6), a0
001A6E|move.l|$16(a0), -(a7)
001A72|move.w|-$1a(a6), d0
001A76|ext.l|d0
001A78|lsl.l|#$4, d0
001A7A|movea.l|d0, a0
001A7C|adda.l|$8(a6), a0
001A80|move.l|$1e(a0), -(a7)
001A84|move.w|-$1a(a6), -(a7)
001A88|move.l|#$5ff7, -(a7)
001A8E|jsr|$2368.l
001A94|lea.l|$12(a7), a7
001A98|bra.w|$1970
001A9C|movea.l|$8(a6), a0
001AA0|move.l|$4(a0), d0
001AA4|move.l|d0, $5fa8.l
001AAA|move.l|$6946.l, -$2c(a6)
001AB2|move.l|$8(a6), d0
001AB6|move.l|d0, -(a7)
001AB8|move.w|#$96, d0
001ABC|ext.l|d0
001ABE|add.l|d0, (a7)
001AC0|move.l|(a7)+, d0
001AC2|move.l|d0, -$8(a6)
001AC6|move.l|$6922.l, -$34(a6)
001ACE|move.l|#$68d0, -$10(a6)
001AD6|move.l|-$8(a6), -(a7)
001ADA|move.l|-$2c(a6), -(a7)
001ADE|jsr|$21aa.l
001AE4|addq.w|#$8, a7
001AE6|move.w|d0, -$16(a6)
001AEA|cmpi.w|#$ffff, d0
001AEE|beq.w|$1ef8
001AF2|move.l|-$8(a6), -(a7)
001AF6|move.l|-$2c(a6), -(a7)
001AFA|jsr|$2324.l
001B00|addq.w|#$8, a7
001B02|move.l|d0, -$1e(a6)
001B06|clr.w|-$1a(a6)
001B0A|move.l|$8(a6), d0
001B0E|move.l|d0, -(a7)
001B10|move.w|#$16, d0
001B14|ext.l|d0
001B16|add.l|d0, (a7)
001B18|move.l|(a7)+, d0
001B1A|move.l|d0, -$4(a6)
001B1E|cmpi.w|#$7, -$1a(a6)
001B24|bge.b|$1b58
001B26|movea.l|-$4(a6), a0
001B2A|move.l|-$1e(a6), d0
001B2E|cmp.l|(a0), d0
001B30|bcs.b|$1b46
001B32|movea.l|-$4(a6), a1
001B36|movea.l|-$4(a6), a0
001B3A|move.l|(a0), d0
001B3C|add.l|$8(a1), d0
001B40|cmp.l|-$1e(a6), d0
001B44|bhi.b|$1b58
001B46|addq.w|#$1, -$1a(a6)
001B4A|movea.l|-$4(a6), a0
001B4E|adda.w|#$10, a0
001B52|move.l|a0, -$4(a6)
001B56|bra.b|$1b1e
001B58|cmpi.w|#$2, -$1a(a6)
001B5E|beq.b|$1b70
001B60|cmpi.w|#$5, -$1a(a6)
001B66|beq.b|$1b70
001B68|cmpi.w|#$7, -$1a(a6)
001B6E|bne.b|$1b8c
001B70|move.l|-$1e(a6), -(a7)
001B74|move.l|#$6022, -(a7)
001B7A|move.l|$8(a6), -(a7)
001B7E|jsr|$2434.l
001B84|lea.l|$c(a7), a7
001B88|bra.w|$1ad6
001B8C|move.w|-$1a(a6), d1
001B90|ext.l|d1
001B92|lsl.l|#$2, d1
001B94|movea.l|d1, a0
001B96|adda.l|#$6926, a0
001B9C|move.l|(a0), d0
001B9E|move.l|d0, -$28(a6)
001BA2|move.w|-$1a(a6), d1
001BA6|ext.l|d1
001BA8|lsl.l|#$2, d1
001BAA|movea.l|d1, a0
001BAC|adda.l|#$6902, a0
001BB2|move.l|(a0), d0
001BB4|move.l|d0, -$30(a6)
001BB8|move.w|-$1a(a6), d0
001BBC|ext.l|d0
001BBE|lsl.l|#$4, d0
001BC0|addi.l|#$6850, d0
001BC6|move.l|d0, -$c(a6)
001BCA|movea.l|-$4(a6), a0
001BCE|move.l|(a0), d0
001BD0|cmp.l|-$1e(a6), d0
001BD4|bcc.b|$1bfc
001BD6|move.l|-$c(a6), -(a7)
001BDA|move.l|-$30(a6), -(a7)
001BDE|move.l|-$4(a6), -(a7)
001BE2|move.l|-$28(a6), -(a7)
001BE6|jsr|$21aa.l
001BEC|addq.w|#$8, a7
001BEE|move.w|d0, -(a7)
001BF0|jsr|$2306.l
001BF6|lea.l|$a(a7), a7
001BFA|bra.b|$1bca
001BFC|clr.l|-$22(a6)
001C00|move.w|-$16(a6), d0
001C04|andi.w|#$f, d0
001C08|move.w|d0, -$18(a6)
001C0C|cmpi.w|#$9, d0
001C10|bhi.w|$1e42
001C14|lsl.w|#$2, d0
001C16|movea.w|d0, a0
001C18|adda.l|#$5a48, a0
001C1E|movea.l|(a0), a0
001C20|jmp|(a0)
001C22|move.w|-$16(a6), d0
001C26|andi.w|#$10, d0
001C2A|beq.b|$1c3c
001C2C|movea.l|-$c(a6), a1
001C30|movea.l|-$4(a6), a0
001C34|move.l|(a0), d0
001C36|sub.l|(a1), d0
001C38|add.l|d0, -$22(a6)
001C3C|move.w|-$16(a6), d0
001C40|andi.w|#$e0, d0
001C44|movea.l|#$5a70, a0
001C4A|move.w|#$3, d1
001C4E|bra.b|$1c52
001C50|addq.w|#$4, a0
001C52|cmp.w|(a0)+, d0
001C54|dbeq|d1, $1c50
001C58|movea.l|(a0), a0
001C5A|jmp|(a0)
001C5C|bra.w|$1ad6
001C60|move.l|-$8(a6), -(a7)
001C64|move.l|-$2c(a6), -(a7)
001C68|jsr|$212e.l
001C6E|addq.w|#$8, a7
001C70|move.w|d0, -$24(a6)
001C74|movea.l|$8(a6), a0
001C78|move.w|-$24(a6), d0
001C7C|cmp.w|$a6(a0), d0
001C80|bcs.b|$1c9c
001C82|move.w|-$24(a6), -(a7)
001C86|move.l|#$6040, -(a7)
001C8C|move.l|$8(a6), -(a7)
001C90|jsr|$2434.l
001C96|lea.l|$a(a7), a7
001C9A|bra.b|$1c22
001C9C|move.w|-$24(a6), d1
001CA0|swap|d1
001CA2|clr.w|d1
001CA4|swap|d1
001CA6|lsl.l|#$2, d1
001CA8|movea.l|d1, a0
001CAA|adda.l|$8(a6), a0
001CAE|move.l|$a8(a0), d0
001CB2|move.l|d0, -$14(a6)
001CB6|bne.b|$1cc4
001CB8|move.w|-$24(a6), -(a7)
001CBC|move.l|#$6057, -(a7)
001CC2|bra.b|$1c8c
001CC4|movea.l|-$14(a6), a0
001CC8|move.w|$14(a0), d0
001CCC|cmpi.w|#$1a, d0
001CD0|bne.b|$1d44
001CD2|tst.l|-$34(a6)
001CD6|beq.w|$1c22
001CDA|move.l|-$10(a6), -(a7)
001CDE|move.l|-$34(a6), -(a7)
001CE2|move.w|-$16(a6), -(a7)
001CE6|jsr|$2306.l
001CEC|lea.l|$a(a7), a7
001CF0|move.l|-$10(a6), -(a7)
001CF4|move.l|-$34(a6), -(a7)
001CF8|movea.l|-$c(a6), a0
001CFC|move.l|(a0), d0
001CFE|lsr.l|#$8, d0
001D00|lsr.l|#$8, d0
001D02|move.w|d0, -(a7)
001D04|jsr|$228a.l
001D0A|lea.l|$a(a7), a7
001D0E|move.l|-$10(a6), -(a7)
001D12|move.l|-$34(a6), -(a7)
001D16|movea.l|-$c(a6), a0
001D1A|move.w|$2(a0), d0
001D1E|move.w|d0, -(a7)
001D20|jsr|$228a.l
001D26|lea.l|$a(a7), a7
001D2A|move.l|-$10(a6), -(a7)
001D2E|move.l|-$34(a6), -(a7)
001D32|movea.l|-$14(a6), a0
001D36|move.w|$1e(a0), -(a7)
001D3A|jsr|$228a.l
001D40|bra.w|$1c96
001D44|movea.l|-$14(a6), a0
001D48|move.l|$16(a0), d0
001D4C|move.l|d0, -$22(a6)
001D50|tst.l|-$34(a6)
001D54|beq.w|$1c22
001D58|move.l|-$10(a6), -(a7)
001D5C|move.l|-$34(a6), -(a7)
001D60|move.w|-$16(a6), d1
001D64|andi.w|#$fff0, d1
001D68|movea.l|-$14(a6), a0
001D6C|move.w|$14(a0), d0
001D70|andi.w|#$f, d0
001D74|or.w|d1, d0
001D76|move.w|d0, -(a7)
001D78|jsr|$2306.l
001D7E|lea.l|$a(a7), a7
001D82|move.l|-$10(a6), -(a7)
001D86|move.l|-$34(a6), -(a7)
001D8A|movea.l|-$c(a6), a0
001D8E|move.l|(a0), d0
001D90|lsr.l|#$8, d0
001D92|lsr.l|#$8, d0
001D94|move.w|d0, -(a7)
001D96|jsr|$228a.l
001D9C|lea.l|$a(a7), a7
001DA0|move.l|-$10(a6), -(a7)
001DA4|move.l|-$34(a6), -(a7)
001DA8|movea.l|-$c(a6), a0
001DAC|move.w|$2(a0), d0
001DB0|move.w|d0, -(a7)
001DB2|jsr|$228a.l
001DB8|lea.l|$a(a7), a7
001DBC|movea.l|-$10(a6), a0
001DC0|subq.l|#$2, $8(a0)
001DC4|bra.w|$1c22
001DC8|move.w|-$18(a6), d0
001DCC|ext.l|d0
001DCE|lsl.l|#$4, d0
001DD0|movea.l|d0, a1
001DD2|adda.l|$8(a6), a1
001DD6|move.w|-$18(a6), d0
001DDA|ext.l|d0
001DDC|lsl.l|#$4, d0
001DDE|movea.l|d0, a0
001DE0|adda.l|#$6850, a0
001DE6|move.l|(a0), d0
001DE8|sub.l|$16(a1), d0
001DEC|add.l|d0, -$22(a6)
001DF0|tst.l|-$34(a6)
001DF4|beq.w|$1c22
001DF8|move.l|-$10(a6), -(a7)
001DFC|move.l|-$34(a6), -(a7)
001E00|move.w|-$16(a6), -(a7)
001E04|jsr|$2306.l
001E0A|lea.l|$a(a7), a7
001E0E|move.l|-$10(a6), -(a7)
001E12|move.l|-$34(a6), -(a7)
001E16|movea.l|-$c(a6), a0
001E1A|move.l|(a0), d0
001E1C|lsr.l|#$8, d0
001E1E|lsr.l|#$8, d0
001E20|move.w|d0, -(a7)
001E22|jsr|$228a.l
001E28|lea.l|$a(a7), a7
001E2C|move.l|-$10(a6), -(a7)
001E30|move.l|-$34(a6), -(a7)
001E34|movea.l|-$c(a6), a0
001E38|move.w|$2(a0), d0
001E3C|move.w|d0, -(a7)
001E3E|bra.w|$1d3a
001E42|move.w|-$16(a6), -(a7)
001E46|move.l|#$606a, -(a7)
001E4C|move.l|$8(a6), -(a7)
001E50|jsr|$2434.l
001E56|lea.l|$a(a7), a7
001E5A|bra.w|$1ad6
001E5E|move.l|-$4(a6), -(a7)
001E62|move.l|-$28(a6), -(a7)
001E66|jsr|$21aa.l
001E6C|addq.w|#$8, a7
001E6E|ext.l|d0
001E70|add.l|d0, -$22(a6)
001E74|move.l|-$c(a6), -(a7)
001E78|move.l|-$30(a6), -(a7)
001E7C|move.w|-$20(a6), d0
001E80|move.w|d0, -(a7)
001E82|jsr|$2306.l
001E88|bra.b|$1e56
001E8A|move.l|-$4(a6), -(a7)
001E8E|move.l|-$28(a6), -(a7)
001E92|jsr|$20a0.l
001E98|addq.w|#$8, a7
001E9A|swap|d0
001E9C|clr.w|d0
001E9E|swap|d0
001EA0|add.l|d0, -$22(a6)
001EA4|move.l|-$c(a6), -(a7)
001EA8|move.l|-$30(a6), -(a7)
001EAC|move.w|-$20(a6), d0
001EB0|move.w|d0, -(a7)
001EB2|jsr|$21da.l
001EB8|bra.b|$1e56
001EBA|move.l|-$4(a6), -(a7)
001EBE|move.l|-$28(a6), -(a7)
001EC2|jsr|$20d0.l
001EC8|addq.w|#$8, a7
001ECA|move.l|d0, -(a7)
001ECC|jsr|$30c6.l
001ED2|addq.w|#$4, a7
001ED4|add.l|d0, -$22(a6)
001ED8|move.l|-$c(a6), -(a7)
001EDC|move.l|-$30(a6), -(a7)
001EE0|move.l|-$22(a6), -(a7)
001EE4|jsr|$3070.l
001EEA|addq.w|#$4, a7
001EEC|move.l|d0, -(a7)
001EEE|jsr|$2214.l
001EF4|bra.w|$1b84
001EF8|clr.w|-$1a(a6)
001EFC|cmpi.w|#$7, -$1a(a6)
001F02|bge.w|$1f96
001F06|move.w|-$1a(a6), d1
001F0A|ext.l|d1
001F0C|lsl.l|#$2, d1
001F0E|movea.l|d1, a0
001F10|adda.l|#$6902, a0
001F16|move.l|(a0), d0
001F18|move.l|d0, -$30(a6)
001F1C|bne.b|$1f24
001F1E|addq.w|#$1, -$1a(a6)
001F22|bra.b|$1efc
001F24|move.w|-$1a(a6), d1
001F28|ext.l|d1
001F2A|lsl.l|#$2, d1
001F2C|movea.l|d1, a0
001F2E|adda.l|#$6926, a0
001F34|move.l|(a0), d0
001F36|move.l|d0, -$28(a6)
001F3A|move.w|-$1a(a6), d0
001F3E|ext.l|d0
001F40|lsl.l|#$4, d0
001F42|add.l|$8(a6), d0
001F46|move.l|d0, -(a7)
001F48|move.w|#$16, d0
001F4C|ext.l|d0
001F4E|add.l|d0, (a7)
001F50|move.l|(a7)+, d0
001F52|move.l|d0, -$4(a6)
001F56|move.w|-$1a(a6), d0
001F5A|ext.l|d0
001F5C|lsl.l|#$4, d0
001F5E|addi.l|#$6850, d0
001F64|move.l|d0, -$c(a6)
001F68|move.l|-$4(a6), -(a7)
001F6C|move.l|-$28(a6), -(a7)
001F70|jsr|$21aa.l
001F76|addq.w|#$8, a7
001F78|move.w|d0, d7
001F7A|cmpi.w|#$ffff, d0
001F7E|beq.b|$1f1e
001F80|move.l|-$c(a6), -(a7)
001F84|move.l|-$30(a6), -(a7)
001F88|move.w|d7, -(a7)
001F8A|jsr|$2306.l
001F90|lea.l|$a(a7), a7
001F94|bra.b|$1f68
001F96|movea.l|$8(a6), a0
001F9A|move.l|$6e(a0), d0
001F9E|add.l|d0, $68a0.l
001FA4|movea.l|$8(a6), a0
001FA8|move.l|$3e(a0), d0
001FAC|add.l|d0, $6870.l
001FB2|movem.l|-$3c(a6), d7/a3
001FB8|unlk|a6
001FBA|rts|
001FBC|link.w|a6, #$ffec
001FC0|movem.l|d7/a3-a5, (a7)
001FC4|movea.l|$8(a6), a5
001FC8|clr.w|d7
001FCA|cmpi.w|#$6, d7
001FCE|bge.b|$1fe8
001FD0|move.w|d7, d1
001FD2|ext.l|d1
001FD4|lsl.l|#$4, d1
001FD6|movea.l|d1, a0
001FD8|adda.l|a5, a0
001FDA|move.l|$1e(a0), d0
001FDE|move.l|d0, -$4(a6)
001FE2|bne.b|$1fe8
001FE4|addq.w|#$1, d7
001FE6|bra.b|$1fca
001FE8|tst.w|$68f8.l
001FEE|beq.b|$2014
001FF0|move.l|-$4(a6), -(a7)
001FF4|move.w|d7, d0
001FF6|ext.l|d0
001FF8|lsl.l|#$2, d0
001FFA|movea.l|d0, a0
001FFC|adda.l|#$5f84, a0
002002|move.l|(a0), -(a7)
002004|move.l|#$6085, -(a7)
00200A|jsr|$2368.l
002010|lea.l|$c(a7), a7
002014|move.w|d7, d0
002016|ext.l|d0
002018|lsl.l|#$2, d0
00201A|movea.l|d0, a0
00201C|adda.l|#$6902, a0
002022|move.l|(a0), d1
002024|movea.l|d1, a4
002026|move.l|a4, d0
002028|beq.b|$2056
00202A|move.w|d7, d0
00202C|ext.l|d0
00202E|lsl.l|#$4, d0
002030|addi.l|#$6850, d0
002036|movea.l|d0, a3
002038|move.l|-$4(a6), d0
00203C|subq.l|#$1, -$4(a6)
002040|tst.l|d0
002042|ble.b|$2056
002044|move.l|a3, -(a7)
002046|move.l|a4, -(a7)
002048|clr.w|-(a7)
00204A|jsr|$2306.l
002050|lea.l|$a(a7), a7
002054|bra.b|$2038
002056|movem.l|-$14(a6), d7/a3-a5
00205C|unlk|a6
00205E|rts|
002060|link.w|a6, #$fff0
002064|movem.l|d7/a3-a5, (a7)
002068|movea.l|$8(a6), a5
00206C|move.w|$c(a6), d7
002070|movea.l|$e(a6), a4
002074|movea.l|$12(a6), a3
002078|move.w|d7, d0
00207A|subq.w|#$1, d7
00207C|tst.w|d0
00207E|beq.b|$2096
002080|move.l|a3, -(a7)
002082|move.l|a4, -(a7)
002084|move.b|(a5)+, d0
002086|ext.w|d0
002088|move.w|d0, -(a7)
00208A|jsr|$2306.l
002090|lea.l|$a(a7), a7
002094|bra.b|$2078
002096|movem.l|-$10(a6), d7/a3-a5
00209C|unlk|a6
00209E|rts|
0020A0|link.w|a6, #$0
0020A4|tst.w|$68fa.l
0020AA|bne.b|$20bc
0020AC|move.l|$c(a6), -(a7)
0020B0|move.l|$8(a6), -(a7)
0020B4|jsr|$212e.l
0020BA|bra.b|$20ca
0020BC|move.l|$c(a6), -(a7)
0020C0|move.l|$8(a6), -(a7)
0020C4|jsr|$216c.l
0020CA|addq.w|#$8, a7
0020CC|unlk|a6
0020CE|rts|
0020D0|link.w|a6, #$fff4
0020D4|movem.l|d5-d7, (a7)
0020D8|move.l|$c(a6), -(a7)
0020DC|move.l|$8(a6), -(a7)
0020E0|jsr|$20a0.l
0020E6|addq.w|#$8, a7
0020E8|move.w|d0, d7
0020EA|move.l|$c(a6), -(a7)
0020EE|move.l|$8(a6), -(a7)
0020F2|jsr|$20a0.l
0020F8|addq.w|#$8, a7
0020FA|move.w|d0, d6
0020FC|tst.w|$68fc.l
002102|bne.b|$2112
002104|clr.l|d1
002106|move.w|d6, d1
002108|lsl.l|#$8, d1
00210A|lsl.l|#$8, d1
00210C|clr.l|d0
00210E|move.w|d7, d0
002110|bra.b|$211e
002112|clr.l|d1
002114|move.w|d7, d1
002116|lsl.l|#$8, d1
002118|lsl.l|#$8, d1
00211A|clr.l|d0
00211C|move.w|d6, d0
00211E|add.l|d1, d0
002120|move.l|d0, d5
002122|move.l|d5, d0
002124|movem.l|-$c(a6), d5-d7
00212A|unlk|a6
00212C|rts|
00212E|link.w|a6, #$fffc
002132|movem.l|d7, (a7)
002136|move.l|$c(a6), -(a7)
00213A|move.l|$8(a6), -(a7)
00213E|jsr|$21aa.l
002144|addq.w|#$8, a7
002146|move.b|d0, d7
002148|move.l|$c(a6), -(a7)
00214C|move.l|$8(a6), -(a7)
002150|jsr|$21aa.l
002156|addq.w|#$8, a7
002158|move.w|d0, d1
00215A|lsl.w|#$8, d1
00215C|clr.w|d0
00215E|move.b|d7, d0
002160|or.w|d1, d0
002162|movem.l|-$4(a6), d7
002168|unlk|a6
00216A|rts|
00216C|link.w|a6, #$fffc
002170|movem.l|d7, (a7)
002174|move.l|$c(a6), -(a7)
002178|move.l|$8(a6), -(a7)
00217C|jsr|$21aa.l
002182|addq.w|#$8, a7
002184|move.b|d0, d7
002186|move.l|$c(a6), -(a7)
00218A|move.l|$8(a6), -(a7)
00218E|jsr|$21aa.l
002194|addq.w|#$8, a7
002196|move.w|d0, d1
002198|clr.w|d0
00219A|move.b|d7, d0
00219C|lsl.w|#$8, d0
00219E|or.w|d1, d0
0021A0|movem.l|-$4(a6), d7
0021A6|unlk|a6
0021A8|rts|
0021AA|link.w|a6, #$0
0021AE|movea.l|$c(a6), a0
0021B2|tst.l|$8(a0)
0021B6|bne.b|$21bc
0021B8|moveq|#$ff, d0
0021BA|bra.b|$21d6
0021BC|movea.l|$c(a6), a0
0021C0|subq.l|#$1, $8(a0)
0021C4|movea.l|$c(a6), a0
0021C8|addq.l|#$1, (a0)
0021CA|move.l|$8(a6), -(a7)
0021CE|jsr|$3b1a.l
0021D4|addq.w|#$4, a7
0021D6|unlk|a6
0021D8|rts|
0021DA|link.w|a6, #$0
0021DE|tst.w|$68fa.l
0021E4|bne.b|$21fa
0021E6|move.l|$e(a6), -(a7)
0021EA|move.l|$a(a6), -(a7)
0021EE|move.w|$8(a6), -(a7)
0021F2|jsr|$228a.l
0021F8|bra.b|$220c
0021FA|move.l|$e(a6), -(a7)
0021FE|move.l|$a(a6), -(a7)
002202|move.w|$8(a6), -(a7)
002206|jsr|$22c8.l
00220C|lea.l|$a(a7), a7
002210|unlk|a6
002212|rts|
002214|link.w|a6, #$fff4
002218|movem.l|d5-d7, (a7)
00221C|move.l|$8(a6), d7
002220|move.l|d7, d0
002222|lsr.l|#$8, d0
002224|lsr.l|#$8, d0
002226|move.w|d0, d6
002228|move.l|d7, d0
00222A|andi.w|#$ffff, d0
00222E|move.w|d0, d5
002230|tst.w|$68fc.l
002236|bne.b|$2258
002238|move.l|$10(a6), -(a7)
00223C|move.l|$c(a6), -(a7)
002240|move.w|d5, -(a7)
002242|jsr|$21da.l
002248|lea.l|$a(a7), a7
00224C|move.l|$10(a6), -(a7)
002250|move.l|$c(a6), -(a7)
002254|move.w|d6, -(a7)
002256|bra.b|$2276
002258|move.l|$10(a6), -(a7)
00225C|move.l|$c(a6), -(a7)
002260|move.w|d6, -(a7)
002262|jsr|$21da.l
002268|lea.l|$a(a7), a7
00226C|move.l|$10(a6), -(a7)
002270|move.l|$c(a6), -(a7)
002274|move.w|d5, -(a7)
002276|jsr|$21da.l
00227C|lea.l|$a(a7), a7
002280|movem.l|-$c(a6), d5-d7
002286|unlk|a6
002288|rts|
00228A|link.w|a6, #$0
00228E|move.l|$e(a6), -(a7)
002292|move.l|$a(a6), -(a7)
002296|move.w|$8(a6), d0
00229A|andi.w|#$ff, d0
00229E|move.w|d0, -(a7)
0022A0|jsr|$2306.l
0022A6|lea.l|$a(a7), a7
0022AA|move.l|$e(a6), -(a7)
0022AE|move.l|$a(a6), -(a7)
0022B2|move.w|$8(a6), d0
0022B6|lsr.w|#$8, d0
0022B8|move.w|d0, -(a7)
0022BA|jsr|$2306.l
0022C0|lea.l|$a(a7), a7
0022C4|unlk|a6
0022C6|rts|
0022C8|link.w|a6, #$0
0022CC|move.l|$e(a6), -(a7)
0022D0|move.l|$a(a6), -(a7)
0022D4|move.w|$8(a6), d0
0022D8|lsr.w|#$8, d0
0022DA|move.w|d0, -(a7)
0022DC|jsr|$2306.l
0022E2|lea.l|$a(a7), a7
0022E6|move.l|$e(a6), -(a7)
0022EA|move.l|$a(a6), -(a7)
0022EE|move.w|$8(a6), d0
0022F2|andi.w|#$ff, d0
0022F6|move.w|d0, -(a7)
0022F8|jsr|$2306.l
0022FE|lea.l|$a(a7), a7
002302|unlk|a6
002304|rts|
002306|link.w|a6, #$0
00230A|movea.l|$e(a6), a0
00230E|addq.l|#$1, (a0)
002310|move.l|$a(a6), -(a7)
002314|move.w|$8(a6), -(a7)
002318|jsr|$3b60.l
00231E|addq.w|#$6, a7
002320|unlk|a6
002322|rts|
002324|link.w|a6, #$fff8
002328|movem.l|d6-d7, (a7)
00232C|move.l|$c(a6), -(a7)
002330|move.l|$8(a6), -(a7)
002334|jsr|$212e.l
00233A|addq.w|#$8, a7
00233C|move.w|d0, d7
00233E|move.l|$c(a6), -(a7)
002342|move.l|$8(a6), -(a7)
002346|jsr|$212e.l
00234C|addq.w|#$8, a7
00234E|move.w|d0, d6
002350|clr.l|d1
002352|move.w|d7, d1
002354|lsl.l|#$8, d1
002356|lsl.l|#$8, d1
002358|clr.l|d0
00235A|move.w|d6, d0
00235C|add.l|d1, d0
00235E|movem.l|-$8(a6), d6-d7
002364|unlk|a6
002366|rts|
002368|link.w|a6, #$0
00236C|pea.l|$8(a6)
002370|move.l|#$609e, -(a7)
002376|jsr|$3660.l
00237C|addq.w|#$8, a7
00237E|unlk|a6
002380|rts|
002382|link.w|a6, #$0
002386|pea.l|$8(a6)
00238A|move.l|#$60a6, -(a7)
002390|move.l|#$6584, -(a7)
002396|jsr|$367a.l
00239C|lea.l|$c(a7), a7
0023A0|moveq|#$1, d0
0023A2|move.w|d0, -(a7)
0023A4|jsr|$46ec.l
0023AA|addq.w|#$2, a7
0023AC|unlk|a6
0023AE|rts|
0023B0|link.w|a6, #$0
0023B4|pea.l|$8(a6)
0023B8|move.l|#$60ae, -(a7)
0023BE|jsr|$2382.l
0023C4|addq.w|#$8, a7
0023C6|unlk|a6
0023C8|rts|
0023CA|link.w|a6, #$0
0023CE|pea.l|$c(a6)
0023D2|move.l|$8(a6), -(a7)
0023D6|move.l|#$6138, -(a7)
0023DC|jsr|$2368.l
0023E2|lea.l|$c(a7), a7
0023E6|unlk|a6
0023E8|rts|
0023EA|link.w|a6, #$0
0023EE|movea.l|$c(a6), a0
0023F2|tst.b|(a0)
0023F4|bne.b|$2410
0023F6|pea.l|$10(a6)
0023FA|move.l|#$6144, -(a7)
002400|move.l|$8(a6), -(a7)
002404|jsr|$23ca.l
00240A|lea.l|$c(a7), a7
00240E|bra.b|$2430
002410|pea.l|$10(a6)
002414|move.l|$c(a6), -(a7)
002418|moveq|#$e, d0
00241A|move.w|d0, -(a7)
00241C|move.l|#$6147, -(a7)
002422|move.l|$8(a6), -(a7)
002426|jsr|$23ca.l
00242C|lea.l|$12(a7), a7
002430|unlk|a6
002432|rts|
002434|link.w|a6, #$0
002438|pea.l|$c(a6)
00243C|move.l|#$6157, -(a7)
002442|move.l|$8(a6), d0
002446|move.l|d0, -(a7)
002448|move.w|#$8, d0
00244C|ext.l|d0
00244E|add.l|d0, (a7)
002450|move.l|(a7)+, d0
002452|move.l|d0, -(a7)
002454|movea.l|$8(a6), a0
002458|move.l|$4(a0), -(a7)
00245C|jsr|$23ea.l
002462|lea.l|$10(a7), a7
002466|unlk|a6
002468|rts|
00246A|link.w|a6, #$0
00246E|movea.l|$8(a6), a0
002472|tst.l|$1a(a0)
002476|bne.b|$24a4
002478|pea.l|$c(a6)
00247C|move.l|$8(a6), d0
002480|move.l|d0, -(a7)
002482|move.w|#$4, d0
002486|ext.l|d0
002488|add.l|d0, (a7)
00248A|move.l|(a7)+, d0
00248C|move.l|d0, -(a7)
00248E|moveq|#$10, d0
002490|move.w|d0, -(a7)
002492|move.l|#$615a, -(a7)
002498|jsr|$2368.l
00249E|lea.l|$e(a7), a7
0024A2|bra.b|$24d6
0024A4|pea.l|$c(a6)
0024A8|move.l|$8(a6), d0
0024AC|move.l|d0, -(a7)
0024AE|move.w|#$4, d0
0024B2|ext.l|d0
0024B4|add.l|d0, (a7)
0024B6|move.l|(a7)+, d0
0024B8|move.l|d0, -(a7)
0024BA|moveq|#$10, d0
0024BC|move.w|d0, -(a7)
0024BE|move.l|#$616a, -(a7)
0024C4|movea.l|$8(a6), a0
0024C8|move.l|$1a(a0), -(a7)
0024CC|jsr|$2434.l
0024D2|lea.l|$12(a7), a7
0024D6|unlk|a6
0024D8|rts|
0024DA|link.w|a6, #$fff8
0024DE|movem.l|d6-d7, (a7)
0024E2|move.l|$8(a6), d7
0024E6|move.w|$5bfa.l, d6
0024EC|move.l|d7, -(a7)
0024EE|clr.w|-(a7)
0024F0|jsr|$25e8.l
0024F6|addq.w|#$6, a7
0024F8|move.l|d0, d7
0024FA|move.w|d6, d0
0024FC|andi.w|#$3, d0
002500|cmpi.w|#$1, d0
002504|bne.b|$2516
002506|move.l|d7, -(a7)
002508|moveq|#$3, d0
00250A|move.w|d0, -(a7)
00250C|jsr|$25e8.l
002512|addq.w|#$6, a7
002514|move.l|d0, d7
002516|move.w|d6, d0
002518|andi.w|#$1, d0
00251C|beq.b|$252a
00251E|move.l|d7, -(a7)
002520|jsr|$303a.l
002526|addq.w|#$4, a7
002528|move.l|d0, d7
00252A|move.l|d7, -(a7)
00252C|moveq|#$1, d0
00252E|move.w|d0, -(a7)
002530|jsr|$25e8.l
002536|addq.w|#$6, a7
002538|move.l|d0, d7
00253A|move.w|d6, d0
00253C|andi.w|#$3, d0
002540|cmpi.w|#$1, d0
002544|bne.b|$2556
002546|move.l|d7, -(a7)
002548|moveq|#$4, d0
00254A|move.w|d0, -(a7)
00254C|jsr|$25e8.l
002552|addq.w|#$6, a7
002554|move.l|d0, d7
002556|move.l|d7, -(a7)
002558|moveq|#$2, d0
00255A|move.w|d0, -(a7)
00255C|jsr|$25e8.l
002562|addq.w|#$6, a7
002564|move.l|d0, d7
002566|move.w|d6, d0
002568|andi.w|#$2, d0
00256C|beq.b|$2580
00256E|move.l|d7, -(a7)
002570|move.l|#$5bf8, -(a7)
002576|jsr|$2fea.l
00257C|addq.w|#$8, a7
00257E|move.l|d0, d7
002580|move.w|d6, d0
002582|andi.w|#$3, d0
002586|cmpi.w|#$1, d0
00258A|beq.b|$259c
00258C|move.l|d7, -(a7)
00258E|moveq|#$3, d0
002590|move.w|d0, -(a7)
002592|jsr|$25e8.l
002598|addq.w|#$6, a7
00259A|move.l|d0, d7
00259C|move.w|d6, d0
00259E|andi.w|#$3, d0
0025A2|cmpi.w|#$3, d0
0025A6|bne.b|$25b4
0025A8|move.l|d7, -(a7)
0025AA|jsr|$303a.l
0025B0|addq.w|#$4, a7
0025B2|move.l|d0, d7
0025B4|move.w|d6, d0
0025B6|andi.w|#$3, d0
0025BA|cmpi.w|#$1, d0
0025BE|beq.b|$25d0
0025C0|move.l|d7, -(a7)
0025C2|moveq|#$4, d0
0025C4|move.w|d0, -(a7)
0025C6|jsr|$25e8.l
0025CC|addq.w|#$6, a7
0025CE|move.l|d0, d7
0025D0|move.l|d7, -(a7)
0025D2|moveq|#$5, d0
0025D4|move.w|d0, -(a7)
0025D6|jsr|$25e8.l
0025DC|addq.w|#$6, a7
0025DE|movem.l|-$8(a6), d6-d7
0025E4|unlk|a6
0025E6|rts|
0025E8|link.w|a6, #$ffe4
0025EC|movem.l|d3/d6-d7/a3-a5, (a7)
0025F0|move.l|$a(a6), d7
0025F4|move.w|$8(a6), d0
0025F8|ext.l|d0
0025FA|lsl.l|#$4, d0
0025FC|movea.l|d0, a0
0025FE|adda.l|#$6858, a0
002604|move.l|d7, d0
002606|add.l|(a0), d0
002608|move.l|d0, d6
00260A|tst.w|$6720.l
002610|bne.b|$2648
002612|move.w|$68e6.l, d0
002618|ext.l|d0
00261A|lsl.l|#$2, d0
00261C|movea.l|d0, a1
00261E|adda.l|#$62aa, a1
002624|move.w|$8(a6), d0
002628|ext.l|d0
00262A|lsl.l|#$4, d0
00262C|movea.l|d0, a0
00262E|adda.l|#$6858, a0
002634|move.l|(a0), d0
002636|cmp.l|(a1), d0
002638|bls.b|$2648
00263A|move.l|#$617a, -(a7)
002640|jsr|$2382.l
002646|addq.w|#$4, a7
002648|move.w|$5bfa.l, d0
00264E|andi.w|#$8, d0
002652|beq.b|$26a6
002654|move.w|$68e6.l, d0
00265A|ext.l|d0
00265C|lsl.l|#$2, d0
00265E|movea.l|d0, a0
002660|adda.l|#$630a, a0
002666|cmp.l|(a0), d6
002668|bls.b|$26a6
00266A|move.w|$68e6.l, d0
002670|ext.l|d0
002672|lsl.l|#$2, d0
002674|movea.l|d0, a1
002676|adda.l|#$62da, a1
00267C|move.w|$68e6.l, d0
002682|ext.l|d0
002684|lsl.l|#$2, d0
002686|movea.l|d0, a0
002688|adda.l|#$630a, a0
00268E|move.l|(a0), d0
002690|sub.l|(a1), d0
002692|lsr.l|#$8, d0
002694|lsr.l|#$2, d0
002696|move.l|d0, -(a7)
002698|move.l|#$6195, -(a7)
00269E|jsr|$2382.l
0026A4|addq.w|#$8, a7
0026A6|move.w|$8(a6), d0
0026AA|ext.l|d0
0026AC|lsl.l|#$4, d0
0026AE|movea.l|d0, a0
0026B0|adda.l|#$6850, a0
0026B6|move.l|d7, (a0)
0026B8|move.l|d7, -(a7)
0026BA|jsr|$2800.l
0026C0|addq.w|#$4, a7
0026C2|move.l|d0, d3
0026C4|move.l|d6, -(a7)
0026C6|jsr|$2800.l
0026CC|addq.w|#$4, a7
0026CE|cmp.l|d3, d0
0026D0|bne.b|$26d8
0026D2|move.l|d6, d0
0026D4|bra.w|$27f6
0026D8|tst.w|$6720.l
0026DE|bne.b|$26ee
0026E0|move.l|#$61ad, -(a7)
0026E6|jsr|$3660.l
0026EC|addq.w|#$4, a7
0026EE|suba.l|a4, a4
0026F0|movea.l|$6848.l, a5
0026F6|move.l|a5, d0
0026F8|beq.w|$27f4
0026FC|move.w|$8(a6), d0
002700|ext.l|d0
002702|lsl.l|#$4, d0
002704|movea.l|d0, a0
002706|adda.l|a5, a0
002708|move.l|d7, d0
00270A|add.l|$1e(a0), d0
00270E|move.l|d0, d6
002710|move.l|d7, -(a7)
002712|jsr|$2800.l
002718|addq.w|#$4, a7
00271A|move.l|d0, d3
00271C|move.l|d6, -(a7)
00271E|jsr|$2800.l
002724|addq.w|#$4, a7
002726|cmp.l|d3, d0
002728|bne.b|$2732
00272A|move.l|d6, d7
00272C|movea.l|a5, a4
00272E|movea.l|(a5), a5
002730|bra.b|$26f6
002732|move.l|d7, -(a7)
002734|jsr|$303a.l
00273A|addq.w|#$4, a7
00273C|move.l|d0, d6
00273E|move.l|d6, d0
002740|sub.l|d7, d0
002742|move.l|d0, -$4(a6)
002746|move.w|$8(a6), d0
00274A|ext.l|d0
00274C|lsl.l|#$2, d0
00274E|movea.l|d0, a0
002750|adda.l|#$5f84, a0
002756|move.l|(a0), -(a7)
002758|move.l|-$4(a6), -(a7)
00275C|move.l|#$61c9, -(a7)
002762|jsr|$3660.l
002768|lea.l|$c(a7), a7
00276C|move.w|#$a8, -(a7)
002770|jsr|$3160.l
002776|addq.w|#$2, a7
002778|movea.l|d0, a3
00277A|move.l|a3, d0
00277C|bne.b|$278c
00277E|move.l|$5d34.l, -(a7)
002784|jsr|$2382.l
00278A|addq.w|#$4, a7
00278C|move.l|a5, (a3)
00278E|move.l|a4, d0
002790|beq.b|$2796
002792|move.l|a3, (a4)
002794|bra.b|$279c
002796|move.l|a3, $6848.l
00279C|clr.l|$4(a3)
0027A0|clr.w|$a6(a3)
0027A4|move.w|$8(a6), d0
0027A8|ext.l|d0
0027AA|lsl.l|#$4, d0
0027AC|movea.l|d0, a0
0027AE|adda.l|a3, a0
0027B0|move.l|-$4(a6), $1e(a0)
0027B6|move.w|$8(a6), d0
0027BA|ext.l|d0
0027BC|lsl.l|#$4, d0
0027BE|movea.l|d0, a0
0027C0|adda.l|a3, a0
0027C2|clr.l|$16(a0)
0027C6|move.w|$8(a6), d0
0027CA|ext.l|d0
0027CC|lsl.l|#$4, d0
0027CE|movea.l|d0, a0
0027D0|adda.l|#$6858, a0
0027D6|move.l|-$4(a6), d0
0027DA|add.l|d0, (a0)
0027DC|move.w|$8(a6), d0
0027E0|ext.l|d0
0027E2|lsl.l|#$4, d0
0027E4|movea.l|d0, a0
0027E6|adda.l|a5, a0
0027E8|move.l|d6, d0
0027EA|add.l|$1e(a0), d0
0027EE|move.l|d0, d7
0027F0|bra.w|$272c
0027F4|move.l|d7, d0
0027F6|movem.l|-$1c(a6), d3/d6-d7/a3-a5
0027FC|unlk|a6
0027FE|rts|
002800|link.w|a6, #$fff8
002804|movem.l|d6-d7, (a7)
002808|move.l|$8(a6), d7
00280C|move.w|$68e6.l, d0
002812|ext.l|d0
002814|lsl.l|#$2, d0
002816|movea.l|d0, a0
002818|adda.l|#$624a, a0
00281E|move.l|(a0), d0
002820|subq.l|#$1, d0
002822|move.l|d0, d6
002824|move.l|d6, d0
002826|not.l|d0
002828|and.l|d7, d0
00282A|movem.l|-$8(a6), d6-d7
002830|unlk|a6
002832|rts|
002834|link.w|a6, #$ffd4
002838|movem.l|d7/a5, (a7)
00283C|clr.w|d7
00283E|cmpi.w|#$9, d7
002842|bge.b|$2856
002844|move.w|d7, d0
002846|ext.l|d0
002848|lsl.l|#$2, d0
00284A|movea.l|d0, a0
00284C|adda.l|a6, a0
00284E|clr.l|-$24(a0)
002852|addq.w|#$1, d7
002854|bra.b|$283e
002856|movea.l|$6848.l, a5
00285C|move.l|a5, d0
00285E|beq.b|$28a8
002860|clr.w|d7
002862|cmpi.w|#$9, d7
002866|bge.b|$28a4
002868|move.w|d7, d1
00286A|ext.l|d1
00286C|lsl.l|#$4, d1
00286E|movea.l|d1, a1
002870|adda.l|a5, a1
002872|move.w|d7, d1
002874|ext.l|d1
002876|lsl.l|#$2, d1
002878|movea.l|d1, a0
00287A|adda.l|a6, a0
00287C|move.l|-$24(a0), d0
002880|move.l|d0, $22(a1)
002884|move.w|d7, d0
002886|ext.l|d0
002888|lsl.l|#$2, d0
00288A|movea.l|d0, a1
00288C|adda.l|a6, a1
00288E|move.w|d7, d0
002890|ext.l|d0
002892|lsl.l|#$4, d0
002894|movea.l|d0, a0
002896|adda.l|a5, a0
002898|move.l|$1e(a0), d0
00289C|add.l|d0, -$24(a1)
0028A0|addq.w|#$1, d7
0028A2|bra.b|$2862
0028A4|movea.l|(a5), a5
0028A6|bra.b|$285c
0028A8|movem.l|-$2c(a6), d7/a5
0028AE|unlk|a6
0028B0|rts|
0028B2|link.w|a6, #$fff0
0028B6|movem.l|d7/a3-a5, (a7)
0028BA|movea.l|$a(a6), a5
0028BE|cmpi.w|#$1, $8(a6)
0028C4|bgt.b|$28d4
0028C6|move.l|#$6392, -(a7)
0028CC|jsr|$23b0.l
0028D2|addq.w|#$4, a7
0028D4|moveq|#$1, d7
0028D6|cmp.w|$8(a6), d7
0028DA|bge.w|$2baa
0028DE|move.w|d7, d0
0028E0|ext.l|d0
0028E2|lsl.l|#$2, d0
0028E4|movea.l|d0, a1
0028E6|adda.l|a5, a1
0028E8|movea.l|(a1), a0
0028EA|cmpi.b|#$2d, (a0)
0028EE|beq.b|$2922
0028F0|move.w|d7, d0
0028F2|ext.l|d0
0028F4|lsl.l|#$2, d0
0028F6|movea.l|d0, a0
0028F8|adda.l|a5, a0
0028FA|move.l|(a0), -(a7)
0028FC|jsr|$a8a.l
002902|addq.w|#$4, a7
002904|tst.w|d0
002906|bne.b|$2968
002908|move.w|d7, d0
00290A|ext.l|d0
00290C|lsl.l|#$2, d0
00290E|movea.l|d0, a0
002910|adda.l|a5, a0
002912|move.l|(a0), -(a7)
002914|move.l|#$639a, -(a7)
00291A|jsr|$2382.l
002920|bra.b|$2966
002922|move.w|d7, d0
002924|ext.l|d0
002926|lsl.l|#$2, d0
002928|movea.l|d0, a1
00292A|adda.l|a5, a1
00292C|movea.l|(a1), a0
00292E|move.b|$1(a0), d0
002932|ext.w|d0
002934|movea.l|#$5a88, a0
00293A|move.w|#$11, d1
00293E|bra.b|$2942
002940|addq.w|#$4, a0
002942|cmp.w|(a0)+, d0
002944|dbeq|d1, $2940
002948|movea.l|(a0), a0
00294A|jmp|(a0)
00294C|bra.b|$2968
00294E|move.w|d7, d0
002950|ext.l|d0
002952|lsl.l|#$2, d0
002954|movea.l|d0, a0
002956|adda.l|a5, a0
002958|move.l|(a0), -(a7)
00295A|move.l|#$63a8, -(a7)
002960|jsr|$23b0.l
002966|addq.w|#$8, a7
002968|addq.w|#$1, d7
00296A|bra.w|$28d6
00296E|addq.w|#$1, $671a.l
002974|bra.b|$2968
002976|addq.w|#$1, d7
002978|move.w|d7, d0
00297A|cmp.w|$8(a6), d0
00297E|blt.b|$2990
002980|move.l|#$63ba, -(a7)
002986|jsr|$23b0.l
00298C|addq.w|#$4, a7
00298E|bra.b|$2968
002990|move.w|d7, d1
002992|ext.l|d1
002994|lsl.l|#$2, d1
002996|movea.l|d1, a0
002998|adda.l|a5, a0
00299A|move.l|(a0), d0
00299C|move.l|d0, $6726.l
0029A2|bra.b|$2968
0029A4|ori.w|#$2, $5bfa.l
0029AC|bra.b|$2968
0029AE|ori.w|#$80, $5bfa.l
0029B6|bra.b|$2968
0029B8|ori.w|#$8, $5bfa.l
0029C0|move.w|d7, d0
0029C2|ext.l|d0
0029C4|lsl.l|#$2, d0
0029C6|movea.l|d0, a1
0029C8|adda.l|a5, a1
0029CA|movea.l|(a1), a0
0029CC|tst.b|$2(a0)
0029D0|beq.b|$29f4
0029D2|move.w|d7, d0
0029D4|ext.l|d0
0029D6|lsl.l|#$2, d0
0029D8|movea.l|d0, a0
0029DA|adda.l|a5, a0
0029DC|move.l|(a0), d0
0029DE|move.l|d0, -(a7)
0029E0|move.w|#$2, d0
0029E4|ext.l|d0
0029E6|add.l|d0, (a7)
0029E8|move.l|(a7)+, d0
0029EA|move.l|d0, -(a7)
0029EC|jsr|$163c.l
0029F2|bra.b|$298c
0029F4|move.l|#$63c8, -(a7)
0029FA|bra.b|$29ec
0029FC|move.l|#$63d2, -(a7)
002A02|jsr|$3180.l
002A08|addq.w|#$4, a7
002A0A|movea.l|d0, a3
002A0C|move.l|a3, d0
002A0E|bne.b|$2a16
002A10|movea.l|#$63da, a3
002A16|move.w|d7, d0
002A18|ext.l|d0
002A1A|lsl.l|#$2, d0
002A1C|movea.l|d0, a0
002A1E|adda.l|a5, a0
002A20|move.l|(a0), -(a7)
002A22|jsr|$35f8.l
002A28|addq.w|#$4, a7
002A2A|addq.w|#$6, d0
002A2C|move.w|d0, -(a7)
002A2E|jsr|$336e.l
002A34|addq.w|#$2, a7
002A36|movea.l|d0, a4
002A38|move.w|d7, d0
002A3A|ext.l|d0
002A3C|lsl.l|#$2, d0
002A3E|movea.l|d0, a0
002A40|adda.l|a5, a0
002A42|move.l|(a0), d0
002A44|move.l|d0, -(a7)
002A46|move.w|#$2, d0
002A4A|ext.l|d0
002A4C|add.l|d0, (a7)
002A4E|move.l|(a7)+, d0
002A50|move.l|d0, -(a7)
002A52|move.l|#$63e9, -(a7)
002A58|move.l|a4, -(a7)
002A5A|jsr|$3692.l
002A60|lea.l|$c(a7), a7
002A64|moveq|#$4, d0
002A66|move.w|d0, -(a7)
002A68|move.l|a4, -(a7)
002A6A|move.l|a3, -(a7)
002A6C|jsr|$33ec.l
002A72|lea.l|$a(a7), a7
002A76|movea.l|d0, a3
002A78|move.l|a3, d0
002A7A|bne.b|$2a8c
002A7C|move.l|a4, -(a7)
002A7E|move.l|#$63f1, -(a7)
002A84|jsr|$2382.l
002A8A|addq.w|#$8, a7
002A8C|move.l|a3, -(a7)
002A8E|jsr|$35f8.l
002A94|addq.w|#$4, a7
002A96|addq.w|#$1, d0
002A98|move.w|d0, -(a7)
002A9A|move.l|a4, -(a7)
002A9C|jsr|$35ba.l
002AA2|addq.w|#$6, a7
002AA4|movea.l|d0, a4
002AA6|move.l|a3, -(a7)
002AA8|move.l|a4, -(a7)
002AAA|jsr|$35d6.l
002AB0|addq.w|#$8, a7
002AB2|move.l|a4, -(a7)
002AB4|jsr|$a8a.l
002ABA|addq.w|#$4, a7
002ABC|tst.w|d0
002ABE|bne.w|$2968
002AC2|move.l|a4, -(a7)
002AC4|move.l|#$63ff, -(a7)
002ACA|bra.w|$291a
002ACE|addq.w|#$1, $6720.l
002AD4|bra.w|$2968
002AD8|addq.w|#$1, $6718.l
002ADE|bra.w|$2968
002AE2|ori.w|#$1, $5bfa.l
002AEA|bra.w|$2968
002AEE|addq.w|#$1, d7
002AF0|move.w|d7, d0
002AF2|cmp.w|$8(a6), d0
002AF6|blt.b|$2b02
002AF8|move.l|#$640d, -(a7)
002AFE|bra.w|$2986
002B02|move.w|d7, d1
002B04|ext.l|d1
002B06|lsl.l|#$2, d1
002B08|movea.l|d1, a0
002B0A|adda.l|a5, a0
002B0C|move.l|(a0), d0
002B0E|move.l|d0, $5bc0.l
002B14|bra.w|$2968
002B18|addq.w|#$1, $671e.l
002B1E|bra.w|$2968
002B22|addq.w|#$1, d7
002B24|move.w|d7, d0
002B26|cmp.w|$8(a6), d0
002B2A|blt.b|$2b36
002B2C|move.l|#$641b, -(a7)
002B32|bra.w|$2986
002B36|move.w|d7, d1
002B38|ext.l|d1
002B3A|lsl.l|#$2, d1
002B3C|movea.l|d1, a0
002B3E|adda.l|a5, a0
002B40|move.l|(a0), d0
002B42|move.l|d0, $6722.l
002B48|bra.w|$2968
002B4C|addq.w|#$1, $671c.l
002B52|bra.w|$2968
002B56|addq.w|#$1, d7
002B58|move.w|d7, d0
002B5A|cmp.w|$8(a6), d0
002B5E|blt.b|$2b6a
002B60|move.l|#$6429, -(a7)
002B66|bra.w|$2986
002B6A|move.w|d7, d0
002B6C|ext.l|d0
002B6E|lsl.l|#$2, d0
002B70|movea.l|d0, a0
002B72|adda.l|a5, a0
002B74|move.l|(a0), -(a7)
002B76|jsr|$2bb4.l
002B7C|bra.w|$298c
002B80|addq.w|#$1, $68f8.l
002B86|move.l|#$6437, -(a7)
002B8C|jsr|$2368.l
002B92|bra.w|$298c
002B96|addq.w|#$1, $68f4.l
002B9C|bra.w|$2968
002BA0|addq.w|#$1, $68f6.l
002BA6|bra.w|$2968
002BAA|movem.l|-$10(a6), d7/a3-a5
002BB0|unlk|a6
002BB2|rts|
002BB4|link.w|a6, #$ffe8
002BB8|clr.w|-$18(a6)
002BBC|cmpi.w|#$10, -$18(a6)
002BC2|bge.b|$2be4
002BC4|movea.l|a6, a0
002BC6|adda.w|-$18(a6), a0
002BCA|movea.l|$8(a6), a1
002BCE|move.b|(a1), -$16(a0)
002BD2|movea.l|$8(a6), a0
002BD6|tst.b|(a0)
002BD8|beq.b|$2bde
002BDA|addq.l|#$1, $8(a6)
002BDE|addq.w|#$1, -$18(a6)
002BE2|bra.b|$2bbc
002BE4|moveq|#$1a, d0
002BE6|move.w|d0, -$6(a6)
002BEA|clr.l|-$4(a6)
002BEE|clr.l|-(a7)
002BF0|pea.l|-$16(a6)
002BF4|jsr|$1300.l
002BFA|addq.w|#$8, a7
002BFC|unlk|a6
002BFE|rts|
002C00|link.w|a6, #$ffda
002C04|movem.l|a4-a5, (a7)
002C08|movea.l|$8(a6), a5
002C0C|lea.l|-$10(a6), a0
002C10|move.l|a0, -$14(a6)
002C14|clr.l|-$18(a6)
002C18|clr.w|-$1a(a6)
002C1C|moveq|#$a, d0
002C1E|move.w|d0, -$1c(a6)
002C22|cmpi.b|#$30, (a5)
002C26|bne.b|$2c40
002C28|moveq|#$8, d0
002C2A|move.w|d0, -$1c(a6)
002C2E|addq.l|#$1, a5
002C30|movea.l|a5, a0
002C32|cmpi.b|#$78, (a0)
002C36|bne.b|$2c40
002C38|addq.l|#$1, a5
002C3A|moveq|#$10, d0
002C3C|move.w|d0, -$1c(a6)
002C40|tst.b|(a5)
002C42|beq.b|$2c9c
002C44|move.l|-$14(a6), d0
002C48|cmp.l|a6, d0
002C4A|bcc.b|$2c56
002C4C|movea.l|-$14(a6), a0
002C50|addq.l|#$1, -$14(a6)
002C54|move.b|(a5), (a0)
002C56|move.b|(a5), d0
002C58|ext.w|d0
002C5A|move.w|d0, -(a7)
002C5C|jsr|$2d4a.l
002C62|addq.w|#$2, a7
002C64|move.w|d0, -$1e(a6)
002C68|cmp.w|-$1c(a6), d0
002C6C|bge.b|$2c94
002C6E|pea.l|-$18(a6)
002C72|clr.l|d0
002C74|move.w|-$1c(a6), d0
002C78|move.l|d0, -(a7)
002C7A|jsr|$515e.l
002C80|addq.w|#$8, a7
002C82|move.l|d0, -(a7)
002C84|move.w|-$1e(a6), d0
002C88|ext.l|d0
002C8A|add.l|d0, (a7)
002C8C|move.l|(a7)+, d0
002C8E|move.l|d0, -$18(a6)
002C92|bra.b|$2c98
002C94|addq.w|#$1, -$1a(a6)
002C98|addq.l|#$1, a5
002C9A|bra.b|$2c40
002C9C|tst.w|-$1a(a6)
002CA0|bne.b|$2cb2
002CA2|move.l|-$18(a6), -(a7)
002CA6|jsr|$30c6.l
002CAC|addq.w|#$4, a7
002CAE|bra.w|$2d40
002CB2|move.l|-$14(a6), d0
002CB6|cmp.l|a6, d0
002CB8|bcc.b|$2cc6
002CBA|movea.l|-$14(a6), a0
002CBE|addq.l|#$1, -$14(a6)
002CC2|clr.b|(a0)
002CC4|bra.b|$2cb2
002CC6|pea.l|-$10(a6)
002CCA|jsr|$1816.l
002CD0|addq.w|#$4, a7
002CD2|ext.l|d0
002CD4|lsl.l|#$2, d0
002CD6|movea.l|d0, a0
002CD8|adda.l|#$6748, a0
002CDE|move.l|(a0), d0
002CE0|movea.l|d0, a4
002CE2|move.l|a4, d0
002CE4|beq.b|$2d22
002CE6|move.w|$14(a4), d0
002CEA|andi.w|#$10, d0
002CEE|beq.b|$2d1e
002CF0|cmpi.w|#$1a, $14(a4)
002CF6|beq.b|$2d1e
002CF8|moveq|#$10, d0
002CFA|move.w|d0, -(a7)
002CFC|pea.l|-$10(a6)
002D00|pea.l|$4(a4)
002D04|jsr|$361a.l
002D0A|lea.l|$a(a7), a7
002D0E|tst.w|d0
002D10|bne.b|$2d1e
002D12|move.l|$16(a4), -$18(a6)
002D18|move.l|-$18(a6), d0
002D1C|bra.b|$2d40
002D1E|movea.l|(a4), a4
002D20|bra.b|$2ce2
002D22|pea.l|-$10(a6)
002D26|moveq|#$10, d0
002D28|move.w|d0, -(a7)
002D2A|move.l|$c(a6), -(a7)
002D2E|move.l|#$643e, -(a7)
002D34|jsr|$2368.l
002D3A|lea.l|$e(a7), a7
002D3E|clr.l|d0
002D40|movem.l|-$26(a6), a4-a5
002D46|unlk|a6
002D48|rts|
002D4A|link.w|a6, #$fffc
002D4E|movem.l|d7, (a7)
002D52|move.w|$8(a6), d7
002D56|cmpi.w|#$30, d7
002D5A|blt.b|$2d6a
002D5C|cmpi.w|#$39, d7
002D60|bgt.b|$2d6a
002D62|move.w|d7, d0
002D64|subi.w|#$30, d0
002D68|bra.b|$2d94
002D6A|cmpi.w|#$61, d7
002D6E|blt.b|$2d7e
002D70|cmpi.w|#$66, d7
002D74|bgt.b|$2d7e
002D76|move.w|d7, d0
002D78|subi.w|#$57, d0
002D7C|bra.b|$2d94
002D7E|cmpi.w|#$41, d7
002D82|blt.b|$2d92
002D84|cmpi.w|#$46, d7
002D88|bgt.b|$2d92
002D8A|move.w|d7, d0
002D8C|subi.w|#$37, d0
002D90|bra.b|$2d94
002D92|moveq|#$10, d0
002D94|movem.l|-$4(a6), d7
002D9A|unlk|a6
002D9C|rts|
002D9E|link.w|a6, #$fff4
002DA2|movem.l|d7/a4-a5, (a7)
002DA6|movea.l|$8(a6), a5
002DAA|movea.l|$c(a6), a4
002DAE|clr.l|d7
002DB0|move.w|$2(a4), d0
002DB4|andi.w|#$8, d0
002DB8|beq.b|$2dce
002DBA|move.w|$4(a4), d1
002DBE|ext.l|d1
002DC0|lsl.l|#$2, d1
002DC2|movea.l|d1, a0
002DC4|adda.l|#$62da, a0
002DCA|move.l|(a0), d0
002DCC|move.l|d0, d7
002DCE|move.l|d7, -(a7)
002DD0|move.l|a4, -(a7)
002DD2|move.l|a5, -(a7)
002DD4|jsr|$2f02.l
002DDA|lea.l|$c(a7), a7
002DDE|move.l|d0, d7
002DE0|move.w|$2(a4), d0
002DE4|andi.w|#$3, d0
002DE8|cmpi.w|#$1, d0
002DEC|bne.b|$2e02
002DEE|move.l|d7, -(a7)
002DF0|move.l|a4, -(a7)
002DF2|pea.l|$30(a5)
002DF6|jsr|$2f02.l
002DFC|lea.l|$c(a7), a7
002E00|move.l|d0, d7
002E02|move.w|$2(a4), d0
002E06|andi.w|#$1, d0
002E0A|beq.b|$2e18
002E0C|move.l|d7, -(a7)
002E0E|jsr|$303a.l
002E14|addq.w|#$4, a7
002E16|move.l|d0, d7
002E18|move.l|d7, -(a7)
002E1A|move.l|a4, -(a7)
002E1C|pea.l|$10(a5)
002E20|jsr|$2f02.l
002E26|lea.l|$c(a7), a7
002E2A|move.l|d0, d7
002E2C|move.w|$2(a4), d0
002E30|andi.w|#$3, d0
002E34|cmpi.w|#$1, d0
002E38|bne.b|$2e4e
002E3A|move.l|d7, -(a7)
002E3C|move.l|a4, -(a7)
002E3E|pea.l|$40(a5)
002E42|jsr|$2f02.l
002E48|lea.l|$c(a7), a7
002E4C|move.l|d0, d7
002E4E|move.l|d7, -(a7)
002E50|move.l|a4, -(a7)
002E52|pea.l|$20(a5)
002E56|jsr|$2f02.l
002E5C|lea.l|$c(a7), a7
002E60|move.l|d0, d7
002E62|move.w|$2(a4), d0
002E66|andi.w|#$2, d0
002E6A|beq.b|$2e7a
002E6C|move.l|d7, -(a7)
002E6E|move.l|a4, -(a7)
002E70|jsr|$2fea.l
002E76|addq.w|#$8, a7
002E78|move.l|d0, d7
002E7A|move.w|$2(a4), d0
002E7E|andi.w|#$3, d0
002E82|cmpi.w|#$1, d0
002E86|beq.b|$2e9c
002E88|move.l|d7, -(a7)
002E8A|move.l|a4, -(a7)
002E8C|pea.l|$30(a5)
002E90|jsr|$2f02.l
002E96|lea.l|$c(a7), a7
002E9A|move.l|d0, d7
002E9C|move.w|$2(a4), d0
002EA0|andi.w|#$3, d0
002EA4|cmpi.w|#$3, d0
002EA8|bne.b|$2eb6
002EAA|move.l|d7, -(a7)
002EAC|jsr|$303a.l
002EB2|addq.w|#$4, a7
002EB4|move.l|d0, d7
002EB6|move.w|$2(a4), d0
002EBA|andi.w|#$3, d0
002EBE|cmpi.w|#$1, d0
002EC2|beq.b|$2ed8
002EC4|move.l|d7, -(a7)
002EC6|move.l|a4, -(a7)
002EC8|pea.l|$40(a5)
002ECC|jsr|$2f02.l
002ED2|lea.l|$c(a7), a7
002ED6|move.l|d0, d7
002ED8|move.l|d7, -(a7)
002EDA|move.l|a4, -(a7)
002EDC|pea.l|$50(a5)
002EE0|jsr|$2f02.l
002EE6|lea.l|$c(a7), a7
002EEA|clr.l|$80(a5)
002EEE|clr.l|d0
002EF0|move.l|d0, $70(a5)
002EF4|move.l|d0, $60(a5)
002EF8|movem.l|-$c(a6), d7/a4-a5
002EFE|unlk|a6
002F00|rts|
002F02|link.w|a6, #$fff0
002F06|movem.l|d6-d7/a4-a5, (a7)
002F0A|movea.l|$8(a6), a5
002F0E|movea.l|$c(a6), a4
002F12|move.l|$10(a6), d7
002F16|move.w|$4(a4), d6
002F1A|move.l|d7, (a5)
002F1C|add.l|$8(a5), d7
002F20|cmpa.l|#$5bf8, a4
002F26|beq.b|$2f62
002F28|move.w|d6, d0
002F2A|ext.l|d0
002F2C|lsl.l|#$2, d0
002F2E|movea.l|d0, a0
002F30|adda.l|#$62aa, a0
002F36|move.l|$8(a5), d0
002F3A|cmp.l|(a0), d0
002F3C|bls.b|$2f62
002F3E|move.w|d6, d0
002F40|ext.l|d0
002F42|lsl.l|#$2, d0
002F44|movea.l|d0, a0
002F46|adda.l|#$62aa, a0
002F4C|move.l|(a0), d0
002F4E|lsr.l|#$8, d0
002F50|lsr.l|#$2, d0
002F52|move.l|d0, -(a7)
002F54|move.l|#$6450, -(a7)
002F5A|jsr|$2382.l
002F60|addq.w|#$8, a7
002F62|tst.w|$6720.l
002F68|bne.b|$2f8e
002F6A|move.w|d6, d0
002F6C|ext.l|d0
002F6E|lsl.l|#$2, d0
002F70|movea.l|d0, a0
002F72|adda.l|#$62aa, a0
002F78|move.l|$8(a5), d0
002F7C|cmp.l|(a0), d0
002F7E|bls.b|$2f8e
002F80|move.l|#$6469, -(a7)
002F86|jsr|$2382.l
002F8C|addq.w|#$4, a7
002F8E|move.w|$2(a4), d0
002F92|andi.w|#$8, d0
002F96|beq.b|$2fde
002F98|move.w|d6, d0
002F9A|ext.l|d0
002F9C|lsl.l|#$2, d0
002F9E|movea.l|d0, a0
002FA0|adda.l|#$630a, a0
002FA6|cmp.l|(a0), d7
002FA8|bls.b|$2fde
002FAA|move.w|d6, d0
002FAC|ext.l|d0
002FAE|lsl.l|#$2, d0
002FB0|movea.l|d0, a1
002FB2|adda.l|#$62da, a1
002FB8|move.w|d6, d0
002FBA|ext.l|d0
002FBC|lsl.l|#$2, d0
002FBE|movea.l|d0, a0
002FC0|adda.l|#$630a, a0
002FC6|move.l|(a0), d0
002FC8|sub.l|(a1), d0
002FCA|lsr.l|#$8, d0
002FCC|lsr.l|#$2, d0
002FCE|move.l|d0, -(a7)
002FD0|move.l|#$6486, -(a7)
002FD6|jsr|$2382.l
002FDC|addq.w|#$8, a7
002FDE|move.l|d7, d0
002FE0|movem.l|-$10(a6), d6-d7/a4-a5
002FE6|unlk|a6
002FE8|rts|
002FEA|link.w|a6, #$fff8
002FEE|movem.l|d7/a5, (a7)
002FF2|movea.l|$8(a6), a5
002FF6|move.l|$c(a6), d7
002FFA|move.w|$4(a5), d0
002FFE|cmpi.w|#$4, d0
003002|beq.b|$3026
003004|move.w|$2(a5), d0
003008|andi.w|#$8, d0
00300C|beq.b|$3022
00300E|move.w|$4(a5), d0
003012|ext.l|d0
003014|lsl.l|#$2, d0
003016|movea.l|d0, a0
003018|adda.l|#$62da, a0
00301E|move.l|(a0), d0
003020|bra.b|$3030
003022|clr.l|d0
003024|bra.b|$3030
003026|move.l|d7, -(a7)
003028|jsr|$303a.l
00302E|addq.w|#$4, a7
003030|movem.l|-$8(a6), d7/a5
003036|unlk|a6
003038|rts|
00303A|link.w|a6, #$fffc
00303E|movem.l|d7, (a7)
003042|move.w|$68e6.l, d0
003048|ext.l|d0
00304A|lsl.l|#$2, d0
00304C|movea.l|d0, a0
00304E|adda.l|#$627a, a0
003054|move.l|(a0), d0
003056|subq.l|#$1, d0
003058|move.l|d0, d7
00305A|move.l|d7, d1
00305C|not.l|d1
00305E|move.l|d7, d0
003060|add.l|$8(a6), d0
003064|and.l|d1, d0
003066|movem.l|-$4(a6), d7
00306C|unlk|a6
00306E|rts|
003070|link.w|a6, #$fff8
003074|movem.l|d6-d7, (a7)
003078|move.w|$68e6.l, d0
00307E|tst.w|d0
003080|beq.b|$308e
003082|cmpi.w|#$4, d0
003086|beq.b|$309c
003088|move.l|$8(a6), d0
00308C|bra.b|$30bc
00308E|move.l|#$649e, -(a7)
003094|jsr|$2382.l
00309A|addq.w|#$4, a7
00309C|move.l|$8(a6), d0
0030A0|lsr.l|#$8, d0
0030A2|andi.w|#$ff00, d0
0030A6|move.w|d0, d7
0030A8|move.w|$a(a6), d0
0030AC|move.w|d0, d6
0030AE|clr.l|d1
0030B0|move.w|d7, d1
0030B2|lsl.l|#$8, d1
0030B4|lsl.l|#$8, d1
0030B6|clr.l|d0
0030B8|move.w|d6, d0
0030BA|add.l|d1, d0
0030BC|movem.l|-$8(a6), d6-d7
0030C2|unlk|a6
0030C4|rts|
0030C6|link.w|a6, #$fff8
0030CA|movem.l|d6-d7, (a7)
0030CE|move.w|$68e6.l, d0
0030D4|tst.w|d0
0030D6|beq.b|$30e4
0030D8|cmpi.w|#$4, d0
0030DC|beq.b|$30f2
0030DE|move.l|$8(a6), d0
0030E2|bra.b|$3112
0030E4|move.l|#$64c0, -(a7)
0030EA|jsr|$2382.l
0030F0|addq.w|#$4, a7
0030F2|move.l|$8(a6), d0
0030F6|lsr.l|#$8, d0
0030F8|lsr.l|#$8, d0
0030FA|lsr.l|#$8, d0
0030FC|move.w|d0, d7
0030FE|move.w|$a(a6), d0
003102|move.w|d0, d6
003104|clr.l|d1
003106|move.w|d7, d1
003108|lsl.l|#$8, d1
00310A|lsl.l|#$8, d1
00310C|clr.l|d0
00310E|move.w|d6, d0
003110|add.l|d1, d0
003112|movem.l|-$8(a6), d6-d7
003118|unlk|a6
00311A|rts|
00311C|link.w|a6, #$fff4
003120|movem.l|d7/a4-a5, (a7)
003124|move.l|$c(a6), d7
003128|pea.l|$8(a6)
00312C|move.l|d7, -(a7)
00312E|jsr|$515e.l
003134|addq.w|#$8, a7
003136|move.l|d0, d7
003138|move.l|d7, -(a7)
00313A|jsr|$3272.l
003140|addq.w|#$4, a7
003142|movea.l|d0, a5
003144|move.l|a5, d0
003146|beq.b|$3154
003148|movea.l|a5, a4
00314A|tst.l|d7
00314C|beq.b|$3154
00314E|clr.b|(a4)+
003150|subq.l|#$1, d7
003152|bra.b|$314a
003154|move.l|a5, d0
003156|movem.l|-$c(a6), d7/a4-a5
00315C|unlk|a6
00315E|rts|
003160|link.w|a6, #$0
003164|move.w|$a(a6), d0
003168|ext.l|d0
00316A|move.l|d0, -(a7)
00316C|move.w|$8(a6), d0
003170|ext.l|d0
003172|move.l|d0, -(a7)
003174|jsr|$311c.l
00317A|addq.w|#$8, a7
00317C|unlk|a6
00317E|rts|
003180|link.w|a6, #$fff4
003184|movem.l|a3-a5, (a7)
003188|movea.l|$5b80.l, a3
00318E|move.l|a3, d0
003190|beq.b|$31c0
003192|movea.l|(a3)+, a5
003194|move.l|a5, d0
003196|beq.b|$31c0
003198|movea.l|$8(a6), a4
00319C|move.b|(a5)+, d1
00319E|ext.w|d1
0031A0|move.b|(a4), d0
0031A2|ext.w|d0
0031A4|cmp.w|d1, d0
0031A6|bne.b|$31b0
0031A8|tst.b|(a4)
0031AA|beq.b|$31b0
0031AC|addq.l|#$1, a4
0031AE|bra.b|$319c
0031B0|tst.b|(a4)
0031B2|bne.b|$3192
0031B4|cmpi.b|#$3d, -$1(a5)
0031BA|bne.b|$3192
0031BC|move.l|a5, d0
0031BE|bra.b|$31c2
0031C0|clr.l|d0
0031C2|movem.l|-$c(a6), a3-a5
0031C8|unlk|a6
0031CA|rts|
0031CC|link.w|a6, #$fff0
0031D0|movem.l|d7/a3-a5, (a7)
0031D4|move.l|$8(a6), d7
0031D8|addq.l|#$8, d7
0031DA|cmpi.l|#$ffffe0, d7
0031E0|bhi.w|$3268
0031E4|cmpi.l|#$800, d7
0031EA|bcc.b|$31f2
0031EC|move.l|#$800, d7
0031F2|move.l|d7, -(a7)
0031F4|jsr|$4b4c.l
0031FA|addq.w|#$4, a7
0031FC|movea.l|d0, a5
0031FE|cmpi.l|#$ffffffff, d0
003204|beq.b|$3268
003206|tst.l|$64fc.l
00320C|bne.b|$3220
00320E|movea.l|a5, a3
003210|move.l|a3, d0
003212|move.l|d0, $64de.l
003218|move.l|d0, $64da.l
00321E|bra.b|$3248
003220|move.l|$64fc.l, d0
003226|cmp.l|a5, d0
003228|bne.b|$3234
00322A|subq.l|#$8, a5
00322C|addq.l|#$8, d7
00322E|movea.l|$4(a5), a3
003232|bra.b|$3248
003234|movea.l|$64fc.l, a4
00323A|subq.l|#$8, a4
00323C|movea.l|a4, a0
00323E|move.l|$4(a0), d0
003242|movea.l|d0, a3
003244|move.l|a5, $4(a4)
003248|move.l|d7, d0
00324A|subq.l|#$8, d0
00324C|ori.w|#$1, d0
003250|move.l|d0, (a5)
003252|move.l|d7, d0
003254|add.l|a5, d0
003256|move.l|d0, $64fc.l
00325C|movea.l|d0, a4
00325E|subq.l|#$8, a4
003260|movea.l|a4, a0
003262|clr.l|(a0)
003264|move.l|a3, $4(a4)
003268|movem.l|-$10(a6), d7/a3-a5
00326E|unlk|a6
003270|rts|
003272|link.w|a6, #$fff0
003276|movem.l|d6-d7/a4-a5, (a7)
00327A|clr.l|d7
00327C|move.l|$8(a6), d0
003280|addq.l|#$6, d0
003282|subq.l|#$1, d0
003284|andi.w|#$fffe, d0
003288|move.l|d0, d6
00328A|cmp.l|$8(a6), d6
00328E|bcc.b|$3296
003290|clr.l|d0
003292|bra.w|$3364
003296|suba.l|a4, a4
003298|movea.l|$64da.l, a5
00329E|move.l|a5, d0
0032A0|beq.b|$331e
0032A2|move.l|(a5), d0
0032A4|move.l|d0, d7
0032A6|andi.l|#$1, d0
0032AC|beq.b|$3300
0032AE|move.l|a4, d0
0032B0|beq.b|$32c0
0032B2|move.l|d7, d0
0032B4|andi.w|#$fffe, d0
0032B8|add.l|d0, (a4)
0032BA|move.l|(a4), d0
0032BC|move.l|d0, d7
0032BE|movea.l|a4, a5
0032C0|movea.l|a5, a4
0032C2|cmp.l|d7, d6
0032C4|bcc.b|$3302
0032C6|sub.l|d6, d7
0032C8|move.l|d7, d0
0032CA|cmpi.l|#$4, d0
0032D0|bcc.b|$32dc
0032D2|move.l|(a5), d0
0032D4|andi.w|#$fffe, d0
0032D8|move.l|d0, (a5)
0032DA|bra.b|$32f0
0032DC|move.l|d6, (a5)
0032DE|move.l|d6, d0
0032E0|add.l|a5, d0
0032E2|move.l|d0, $64da.l
0032E8|movea.l|$64da.l, a0
0032EE|move.l|d7, (a0)
0032F0|move.l|a5, d0
0032F2|move.l|d0, -(a7)
0032F4|move.w|#$4, d0
0032F8|ext.l|d0
0032FA|add.l|d0, (a7)
0032FC|move.l|(a7)+, d0
0032FE|bra.b|$3364
003300|suba.l|a4, a4
003302|tst.l|d7
003304|beq.b|$3312
003306|move.l|d7, d0
003308|andi.w|#$fffe, d0
00330C|add.l|a5, d0
00330E|movea.l|d0, a5
003310|bra.b|$3316
003312|movea.l|$4(a5), a5
003316|cmpa.l|$64da.l, a5
00331C|bne.b|$32a2
00331E|move.l|a4, d0
003320|beq.b|$3328
003322|move.l|a4, $64da.l
003328|addq.w|#$1, $64e2.l
00332E|move.w|$64e2.l, d0
003334|cmpi.w|#$2, d0
003338|bcs.b|$3344
00333A|subq.w|#$1, $64e2.l
003340|bra.w|$3290
003344|move.l|d6, -(a7)
003346|jsr|$31cc.l
00334C|addq.w|#$4, a7
00334E|move.l|$8(a6), -(a7)
003352|jsr|$3272.l
003358|addq.w|#$4, a7
00335A|movea.l|d0, a5
00335C|subq.w|#$1, $64e2.l
003362|move.l|a5, d0
003364|movem.l|-$10(a6), d6-d7/a4-a5
00336A|unlk|a6
00336C|rts|
00336E|link.w|a6, #$0
003372|clr.l|d0
003374|move.w|$8(a6), d0
003378|move.l|d0, -(a7)
00337A|jsr|$3272.l
003380|addq.w|#$4, a7
003382|unlk|a6
003384|rts|
003386|link.w|a6, #$fff8
00338A|movem.l|d7/a5, (a7)
00338E|move.l|$8(a6), d0
003392|move.l|d0, -(a7)
003394|move.w|#$4, d0
003398|ext.l|d0
00339A|sub.l|d0, (a7)
00339C|move.l|(a7)+, d0
00339E|movea.l|d0, a5
0033A0|tst.l|(a5)
0033A2|bne.b|$33dc
0033A4|clr.w|d7
0033A6|movea.w|d7, a0
0033A8|adda.l|#$64e4, a0
0033AE|tst.b|(a0)
0033B0|beq.b|$33d6
0033B2|move.w|d7, d0
0033B4|addq.w|#$1, d7
0033B6|movea.w|d0, a0
0033B8|adda.l|#$64e4, a0
0033BE|move.b|(a0), d0
0033C0|ext.w|d0
0033C2|move.w|d0, -(a7)
0033C4|moveq|#$2, d0
0033C6|move.w|d0, -(a7)
0033C8|moveq|#$3, d0
0033CA|move.w|d0, -(a7)
0033CC|jsr|$50bc.l
0033D2|addq.w|#$6, a7
0033D4|bra.b|$33a6
0033D6|jsr|$4742.l
0033DC|ori.l|#$1, (a5)
0033E2|movem.l|-$8(a6), d7/a5
0033E8|unlk|a6
0033EA|rts|
0033EC|link.w|a6, #$ffec
0033F0|movem.l|d6-d7/a3-a5, (a7)
0033F4|movea.l|$8(a6), a5
0033F8|move.l|a5, d0
0033FA|beq.w|$3484
0033FE|movea.l|#$694a, a4
003404|move.b|(a5)+, d0
003406|ext.w|d0
003408|move.w|d0, d7
00340A|beq.b|$341e
00340C|cmpi.w|#$2c, d7
003410|beq.b|$341e
003412|cmpa.l|#$69ca, a4
003418|bcc.b|$3404
00341A|move.b|d7, (a4)+
00341C|bra.b|$3404
00341E|cmpa.l|#$694a, a4
003424|bls.b|$343a
003426|cmpi.b|#$5c, -$1(a4)
00342C|beq.b|$343a
00342E|cmpa.l|#$69ca, a4
003434|bcc.b|$343a
003436|moveq|#$5c, d0
003438|move.b|d0, (a4)+
00343A|movea.l|$c(a6), a3
00343E|move.l|a3, d0
003440|beq.b|$3484
003442|move.b|(a3)+, d0
003444|ext.w|d0
003446|move.w|d0, d6
003448|beq.b|$3456
00344A|cmpa.l|#$69ca, a4
003450|bcc.b|$3442
003452|move.b|d6, (a4)+
003454|bra.b|$3442
003456|cmpa.l|#$69ca, a4
00345C|bcc.b|$347e
00345E|clr.b|(a4)
003460|move.w|$10(a6), -(a7)
003464|move.l|#$694a, -(a7)
00346A|jsr|$475a.l
003470|addq.w|#$6, a7
003472|tst.w|d0
003474|blt.b|$347e
003476|move.l|#$694a, d0
00347C|bra.b|$3486
00347E|tst.w|d7
003480|bne.w|$33fe
003484|clr.l|d0
003486|movem.l|-$14(a6), d6-d7/a3-a5
00348C|unlk|a6
00348E|rts|
003490|link.w|a6, #$fff4
003494|movem.l|d7/a4-a5, (a7)
003498|movea.l|$8(a6), a5
00349C|movea.l|$c(a6), a4
0034A0|move.l|$10(a6), d7
0034A4|tst.l|d7
0034A6|beq.b|$34ae
0034A8|move.w|(a5)+, (a4)+
0034AA|subq.l|#$1, d7
0034AC|bra.b|$34a4
0034AE|movem.l|-$c(a6), d7/a4-a5
0034B4|unlk|a6
0034B6|rts|
0034B8|link.w|a6, #$ffe8
0034BC|movem.l|d5-d7/a3-a5, (a7)
0034C0|movea.l|$8(a6), a5
0034C4|move.l|$c(a6), d0
0034C8|addq.l|#$6, d0
0034CA|subq.l|#$1, d0
0034CC|andi.w|#$fffe, d0
0034D0|move.l|d0, d6
0034D2|cmp.l|$c(a6), d6
0034D6|bcc.b|$34de
0034D8|clr.l|d0
0034DA|bra.w|$35b0
0034DE|move.l|a5, d0
0034E0|move.l|d0, -(a7)
0034E2|move.w|#$4, d0
0034E6|ext.l|d0
0034E8|sub.l|d0, (a7)
0034EA|move.l|(a7)+, d0
0034EC|movea.l|d0, a4
0034EE|movea.l|a4, a0
0034F0|move.l|(a0), d0
0034F2|andi.w|#$fffe, d0
0034F6|move.l|d0, d7
0034F8|move.l|d7, (a4)
0034FA|cmp.l|d7, d6
0034FC|bhi.b|$3520
0034FE|sub.l|d6, d7
003500|move.l|d7, d0
003502|cmpi.l|#$4, d0
003508|bls.b|$351a
00350A|move.l|d6, (a4)
00350C|move.l|d6, d0
00350E|add.l|a4, d0
003510|movea.l|d0, a4
003512|move.l|d7, d0
003514|ori.w|#$1, d0
003518|move.l|d0, (a4)
00351A|move.l|a5, d0
00351C|bra.w|$35b0
003520|move.l|d7, d0
003522|add.l|a4, d0
003524|movea.l|d0, a3
003526|move.l|(a3), d0
003528|move.l|d0, d5
00352A|andi.l|#$1, d0
003530|beq.b|$357a
003532|add.l|d7, d5
003534|move.l|d5, d1
003536|move.l|d6, d0
003538|cmp.l|d1, d0
00353A|bcc.b|$357a
00353C|move.l|d5, d0
00353E|sub.l|d6, d0
003540|cmpi.l|#$4, d0
003546|bls.b|$3558
003548|move.l|d6, (a4)
00354A|move.l|d6, d0
00354C|add.l|a4, d0
00354E|movea.l|d0, a4
003550|move.l|d5, d0
003552|sub.l|d6, d0
003554|move.l|d0, (a4)
003556|bra.b|$356a
003558|move.l|d5, d0
00355A|andi.w|#$fffe, d0
00355E|move.l|d0, (a4)
003560|move.l|d5, d0
003562|andi.w|#$fffe, d0
003566|add.l|a4, d0
003568|movea.l|d0, a4
00356A|cmpa.l|$64da.l, a3
003570|bne.b|$351a
003572|move.l|a4, $64da.l
003578|bra.b|$351a
00357A|move.l|$c(a6), -(a7)
00357E|jsr|$3272.l
003584|addq.w|#$4, a7
003586|movea.l|d0, a4
003588|move.l|a4, d0
00358A|beq.w|$34d8
00358E|move.l|d7, d0
003590|lsr.l|#$1, d0
003592|subq.l|#$1, d0
003594|move.l|d0, -(a7)
003596|move.l|a4, -(a7)
003598|move.l|a5, -(a7)
00359A|jsr|$3490.l
0035A0|lea.l|$c(a7), a7
0035A4|move.l|a5, -(a7)
0035A6|jsr|$3386.l
0035AC|addq.w|#$4, a7
0035AE|move.l|a4, d0
0035B0|movem.l|-$18(a6), d5-d7/a3-a5
0035B6|unlk|a6
0035B8|rts|
0035BA|link.w|a6, #$0
0035BE|move.w|$c(a6), d0
0035C2|ext.l|d0
0035C4|move.l|d0, -(a7)
0035C6|move.l|$8(a6), -(a7)
0035CA|jsr|$34b8.l
0035D0|addq.w|#$8, a7
0035D2|unlk|a6
0035D4|rts|
0035D6|link.w|a6, #$fff8
0035DA|movem.l|a4-a5, (a7)
0035DE|movea.l|$c(a6), a5
0035E2|movea.l|$8(a6), a4
0035E6|move.b|(a5)+, (a4)+
0035E8|bne.b|$35e6
0035EA|move.l|$8(a6), d0
0035EE|movem.l|-$8(a6), a4-a5
0035F4|unlk|a6
0035F6|rts|
0035F8|link.w|a6, #$fff8
0035FC|movem.l|a4-a5, (a7)
003600|movea.l|$8(a6), a5
003604|movea.l|a5, a4
003606|tst.b|(a5)+
003608|bne.b|$3606
00360A|move.l|a5, d0
00360C|sub.l|a4, d0
00360E|subq.w|#$1, d0
003610|movem.l|-$8(a6), a4-a5
003616|unlk|a6
003618|rts|
00361A|link.w|a6, #$fff4
00361E|movem.l|d7/a4-a5, (a7)
003622|movea.l|$8(a6), a5
003626|movea.l|$c(a6), a4
00362A|move.w|$10(a6), d7
00362E|subq.w|#$1, d7
003630|blt.b|$3654
003632|clr.w|d1
003634|move.b|(a4), d1
003636|clr.w|d0
003638|move.b|(a5), d0
00363A|cmp.w|d1, d0
00363C|beq.b|$3650
00363E|clr.w|d1
003640|move.b|(a4), d1
003642|clr.w|d0
003644|move.b|(a5), d0
003646|sub.w|d1, d0
003648|bra.b|$3656
00364A|addq.l|#$1, a5
00364C|addq.l|#$1, a4
00364E|bra.b|$362e
003650|tst.b|(a5)
003652|bne.b|$364a
003654|clr.w|d0
003656|movem.l|-$c(a6), d7/a4-a5
00365C|unlk|a6
00365E|rts|
003660|link.w|a6, #$0
003664|pea.l|$8(a6)
003668|move.l|#$656a, -(a7)
00366E|jsr|$36ce.l
003674|addq.w|#$8, a7
003676|unlk|a6
003678|rts|
00367A|link.w|a6, #$0
00367E|pea.l|$c(a6)
003682|move.l|$8(a6), -(a7)
003686|jsr|$36ce.l
00368C|addq.w|#$8, a7
00368E|unlk|a6
003690|rts|
003692|link.w|a6, #$ffe6
003696|pea.l|-$1a(a6)
00369A|move.w|#$8000, -(a7)
00369E|move.l|$8(a6), -(a7)
0036A2|jsr|$40c2.l
0036A8|lea.l|$a(a7), a7
0036AC|pea.l|$c(a6)
0036B0|pea.l|-$1a(a6)
0036B4|jsr|$36ce.l
0036BA|addq.w|#$8, a7
0036BC|pea.l|-$1a(a6)
0036C0|clr.w|-(a7)
0036C2|jsr|$3b60.l
0036C8|addq.w|#$6, a7
0036CA|unlk|a6
0036CC|rts|
0036CE|link.w|a6, #$ff96
0036D2|movem.l|d7/a4-a5, (a7)
0036D6|move.l|$c(a6), -$4(a6)
0036DC|movea.l|-$4(a6), a0
0036E0|move.l|(a0), d0
0036E2|movea.l|d0, a4
0036E4|addq.l|#$4, -$4(a6)
0036E8|move.b|(a4)+, d0
0036EA|ext.w|d0
0036EC|move.w|d0, d7
0036EE|cmpi.w|#$25, d0
0036F2|beq.b|$370a
0036F4|tst.w|d7
0036F6|beq.w|$3a30
0036FA|move.l|$8(a6), -(a7)
0036FE|move.w|d7, -(a7)
003700|jsr|$3b60.l
003706|addq.w|#$6, a7
003708|bra.b|$36e8
00370A|moveq|#$20, d0
00370C|move.w|d0, -$10(a6)
003710|moveq|#$ff, d0
003712|move.w|d0, -$14(a6)
003716|moveq|#$ff, d0
003718|move.w|d0, -$12(a6)
00371C|move.b|(a4)+, d0
00371E|ext.w|d0
003720|move.w|d0, d7
003722|cmpi.w|#$2d, d7
003726|bne.b|$3736
003728|moveq|#$1, d0
00372A|move.w|d0, -$e(a6)
00372E|move.b|(a4)+, d0
003730|ext.w|d0
003732|move.w|d0, d7
003734|bra.b|$373a
003736|clr.w|-$e(a6)
00373A|cmpi.w|#$30, d7
00373E|bne.b|$374c
003740|moveq|#$30, d0
003742|move.w|d0, -$10(a6)
003746|move.b|(a4)+, d0
003748|ext.w|d0
00374A|move.w|d0, d7
00374C|cmpi.w|#$2a, d7
003750|bne.b|$377a
003752|movea.l|-$4(a6), a0
003756|addq.l|#$2, -$4(a6)
00375A|move.w|(a0), d0
00375C|move.w|d0, -$14(a6)
003760|bge.b|$3772
003762|moveq|#$1, d0
003764|move.w|d0, -$e(a6)
003768|move.w|-$14(a6), d0
00376C|neg.w|d0
00376E|move.w|d0, -$14(a6)
003772|move.b|(a4)+, d0
003774|ext.w|d0
003776|move.w|d0, d7
003778|bra.b|$37a6
00377A|clr.w|-$14(a6)
00377E|cmpi.w|#$30, d7
003782|blt.b|$37a6
003784|cmpi.w|#$39, d7
003788|bgt.b|$37a6
00378A|move.w|-$14(a6), d1
00378E|muls.w|#$a, d1
003792|move.w|d7, d0
003794|add.w|d1, d0
003796|subi.w|#$30, d0
00379A|move.w|d0, -$14(a6)
00379E|move.b|(a4)+, d0
0037A0|ext.w|d0
0037A2|move.w|d0, d7
0037A4|bra.b|$377e
0037A6|cmpi.w|#$2e, d7
0037AA|bne.b|$37fa
0037AC|move.b|(a4)+, d0
0037AE|ext.w|d0
0037B0|move.w|d0, d7
0037B2|cmpi.w|#$2a, d7
0037B6|bne.b|$37ce
0037B8|movea.l|-$4(a6), a0
0037BC|addq.l|#$2, -$4(a6)
0037C0|move.w|(a0), d0
0037C2|move.w|d0, -$12(a6)
0037C6|move.b|(a4)+, d0
0037C8|ext.w|d0
0037CA|move.w|d0, d7
0037CC|bra.b|$37fa
0037CE|clr.w|-$12(a6)
0037D2|cmpi.w|#$30, d7
0037D6|blt.b|$37fa
0037D8|cmpi.w|#$39, d7
0037DC|bgt.b|$37fa
0037DE|move.w|-$12(a6), d1
0037E2|muls.w|#$a, d1
0037E6|move.w|d7, d0
0037E8|add.w|d1, d0
0037EA|subi.w|#$30, d0
0037EE|move.w|d0, -$12(a6)
0037F2|move.b|(a4)+, d0
0037F4|ext.w|d0
0037F6|move.w|d0, d7
0037F8|bra.b|$37d2
0037FA|cmpi.w|#$6c, d7
0037FE|bne.b|$3826
003800|move.b|(a4)+, d0
003802|ext.w|d0
003804|move.w|d0, d7
003806|cmpi.w|#$64, d7
00380A|beq.b|$381e
00380C|cmpi.w|#$6f, d7
003810|beq.b|$381e
003812|cmpi.w|#$75, d7
003816|beq.b|$381e
003818|cmpi.w|#$78, d7
00381C|bne.b|$3826
00381E|move.w|d7, d0
003820|andi.w|#$ffdf, d0
003824|move.w|d0, d7
003826|move.l|a6, d0
003828|move.l|d0, -(a7)
00382A|move.w|#$5e, d0
00382E|ext.l|d0
003830|sub.l|d0, (a7)
003832|move.l|(a7)+, d0
003834|move.l|d0, -$c(a6)
003838|movea.l|d0, a5
00383A|move.w|d7, d0
00383C|movea.l|#$5afc, a0
003842|move.w|#$e, d1
003846|bra.b|$384a
003848|addq.w|#$4, a0
00384A|cmp.w|(a0)+, d0
00384C|dbeq|d1, $3848
003850|movea.l|(a0), a0
003852|jmp|(a0)
003854|bra.w|$39a4
003858|movea.l|-$4(a6), a0
00385C|addq.l|#$2, -$4(a6)
003860|move.w|(a0), d0
003862|move.w|d0, -$1e(a6)
003866|tst.w|-$1e(a6)
00386A|bge.b|$387a
00386C|move.w|-$1e(a6), d0
003870|neg.w|d0
003872|move.w|d0, -$1e(a6)
003876|moveq|#$2d, d0
003878|move.b|d0, (a5)+
00387A|moveq|#$a, d0
00387C|move.w|d0, -(a7)
00387E|move.w|-$1e(a6), -(a7)
003882|move.l|a5, -(a7)
003884|jsr|$3a3a.l
00388A|addq.w|#$8, a7
00388C|movea.l|d0, a5
00388E|bra.w|$39a4
003892|moveq|#$a, d0
003894|move.w|d0, -(a7)
003896|movea.l|-$4(a6), a0
00389A|addq.l|#$2, -$4(a6)
00389E|move.w|(a0), -(a7)
0038A0|bra.b|$3882
0038A2|moveq|#$8, d0
0038A4|bra.b|$3894
0038A6|moveq|#$10, d0
0038A8|bra.b|$3894
0038AA|movea.l|-$4(a6), a0
0038AE|move.l|(a0), d0
0038B0|move.l|d0, -$1e(a6)
0038B4|addq.l|#$4, -$4(a6)
0038B8|tst.l|-$1e(a6)
0038BC|bge.b|$38cc
0038BE|move.l|-$1e(a6), d0
0038C2|neg.l|d0
0038C4|move.l|d0, -$1e(a6)
0038C8|moveq|#$2d, d0
0038CA|move.b|d0, (a5)+
0038CC|moveq|#$a, d0
0038CE|move.w|d0, -(a7)
0038D0|move.l|-$1e(a6), -(a7)
0038D4|move.l|a5, -(a7)
0038D6|jsr|$3aa8.l
0038DC|lea.l|$a(a7), a7
0038E0|bra.b|$388c
0038E2|moveq|#$a, d0
0038E4|move.w|d0, -(a7)
0038E6|movea.l|-$4(a6), a0
0038EA|move.l|(a0), -(a7)
0038EC|move.l|a5, -(a7)
0038EE|jsr|$3aa8.l
0038F4|lea.l|$a(a7), a7
0038F8|movea.l|d0, a5
0038FA|addq.l|#$4, -$4(a6)
0038FE|bra.w|$39a4
003902|moveq|#$8, d0
003904|bra.b|$38e4
003906|moveq|#$10, d0
003908|bra.b|$38e4
00390A|movea.l|-$4(a6), a0
00390E|move.l|(a0), d0
003910|move.l|$4(a0), d1
003914|move.l|d0, -$1e(a6)
003918|move.l|d1, -$1a(a6)
00391C|addq.l|#$8, -$4(a6)
003920|move.l|a5, -(a7)
003922|move.w|-$12(a6), -(a7)
003926|move.l|-$1a(a6), -(a7)
00392A|move.l|-$1e(a6), -(a7)
00392E|move.w|d7, -(a7)
003930|jsr|$4706.l
003936|lea.l|$10(a7), a7
00393A|bra.w|$388c
00393E|movea.l|-$4(a6), a0
003942|move.l|(a0), d0
003944|move.l|d0, -$8(a6)
003948|bne.b|$3952
00394A|move.l|#$5af4, -$8(a6)
003952|addq.l|#$4, -$4(a6)
003956|move.l|-$8(a6), d0
00395A|move.l|d0, -$c(a6)
00395E|movea.l|d0, a5
003960|tst.b|(a5)+
003962|beq.b|$3976
003964|tst.w|-$12(a6)
003968|blt.b|$3960
00396A|move.l|a5, d0
00396C|sub.l|-$8(a6), d0
003970|cmp.w|-$12(a6), d0
003974|ble.b|$3960
003976|subq.l|#$1, a5
003978|bra.b|$39a4
00397A|movea.l|-$4(a6), a0
00397E|addq.l|#$2, -$4(a6)
003982|move.w|(a0), d0
003984|move.b|d0, -$1e(a6)
003988|move.b|-$1e(a6), (a5)+
00398C|bra.b|$39a4
00398E|movea.l|-$4(a6), a0
003992|move.l|(a0), -(a7)
003994|move.l|$8(a6), -(a7)
003998|jsr|$36ce.l
00399E|addq.w|#$8, a7
0039A0|bra.w|$38fa
0039A4|move.l|-$c(a6), d0
0039A8|move.l|d0, -(a7)
0039AA|move.w|-$14(a6), d0
0039AE|ext.l|d0
0039B0|add.l|d0, (a7)
0039B2|move.l|(a7)+, d0
0039B4|sub.l|a5, d0
0039B6|move.w|d0, -$16(a6)
0039BA|bge.b|$39c0
0039BC|clr.w|-$16(a6)
0039C0|tst.w|-$e(a6)
0039C4|bne.b|$39e4
0039C6|move.w|-$16(a6), d0
0039CA|subq.w|#$1, -$16(a6)
0039CE|tst.w|d0
0039D0|beq.b|$39e4
0039D2|move.l|$8(a6), -(a7)
0039D6|move.w|-$10(a6), -(a7)
0039DA|jsr|$3b60.l
0039E0|addq.w|#$6, a7
0039E2|bra.b|$39c6
0039E4|move.l|-$c(a6), d0
0039E8|cmp.l|a5, d0
0039EA|bcc.b|$3a08
0039EC|move.l|$8(a6), -(a7)
0039F0|movea.l|-$c(a6), a0
0039F4|addq.l|#$1, -$c(a6)
0039F8|move.b|(a0), d0
0039FA|ext.w|d0
0039FC|move.w|d0, -(a7)
0039FE|jsr|$3b60.l
003A04|addq.w|#$6, a7
003A06|bra.b|$39e4
003A08|tst.w|-$e(a6)
003A0C|beq.w|$36e8
003A10|move.w|-$16(a6), d0
003A14|subq.w|#$1, -$16(a6)
003A18|tst.w|d0
003A1A|beq.w|$36e8
003A1E|move.l|$8(a6), -(a7)
003A22|move.w|-$10(a6), -(a7)
003A26|jsr|$3b60.l
003A2C|addq.w|#$6, a7
003A2E|bra.b|$3a10
003A30|movem.l|-$6a(a6), d7/a4-a5
003A36|unlk|a6
003A38|rts|
003A3A|link.w|a6, #$ffea
003A3E|movem.l|d6-d7/a5, (a7)
003A42|move.w|$c(a6), d7
003A46|movea.l|a6, a5
003A48|clr.b|-(a5)
003A4A|move.w|d7, d0
003A4C|andi.l|#$ffff, d0
003A52|divu.w|$e(a6), d0
003A56|move.w|d0, d6
003A58|beq.b|$3a7c
003A5A|move.w|d7, d0
003A5C|andi.l|#$ffff, d0
003A62|divu.w|$e(a6), d0
003A66|swap|d0
003A68|swap|d0
003A6A|clr.w|d0
003A6C|swap|d0
003A6E|movea.l|d0, a0
003A70|adda.l|#$5b56, a0
003A76|move.b|(a0), -(a5)
003A78|move.w|d6, d7
003A7A|bra.b|$3a4a
003A7C|move.w|d7, -(a7)
003A7E|clr.w|-(a7)
003A80|movea.l|(a7)+, a0
003A82|adda.l|#$5b56, a0
003A88|move.b|(a0), -(a5)
003A8A|tst.b|(a5)
003A8C|beq.b|$3a9a
003A8E|movea.l|$8(a6), a0
003A92|addq.l|#$1, $8(a6)
003A96|move.b|(a5)+, (a0)
003A98|bra.b|$3a8a
003A9A|move.l|$8(a6), d0
003A9E|movem.l|-$16(a6), d6-d7/a5
003AA4|unlk|a6
003AA6|rts|
003AA8|link.w|a6, #$ffe2
003AAC|movem.l|d7/a4-a5, (a7)
003AB0|movea.l|$8(a6), a5
003AB4|move.w|$10(a6), d7
003AB8|lea.l|-$1(a6), a4
003ABC|clr.b|-(a4)
003ABE|clr.l|d0
003AC0|move.w|d7, d0
003AC2|move.l|d0, -(a7)
003AC4|move.l|$c(a6), -(a7)
003AC8|jsr|$5140.l
003ACE|addq.w|#$8, a7
003AD0|move.l|d0, -$12(a6)
003AD4|beq.b|$3afa
003AD6|clr.l|d0
003AD8|move.w|d7, d0
003ADA|move.l|d0, -(a7)
003ADC|move.l|$c(a6), -(a7)
003AE0|jsr|$5188.l
003AE6|addq.w|#$8, a7
003AE8|movea.l|d0, a0
003AEA|adda.l|#$5b56, a0
003AF0|move.b|(a0), -(a4)
003AF2|move.l|-$12(a6), $c(a6)
003AF8|bra.b|$3abe
003AFA|movea.l|$c(a6), a0
003AFE|adda.l|#$5b56, a0
003B04|move.b|(a0), -(a4)
003B06|tst.b|(a4)
003B08|beq.b|$3b0e
003B0A|move.b|(a4)+, (a5)+
003B0C|bra.b|$3b06
003B0E|move.l|a5, d0
003B10|movem.l|-$1e(a6), d7/a4-a5
003B16|unlk|a6
003B18|rts|
003B1A|link.w|a6, #$fff8
003B1E|movem.l|d7/a5, (a7)
003B22|movea.l|$8(a6), a5
003B26|addq.w|#$1, $c(a5)
003B2A|ble.b|$3b38
003B2C|move.l|a5, -(a7)
003B2E|movea.l|$e(a5), a0
003B32|jsr|(a0)
003B34|addq.w|#$4, a7
003B36|bra.b|$3b40
003B38|movea.l|(a5), a0
003B3A|addq.l|#$1, (a5)
003B3C|clr.w|d0
003B3E|move.b|(a0), d0
003B40|move.w|d0, d7
003B42|cmpi.w|#$d, d0
003B46|bne.b|$3b54
003B48|move.b|$16(a5), d0
003B4C|ext.w|d0
003B4E|andi.w|#$8, d0
003B52|bne.b|$3b26
003B54|move.w|d7, d0
003B56|movem.l|-$8(a6), d7/a5
003B5C|unlk|a6
003B5E|rts|
003B60|link.w|a6, #$fff8
003B64|movem.l|d7/a5, (a7)
003B68|move.w|$8(a6), d7
003B6C|movea.l|$a(a6), a5
003B70|cmpi.w|#$a, d7
003B74|bne.b|$3b90
003B76|move.b|$16(a5), d0
003B7A|ext.w|d0
003B7C|andi.w|#$8, d0
003B80|beq.b|$3b90
003B82|move.l|a5, -(a7)
003B84|moveq|#$d, d0
003B86|move.w|d0, -(a7)
003B88|jsr|$3b60.l
003B8E|addq.w|#$6, a7
003B90|subq.w|#$1, $c(a5)
003B94|bge.b|$3ba4
003B96|move.l|a5, -(a7)
003B98|move.w|d7, -(a7)
003B9A|movea.l|$12(a5), a0
003B9E|jsr|(a0)
003BA0|addq.w|#$6, a7
003BA2|bra.b|$3bac
003BA4|movea.l|(a5), a0
003BA6|addq.l|#$1, (a5)
003BA8|move.w|d7, d0
003BAA|move.b|d0, (a0)
003BAC|movem.l|-$8(a6), d7/a5
003BB2|unlk|a6
003BB4|rts|
003BB6|link.w|a6, #$fffc
003BBA|movem.l|a5, (a7)
003BBE|movea.l|#$6500, a5
003BC4|cmpa.l|#$6550, a5
003BCA|bcc.b|$3bfe
003BCC|tst.l|(a5)
003BCE|beq.b|$3bde
003BD0|movea.l|(a5), a0
003BD2|move.b|$16(a0), d0
003BD6|ext.w|d0
003BD8|andi.w|#$1, d0
003BDC|bne.b|$3bfa
003BDE|moveq|#$ff, d0
003BE0|move.w|d0, -(a7)
003BE2|move.l|(a5), -(a7)
003BE4|move.l|$c(a6), -(a7)
003BE8|move.l|$8(a6), -(a7)
003BEC|jsr|$3f26.l
003BF2|lea.l|$e(a7), a7
003BF6|move.l|d0, (a5)
003BF8|bra.b|$3c00
003BFA|addq.l|#$4, a5
003BFC|bra.b|$3bc4
003BFE|clr.l|d0
003C00|movem.l|-$4(a6), a5
003C06|unlk|a6
003C08|rts|
003C0A|link.w|a6, #$0
003C0E|move.l|$10(a6), -(a7)
003C12|jsr|$42ea.l
003C18|addq.w|#$4, a7
003C1A|moveq|#$ff, d0
003C1C|move.w|d0, -(a7)
003C1E|move.l|$10(a6), -(a7)
003C22|move.l|$c(a6), -(a7)
003C26|move.l|$8(a6), -(a7)
003C2A|jsr|$3f26.l
003C30|lea.l|$e(a7), a7
003C34|unlk|a6
003C36|rts|
003C38|link.w|a6, #$fff8
003C3C|movem.l|a4-a5, (a7)
003C40|movea.l|$8(a6), a5
003C44|movea.l|$c(a6), a4
003C48|tst.l|$8(a5)
003C4C|bne.b|$3c58
003C4E|move.l|a4, $8(a5)
003C52|ori.b|#$2, $16(a5)
003C58|movem.l|-$8(a6), a4-a5
003C5E|unlk|a6
003C60|rts|
003C62|link.w|a6, #$fff2
003C66|movem.l|d7/a4-a5, (a7)
003C6A|movea.l|$8(a6), a5
003C6E|movea.l|$10(a6), a4
003C72|move.w|$e(a6), d0
003C76|muls.w|$c(a6), d0
003C7A|move.w|d0, -$2(a6)
003C7E|move.b|$16(a4), d0
003C82|ext.w|d0
003C84|andi.w|#$4, d0
003C88|beq.b|$3c9a
003C8A|move.l|a4, -(a7)
003C8C|movea.l|$e(a4), a0
003C90|jsr|(a0)
003C92|addq.w|#$4, a7
003C94|move.b|d0, (a5)+
003C96|subq.w|#$1, -$2(a6)
003C9A|tst.l|$8(a4)
003C9E|bne.b|$3cac
003CA0|move.b|$16(a4), d0
003CA4|ext.w|d0
003CA6|andi.w|#$2, d0
003CAA|bne.b|$3ccc
003CAC|tst.w|-$2(a6)
003CB0|beq.b|$3cfe
003CB2|move.l|a4, -(a7)
003CB4|jsr|$3b1a.l
003CBA|addq.w|#$4, a7
003CBC|move.w|d0, d7
003CBE|cmpi.w|#$ffff, d0
003CC2|beq.b|$3cfe
003CC4|move.b|d7, (a5)+
003CC6|subq.w|#$1, -$2(a6)
003CCA|bra.b|$3cac
003CCC|move.w|-$2(a6), -(a7)
003CD0|move.l|a5, -(a7)
003CD2|move.b|$17(a4), d0
003CD6|ext.w|d0
003CD8|move.w|d0, -(a7)
003CDA|jsr|$4a2c.l
003CE0|addq.w|#$8, a7
003CE2|move.w|d0, d7
003CE4|ble.b|$3cec
003CE6|sub.w|d7, -$2(a6)
003CEA|bra.b|$3cfe
003CEC|tst.w|d7
003CEE|bne.b|$3cf8
003CF0|ori.b|#$40, $16(a4)
003CF6|bra.b|$3cfe
003CF8|ori.b|#$80, $16(a4)
003CFE|move.w|$e(a6), d0
003D02|muls.w|$c(a6), d0
003D06|sub.w|-$2(a6), d0
003D0A|andi.l|#$ffff, d0
003D10|divu.w|$c(a6), d0
003D14|movem.l|-$e(a6), d7/a4-a5
003D1A|unlk|a6
003D1C|rts|
003D1E|link.w|a6, #$fff4
003D22|movem.l|d7/a4-a5, (a7)
003D26|movea.l|$8(a6), a5
003D2A|movea.l|$10(a6), a4
003D2E|move.w|$e(a6), d0
003D32|muls.w|$c(a6), d0
003D36|move.w|d0, d7
003D38|move.b|$16(a4), d0
003D3C|ext.w|d0
003D3E|andi.w|#$4, d0
003D42|beq.b|$3d4e
003D44|move.l|a4, -(a7)
003D46|movea.l|$e(a4), a0
003D4A|jsr|(a0)
003D4C|addq.w|#$4, a7
003D4E|tst.l|$8(a4)
003D52|bne.b|$3d60
003D54|move.b|$16(a4), d0
003D58|ext.w|d0
003D5A|andi.w|#$2, d0
003D5E|bne.b|$3d86
003D60|tst.w|d7
003D62|beq.b|$3d7e
003D64|move.l|a4, -(a7)
003D66|clr.w|d0
003D68|move.b|(a5)+, d0
003D6A|move.w|d0, -(a7)
003D6C|jsr|$3b60.l
003D72|addq.w|#$6, a7
003D74|cmpi.w|#$ffff, d0
003D78|beq.b|$3d7e
003D7A|subq.w|#$1, d7
003D7C|bra.b|$3d60
003D7E|tst.w|d7
003D80|beq.b|$3daa
003D82|clr.w|d0
003D84|bra.b|$3dae
003D86|move.w|d7, -(a7)
003D88|move.l|a5, -(a7)
003D8A|move.b|$17(a4), d0
003D8E|ext.w|d0
003D90|move.w|d0, -(a7)
003D92|jsr|$4dfe.l
003D98|addq.w|#$8, a7
003D9A|move.w|d0, d1
003D9C|move.w|d7, d0
003D9E|cmp.w|d1, d0
003DA0|beq.b|$3daa
003DA2|ori.b|#$80, $16(a4)
003DA8|bra.b|$3d82
003DAA|move.w|$e(a6), d0
003DAE|movem.l|-$c(a6), d7/a4-a5
003DB4|unlk|a6
003DB6|rts|
003DB8|link.w|a6, #$fffc
003DBC|movem.l|a5, (a7)
003DC0|movea.l|$8(a6), a5
003DC4|clr.w|-(a7)
003DC6|clr.l|-(a7)
003DC8|move.l|a5, -(a7)
003DCA|jsr|$3dde.l
003DD0|lea.l|$a(a7), a7
003DD4|movem.l|-$4(a6), a5
003DDA|unlk|a6
003DDC|rts|
003DDE|link.w|a6, #$fffc
003DE2|movem.l|a5, (a7)
003DE6|movea.l|$8(a6), a5
003DEA|move.l|a5, -(a7)
003DEC|jsr|$4678.l
003DF2|addq.w|#$4, a7
003DF4|cmpi.w|#$ffff, d0
003DF8|bne.b|$3dfe
003DFA|moveq|#$ff, d0
003DFC|bra.b|$3e42
003DFE|move.w|$10(a6), -(a7)
003E02|move.l|$c(a6), -(a7)
003E06|move.b|$17(a5), d0
003E0A|ext.w|d0
003E0C|move.w|d0, -(a7)
003E0E|jsr|$4974.l
003E14|addq.w|#$8, a7
003E16|move.l|d0, $c(a6)
003E1A|cmpi.l|#$ffffffff, d0
003E20|beq.b|$3dfa
003E22|tst.l|$8(a5)
003E26|beq.b|$3e40
003E28|move.w|$e(a6), d0
003E2C|andi.w|#$1ff, d0
003E30|swap|d0
003E32|clr.w|d0
003E34|swap|d0
003E36|add.l|$8(a5), d0
003E3A|move.l|d0, (a5)
003E3C|move.l|d0, $4(a5)
003E40|clr.w|d0
003E42|movem.l|-$4(a6), a5
003E48|unlk|a6
003E4A|rts|
003E4C|link.w|a6, #$fdf8
003E50|movem.l|d7/a5, (a7)
003E54|movea.l|$8(a6), a5
003E58|move.l|a5, -(a7)
003E5A|jsr|$4678.l
003E60|addq.w|#$4, a7
003E62|cmpi.w|#$ffff, d0
003E66|bne.b|$3e6e
003E68|moveq|#$ff, d0
003E6A|bra.w|$3f1c
003E6E|move.w|$10(a6), -(a7)
003E72|move.l|$c(a6), -(a7)
003E76|move.b|$17(a5), d0
003E7A|ext.w|d0
003E7C|move.w|d0, -(a7)
003E7E|jsr|$4974.l
003E84|addq.w|#$8, a7
003E86|tst.l|d0
003E88|bge.b|$3efc
003E8A|tst.w|$10(a6)
003E8E|bne.b|$3e68
003E90|tst.l|$c(a6)
003E94|blt.b|$3e68
003E96|moveq|#$2, d0
003E98|move.w|d0, -(a7)
003E9A|clr.l|-(a7)
003E9C|move.b|$17(a5), d0
003EA0|ext.w|d0
003EA2|move.w|d0, -(a7)
003EA4|jsr|$4974.l
003EAA|addq.w|#$8, a7
003EAC|move.l|d0, d1
003EAE|move.l|$c(a6), d0
003EB2|sub.l|d1, d0
003EB4|move.l|d0, d7
003EB6|beq.b|$3efc
003EB8|cmpi.l|#$200, d7
003EBE|blt.b|$3ee0
003EC0|move.w|#$200, -(a7)
003EC4|pea.l|-$200(a6)
003EC8|move.b|$17(a5), d0
003ECC|ext.w|d0
003ECE|move.w|d0, -(a7)
003ED0|jsr|$4dfe.l
003ED6|addq.w|#$8, a7
003ED8|subi.l|#$200, d7
003EDE|bra.b|$3eb8
003EE0|tst.l|d7
003EE2|beq.b|$3efc
003EE4|move.w|d7, d0
003EE6|move.w|d0, -(a7)
003EE8|pea.l|-$200(a6)
003EEC|move.b|$17(a5), d0
003EF0|ext.w|d0
003EF2|move.w|d0, -(a7)
003EF4|jsr|$4dfe.l
003EFA|addq.w|#$8, a7
003EFC|tst.l|$8(a5)
003F00|beq.b|$3f1a
003F02|move.w|$e(a6), d0
003F06|andi.w|#$1ff, d0
003F0A|swap|d0
003F0C|clr.w|d0
003F0E|swap|d0
003F10|add.l|$8(a5), d0
003F14|move.l|d0, (a5)
003F16|move.l|d0, $4(a5)
003F1A|clr.w|d0
003F1C|movem.l|-$208(a6), d7/a5
003F22|unlk|a6
003F24|rts|
003F26|link.w|a6, #$ffe8
003F2A|movem.l|d5-d7/a5, (a7)
003F2E|movea.l|$10(a6), a5
003F32|move.w|$14(a6), d7
003F36|moveq|#$1, d6
003F38|clr.w|-$2(a6)
003F3C|clr.w|-$4(a6)
003F40|moveq|#$1, d0
003F42|move.w|d0, -$6(a6)
003F46|movea.l|$c(a6), a0
003F4A|addq.l|#$1, $c(a6)
003F4E|move.b|(a0), d5
003F50|moveq|#$72, d0
003F52|move.b|d0, -$8(a6)
003F56|move.b|d5, d0
003F58|ext.w|d0
003F5A|cmpi.w|#$72, d0
003F5E|bne.w|$4074
003F62|clr.w|d6
003F64|moveq|#$77, d0
003F66|move.b|d0, -$8(a6)
003F6A|movea.l|$c(a6), a0
003F6E|move.b|(a0), d5
003F70|beq.b|$3f9e
003F72|move.b|d5, d0
003F74|ext.w|d0
003F76|cmpi.w|#$62, d0
003F7A|bne.w|$4098
003F7E|clr.w|-$6(a6)
003F82|addq.l|#$1, $c(a6)
003F86|movea.l|$c(a6), a0
003F8A|move.b|(a0), d5
003F8C|beq.b|$3f9e
003F8E|move.b|d5, d0
003F90|ext.w|d0
003F92|cmpi.w|#$62, d0
003F96|bne.w|$40b6
003F9A|clr.w|-$6(a6)
003F9E|tst.w|d7
003FA0|bge.b|$3fb8
003FA2|tst.w|-$2(a6)
003FA6|bne.b|$3fb8
003FA8|move.w|d6, -(a7)
003FAA|move.l|$8(a6), -(a7)
003FAE|jsr|$49a0.l
003FB4|addq.w|#$6, a7
003FB6|move.w|d0, d7
003FB8|tst.w|d7
003FBA|bge.b|$3ffc
003FBC|tst.w|-$2(a6)
003FC0|bne.b|$3fc8
003FC2|tst.w|-$4(a6)
003FC6|beq.b|$3ffc
003FC8|move.w|#$1b6, -(a7)
003FCC|move.l|$8(a6), -(a7)
003FD0|jsr|$4812.l
003FD6|addq.w|#$6, a7
003FD8|move.w|d0, d7
003FDA|blt.b|$3ffc
003FDC|cmpi.w|#$1, d6
003FE0|beq.b|$3ffc
003FE2|move.w|d7, -(a7)
003FE4|jsr|$47c2.l
003FEA|addq.w|#$2, a7
003FEC|move.w|d6, -(a7)
003FEE|move.l|$8(a6), -(a7)
003FF2|jsr|$49a0.l
003FF8|addq.w|#$6, a7
003FFA|move.w|d0, d7
003FFC|tst.w|d7
003FFE|blt.w|$40b6
004002|tst.w|-$4(a6)
004006|beq.b|$4018
004008|moveq|#$2, d0
00400A|move.w|d0, -(a7)
00400C|clr.l|-(a7)
00400E|move.w|d7, -(a7)
004010|jsr|$4974.l
004016|addq.w|#$8, a7
004018|move.l|a5, d0
00401A|bne.b|$403a
00401C|moveq|#$1a, d0
00401E|move.w|d0, -(a7)
004020|jsr|$336e.l
004026|addq.w|#$2, a7
004028|movea.l|d0, a5
00402A|move.l|a5, d0
00402C|bne.b|$403a
00402E|move.w|d7, -(a7)
004030|jsr|$47c2.l
004036|addq.w|#$2, a7
004038|bra.b|$40b6
00403A|moveq|#$1, d0
00403C|move.b|d0, $16(a5)
004040|tst.w|-$6(a6)
004044|beq.b|$404c
004046|ori.b|#$8, $16(a5)
00404C|clr.l|d0
00404E|move.l|d0, $4(a5)
004052|move.l|d0, (a5)
004054|move.l|d0, $8(a5)
004058|clr.w|$c(a5)
00405C|move.l|#$425e, $e(a5)
004064|move.l|#$4288, $12(a5)
00406C|move.b|d7, $17(a5)
004070|move.l|a5, d0
004072|bra.b|$40b8
004074|move.b|d5, d0
004076|ext.w|d0
004078|cmpi.w|#$77, d0
00407C|bne.b|$4086
00407E|addq.w|#$1, -$2(a6)
004082|bra.w|$3f6a
004086|move.b|d5, d0
004088|ext.w|d0
00408A|cmpi.w|#$61, d0
00408E|bne.b|$40b6
004090|addq.w|#$1, -$4(a6)
004094|bra.w|$3f6a
004098|move.b|d5, d0
00409A|ext.w|d0
00409C|cmpi.w|#$2b, d0
0040A0|beq.b|$40b0
0040A2|move.b|-$8(a6), d1
0040A6|ext.w|d1
0040A8|move.b|d5, d0
0040AA|ext.w|d0
0040AC|cmp.w|d1, d0
0040AE|bne.b|$40b6
0040B0|moveq|#$2, d6
0040B2|bra.w|$3f82
0040B6|clr.l|d0
0040B8|movem.l|-$18(a6), d5-d7/a5
0040BE|unlk|a6
0040C0|rts|
0040C2|link.w|a6, #$fffc
0040C6|movem.l|a5, (a7)
0040CA|movea.l|$e(a6), a5
0040CE|move.l|$8(a6), d0
0040D2|move.l|d0, (a5)
0040D4|move.l|d0, $8(a5)
0040D8|move.l|#$4532, $e(a5)
0040E0|move.w|$c(a6), d0
0040E4|neg.w|d0
0040E6|move.w|d0, $c(a5)
0040EA|cmpi.w|#$8001, $c(a5)
0040F0|bge.b|$4102
0040F2|move.w|#$7fff, $c(a5)
0040F8|move.l|#$4132, $12(a5)
004100|bra.b|$410a
004102|move.l|#$4116, $12(a5)
00410A|move.l|a5, d0
00410C|movem.l|-$4(a6), a5
004112|unlk|a6
004114|rts|
004116|link.w|a6, #$fffc
00411A|movem.l|a5, (a7)
00411E|movea.l|$a(a6), a5
004122|clr.w|$c(a5)
004126|moveq|#$ff, d0
004128|movem.l|-$4(a6), a5
00412E|unlk|a6
004130|rts|
004132|link.w|a6, #$fffc
004136|movem.l|a5, (a7)
00413A|movea.l|$a(a6), a5
00413E|move.w|#$7fff, $c(a5)
004144|movea.l|(a5), a0
004146|addq.l|#$1, (a5)
004148|move.w|$8(a6), d0
00414C|move.b|d0, (a0)
00414E|movem.l|-$4(a6), a5
004154|unlk|a6
004156|rts|
004158|link.w|a6, #$fff8
00415C|movem.l|d7/a5, (a7)
004160|movea.l|$8(a6), a5
004164|tst.l|$8(a5)
004168|bne.b|$41b6
00416A|move.b|$16(a5), d0
00416E|ext.w|d0
004170|andi.w|#$2, d0
004174|bne.b|$41a4
004176|move.b|$17(a5), d0
00417A|ext.w|d0
00417C|move.w|d0, -(a7)
00417E|jsr|$4954.l
004184|addq.w|#$2, a7
004186|move.w|d0, d7
004188|beq.b|$4192
00418A|cmpa.l|#$656a, a5
004190|bne.b|$41a4
004192|move.w|#$200, -(a7)
004196|jsr|$336e.l
00419C|addq.w|#$2, a7
00419E|move.l|d0, $8(a5)
0041A2|bne.b|$41b6
0041A4|move.l|#$44ae, $e(a5)
0041AC|move.l|#$459a, $12(a5)
0041B4|bra.b|$4214
0041B6|move.b|$16(a5), d0
0041BA|ext.w|d0
0041BC|andi.w|#$2, d0
0041C0|bne.b|$41e4
0041C2|tst.w|d7
0041C4|beq.b|$41e4
0041C6|cmpa.l|#$656a, a5
0041CC|bne.b|$41e4
0041CE|move.l|#$43e8, $e(a5)
0041D6|move.l|#$4616, $12(a5)
0041DE|move.l|$8(a5), d0
0041E2|bra.b|$420a
0041E4|move.l|#$43e8, $e(a5)
0041EC|move.l|#$454e, $12(a5)
0041F4|move.b|$17(a5), d0
0041F8|ext.w|d0
0041FA|move.w|d0, -(a7)
0041FC|jsr|$421e.l
004202|addq.w|#$2, a7
004204|ext.l|d0
004206|add.l|$8(a5), d0
00420A|move.l|d0, (a5)
00420C|move.l|d0, $4(a5)
004210|clr.w|$c(a5)
004214|movem.l|-$8(a6), d7/a5
00421A|unlk|a6
00421C|rts|
00421E|link.w|a6, #$fffc
004222|movem.l|d7, (a7)
004226|moveq|#$1, d0
004228|move.w|d0, -(a7)
00422A|clr.l|-(a7)
00422C|move.w|$8(a6), -(a7)
004230|jsr|$4974.l
004236|addq.w|#$8, a7
004238|move.l|d0, d7
00423A|cmpi.l|#$ffffffff, d0
004240|bne.b|$4246
004242|clr.w|d0
004244|bra.b|$4254
004246|move.w|d7, d0
004248|andi.l|#$ffff, d0
00424E|divu.w|#$200, d0
004252|swap|d0
004254|movem.l|-$4(a6), d7
00425A|unlk|a6
00425C|rts|
00425E|link.w|a6, #$fffc
004262|movem.l|a5, (a7)
004266|movea.l|$8(a6), a5
00426A|move.l|a5, -(a7)
00426C|jsr|$4158.l
004272|addq.w|#$4, a7
004274|move.l|a5, -(a7)
004276|movea.l|$e(a5), a0
00427A|jsr|(a0)
00427C|addq.w|#$4, a7
00427E|movem.l|-$4(a6), a5
004284|unlk|a6
004286|rts|
004288|link.w|a6, #$fff8
00428C|movem.l|d7/a5, (a7)
004290|move.w|$8(a6), d7
004294|movea.l|$a(a6), a5
004298|move.l|a5, -(a7)
00429A|jsr|$4158.l
0042A0|addq.w|#$4, a7
0042A2|move.l|a5, -(a7)
0042A4|move.w|d7, -(a7)
0042A6|movea.l|$12(a5), a0
0042AA|jsr|(a0)
0042AC|addq.w|#$6, a7
0042AE|movem.l|-$8(a6), d7/a5
0042B4|unlk|a6
0042B6|rts|
0042B8|link.w|a6, #$fffc
0042BC|movem.l|a5, (a7)
0042C0|movea.l|#$654c, a5
0042C6|cmpa.l|#$6500, a5
0042CC|bcs.b|$42e0
0042CE|tst.l|(a5)
0042D0|beq.b|$42dc
0042D2|move.l|(a5), -(a7)
0042D4|jsr|$42ea.l
0042DA|addq.w|#$4, a7
0042DC|subq.l|#$4, a5
0042DE|bra.b|$42c6
0042E0|movem.l|-$4(a6), a5
0042E6|unlk|a6
0042E8|rts|
0042EA|link.w|a6, #$fff8
0042EE|movem.l|d7/a5, (a7)
0042F2|movea.l|$8(a6), a5
0042F6|move.b|$16(a5), d0
0042FA|ext.w|d0
0042FC|andi.w|#$1, d0
004300|bne.b|$4306
004302|moveq|#$ff, d0
004304|bra.b|$4346
004306|move.l|a5, -(a7)
004308|jsr|$4350.l
00430E|addq.w|#$4, a7
004310|move.w|d0, d7
004312|move.b|$17(a5), d0
004316|ext.w|d0
004318|move.w|d0, -(a7)
00431A|jsr|$47c2.l
004320|addq.w|#$2, a7
004322|tst.l|$8(a5)
004326|beq.b|$4340
004328|move.b|$16(a5), d0
00432C|ext.w|d0
00432E|andi.w|#$2, d0
004332|bne.b|$4340
004334|move.l|$8(a5), -(a7)
004338|jsr|$3386.l
00433E|addq.w|#$4, a7
004340|clr.b|$16(a5)
004344|move.w|d7, d0
004346|movem.l|-$8(a6), d7/a5
00434C|unlk|a6
00434E|rts|
004350|link.w|a6, #$fff8
004354|movem.l|d7/a5, (a7)
004358|movea.l|$8(a6), a5
00435C|clr.w|$c(a5)
004360|clr.w|$5b7e.l
004366|move.b|$16(a5), d0
00436A|ext.w|d0
00436C|andi.w|#$80, d0
004370|bne.b|$43dc
004372|move.l|(a5), d0
004374|sub.l|$4(a5), d0
004378|move.w|d0, d7
00437A|ble.b|$43aa
00437C|move.w|d7, -(a7)
00437E|move.l|$4(a5), -(a7)
004382|move.b|$17(a5), d0
004386|ext.w|d0
004388|move.w|d0, -(a7)
00438A|jsr|$4dfe.l
004390|addq.w|#$8, a7
004392|move.w|d0, d1
004394|move.w|d7, d0
004396|cmp.w|d1, d0
004398|beq.b|$43aa
00439A|move.w|$5b7e.l, d0
0043A0|ext.l|d0
0043A2|cmpi.l|#$20, d0
0043A8|bne.b|$43d6
0043AA|tst.w|d7
0043AC|blt.b|$43d2
0043AE|move.l|$8(a5), d0
0043B2|move.l|d0, -(a7)
0043B4|move.w|#$200, d0
0043B8|ext.l|d0
0043BA|add.l|d0, (a7)
0043BC|move.l|(a7)+, d0
0043BE|cmp.l|(a5), d0
0043C0|bne.b|$43ce
0043C2|move.l|$8(a5), d0
0043C6|move.l|d0, (a5)
0043C8|move.l|d0, $4(a5)
0043CC|bra.b|$43d2
0043CE|move.l|(a5), $4(a5)
0043D2|clr.w|d0
0043D4|bra.b|$43de
0043D6|ori.b|#$80, $16(a5)
0043DC|moveq|#$ff, d0
0043DE|movem.l|-$8(a6), d7/a5
0043E4|unlk|a6
0043E6|rts|
0043E8|link.w|a6, #$fffc
0043EC|movem.l|a5, (a7)
0043F0|movea.l|$8(a6), a5
0043F4|move.l|a5, -(a7)
0043F6|jsr|$4350.l
0043FC|addq.w|#$4, a7
0043FE|tst.w|d0
004400|beq.b|$4408
004402|moveq|#$ff, d0
004404|bra.w|$44a4
004408|cmpi.l|#$4616, $657c.l
004412|bne.b|$4422
004414|move.l|#$656a, -(a7)
00441A|jsr|$4350.l
004420|addq.w|#$4, a7
004422|clr.w|$5b7e.l
004428|move.l|$8(a5), d0
00442C|move.l|d0, -(a7)
00442E|move.w|#$200, d0
004432|ext.l|d0
004434|add.l|d0, (a7)
004436|move.l|(a7)+, d0
004438|sub.l|$4(a5), d0
00443C|move.w|d0, -(a7)
00443E|move.l|$4(a5), -(a7)
004442|move.b|$17(a5), d0
004446|ext.w|d0
004448|move.w|d0, -(a7)
00444A|jsr|$4a2c.l
004450|addq.w|#$8, a7
004452|neg.w|d0
004454|move.w|d0, $c(a5)
004458|cmpi.w|#$1, d0
00445C|bne.b|$447a
00445E|move.w|$5b7e.l, d0
004464|ext.l|d0
004466|cmpi.l|#$20, d0
00446C|beq.b|$4474
00446E|ori.b|#$80, $16(a5)
004474|clr.w|$c(a5)
004478|bra.b|$4402
00447A|tst.w|$c(a5)
00447E|bne.b|$448a
004480|ori.b|#$40, $16(a5)
004486|bra.w|$4402
00448A|move.w|$c(a5), d0
00448E|addq.w|#$1, $c(a5)
004492|movea.l|$4(a5), a0
004496|suba.w|d0, a0
004498|move.l|a0, $4(a5)
00449C|movea.l|(a5), a0
00449E|addq.l|#$1, (a5)
0044A0|clr.w|d0
0044A2|move.b|(a0), d0
0044A4|movem.l|-$4(a6), a5
0044AA|unlk|a6
0044AC|rts|
0044AE|link.w|a6, #$fffa
0044B2|movem.l|a5, (a7)
0044B6|movea.l|$8(a6), a5
0044BA|cmpi.l|#$4616, $657c.l
0044C4|bne.b|$44d4
0044C6|move.l|#$656a, -(a7)
0044CC|jsr|$4350.l
0044D2|addq.w|#$4, a7
0044D4|clr.w|$c(a5)
0044D8|clr.w|$5b7e.l
0044DE|moveq|#$1, d0
0044E0|move.w|d0, -(a7)
0044E2|pea.l|-$2(a6)
0044E6|move.b|$17(a5), d0
0044EA|ext.w|d0
0044EC|move.w|d0, -(a7)
0044EE|jsr|$4a2c.l
0044F4|addq.w|#$8, a7
0044F6|cmpi.w|#$ffff, d0
0044FA|beq.b|$4508
0044FC|tst.w|d0
0044FE|beq.b|$4520
004500|clr.w|d0
004502|move.b|-$2(a6), d0
004506|bra.b|$4528
004508|move.w|$5b7e.l, d0
00450E|ext.l|d0
004510|cmpi.l|#$20, d0
004516|beq.b|$4526
004518|ori.b|#$80, $16(a5)
00451E|bra.b|$4526
004520|ori.b|#$40, $16(a5)
004526|moveq|#$ff, d0
004528|movem.l|-$6(a6), a5
00452E|unlk|a6
004530|rts|
004532|link.w|a6, #$fffc
004536|movem.l|a5, (a7)
00453A|movea.l|$8(a6), a5
00453E|clr.w|$c(a5)
004542|moveq|#$ff, d0
004544|movem.l|-$4(a6), a5
00454A|unlk|a6
00454C|rts|
00454E|link.w|a6, #$fffc
004552|movem.l|a5, (a7)
004556|movea.l|$a(a6), a5
00455A|move.l|a5, -(a7)
00455C|jsr|$4678.l
004562|addq.w|#$4, a7
004564|tst.w|d0
004566|beq.b|$456c
004568|moveq|#$ff, d0
00456A|bra.b|$4590
00456C|move.l|$8(a5), d0
004570|move.l|d0, -(a7)
004572|move.w|#$200, d0
004576|ext.l|d0
004578|add.l|d0, (a7)
00457A|move.l|(a7)+, d0
00457C|sub.l|$4(a5), d0
004580|subq.w|#$1, d0
004582|move.w|d0, $c(a5)
004586|movea.l|(a5), a0
004588|addq.l|#$1, (a5)
00458A|move.w|$8(a6), d0
00458E|move.b|d0, (a0)
004590|movem.l|-$4(a6), a5
004596|unlk|a6
004598|rts|
00459A|link.w|a6, #$fff6
00459E|movem.l|d7/a5, (a7)
0045A2|move.w|$8(a6), d7
0045A6|movea.l|$a(a6), a5
0045AA|move.b|d7, -$2(a6)
0045AE|clr.w|$c(a5)
0045B2|clr.w|$5b7e.l
0045B8|move.b|$16(a5), d0
0045BC|ext.w|d0
0045BE|andi.w|#$80, d0
0045C2|bne.b|$460a
0045C4|move.l|a5, -(a7)
0045C6|jsr|$4678.l
0045CC|addq.w|#$4, a7
0045CE|tst.w|d0
0045D0|bne.b|$460a
0045D2|moveq|#$1, d0
0045D4|move.w|d0, -(a7)
0045D6|pea.l|-$2(a6)
0045DA|move.b|$17(a5), d0
0045DE|ext.w|d0
0045E0|move.w|d0, -(a7)
0045E2|jsr|$4dfe.l
0045E8|addq.w|#$8, a7
0045EA|cmpi.w|#$1, d0
0045EE|bne.b|$45f4
0045F0|move.w|d7, d0
0045F2|bra.b|$460c
0045F4|move.w|$5b7e.l, d0
0045FA|ext.l|d0
0045FC|cmpi.l|#$20, d0
004602|beq.b|$460a
004604|ori.b|#$80, $16(a5)
00460A|moveq|#$ff, d0
00460C|movem.l|-$a(a6), d7/a5
004612|unlk|a6
004614|rts|
004616|link.w|a6, #$fffc
00461A|movem.l|a5, (a7)
00461E|movea.l|$a(a6), a5
004622|clr.w|$c(a5)
004626|move.l|$8(a5), d0
00462A|move.l|d0, -(a7)
00462C|move.w|#$200, d0
004630|ext.l|d0
004632|add.l|d0, (a7)
004634|move.l|(a7)+, d0
004636|cmp.l|(a5), d0
004638|bne.b|$4648
00463A|move.l|a5, -(a7)
00463C|jsr|$4350.l
004642|addq.w|#$4, a7
004644|tst.w|d0
004646|bne.b|$4666
004648|movea.l|(a5), a0
00464A|addq.l|#$1, (a5)
00464C|move.w|$8(a6), d0
004650|move.b|d0, (a0)
004652|cmpi.w|#$a, d0
004656|bne.b|$466a
004658|move.l|a5, -(a7)
00465A|jsr|$4350.l
004660|addq.w|#$4, a7
004662|tst.w|d0
004664|beq.b|$466a
004666|moveq|#$ff, d0
004668|bra.b|$466e
00466A|move.w|$8(a6), d0
00466E|movem.l|-$4(a6), a5
004674|unlk|a6
004676|rts|
004678|link.w|a6, #$fffc
00467C|movem.l|a5, (a7)
004680|movea.l|$8(a6), a5
004684|move.b|$16(a5), d0
004688|ext.w|d0
00468A|andi.w|#$4, d0
00468E|beq.b|$469a
004690|move.l|a5, -(a7)
004692|movea.l|$e(a5), a0
004696|jsr|(a0)
004698|addq.w|#$4, a7
00469A|move.l|$4(a5), d0
00469E|cmp.l|(a5), d0
0046A0|bhi.b|$46ae
0046A2|move.l|a5, -(a7)
0046A4|jsr|$4350.l
0046AA|addq.w|#$4, a7
0046AC|bra.b|$46e2
0046AE|moveq|#$1, d0
0046B0|move.w|d0, -(a7)
0046B2|move.l|(a5), d0
0046B4|sub.l|$4(a5), d0
0046B8|ext.l|d0
0046BA|move.l|d0, -(a7)
0046BC|move.b|$17(a5), d0
0046C0|ext.w|d0
0046C2|move.w|d0, -(a7)
0046C4|jsr|$4974.l
0046CA|addq.w|#$8, a7
0046CC|cmpi.l|#$ffffffff, d0
0046D2|bne.b|$46d8
0046D4|moveq|#$ff, d0
0046D6|bra.b|$46e2
0046D8|move.l|(a5), $4(a5)
0046DC|clr.w|$c(a5)
0046E0|clr.w|d0
0046E2|movem.l|-$4(a6), a5
0046E8|unlk|a6
0046EA|rts|
0046EC|link.w|a6, #$0
0046F0|jsr|$42b8.l
0046F6|move.w|$8(a6), -(a7)
0046FA|jsr|$4742.l
004700|addq.w|#$2, a7
004702|unlk|a6
004704|rts|
004706|link.w|a6, #$0
00470A|move.l|#$659e, -(a7)
004710|move.l|#$6584, -(a7)
004716|jsr|$367a.l
00471C|addq.w|#$8, a7
00471E|move.l|#$65c1, -(a7)
004724|move.l|#$6584, -(a7)
00472A|jsr|$367a.l
004730|addq.w|#$8, a7
004732|moveq|#$1, d0
004734|move.w|d0, -(a7)
004736|jsr|$46ec.l
00473C|addq.w|#$2, a7
00473E|unlk|a6
004740|rts|
004742|link.w|a6, #$0
004746|move.w|$8(a6), -(a7)
00474A|moveq|#$4c, d0
00474C|move.w|d0, -(a7)
00474E|jsr|$50ac.l
004754|addq.w|#$4, a7
004756|unlk|a6
004758|rts|
00475A|link.w|a6, #$ffe0
00475E|pea.l|-$1e(a6)
004762|move.l|$8(a6), -(a7)
004766|jsr|$4c42.l
00476C|addq.w|#$8, a7
00476E|move.w|d0, -$20(a6)
004772|blt.b|$478e
004774|move.w|$c(a6), d0
004778|andi.w|#$2, d0
00477C|beq.b|$478e
00477E|move.w|-$1a(a6), d0
004782|andi.w|#$1, d0
004786|beq.b|$478e
004788|moveq|#$dc, d0
00478A|move.w|d0, -$20(a6)
00478E|move.w|-$20(a6), d0
004792|ext.l|d0
004794|move.l|d0, -(a7)
004796|jsr|$4f2a.l
00479C|addq.w|#$4, a7
00479E|unlk|a6
0047A0|rts|
0047A2|move.l|$4(a7), d0
0047A6|swap|d0
0047A8|ror.w|#$8, d0
0047AA|swap|d0
0047AC|rol.w|#$8, d0
0047AE|rts|
0047B0|move.w|$4(a7), d0
0047B4|ror.w|#$8, d0
0047B6|rts|
0047B8|link.w|a6, #$0
0047BC|clr.w|d0
0047BE|unlk|a6
0047C0|rts|
0047C2|link.w|a6, #$0
0047C6|cmpi.w|#$5, $8(a6)
0047CC|bgt.b|$47e0
0047CE|move.w|$8(a6), -(a7)
0047D2|jsr|$4e2e.l
0047D8|addq.w|#$2, a7
0047DA|cmpi.w|#$43, d0
0047DE|beq.b|$480c
0047E0|moveq|#$3f, d0
0047E2|move.w|d0, -(a7)
0047E4|move.w|$8(a6), -(a7)
0047E8|jsr|$4e88.l
0047EE|addq.w|#$4, a7
0047F0|move.w|$8(a6), -(a7)
0047F4|moveq|#$3e, d0
0047F6|move.w|d0, -(a7)
0047F8|jsr|$50ac.l
0047FE|addq.w|#$4, a7
004800|move.l|d0, -(a7)
004802|jsr|$4f2a.l
004808|addq.w|#$4, a7
00480A|bra.b|$480e
00480C|clr.w|d0
00480E|unlk|a6
004810|rts|
004812|link.w|a6, #$ffde
004816|movem.l|d7, (a7)
00481A|clr.w|-(a7)
00481C|move.l|$8(a6), -(a7)
004820|moveq|#$3c, d0
004822|move.w|d0, -(a7)
004824|jsr|$50ac.l
00482A|addq.w|#$8, a7
00482C|move.w|d0, d7
00482E|bge.b|$4874
004830|cmpi.w|#$fffd, d7
004834|blt.b|$484a
004836|cmpi.w|#$ffff, d7
00483A|bgt.b|$484a
00483C|move.w|d7, -(a7)
00483E|jsr|$4ebe.l
004844|addq.w|#$2, a7
004846|move.w|d0, d7
004848|bra.b|$4882
00484A|pea.l|-$1e(a6)
00484E|move.l|$8(a6), -(a7)
004852|jsr|$4c42.l
004858|addq.w|#$8, a7
00485A|tst.w|d0
00485C|blt.b|$4882
00485E|clr.w|-(a7)
004860|move.l|$8(a6), -(a7)
004864|moveq|#$3c, d0
004866|move.w|d0, -(a7)
004868|jsr|$50ac.l
00486E|addq.w|#$8, a7
004870|move.w|d0, d7
004872|blt.b|$4882
004874|moveq|#$46, d0
004876|move.w|d0, -(a7)
004878|move.w|d7, -(a7)
00487A|jsr|$4e88.l
004880|addq.w|#$4, a7
004882|move.w|d7, d0
004884|ext.l|d0
004886|move.l|d0, -(a7)
004888|jsr|$4f2a.l
00488E|addq.w|#$4, a7
004890|movem.l|-$22(a6), d7
004896|unlk|a6
004898|rts|
00489A|link.w|a6, #$fffc
00489E|movem.l|d7, (a7)
0048A2|move.w|$8(a6), -(a7)
0048A6|moveq|#$45, d0
0048A8|move.w|d0, -(a7)
0048AA|jsr|$50ac.l
0048B0|addq.w|#$4, a7
0048B2|move.w|d0, d7
0048B4|bge.b|$48c6
0048B6|move.w|d7, d0
0048B8|ext.l|d0
0048BA|move.l|d0, -(a7)
0048BC|jsr|$4f2a.l
0048C2|addq.w|#$4, a7
0048C4|bra.b|$48e8
0048C6|move.w|$8(a6), -(a7)
0048CA|jsr|$4e2e.l
0048D0|addq.w|#$2, a7
0048D2|move.w|d0, $8(a6)
0048D6|blt.b|$48e6
0048D8|move.w|$8(a6), -(a7)
0048DC|move.w|d7, -(a7)
0048DE|jsr|$4e88.l
0048E4|addq.w|#$4, a7
0048E6|move.w|d7, d0
0048E8|movem.l|-$4(a6), d7
0048EE|unlk|a6
0048F0|rts|
0048F2|link.w|a6, #$fffc
0048F6|movem.l|d7, (a7)
0048FA|move.w|$8(a6), -(a7)
0048FE|move.w|$a(a6), -(a7)
004902|moveq|#$46, d1
004904|move.w|d1, -(a7)
004906|jsr|$50ac.l
00490C|addq.w|#$6, a7
00490E|move.w|d0, d7
004910|tst.w|d0
004912|bne.b|$493c
004914|move.w|$8(a6), -(a7)
004918|jsr|$4e2e.l
00491E|addq.w|#$2, a7
004920|move.w|d0, $8(a6)
004924|blt.b|$493c
004926|move.w|$8(a6), -(a7)
00492A|move.w|$a(a6), -(a7)
00492E|jsr|$4e88.l
004934|addq.w|#$4, a7
004936|move.w|$a(a6), d0
00493A|bra.b|$494a
00493C|move.w|d7, d0
00493E|ext.l|d0
004940|move.l|d0, -(a7)
004942|jsr|$4f2a.l
004948|addq.w|#$4, a7
00494A|movem.l|-$4(a6), d7
004950|unlk|a6
004952|rts|
004954|link.w|a6, #$0
004958|move.w|$8(a6), -(a7)
00495C|jsr|$4e2e.l
004962|addq.w|#$2, a7
004964|cmpi.w|#$43, d0
004968|bne.b|$496e
00496A|moveq|#$1, d0
00496C|bra.b|$4970
00496E|clr.w|d0
004970|unlk|a6
004972|rts|
004974|link.w|a6, #$0
004978|move.w|$e(a6), -(a7)
00497C|move.w|$8(a6), -(a7)
004980|move.l|$a(a6), -(a7)
004984|moveq|#$42, d0
004986|move.w|d0, -(a7)
004988|jsr|$50ac.l
00498E|lea.l|$a(a7), a7
004992|move.l|d0, -(a7)
004994|jsr|$4f2a.l
00499A|addq.w|#$4, a7
00499C|unlk|a6
00499E|rts|
0049A0|link.w|a6, #$ffde
0049A4|movem.l|d7, (a7)
0049A8|move.w|$c(a6), -(a7)
0049AC|move.l|$8(a6), -(a7)
0049B0|moveq|#$3d, d0
0049B2|move.w|d0, -(a7)
0049B4|jsr|$50ac.l
0049BA|addq.w|#$8, a7
0049BC|move.w|d0, d7
0049BE|bge.b|$4a06
0049C0|cmpi.w|#$fffd, d7
0049C4|blt.b|$49da
0049C6|cmpi.w|#$ffff, d7
0049CA|bgt.b|$49da
0049CC|move.w|d7, -(a7)
0049CE|jsr|$4ebe.l
0049D4|addq.w|#$2, a7
0049D6|move.w|d0, d7
0049D8|bra.b|$4a14
0049DA|pea.l|-$1e(a6)
0049DE|move.l|$8(a6), -(a7)
0049E2|jsr|$4c42.l
0049E8|addq.w|#$8, a7
0049EA|tst.w|d0
0049EC|blt.b|$4a14
0049EE|move.w|$c(a6), -(a7)
0049F2|move.l|$8(a6), -(a7)
0049F6|moveq|#$3d, d0
0049F8|move.w|d0, -(a7)
0049FA|jsr|$50ac.l
004A00|addq.w|#$8, a7
004A02|move.w|d0, d7
004A04|blt.b|$4a14
004A06|moveq|#$46, d0
004A08|move.w|d0, -(a7)
004A0A|move.w|d7, -(a7)
004A0C|jsr|$4e88.l
004A12|addq.w|#$4, a7
004A14|move.w|d7, d0
004A16|ext.l|d0
004A18|move.l|d0, -(a7)
004A1A|jsr|$4f2a.l
004A20|addq.w|#$4, a7
004A22|movem.l|-$22(a6), d7
004A28|unlk|a6
004A2A|rts|
004A2C|link.w|a6, #$fff0
004A30|movem.l|d5-d7/a5, (a7)
004A34|move.w|$8(a6), -(a7)
004A38|jsr|$4e2e.l
004A3E|addq.w|#$2, a7
004A40|cmpi.w|#$43, d0
004A44|bne.w|$4b1a
004A48|clr.w|d6
004A4A|move.b|$69cb.l, d0
004A50|ext.w|d0
004A52|move.w|d0, d7
004A54|move.b|$69ca.l, d0
004A5A|ext.w|d0
004A5C|ext.l|d0
004A5E|addi.l|#$69ca, d0
004A64|movea.l|d0, a5
004A66|subq.w|#$1, $e(a6)
004A6A|blt.w|$4b02
004A6E|subq.w|#$1, d7
004A70|bge.b|$4ade
004A72|moveq|#$51, d0
004A74|move.b|d0, $69ca.l
004A7A|clr.b|$69cb.l
004A80|move.l|#$69ca, -(a7)
004A86|moveq|#$a, d0
004A88|move.w|d0, -(a7)
004A8A|jsr|$50ac.l
004A90|addq.w|#$6, a7
004A92|move.w|d0, d7
004A94|bge.b|$4a9e
004A96|move.w|d7, d0
004A98|ext.l|d0
004A9A|bra.w|$4b38
004A9E|moveq|#$a, d0
004AA0|move.w|d0, -(a7)
004AA2|moveq|#$2, d0
004AA4|move.w|d0, -(a7)
004AA6|moveq|#$3, d0
004AA8|move.w|d0, -(a7)
004AAA|jsr|$50bc.l
004AB0|addq.w|#$6, a7
004AB2|moveq|#$2, d0
004AB4|move.b|d0, $69ca.l
004ABA|move.b|$69cb.l, d0
004AC0|ext.w|d0
004AC2|move.w|d0, d7
004AC4|move.b|$69ca.l, d0
004ACA|ext.w|d0
004ACC|ext.l|d0
004ACE|addi.l|#$69ca, d0
004AD4|movea.l|d0, a5
004AD6|movea.w|d7, a0
004AD8|adda.l|a5, a0
004ADA|moveq|#$a, d0
004ADC|move.b|d0, (a0)
004ADE|move.b|(a5)+, d0
004AE0|ext.w|d0
004AE2|move.w|d0, d5
004AE4|cmpi.w|#$1a, d5
004AE8|bne.b|$4aee
004AEA|clr.w|d7
004AEC|bra.b|$4b02
004AEE|movea.l|$a(a6), a0
004AF2|addq.l|#$1, $a(a6)
004AF6|move.b|d5, (a0)
004AF8|addq.w|#$1, d6
004AFA|cmpi.w|#$a, d5
004AFE|bne.w|$4a66
004B02|move.l|a5, d0
004B04|subi.l|#$69ca, d0
004B0A|move.b|d0, $69ca.l
004B10|move.b|d7, $69cb.l
004B16|move.w|d6, d0
004B18|bra.b|$4b42
004B1A|move.l|$a(a6), -(a7)
004B1E|move.w|$e(a6), d0
004B22|ext.l|d0
004B24|move.l|d0, -(a7)
004B26|move.w|$8(a6), -(a7)
004B2A|moveq|#$3f, d0
004B2C|move.w|d0, -(a7)
004B2E|jsr|$50ac.l
004B34|lea.l|$c(a7), a7
004B38|move.l|d0, -(a7)
004B3A|jsr|$4f2a.l
004B40|addq.w|#$4, a7
004B42|movem.l|-$10(a6), d5-d7/a5
004B48|unlk|a6
004B4A|rts|
004B4C|link.w|a6, #$fff8
004B50|movem.l|d6-d7, (a7)
004B54|move.l|$8(a6), d7
004B58|tst.l|d7
004B5A|bge.b|$4b64
004B5C|move.l|#$ffffffff, d0
004B62|bra.b|$4b98
004B64|tst.l|d7
004B66|bne.b|$4b70
004B68|move.l|$ffffff04.l, d0
004B6E|bra.b|$4b98
004B70|addq.l|#$1, d7
004B72|move.l|d7, d0
004B74|andi.w|#$fffe, d0
004B78|move.l|d0, d7
004B7A|move.l|d7, -(a7)
004B7C|moveq|#$48, d0
004B7E|move.w|d0, -(a7)
004B80|jsr|$50ac.l
004B86|addq.w|#$6, a7
004B88|move.l|d0, d6
004B8A|beq.b|$4b5c
004B8C|move.l|d7, d0
004B8E|add.l|d6, d0
004B90|move.l|d0, $ffffff04.l
004B96|move.l|d6, d0
004B98|movem.l|-$8(a6), d6-d7
004B9E|unlk|a6
004BA0|rts|
004BA2|link.w|a6, #$0
004BA6|move.w|$8(a6), d0
004BAA|ext.l|d0
004BAC|move.l|d0, -(a7)
004BAE|jsr|$4b4c.l
004BB4|addq.w|#$4, a7
004BB6|unlk|a6
004BB8|rts|
004BBA|link.w|a6, #$fff8
004BBE|movem.l|d7/a5, (a7)
004BC2|movea.l|$8(a6), a5
004BC6|move.b|(a5)+, d0
004BC8|ext.w|d0
004BCA|ext.l|d0
004BCC|move.l|d0, d7
004BCE|cmpi.b|#$3a, (a5)
004BD2|beq.b|$4bd8
004BD4|clr.w|d0
004BD6|bra.b|$4c38
004BD8|subi.l|#$61, d7
004BDE|move.l|d7, d0
004BE0|cmpi.l|#$18, d0
004BE6|bcs.b|$4bf8
004BE8|addi.l|#$20, d7
004BEE|move.l|d7, d0
004BF0|cmpi.l|#$18, d0
004BF6|bcc.b|$4bd4
004BF8|move.w|d7, d0
004BFA|move.w|d0, $6a22.l
004C00|move.w|d7, d0
004C02|moveq|#$1, d1
004C04|lsl.l|d0, d1
004C06|move.l|d1, d7
004C08|tst.l|$6a1e.l
004C0E|bne.b|$4c30
004C10|moveq|#$19, d0
004C12|move.w|d0, -(a7)
004C14|jsr|$50ac.l
004C1A|addq.w|#$2, a7
004C1C|move.w|d0, -(a7)
004C1E|moveq|#$e, d0
004C20|move.w|d0, -(a7)
004C22|jsr|$50ac.l
004C28|addq.w|#$4, a7
004C2A|move.l|d0, $6a1e.l
004C30|move.l|d7, d0
004C32|and.l|$6a1e.l, d0
004C38|movem.l|-$8(a6), d7/a5
004C3E|unlk|a6
004C40|rts|
004C42|link.w|a6, #$fff4
004C46|movem.l|d6-d7/a5, (a7)
004C4A|movea.l|$c(a6), a5
004C4E|movea.l|#$6a24, a1
004C54|movea.l|a5, a0
004C56|move.w|#$1e, d0
004C5A|bra.b|$4c62
004C5C|move.b|(a1), (a0)
004C5E|addq.w|#$1, a0
004C60|addq.w|#$1, a1
004C62|dbra|d0, $4c5c
004C66|move.l|#$6a42, -(a7)
004C6C|moveq|#$1a, d0
004C6E|move.w|d0, -(a7)
004C70|jsr|$50ac.l
004C76|addq.w|#$6, a7
004C78|clr.w|d6
004C7A|moveq|#$7f, d0
004C7C|move.w|d0, -(a7)
004C7E|move.l|$8(a6), -(a7)
004C82|moveq|#$4e, d0
004C84|move.w|d0, -(a7)
004C86|jsr|$50ac.l
004C8C|addq.w|#$8, a7
004C8E|move.w|d0, d7
004C90|bge.w|$4d6c
004C94|tst.w|d6
004C96|bne.b|$4cfe
004C98|move.l|$8(a6), -(a7)
004C9C|jsr|$4bba.l
004CA2|addq.w|#$4, a7
004CA4|tst.w|d0
004CA6|bne.b|$4cbc
004CA8|moveq|#$19, d0
004CAA|move.w|d0, -(a7)
004CAC|jsr|$50ac.l
004CB2|addq.w|#$2, a7
004CB4|move.w|d0, $6a22.l
004CBA|blt.b|$4cfe
004CBC|move.w|$6a22.l, -(a7)
004CC2|moveq|#$9, d0
004CC4|move.w|d0, -(a7)
004CC6|jsr|$50bc.l
004CCC|addq.w|#$4, a7
004CCE|tst.l|d0
004CD0|ble.b|$4cfe
004CD2|move.w|$6a22.l, d0
004CD8|addi.w|#$61, d0
004CDC|move.b|d0, $65e6.l
004CE2|move.w|#$ff, -(a7)
004CE6|move.l|#$65e6, -(a7)
004CEC|moveq|#$4e, d0
004CEE|move.w|d0, -(a7)
004CF0|jsr|$50ac.l
004CF6|addq.w|#$8, a7
004CF8|addq.w|#$1, d6
004CFA|bra.w|$4c7a
004CFE|move.l|$8(a6), -(a7)
004D02|jsr|$4bba.l
004D08|addq.w|#$4, a7
004D0A|tst.w|d0
004D0C|beq.b|$4d1e
004D0E|movea.l|$8(a6), a0
004D12|cmpi.b|#$5c, $2(a0)
004D18|bne.b|$4d1e
004D1A|addq.l|#$2, $8(a6)
004D1E|movea.l|$8(a6), a0
004D22|cmpi.b|#$5c, (a0)
004D26|beq.b|$4d32
004D28|movea.l|$8(a6), a0
004D2C|cmpi.b|#$2e, (a0)
004D30|bne.b|$4d5c
004D32|movea.l|$8(a6), a0
004D36|tst.b|$1(a0)
004D3A|beq.b|$4d52
004D3C|movea.l|$8(a6), a0
004D40|cmpi.b|#$2e, $1(a0)
004D46|bne.b|$4d5c
004D48|movea.l|$8(a6), a0
004D4C|tst.b|$2(a0)
004D50|bne.b|$4d5c
004D52|moveq|#$10, d0
004D54|move.w|d0, $4(a5)
004D58|clr.w|d0
004D5A|bra.b|$4dd2
004D5C|move.w|d7, d0
004D5E|ext.l|d0
004D60|move.l|d0, -(a7)
004D62|jsr|$4f2a.l
004D68|addq.w|#$4, a7
004D6A|bra.b|$4dd2
004D6C|move.b|$6a57.l, d0
004D72|ext.w|d0
004D74|move.w|d0, $4(a5)
004D78|move.l|$6a5c.l, $e(a5)
004D80|move.l|$6a58.l, -(a7)
004D86|jsr|$4f4c.l
004D8C|addq.w|#$4, a7
004D8E|move.l|d0, $1a(a5)
004D92|move.l|d0, $16(a5)
004D96|move.l|d0, $12(a5)
004D9A|move.b|$6a56.l, d1
004DA0|ext.w|d1
004DA2|andi.w|#$ff, d1
004DA6|move.b|$6a55.l, d0
004DAC|ext.w|d0
004DAE|lsl.w|#$8, d0
004DB0|add.w|d1, d0
004DB2|move.w|d0, (a5)
004DB4|move.b|$6a52.l, d1
004DBA|ext.w|d1
004DBC|andi.w|#$ff, d1
004DC0|move.b|$6a51.l, d0
004DC6|ext.w|d0
004DC8|lsl.w|#$8, d0
004DCA|add.w|d1, d0
004DCC|move.w|d0, $2(a5)
004DD0|move.w|d7, d0
004DD2|movem.l|-$c(a6), d6-d7/a5
004DD8|unlk|a6
004DDA|rts|
004DDC|link.w|a6, #$0
004DE0|move.l|$8(a6), -(a7)
004DE4|moveq|#$41, d0
004DE6|move.w|d0, -(a7)
004DE8|jsr|$50ac.l
004DEE|addq.w|#$6, a7
004DF0|move.l|d0, -(a7)
004DF2|jsr|$4f2a.l
004DF8|addq.w|#$4, a7
004DFA|unlk|a6
004DFC|rts|
004DFE|link.w|a6, #$0
004E02|move.l|$a(a6), -(a7)
004E06|move.w|$e(a6), d0
004E0A|ext.l|d0
004E0C|move.l|d0, -(a7)
004E0E|move.w|$8(a6), -(a7)
004E12|moveq|#$40, d0
004E14|move.w|d0, -(a7)
004E16|jsr|$50ac.l
004E1C|lea.l|$c(a7), a7
004E20|move.l|d0, -(a7)
004E22|jsr|$4f2a.l
004E28|addq.w|#$4, a7
004E2A|unlk|a6
004E2C|rts|
004E2E|link.w|a6, #$fff8
004E32|movem.l|d7/a5, (a7)
004E36|move.w|$8(a6), d7
004E3A|move.w|d7, d0
004E3C|addq.w|#$3, d0
004E3E|cmpi.w|#$2, d0
004E42|bhi.b|$4e60
004E44|lsl.w|#$2, d0
004E46|movea.w|d0, a0
004E48|adda.l|#$5b66, a0
004E4E|movea.l|(a0), a0
004E50|jmp|(a0)
004E52|bra.b|$4e7e
004E54|moveq|#$50, d0
004E56|bra.b|$4e7e
004E58|moveq|#$41, d0
004E5A|bra.b|$4e7e
004E5C|moveq|#$43, d0
004E5E|bra.b|$4e7e
004E60|tst.w|d7
004E62|blt.b|$4e72
004E64|movea.l|$65ee.l, a5
004E6A|subq.w|#$1, d7
004E6C|blt.b|$4e76
004E6E|tst.b|(a5)+
004E70|bne.b|$4e6a
004E72|moveq|#$ff, d0
004E74|bra.b|$4e7e
004E76|tst.b|(a5)
004E78|beq.b|$4e72
004E7A|move.b|(a5), d0
004E7C|ext.w|d0
004E7E|movem.l|-$8(a6), d7/a5
004E84|unlk|a6
004E86|rts|
004E88|link.w|a6, #$fff8
004E8C|movem.l|d7/a5, (a7)
004E90|move.w|$8(a6), d7
004E94|tst.w|d7
004E96|blt.b|$4ea6
004E98|movea.l|$65ee.l, a5
004E9E|subq.w|#$1, d7
004EA0|blt.b|$4eaa
004EA2|tst.b|(a5)+
004EA4|bne.b|$4e9e
004EA6|moveq|#$ff, d0
004EA8|bra.b|$4eb4
004EAA|tst.b|(a5)
004EAC|beq.b|$4ea6
004EAE|move.w|$a(a6), d0
004EB2|move.b|d0, (a5)
004EB4|movem.l|-$8(a6), d7/a5
004EBA|unlk|a6
004EBC|rts|
004EBE|link.w|a6, #$fff8
004EC2|movem.l|d7/a5, (a7)
004EC6|move.w|$8(a6), d7
004ECA|move.w|d7, d0
004ECC|addq.w|#$3, d0
004ECE|cmpi.w|#$2, d0
004ED2|bhi.b|$4f1e
004ED4|lsl.w|#$2, d0
004ED6|movea.w|d0, a0
004ED8|adda.l|#$5b72, a0
004EDE|movea.l|(a0), a0
004EE0|jmp|(a0)
004EE2|movea.l|$65ee.l, a5
004EE8|move.b|(a5), d1
004EEA|ext.w|d1
004EEC|move.w|d7, d0
004EEE|cmp.w|d1, d0
004EF0|beq.b|$4efe
004EF2|tst.b|(a5)
004EF4|bne.b|$4efa
004EF6|moveq|#$dd, d0
004EF8|bra.b|$4f20
004EFA|addq.l|#$1, a5
004EFC|bra.b|$4ee8
004EFE|move.l|a5, d0
004F00|sub.l|$65ee.l, d0
004F06|move.w|d0, -(a7)
004F08|jsr|$489a.l
004F0E|addq.w|#$2, a7
004F10|bra.b|$4f20
004F12|moveq|#$43, d7
004F14|bra.b|$4ee2
004F16|moveq|#$41, d7
004F18|bra.b|$4ee2
004F1A|moveq|#$50, d7
004F1C|bra.b|$4ee2
004F1E|moveq|#$db, d0
004F20|movem.l|-$8(a6), d7/a5
004F26|unlk|a6
004F28|rts|
004F2A|link.w|a6, #$0
004F2E|tst.l|$8(a6)
004F32|bge.b|$4f44
004F34|move.l|$8(a6), d0
004F38|neg.l|d0
004F3A|move.w|d0, $5b7e.l
004F40|moveq|#$ff, d0
004F42|bra.b|$4f48
004F44|move.l|$8(a6), d0
004F48|unlk|a6
004F4A|rts|
004F4C|link.w|a6, #$fff0
004F50|movem.l|d3/d5-d7, (a7)
004F54|move.l|$8(a6), d0
004F58|andi.l|#$ffff, d0
004F5E|move.w|d0, d7
004F60|move.w|d7, d0
004F62|andi.w|#$fe00, d0
004F66|lsr.w|#$8, d0
004F68|lsr.w|#$1, d0
004F6A|addi.w|#$a, d0
004F6E|move.w|d0, d6
004F70|move.l|#$1e13380, -(a7)
004F76|clr.l|d0
004F78|move.w|d6, d0
004F7A|move.l|d0, -(a7)
004F7C|jsr|$5166.l
004F82|addq.w|#$8, a7
004F84|move.l|d0, d5
004F86|move.w|d7, d0
004F88|andi.w|#$1e0, d0
004F8C|lsr.w|#$5, d0
004F8E|addi.w|#$ffff, d0
004F92|swap|d0
004F94|clr.w|d0
004F96|swap|d0
004F98|lsl.l|#$2, d0
004F9A|movea.l|d0, a0
004F9C|adda.l|#$6610, a0
004FA2|move.l|(a0), d0
004FA4|add.l|d0, d5
004FA6|move.l|#$15180, -(a7)
004FAC|addq.w|#$1, d6
004FAE|move.w|d6, d1
004FB0|lsr.w|#$2, d1
004FB2|move.w|d7, d0
004FB4|andi.w|#$1f, d0
004FB8|add.w|d1, d0
004FBA|addi.w|#$ffff, d0
004FBE|swap|d0
004FC0|clr.w|d0
004FC2|swap|d0
004FC4|move.l|d0, -(a7)
004FC6|jsr|$5166.l
004FCC|addq.w|#$8, a7
004FCE|add.l|d0, d5
004FD0|addq.w|#$1, d6
004FD2|move.w|d6, d0
004FD4|andi.w|#$3, d0
004FD8|bne.b|$4fee
004FDA|move.w|d7, d0
004FDC|andi.w|#$1e0, d0
004FE0|lsr.w|#$5, d0
004FE2|cmpi.w|#$2, d0
004FE6|bls.b|$4fee
004FE8|addi.l|#$15180, d5
004FEE|move.l|$8(a6), d0
004FF2|asr.l|#$8, d0
004FF4|asr.l|#$8, d0
004FF6|andi.l|#$ffff, d0
004FFC|move.w|d0, d7
004FFE|move.w|d7, d0
005000|andi.w|#$1f, d0
005004|lsl.w|#$1, d0
005006|move.w|d7, d3
005008|andi.w|#$7e0, d3
00500C|lsr.w|#$5, d3
00500E|mulu.w|#$3c, d3
005012|add.w|d0, d3
005014|move.l|#$e10, -(a7)
00501A|move.w|d7, d0
00501C|andi.w|#$f800, d0
005020|lsr.w|#$8, d0
005022|lsr.w|#$3, d0
005024|swap|d0
005026|clr.w|d0
005028|swap|d0
00502A|move.l|d0, -(a7)
00502C|jsr|$5166.l
005032|addq.w|#$8, a7
005034|move.w|d3, -(a7)
005036|clr.w|-(a7)
005038|add.l|(a7)+, d0
00503A|add.l|d0, d5
00503C|move.l|d5, d0
00503E|movem.l|-$10(a6), d3/d5-d7
005044|unlk|a6
005046|rts|
005048|link.w|a6, #$fff8
00504C|movem.l|d7/a5, (a7)
005050|pea.l|$8(a6)
005054|jsr|$55d8.l
00505A|addq.w|#$4, a7
00505C|movea.l|d0, a5
00505E|move.w|(a5), d2
005060|asr.w|#$1, d2
005062|move.w|$2(a5), d1
005066|lsl.w|#$5, d1
005068|move.w|$4(a5), d0
00506C|lsl.w|#$8, d0
00506E|lsl.w|#$3, d0
005070|add.w|d1, d0
005072|add.w|d2, d0
005074|ext.l|d0
005076|move.l|d0, d7
005078|moveq|#$10, d0
00507A|move.l|d7, d1
00507C|lsl.l|d0, d1
00507E|move.l|d1, d7
005080|addq.w|#$1, $8(a5)
005084|move.w|$8(a5), d1
005088|lsl.w|#$5, d1
00508A|move.w|$a(a5), d0
00508E|subi.w|#$50, d0
005092|lsl.w|#$8, d0
005094|lsl.w|#$1, d0
005096|add.w|d1, d0
005098|add.w|$6(a5), d0
00509C|ext.l|d0
00509E|add.l|d0, d7
0050A0|move.l|d7, d0
0050A2|movem.l|-$8(a6), d7/a5
0050A8|unlk|a6
0050AA|rts|
0050AC|move.l|(a7)+, $6a6e.l
0050B2|trap|#$1
0050B4|movea.l|$6a6e.l, a0
0050BA|jmp|(a0)
0050BC|move.l|(a7)+, $6a72.l
0050C2|trap|#$d
0050C4|movea.l|$6a72.l, a0
0050CA|jmp|(a0)
0050CC|movea.l|$8(a7), a1
0050D0|bra.b|$50d6
0050D2|lea.l|$8(a7), a1
0050D6|movem.l|d2-d3, -(a7)
0050DA|move.l|$c(a7), d1
0050DE|bpl.b|$50e2
0050E0|neg.l|d1
0050E2|move.l|(a1), d2
0050E4|bpl.b|$50e8
0050E6|neg.l|d2
0050E8|lea.l|$50f2(pc), a0
0050EC|jmp|$5110.l
0050F2|tst.b|$c(a7)
0050F6|bpl.b|$5104
0050F8|tst.l|d1
0050FA|beq.b|$50fe
0050FC|addq.l|#$1, d0
0050FE|tst.b|(a1)
005100|bmi.b|$510a
005102|bra.b|$5108
005104|tst.b|(a1)
005106|bpl.b|$510a
005108|neg.l|d0
00510A|movem.l|(a7)+, d2-d3
00510E|rts|
005110|moveq|#$ff, d0
005112|tst.l|d2
005114|bne.b|$511c
005116|moveq|#$0, d0
005118|jmp|(a0)
00511A|lsr.l|#$1, d0
00511C|lsl.l|#$1, d2
00511E|bcc.b|$511a
005120|roxr.l|#$1, d2
005122|cmp.l|d2, d1
005124|bcs.b|$512e
005126|sub.l|d2, d1
005128|lsl.l|#$1, d0
00512A|bcc.b|$5120
00512C|bra.b|$5136
00512E|ori.b|#$10, ccr
005132|roxl.l|#$1, d0
005134|bcc.b|$5120
005136|not.l|d0
005138|jmp|(a0)
00513A|movea.l|$8(a7), a1
00513E|bra.b|$5144
005140|lea.l|$8(a7), a1
005144|movem.l|d2-d3, -(a7)
005148|move.l|$c(a7), d1
00514C|move.l|(a1), d2
00514E|lea.l|$5158(pc), a0
005152|jmp|$5110.l
005158|movem.l|(a7)+, d2-d3
00515C|rts|
00515E|movea.l|$8(a7), a0
005162|move.l|(a0), d1
005164|bra.b|$516a
005166|move.l|$8(a7), d1
00516A|movem.l|d2-d3, -(a7)
00516E|move.l|$c(a7), d2
005172|lea.l|$517c(pc), a0
005176|jmp|$5990.l
00517C|movem.l|(a7)+, d2-d3
005180|rts|
005182|movea.l|$8(a7), a1
005186|bra.b|$518c
005188|lea.l|$8(a7), a1
00518C|movem.l|d2-d3, -(a7)
005190|move.l|(a1), d2
005192|move.l|$c(a7), d1
005196|lea.l|$51a0(pc), a0
00519A|jmp|$5110.l
0051A0|move.l|d1, d0
0051A2|movem.l|(a7)+, d2-d3
0051A6|rts|
0051A8|link.w|a6, #$fff8
0051AC|movem.l|a4-a5, (a7)
0051B0|move.w|$670c.l, d0
0051B6|addq.w|#$1, $670c.l
0051BC|tst.w|d0
0051BE|bgt.w|$5278
0051C2|move.l|#$670e, -(a7)
0051C8|jsr|$3180.l
0051CE|addq.w|#$4, a7
0051D0|movea.l|d0, a5
0051D2|move.l|a5, d0
0051D4|beq.w|$5278
0051D8|clr.l|$6640.l
0051DE|movea.l|#$6644, a4
0051E4|tst.b|(a5)
0051E6|beq.b|$51fa
0051E8|cmpi.b|#$3a, (a5)
0051EC|beq.b|$51fa
0051EE|cmpa.l|#$6663, a4
0051F4|bcc.b|$51fa
0051F6|move.b|(a5)+, (a4)+
0051F8|bra.b|$51e4
0051FA|clr.b|(a4)+
0051FC|tst.b|(a5)
0051FE|beq.b|$5206
005200|cmpi.b|#$3a, (a5)+
005204|bne.b|$51fc
005206|moveq|#$3c, d0
005208|move.l|d0, -(a7)
00520A|move.l|a5, -(a7)
00520C|jsr|$59ae.l
005212|addq.w|#$4, a7
005214|ext.l|d0
005216|move.l|d0, -(a7)
005218|jsr|$592c.l
00521E|addq.w|#$8, a7
005220|move.l|d0, $6640.l
005226|tst.b|(a5)
005228|beq.b|$5230
00522A|cmpi.b|#$3a, (a5)+
00522E|bne.b|$5226
005230|movea.l|#$6664, a4
005236|tst.b|(a5)
005238|beq.b|$524c
00523A|cmpi.b|#$3a, (a5)
00523E|beq.b|$524c
005240|cmpa.l|#$6683, a4
005246|bcc.b|$524c
005248|move.b|(a5)+, (a4)+
00524A|bra.b|$5236
00524C|clr.b|(a4)+
00524E|tst.b|(a5)
005250|beq.b|$5258
005252|cmpi.b|#$3a, (a5)+
005256|bne.b|$524e
005258|tst.b|$6664.l
00525E|beq.b|$5278
005260|move.l|#$6684, -(a7)
005266|jsr|$5282.l
00526C|addq.w|#$4, a7
00526E|move.l|a5, -(a7)
005270|jsr|$5282.l
005276|addq.w|#$4, a7
005278|movem.l|-$8(a6), a4-a5
00527E|unlk|a6
005280|rts|
005282|link.w|a6, #$fffc
005286|movem.l|a5, (a7)
00528A|movea.l|$8(a6), a5
00528E|tst.b|(a5)
005290|beq.b|$52e4
005292|move.l|a5, -(a7)
005294|jsr|$59ae.l
00529A|addq.w|#$4, a7
00529C|move.b|d0, $66a0.l
0052A2|tst.b|(a5)
0052A4|beq.b|$52ac
0052A6|cmpi.b|#$2e, (a5)+
0052AA|bne.b|$52a2
0052AC|move.l|a5, -(a7)
0052AE|jsr|$59ae.l
0052B4|addq.w|#$4, a7
0052B6|subq.w|#$1, d0
0052B8|move.b|d0, $669f.l
0052BE|tst.b|(a5)
0052C0|beq.b|$52c8
0052C2|cmpi.b|#$2e, (a5)+
0052C6|bne.b|$52be
0052C8|move.l|a5, -(a7)
0052CA|jsr|$59ae.l
0052D0|addq.w|#$4, a7
0052D2|subq.w|#$1, d0
0052D4|move.b|d0, $669e.l
0052DA|tst.b|(a5)
0052DC|beq.b|$52e4
0052DE|cmpi.b|#$3a, (a5)+
0052E2|bne.b|$52da
0052E4|tst.b|(a5)
0052E6|beq.b|$533a
0052E8|move.l|a5, -(a7)
0052EA|jsr|$59ae.l
0052F0|addq.w|#$4, a7
0052F2|move.b|d0, $66a4.l
0052F8|tst.b|(a5)
0052FA|beq.b|$5302
0052FC|cmpi.b|#$2e, (a5)+
005300|bne.b|$52f8
005302|move.l|a5, -(a7)
005304|jsr|$59ae.l
00530A|addq.w|#$4, a7
00530C|subq.w|#$1, d0
00530E|move.b|d0, $66a3.l
005314|tst.b|(a5)
005316|beq.b|$531e
005318|cmpi.b|#$2e, (a5)+
00531C|bne.b|$5314
00531E|move.l|a5, -(a7)
005320|jsr|$59ae.l
005326|addq.w|#$4, a7
005328|subq.w|#$1, d0
00532A|move.b|d0, $66a2.l
005330|tst.b|(a5)
005332|beq.b|$533a
005334|cmpi.b|#$3a, (a5)+
005338|bne.b|$5330
00533A|tst.b|(a5)
00533C|beq.b|$5358
00533E|move.l|a5, -(a7)
005340|jsr|$59ae.l
005346|addq.w|#$4, a7
005348|move.b|d0, $66a6.l
00534E|tst.b|(a5)
005350|beq.b|$5358
005352|cmpi.b|#$3a, (a5)+
005356|bne.b|$534e
005358|tst.b|(a5)
00535A|beq.b|$5370
00535C|move.l|a5, -(a7)
00535E|jsr|$59ae.l
005364|addq.w|#$4, a7
005366|muls.w|#$3c, d0
00536A|move.w|d0, $670a.l
005370|movem.l|-$4(a6), a5
005376|unlk|a6
005378|rts|
00537A|link.w|a6, #$0
00537E|move.l|$8(a6), -(a7)
005382|jsr|$5398.l
005388|addq.w|#$4, a7
00538A|move.l|d0, -(a7)
00538C|jsr|$540a.l
005392|addq.w|#$4, a7
005394|unlk|a6
005396|rts|
005398|link.w|a6, #$fffc
00539C|jsr|$51a8.l
0053A2|movea.l|$8(a6), a0
0053A6|move.l|(a0), d0
0053A8|sub.l|$6640.l, d0
0053AE|move.l|d0, -$4(a6)
0053B2|pea.l|-$4(a6)
0053B6|jsr|$55d8.l
0053BC|addq.w|#$4, a7
0053BE|jsr|$57dc.l
0053C4|tst.w|d0
0053C6|beq.b|$53fa
0053C8|move.w|$670a.l, d1
0053CE|ext.l|d1
0053D0|movea.l|$8(a6), a0
0053D4|move.l|(a0), d0
0053D6|sub.l|$6640.l, d0
0053DC|add.l|d1, d0
0053DE|move.l|d0, -$4(a6)
0053E2|pea.l|-$4(a6)
0053E6|jsr|$55d8.l
0053EC|addq.w|#$4, a7
0053EE|move.w|$670a.l, $6a86.l
0053F8|bra.b|$5400
0053FA|clr.w|$6a86.l
005400|move.l|#$6a76, d0
005406|unlk|a6
005408|rts|
00540A|link.w|a6, #$fff4
00540E|movem.l|d7/a4-a5, (a7)
005412|movea.l|#$66a8, a5
005418|movea.l|$8(a6), a0
00541C|move.w|$c(a0), d0
005420|move.w|d0, d7
005422|cmpi.w|#$7, d0
005426|bcs.b|$542a
005428|clr.w|d7
00542A|move.w|d7, d0
00542C|mulu.w|#$3, d0
005430|swap|d0
005432|clr.w|d0
005434|swap|d0
005436|addi.l|#$66c2, d0
00543C|movea.l|d0, a4
00543E|move.b|(a4)+, (a5)+
005440|move.b|(a4)+, (a5)+
005442|move.b|(a4)+, (a5)+
005444|moveq|#$20, d0
005446|move.b|d0, (a5)+
005448|movea.l|$8(a6), a0
00544C|move.w|$8(a0), d0
005450|move.w|d0, d7
005452|cmpi.w|#$c, d0
005456|bcs.b|$545a
005458|clr.w|d7
00545A|move.w|d7, d0
00545C|mulu.w|#$3, d0
005460|swap|d0
005462|clr.w|d0
005464|swap|d0
005466|addi.l|#$66d8, d0
00546C|movea.l|d0, a4
00546E|move.b|(a4)+, (a5)+
005470|move.b|(a4)+, (a5)+
005472|move.b|(a4)+, (a5)+
005474|moveq|#$20, d0
005476|move.b|d0, (a5)+
005478|movea.l|$8(a6), a0
00547C|move.w|$6(a0), d0
005480|move.w|d0, d7
005482|cmpi.w|#$a, d0
005486|bcs.b|$549a
005488|move.w|d7, d0
00548A|andi.l|#$ffff, d0
005490|divu.w|#$a, d0
005494|addi.w|#$30, d0
005498|bra.b|$549c
00549A|moveq|#$20, d0
00549C|move.b|d0, (a5)+
00549E|move.w|d7, d0
0054A0|andi.l|#$ffff, d0
0054A6|divu.w|#$a, d0
0054AA|swap|d0
0054AC|addi.w|#$30, d0
0054B0|move.b|d0, (a5)+
0054B2|moveq|#$20, d0
0054B4|move.b|d0, (a5)+
0054B6|movea.l|$8(a6), a0
0054BA|move.w|$4(a0), d0
0054BE|move.w|d0, d7
0054C0|andi.l|#$ffff, d0
0054C6|divu.w|#$a, d0
0054CA|addi.w|#$30, d0
0054CE|move.b|d0, (a5)+
0054D0|move.w|d7, d0
0054D2|andi.l|#$ffff, d0
0054D8|divu.w|#$a, d0
0054DC|swap|d0
0054DE|addi.w|#$30, d0
0054E2|move.b|d0, (a5)+
0054E4|moveq|#$3a, d0
0054E6|move.b|d0, (a5)+
0054E8|movea.l|$8(a6), a0
0054EC|move.w|$2(a0), d0
0054F0|move.w|d0, d7
0054F2|andi.l|#$ffff, d0
0054F8|divu.w|#$a, d0
0054FC|addi.w|#$30, d0
005500|move.b|d0, (a5)+
005502|move.w|d7, d0
005504|andi.l|#$ffff, d0
00550A|divu.w|#$a, d0
00550E|swap|d0
005510|addi.w|#$30, d0
005514|move.b|d0, (a5)+
005516|moveq|#$3a, d0
005518|move.b|d0, (a5)+
00551A|movea.l|$8(a6), a0
00551E|move.w|(a0), d0
005520|move.w|d0, d7
005522|andi.l|#$ffff, d0
005528|divu.w|#$a, d0
00552C|addi.w|#$30, d0
005530|move.b|d0, (a5)+
005532|move.w|d7, d0
005534|andi.l|#$ffff, d0
00553A|divu.w|#$a, d0
00553E|swap|d0
005540|addi.w|#$30, d0
005544|move.b|d0, (a5)+
005546|moveq|#$20, d0
005548|move.b|d0, (a5)+
00554A|movea.l|$8(a6), a0
00554E|move.w|$a(a0), d0
005552|addi.w|#$76c, d0
005556|move.w|d0, d7
005558|move.w|d7, d0
00555A|andi.l|#$ffff, d0
005560|divu.w|#$3e8, d0
005564|addi.w|#$30, d0
005568|move.b|d0, (a5)+
00556A|move.w|d7, d0
00556C|andi.l|#$ffff, d0
005572|divu.w|#$3e8, d0
005576|swap|d0
005578|move.w|d0, d7
00557A|move.w|d7, d0
00557C|andi.l|#$ffff, d0
005582|divu.w|#$64, d0
005586|addi.w|#$30, d0
00558A|move.b|d0, (a5)+
00558C|move.w|d7, d0
00558E|andi.l|#$ffff, d0
005594|divu.w|#$64, d0
005598|swap|d0
00559A|move.w|d0, d7
00559C|move.w|d7, d0
00559E|andi.l|#$ffff, d0
0055A4|divu.w|#$a, d0
0055A8|addi.w|#$30, d0
0055AC|move.b|d0, (a5)+
0055AE|move.w|d7, d0
0055B0|andi.l|#$ffff, d0
0055B6|divu.w|#$a, d0
0055BA|swap|d0
0055BC|addi.w|#$30, d0
0055C0|move.b|d0, (a5)+
0055C2|moveq|#$a, d0
0055C4|move.b|d0, (a5)+
0055C6|clr.b|(a5)+
0055C8|move.l|#$66a8, d0
0055CE|movem.l|-$c(a6), d7/a4-a5
0055D4|unlk|a6
0055D6|rts|
0055D8|link.w|a6, #$ffec
0055DC|movem.l|a5, (a7)
0055E0|movea.l|$8(a6), a0
0055E4|move.l|(a0), d0
0055E6|move.l|d0, -$4(a6)
0055EA|bge.b|$55f0
0055EC|clr.l|-$4(a6)
0055F0|move.l|#$15180, -(a7)
0055F6|move.l|-$4(a6), -(a7)
0055FA|jsr|$50d2.l
005600|addq.w|#$8, a7
005602|move.w|d0, -$6(a6)
005606|move.l|#$15180, -(a7)
00560C|move.l|-$4(a6), -(a7)
005610|jsr|$5960.l
005616|addq.w|#$8, a7
005618|move.l|d0, -$a(a6)
00561C|move.l|#$e10, -(a7)
005622|move.l|-$a(a6), -(a7)
005626|jsr|$50d2.l
00562C|addq.w|#$8, a7
00562E|move.w|d0, $6a7a.l
005634|move.l|#$e10, -(a7)
00563A|move.l|-$a(a6), -(a7)
00563E|jsr|$5960.l
005644|addq.w|#$8, a7
005646|move.l|d0, -$a(a6)
00564A|moveq|#$3c, d0
00564C|move.l|d0, -(a7)
00564E|move.l|-$a(a6), -(a7)
005652|jsr|$50d2.l
005658|addq.w|#$8, a7
00565A|move.w|d0, $6a78.l
005660|moveq|#$3c, d0
005662|move.l|d0, -(a7)
005664|move.l|-$a(a6), -(a7)
005668|jsr|$5960.l
00566E|addq.w|#$8, a7
005670|move.w|d0, $6a76.l
005676|move.w|-$6(a6), d0
00567A|addq.w|#$4, d0
00567C|andi.l|#$ffff, d0
005682|divu.w|#$7, d0
005686|swap|d0
005688|move.w|d0, -$10(a6)
00568C|move.w|#$7b2, -$c(a6)
005692|move.w|-$c(a6), -(a7)
005696|jsr|$5752.l
00569C|addq.w|#$2, a7
00569E|tst.w|d0
0056A0|beq.b|$56a8
0056A2|move.w|#$16e, d0
0056A6|bra.b|$56ac
0056A8|move.w|#$16d, d0
0056AC|move.w|d0, -$e(a6)
0056B0|move.w|-$6(a6), d0
0056B4|cmp.w|-$e(a6), d0
0056B8|bcs.b|$56c8
0056BA|addq.w|#$1, -$c(a6)
0056BE|move.w|-$e(a6), d0
0056C2|sub.w|d0, -$6(a6)
0056C6|bra.b|$5692
0056C8|move.w|-$c(a6), d0
0056CC|subi.w|#$76c, d0
0056D0|move.w|d0, $6a80.l
0056D6|move.w|-$6(a6), $6a84.l
0056DE|move.w|-$10(a6), $6a82.l
0056E6|move.w|-$c(a6), -(a7)
0056EA|jsr|$5752.l
0056F0|addq.w|#$2, a7
0056F2|tst.w|d0
0056F4|beq.b|$56fa
0056F6|moveq|#$1d, d0
0056F8|bra.b|$56fc
0056FA|moveq|#$1c, d0
0056FC|move.b|d0, $66ff.l
005702|movea.l|#$66fe, a5
005708|cmpa.l|#$670a, a5
00570E|bcc.b|$5728
005710|move.b|(a5), d1
005712|ext.w|d1
005714|move.w|-$6(a6), d0
005718|cmp.w|d1, d0
00571A|bcs.b|$5728
00571C|move.b|(a5), d0
00571E|ext.w|d0
005720|sub.w|d0, -$6(a6)
005724|addq.l|#$1, a5
005726|bra.b|$5708
005728|move.l|a5, d0
00572A|subi.l|#$66fe, d0
005730|move.w|d0, $6a7e.l
005736|move.w|-$6(a6), d0
00573A|addq.w|#$1, d0
00573C|move.w|d0, $6a7c.l
005742|move.l|#$6a76, d0
005748|movem.l|-$14(a6), a5
00574E|unlk|a6
005750|rts|
005752|link.w|a6, #$fffc
005756|movem.l|d7, (a7)
00575A|move.w|$8(a6), d7
00575E|move.w|d7, d0
005760|ext.l|d0
005762|divs.w|#$fa0, d0
005766|swap|d0
005768|tst.w|d0
00576A|beq.b|$579a
00576C|move.w|d7, d0
00576E|ext.l|d0
005770|divs.w|#$190, d0
005774|swap|d0
005776|tst.w|d0
005778|beq.b|$5796
00577A|move.w|d7, d0
00577C|ext.l|d0
00577E|divs.w|#$64, d0
005782|swap|d0
005784|tst.w|d0
005786|beq.b|$579a
005788|move.w|d7, d0
00578A|ext.l|d0
00578C|divs.w|#$4, d0
005790|swap|d0
005792|tst.w|d0
005794|bne.b|$579a
005796|moveq|#$1, d0
005798|bra.b|$579c
00579A|clr.w|d0
00579C|movem.l|-$4(a6), d7
0057A2|unlk|a6
0057A4|rts|
0057A6|link.w|a6, #$0
0057AA|cmpi.w|#$1, $8(a6)
0057B0|bne.b|$57ca
0057B2|move.w|$a(a6), -(a7)
0057B6|jsr|$5752.l
0057BC|addq.w|#$2, a7
0057BE|tst.w|d0
0057C0|beq.b|$57c6
0057C2|moveq|#$1d, d0
0057C4|bra.b|$57d8
0057C6|moveq|#$1c, d0
0057C8|bra.b|$57d8
0057CA|movea.w|$8(a6), a0
0057CE|adda.l|#$66fe, a0
0057D4|move.b|(a0), d0
0057D6|ext.w|d0
0057D8|unlk|a6
0057DA|rts|
0057DC|link.w|a6, #$fffc
0057E0|movem.l|d7, (a7)
0057E4|tst.b|$6664.l
0057EA|beq.w|$58a4
0057EE|move.b|$669e.l, d1
0057F4|ext.w|d1
0057F6|move.w|$6a7e.l, d0
0057FC|cmp.w|d1, d0
0057FE|blt.w|$58a4
005802|move.b|$669e.l, d1
005808|ext.w|d1
00580A|move.w|$6a7e.l, d0
005810|cmp.w|d1, d0
005812|bne.b|$584c
005814|move.l|#$669e, -(a7)
00581A|jsr|$58b0.l
005820|addq.w|#$4, a7
005822|move.w|d0, d7
005824|cmp.w|$6a7c.l, d7
00582A|beq.b|$5838
00582C|cmp.w|$6a7c.l, d7
005832|bge.b|$58a4
005834|moveq|#$1, d0
005836|bra.b|$58a6
005838|move.b|$66a6.l, d1
00583E|ext.w|d1
005840|move.w|$6a7a.l, d0
005846|cmp.w|d1, d0
005848|blt.b|$58a4
00584A|bra.b|$5834
00584C|move.b|$66a2.l, d1
005852|ext.w|d1
005854|move.w|$6a7e.l, d0
00585A|cmp.w|d1, d0
00585C|blt.b|$5834
00585E|move.b|$66a2.l, d1
005864|ext.w|d1
005866|move.w|$6a7e.l, d0
00586C|cmp.w|d1, d0
00586E|bne.b|$58a4
005870|move.l|#$66a2, -(a7)
005876|jsr|$58b0.l
00587C|addq.w|#$4, a7
00587E|move.w|d0, d7
005880|cmp.w|$6a7c.l, d7
005886|beq.b|$5892
005888|cmp.w|$6a7c.l, d7
00588E|ble.b|$58a4
005890|bra.b|$5834
005892|move.b|$66a6.l, d0
005898|ext.w|d0
00589A|subq.w|#$1, d0
00589C|cmp.w|$6a7a.l, d0
0058A2|bgt.b|$5834
0058A4|clr.w|d0
0058A6|movem.l|-$4(a6), d7
0058AC|unlk|a6
0058AE|rts|
0058B0|link.w|a6, #$fff4
0058B4|movem.l|d6-d7/a5, (a7)
0058B8|movea.l|$8(a6), a5
0058BC|move.b|$2(a5), d0
0058C0|ext.w|d0
0058C2|move.w|d0, d6
0058C4|bne.b|$58ce
0058C6|move.b|$1(a5), d0
0058CA|ext.w|d0
0058CC|bra.b|$591a
0058CE|move.b|$1(a5), d1
0058D2|ext.w|d1
0058D4|move.w|$6a7c.l, d0
0058DA|sub.w|$6a82.l, d0
0058E0|add.w|d1, d0
0058E2|move.w|d0, d7
0058E4|tst.w|d6
0058E6|ble.b|$58f8
0058E8|tst.w|d7
0058EA|ble.b|$58f0
0058EC|subq.w|#$7, d7
0058EE|bra.b|$58e8
0058F0|addq.w|#$7, d7
0058F2|subq.w|#$1, d6
0058F4|bgt.b|$58f0
0058F6|bra.b|$5918
0058F8|movea.w|$6a7e.l, a0
0058FE|adda.l|#$66fe, a0
005904|move.b|(a0), d1
005906|ext.w|d1
005908|move.w|d7, d0
00590A|cmp.w|d1, d0
00590C|bge.b|$5912
00590E|addq.w|#$7, d7
005910|bra.b|$58f8
005912|subq.w|#$7, d7
005914|addq.w|#$1, d6
005916|blt.b|$5912
005918|move.w|d7, d0
00591A|movem.l|-$c(a6), d6-d7/a5
005920|unlk|a6
005922|rts|
005924|movea.l|$8(a7), a0
005928|move.l|(a0), d1
00592A|bra.b|$5930
00592C|move.l|$8(a7), d1
005930|movem.l|d2-d4, -(a7)
005934|move.l|d1, d4
005936|bpl.b|$593a
005938|neg.l|d1
00593A|move.l|$10(a7), d2
00593E|bpl.b|$5944
005940|neg.l|d2
005942|not.l|d4
005944|lea.l|$594e(pc), a0
005948|jmp|$5990.l
00594E|tst.l|d4
005950|bpl.b|$5954
005952|neg.l|d0
005954|movem.l|(a7)+, d2-d4
005958|rts|
00595A|movea.l|$8(a7), a1
00595E|bra.b|$5964
005960|lea.l|$8(a7), a1
005964|movem.l|d2-d3, -(a7)
005968|move.l|(a1), d2
00596A|bpl.b|$596e
00596C|neg.l|d2
00596E|move.l|$c(a7), d1
005972|lea.l|$597c(pc), a0
005976|jmp|$5110.l
00597C|move.l|d1, d0
00597E|beq.b|$598a
005980|tst.b|$c(a7)
005984|bpl.b|$598a
005986|sub.l|d0, d2
005988|move.l|d2, d0
00598A|movem.l|(a7)+, d2-d3
00598E|rts|
005990|move.w|d1, d0
005992|mulu.w|d2, d0
005994|move.l|d1, d3
005996|swap|d3
005998|mulu.w|d2, d3
00599A|swap|d3
00599C|clr.w|d3
00599E|add.l|d3, d0
0059A0|move.l|d2, d3
0059A2|swap|d3
0059A4|mulu.w|d1, d3
0059A6|swap|d3
0059A8|clr.w|d3
0059AA|add.l|d3, d0
0059AC|jmp|(a0)
0059AE|link.w|a6, #$fff0
0059B2|movem.l|d5-d7/a5, (a7)
0059B6|movea.l|$8(a6), a5
0059BA|clr.w|d5
0059BC|clr.w|d7
0059BE|move.b|(a5), d0
0059C0|ext.w|d0
0059C2|move.w|d0, d6
0059C4|cmpi.w|#$20, d0
0059C8|beq.b|$59d0
0059CA|cmpi.w|#$9, d6
0059CE|bne.b|$59d4
0059D0|addq.l|#$1, a5
0059D2|bra.b|$59be
0059D4|cmpi.w|#$2d, d6
0059D8|bne.b|$59de
0059DA|moveq|#$1, d5
0059DC|bra.b|$59e4
0059DE|cmpi.w|#$2b, d6
0059E2|bne.b|$59e6
0059E4|addq.l|#$1, a5
0059E6|move.b|(a5)+, d0
0059E8|ext.w|d0
0059EA|move.w|d0, d6
0059EC|cmpi.w|#$30, d0
0059F0|blt.b|$5a0a
0059F2|cmpi.w|#$39, d6
0059F6|bgt.b|$5a0a
0059F8|move.w|d6, d1
0059FA|subi.w|#$30, d1
0059FE|move.w|d7, d0
005A00|muls.w|#$a, d0
005A04|sub.w|d1, d0
005A06|move.w|d0, d7
005A08|bra.b|$59e6
005A0A|tst.w|d5
005A0C|bne.b|$5a14
005A0E|move.w|d7, d0
005A10|neg.w|d0
005A12|move.w|d0, d7
005A14|move.w|d7, d0
005A16|movem.l|-$10(a6), d5-d7/a5
005A1C|unlk|a6
005A1E|rts|