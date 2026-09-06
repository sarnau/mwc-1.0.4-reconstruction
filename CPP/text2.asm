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
000046|move.l|a3, $5246.l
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
000068|move.l|#$4c14, (a1)+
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
00009A|adda.l|$5298.l, a1
0000A0|move.l|d1, $5298.l
0000A6|movea.l|a1, a7
0000A8|move.l|a1, $4(a5)
0000AC|move.l|a5, -(a7)
0000AE|move.l|a0, $4bd0.l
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
0000DA|jsr|$382e.l
0000E0|moveq|#$2, d0
0000E2|move.w|d0, (a7)
0000E4|clr.w|-(a7)
0000E6|jsr|$382e.l
0000EC|move.w|d0, (a7)
0000EE|jsr|$3886.l
0000F4|addq.w|#$4, a7
0000F6|suba.w|a6, a6
0000F8|jsr|$110.l
0000FE|adda.w|#$a, a7
000102|move.w|d0, -(a7)
000104|jsr|$36e8.l
00010A|move.w|#$4c, -(a7)
00010E|trap|#$1
000110|link.w|a6, #$ffa4
000114|movem.l|d6-d7/a5, (a7)
000118|clr.w|d6
00011A|jsr|$3d0.l
000120|move.l|#$51c2, $5378.l
00012A|moveq|#$1, d7
00012C|cmp.w|$8(a6), d7
000130|bge.w|$2f0
000134|move.w|d7, d0
000136|ext.l|d0
000138|lsl.l|#$2, d0
00013A|movea.l|d0, a1
00013C|adda.l|$a(a6), a1
000140|movea.l|(a1), a0
000142|cmpi.b|#$2d, (a0)
000146|bne.w|$2c6
00014A|move.w|d7, d0
00014C|ext.l|d0
00014E|lsl.l|#$2, d0
000150|movea.l|d0, a1
000152|adda.l|$a(a6), a1
000156|movea.l|(a1), a0
000158|move.b|$1(a0), d0
00015C|ext.w|d0
00015E|movea.l|#$4992, a0
000164|move.w|#$e, d1
000168|bra.b|$16c
00016A|addq.w|#$4, a0
00016C|cmp.w|(a0)+, d0
00016E|dbeq|d1, $16a
000172|movea.l|(a0), a0
000174|jmp|(a0)
000176|bra.w|$2ea
00017A|moveq|#$1, d0
00017C|move.w|d0, $60de.l
000182|bra.w|$2ea
000186|moveq|#$1, d0
000188|move.w|d0, $60e0.l
00018E|bra.w|$2ea
000192|moveq|#$1, d0
000194|move.w|d0, $60e2.l
00019A|ori.b|#$40, $53d3.l
0001A2|bra.w|$2ea
0001A6|move.w|d7, d0
0001A8|ext.l|d0
0001AA|lsl.l|#$2, d0
0001AC|movea.l|d0, a0
0001AE|adda.l|$a(a6), a0
0001B2|move.l|(a0), d0
0001B4|move.l|d0, -(a7)
0001B6|move.w|#$2, d0
0001BA|ext.l|d0
0001BC|add.l|d0, (a7)
0001BE|move.l|(a7)+, d0
0001C0|movea.l|d0, a5
0001C2|tst.b|(a5)
0001C4|beq.b|$1d0
0001C6|cmpi.b|#$3d, (a5)
0001CA|beq.b|$1d0
0001CC|addq.l|#$1, a5
0001CE|bra.b|$1c2
0001D0|cmpi.b|#$3d, (a5)
0001D4|bne.b|$202
0001D6|clr.b|(a5)+
0001D8|move.l|a5, -(a7)
0001DA|move.w|d7, d0
0001DC|ext.l|d0
0001DE|lsl.l|#$2, d0
0001E0|movea.l|d0, a0
0001E2|adda.l|$a(a6), a0
0001E6|move.l|(a0), d0
0001E8|move.l|d0, -(a7)
0001EA|move.w|#$2, d0
0001EE|ext.l|d0
0001F0|add.l|d0, (a7)
0001F2|move.l|(a7)+, d0
0001F4|move.l|d0, -(a7)
0001F6|jsr|$14f6.l
0001FC|addq.w|#$8, a7
0001FE|bra.w|$2ea
000202|move.l|#$4d3e, -(a7)
000208|bra.b|$1da
00020A|move.w|d7, d0
00020C|ext.l|d0
00020E|lsl.l|#$2, d0
000210|movea.l|d0, a0
000212|adda.l|$a(a6), a0
000216|move.l|(a0), d0
000218|move.l|d0, -(a7)
00021A|move.w|#$2, d0
00021E|ext.l|d0
000220|add.l|d0, (a7)
000222|move.l|(a7)+, d0
000224|move.l|d0, -(a7)
000226|jsr|$576.l
00022C|addq.w|#$4, a7
00022E|bra.w|$2ea
000232|move.w|d7, d0
000234|ext.l|d0
000236|lsl.l|#$2, d0
000238|movea.l|d0, a0
00023A|adda.l|$a(a6), a0
00023E|move.l|(a0), d0
000240|move.l|d0, -(a7)
000242|move.w|#$2, d0
000246|ext.l|d0
000248|add.l|d0, (a7)
00024A|move.l|(a7)+, d0
00024C|move.l|d0, -(a7)
00024E|jsr|$5d0.l
000254|bra.b|$22c
000256|addq.w|#$1, d7
000258|move.w|d7, d0
00025A|cmp.w|$8(a6), d0
00025E|blt.b|$26e
000260|move.l|#$4d42, -(a7)
000266|jsr|$24c4.l
00026C|addq.w|#$4, a7
00026E|move.l|#$4d56, -(a7)
000274|move.w|d7, d0
000276|ext.l|d0
000278|lsl.l|#$2, d0
00027A|movea.l|d0, a0
00027C|adda.l|$a(a6), a0
000280|move.l|(a0), -(a7)
000282|jsr|$2ece.l
000288|addq.w|#$8, a7
00028A|move.l|d0, $5378.l
000290|bne.b|$2ea
000292|move.w|d7, d0
000294|ext.l|d0
000296|lsl.l|#$2, d0
000298|movea.l|d0, a0
00029A|adda.l|$a(a6), a0
00029E|move.l|(a0), -(a7)
0002A0|move.l|#$4d58, -(a7)
0002A6|jsr|$24c4.l
0002AC|bra.w|$1fc
0002B0|move.w|d7, d0
0002B2|ext.l|d0
0002B4|lsl.l|#$2, d0
0002B6|movea.l|d0, a0
0002B8|adda.l|$a(a6), a0
0002BC|move.l|(a0), -(a7)
0002BE|move.l|#$4d6a, -(a7)
0002C4|bra.b|$2a6
0002C6|cmpi.w|#$13, d6
0002CA|bge.b|$2ea
0002CC|move.w|d6, d1
0002CE|addq.w|#$1, d6
0002D0|ext.l|d1
0002D2|lsl.l|#$2, d1
0002D4|movea.l|d1, a1
0002D6|adda.l|a6, a1
0002D8|move.w|d7, d1
0002DA|ext.l|d1
0002DC|lsl.l|#$2, d1
0002DE|movea.l|d1, a0
0002E0|adda.l|$a(a6), a0
0002E4|move.l|(a0), d0
0002E6|move.l|d0, -$50(a1)
0002EA|addq.w|#$1, d7
0002EC|bra.w|$12c
0002F0|move.w|$5f9c.l, d0
0002F6|addq.w|#$1, $5f9c.l
0002FC|ext.l|d0
0002FE|lsl.l|#$2, d0
000300|movea.l|d0, a0
000302|adda.l|#$5f9e, a0
000308|move.l|#$4d7d, (a0)
00030E|tst.w|d6
000310|beq.b|$374
000312|clr.w|d7
000314|cmp.w|d7, d6
000316|ble.b|$38e
000318|move.w|d7, d1
00031A|ext.l|d1
00031C|lsl.l|#$2, d1
00031E|movea.l|d1, a0
000320|adda.l|a6, a0
000322|move.l|-$50(a0), d0
000326|move.l|d0, $537c.l
00032C|move.l|#$4d86, -(a7)
000332|move.l|$537c.l, -(a7)
000338|jsr|$2ece.l
00033E|addq.w|#$8, a7
000340|move.l|d0, $5374.l
000346|bne.b|$35c
000348|move.l|$537c.l, -(a7)
00034E|move.l|#$4d88, -(a7)
000354|jsr|$24c4.l
00035A|addq.w|#$8, a7
00035C|jsr|$60c.l
000362|move.l|$5374.l, -(a7)
000368|jsr|$32e6.l
00036E|addq.w|#$4, a7
000370|addq.w|#$1, d7
000372|bra.b|$314
000374|move.l|#$4d98, $537c.l
00037E|move.l|#$51a8, $5374.l
000388|jsr|$60c.l
00038E|tst.w|$60d4.l
000394|bne.b|$39e
000396|tst.w|$60d6.l
00039C|beq.b|$3ac
00039E|move.l|#$4d99, -(a7)
0003A4|jsr|$245c.l
0003AA|addq.w|#$4, a7
0003AC|moveq|#$ff, d0
0003AE|move.w|d0, -(a7)
0003B0|jsr|$22cc.l
0003B6|addq.w|#$2, a7
0003B8|tst.w|$50c6.l
0003BE|beq.b|$3c4
0003C0|moveq|#$1, d0
0003C2|bra.b|$3c6
0003C4|clr.w|d0
0003C6|movem.l|-$5c(a6), d6-d7/a5
0003CC|unlk|a6
0003CE|rts|
0003D0|link.w|a6, #$fff8
0003D4|movem.l|a5, (a7)
0003D8|move.l|#$4da8, $50c8.l
0003E2|clr.w|$5f9c.l
0003E8|clr.w|$60d4.l
0003EE|clr.w|$60d6.l
0003F4|clr.w|$5d3e.l
0003FA|clr.w|$60d8.l
000400|clr.w|$60da.l
000406|move.l|#$4dac, -(a7)
00040C|jsr|$5d0.l
000412|addq.w|#$4, a7
000414|move.l|#$4dad, -(a7)
00041A|jsr|$2668.l
000420|addq.w|#$4, a7
000422|move.l|d0, -$4(a6)
000426|beq.b|$434
000428|move.l|-$4(a6), -(a7)
00042C|jsr|$5d0.l
000432|addq.w|#$4, a7
000434|moveq|#$3, d0
000436|move.w|d0, -(a7)
000438|move.l|#$4db4, -(a7)
00043E|jsr|$1162.l
000444|addq.w|#$6, a7
000446|moveq|#$4, d0
000448|move.w|d0, -(a7)
00044A|move.l|#$4dbc, -(a7)
000450|jsr|$1162.l
000456|addq.w|#$6, a7
000458|moveq|#$15, d0
00045A|move.w|d0, -(a7)
00045C|move.l|#$4dc5, -(a7)
000462|jsr|$1162.l
000468|addq.w|#$6, a7
00046A|moveq|#$16, d0
00046C|move.w|d0, -(a7)
00046E|move.l|#$4dcc, -(a7)
000474|jsr|$1162.l
00047A|addq.w|#$6, a7
00047C|moveq|#$17, d0
00047E|move.w|d0, -(a7)
000480|move.l|#$4dd4, -(a7)
000486|jsr|$1162.l
00048C|addq.w|#$6, a7
00048E|moveq|#$18, d0
000490|move.w|d0, -(a7)
000492|move.l|#$4dda, -(a7)
000498|jsr|$1162.l
00049E|addq.w|#$6, a7
0004A0|moveq|#$5, d0
0004A2|move.w|d0, -(a7)
0004A4|move.l|#$4de1, -(a7)
0004AA|jsr|$1162.l
0004B0|addq.w|#$6, a7
0004B2|moveq|#$6, d0
0004B4|move.w|d0, -(a7)
0004B6|move.l|#$4de8, -(a7)
0004BC|jsr|$1162.l
0004C2|addq.w|#$6, a7
0004C4|moveq|#$14, d0
0004C6|move.w|d0, -(a7)
0004C8|move.l|#$4dee, -(a7)
0004CE|jsr|$1162.l
0004D4|addq.w|#$6, a7
0004D6|moveq|#$7, d0
0004D8|move.w|d0, -(a7)
0004DA|move.l|#$4df2, -(a7)
0004E0|jsr|$1162.l
0004E6|addq.w|#$6, a7
0004E8|move.l|#$4e03, -(a7)
0004EE|move.l|#$4dfa, -(a7)
0004F4|jsr|$14f6.l
0004FA|addq.w|#$8, a7
0004FC|movea.l|d0, a5
0004FE|moveq|#$2, d0
000500|move.b|d0, $6(a5)
000504|move.l|#$18d2, $8(a5)
00050C|move.l|#$4e0d, -(a7)
000512|move.l|#$4e04, -(a7)
000518|jsr|$14f6.l
00051E|addq.w|#$8, a7
000520|movea.l|d0, a5
000522|moveq|#$2, d0
000524|move.b|d0, $6(a5)
000528|move.l|#$1878, $8(a5)
000530|move.l|#$4d3e, -(a7)
000536|move.l|#$4e0f, -(a7)
00053C|jsr|$14f6.l
000542|addq.w|#$8, a7
000544|move.l|#$4d3e, -(a7)
00054A|move.l|#$4e16, -(a7)
000550|jsr|$14f6.l
000556|addq.w|#$8, a7
000558|move.l|#$4d3e, -(a7)
00055E|move.l|#$4e1d, -(a7)
000564|jsr|$14f6.l
00056A|addq.w|#$8, a7
00056C|movem.l|-$8(a6), a5
000572|unlk|a6
000574|rts|
000576|link.w|a6, #$fffc
00057A|movem.l|a5, (a7)
00057E|move.l|$8(a6), -(a7)
000582|jsr|$15a0.l
000588|addq.w|#$4, a7
00058A|andi.w|#$3f, d0
00058E|ext.l|d0
000590|lsl.l|#$2, d0
000592|movea.l|d0, a0
000594|adda.l|#$5fd2, a0
00059A|move.l|(a0), d0
00059C|movea.l|d0, a5
00059E|move.l|a5, d0
0005A0|beq.b|$5c6
0005A2|move.l|$8(a6), -(a7)
0005A6|pea.l|$c(a5)
0005AA|jsr|$28fc.l
0005B0|addq.w|#$8, a7
0005B2|tst.w|d0
0005B4|bne.b|$5c2
0005B6|move.l|a5, -(a7)
0005B8|jsr|$152a.l
0005BE|addq.w|#$4, a7
0005C0|bra.b|$5c6
0005C2|movea.l|(a5), a5
0005C4|bra.b|$59e
0005C6|movem.l|-$4(a6), a5
0005CC|unlk|a6
0005CE|rts|
0005D0|link.w|a6, #$0
0005D4|cmpi.w|#$a, $5f9c.l
0005DC|blt.b|$5ec
0005DE|move.l|#$4e20, -(a7)
0005E4|jsr|$24c4.l
0005EA|addq.w|#$4, a7
0005EC|move.w|$5f9c.l, d0
0005F2|addq.w|#$1, $5f9c.l
0005F8|ext.l|d0
0005FA|lsl.l|#$2, d0
0005FC|movea.l|d0, a0
0005FE|adda.l|#$5f9e, a0
000604|move.l|$8(a6), (a0)
000608|unlk|a6
00060A|rts|
00060C|link.w|a6, #$fff4
000610|movem.l|d6-d7/a5, (a7)
000614|moveq|#$1, d0
000616|move.w|d0, $5380.l
00061C|move.l|$537c.l, -(a7)
000622|move.l|#$5382, -(a7)
000628|jsr|$2934.l
00062E|addq.w|#$8, a7
000630|moveq|#$1, d0
000632|move.w|d0, -(a7)
000634|jsr|$224e.l
00063A|addq.w|#$2, a7
00063C|move.l|#$4e45, -(a7)
000642|move.l|#$5382, -(a7)
000648|jsr|$2934.l
00064E|addq.w|#$8, a7
000650|move.w|$60e2.l, -(a7)
000656|jsr|$224e.l
00065C|addq.w|#$2, a7
00065E|jsr|$195a.l
000664|move.w|d0, d7
000666|cmpi.w|#$ffff, d0
00066A|beq.w|$778
00066E|tst.w|$60dc.l
000674|beq.b|$68a
000676|clr.w|$60dc.l
00067C|move.w|$60e2.l, -(a7)
000682|jsr|$224e.l
000688|addq.w|#$2, a7
00068A|cmpi.w|#$23, d7
00068E|bne.b|$69a
000690|jsr|$782.l
000696|bra.w|$758
00069A|cmpi.w|#$ffff, d7
00069E|beq.w|$758
0006A2|cmpi.w|#$a, d7
0006A6|beq.w|$758
0006AA|tst.w|$60d4.l
0006B0|bne.w|$74c
0006B4|movea.w|d7, a0
0006B6|adda.l|#$4c38, a0
0006BC|move.b|(a0), d0
0006BE|ext.w|d0
0006C0|move.w|d0, d6
0006C2|cmpi.w|#$32, d0
0006C6|bne.b|$714
0006C8|move.w|d7, -(a7)
0006CA|move.l|#$53d8, -(a7)
0006D0|jsr|$10b4.l
0006D6|addq.w|#$6, a7
0006D8|movea.l|d0, a5
0006DA|move.l|a5, d0
0006DC|beq.b|$6fa
0006DE|cmpi.b|#$2, $6(a5)
0006E4|bgt.b|$6fa
0006E6|move.l|$8(a5), -(a7)
0006EA|pea.l|$c(a5)
0006EE|jsr|$28fc.l
0006F4|addq.w|#$8, a7
0006F6|tst.w|d0
0006F8|bne.b|$70a
0006FA|move.l|#$53d8, -(a7)
000700|jsr|$15c6.l
000706|addq.w|#$4, a7
000708|bra.b|$74c
00070A|move.l|a5, -(a7)
00070C|jsr|$15f0.l
000712|bra.b|$706
000714|cmpi.w|#$33, d6
000718|bne.b|$724
00071A|move.w|d7, -(a7)
00071C|jsr|$127a.l
000722|bra.b|$74a
000724|cmpi.w|#$22, d7
000728|beq.b|$730
00072A|cmpi.w|#$27, d7
00072E|bne.b|$742
000730|move.l|#$22b8, -(a7)
000736|move.w|d7, -(a7)
000738|jsr|$11fe.l
00073E|addq.w|#$6, a7
000740|bra.b|$74c
000742|move.w|d7, -(a7)
000744|jsr|$22cc.l
00074A|addq.w|#$2, a7
00074C|jsr|$195a.l
000752|move.w|d0, d7
000754|bra.w|$69a
000758|tst.w|$60d4.l
00075E|beq.b|$76a
000760|tst.w|$60e0.l
000766|bne.w|$65e
00076A|moveq|#$a, d0
00076C|move.w|d0, -(a7)
00076E|jsr|$22cc.l
000774|bra.w|$65c
000778|movem.l|-$c(a6), d6-d7/a5
00077E|unlk|a6
000780|rts|
000782|link.w|a6, #$fff4
000786|movem.l|d6-d7/a5, (a7)
00078A|clr.w|d6
00078C|jsr|$108c.l
000792|move.w|d0, d7
000794|move.w|d0, -(a7)
000796|jsr|$1916.l
00079C|addq.w|#$2, a7
00079E|cmpi.w|#$ffff, d7
0007A2|beq.w|$9f0
0007A6|cmpi.w|#$a, d7
0007AA|beq.w|$9f0
0007AE|moveq|#$23, d0
0007B0|move.w|d0, -(a7)
0007B2|move.l|#$53d8, -(a7)
0007B8|jsr|$10b4.l
0007BE|addq.w|#$6, a7
0007C0|movea.l|d0, a5
0007C2|move.l|a5, d0
0007C4|beq.w|$9ce
0007C8|tst.w|$60d4.l
0007CE|beq.b|$7ea
0007D0|cmpi.b|#$14, $6(a5)
0007D6|bge.b|$7ea
0007D8|jsr|$195a.l
0007DE|move.w|d0, d7
0007E0|cmpi.w|#$a, d0
0007E4|beq.w|$9f0
0007E8|bra.b|$7d8
0007EA|move.b|$6(a5), d0
0007EE|ext.w|d0
0007F0|subq.w|#$3, d0
0007F2|cmpi.w|#$15, d0
0007F6|bhi.w|$9ce
0007FA|lsl.w|#$2, d0
0007FC|movea.w|d0, a0
0007FE|adda.l|#$49ec, a0
000804|movea.l|(a0), a0
000806|jmp|(a0)
000808|bra.w|$9dc
00080C|jsr|$9fa.l
000812|bra.w|$9f0
000816|jsr|$e70.l
00081C|bra.w|$9f0
000820|tst.w|$60d4.l
000826|bne.w|$9dc
00082A|jsr|$1c3a.l
000830|tst.w|d0
000832|bne.w|$9dc
000836|move.l|#$4e46, -(a7)
00083C|jsr|$2480.l
000842|bra.w|$9da
000846|moveq|#$1, d6
000848|clr.w|$60d8.l
00084E|jsr|$108c.l
000854|move.w|d0, d7
000856|cmpi.w|#$ffff, d0
00085A|beq.w|$9ce
00085E|cmpi.w|#$a, d7
000862|beq.w|$9ce
000866|movea.w|d7, a0
000868|adda.l|#$4c38, a0
00086E|cmpi.b|#$32, (a0)
000872|bne.w|$9ce
000876|move.w|d7, -(a7)
000878|move.l|#$53d8, -(a7)
00087E|jsr|$10b4.l
000884|addq.w|#$6, a7
000886|movea.l|d0, a5
000888|tst.w|$60d4.l
00088E|bne.b|$8aa
000890|tst.w|d6
000892|beq.b|$898
000894|move.l|a5, d0
000896|bne.b|$8a0
000898|tst.w|d6
00089A|bne.b|$8aa
00089C|move.l|a5, d0
00089E|bne.b|$8aa
0008A0|addq.w|#$1, $60d6.l
0008A6|bra.w|$9dc
0008AA|addq.w|#$1, $60d4.l
0008B0|bra.w|$9dc
0008B4|clr.w|$60d8.l
0008BA|tst.w|$60d4.l
0008C0|bne.b|$8aa
0008C2|jsr|$1c3a.l
0008C8|tst.w|d0
0008CA|beq.b|$8aa
0008CC|bra.b|$8a0
0008CE|move.w|$60d8.l, d0
0008D4|addq.w|#$1, $60d8.l
0008DA|tst.w|d0
0008DC|beq.b|$8ec
0008DE|move.l|#$4e65, -(a7)
0008E4|jsr|$2480.l
0008EA|addq.w|#$4, a7
0008EC|cmpi.w|#$1, $60d4.l
0008F4|bne.b|$8fe
0008F6|clr.w|$60d4.l
0008FC|bra.b|$8a0
0008FE|tst.w|$60d4.l
000904|bne.w|$9dc
000908|tst.w|$60d6.l
00090E|beq.b|$918
000910|subq.w|#$1, $60d6.l
000916|bra.b|$8aa
000918|move.l|#$4e76, -(a7)
00091E|bra.w|$9d4
000922|tst.w|$60d4.l
000928|beq.b|$932
00092A|subq.w|#$1, $60d4.l
000930|bra.b|$950
000932|tst.w|$60d6.l
000938|beq.b|$942
00093A|subq.w|#$1, $60d6.l
000940|bra.b|$950
000942|move.l|#$4e84, -(a7)
000948|jsr|$245c.l
00094E|addq.w|#$4, a7
000950|clr.w|$60d8.l
000956|bra.w|$9dc
00095A|jsr|$108c.l
000960|move.w|d0, d7
000962|cmpi.w|#$ffff, d0
000966|beq.b|$9ce
000968|movea.w|d7, a0
00096A|adda.l|#$4c38, a0
000970|cmpi.b|#$32, (a0)
000974|bne.b|$9ce
000976|move.w|d7, -(a7)
000978|move.l|#$53d8, -(a7)
00097E|jsr|$10b4.l
000984|addq.w|#$6, a7
000986|movea.l|d0, a5
000988|move.l|a5, d0
00098A|beq.b|$9dc
00098C|move.l|a5, -(a7)
00098E|jsr|$152a.l
000994|bra.b|$9da
000996|moveq|#$23, d0
000998|move.w|d0, -(a7)
00099A|jsr|$22cc.l
0009A0|addq.w|#$2, a7
0009A2|jsr|$108c.l
0009A8|move.w|d0, d7
0009AA|cmpi.w|#$ffff, d7
0009AE|beq.b|$9f0
0009B0|cmpi.w|#$a, d7
0009B4|beq.b|$9f0
0009B6|cmpi.w|#$22, d7
0009BA|beq.b|$9c6
0009BC|move.w|d7, -(a7)
0009BE|jsr|$22cc.l
0009C4|addq.w|#$2, a7
0009C6|jsr|$195a.l
0009CC|bra.b|$9a8
0009CE|move.l|#$4e93, -(a7)
0009D4|jsr|$245c.l
0009DA|addq.w|#$4, a7
0009DC|jsr|$195a.l
0009E2|move.w|d0, d7
0009E4|cmpi.w|#$a, d0
0009E8|beq.b|$9f0
0009EA|cmpi.w|#$ffff, d7
0009EE|bne.b|$9dc
0009F0|movem.l|-$c(a6), d6-d7/a5
0009F6|unlk|a6
0009F8|rts|
0009FA|link.w|a6, #$ff20
0009FE|movem.l|d7/a4-a5, (a7)
000A02|clr.w|-$6(a6)
000A06|clr.l|-$a(a6)
000A0A|jsr|$108c.l
000A10|move.w|d0, d7
000A12|cmpi.w|#$ffff, d7
000A16|beq.w|$d30
000A1A|movea.w|d7, a0
000A1C|adda.l|#$4c38, a0
000A22|cmpi.b|#$32, (a0)
000A26|bne.w|$d30
000A2A|move.w|d7, -(a7)
000A2C|move.l|#$53d8, -(a7)
000A32|jsr|$10b4.l
000A38|addq.w|#$6, a7
000A3A|movea.l|d0, a5
000A3C|move.l|a5, d0
000A3E|beq.b|$a7a
000A40|moveq|#$1, d0
000A42|move.w|d0, -$6(a6)
000A46|move.l|#$53d8, -(a7)
000A4C|pea.l|-$d4(a6)
000A50|jsr|$2934.l
000A56|addq.w|#$8, a7
000A58|tst.l|$8(a5)
000A5C|beq.b|$a70
000A5E|cmpi.b|#$2, $6(a5)
000A64|bge.b|$a70
000A66|move.l|$8(a5), -$a(a6)
000A6C|clr.l|$8(a5)
000A70|clr.b|$7(a5)
000A74|clr.b|$6(a5)
000A78|bra.b|$a8c
000A7A|clr.w|-(a7)
000A7C|move.l|#$53d8, -(a7)
000A82|jsr|$1162.l
000A88|addq.w|#$6, a7
000A8A|movea.l|d0, a5
000A8C|clr.w|-$4(a6)
000A90|jsr|$195a.l
000A96|move.w|d0, d7
000A98|cmpi.w|#$28, d0
000A9C|bne.w|$b20
000AA0|moveq|#$1, d0
000AA2|move.b|d0, $6(a5)
000AA6|cmpi.w|#$a, -$4(a6)
000AAC|blt.b|$abc
000AAE|move.l|#$4ea8, -(a7)
000AB4|jsr|$24c4.l
000ABA|addq.w|#$4, a7
000ABC|jsr|$108c.l
000AC2|move.w|d0, d7
000AC4|cmpi.w|#$29, d0
000AC8|beq.b|$b10
000ACA|move.w|-$4(a6), d0
000ACE|addq.w|#$1, -$4(a6)
000AD2|muls.w|#$c8, d0
000AD6|addi.l|#$556e, d0
000ADC|movea.l|d0, a4
000ADE|cmpi.w|#$ffff, d7
000AE2|beq.w|$d30
000AE6|movea.w|d7, a0
000AE8|adda.l|#$4c38, a0
000AEE|cmpi.b|#$32, (a0)
000AF2|bne.w|$d30
000AF6|move.w|d7, -(a7)
000AF8|move.l|a4, -(a7)
000AFA|jsr|$10b4.l
000B00|addq.w|#$6, a7
000B02|jsr|$108c.l
000B08|move.w|d0, d7
000B0A|cmpi.w|#$2c, d7
000B0E|beq.b|$aa6
000B10|cmpi.w|#$29, d7
000B14|bne.w|$d30
000B18|jsr|$108c.l
000B1E|move.w|d0, d7
000B20|cmpi.w|#$20, d7
000B24|beq.b|$b2c
000B26|cmpi.w|#$9, d7
000B2A|bne.b|$b34
000B2C|jsr|$108c.l
000B32|move.w|d0, d7
000B34|move.l|#$54a6, $54a2.l
000B3E|cmpi.w|#$ffff, d7
000B42|beq.w|$ca0
000B46|cmpi.w|#$a, d7
000B4A|beq.w|$ca0
000B4E|movea.w|d7, a0
000B50|adda.l|#$4c38, a0
000B56|cmpi.b|#$32, (a0)
000B5A|bne.b|$b6e
000B5C|move.w|-$4(a6), -(a7)
000B60|move.w|d7, -(a7)
000B62|jsr|$13c4.l
000B68|addq.w|#$4, a7
000B6A|bra.w|$c94
000B6E|movea.w|d7, a0
000B70|adda.l|#$4c38, a0
000B76|cmpi.b|#$33, (a0)
000B7A|beq.b|$b82
000B7C|cmpi.w|#$2e, d7
000B80|bne.b|$b8e
000B82|move.w|d7, -(a7)
000B84|jsr|$d70.l
000B8A|bra.w|$c92
000B8E|cmpi.w|#$5c, d7
000B92|bne.b|$bce
000B94|jsr|$195a.l
000B9A|move.w|d0, -$2(a6)
000B9E|cmpi.w|#$a, d0
000BA2|beq.b|$bb6
000BA4|move.w|d7, -(a7)
000BA6|jsr|$1448.l
000BAC|addq.w|#$2, a7
000BAE|move.w|-$2(a6), -(a7)
000BB2|bra.w|$c8c
000BB6|moveq|#$a, d0
000BB8|move.w|d0, -(a7)
000BBA|jsr|$1448.l
000BC0|addq.w|#$2, a7
000BC2|moveq|#$1, d0
000BC4|move.w|d0, $60dc.l
000BCA|bra.w|$c94
000BCE|cmpi.w|#$27, d7
000BD2|beq.b|$bdc
000BD4|cmpi.w|#$22, d7
000BD8|bne.w|$c76
000BDC|move.w|d7, -(a7)
000BDE|jsr|$1448.l
000BE4|addq.w|#$2, a7
000BE6|moveq|#$1, d0
000BE8|move.w|d0, $60da.l
000BEE|jsr|$195a.l
000BF4|move.w|d0, d1
000BF6|move.w|d1, -$2(a6)
000BFA|move.w|d7, d0
000BFC|cmp.w|d1, d0
000BFE|beq.b|$c50
000C00|cmpi.w|#$a, -$2(a6)
000C06|beq.b|$c50
000C08|movea.w|-$2(a6), a0
000C0C|adda.l|#$4c38, a0
000C12|cmpi.b|#$32, (a0)
000C16|bne.b|$c2a
000C18|move.w|-$4(a6), -(a7)
000C1C|move.w|-$2(a6), -(a7)
000C20|jsr|$13c4.l
000C26|addq.w|#$4, a7
000C28|bra.b|$bee
000C2A|move.w|-$2(a6), -(a7)
000C2E|jsr|$1448.l
000C34|addq.w|#$2, a7
000C36|cmpi.w|#$5c, -$2(a6)
000C3C|bne.b|$bee
000C3E|jsr|$195a.l
000C44|move.w|d0, -(a7)
000C46|jsr|$1448.l
000C4C|addq.w|#$2, a7
000C4E|bra.b|$bee
000C50|cmp.w|-$2(a6), d7
000C54|bne.b|$c62
000C56|move.w|-$2(a6), -(a7)
000C5A|jsr|$1448.l
000C60|bra.b|$c6c
000C62|move.w|-$2(a6), -(a7)
000C66|jsr|$1916.l
000C6C|addq.w|#$2, a7
000C6E|clr.w|$60da.l
000C74|bra.b|$c94
000C76|movea.w|d7, a0
000C78|adda.l|#$4c38, a0
000C7E|cmpi.b|#$34, (a0)
000C82|bne.b|$c8a
000C84|moveq|#$20, d0
000C86|move.w|d0, -(a7)
000C88|bra.b|$c8c
000C8A|move.w|d7, -(a7)
000C8C|jsr|$1448.l
000C92|addq.w|#$2, a7
000C94|jsr|$195a.l
000C9A|move.w|d0, d7
000C9C|bra.w|$b3e
000CA0|subq.l|#$1, $54a2.l
000CA6|movea.l|$54a2.l, a0
000CAC|move.b|(a0), d0
000CAE|ext.w|d0
000CB0|andi.w|#$ff, d0
000CB4|cmpi.w|#$80, d0
000CB8|bge.b|$cd2
000CBA|movea.l|$54a2.l, a1
000CC0|move.b|(a1), d0
000CC2|ext.w|d0
000CC4|movea.w|d0, a0
000CC6|adda.l|#$4c38, a0
000CCC|cmpi.b|#$34, (a0)
000CD0|beq.b|$ca0
000CD2|addq.l|#$1, $54a2.l
000CD8|clr.w|-(a7)
000CDA|jsr|$1448.l
000CE0|addq.w|#$2, a7
000CE2|pea.l|$8(a5)
000CE6|move.l|#$54a6, -(a7)
000CEC|jsr|$103e.l
000CF2|addq.w|#$8, a7
000CF4|move.w|-$4(a6), d0
000CF8|move.b|d0, $7(a5)
000CFC|tst.w|-$6(a6)
000D00|beq.b|$d66
000D02|tst.l|-$a(a6)
000D06|beq.b|$d1c
000D08|move.l|-$a(a6), -(a7)
000D0C|move.l|$8(a5), -(a7)
000D10|jsr|$28fc.l
000D16|addq.w|#$8, a7
000D18|tst.w|d0
000D1A|beq.b|$d54
000D1C|pea.l|-$d4(a6)
000D20|move.l|#$4ec6, -(a7)
000D26|jsr|$2480.l
000D2C|addq.w|#$8, a7
000D2E|bra.b|$d54
000D30|move.l|#$4ed9, -(a7)
000D36|jsr|$245c.l
000D3C|addq.w|#$4, a7
000D3E|cmpi.w|#$a, d7
000D42|beq.b|$d54
000D44|cmpi.w|#$ffff, d7
000D48|beq.b|$d54
000D4A|jsr|$195a.l
000D50|move.w|d0, d7
000D52|bra.b|$d3e
000D54|tst.l|-$a(a6)
000D58|beq.b|$d66
000D5A|move.l|-$a(a6), -(a7)
000D5E|jsr|$286e.l
000D64|addq.w|#$4, a7
000D66|movem.l|-$e0(a6), d7/a4-a5
000D6C|unlk|a6
000D6E|rts|
000D70|link.w|a6, #$fffc
000D74|movem.l|d7, (a7)
000D78|move.w|$8(a6), d7
000D7C|move.w|d7, -(a7)
000D7E|jsr|$1448.l
000D84|addq.w|#$2, a7
000D86|cmpi.w|#$30, d7
000D8A|bne.b|$dfc
000D8C|jsr|$195a.l
000D92|move.w|d0, d7
000D94|cmpi.w|#$58, d0
000D98|beq.b|$da0
000D9A|cmpi.w|#$78, d7
000D9E|bne.b|$ddc
000DA0|move.w|d7, -(a7)
000DA2|jsr|$1448.l
000DA8|addq.w|#$2, a7
000DAA|jsr|$195a.l
000DB0|move.w|d0, d7
000DB2|cmpi.w|#$30, d0
000DB6|blt.b|$dbe
000DB8|cmpi.w|#$39, d7
000DBC|ble.b|$da0
000DBE|cmpi.w|#$41, d7
000DC2|blt.b|$dca
000DC4|cmpi.w|#$46, d7
000DC8|ble.b|$da0
000DCA|cmpi.w|#$61, d7
000DCE|blt.w|$e5c
000DD2|cmpi.w|#$66, d7
000DD6|bgt.w|$e5c
000DDA|bra.b|$da0
000DDC|cmpi.w|#$30, d7
000DE0|blt.b|$e5c
000DE2|cmpi.w|#$37, d7
000DE6|bgt.b|$e5c
000DE8|move.w|d7, -(a7)
000DEA|jsr|$1448.l
000DF0|addq.w|#$2, a7
000DF2|jsr|$195a.l
000DF8|move.w|d0, d7
000DFA|bra.b|$ddc
000DFC|jsr|$195a.l
000E02|move.w|d0, d7
000E04|cmpi.w|#$2e, d0
000E08|beq.b|$e18
000E0A|movea.w|d7, a0
000E0C|adda.l|#$4c38, a0
000E12|cmpi.b|#$33, (a0)
000E16|bne.b|$e24
000E18|move.w|d7, -(a7)
000E1A|jsr|$1448.l
000E20|addq.w|#$2, a7
000E22|bra.b|$dfc
000E24|cmpi.w|#$45, d7
000E28|beq.b|$e30
000E2A|cmpi.w|#$65, d7
000E2E|bne.b|$e5c
000E30|move.w|d7, -(a7)
000E32|jsr|$1448.l
000E38|addq.w|#$2, a7
000E3A|jsr|$195a.l
000E40|move.w|d0, d7
000E42|movea.w|d0, a0
000E44|adda.l|#$4c38, a0
000E4A|cmpi.b|#$33, (a0)
000E4E|beq.b|$e30
000E50|cmpi.w|#$2b, d7
000E54|beq.b|$e30
000E56|cmpi.w|#$2d, d7
000E5A|beq.b|$e30
000E5C|move.w|d7, -(a7)
000E5E|jsr|$1916.l
000E64|addq.w|#$2, a7
000E66|movem.l|-$4(a6), d7
000E6C|unlk|a6
000E6E|rts|
000E70|link.w|a6, #$ff9c
000E74|movem.l|d5-d7/a4-a5, (a7)
000E78|jsr|$108c.l
000E7E|move.w|d0, d6
000E80|cmpi.w|#$3c, d6
000E84|beq.b|$e8e
000E86|cmpi.w|#$22, d6
000E8A|bne.w|$1016
000E8E|clr.w|d5
000E90|cmpi.w|#$3c, d6
000E94|bne.b|$e9a
000E96|moveq|#$3e, d6
000E98|addq.w|#$1, d5
000E9A|move.l|#$54a6, $54a2.l
000EA4|jsr|$195a.l
000EAA|move.w|d0, d7
000EAC|cmpi.w|#$ffff, d0
000EB0|beq.b|$ec8
000EB2|cmpi.w|#$a, d7
000EB6|beq.b|$ec8
000EB8|cmp.w|d7, d6
000EBA|beq.b|$ec8
000EBC|move.w|d7, -(a7)
000EBE|jsr|$1448.l
000EC4|addq.w|#$2, a7
000EC6|bra.b|$ea4
000EC8|clr.w|-(a7)
000ECA|jsr|$1448.l
000ED0|addq.w|#$2, a7
000ED2|cmp.w|d7, d6
000ED4|bne.w|$1016
000ED8|cmpi.w|#$a, d7
000EDC|beq.b|$ee8
000EDE|jsr|$195a.l
000EE4|move.w|d0, d7
000EE6|bra.b|$ed8
000EE8|suba.l|a5, a5
000EEA|cmp.w|$5f9c.l, d5
000EF0|bge.b|$f70
000EF2|move.w|d5, d0
000EF4|ext.l|d0
000EF6|lsl.l|#$2, d0
000EF8|movea.l|d0, a0
000EFA|adda.l|#$5f9e, a0
000F00|move.l|(a0), -(a7)
000F02|pea.l|-$50(a6)
000F06|jsr|$2934.l
000F0C|addq.w|#$8, a7
000F0E|tst.b|-$50(a6)
000F12|beq.b|$f40
000F14|pea.l|-$50(a6)
000F18|jsr|$2956.l
000F1E|addq.w|#$4, a7
000F20|subq.w|#$1, d0
000F22|movea.w|d0, a0
000F24|adda.l|a6, a0
000F26|cmpi.b|#$5c, -$50(a0)
000F2C|beq.b|$f40
000F2E|move.l|#$4eee, -(a7)
000F34|pea.l|-$50(a6)
000F38|jsr|$28d4.l
000F3E|addq.w|#$8, a7
000F40|move.l|#$54a6, -(a7)
000F46|pea.l|-$50(a6)
000F4A|jsr|$28d4.l
000F50|addq.w|#$8, a7
000F52|move.l|#$4ef0, -(a7)
000F58|pea.l|-$50(a6)
000F5C|jsr|$2ece.l
000F62|addq.w|#$8, a7
000F64|movea.l|d0, a5
000F66|move.l|a5, d0
000F68|bne.b|$f70
000F6A|addq.w|#$1, d5
000F6C|bra.w|$eea
000F70|move.l|a5, d0
000F72|bne.b|$f8c
000F74|move.l|#$54a6, -(a7)
000F7A|move.l|#$4ef2, -(a7)
000F80|jsr|$245c.l
000F86|addq.w|#$8, a7
000F88|bra.w|$1034
000F8C|move.l|#$5382, -(a7)
000F92|jsr|$2956.l
000F98|addq.w|#$4, a7
000F9A|addi.w|#$b, d0
000F9E|move.w|d0, -(a7)
000FA0|jsr|$2856.l
000FA6|addq.w|#$2, a7
000FA8|movea.l|d0, a4
000FAA|move.l|a4, d0
000FAC|bne.b|$fbe
000FAE|move.l|#$4d30, -(a7)
000FB4|jsr|$24c4.l
000FBA|addq.w|#$4, a7
000FBC|bra.b|$1034
000FBE|move.l|$5f98.l, (a4)
000FC4|move.l|a4, $5f98.l
000FCA|move.l|$5374.l, $4(a4)
000FD2|move.w|$5380.l, $8(a4)
000FDA|move.l|#$5382, -(a7)
000FE0|pea.l|$a(a4)
000FE4|jsr|$2934.l
000FEA|addq.w|#$8, a7
000FEC|move.l|a5, $5374.l
000FF2|moveq|#$1, d0
000FF4|move.w|d0, $5380.l
000FFA|pea.l|-$50(a6)
000FFE|move.l|#$5382, -(a7)
001004|jsr|$2934.l
00100A|addq.w|#$8, a7
00100C|moveq|#$1, d0
00100E|move.w|d0, $60dc.l
001014|bra.b|$1034
001016|move.l|#$4f0e, -(a7)
00101C|jsr|$245c.l
001022|addq.w|#$4, a7
001024|cmpi.w|#$a, d7
001028|beq.b|$1034
00102A|jsr|$195a.l
001030|move.w|d0, d7
001032|bra.b|$1024
001034|movem.l|-$64(a6), d5-d7/a4-a5
00103A|unlk|a6
00103C|rts|
00103E|link.w|a6, #$fff8
001042|movem.l|a4-a5, (a7)
001046|movea.l|$8(a6), a5
00104A|movea.l|$c(a6), a4
00104E|move.l|a5, -(a7)
001050|jsr|$2956.l
001056|addq.w|#$4, a7
001058|addq.w|#$1, d0
00105A|move.w|d0, -(a7)
00105C|jsr|$2856.l
001062|addq.w|#$2, a7
001064|move.l|d0, (a4)
001066|bne.b|$1076
001068|move.l|#$4d30, -(a7)
00106E|jsr|$24c4.l
001074|addq.w|#$4, a7
001076|move.l|a5, -(a7)
001078|move.l|(a4), -(a7)
00107A|jsr|$2934.l
001080|addq.w|#$8, a7
001082|movem.l|-$8(a6), a4-a5
001088|unlk|a6
00108A|rts|
00108C|link.w|a6, #$fffc
001090|movem.l|d7, (a7)
001094|jsr|$195a.l
00109A|move.w|d0, d7
00109C|cmpi.w|#$20, d0
0010A0|beq.b|$1094
0010A2|cmpi.w|#$9, d7
0010A6|beq.b|$1094
0010A8|move.w|d7, d0
0010AA|movem.l|-$4(a6), d7
0010B0|unlk|a6
0010B2|rts|
0010B4|link.w|a6, #$fff0
0010B8|movem.l|d6-d7/a4-a5, (a7)
0010BC|move.w|$c(a6), d7
0010C0|movea.l|$8(a6), a4
0010C4|move.l|$8(a6), d0
0010C8|move.l|d0, -(a7)
0010CA|move.w|#$c8, d0
0010CE|ext.l|d0
0010D0|add.l|d0, (a7)
0010D2|move.l|(a7)+, d0
0010D4|cmp.l|a4, d0
0010D6|bls.b|$10da
0010D8|move.b|d7, (a4)+
0010DA|jsr|$195a.l
0010E0|move.w|d0, d7
0010E2|cmpi.w|#$ffff, d7
0010E6|beq.b|$1104
0010E8|movea.w|d7, a0
0010EA|adda.l|#$4c38, a0
0010F0|cmpi.b|#$32, (a0)
0010F4|beq.b|$10c4
0010F6|movea.w|d7, a0
0010F8|adda.l|#$4c38, a0
0010FE|cmpi.b|#$33, (a0)
001102|beq.b|$10c4
001104|move.w|d7, -(a7)
001106|jsr|$1916.l
00110C|addq.w|#$2, a7
00110E|clr.b|(a4)
001110|move.l|$8(a6), -(a7)
001114|jsr|$15a0.l
00111A|addq.w|#$4, a7
00111C|move.w|d0, d6
00111E|move.w|d6, d1
001120|andi.w|#$3f, d1
001124|ext.l|d1
001126|lsl.l|#$2, d1
001128|movea.l|d1, a0
00112A|adda.l|#$5fd2, a0
001130|move.l|(a0), d0
001132|movea.l|d0, a5
001134|move.l|a5, d0
001136|beq.b|$1156
001138|cmp.w|$4(a5), d6
00113C|bne.b|$1152
00113E|move.l|$8(a6), -(a7)
001142|pea.l|$c(a5)
001146|jsr|$28fc.l
00114C|addq.w|#$8, a7
00114E|tst.w|d0
001150|beq.b|$1156
001152|movea.l|(a5), a5
001154|bra.b|$1134
001156|move.l|a5, d0
001158|movem.l|-$10(a6), d6-d7/a4-a5
00115E|unlk|a6
001160|rts|
001162|link.w|a6, #$fff8
001166|movem.l|d7/a5, (a7)
00116A|move.l|$8(a6), -(a7)
00116E|jsr|$2956.l
001174|addq.w|#$4, a7
001176|addi.w|#$d, d0
00117A|move.w|d0, -(a7)
00117C|jsr|$2856.l
001182|addq.w|#$2, a7
001184|movea.l|d0, a5
001186|move.l|a5, d0
001188|bne.b|$1198
00118A|move.l|#$4d30, -(a7)
001190|jsr|$24c4.l
001196|addq.w|#$4, a7
001198|move.l|$8(a6), -(a7)
00119C|jsr|$15a0.l
0011A2|addq.w|#$4, a7
0011A4|move.w|d0, d7
0011A6|clr.b|$7(a5)
0011AA|move.w|$c(a6), d0
0011AE|move.b|d0, $6(a5)
0011B2|move.w|d7, $4(a5)
0011B6|clr.l|$8(a5)
0011BA|move.l|$8(a6), -(a7)
0011BE|pea.l|$c(a5)
0011C2|jsr|$2934.l
0011C8|addq.w|#$8, a7
0011CA|move.w|d7, d1
0011CC|andi.w|#$3f, d1
0011D0|move.w|d1, d7
0011D2|ext.l|d1
0011D4|lsl.l|#$2, d1
0011D6|movea.l|d1, a0
0011D8|adda.l|#$5fd2, a0
0011DE|move.l|(a0), d0
0011E0|move.l|d0, (a5)
0011E2|move.w|d7, d0
0011E4|ext.l|d0
0011E6|lsl.l|#$2, d0
0011E8|movea.l|d0, a0
0011EA|adda.l|#$5fd2, a0
0011F0|move.l|a5, (a0)
0011F2|move.l|a5, d0
0011F4|movem.l|-$8(a6), d7/a5
0011FA|unlk|a6
0011FC|rts|
0011FE|link.w|a6, #$fff8
001202|movem.l|d6-d7, (a7)
001206|move.w|$8(a6), d7
00120A|moveq|#$1, d0
00120C|move.w|d0, $60da.l
001212|move.w|d7, -(a7)
001214|movea.l|$a(a6), a0
001218|jsr|(a0)
00121A|addq.w|#$2, a7
00121C|jsr|$195a.l
001222|move.w|d0, d1
001224|move.w|d1, d6
001226|move.w|d7, d0
001228|cmp.w|d1, d0
00122A|beq.b|$1252
00122C|cmpi.w|#$a, d6
001230|beq.b|$1252
001232|cmpi.w|#$ffff, d6
001236|beq.b|$1252
001238|move.w|d6, -(a7)
00123A|movea.l|$a(a6), a0
00123E|jsr|(a0)
001240|addq.w|#$2, a7
001242|cmpi.w|#$5c, d6
001246|bne.b|$121c
001248|jsr|$195a.l
00124E|move.w|d0, -(a7)
001250|bra.b|$1214
001252|cmp.w|d6, d7
001254|bne.b|$1260
001256|move.w|d6, -(a7)
001258|movea.l|$a(a6), a0
00125C|jsr|(a0)
00125E|bra.b|$1268
001260|move.w|d6, -(a7)
001262|jsr|$1916.l
001268|addq.w|#$2, a7
00126A|clr.w|$60da.l
001270|movem.l|-$8(a6), d6-d7
001276|unlk|a6
001278|rts|
00127A|link.w|a6, #$fffc
00127E|movem.l|d7, (a7)
001282|move.w|$8(a6), d7
001286|move.w|d7, -(a7)
001288|jsr|$22cc.l
00128E|addq.w|#$2, a7
001290|cmpi.w|#$30, d7
001294|bne.w|$1318
001298|jsr|$195a.l
00129E|move.w|d0, d7
0012A0|cmpi.w|#$58, d0
0012A4|beq.b|$12ac
0012A6|cmpi.w|#$78, d7
0012AA|bne.b|$12e4
0012AC|move.w|d7, -(a7)
0012AE|jsr|$22cc.l
0012B4|addq.w|#$2, a7
0012B6|jsr|$195a.l
0012BC|move.w|d0, d7
0012BE|cmpi.w|#$30, d0
0012C2|blt.b|$12ca
0012C4|cmpi.w|#$39, d7
0012C8|ble.b|$12ac
0012CA|cmpi.w|#$41, d7
0012CE|blt.b|$12d6
0012D0|cmpi.w|#$46, d7
0012D4|ble.b|$12ac
0012D6|cmpi.w|#$61, d7
0012DA|blt.b|$1304
0012DC|cmpi.w|#$66, d7
0012E0|bgt.b|$1304
0012E2|bra.b|$12ac
0012E4|cmpi.w|#$30, d7
0012E8|blt.b|$1304
0012EA|cmpi.w|#$37, d7
0012EE|bgt.b|$1304
0012F0|move.w|d7, -(a7)
0012F2|jsr|$22cc.l
0012F8|addq.w|#$2, a7
0012FA|jsr|$195a.l
001300|move.w|d0, d7
001302|bra.b|$12e4
001304|cmpi.w|#$4c, d7
001308|bne.w|$13b0
00130C|move.w|d7, -(a7)
00130E|jsr|$22cc.l
001314|bra.w|$13b8
001318|jsr|$195a.l
00131E|move.w|d0, d7
001320|movea.w|d0, a0
001322|adda.l|#$4c38, a0
001328|cmpi.b|#$33, (a0)
00132C|bne.b|$133a
00132E|move.w|d7, -(a7)
001330|jsr|$22cc.l
001336|addq.w|#$2, a7
001338|bra.b|$1318
00133A|cmpi.w|#$4c, d7
00133E|beq.b|$130c
001340|cmpi.w|#$2e, d7
001344|bne.b|$1366
001346|move.w|d7, -(a7)
001348|jsr|$22cc.l
00134E|addq.w|#$2, a7
001350|jsr|$195a.l
001356|move.w|d0, d7
001358|movea.w|d0, a0
00135A|adda.l|#$4c38, a0
001360|cmpi.b|#$33, (a0)
001364|bra.b|$1344
001366|cmpi.w|#$45, d7
00136A|beq.b|$1372
00136C|cmpi.w|#$65, d7
001370|bne.b|$13b0
001372|move.w|d7, -(a7)
001374|jsr|$22cc.l
00137A|addq.w|#$2, a7
00137C|jsr|$195a.l
001382|move.w|d0, d7
001384|cmpi.w|#$2b, d0
001388|beq.b|$1390
00138A|cmpi.w|#$2d, d7
00138E|bne.b|$13a2
001390|move.w|d7, -(a7)
001392|jsr|$22cc.l
001398|addq.w|#$2, a7
00139A|jsr|$195a.l
0013A0|move.w|d0, d7
0013A2|movea.w|d7, a0
0013A4|adda.l|#$4c38, a0
0013AA|cmpi.b|#$33, (a0)
0013AE|beq.b|$1390
0013B0|move.w|d7, -(a7)
0013B2|jsr|$1916.l
0013B8|addq.w|#$2, a7
0013BA|movem.l|-$4(a6), d7
0013C0|unlk|a6
0013C2|rts|
0013C4|link.w|a6, #$fff4
0013C8|movem.l|d6-d7/a5, (a7)
0013CC|move.w|$8(a6), d7
0013D0|move.w|d7, -(a7)
0013D2|move.l|#$53d8, -(a7)
0013D8|jsr|$10b4.l
0013DE|addq.w|#$6, a7
0013E0|clr.w|d6
0013E2|cmp.w|$a(a6), d6
0013E6|bge.b|$140c
0013E8|move.l|#$53d8, -(a7)
0013EE|move.w|d6, d0
0013F0|muls.w|#$c8, d0
0013F4|addi.l|#$556e, d0
0013FA|move.l|d0, -(a7)
0013FC|jsr|$28fc.l
001402|addq.w|#$8, a7
001404|tst.w|d0
001406|beq.b|$140c
001408|addq.w|#$1, d6
00140A|bra.b|$13e2
00140C|cmp.w|$a(a6), d6
001410|bge.b|$1424
001412|move.w|d6, d0
001414|addi.w|#$80, d0
001418|move.w|d0, -(a7)
00141A|jsr|$1448.l
001420|addq.w|#$2, a7
001422|bra.b|$143e
001424|movea.l|#$53d8, a5
00142A|move.b|(a5)+, d0
00142C|ext.w|d0
00142E|move.w|d0, d7
001430|beq.b|$143e
001432|move.w|d7, -(a7)
001434|jsr|$1448.l
00143A|addq.w|#$2, a7
00143C|bra.b|$142a
00143E|movem.l|-$c(a6), d6-d7/a5
001444|unlk|a6
001446|rts|
001448|link.w|a6, #$0
00144C|cmpi.l|#$556e, $54a2.l
001456|bcs.b|$1466
001458|move.l|#$4f24, -(a7)
00145E|jsr|$24c4.l
001464|addq.w|#$4, a7
001466|movea.l|$54a2.l, a0
00146C|addq.l|#$1, $54a2.l
001472|move.w|$8(a6), d0
001476|move.b|d0, (a0)
001478|unlk|a6
00147A|rts|
00147C|link.w|a6, #$fff8
001480|movem.l|d7/a5, (a7)
001484|move.w|$8(a6), d7
001488|move.w|$5d3e.l, d0
00148E|addq.w|#$1, d0
001490|muls.w|#$14, d0
001494|addi.l|#$5d40, d0
00149A|movea.l|d0, a5
00149C|tst.l|$4(a5)
0014A0|bne.b|$14c4
0014A2|move.w|#$c8, -(a7)
0014A6|jsr|$2856.l
0014AC|addq.w|#$2, a7
0014AE|move.l|d0, $4(a5)
0014B2|move.l|d0, (a5)
0014B4|bne.b|$14c4
0014B6|move.l|#$4d30, -(a7)
0014BC|jsr|$24c4.l
0014C2|addq.w|#$4, a7
0014C4|move.l|$4(a5), d0
0014C8|move.l|d0, -(a7)
0014CA|move.w|#$c8, d0
0014CE|ext.l|d0
0014D0|add.l|d0, (a7)
0014D2|move.l|(a7)+, d0
0014D4|cmp.l|(a5), d0
0014D6|bhi.b|$14e6
0014D8|move.l|#$4f38, -(a7)
0014DE|jsr|$24c4.l
0014E4|addq.w|#$4, a7
0014E6|movea.l|(a5), a0
0014E8|addq.l|#$1, (a5)
0014EA|move.b|d7, (a0)
0014EC|movem.l|-$8(a6), d7/a5
0014F2|unlk|a6
0014F4|rts|
0014F6|link.w|a6, #$fffc
0014FA|movem.l|a5, (a7)
0014FE|clr.w|-(a7)
001500|move.l|$8(a6), -(a7)
001504|jsr|$1162.l
00150A|addq.w|#$6, a7
00150C|movea.l|d0, a5
00150E|pea.l|$8(a5)
001512|move.l|$c(a6), -(a7)
001516|jsr|$103e.l
00151C|addq.w|#$8, a7
00151E|move.l|a5, d0
001520|movem.l|-$4(a6), a5
001526|unlk|a6
001528|rts|
00152A|link.w|a6, #$fff0
00152E|movem.l|d7/a3-a5, (a7)
001532|movea.l|$8(a6), a5
001536|move.w|$4(a5), d0
00153A|andi.w|#$3f, d0
00153E|move.w|d0, d7
001540|tst.l|$8(a5)
001544|beq.b|$1552
001546|move.l|$8(a5), -(a7)
00154A|jsr|$286e.l
001550|addq.w|#$4, a7
001552|move.w|d7, d1
001554|ext.l|d1
001556|lsl.l|#$2, d1
001558|movea.l|d1, a0
00155A|adda.l|#$5fd2, a0
001560|move.l|(a0), d0
001562|movea.l|d0, a3
001564|suba.l|a4, a4
001566|move.l|a3, d0
001568|beq.b|$1574
00156A|cmpa.l|a5, a3
00156C|beq.b|$1574
00156E|movea.l|a3, a4
001570|movea.l|(a3), a3
001572|bra.b|$1566
001574|move.l|a4, d0
001576|bne.b|$158a
001578|move.w|d7, d0
00157A|ext.l|d0
00157C|lsl.l|#$2, d0
00157E|movea.l|d0, a0
001580|adda.l|#$5fd2, a0
001586|move.l|(a5), (a0)
001588|bra.b|$158c
00158A|move.l|(a5), (a4)
00158C|move.l|a5, -(a7)
00158E|jsr|$286e.l
001594|addq.w|#$4, a7
001596|movem.l|-$10(a6), d7/a3-a5
00159C|unlk|a6
00159E|rts|
0015A0|link.w|a6, #$fff4
0015A4|movem.l|d6-d7/a5, (a7)
0015A8|movea.l|$8(a6), a5
0015AC|clr.w|d6
0015AE|move.b|(a5)+, d0
0015B0|ext.w|d0
0015B2|move.w|d0, d7
0015B4|beq.b|$15ba
0015B6|add.w|d7, d6
0015B8|bra.b|$15ae
0015BA|move.w|d6, d0
0015BC|movem.l|-$c(a6), d6-d7/a5
0015C2|unlk|a6
0015C4|rts|
0015C6|link.w|a6, #$fffc
0015CA|movem.l|a5, (a7)
0015CE|movea.l|$8(a6), a5
0015D2|tst.b|(a5)
0015D4|beq.b|$15e6
0015D6|move.b|(a5)+, d0
0015D8|ext.w|d0
0015DA|move.w|d0, -(a7)
0015DC|jsr|$22cc.l
0015E2|addq.w|#$2, a7
0015E4|bra.b|$15d2
0015E6|movem.l|-$4(a6), a5
0015EC|unlk|a6
0015EE|rts|
0015F0|link.w|a6, #$ffea
0015F4|movem.l|d7/a3-a5, (a7)
0015F8|movea.l|$8(a6), a5
0015FC|tst.b|$6(a5)
001600|bne.b|$161c
001602|movea.l|$8(a5), a4
001606|tst.b|(a4)
001608|beq.w|$17c0
00160C|move.b|(a4)+, d0
00160E|ext.w|d0
001610|move.w|d0, -(a7)
001612|jsr|$147c.l
001618|addq.w|#$2, a7
00161A|bra.b|$1606
00161C|cmpi.b|#$2, $6(a5)
001622|bne.b|$162e
001624|movea.l|$8(a5), a0
001628|jsr|(a0)
00162A|bra.w|$17c0
00162E|clr.w|-$2(a6)
001632|jsr|$108c.l
001638|move.w|d0, d7
00163A|cmpi.w|#$28, d0
00163E|beq.b|$1660
001640|pea.l|$c(a5)
001644|move.l|#$4f51, -(a7)
00164A|jsr|$245c.l
001650|addq.w|#$8, a7
001652|move.w|d7, -(a7)
001654|jsr|$1916.l
00165A|addq.w|#$2, a7
00165C|bra.w|$186e
001660|clr.w|-$6(a6)
001664|clr.w|-$4(a6)
001668|move.w|-$2(a6), d0
00166C|addq.w|#$1, -$2(a6)
001670|muls.w|#$c8, d0
001674|addi.l|#$556e, d0
00167A|movea.l|d0, a3
00167C|jsr|$108c.l
001682|move.w|d0, d7
001684|cmpi.w|#$29, d0
001688|bne.b|$168e
00168A|subq.w|#$1, -$2(a6)
00168E|cmpi.w|#$a, d7
001692|beq.b|$169a
001694|cmpi.w|#$ffff, d7
001698|bne.b|$16c4
00169A|cmpi.w|#$ffff, d7
00169E|bne.b|$16a8
0016A0|move.l|#$4f82, -(a7)
0016A6|bra.b|$16ae
0016A8|move.l|#$4f86, -(a7)
0016AE|move.l|#$4f6d, -(a7)
0016B4|jsr|$2480.l
0016BA|addq.w|#$8, a7
0016BC|cmpi.w|#$ffff, d7
0016C0|beq.w|$186e
0016C4|tst.w|-$6(a6)
0016C8|beq.b|$16e8
0016CA|cmpi.w|#$5c, d7
0016CE|bne.b|$16dc
0016D0|move.b|d7, (a3)+
0016D2|jsr|$195a.l
0016D8|move.w|d0, d7
0016DA|bra.b|$1724
0016DC|cmp.w|-$6(a6), d7
0016E0|bne.b|$1724
0016E2|clr.w|-$6(a6)
0016E6|bra.b|$1724
0016E8|cmpi.w|#$22, d7
0016EC|beq.b|$16f4
0016EE|cmpi.w|#$27, d7
0016F2|bne.b|$16fa
0016F4|move.w|d7, -$6(a6)
0016F8|bra.b|$1724
0016FA|cmpi.w|#$28, d7
0016FE|bne.b|$1706
001700|addq.w|#$1, -$4(a6)
001704|bra.b|$1724
001706|cmpi.w|#$2c, d7
00170A|bne.b|$1714
00170C|tst.w|-$4(a6)
001710|bne.b|$1724
001712|bra.b|$1732
001714|cmpi.w|#$29, d7
001718|bne.b|$1724
00171A|tst.w|-$4(a6)
00171E|beq.b|$1732
001720|subq.w|#$1, -$4(a6)
001724|move.b|d7, (a3)+
001726|jsr|$195a.l
00172C|move.w|d0, d7
00172E|bra.w|$168e
001732|clr.b|(a3)+
001734|cmpi.w|#$29, d7
001738|bne.w|$1660
00173C|cmpi.w|#$1, -$2(a6)
001742|bne.b|$1750
001744|tst.b|$556e.l
00174A|bne.b|$1750
00174C|clr.w|-$2(a6)
001750|move.b|$7(a5), d0
001754|ext.w|d0
001756|cmp.w|-$2(a6), d0
00175A|beq.b|$176a
00175C|move.l|#$4cb8, -(a7)
001762|jsr|$2480.l
001768|addq.w|#$4, a7
00176A|movea.l|$8(a5), a4
00176E|move.b|(a4), d0
001770|ext.w|d0
001772|andi.w|#$ff, d0
001776|move.w|d0, d7
001778|beq.b|$17c0
00177A|cmpi.w|#$80, d7
00177E|blt.b|$17b2
001780|move.w|-$2(a6), d0
001784|addi.w|#$80, d0
001788|cmp.w|d7, d0
00178A|ble.b|$17bc
00178C|move.w|d7, d0
00178E|subi.w|#$80, d0
001792|muls.w|#$c8, d0
001796|addi.l|#$556e, d0
00179C|movea.l|d0, a3
00179E|tst.b|(a3)
0017A0|beq.b|$17bc
0017A2|move.b|(a3)+, d0
0017A4|ext.w|d0
0017A6|move.w|d0, -(a7)
0017A8|jsr|$147c.l
0017AE|addq.w|#$2, a7
0017B0|bra.b|$179e
0017B2|move.w|d7, -(a7)
0017B4|jsr|$147c.l
0017BA|addq.w|#$2, a7
0017BC|addq.l|#$1, a4
0017BE|bra.b|$176e
0017C0|clr.w|-(a7)
0017C2|jsr|$147c.l
0017C8|addq.w|#$2, a7
0017CA|addq.w|#$1, $5d3e.l
0017D0|move.w|$5d3e.l, d1
0017D6|muls.w|#$14, d1
0017DA|movea.l|d1, a1
0017DC|adda.l|#$5d40, a1
0017E2|move.w|$5d3e.l, d1
0017E8|muls.w|#$14, d1
0017EC|movea.l|d1, a0
0017EE|adda.l|#$5d44, a0
0017F4|move.l|(a0), d0
0017F6|move.l|d0, (a1)
0017F8|cmpi.w|#$1d, $5d3e.l
001800|blt.b|$186e
001802|move.w|$5d3e.l, -(a7)
001808|move.l|#$4f8e, -(a7)
00180E|jsr|$245c.l
001814|addq.w|#$6, a7
001816|move.w|$5d3e.l, d0
00181C|muls.w|#$14, d0
001820|movea.l|d0, a0
001822|adda.l|#$5d44, a0
001828|move.l|(a0), -(a7)
00182A|jsr|$15c6.l
001830|addq.w|#$4, a7
001832|moveq|#$1, d7
001834|cmp.w|$5d3e.l, d7
00183A|bgt.b|$1868
00183C|move.w|d7, d0
00183E|muls.w|#$14, d0
001842|movea.l|d0, a0
001844|adda.l|#$5d44, a0
00184A|move.l|(a0), -(a7)
00184C|jsr|$286e.l
001852|addq.w|#$4, a7
001854|move.w|d7, d0
001856|muls.w|#$14, d0
00185A|movea.l|d0, a0
00185C|adda.l|#$5d44, a0
001862|clr.l|(a0)
001864|addq.w|#$1, d7
001866|bra.b|$1834
001868|clr.w|$5d3e.l
00186E|movem.l|-$16(a6), d7/a3-a5
001874|unlk|a6
001876|rts|
001878|link.w|a6, #$0
00187C|move.w|$5380.l, -(a7)
001882|jsr|$188e.l
001888|addq.w|#$2, a7
00188A|unlk|a6
00188C|rts|
00188E|link.w|a6, #$fff8
001892|movem.l|d6-d7, (a7)
001896|move.w|$8(a6), d7
00189A|move.w|d7, d0
00189C|ext.l|d0
00189E|divs.w|#$a, d0
0018A2|move.w|d0, d6
0018A4|beq.b|$18b0
0018A6|move.w|d6, -(a7)
0018A8|jsr|$188e.l
0018AE|addq.w|#$2, a7
0018B0|move.w|d7, d0
0018B2|ext.l|d0
0018B4|divs.w|#$a, d0
0018B8|swap|d0
0018BA|addi.w|#$30, d0
0018BE|move.w|d0, -(a7)
0018C0|jsr|$147c.l
0018C6|addq.w|#$2, a7
0018C8|movem.l|-$8(a6), d6-d7
0018CE|unlk|a6
0018D0|rts|
0018D2|link.w|a6, #$fff8
0018D6|movem.l|d7/a5, (a7)
0018DA|moveq|#$22, d0
0018DC|move.w|d0, -(a7)
0018DE|jsr|$147c.l
0018E4|addq.w|#$2, a7
0018E6|movea.l|#$5382, a5
0018EC|move.b|(a5)+, d0
0018EE|ext.w|d0
0018F0|move.w|d0, d7
0018F2|beq.b|$1900
0018F4|move.w|d7, -(a7)
0018F6|jsr|$147c.l
0018FC|addq.w|#$2, a7
0018FE|bra.b|$18ec
001900|moveq|#$22, d0
001902|move.w|d0, -(a7)
001904|jsr|$147c.l
00190A|addq.w|#$2, a7
00190C|movem.l|-$8(a6), d7/a5
001912|unlk|a6
001914|rts|
001916|link.w|a6, #$fff8
00191A|movem.l|d7/a5, (a7)
00191E|move.w|$8(a6), d7
001922|move.w|$5d3e.l, d0
001928|muls.w|#$14, d0
00192C|addi.l|#$5d40, d0
001932|movea.l|d0, a5
001934|move.w|$8(a5), d0
001938|addq.w|#$1, $8(a5)
00193C|movea.w|d0, a0
00193E|adda.l|a5, a0
001940|move.b|d7, $a(a0)
001944|cmpi.w|#$a, d7
001948|bne.b|$1950
00194A|subq.w|#$1, $5380.l
001950|movem.l|-$8(a6), d7/a5
001956|unlk|a6
001958|rts|
00195A|link.w|a6, #$ff22
00195E|movem.l|d5-d7/a4-a5, (a7)
001962|clr.w|d5
001964|move.w|$5d3e.l, d0
00196A|muls.w|#$14, d0
00196E|addi.l|#$5d40, d0
001974|movea.l|d0, a5
001976|tst.w|$8(a5)
00197A|beq.b|$1992
00197C|subq.w|#$1, $8(a5)
001980|move.w|$8(a5), d0
001984|movea.w|d0, a0
001986|adda.l|a5, a0
001988|move.b|$a(a0), d0
00198C|ext.w|d0
00198E|move.w|d0, d7
001990|bra.b|$1a0a
001992|tst.w|$5d3e.l
001998|beq.b|$19d4
00199A|movea.l|(a5), a0
00199C|addq.l|#$1, (a5)
00199E|move.b|(a0), d0
0019A0|ext.w|d0
0019A2|move.w|d0, d7
0019A4|bne.b|$19be
0019A6|move.l|$4(a5), -(a7)
0019AA|jsr|$286e.l
0019B0|addq.w|#$4, a7
0019B2|clr.l|$4(a5)
0019B6|subq.w|#$1, $5d3e.l
0019BC|bra.b|$1964
0019BE|cmpi.w|#$a, d7
0019C2|bne.b|$1a0a
0019C4|subq.w|#$1, $5380.l
0019CA|moveq|#$1, d0
0019CC|move.w|d0, $60dc.l
0019D2|bra.b|$1a0a
0019D4|move.l|$5374.l, -(a7)
0019DA|jsr|$2e32.l
0019E0|addq.w|#$4, a7
0019E2|move.w|d0, d7
0019E4|cmpi.w|#$ffff, d0
0019E8|bne.b|$1a0a
0019EA|tst.l|$5f98.l
0019F0|beq.b|$1a0a
0019F2|jsr|$1bd0.l
0019F8|move.w|$60e2.l, -(a7)
0019FE|jsr|$224e.l
001A04|addq.w|#$2, a7
001A06|bra.w|$1964
001A0A|cmpi.w|#$a, d7
001A0E|bne.b|$1a18
001A10|addq.w|#$1, $5380.l
001A16|bra.b|$1a30
001A18|cmpi.w|#$2f, d7
001A1C|bne.b|$1a30
001A1E|tst.w|$60da.l
001A24|bne.b|$1a30
001A26|tst.w|d5
001A28|bne.b|$1a30
001A2A|addq.w|#$1, d5
001A2C|bra.w|$1964
001A30|tst.w|d5
001A32|beq.b|$1a4c
001A34|clr.w|d5
001A36|cmpi.w|#$2a, d7
001A3A|beq.b|$1a52
001A3C|move.w|d7, -(a7)
001A3E|jsr|$1916.l
001A44|addq.w|#$2, a7
001A46|moveq|#$2f, d0
001A48|bra.w|$1bc6
001A4C|move.w|d7, d0
001A4E|bra.w|$1bc6
001A52|move.w|$60e4.l, d0
001A58|addq.w|#$1, $60e4.l
001A5E|tst.w|d0
001A60|beq.b|$1a84
001A62|move.l|#$4fb1, -(a7)
001A68|jsr|$2480.l
001A6E|addq.w|#$4, a7
001A70|tst.w|$60de.l
001A76|bne.w|$1bc4
001A7A|subq.w|#$1, $60e4.l
001A80|bra.w|$1bc4
001A84|clr.w|d6
001A86|jsr|$195a.l
001A8C|move.w|d0, d7
001A8E|cmpi.w|#$20, d0
001A92|beq.b|$1aa0
001A94|cmpi.w|#$9, d7
001A98|beq.b|$1aa0
001A9A|cmpi.w|#$a, d7
001A9E|bne.b|$1aba
001AA0|tst.w|$60e0.l
001AA6|bne.b|$1a86
001AA8|cmpi.w|#$a, d7
001AAC|bne.b|$1a86
001AAE|move.w|d7, -(a7)
001AB0|jsr|$22cc.l
001AB6|addq.w|#$2, a7
001AB8|bra.b|$1a86
001ABA|tst.w|$60e0.l
001AC0|bne.w|$1ba6
001AC4|movea.w|d7, a0
001AC6|adda.l|#$4c38, a0
001ACC|cmpi.b|#$32, (a0)
001AD0|bne.w|$1ba6
001AD4|cmpi.w|#$41, d7
001AD8|blt.w|$1ba6
001ADC|cmpi.w|#$5a, d7
001AE0|bgt.w|$1ba6
001AE4|move.w|d7, -(a7)
001AE6|pea.l|-$ca(a6)
001AEA|jsr|$10b4.l
001AF0|addq.w|#$6, a7
001AF2|lea.l|-$ca(a6), a4
001AF6|tst.b|(a4)
001AF8|beq.b|$1b2e
001AFA|move.b|(a4), d0
001AFC|ext.w|d0
001AFE|movea.w|d0, a0
001B00|adda.l|#$4c38, a0
001B06|cmpi.b|#$32, (a0)
001B0A|bne.b|$1b18
001B0C|cmpi.b|#$41, (a4)
001B10|blt.b|$1b18
001B12|cmpi.b|#$5a, (a4)
001B16|ble.b|$1b2a
001B18|move.b|(a4), d0
001B1A|ext.w|d0
001B1C|movea.w|d0, a0
001B1E|adda.l|#$4c38, a0
001B24|cmpi.b|#$33, (a0)
001B28|bne.b|$1b2e
001B2A|addq.l|#$1, a4
001B2C|bra.b|$1af6
001B2E|tst.b|(a4)
001B30|bne.b|$1b4e
001B32|moveq|#$1, d6
001B34|move.l|#$4fc0, -(a7)
001B3A|jsr|$15c6.l
001B40|addq.w|#$4, a7
001B42|pea.l|-$ca(a6)
001B46|jsr|$15c6.l
001B4C|addq.w|#$4, a7
001B4E|jsr|$195a.l
001B54|move.w|d0, d7
001B56|cmpi.w|#$2a, d0
001B5A|beq.b|$1b90
001B5C|cmpi.w|#$ffff, d7
001B60|bne.b|$1b74
001B62|move.l|#$4d20, -(a7)
001B68|jsr|$245c.l
001B6E|addq.w|#$4, a7
001B70|moveq|#$ff, d0
001B72|bra.b|$1bc6
001B74|cmpi.w|#$a, d7
001B78|bne.b|$1b82
001B7A|tst.w|$60e0.l
001B80|beq.b|$1b86
001B82|tst.w|d6
001B84|beq.b|$1b4e
001B86|move.w|d7, -(a7)
001B88|jsr|$22cc.l
001B8E|bra.b|$1bae
001B90|jsr|$195a.l
001B96|move.w|d0, d7
001B98|cmpi.w|#$2f, d0
001B9C|bne.b|$1ba6
001B9E|subq.w|#$1, $60e4.l
001BA4|beq.b|$1bb2
001BA6|move.w|d7, -(a7)
001BA8|jsr|$1916.l
001BAE|addq.w|#$2, a7
001BB0|bra.b|$1b4e
001BB2|tst.w|d6
001BB4|beq.b|$1bc4
001BB6|move.l|#$4fc3, -(a7)
001BBC|jsr|$15c6.l
001BC2|addq.w|#$4, a7
001BC4|moveq|#$20, d0
001BC6|movem.l|-$de(a6), d5-d7/a4-a5
001BCC|unlk|a6
001BCE|rts|
001BD0|link.w|a6, #$fffc
001BD4|movem.l|a5, (a7)
001BD8|movea.l|$5f98.l, a5
001BDE|move.l|a5, d0
001BE0|bne.b|$1bf0
001BE2|move.l|#$4fc6, -(a7)
001BE8|jsr|$262e.l
001BEE|addq.w|#$4, a7
001BF0|move.l|(a5), $5f98.l
001BF6|move.l|$5374.l, -(a7)
001BFC|jsr|$32e6.l
001C02|addq.w|#$4, a7
001C04|move.l|$4(a5), $5374.l
001C0C|move.w|$8(a5), $5380.l
001C14|pea.l|$a(a5)
001C18|move.l|#$5382, -(a7)
001C1E|jsr|$2934.l
001C24|addq.w|#$8, a7
001C26|move.l|a5, -(a7)
001C28|jsr|$286e.l
001C2E|addq.w|#$4, a7
001C30|movem.l|-$4(a6), a5
001C36|unlk|a6
001C38|rts|
001C3A|link.w|a6, #$ff9e
001C3E|movem.l|d7/a4-a5, (a7)
001C42|clr.w|-$52(a6)
001C46|lea.l|-$28(a6), a5
001C4A|moveq|#$5, d0
001C4C|move.b|d0, (a5)
001C4E|move.b|$4c1d.l, d0
001C54|ext.w|d0
001C56|move.b|d0, $1(a5)
001C5A|lea.l|-$50(a6), a4
001C5E|jsr|$1f2c.l
001C64|move.w|d0, d7
001C66|cmpi.w|#$b, d0
001C6A|bne.b|$1c74
001C6C|tst.w|-$52(a6)
001C70|bne.b|$1c74
001C72|moveq|#$7, d7
001C74|cmpi.w|#$6, d7
001C78|bne.b|$1cbc
001C7A|move.l|a6, d0
001C7C|move.l|d0, -(a7)
001C7E|move.w|#$2a, d0
001C82|ext.l|d0
001C84|sub.l|d0, (a7)
001C86|move.l|(a7)+, d0
001C88|cmp.l|a4, d0
001C8A|bhi.b|$1ca0
001C8C|move.l|#$4cd2, -(a7)
001C92|jsr|$2208.l
001C98|addq.w|#$4, a7
001C9A|clr.w|d0
001C9C|bra.w|$1df0
001CA0|move.w|$60d2.l, (a4)+
001CA6|tst.w|-$52(a6)
001CAA|beq.b|$1cb4
001CAC|move.l|#$4fd9, -(a7)
001CB2|bra.b|$1c92
001CB4|moveq|#$1, d0
001CB6|move.w|d0, -$52(a6)
001CBA|bra.b|$1c5e
001CBC|tst.w|d7
001CBE|bne.b|$1cce
001CC0|tst.w|-$52(a6)
001CC4|bne.b|$1d2c
001CC6|move.l|#$4fec, -(a7)
001CCC|bra.b|$1c92
001CCE|cmpi.w|#$a, d7
001CD2|blt.b|$1ce8
001CD4|tst.w|-$52(a6)
001CD8|bne.b|$1ce2
001CDA|move.l|#$4d0c, -(a7)
001CE0|bra.b|$1c92
001CE2|clr.w|-$52(a6)
001CE6|bra.b|$1d2c
001CE8|cmpi.w|#$7, d7
001CEC|blt.b|$1cfc
001CEE|cmpi.w|#$9, d7
001CF2|bgt.b|$1cfc
001CF4|tst.w|-$52(a6)
001CF8|beq.b|$1ce2
001CFA|bra.b|$1cda
001CFC|cmpi.w|#$1, d7
001D00|bne.b|$1d10
001D02|tst.w|-$52(a6)
001D06|beq.b|$1d2c
001D08|move.l|#$4ffe, -(a7)
001D0E|bra.b|$1c92
001D10|cmpi.w|#$2, d7
001D14|bne.b|$1d2c
001D16|tst.w|-$52(a6)
001D1A|bne.b|$1d26
001D1C|move.l|#$500c, -(a7)
001D22|bra.w|$1c92
001D26|moveq|#$1, d0
001D28|move.w|d0, -$52(a6)
001D2C|movea.w|d7, a0
001D2E|adda.l|#$4c18, a0
001D34|move.b|(a0), d0
001D36|ext.w|d0
001D38|move.w|d0, -$56(a6)
001D3C|move.b|$1(a5), d1
001D40|ext.w|d1
001D42|move.w|-$56(a6), d0
001D46|cmp.w|d1, d0
001D48|ble.b|$1d82
001D4A|cmpi.w|#$1, d7
001D4E|bne.b|$1d5c
001D50|move.b|$4c1a.l, d0
001D56|ext.w|d0
001D58|move.w|d0, -$56(a6)
001D5C|move.l|a6, d0
001D5E|move.l|d0, -(a7)
001D60|move.w|#$2, d0
001D64|ext.l|d0
001D66|sub.l|d0, (a7)
001D68|move.l|(a7)+, d0
001D6A|cmp.l|a5, d0
001D6C|bls.w|$1c8c
001D70|addq.l|#$2, a5
001D72|movea.l|a5, a0
001D74|move.b|d7, (a0)
001D76|move.w|-$56(a6), d0
001D7A|move.b|d0, $1(a5)
001D7E|bra.w|$1c5e
001D82|movea.l|a5, a0
001D84|subq.l|#$2, a5
001D86|move.b|(a0), d0
001D88|ext.w|d0
001D8A|move.w|d0, -$54(a6)
001D8E|movea.l|#$4a44, a0
001D94|move.w|#$3, d1
001D98|bra.b|$1d9c
001D9A|addq.w|#$4, a0
001D9C|cmp.w|(a0)+, d0
001D9E|dbeq|d1, $1d9a
001DA2|movea.l|(a0), a0
001DA4|jmp|(a0)
001DA6|bra.b|$1d3c
001DA8|tst.w|d7
001DAA|bne.b|$1db0
001DAC|move.w|-(a4), d0
001DAE|bra.b|$1df0
001DB0|addq.l|#$2, a5
001DB2|bra.w|$1c5e
001DB6|cmpi.w|#$2, d7
001DBA|beq.w|$1c5e
001DBE|move.l|#$501a, -(a7)
001DC4|bra.w|$1c92
001DC8|movea.l|a5, a0
001DCA|subq.l|#$2, a5
001DCC|cmpi.b|#$1d, (a0)
001DD0|beq.b|$1ddc
001DD2|move.l|#$4cf4, -(a7)
001DD8|bra.w|$1c92
001DDC|move.w|-$54(a6), -(a7)
001DE0|move.l|a4, -(a7)
001DE2|jsr|$1dfa.l
001DE8|addq.w|#$6, a7
001DEA|movea.l|d0, a4
001DEC|bra.w|$1d3c
001DF0|movem.l|-$62(a6), d7/a4-a5
001DF6|unlk|a6
001DF8|rts|
001DFA|link.w|a6, #$fff4
001DFE|movem.l|d6-d7/a5, (a7)
001E02|movea.l|$8(a6), a5
001E06|cmpi.w|#$a, $c(a6)
001E0C|blt.b|$1e10
001E0E|move.w|-(a5), d6
001E10|move.w|-(a5), d7
001E12|move.w|$c(a6), d0
001E16|cmpi.w|#$1e, d0
001E1A|bhi.w|$1efe
001E1E|lsl.w|#$2, d0
001E20|movea.w|d0, a0
001E22|adda.l|#$4a5c, a0
001E28|movea.l|(a0), a0
001E2A|jmp|(a0)
001E2C|bra.w|$1f1e
001E30|move.w|d7, d0
001E32|not.w|d0
001E34|move.w|d0, d7
001E36|bra.w|$1f1e
001E3A|tst.w|d7
001E3C|bne.b|$1e42
001E3E|moveq|#$1, d0
001E40|bra.b|$1e34
001E42|clr.w|d0
001E44|bra.b|$1e34
001E46|move.w|d7, d0
001E48|neg.w|d0
001E4A|bra.b|$1e34
001E4C|move.w|d6, d7
001E4E|bra.w|$1f1e
001E52|add.w|d6, d7
001E54|bra.w|$1f1e
001E58|sub.w|d6, d7
001E5A|bra.w|$1f1e
001E5E|move.w|d7, d0
001E60|muls.w|d6, d0
001E62|bra.b|$1e34
001E64|tst.w|d6
001E66|bne.b|$1e72
001E68|move.l|#$5031, -(a7)
001E6E|bra.w|$1f14
001E72|move.w|d7, d0
001E74|ext.l|d0
001E76|divs.w|d6, d0
001E78|bra.b|$1e34
001E7A|tst.w|d6
001E7C|bne.b|$1e88
001E7E|move.l|#$5040, -(a7)
001E84|bra.w|$1f14
001E88|move.w|d7, d0
001E8A|ext.l|d0
001E8C|divs.w|d6, d0
001E8E|swap|d0
001E90|bra.b|$1e34
001E92|and.w|d6, d7
001E94|bra.w|$1f1e
001E98|or.w|d6, d7
001E9A|bra.w|$1f1e
001E9E|tst.w|d7
001EA0|beq.b|$1e42
001EA2|tst.w|d6
001EA4|beq.b|$1e42
001EA6|bra.b|$1e3e
001EA8|tst.w|d7
001EAA|bne.b|$1e3e
001EAC|bra.b|$1ea2
001EAE|move.w|d6, d0
001EB0|eor.w|d0, d7
001EB2|bra.b|$1f1e
001EB4|lsl.w|d6, d7
001EB6|bra.b|$1f1e
001EB8|asr.w|d6, d7
001EBA|bra.b|$1f1e
001EBC|cmp.w|d7, d6
001EBE|bra.w|$1e3c
001EC2|cmp.w|d7, d6
001EC4|bra.b|$1ea4
001EC6|cmp.w|d7, d6
001EC8|ble.w|$1e42
001ECC|bra.w|$1e3e
001ED0|cmp.w|d7, d6
001ED2|blt.w|$1e42
001ED6|bra.w|$1e3e
001EDA|cmp.w|d7, d6
001EDC|bge.w|$1e42
001EE0|bra.w|$1e3e
001EE4|cmp.w|d7, d6
001EE6|bgt.w|$1e42
001EEA|bra.w|$1e3e
001EEE|tst.w|-(a5)
001EF0|beq.b|$1ef8
001EF2|move.w|d7, d0
001EF4|bra.w|$1e34
001EF8|move.w|d6, d0
001EFA|bra.w|$1e34
001EFE|cmpi.w|#$1d, $c(a6)
001F04|bne.b|$1f0e
001F06|move.l|#$4cf4, -(a7)
001F0C|bra.b|$1f14
001F0E|move.l|#$504d, -(a7)
001F14|jsr|$2208.l
001F1A|addq.w|#$4, a7
001F1C|clr.w|d7
001F1E|move.w|d7, (a5)+
001F20|move.l|a5, d0
001F22|movem.l|-$c(a6), d6-d7/a5
001F28|unlk|a6
001F2A|rts|
001F2C|link.w|a6, #$ffec
001F30|movem.l|d5-d7/a5, (a7)
001F34|clr.w|$60d2.l
001F3A|jsr|$108c.l
001F40|move.w|d0, d7
001F42|cmpi.w|#$ffff, d0
001F46|beq.b|$1f50
001F48|cmpi.w|#$a, d7
001F4C|bne.w|$2126
001F50|move.w|d7, -(a7)
001F52|jsr|$1916.l
001F58|addq.w|#$2, a7
001F5A|clr.w|d0
001F5C|bra.w|$213c
001F60|movea.w|d7, a0
001F62|adda.l|#$4c38, a0
001F68|move.b|(a0), d0
001F6A|ext.w|d0
001F6C|move.w|d0, d5
001F6E|cmpi.w|#$4, d0
001F72|bne.b|$1f84
001F74|move.l|#$4ce6, -(a7)
001F7A|jsr|$2208.l
001F80|addq.w|#$4, a7
001F82|bra.b|$1f5a
001F84|cmpi.w|#$21, d7
001F88|bne.b|$1fae
001F8A|jsr|$195a.l
001F90|move.w|d0, d6
001F92|cmpi.w|#$3d, d0
001F96|bne.b|$1f9e
001F98|move.w|d5, d0
001F9A|bra.w|$213c
001F9E|move.w|d6, -(a7)
001FA0|jsr|$1916.l
001FA6|addq.w|#$2, a7
001FA8|moveq|#$9, d0
001FAA|bra.w|$213c
001FAE|cmpi.w|#$3d, d7
001FB2|bne.b|$1fce
001FB4|jsr|$195a.l
001FBA|move.w|d0, d6
001FBC|cmpi.w|#$3d, d0
001FC0|beq.b|$1f98
001FC2|move.w|d6, -(a7)
001FC4|jsr|$1916.l
001FCA|addq.w|#$2, a7
001FCC|bra.b|$1f74
001FCE|cmpi.w|#$3e, d7
001FD2|beq.b|$1fda
001FD4|cmpi.w|#$3c, d7
001FD8|bne.b|$2022
001FDA|jsr|$195a.l
001FE0|move.w|d0, d1
001FE2|move.w|d1, d6
001FE4|move.w|d7, d0
001FE6|cmp.w|d1, d0
001FE8|bne.b|$1ffc
001FEA|cmpi.w|#$3c, d7
001FEE|bne.b|$1ff6
001FF0|moveq|#$f, d0
001FF2|bra.w|$213c
001FF6|moveq|#$10, d0
001FF8|bra.w|$213c
001FFC|cmpi.w|#$3d, d6
002000|bne.b|$2014
002002|cmpi.w|#$3c, d7
002006|bne.b|$200e
002008|moveq|#$16, d0
00200A|bra.w|$213c
00200E|moveq|#$18, d0
002010|bra.w|$213c
002014|move.w|d6, -(a7)
002016|jsr|$1916.l
00201C|addq.w|#$2, a7
00201E|bra.w|$1f98
002022|cmpi.w|#$11, d5
002026|beq.b|$202e
002028|cmpi.w|#$12, d5
00202C|bne.b|$205a
00202E|jsr|$195a.l
002034|move.w|d0, d6
002036|movea.w|d0, a0
002038|adda.l|#$4c38, a0
00203E|move.b|(a0), d1
002040|ext.w|d1
002042|move.w|d5, d0
002044|cmp.w|d1, d0
002046|bne.b|$2014
002048|cmpi.w|#$11, d5
00204C|bne.b|$2054
00204E|moveq|#$1a, d0
002050|bra.w|$213c
002054|moveq|#$1b, d0
002056|bra.w|$213c
00205A|cmpi.w|#$32, d5
00205E|bne.b|$20a8
002060|move.w|d7, -(a7)
002062|move.l|#$53d8, -(a7)
002068|jsr|$10b4.l
00206E|addq.w|#$6, a7
002070|movea.l|d0, a5
002072|move.l|a5, d0
002074|beq.w|$213a
002078|cmpi.b|#$2, $6(a5)
00207E|bgt.w|$213a
002082|move.l|$8(a5), -(a7)
002086|move.l|#$53d8, -(a7)
00208C|jsr|$28fc.l
002092|addq.w|#$8, a7
002094|tst.w|d0
002096|beq.w|$213a
00209A|move.l|a5, -(a7)
00209C|jsr|$15f0.l
0020A2|addq.w|#$4, a7
0020A4|bra.w|$1f3a
0020A8|cmpi.w|#$33, d5
0020AC|bne.w|$1f98
0020B0|moveq|#$a, d0
0020B2|move.w|d0, -$2(a6)
0020B6|cmpi.w|#$30, d7
0020BA|bne.b|$20e0
0020BC|jsr|$2222.l
0020C2|move.w|d0, d7
0020C4|cmpi.w|#$78, d0
0020C8|bne.b|$20da
0020CA|moveq|#$10, d0
0020CC|move.w|d0, -$2(a6)
0020D0|jsr|$2222.l
0020D6|move.w|d0, d7
0020D8|bra.b|$20e0
0020DA|moveq|#$8, d0
0020DC|move.w|d0, -$2(a6)
0020E0|cmpi.w|#$61, d7
0020E4|blt.b|$20ee
0020E6|move.w|d7, d0
0020E8|subi.w|#$57, d0
0020EC|bra.b|$20f4
0020EE|move.w|d7, d0
0020F0|subi.w|#$30, d0
0020F4|move.w|d0, -$4(a6)
0020F8|blt.b|$211a
0020FA|move.w|-$4(a6), d0
0020FE|cmp.w|-$2(a6), d0
002102|bge.b|$211a
002104|move.w|$60d2.l, d0
00210A|muls.w|-$2(a6), d0
00210E|add.w|-$4(a6), d0
002112|move.w|d0, $60d2.l
002118|bra.b|$20d0
00211A|move.w|d7, -(a7)
00211C|jsr|$1916.l
002122|addq.w|#$2, a7
002124|bra.b|$213a
002126|cmpi.w|#$27, d7
00212A|bne.w|$1f60
00212E|jsr|$2146.l
002134|move.w|d0, $60d2.l
00213A|moveq|#$6, d0
00213C|movem.l|-$14(a6), d5-d7/a5
002142|unlk|a6
002144|rts|
002146|link.w|a6, #$fff4
00214A|movem.l|d5-d7, (a7)
00214E|jsr|$195a.l
002154|move.w|d0, d7
002156|cmpi.w|#$5c, d0
00215A|bne.w|$21f6
00215E|jsr|$195a.l
002164|move.w|d0, d7
002166|movea.l|#$4ad8, a0
00216C|move.w|#$5, d1
002170|bra.b|$2174
002172|addq.w|#$4, a0
002174|cmp.w|(a0)+, d0
002176|dbeq|d1, $2172
00217A|movea.l|(a0), a0
00217C|jmp|(a0)
00217E|bra.b|$21de
002180|moveq|#$8, d5
002182|bra.b|$21de
002184|moveq|#$c, d5
002186|bra.b|$21de
002188|moveq|#$a, d5
00218A|bra.b|$21de
00218C|moveq|#$d, d5
00218E|bra.b|$21de
002190|moveq|#$9, d5
002192|bra.b|$21de
002194|cmpi.w|#$30, d7
002198|blt.b|$21dc
00219A|cmpi.w|#$37, d7
00219E|bgt.b|$21dc
0021A0|moveq|#$3, d6
0021A2|clr.w|d5
0021A4|cmpi.w|#$30, d7
0021A8|blt.b|$21d0
0021AA|cmpi.w|#$37, d7
0021AE|bgt.b|$21d0
0021B0|move.w|d6, d0
0021B2|subq.w|#$1, d6
0021B4|tst.w|d0
0021B6|ble.b|$21d0
0021B8|move.w|d5, d1
0021BA|lsl.w|#$3, d1
0021BC|move.w|d7, d0
0021BE|add.w|d1, d0
0021C0|subi.w|#$30, d0
0021C4|move.w|d0, d5
0021C6|jsr|$195a.l
0021CC|move.w|d0, d7
0021CE|bra.b|$21a4
0021D0|move.w|d7, -(a7)
0021D2|jsr|$1916.l
0021D8|addq.w|#$2, a7
0021DA|bra.b|$21de
0021DC|move.w|d7, d5
0021DE|jsr|$195a.l
0021E4|move.w|d0, d7
0021E6|cmpi.w|#$27, d0
0021EA|beq.b|$21f2
0021EC|cmpi.w|#$a, d7
0021F0|bne.b|$21de
0021F2|move.w|d5, d0
0021F4|bra.b|$21fe
0021F6|cmpi.w|#$27, d7
0021FA|bne.b|$21dc
0021FC|clr.w|d0
0021FE|movem.l|-$c(a6), d5-d7
002204|unlk|a6
002206|rts|
002208|link.w|a6, #$0
00220C|move.l|$8(a6), -(a7)
002210|move.l|#$5058, -(a7)
002216|jsr|$245c.l
00221C|addq.w|#$8, a7
00221E|unlk|a6
002220|rts|
002222|link.w|a6, #$fffc
002226|movem.l|d7, (a7)
00222A|jsr|$195a.l
002230|move.w|d0, d7
002232|cmpi.w|#$41, d0
002236|blt.b|$2242
002238|cmpi.w|#$5a, d7
00223C|bgt.b|$2242
00223E|ori.w|#$20, d7
002242|move.w|d7, d0
002244|movem.l|-$4(a6), d7
00224A|unlk|a6
00224C|rts|
00224E|link.w|a6, #$0
002252|tst.w|$60e0.l
002258|bne.b|$22b4
00225A|move.w|$5380.l, -(a7)
002260|move.l|#$5062, -(a7)
002266|move.l|$5378.l, -(a7)
00226C|jsr|$2992.l
002272|lea.l|$a(a7), a7
002276|tst.b|$5382.l
00227C|beq.b|$22a8
00227E|tst.w|$8(a6)
002282|bne.b|$228c
002284|tst.l|$5f98.l
00228A|beq.b|$22a8
00228C|move.l|#$5382, -(a7)
002292|move.l|#$5066, -(a7)
002298|move.l|$5378.l, -(a7)
00229E|jsr|$2992.l
0022A4|lea.l|$c(a7), a7
0022A8|moveq|#$a, d0
0022AA|move.w|d0, -(a7)
0022AC|jsr|$22cc.l
0022B2|addq.w|#$2, a7
0022B4|unlk|a6
0022B6|rts|
0022B8|link.w|a6, #$0
0022BC|move.w|$8(a6), -(a7)
0022C0|jsr|$22cc.l
0022C6|addq.w|#$2, a7
0022C8|unlk|a6
0022CA|rts|
0022CC|link.w|a6, #$fff8
0022D0|movem.l|d6-d7, (a7)
0022D4|move.w|$8(a6), d7
0022D8|tst.w|$4d40.l
0022DE|bne.w|$2436
0022E2|move.w|d7, d6
0022E4|tst.w|$60ee.l
0022EA|beq.b|$230c
0022EC|cmpi.w|#$2f, d7
0022F0|bne.w|$2436
0022F4|cmpi.w|#$2a, $60e6.l
0022FC|bne.w|$2436
002300|clr.w|d6
002302|clr.w|$60ee.l
002308|bra.w|$2436
00230C|tst.w|$60f0.l
002312|beq.b|$234a
002314|cmp.w|$60f0.l, d7
00231A|bne.b|$2330
00231C|cmpi.w|#$5c, $60e6.l
002324|beq.b|$2330
002326|clr.w|$60f0.l
00232C|bra.w|$2436
002330|cmpi.w|#$5c, d7
002334|bne.w|$2436
002338|cmpi.w|#$5c, $60e6.l
002340|bne.w|$2436
002344|clr.w|d6
002346|bra.w|$2436
00234A|move.w|d7, d0
00234C|movea.l|#$4afc, a0
002352|move.w|#$7, d1
002356|bra.b|$235a
002358|addq.w|#$4, a0
00235A|cmp.w|(a0)+, d0
00235C|dbeq|d1, $2358
002360|movea.l|(a0), a0
002362|jmp|(a0)
002364|bra.w|$2436
002368|addq.w|#$1, $60ea.l
00236E|bra.w|$23fa
002372|tst.w|$60ea.l
002378|beq.b|$2382
00237A|subq.w|#$1, $60ea.l
002380|bra.b|$23fa
002382|move.l|#$506a, -(a7)
002388|jsr|$245c.l
00238E|addq.w|#$4, a7
002390|bra.b|$23fa
002392|cmpi.w|#$2f, $60e6.l
00239A|bne.w|$2436
00239E|addq.w|#$1, $60ee.l
0023A4|bra.b|$2344
0023A6|move.w|d7, $60f0.l
0023AC|bra.w|$2436
0023B0|tst.w|$60ee.l
0023B6|beq.b|$23c6
0023B8|move.l|#$5076, -(a7)
0023BE|jsr|$245c.l
0023C4|addq.w|#$4, a7
0023C6|tst.w|$60f0.l
0023CC|beq.b|$23dc
0023CE|move.l|#$508c, -(a7)
0023D4|jsr|$245c.l
0023DA|addq.w|#$4, a7
0023DC|tst.w|$60ea.l
0023E2|beq.b|$23fa
0023E4|move.l|#$50a2, -(a7)
0023EA|jsr|$245c.l
0023F0|addq.w|#$4, a7
0023F2|subq.w|#$1, $60ea.l
0023F8|bra.b|$23dc
0023FA|tst.w|$60e8.l
002400|beq.b|$2418
002402|move.l|#$50ae, -(a7)
002408|jsr|$245c.l
00240E|addq.w|#$4, a7
002410|subq.w|#$1, $60e8.l
002416|bra.b|$23fa
002418|tst.w|$60ec.l
00241E|beq.b|$2436
002420|move.l|#$50ba, -(a7)
002426|jsr|$245c.l
00242C|addq.w|#$4, a7
00242E|subq.w|#$1, $60ec.l
002434|bra.b|$2418
002436|move.w|d6, $60e6.l
00243C|cmpi.w|#$ffff, d7
002440|beq.b|$2452
002442|move.l|$5378.l, -(a7)
002448|move.w|d7, -(a7)
00244A|jsr|$2e78.l
002450|addq.w|#$6, a7
002452|movem.l|-$8(a6), d6-d7
002458|unlk|a6
00245A|rts|
00245C|link.w|a6, #$0
002460|clr.w|-(a7)
002462|clr.l|-(a7)
002464|pea.l|$c(a6)
002468|move.l|$8(a6), -(a7)
00246C|jsr|$24f4.l
002472|lea.l|$e(a7), a7
002476|addq.w|#$1, $50c6.l
00247C|unlk|a6
00247E|rts|
002480|link.w|a6, #$0
002484|clr.w|-(a7)
002486|move.l|#$50cc, -(a7)
00248C|pea.l|$c(a6)
002490|move.l|$8(a6), -(a7)
002494|jsr|$24f4.l
00249A|lea.l|$e(a7), a7
00249E|unlk|a6
0024A0|rts|
0024A2|link.w|a6, #$0
0024A6|clr.w|-(a7)
0024A8|move.l|#$50d4, -(a7)
0024AE|pea.l|$c(a6)
0024B2|move.l|$8(a6), -(a7)
0024B6|jsr|$24f4.l
0024BC|lea.l|$e(a7), a7
0024C0|unlk|a6
0024C2|rts|
0024C4|link.w|a6, #$0
0024C8|moveq|#$1, d0
0024CA|move.w|d0, -(a7)
0024CC|move.l|#$50db, -(a7)
0024D2|pea.l|$c(a6)
0024D6|move.l|$8(a6), -(a7)
0024DA|jsr|$24f4.l
0024E0|lea.l|$e(a7), a7
0024E4|moveq|#$2, d0
0024E6|move.w|d0, -(a7)
0024E8|jsr|$36e8.l
0024EE|addq.w|#$2, a7
0024F0|unlk|a6
0024F2|rts|
0024F4|link.w|a6, #$fffc
0024F8|movem.l|d7, (a7)
0024FC|move.b|$53d3.l, d0
002502|ext.w|d0
002504|andi.w|#$40, d0
002508|bne.w|$2624
00250C|tst.w|$5380.l
002512|beq.b|$2528
002514|move.w|$5380.l, -(a7)
00251A|move.l|#$50e7, -(a7)
002520|jsr|$2978.l
002526|addq.w|#$6, a7
002528|tst.b|$5382.l
00252E|beq.b|$2544
002530|move.l|#$5382, -(a7)
002536|move.l|#$50ec, -(a7)
00253C|jsr|$2978.l
002542|addq.w|#$8, a7
002544|tst.w|$14(a6)
002548|beq.b|$2566
00254A|tst.l|$50c8.l
002550|beq.b|$2566
002552|move.l|$50c8.l, -(a7)
002558|move.l|#$50f1, -(a7)
00255E|jsr|$2978.l
002564|addq.w|#$8, a7
002566|tst.l|$10(a6)
00256A|beq.b|$257e
00256C|move.l|$10(a6), -(a7)
002570|move.l|#$50f9, -(a7)
002576|jsr|$2978.l
00257C|addq.w|#$8, a7
00257E|movea.l|$8(a6), a0
002582|addq.l|#$1, $8(a6)
002586|move.b|(a0), d0
002588|ext.w|d0
00258A|move.w|d0, d7
00258C|beq.w|$2612
002590|cmpi.w|#$25, d7
002594|beq.b|$25a8
002596|move.l|#$51c2, -(a7)
00259C|move.w|d7, -(a7)
00259E|jsr|$2e78.l
0025A4|addq.w|#$6, a7
0025A6|bra.b|$257e
0025A8|movea.l|$8(a6), a0
0025AC|addq.l|#$1, $8(a6)
0025B0|move.b|(a0), d0
0025B2|ext.w|d0
0025B4|move.w|d0, d7
0025B6|move.w|d7, d0
0025B8|movea.l|#$4b2c, a0
0025BE|move.w|#$3, d1
0025C2|bra.b|$25c6
0025C4|addq.w|#$4, a0
0025C6|cmp.w|(a0)+, d0
0025C8|dbeq|d1, $25c4
0025CC|movea.l|(a0), a0
0025CE|jmp|(a0)
0025D0|bra.b|$257e
0025D2|movea.l|$c(a6), a0
0025D6|addq.l|#$2, $c(a6)
0025DA|move.w|(a0), -(a7)
0025DC|move.l|#$50fe, -(a7)
0025E2|jsr|$2978.l
0025E8|bra.b|$25a4
0025EA|movea.l|$c(a6), a0
0025EE|addq.l|#$4, $c(a6)
0025F2|move.l|(a0), -(a7)
0025F4|move.l|#$5101, -(a7)
0025FA|bra.w|$2576
0025FE|movea.l|$c(a6), a0
002602|addq.l|#$4, $c(a6)
002606|move.l|(a0), -(a7)
002608|move.l|#$5104, -(a7)
00260E|bra.w|$2576
002612|move.l|#$51c2, -(a7)
002618|moveq|#$a, d0
00261A|move.w|d0, -(a7)
00261C|jsr|$2e78.l
002622|addq.w|#$6, a7
002624|movem.l|-$4(a6), d7
00262A|unlk|a6
00262C|rts|
00262E|link.w|a6, #$0
002632|move.l|$8(a6), d0
002636|subi.l|#$0, d0
00263C|ext.l|d0
00263E|move.l|d0, -(a7)
002640|move.l|#$5108, -(a7)
002646|jsr|$24c4.l
00264C|addq.w|#$8, a7
00264E|unlk|a6
002650|rts|
002652|link.w|a6, #$0
002656|move.l|#$5124, -(a7)
00265C|jsr|$24c4.l
002662|addq.w|#$4, a7
002664|unlk|a6
002666|rts|
002668|link.w|a6, #$fff4
00266C|movem.l|a3-a5, (a7)
002670|movea.l|$4bd0.l, a3
002676|move.l|a3, d0
002678|beq.b|$26a8
00267A|movea.l|(a3)+, a5
00267C|move.l|a5, d0
00267E|beq.b|$26a8
002680|movea.l|$8(a6), a4
002684|move.b|(a5)+, d1
002686|ext.w|d1
002688|move.b|(a4), d0
00268A|ext.w|d0
00268C|cmp.w|d1, d0
00268E|bne.b|$2698
002690|tst.b|(a4)
002692|beq.b|$2698
002694|addq.l|#$1, a4
002696|bra.b|$2684
002698|tst.b|(a4)
00269A|bne.b|$267a
00269C|cmpi.b|#$3d, -$1(a5)
0026A2|bne.b|$267a
0026A4|move.l|a5, d0
0026A6|bra.b|$26aa
0026A8|clr.l|d0
0026AA|movem.l|-$c(a6), a3-a5
0026B0|unlk|a6
0026B2|rts|
0026B4|link.w|a6, #$fff0
0026B8|movem.l|d7/a3-a5, (a7)
0026BC|move.l|$8(a6), d7
0026C0|addq.l|#$8, d7
0026C2|cmpi.l|#$ffffe0, d7
0026C8|bhi.w|$2750
0026CC|cmpi.l|#$800, d7
0026D2|bcc.b|$26da
0026D4|move.l|#$800, d7
0026DA|move.l|d7, -(a7)
0026DC|jsr|$3ae0.l
0026E2|addq.w|#$4, a7
0026E4|movea.l|d0, a5
0026E6|cmpi.l|#$ffffffff, d0
0026EC|beq.b|$2750
0026EE|tst.l|$5154.l
0026F4|bne.b|$2708
0026F6|movea.l|a5, a3
0026F8|move.l|a3, d0
0026FA|move.l|d0, $5136.l
002700|move.l|d0, $5132.l
002706|bra.b|$2730
002708|move.l|$5154.l, d0
00270E|cmp.l|a5, d0
002710|bne.b|$271c
002712|subq.l|#$8, a5
002714|addq.l|#$8, d7
002716|movea.l|$4(a5), a3
00271A|bra.b|$2730
00271C|movea.l|$5154.l, a4
002722|subq.l|#$8, a4
002724|movea.l|a4, a0
002726|move.l|$4(a0), d0
00272A|movea.l|d0, a3
00272C|move.l|a5, $4(a4)
002730|move.l|d7, d0
002732|subq.l|#$8, d0
002734|ori.w|#$1, d0
002738|move.l|d0, (a5)
00273A|move.l|d7, d0
00273C|add.l|a5, d0
00273E|move.l|d0, $5154.l
002744|movea.l|d0, a4
002746|subq.l|#$8, a4
002748|movea.l|a4, a0
00274A|clr.l|(a0)
00274C|move.l|a3, $4(a4)
002750|movem.l|-$10(a6), d7/a3-a5
002756|unlk|a6
002758|rts|
00275A|link.w|a6, #$fff0
00275E|movem.l|d6-d7/a4-a5, (a7)
002762|clr.l|d7
002764|move.l|$8(a6), d0
002768|addq.l|#$6, d0
00276A|subq.l|#$1, d0
00276C|andi.w|#$fffe, d0
002770|move.l|d0, d6
002772|cmp.l|$8(a6), d6
002776|bcc.b|$277e
002778|clr.l|d0
00277A|bra.w|$284c
00277E|suba.l|a4, a4
002780|movea.l|$5132.l, a5
002786|move.l|a5, d0
002788|beq.b|$2806
00278A|move.l|(a5), d0
00278C|move.l|d0, d7
00278E|andi.l|#$1, d0
002794|beq.b|$27e8
002796|move.l|a4, d0
002798|beq.b|$27a8
00279A|move.l|d7, d0
00279C|andi.w|#$fffe, d0
0027A0|add.l|d0, (a4)
0027A2|move.l|(a4), d0
0027A4|move.l|d0, d7
0027A6|movea.l|a4, a5
0027A8|movea.l|a5, a4
0027AA|cmp.l|d7, d6
0027AC|bcc.b|$27ea
0027AE|sub.l|d6, d7
0027B0|move.l|d7, d0
0027B2|cmpi.l|#$4, d0
0027B8|bcc.b|$27c4
0027BA|move.l|(a5), d0
0027BC|andi.w|#$fffe, d0
0027C0|move.l|d0, (a5)
0027C2|bra.b|$27d8
0027C4|move.l|d6, (a5)
0027C6|move.l|d6, d0
0027C8|add.l|a5, d0
0027CA|move.l|d0, $5132.l
0027D0|movea.l|$5132.l, a0
0027D6|move.l|d7, (a0)
0027D8|move.l|a5, d0
0027DA|move.l|d0, -(a7)
0027DC|move.w|#$4, d0
0027E0|ext.l|d0
0027E2|add.l|d0, (a7)
0027E4|move.l|(a7)+, d0
0027E6|bra.b|$284c
0027E8|suba.l|a4, a4
0027EA|tst.l|d7
0027EC|beq.b|$27fa
0027EE|move.l|d7, d0
0027F0|andi.w|#$fffe, d0
0027F4|add.l|a5, d0
0027F6|movea.l|d0, a5
0027F8|bra.b|$27fe
0027FA|movea.l|$4(a5), a5
0027FE|cmpa.l|$5132.l, a5
002804|bne.b|$278a
002806|move.l|a4, d0
002808|beq.b|$2810
00280A|move.l|a4, $5132.l
002810|addq.w|#$1, $513a.l
002816|move.w|$513a.l, d0
00281C|cmpi.w|#$2, d0
002820|bcs.b|$282c
002822|subq.w|#$1, $513a.l
002828|bra.w|$2778
00282C|move.l|d6, -(a7)
00282E|jsr|$26b4.l
002834|addq.w|#$4, a7
002836|move.l|$8(a6), -(a7)
00283A|jsr|$275a.l
002840|addq.w|#$4, a7
002842|movea.l|d0, a5
002844|subq.w|#$1, $513a.l
00284A|move.l|a5, d0
00284C|movem.l|-$10(a6), d6-d7/a4-a5
002852|unlk|a6
002854|rts|
002856|link.w|a6, #$0
00285A|clr.l|d0
00285C|move.w|$8(a6), d0
002860|move.l|d0, -(a7)
002862|jsr|$275a.l
002868|addq.w|#$4, a7
00286A|unlk|a6
00286C|rts|
00286E|link.w|a6, #$fff8
002872|movem.l|d7/a5, (a7)
002876|move.l|$8(a6), d0
00287A|move.l|d0, -(a7)
00287C|move.w|#$4, d0
002880|ext.l|d0
002882|sub.l|d0, (a7)
002884|move.l|(a7)+, d0
002886|movea.l|d0, a5
002888|tst.l|(a5)
00288A|bne.b|$28c4
00288C|clr.w|d7
00288E|movea.w|d7, a0
002890|adda.l|#$513c, a0
002896|tst.b|(a0)
002898|beq.b|$28be
00289A|move.w|d7, d0
00289C|addq.w|#$1, d7
00289E|movea.w|d0, a0
0028A0|adda.l|#$513c, a0
0028A6|move.b|(a0), d0
0028A8|ext.w|d0
0028AA|move.w|d0, -(a7)
0028AC|moveq|#$2, d0
0028AE|move.w|d0, -(a7)
0028B0|moveq|#$3, d0
0028B2|move.w|d0, -(a7)
0028B4|jsr|$402e.l
0028BA|addq.w|#$6, a7
0028BC|bra.b|$288e
0028BE|jsr|$373e.l
0028C4|ori.l|#$1, (a5)
0028CA|movem.l|-$8(a6), d7/a5
0028D0|unlk|a6
0028D2|rts|
0028D4|link.w|a6, #$fff8
0028D8|movem.l|a4-a5, (a7)
0028DC|movea.l|$c(a6), a5
0028E0|movea.l|$8(a6), a4
0028E4|tst.b|(a4)+
0028E6|bne.b|$28e4
0028E8|subq.l|#$1, a4
0028EA|move.b|(a5)+, (a4)+
0028EC|bne.b|$28ea
0028EE|move.l|$8(a6), d0
0028F2|movem.l|-$8(a6), a4-a5
0028F8|unlk|a6
0028FA|rts|
0028FC|link.w|a6, #$fff8
002900|movem.l|a4-a5, (a7)
002904|movea.l|$8(a6), a5
002908|movea.l|$c(a6), a4
00290C|clr.w|d1
00290E|move.b|(a4)+, d1
002910|clr.w|d0
002912|move.b|(a5), d0
002914|cmp.w|d1, d0
002916|bne.b|$2920
002918|tst.b|(a5)+
00291A|bne.b|$290c
00291C|clr.w|d0
00291E|bra.b|$292a
002920|clr.w|d1
002922|move.b|-(a4), d1
002924|clr.w|d0
002926|move.b|(a5), d0
002928|sub.w|d1, d0
00292A|movem.l|-$8(a6), a4-a5
002930|unlk|a6
002932|rts|
002934|link.w|a6, #$fff8
002938|movem.l|a4-a5, (a7)
00293C|movea.l|$c(a6), a5
002940|movea.l|$8(a6), a4
002944|move.b|(a5)+, (a4)+
002946|bne.b|$2944
002948|move.l|$8(a6), d0
00294C|movem.l|-$8(a6), a4-a5
002952|unlk|a6
002954|rts|
002956|link.w|a6, #$fff8
00295A|movem.l|a4-a5, (a7)
00295E|movea.l|$8(a6), a5
002962|movea.l|a5, a4
002964|tst.b|(a5)+
002966|bne.b|$2964
002968|move.l|a5, d0
00296A|sub.l|a4, d0
00296C|subq.w|#$1, d0
00296E|movem.l|-$8(a6), a4-a5
002974|unlk|a6
002976|rts|
002978|link.w|a6, #$0
00297C|pea.l|$8(a6)
002980|move.l|#$51c2, -(a7)
002986|jsr|$29e6.l
00298C|addq.w|#$8, a7
00298E|unlk|a6
002990|rts|
002992|link.w|a6, #$0
002996|pea.l|$c(a6)
00299A|move.l|$8(a6), -(a7)
00299E|jsr|$29e6.l
0029A4|addq.w|#$8, a7
0029A6|unlk|a6
0029A8|rts|
0029AA|link.w|a6, #$ffe6
0029AE|pea.l|-$1a(a6)
0029B2|move.w|#$8000, -(a7)
0029B6|move.l|$8(a6), -(a7)
0029BA|jsr|$30be.l
0029C0|lea.l|$a(a7), a7
0029C4|pea.l|$c(a6)
0029C8|pea.l|-$1a(a6)
0029CC|jsr|$29e6.l
0029D2|addq.w|#$8, a7
0029D4|pea.l|-$1a(a6)
0029D8|clr.w|-(a7)
0029DA|jsr|$2e78.l
0029E0|addq.w|#$6, a7
0029E2|unlk|a6
0029E4|rts|
0029E6|link.w|a6, #$ff96
0029EA|movem.l|d7/a4-a5, (a7)
0029EE|move.l|$c(a6), -$4(a6)
0029F4|movea.l|-$4(a6), a0
0029F8|move.l|(a0), d0
0029FA|movea.l|d0, a4
0029FC|addq.l|#$4, -$4(a6)
002A00|move.b|(a4)+, d0
002A02|ext.w|d0
002A04|move.w|d0, d7
002A06|cmpi.w|#$25, d0
002A0A|beq.b|$2a22
002A0C|tst.w|d7
002A0E|beq.w|$2d48
002A12|move.l|$8(a6), -(a7)
002A16|move.w|d7, -(a7)
002A18|jsr|$2e78.l
002A1E|addq.w|#$6, a7
002A20|bra.b|$2a00
002A22|moveq|#$20, d0
002A24|move.w|d0, -$10(a6)
002A28|moveq|#$ff, d0
002A2A|move.w|d0, -$14(a6)
002A2E|moveq|#$ff, d0
002A30|move.w|d0, -$12(a6)
002A34|move.b|(a4)+, d0
002A36|ext.w|d0
002A38|move.w|d0, d7
002A3A|cmpi.w|#$2d, d7
002A3E|bne.b|$2a4e
002A40|moveq|#$1, d0
002A42|move.w|d0, -$e(a6)
002A46|move.b|(a4)+, d0
002A48|ext.w|d0
002A4A|move.w|d0, d7
002A4C|bra.b|$2a52
002A4E|clr.w|-$e(a6)
002A52|cmpi.w|#$30, d7
002A56|bne.b|$2a64
002A58|moveq|#$30, d0
002A5A|move.w|d0, -$10(a6)
002A5E|move.b|(a4)+, d0
002A60|ext.w|d0
002A62|move.w|d0, d7
002A64|cmpi.w|#$2a, d7
002A68|bne.b|$2a92
002A6A|movea.l|-$4(a6), a0
002A6E|addq.l|#$2, -$4(a6)
002A72|move.w|(a0), d0
002A74|move.w|d0, -$14(a6)
002A78|bge.b|$2a8a
002A7A|moveq|#$1, d0
002A7C|move.w|d0, -$e(a6)
002A80|move.w|-$14(a6), d0
002A84|neg.w|d0
002A86|move.w|d0, -$14(a6)
002A8A|move.b|(a4)+, d0
002A8C|ext.w|d0
002A8E|move.w|d0, d7
002A90|bra.b|$2abe
002A92|clr.w|-$14(a6)
002A96|cmpi.w|#$30, d7
002A9A|blt.b|$2abe
002A9C|cmpi.w|#$39, d7
002AA0|bgt.b|$2abe
002AA2|move.w|-$14(a6), d1
002AA6|muls.w|#$a, d1
002AAA|move.w|d7, d0
002AAC|add.w|d1, d0
002AAE|subi.w|#$30, d0
002AB2|move.w|d0, -$14(a6)
002AB6|move.b|(a4)+, d0
002AB8|ext.w|d0
002ABA|move.w|d0, d7
002ABC|bra.b|$2a96
002ABE|cmpi.w|#$2e, d7
002AC2|bne.b|$2b12
002AC4|move.b|(a4)+, d0
002AC6|ext.w|d0
002AC8|move.w|d0, d7
002ACA|cmpi.w|#$2a, d7
002ACE|bne.b|$2ae6
002AD0|movea.l|-$4(a6), a0
002AD4|addq.l|#$2, -$4(a6)
002AD8|move.w|(a0), d0
002ADA|move.w|d0, -$12(a6)
002ADE|move.b|(a4)+, d0
002AE0|ext.w|d0
002AE2|move.w|d0, d7
002AE4|bra.b|$2b12
002AE6|clr.w|-$12(a6)
002AEA|cmpi.w|#$30, d7
002AEE|blt.b|$2b12
002AF0|cmpi.w|#$39, d7
002AF4|bgt.b|$2b12
002AF6|move.w|-$12(a6), d1
002AFA|muls.w|#$a, d1
002AFE|move.w|d7, d0
002B00|add.w|d1, d0
002B02|subi.w|#$30, d0
002B06|move.w|d0, -$12(a6)
002B0A|move.b|(a4)+, d0
002B0C|ext.w|d0
002B0E|move.w|d0, d7
002B10|bra.b|$2aea
002B12|cmpi.w|#$6c, d7
002B16|bne.b|$2b3e
002B18|move.b|(a4)+, d0
002B1A|ext.w|d0
002B1C|move.w|d0, d7
002B1E|cmpi.w|#$64, d7
002B22|beq.b|$2b36
002B24|cmpi.w|#$6f, d7
002B28|beq.b|$2b36
002B2A|cmpi.w|#$75, d7
002B2E|beq.b|$2b36
002B30|cmpi.w|#$78, d7
002B34|bne.b|$2b3e
002B36|move.w|d7, d0
002B38|andi.w|#$ffdf, d0
002B3C|move.w|d0, d7
002B3E|move.l|a6, d0
002B40|move.l|d0, -(a7)
002B42|move.w|#$5e, d0
002B46|ext.l|d0
002B48|sub.l|d0, (a7)
002B4A|move.l|(a7)+, d0
002B4C|move.l|d0, -$c(a6)
002B50|movea.l|d0, a5
002B52|move.w|d7, d0
002B54|movea.l|#$4b4c, a0
002B5A|move.w|#$e, d1
002B5E|bra.b|$2b62
002B60|addq.w|#$4, a0
002B62|cmp.w|(a0)+, d0
002B64|dbeq|d1, $2b60
002B68|movea.l|(a0), a0
002B6A|jmp|(a0)
002B6C|bra.w|$2cbc
002B70|movea.l|-$4(a6), a0
002B74|addq.l|#$2, -$4(a6)
002B78|move.w|(a0), d0
002B7A|move.w|d0, -$1e(a6)
002B7E|tst.w|-$1e(a6)
002B82|bge.b|$2b92
002B84|move.w|-$1e(a6), d0
002B88|neg.w|d0
002B8A|move.w|d0, -$1e(a6)
002B8E|moveq|#$2d, d0
002B90|move.b|d0, (a5)+
002B92|moveq|#$a, d0
002B94|move.w|d0, -(a7)
002B96|move.w|-$1e(a6), -(a7)
002B9A|move.l|a5, -(a7)
002B9C|jsr|$2d52.l
002BA2|addq.w|#$8, a7
002BA4|movea.l|d0, a5
002BA6|bra.w|$2cbc
002BAA|moveq|#$a, d0
002BAC|move.w|d0, -(a7)
002BAE|movea.l|-$4(a6), a0
002BB2|addq.l|#$2, -$4(a6)
002BB6|move.w|(a0), -(a7)
002BB8|bra.b|$2b9a
002BBA|moveq|#$8, d0
002BBC|bra.b|$2bac
002BBE|moveq|#$10, d0
002BC0|bra.b|$2bac
002BC2|movea.l|-$4(a6), a0
002BC6|move.l|(a0), d0
002BC8|move.l|d0, -$1e(a6)
002BCC|addq.l|#$4, -$4(a6)
002BD0|tst.l|-$1e(a6)
002BD4|bge.b|$2be4
002BD6|move.l|-$1e(a6), d0
002BDA|neg.l|d0
002BDC|move.l|d0, -$1e(a6)
002BE0|moveq|#$2d, d0
002BE2|move.b|d0, (a5)+
002BE4|moveq|#$a, d0
002BE6|move.w|d0, -(a7)
002BE8|move.l|-$1e(a6), -(a7)
002BEC|move.l|a5, -(a7)
002BEE|jsr|$2dc0.l
002BF4|lea.l|$a(a7), a7
002BF8|bra.b|$2ba4
002BFA|moveq|#$a, d0
002BFC|move.w|d0, -(a7)
002BFE|movea.l|-$4(a6), a0
002C02|move.l|(a0), -(a7)
002C04|move.l|a5, -(a7)
002C06|jsr|$2dc0.l
002C0C|lea.l|$a(a7), a7
002C10|movea.l|d0, a5
002C12|addq.l|#$4, -$4(a6)
002C16|bra.w|$2cbc
002C1A|moveq|#$8, d0
002C1C|bra.b|$2bfc
002C1E|moveq|#$10, d0
002C20|bra.b|$2bfc
002C22|movea.l|-$4(a6), a0
002C26|move.l|(a0), d0
002C28|move.l|$4(a0), d1
002C2C|move.l|d0, -$1e(a6)
002C30|move.l|d1, -$1a(a6)
002C34|addq.l|#$8, -$4(a6)
002C38|move.l|a5, -(a7)
002C3A|move.w|-$12(a6), -(a7)
002C3E|move.l|-$1a(a6), -(a7)
002C42|move.l|-$1e(a6), -(a7)
002C46|move.w|d7, -(a7)
002C48|jsr|$3702.l
002C4E|lea.l|$10(a7), a7
002C52|bra.w|$2ba4
002C56|movea.l|-$4(a6), a0
002C5A|move.l|(a0), d0
002C5C|move.l|d0, -$8(a6)
002C60|bne.b|$2c6a
002C62|move.l|#$4b44, -$8(a6)
002C6A|addq.l|#$4, -$4(a6)
002C6E|move.l|-$8(a6), d0
002C72|move.l|d0, -$c(a6)
002C76|movea.l|d0, a5
002C78|tst.b|(a5)+
002C7A|beq.b|$2c8e
002C7C|tst.w|-$12(a6)
002C80|blt.b|$2c78
002C82|move.l|a5, d0
002C84|sub.l|-$8(a6), d0
002C88|cmp.w|-$12(a6), d0
002C8C|ble.b|$2c78
002C8E|subq.l|#$1, a5
002C90|bra.b|$2cbc
002C92|movea.l|-$4(a6), a0
002C96|addq.l|#$2, -$4(a6)
002C9A|move.w|(a0), d0
002C9C|move.b|d0, -$1e(a6)
002CA0|move.b|-$1e(a6), (a5)+
002CA4|bra.b|$2cbc
002CA6|movea.l|-$4(a6), a0
002CAA|move.l|(a0), -(a7)
002CAC|move.l|$8(a6), -(a7)
002CB0|jsr|$29e6.l
002CB6|addq.w|#$8, a7
002CB8|bra.w|$2c12
002CBC|move.l|-$c(a6), d0
002CC0|move.l|d0, -(a7)
002CC2|move.w|-$14(a6), d0
002CC6|ext.l|d0
002CC8|add.l|d0, (a7)
002CCA|move.l|(a7)+, d0
002CCC|sub.l|a5, d0
002CCE|move.w|d0, -$16(a6)
002CD2|bge.b|$2cd8
002CD4|clr.w|-$16(a6)
002CD8|tst.w|-$e(a6)
002CDC|bne.b|$2cfc
002CDE|move.w|-$16(a6), d0
002CE2|subq.w|#$1, -$16(a6)
002CE6|tst.w|d0
002CE8|beq.b|$2cfc
002CEA|move.l|$8(a6), -(a7)
002CEE|move.w|-$10(a6), -(a7)
002CF2|jsr|$2e78.l
002CF8|addq.w|#$6, a7
002CFA|bra.b|$2cde
002CFC|move.l|-$c(a6), d0
002D00|cmp.l|a5, d0
002D02|bcc.b|$2d20
002D04|move.l|$8(a6), -(a7)
002D08|movea.l|-$c(a6), a0
002D0C|addq.l|#$1, -$c(a6)
002D10|move.b|(a0), d0
002D12|ext.w|d0
002D14|move.w|d0, -(a7)
002D16|jsr|$2e78.l
002D1C|addq.w|#$6, a7
002D1E|bra.b|$2cfc
002D20|tst.w|-$e(a6)
002D24|beq.w|$2a00
002D28|move.w|-$16(a6), d0
002D2C|subq.w|#$1, -$16(a6)
002D30|tst.w|d0
002D32|beq.w|$2a00
002D36|move.l|$8(a6), -(a7)
002D3A|move.w|-$10(a6), -(a7)
002D3E|jsr|$2e78.l
002D44|addq.w|#$6, a7
002D46|bra.b|$2d28
002D48|movem.l|-$6a(a6), d7/a4-a5
002D4E|unlk|a6
002D50|rts|
002D52|link.w|a6, #$ffea
002D56|movem.l|d6-d7/a5, (a7)
002D5A|move.w|$c(a6), d7
002D5E|movea.l|a6, a5
002D60|clr.b|-(a5)
002D62|move.w|d7, d0
002D64|andi.l|#$ffff, d0
002D6A|divu.w|$e(a6), d0
002D6E|move.w|d0, d6
002D70|beq.b|$2d94
002D72|move.w|d7, d0
002D74|andi.l|#$ffff, d0
002D7A|divu.w|$e(a6), d0
002D7E|swap|d0
002D80|swap|d0
002D82|clr.w|d0
002D84|swap|d0
002D86|movea.l|d0, a0
002D88|adda.l|#$4ba6, a0
002D8E|move.b|(a0), -(a5)
002D90|move.w|d6, d7
002D92|bra.b|$2d62
002D94|move.w|d7, -(a7)
002D96|clr.w|-(a7)
002D98|movea.l|(a7)+, a0
002D9A|adda.l|#$4ba6, a0
002DA0|move.b|(a0), -(a5)
002DA2|tst.b|(a5)
002DA4|beq.b|$2db2
002DA6|movea.l|$8(a6), a0
002DAA|addq.l|#$1, $8(a6)
002DAE|move.b|(a5)+, (a0)
002DB0|bra.b|$2da2
002DB2|move.l|$8(a6), d0
002DB6|movem.l|-$16(a6), d6-d7/a5
002DBC|unlk|a6
002DBE|rts|
002DC0|link.w|a6, #$ffe2
002DC4|movem.l|d7/a4-a5, (a7)
002DC8|movea.l|$8(a6), a5
002DCC|move.w|$10(a6), d7
002DD0|lea.l|-$1(a6), a4
002DD4|clr.b|-(a4)
002DD6|clr.l|d0
002DD8|move.w|d7, d0
002DDA|move.l|d0, -(a7)
002DDC|move.l|$c(a6), -(a7)
002DE0|jsr|$4044.l
002DE6|addq.w|#$8, a7
002DE8|move.l|d0, -$12(a6)
002DEC|beq.b|$2e12
002DEE|clr.l|d0
002DF0|move.w|d7, d0
002DF2|move.l|d0, -(a7)
002DF4|move.l|$c(a6), -(a7)
002DF8|jsr|$408c.l
002DFE|addq.w|#$8, a7
002E00|movea.l|d0, a0
002E02|adda.l|#$4ba6, a0
002E08|move.b|(a0), -(a4)
002E0A|move.l|-$12(a6), $c(a6)
002E10|bra.b|$2dd6
002E12|movea.l|$c(a6), a0
002E16|adda.l|#$4ba6, a0
002E1C|move.b|(a0), -(a4)
002E1E|tst.b|(a4)
002E20|beq.b|$2e26
002E22|move.b|(a4)+, (a5)+
002E24|bra.b|$2e1e
002E26|move.l|a5, d0
002E28|movem.l|-$1e(a6), d7/a4-a5
002E2E|unlk|a6
002E30|rts|
002E32|link.w|a6, #$fff8
002E36|movem.l|d7/a5, (a7)
002E3A|movea.l|$8(a6), a5
002E3E|addq.w|#$1, $c(a5)
002E42|ble.b|$2e50
002E44|move.l|a5, -(a7)
002E46|movea.l|$e(a5), a0
002E4A|jsr|(a0)
002E4C|addq.w|#$4, a7
002E4E|bra.b|$2e58
002E50|movea.l|(a5), a0
002E52|addq.l|#$1, (a5)
002E54|clr.w|d0
002E56|move.b|(a0), d0
002E58|move.w|d0, d7
002E5A|cmpi.w|#$d, d0
002E5E|bne.b|$2e6c
002E60|move.b|$16(a5), d0
002E64|ext.w|d0
002E66|andi.w|#$8, d0
002E6A|bne.b|$2e3e
002E6C|move.w|d7, d0
002E6E|movem.l|-$8(a6), d7/a5
002E74|unlk|a6
002E76|rts|
002E78|link.w|a6, #$fff8
002E7C|movem.l|d7/a5, (a7)
002E80|move.w|$8(a6), d7
002E84|movea.l|$a(a6), a5
002E88|cmpi.w|#$a, d7
002E8C|bne.b|$2ea8
002E8E|move.b|$16(a5), d0
002E92|ext.w|d0
002E94|andi.w|#$8, d0
002E98|beq.b|$2ea8
002E9A|move.l|a5, -(a7)
002E9C|moveq|#$d, d0
002E9E|move.w|d0, -(a7)
002EA0|jsr|$2e78.l
002EA6|addq.w|#$6, a7
002EA8|subq.w|#$1, $c(a5)
002EAC|bge.b|$2ebc
002EAE|move.l|a5, -(a7)
002EB0|move.w|d7, -(a7)
002EB2|movea.l|$12(a5), a0
002EB6|jsr|(a0)
002EB8|addq.w|#$6, a7
002EBA|bra.b|$2ec4
002EBC|movea.l|(a5), a0
002EBE|addq.l|#$1, (a5)
002EC0|move.w|d7, d0
002EC2|move.b|d0, (a0)
002EC4|movem.l|-$8(a6), d7/a5
002ECA|unlk|a6
002ECC|rts|
002ECE|link.w|a6, #$fffc
002ED2|movem.l|a5, (a7)
002ED6|movea.l|#$5158, a5
002EDC|cmpa.l|#$51a8, a5
002EE2|bcc.b|$2f16
002EE4|tst.l|(a5)
002EE6|beq.b|$2ef6
002EE8|movea.l|(a5), a0
002EEA|move.b|$16(a0), d0
002EEE|ext.w|d0
002EF0|andi.w|#$1, d0
002EF4|bne.b|$2f12
002EF6|moveq|#$ff, d0
002EF8|move.w|d0, -(a7)
002EFA|move.l|(a5), -(a7)
002EFC|move.l|$c(a6), -(a7)
002F00|move.l|$8(a6), -(a7)
002F04|jsr|$2f22.l
002F0A|lea.l|$e(a7), a7
002F0E|move.l|d0, (a5)
002F10|bra.b|$2f18
002F12|addq.l|#$4, a5
002F14|bra.b|$2edc
002F16|clr.l|d0
002F18|movem.l|-$4(a6), a5
002F1E|unlk|a6
002F20|rts|
002F22|link.w|a6, #$ffe8
002F26|movem.l|d5-d7/a5, (a7)
002F2A|movea.l|$10(a6), a5
002F2E|move.w|$14(a6), d7
002F32|moveq|#$1, d6
002F34|clr.w|-$2(a6)
002F38|clr.w|-$4(a6)
002F3C|moveq|#$1, d0
002F3E|move.w|d0, -$6(a6)
002F42|movea.l|$c(a6), a0
002F46|addq.l|#$1, $c(a6)
002F4A|move.b|(a0), d5
002F4C|moveq|#$72, d0
002F4E|move.b|d0, -$8(a6)
002F52|move.b|d5, d0
002F54|ext.w|d0
002F56|cmpi.w|#$72, d0
002F5A|bne.w|$3070
002F5E|clr.w|d6
002F60|moveq|#$77, d0
002F62|move.b|d0, -$8(a6)
002F66|movea.l|$c(a6), a0
002F6A|move.b|(a0), d5
002F6C|beq.b|$2f9a
002F6E|move.b|d5, d0
002F70|ext.w|d0
002F72|cmpi.w|#$62, d0
002F76|bne.w|$3094
002F7A|clr.w|-$6(a6)
002F7E|addq.l|#$1, $c(a6)
002F82|movea.l|$c(a6), a0
002F86|move.b|(a0), d5
002F88|beq.b|$2f9a
002F8A|move.b|d5, d0
002F8C|ext.w|d0
002F8E|cmpi.w|#$62, d0
002F92|bne.w|$30b2
002F96|clr.w|-$6(a6)
002F9A|tst.w|d7
002F9C|bge.b|$2fb4
002F9E|tst.w|-$2(a6)
002FA2|bne.b|$2fb4
002FA4|move.w|d6, -(a7)
002FA6|move.l|$8(a6), -(a7)
002FAA|jsr|$3934.l
002FB0|addq.w|#$6, a7
002FB2|move.w|d0, d7
002FB4|tst.w|d7
002FB6|bge.b|$2ff8
002FB8|tst.w|-$2(a6)
002FBC|bne.b|$2fc4
002FBE|tst.w|-$4(a6)
002FC2|beq.b|$2ff8
002FC4|move.w|#$1b6, -(a7)
002FC8|move.l|$8(a6), -(a7)
002FCC|jsr|$37a6.l
002FD2|addq.w|#$6, a7
002FD4|move.w|d0, d7
002FD6|blt.b|$2ff8
002FD8|cmpi.w|#$1, d6
002FDC|beq.b|$2ff8
002FDE|move.w|d7, -(a7)
002FE0|jsr|$3756.l
002FE6|addq.w|#$2, a7
002FE8|move.w|d6, -(a7)
002FEA|move.l|$8(a6), -(a7)
002FEE|jsr|$3934.l
002FF4|addq.w|#$6, a7
002FF6|move.w|d0, d7
002FF8|tst.w|d7
002FFA|blt.w|$30b2
002FFE|tst.w|-$4(a6)
003002|beq.b|$3014
003004|moveq|#$2, d0
003006|move.w|d0, -(a7)
003008|clr.l|-(a7)
00300A|move.w|d7, -(a7)
00300C|jsr|$3908.l
003012|addq.w|#$8, a7
003014|move.l|a5, d0
003016|bne.b|$3036
003018|moveq|#$1a, d0
00301A|move.w|d0, -(a7)
00301C|jsr|$2856.l
003022|addq.w|#$2, a7
003024|movea.l|d0, a5
003026|move.l|a5, d0
003028|bne.b|$3036
00302A|move.w|d7, -(a7)
00302C|jsr|$3756.l
003032|addq.w|#$2, a7
003034|bra.b|$30b2
003036|moveq|#$1, d0
003038|move.b|d0, $16(a5)
00303C|tst.w|-$6(a6)
003040|beq.b|$3048
003042|ori.b|#$8, $16(a5)
003048|clr.l|d0
00304A|move.l|d0, $4(a5)
00304E|move.l|d0, (a5)
003050|move.l|d0, $8(a5)
003054|clr.w|$c(a5)
003058|move.l|#$325a, $e(a5)
003060|move.l|#$3284, $12(a5)
003068|move.b|d7, $17(a5)
00306C|move.l|a5, d0
00306E|bra.b|$30b4
003070|move.b|d5, d0
003072|ext.w|d0
003074|cmpi.w|#$77, d0
003078|bne.b|$3082
00307A|addq.w|#$1, -$2(a6)
00307E|bra.w|$2f66
003082|move.b|d5, d0
003084|ext.w|d0
003086|cmpi.w|#$61, d0
00308A|bne.b|$30b2
00308C|addq.w|#$1, -$4(a6)
003090|bra.w|$2f66
003094|move.b|d5, d0
003096|ext.w|d0
003098|cmpi.w|#$2b, d0
00309C|beq.b|$30ac
00309E|move.b|-$8(a6), d1
0030A2|ext.w|d1
0030A4|move.b|d5, d0
0030A6|ext.w|d0
0030A8|cmp.w|d1, d0
0030AA|bne.b|$30b2
0030AC|moveq|#$2, d6
0030AE|bra.w|$2f7e
0030B2|clr.l|d0
0030B4|movem.l|-$18(a6), d5-d7/a5
0030BA|unlk|a6
0030BC|rts|
0030BE|link.w|a6, #$fffc
0030C2|movem.l|a5, (a7)
0030C6|movea.l|$e(a6), a5
0030CA|move.l|$8(a6), d0
0030CE|move.l|d0, (a5)
0030D0|move.l|d0, $8(a5)
0030D4|move.l|#$352e, $e(a5)
0030DC|move.w|$c(a6), d0
0030E0|neg.w|d0
0030E2|move.w|d0, $c(a5)
0030E6|cmpi.w|#$8001, $c(a5)
0030EC|bge.b|$30fe
0030EE|move.w|#$7fff, $c(a5)
0030F4|move.l|#$312e, $12(a5)
0030FC|bra.b|$3106
0030FE|move.l|#$3112, $12(a5)
003106|move.l|a5, d0
003108|movem.l|-$4(a6), a5
00310E|unlk|a6
003110|rts|
003112|link.w|a6, #$fffc
003116|movem.l|a5, (a7)
00311A|movea.l|$a(a6), a5
00311E|clr.w|$c(a5)
003122|moveq|#$ff, d0
003124|movem.l|-$4(a6), a5
00312A|unlk|a6
00312C|rts|
00312E|link.w|a6, #$fffc
003132|movem.l|a5, (a7)
003136|movea.l|$a(a6), a5
00313A|move.w|#$7fff, $c(a5)
003140|movea.l|(a5), a0
003142|addq.l|#$1, (a5)
003144|move.w|$8(a6), d0
003148|move.b|d0, (a0)
00314A|movem.l|-$4(a6), a5
003150|unlk|a6
003152|rts|
003154|link.w|a6, #$fff8
003158|movem.l|d7/a5, (a7)
00315C|movea.l|$8(a6), a5
003160|tst.l|$8(a5)
003164|bne.b|$31b2
003166|move.b|$16(a5), d0
00316A|ext.w|d0
00316C|andi.w|#$2, d0
003170|bne.b|$31a0
003172|move.b|$17(a5), d0
003176|ext.w|d0
003178|move.w|d0, -(a7)
00317A|jsr|$38e8.l
003180|addq.w|#$2, a7
003182|move.w|d0, d7
003184|beq.b|$318e
003186|cmpa.l|#$51c2, a5
00318C|bne.b|$31a0
00318E|move.w|#$200, -(a7)
003192|jsr|$2856.l
003198|addq.w|#$2, a7
00319A|move.l|d0, $8(a5)
00319E|bne.b|$31b2
0031A0|move.l|#$34aa, $e(a5)
0031A8|move.l|#$3596, $12(a5)
0031B0|bra.b|$3210
0031B2|move.b|$16(a5), d0
0031B6|ext.w|d0
0031B8|andi.w|#$2, d0
0031BC|bne.b|$31e0
0031BE|tst.w|d7
0031C0|beq.b|$31e0
0031C2|cmpa.l|#$51c2, a5
0031C8|bne.b|$31e0
0031CA|move.l|#$33e4, $e(a5)
0031D2|move.l|#$3612, $12(a5)
0031DA|move.l|$8(a5), d0
0031DE|bra.b|$3206
0031E0|move.l|#$33e4, $e(a5)
0031E8|move.l|#$354a, $12(a5)
0031F0|move.b|$17(a5), d0
0031F4|ext.w|d0
0031F6|move.w|d0, -(a7)
0031F8|jsr|$321a.l
0031FE|addq.w|#$2, a7
003200|ext.l|d0
003202|add.l|$8(a5), d0
003206|move.l|d0, (a5)
003208|move.l|d0, $4(a5)
00320C|clr.w|$c(a5)
003210|movem.l|-$8(a6), d7/a5
003216|unlk|a6
003218|rts|
00321A|link.w|a6, #$fffc
00321E|movem.l|d7, (a7)
003222|moveq|#$1, d0
003224|move.w|d0, -(a7)
003226|clr.l|-(a7)
003228|move.w|$8(a6), -(a7)
00322C|jsr|$3908.l
003232|addq.w|#$8, a7
003234|move.l|d0, d7
003236|cmpi.l|#$ffffffff, d0
00323C|bne.b|$3242
00323E|clr.w|d0
003240|bra.b|$3250
003242|move.w|d7, d0
003244|andi.l|#$ffff, d0
00324A|divu.w|#$200, d0
00324E|swap|d0
003250|movem.l|-$4(a6), d7
003256|unlk|a6
003258|rts|
00325A|link.w|a6, #$fffc
00325E|movem.l|a5, (a7)
003262|movea.l|$8(a6), a5
003266|move.l|a5, -(a7)
003268|jsr|$3154.l
00326E|addq.w|#$4, a7
003270|move.l|a5, -(a7)
003272|movea.l|$e(a5), a0
003276|jsr|(a0)
003278|addq.w|#$4, a7
00327A|movem.l|-$4(a6), a5
003280|unlk|a6
003282|rts|
003284|link.w|a6, #$fff8
003288|movem.l|d7/a5, (a7)
00328C|move.w|$8(a6), d7
003290|movea.l|$a(a6), a5
003294|move.l|a5, -(a7)
003296|jsr|$3154.l
00329C|addq.w|#$4, a7
00329E|move.l|a5, -(a7)
0032A0|move.w|d7, -(a7)
0032A2|movea.l|$12(a5), a0
0032A6|jsr|(a0)
0032A8|addq.w|#$6, a7
0032AA|movem.l|-$8(a6), d7/a5
0032B0|unlk|a6
0032B2|rts|
0032B4|link.w|a6, #$fffc
0032B8|movem.l|a5, (a7)
0032BC|movea.l|#$51a4, a5
0032C2|cmpa.l|#$5158, a5
0032C8|bcs.b|$32dc
0032CA|tst.l|(a5)
0032CC|beq.b|$32d8
0032CE|move.l|(a5), -(a7)
0032D0|jsr|$32e6.l
0032D6|addq.w|#$4, a7
0032D8|subq.l|#$4, a5
0032DA|bra.b|$32c2
0032DC|movem.l|-$4(a6), a5
0032E2|unlk|a6
0032E4|rts|
0032E6|link.w|a6, #$fff8
0032EA|movem.l|d7/a5, (a7)
0032EE|movea.l|$8(a6), a5
0032F2|move.b|$16(a5), d0
0032F6|ext.w|d0
0032F8|andi.w|#$1, d0
0032FC|bne.b|$3302
0032FE|moveq|#$ff, d0
003300|bra.b|$3342
003302|move.l|a5, -(a7)
003304|jsr|$334c.l
00330A|addq.w|#$4, a7
00330C|move.w|d0, d7
00330E|move.b|$17(a5), d0
003312|ext.w|d0
003314|move.w|d0, -(a7)
003316|jsr|$3756.l
00331C|addq.w|#$2, a7
00331E|tst.l|$8(a5)
003322|beq.b|$333c
003324|move.b|$16(a5), d0
003328|ext.w|d0
00332A|andi.w|#$2, d0
00332E|bne.b|$333c
003330|move.l|$8(a5), -(a7)
003334|jsr|$286e.l
00333A|addq.w|#$4, a7
00333C|clr.b|$16(a5)
003340|move.w|d7, d0
003342|movem.l|-$8(a6), d7/a5
003348|unlk|a6
00334A|rts|
00334C|link.w|a6, #$fff8
003350|movem.l|d7/a5, (a7)
003354|movea.l|$8(a6), a5
003358|clr.w|$c(a5)
00335C|clr.w|$4bce.l
003362|move.b|$16(a5), d0
003366|ext.w|d0
003368|andi.w|#$80, d0
00336C|bne.b|$33d8
00336E|move.l|(a5), d0
003370|sub.l|$4(a5), d0
003374|move.w|d0, d7
003376|ble.b|$33a6
003378|move.w|d7, -(a7)
00337A|move.l|$4(a5), -(a7)
00337E|move.b|$17(a5), d0
003382|ext.w|d0
003384|move.w|d0, -(a7)
003386|jsr|$3d70.l
00338C|addq.w|#$8, a7
00338E|move.w|d0, d1
003390|move.w|d7, d0
003392|cmp.w|d1, d0
003394|beq.b|$33a6
003396|move.w|$4bce.l, d0
00339C|ext.l|d0
00339E|cmpi.l|#$20, d0
0033A4|bne.b|$33d2
0033A6|tst.w|d7
0033A8|blt.b|$33ce
0033AA|move.l|$8(a5), d0
0033AE|move.l|d0, -(a7)
0033B0|move.w|#$200, d0
0033B4|ext.l|d0
0033B6|add.l|d0, (a7)
0033B8|move.l|(a7)+, d0
0033BA|cmp.l|(a5), d0
0033BC|bne.b|$33ca
0033BE|move.l|$8(a5), d0
0033C2|move.l|d0, (a5)
0033C4|move.l|d0, $4(a5)
0033C8|bra.b|$33ce
0033CA|move.l|(a5), $4(a5)
0033CE|clr.w|d0
0033D0|bra.b|$33da
0033D2|ori.b|#$80, $16(a5)
0033D8|moveq|#$ff, d0
0033DA|movem.l|-$8(a6), d7/a5
0033E0|unlk|a6
0033E2|rts|
0033E4|link.w|a6, #$fffc
0033E8|movem.l|a5, (a7)
0033EC|movea.l|$8(a6), a5
0033F0|move.l|a5, -(a7)
0033F2|jsr|$334c.l
0033F8|addq.w|#$4, a7
0033FA|tst.w|d0
0033FC|beq.b|$3404
0033FE|moveq|#$ff, d0
003400|bra.w|$34a0
003404|cmpi.l|#$3612, $51d4.l
00340E|bne.b|$341e
003410|move.l|#$51c2, -(a7)
003416|jsr|$334c.l
00341C|addq.w|#$4, a7
00341E|clr.w|$4bce.l
003424|move.l|$8(a5), d0
003428|move.l|d0, -(a7)
00342A|move.w|#$200, d0
00342E|ext.l|d0
003430|add.l|d0, (a7)
003432|move.l|(a7)+, d0
003434|sub.l|$4(a5), d0
003438|move.w|d0, -(a7)
00343A|move.l|$4(a5), -(a7)
00343E|move.b|$17(a5), d0
003442|ext.w|d0
003444|move.w|d0, -(a7)
003446|jsr|$39c0.l
00344C|addq.w|#$8, a7
00344E|neg.w|d0
003450|move.w|d0, $c(a5)
003454|cmpi.w|#$1, d0
003458|bne.b|$3476
00345A|move.w|$4bce.l, d0
003460|ext.l|d0
003462|cmpi.l|#$20, d0
003468|beq.b|$3470
00346A|ori.b|#$80, $16(a5)
003470|clr.w|$c(a5)
003474|bra.b|$33fe
003476|tst.w|$c(a5)
00347A|bne.b|$3486
00347C|ori.b|#$40, $16(a5)
003482|bra.w|$33fe
003486|move.w|$c(a5), d0
00348A|addq.w|#$1, $c(a5)
00348E|movea.l|$4(a5), a0
003492|suba.w|d0, a0
003494|move.l|a0, $4(a5)
003498|movea.l|(a5), a0
00349A|addq.l|#$1, (a5)
00349C|clr.w|d0
00349E|move.b|(a0), d0
0034A0|movem.l|-$4(a6), a5
0034A6|unlk|a6
0034A8|rts|
0034AA|link.w|a6, #$fffa
0034AE|movem.l|a5, (a7)
0034B2|movea.l|$8(a6), a5
0034B6|cmpi.l|#$3612, $51d4.l
0034C0|bne.b|$34d0
0034C2|move.l|#$51c2, -(a7)
0034C8|jsr|$334c.l
0034CE|addq.w|#$4, a7
0034D0|clr.w|$c(a5)
0034D4|clr.w|$4bce.l
0034DA|moveq|#$1, d0
0034DC|move.w|d0, -(a7)
0034DE|pea.l|-$2(a6)
0034E2|move.b|$17(a5), d0
0034E6|ext.w|d0
0034E8|move.w|d0, -(a7)
0034EA|jsr|$39c0.l
0034F0|addq.w|#$8, a7
0034F2|cmpi.w|#$ffff, d0
0034F6|beq.b|$3504
0034F8|tst.w|d0
0034FA|beq.b|$351c
0034FC|clr.w|d0
0034FE|move.b|-$2(a6), d0
003502|bra.b|$3524
003504|move.w|$4bce.l, d0
00350A|ext.l|d0
00350C|cmpi.l|#$20, d0
003512|beq.b|$3522
003514|ori.b|#$80, $16(a5)
00351A|bra.b|$3522
00351C|ori.b|#$40, $16(a5)
003522|moveq|#$ff, d0
003524|movem.l|-$6(a6), a5
00352A|unlk|a6
00352C|rts|
00352E|link.w|a6, #$fffc
003532|movem.l|a5, (a7)
003536|movea.l|$8(a6), a5
00353A|clr.w|$c(a5)
00353E|moveq|#$ff, d0
003540|movem.l|-$4(a6), a5
003546|unlk|a6
003548|rts|
00354A|link.w|a6, #$fffc
00354E|movem.l|a5, (a7)
003552|movea.l|$a(a6), a5
003556|move.l|a5, -(a7)
003558|jsr|$3674.l
00355E|addq.w|#$4, a7
003560|tst.w|d0
003562|beq.b|$3568
003564|moveq|#$ff, d0
003566|bra.b|$358c
003568|move.l|$8(a5), d0
00356C|move.l|d0, -(a7)
00356E|move.w|#$200, d0
003572|ext.l|d0
003574|add.l|d0, (a7)
003576|move.l|(a7)+, d0
003578|sub.l|$4(a5), d0
00357C|subq.w|#$1, d0
00357E|move.w|d0, $c(a5)
003582|movea.l|(a5), a0
003584|addq.l|#$1, (a5)
003586|move.w|$8(a6), d0
00358A|move.b|d0, (a0)
00358C|movem.l|-$4(a6), a5
003592|unlk|a6
003594|rts|
003596|link.w|a6, #$fff6
00359A|movem.l|d7/a5, (a7)
00359E|move.w|$8(a6), d7
0035A2|movea.l|$a(a6), a5
0035A6|move.b|d7, -$2(a6)
0035AA|clr.w|$c(a5)
0035AE|clr.w|$4bce.l
0035B4|move.b|$16(a5), d0
0035B8|ext.w|d0
0035BA|andi.w|#$80, d0
0035BE|bne.b|$3606
0035C0|move.l|a5, -(a7)
0035C2|jsr|$3674.l
0035C8|addq.w|#$4, a7
0035CA|tst.w|d0
0035CC|bne.b|$3606
0035CE|moveq|#$1, d0
0035D0|move.w|d0, -(a7)
0035D2|pea.l|-$2(a6)
0035D6|move.b|$17(a5), d0
0035DA|ext.w|d0
0035DC|move.w|d0, -(a7)
0035DE|jsr|$3d70.l
0035E4|addq.w|#$8, a7
0035E6|cmpi.w|#$1, d0
0035EA|bne.b|$35f0
0035EC|move.w|d7, d0
0035EE|bra.b|$3608
0035F0|move.w|$4bce.l, d0
0035F6|ext.l|d0
0035F8|cmpi.l|#$20, d0
0035FE|beq.b|$3606
003600|ori.b|#$80, $16(a5)
003606|moveq|#$ff, d0
003608|movem.l|-$a(a6), d7/a5
00360E|unlk|a6
003610|rts|
003612|link.w|a6, #$fffc
003616|movem.l|a5, (a7)
00361A|movea.l|$a(a6), a5
00361E|clr.w|$c(a5)
003622|move.l|$8(a5), d0
003626|move.l|d0, -(a7)
003628|move.w|#$200, d0
00362C|ext.l|d0
00362E|add.l|d0, (a7)
003630|move.l|(a7)+, d0
003632|cmp.l|(a5), d0
003634|bne.b|$3644
003636|move.l|a5, -(a7)
003638|jsr|$334c.l
00363E|addq.w|#$4, a7
003640|tst.w|d0
003642|bne.b|$3662
003644|movea.l|(a5), a0
003646|addq.l|#$1, (a5)
003648|move.w|$8(a6), d0
00364C|move.b|d0, (a0)
00364E|cmpi.w|#$a, d0
003652|bne.b|$3666
003654|move.l|a5, -(a7)
003656|jsr|$334c.l
00365C|addq.w|#$4, a7
00365E|tst.w|d0
003660|beq.b|$3666
003662|moveq|#$ff, d0
003664|bra.b|$366a
003666|move.w|$8(a6), d0
00366A|movem.l|-$4(a6), a5
003670|unlk|a6
003672|rts|
003674|link.w|a6, #$fffc
003678|movem.l|a5, (a7)
00367C|movea.l|$8(a6), a5
003680|move.b|$16(a5), d0
003684|ext.w|d0
003686|andi.w|#$4, d0
00368A|beq.b|$3696
00368C|move.l|a5, -(a7)
00368E|movea.l|$e(a5), a0
003692|jsr|(a0)
003694|addq.w|#$4, a7
003696|move.l|$4(a5), d0
00369A|cmp.l|(a5), d0
00369C|bhi.b|$36aa
00369E|move.l|a5, -(a7)
0036A0|jsr|$334c.l
0036A6|addq.w|#$4, a7
0036A8|bra.b|$36de
0036AA|moveq|#$1, d0
0036AC|move.w|d0, -(a7)
0036AE|move.l|(a5), d0
0036B0|sub.l|$4(a5), d0
0036B4|ext.l|d0
0036B6|move.l|d0, -(a7)
0036B8|move.b|$17(a5), d0
0036BC|ext.w|d0
0036BE|move.w|d0, -(a7)
0036C0|jsr|$3908.l
0036C6|addq.w|#$8, a7
0036C8|cmpi.l|#$ffffffff, d0
0036CE|bne.b|$36d4
0036D0|moveq|#$ff, d0
0036D2|bra.b|$36de
0036D4|move.l|(a5), $4(a5)
0036D8|clr.w|$c(a5)
0036DC|clr.w|d0
0036DE|movem.l|-$4(a6), a5
0036E4|unlk|a6
0036E6|rts|
0036E8|link.w|a6, #$0
0036EC|jsr|$32b4.l
0036F2|move.w|$8(a6), -(a7)
0036F6|jsr|$373e.l
0036FC|addq.w|#$2, a7
0036FE|unlk|a6
003700|rts|
003702|link.w|a6, #$0
003706|move.l|#$51f6, -(a7)
00370C|move.l|#$51dc, -(a7)
003712|jsr|$2992.l
003718|addq.w|#$8, a7
00371A|move.l|#$5219, -(a7)
003720|move.l|#$51dc, -(a7)
003726|jsr|$2992.l
00372C|addq.w|#$8, a7
00372E|moveq|#$1, d0
003730|move.w|d0, -(a7)
003732|jsr|$36e8.l
003738|addq.w|#$2, a7
00373A|unlk|a6
00373C|rts|
00373E|link.w|a6, #$0
003742|move.w|$8(a6), -(a7)
003746|moveq|#$4c, d0
003748|move.w|d0, -(a7)
00374A|jsr|$401e.l
003750|addq.w|#$4, a7
003752|unlk|a6
003754|rts|
003756|link.w|a6, #$0
00375A|cmpi.w|#$5, $8(a6)
003760|bgt.b|$3774
003762|move.w|$8(a6), -(a7)
003766|jsr|$3da0.l
00376C|addq.w|#$2, a7
00376E|cmpi.w|#$43, d0
003772|beq.b|$37a0
003774|moveq|#$3f, d0
003776|move.w|d0, -(a7)
003778|move.w|$8(a6), -(a7)
00377C|jsr|$3dfa.l
003782|addq.w|#$4, a7
003784|move.w|$8(a6), -(a7)
003788|moveq|#$3e, d0
00378A|move.w|d0, -(a7)
00378C|jsr|$401e.l
003792|addq.w|#$4, a7
003794|move.l|d0, -(a7)
003796|jsr|$3e9c.l
00379C|addq.w|#$4, a7
00379E|bra.b|$37a2
0037A0|clr.w|d0
0037A2|unlk|a6
0037A4|rts|
0037A6|link.w|a6, #$ffde
0037AA|movem.l|d7, (a7)
0037AE|clr.w|-(a7)
0037B0|move.l|$8(a6), -(a7)
0037B4|moveq|#$3c, d0
0037B6|move.w|d0, -(a7)
0037B8|jsr|$401e.l
0037BE|addq.w|#$8, a7
0037C0|move.w|d0, d7
0037C2|bge.b|$3808
0037C4|cmpi.w|#$fffd, d7
0037C8|blt.b|$37de
0037CA|cmpi.w|#$ffff, d7
0037CE|bgt.b|$37de
0037D0|move.w|d7, -(a7)
0037D2|jsr|$3e30.l
0037D8|addq.w|#$2, a7
0037DA|move.w|d0, d7
0037DC|bra.b|$3816
0037DE|pea.l|-$1e(a6)
0037E2|move.l|$8(a6), -(a7)
0037E6|jsr|$3bd6.l
0037EC|addq.w|#$8, a7
0037EE|tst.w|d0
0037F0|blt.b|$3816
0037F2|clr.w|-(a7)
0037F4|move.l|$8(a6), -(a7)
0037F8|moveq|#$3c, d0
0037FA|move.w|d0, -(a7)
0037FC|jsr|$401e.l
003802|addq.w|#$8, a7
003804|move.w|d0, d7
003806|blt.b|$3816
003808|moveq|#$46, d0
00380A|move.w|d0, -(a7)
00380C|move.w|d7, -(a7)
00380E|jsr|$3dfa.l
003814|addq.w|#$4, a7
003816|move.w|d7, d0
003818|ext.l|d0
00381A|move.l|d0, -(a7)
00381C|jsr|$3e9c.l
003822|addq.w|#$4, a7
003824|movem.l|-$22(a6), d7
00382A|unlk|a6
00382C|rts|
00382E|link.w|a6, #$fffc
003832|movem.l|d7, (a7)
003836|move.w|$8(a6), -(a7)
00383A|moveq|#$45, d0
00383C|move.w|d0, -(a7)
00383E|jsr|$401e.l
003844|addq.w|#$4, a7
003846|move.w|d0, d7
003848|bge.b|$385a
00384A|move.w|d7, d0
00384C|ext.l|d0
00384E|move.l|d0, -(a7)
003850|jsr|$3e9c.l
003856|addq.w|#$4, a7
003858|bra.b|$387c
00385A|move.w|$8(a6), -(a7)
00385E|jsr|$3da0.l
003864|addq.w|#$2, a7
003866|move.w|d0, $8(a6)
00386A|blt.b|$387a
00386C|move.w|$8(a6), -(a7)
003870|move.w|d7, -(a7)
003872|jsr|$3dfa.l
003878|addq.w|#$4, a7
00387A|move.w|d7, d0
00387C|movem.l|-$4(a6), d7
003882|unlk|a6
003884|rts|
003886|link.w|a6, #$fffc
00388A|movem.l|d7, (a7)
00388E|move.w|$8(a6), -(a7)
003892|move.w|$a(a6), -(a7)
003896|moveq|#$46, d1
003898|move.w|d1, -(a7)
00389A|jsr|$401e.l
0038A0|addq.w|#$6, a7
0038A2|move.w|d0, d7
0038A4|tst.w|d0
0038A6|bne.b|$38d0
0038A8|move.w|$8(a6), -(a7)
0038AC|jsr|$3da0.l
0038B2|addq.w|#$2, a7
0038B4|move.w|d0, $8(a6)
0038B8|blt.b|$38d0
0038BA|move.w|$8(a6), -(a7)
0038BE|move.w|$a(a6), -(a7)
0038C2|jsr|$3dfa.l
0038C8|addq.w|#$4, a7
0038CA|move.w|$a(a6), d0
0038CE|bra.b|$38de
0038D0|move.w|d7, d0
0038D2|ext.l|d0
0038D4|move.l|d0, -(a7)
0038D6|jsr|$3e9c.l
0038DC|addq.w|#$4, a7
0038DE|movem.l|-$4(a6), d7
0038E4|unlk|a6
0038E6|rts|
0038E8|link.w|a6, #$0
0038EC|move.w|$8(a6), -(a7)
0038F0|jsr|$3da0.l
0038F6|addq.w|#$2, a7
0038F8|cmpi.w|#$43, d0
0038FC|bne.b|$3902
0038FE|moveq|#$1, d0
003900|bra.b|$3904
003902|clr.w|d0
003904|unlk|a6
003906|rts|
003908|link.w|a6, #$0
00390C|move.w|$e(a6), -(a7)
003910|move.w|$8(a6), -(a7)
003914|move.l|$a(a6), -(a7)
003918|moveq|#$42, d0
00391A|move.w|d0, -(a7)
00391C|jsr|$401e.l
003922|lea.l|$a(a7), a7
003926|move.l|d0, -(a7)
003928|jsr|$3e9c.l
00392E|addq.w|#$4, a7
003930|unlk|a6
003932|rts|
003934|link.w|a6, #$ffde
003938|movem.l|d7, (a7)
00393C|move.w|$c(a6), -(a7)
003940|move.l|$8(a6), -(a7)
003944|moveq|#$3d, d0
003946|move.w|d0, -(a7)
003948|jsr|$401e.l
00394E|addq.w|#$8, a7
003950|move.w|d0, d7
003952|bge.b|$399a
003954|cmpi.w|#$fffd, d7
003958|blt.b|$396e
00395A|cmpi.w|#$ffff, d7
00395E|bgt.b|$396e
003960|move.w|d7, -(a7)
003962|jsr|$3e30.l
003968|addq.w|#$2, a7
00396A|move.w|d0, d7
00396C|bra.b|$39a8
00396E|pea.l|-$1e(a6)
003972|move.l|$8(a6), -(a7)
003976|jsr|$3bd6.l
00397C|addq.w|#$8, a7
00397E|tst.w|d0
003980|blt.b|$39a8
003982|move.w|$c(a6), -(a7)
003986|move.l|$8(a6), -(a7)
00398A|moveq|#$3d, d0
00398C|move.w|d0, -(a7)
00398E|jsr|$401e.l
003994|addq.w|#$8, a7
003996|move.w|d0, d7
003998|blt.b|$39a8
00399A|moveq|#$46, d0
00399C|move.w|d0, -(a7)
00399E|move.w|d7, -(a7)
0039A0|jsr|$3dfa.l
0039A6|addq.w|#$4, a7
0039A8|move.w|d7, d0
0039AA|ext.l|d0
0039AC|move.l|d0, -(a7)
0039AE|jsr|$3e9c.l
0039B4|addq.w|#$4, a7
0039B6|movem.l|-$22(a6), d7
0039BC|unlk|a6
0039BE|rts|
0039C0|link.w|a6, #$fff0
0039C4|movem.l|d5-d7/a5, (a7)
0039C8|move.w|$8(a6), -(a7)
0039CC|jsr|$3da0.l
0039D2|addq.w|#$2, a7
0039D4|cmpi.w|#$43, d0
0039D8|bne.w|$3aae
0039DC|clr.w|d6
0039DE|move.b|$60f3.l, d0
0039E4|ext.w|d0
0039E6|move.w|d0, d7
0039E8|move.b|$60f2.l, d0
0039EE|ext.w|d0
0039F0|ext.l|d0
0039F2|addi.l|#$60f2, d0
0039F8|movea.l|d0, a5
0039FA|subq.w|#$1, $e(a6)
0039FE|blt.w|$3a96
003A02|subq.w|#$1, d7
003A04|bge.b|$3a72
003A06|moveq|#$51, d0
003A08|move.b|d0, $60f2.l
003A0E|clr.b|$60f3.l
003A14|move.l|#$60f2, -(a7)
003A1A|moveq|#$a, d0
003A1C|move.w|d0, -(a7)
003A1E|jsr|$401e.l
003A24|addq.w|#$6, a7
003A26|move.w|d0, d7
003A28|bge.b|$3a32
003A2A|move.w|d7, d0
003A2C|ext.l|d0
003A2E|bra.w|$3acc
003A32|moveq|#$a, d0
003A34|move.w|d0, -(a7)
003A36|moveq|#$2, d0
003A38|move.w|d0, -(a7)
003A3A|moveq|#$3, d0
003A3C|move.w|d0, -(a7)
003A3E|jsr|$402e.l
003A44|addq.w|#$6, a7
003A46|moveq|#$2, d0
003A48|move.b|d0, $60f2.l
003A4E|move.b|$60f3.l, d0
003A54|ext.w|d0
003A56|move.w|d0, d7
003A58|move.b|$60f2.l, d0
003A5E|ext.w|d0
003A60|ext.l|d0
003A62|addi.l|#$60f2, d0
003A68|movea.l|d0, a5
003A6A|movea.w|d7, a0
003A6C|adda.l|a5, a0
003A6E|moveq|#$a, d0
003A70|move.b|d0, (a0)
003A72|move.b|(a5)+, d0
003A74|ext.w|d0
003A76|move.w|d0, d5
003A78|cmpi.w|#$1a, d5
003A7C|bne.b|$3a82
003A7E|clr.w|d7
003A80|bra.b|$3a96
003A82|movea.l|$a(a6), a0
003A86|addq.l|#$1, $a(a6)
003A8A|move.b|d5, (a0)
003A8C|addq.w|#$1, d6
003A8E|cmpi.w|#$a, d5
003A92|bne.w|$39fa
003A96|move.l|a5, d0
003A98|subi.l|#$60f2, d0
003A9E|move.b|d0, $60f2.l
003AA4|move.b|d7, $60f3.l
003AAA|move.w|d6, d0
003AAC|bra.b|$3ad6
003AAE|move.l|$a(a6), -(a7)
003AB2|move.w|$e(a6), d0
003AB6|ext.l|d0
003AB8|move.l|d0, -(a7)
003ABA|move.w|$8(a6), -(a7)
003ABE|moveq|#$3f, d0
003AC0|move.w|d0, -(a7)
003AC2|jsr|$401e.l
003AC8|lea.l|$c(a7), a7
003ACC|move.l|d0, -(a7)
003ACE|jsr|$3e9c.l
003AD4|addq.w|#$4, a7
003AD6|movem.l|-$10(a6), d5-d7/a5
003ADC|unlk|a6
003ADE|rts|
003AE0|link.w|a6, #$fff8
003AE4|movem.l|d6-d7, (a7)
003AE8|move.l|$8(a6), d7
003AEC|tst.l|d7
003AEE|bge.b|$3af8
003AF0|move.l|#$ffffffff, d0
003AF6|bra.b|$3b2c
003AF8|tst.l|d7
003AFA|bne.b|$3b04
003AFC|move.l|$ffffff04.l, d0
003B02|bra.b|$3b2c
003B04|addq.l|#$1, d7
003B06|move.l|d7, d0
003B08|andi.w|#$fffe, d0
003B0C|move.l|d0, d7
003B0E|move.l|d7, -(a7)
003B10|moveq|#$48, d0
003B12|move.w|d0, -(a7)
003B14|jsr|$401e.l
003B1A|addq.w|#$6, a7
003B1C|move.l|d0, d6
003B1E|beq.b|$3af0
003B20|move.l|d7, d0
003B22|add.l|d6, d0
003B24|move.l|d0, $ffffff04.l
003B2A|move.l|d6, d0
003B2C|movem.l|-$8(a6), d6-d7
003B32|unlk|a6
003B34|rts|
003B36|link.w|a6, #$0
003B3A|move.w|$8(a6), d0
003B3E|ext.l|d0
003B40|move.l|d0, -(a7)
003B42|jsr|$3ae0.l
003B48|addq.w|#$4, a7
003B4A|unlk|a6
003B4C|rts|
003B4E|link.w|a6, #$fff8
003B52|movem.l|d7/a5, (a7)
003B56|movea.l|$8(a6), a5
003B5A|move.b|(a5)+, d0
003B5C|ext.w|d0
003B5E|ext.l|d0
003B60|move.l|d0, d7
003B62|cmpi.b|#$3a, (a5)
003B66|beq.b|$3b6c
003B68|clr.w|d0
003B6A|bra.b|$3bcc
003B6C|subi.l|#$61, d7
003B72|move.l|d7, d0
003B74|cmpi.l|#$18, d0
003B7A|bcs.b|$3b8c
003B7C|addi.l|#$20, d7
003B82|move.l|d7, d0
003B84|cmpi.l|#$18, d0
003B8A|bcc.b|$3b68
003B8C|move.w|d7, d0
003B8E|move.w|d0, $614a.l
003B94|move.w|d7, d0
003B96|moveq|#$1, d1
003B98|lsl.l|d0, d1
003B9A|move.l|d1, d7
003B9C|tst.l|$6146.l
003BA2|bne.b|$3bc4
003BA4|moveq|#$19, d0
003BA6|move.w|d0, -(a7)
003BA8|jsr|$401e.l
003BAE|addq.w|#$2, a7
003BB0|move.w|d0, -(a7)
003BB2|moveq|#$e, d0
003BB4|move.w|d0, -(a7)
003BB6|jsr|$401e.l
003BBC|addq.w|#$4, a7
003BBE|move.l|d0, $6146.l
003BC4|move.l|d7, d0
003BC6|and.l|$6146.l, d0
003BCC|movem.l|-$8(a6), d7/a5
003BD2|unlk|a6
003BD4|rts|
003BD6|link.w|a6, #$fff4
003BDA|movem.l|d6-d7/a5, (a7)
003BDE|movea.l|$c(a6), a5
003BE2|movea.l|#$614c, a1
003BE8|movea.l|a5, a0
003BEA|move.w|#$1e, d0
003BEE|bra.b|$3bf6
003BF0|move.b|(a1), (a0)
003BF2|addq.w|#$1, a0
003BF4|addq.w|#$1, a1
003BF6|dbra|d0, $3bf0
003BFA|move.l|#$616a, -(a7)
003C00|moveq|#$1a, d0
003C02|move.w|d0, -(a7)
003C04|jsr|$401e.l
003C0A|addq.w|#$6, a7
003C0C|clr.w|d6
003C0E|moveq|#$7f, d0
003C10|move.w|d0, -(a7)
003C12|move.l|$8(a6), -(a7)
003C16|moveq|#$4e, d0
003C18|move.w|d0, -(a7)
003C1A|jsr|$401e.l
003C20|addq.w|#$8, a7
003C22|move.w|d0, d7
003C24|bge.w|$3d00
003C28|tst.w|d6
003C2A|bne.b|$3c92
003C2C|move.l|$8(a6), -(a7)
003C30|jsr|$3b4e.l
003C36|addq.w|#$4, a7
003C38|tst.w|d0
003C3A|bne.b|$3c50
003C3C|moveq|#$19, d0
003C3E|move.w|d0, -(a7)
003C40|jsr|$401e.l
003C46|addq.w|#$2, a7
003C48|move.w|d0, $614a.l
003C4E|blt.b|$3c92
003C50|move.w|$614a.l, -(a7)
003C56|moveq|#$9, d0
003C58|move.w|d0, -(a7)
003C5A|jsr|$402e.l
003C60|addq.w|#$4, a7
003C62|tst.l|d0
003C64|ble.b|$3c92
003C66|move.w|$614a.l, d0
003C6C|addi.w|#$61, d0
003C70|move.b|d0, $523e.l
003C76|move.w|#$ff, -(a7)
003C7A|move.l|#$523e, -(a7)
003C80|moveq|#$4e, d0
003C82|move.w|d0, -(a7)
003C84|jsr|$401e.l
003C8A|addq.w|#$8, a7
003C8C|addq.w|#$1, d6
003C8E|bra.w|$3c0e
003C92|move.l|$8(a6), -(a7)
003C96|jsr|$3b4e.l
003C9C|addq.w|#$4, a7
003C9E|tst.w|d0
003CA0|beq.b|$3cb2
003CA2|movea.l|$8(a6), a0
003CA6|cmpi.b|#$5c, $2(a0)
003CAC|bne.b|$3cb2
003CAE|addq.l|#$2, $8(a6)
003CB2|movea.l|$8(a6), a0
003CB6|cmpi.b|#$5c, (a0)
003CBA|beq.b|$3cc6
003CBC|movea.l|$8(a6), a0
003CC0|cmpi.b|#$2e, (a0)
003CC4|bne.b|$3cf0
003CC6|movea.l|$8(a6), a0
003CCA|tst.b|$1(a0)
003CCE|beq.b|$3ce6
003CD0|movea.l|$8(a6), a0
003CD4|cmpi.b|#$2e, $1(a0)
003CDA|bne.b|$3cf0
003CDC|movea.l|$8(a6), a0
003CE0|tst.b|$2(a0)
003CE4|bne.b|$3cf0
003CE6|moveq|#$10, d0
003CE8|move.w|d0, $4(a5)
003CEC|clr.w|d0
003CEE|bra.b|$3d66
003CF0|move.w|d7, d0
003CF2|ext.l|d0
003CF4|move.l|d0, -(a7)
003CF6|jsr|$3e9c.l
003CFC|addq.w|#$4, a7
003CFE|bra.b|$3d66
003D00|move.b|$617f.l, d0
003D06|ext.w|d0
003D08|move.w|d0, $4(a5)
003D0C|move.l|$6184.l, $e(a5)
003D14|move.l|$6180.l, -(a7)
003D1A|jsr|$3ebe.l
003D20|addq.w|#$4, a7
003D22|move.l|d0, $1a(a5)
003D26|move.l|d0, $16(a5)
003D2A|move.l|d0, $12(a5)
003D2E|move.b|$617e.l, d1
003D34|ext.w|d1
003D36|andi.w|#$ff, d1
003D3A|move.b|$617d.l, d0
003D40|ext.w|d0
003D42|lsl.w|#$8, d0
003D44|add.w|d1, d0
003D46|move.w|d0, (a5)
003D48|move.b|$617a.l, d1
003D4E|ext.w|d1
003D50|andi.w|#$ff, d1
003D54|move.b|$6179.l, d0
003D5A|ext.w|d0
003D5C|lsl.w|#$8, d0
003D5E|add.w|d1, d0
003D60|move.w|d0, $2(a5)
003D64|move.w|d7, d0
003D66|movem.l|-$c(a6), d6-d7/a5
003D6C|unlk|a6
003D6E|rts|
003D70|link.w|a6, #$0
003D74|move.l|$a(a6), -(a7)
003D78|move.w|$e(a6), d0
003D7C|ext.l|d0
003D7E|move.l|d0, -(a7)
003D80|move.w|$8(a6), -(a7)
003D84|moveq|#$40, d0
003D86|move.w|d0, -(a7)
003D88|jsr|$401e.l
003D8E|lea.l|$c(a7), a7
003D92|move.l|d0, -(a7)
003D94|jsr|$3e9c.l
003D9A|addq.w|#$4, a7
003D9C|unlk|a6
003D9E|rts|
003DA0|link.w|a6, #$fff8
003DA4|movem.l|d7/a5, (a7)
003DA8|move.w|$8(a6), d7
003DAC|move.w|d7, d0
003DAE|addq.w|#$3, d0
003DB0|cmpi.w|#$2, d0
003DB4|bhi.b|$3dd2
003DB6|lsl.w|#$2, d0
003DB8|movea.w|d0, a0
003DBA|adda.l|#$4bb6, a0
003DC0|movea.l|(a0), a0
003DC2|jmp|(a0)
003DC4|bra.b|$3df0
003DC6|moveq|#$50, d0
003DC8|bra.b|$3df0
003DCA|moveq|#$41, d0
003DCC|bra.b|$3df0
003DCE|moveq|#$43, d0
003DD0|bra.b|$3df0
003DD2|tst.w|d7
003DD4|blt.b|$3de4
003DD6|movea.l|$5246.l, a5
003DDC|subq.w|#$1, d7
003DDE|blt.b|$3de8
003DE0|tst.b|(a5)+
003DE2|bne.b|$3ddc
003DE4|moveq|#$ff, d0
003DE6|bra.b|$3df0
003DE8|tst.b|(a5)
003DEA|beq.b|$3de4
003DEC|move.b|(a5), d0
003DEE|ext.w|d0
003DF0|movem.l|-$8(a6), d7/a5
003DF6|unlk|a6
003DF8|rts|
003DFA|link.w|a6, #$fff8
003DFE|movem.l|d7/a5, (a7)
003E02|move.w|$8(a6), d7
003E06|tst.w|d7
003E08|blt.b|$3e18
003E0A|movea.l|$5246.l, a5
003E10|subq.w|#$1, d7
003E12|blt.b|$3e1c
003E14|tst.b|(a5)+
003E16|bne.b|$3e10
003E18|moveq|#$ff, d0
003E1A|bra.b|$3e26
003E1C|tst.b|(a5)
003E1E|beq.b|$3e18
003E20|move.w|$a(a6), d0
003E24|move.b|d0, (a5)
003E26|movem.l|-$8(a6), d7/a5
003E2C|unlk|a6
003E2E|rts|
003E30|link.w|a6, #$fff8
003E34|movem.l|d7/a5, (a7)
003E38|move.w|$8(a6), d7
003E3C|move.w|d7, d0
003E3E|addq.w|#$3, d0
003E40|cmpi.w|#$2, d0
003E44|bhi.b|$3e90
003E46|lsl.w|#$2, d0
003E48|movea.w|d0, a0
003E4A|adda.l|#$4bc2, a0
003E50|movea.l|(a0), a0
003E52|jmp|(a0)
003E54|movea.l|$5246.l, a5
003E5A|move.b|(a5), d1
003E5C|ext.w|d1
003E5E|move.w|d7, d0
003E60|cmp.w|d1, d0
003E62|beq.b|$3e70
003E64|tst.b|(a5)
003E66|bne.b|$3e6c
003E68|moveq|#$dd, d0
003E6A|bra.b|$3e92
003E6C|addq.l|#$1, a5
003E6E|bra.b|$3e5a
003E70|move.l|a5, d0
003E72|sub.l|$5246.l, d0
003E78|move.w|d0, -(a7)
003E7A|jsr|$382e.l
003E80|addq.w|#$2, a7
003E82|bra.b|$3e92
003E84|moveq|#$43, d7
003E86|bra.b|$3e54
003E88|moveq|#$41, d7
003E8A|bra.b|$3e54
003E8C|moveq|#$50, d7
003E8E|bra.b|$3e54
003E90|moveq|#$db, d0
003E92|movem.l|-$8(a6), d7/a5
003E98|unlk|a6
003E9A|rts|
003E9C|link.w|a6, #$0
003EA0|tst.l|$8(a6)
003EA4|bge.b|$3eb6
003EA6|move.l|$8(a6), d0
003EAA|neg.l|d0
003EAC|move.w|d0, $4bce.l
003EB2|moveq|#$ff, d0
003EB4|bra.b|$3eba
003EB6|move.l|$8(a6), d0
003EBA|unlk|a6
003EBC|rts|
003EBE|link.w|a6, #$fff0
003EC2|movem.l|d3/d5-d7, (a7)
003EC6|move.l|$8(a6), d0
003ECA|andi.l|#$ffff, d0
003ED0|move.w|d0, d7
003ED2|move.w|d7, d0
003ED4|andi.w|#$fe00, d0
003ED8|lsr.w|#$8, d0
003EDA|lsr.w|#$1, d0
003EDC|addi.w|#$a, d0
003EE0|move.w|d0, d6
003EE2|move.l|#$1e13380, -(a7)
003EE8|clr.l|d0
003EEA|move.w|d6, d0
003EEC|move.l|d0, -(a7)
003EEE|jsr|$406a.l
003EF4|addq.w|#$8, a7
003EF6|move.l|d0, d5
003EF8|move.w|d7, d0
003EFA|andi.w|#$1e0, d0
003EFE|lsr.w|#$5, d0
003F00|addi.w|#$ffff, d0
003F04|swap|d0
003F06|clr.w|d0
003F08|swap|d0
003F0A|lsl.l|#$2, d0
003F0C|movea.l|d0, a0
003F0E|adda.l|#$5268, a0
003F14|move.l|(a0), d0
003F16|add.l|d0, d5
003F18|move.l|#$15180, -(a7)
003F1E|addq.w|#$1, d6
003F20|move.w|d6, d1
003F22|lsr.w|#$2, d1
003F24|move.w|d7, d0
003F26|andi.w|#$1f, d0
003F2A|add.w|d1, d0
003F2C|addi.w|#$ffff, d0
003F30|swap|d0
003F32|clr.w|d0
003F34|swap|d0
003F36|move.l|d0, -(a7)
003F38|jsr|$406a.l
003F3E|addq.w|#$8, a7
003F40|add.l|d0, d5
003F42|addq.w|#$1, d6
003F44|move.w|d6, d0
003F46|andi.w|#$3, d0
003F4A|bne.b|$3f60
003F4C|move.w|d7, d0
003F4E|andi.w|#$1e0, d0
003F52|lsr.w|#$5, d0
003F54|cmpi.w|#$2, d0
003F58|bls.b|$3f60
003F5A|addi.l|#$15180, d5
003F60|move.l|$8(a6), d0
003F64|asr.l|#$8, d0
003F66|asr.l|#$8, d0
003F68|andi.l|#$ffff, d0
003F6E|move.w|d0, d7
003F70|move.w|d7, d0
003F72|andi.w|#$1f, d0
003F76|lsl.w|#$1, d0
003F78|move.w|d7, d3
003F7A|andi.w|#$7e0, d3
003F7E|lsr.w|#$5, d3
003F80|mulu.w|#$3c, d3
003F84|add.w|d0, d3
003F86|move.l|#$e10, -(a7)
003F8C|move.w|d7, d0
003F8E|andi.w|#$f800, d0
003F92|lsr.w|#$8, d0
003F94|lsr.w|#$3, d0
003F96|swap|d0
003F98|clr.w|d0
003F9A|swap|d0
003F9C|move.l|d0, -(a7)
003F9E|jsr|$406a.l
003FA4|addq.w|#$8, a7
003FA6|move.w|d3, -(a7)
003FA8|clr.w|-(a7)
003FAA|add.l|(a7)+, d0
003FAC|add.l|d0, d5
003FAE|move.l|d5, d0
003FB0|movem.l|-$10(a6), d3/d5-d7
003FB6|unlk|a6
003FB8|rts|
003FBA|link.w|a6, #$fff8
003FBE|movem.l|d7/a5, (a7)
003FC2|pea.l|$8(a6)
003FC6|jsr|$44dc.l
003FCC|addq.w|#$4, a7
003FCE|movea.l|d0, a5
003FD0|move.w|(a5), d2
003FD2|asr.w|#$1, d2
003FD4|move.w|$2(a5), d1
003FD8|lsl.w|#$5, d1
003FDA|move.w|$4(a5), d0
003FDE|lsl.w|#$8, d0
003FE0|lsl.w|#$3, d0
003FE2|add.w|d1, d0
003FE4|add.w|d2, d0
003FE6|ext.l|d0
003FE8|move.l|d0, d7
003FEA|moveq|#$10, d0
003FEC|move.l|d7, d1
003FEE|lsl.l|d0, d1
003FF0|move.l|d1, d7
003FF2|addq.w|#$1, $8(a5)
003FF6|move.w|$8(a5), d1
003FFA|lsl.w|#$5, d1
003FFC|move.w|$a(a5), d0
004000|subi.w|#$50, d0
004004|lsl.w|#$8, d0
004006|lsl.w|#$1, d0
004008|add.w|d1, d0
00400A|add.w|$6(a5), d0
00400E|ext.l|d0
004010|add.l|d0, d7
004012|move.l|d7, d0
004014|movem.l|-$8(a6), d7/a5
00401A|unlk|a6
00401C|rts|
00401E|move.l|(a7)+, $6196.l
004024|trap|#$1
004026|movea.l|$6196.l, a0
00402C|jmp|(a0)
00402E|move.l|(a7)+, $619a.l
004034|trap|#$d
004036|movea.l|$619a.l, a0
00403C|jmp|(a0)
00403E|movea.l|$8(a7), a1
004042|bra.b|$4048
004044|lea.l|$8(a7), a1
004048|movem.l|d2-d3, -(a7)
00404C|move.l|$c(a7), d1
004050|move.l|(a1), d2
004052|lea.l|$405c(pc), a0
004056|jmp|$48d8.l
00405C|movem.l|(a7)+, d2-d3
004060|rts|
004062|movea.l|$8(a7), a0
004066|move.l|(a0), d1
004068|bra.b|$406e
00406A|move.l|$8(a7), d1
00406E|movem.l|d2-d3, -(a7)
004072|move.l|$c(a7), d2
004076|lea.l|$4080(pc), a0
00407A|jmp|$4902.l
004080|movem.l|(a7)+, d2-d3
004084|rts|
004086|movea.l|$8(a7), a1
00408A|bra.b|$4090
00408C|lea.l|$8(a7), a1
004090|movem.l|d2-d3, -(a7)
004094|move.l|(a1), d2
004096|move.l|$c(a7), d1
00409A|lea.l|$40a4(pc), a0
00409E|jmp|$48d8.l
0040A4|move.l|d1, d0
0040A6|movem.l|(a7)+, d2-d3
0040AA|rts|
0040AC|link.w|a6, #$fff8
0040B0|movem.l|a4-a5, (a7)
0040B4|move.w|$5368.l, d0
0040BA|addq.w|#$1, $5368.l
0040C0|tst.w|d0
0040C2|bgt.w|$417c
0040C6|move.l|#$536a, -(a7)
0040CC|jsr|$2668.l
0040D2|addq.w|#$4, a7
0040D4|movea.l|d0, a5
0040D6|move.l|a5, d0
0040D8|beq.w|$417c
0040DC|clr.l|$529c.l
0040E2|movea.l|#$52a0, a4
0040E8|tst.b|(a5)
0040EA|beq.b|$40fe
0040EC|cmpi.b|#$3a, (a5)
0040F0|beq.b|$40fe
0040F2|cmpa.l|#$52bf, a4
0040F8|bcc.b|$40fe
0040FA|move.b|(a5)+, (a4)+
0040FC|bra.b|$40e8
0040FE|clr.b|(a4)+
004100|tst.b|(a5)
004102|beq.b|$410a
004104|cmpi.b|#$3a, (a5)+
004108|bne.b|$4100
00410A|moveq|#$3c, d0
00410C|move.l|d0, -(a7)
00410E|move.l|a5, -(a7)
004110|jsr|$4920.l
004116|addq.w|#$4, a7
004118|ext.l|d0
00411A|move.l|d0, -(a7)
00411C|jsr|$4874.l
004122|addq.w|#$8, a7
004124|move.l|d0, $529c.l
00412A|tst.b|(a5)
00412C|beq.b|$4134
00412E|cmpi.b|#$3a, (a5)+
004132|bne.b|$412a
004134|movea.l|#$52c0, a4
00413A|tst.b|(a5)
00413C|beq.b|$4150
00413E|cmpi.b|#$3a, (a5)
004142|beq.b|$4150
004144|cmpa.l|#$52df, a4
00414A|bcc.b|$4150
00414C|move.b|(a5)+, (a4)+
00414E|bra.b|$413a
004150|clr.b|(a4)+
004152|tst.b|(a5)
004154|beq.b|$415c
004156|cmpi.b|#$3a, (a5)+
00415A|bne.b|$4152
00415C|tst.b|$52c0.l
004162|beq.b|$417c
004164|move.l|#$52e0, -(a7)
00416A|jsr|$4186.l
004170|addq.w|#$4, a7
004172|move.l|a5, -(a7)
004174|jsr|$4186.l
00417A|addq.w|#$4, a7
00417C|movem.l|-$8(a6), a4-a5
004182|unlk|a6
004184|rts|
004186|link.w|a6, #$fffc
00418A|movem.l|a5, (a7)
00418E|movea.l|$8(a6), a5
004192|tst.b|(a5)
004194|beq.b|$41e8
004196|move.l|a5, -(a7)
004198|jsr|$4920.l
00419E|addq.w|#$4, a7
0041A0|move.b|d0, $52fc.l
0041A6|tst.b|(a5)
0041A8|beq.b|$41b0
0041AA|cmpi.b|#$2e, (a5)+
0041AE|bne.b|$41a6
0041B0|move.l|a5, -(a7)
0041B2|jsr|$4920.l
0041B8|addq.w|#$4, a7
0041BA|subq.w|#$1, d0
0041BC|move.b|d0, $52fb.l
0041C2|tst.b|(a5)
0041C4|beq.b|$41cc
0041C6|cmpi.b|#$2e, (a5)+
0041CA|bne.b|$41c2
0041CC|move.l|a5, -(a7)
0041CE|jsr|$4920.l
0041D4|addq.w|#$4, a7
0041D6|subq.w|#$1, d0
0041D8|move.b|d0, $52fa.l
0041DE|tst.b|(a5)
0041E0|beq.b|$41e8
0041E2|cmpi.b|#$3a, (a5)+
0041E6|bne.b|$41de
0041E8|tst.b|(a5)
0041EA|beq.b|$423e
0041EC|move.l|a5, -(a7)
0041EE|jsr|$4920.l
0041F4|addq.w|#$4, a7
0041F6|move.b|d0, $5300.l
0041FC|tst.b|(a5)
0041FE|beq.b|$4206
004200|cmpi.b|#$2e, (a5)+
004204|bne.b|$41fc
004206|move.l|a5, -(a7)
004208|jsr|$4920.l
00420E|addq.w|#$4, a7
004210|subq.w|#$1, d0
004212|move.b|d0, $52ff.l
004218|tst.b|(a5)
00421A|beq.b|$4222
00421C|cmpi.b|#$2e, (a5)+
004220|bne.b|$4218
004222|move.l|a5, -(a7)
004224|jsr|$4920.l
00422A|addq.w|#$4, a7
00422C|subq.w|#$1, d0
00422E|move.b|d0, $52fe.l
004234|tst.b|(a5)
004236|beq.b|$423e
004238|cmpi.b|#$3a, (a5)+
00423C|bne.b|$4234
00423E|tst.b|(a5)
004240|beq.b|$425c
004242|move.l|a5, -(a7)
004244|jsr|$4920.l
00424A|addq.w|#$4, a7
00424C|move.b|d0, $5302.l
004252|tst.b|(a5)
004254|beq.b|$425c
004256|cmpi.b|#$3a, (a5)+
00425A|bne.b|$4252
00425C|tst.b|(a5)
00425E|beq.b|$4274
004260|move.l|a5, -(a7)
004262|jsr|$4920.l
004268|addq.w|#$4, a7
00426A|muls.w|#$3c, d0
00426E|move.w|d0, $5366.l
004274|movem.l|-$4(a6), a5
00427A|unlk|a6
00427C|rts|
00427E|link.w|a6, #$0
004282|move.l|$8(a6), -(a7)
004286|jsr|$429c.l
00428C|addq.w|#$4, a7
00428E|move.l|d0, -(a7)
004290|jsr|$430e.l
004296|addq.w|#$4, a7
004298|unlk|a6
00429A|rts|
00429C|link.w|a6, #$fffc
0042A0|jsr|$40ac.l
0042A6|movea.l|$8(a6), a0
0042AA|move.l|(a0), d0
0042AC|sub.l|$529c.l, d0
0042B2|move.l|d0, -$4(a6)
0042B6|pea.l|-$4(a6)
0042BA|jsr|$44dc.l
0042C0|addq.w|#$4, a7
0042C2|jsr|$46e0.l
0042C8|tst.w|d0
0042CA|beq.b|$42fe
0042CC|move.w|$5366.l, d1
0042D2|ext.l|d1
0042D4|movea.l|$8(a6), a0
0042D8|move.l|(a0), d0
0042DA|sub.l|$529c.l, d0
0042E0|add.l|d1, d0
0042E2|move.l|d0, -$4(a6)
0042E6|pea.l|-$4(a6)
0042EA|jsr|$44dc.l
0042F0|addq.w|#$4, a7
0042F2|move.w|$5366.l, $61ae.l
0042FC|bra.b|$4304
0042FE|clr.w|$61ae.l
004304|move.l|#$619e, d0
00430A|unlk|a6
00430C|rts|
00430E|link.w|a6, #$fff4
004312|movem.l|d7/a4-a5, (a7)
004316|movea.l|#$5304, a5
00431C|movea.l|$8(a6), a0
004320|move.w|$c(a0), d0
004324|move.w|d0, d7
004326|cmpi.w|#$7, d0
00432A|bcs.b|$432e
00432C|clr.w|d7
00432E|move.w|d7, d0
004330|mulu.w|#$3, d0
004334|swap|d0
004336|clr.w|d0
004338|swap|d0
00433A|addi.l|#$531e, d0
004340|movea.l|d0, a4
004342|move.b|(a4)+, (a5)+
004344|move.b|(a4)+, (a5)+
004346|move.b|(a4)+, (a5)+
004348|moveq|#$20, d0
00434A|move.b|d0, (a5)+
00434C|movea.l|$8(a6), a0
004350|move.w|$8(a0), d0
004354|move.w|d0, d7
004356|cmpi.w|#$c, d0
00435A|bcs.b|$435e
00435C|clr.w|d7
00435E|move.w|d7, d0
004360|mulu.w|#$3, d0
004364|swap|d0
004366|clr.w|d0
004368|swap|d0
00436A|addi.l|#$5334, d0
004370|movea.l|d0, a4
004372|move.b|(a4)+, (a5)+
004374|move.b|(a4)+, (a5)+
004376|move.b|(a4)+, (a5)+
004378|moveq|#$20, d0
00437A|move.b|d0, (a5)+
00437C|movea.l|$8(a6), a0
004380|move.w|$6(a0), d0
004384|move.w|d0, d7
004386|cmpi.w|#$a, d0
00438A|bcs.b|$439e
00438C|move.w|d7, d0
00438E|andi.l|#$ffff, d0
004394|divu.w|#$a, d0
004398|addi.w|#$30, d0
00439C|bra.b|$43a0
00439E|moveq|#$20, d0
0043A0|move.b|d0, (a5)+
0043A2|move.w|d7, d0
0043A4|andi.l|#$ffff, d0
0043AA|divu.w|#$a, d0
0043AE|swap|d0
0043B0|addi.w|#$30, d0
0043B4|move.b|d0, (a5)+
0043B6|moveq|#$20, d0
0043B8|move.b|d0, (a5)+
0043BA|movea.l|$8(a6), a0
0043BE|move.w|$4(a0), d0
0043C2|move.w|d0, d7
0043C4|andi.l|#$ffff, d0
0043CA|divu.w|#$a, d0
0043CE|addi.w|#$30, d0
0043D2|move.b|d0, (a5)+
0043D4|move.w|d7, d0
0043D6|andi.l|#$ffff, d0
0043DC|divu.w|#$a, d0
0043E0|swap|d0
0043E2|addi.w|#$30, d0
0043E6|move.b|d0, (a5)+
0043E8|moveq|#$3a, d0
0043EA|move.b|d0, (a5)+
0043EC|movea.l|$8(a6), a0
0043F0|move.w|$2(a0), d0
0043F4|move.w|d0, d7
0043F6|andi.l|#$ffff, d0
0043FC|divu.w|#$a, d0
004400|addi.w|#$30, d0
004404|move.b|d0, (a5)+
004406|move.w|d7, d0
004408|andi.l|#$ffff, d0
00440E|divu.w|#$a, d0
004412|swap|d0
004414|addi.w|#$30, d0
004418|move.b|d0, (a5)+
00441A|moveq|#$3a, d0
00441C|move.b|d0, (a5)+
00441E|movea.l|$8(a6), a0
004422|move.w|(a0), d0
004424|move.w|d0, d7
004426|andi.l|#$ffff, d0
00442C|divu.w|#$a, d0
004430|addi.w|#$30, d0
004434|move.b|d0, (a5)+
004436|move.w|d7, d0
004438|andi.l|#$ffff, d0
00443E|divu.w|#$a, d0
004442|swap|d0
004444|addi.w|#$30, d0
004448|move.b|d0, (a5)+
00444A|moveq|#$20, d0
00444C|move.b|d0, (a5)+
00444E|movea.l|$8(a6), a0
004452|move.w|$a(a0), d0
004456|addi.w|#$76c, d0
00445A|move.w|d0, d7
00445C|move.w|d7, d0
00445E|andi.l|#$ffff, d0
004464|divu.w|#$3e8, d0
004468|addi.w|#$30, d0
00446C|move.b|d0, (a5)+
00446E|move.w|d7, d0
004470|andi.l|#$ffff, d0
004476|divu.w|#$3e8, d0
00447A|swap|d0
00447C|move.w|d0, d7
00447E|move.w|d7, d0
004480|andi.l|#$ffff, d0
004486|divu.w|#$64, d0
00448A|addi.w|#$30, d0
00448E|move.b|d0, (a5)+
004490|move.w|d7, d0
004492|andi.l|#$ffff, d0
004498|divu.w|#$64, d0
00449C|swap|d0
00449E|move.w|d0, d7
0044A0|move.w|d7, d0
0044A2|andi.l|#$ffff, d0
0044A8|divu.w|#$a, d0
0044AC|addi.w|#$30, d0
0044B0|move.b|d0, (a5)+
0044B2|move.w|d7, d0
0044B4|andi.l|#$ffff, d0
0044BA|divu.w|#$a, d0
0044BE|swap|d0
0044C0|addi.w|#$30, d0
0044C4|move.b|d0, (a5)+
0044C6|moveq|#$a, d0
0044C8|move.b|d0, (a5)+
0044CA|clr.b|(a5)+
0044CC|move.l|#$5304, d0
0044D2|movem.l|-$c(a6), d7/a4-a5
0044D8|unlk|a6
0044DA|rts|
0044DC|link.w|a6, #$ffec
0044E0|movem.l|a5, (a7)
0044E4|movea.l|$8(a6), a0
0044E8|move.l|(a0), d0
0044EA|move.l|d0, -$4(a6)
0044EE|bge.b|$44f4
0044F0|clr.l|-$4(a6)
0044F4|move.l|#$15180, -(a7)
0044FA|move.l|-$4(a6), -(a7)
0044FE|jsr|$482e.l
004504|addq.w|#$8, a7
004506|move.w|d0, -$6(a6)
00450A|move.l|#$15180, -(a7)
004510|move.l|-$4(a6), -(a7)
004514|jsr|$48a8.l
00451A|addq.w|#$8, a7
00451C|move.l|d0, -$a(a6)
004520|move.l|#$e10, -(a7)
004526|move.l|-$a(a6), -(a7)
00452A|jsr|$482e.l
004530|addq.w|#$8, a7
004532|move.w|d0, $61a2.l
004538|move.l|#$e10, -(a7)
00453E|move.l|-$a(a6), -(a7)
004542|jsr|$48a8.l
004548|addq.w|#$8, a7
00454A|move.l|d0, -$a(a6)
00454E|moveq|#$3c, d0
004550|move.l|d0, -(a7)
004552|move.l|-$a(a6), -(a7)
004556|jsr|$482e.l
00455C|addq.w|#$8, a7
00455E|move.w|d0, $61a0.l
004564|moveq|#$3c, d0
004566|move.l|d0, -(a7)
004568|move.l|-$a(a6), -(a7)
00456C|jsr|$48a8.l
004572|addq.w|#$8, a7
004574|move.w|d0, $619e.l
00457A|move.w|-$6(a6), d0
00457E|addq.w|#$4, d0
004580|andi.l|#$ffff, d0
004586|divu.w|#$7, d0
00458A|swap|d0
00458C|move.w|d0, -$10(a6)
004590|move.w|#$7b2, -$c(a6)
004596|move.w|-$c(a6), -(a7)
00459A|jsr|$4656.l
0045A0|addq.w|#$2, a7
0045A2|tst.w|d0
0045A4|beq.b|$45ac
0045A6|move.w|#$16e, d0
0045AA|bra.b|$45b0
0045AC|move.w|#$16d, d0
0045B0|move.w|d0, -$e(a6)
0045B4|move.w|-$6(a6), d0
0045B8|cmp.w|-$e(a6), d0
0045BC|bcs.b|$45cc
0045BE|addq.w|#$1, -$c(a6)
0045C2|move.w|-$e(a6), d0
0045C6|sub.w|d0, -$6(a6)
0045CA|bra.b|$4596
0045CC|move.w|-$c(a6), d0
0045D0|subi.w|#$76c, d0
0045D4|move.w|d0, $61a8.l
0045DA|move.w|-$6(a6), $61ac.l
0045E2|move.w|-$10(a6), $61aa.l
0045EA|move.w|-$c(a6), -(a7)
0045EE|jsr|$4656.l
0045F4|addq.w|#$2, a7
0045F6|tst.w|d0
0045F8|beq.b|$45fe
0045FA|moveq|#$1d, d0
0045FC|bra.b|$4600
0045FE|moveq|#$1c, d0
004600|move.b|d0, $535b.l
004606|movea.l|#$535a, a5
00460C|cmpa.l|#$5366, a5
004612|bcc.b|$462c
004614|move.b|(a5), d1
004616|ext.w|d1
004618|move.w|-$6(a6), d0
00461C|cmp.w|d1, d0
00461E|bcs.b|$462c
004620|move.b|(a5), d0
004622|ext.w|d0
004624|sub.w|d0, -$6(a6)
004628|addq.l|#$1, a5
00462A|bra.b|$460c
00462C|move.l|a5, d0
00462E|subi.l|#$535a, d0
004634|move.w|d0, $61a6.l
00463A|move.w|-$6(a6), d0
00463E|addq.w|#$1, d0
004640|move.w|d0, $61a4.l
004646|move.l|#$619e, d0
00464C|movem.l|-$14(a6), a5
004652|unlk|a6
004654|rts|
004656|link.w|a6, #$fffc
00465A|movem.l|d7, (a7)
00465E|move.w|$8(a6), d7
004662|move.w|d7, d0
004664|ext.l|d0
004666|divs.w|#$fa0, d0
00466A|swap|d0
00466C|tst.w|d0
00466E|beq.b|$469e
004670|move.w|d7, d0
004672|ext.l|d0
004674|divs.w|#$190, d0
004678|swap|d0
00467A|tst.w|d0
00467C|beq.b|$469a
00467E|move.w|d7, d0
004680|ext.l|d0
004682|divs.w|#$64, d0
004686|swap|d0
004688|tst.w|d0
00468A|beq.b|$469e
00468C|move.w|d7, d0
00468E|ext.l|d0
004690|divs.w|#$4, d0
004694|swap|d0
004696|tst.w|d0
004698|bne.b|$469e
00469A|moveq|#$1, d0
00469C|bra.b|$46a0
00469E|clr.w|d0
0046A0|movem.l|-$4(a6), d7
0046A6|unlk|a6
0046A8|rts|
0046AA|link.w|a6, #$0
0046AE|cmpi.w|#$1, $8(a6)
0046B4|bne.b|$46ce
0046B6|move.w|$a(a6), -(a7)
0046BA|jsr|$4656.l
0046C0|addq.w|#$2, a7
0046C2|tst.w|d0
0046C4|beq.b|$46ca
0046C6|moveq|#$1d, d0
0046C8|bra.b|$46dc
0046CA|moveq|#$1c, d0
0046CC|bra.b|$46dc
0046CE|movea.w|$8(a6), a0
0046D2|adda.l|#$535a, a0
0046D8|move.b|(a0), d0
0046DA|ext.w|d0
0046DC|unlk|a6
0046DE|rts|
0046E0|link.w|a6, #$fffc
0046E4|movem.l|d7, (a7)
0046E8|tst.b|$52c0.l
0046EE|beq.w|$47a8
0046F2|move.b|$52fa.l, d1
0046F8|ext.w|d1
0046FA|move.w|$61a6.l, d0
004700|cmp.w|d1, d0
004702|blt.w|$47a8
004706|move.b|$52fa.l, d1
00470C|ext.w|d1
00470E|move.w|$61a6.l, d0
004714|cmp.w|d1, d0
004716|bne.b|$4750
004718|move.l|#$52fa, -(a7)
00471E|jsr|$47b4.l
004724|addq.w|#$4, a7
004726|move.w|d0, d7
004728|cmp.w|$61a4.l, d7
00472E|beq.b|$473c
004730|cmp.w|$61a4.l, d7
004736|bge.b|$47a8
004738|moveq|#$1, d0
00473A|bra.b|$47aa
00473C|move.b|$5302.l, d1
004742|ext.w|d1
004744|move.w|$61a2.l, d0
00474A|cmp.w|d1, d0
00474C|blt.b|$47a8
00474E|bra.b|$4738
004750|move.b|$52fe.l, d1
004756|ext.w|d1
004758|move.w|$61a6.l, d0
00475E|cmp.w|d1, d0
004760|blt.b|$4738
004762|move.b|$52fe.l, d1
004768|ext.w|d1
00476A|move.w|$61a6.l, d0
004770|cmp.w|d1, d0
004772|bne.b|$47a8
004774|move.l|#$52fe, -(a7)
00477A|jsr|$47b4.l
004780|addq.w|#$4, a7
004782|move.w|d0, d7
004784|cmp.w|$61a4.l, d7
00478A|beq.b|$4796
00478C|cmp.w|$61a4.l, d7
004792|ble.b|$47a8
004794|bra.b|$4738
004796|move.b|$5302.l, d0
00479C|ext.w|d0
00479E|subq.w|#$1, d0
0047A0|cmp.w|$61a2.l, d0
0047A6|bgt.b|$4738
0047A8|clr.w|d0
0047AA|movem.l|-$4(a6), d7
0047B0|unlk|a6
0047B2|rts|
0047B4|link.w|a6, #$fff4
0047B8|movem.l|d6-d7/a5, (a7)
0047BC|movea.l|$8(a6), a5
0047C0|move.b|$2(a5), d0
0047C4|ext.w|d0
0047C6|move.w|d0, d6
0047C8|bne.b|$47d2
0047CA|move.b|$1(a5), d0
0047CE|ext.w|d0
0047D0|bra.b|$481e
0047D2|move.b|$1(a5), d1
0047D6|ext.w|d1
0047D8|move.w|$61a4.l, d0
0047DE|sub.w|$61aa.l, d0
0047E4|add.w|d1, d0
0047E6|move.w|d0, d7
0047E8|tst.w|d6
0047EA|ble.b|$47fc
0047EC|tst.w|d7
0047EE|ble.b|$47f4
0047F0|subq.w|#$7, d7
0047F2|bra.b|$47ec
0047F4|addq.w|#$7, d7
0047F6|subq.w|#$1, d6
0047F8|bgt.b|$47f4
0047FA|bra.b|$481c
0047FC|movea.w|$61a6.l, a0
004802|adda.l|#$535a, a0
004808|move.b|(a0), d1
00480A|ext.w|d1
00480C|move.w|d7, d0
00480E|cmp.w|d1, d0
004810|bge.b|$4816
004812|addq.w|#$7, d7
004814|bra.b|$47fc
004816|subq.w|#$7, d7
004818|addq.w|#$1, d6
00481A|blt.b|$4816
00481C|move.w|d7, d0
00481E|movem.l|-$c(a6), d6-d7/a5
004824|unlk|a6
004826|rts|
004828|movea.l|$8(a7), a1
00482C|bra.b|$4832
00482E|lea.l|$8(a7), a1
004832|movem.l|d2-d3, -(a7)
004836|move.l|$c(a7), d1
00483A|bpl.b|$483e
00483C|neg.l|d1
00483E|move.l|(a1), d2
004840|bpl.b|$4844
004842|neg.l|d2
004844|lea.l|$484e(pc), a0
004848|jmp|$48d8.l
00484E|tst.b|$c(a7)
004852|bpl.b|$4860
004854|tst.l|d1
004856|beq.b|$485a
004858|addq.l|#$1, d0
00485A|tst.b|(a1)
00485C|bmi.b|$4866
00485E|bra.b|$4864
004860|tst.b|(a1)
004862|bpl.b|$4866
004864|neg.l|d0
004866|movem.l|(a7)+, d2-d3
00486A|rts|
00486C|movea.l|$8(a7), a0
004870|move.l|(a0), d1
004872|bra.b|$4878
004874|move.l|$8(a7), d1
004878|movem.l|d2-d4, -(a7)
00487C|move.l|d1, d4
00487E|bpl.b|$4882
004880|neg.l|d1
004882|move.l|$10(a7), d2
004886|bpl.b|$488c
004888|neg.l|d2
00488A|not.l|d4
00488C|lea.l|$4896(pc), a0
004890|jmp|$4902.l
004896|tst.l|d4
004898|bpl.b|$489c
00489A|neg.l|d0
00489C|movem.l|(a7)+, d2-d4
0048A0|rts|
0048A2|movea.l|$8(a7), a1
0048A6|bra.b|$48ac
0048A8|lea.l|$8(a7), a1
0048AC|movem.l|d2-d3, -(a7)
0048B0|move.l|(a1), d2
0048B2|bpl.b|$48b6
0048B4|neg.l|d2
0048B6|move.l|$c(a7), d1
0048BA|lea.l|$48c4(pc), a0
0048BE|jmp|$48d8.l
0048C4|move.l|d1, d0
0048C6|beq.b|$48d2
0048C8|tst.b|$c(a7)
0048CC|bpl.b|$48d2
0048CE|sub.l|d0, d2
0048D0|move.l|d2, d0
0048D2|movem.l|(a7)+, d2-d3
0048D6|rts|
0048D8|moveq|#$ff, d0
0048DA|tst.l|d2
0048DC|bne.b|$48e4
0048DE|moveq|#$0, d0
0048E0|jmp|(a0)
0048E2|lsr.l|#$1, d0
0048E4|lsl.l|#$1, d2
0048E6|bcc.b|$48e2
0048E8|roxr.l|#$1, d2
0048EA|cmp.l|d2, d1
0048EC|bcs.b|$48f6
0048EE|sub.l|d2, d1
0048F0|lsl.l|#$1, d0
0048F2|bcc.b|$48e8
0048F4|bra.b|$48fe
0048F6|ori.b|#$10, ccr
0048FA|roxl.l|#$1, d0
0048FC|bcc.b|$48e8
0048FE|not.l|d0
004900|jmp|(a0)
004902|move.w|d1, d0
004904|mulu.w|d2, d0
004906|move.l|d1, d3
004908|swap|d3
00490A|mulu.w|d2, d3
00490C|swap|d3
00490E|clr.w|d3
004910|add.l|d3, d0
004912|move.l|d2, d3
004914|swap|d3
004916|mulu.w|d1, d3
004918|swap|d3
00491A|clr.w|d3
00491C|add.l|d3, d0
00491E|jmp|(a0)
004920|link.w|a6, #$fff0
004924|movem.l|d5-d7/a5, (a7)
004928|movea.l|$8(a6), a5
00492C|clr.w|d5
00492E|clr.w|d7
004930|move.b|(a5), d0
004932|ext.w|d0
004934|move.w|d0, d6
004936|cmpi.w|#$20, d0
00493A|beq.b|$4942
00493C|cmpi.w|#$9, d6
004940|bne.b|$4946
004942|addq.l|#$1, a5
004944|bra.b|$4930
004946|cmpi.w|#$2d, d6
00494A|bne.b|$4950
00494C|moveq|#$1, d5
00494E|bra.b|$4956
004950|cmpi.w|#$2b, d6
004954|bne.b|$4958
004956|addq.l|#$1, a5
004958|move.b|(a5)+, d0
00495A|ext.w|d0
00495C|move.w|d0, d6
00495E|cmpi.w|#$30, d0
004962|blt.b|$497c
004964|cmpi.w|#$39, d6
004968|bgt.b|$497c
00496A|move.w|d6, d1
00496C|subi.w|#$30, d1
004970|move.w|d7, d0
004972|muls.w|#$a, d0
004976|sub.w|d1, d0
004978|move.w|d0, d7
00497A|bra.b|$4958
00497C|tst.w|d5
00497E|bne.b|$4986
004980|move.w|d7, d0
004982|neg.w|d0
004984|move.w|d0, d7
004986|move.w|d7, d0
004988|movem.l|-$10(a6), d5-d7/a5
00498E|unlk|a6
004990|rts|