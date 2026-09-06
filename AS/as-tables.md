# AS's static tables — MWC 1.0.4 `AS.PRG` (68000 assembler)

Every table below was located by **reading the code that indexes it**. For each
one: the index/dispatch site, how the entry count was established, the entry
size, and the index expression. Confidence is per claim:

    [V] read instruction by instruction
    [S] layout/control flow verified, meaning derived from read code
    [I] identified, not read — inference

Segment layout (from the GEMDOS header, `AS.PRG` offset 2/6/10):

| Segment | Range | Size |
|---|---|---|
| TEXT | 0x000000–0x006274 | 25,204 |
| DATA | 0x006274–0x00992C | 14,008 |
| BSS  | 0x00992C–0x009E7C | 1,360 |

File offset = 28 + address. There is no symbol table (`symsize` = 0); the file
is 40,702 bytes, so 1,462 bytes of GEMDOS relocation follow the image.

Build stamp, DATA 0x00643E **[V]** (a Coherent `#:-);-)8-)…#(-8(-;(-:` SCCS-style
wrapper around the path and date):

    /usr/src/c/m68000/st/as/as   1986/6/13   4/19

The program name `"as"` is at 0x00647C and the default output name `"l.out"`
at 0x00650C.

---

## 1. `symtab[]` — the predefined symbol table, DATA **0x0066CA**

**This is the single most important structure in the binary.** AS has no
separate opcode table: mnemonics, directives, registers and the location
counter are all *pre-initialised entries of the ordinary symbol table*, linked
into the same 64-bucket hash chain that user labels go into, by `initsym()`.

* **Entry size** 36 (0x24) bytes. **Entries** 341. **Range** 0x0066CA–0x0096BD.
* **How the count was established** **[V]**: `initsym()` at 0x003C9C walks
  `for (s = (struct sym *)0x66CA; ; s += 36)` and stops on
  `if (s->s_flags & 0x08) break` (0x003D10–0x003D1A). The only entry in DATA
  with `s_flags & 0x08` is `unlk`, whose record starts at 0x00969A.
  (0x00969A − 0x0066CA)/36 + 1 = 340 + 1 = **341**.
* **Independent check**: 0x0066CA + 341×36 = 0x0096BE, which is exactly where
  the string `"%04d %c"` begins. The table tiles DATA with no slack, and it
  begins one byte after the last byte of `eatab` (§2). **[V]**
* This is *not* a bound-check count and *not* a scan for plausible data — it is
  the terminator the initialiser actually tests.

### Entry layout **[V]**

Derived from `lookup()` (0x000938), which allocates and fills a fresh one, and
from `main()` at 0x002396–0x0023BC, which writes the fields of the `"."` entry
at their absolute addresses 0x0066DE / 0x0066E0 / 0x0066E2 / 0x0066EA — i.e.
+0x14 / +0x16 / +0x18 / +0x20 of a record based at 0x0066CA.

| Off | Size | Field | Meaning |
|---|---|---|---|
| +0x00 | 4 | `s_next` | hash-chain link, filled at run time (0 in DATA) |
| +0x04 | 16 | `s_name` | NUL-padded to 16; never NUL-terminated if 16 long |
| +0x14 | 1 | `s_type` | 0 = undefined; 1 = label; 2 = section name; 4..0x53 = directive/opcode class |
| +0x15 | 1 | `s_flags` | 0x01 global, 0x02 defined by `=`, 0x04 redefined, 0x08 **last table entry**, 0x10 heap-allocated |
| +0x16 | 2 | `s_seg` | expression segment of the value: 0 abs, 1, 2 external, 3 relocatable, 4 register, 5 |
| +0x18 | 4 | `s_value` | value; for an opcode, the **base instruction word** in its low half |
| +0x1C | 2 | `s_index` | index in the emitted object symbol table (written by `symout()`) |
| +0x1E | 2 | `s_hash` | sum of the 16 name bytes, kept full-width for a cheap pre-compare |
| +0x20 | 4 | `s_area` | for a relocatable symbol, the `struct area *` it lives in |

Opcode entries read `s_value`'s **low word only**, at absolute +0x1A: the
encoder does `move.w 0x1A(a0), d7` at 0x000E14. Words ≥ 0x8000 therefore appear
in DATA as sign-extended negative longs (`add` = 0xFFFFD040), which is a
storage artefact, not a second field.

### Type codes and their handlers

`statement()` (0x0025B4) dispatches at 0x0028BC on `s_type − 2`, bounded by
`cmpi.w #$b` — a 12-entry table at **DATA 0x00637E** covering types 2..13.
Anything outside falls through to 0x002AB0, which calls the instruction encoder
`opcode()` at 0x000E08; that re-dispatches on `s_type − 0x33`, bounded by
`cmpi.w #$20`, through a 33-entry table at **DATA 0x0062C8** covering
types 0x33..0x53. **[V]** for both bounds and both table addresses.

