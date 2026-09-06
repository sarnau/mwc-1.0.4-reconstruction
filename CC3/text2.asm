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
000046|move.l|a3, $4f50.l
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
000068|move.l|#$3d8a, (a1)+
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
00009A|adda.l|$4fa2.l, a1
0000A0|move.l|d1, $4fa2.l
0000A6|movea.l|a1, a7
0000A8|move.l|a1, $4(a5)
0000AC|move.l|a5, -(a7)
0000AE|move.l|a0, $3d48.l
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
0000DA|jsr|$29be.l
0000E0|moveq|#$2, d0
0000E2|move.w|d0, (a7)
0000E4|clr.w|-(a7)
0000E6|jsr|$29be.l
0000EC|move.w|d0, (a7)
0000EE|jsr|$2a16.l
0000F4|addq.w|#$4, a7
0000F6|suba.w|a6, a6
0000F8|jsr|$110.l
0000FE|adda.w|#$a, a7
000102|move.w|d0, -(a7)
000104|jsr|$2878.l
00010A|move.w|#$4c, -(a7)
00010E|trap|#$1
000110|link.w|a6, #$0
000114|move.l|#$3f0b, $49de.l
00011E|cmpi.w|#$3, $8(a6)
000124|bge.b|$12c
000126|jsr|$1f4.l
00012C|movea.l|$a(a6), a0
000130|move.l|$4(a0), -(a7)
000134|jsr|$17ba.l
00013A|addq.w|#$4, a7
00013C|move.l|#$3f0f, -(a7)
000142|movea.l|$a(a6), a0
000146|move.l|$8(a0), -(a7)
00014A|jsr|$200c.l
000150|addq.w|#$8, a7
000152|move.l|d0, $5142.l
000158|bne.b|$184
00015A|movea.l|$a(a6), a0
00015E|move.l|$8(a0), -(a7)
000162|move.l|#$3f12, -(a7)
000168|move.l|#$4ee6, -(a7)
00016E|jsr|$1a9e.l
000174|lea.l|$c(a7), a7
000178|moveq|#$1, d0
00017A|move.w|d0, -(a7)
00017C|jsr|$2878.l
000182|addq.w|#$2, a7
000184|cmpi.w|#$4, $8(a6)
00018A|bne.b|$1d6
00018C|move.l|#$3f24, -(a7)
000192|movea.l|$a(a6), a0
000196|move.l|$c(a0), -(a7)
00019A|jsr|$200c.l
0001A0|addq.w|#$8, a7
0001A2|move.l|d0, $5146.l
0001A8|bne.b|$1e0
0001AA|movea.l|$a(a6), a0
0001AE|move.l|$c(a0), -(a7)
0001B2|move.l|#$3f26, -(a7)
0001B8|move.l|#$4ee6, -(a7)
0001BE|jsr|$1a9e.l
0001C4|lea.l|$c(a7), a7
0001C8|moveq|#$1, d0
0001CA|move.w|d0, -(a7)
0001CC|jsr|$2878.l
0001D2|addq.w|#$2, a7
0001D4|bra.b|$1e0
0001D6|move.l|#$4ecc, $5146.l
0001E0|jsr|$21c.l
0001E6|move.w|d0, -(a7)
0001E8|jsr|$2878.l
0001EE|addq.w|#$2, a7
0001F0|unlk|a6
0001F2|rts|
0001F4|link.w|a6, #$0
0001F8|move.l|#$3f3a, -(a7)
0001FE|move.l|#$4ee6, -(a7)
000204|jsr|$1a9e.l
00020A|addq.w|#$8, a7
00020C|moveq|#$1, d0
00020E|move.w|d0, -(a7)
000210|jsr|$2878.l
000216|addq.w|#$2, a7
000218|unlk|a6
00021A|rts|
00021C|link.w|a6, #$ffea
000220|movem.l|d3-d7, (a7)
000224|move.l|$5142.l, -(a7)
00022A|jsr|$2060.l
000230|addq.w|#$4, a7
000232|move.l|d0, d6
000234|jsr|$14f2.l
00023A|move.w|d0, d7
00023C|cmpi.w|#$ffff, d0
000240|beq.w|$5ae
000244|cmpi.w|#$3, d7
000248|beq.w|$5ae
00024C|move.b|$514c.l, d0
000252|ext.w|d0
000254|andi.w|#$2, d0
000258|bne.b|$272
00025A|move.l|d6, -(a7)
00025C|move.l|#$3f5d, -(a7)
000262|move.l|$5146.l, -(a7)
000268|jsr|$1a9e.l
00026E|lea.l|$c(a7), a7
000272|move.w|d7, d0
000274|addq.w|#$1, d0
000276|cmpi.w|#$1e, d0
00027A|bhi.w|$59c
00027E|lsl.w|#$2, d0
000280|movea.w|d0, a0
000282|adda.l|#$3b6e, a0
000288|movea.l|(a0), a0
00028A|jmp|(a0)
00028C|bra.b|$224
00028E|move.w|#$80, -(a7)
000292|move.l|#$50c2, -(a7)
000298|jsr|$157c.l
00029E|addq.w|#$6, a7
0002A0|move.b|$514c.l, d0
0002A6|ext.w|d0
0002A8|andi.w|#$2, d0
0002AC|beq.b|$2c2
0002AE|move.l|#$50c2, -(a7)
0002B4|move.w|d7, -(a7)
0002B6|jsr|$131c.l
0002BC|addq.w|#$6, a7
0002BE|bra.w|$224
0002C2|move.l|#$50c2, -(a7)
0002C8|move.w|d7, d0
0002CA|ext.l|d0
0002CC|lsl.l|#$2, d0
0002CE|movea.l|d0, a0
0002D0|adda.l|#$3d8e, a0
0002D6|move.l|(a0), -(a7)
0002D8|move.l|#$3f63, -(a7)
0002DE|move.l|$5146.l, -(a7)
0002E4|jsr|$1a9e.l
0002EA|lea.l|$10(a7), a7
0002EE|cmpi.w|#$4, d7
0002F2|beq.b|$2fc
0002F4|cmpi.w|#$5, d7
0002F8|bne.w|$224
0002FC|move.l|#$50c2, -(a7)
000302|move.l|#$3f6b, -(a7)
000308|move.l|$5146.l, -(a7)
00030E|jsr|$1a9e.l
000314|lea.l|$c(a7), a7
000318|bra.w|$224
00031C|move.b|$514c.l, d0
000322|ext.w|d0
000324|andi.w|#$2, d0
000328|beq.b|$340
00032A|jsr|$152c.l
000330|move.w|d0, -(a7)
000332|move.w|d7, -(a7)
000334|jsr|$13c8.l
00033A|addq.w|#$4, a7
00033C|bra.w|$224
000340|jsr|$152c.l
000346|move.w|d0, -(a7)
000348|move.l|#$3f71, -(a7)
00034E|move.l|$5146.l, -(a7)
000354|jsr|$1a9e.l
00035A|lea.l|$a(a7), a7
00035E|bra.w|$224
000362|jsr|$152c.l
000368|move.w|d0, $507e.l
00036E|move.b|$514c.l, d0
000374|ext.w|d0
000376|andi.w|#$2, d0
00037A|beq.b|$384
00037C|move.w|$507e.l, -(a7)
000382|bra.b|$332
000384|move.w|$507e.l, -(a7)
00038A|move.w|d7, d0
00038C|ext.l|d0
00038E|lsl.l|#$2, d0
000390|movea.l|d0, a0
000392|adda.l|#$3d8e, a0
000398|move.l|(a0), -(a7)
00039A|move.l|#$3f77, -(a7)
0003A0|move.l|$5146.l, -(a7)
0003A6|jsr|$1a9e.l
0003AC|lea.l|$e(a7), a7
0003B0|bra.w|$224
0003B4|move.b|$514c.l, d0
0003BA|ext.w|d0
0003BC|andi.w|#$2, d0
0003C0|bne.w|$32a
0003C4|jsr|$152c.l
0003CA|move.w|d0, -(a7)
0003CC|move.w|d7, d0
0003CE|ext.l|d0
0003D0|lsl.l|#$2, d0
0003D2|movea.l|d0, a0
0003D4|adda.l|#$3d8e, a0
0003DA|move.l|(a0), -(a7)
0003DC|move.l|#$3f7f, -(a7)
0003E2|bra.b|$3a0
0003E4|jsr|$638.l
0003EA|bra.w|$224
0003EE|moveq|#$1, d0
0003F0|move.w|d0, -(a7)
0003F2|jsr|$5ce.l
0003F8|addq.w|#$2, a7
0003FA|bra.w|$224
0003FE|move.w|d7, d0
000400|ext.l|d0
000402|lsl.l|#$2, d0
000404|movea.l|d0, a0
000406|adda.l|#$3d8e, a0
00040C|move.l|(a0), -(a7)
00040E|move.l|#$3f86, -(a7)
000414|bra.w|$308
000418|jsr|$11ba.l
00041E|bra.w|$224
000422|jsr|$152c.l
000428|move.w|d0, -(a7)
00042A|move.l|#$3f8b, -(a7)
000430|bra.w|$34e
000434|jsr|$12b4.l
00043A|bra.w|$224
00043E|move.b|$514c.l, d0
000444|ext.w|d0
000446|andi.w|#$2, d0
00044A|beq.b|$456
00044C|jsr|$14f2.l
000452|bra.w|$330
000456|jsr|$14f2.l
00045C|ext.l|d0
00045E|lsl.l|#$2, d0
000460|movea.l|d0, a0
000462|adda.l|#$4c34, a0
000468|move.l|(a0), -(a7)
00046A|move.l|#$3f96, -(a7)
000470|bra.w|$308
000474|move.b|$514c.l, d0
00047A|ext.w|d0
00047C|andi.w|#$2, d0
000480|bne.b|$44c
000482|jsr|$14f2.l
000488|move.w|d0, -(a7)
00048A|move.l|#$3fa1, -(a7)
000490|bra.w|$34e
000494|jsr|$152c.l
00049A|move.w|d0, d5
00049C|jsr|$152c.l
0004A2|move.w|d0, d4
0004A4|move.w|d7, d0
0004A6|ext.l|d0
0004A8|lsl.l|#$2, d0
0004AA|movea.l|d0, a0
0004AC|adda.l|#$3d8e, a0
0004B2|move.l|(a0), -(a7)
0004B4|move.l|#$3fac, -(a7)
0004BA|move.l|$5146.l, -(a7)
0004C0|jsr|$1a9e.l
0004C6|lea.l|$c(a7), a7
0004CA|move.w|d4, d0
0004CC|subq.w|#$1, d4
0004CE|tst.w|d0
0004D0|beq.b|$4f2
0004D2|jsr|$152c.l
0004D8|move.w|d0, -$2(a6)
0004DC|jsr|$152c.l
0004E2|move.w|d0, d3
0004E4|move.w|d3, -(a7)
0004E6|move.w|-$2(a6), -(a7)
0004EA|move.l|#$3fb0, -(a7)
0004F0|bra.b|$4ba
0004F2|move.w|d5, -(a7)
0004F4|move.l|#$3fba, -(a7)
0004FA|bra.w|$34e
0004FE|move.l|#$3fc5, -(a7)
000504|move.l|$5146.l, -(a7)
00050A|jsr|$1a9e.l
000510|addq.w|#$8, a7
000512|jsr|$14f2.l
000518|move.w|d0, d4
00051A|clr.w|d5
00051C|move.w|d4, d0
00051E|subq.w|#$1, d4
000520|tst.w|d0
000522|beq.b|$560
000524|move.w|d5, d0
000526|addq.w|#$1, d5
000528|tst.w|d0
00052A|beq.b|$540
00052C|move.l|#$3fd1, -(a7)
000532|move.l|$5146.l, -(a7)
000538|jsr|$1a9e.l
00053E|addq.w|#$8, a7
000540|jsr|$14f2.l
000546|move.w|d0, -(a7)
000548|move.l|#$3fd3, -(a7)
00054E|move.l|$5146.l, -(a7)
000554|jsr|$1a9e.l
00055A|lea.l|$a(a7), a7
00055E|bra.b|$51c
000560|move.l|#$3fd6, -(a7)
000566|move.l|$5146.l, -(a7)
00056C|jsr|$1a9e.l
000572|addq.w|#$8, a7
000574|bra.w|$224
000578|move.w|d7, -(a7)
00057A|jsr|$b0a.l
000580|bra.w|$3f8
000584|jsr|$f4a.l
00058A|bra.w|$224
00058E|move.l|#$3fd8, -(a7)
000594|jsr|$1616.l
00059A|addq.w|#$4, a7
00059C|move.w|d7, -(a7)
00059E|move.l|#$3fe7, -(a7)
0005A4|jsr|$1780.l
0005AA|bra.w|$2bc
0005AE|cmpi.w|#$3, d7
0005B2|beq.b|$5c2
0005B4|move.l|#$3ff1, -(a7)
0005BA|jsr|$1616.l
0005C0|addq.w|#$4, a7
0005C2|clr.w|d0
0005C4|movem.l|-$16(a6), d3-d7
0005CA|unlk|a6
0005CC|rts|
0005CE|link.w|a6, #$fffc
0005D2|clr.w|$5152.l
0005D8|moveq|#$1, d0
0005DA|move.w|d0, -(a7)
0005DC|jsr|$684.l
0005E2|addq.w|#$2, a7
0005E4|move.l|d0, -$4(a6)
0005E8|movea.l|-$4(a6), a0
0005EC|move.w|$5150.l, (a0)
0005F2|move.l|-$4(a6), -(a7)
0005F6|jsr|$988.l
0005FC|addq.w|#$4, a7
0005FE|move.b|$514c.l, d0
000604|ext.w|d0
000606|andi.w|#$2, d0
00060A|beq.b|$620
00060C|tst.w|$5152.l
000612|bne.b|$62e
000614|move.l|-$4(a6), d0
000618|cmp.l|$4000.l, d0
00061E|bne.b|$62e
000620|move.w|$5150.l, -(a7)
000626|jsr|$9ba.l
00062C|addq.w|#$2, a7
00062E|addq.w|#$1, $5150.l
000634|unlk|a6
000636|rts|
000638|link.w|a6, #$fffc
00063C|movem.l|d7, (a7)
000640|jsr|$152c.l
000646|move.w|d0, d7
000648|move.b|$514c.l, d0
00064E|ext.w|d0
000650|andi.w|#$2, d0
000654|beq.b|$662
000656|move.w|d7, -(a7)
000658|jsr|$9ba.l
00065E|addq.w|#$2, a7
000660|bra.b|$67a
000662|move.w|d7, -(a7)
000664|move.l|#$416d, -(a7)
00066A|move.l|$5146.l, -(a7)
000670|jsr|$1a9e.l
000676|lea.l|$a(a7), a7
00067A|movem.l|-$4(a6), d7
000680|unlk|a6
000682|rts|
000684|link.w|a6, #$ffee
000688|movem.l|d7/a5, (a7)
00068C|clr.l|-$4(a6)
000690|movea.l|#$5154, a5
000696|clr.b|(a5)
000698|move.b|$514c.l, d0
00069E|ext.w|d0
0006A0|andi.w|#$2, d0
0006A4|bne.b|$6ae
0006A6|cmpi.w|#$1, $8(a6)
0006AC|ble.b|$6be
0006AE|clr.w|d7
0006B0|cmp.w|$8(a6), d7
0006B4|bge.b|$6be
0006B6|moveq|#$9, d0
0006B8|move.b|d0, (a5)+
0006BA|addq.w|#$1, d7
0006BC|bra.b|$6b0
0006BE|jsr|$14f2.l
0006C4|move.w|d0, d7
0006C6|jsr|$152c.l
0006CC|move.w|d0, -$6(a6)
0006D0|move.w|-$6(a6), -(a7)
0006D4|move.l|#$4182, -(a7)
0006DA|move.l|a5, -(a7)
0006DC|jsr|$1ab6.l
0006E2|lea.l|$a(a7), a7
0006E6|move.l|a5, -(a7)
0006E8|jsr|$1a62.l
0006EE|addq.w|#$4, a7
0006F0|adda.w|d0, a5
0006F2|move.w|d7, d0
0006F4|ext.l|d0
0006F6|lsl.l|#$2, d0
0006F8|movea.l|d0, a0
0006FA|adda.l|#$4004, a0
000700|tst.l|(a0)
000702|beq.b|$732
000704|move.w|d7, d0
000706|ext.l|d0
000708|lsl.l|#$2, d0
00070A|movea.l|d0, a0
00070C|adda.l|#$4004, a0
000712|move.l|(a0), -(a7)
000714|move.l|#$40a8, -(a7)
00071A|move.l|a5, -(a7)
00071C|jsr|$1ab6.l
000722|lea.l|$c(a7), a7
000726|move.l|a5, -(a7)
000728|jsr|$1a62.l
00072E|addq.w|#$4, a7
000730|adda.w|d0, a5
000732|cmpi.w|#$1d, d7
000736|beq.b|$73e
000738|cmpi.w|#$1e, d7
00073C|bne.b|$746
00073E|moveq|#$1, d0
000740|move.w|d0, $5152.l
000746|cmpi.w|#$1f, d7
00074A|blt.b|$7c8
00074C|cmpi.w|#$26, d7
000750|bge.b|$762
000752|jsr|$152c.l
000758|move.w|d0, -(a7)
00075A|move.l|#$40a4, -(a7)
000760|bra.b|$7b0
000762|jsr|$14f2.l
000768|move.w|d0, -$8(a6)
00076C|jsr|$14f2.l
000772|move.w|d0, -$a(a6)
000776|tst.w|-$8(a6)
00077A|beq.b|$7a2
00077C|move.w|-$a(a6), -(a7)
000780|move.w|-$8(a6), -(a7)
000784|move.l|#$418b, -(a7)
00078A|move.l|a5, -(a7)
00078C|jsr|$1ab6.l
000792|lea.l|$c(a7), a7
000796|move.l|a5, -(a7)
000798|jsr|$1a62.l
00079E|addq.w|#$4, a7
0007A0|adda.w|d0, a5
0007A2|jsr|$152c.l
0007A8|move.w|d0, -(a7)
0007AA|move.l|#$40b2, -(a7)
0007B0|move.l|a5, -(a7)
0007B2|jsr|$1ab6.l
0007B8|lea.l|$a(a7), a7
0007BC|move.l|a5, -(a7)
0007BE|jsr|$1a62.l
0007C4|addq.w|#$4, a7
0007C6|adda.w|d0, a5
0007C8|move.w|#$80, -(a7)
0007CC|move.l|#$50c2, -(a7)
0007D2|jsr|$157c.l
0007D8|addq.w|#$6, a7
0007DA|move.l|#$50c2, -(a7)
0007E0|move.l|#$40ac, -(a7)
0007E6|move.l|a5, -(a7)
0007E8|jsr|$1ab6.l
0007EE|lea.l|$c(a7), a7
0007F2|move.l|a5, -(a7)
0007F4|jsr|$1a62.l
0007FA|addq.w|#$4, a7
0007FC|adda.w|d0, a5
0007FE|jsr|$14f2.l
000804|move.w|d0, d7
000806|cmpi.w|#$15, d7
00080A|bge.w|$946
00080E|move.w|d7, d0
000810|ext.l|d0
000812|lsl.l|#$2, d0
000814|movea.l|d0, a0
000816|adda.l|#$4004, a0
00081C|tst.l|(a0)
00081E|beq.b|$84e
000820|move.w|d7, d0
000822|ext.l|d0
000824|lsl.l|#$2, d0
000826|movea.l|d0, a0
000828|adda.l|#$4004, a0
00082E|move.l|(a0), -(a7)
000830|move.l|#$40a8, -(a7)
000836|move.l|a5, -(a7)
000838|jsr|$1ab6.l
00083E|lea.l|$c(a7), a7
000842|move.l|a5, -(a7)
000844|jsr|$1a62.l
00084A|addq.w|#$4, a7
00084C|adda.w|d0, a5
00084E|cmpi.w|#$12, d7
000852|bge.b|$88a
000854|jsr|$152c.l
00085A|move.w|d0, -$8(a6)
00085E|tst.w|d7
000860|beq.b|$88a
000862|cmpi.w|#$10, d7
000866|beq.b|$88a
000868|move.w|-$8(a6), -(a7)
00086C|move.l|#$40b2, -(a7)
000872|move.l|a5, -(a7)
000874|jsr|$1ab6.l
00087A|lea.l|$a(a7), a7
00087E|move.l|a5, -(a7)
000880|jsr|$1a62.l
000886|addq.w|#$4, a7
000888|adda.w|d0, a5
00088A|cmpi.w|#$12, d7
00088E|bne.b|$904
000890|addq.w|#$1, $8(a6)
000894|jsr|$152c.l
00089A|move.w|d0, d7
00089C|move.w|d7, -(a7)
00089E|move.l|#$41a1, -(a7)
0008A4|move.l|a5, -(a7)
0008A6|jsr|$1ab6.l
0008AC|lea.l|$a(a7), a7
0008B0|jsr|$a68.l
0008B6|move.l|d0, -$4(a6)
0008BA|tst.w|d7
0008BC|ble.b|$8dc
0008BE|move.w|$8(a6), -(a7)
0008C2|jsr|$684.l
0008C8|addq.w|#$2, a7
0008CA|move.l|d0, -(a7)
0008CC|move.l|-$4(a6), -(a7)
0008D0|jsr|$aca.l
0008D6|addq.w|#$8, a7
0008D8|subq.w|#$1, d7
0008DA|bra.b|$8ba
0008DC|subq.w|#$1, $8(a6)
0008E0|movea.l|#$5154, a5
0008E6|move.l|#$41a8, -(a7)
0008EC|move.l|a5, -(a7)
0008EE|jsr|$1a40.l
0008F4|addq.w|#$8, a7
0008F6|move.l|a5, -(a7)
0008F8|jsr|$1a62.l
0008FE|addq.w|#$4, a7
000900|adda.w|d0, a5
000902|bra.b|$95a
000904|cmpi.w|#$13, d7
000908|bne.b|$93c
00090A|jsr|$152c.l
000910|move.w|#$80, -(a7)
000914|move.l|#$50c2, -(a7)
00091A|jsr|$157c.l
000920|addq.w|#$6, a7
000922|move.l|#$50c2, -(a7)
000928|move.l|#$40ac, -(a7)
00092E|move.l|a5, -(a7)
000930|jsr|$1ab6.l
000936|lea.l|$c(a7), a7
00093A|bra.b|$8f6
00093C|cmpi.w|#$c, d7
000940|bge.w|$7fe
000944|bra.b|$95a
000946|move.w|d7, -(a7)
000948|move.l|#$41ab, -(a7)
00094E|jsr|$1780.l
000954|addq.w|#$6, a7
000956|bra.w|$7fe
00095A|move.l|#$41c6, -(a7)
000960|move.l|a5, -(a7)
000962|jsr|$1ab6.l
000968|addq.w|#$8, a7
00096A|jsr|$a68.l
000970|move.l|d0, -(a7)
000972|move.l|-$4(a6), -(a7)
000976|jsr|$aca.l
00097C|addq.w|#$8, a7
00097E|movem.l|-$12(a6), d7/a5
000984|unlk|a6
000986|rts|
000988|link.w|a6, #$fffc
00098C|movem.l|a5, (a7)
000990|movea.l|#$4000, a5
000996|tst.l|(a5)
000998|beq.b|$9ac
00099A|move.l|(a5), d0
00099C|move.l|d0, -(a7)
00099E|move.w|#$2, d0
0009A2|ext.l|d0
0009A4|add.l|d0, (a7)
0009A6|move.l|(a7)+, d0
0009A8|movea.l|d0, a5
0009AA|bra.b|$996
0009AC|move.l|$8(a6), (a5)
0009B0|movem.l|-$4(a6), a5
0009B6|unlk|a6
0009B8|rts|
0009BA|link.w|a6, #$fff8
0009BE|movem.l|a4-a5, (a7)
0009C2|movea.l|$4000.l, a5
0009C8|move.l|a5, d0
0009CA|beq.w|$a5e
0009CE|move.w|(a5), d0
0009D0|cmp.w|$8(a6), d0
0009D4|bgt.w|$a5e
0009D8|move.l|$2(a5), $4000.l
0009E0|move.b|$514c.l, d0
0009E6|ext.w|d0
0009E8|andi.w|#$2, d0
0009EC|beq.b|$a02
0009EE|move.l|$5146.l, -(a7)
0009F4|move.l|#$41c8, -(a7)
0009FA|jsr|$1f84.l
000A00|addq.w|#$8, a7
000A02|move.l|$5146.l, -(a7)
000A08|pea.l|$a(a5)
000A0C|jsr|$1f84.l
000A12|addq.w|#$8, a7
000A14|movea.l|$6(a5), a4
000A18|move.l|a5, -(a7)
000A1A|jsr|$19da.l
000A20|addq.w|#$4, a7
000A22|move.l|a4, d0
000A24|beq.b|$9c2
000A26|move.b|$514c.l, d0
000A2C|ext.w|d0
000A2E|andi.w|#$2, d0
000A32|beq.b|$a48
000A34|move.l|$5146.l, -(a7)
000A3A|move.l|#$41ca, -(a7)
000A40|jsr|$1f84.l
000A46|addq.w|#$8, a7
000A48|move.l|$5146.l, -(a7)
000A4E|pea.l|$a(a4)
000A52|jsr|$1f84.l
000A58|addq.w|#$8, a7
000A5A|movea.l|a4, a5
000A5C|bra.b|$a14
000A5E|movem.l|-$8(a6), a4-a5
000A64|unlk|a6
000A66|rts|
000A68|link.w|a6, #$fffc
000A6C|movem.l|a5, (a7)
000A70|move.l|#$5154, -(a7)
000A76|jsr|$1a62.l
000A7C|addq.w|#$4, a7
000A7E|addi.w|#$b, d0
000A82|move.w|d0, -(a7)
000A84|jsr|$19c2.l
000A8A|addq.w|#$2, a7
000A8C|movea.l|d0, a5
000A8E|move.l|a5, d0
000A90|bne.b|$aa0
000A92|move.l|#$41cc, -(a7)
000A98|jsr|$17a4.l
000A9E|addq.w|#$4, a7
000AA0|moveq|#$ff, d0
000AA2|move.w|d0, (a5)
000AA4|clr.l|$6(a5)
000AA8|clr.l|$2(a5)
000AAC|move.l|#$5154, -(a7)
000AB2|pea.l|$a(a5)
000AB6|jsr|$1a40.l
000ABC|addq.w|#$8, a7
000ABE|move.l|a5, d0
000AC0|movem.l|-$4(a6), a5
000AC6|unlk|a6
000AC8|rts|
000ACA|link.w|a6, #$fffc
000ACE|movem.l|a5, (a7)
000AD2|tst.l|$8(a6)
000AD6|bne.b|$ade
000AD8|move.l|$c(a6), d0
000ADC|bra.b|$b00
000ADE|move.l|$8(a6), d0
000AE2|move.l|d0, -(a7)
000AE4|move.w|#$6, d0
000AE8|ext.l|d0
000AEA|add.l|d0, (a7)
000AEC|move.l|(a7)+, d0
000AEE|movea.l|d0, a5
000AF0|tst.l|(a5)
000AF2|beq.b|$af8
000AF4|move.l|(a5), d0
000AF6|bra.b|$ae2
000AF8|move.l|$c(a6), (a5)
000AFC|move.l|$8(a6), d0
000B00|movem.l|-$4(a6), a5
000B06|unlk|a6
000B08|rts|
000B0A|link.w|a6, #$0
000B0E|move.w|$8(a6), d0
000B12|ext.l|d0
000B14|lsl.l|#$2, d0
000B16|movea.l|d0, a0
000B18|adda.l|#$3d8e, a0
000B1E|move.l|(a0), -(a7)
000B20|move.l|#$50c2, -(a7)
000B26|jsr|$1a40.l
000B2C|addq.w|#$8, a7
000B2E|cmpi.w|#$15, $8(a6)
000B34|beq.b|$b3e
000B36|cmpi.w|#$16, $8(a6)
000B3C|bne.b|$b6e
000B3E|jsr|$152c.l
000B44|move.w|d0, -(a7)
000B46|move.w|$8(a6), d0
000B4A|ext.l|d0
000B4C|lsl.l|#$2, d0
000B4E|movea.l|d0, a0
000B50|adda.l|#$3d8e, a0
000B56|move.l|(a0), -(a7)
000B58|move.l|#$41d4, -(a7)
000B5E|move.l|#$50c2, -(a7)
000B64|jsr|$1ab6.l
000B6A|lea.l|$e(a7), a7
000B6E|move.l|#$50c2, -(a7)
000B74|jsr|$ede.l
000B7A|addq.w|#$4, a7
000B7C|clr.w|-(a7)
000B7E|jsr|$ba6.l
000B84|addq.w|#$2, a7
000B86|move.l|$5146.l, -(a7)
000B8C|moveq|#$9, d0
000B8E|move.w|d0, -(a7)
000B90|jsr|$1fb6.l
000B96|addq.w|#$6, a7
000B98|clr.l|-(a7)
000B9A|jsr|$ede.l
000BA0|addq.w|#$4, a7
000BA2|unlk|a6
000BA4|rts|
000BA6|link.w|a6, #$ffe0
000BAA|movem.l|d5-d7, (a7)
000BAE|jsr|$152c.l
000BB4|move.w|d0, d6
000BB6|beq.w|$ed4
000BBA|move.l|$5146.l, -(a7)
000BC0|moveq|#$9, d0
000BC2|move.w|d0, -(a7)
000BC4|jsr|$1fb6.l
000BCA|addq.w|#$6, a7
000BCC|move.w|$8(a6), d7
000BD0|move.w|d7, d0
000BD2|subq.w|#$1, d7
000BD4|tst.w|d0
000BD6|beq.b|$bec
000BD8|move.l|$5146.l, -(a7)
000BDE|moveq|#$20, d0
000BE0|move.w|d0, -(a7)
000BE2|jsr|$1fb6.l
000BE8|addq.w|#$6, a7
000BEA|bra.b|$bd0
000BEC|cmpi.w|#$a, d6
000BF0|bge.b|$c08
000BF2|move.w|d6, d1
000BF4|ext.l|d1
000BF6|lsl.l|#$2, d1
000BF8|movea.l|d1, a0
000BFA|adda.l|#$4a48, a0
000C00|move.l|(a0), d0
000C02|move.l|d0, -$4(a6)
000C06|bra.b|$c6c
000C08|cmpi.w|#$14, d6
000C0C|bge.b|$c22
000C0E|move.w|d6, d1
000C10|subi.w|#$a, d1
000C14|ext.l|d1
000C16|lsl.l|#$2, d1
000C18|movea.l|d1, a0
000C1A|adda.l|#$4c9c, a0
000C20|bra.b|$c00
000C22|cmpi.w|#$50, d6
000C26|bge.b|$c3c
000C28|move.w|d6, d1
000C2A|subi.w|#$14, d1
000C2E|ext.l|d1
000C30|lsl.l|#$2, d1
000C32|movea.l|d1, a0
000C34|adda.l|#$4a98, a0
000C3A|bra.b|$c00
000C3C|cmpi.w|#$64, d6
000C40|bge.b|$c56
000C42|move.w|d6, d1
000C44|subi.w|#$50, d1
000C48|ext.l|d1
000C4A|lsl.l|#$2, d1
000C4C|movea.l|d1, a0
000C4E|adda.l|#$4cc4, a0
000C54|bra.b|$c00
000C56|move.w|d6, -(a7)
000C58|move.l|#$41de, -(a7)
000C5E|move.l|-$4(a6), -(a7)
000C62|jsr|$1ab6.l
000C68|lea.l|$a(a7), a7
000C6C|jsr|$14f2.l
000C72|move.w|d0, d5
000C74|move.w|d5, d0
000C76|ext.l|d0
000C78|lsl.l|#$2, d0
000C7A|movea.l|d0, a0
000C7C|adda.l|#$4dc8, a0
000C82|move.l|(a0), -(a7)
000C84|move.l|-$4(a6), -(a7)
000C88|move.l|#$41e8, -(a7)
000C8E|move.l|$5146.l, -(a7)
000C94|jsr|$1a9e.l
000C9A|lea.l|$10(a7), a7
000C9E|cmpi.w|#$9, d5
000CA2|bne.b|$cc2
000CA4|jsr|$152c.l
000CAA|move.w|d0, -(a7)
000CAC|move.l|#$41ef, -(a7)
000CB2|move.l|$5146.l, -(a7)
000CB8|jsr|$1a9e.l
000CBE|lea.l|$a(a7), a7
000CC2|move.w|d6, d0
000CC4|movea.l|#$3bea, a0
000CCA|move.w|#$9, d1
000CCE|bra.b|$cd2
000CD0|addq.w|#$4, a0
000CD2|cmp.w|(a0)+, d0
000CD4|dbeq|d1, $cd0
000CD8|movea.l|(a0), a0
000CDA|jmp|(a0)
000CDC|move.l|$5146.l, -(a7)
000CE2|moveq|#$a, d0
000CE4|move.w|d0, -(a7)
000CE6|jsr|$1fb6.l
000CEC|addq.w|#$6, a7
000CEE|bra.w|$ed4
000CF2|move.w|d6, -(a7)
000CF4|jsr|$129a.l
000CFA|bra.w|$ed2
000CFE|jsr|$152c.l
000D04|move.w|d0, -(a7)
000D06|move.l|#$41fb, -(a7)
000D0C|move.l|$5146.l, -(a7)
000D12|jsr|$1a9e.l
000D18|lea.l|$a(a7), a7
000D1C|bra.b|$cdc
000D1E|jsr|$1554.l
000D24|move.l|d0, -(a7)
000D26|move.l|#$41fe, -(a7)
000D2C|move.l|$5146.l, -(a7)
000D32|jsr|$1a9e.l
000D38|lea.l|$c(a7), a7
000D3C|bra.b|$cdc
000D3E|pea.l|-$e(a6)
000D42|jsr|$1508.l
000D48|addq.w|#$4, a7
000D4A|pea.l|-$e(a6)
000D4E|jsr|$126a.l
000D54|addq.w|#$4, a7
000D56|bra.b|$cdc
000D58|jsr|$152c.l
000D5E|ext.l|d0
000D60|lsl.l|#$2, d0
000D62|movea.l|d0, a0
000D64|adda.l|#$4d14, a0
000D6A|move.l|(a0), -(a7)
000D6C|move.l|#$4202, -(a7)
000D72|bra.b|$d2c
000D74|jsr|$152c.l
000D7A|move.w|d0, -(a7)
000D7C|move.l|#$4205, -(a7)
000D82|bra.b|$d0c
000D84|jsr|$152c.l
000D8A|move.w|d0, -$10(a6)
000D8E|jsr|$14f2.l
000D94|move.w|d0, -$6(a6)
000D98|move.w|-$6(a6), d0
000D9C|ext.l|d0
000D9E|lsl.l|#$2, d0
000DA0|movea.l|d0, a0
000DA2|adda.l|#$4c34, a0
000DA8|move.l|(a0), -(a7)
000DAA|move.l|#$420b, -(a7)
000DB0|move.l|$5146.l, -(a7)
000DB6|jsr|$1a9e.l
000DBC|lea.l|$c(a7), a7
000DC0|cmpi.w|#$5, d6
000DC4|bne.b|$de6
000DC6|jsr|$152c.l
000DCC|move.w|d0, -(a7)
000DCE|move.l|#$420f, -(a7)
000DD4|move.l|$5146.l, -(a7)
000DDA|jsr|$1a9e.l
000DE0|lea.l|$a(a7), a7
000DE4|bra.b|$e14
000DE6|move.w|#$80, -(a7)
000DEA|move.l|#$50c2, -(a7)
000DF0|jsr|$157c.l
000DF6|addq.w|#$6, a7
000DF8|move.l|#$50c2, -(a7)
000DFE|move.l|#$4213, -(a7)
000E04|move.l|$5146.l, -(a7)
000E0A|jsr|$1a9e.l
000E10|lea.l|$c(a7), a7
000E14|tst.w|-$10(a6)
000E18|beq.w|$cdc
000E1C|tst.w|-$10(a6)
000E20|ble.b|$e34
000E22|move.l|$5146.l, -(a7)
000E28|moveq|#$2b, d0
000E2A|move.w|d0, -(a7)
000E2C|jsr|$1fb6.l
000E32|addq.w|#$6, a7
000E34|move.w|-$10(a6), -(a7)
000E38|move.l|#$4216, -(a7)
000E3E|bra.w|$d0c
000E42|jsr|$14f2.l
000E48|move.w|d0, -$12(a6)
000E4C|jsr|$14f2.l
000E52|move.w|d0, -$14(a6)
000E56|move.w|-$12(a6), -(a7)
000E5A|move.w|-$14(a6), -(a7)
000E5E|move.l|#$4219, -(a7)
000E64|move.l|$5146.l, -(a7)
000E6A|jsr|$1a9e.l
000E70|lea.l|$c(a7), a7
000E74|move.w|$8(a6), d0
000E78|addq.w|#$2, d0
000E7A|move.w|d0, -(a7)
000E7C|jsr|$ba6.l
000E82|addq.w|#$2, a7
000E84|bra.w|$cdc
000E88|cmpi.w|#$14, d6
000E8C|bge.b|$e98
000E8E|move.w|d6, -(a7)
000E90|jsr|$1280.l
000E96|bra.b|$e82
000E98|cmpi.w|#$50, d6
000E9C|bge.w|$cf2
000EA0|move.l|#$422a, -(a7)
000EA6|move.l|$5146.l, -(a7)
000EAC|jsr|$1a9e.l
000EB2|addq.w|#$8, a7
000EB4|move.w|$8(a6), d0
000EB8|addq.w|#$2, d0
000EBA|move.w|d0, -(a7)
000EBC|jsr|$ba6.l
000EC2|addq.w|#$2, a7
000EC4|move.w|$8(a6), d0
000EC8|addq.w|#$2, d0
000ECA|move.w|d0, -(a7)
000ECC|jsr|$ba6.l
000ED2|addq.w|#$2, a7
000ED4|movem.l|-$20(a6), d5-d7
000EDA|unlk|a6
000EDC|rts|
000EDE|link.w|a6, #$fff8
000EE2|movem.l|d7/a5, (a7)
000EE6|movea.l|$8(a6), a5
000EEA|moveq|#$40, d7
000EEC|move.l|a5, d0
000EEE|beq.b|$f16
000EF0|move.l|a5, -(a7)
000EF2|move.l|#$422c, -(a7)
000EF8|move.l|$5146.l, -(a7)
000EFE|jsr|$1a9e.l
000F04|lea.l|$c(a7), a7
000F08|move.l|a5, -(a7)
000F0A|jsr|$1a62.l
000F10|addq.w|#$4, a7
000F12|addq.w|#$1, d0
000F14|sub.w|d0, d7
000F16|subq.w|#$1, d7
000F18|blt.b|$f2e
000F1A|move.l|$5146.l, -(a7)
000F20|moveq|#$2d, d0
000F22|move.w|d0, -(a7)
000F24|jsr|$1fb6.l
000F2A|addq.w|#$6, a7
000F2C|bra.b|$f16
000F2E|move.l|$5146.l, -(a7)
000F34|moveq|#$a, d0
000F36|move.w|d0, -(a7)
000F38|jsr|$1fb6.l
000F3E|addq.w|#$6, a7
000F40|movem.l|-$8(a6), d7/a5
000F46|unlk|a6
000F48|rts|
000F4A|link.w|a6, #$fff0
000F4E|movem.l|d5-d7/a5, (a7)
000F52|move.l|$5146.l, -(a7)
000F58|moveq|#$9, d0
000F5A|move.w|d0, -(a7)
000F5C|jsr|$1fb6.l
000F62|addq.w|#$6, a7
000F64|jsr|$14f2.l
000F6A|move.w|d0, d7
000F6C|move.w|d7, d0
000F6E|muls.w|#$6, d0
000F72|addi.l|#$4230, d0
000F78|movea.l|d0, a5
000F7A|move.l|(a5), -(a7)
000F7C|move.l|#$4837, -(a7)
000F82|move.l|$5146.l, -(a7)
000F88|jsr|$1a9e.l
000F8E|lea.l|$c(a7), a7
000F92|move.b|$4(a5), d0
000F96|ext.w|d0
000F98|move.w|d0, d5
000F9A|clr.w|d6
000F9C|cmp.w|d6, d5
000F9E|ble.b|$fda
000FA0|tst.w|d6
000FA2|bne.b|$fb8
000FA4|move.l|$5146.l, -(a7)
000FAA|moveq|#$9, d0
000FAC|move.w|d0, -(a7)
000FAE|jsr|$1fb6.l
000FB4|addq.w|#$6, a7
000FB6|bra.b|$fcc
000FB8|move.l|#$483a, -(a7)
000FBE|move.l|$5146.l, -(a7)
000FC4|jsr|$1a9e.l
000FCA|addq.w|#$8, a7
000FCC|move.l|a5, -(a7)
000FCE|jsr|$ff6.l
000FD4|addq.w|#$4, a7
000FD6|addq.w|#$1, d6
000FD8|bra.b|$f9c
000FDA|move.l|$5146.l, -(a7)
000FE0|moveq|#$a, d0
000FE2|move.w|d0, -(a7)
000FE4|jsr|$1fb6.l
000FEA|addq.w|#$6, a7
000FEC|movem.l|-$10(a6), d5-d7/a5
000FF2|unlk|a6
000FF4|rts|
000FF6|link.w|a6, #$ffe4
000FFA|movem.l|d3-d7/a4-a5, (a7)
000FFE|movea.l|$8(a6), a5
001002|jsr|$152c.l
001008|move.w|d0, d7
00100A|move.w|d7, d0
00100C|andi.w|#$1000, d0
001010|beq.b|$101e
001012|jsr|$152c.l
001018|ext.l|d0
00101A|move.l|d0, d3
00101C|bra.b|$1030
00101E|move.w|d7, d0
001020|andi.w|#$2000, d0
001024|beq.b|$102e
001026|jsr|$1554.l
00102C|bra.b|$101a
00102E|clr.l|d3
001030|move.w|d7, d0
001032|andi.w|#$4000, d0
001036|beq.b|$1058
001038|jsr|$152c.l
00103E|move.w|d0, -(a7)
001040|move.l|#$483d, -(a7)
001046|move.l|#$50c2, -(a7)
00104C|jsr|$1ab6.l
001052|lea.l|$a(a7), a7
001056|bra.b|$107a
001058|move.w|d7, d0
00105A|andi.w|#$8000, d0
00105E|beq.b|$1074
001060|move.w|#$80, -(a7)
001064|move.l|#$50c2, -(a7)
00106A|jsr|$157c.l
001070|addq.w|#$6, a7
001072|bra.b|$107a
001074|clr.b|$50c2.l
00107A|move.w|d7, d0
00107C|andi.w|#$3f, d0
001080|move.w|d0, d6
001082|move.w|d7, d0
001084|andi.w|#$7, d0
001088|move.w|d0, d5
00108A|move.w|d7, d0
00108C|andi.w|#$f00, d0
001090|move.w|d0, d4
001092|move.w|d7, d0
001094|andi.w|#$38, d0
001098|movea.l|#$3c26, a0
00109E|move.w|#$8, d1
0010A2|bra.b|$10a6
0010A4|addq.w|#$4, a0
0010A6|cmp.w|(a0)+, d0
0010A8|dbeq|d1, $10a4
0010AC|movea.l|(a0), a0
0010AE|jmp|(a0)
0010B0|bra.w|$11b0
0010B4|move.w|d5, -(a7)
0010B6|move.l|#$4841, -(a7)
0010BC|move.l|$5146.l, -(a7)
0010C2|jsr|$1a9e.l
0010C8|lea.l|$a(a7), a7
0010CC|bra.w|$11b0
0010D0|move.w|d5, -(a7)
0010D2|move.l|#$4845, -(a7)
0010D8|bra.b|$10bc
0010DA|move.w|d5, -(a7)
0010DC|move.l|#$4849, -(a7)
0010E2|bra.b|$10bc
0010E4|move.w|d5, -(a7)
0010E6|move.l|#$484f, -(a7)
0010EC|bra.b|$10bc
0010EE|move.w|d5, -(a7)
0010F0|move.l|#$4856, -(a7)
0010F6|bra.b|$10bc
0010F8|move.w|d5, -(a7)
0010FA|move.l|d3, -(a7)
0010FC|move.l|#$485d, -(a7)
001102|move.l|$5146.l, -(a7)
001108|jsr|$1a9e.l
00110E|lea.l|$e(a7), a7
001112|bra.w|$11b0
001116|cmpi.w|#$3c, d6
00111A|beq.b|$1138
00111C|cmpi.w|#$38, d6
001120|beq.b|$1138
001122|cmpi.w|#$39, d6
001126|beq.b|$1138
001128|move.w|d7, -(a7)
00112A|move.l|#$4865, -(a7)
001130|jsr|$1616.l
001136|addq.w|#$6, a7
001138|cmpi.w|#$3c, d6
00113C|bne.b|$1150
00113E|move.l|$5146.l, -(a7)
001144|moveq|#$24, d0
001146|move.w|d0, -(a7)
001148|jsr|$1fb6.l
00114E|addq.w|#$6, a7
001150|tst.b|$50c2.l
001156|beq.b|$1198
001158|move.l|#$50c2, -(a7)
00115E|move.l|#$487b, -(a7)
001164|move.l|$5146.l, -(a7)
00116A|jsr|$1a9e.l
001170|lea.l|$c(a7), a7
001174|tst.l|d3
001176|ble.b|$118a
001178|move.l|$5146.l, -(a7)
00117E|moveq|#$2b, d0
001180|move.w|d0, -(a7)
001182|jsr|$1fb6.l
001188|addq.w|#$6, a7
00118A|tst.l|d3
00118C|beq.b|$11b0
00118E|move.l|d3, -(a7)
001190|move.l|#$487e, -(a7)
001196|bra.b|$11a0
001198|move.l|d3, -(a7)
00119A|move.l|#$4881, -(a7)
0011A0|move.l|$5146.l, -(a7)
0011A6|jsr|$1a9e.l
0011AC|lea.l|$c(a7), a7
0011B0|movem.l|-$1c(a6), d3-d7/a4-a5
0011B6|unlk|a6
0011B8|rts|
0011BA|link.w|a6, #$ffee
0011BE|movem.l|d4-d7, (a7)
0011C2|jsr|$152c.l
0011C8|move.w|d0, d7
0011CA|jsr|$152c.l
0011D0|move.w|d0, d6
0011D2|move.b|$514c.l, d0
0011D8|ext.w|d0
0011DA|andi.w|#$2, d0
0011DE|beq.b|$11f4
0011E0|move.l|#$48d8, -(a7)
0011E6|move.l|$5146.l, -(a7)
0011EC|jsr|$1a9e.l
0011F2|addq.w|#$8, a7
0011F4|move.w|d7, -(a7)
0011F6|move.l|#$48da, -(a7)
0011FC|move.l|$5146.l, -(a7)
001202|jsr|$1a9e.l
001208|lea.l|$a(a7), a7
00120C|moveq|#$9, d4
00120E|moveq|#$f, d5
001210|tst.w|d5
001212|blt.b|$124c
001214|move.w|d6, d0
001216|andi.w|#$1, d0
00121A|beq.b|$1246
00121C|move.w|d5, d0
00121E|ext.l|d0
001220|lsl.l|#$2, d0
001222|movea.l|d0, a0
001224|adda.l|#$4d14, a0
00122A|move.l|(a0), -(a7)
00122C|move.w|d4, -(a7)
00122E|move.l|#$48e4, -(a7)
001234|move.l|$5146.l, -(a7)
00123A|jsr|$1a9e.l
001240|lea.l|$e(a7), a7
001244|moveq|#$7c, d4
001246|asr.w|#$1, d6
001248|subq.w|#$1, d5
00124A|bra.b|$1210
00124C|move.l|#$48e9, -(a7)
001252|move.l|$5146.l, -(a7)
001258|jsr|$1a9e.l
00125E|addq.w|#$8, a7
001260|movem.l|-$12(a6), d4-d7
001266|unlk|a6
001268|rts|
00126A|link.w|a6, #$fffc
00126E|movem.l|a5, (a7)
001272|movea.l|$8(a6), a5
001276|movem.l|-$4(a6), a5
00127C|unlk|a6
00127E|rts|
001280|link.w|a6, #$0
001284|move.w|$8(a6), -(a7)
001288|move.l|#$48eb, -(a7)
00128E|jsr|$1616.l
001294|addq.w|#$6, a7
001296|unlk|a6
001298|rts|
00129A|link.w|a6, #$0
00129E|move.w|$8(a6), -(a7)
0012A2|move.l|#$48f7, -(a7)
0012A8|jsr|$1616.l
0012AE|addq.w|#$6, a7
0012B0|unlk|a6
0012B2|rts|
0012B4|link.w|a6, #$0
0012B8|move.w|#$80, -(a7)
0012BC|move.l|#$50c2, -(a7)
0012C2|jsr|$157c.l
0012C8|addq.w|#$6, a7
0012CA|move.b|$514c.l, d0
0012D0|ext.w|d0
0012D2|andi.w|#$2, d0
0012D6|beq.b|$12e0
0012D8|move.l|#$4903, -(a7)
0012DE|bra.b|$12e6
0012E0|move.l|#$490b, -(a7)
0012E6|move.l|$5146.l, -(a7)
0012EC|jsr|$1a9e.l
0012F2|addq.w|#$8, a7
0012F4|jsr|$152c.l
0012FA|move.w|d0, -(a7)
0012FC|move.l|#$50c2, -(a7)
001302|move.l|#$4913, -(a7)
001308|move.l|$5146.l, -(a7)
00130E|jsr|$1a9e.l
001314|lea.l|$e(a7), a7
001318|unlk|a6
00131A|rts|
00131C|link.w|a6, #$0
001320|move.w|$8(a6), d0
001324|movea.l|#$3c5c, a0
00132A|move.w|#$5, d1
00132E|bra.b|$1332
001330|addq.w|#$4, a0
001332|cmp.w|(a0)+, d0
001334|dbeq|d1, $1330
001338|movea.l|(a0), a0
00133A|jmp|(a0)
00133C|bra.w|$13c4
001340|move.l|$a(a6), -(a7)
001344|move.l|#$492c, -(a7)
00134A|move.l|#$491b, -(a7)
001350|move.l|$5146.l, -(a7)
001356|jsr|$1a9e.l
00135C|lea.l|$10(a7), a7
001360|bra.b|$13c4
001362|move.l|$a(a6), -(a7)
001366|move.l|#$4941, -(a7)
00136C|move.l|#$492e, -(a7)
001372|bra.b|$1350
001374|move.l|$a(a6), -(a7)
001378|move.l|$a(a6), -(a7)
00137C|move.l|#$4943, -(a7)
001382|bra.b|$1350
001384|move.l|$a(a6), -(a7)
001388|move.l|#$4953, -(a7)
00138E|move.l|$5146.l, -(a7)
001394|jsr|$1a9e.l
00139A|lea.l|$c(a7), a7
00139E|bra.b|$13c4
0013A0|move.l|$a(a6), -(a7)
0013A4|move.l|#$4973, -(a7)
0013AA|move.l|#$4958, -(a7)
0013B0|bra.b|$1350
0013B2|move.w|$8(a6), -(a7)
0013B6|move.l|#$4975, -(a7)
0013BC|jsr|$1616.l
0013C2|addq.w|#$6, a7
0013C4|unlk|a6
0013C6|rts|
0013C8|link.w|a6, #$fffc
0013CC|movem.l|a5, (a7)
0013D0|move.w|$8(a6), d0
0013D4|movea.l|#$3c80, a0
0013DA|move.w|#$5, d1
0013DE|bra.b|$13e2
0013E0|addq.w|#$4, a0
0013E2|cmp.w|(a0)+, d0
0013E4|dbeq|d1, $13e0
0013E8|movea.l|(a0), a0
0013EA|jmp|(a0)
0013EC|bra.w|$14e8
0013F0|move.w|$a(a6), -(a7)
0013F4|move.l|#$499c, -(a7)
0013FA|move.l|#$4989, -(a7)
001400|move.l|$5146.l, -(a7)
001406|jsr|$1a9e.l
00140C|lea.l|$e(a7), a7
001410|bra.w|$14e8
001414|move.w|$a(a6), -(a7)
001418|move.l|#$499e, -(a7)
00141E|move.l|$5146.l, -(a7)
001424|jsr|$1a9e.l
00142A|lea.l|$a(a7), a7
00142E|bra.w|$14e8
001432|move.l|#$49ab, -(a7)
001438|move.l|$5146.l, -(a7)
00143E|jsr|$1a9e.l
001444|addq.w|#$8, a7
001446|bra.w|$14e8
00144A|tst.w|$5080.l
001450|blt.b|$1484
001452|move.w|$5080.l, d0
001458|ext.l|d0
00145A|lsl.l|#$2, d0
00145C|movea.l|d0, a0
00145E|adda.l|#$489c, a0
001464|move.l|(a0), d1
001466|movea.l|d1, a5
001468|move.l|a5, d0
00146A|beq.b|$1484
00146C|move.l|a5, -(a7)
00146E|move.l|#$49b3, -(a7)
001474|move.l|$5146.l, -(a7)
00147A|jsr|$1a9e.l
001480|lea.l|$c(a7), a7
001484|move.w|$a(a6), $5080.l
00148C|tst.w|$5080.l
001492|blt.b|$14e8
001494|move.w|$5080.l, d0
00149A|ext.l|d0
00149C|lsl.l|#$2, d0
00149E|movea.l|d0, a0
0014A0|adda.l|#$4884, a0
0014A6|move.l|(a0), d1
0014A8|movea.l|d1, a5
0014AA|move.l|a5, d0
0014AC|beq.b|$14e8
0014AE|move.l|a5, -(a7)
0014B0|move.l|#$49ba, -(a7)
0014B6|move.l|$5146.l, -(a7)
0014BC|jsr|$1a9e.l
0014C2|lea.l|$c(a7), a7
0014C6|bra.b|$14e8
0014C8|move.w|$a(a6), -(a7)
0014CC|move.l|#$49c1, -(a7)
0014D2|bra.w|$141e
0014D6|move.w|$8(a6), -(a7)
0014DA|move.l|#$49c7, -(a7)
0014E0|jsr|$1616.l
0014E6|addq.w|#$6, a7
0014E8|movem.l|-$4(a6), a5
0014EE|unlk|a6
0014F0|rts|
0014F2|link.w|a6, #$0
0014F6|move.l|$5142.l, -(a7)
0014FC|jsr|$1f3e.l
001502|addq.w|#$4, a7
001504|unlk|a6
001506|rts|
001508|link.w|a6, #$fff8
00150C|movem.l|d7/a5, (a7)
001510|movea.l|$8(a6), a5
001514|moveq|#$8, d7
001516|jsr|$14f2.l
00151C|move.b|d0, (a5)+
00151E|subq.w|#$1, d7
001520|bne.b|$1516
001522|movem.l|-$8(a6), d7/a5
001528|unlk|a6
00152A|rts|
00152C|link.w|a6, #$fff6
001530|movem.l|d7/a5, (a7)
001534|lea.l|-$2(a6), a5
001538|moveq|#$2, d7
00153A|jsr|$14f2.l
001540|move.b|d0, (a5)+
001542|subq.w|#$1, d7
001544|bne.b|$153a
001546|move.w|-$2(a6), d0
00154A|movem.l|-$a(a6), d7/a5
001550|unlk|a6
001552|rts|
001554|link.w|a6, #$fff4
001558|movem.l|d7/a5, (a7)
00155C|lea.l|-$4(a6), a5
001560|moveq|#$4, d7
001562|jsr|$14f2.l
001568|move.b|d0, (a5)+
00156A|subq.w|#$1, d7
00156C|bne.b|$1562
00156E|move.l|-$4(a6), d0
001572|movem.l|-$c(a6), d7/a5
001578|unlk|a6
00157A|rts|
00157C|link.w|a6, #$fff4
001580|movem.l|d6-d7/a5, (a7)
001584|movea.l|$8(a6), a5
001588|move.w|$c(a6), d7
00158C|jsr|$14f2.l
001592|move.w|d0, d6
001594|beq.b|$15a2
001596|cmpi.w|#$1, d7
00159A|ble.b|$158c
00159C|move.b|d6, (a5)+
00159E|subq.w|#$1, d7
0015A0|bra.b|$158c
0015A2|clr.b|(a5)
0015A4|movem.l|-$c(a6), d6-d7/a5
0015AA|unlk|a6
0015AC|rts|
0015AE|link.w|a6, #$0
0015B2|clr.w|-(a7)
0015B4|clr.l|-(a7)
0015B6|pea.l|$c(a6)
0015BA|move.l|$8(a6), -(a7)
0015BE|jsr|$1646.l
0015C4|lea.l|$e(a7), a7
0015C8|addq.w|#$1, $49dc.l
0015CE|unlk|a6
0015D0|rts|
0015D2|link.w|a6, #$0
0015D6|clr.w|-(a7)
0015D8|move.l|#$49e2, -(a7)
0015DE|pea.l|$c(a6)
0015E2|move.l|$8(a6), -(a7)
0015E6|jsr|$1646.l
0015EC|lea.l|$e(a7), a7
0015F0|unlk|a6
0015F2|rts|
0015F4|link.w|a6, #$0
0015F8|clr.w|-(a7)
0015FA|move.l|#$49ea, -(a7)
001600|pea.l|$c(a6)
001604|move.l|$8(a6), -(a7)
001608|jsr|$1646.l
00160E|lea.l|$e(a7), a7
001612|unlk|a6
001614|rts|
001616|link.w|a6, #$0
00161A|moveq|#$1, d0
00161C|move.w|d0, -(a7)
00161E|move.l|#$49f1, -(a7)
001624|pea.l|$c(a6)
001628|move.l|$8(a6), -(a7)
00162C|jsr|$1646.l
001632|lea.l|$e(a7), a7
001636|moveq|#$2, d0
001638|move.w|d0, -(a7)
00163A|jsr|$2878.l
001640|addq.w|#$2, a7
001642|unlk|a6
001644|rts|
001646|link.w|a6, #$fffc
00164A|movem.l|d7, (a7)
00164E|move.b|$514b.l, d0
001654|ext.w|d0
001656|andi.w|#$40, d0
00165A|bne.w|$1776
00165E|tst.w|$507e.l
001664|beq.b|$167a
001666|move.w|$507e.l, -(a7)
00166C|move.l|#$49fd, -(a7)
001672|jsr|$1a84.l
001678|addq.w|#$6, a7
00167A|tst.b|$5082.l
001680|beq.b|$1696
001682|move.l|#$5082, -(a7)
001688|move.l|#$4a02, -(a7)
00168E|jsr|$1a84.l
001694|addq.w|#$8, a7
001696|tst.w|$14(a6)
00169A|beq.b|$16b8
00169C|tst.l|$49de.l
0016A2|beq.b|$16b8
0016A4|move.l|$49de.l, -(a7)
0016AA|move.l|#$4a07, -(a7)
0016B0|jsr|$1a84.l
0016B6|addq.w|#$8, a7
0016B8|tst.l|$10(a6)
0016BC|beq.b|$16d0
0016BE|move.l|$10(a6), -(a7)
0016C2|move.l|#$4a0f, -(a7)
0016C8|jsr|$1a84.l
0016CE|addq.w|#$8, a7
0016D0|movea.l|$8(a6), a0
0016D4|addq.l|#$1, $8(a6)
0016D8|move.b|(a0), d0
0016DA|ext.w|d0
0016DC|move.w|d0, d7
0016DE|beq.w|$1764
0016E2|cmpi.w|#$25, d7
0016E6|beq.b|$16fa
0016E8|move.l|#$4ecc, -(a7)
0016EE|move.w|d7, -(a7)
0016F0|jsr|$1fb6.l
0016F6|addq.w|#$6, a7
0016F8|bra.b|$16d0
0016FA|movea.l|$8(a6), a0
0016FE|addq.l|#$1, $8(a6)
001702|move.b|(a0), d0
001704|ext.w|d0
001706|move.w|d0, d7
001708|move.w|d7, d0
00170A|movea.l|#$3ca4, a0
001710|move.w|#$3, d1
001714|bra.b|$1718
001716|addq.w|#$4, a0
001718|cmp.w|(a0)+, d0
00171A|dbeq|d1, $1716
00171E|movea.l|(a0), a0
001720|jmp|(a0)
001722|bra.b|$16d0
001724|movea.l|$c(a6), a0
001728|addq.l|#$2, $c(a6)
00172C|move.w|(a0), -(a7)
00172E|move.l|#$4a14, -(a7)
001734|jsr|$1a84.l
00173A|bra.b|$16f6
00173C|movea.l|$c(a6), a0
001740|addq.l|#$4, $c(a6)
001744|move.l|(a0), -(a7)
001746|move.l|#$4a17, -(a7)
00174C|bra.w|$16c8
001750|movea.l|$c(a6), a0
001754|addq.l|#$4, $c(a6)
001758|move.l|(a0), -(a7)
00175A|move.l|#$4a1a, -(a7)
001760|bra.w|$16c8
001764|move.l|#$4ecc, -(a7)
00176A|moveq|#$a, d0
00176C|move.w|d0, -(a7)
00176E|jsr|$1fb6.l
001774|addq.w|#$6, a7
001776|movem.l|-$4(a6), d7
00177C|unlk|a6
00177E|rts|
001780|link.w|a6, #$0
001784|move.l|$8(a6), d0
001788|subi.l|#$0, d0
00178E|ext.l|d0
001790|move.l|d0, -(a7)
001792|move.l|#$4a1e, -(a7)
001798|jsr|$1616.l
00179E|addq.w|#$8, a7
0017A0|unlk|a6
0017A2|rts|
0017A4|link.w|a6, #$0
0017A8|move.l|#$4a3a, -(a7)
0017AE|jsr|$1616.l
0017B4|addq.w|#$4, a7
0017B6|unlk|a6
0017B8|rts|
0017BA|link.w|a6, #$fff2
0017BE|movem.l|d6-d7/a5, (a7)
0017C2|movea.l|$8(a6), a5
0017C6|clr.w|d7
0017C8|cmpi.w|#$6, d7
0017CC|bge.b|$1816
0017CE|moveq|#$4, d6
0017D0|tst.w|d6
0017D2|blt.b|$1812
0017D4|move.b|(a5)+, d0
0017D6|ext.w|d0
0017D8|move.w|d0, -$2(a6)
0017DC|beq.b|$1816
0017DE|subi.w|#$30, -$2(a6)
0017E4|move.w|-$2(a6), d0
0017E8|cmpi.w|#$a, d0
0017EC|bcs.b|$17fe
0017EE|addi.w|#$fff9, -$2(a6)
0017F4|move.w|-$2(a6), d0
0017F8|cmpi.w|#$10, d0
0017FC|bcc.b|$1816
0017FE|movea.w|d7, a0
001800|adda.l|#$514a, a0
001806|move.w|-$2(a6), d0
00180A|lsl.w|d6, d0
00180C|or.b|d0, (a0)
00180E|subq.w|#$4, d6
001810|bra.b|$17d0
001812|addq.w|#$1, d7
001814|bra.b|$17c8
001816|movem.l|-$e(a6), d6-d7/a5
00181C|unlk|a6
00181E|rts|
001820|link.w|a6, #$fff0
001824|movem.l|d7/a3-a5, (a7)
001828|move.l|$8(a6), d7
00182C|addq.l|#$8, d7
00182E|cmpi.l|#$ffffe0, d7
001834|bhi.w|$18bc
001838|cmpi.l|#$800, d7
00183E|bcc.b|$1846
001840|move.l|#$800, d7
001846|move.l|d7, -(a7)
001848|jsr|$2c70.l
00184E|addq.w|#$4, a7
001850|movea.l|d0, a5
001852|cmpi.l|#$ffffffff, d0
001858|beq.b|$18bc
00185A|tst.l|$4e5e.l
001860|bne.b|$1874
001862|movea.l|a5, a3
001864|move.l|a3, d0
001866|move.l|d0, $4e40.l
00186C|move.l|d0, $4e3c.l
001872|bra.b|$189c
001874|move.l|$4e5e.l, d0
00187A|cmp.l|a5, d0
00187C|bne.b|$1888
00187E|subq.l|#$8, a5
001880|addq.l|#$8, d7
001882|movea.l|$4(a5), a3
001886|bra.b|$189c
001888|movea.l|$4e5e.l, a4
00188E|subq.l|#$8, a4
001890|movea.l|a4, a0
001892|move.l|$4(a0), d0
001896|movea.l|d0, a3
001898|move.l|a5, $4(a4)
00189C|move.l|d7, d0
00189E|subq.l|#$8, d0
0018A0|ori.w|#$1, d0
0018A4|move.l|d0, (a5)
0018A6|move.l|d7, d0
0018A8|add.l|a5, d0
0018AA|move.l|d0, $4e5e.l
0018B0|movea.l|d0, a4
0018B2|subq.l|#$8, a4
0018B4|movea.l|a4, a0
0018B6|clr.l|(a0)
0018B8|move.l|a3, $4(a4)
0018BC|movem.l|-$10(a6), d7/a3-a5
0018C2|unlk|a6
0018C4|rts|
0018C6|link.w|a6, #$fff0
0018CA|movem.l|d6-d7/a4-a5, (a7)
0018CE|clr.l|d7
0018D0|move.l|$8(a6), d0
0018D4|addq.l|#$6, d0
0018D6|subq.l|#$1, d0
0018D8|andi.w|#$fffe, d0
0018DC|move.l|d0, d6
0018DE|cmp.l|$8(a6), d6
0018E2|bcc.b|$18ea
0018E4|clr.l|d0
0018E6|bra.w|$19b8
0018EA|suba.l|a4, a4
0018EC|movea.l|$4e3c.l, a5
0018F2|move.l|a5, d0
0018F4|beq.b|$1972
0018F6|move.l|(a5), d0
0018F8|move.l|d0, d7
0018FA|andi.l|#$1, d0
001900|beq.b|$1954
001902|move.l|a4, d0
001904|beq.b|$1914
001906|move.l|d7, d0
001908|andi.w|#$fffe, d0
00190C|add.l|d0, (a4)
00190E|move.l|(a4), d0
001910|move.l|d0, d7
001912|movea.l|a4, a5
001914|movea.l|a5, a4
001916|cmp.l|d7, d6
001918|bcc.b|$1956
00191A|sub.l|d6, d7
00191C|move.l|d7, d0
00191E|cmpi.l|#$4, d0
001924|bcc.b|$1930
001926|move.l|(a5), d0
001928|andi.w|#$fffe, d0
00192C|move.l|d0, (a5)
00192E|bra.b|$1944
001930|move.l|d6, (a5)
001932|move.l|d6, d0
001934|add.l|a5, d0
001936|move.l|d0, $4e3c.l
00193C|movea.l|$4e3c.l, a0
001942|move.l|d7, (a0)
001944|move.l|a5, d0
001946|move.l|d0, -(a7)
001948|move.w|#$4, d0
00194C|ext.l|d0
00194E|add.l|d0, (a7)
001950|move.l|(a7)+, d0
001952|bra.b|$19b8
001954|suba.l|a4, a4
001956|tst.l|d7
001958|beq.b|$1966
00195A|move.l|d7, d0
00195C|andi.w|#$fffe, d0
001960|add.l|a5, d0
001962|movea.l|d0, a5
001964|bra.b|$196a
001966|movea.l|$4(a5), a5
00196A|cmpa.l|$4e3c.l, a5
001970|bne.b|$18f6
001972|move.l|a4, d0
001974|beq.b|$197c
001976|move.l|a4, $4e3c.l
00197C|addq.w|#$1, $4e44.l
001982|move.w|$4e44.l, d0
001988|cmpi.w|#$2, d0
00198C|bcs.b|$1998
00198E|subq.w|#$1, $4e44.l
001994|bra.w|$18e4
001998|move.l|d6, -(a7)
00199A|jsr|$1820.l
0019A0|addq.w|#$4, a7
0019A2|move.l|$8(a6), -(a7)
0019A6|jsr|$18c6.l
0019AC|addq.w|#$4, a7
0019AE|movea.l|d0, a5
0019B0|subq.w|#$1, $4e44.l
0019B6|move.l|a5, d0
0019B8|movem.l|-$10(a6), d6-d7/a4-a5
0019BE|unlk|a6
0019C0|rts|
0019C2|link.w|a6, #$0
0019C6|clr.l|d0
0019C8|move.w|$8(a6), d0
0019CC|move.l|d0, -(a7)
0019CE|jsr|$18c6.l
0019D4|addq.w|#$4, a7
0019D6|unlk|a6
0019D8|rts|
0019DA|link.w|a6, #$fff8
0019DE|movem.l|d7/a5, (a7)
0019E2|move.l|$8(a6), d0
0019E6|move.l|d0, -(a7)
0019E8|move.w|#$4, d0
0019EC|ext.l|d0
0019EE|sub.l|d0, (a7)
0019F0|move.l|(a7)+, d0
0019F2|movea.l|d0, a5
0019F4|tst.l|(a5)
0019F6|bne.b|$1a30
0019F8|clr.w|d7
0019FA|movea.w|d7, a0
0019FC|adda.l|#$4e46, a0
001A02|tst.b|(a0)
001A04|beq.b|$1a2a
001A06|move.w|d7, d0
001A08|addq.w|#$1, d7
001A0A|movea.w|d0, a0
001A0C|adda.l|#$4e46, a0
001A12|move.b|(a0), d0
001A14|ext.w|d0
001A16|move.w|d0, -(a7)
001A18|moveq|#$2, d0
001A1A|move.w|d0, -(a7)
001A1C|moveq|#$3, d0
001A1E|move.w|d0, -(a7)
001A20|jsr|$31be.l
001A26|addq.w|#$6, a7
001A28|bra.b|$19fa
001A2A|jsr|$28ce.l
001A30|ori.l|#$1, (a5)
001A36|movem.l|-$8(a6), d7/a5
001A3C|unlk|a6
001A3E|rts|
001A40|link.w|a6, #$fff8
001A44|movem.l|a4-a5, (a7)
001A48|movea.l|$c(a6), a5
001A4C|movea.l|$8(a6), a4
001A50|move.b|(a5)+, (a4)+
001A52|bne.b|$1a50
001A54|move.l|$8(a6), d0
001A58|movem.l|-$8(a6), a4-a5
001A5E|unlk|a6
001A60|rts|
001A62|link.w|a6, #$fff8
001A66|movem.l|a4-a5, (a7)
001A6A|movea.l|$8(a6), a5
001A6E|movea.l|a5, a4
001A70|tst.b|(a5)+
001A72|bne.b|$1a70
001A74|move.l|a5, d0
001A76|sub.l|a4, d0
001A78|subq.w|#$1, d0
001A7A|movem.l|-$8(a6), a4-a5
001A80|unlk|a6
001A82|rts|
001A84|link.w|a6, #$0
001A88|pea.l|$8(a6)
001A8C|move.l|#$4ecc, -(a7)
001A92|jsr|$1af2.l
001A98|addq.w|#$8, a7
001A9A|unlk|a6
001A9C|rts|
001A9E|link.w|a6, #$0
001AA2|pea.l|$c(a6)
001AA6|move.l|$8(a6), -(a7)
001AAA|jsr|$1af2.l
001AB0|addq.w|#$8, a7
001AB2|unlk|a6
001AB4|rts|
001AB6|link.w|a6, #$ffe6
001ABA|pea.l|-$1a(a6)
001ABE|move.w|#$8000, -(a7)
001AC2|move.l|$8(a6), -(a7)
001AC6|jsr|$224e.l
001ACC|lea.l|$a(a7), a7
001AD0|pea.l|$c(a6)
001AD4|pea.l|-$1a(a6)
001AD8|jsr|$1af2.l
001ADE|addq.w|#$8, a7
001AE0|pea.l|-$1a(a6)
001AE4|clr.w|-(a7)
001AE6|jsr|$1fb6.l
001AEC|addq.w|#$6, a7
001AEE|unlk|a6
001AF0|rts|
001AF2|link.w|a6, #$ff96
001AF6|movem.l|d7/a4-a5, (a7)
001AFA|move.l|$c(a6), -$4(a6)
001B00|movea.l|-$4(a6), a0
001B04|move.l|(a0), d0
001B06|movea.l|d0, a4
001B08|addq.l|#$4, -$4(a6)
001B0C|move.b|(a4)+, d0
001B0E|ext.w|d0
001B10|move.w|d0, d7
001B12|cmpi.w|#$25, d0
001B16|beq.b|$1b2e
001B18|tst.w|d7
001B1A|beq.w|$1e54
001B1E|move.l|$8(a6), -(a7)
001B22|move.w|d7, -(a7)
001B24|jsr|$1fb6.l
001B2A|addq.w|#$6, a7
001B2C|bra.b|$1b0c
001B2E|moveq|#$20, d0
001B30|move.w|d0, -$10(a6)
001B34|moveq|#$ff, d0
001B36|move.w|d0, -$14(a6)
001B3A|moveq|#$ff, d0
001B3C|move.w|d0, -$12(a6)
001B40|move.b|(a4)+, d0
001B42|ext.w|d0
001B44|move.w|d0, d7
001B46|cmpi.w|#$2d, d7
001B4A|bne.b|$1b5a
001B4C|moveq|#$1, d0
001B4E|move.w|d0, -$e(a6)
001B52|move.b|(a4)+, d0
001B54|ext.w|d0
001B56|move.w|d0, d7
001B58|bra.b|$1b5e
001B5A|clr.w|-$e(a6)
001B5E|cmpi.w|#$30, d7
001B62|bne.b|$1b70
001B64|moveq|#$30, d0
001B66|move.w|d0, -$10(a6)
001B6A|move.b|(a4)+, d0
001B6C|ext.w|d0
001B6E|move.w|d0, d7
001B70|cmpi.w|#$2a, d7
001B74|bne.b|$1b9e
001B76|movea.l|-$4(a6), a0
001B7A|addq.l|#$2, -$4(a6)
001B7E|move.w|(a0), d0
001B80|move.w|d0, -$14(a6)
001B84|bge.b|$1b96
001B86|moveq|#$1, d0
001B88|move.w|d0, -$e(a6)
001B8C|move.w|-$14(a6), d0
001B90|neg.w|d0
001B92|move.w|d0, -$14(a6)
001B96|move.b|(a4)+, d0
001B98|ext.w|d0
001B9A|move.w|d0, d7
001B9C|bra.b|$1bca
001B9E|clr.w|-$14(a6)
001BA2|cmpi.w|#$30, d7
001BA6|blt.b|$1bca
001BA8|cmpi.w|#$39, d7
001BAC|bgt.b|$1bca
001BAE|move.w|-$14(a6), d1
001BB2|muls.w|#$a, d1
001BB6|move.w|d7, d0
001BB8|add.w|d1, d0
001BBA|subi.w|#$30, d0
001BBE|move.w|d0, -$14(a6)
001BC2|move.b|(a4)+, d0
001BC4|ext.w|d0
001BC6|move.w|d0, d7
001BC8|bra.b|$1ba2
001BCA|cmpi.w|#$2e, d7
001BCE|bne.b|$1c1e
001BD0|move.b|(a4)+, d0
001BD2|ext.w|d0
001BD4|move.w|d0, d7
001BD6|cmpi.w|#$2a, d7
001BDA|bne.b|$1bf2
001BDC|movea.l|-$4(a6), a0
001BE0|addq.l|#$2, -$4(a6)
001BE4|move.w|(a0), d0
001BE6|move.w|d0, -$12(a6)
001BEA|move.b|(a4)+, d0
001BEC|ext.w|d0
001BEE|move.w|d0, d7
001BF0|bra.b|$1c1e
001BF2|clr.w|-$12(a6)
001BF6|cmpi.w|#$30, d7
001BFA|blt.b|$1c1e
001BFC|cmpi.w|#$39, d7
001C00|bgt.b|$1c1e
001C02|move.w|-$12(a6), d1
001C06|muls.w|#$a, d1
001C0A|move.w|d7, d0
001C0C|add.w|d1, d0
001C0E|subi.w|#$30, d0
001C12|move.w|d0, -$12(a6)
001C16|move.b|(a4)+, d0
001C18|ext.w|d0
001C1A|move.w|d0, d7
001C1C|bra.b|$1bf6
001C1E|cmpi.w|#$6c, d7
001C22|bne.b|$1c4a
001C24|move.b|(a4)+, d0
001C26|ext.w|d0
001C28|move.w|d0, d7
001C2A|cmpi.w|#$64, d7
001C2E|beq.b|$1c42
001C30|cmpi.w|#$6f, d7
001C34|beq.b|$1c42
001C36|cmpi.w|#$75, d7
001C3A|beq.b|$1c42
001C3C|cmpi.w|#$78, d7
001C40|bne.b|$1c4a
001C42|move.w|d7, d0
001C44|andi.w|#$ffdf, d0
001C48|move.w|d0, d7
001C4A|move.l|a6, d0
001C4C|move.l|d0, -(a7)
001C4E|move.w|#$5e, d0
001C52|ext.l|d0
001C54|sub.l|d0, (a7)
001C56|move.l|(a7)+, d0
001C58|move.l|d0, -$c(a6)
001C5C|movea.l|d0, a5
001C5E|move.w|d7, d0
001C60|movea.l|#$3cc4, a0
001C66|move.w|#$e, d1
001C6A|bra.b|$1c6e
001C6C|addq.w|#$4, a0
001C6E|cmp.w|(a0)+, d0
001C70|dbeq|d1, $1c6c
001C74|movea.l|(a0), a0
001C76|jmp|(a0)
001C78|bra.w|$1dc8
001C7C|movea.l|-$4(a6), a0
001C80|addq.l|#$2, -$4(a6)
001C84|move.w|(a0), d0
001C86|move.w|d0, -$1e(a6)
001C8A|tst.w|-$1e(a6)
001C8E|bge.b|$1c9e
001C90|move.w|-$1e(a6), d0
001C94|neg.w|d0
001C96|move.w|d0, -$1e(a6)
001C9A|moveq|#$2d, d0
001C9C|move.b|d0, (a5)+
001C9E|moveq|#$a, d0
001CA0|move.w|d0, -(a7)
001CA2|move.w|-$1e(a6), -(a7)
001CA6|move.l|a5, -(a7)
001CA8|jsr|$1e5e.l
001CAE|addq.w|#$8, a7
001CB0|movea.l|d0, a5
001CB2|bra.w|$1dc8
001CB6|moveq|#$a, d0
001CB8|move.w|d0, -(a7)
001CBA|movea.l|-$4(a6), a0
001CBE|addq.l|#$2, -$4(a6)
001CC2|move.w|(a0), -(a7)
001CC4|bra.b|$1ca6
001CC6|moveq|#$8, d0
001CC8|bra.b|$1cb8
001CCA|moveq|#$10, d0
001CCC|bra.b|$1cb8
001CCE|movea.l|-$4(a6), a0
001CD2|move.l|(a0), d0
001CD4|move.l|d0, -$1e(a6)
001CD8|addq.l|#$4, -$4(a6)
001CDC|tst.l|-$1e(a6)
001CE0|bge.b|$1cf0
001CE2|move.l|-$1e(a6), d0
001CE6|neg.l|d0
001CE8|move.l|d0, -$1e(a6)
001CEC|moveq|#$2d, d0
001CEE|move.b|d0, (a5)+
001CF0|moveq|#$a, d0
001CF2|move.w|d0, -(a7)
001CF4|move.l|-$1e(a6), -(a7)
001CF8|move.l|a5, -(a7)
001CFA|jsr|$1ecc.l
001D00|lea.l|$a(a7), a7
001D04|bra.b|$1cb0
001D06|moveq|#$a, d0
001D08|move.w|d0, -(a7)
001D0A|movea.l|-$4(a6), a0
001D0E|move.l|(a0), -(a7)
001D10|move.l|a5, -(a7)
001D12|jsr|$1ecc.l
001D18|lea.l|$a(a7), a7
001D1C|movea.l|d0, a5
001D1E|addq.l|#$4, -$4(a6)
001D22|bra.w|$1dc8
001D26|moveq|#$8, d0
001D28|bra.b|$1d08
001D2A|moveq|#$10, d0
001D2C|bra.b|$1d08
001D2E|movea.l|-$4(a6), a0
001D32|move.l|(a0), d0
001D34|move.l|$4(a0), d1
001D38|move.l|d0, -$1e(a6)
001D3C|move.l|d1, -$1a(a6)
001D40|addq.l|#$8, -$4(a6)
001D44|move.l|a5, -(a7)
001D46|move.w|-$12(a6), -(a7)
001D4A|move.l|-$1a(a6), -(a7)
001D4E|move.l|-$1e(a6), -(a7)
001D52|move.w|d7, -(a7)
001D54|jsr|$2892.l
001D5A|lea.l|$10(a7), a7
001D5E|bra.w|$1cb0
001D62|movea.l|-$4(a6), a0
001D66|move.l|(a0), d0
001D68|move.l|d0, -$8(a6)
001D6C|bne.b|$1d76
001D6E|move.l|#$3cbc, -$8(a6)
001D76|addq.l|#$4, -$4(a6)
001D7A|move.l|-$8(a6), d0
001D7E|move.l|d0, -$c(a6)
001D82|movea.l|d0, a5
001D84|tst.b|(a5)+
001D86|beq.b|$1d9a
001D88|tst.w|-$12(a6)
001D8C|blt.b|$1d84
001D8E|move.l|a5, d0
001D90|sub.l|-$8(a6), d0
001D94|cmp.w|-$12(a6), d0
001D98|ble.b|$1d84
001D9A|subq.l|#$1, a5
001D9C|bra.b|$1dc8
001D9E|movea.l|-$4(a6), a0
001DA2|addq.l|#$2, -$4(a6)
001DA6|move.w|(a0), d0
001DA8|move.b|d0, -$1e(a6)
001DAC|move.b|-$1e(a6), (a5)+
001DB0|bra.b|$1dc8
001DB2|movea.l|-$4(a6), a0
001DB6|move.l|(a0), -(a7)
001DB8|move.l|$8(a6), -(a7)
001DBC|jsr|$1af2.l
001DC2|addq.w|#$8, a7
001DC4|bra.w|$1d1e
001DC8|move.l|-$c(a6), d0
001DCC|move.l|d0, -(a7)
001DCE|move.w|-$14(a6), d0
001DD2|ext.l|d0
001DD4|add.l|d0, (a7)
001DD6|move.l|(a7)+, d0
001DD8|sub.l|a5, d0
001DDA|move.w|d0, -$16(a6)
001DDE|bge.b|$1de4
001DE0|clr.w|-$16(a6)
001DE4|tst.w|-$e(a6)
001DE8|bne.b|$1e08
001DEA|move.w|-$16(a6), d0
001DEE|subq.w|#$1, -$16(a6)
001DF2|tst.w|d0
001DF4|beq.b|$1e08
001DF6|move.l|$8(a6), -(a7)
001DFA|move.w|-$10(a6), -(a7)
001DFE|jsr|$1fb6.l
001E04|addq.w|#$6, a7
001E06|bra.b|$1dea
001E08|move.l|-$c(a6), d0
001E0C|cmp.l|a5, d0
001E0E|bcc.b|$1e2c
001E10|move.l|$8(a6), -(a7)
001E14|movea.l|-$c(a6), a0
001E18|addq.l|#$1, -$c(a6)
001E1C|move.b|(a0), d0
001E1E|ext.w|d0
001E20|move.w|d0, -(a7)
001E22|jsr|$1fb6.l
001E28|addq.w|#$6, a7
001E2A|bra.b|$1e08
001E2C|tst.w|-$e(a6)
001E30|beq.w|$1b0c
001E34|move.w|-$16(a6), d0
001E38|subq.w|#$1, -$16(a6)
001E3C|tst.w|d0
001E3E|beq.w|$1b0c
001E42|move.l|$8(a6), -(a7)
001E46|move.w|-$10(a6), -(a7)
001E4A|jsr|$1fb6.l
001E50|addq.w|#$6, a7
001E52|bra.b|$1e34
001E54|movem.l|-$6a(a6), d7/a4-a5
001E5A|unlk|a6
001E5C|rts|
001E5E|link.w|a6, #$ffea
001E62|movem.l|d6-d7/a5, (a7)
001E66|move.w|$c(a6), d7
001E6A|movea.l|a6, a5
001E6C|clr.b|-(a5)
001E6E|move.w|d7, d0
001E70|andi.l|#$ffff, d0
001E76|divu.w|$e(a6), d0
001E7A|move.w|d0, d6
001E7C|beq.b|$1ea0
001E7E|move.w|d7, d0
001E80|andi.l|#$ffff, d0
001E86|divu.w|$e(a6), d0
001E8A|swap|d0
001E8C|swap|d0
001E8E|clr.w|d0
001E90|swap|d0
001E92|movea.l|d0, a0
001E94|adda.l|#$3d1e, a0
001E9A|move.b|(a0), -(a5)
001E9C|move.w|d6, d7
001E9E|bra.b|$1e6e
001EA0|move.w|d7, -(a7)
001EA2|clr.w|-(a7)
001EA4|movea.l|(a7)+, a0
001EA6|adda.l|#$3d1e, a0
001EAC|move.b|(a0), -(a5)
001EAE|tst.b|(a5)
001EB0|beq.b|$1ebe
001EB2|movea.l|$8(a6), a0
001EB6|addq.l|#$1, $8(a6)
001EBA|move.b|(a5)+, (a0)
001EBC|bra.b|$1eae
001EBE|move.l|$8(a6), d0
001EC2|movem.l|-$16(a6), d6-d7/a5
001EC8|unlk|a6
001ECA|rts|
001ECC|link.w|a6, #$ffe2
001ED0|movem.l|d7/a4-a5, (a7)
001ED4|movea.l|$8(a6), a5
001ED8|move.w|$10(a6), d7
001EDC|lea.l|-$1(a6), a4
001EE0|clr.b|-(a4)
001EE2|clr.l|d0
001EE4|move.w|d7, d0
001EE6|move.l|d0, -(a7)
001EE8|move.l|$c(a6), -(a7)
001EEC|jsr|$31d4.l
001EF2|addq.w|#$8, a7
001EF4|move.l|d0, -$12(a6)
001EF8|beq.b|$1f1e
001EFA|clr.l|d0
001EFC|move.w|d7, d0
001EFE|move.l|d0, -(a7)
001F00|move.l|$c(a6), -(a7)
001F04|jsr|$321c.l
001F0A|addq.w|#$8, a7
001F0C|movea.l|d0, a0
001F0E|adda.l|#$3d1e, a0
001F14|move.b|(a0), -(a4)
001F16|move.l|-$12(a6), $c(a6)
001F1C|bra.b|$1ee2
001F1E|movea.l|$c(a6), a0
001F22|adda.l|#$3d1e, a0
001F28|move.b|(a0), -(a4)
001F2A|tst.b|(a4)
001F2C|beq.b|$1f32
001F2E|move.b|(a4)+, (a5)+
001F30|bra.b|$1f2a
001F32|move.l|a5, d0
001F34|movem.l|-$1e(a6), d7/a4-a5
001F3A|unlk|a6
001F3C|rts|
001F3E|link.w|a6, #$fff8
001F42|movem.l|d7/a5, (a7)
001F46|movea.l|$8(a6), a5
001F4A|addq.w|#$1, $c(a5)
001F4E|ble.b|$1f5c
001F50|move.l|a5, -(a7)
001F52|movea.l|$e(a5), a0
001F56|jsr|(a0)
001F58|addq.w|#$4, a7
001F5A|bra.b|$1f64
001F5C|movea.l|(a5), a0
001F5E|addq.l|#$1, (a5)
001F60|clr.w|d0
001F62|move.b|(a0), d0
001F64|move.w|d0, d7
001F66|cmpi.w|#$d, d0
001F6A|bne.b|$1f78
001F6C|move.b|$16(a5), d0
001F70|ext.w|d0
001F72|andi.w|#$8, d0
001F76|bne.b|$1f4a
001F78|move.w|d7, d0
001F7A|movem.l|-$8(a6), d7/a5
001F80|unlk|a6
001F82|rts|
001F84|link.w|a6, #$fff8
001F88|movem.l|a4-a5, (a7)
001F8C|movea.l|$8(a6), a5
001F90|movea.l|$c(a6), a4
001F94|tst.b|(a5)
001F96|beq.b|$1fac
001F98|move.l|a4, -(a7)
001F9A|move.b|(a5), d0
001F9C|ext.w|d0
001F9E|move.w|d0, -(a7)
001FA0|jsr|$1fb6.l
001FA6|addq.w|#$6, a7
001FA8|addq.l|#$1, a5
001FAA|bra.b|$1f94
001FAC|movem.l|-$8(a6), a4-a5
001FB2|unlk|a6
001FB4|rts|
001FB6|link.w|a6, #$fff8
001FBA|movem.l|d7/a5, (a7)
001FBE|move.w|$8(a6), d7
001FC2|movea.l|$a(a6), a5
001FC6|cmpi.w|#$a, d7
001FCA|bne.b|$1fe6
001FCC|move.b|$16(a5), d0
001FD0|ext.w|d0
001FD2|andi.w|#$8, d0
001FD6|beq.b|$1fe6
001FD8|move.l|a5, -(a7)
001FDA|moveq|#$d, d0
001FDC|move.w|d0, -(a7)
001FDE|jsr|$1fb6.l
001FE4|addq.w|#$6, a7
001FE6|subq.w|#$1, $c(a5)
001FEA|bge.b|$1ffa
001FEC|move.l|a5, -(a7)
001FEE|move.w|d7, -(a7)
001FF0|movea.l|$12(a5), a0
001FF4|jsr|(a0)
001FF6|addq.w|#$6, a7
001FF8|bra.b|$2002
001FFA|movea.l|(a5), a0
001FFC|addq.l|#$1, (a5)
001FFE|move.w|d7, d0
002000|move.b|d0, (a0)
002002|movem.l|-$8(a6), d7/a5
002008|unlk|a6
00200A|rts|
00200C|link.w|a6, #$fffc
002010|movem.l|a5, (a7)
002014|movea.l|#$4e62, a5
00201A|cmpa.l|#$4eb2, a5
002020|bcc.b|$2054
002022|tst.l|(a5)
002024|beq.b|$2034
002026|movea.l|(a5), a0
002028|move.b|$16(a0), d0
00202C|ext.w|d0
00202E|andi.w|#$1, d0
002032|bne.b|$2050
002034|moveq|#$ff, d0
002036|move.w|d0, -(a7)
002038|move.l|(a5), -(a7)
00203A|move.l|$c(a6), -(a7)
00203E|move.l|$8(a6), -(a7)
002042|jsr|$20b2.l
002048|lea.l|$e(a7), a7
00204C|move.l|d0, (a5)
00204E|bra.b|$2056
002050|addq.l|#$4, a5
002052|bra.b|$201a
002054|clr.l|d0
002056|movem.l|-$4(a6), a5
00205C|unlk|a6
00205E|rts|
002060|link.w|a6, #$fff8
002064|movem.l|a5, (a7)
002068|movea.l|$8(a6), a5
00206C|moveq|#$1, d0
00206E|move.w|d0, -(a7)
002070|clr.l|-(a7)
002072|move.b|$17(a5), d0
002076|ext.w|d0
002078|move.w|d0, -(a7)
00207A|jsr|$2a98.l
002080|addq.w|#$8, a7
002082|move.l|d0, -$4(a6)
002086|cmpi.l|#$ffffffff, d0
00208C|bne.b|$2092
00208E|moveq|#$ff, d0
002090|bra.b|$20a8
002092|tst.l|$8(a5)
002096|beq.b|$20a4
002098|move.l|(a5), d0
00209A|sub.l|$4(a5), d0
00209E|ext.l|d0
0020A0|add.l|d0, -$4(a6)
0020A4|move.l|-$4(a6), d0
0020A8|movem.l|-$8(a6), a5
0020AE|unlk|a6
0020B0|rts|
0020B2|link.w|a6, #$ffe8
0020B6|movem.l|d5-d7/a5, (a7)
0020BA|movea.l|$10(a6), a5
0020BE|move.w|$14(a6), d7
0020C2|moveq|#$1, d6
0020C4|clr.w|-$2(a6)
0020C8|clr.w|-$4(a6)
0020CC|moveq|#$1, d0
0020CE|move.w|d0, -$6(a6)
0020D2|movea.l|$c(a6), a0
0020D6|addq.l|#$1, $c(a6)
0020DA|move.b|(a0), d5
0020DC|moveq|#$72, d0
0020DE|move.b|d0, -$8(a6)
0020E2|move.b|d5, d0
0020E4|ext.w|d0
0020E6|cmpi.w|#$72, d0
0020EA|bne.w|$2200
0020EE|clr.w|d6
0020F0|moveq|#$77, d0
0020F2|move.b|d0, -$8(a6)
0020F6|movea.l|$c(a6), a0
0020FA|move.b|(a0), d5
0020FC|beq.b|$212a
0020FE|move.b|d5, d0
002100|ext.w|d0
002102|cmpi.w|#$62, d0
002106|bne.w|$2224
00210A|clr.w|-$6(a6)
00210E|addq.l|#$1, $c(a6)
002112|movea.l|$c(a6), a0
002116|move.b|(a0), d5
002118|beq.b|$212a
00211A|move.b|d5, d0
00211C|ext.w|d0
00211E|cmpi.w|#$62, d0
002122|bne.w|$2242
002126|clr.w|-$6(a6)
00212A|tst.w|d7
00212C|bge.b|$2144
00212E|tst.w|-$2(a6)
002132|bne.b|$2144
002134|move.w|d6, -(a7)
002136|move.l|$8(a6), -(a7)
00213A|jsr|$2ac4.l
002140|addq.w|#$6, a7
002142|move.w|d0, d7
002144|tst.w|d7
002146|bge.b|$2188
002148|tst.w|-$2(a6)
00214C|bne.b|$2154
00214E|tst.w|-$4(a6)
002152|beq.b|$2188
002154|move.w|#$1b6, -(a7)
002158|move.l|$8(a6), -(a7)
00215C|jsr|$2936.l
002162|addq.w|#$6, a7
002164|move.w|d0, d7
002166|blt.b|$2188
002168|cmpi.w|#$1, d6
00216C|beq.b|$2188
00216E|move.w|d7, -(a7)
002170|jsr|$28e6.l
002176|addq.w|#$2, a7
002178|move.w|d6, -(a7)
00217A|move.l|$8(a6), -(a7)
00217E|jsr|$2ac4.l
002184|addq.w|#$6, a7
002186|move.w|d0, d7
002188|tst.w|d7
00218A|blt.w|$2242
00218E|tst.w|-$4(a6)
002192|beq.b|$21a4
002194|moveq|#$2, d0
002196|move.w|d0, -(a7)
002198|clr.l|-(a7)
00219A|move.w|d7, -(a7)
00219C|jsr|$2a98.l
0021A2|addq.w|#$8, a7
0021A4|move.l|a5, d0
0021A6|bne.b|$21c6
0021A8|moveq|#$1a, d0
0021AA|move.w|d0, -(a7)
0021AC|jsr|$19c2.l
0021B2|addq.w|#$2, a7
0021B4|movea.l|d0, a5
0021B6|move.l|a5, d0
0021B8|bne.b|$21c6
0021BA|move.w|d7, -(a7)
0021BC|jsr|$28e6.l
0021C2|addq.w|#$2, a7
0021C4|bra.b|$2242
0021C6|moveq|#$1, d0
0021C8|move.b|d0, $16(a5)
0021CC|tst.w|-$6(a6)
0021D0|beq.b|$21d8
0021D2|ori.b|#$8, $16(a5)
0021D8|clr.l|d0
0021DA|move.l|d0, $4(a5)
0021DE|move.l|d0, (a5)
0021E0|move.l|d0, $8(a5)
0021E4|clr.w|$c(a5)
0021E8|move.l|#$23ea, $e(a5)
0021F0|move.l|#$2414, $12(a5)
0021F8|move.b|d7, $17(a5)
0021FC|move.l|a5, d0
0021FE|bra.b|$2244
002200|move.b|d5, d0
002202|ext.w|d0
002204|cmpi.w|#$77, d0
002208|bne.b|$2212
00220A|addq.w|#$1, -$2(a6)
00220E|bra.w|$20f6
002212|move.b|d5, d0
002214|ext.w|d0
002216|cmpi.w|#$61, d0
00221A|bne.b|$2242
00221C|addq.w|#$1, -$4(a6)
002220|bra.w|$20f6
002224|move.b|d5, d0
002226|ext.w|d0
002228|cmpi.w|#$2b, d0
00222C|beq.b|$223c
00222E|move.b|-$8(a6), d1
002232|ext.w|d1
002234|move.b|d5, d0
002236|ext.w|d0
002238|cmp.w|d1, d0
00223A|bne.b|$2242
00223C|moveq|#$2, d6
00223E|bra.w|$210e
002242|clr.l|d0
002244|movem.l|-$18(a6), d5-d7/a5
00224A|unlk|a6
00224C|rts|
00224E|link.w|a6, #$fffc
002252|movem.l|a5, (a7)
002256|movea.l|$e(a6), a5
00225A|move.l|$8(a6), d0
00225E|move.l|d0, (a5)
002260|move.l|d0, $8(a5)
002264|move.l|#$26be, $e(a5)
00226C|move.w|$c(a6), d0
002270|neg.w|d0
002272|move.w|d0, $c(a5)
002276|cmpi.w|#$8001, $c(a5)
00227C|bge.b|$228e
00227E|move.w|#$7fff, $c(a5)
002284|move.l|#$22be, $12(a5)
00228C|bra.b|$2296
00228E|move.l|#$22a2, $12(a5)
002296|move.l|a5, d0
002298|movem.l|-$4(a6), a5
00229E|unlk|a6
0022A0|rts|
0022A2|link.w|a6, #$fffc
0022A6|movem.l|a5, (a7)
0022AA|movea.l|$a(a6), a5
0022AE|clr.w|$c(a5)
0022B2|moveq|#$ff, d0
0022B4|movem.l|-$4(a6), a5
0022BA|unlk|a6
0022BC|rts|
0022BE|link.w|a6, #$fffc
0022C2|movem.l|a5, (a7)
0022C6|movea.l|$a(a6), a5
0022CA|move.w|#$7fff, $c(a5)
0022D0|movea.l|(a5), a0
0022D2|addq.l|#$1, (a5)
0022D4|move.w|$8(a6), d0
0022D8|move.b|d0, (a0)
0022DA|movem.l|-$4(a6), a5
0022E0|unlk|a6
0022E2|rts|
0022E4|link.w|a6, #$fff8
0022E8|movem.l|d7/a5, (a7)
0022EC|movea.l|$8(a6), a5
0022F0|tst.l|$8(a5)
0022F4|bne.b|$2342
0022F6|move.b|$16(a5), d0
0022FA|ext.w|d0
0022FC|andi.w|#$2, d0
002300|bne.b|$2330
002302|move.b|$17(a5), d0
002306|ext.w|d0
002308|move.w|d0, -(a7)
00230A|jsr|$2a78.l
002310|addq.w|#$2, a7
002312|move.w|d0, d7
002314|beq.b|$231e
002316|cmpa.l|#$4ecc, a5
00231C|bne.b|$2330
00231E|move.w|#$200, -(a7)
002322|jsr|$19c2.l
002328|addq.w|#$2, a7
00232A|move.l|d0, $8(a5)
00232E|bne.b|$2342
002330|move.l|#$263a, $e(a5)
002338|move.l|#$2726, $12(a5)
002340|bra.b|$23a0
002342|move.b|$16(a5), d0
002346|ext.w|d0
002348|andi.w|#$2, d0
00234C|bne.b|$2370
00234E|tst.w|d7
002350|beq.b|$2370
002352|cmpa.l|#$4ecc, a5
002358|bne.b|$2370
00235A|move.l|#$2574, $e(a5)
002362|move.l|#$27a2, $12(a5)
00236A|move.l|$8(a5), d0
00236E|bra.b|$2396
002370|move.l|#$2574, $e(a5)
002378|move.l|#$26da, $12(a5)
002380|move.b|$17(a5), d0
002384|ext.w|d0
002386|move.w|d0, -(a7)
002388|jsr|$23aa.l
00238E|addq.w|#$2, a7
002390|ext.l|d0
002392|add.l|$8(a5), d0
002396|move.l|d0, (a5)
002398|move.l|d0, $4(a5)
00239C|clr.w|$c(a5)
0023A0|movem.l|-$8(a6), d7/a5
0023A6|unlk|a6
0023A8|rts|
0023AA|link.w|a6, #$fffc
0023AE|movem.l|d7, (a7)
0023B2|moveq|#$1, d0
0023B4|move.w|d0, -(a7)
0023B6|clr.l|-(a7)
0023B8|move.w|$8(a6), -(a7)
0023BC|jsr|$2a98.l
0023C2|addq.w|#$8, a7
0023C4|move.l|d0, d7
0023C6|cmpi.l|#$ffffffff, d0
0023CC|bne.b|$23d2
0023CE|clr.w|d0
0023D0|bra.b|$23e0
0023D2|move.w|d7, d0
0023D4|andi.l|#$ffff, d0
0023DA|divu.w|#$200, d0
0023DE|swap|d0
0023E0|movem.l|-$4(a6), d7
0023E6|unlk|a6
0023E8|rts|
0023EA|link.w|a6, #$fffc
0023EE|movem.l|a5, (a7)
0023F2|movea.l|$8(a6), a5
0023F6|move.l|a5, -(a7)
0023F8|jsr|$22e4.l
0023FE|addq.w|#$4, a7
002400|move.l|a5, -(a7)
002402|movea.l|$e(a5), a0
002406|jsr|(a0)
002408|addq.w|#$4, a7
00240A|movem.l|-$4(a6), a5
002410|unlk|a6
002412|rts|
002414|link.w|a6, #$fff8
002418|movem.l|d7/a5, (a7)
00241C|move.w|$8(a6), d7
002420|movea.l|$a(a6), a5
002424|move.l|a5, -(a7)
002426|jsr|$22e4.l
00242C|addq.w|#$4, a7
00242E|move.l|a5, -(a7)
002430|move.w|d7, -(a7)
002432|movea.l|$12(a5), a0
002436|jsr|(a0)
002438|addq.w|#$6, a7
00243A|movem.l|-$8(a6), d7/a5
002440|unlk|a6
002442|rts|
002444|link.w|a6, #$fffc
002448|movem.l|a5, (a7)
00244C|movea.l|#$4eae, a5
002452|cmpa.l|#$4e62, a5
002458|bcs.b|$246c
00245A|tst.l|(a5)
00245C|beq.b|$2468
00245E|move.l|(a5), -(a7)
002460|jsr|$2476.l
002466|addq.w|#$4, a7
002468|subq.l|#$4, a5
00246A|bra.b|$2452
00246C|movem.l|-$4(a6), a5
002472|unlk|a6
002474|rts|
002476|link.w|a6, #$fff8
00247A|movem.l|d7/a5, (a7)
00247E|movea.l|$8(a6), a5
002482|move.b|$16(a5), d0
002486|ext.w|d0
002488|andi.w|#$1, d0
00248C|bne.b|$2492
00248E|moveq|#$ff, d0
002490|bra.b|$24d2
002492|move.l|a5, -(a7)
002494|jsr|$24dc.l
00249A|addq.w|#$4, a7
00249C|move.w|d0, d7
00249E|move.b|$17(a5), d0
0024A2|ext.w|d0
0024A4|move.w|d0, -(a7)
0024A6|jsr|$28e6.l
0024AC|addq.w|#$2, a7
0024AE|tst.l|$8(a5)
0024B2|beq.b|$24cc
0024B4|move.b|$16(a5), d0
0024B8|ext.w|d0
0024BA|andi.w|#$2, d0
0024BE|bne.b|$24cc
0024C0|move.l|$8(a5), -(a7)
0024C4|jsr|$19da.l
0024CA|addq.w|#$4, a7
0024CC|clr.b|$16(a5)
0024D0|move.w|d7, d0
0024D2|movem.l|-$8(a6), d7/a5
0024D8|unlk|a6
0024DA|rts|
0024DC|link.w|a6, #$fff8
0024E0|movem.l|d7/a5, (a7)
0024E4|movea.l|$8(a6), a5
0024E8|clr.w|$c(a5)
0024EC|clr.w|$3d46.l
0024F2|move.b|$16(a5), d0
0024F6|ext.w|d0
0024F8|andi.w|#$80, d0
0024FC|bne.b|$2568
0024FE|move.l|(a5), d0
002500|sub.l|$4(a5), d0
002504|move.w|d0, d7
002506|ble.b|$2536
002508|move.w|d7, -(a7)
00250A|move.l|$4(a5), -(a7)
00250E|move.b|$17(a5), d0
002512|ext.w|d0
002514|move.w|d0, -(a7)
002516|jsr|$2f00.l
00251C|addq.w|#$8, a7
00251E|move.w|d0, d1
002520|move.w|d7, d0
002522|cmp.w|d1, d0
002524|beq.b|$2536
002526|move.w|$3d46.l, d0
00252C|ext.l|d0
00252E|cmpi.l|#$20, d0
002534|bne.b|$2562
002536|tst.w|d7
002538|blt.b|$255e
00253A|move.l|$8(a5), d0
00253E|move.l|d0, -(a7)
002540|move.w|#$200, d0
002544|ext.l|d0
002546|add.l|d0, (a7)
002548|move.l|(a7)+, d0
00254A|cmp.l|(a5), d0
00254C|bne.b|$255a
00254E|move.l|$8(a5), d0
002552|move.l|d0, (a5)
002554|move.l|d0, $4(a5)
002558|bra.b|$255e
00255A|move.l|(a5), $4(a5)
00255E|clr.w|d0
002560|bra.b|$256a
002562|ori.b|#$80, $16(a5)
002568|moveq|#$ff, d0
00256A|movem.l|-$8(a6), d7/a5
002570|unlk|a6
002572|rts|
002574|link.w|a6, #$fffc
002578|movem.l|a5, (a7)
00257C|movea.l|$8(a6), a5
002580|move.l|a5, -(a7)
002582|jsr|$24dc.l
002588|addq.w|#$4, a7
00258A|tst.w|d0
00258C|beq.b|$2594
00258E|moveq|#$ff, d0
002590|bra.w|$2630
002594|cmpi.l|#$27a2, $4ede.l
00259E|bne.b|$25ae
0025A0|move.l|#$4ecc, -(a7)
0025A6|jsr|$24dc.l
0025AC|addq.w|#$4, a7
0025AE|clr.w|$3d46.l
0025B4|move.l|$8(a5), d0
0025B8|move.l|d0, -(a7)
0025BA|move.w|#$200, d0
0025BE|ext.l|d0
0025C0|add.l|d0, (a7)
0025C2|move.l|(a7)+, d0
0025C4|sub.l|$4(a5), d0
0025C8|move.w|d0, -(a7)
0025CA|move.l|$4(a5), -(a7)
0025CE|move.b|$17(a5), d0
0025D2|ext.w|d0
0025D4|move.w|d0, -(a7)
0025D6|jsr|$2b50.l
0025DC|addq.w|#$8, a7
0025DE|neg.w|d0
0025E0|move.w|d0, $c(a5)
0025E4|cmpi.w|#$1, d0
0025E8|bne.b|$2606
0025EA|move.w|$3d46.l, d0
0025F0|ext.l|d0
0025F2|cmpi.l|#$20, d0
0025F8|beq.b|$2600
0025FA|ori.b|#$80, $16(a5)
002600|clr.w|$c(a5)
002604|bra.b|$258e
002606|tst.w|$c(a5)
00260A|bne.b|$2616
00260C|ori.b|#$40, $16(a5)
002612|bra.w|$258e
002616|move.w|$c(a5), d0
00261A|addq.w|#$1, $c(a5)
00261E|movea.l|$4(a5), a0
002622|suba.w|d0, a0
002624|move.l|a0, $4(a5)
002628|movea.l|(a5), a0
00262A|addq.l|#$1, (a5)
00262C|clr.w|d0
00262E|move.b|(a0), d0
002630|movem.l|-$4(a6), a5
002636|unlk|a6
002638|rts|
00263A|link.w|a6, #$fffa
00263E|movem.l|a5, (a7)
002642|movea.l|$8(a6), a5
002646|cmpi.l|#$27a2, $4ede.l
002650|bne.b|$2660
002652|move.l|#$4ecc, -(a7)
002658|jsr|$24dc.l
00265E|addq.w|#$4, a7
002660|clr.w|$c(a5)
002664|clr.w|$3d46.l
00266A|moveq|#$1, d0
00266C|move.w|d0, -(a7)
00266E|pea.l|-$2(a6)
002672|move.b|$17(a5), d0
002676|ext.w|d0
002678|move.w|d0, -(a7)
00267A|jsr|$2b50.l
002680|addq.w|#$8, a7
002682|cmpi.w|#$ffff, d0
002686|beq.b|$2694
002688|tst.w|d0
00268A|beq.b|$26ac
00268C|clr.w|d0
00268E|move.b|-$2(a6), d0
002692|bra.b|$26b4
002694|move.w|$3d46.l, d0
00269A|ext.l|d0
00269C|cmpi.l|#$20, d0
0026A2|beq.b|$26b2
0026A4|ori.b|#$80, $16(a5)
0026AA|bra.b|$26b2
0026AC|ori.b|#$40, $16(a5)
0026B2|moveq|#$ff, d0
0026B4|movem.l|-$6(a6), a5
0026BA|unlk|a6
0026BC|rts|
0026BE|link.w|a6, #$fffc
0026C2|movem.l|a5, (a7)
0026C6|movea.l|$8(a6), a5
0026CA|clr.w|$c(a5)
0026CE|moveq|#$ff, d0
0026D0|movem.l|-$4(a6), a5
0026D6|unlk|a6
0026D8|rts|
0026DA|link.w|a6, #$fffc
0026DE|movem.l|a5, (a7)
0026E2|movea.l|$a(a6), a5
0026E6|move.l|a5, -(a7)
0026E8|jsr|$2804.l
0026EE|addq.w|#$4, a7
0026F0|tst.w|d0
0026F2|beq.b|$26f8
0026F4|moveq|#$ff, d0
0026F6|bra.b|$271c
0026F8|move.l|$8(a5), d0
0026FC|move.l|d0, -(a7)
0026FE|move.w|#$200, d0
002702|ext.l|d0
002704|add.l|d0, (a7)
002706|move.l|(a7)+, d0
002708|sub.l|$4(a5), d0
00270C|subq.w|#$1, d0
00270E|move.w|d0, $c(a5)
002712|movea.l|(a5), a0
002714|addq.l|#$1, (a5)
002716|move.w|$8(a6), d0
00271A|move.b|d0, (a0)
00271C|movem.l|-$4(a6), a5
002722|unlk|a6
002724|rts|
002726|link.w|a6, #$fff6
00272A|movem.l|d7/a5, (a7)
00272E|move.w|$8(a6), d7
002732|movea.l|$a(a6), a5
002736|move.b|d7, -$2(a6)
00273A|clr.w|$c(a5)
00273E|clr.w|$3d46.l
002744|move.b|$16(a5), d0
002748|ext.w|d0
00274A|andi.w|#$80, d0
00274E|bne.b|$2796
002750|move.l|a5, -(a7)
002752|jsr|$2804.l
002758|addq.w|#$4, a7
00275A|tst.w|d0
00275C|bne.b|$2796
00275E|moveq|#$1, d0
002760|move.w|d0, -(a7)
002762|pea.l|-$2(a6)
002766|move.b|$17(a5), d0
00276A|ext.w|d0
00276C|move.w|d0, -(a7)
00276E|jsr|$2f00.l
002774|addq.w|#$8, a7
002776|cmpi.w|#$1, d0
00277A|bne.b|$2780
00277C|move.w|d7, d0
00277E|bra.b|$2798
002780|move.w|$3d46.l, d0
002786|ext.l|d0
002788|cmpi.l|#$20, d0
00278E|beq.b|$2796
002790|ori.b|#$80, $16(a5)
002796|moveq|#$ff, d0
002798|movem.l|-$a(a6), d7/a5
00279E|unlk|a6
0027A0|rts|
0027A2|link.w|a6, #$fffc
0027A6|movem.l|a5, (a7)
0027AA|movea.l|$a(a6), a5
0027AE|clr.w|$c(a5)
0027B2|move.l|$8(a5), d0
0027B6|move.l|d0, -(a7)
0027B8|move.w|#$200, d0
0027BC|ext.l|d0
0027BE|add.l|d0, (a7)
0027C0|move.l|(a7)+, d0
0027C2|cmp.l|(a5), d0
0027C4|bne.b|$27d4
0027C6|move.l|a5, -(a7)
0027C8|jsr|$24dc.l
0027CE|addq.w|#$4, a7
0027D0|tst.w|d0
0027D2|bne.b|$27f2
0027D4|movea.l|(a5), a0
0027D6|addq.l|#$1, (a5)
0027D8|move.w|$8(a6), d0
0027DC|move.b|d0, (a0)
0027DE|cmpi.w|#$a, d0
0027E2|bne.b|$27f6
0027E4|move.l|a5, -(a7)
0027E6|jsr|$24dc.l
0027EC|addq.w|#$4, a7
0027EE|tst.w|d0
0027F0|beq.b|$27f6
0027F2|moveq|#$ff, d0
0027F4|bra.b|$27fa
0027F6|move.w|$8(a6), d0
0027FA|movem.l|-$4(a6), a5
002800|unlk|a6
002802|rts|
002804|link.w|a6, #$fffc
002808|movem.l|a5, (a7)
00280C|movea.l|$8(a6), a5
002810|move.b|$16(a5), d0
002814|ext.w|d0
002816|andi.w|#$4, d0
00281A|beq.b|$2826
00281C|move.l|a5, -(a7)
00281E|movea.l|$e(a5), a0
002822|jsr|(a0)
002824|addq.w|#$4, a7
002826|move.l|$4(a5), d0
00282A|cmp.l|(a5), d0
00282C|bhi.b|$283a
00282E|move.l|a5, -(a7)
002830|jsr|$24dc.l
002836|addq.w|#$4, a7
002838|bra.b|$286e
00283A|moveq|#$1, d0
00283C|move.w|d0, -(a7)
00283E|move.l|(a5), d0
002840|sub.l|$4(a5), d0
002844|ext.l|d0
002846|move.l|d0, -(a7)
002848|move.b|$17(a5), d0
00284C|ext.w|d0
00284E|move.w|d0, -(a7)
002850|jsr|$2a98.l
002856|addq.w|#$8, a7
002858|cmpi.l|#$ffffffff, d0
00285E|bne.b|$2864
002860|moveq|#$ff, d0
002862|bra.b|$286e
002864|move.l|(a5), $4(a5)
002868|clr.w|$c(a5)
00286C|clr.w|d0
00286E|movem.l|-$4(a6), a5
002874|unlk|a6
002876|rts|
002878|link.w|a6, #$0
00287C|jsr|$2444.l
002882|move.w|$8(a6), -(a7)
002886|jsr|$28ce.l
00288C|addq.w|#$2, a7
00288E|unlk|a6
002890|rts|
002892|link.w|a6, #$0
002896|move.l|#$4f00, -(a7)
00289C|move.l|#$4ee6, -(a7)
0028A2|jsr|$1a9e.l
0028A8|addq.w|#$8, a7
0028AA|move.l|#$4f23, -(a7)
0028B0|move.l|#$4ee6, -(a7)
0028B6|jsr|$1a9e.l
0028BC|addq.w|#$8, a7
0028BE|moveq|#$1, d0
0028C0|move.w|d0, -(a7)
0028C2|jsr|$2878.l
0028C8|addq.w|#$2, a7
0028CA|unlk|a6
0028CC|rts|
0028CE|link.w|a6, #$0
0028D2|move.w|$8(a6), -(a7)
0028D6|moveq|#$4c, d0
0028D8|move.w|d0, -(a7)
0028DA|jsr|$31ae.l
0028E0|addq.w|#$4, a7
0028E2|unlk|a6
0028E4|rts|
0028E6|link.w|a6, #$0
0028EA|cmpi.w|#$5, $8(a6)
0028F0|bgt.b|$2904
0028F2|move.w|$8(a6), -(a7)
0028F6|jsr|$2f30.l
0028FC|addq.w|#$2, a7
0028FE|cmpi.w|#$43, d0
002902|beq.b|$2930
002904|moveq|#$3f, d0
002906|move.w|d0, -(a7)
002908|move.w|$8(a6), -(a7)
00290C|jsr|$2f8a.l
002912|addq.w|#$4, a7
002914|move.w|$8(a6), -(a7)
002918|moveq|#$3e, d0
00291A|move.w|d0, -(a7)
00291C|jsr|$31ae.l
002922|addq.w|#$4, a7
002924|move.l|d0, -(a7)
002926|jsr|$302c.l
00292C|addq.w|#$4, a7
00292E|bra.b|$2932
002930|clr.w|d0
002932|unlk|a6
002934|rts|
002936|link.w|a6, #$ffde
00293A|movem.l|d7, (a7)
00293E|clr.w|-(a7)
002940|move.l|$8(a6), -(a7)
002944|moveq|#$3c, d0
002946|move.w|d0, -(a7)
002948|jsr|$31ae.l
00294E|addq.w|#$8, a7
002950|move.w|d0, d7
002952|bge.b|$2998
002954|cmpi.w|#$fffd, d7
002958|blt.b|$296e
00295A|cmpi.w|#$ffff, d7
00295E|bgt.b|$296e
002960|move.w|d7, -(a7)
002962|jsr|$2fc0.l
002968|addq.w|#$2, a7
00296A|move.w|d0, d7
00296C|bra.b|$29a6
00296E|pea.l|-$1e(a6)
002972|move.l|$8(a6), -(a7)
002976|jsr|$2d66.l
00297C|addq.w|#$8, a7
00297E|tst.w|d0
002980|blt.b|$29a6
002982|clr.w|-(a7)
002984|move.l|$8(a6), -(a7)
002988|moveq|#$3c, d0
00298A|move.w|d0, -(a7)
00298C|jsr|$31ae.l
002992|addq.w|#$8, a7
002994|move.w|d0, d7
002996|blt.b|$29a6
002998|moveq|#$46, d0
00299A|move.w|d0, -(a7)
00299C|move.w|d7, -(a7)
00299E|jsr|$2f8a.l
0029A4|addq.w|#$4, a7
0029A6|move.w|d7, d0
0029A8|ext.l|d0
0029AA|move.l|d0, -(a7)
0029AC|jsr|$302c.l
0029B2|addq.w|#$4, a7
0029B4|movem.l|-$22(a6), d7
0029BA|unlk|a6
0029BC|rts|
0029BE|link.w|a6, #$fffc
0029C2|movem.l|d7, (a7)
0029C6|move.w|$8(a6), -(a7)
0029CA|moveq|#$45, d0
0029CC|move.w|d0, -(a7)
0029CE|jsr|$31ae.l
0029D4|addq.w|#$4, a7
0029D6|move.w|d0, d7
0029D8|bge.b|$29ea
0029DA|move.w|d7, d0
0029DC|ext.l|d0
0029DE|move.l|d0, -(a7)
0029E0|jsr|$302c.l
0029E6|addq.w|#$4, a7
0029E8|bra.b|$2a0c
0029EA|move.w|$8(a6), -(a7)
0029EE|jsr|$2f30.l
0029F4|addq.w|#$2, a7
0029F6|move.w|d0, $8(a6)
0029FA|blt.b|$2a0a
0029FC|move.w|$8(a6), -(a7)
002A00|move.w|d7, -(a7)
002A02|jsr|$2f8a.l
002A08|addq.w|#$4, a7
002A0A|move.w|d7, d0
002A0C|movem.l|-$4(a6), d7
002A12|unlk|a6
002A14|rts|
002A16|link.w|a6, #$fffc
002A1A|movem.l|d7, (a7)
002A1E|move.w|$8(a6), -(a7)
002A22|move.w|$a(a6), -(a7)
002A26|moveq|#$46, d1
002A28|move.w|d1, -(a7)
002A2A|jsr|$31ae.l
002A30|addq.w|#$6, a7
002A32|move.w|d0, d7
002A34|tst.w|d0
002A36|bne.b|$2a60
002A38|move.w|$8(a6), -(a7)
002A3C|jsr|$2f30.l
002A42|addq.w|#$2, a7
002A44|move.w|d0, $8(a6)
002A48|blt.b|$2a60
002A4A|move.w|$8(a6), -(a7)
002A4E|move.w|$a(a6), -(a7)
002A52|jsr|$2f8a.l
002A58|addq.w|#$4, a7
002A5A|move.w|$a(a6), d0
002A5E|bra.b|$2a6e
002A60|move.w|d7, d0
002A62|ext.l|d0
002A64|move.l|d0, -(a7)
002A66|jsr|$302c.l
002A6C|addq.w|#$4, a7
002A6E|movem.l|-$4(a6), d7
002A74|unlk|a6
002A76|rts|
002A78|link.w|a6, #$0
002A7C|move.w|$8(a6), -(a7)
002A80|jsr|$2f30.l
002A86|addq.w|#$2, a7
002A88|cmpi.w|#$43, d0
002A8C|bne.b|$2a92
002A8E|moveq|#$1, d0
002A90|bra.b|$2a94
002A92|clr.w|d0
002A94|unlk|a6
002A96|rts|
002A98|link.w|a6, #$0
002A9C|move.w|$e(a6), -(a7)
002AA0|move.w|$8(a6), -(a7)
002AA4|move.l|$a(a6), -(a7)
002AA8|moveq|#$42, d0
002AAA|move.w|d0, -(a7)
002AAC|jsr|$31ae.l
002AB2|lea.l|$a(a7), a7
002AB6|move.l|d0, -(a7)
002AB8|jsr|$302c.l
002ABE|addq.w|#$4, a7
002AC0|unlk|a6
002AC2|rts|
002AC4|link.w|a6, #$ffde
002AC8|movem.l|d7, (a7)
002ACC|move.w|$c(a6), -(a7)
002AD0|move.l|$8(a6), -(a7)
002AD4|moveq|#$3d, d0
002AD6|move.w|d0, -(a7)
002AD8|jsr|$31ae.l
002ADE|addq.w|#$8, a7
002AE0|move.w|d0, d7
002AE2|bge.b|$2b2a
002AE4|cmpi.w|#$fffd, d7
002AE8|blt.b|$2afe
002AEA|cmpi.w|#$ffff, d7
002AEE|bgt.b|$2afe
002AF0|move.w|d7, -(a7)
002AF2|jsr|$2fc0.l
002AF8|addq.w|#$2, a7
002AFA|move.w|d0, d7
002AFC|bra.b|$2b38
002AFE|pea.l|-$1e(a6)
002B02|move.l|$8(a6), -(a7)
002B06|jsr|$2d66.l
002B0C|addq.w|#$8, a7
002B0E|tst.w|d0
002B10|blt.b|$2b38
002B12|move.w|$c(a6), -(a7)
002B16|move.l|$8(a6), -(a7)
002B1A|moveq|#$3d, d0
002B1C|move.w|d0, -(a7)
002B1E|jsr|$31ae.l
002B24|addq.w|#$8, a7
002B26|move.w|d0, d7
002B28|blt.b|$2b38
002B2A|moveq|#$46, d0
002B2C|move.w|d0, -(a7)
002B2E|move.w|d7, -(a7)
002B30|jsr|$2f8a.l
002B36|addq.w|#$4, a7
002B38|move.w|d7, d0
002B3A|ext.l|d0
002B3C|move.l|d0, -(a7)
002B3E|jsr|$302c.l
002B44|addq.w|#$4, a7
002B46|movem.l|-$22(a6), d7
002B4C|unlk|a6
002B4E|rts|
002B50|link.w|a6, #$fff0
002B54|movem.l|d5-d7/a5, (a7)
002B58|move.w|$8(a6), -(a7)
002B5C|jsr|$2f30.l
002B62|addq.w|#$2, a7
002B64|cmpi.w|#$43, d0
002B68|bne.w|$2c3e
002B6C|clr.w|d6
002B6E|move.b|$5355.l, d0
002B74|ext.w|d0
002B76|move.w|d0, d7
002B78|move.b|$5354.l, d0
002B7E|ext.w|d0
002B80|ext.l|d0
002B82|addi.l|#$5354, d0
002B88|movea.l|d0, a5
002B8A|subq.w|#$1, $e(a6)
002B8E|blt.w|$2c26
002B92|subq.w|#$1, d7
002B94|bge.b|$2c02
002B96|moveq|#$51, d0
002B98|move.b|d0, $5354.l
002B9E|clr.b|$5355.l
002BA4|move.l|#$5354, -(a7)
002BAA|moveq|#$a, d0
002BAC|move.w|d0, -(a7)
002BAE|jsr|$31ae.l
002BB4|addq.w|#$6, a7
002BB6|move.w|d0, d7
002BB8|bge.b|$2bc2
002BBA|move.w|d7, d0
002BBC|ext.l|d0
002BBE|bra.w|$2c5c
002BC2|moveq|#$a, d0
002BC4|move.w|d0, -(a7)
002BC6|moveq|#$2, d0
002BC8|move.w|d0, -(a7)
002BCA|moveq|#$3, d0
002BCC|move.w|d0, -(a7)
002BCE|jsr|$31be.l
002BD4|addq.w|#$6, a7
002BD6|moveq|#$2, d0
002BD8|move.b|d0, $5354.l
002BDE|move.b|$5355.l, d0
002BE4|ext.w|d0
002BE6|move.w|d0, d7
002BE8|move.b|$5354.l, d0
002BEE|ext.w|d0
002BF0|ext.l|d0
002BF2|addi.l|#$5354, d0
002BF8|movea.l|d0, a5
002BFA|movea.w|d7, a0
002BFC|adda.l|a5, a0
002BFE|moveq|#$a, d0
002C00|move.b|d0, (a0)
002C02|move.b|(a5)+, d0
002C04|ext.w|d0
002C06|move.w|d0, d5
002C08|cmpi.w|#$1a, d5
002C0C|bne.b|$2c12
002C0E|clr.w|d7
002C10|bra.b|$2c26
002C12|movea.l|$a(a6), a0
002C16|addq.l|#$1, $a(a6)
002C1A|move.b|d5, (a0)
002C1C|addq.w|#$1, d6
002C1E|cmpi.w|#$a, d5
002C22|bne.w|$2b8a
002C26|move.l|a5, d0
002C28|subi.l|#$5354, d0
002C2E|move.b|d0, $5354.l
002C34|move.b|d7, $5355.l
002C3A|move.w|d6, d0
002C3C|bra.b|$2c66
002C3E|move.l|$a(a6), -(a7)
002C42|move.w|$e(a6), d0
002C46|ext.l|d0
002C48|move.l|d0, -(a7)
002C4A|move.w|$8(a6), -(a7)
002C4E|moveq|#$3f, d0
002C50|move.w|d0, -(a7)
002C52|jsr|$31ae.l
002C58|lea.l|$c(a7), a7
002C5C|move.l|d0, -(a7)
002C5E|jsr|$302c.l
002C64|addq.w|#$4, a7
002C66|movem.l|-$10(a6), d5-d7/a5
002C6C|unlk|a6
002C6E|rts|
002C70|link.w|a6, #$fff8
002C74|movem.l|d6-d7, (a7)
002C78|move.l|$8(a6), d7
002C7C|tst.l|d7
002C7E|bge.b|$2c88
002C80|move.l|#$ffffffff, d0
002C86|bra.b|$2cbc
002C88|tst.l|d7
002C8A|bne.b|$2c94
002C8C|move.l|$ffffff04.l, d0
002C92|bra.b|$2cbc
002C94|addq.l|#$1, d7
002C96|move.l|d7, d0
002C98|andi.w|#$fffe, d0
002C9C|move.l|d0, d7
002C9E|move.l|d7, -(a7)
002CA0|moveq|#$48, d0
002CA2|move.w|d0, -(a7)
002CA4|jsr|$31ae.l
002CAA|addq.w|#$6, a7
002CAC|move.l|d0, d6
002CAE|beq.b|$2c80
002CB0|move.l|d7, d0
002CB2|add.l|d6, d0
002CB4|move.l|d0, $ffffff04.l
002CBA|move.l|d6, d0
002CBC|movem.l|-$8(a6), d6-d7
002CC2|unlk|a6
002CC4|rts|
002CC6|link.w|a6, #$0
002CCA|move.w|$8(a6), d0
002CCE|ext.l|d0
002CD0|move.l|d0, -(a7)
002CD2|jsr|$2c70.l
002CD8|addq.w|#$4, a7
002CDA|unlk|a6
002CDC|rts|
002CDE|link.w|a6, #$fff8
002CE2|movem.l|d7/a5, (a7)
002CE6|movea.l|$8(a6), a5
002CEA|move.b|(a5)+, d0
002CEC|ext.w|d0
002CEE|ext.l|d0
002CF0|move.l|d0, d7
002CF2|cmpi.b|#$3a, (a5)
002CF6|beq.b|$2cfc
002CF8|clr.w|d0
002CFA|bra.b|$2d5c
002CFC|subi.l|#$61, d7
002D02|move.l|d7, d0
002D04|cmpi.l|#$18, d0
002D0A|bcs.b|$2d1c
002D0C|addi.l|#$20, d7
002D12|move.l|d7, d0
002D14|cmpi.l|#$18, d0
002D1A|bcc.b|$2cf8
002D1C|move.w|d7, d0
002D1E|move.w|d0, $53ac.l
002D24|move.w|d7, d0
002D26|moveq|#$1, d1
002D28|lsl.l|d0, d1
002D2A|move.l|d1, d7
002D2C|tst.l|$53a8.l
002D32|bne.b|$2d54
002D34|moveq|#$19, d0
002D36|move.w|d0, -(a7)
002D38|jsr|$31ae.l
002D3E|addq.w|#$2, a7
002D40|move.w|d0, -(a7)
002D42|moveq|#$e, d0
002D44|move.w|d0, -(a7)
002D46|jsr|$31ae.l
002D4C|addq.w|#$4, a7
002D4E|move.l|d0, $53a8.l
002D54|move.l|d7, d0
002D56|and.l|$53a8.l, d0
002D5C|movem.l|-$8(a6), d7/a5
002D62|unlk|a6
002D64|rts|
002D66|link.w|a6, #$fff4
002D6A|movem.l|d6-d7/a5, (a7)
002D6E|movea.l|$c(a6), a5
002D72|movea.l|#$53ae, a1
002D78|movea.l|a5, a0
002D7A|move.w|#$1e, d0
002D7E|bra.b|$2d86
002D80|move.b|(a1), (a0)
002D82|addq.w|#$1, a0
002D84|addq.w|#$1, a1
002D86|dbra|d0, $2d80
002D8A|move.l|#$53cc, -(a7)
002D90|moveq|#$1a, d0
002D92|move.w|d0, -(a7)
002D94|jsr|$31ae.l
002D9A|addq.w|#$6, a7
002D9C|clr.w|d6
002D9E|moveq|#$7f, d0
002DA0|move.w|d0, -(a7)
002DA2|move.l|$8(a6), -(a7)
002DA6|moveq|#$4e, d0
002DA8|move.w|d0, -(a7)
002DAA|jsr|$31ae.l
002DB0|addq.w|#$8, a7
002DB2|move.w|d0, d7
002DB4|bge.w|$2e90
002DB8|tst.w|d6
002DBA|bne.b|$2e22
002DBC|move.l|$8(a6), -(a7)
002DC0|jsr|$2cde.l
002DC6|addq.w|#$4, a7
002DC8|tst.w|d0
002DCA|bne.b|$2de0
002DCC|moveq|#$19, d0
002DCE|move.w|d0, -(a7)
002DD0|jsr|$31ae.l
002DD6|addq.w|#$2, a7
002DD8|move.w|d0, $53ac.l
002DDE|blt.b|$2e22
002DE0|move.w|$53ac.l, -(a7)
002DE6|moveq|#$9, d0
002DE8|move.w|d0, -(a7)
002DEA|jsr|$31be.l
002DF0|addq.w|#$4, a7
002DF2|tst.l|d0
002DF4|ble.b|$2e22
002DF6|move.w|$53ac.l, d0
002DFC|addi.w|#$61, d0
002E00|move.b|d0, $4f48.l
002E06|move.w|#$ff, -(a7)
002E0A|move.l|#$4f48, -(a7)
002E10|moveq|#$4e, d0
002E12|move.w|d0, -(a7)
002E14|jsr|$31ae.l
002E1A|addq.w|#$8, a7
002E1C|addq.w|#$1, d6
002E1E|bra.w|$2d9e
002E22|move.l|$8(a6), -(a7)
002E26|jsr|$2cde.l
002E2C|addq.w|#$4, a7
002E2E|tst.w|d0
002E30|beq.b|$2e42
002E32|movea.l|$8(a6), a0
002E36|cmpi.b|#$5c, $2(a0)
002E3C|bne.b|$2e42
002E3E|addq.l|#$2, $8(a6)
002E42|movea.l|$8(a6), a0
002E46|cmpi.b|#$5c, (a0)
002E4A|beq.b|$2e56
002E4C|movea.l|$8(a6), a0
002E50|cmpi.b|#$2e, (a0)
002E54|bne.b|$2e80
002E56|movea.l|$8(a6), a0
002E5A|tst.b|$1(a0)
002E5E|beq.b|$2e76
002E60|movea.l|$8(a6), a0
002E64|cmpi.b|#$2e, $1(a0)
002E6A|bne.b|$2e80
002E6C|movea.l|$8(a6), a0
002E70|tst.b|$2(a0)
002E74|bne.b|$2e80
002E76|moveq|#$10, d0
002E78|move.w|d0, $4(a5)
002E7C|clr.w|d0
002E7E|bra.b|$2ef6
002E80|move.w|d7, d0
002E82|ext.l|d0
002E84|move.l|d0, -(a7)
002E86|jsr|$302c.l
002E8C|addq.w|#$4, a7
002E8E|bra.b|$2ef6
002E90|move.b|$53e1.l, d0
002E96|ext.w|d0
002E98|move.w|d0, $4(a5)
002E9C|move.l|$53e6.l, $e(a5)
002EA4|move.l|$53e2.l, -(a7)
002EAA|jsr|$304e.l
002EB0|addq.w|#$4, a7
002EB2|move.l|d0, $1a(a5)
002EB6|move.l|d0, $16(a5)
002EBA|move.l|d0, $12(a5)
002EBE|move.b|$53e0.l, d1
002EC4|ext.w|d1
002EC6|andi.w|#$ff, d1
002ECA|move.b|$53df.l, d0
002ED0|ext.w|d0
002ED2|lsl.w|#$8, d0
002ED4|add.w|d1, d0
002ED6|move.w|d0, (a5)
002ED8|move.b|$53dc.l, d1
002EDE|ext.w|d1
002EE0|andi.w|#$ff, d1
002EE4|move.b|$53db.l, d0
002EEA|ext.w|d0
002EEC|lsl.w|#$8, d0
002EEE|add.w|d1, d0
002EF0|move.w|d0, $2(a5)
002EF4|move.w|d7, d0
002EF6|movem.l|-$c(a6), d6-d7/a5
002EFC|unlk|a6
002EFE|rts|
002F00|link.w|a6, #$0
002F04|move.l|$a(a6), -(a7)
002F08|move.w|$e(a6), d0
002F0C|ext.l|d0
002F0E|move.l|d0, -(a7)
002F10|move.w|$8(a6), -(a7)
002F14|moveq|#$40, d0
002F16|move.w|d0, -(a7)
002F18|jsr|$31ae.l
002F1E|lea.l|$c(a7), a7
002F22|move.l|d0, -(a7)
002F24|jsr|$302c.l
002F2A|addq.w|#$4, a7
002F2C|unlk|a6
002F2E|rts|
002F30|link.w|a6, #$fff8
002F34|movem.l|d7/a5, (a7)
002F38|move.w|$8(a6), d7
002F3C|move.w|d7, d0
002F3E|addq.w|#$3, d0
002F40|cmpi.w|#$2, d0
002F44|bhi.b|$2f62
002F46|lsl.w|#$2, d0
002F48|movea.w|d0, a0
002F4A|adda.l|#$3d2e, a0
002F50|movea.l|(a0), a0
002F52|jmp|(a0)
002F54|bra.b|$2f80
002F56|moveq|#$50, d0
002F58|bra.b|$2f80
002F5A|moveq|#$41, d0
002F5C|bra.b|$2f80
002F5E|moveq|#$43, d0
002F60|bra.b|$2f80
002F62|tst.w|d7
002F64|blt.b|$2f74
002F66|movea.l|$4f50.l, a5
002F6C|subq.w|#$1, d7
002F6E|blt.b|$2f78
002F70|tst.b|(a5)+
002F72|bne.b|$2f6c
002F74|moveq|#$ff, d0
002F76|bra.b|$2f80
002F78|tst.b|(a5)
002F7A|beq.b|$2f74
002F7C|move.b|(a5), d0
002F7E|ext.w|d0
002F80|movem.l|-$8(a6), d7/a5
002F86|unlk|a6
002F88|rts|
002F8A|link.w|a6, #$fff8
002F8E|movem.l|d7/a5, (a7)
002F92|move.w|$8(a6), d7
002F96|tst.w|d7
002F98|blt.b|$2fa8
002F9A|movea.l|$4f50.l, a5
002FA0|subq.w|#$1, d7
002FA2|blt.b|$2fac
002FA4|tst.b|(a5)+
002FA6|bne.b|$2fa0
002FA8|moveq|#$ff, d0
002FAA|bra.b|$2fb6
002FAC|tst.b|(a5)
002FAE|beq.b|$2fa8
002FB0|move.w|$a(a6), d0
002FB4|move.b|d0, (a5)
002FB6|movem.l|-$8(a6), d7/a5
002FBC|unlk|a6
002FBE|rts|
002FC0|link.w|a6, #$fff8
002FC4|movem.l|d7/a5, (a7)
002FC8|move.w|$8(a6), d7
002FCC|move.w|d7, d0
002FCE|addq.w|#$3, d0
002FD0|cmpi.w|#$2, d0
002FD4|bhi.b|$3020
002FD6|lsl.w|#$2, d0
002FD8|movea.w|d0, a0
002FDA|adda.l|#$3d3a, a0
002FE0|movea.l|(a0), a0
002FE2|jmp|(a0)
002FE4|movea.l|$4f50.l, a5
002FEA|move.b|(a5), d1
002FEC|ext.w|d1
002FEE|move.w|d7, d0
002FF0|cmp.w|d1, d0
002FF2|beq.b|$3000
002FF4|tst.b|(a5)
002FF6|bne.b|$2ffc
002FF8|moveq|#$dd, d0
002FFA|bra.b|$3022
002FFC|addq.l|#$1, a5
002FFE|bra.b|$2fea
003000|move.l|a5, d0
003002|sub.l|$4f50.l, d0
003008|move.w|d0, -(a7)
00300A|jsr|$29be.l
003010|addq.w|#$2, a7
003012|bra.b|$3022
003014|moveq|#$43, d7
003016|bra.b|$2fe4
003018|moveq|#$41, d7
00301A|bra.b|$2fe4
00301C|moveq|#$50, d7
00301E|bra.b|$2fe4
003020|moveq|#$db, d0
003022|movem.l|-$8(a6), d7/a5
003028|unlk|a6
00302A|rts|
00302C|link.w|a6, #$0
003030|tst.l|$8(a6)
003034|bge.b|$3046
003036|move.l|$8(a6), d0
00303A|neg.l|d0
00303C|move.w|d0, $3d46.l
003042|moveq|#$ff, d0
003044|bra.b|$304a
003046|move.l|$8(a6), d0
00304A|unlk|a6
00304C|rts|
00304E|link.w|a6, #$fff0
003052|movem.l|d3/d5-d7, (a7)
003056|move.l|$8(a6), d0
00305A|andi.l|#$ffff, d0
003060|move.w|d0, d7
003062|move.w|d7, d0
003064|andi.w|#$fe00, d0
003068|lsr.w|#$8, d0
00306A|lsr.w|#$1, d0
00306C|addi.w|#$a, d0
003070|move.w|d0, d6
003072|move.l|#$1e13380, -(a7)
003078|clr.l|d0
00307A|move.w|d6, d0
00307C|move.l|d0, -(a7)
00307E|jsr|$31fa.l
003084|addq.w|#$8, a7
003086|move.l|d0, d5
003088|move.w|d7, d0
00308A|andi.w|#$1e0, d0
00308E|lsr.w|#$5, d0
003090|addi.w|#$ffff, d0
003094|swap|d0
003096|clr.w|d0
003098|swap|d0
00309A|lsl.l|#$2, d0
00309C|movea.l|d0, a0
00309E|adda.l|#$4f72, a0
0030A4|move.l|(a0), d0
0030A6|add.l|d0, d5
0030A8|move.l|#$15180, -(a7)
0030AE|addq.w|#$1, d6
0030B0|move.w|d6, d1
0030B2|lsr.w|#$2, d1
0030B4|move.w|d7, d0
0030B6|andi.w|#$1f, d0
0030BA|add.w|d1, d0
0030BC|addi.w|#$ffff, d0
0030C0|swap|d0
0030C2|clr.w|d0
0030C4|swap|d0
0030C6|move.l|d0, -(a7)
0030C8|jsr|$31fa.l
0030CE|addq.w|#$8, a7
0030D0|add.l|d0, d5
0030D2|addq.w|#$1, d6
0030D4|move.w|d6, d0
0030D6|andi.w|#$3, d0
0030DA|bne.b|$30f0
0030DC|move.w|d7, d0
0030DE|andi.w|#$1e0, d0
0030E2|lsr.w|#$5, d0
0030E4|cmpi.w|#$2, d0
0030E8|bls.b|$30f0
0030EA|addi.l|#$15180, d5
0030F0|move.l|$8(a6), d0
0030F4|asr.l|#$8, d0
0030F6|asr.l|#$8, d0
0030F8|andi.l|#$ffff, d0
0030FE|move.w|d0, d7
003100|move.w|d7, d0
003102|andi.w|#$1f, d0
003106|lsl.w|#$1, d0
003108|move.w|d7, d3
00310A|andi.w|#$7e0, d3
00310E|lsr.w|#$5, d3
003110|mulu.w|#$3c, d3
003114|add.w|d0, d3
003116|move.l|#$e10, -(a7)
00311C|move.w|d7, d0
00311E|andi.w|#$f800, d0
003122|lsr.w|#$8, d0
003124|lsr.w|#$3, d0
003126|swap|d0
003128|clr.w|d0
00312A|swap|d0
00312C|move.l|d0, -(a7)
00312E|jsr|$31fa.l
003134|addq.w|#$8, a7
003136|move.w|d3, -(a7)
003138|clr.w|-(a7)
00313A|add.l|(a7)+, d0
00313C|add.l|d0, d5
00313E|move.l|d5, d0
003140|movem.l|-$10(a6), d3/d5-d7
003146|unlk|a6
003148|rts|
00314A|link.w|a6, #$fff8
00314E|movem.l|d7/a5, (a7)
003152|pea.l|$8(a6)
003156|jsr|$366c.l
00315C|addq.w|#$4, a7
00315E|movea.l|d0, a5
003160|move.w|(a5), d2
003162|asr.w|#$1, d2
003164|move.w|$2(a5), d1
003168|lsl.w|#$5, d1
00316A|move.w|$4(a5), d0
00316E|lsl.w|#$8, d0
003170|lsl.w|#$3, d0
003172|add.w|d1, d0
003174|add.w|d2, d0
003176|ext.l|d0
003178|move.l|d0, d7
00317A|moveq|#$10, d0
00317C|move.l|d7, d1
00317E|lsl.l|d0, d1
003180|move.l|d1, d7
003182|addq.w|#$1, $8(a5)
003186|move.w|$8(a5), d1
00318A|lsl.w|#$5, d1
00318C|move.w|$a(a5), d0
003190|subi.w|#$50, d0
003194|lsl.w|#$8, d0
003196|lsl.w|#$1, d0
003198|add.w|d1, d0
00319A|add.w|$6(a5), d0
00319E|ext.l|d0
0031A0|add.l|d0, d7
0031A2|move.l|d7, d0
0031A4|movem.l|-$8(a6), d7/a5
0031AA|unlk|a6
0031AC|rts|
0031AE|move.l|(a7)+, $53f8.l
0031B4|trap|#$1
0031B6|movea.l|$53f8.l, a0
0031BC|jmp|(a0)
0031BE|move.l|(a7)+, $53fc.l
0031C4|trap|#$d
0031C6|movea.l|$53fc.l, a0
0031CC|jmp|(a0)
0031CE|movea.l|$8(a7), a1
0031D2|bra.b|$31d8
0031D4|lea.l|$8(a7), a1
0031D8|movem.l|d2-d3, -(a7)
0031DC|move.l|$c(a7), d1
0031E0|move.l|(a1), d2
0031E2|lea.l|$31ec(pc), a0
0031E6|jmp|$3ab4.l
0031EC|movem.l|(a7)+, d2-d3
0031F0|rts|
0031F2|movea.l|$8(a7), a0
0031F6|move.l|(a0), d1
0031F8|bra.b|$31fe
0031FA|move.l|$8(a7), d1
0031FE|movem.l|d2-d3, -(a7)
003202|move.l|$c(a7), d2
003206|lea.l|$3210(pc), a0
00320A|jmp|$3ade.l
003210|movem.l|(a7)+, d2-d3
003214|rts|
003216|movea.l|$8(a7), a1
00321A|bra.b|$3220
00321C|lea.l|$8(a7), a1
003220|movem.l|d2-d3, -(a7)
003224|move.l|(a1), d2
003226|move.l|$c(a7), d1
00322A|lea.l|$3234(pc), a0
00322E|jmp|$3ab4.l
003234|move.l|d1, d0
003236|movem.l|(a7)+, d2-d3
00323A|rts|
00323C|link.w|a6, #$fff8
003240|movem.l|a4-a5, (a7)
003244|move.w|$5072.l, d0
00324A|addq.w|#$1, $5072.l
003250|tst.w|d0
003252|bgt.w|$330c
003256|move.l|#$5074, -(a7)
00325C|jsr|$39b8.l
003262|addq.w|#$4, a7
003264|movea.l|d0, a5
003266|move.l|a5, d0
003268|beq.w|$330c
00326C|clr.l|$4fa6.l
003272|movea.l|#$4faa, a4
003278|tst.b|(a5)
00327A|beq.b|$328e
00327C|cmpi.b|#$3a, (a5)
003280|beq.b|$328e
003282|cmpa.l|#$4fc9, a4
003288|bcc.b|$328e
00328A|move.b|(a5)+, (a4)+
00328C|bra.b|$3278
00328E|clr.b|(a4)+
003290|tst.b|(a5)
003292|beq.b|$329a
003294|cmpi.b|#$3a, (a5)+
003298|bne.b|$3290
00329A|moveq|#$3c, d0
00329C|move.l|d0, -(a7)
00329E|move.l|a5, -(a7)
0032A0|jsr|$3afc.l
0032A6|addq.w|#$4, a7
0032A8|ext.l|d0
0032AA|move.l|d0, -(a7)
0032AC|jsr|$3a50.l
0032B2|addq.w|#$8, a7
0032B4|move.l|d0, $4fa6.l
0032BA|tst.b|(a5)
0032BC|beq.b|$32c4
0032BE|cmpi.b|#$3a, (a5)+
0032C2|bne.b|$32ba
0032C4|movea.l|#$4fca, a4
0032CA|tst.b|(a5)
0032CC|beq.b|$32e0
0032CE|cmpi.b|#$3a, (a5)
0032D2|beq.b|$32e0
0032D4|cmpa.l|#$4fe9, a4
0032DA|bcc.b|$32e0
0032DC|move.b|(a5)+, (a4)+
0032DE|bra.b|$32ca
0032E0|clr.b|(a4)+
0032E2|tst.b|(a5)
0032E4|beq.b|$32ec
0032E6|cmpi.b|#$3a, (a5)+
0032EA|bne.b|$32e2
0032EC|tst.b|$4fca.l
0032F2|beq.b|$330c
0032F4|move.l|#$4fea, -(a7)
0032FA|jsr|$3316.l
003300|addq.w|#$4, a7
003302|move.l|a5, -(a7)
003304|jsr|$3316.l
00330A|addq.w|#$4, a7
00330C|movem.l|-$8(a6), a4-a5
003312|unlk|a6
003314|rts|
003316|link.w|a6, #$fffc
00331A|movem.l|a5, (a7)
00331E|movea.l|$8(a6), a5
003322|tst.b|(a5)
003324|beq.b|$3378
003326|move.l|a5, -(a7)
003328|jsr|$3afc.l
00332E|addq.w|#$4, a7
003330|move.b|d0, $5006.l
003336|tst.b|(a5)
003338|beq.b|$3340
00333A|cmpi.b|#$2e, (a5)+
00333E|bne.b|$3336
003340|move.l|a5, -(a7)
003342|jsr|$3afc.l
003348|addq.w|#$4, a7
00334A|subq.w|#$1, d0
00334C|move.b|d0, $5005.l
003352|tst.b|(a5)
003354|beq.b|$335c
003356|cmpi.b|#$2e, (a5)+
00335A|bne.b|$3352
00335C|move.l|a5, -(a7)
00335E|jsr|$3afc.l
003364|addq.w|#$4, a7
003366|subq.w|#$1, d0
003368|move.b|d0, $5004.l
00336E|tst.b|(a5)
003370|beq.b|$3378
003372|cmpi.b|#$3a, (a5)+
003376|bne.b|$336e
003378|tst.b|(a5)
00337A|beq.b|$33ce
00337C|move.l|a5, -(a7)
00337E|jsr|$3afc.l
003384|addq.w|#$4, a7
003386|move.b|d0, $500a.l
00338C|tst.b|(a5)
00338E|beq.b|$3396
003390|cmpi.b|#$2e, (a5)+
003394|bne.b|$338c
003396|move.l|a5, -(a7)
003398|jsr|$3afc.l
00339E|addq.w|#$4, a7
0033A0|subq.w|#$1, d0
0033A2|move.b|d0, $5009.l
0033A8|tst.b|(a5)
0033AA|beq.b|$33b2
0033AC|cmpi.b|#$2e, (a5)+
0033B0|bne.b|$33a8
0033B2|move.l|a5, -(a7)
0033B4|jsr|$3afc.l
0033BA|addq.w|#$4, a7
0033BC|subq.w|#$1, d0
0033BE|move.b|d0, $5008.l
0033C4|tst.b|(a5)
0033C6|beq.b|$33ce
0033C8|cmpi.b|#$3a, (a5)+
0033CC|bne.b|$33c4
0033CE|tst.b|(a5)
0033D0|beq.b|$33ec
0033D2|move.l|a5, -(a7)
0033D4|jsr|$3afc.l
0033DA|addq.w|#$4, a7
0033DC|move.b|d0, $500c.l
0033E2|tst.b|(a5)
0033E4|beq.b|$33ec
0033E6|cmpi.b|#$3a, (a5)+
0033EA|bne.b|$33e2
0033EC|tst.b|(a5)
0033EE|beq.b|$3404
0033F0|move.l|a5, -(a7)
0033F2|jsr|$3afc.l
0033F8|addq.w|#$4, a7
0033FA|muls.w|#$3c, d0
0033FE|move.w|d0, $5070.l
003404|movem.l|-$4(a6), a5
00340A|unlk|a6
00340C|rts|
00340E|link.w|a6, #$0
003412|move.l|$8(a6), -(a7)
003416|jsr|$342c.l
00341C|addq.w|#$4, a7
00341E|move.l|d0, -(a7)
003420|jsr|$349e.l
003426|addq.w|#$4, a7
003428|unlk|a6
00342A|rts|
00342C|link.w|a6, #$fffc
003430|jsr|$323c.l
003436|movea.l|$8(a6), a0
00343A|move.l|(a0), d0
00343C|sub.l|$4fa6.l, d0
003442|move.l|d0, -$4(a6)
003446|pea.l|-$4(a6)
00344A|jsr|$366c.l
003450|addq.w|#$4, a7
003452|jsr|$3870.l
003458|tst.w|d0
00345A|beq.b|$348e
00345C|move.w|$5070.l, d1
003462|ext.l|d1
003464|movea.l|$8(a6), a0
003468|move.l|(a0), d0
00346A|sub.l|$4fa6.l, d0
003470|add.l|d1, d0
003472|move.l|d0, -$4(a6)
003476|pea.l|-$4(a6)
00347A|jsr|$366c.l
003480|addq.w|#$4, a7
003482|move.w|$5070.l, $5410.l
00348C|bra.b|$3494
00348E|clr.w|$5410.l
003494|move.l|#$5400, d0
00349A|unlk|a6
00349C|rts|
00349E|link.w|a6, #$fff4
0034A2|movem.l|d7/a4-a5, (a7)
0034A6|movea.l|#$500e, a5
0034AC|movea.l|$8(a6), a0
0034B0|move.w|$c(a0), d0
0034B4|move.w|d0, d7
0034B6|cmpi.w|#$7, d0
0034BA|bcs.b|$34be
0034BC|clr.w|d7
0034BE|move.w|d7, d0
0034C0|mulu.w|#$3, d0
0034C4|swap|d0
0034C6|clr.w|d0
0034C8|swap|d0
0034CA|addi.l|#$5028, d0
0034D0|movea.l|d0, a4
0034D2|move.b|(a4)+, (a5)+
0034D4|move.b|(a4)+, (a5)+
0034D6|move.b|(a4)+, (a5)+
0034D8|moveq|#$20, d0
0034DA|move.b|d0, (a5)+
0034DC|movea.l|$8(a6), a0
0034E0|move.w|$8(a0), d0
0034E4|move.w|d0, d7
0034E6|cmpi.w|#$c, d0
0034EA|bcs.b|$34ee
0034EC|clr.w|d7
0034EE|move.w|d7, d0
0034F0|mulu.w|#$3, d0
0034F4|swap|d0
0034F6|clr.w|d0
0034F8|swap|d0
0034FA|addi.l|#$503e, d0
003500|movea.l|d0, a4
003502|move.b|(a4)+, (a5)+
003504|move.b|(a4)+, (a5)+
003506|move.b|(a4)+, (a5)+
003508|moveq|#$20, d0
00350A|move.b|d0, (a5)+
00350C|movea.l|$8(a6), a0
003510|move.w|$6(a0), d0
003514|move.w|d0, d7
003516|cmpi.w|#$a, d0
00351A|bcs.b|$352e
00351C|move.w|d7, d0
00351E|andi.l|#$ffff, d0
003524|divu.w|#$a, d0
003528|addi.w|#$30, d0
00352C|bra.b|$3530
00352E|moveq|#$20, d0
003530|move.b|d0, (a5)+
003532|move.w|d7, d0
003534|andi.l|#$ffff, d0
00353A|divu.w|#$a, d0
00353E|swap|d0
003540|addi.w|#$30, d0
003544|move.b|d0, (a5)+
003546|moveq|#$20, d0
003548|move.b|d0, (a5)+
00354A|movea.l|$8(a6), a0
00354E|move.w|$4(a0), d0
003552|move.w|d0, d7
003554|andi.l|#$ffff, d0
00355A|divu.w|#$a, d0
00355E|addi.w|#$30, d0
003562|move.b|d0, (a5)+
003564|move.w|d7, d0
003566|andi.l|#$ffff, d0
00356C|divu.w|#$a, d0
003570|swap|d0
003572|addi.w|#$30, d0
003576|move.b|d0, (a5)+
003578|moveq|#$3a, d0
00357A|move.b|d0, (a5)+
00357C|movea.l|$8(a6), a0
003580|move.w|$2(a0), d0
003584|move.w|d0, d7
003586|andi.l|#$ffff, d0
00358C|divu.w|#$a, d0
003590|addi.w|#$30, d0
003594|move.b|d0, (a5)+
003596|move.w|d7, d0
003598|andi.l|#$ffff, d0
00359E|divu.w|#$a, d0
0035A2|swap|d0
0035A4|addi.w|#$30, d0
0035A8|move.b|d0, (a5)+
0035AA|moveq|#$3a, d0
0035AC|move.b|d0, (a5)+
0035AE|movea.l|$8(a6), a0
0035B2|move.w|(a0), d0
0035B4|move.w|d0, d7
0035B6|andi.l|#$ffff, d0
0035BC|divu.w|#$a, d0
0035C0|addi.w|#$30, d0
0035C4|move.b|d0, (a5)+
0035C6|move.w|d7, d0
0035C8|andi.l|#$ffff, d0
0035CE|divu.w|#$a, d0
0035D2|swap|d0
0035D4|addi.w|#$30, d0
0035D8|move.b|d0, (a5)+
0035DA|moveq|#$20, d0
0035DC|move.b|d0, (a5)+
0035DE|movea.l|$8(a6), a0
0035E2|move.w|$a(a0), d0
0035E6|addi.w|#$76c, d0
0035EA|move.w|d0, d7
0035EC|move.w|d7, d0
0035EE|andi.l|#$ffff, d0
0035F4|divu.w|#$3e8, d0
0035F8|addi.w|#$30, d0
0035FC|move.b|d0, (a5)+
0035FE|move.w|d7, d0
003600|andi.l|#$ffff, d0
003606|divu.w|#$3e8, d0
00360A|swap|d0
00360C|move.w|d0, d7
00360E|move.w|d7, d0
003610|andi.l|#$ffff, d0
003616|divu.w|#$64, d0
00361A|addi.w|#$30, d0
00361E|move.b|d0, (a5)+
003620|move.w|d7, d0
003622|andi.l|#$ffff, d0
003628|divu.w|#$64, d0
00362C|swap|d0
00362E|move.w|d0, d7
003630|move.w|d7, d0
003632|andi.l|#$ffff, d0
003638|divu.w|#$a, d0
00363C|addi.w|#$30, d0
003640|move.b|d0, (a5)+
003642|move.w|d7, d0
003644|andi.l|#$ffff, d0
00364A|divu.w|#$a, d0
00364E|swap|d0
003650|addi.w|#$30, d0
003654|move.b|d0, (a5)+
003656|moveq|#$a, d0
003658|move.b|d0, (a5)+
00365A|clr.b|(a5)+
00365C|move.l|#$500e, d0
003662|movem.l|-$c(a6), d7/a4-a5
003668|unlk|a6
00366A|rts|
00366C|link.w|a6, #$ffec
003670|movem.l|a5, (a7)
003674|movea.l|$8(a6), a0
003678|move.l|(a0), d0
00367A|move.l|d0, -$4(a6)
00367E|bge.b|$3684
003680|clr.l|-$4(a6)
003684|move.l|#$15180, -(a7)
00368A|move.l|-$4(a6), -(a7)
00368E|jsr|$3a0a.l
003694|addq.w|#$8, a7
003696|move.w|d0, -$6(a6)
00369A|move.l|#$15180, -(a7)
0036A0|move.l|-$4(a6), -(a7)
0036A4|jsr|$3a84.l
0036AA|addq.w|#$8, a7
0036AC|move.l|d0, -$a(a6)
0036B0|move.l|#$e10, -(a7)
0036B6|move.l|-$a(a6), -(a7)
0036BA|jsr|$3a0a.l
0036C0|addq.w|#$8, a7
0036C2|move.w|d0, $5404.l
0036C8|move.l|#$e10, -(a7)
0036CE|move.l|-$a(a6), -(a7)
0036D2|jsr|$3a84.l
0036D8|addq.w|#$8, a7
0036DA|move.l|d0, -$a(a6)
0036DE|moveq|#$3c, d0
0036E0|move.l|d0, -(a7)
0036E2|move.l|-$a(a6), -(a7)
0036E6|jsr|$3a0a.l
0036EC|addq.w|#$8, a7
0036EE|move.w|d0, $5402.l
0036F4|moveq|#$3c, d0
0036F6|move.l|d0, -(a7)
0036F8|move.l|-$a(a6), -(a7)
0036FC|jsr|$3a84.l
003702|addq.w|#$8, a7
003704|move.w|d0, $5400.l
00370A|move.w|-$6(a6), d0
00370E|addq.w|#$4, d0
003710|andi.l|#$ffff, d0
003716|divu.w|#$7, d0
00371A|swap|d0
00371C|move.w|d0, -$10(a6)
003720|move.w|#$7b2, -$c(a6)
003726|move.w|-$c(a6), -(a7)
00372A|jsr|$37e6.l
003730|addq.w|#$2, a7
003732|tst.w|d0
003734|beq.b|$373c
003736|move.w|#$16e, d0
00373A|bra.b|$3740
00373C|move.w|#$16d, d0
003740|move.w|d0, -$e(a6)
003744|move.w|-$6(a6), d0
003748|cmp.w|-$e(a6), d0
00374C|bcs.b|$375c
00374E|addq.w|#$1, -$c(a6)
003752|move.w|-$e(a6), d0
003756|sub.w|d0, -$6(a6)
00375A|bra.b|$3726
00375C|move.w|-$c(a6), d0
003760|subi.w|#$76c, d0
003764|move.w|d0, $540a.l
00376A|move.w|-$6(a6), $540e.l
003772|move.w|-$10(a6), $540c.l
00377A|move.w|-$c(a6), -(a7)
00377E|jsr|$37e6.l
003784|addq.w|#$2, a7
003786|tst.w|d0
003788|beq.b|$378e
00378A|moveq|#$1d, d0
00378C|bra.b|$3790
00378E|moveq|#$1c, d0
003790|move.b|d0, $5065.l
003796|movea.l|#$5064, a5
00379C|cmpa.l|#$5070, a5
0037A2|bcc.b|$37bc
0037A4|move.b|(a5), d1
0037A6|ext.w|d1
0037A8|move.w|-$6(a6), d0
0037AC|cmp.w|d1, d0
0037AE|bcs.b|$37bc
0037B0|move.b|(a5), d0
0037B2|ext.w|d0
0037B4|sub.w|d0, -$6(a6)
0037B8|addq.l|#$1, a5
0037BA|bra.b|$379c
0037BC|move.l|a5, d0
0037BE|subi.l|#$5064, d0
0037C4|move.w|d0, $5408.l
0037CA|move.w|-$6(a6), d0
0037CE|addq.w|#$1, d0
0037D0|move.w|d0, $5406.l
0037D6|move.l|#$5400, d0
0037DC|movem.l|-$14(a6), a5
0037E2|unlk|a6
0037E4|rts|
0037E6|link.w|a6, #$fffc
0037EA|movem.l|d7, (a7)
0037EE|move.w|$8(a6), d7
0037F2|move.w|d7, d0
0037F4|ext.l|d0
0037F6|divs.w|#$fa0, d0
0037FA|swap|d0
0037FC|tst.w|d0
0037FE|beq.b|$382e
003800|move.w|d7, d0
003802|ext.l|d0
003804|divs.w|#$190, d0
003808|swap|d0
00380A|tst.w|d0
00380C|beq.b|$382a
00380E|move.w|d7, d0
003810|ext.l|d0
003812|divs.w|#$64, d0
003816|swap|d0
003818|tst.w|d0
00381A|beq.b|$382e
00381C|move.w|d7, d0
00381E|ext.l|d0
003820|divs.w|#$4, d0
003824|swap|d0
003826|tst.w|d0
003828|bne.b|$382e
00382A|moveq|#$1, d0
00382C|bra.b|$3830
00382E|clr.w|d0
003830|movem.l|-$4(a6), d7
003836|unlk|a6
003838|rts|
00383A|link.w|a6, #$0
00383E|cmpi.w|#$1, $8(a6)
003844|bne.b|$385e
003846|move.w|$a(a6), -(a7)
00384A|jsr|$37e6.l
003850|addq.w|#$2, a7
003852|tst.w|d0
003854|beq.b|$385a
003856|moveq|#$1d, d0
003858|bra.b|$386c
00385A|moveq|#$1c, d0
00385C|bra.b|$386c
00385E|movea.w|$8(a6), a0
003862|adda.l|#$5064, a0
003868|move.b|(a0), d0
00386A|ext.w|d0
00386C|unlk|a6
00386E|rts|
003870|link.w|a6, #$fffc
003874|movem.l|d7, (a7)
003878|tst.b|$4fca.l
00387E|beq.w|$3938
003882|move.b|$5004.l, d1
003888|ext.w|d1
00388A|move.w|$5408.l, d0
003890|cmp.w|d1, d0
003892|blt.w|$3938
003896|move.b|$5004.l, d1
00389C|ext.w|d1
00389E|move.w|$5408.l, d0
0038A4|cmp.w|d1, d0
0038A6|bne.b|$38e0
0038A8|move.l|#$5004, -(a7)
0038AE|jsr|$3944.l
0038B4|addq.w|#$4, a7
0038B6|move.w|d0, d7
0038B8|cmp.w|$5406.l, d7
0038BE|beq.b|$38cc
0038C0|cmp.w|$5406.l, d7
0038C6|bge.b|$3938
0038C8|moveq|#$1, d0
0038CA|bra.b|$393a
0038CC|move.b|$500c.l, d1
0038D2|ext.w|d1
0038D4|move.w|$5404.l, d0
0038DA|cmp.w|d1, d0
0038DC|blt.b|$3938
0038DE|bra.b|$38c8
0038E0|move.b|$5008.l, d1
0038E6|ext.w|d1
0038E8|move.w|$5408.l, d0
0038EE|cmp.w|d1, d0
0038F0|blt.b|$38c8
0038F2|move.b|$5008.l, d1
0038F8|ext.w|d1
0038FA|move.w|$5408.l, d0
003900|cmp.w|d1, d0
003902|bne.b|$3938
003904|move.l|#$5008, -(a7)
00390A|jsr|$3944.l
003910|addq.w|#$4, a7
003912|move.w|d0, d7
003914|cmp.w|$5406.l, d7
00391A|beq.b|$3926
00391C|cmp.w|$5406.l, d7
003922|ble.b|$3938
003924|bra.b|$38c8
003926|move.b|$500c.l, d0
00392C|ext.w|d0
00392E|subq.w|#$1, d0
003930|cmp.w|$5404.l, d0
003936|bgt.b|$38c8
003938|clr.w|d0
00393A|movem.l|-$4(a6), d7
003940|unlk|a6
003942|rts|
003944|link.w|a6, #$fff4
003948|movem.l|d6-d7/a5, (a7)
00394C|movea.l|$8(a6), a5
003950|move.b|$2(a5), d0
003954|ext.w|d0
003956|move.w|d0, d6
003958|bne.b|$3962
00395A|move.b|$1(a5), d0
00395E|ext.w|d0
003960|bra.b|$39ae
003962|move.b|$1(a5), d1
003966|ext.w|d1
003968|move.w|$5406.l, d0
00396E|sub.w|$540c.l, d0
003974|add.w|d1, d0
003976|move.w|d0, d7
003978|tst.w|d6
00397A|ble.b|$398c
00397C|tst.w|d7
00397E|ble.b|$3984
003980|subq.w|#$7, d7
003982|bra.b|$397c
003984|addq.w|#$7, d7
003986|subq.w|#$1, d6
003988|bgt.b|$3984
00398A|bra.b|$39ac
00398C|movea.w|$5408.l, a0
003992|adda.l|#$5064, a0
003998|move.b|(a0), d1
00399A|ext.w|d1
00399C|move.w|d7, d0
00399E|cmp.w|d1, d0
0039A0|bge.b|$39a6
0039A2|addq.w|#$7, d7
0039A4|bra.b|$398c
0039A6|subq.w|#$7, d7
0039A8|addq.w|#$1, d6
0039AA|blt.b|$39a6
0039AC|move.w|d7, d0
0039AE|movem.l|-$c(a6), d6-d7/a5
0039B4|unlk|a6
0039B6|rts|
0039B8|link.w|a6, #$fff4
0039BC|movem.l|a3-a5, (a7)
0039C0|movea.l|$3d48.l, a3
0039C6|move.l|a3, d0
0039C8|beq.b|$39f8
0039CA|movea.l|(a3)+, a5
0039CC|move.l|a5, d0
0039CE|beq.b|$39f8
0039D0|movea.l|$8(a6), a4
0039D4|move.b|(a5)+, d1
0039D6|ext.w|d1
0039D8|move.b|(a4), d0
0039DA|ext.w|d0
0039DC|cmp.w|d1, d0
0039DE|bne.b|$39e8
0039E0|tst.b|(a4)
0039E2|beq.b|$39e8
0039E4|addq.l|#$1, a4
0039E6|bra.b|$39d4
0039E8|tst.b|(a4)
0039EA|bne.b|$39ca
0039EC|cmpi.b|#$3d, -$1(a5)
0039F2|bne.b|$39ca
0039F4|move.l|a5, d0
0039F6|bra.b|$39fa
0039F8|clr.l|d0
0039FA|movem.l|-$c(a6), a3-a5
003A00|unlk|a6
003A02|rts|
003A04|movea.l|$8(a7), a1
003A08|bra.b|$3a0e
003A0A|lea.l|$8(a7), a1
003A0E|movem.l|d2-d3, -(a7)
003A12|move.l|$c(a7), d1
003A16|bpl.b|$3a1a
003A18|neg.l|d1
003A1A|move.l|(a1), d2
003A1C|bpl.b|$3a20
003A1E|neg.l|d2
003A20|lea.l|$3a2a(pc), a0
003A24|jmp|$3ab4.l
003A2A|tst.b|$c(a7)
003A2E|bpl.b|$3a3c
003A30|tst.l|d1
003A32|beq.b|$3a36
003A34|addq.l|#$1, d0
003A36|tst.b|(a1)
003A38|bmi.b|$3a42
003A3A|bra.b|$3a40
003A3C|tst.b|(a1)
003A3E|bpl.b|$3a42
003A40|neg.l|d0
003A42|movem.l|(a7)+, d2-d3
003A46|rts|
003A48|movea.l|$8(a7), a0
003A4C|move.l|(a0), d1
003A4E|bra.b|$3a54
003A50|move.l|$8(a7), d1
003A54|movem.l|d2-d4, -(a7)
003A58|move.l|d1, d4
003A5A|bpl.b|$3a5e
003A5C|neg.l|d1
003A5E|move.l|$10(a7), d2
003A62|bpl.b|$3a68
003A64|neg.l|d2
003A66|not.l|d4
003A68|lea.l|$3a72(pc), a0
003A6C|jmp|$3ade.l
003A72|tst.l|d4
003A74|bpl.b|$3a78
003A76|neg.l|d0
003A78|movem.l|(a7)+, d2-d4
003A7C|rts|
003A7E|movea.l|$8(a7), a1
003A82|bra.b|$3a88
003A84|lea.l|$8(a7), a1
003A88|movem.l|d2-d3, -(a7)
003A8C|move.l|(a1), d2
003A8E|bpl.b|$3a92
003A90|neg.l|d2
003A92|move.l|$c(a7), d1
003A96|lea.l|$3aa0(pc), a0
003A9A|jmp|$3ab4.l
003AA0|move.l|d1, d0
003AA2|beq.b|$3aae
003AA4|tst.b|$c(a7)
003AA8|bpl.b|$3aae
003AAA|sub.l|d0, d2
003AAC|move.l|d2, d0
003AAE|movem.l|(a7)+, d2-d3
003AB2|rts|
003AB4|moveq|#$ff, d0
003AB6|tst.l|d2
003AB8|bne.b|$3ac0
003ABA|moveq|#$0, d0
003ABC|jmp|(a0)
003ABE|lsr.l|#$1, d0
003AC0|lsl.l|#$1, d2
003AC2|bcc.b|$3abe
003AC4|roxr.l|#$1, d2
003AC6|cmp.l|d2, d1
003AC8|bcs.b|$3ad2
003ACA|sub.l|d2, d1
003ACC|lsl.l|#$1, d0
003ACE|bcc.b|$3ac4
003AD0|bra.b|$3ada
003AD2|ori.b|#$10, ccr
003AD6|roxl.l|#$1, d0
003AD8|bcc.b|$3ac4
003ADA|not.l|d0
003ADC|jmp|(a0)
003ADE|move.w|d1, d0
003AE0|mulu.w|d2, d0
003AE2|move.l|d1, d3
003AE4|swap|d3
003AE6|mulu.w|d2, d3
003AE8|swap|d3
003AEA|clr.w|d3
003AEC|add.l|d3, d0
003AEE|move.l|d2, d3
003AF0|swap|d3
003AF2|mulu.w|d1, d3
003AF4|swap|d3
003AF6|clr.w|d3
003AF8|add.l|d3, d0
003AFA|jmp|(a0)
003AFC|link.w|a6, #$fff0
003B00|movem.l|d5-d7/a5, (a7)
003B04|movea.l|$8(a6), a5
003B08|clr.w|d5
003B0A|clr.w|d7
003B0C|move.b|(a5), d0
003B0E|ext.w|d0
003B10|move.w|d0, d6
003B12|cmpi.w|#$20, d0
003B16|beq.b|$3b1e
003B18|cmpi.w|#$9, d6
003B1C|bne.b|$3b22
003B1E|addq.l|#$1, a5
003B20|bra.b|$3b0c
003B22|cmpi.w|#$2d, d6
003B26|bne.b|$3b2c
003B28|moveq|#$1, d5
003B2A|bra.b|$3b32
003B2C|cmpi.w|#$2b, d6
003B30|bne.b|$3b34
003B32|addq.l|#$1, a5
003B34|move.b|(a5)+, d0
003B36|ext.w|d0
003B38|move.w|d0, d6
003B3A|cmpi.w|#$30, d0
003B3E|blt.b|$3b58
003B40|cmpi.w|#$39, d6
003B44|bgt.b|$3b58
003B46|move.w|d6, d1
003B48|subi.w|#$30, d1
003B4C|move.w|d7, d0
003B4E|muls.w|#$a, d0
003B52|sub.w|d1, d0
003B54|move.w|d0, d7
003B56|bra.b|$3b34
003B58|tst.w|d5
003B5A|bne.b|$3b62
003B5C|move.w|d7, d0
003B5E|neg.w|d0
003B60|move.w|d0, d7
003B62|move.w|d7, d0
003B64|movem.l|-$10(a6), d5-d7/a5
003B6A|unlk|a6
003B6C|rts|