| Type | Meaning | Entries | Handler |
|---|---|---|---|
| 0x01 | `.` (location counter) / user label | 1 static | — |
| 0x02 | section name (created by `newarea()`) | 0 static | 0x002AA0 `setarea(sym->s_value)` |
| 0x04 | `.byte` | 1 | 0x0028D8 |
| 0x05 | `.word` | 1 | 0x0028D8 |
| 0x07 | `.ascii` | 1 | 0x002936 |
| 0x08 | `.comm` | 1 | 0x002A38 |
| 0x0A | `.globl` | 1 | 0x0029F4 |
| 0x0B | `.page` | 1 | 0x0029E2 |
| 0x0C | `.title` | 1 | 0x0029A2 |
| 0x0D | `.blkb/.blkw/.blkl` | 3 | 0x002964 (value = element size 1/2/4) |
| 0x32 | register | 55 | consumed by `getreg()`/`getea()`, never dispatched |
| 0x33..0x50 | instruction groups | 273 | 0x0062C8 table |
| 0x51 | `.even` | 1 | 0x000E42 |
| 0x52 | `.odd` | 1 | 0x000E6E |
| 0x53 | `.long` | 1 | 0x000E8C |

Types 3, 6 and 9 have table slots (0x002AB0, 0x002AB0, 0x002AB0 — all the
"give it to the encoder" arm) but no producer anywhere; they are unreachable.
**[V]** that nothing writes them.

### Contents, in table order **[V]**

Values shown are `s_value` (opcode entries: the base instruction word).

**type 0x01** (1) — `.` `s_seg`=3, value 0.

**type 0x32 — registers** (55), 0x0066EE–0x006EA9.
`usp`=-3, `ccr`=-2, `sr`=-1, `d0`..`d7`=0..7 (with `.w` aliases),
`a0`..`a7`=8..15 (with `.w` aliases), `sp`/`sp.w`=15, `pc`=16, then the
**index-register long forms**, whose value is a ready-made 68000 index
extension word: `d0.l`=0x0800, `d1.l`=0x1800 … `d7.l`=0x7800,
`a0.l`=0x8800 … `a7.l`/`sp.l`=0xF800. `getreg(4)` (0x001CEC) passes any value
≥ 0x10 straight through and shifts anything smaller left by 12 — so `d3` and
`d3.w` become 0x3000 (word index) and `d3.l` is already 0x3800 (long index).
**[V]**

**directives** — `.byte`=0 (0x04), `.word`=0 (0x05), `.long`=0 (0x53),
`.ascii`=0 (0x07), `.blkb`=1/`.blkw`=2/`.blkl`=4 (0x0D), `.page`=0 (0x0B),
`.title`=0 (0x0C), `.globl`=0 (0x0A), `.even`=0 (0x51), `.odd`=0 (0x52),
`.comm`=0 (0x08).

**type 0x33 — abcd/sbcd/addx/subx** (10): `abcd`=C100, `sbcd`=8100,
`addx.b`=D100, `subx.b`=9100, `addx`/`addx.w`=D140, `subx`/`subx.w`=9140,
`addx.l`=D180, `subx.l`=9180.

**type 0x34 — add/sub** (8): `add.b`=D000, `sub.b`=9000, `add`/`add.w`=D040,
`sub`/`sub.w`=9040, `add.l`=D080, `sub.l`=9080.

**type 0x35 — adda/cmpa/movea/suba** (12): `adda`/`adda.w`=D0C0,
`cmpa`/`cmpa.w`=B0C0, `movea`/`movea.w`=3040, `suba`/`suba.w`=90C0,
`adda.l`=D1C0, `cmpa.l`=B1C0, `movea.l`=2040, `suba.l`=91C0.

**type 0x36 — addi/cmpi/subi** (12): `addi.b`=0600, `cmpi.b`=0C00,
`subi.b`=0400, `addi`/`addi.w`=0640, `cmpi`/`cmpi.w`=0C40,
`subi`/`subi.w`=0440, `addi.l`=0680, `cmpi.l`=0C80, `subi.l`=0480.

**type 0x37 — addq/subq** (8): `addq.b`=5000, `subq.b`=5100,
`addq`/`addq.w`=5040, `subq`/`subq.w`=5140, `addq.l`=5080, `subq.l`=5180.

**type 0x38 — and/or** (8): `and.b`=C000, `or.b`=8000, `and`/`and.w`=C040,
`or`/`or.w`=8040, `and.l`=C080, `or.l`=8080.

**type 0x39 — andi/eori/ori** (12): `andi.b`=0200, `eori.b`=0A00, `ori.b`=0000,
`andi`/`andi.w`=0240, `eori`/`eori.w`=0A40, `ori`/`ori.w`=0040,
`andi.l`=0280, `eori.l`=0A80, `ori.l`=0080.

**type 0x3A — shifts** (32): byte forms `asl.b`=E100, `asr.b`=E000,
`lsl.b`=E108, `lsr.b`=E008, `rol.b`=E118, `ror.b`=E018, `roxl.b`=E110,
`roxr.b`=E010; word forms +0x40, long forms +0x80. Bit 0x100 is the direction
(left/right); bits 0x18 select as/ls/rox/ro. The i/r bit 0x20 is **not** in the
template — the encoder ORs it in at 0x0012C2 when the count operand is a data
register. **[V]**

**type 0x3B — Bcc word/long** (36): `bcc`=6400, `bcs`=6500, `beq`=6700,
`bge`=6C00, `bgt`=6E00, `bhi`=6200, `bhs`=6400, `ble`=6F00, `blo`=6500,
`bls`=6300, `blt`=6D00, `bmi`=6B00, `bne`=6600, `bpl`=6A00, `bra`=6000,
`bsr`=6100, `bvc`=6800, `bvs`=6900 — each with a `.w` alias of the same word.

**type 0x3C — Bcc.s** (18): the same 18 words with the `.s` suffix.

**type 0x3D — bit ops** (4): `bchg`=0140, `bclr`=0180, `bset`=01C0, `btst`=0100.

**type 0x3E — chk/div/mul** (10): `chk`/`chk.w`=4180, `divs`/`divs.w`=81C0,
`divu`/`divu.w`=80C0, `muls`/`muls.w`=C1C0, `mulu`/`mulu.w`=C0C0.

**type 0x3F — single-EA + Scc** (39): `clr.b`=4200, `neg.b`=4400,
`negx.b`=4000, `not.b`=4600, `tst.b`=4A00, `clr`/`clr.w`=4240, `nbcd`=4800,
`neg`/`neg.w`=4440, `negx`/`negx.w`=4040, `not`/`not.w`=4640, `tst`=4A40,
`clr.l`=4280, `neg.l`=4480, `negx.l`=4080, `not.l`=4680, `tst.l`=4A80,
`scc`=54C0, `scs`=55C0, `seq`=57C0, `sf`=51C0, `sge`=5CC0, `sgt`=5EC0,
`shi`=52C0, `shs`=54C0, `sle`=5FC0, `slo`=55C0, `sls`=53C0, `slt`=5DC0,
`smi`=5BC0, `sne`=56C0, `spl`=5AC0, `st`=50C0, `svc`=58C0, `svs`=59C0,
`tas`=4AC0. Note there is **no `tst.w`** — only `tst`.

**type 0x40 — cmp** (4): `cmp.b`=B000, `cmp`/`cmp.w`=B040, `cmp.l`=B080.

**type 0x41 — cmpm** (4): `cmpm.b`=B108, `cmpm`/`cmpm.w`=B148, `cmpm.l`=B188.

**type 0x42 — DBcc** (19): `dbcc`=54C8, `dbcs`=55C8, `dbeq`=57C8, `dbf`=51C8,
`dbge`=5CC8, `dbgt`=5EC8, `dbhi`=52C8, `dbhs`=54C8, `dble`=5FC8, `dblo`=55C8,
`dbls`=53C8, `dblt`=5DC8, `dbmi`=5BC8, `dbne`=56C8, `dbpl`=5AC8, `dbra`=51C8,
`dbt`=50C8, `dbvc`=58C8, `dbvs`=59C8.

**type 0x43 — eor** (4): `eor.b`=B100, `eor`/`eor.w`=B140, `eor.l`=B180.

**type 0x44** `exg`=C100. **0x45** `ext`/`ext.w`=4880, `ext.l`=48C0,
`swap`=4840. **0x46** `jmp`=4EC0, `jsr`=4E80, `pea`=4840. **0x47** `lea`=41C0.
**0x48** `link`=4E50. **0x49** `move.b`=1000, `move`/`move.w`=3000,
`move.l`=2000. **0x4A** `movem`/`movem.w`=4880, `movem.l`=48C0.
**0x4B** `movep`/`movep.w`=0108, `movep.l`=0148. **0x4C** `moveq`/`moveq.l`=7000.
**0x4D** (no operand) `nop`=4E71, `illegal`=4AFC, `reset`=4E70, `rte`=4E73,
`rtr`=4E77, `rts`=4E75, `trapv`=4E76. **0x4E** `stop`=4E72. **0x4F** `trap`=4E40.
**0x50** `unlk`=4E58 (and `s_flags` = 0x08, the table terminator).

---

## 2. `eatab[]` — addressing-mode categories, DATA **0x00668A**

* **Entry size** 1 byte. **Entries** 64. **Range** 0x00668A–0x0066C9.
* **Index** the 6-bit effective-address code `mode<<3 | reg` produced by
  `getea()`. Read at 30 sites in the encoder, always as
  `movea.w d6,a0 / adda.l #$668a,a0 / move.b (a0),d0 / andi.w #bit,d0`. **[V]**
* **Count** 64 from the fact that the table abuts the string `"…I/O error.\n\0"`
  ending at 0x006689 below, and the symbol table starting at 0x0066CA above,
  with exactly 64 bytes between. **[V]**

Contents, byte-for-byte:

    B1×8  22×8  F0×8  B4×8  B8×8  F0×8  F0×8  F0 F0 50 50 10 00 00 00

| ea | mode | value |
|---|---|---|
| 0x00–0x07 | `Dn` | 0xB1 |
| 0x08–0x0F | `An` | 0x22 |
| 0x10–0x17 | `(An)` | 0xF0 |
| 0x18–0x1F | `(An)+` | 0xB4 |
| 0x20–0x27 | `-(An)` | 0xB8 |
| 0x28–0x2F | `d16(An)` | 0xF0 |
| 0x30–0x37 | `d8(An,Xn)` | 0xF0 |
| 0x38–0x39 | `abs.w`, `abs.l` | 0xF0 |
| 0x3A–0x3B | `d16(PC)`, `d8(PC,Xn)` | 0x50 |
| 0x3C | `#imm` | 0x10 |
| 0x3D–0x3F | invalid | 0x00 |

Bit meanings **[S]**, from the masks the encoder actually tests: 0x01 data
register, 0x02 address register, 0x04 postincrement, 0x08 predecrement,
0x10 data, 0x20 alterable, 0x40 control, 0x80 data-alterable.

> ### This table is **byte-identical to cc2's `eatab`** (CC2 DATA 0x00753E).
> Verified by direct comparison of the 64 bytes. Same source file, shared
> between the assembler and the compiler's back end. **[V]**

---

## 3. `ctype[]` — character classes, DATA **0x00648C**

* **Entry size** 1 byte (signed). **Entries** 128. **Range** 0x00648C–0x00650B.
* **Index** the raw character, `movea.w d7,a0 / adda.l #$648c,a0`. The index is
  sign-extended from a `move.b`, so only 7-bit input is safe. **[V]**
* **Count** 128 from the tiling: `char *ofile` sits at 0x006488 immediately
  below, `"l.out"` at 0x00650C immediately above. **[V]**

| Value | Characters | Used by |
|---|---|---|
| 0 | `0`–`9` | `statement()` 0x0025F2 (local label), `term()` 0x00042A (number) |
| 1 | `*` `+` `-` `^` `\|` | `expr()` 0x000136 — "this is a binary operator" |
| 2 | all other punctuation | falls through everywhere |
| 3 | control characters | — |
| 4 | space, tab, formfeed | — |
| 0xFF (−1) | `A`–`Z` `a`–`z` `_` `.` | identifier start; `getname()` continues while `ctype[c] <= 0`, i.e. letters, `_`, `.` **and digits** |

---

## 4. Option table, DATA **0x006360**

* **Entry size** 6 bytes: `{ short key; long handler; }`. **Entries** 5.
* **Dispatch** `main()` 0x00223A: `movea.l #$6360,a0 / move.w #4,d1 /
  cmp.w (a0)+,d0 / dbeq d1,(addq.w #4,a0) / movea.l (a0),a0 / jmp (a0)`.
  Five comparisons; on exhaustion `a0` sits at the fifth entry's handler, so
  **slot 4 is both a case and the default**. The compiler made this safe by
  duplicating slot 0's key into slot 4, which can therefore never match.
  Same idiom as the escape table (§5). **[V]**

| key | handler | effect |
|---|---|---|
| `'g'` 0x67 | 0x002254 | `gflag++` (BSS 0x009946) |
| `'l'` 0x6C | 0x00225C | `lflag++` (BSS 0x009942) |
| `'o'` 0x6F | 0x002264 | next argv becomes `ofile` (DATA 0x006480) |
| `'x'` 0x78 | 0x00229C | `xflag++` (BSS 0x009944) |
| `'g'` (dup) | 0x0022A4 | `usage()` — the default arm |

`Usage: as [-glx] [-o file] file [file ...]`

What the flags actually do, all **[V]**:

* **`-g`** — two effects. `term()` calls `lookup(name, gflag)` (0x00056E), so
  with `-g` a reference to an unknown name *creates* the symbol instead of
  diagnosing it; and `main()` calls `markglobals()` (0x003D2C) at the start of
  pass 1, which sets `s_flags |= 1` on every symbol still `s_type == 0`. Net
  effect: **undefined names silently become external references.**
* **`-x`** — `symout()` 0x0038CC: a symbol that is *not* global and whose name
  begins with `'L'` is not written to the object symbol table. **Strips the
  compiler's local labels.**
* **`-l`** — produces a listing (`listline()` 0x000BBA) and diverts per-error
  reporting into the listing's error-letter column instead of stdout
  (`error()` 0x003B2C); it is also what enables the final
  `"%d error(s) detected."` summary (0x002540).

The driver's `as -gx -o <out> <in>` therefore means: resolve unknown names as
externals, and do not export `Lnnn` labels.

---

## 5. Escape-character table, DATA **0x006274**

* **Entry size** 6 bytes `{ short key; long handler; }`. **Entries** 14.
* **Dispatch** `escchar()` 0x000B08, `move.w #$d,d1` → 14 comparisons; same
  duplicate-first-key-as-default trick (slot 13 repeats `'0'`). **[V]**
* Range 0x006274–0x0062C7, abutting the type-dispatch table at 0x0062C8. **[V]**

`0`–`7` → octal escape (up to 3 digits, 0x000B36); `b`→8, `f`→12, `n`→10,
`r`→13, `t`→9; default → the character itself.

---

## 6. Directive dispatch, DATA **0x00637E**

* 12 longs, 0x00637E–0x0063AD. **Index** `sym->s_type − 2`, bound
  `cmpi.w #$b` at 0x0028BE (`bhi` → the encoder). **[V]**

| type | handler | | type | handler |
|---|---|---|---|---|
| 2 | 0x002AA0 | | 8 | 0x002A38 |
| 3 | 0x002AB0 | | 9 | 0x002AB0 |
| 4 | 0x0028D8 | | 10 | 0x0029F4 |
| 5 | 0x0028D8 | | 11 | 0x0029E2 |
| 6 | 0x002AB0 | | 12 | 0x0029A2 |
| 7 | 0x002936 | | 13 | 0x002964 |

---

## 7. Instruction-group dispatch, DATA **0x0062C8**

* 33 longs, 0x0062C8–0x00634B. **Index** `sym->s_type − 0x33`, bound
  `cmpi.w #$20` at 0x000E28 (`bhi` → 0x001AA0, error `'o'`). **[V]**
* The table tiles DATA exactly between the escape table (ends 0x0062C7) and the
  `getreg()` table (starts 0x00634C). **[V]**

| type | handler | group |
|---|---|---|
| 0x33 | 0x000EE4 | abcd/sbcd/addx/subx (`Dy,Dx` or `-(Ay),-(Ax)`) |
| 0x34 | 0x000F82 | add/sub |
| 0x35 | 0x001046 | adda/cmpa/movea/suba |
| 0x36 | 0x0010DA | addi/cmpi/subi |
| 0x37 | 0x001138 | addq/subq |
| 0x38 | 0x0011D4 | and/or |
| 0x39 | 0x00122E | andi/eori/ori (incl. `#x,ccr`, ea 0x3F) |
| 0x3A | 0x00127E | shifts |
| 0x3B | 0x001342 | Bcc / Bcc.w |
| 0x3C | 0x001342 | Bcc.s (same code, distinguished by `s_type`) |
| 0x3D | 0x0013FA | bchg/bclr/bset/btst |
| 0x3E | 0x001476 | chk/divs/divu/muls/mulu |
| 0x3F | 0x0014D4 | clr/neg/negx/not/tst/nbcd/Scc/tas |
| 0x40 | 0x001500 | cmp |
| 0x41 | 0x001554 | cmpm |
| 0x42 | 0x0015BA | DBcc |
| 0x43 | 0x001618 | eor |
| 0x44 | 0x001662 | exg |
| 0x45 | 0x0016EC | ext/swap |
| 0x46 | 0x0016FC | jmp/jsr/pea |
| 0x47 | 0x00171E | lea |
| 0x48 | 0x001752 | link |
| 0x49 | 0x001796 | move (incl. `move to/from sr,ccr,usp`) |
| 0x4A | 0x001890 | movem |
| 0x4B | 0x001970 | movep |
| 0x4C | 0x0019DE | moveq |
| 0x4D | 0x000F76 | no-operand |
| 0x4E | 0x001A38 | stop |
| 0x4F | 0x001A58 | trap |
| 0x50 | 0x001A8A | unlk |
| 0x51 | 0x000E42 | `.even` |
| 0x52 | 0x000E6E | `.odd` |
| 0x53 | 0x000E8C | `.long` |

---

## 8. `getreg()` kind dispatch, DATA **0x00634C**

* 5 longs, 0x00634C–0x00635F. **Index** the `kind` argument, bound
  `cmpi.w #$4` at 0x001CB6; out of range prints
  `"Internal error, reg=%o in reg"`. **[V]**

| kind | handler | accepts |
|---|---|---|
| 0 | 0x001CCC | `Dn` (0..7) |
| 1 | 0x001CD4 | `An` (8..15) |
| 2 | 0x001CDA | any register (0..15) |
| 3 | 0x001CE0 | `An` or `pc` (8..16) |
| 4 | 0x001CEC | index register: reject `pc`; values < 0x10 are shifted left 12, values ≥ 0x10 pass through as a ready-made extension word |

---

## 9. `printf` conversion table, DATA **0x0063B6** — libc

* 15 entries × 6 bytes, 0x0063B6–0x00640F, all handlers in 0x0042xx–0x0043xx.
  Keys `D O U X c d e f g o r s u x` plus the duplicated-first default.
  Belongs to `_doprnt` (0x004084); listed only so the next reader does not
  mistake it for one of AS's own. **[I]** — identified, body not transcribed.
* 0x006410 `"0123456789ABCDEF"`; 0x006420, 6 longs of stdio helper addresses
  (0x565C, 0x5660, 0x5664, 0x5722, 0x571E, 0x571A) — libc, not read.

---

## 10. Areas and segments (run-time, BSS 0x009C4E)

Not a static table, but it is what the object format is built on.

`initsegs()` (0x002054) creates eight areas by name, each with a segment
number, and registers each name as a `s_type == 2` symbol so it can be used as
a section-switching directive. **[V]**

| directive | segment |
|---|---|
| `.shri` | 0 — shared instruction (text) |
| `.prvi` | 1 — private instruction |
| `.bssi` | 2 — bss instruction |
| `.shrd` | 3 — shared data |
| `.prvd` | 4 — private data |
| `.bssd` | 5 — bss data |
| `.strn` | 4 — strings; a **second area with the same segment number** |
| `.symt` | 6 — symbol/debug |

`nsegs` (BSS 0x009C4A) = 9. Segments 7 and 8 have no areas; their slots in the
header's length array are reused for the symbol-table and relocation sizes
(§11). `arealist[]` is 9 longs at BSS 0x009C4E, indexed by segment number.

`struct area` is 18 bytes, allocated in `newarea()` 0x0020F8 **[V]**:
+0x00 next, +0x04 segment number (word), +0x06 length / location counter,
+0x0A base address assigned by `layout()`, +0x0E a saved copy of the (dead)
phase-delta global 0x00994E.

Segments 2 and 5 are BSS: `setbss()` (0x002D26) sets the "no data here" flag
from `curarea->a_seg == 2 || == 5`, and every emitter refuses with error `'s'`.
**[V]**

---

## 11. The object file

Written by `symout()` (0x0037EA), `flushbuf()` (0x00362E), `putreloc()`
(0x00375C) and `finish()` (0x0039B2). All scalars except the code image pass
through `swab()` (0x004FE4, `ror.w #8`) or `swabl()` (0x004FD6,
`swap / ror.w #8 / swap / rol.w #8`).

### Byte order **[V]** — agrees with cc2 exactly

`swabl` is instruction-for-instruction identical to cc2's 0x005C2E.

| Width | Written as | Example |
|---|---|---|
| 16-bit field | little-endian | 0xAABB → `BB AA` |
| 32-bit field | each half little-endian, high half first | 0xAABBCCDD → `BB AA DD CC` |
| code image | big-endian (real 68000) | `AA BB CC DD` |

`putreloc()` writes the address by hand rather than via `swabl`, in the order
`(a>>16)&0xff, (a>>24)&0xff, a&0xff, (a>>8)&0xff` — which is the same
`BB AA DD CC` layout. **[V]**

### Header — 48 bytes at BSS 0x009C8A, written last at file offset 0 **[V]**

| Offset | Size | Contents |
|---|---|---|
| +0x00 | word | 0x0107 |
| +0x02 | word | 0x0010 |
| +0x04 | word | 0x000A |
| +0x06 | word | 0x0030 = the header's own length |
| +0x08 | long[9] | see below |
| +0x2C | long | 0 (never written by anything; entry point) |

The nine longs, at BSS 0x009C92, are `seglen[0..8]`, filled by `symout()` from
`arealist[]` — then indices 7 and 8 are **overwritten**, because segments 7
and 8 have no areas:

| Index | Contents |
|---|---|
| 0 | total length of segment 0 (`.shri`) |
| 1 | segment 1 (`.prvi`) |
| 2 | segment 2 (`.bssi`) |
| 3 | segment 3 (`.shrd`) |
| 4 | segment 4 (`.prvd` + `.strn`) |
| 5 | segment 5 (`.bssd`) |
| 6 | segment 6 (`.symt`) |
| 7 | 22 × number of symbols emitted (0x003988) |
| 8 | total relocation bytes (0x0039C6) |

> **This resolves cc2-tables.md §5's "unexplained holes at 1, 2 and 6".**
> They are not holes in the format. They are segments `.prvi`, `.bssi` and
> `.symt`, which AS supports and cc2 simply never emits. cc2's "long[10]" is
> AS's `long seglen[9]` plus the entry-point long. Every index cc2 writes maps
> onto an AS segment: 0 = `.shri`, 3 = `.shrd`, 4 = `.prvd`, 5 = `.bssd`,
> 7 = symbol size, 8 = relocation size, 9 = entry. **[V]**

### File layout **[V]**

    0x0030          segment images, in segment order, BSS segments skipped
                    symbol table, 22 bytes per symbol
                    relocation records

The file offset of an address in segment *s* is
`0x30 + addr − (s > 2 ? seglen[2] : 0) − (s > 5 ? seglen[5] : 0)`
(`flushbuf()` 0x003694/0x0036A4) — because `layout()` gives every area a base
in one flat address space, and the two BSS segments occupy address space but no
file space. **[V]**

### Symbol record — 22 bytes **[V]**

| Offset | Size | Content |
|---|---|---|
| +0x00 | 16 | name, NUL padded, truncated at 16 |
| +0x10 | word | type (swab'd) |
| +0x12 | long | value (swabl'd), segment base already folded in |

Type byte, built at 0x003906–0x003934:

    0x0A                undefined  (s_type == 0)
    0x09                absolute   (s_seg != 3)
    0..6                the defining area's segment number
    | 0x10              set when s_flags & 1, i.e. .globl

A symbol is emitted only if `s_flags & 0x10` — that is, only if `lookup()`
created it at run time. **The 341 predefined entries are therefore never
written to the object file**, which is why their `s_flags` is 0. **[V]**

cc2 writes `0x10 | (relocatable ? segcode[seg] : 0x0A)`. AS distinguishes
0x09 (defined absolute) from 0x0A (undefined), and sets 0x10 only for globals;
cc2 always sets it. Compatible, but not the same rule. **[V]** on both sides.

### Relocation record — 5 or 7 bytes **[V]**

    byte  type
    long  address being patched  (in BB AA DD CC order)
    word  symbol index, little-endian -- only when (type & 7) == 7

Type byte:

| Bits | Meaning |
|---|---|
| 0x20 / 0x40 | the item is a word / a long (neither = a byte) |
| 0x10 | the reference was pc-relative |
| bits 0–2 = 7 | external; a symbol index follows |
| bits 0–2 = 0..6 | the segment the reference points into |

The one special case, exactly as in cc2: an **absolute** value referenced
pc-relatively emits `size | 0x19` — 0x00/0x20/0x40 ORed with 0x19. The literal
constants in AS are `moveq #$19` (byte, 0x0030B2), `moveq #$39` (word,
0x003288) and `moveq #$59` (long, 0x003518). Bits 0x08 and 0x01 remain
**unexplained** in both programs; do not guess at them. **[V]**

> ### Correction to cc2-tables.md
> cc2-tables.md §5 says the relocation record is "6 or 8 bytes" with a
> **word** type. It is not. cc2 writes the type with `relbyte` (CC2 0x004022,
> a one-byte writer) at 0x003D3C and 0x003D90, then `rellong` (0x0040C6),
> then optionally `relword` (0x00405C) for the symbol index — **5 or 7 bytes**,
> exactly like AS. Verified by reading both binaries. **[V]**

---

## 12. Comparison with cc2's tables

The brief asked whether AS and cc2 share code. They do, partly.

**`eatab` — identical.** 64 bytes, same values, same bit meanings, same
`andi.w #bit` usage pattern. AS 0x00668A, CC2 0x00753E. **[V]**

**Instruction words — identical where they overlap.** The structures differ
completely: cc2's `optab` is 122 fixed 6-byte slots indexed by an opcode *byte*
from cc1's record stream; AS's is 341 name-keyed symbol records. But comparing
cc2's 122 slots against AS's names, **108 of the 109 real mnemonics carry the
same instruction word**, bit for bit. **[V]**

The exceptions, both informative:

* `tst.w` — cc2 slot 0x54 holds 0x4A40; AS spells it `tst` and has **no
  `tst.w` alias**. The word is the same; only the spelling is missing.
* `dbeq` — cc2 slot 0x78 holds **0x57C9**, AS holds **0x57C8**. The DBcc
  register field is bits 0–2, so cc2's template has `d1` pre-baked: cc2 only
  ever emits `dbeq d1,…`. AS keeps the field clear and lets the encoder fill it.

This also settles two things cc2-tables.md left open:

* Its `[I]` guess that slots 0x71/0x72 (both word 0x4840) are **swap** and
  **pea** is right: AS has exactly two mnemonics with word 0x4840, named
  `swap` (group 0x45) and `pea` (group 0x46), and they are in different
  handler groups just as cc2's differing classes implied. **[V]**
* Its "residue" about the shift block — "the LSL and ROXL templates have the
  i/r bit (0x20) set" — is a misreading. E148 vs E048 differ in bit **0x100**,
  the shift *direction*, not bit 0x20. AS's 32 shift entries make the layout
  unambiguous: 0x100 = left/right, 0x18 = as/ls/rox/ro, 0xC0 = size, and AS
  itself ORs in the 0x20 i/r bit at 0x0012C2. **[V]**

cc2's `optab` flag bits that cc2 never reads (0x02, 0x08, 0x10, correlating
with pseudo-op / `.b` / `.l`) have **no counterpart in AS**: AS's per-entry
flags byte is used for global/redefined/allocated/terminator only, and size is
encoded in the instruction word. So the hypothesis that they are "consumed by
another tool built from the same table" is **not** supported by AS. **[V]**

There is no counterpart in AS to cc2's `revcc` (reverse branch condition) or
`segcode` — AS has no peephole optimiser, and its segment numbers *are* what
cc2's `segcode` maps onto.

---

---

## 13. The DATA and BSS map

DATA, in address order (what is not listed is string literals):

| Address | Size | Contents |
|---|---|---|
| 0x006274 | 84 | escape-character table (section 5) |
| 0x0062C8 | 132 | instruction-group dispatch (section 7) |
| 0x00634C | 20 | `getreg()` kind dispatch (section 8) |
| 0x006360 | 30 | option table (section 4) |
| 0x00637E | 48 | directive dispatch (section 6) |
| 0x0063B6 | 90 | libc `_doprnt` conversion table (section 9) |
| 0x006410 | 17 | `"0123456789ABCDEF"` |
| 0x006420 | 24 | six libc stdio helper addresses |
| 0x00643E | 60 | the build stamp |
| 0x00647C | 4 | `"as"` |
| 0x006480 | 4 | `char *ofile` — points at `"l.out"` (0x00650C) |
| 0x006484 | 4 | `char *curfile` — non-NULL only with more than one input file |
| 0x006488 | 4 | `FILE *infp` |
| 0x00648C | 128 | `ctype[]` (section 3) |
| 0x006672 | 4 | `char *codep` — into `codebuf` |
| 0x006676 | 4 | `char *relp` — into `relbuf` |
| 0x00668A | 64 | `eatab[]` (section 2) |
| 0x0066CA | 12276 | `symtab[341]` (section 1) |

BSS, in address order — all **[V]**, each from the code that uses it:

| Address | Size | Contents |
|---|---|---|
| 0x00992C | 2 | `lineno` |
| 0x00992E | 2 | `inbss` |
| 0x009930 | 12 | `jmp_buf` for the syntax-error longjmp (a6, a7, return address) |
| 0x00993C | 2 | `pageno` |
| 0x00993E | 2 | `pageline` — a header is printed when it reaches 60 |
| 0x009940 | 2 | `pass`, 0..2 |
| 0x009942 | 2 | `lflag` |
| 0x009944 | 2 | `xflag` |
| 0x009946 | 2 | `gflag` |
| 0x009948 | 2 | **unreferenced** — alignment |
| 0x00994A | 4 | `lineaddr`, the location counter at the start of the line |
| 0x00994E | 4 | `phasedelta` — written, saved, restored, **never read** |
| 0x009952 | 2 | `liststate`, 0..4 — selects the listing format |
| 0x009954 | 4 | `errp` |
| 0x009958 | 10 | `errset[]` — distinct error letters for this line |
| 0x009962 | 4 | `inp` — the one and only input pointer |
| 0x009966 | 128 | `linebuf[]` |
| 0x0099E6 | 4 | `listp` |
| 0x0099EA | 128 | `listbuf[]` — the line's code image, for the listing |
| 0x009A6A | 64 | `title[]` — set by `.title` |
| 0x009AAA | 160 | `locals[10]`, 16 bytes each |
| 0x009B4A | 256 | `hashtab[64]` |
| 0x009C4A | 2 | `nsegs` = 9 |
| 0x009C4C | 2 | `errcount` |
| 0x009C4E | 36 | `arealist[9]` |
| 0x009C72 | 4 | the `.shri` area, used to initialise `.` each pass |
| 0x009C76 | 4 | `FILE *objfp` |
| 0x009C7A | 2 | `idxword` — pending index-register extension word |
| 0x009C7C | 2 | `idxword2` — MOVE's saved copy of the source's |
| 0x009C7E | 4 | `bufbase` — the address of `codebuf[0]` |
| 0x009C82 | 4 | `relbase` |
| 0x009C86 | 4 | `relpos` — file offset for the next relocation bytes |
| 0x009C8A | 48 | the object header (section 11) |
| 0x009CBA | 4 | `bufarea` — the area `codebuf[0]` belongs to |
| 0x009CBE | 128 | `codebuf[]` |
| 0x009D3E | 128 | `relbuf[]` |
| 0x009DBE | 191 | libc |


## What is not decoded

| Address | Size | What is known |
|---|---|---|
| DATA 0x0063B6 | 90 | `_doprnt`'s conversion dispatch, 15 × 6 bytes — libc, handlers 0x0042xx–0x0043xx, not read |
| DATA 0x006420 | 24 | 6 longs of libc stdio helper addresses (0x565C 0x5660 0x5664 0x5722 0x571E 0x571A) — index site not read |
| DATA 0x006438 | 6 | zero padding before the build stamp |
| DATA 0x0096BE.. | ~1000 | libc format strings, `?:\*.*`, `CCAP…`, timezone/`ctime` data |
| BSS 0x009DBE | 191 | past AS's own `relbuf`; libc |
| `s_flags` 0x08 | | only ever seen on the last table entry; used *only* as the initialiser's terminator (0x003D16). Whether it had another meaning in the source is unknown |
| relocation type bits 0x08, 0x01 | | seen only inside the literal 0x19/0x39/0x59; unexplained in **both** AS and cc2 |
| BSS 0x00994E | 4 | written at four sites, saved into and restored from `area->+0x0E`, **never read for any decision** — verified by grepping every reference in TEXT. A dead phase-delta accumulator |
| TEXT 0x000B80 | 58 | a complete `link/unlk` function testing for end-of-statement (`0`, `/`, `;`). **No `bsr`/`jsr` anywhere targets it** — dead code left by the linker |
